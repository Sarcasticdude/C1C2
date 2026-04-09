.include "user_define.h"
.globl _start
.section .text
_start:           
                  .include "user_init.s"
                  csrr x5, 0xf14
                  li x6, 0
                  beq x5, x6, 0f

0: la x22, h0_start
jalr x0, x22, 0
h0_start:
                  li x7, 0x8000000000001105
                  csrw 0x301, x7
kernel_sp:        
                  la x9, kernel_stack_end

trap_vec_init:    
                  la x7, mtvec_handler
                  ori x7, x7, 1
                  csrw 0x305, x7 # MTVEC

mepc_setup:       
                  la x7, init
                  csrw 0x341, x7

custom_csr_setup: 
                  nop

init_machine_mode:
                  li x7, 0x1800
                  csrw 0x300, x7 # MSTATUS
                  li x7, 0x0
                  csrw 0x304, x7 # MIE
                  mret
init:             
                  li x0, 0x80000000
                  li x1, 0x80000000
                  li x2, 0x0
                  li x3, 0xf1689da7
                  li x4, 0x80000000
                  li x5, 0x7fdbc30f
                  li x6, 0x0
                  li x7, 0xf76002a1
                  li x8, 0x0
                  li x10, 0x5
                  li x11, 0xf50c66aa
                  li x12, 0xe
                  li x13, 0xf3ab037d
                  li x14, 0x80000000
                  li x15, 0x0
                  li x16, 0xfe233099
                  li x17, 0xfaf19f39
                  li x18, 0xff736960
                  li x19, 0x3489ac2b
                  li x20, 0x0
                  li x21, 0x8
                  li x22, 0x0
                  li x23, 0x9
                  li x24, 0x0
                  li x25, 0xd
                  li x26, 0xbd72b33
                  li x27, 0x0
                  li x28, 0xfa652f2b
                  li x30, 0x2
                  li x31, 0xa
                  la x29, user_stack_end
main:             la           t1, region_0+1419 #start load_store_instr_stream_1
                  la           s3, region_0+1625 #start load_store_instr_stream_4
                  la           t3, region_0+1481 #start load_store_instr_stream_2
                  la           a3, region_0+285 #start load_store_instr_stream_3
                  la           gp, region_0+918 #start load_store_instr_stream_0
                  lhu          t2, 49(s3)
                  sb           t2, -50(t1)
                  lb           s10, 47(gp)
                  lh           s2, 65(a3)
                  sh           a1, -233(t1)
                  lh           s4, -1071(t3)
                  sb           a5, 97(t1)
                  sb           a6, 254(t1)
                  lbu          a1, 492(t3)
                  lbu          s4, -152(a3)
                  lh           t6, -2(gp)
                  lhu          zero, 27(s3)
                  lw           tp, -1201(t3)
                  lbu          a5, -84(a3)
                  sb           ra, 33(gp)
                  sb           t1, -1160(t3)
                  lwu          a2, 55(s3)
                  lbu          a4, -15(s3)
                  sh           t2, -1059(t3)
                  lbu          s7, -130(a3)
                  lbu          s4, 324(t1)
                  sh           a5, 241(a3)
                  lbu          tp, 8(s3)
                  lb           t0, -1296(t3)
                  lb           sp, -1108(t1)
                  sb           s3, -40(s3)
                  sb           a7, -48(a3)
                  ld           t5, 279(t3)
                  lh           a0, -1335(t1) #end load_store_instr_stream_1
                  sh           a1, -1355(t3)
                  sb           t4, 48(gp)
                  lb           ra, -382(t3)
                  lb           s10, -37(s3) #end load_store_instr_stream_4
                  lb           ra, 292(t3) #end load_store_instr_stream_2
                  lbu          a2, -210(a3)
                  sh           s1, -51(a3) #end load_store_instr_stream_3
                  sb           s7, -36(gp) #end load_store_instr_stream_0
                  la           s9, region_1+1727 #start riscv_hazard_instr_stream_0
                  andi         t5, t6, -178
                  sltu         a3, a3, zero
                  sh           gp, 5(s9)
                  remu         gp, gp, a3
                  slliw        t6, t5, 10
                  sraiw        zero, t0, 28
                  addiw        a3, t0, -865
                  lhu          a3, 13(s9)
                  lb           a3, 10(s9)
                  c.andi       a3, -1
                  fence
                  srliw        a3, zero, 0
                  lh           gp, -13(s9)
                  sra          zero, a3, t0
                  srlw         t5, t0, t5
                  slt          a3, zero, a3
                  lb           gp, 8(s9)
                  and          t5, gp, gp
                  lhu          a3, 13(s9)
                  lbu          a3, 2(s9)
                  sh           t6, -3(s9)
                  c.add        gp, t6
                  sltu         zero, t0, t5
                  lb           zero, 14(s9)
                  sh           a3, 7(s9)
                  c.add        t5, a3
                  lb           gp, -14(s9)
                  c.slli       a3, 15
                  sb           zero, -16(s9)
                  lb           t0, -1(s9)
                  sb           t5, 0(s9)
                  lui          gp, 217758
                  sh           zero, 9(s9)
                  xor          a3, a3, t0
                  lb           zero, 2(s9)
                  lh           zero, 7(s9)
                  lh           t0, 13(s9)
                  add          a3, zero, t5
                  lbu          gp, -4(s9)
                  sb           t5, 7(s9)
                  lbu          a3, 8(s9)
                  sb           gp, 10(s9)
                  lhu          zero, 13(s9)
                  lh           t0, -1(s9)
                  slt          t0, zero, t0
                  c.andi       a3, 3
                  c.srai       a3, 24
                  c.li         gp, 24
                  srli         gp, a3, 26
                  lbu          t6, -14(s9)
                  sb           gp, 4(s9)
                  sub          t0, t6, t6
                  fence.i
                  c.mv         gp, t6
                  lb           t0, -12(s9) #end riscv_hazard_instr_stream_0
                  la           t6, region_1+600 #start load_store_instr_stream_1
                  la           gp, region_0+908 #start load_store_instr_stream_0
                  sb           s3, -61(t6)
                  lb           s5, -27(t6)
                  sb           s2, -8(gp)
                  lb           zero, -62(gp)
                  sb           sp, -58(gp)
                  lb           a5, 7(t6)
                  sb           s7, -16(gp)
                  lhu          s9, 56(t6)
                  lb           s10, -11(t6) #end load_store_instr_stream_1
                  lbu          ra, 30(gp)
                  sh           a6, 62(gp)
                  lb           s7, 31(gp)
                  lhu          ra, 6(gp) #end load_store_instr_stream_0
                  la           sp, region_0+451 #start riscv_load_store_rand_instr_stream_0
                  lb           a6, -20(sp)
                  mul          zero, a0, s2
                  addw         s4, s10, ra
                  c.add        s9, s9
                  and          gp, a1, a2
                  and          tp, a5, tp
                  sb           a5, -63(sp)
                  csrrci       tp, 0x340, 31
                  sltu         a7, s10, t4
                  lbu          a7, -14(sp)
                  csrrw        t5, 0x340, t2
                  and          a0, ra, s7
                  slli         t5, s5, 10
                  lbu          s5, 26(sp)
                  sltiu        t5, a4, -1473
                  sw           s10, 33(sp)
                  ori          ra, s10, 1690
                  lb           s9, -64(sp)
                  c.mv         a5, t3
                  addw         t1, s9, a0
                  slt          s2, s11, a1
                  c.lui        t6, 1
                  sb           t3, -10(sp)
                  lb           s2, 15(sp)
                  c.andi       a5, 18
                  remuw        a5, s9, s10
                  csrrs        s3, 0x340, t5
                  lb           s8, -29(sp)
                  mulw         s5, s3, s1
                  srliw        s5, s2, 18
                  lb           s2, -60(sp)
                  sb           s0, -39(sp)
                  sh           a0, 15(sp)
                  lb           ra, 26(sp)
                  c.srli       a0, 24
                  sb           a4, -26(sp)
                  sll          s2, s5, s7
                  sh           gp, 51(sp)
                  lbu          a4, 30(sp)
                  sb           s5, 34(sp)
                  srai         t6, a6, 18
                  lhu          a2, -33(sp) #end riscv_load_store_rand_instr_stream_0
                  addi         sp, zero, -3 #init loop 1 counter
                  or           a1, t3, s0
                  sub          tp, s8, s6
                  csrrci       a6, 0x340, 4
                  addi         s0, zero, -9 #init loop 1 limit
main_4_1_t:       c.addw       a0, a5
                  subw         gp, a0, s9
                  addi         sp, sp, -3 #update loop 1 counter
                  addiw        ra, a1, -478
                  auipc        gp, 99359
                  slliw        a1, a3, 1
                  slti         zero, s8, -491
                  c.addiw      s10, 17
                  nop
                  addi         s11, zero, -4 #init loop 0 counter
                  divu         a4, t3, a1
                  addi         s7, zero, -18 #init loop 0 limit
                  sltiu        a6, a2, 505
main_4_0_t:       nop
                  addi         s11, s11, -2 #update loop 0 counter
                  xori         ra, s0, -1402
                  c.ebreak;c.nop;
                  bne          s11, s7, main_4_0_t #branch for loop 0
                  c.addi       t1, 8
                  addi         s3, t3, 1363
                  sraiw        tp, s8, 19
                  sll          a5, a1, a5
                  or           t5, a2, s0
                  sraw         a3, a2, a0
                  xor          a0, a2, t3
                  bne          sp, s0, main_4_1_t #branch for loop 1
                  c.subw       a0, a1
main_1:           jal          s5, 10f
0:                c.j          18f
1:                c.j          5f
2:                c.j          6f
3:                c.j          17f
4:                c.j          19f
5:                c.j          9f
6:                c.j          16f
7:                jal          ra, 12f
8:                c.j          1b
9:                c.j          15f
10:               jal          ra, 11f
11:               c.j          7b
12:               jal          s10, 0b
13:               c.j          14f
14:               jal          ra, 3b
15:               c.j          2b
16:               c.j          13b
17:               c.j          4b
18:               jal          a6, 8b
19:               sub          a7, s7, s2
                  la           s10, region_1+262 #start riscv_load_store_hazard_instr_stream_0
                  lb           s2, 1421(s10)
                  sb           t5, 1421(s10)
                  lbu          t3, 91(s10)
                  lwu          s8, 1378(s10)
                  sh           s9, 1378(s10)
                  remw         t5, gp, t2
                  lh           gp, 1378(s10)
                  sd           a7, 1378(s10)
                  ld           sp, 1378(s10)
                  sb           s3, 1238(s10)
                  lh           a6, 1238(s10)
                  lhu          ra, 1238(s10) #end riscv_load_store_hazard_instr_stream_0
                  nop
                  bge          tp, s3, 14f
                  c.srli       a2, 1
                  c.beqz       a1, 13f
                  andi         t2, s3, 1762
                  c.srli       a1, 9
                  add          s5, tp, a1
                  bgeu         ra, zero, 24f
                  mulhu        tp, s1, a6
                  sra          a1, a1, sp
                  slt          a7, s1, t4
                  nop
                  fence.i
13:               srliw        s7, s3, 1
14:               sraw         s10, sp, s4
                  c.subw       a2, s1
                  nop
                  sra          s0, ra, gp
                  blt          a0, gp, 36f
                  c.lui        s0, 26
                  c.slli       s3, 14
                  blt          s2, a6, 26f
                  c.addi       a4, -1
                  mulhu        s4, s3, a7
24:               nop
                  sraiw        a1, t4, 1
26:               sltiu        s2, t5, -1231
                  lui          tp, 445756
                  csrrw        a2, 0x340, sp
                  c.or         a5, a4
                  csrrc        s2, 0x340, t4
                  c.addi       ra, -1
                  c.srli       a0, 26
                  rem          s0, a4, s0
                  c.srai       s0, 1
                  c.sub        a1, a3
36:               fence
                  remuw        t0, t1, s8
                  c.or         a2, s1
                  or           ra, a7, s9
                  csrrw        s4, 0x340, a5
                  rem          a4, a1, s0
                  sltiu        t0, sp, -749
                  c.addi16sp   sp, 400
                  add          s9, a0, s8
                  c.slli       a4, 21
                  addiw        t5, s11, -1825
                  mulh         a4, a3, s6
                  sltu         a6, a7, t3
                  c.nop
                  divuw        tp, t6, a6
                  mulh         sp, t6, t5
                  slliw        s4, a3, 13
                  auipc        a0, 294484
                  sub          t1, t4, sp
                  ori          a3, sp, 1839
                  slli         gp, a4, 43
                  sllw         t3, tp, s0
                  csrrsi       s0, 0x340, 0
                  divw         ra, t3, a1
                  bge          t4, gp, 73f
                  blt          s4, s0, 81f
                  slli         ra, gp, 25
                  sllw         s9, ra, s0
                  c.addi       sp, -1
                  slli         t3, s1, 53
                  sub          ra, tp, gp
                  mulhsu       s10, tp, s9
                  csrrwi       s9, 0x340, 22
                  fence
                  srliw        a3, s4, 9
                  addi         sp, a4, -630
                  slliw        s11, a6, 7
73:               divu         t0, s10, t0
                  mulhu        s4, a0, a3
                  la           t0, sub_1
                  addiw        a5, s3, 98
                  addi         t0, t0, 801
                  mulhsu       tp, a3, s2
                  c.nop
                  bne          tp, zero, main_j1 #branch to jump instr
                  addi         s2, s7, -1319
                  slliw        s8, s10, 17
                  mulhsu       a3, sp, a0
main_j1:          jalr         s5, t0, -801 #jump main -> sub_1
                  c.bnez       a3, 83f
                  remw         t3, s2, t5
                  slti         s7, s7, 1190
                  c.lui        s7, 19
                  slti         ra, s4, -1156
                  remuw        a2, s5, s6
81:               ori          s11, s10, 398
                  sll          t6, a0, ra
83:               csrrs        a4, 0x340, s4
                  la x22, test_done
                  jalr x0, x22, 0
test_done:        
                  li gp, 1
                  ecall
sub_4:            mulhsu       a1, t6, t5
                  addi         t4, t4, -120
                  c.addi       gp, 14
                  c.andi       a3, 0
                  c.li         ra, -1
                  mul          a3, a3, zero
                  sd           s5, 8(t4)
                  csrrw        s0, 0x340, ra
                  c.andi       a5, 9
                  c.subw       a5, a4
                  slliw        t6, sp, 24
                  la           sp, region_1+1695 #start riscv_load_store_hazard_instr_stream_6
                  lw           gp, -1563(sp)
                  lbu          a0, -1196(sp)
                  lbu          s3, -1196(sp)
                  xori         s5, s5, 788
                  sb           s3, -1196(sp)
                  sb           s9, -1196(sp)
                  sb           sp, -1196(sp)
                  lbu          tp, -1196(sp)
                  lb           a0, -1196(sp)
                  lb           s10, -1196(sp)
                  sb           t1, -1196(sp)
                  lbu          a7, -1196(sp)
                  lbu          a1, -1196(sp)
                  lbu          t0, -1196(sp)
                  sb           s3, -1196(sp)
                  lb           a7, -1196(sp)
                  lb           s9, -1196(sp)
                  sb           s7, -1196(sp)
                  slti         s10, s5, 1423
                  lb           a3, -1196(sp)
                  lb           tp, -1196(sp)
                  lb           s8, -1196(sp) #end riscv_load_store_hazard_instr_stream_6
                  addi         a2, zero, 6 #init loop 1 counter
                  fence.i
                  slli         s11, t6, 2
                  c.addi16sp   sp, 112
                  addi         zero, zero, 0 #init loop 1 limit
                  sraiw        a3, s7, 4
sub_4_68_1_t:     nop
                  c.mv         s5, s2
                  addi         a2, a2, -2 #update loop 1 counter
                  addi         t6, zero, 6 #init loop 0 counter
                  addi         t0, zero, 15 #init loop 0 limit
                  c.srli       a3, 12
sub_4_68_0_t:     ori          s0, s10, -1706
                  addi         t6, t6, 9 #update loop 0 counter
                  bne          t6, t0, sub_4_68_0_t #branch for loop 0
                  c.bnez       a2, sub_4_68_1_t #branch for loop 1
                  sraw         a6, s1, t1
                  la           s11, region_0+880 #start riscv_load_store_rand_instr_stream_13
                  lw           s2, -12(s11)
                  remuw        t0, s7, t3
                  lwu          s4, 16(s11)
                  divuw        t6, a3, a7
                  lb           t5, -19(s11)
                  lbu          s3, -37(s11)
                  c.sub        a3, a2
                  remuw        gp, s6, s5
                  lbu          a7, 53(s11)
                  csrrw        s3, 0x340, s5
                  ori          s2, tp, 1994
                  lbu          sp, -25(s11)
                  nop
                  lbu          s0, 45(s11)
                  rem          s10, s6, a2
                  sb           s7, -19(s11)
                  addi         a7, a7, -779
                  addiw        a4, t6, -474
                  csrrw        s5, 0x340, ra
                  lb           s2, -43(s11)
                  c.addi       s10, 27
                  c.slli       a3, 8
                  srli         sp, s2, 8
                  c.sub        a0, a2
                  lwu          s3, 56(s11)
                  sb           a7, -59(s11)
                  sb           tp, -7(s11)
                  sh           s8, 46(s11)
                  fence.i
                  sb           s10, -29(s11)
                  lb           t3, -51(s11)
                  c.add        a4, t6
                  fence
                  lb           s9, -5(s11)
                  addiw        a2, t2, -600
                  addiw        s2, t1, -666
                  c.ebreak;c.nop;
                  fence
                  sraw         s7, ra, s0
                  or           s4, s2, s2
                  lb           t6, 41(s11)
                  lui          a0, 36789
                  lbu          s3, -62(s11)
                  slliw        zero, a1, 26
                  ld           s0, 48(s11)
                  sraw         ra, s4, a3
                  lb           a1, 36(s11) #end riscv_load_store_rand_instr_stream_13
                  la           sp, region_1+1050 #start riscv_load_store_hazard_instr_stream_13
                  lbu          t5, 0(sp)
                  lhu          t0, 0(sp)
                  lh           a5, 0(sp)
                  lb           a4, 0(sp)
                  lbu          a6, 0(sp)
                  lbu          s11, 0(sp)
                  sb           t3, -11(sp)
                  lb           a5, -11(sp)
                  srliw        t6, a7, 15
                  lb           s10, -13(sp)
                  lb           t3, -13(sp)
                  lbu          t3, -13(sp)
                  sb           s8, -13(sp)
                  lb           s11, -13(sp)
                  sb           a5, -13(sp)
                  sb           a6, -13(sp)
                  lb           a0, -13(sp)
                  sb           s5, -13(sp)
                  lb           a3, -13(sp)
                  sb           ra, -13(sp) #end riscv_load_store_hazard_instr_stream_13
sub_4_17:         jal          s5, 4f
0:                jal          ra, 13f
1:                jal          sp, 7f
2:                jal          a7, 3f
3:                jal          ra, 1b
4:                c.j          8f
5:                jal          t1, 10f
6:                c.j          5b
7:                jal          s8, 9f
8:                c.j          12f
9:                jal          s3, 14f
10:               jal          t0, 0b
11:               jal          ra, 6b
12:               c.j          11b
13:               c.j          2b
14:               c.sub        s0, a1
sub_4_24:         jal          s5, 3f
0:                c.j          6f
1:                c.j          13f
2:                jal          ra, 15f
3:                c.j          8f
4:                c.j          11f
5:                jal          t5, 4b
6:                jal          ra, 10f
7:                c.j          12f
8:                c.j          7b
9:                c.j          0b
10:               c.j          2b
11:               jal          t1, 14f
12:               jal          ra, 1b
13:               c.j          5b
14:               jal          t1, 9b
15:               xori         a6, t5, -380
                  la           s7, region_0+151 #start riscv_load_store_rand_instr_stream_10
                  remu         a1, t2, zero
                  sb           a5, 1768(s7)
                  c.addi       s11, -1
                  c.ebreak;c.nop;
                  divu         a4, t5, t1
                  mulh         a0, s2, s8
                  sb           t6, 1641(s7)
                  div          a5, a6, t0
                  c.xor        s0, a2
                  sb           s9, 26(s7)
                  mulhu        a5, s5, t3
                  sb           t5, 218(s7)
                  lhu          a7, 671(s7)
                  slliw        a3, s2, 31
                  sw           s2, 881(s7)
                  slliw        t6, a4, 10
                  lb           tp, 134(s7)
                  xori         a6, a2, 383
                  mulw         t2, ra, s2
                  slti         t2, t2, 532
                  c.xor        a5, a0
                  ld           sp, 801(s7)
                  sb           t3, 798(s7)
                  or           t5, s2, t2
                  c.subw       a1, a0
                  lb           a2, 364(s7)
                  sb           sp, -61(s7)
                  srlw         s3, s1, sp
                  csrrsi       s11, 0x340, 0
                  slt          t1, s6, a1
                  lbu          a0, 1384(s7)
                  sb           a7, 1259(s7) #end riscv_load_store_rand_instr_stream_10
                  la           s0, region_1+342 #start load_store_instr_stream_1
                  la           s3, region_1+1001 #start load_store_instr_stream_0
                  sb           t2, 19(s0)
                  lbu          gp, 232(s3)
                  lb           t2, -104(s3)
                  lb           a0, -699(s3)
                  lbu          sp, -112(s3)
                  lb           s9, -31(s0)
                  lbu          t0, -592(s3)
                  lhu          a4, -62(s0)
                  sb           s10, 374(s3)
                  lbu          ra, 62(s0)
                  lbu          t5, -53(s0)
                  lb           s2, -298(s3)
                  sb           t3, -37(s0) #end load_store_instr_stream_1
                  lbu          gp, -401(s3)
                  sb           s10, -748(s3) #end load_store_instr_stream_0
                  la           t1, region_0+694 #start load_store_instr_stream_1
                  la           s11, region_0+416 #start load_store_instr_stream_3
                  la           s10, region_0+1951 #start load_store_instr_stream_0
                  lbu          a4, -45(s11)
                  lbu          a4, -2(t1)
                  la           sp, region_0+195 #start load_store_instr_stream_4
                  lhu          a6, 27(s10)
                  sb           s6, 50(sp)
                  la           t3, region_0+158 #start load_store_instr_stream_2
                  sd           a2, -1727(s10)
                  lh           t2, -64(s11)
                  lbu          a1, 163(t3)
                  sb           tp, -1491(s10)
                  lbu          a7, 3(t1)
                  sb           a2, -9(t1)
                  sb           a6, -1588(s10)
                  lb           s5, 9(t1)
                  lbu          a5, -39(t3)
                  lh           a2, 47(sp)
                  lbu          t6, 9(t3)
                  sh           t5, -6(t1)
                  lh           a0, -29(sp)
                  sb           s10, 10(t1)
                  lbu          t0, -1102(s10)
                  lb           s9, -18(sp)
                  lb           s3, 15(t1)
                  lb           t0, -112(t3)
                  sb           sp, -1172(s10)
                  lbu          t5, -19(s11)
                  lbu          a1, -47(s11)
                  lh           s5, 14(t1)
                  sb           t4, -48(sp)
                  lb           a7, -29(s11) #end load_store_instr_stream_3
                  sh           a7, -17(sp)
                  sw           a5, -10(t1)
                  sb           s6, 49(sp)
                  sw           t6, -511(s10)
                  lbu          t2, 7(t1) #end load_store_instr_stream_1
                  ld           s8, -142(t3) #end load_store_instr_stream_2
                  lwu          a2, 53(sp) #end load_store_instr_stream_4
                  sh           s0, -1667(s10) #end load_store_instr_stream_0
                  la           s9, region_1+1707 #start load_store_instr_stream_0
                  la           s5, region_0+213 #start load_store_instr_stream_1
                  sb           s11, -58(s9)
                  lwu          a0, 27(s5)
                  lh           zero, -9(s5)
                  sb           a5, 44(s9)
                  sb           tp, 116(s9)
                  lbu          zero, -142(s9)
                  lbu          zero, -56(s5)
                  sb           t1, -178(s9)
                  sb           s10, -234(s9)
                  lbu          a3, 36(s5)
                  lbu          a6, 204(s9)
                  sw           ra, 1(s9)
                  lbu          sp, 124(s9)
                  lh           a1, -11(s5) #end load_store_instr_stream_1
                  sb           s2, 65(s9) #end load_store_instr_stream_0
                  la           t0, region_0+859 #start load_store_instr_stream_1
                  lbu          s10, 150(t0)
                  la           s5, region_1+166 #start load_store_instr_stream_0
                  lb           a2, 524(t0)
                  lw           a5, -18(s5)
                  lb           s10, -726(t0)
                  lh           a1, -669(t0)
                  sb           s11, -32(s5)
                  lb           zero, 311(t0)
                  lhu          a5, 675(t0) #end load_store_instr_stream_1
                  lb           tp, 8(s5)
                  lbu          t6, 39(s5)
                  lbu          a2, 53(s5) #end load_store_instr_stream_0
                  la           a1, region_0+1588 #start load_store_instr_stream_3
                  sh           t0, 2(a1)
                  la           s9, region_0+979 #start load_store_instr_stream_4
                  la           s5, region_0+1930 #start load_store_instr_stream_2
                  lbu          t2, -63(a1)
                  la           s2, region_0+378 #start load_store_instr_stream_1
                  lhu          t2, -96(s5)
                  lb           t5, -7(s9)
                  lbu          a2, -8(s9)
                  la           gp, region_0+1456 #start load_store_instr_stream_0
                  lb           ra, 2(s9)
                  sw           s4, -60(gp)
                  lb           a5, -7(s9)
                  lbu          t1, -179(s5)
                  sb           a0, -50(a1)
                  lb           a5, 35(s2)
                  lb           t5, -111(s5)
                  lb           t1, -86(gp)
                  lh           s0, -46(a1)
                  lb           s0, 353(gp)
                  lb           s11, 50(s2)
                  sb           s10, 16(s9)
                  lh           tp, 178(s2)
                  lb           t2, 19(a1)
                  lb           a2, -110(s5)
                  sb           s7, -845(gp)
                  lb           a6, -23(a1)
                  lhu          s4, -234(s5)
                  lb           t1, 149(gp)
                  lhu          t5, -946(gp)
                  sb           a5, 53(s2)
                  lbu          s7, -267(gp)
                  lb           t1, -219(s5)
                  lh           t0, -142(s2)
                  lbu          t0, -229(s5) #end load_store_instr_stream_2
                  lhu          t5, 1(s9)
                  sh           s0, -1(s9) #end load_store_instr_stream_4
                  lb           a4, 14(a1)
                  lb           t5, 128(s2)
                  lw           sp, 206(s2) #end load_store_instr_stream_1
                  sh           sp, 4(a1) #end load_store_instr_stream_3
                  sb           s10, -113(gp) #end load_store_instr_stream_0
                  la           s0, region_0+742 #start load_store_instr_stream_1
                  la           s5, region_1+1070 #start load_store_instr_stream_0
                  lbu          t3, 83(s5)
                  lb           t5, -117(s5)
                  lbu          a3, 44(s0)
                  lb           t3, -227(s5)
                  lbu          t6, -45(s0)
                  lh           zero, 76(s5)
                  lbu          t0, -239(s5)
                  sb           t4, -1(s0)
                  sb           gp, 89(s5)
                  sb           s3, -33(s0)
                  lwu          s4, 26(s0)
                  lbu          sp, -217(s5)
                  lb           s7, -11(s0) #end load_store_instr_stream_1
                  lbu          a2, -208(s5) #end load_store_instr_stream_0
                  la           s11, region_1+214 #start riscv_load_store_rand_instr_stream_0
                  sb           s3, 132(s11)
                  slti         tp, ra, 1718
                  sb           t2, -89(s11)
                  sb           a1, 1415(s11)
                  sb           t1, 501(s11)
                  sb           t2, 1707(s11)
                  srai         t3, s7, 6
                  lb           s3, 1332(s11)
                  sb           a3, 1057(s11)
                  lb           a7, 428(s11)
                  slt          tp, tp, tp
                  divuw        t6, a7, a0
                  sra          ra, gp, s2
                  xori         a5, t0, 1557
                  lbu          s2, 1662(s11)
                  c.andi       a5, -1
                  c.srli       s0, 28
                  lh           ra, 24(s11)
                  lbu          a4, 698(s11)
                  lb           s8, 1005(s11)
                  mul          s5, t3, s6
                  lb           s4, 562(s11)
                  lh           t2, 694(s11)
                  lb           t6, 1767(s11)
                  sb           ra, -99(s11)
                  sb           a0, 79(s11)
                  sb           a1, 1754(s11)
                  c.srai       a3, 21
                  lb           ra, -53(s11)
                  lh           a2, 556(s11)
                  c.addiw      t3, -1
                  c.or         s0, a1
                  or           a0, sp, s11
                  csrrci       s0, 0x340, 5
                  csrrw        s7, 0x340, sp
                  sb           gp, 986(s11)
                  sub          t1, t0, s8
                  sh           s7, 1740(s11)
                  sh           a5, 584(s11)
                  sb           ra, 288(s11)
                  lbu          tp, 224(s11)
                  lbu          s4, 1630(s11)
                  lhu          ra, 1188(s11)
                  sb           tp, 567(s11)
                  sb           t4, 1375(s11)
                  sb           a6, 1625(s11) #end riscv_load_store_rand_instr_stream_0
                  la           s5, region_1+18 #start riscv_hazard_instr_stream_12
                  c.lui        s8, 14
                  lb           t2, 27(s5)
                  remuw        zero, zero, a0
                  sltu         a0, a0, t5
                  lb           t5, -3(s5)
                  sltiu        t2, zero, -1110
                  c.ebreak;c.nop;
                  add          zero, s8, s8
                  srl          sp, s8, zero
                  sb           t2, 58(s5)
                  lb           t5, -1(s5)
                  lb           a0, 58(s5)
                  c.addiw      sp, 10
                  lh           sp, 24(s5)
                  sb           sp, -1(s5)
                  lb           a0, 58(s5)
                  mulhsu       sp, sp, t5
                  srai         t5, t5, 59
                  srlw         t5, sp, s8
                  sraiw        t5, t5, 25
                  c.addw       a0, a0
                  sb           t5, -1(s5)
                  sraw         a0, zero, t5
                  c.addi       t2, -1
                  or           s8, zero, sp
                  lb           sp, 33(s5)
                  lb           t2, 11(s5)
                  lh           a0, -12(s5)
                  lbu          a0, 2(s5)
                  lb           sp, 36(s5)
                  slt          s8, sp, a0
                  csrrci       a0, 0x340, 22
                  sh           t2, 58(s5)
                  sltu         t5, a0, s8
                  c.addiw      s8, 28
                  c.addi       t2, -1
                  sraw         t2, sp, t5
                  lbu          a0, 27(s5)
                  lb           t2, 56(s5)
                  lb           zero, 51(s5)
                  auipc        s8, 227986
                  sb           s8, -15(s5)
                  c.addi       s8, -1
                  csrrs        s8, 0x340, zero
                  sb           t2, -1(s5) #end riscv_hazard_instr_stream_12
                  la           a0, region_0+788 #start riscv_load_store_hazard_instr_stream_8
                  auipc        s11, 666871
                  lbu          a7, -38(a0)
                  lb           s10, -38(a0)
                  c.srai       a4, 23
                  lhu          s0, -38(a0)
                  c.ebreak;c.nop;
                  c.andi       a1, 6
                  lhu          tp, -38(a0)
                  sh           tp, -38(a0)
                  sh           t5, -38(a0)
                  lhu          s2, -38(a0)
                  sb           s7, 165(a0)
                  lb           s9, 165(a0)
                  csrrsi       a5, 0x340, 21
                  lb           s9, 155(a0)
                  lb           s8, 155(a0)
                  lbu          a6, 155(a0)
                  lbu          s11, 155(a0)
                  auipc        a1, 246823
                  remuw        s9, a7, s6
                  lb           s4, 155(a0)
                  lbu          a1, 155(a0)
                  sb           s11, 155(a0)
                  lb           t3, 155(a0) #end riscv_load_store_hazard_instr_stream_8
                  la           sp, region_0+1665 #start riscv_hazard_instr_stream_1
                  lwu          t5, -25(sp)
                  lb           s2, -10(sp)
                  lb           a5, 8(sp)
                  lb           t5, 41(sp)
                  c.mv         t2, s8
                  slliw        t2, t2, 4
                  c.sub        a5, a5
                  csrrs        t5, 0x340, a5
                  lh           s8, 47(sp)
                  c.xor        a5, a5
                  srai         t5, t2, 6
                  sb           a5, 64(sp)
                  addw         s2, a5, t2
                  c.addw       a5, a5
                  lb           t2, -12(sp)
                  sh           s8, -51(sp)
                  mulhu        t5, t2, t5
                  srl          t5, t2, s2
                  fence
                  lb           a5, -26(sp)
                  c.or         a5, a5
                  c.nop
                  sb           t2, 52(sp)
                  lhu          s10, 3(sp)
                  c.slli       a5, 13
                  sraw         t2, t5, t2
                  sh           s10, 53(sp)
                  lb           t2, 17(sp)
                  sb           s10, -34(sp)
                  lw           s8, 27(sp)
                  auipc        t5, 608648
                  sb           t2, 42(sp)
                  sb           s10, -12(sp) #end riscv_hazard_instr_stream_1
                  la           a0, region_1+956 #start load_store_instr_stream_1
                  la           s8, region_0+1177 #start load_store_instr_stream_0
                  ld           t0, -4(a0)
                  sb           t1, 10(s8)
                  lbu          t3, -54(a0)
                  sb           a5, 59(s8)
                  sw           s4, -57(s8)
                  lb           zero, -57(a0)
                  lbu          t3, 238(a0)
                  sb           t0, 181(a0)
                  sh           s2, -49(s8)
                  lbu          t3, 127(a0) #end load_store_instr_stream_1
                  sb           a2, -28(s8) #end load_store_instr_stream_0
                  la           a0, region_0+950 #start riscv_load_store_hazard_instr_stream_3
                  lbu          gp, -343(a0)
                  sb           s8, -343(a0)
                  and          zero, a1, a1
                  lbu          a7, -343(a0)
                  sb           t1, -53(a0)
                  divuw        s7, s8, s5
                  slli         a7, a3, 45
                  lbu          s7, -53(a0)
                  lb           s5, -53(a0)
                  c.addi4spn   a5, sp, 96
                  lb           t3, -591(a0)
                  sb           tp, -591(a0)
                  sb           tp, -591(a0)
                  lb           s8, -591(a0)
                  sb           s5, -591(a0)
                  lbu          t5, -591(a0)
                  lbu          tp, 429(a0)
                  sb           a7, -326(a0)
                  lwu          s5, -326(a0)
                  lb           a4, 21(a0)
                  lbu          s0, -949(a0)
                  sb           s5, -949(a0)
                  lb           zero, 27(a0)
                  lhu          s10, -288(a0) #end riscv_load_store_hazard_instr_stream_3
                  la           a0, region_1+769 #start load_store_instr_stream_0
                  la           t2, region_0+973 #start load_store_instr_stream_1
                  lbu          a1, 16(a0)
                  sb           s5, -3(t2)
                  lb           s9, 10(a0)
                  lb           a7, 13(a0)
                  lbu          a6, 8(a0)
                  sb           s4, 12(t2)
                  lb           a7, -10(t2)
                  lbu          ra, 14(t2)
                  lb           s10, 10(a0)
                  lbu          a4, 8(t2)
                  lbu          s8, -4(a0)
                  lbu          s2, -14(t2)
                  ld           s4, -9(a0)
                  sh           a4, -15(t2)
                  sb           sp, -2(t2) #end load_store_instr_stream_1
                  sb           t4, -16(a0)
                  sb           a5, -2(a0)
                  sb           s4, 0(a0) #end load_store_instr_stream_0
                  la           sp, region_1+1098 #start riscv_hazard_instr_stream_11
                  xor          s11, a5, a2
                  mulh         t0, a5, a5
                  c.ebreak;c.nop;
                  sh           a0, 484(sp)
                  lh           t0, 20(sp)
                  srl          a0, a5, s11
                  lb           a2, 731(sp)
                  lb           a2, 689(sp)
                  sb           s11, 351(sp)
                  slti         t0, t0, -1523
                  sraw         t0, t0, a2
                  c.and        a2, a2
                  addw         a2, a5, s11
                  addiw        a0, a0, 1392
                  lh           t5, -970(sp)
                  lbu          t5, 335(sp)
                  divu         s11, a2, t5
                  sub          t0, t0, a0
                  lb           a5, 397(sp)
                  remu         a2, a5, a2
                  sb           a5, -683(sp)
                  lbu          s11, 563(sp)
                  sraw         t0, t0, t0
                  sb           s11, 792(sp)
                  sb           s11, 457(sp)
                  sh           a2, -312(sp)
                  sb           t5, 645(sp)
                  lui          a2, 1021549
                  mul          a2, a5, a5
                  lbu          a2, -147(sp)
                  slt          a5, t5, s11
                  lh           a5, 886(sp)
                  csrrsi       a5, 0x340, 10
                  lb           a5, -373(sp)
                  sh           a0, -794(sp)
                  auipc        s11, 197466
                  lh           a5, 260(sp)
                  sb           a5, -915(sp)
                  lbu          s11, 283(sp)
                  srli         t0, t5, 56
                  andi         t5, t0, 1640
                  c.li         t5, -1
                  lb           s11, -449(sp)
                  sb           t5, 537(sp)
                  rem          t5, a2, a5
                  c.add        t0, t0
                  csrrc        a2, 0x340, t0
                  csrrsi       t0, 0x340, 0
                  c.mv         a0, a5
                  lwu          a5, 198(sp)
                  lb           a0, 757(sp)
                  and          a5, a2, a5
                  lbu          a5, 279(sp)
                  lw           t0, -1058(sp)
                  sraiw        t0, t0, 14
                  remw         a5, t0, s11
                  mulhsu       s11, s11, s11
                  lbu          s11, -423(sp) #end riscv_hazard_instr_stream_11
                  la           a1, region_1+1495 #start load_store_instr_stream_1
                  la           a0, region_0+781 #start load_store_instr_stream_0
                  sb           s0, -56(a0)
                  lb           s5, -310(a1)
                  lh           ra, -41(a0)
                  sb           a3, -26(a0)
                  lw           t0, 417(a1)
                  lwu          zero, 73(a1)
                  ld           a3, -639(a1)
                  lh           s3, 21(a0)
                  lhu          a2, 251(a1)
                  lbu          s4, 32(a0)
                  lb           s7, -731(a1)
                  lh           sp, -23(a0)
                  sb           a6, -64(a0)
                  lhu          t2, -777(a1)
                  lb           t3, -558(a1)
                  lbu          s10, 22(a0)
                  lb           zero, 64(a0)
                  lb           a4, -16(a1) #end load_store_instr_stream_1
                  sb           t3, -50(a0) #end load_store_instr_stream_0
                  la           s0, region_1+154 #start riscv_hazard_instr_stream_14
                  lb           t6, 49(s0)
                  c.or         a2, a2
                  c.li         a2, -1
                  lw           t3, 34(s0)
                  sh           a6, -28(s0)
                  c.addi       t3, 7
                  lbu          t3, -60(s0)
                  sraiw        t6, a2, 6
                  lbu          a7, -8(s0)
                  div          a2, a6, a7
                  lb           t6, 15(s0)
                  csrrci       t0, 0x340, 0
                  lbu          a7, -55(s0)
                  lhu          t0, -14(s0)
                  sb           t3, 7(s0)
                  slliw        a2, a7, 23
                  lbu          a6, -44(s0)
                  sb           t6, 15(s0)
                  sd           t3, 62(s0)
                  addw         t6, t3, a7
                  sb           t0, 3(s0)
                  lb           t0, 57(s0)
                  mulh         a7, t6, a7
                  lb           t6, -20(s0)
                  lb           t0, 51(s0)
                  c.addi       t0, 24
                  c.sub        a2, a2
                  lhu          t6, -34(s0)
                  csrrw        a6, 0x340, t0
                  sb           a7, 25(s0)
                  sb           a7, -62(s0)
                  lw           a2, 62(s0)
                  sb           a7, 11(s0)
                  c.addi       a2, 23
                  slliw        t3, t0, 2
                  lb           t0, -37(s0)
                  xori         t3, t3, 1998
                  mul          a6, t3, a2
                  lb           t0, -13(s0)
                  xori         a6, a2, 161
                  lhu          a2, 50(s0) #end riscv_hazard_instr_stream_14
                  la           a4, region_0+449 #start load_store_instr_stream_1
                  sh           s0, 11(a4)
                  la           s7, region_1+35 #start load_store_instr_stream_0
                  lb           tp, 10(a4)
                  lbu          a6, 547(s7)
                  sb           t1, 14(a4)
                  lbu          s2, 2(a4)
                  lbu          a0, 1730(s7)
                  lbu          gp, 1354(s7)
                  lh           a0, 1439(s7)
                  lb           s5, 1852(s7)
                  sb           t0, 1840(s7)
                  sb           gp, 202(s7)
                  sb           a5, 494(s7)
                  sb           s11, 1346(s7)
                  lbu          a2, 10(a4) #end load_store_instr_stream_1
                  lbu          zero, 142(s7) #end load_store_instr_stream_0
                  la           sp, region_0+1229 #start riscv_load_store_hazard_instr_stream_5
                  lh           tp, -47(sp)
                  lbu          a3, -8(sp)
                  sb           s11, -23(sp)
                  sh           s1, -47(sp)
                  lb           s11, -47(sp)
                  lw           t6, -33(sp)
                  lbu          t0, -33(sp)
                  fence
                  lh           s7, -33(sp)
                  lbu          s8, 37(sp)
                  sh           s7, 33(sp)
                  sb           s1, 33(sp)
                  lb           s2, 33(sp)
                  sb           s10, 12(sp)
                  sh           a1, 55(sp)
                  csrrs        s3, 0x340, a7
                  sb           ra, -60(sp) #end riscv_load_store_hazard_instr_stream_5
                  la           ra, region_1+1760 #start load_store_instr_stream_3
                  la           a0, region_1+1421 #start load_store_instr_stream_2
                  la           t3, region_1+1195 #start load_store_instr_stream_4
                  la           t6, region_1+1011 #start load_store_instr_stream_1
                  lb           s4, -71(t3)
                  sw           t4, 28(ra)
                  lb           s7, -43(ra)
                  sb           s4, -232(t3)
                  la           a1, region_1+1009 #start load_store_instr_stream_0
                  lw           sp, -461(a1)
                  sh           s1, -181(t3)
                  lb           s3, -47(ra)
                  sh           t2, -853(a1)
                  lbu          s9, -180(t3)
                  lb           s2, -112(t3)
                  ld           s3, 29(t3)
                  lh           s3, 42(ra)
                  sb           zero, 46(a0)
                  sb           s2, 754(t6)
                  lbu          zero, -39(a0)
                  lbu          t5, 955(a1)
                  sb           a2, 32(a0)
                  lh           s11, 267(t6)
                  lbu          a2, 116(t3)
                  sd           s0, -61(a0)
                  lbu          a3, -320(a1)
                  lwu          s5, 837(t6)
                  lw           sp, 225(t3)
                  lbu          t0, 876(t6)
                  sb           zero, 159(t3)
                  lbu          zero, -33(ra)
                  lbu          s7, 30(t3) #end load_store_instr_stream_4
                  lbu          gp, -31(ra)
                  sh           gp, -22(ra) #end load_store_instr_stream_3
                  sb           s3, -518(a1)
                  lb           s10, 298(t6)
                  sw           a3, 273(t6) #end load_store_instr_stream_1
                  sb           sp, -17(a0) #end load_store_instr_stream_2
                  lbu          zero, 436(a1) #end load_store_instr_stream_0
                  la           s0, region_1+1711 #start riscv_load_store_rand_instr_stream_5
                  slti         gp, zero, 139
                  lw           s8, -35(s0)
                  sb           a3, 11(s0)
                  sb           a4, -16(s0)
                  sb           t2, -14(s0)
                  csrrc        s3, 0x340, t2
                  srai         tp, s1, 50
                  ori          s11, a2, 1883
                  sltu         s2, s0, t6
                  sraw         s5, s3, s10
                  sb           a3, -2(s0)
                  auipc        s2, 42998
                  lw           ra, -19(s0)
                  srai         s3, a7, 48
                  sb           s9, 18(s0)
                  c.sub        a1, a3
                  sb           s7, 3(s0)
                  sltu         a6, t6, s11
                  slti         a5, s3, 1193
                  nop
                  csrrsi       s10, 0x340, 29
                  divu         t0, s2, t2
                  auipc        t1, 963328
                  xor          a6, a4, s2
                  c.andi       a1, -1
                  sw           s2, -43(s0)
                  addw         s8, s2, t0
                  lbu          ra, 50(s0)
                  csrrsi       a1, 0x340, 0
                  srai         s11, s10, 62
                  c.or         a5, a0
                  lbu          t5, 44(s0)
                  mulw         s7, s10, a4
                  xori         s9, a2, -792
                  lbu          t0, -45(s0)
                  lbu          t3, 4(s0)
                  sb           s5, 12(s0) #end riscv_load_store_rand_instr_stream_5
                  la           a6, region_0+851 #start load_store_instr_stream_3
                  la           a3, region_0+176 #start load_store_instr_stream_1
                  la           tp, region_0+1204 #start load_store_instr_stream_4
                  la           s0, region_0+220 #start load_store_instr_stream_0
                  la           a7, region_0+1181 #start load_store_instr_stream_2
                  lb           s4, -49(tp)
                  lb           t3, 44(a6)
                  lbu          s7, 21(a3)
                  lbu          t5, -64(a3)
                  ld           s3, 51(a7)
                  lbu          gp, -25(tp)
                  lhu          s11, 3(a6)
                  lb           s9, 14(s0)
                  sb           s6, -1(tp)
                  sb           gp, -33(a3)
                  lbu          t2, 50(a6)
                  sh           zero, 249(a7)
                  c.lw         a5, 8(s0)
                  lbu          a0, 33(tp)
                  lbu          a0, 33(tp)
                  lb           t2, 9(s0)
                  lb           a5, -29(a3)
                  lhu          a4, -9(a6)
                  lbu          s4, 61(tp)
                  lbu          s2, -1(s0)
                  lbu          a5, -248(a7)
                  lbu          t6, 17(a3)
                  sb           a7, 61(tp) #end load_store_instr_stream_4
                  sb           t3, 3(a3)
                  lbu          t0, 253(a7)
                  sw           a5, 8(a3)
                  lh           s5, 20(a3)
                  lbu          s9, -7(s0)
                  lbu          a4, -22(a3)
                  lb           t1, -58(a3) #end load_store_instr_stream_1
                  sh           s0, -145(a7)
                  lwu          t3, -29(a7) #end load_store_instr_stream_2
                  lbu          s11, 10(a6) #end load_store_instr_stream_3
                  lh           a2, 14(s0) #end load_store_instr_stream_0
                  la           sp, region_1+1307 #start riscv_hazard_instr_stream_6
                  lb           s11, 4(sp)
                  lbu          s5, -64(sp)
                  c.xor        a2, a2
                  lb           tp, 14(sp)
                  sw           a2, 29(sp)
                  lb           s5, -1(sp)
                  sh           a7, 33(sp)
                  csrrci       a7, 0x340, 0
                  sb           gp, 22(sp)
                  csrrwi       gp, 0x340, 24
                  lbu          s11, 18(sp)
                  sb           tp, 35(sp)
                  sh           gp, 43(sp)
                  lw           gp, -51(sp)
                  ld           a2, 5(sp)
                  c.nop
                  lb           s5, 18(sp)
                  xori         tp, tp, -1301
                  lb           s11, 20(sp)
                  lhu          s11, -51(sp)
                  divw         a7, s5, a2
                  lbu          s5, 31(sp)
                  lh           s5, -29(sp)
                  lbu          tp, 54(sp)
                  c.addw       a2, a2
                  csrrsi       gp, 0x340, 0
                  fence
                  lbu          s11, 0(sp)
                  sub          a7, gp, s5
                  c.or         a2, a2
                  fence
                  lbu          a2, -54(sp)
                  sb           a2, -16(sp)
                  lb           a2, -34(sp)
                  ld           s11, -11(sp) #end riscv_hazard_instr_stream_6
                  addi         t2, zero, -3 #init loop 1 counter
                  c.addw       a2, a2
                  c.addiw      a7, -1
                  c.andi       a5, 27
                  mulh         s4, s8, t4
                  mulh         t6, s0, s4
                  addi         gp, zero, -11 #init loop 1 limit
sub_4_67_1_t:     c.xor        a4, a4
                  addi         t2, t2, -4 #update loop 1 counter
                  addi         a1, zero, 5 #init loop 0 counter
                  addi         s2, s4, -16
                  c.and        a3, a4
                  remw         s7, a4, t6
                  addi         zero, zero, 0 #init loop 0 limit
sub_4_67_0_t:     andi         t5, s0, 1046
                  addi         a1, a1, -5 #update loop 0 counter
                  c.beqz       a1, sub_4_67_0_t #branch for loop 0
                  mulhsu       a0, s8, s11
                  .4byte 0x00100073 # ebreak
                  bne          t2, gp, sub_4_67_1_t #branch for loop 1
                  auipc        sp, 643626
                  addi         t1, zero, 7 #init loop 0 counter
                  sll          a4, t3, t5
                  mulhu        t5, t3, s3
                  divuw        s8, s4, gp
                  csrrw        sp, 0x340, a4
                  c.lui        a7, 19
                  addi         s2, zero, -9 #init loop 0 limit
                  csrrsi       a1, 0x340, 31
                  c.srai       a3, 29
                  nop
                  nop
sub_4_69_0_t:     or           s9, sp, a5
                  sub          a7, a1, a5
                  slti         tp, s3, 1944
                  addi         t1, t1, -8 #update loop 0 counter
                  slti         zero, tp, 1473
                  c.addi16sp   sp, -16
                  csrrwi       s3, 0x340, 7
                  beq          t1, s2, sub_4_69_0_t #branch for loop 0
                  divw         a1, s0, s10
sub_4_22:         jal          s5, 1f
0:                c.j          26f
1:                jal          ra, 23f
2:                jal          t0, 16f
3:                jal          a2, 15f
4:                c.j          21f
5:                c.j          9f
6:                jal          t1, 17f
7:                jal          ra, 2b
8:                c.j          18f
9:                jal          ra, 10f
10:               jal          sp, 22f
11:               c.j          27f
12:               jal          ra, 14f
13:               c.j          24f
14:               c.j          13b
15:               jal          a5, 25f
16:               c.j          5b
17:               jal          t1, 3b
18:               c.j          11b
19:               jal          ra, 8b
20:               c.j          6b
21:               jal          s8, 20b
22:               jal          t1, 4b
23:               jal          s10, 7b
24:               jal          t5, 19b
25:               jal          ra, 0b
26:               c.j          12b
27:               c.j          28f
28:               subw         tp, s4, s11
sub_4_20:         jal          s5, 19f
0:                c.j          8f
1:                c.j          26f
2:                jal          ra, 22f
3:                jal          ra, 2b
4:                c.j          23f
5:                jal          ra, 18f
6:                c.j          5b
7:                c.j          14f
8:                jal          ra, 10f
9:                jal          t1, 3b
10:               c.j          4b
11:               c.j          0b
12:               c.j          17f
13:               c.j          28f
14:               c.j          15f
15:               c.j          24f
16:               jal          a7, 12b
17:               jal          ra, 27f
18:               jal          t1, 16b
19:               jal          ra, 25f
20:               jal          t1, 7b
21:               jal          ra, 6b
22:               jal          ra, 1b
23:               c.j          21b
24:               c.j          13b
25:               c.j          9b
26:               jal          s3, 11b
27:               c.j          20b
28:               remw         s7, t0, s5
                  la           sp, region_1+1011 #start riscv_load_store_rand_instr_stream_9
                  lb           a0, -526(sp)
                  lhu          s4, 447(sp)
                  sb           t3, -698(sp)
                  remu         s4, zero, s3
                  lw           a0, 473(sp)
                  lh           t0, 31(sp)
                  c.and        a4, a1
                  lbu          a2, -182(sp)
                  slt          t1, zero, s7
                  lb           a7, 874(sp)
                  rem          s8, s0, a6
                  sw           s3, 593(sp)
                  sll          t2, a3, s10
                  c.nop
                  sraiw        s3, s2, 11
                  c.srli       s0, 7
                  sraiw        gp, t6, 11
                  slt          a3, a6, t6
                  c.or         a2, a2
                  sh           t0, 431(sp)
                  lb           s2, -155(sp)
                  srlw         zero, s6, s9
                  sw           s7, 593(sp)
                  mulw         a6, s3, s0
                  lh           t2, -707(sp)
                  csrrc        s3, 0x340, ra
                  csrrs        a0, 0x340, s0
                  sb           tp, 288(sp)
                  lhu          a3, -953(sp)
                  add          s9, s7, s11
                  lb           gp, 206(sp)
                  sw           s0, 449(sp)
                  sllw         t1, t3, s9
                  c.nop
                  xor          a4, s0, t6
                  mul          tp, t5, s7
                  sb           ra, -455(sp)
                  lbu          a6, -742(sp) #end riscv_load_store_rand_instr_stream_9
                  la           s0, region_0+1358 #start riscv_hazard_instr_stream_4
                  rem          a6, s8, a6
                  sll          s3, s3, s9
                  lbu          s8, -2(s0)
                  sh           s3, 0(s0)
                  lb           a2, -1(s0)
                  lb           a2, -3(s0)
                  c.subw       a2, a2
                  lb           s8, 3(s0)
                  mulhu        a2, s8, t1
                  sb           a2, 6(s0)
                  lbu          a6, -7(s0)
                  lbu          s9, -15(s0)
                  sh           s8, -6(s0)
                  sb           t1, 15(s0)
                  c.addiw      t1, -1
                  slti         t1, a2, 1179
                  subw         a2, a6, a6
                  c.andi       a2, 25
                  lhu          s3, -16(s0)
                  lbu          s8, -3(s0)
                  add          s3, s3, t1
                  lh           s9, -16(s0)
                  sh           t1, -2(s0)
                  c.or         a2, a2
                  c.addiw      a6, -1
                  fence
                  xori         a2, a2, 551
                  slt          s9, a2, s9
                  sb           s9, 0(s0)
                  lb           a2, 16(s0)
                  lb           s8, -8(s0)
                  lbu          s9, 3(s0)
                  csrrsi       a6, 0x340, 0
                  slli         s9, a6, 5
                  sh           a6, 16(s0)
                  sub          s8, t1, t1
                  c.srai       a2, 4
                  div          a2, s3, a6
                  lhu          t1, -4(s0)
                  srl          s8, s9, s8
                  lbu          a2, -5(s0)
                  c.addw       a2, a2
                  lb           s3, -10(s0)
                  csrrs        s3, 0x340, a2
                  c.andi       a2, -1
                  lbu          s3, -11(s0)
                  lbu          a2, -6(s0)
                  lb           s9, 3(s0)
                  lwu          s9, 2(s0) #end riscv_hazard_instr_stream_4
                  la           t5, region_1+127 #start load_store_instr_stream_2
                  la           t3, region_1+417 #start load_store_instr_stream_3
                  la           s3, region_1+372 #start load_store_instr_stream_1
                  lbu          a5, 12(s3)
                  lbu          s5, 1350(t3)
                  lb           t2, -3(s3)
                  lhu          a1, 219(t3)
                  sb           s5, -144(t3)
                  lh           gp, -8(s3)
                  la           s11, region_1+1418 #start load_store_instr_stream_0
                  sd           tp, -322(s11)
                  lb           s0, 455(t3)
                  sh           a2, -2(s3)
                  lbu          t6, 59(t5)
                  lh           ra, -14(s3)
                  lb           a7, 139(t3)
                  lb           s7, 154(t5)
                  lh           zero, -209(t3)
                  lhu          zero, 396(s11)
                  lbu          t1, -123(s11)
                  lw           zero, -158(s11)
                  lh           a6, -301(t3)
                  lbu          a4, -74(t3)
                  sb           s11, -10(t5)
                  lb           s10, -8(s3)
                  lbu          tp, -46(t5)
                  lb           a1, -735(s11)
                  sb           tp, -5(s3)
                  lhu          s4, -37(t5)
                  lbu          a2, 1437(t3)
                  lhu          a0, -10(s3)
                  lb           s7, 1390(t3) #end load_store_instr_stream_3
                  sw           a1, 93(t5) #end load_store_instr_stream_2
                  sb           t1, -11(s3) #end load_store_instr_stream_1
                  lb           a0, -1159(s11) #end load_store_instr_stream_0
                  la           a5, region_1+1779 #start riscv_load_store_rand_instr_stream_1
                  divu         zero, t1, s11
                  sb           a5, 52(a5)
                  sd           tp, -3(a5)
                  remuw        t1, t0, t0
                  lwu          a4, -19(a5)
                  xor          s10, t6, zero
                  c.andi       a1, 23
                  sw           gp, 21(a5)
                  c.mv         t1, gp
                  lbu          a0, -20(a5)
                  auipc        s5, 472161
                  lhu          t5, 51(a5)
                  lb           a3, -9(a5)
                  lb           t5, 63(a5)
                  lh           s2, 3(a5)
                  sh           s3, 35(a5)
                  sub          zero, s6, t0
                  sb           a0, -12(a5)
                  lb           s3, 2(a5)
                  lhu          a0, 57(a5)
                  remu         s11, s0, sp
                  lbu          s9, -5(a5)
                  lbu          t6, -4(a5)
                  div          t6, s8, s5
                  c.andi       s0, 7
                  lbu          t3, 18(a5)
                  lb           gp, 45(a5)
                  lbu          a7, -54(a5)
                  lb           a2, 1(a5)
                  sb           a4, 32(a5)
                  xor          t5, t0, t0
                  lb           tp, -53(a5)
                  c.lui        a4, 5
                  sh           s0, 23(a5)
                  sb           s7, 39(a5)
                  lb           a7, 6(a5)
                  mulh         t3, tp, t5
                  lhu          a3, -17(a5)
                  sraiw        t6, sp, 12
                  lbu          tp, -34(a5)
                  lbu          a4, 7(a5) #end riscv_load_store_rand_instr_stream_1
                  la           sp, region_0+148 #start riscv_load_store_hazard_instr_stream_11
                  sb           s2, -45(sp)
                  srlw         s7, t5, s0
                  lbu          ra, -45(sp)
                  sub          a4, s3, t0
                  remw         s3, s6, a6
                  lb           a1, -28(sp)
                  lwu          t3, -44(sp)
                  c.mv         s3, t4
                  lbu          t2, -19(sp)
                  c.lwsp       s5, 16(sp)
                  c.lwsp       a2, 16(sp)
                  sb           tp, 13(sp)
                  lb           ra, 13(sp)
                  lb           s10, 13(sp) #end riscv_load_store_hazard_instr_stream_11
                  la           ra, region_0+1304 #start load_store_instr_stream_1
                  lb           a2, 10(ra)
                  lbu          a3, 13(ra)
                  la           t5, region_1+1116 #start load_store_instr_stream_0
                  lhu          a0, -4(ra)
                  lb           t3, 15(ra)
                  lb           a2, 6(t5)
                  sh           t2, 20(t5)
                  lw           a5, 36(t5)
                  lh           s10, 6(ra)
                  lb           t2, -11(ra)
                  sb           s3, -5(ra)
                  lb           s7, 2(t5)
                  lbu          zero, -14(ra)
                  lb           s2, -43(t5)
                  sb           s5, 2(ra)
                  lb           t0, 29(t5)
                  ld           s8, 36(t5)
                  lb           a6, -13(ra) #end load_store_instr_stream_1
                  ld           gp, -44(t5)
                  sb           a5, 45(t5) #end load_store_instr_stream_0
                  la           s0, region_0+1058 #start riscv_load_store_rand_instr_stream_2
                  lb           t6, -29(s0)
                  sb           s7, 33(s0)
                  lbu          zero, -1(s0)
                  lbu          s5, -37(s0)
                  lbu          t5, -28(s0)
                  lbu          a7, 45(s0)
                  sub          t0, s7, s10
                  srl          s10, tp, tp
                  c.lui        s2, 11
                  sb           s2, 41(s0)
                  lbu          s10, -37(s0)
                  lb           tp, -20(s0)
                  lb           s9, -43(s0)
                  c.or         a2, a0
                  ori          a5, a0, 183
                  lbu          gp, -11(s0)
                  lhu          a5, 4(s0)
                  lb           sp, 60(s0)
                  ori          a0, a1, 1711
                  remuw        t3, s8, a4
                  lb           t6, -52(s0)
                  divw         t3, t0, gp
                  lw           a3, -54(s0)
                  c.sub        a5, a4
                  srlw         ra, s7, a3
                  sb           s9, 63(s0)
                  c.andi       a5, -1
                  lbu          a4, 1(s0)
                  andi         t0, sp, 232
                  lbu          a3, 1(s0)
                  lb           s11, 50(s0)
                  sb           a2, -64(s0)
                  sb           t3, 43(s0)
                  lbu          a1, -39(s0)
                  lbu          s10, 7(s0) #end riscv_load_store_rand_instr_stream_2
                  la           s11, region_1+1962 #start load_store_instr_stream_0
                  la           a2, region_0+1608 #start load_store_instr_stream_1
                  lwu          gp, 30(s11)
                  lb           a0, 21(a2)
                  lhu          s0, -18(a2)
                  lw           a3, 22(s11)
                  lbu          t1, 19(s11)
                  lbu          gp, 17(a2)
                  lb           s8, 22(s11)
                  lb           t1, -13(a2)
                  lbu          a1, -33(s11)
                  lb           s0, -42(a2) #end load_store_instr_stream_1
                  lbu          s10, -29(s11) #end load_store_instr_stream_0
                  addi         sp, zero, -5 #init loop 1 counter
                  c.subw       a2, a5
                  sllw         a6, tp, s0
                  c.li         s8, 1
                  addi         a5, zero, 16 #init loop 1 limit
sub_4_70_1_t:     divw         s0, a3, gp
                  addi         sp, sp, 7 #update loop 1 counter
                  divuw        a2, s7, tp
                  addi         a0, zero, 7 #init loop 0 counter
                  divuw        t1, a1, a1
                  c.addiw      tp, 29
                  addi         s2, zero, -16 #init loop 0 limit
                  csrrci       s5, 0x340, 4
                  sraw         a1, t2, t1
                  sraiw        t0, zero, 5
                  csrrci       t1, 0x340, 10
sub_4_70_0_t:     c.xor        a4, a4
                  remu         s4, s1, gp
                  divuw        a7, s7, a5
                  mulhu        s10, t0, t1
                  addi         a0, a0, -5 #update loop 0 counter
                  subw         a6, s7, t6
                  bge          a0, s2, sub_4_70_0_t #branch for loop 0
                  c.andi       a4, 4
                  sltiu        s8, s6, 1180
                  nop
                  srl          a3, s9, sp
                  bne          sp, a5, sub_4_70_1_t #branch for loop 1
                  csrrwi       s3, 0x340, 21
                  la           a5, region_1+1138 #start riscv_load_store_rand_instr_stream_8
                  lh           t6, 228(a5)
                  lbu          s10, 6(a5)
                  lbu          t5, -125(a5)
                  remuw        s8, t3, t4
                  lb           s8, 217(a5)
                  andi         t0, s10, 403
                  and          s8, t5, s6
                  sb           a4, -185(a5)
                  lbu          s10, -234(a5)
                  lbu          s0, -185(a5)
                  lbu          s11, 25(a5)
                  andi         a4, a1, 824
                  lb           s9, 140(a5)
                  lbu          a7, -127(a5)
                  remuw        a7, t5, s5
                  lhu          t2, 162(a5)
                  lb           zero, 118(a5)
                  lbu          ra, -185(a5)
                  mulhu        t0, ra, gp
                  remuw        s9, t5, t0
                  lb           s5, 41(a5)
                  auipc        s10, 600257
                  c.addw       a2, a5
                  divu         t6, sp, s7
                  xori         s8, s8, 1794
                  lb           s3, -165(a5)
                  sb           s8, -159(a5)
                  lb           s2, 162(a5)
                  lbu          t1, -71(a5)
                  lwu          s0, 230(a5)
                  c.subw       a2, a1
                  sh           s4, 174(a5)
                  fence
                  lbu          a3, 37(a5)
                  lh           s5, -62(a5)
                  lb           a0, -71(a5)
                  sb           s1, -172(a5)
                  ori          t3, s3, -231
                  lbu          tp, -123(a5)
                  lbu          a2, -150(a5)
                  andi         s11, s10, -1129
                  sb           s3, -47(a5)
                  xori         t6, a2, -2038
                  c.sub        a0, a1
                  srli         gp, a7, 29
                  andi         t5, s3, 113
                  lui          t2, 532170
                  lbu          t1, -44(a5) #end riscv_load_store_rand_instr_stream_8
                  addi         s3, zero, 5 #init loop 0 counter
                  or           s7, a7, a1
                  sraw         s10, t1, a7
                  remu         s8, sp, s1
                  fence
                  c.mv         t5, s8
                  c.xor        a3, a2
                  c.subw       a2, a3
                  addi         s0, zero, -14 #init loop 0 limit
                  c.slli       t0, 18
sub_4_66_0_t:     addw         t6, s6, t3
                  rem          a1, a1, a7
                  sltiu        a1, gp, -2023
                  addi         s3, s3, -1 #update loop 0 counter
                  csrrci       a1, 0x340, 0
                  subw         a2, t0, t6
                  addw         a1, gp, s9
                  mulh         a4, s5, s1
                  remuw        gp, a7, t2
                  csrrc        t6, 0x340, gp
                  slliw        a3, s4, 2
                  slti         s7, t4, 1702
                  ori          zero, zero, 684
                  beq          s3, s0, sub_4_66_0_t #branch for loop 0
                  divw         a2, s3, s9
                  la           sp, region_0+397 #start riscv_load_store_hazard_instr_stream_9
                  lbu          t1, -12(sp)
                  lbu          s0, -10(sp)
                  lb           s10, -7(sp)
                  lbu          s3, -7(sp)
                  sb           s4, -14(sp)
                  lb           s0, -14(sp)
                  sb           sp, -14(sp)
                  sb           s0, 1(sp)
                  divu         s5, s0, t0
                  sb           t6, -6(sp)
                  fence.i
                  lbu          t2, -15(sp)
                  ld           s4, -13(sp)
                  sb           s6, -12(sp)
                  mulw         tp, t3, tp
                  lh           s5, 9(sp)
                  sltiu        a1, a6, 24
                  lbu          gp, 12(sp) #end riscv_load_store_hazard_instr_stream_9
                  la           sp, region_0+178 #start riscv_load_store_rand_instr_stream_12
                  .4byte 0x00100073 # ebreak
                  mulh         a4, t5, s2
                  csrrs        a2, 0x340, zero
                  mul          s3, zero, a7
                  ld           t6, 198(sp)
                  csrrwi       s9, 0x340, 23
                  csrrw        t2, 0x340, s4
                  lbu          a0, 147(sp)
                  remu         a5, s1, t3
                  c.andi       a5, 18
                  or           gp, a7, zero
                  c.andi       a5, 12
                  lh           t5, 182(sp)
                  addiw        zero, t2, 974
                  lbu          s4, 235(sp)
                  .4byte 0x00100073 # ebreak
                  srliw        s5, a7, 11
                  csrrs        a0, 0x340, s2
                  nop
                  sb           s4, -9(sp)
                  sd           a6, 214(sp)
                  sb           zero, 39(sp)
                  sb           t0, -68(sp)
                  mulh         zero, s10, s11
                  subw         a3, t3, sp
                  sb           t4, 199(sp)
                  sd           a5, 222(sp)
                  srai         t1, tp, 6
                  c.srli       a5, 12
                  csrrsi       a5, 0x340, 0
                  sraw         a0, t6, a6
                  c.nop
                  mulw         a4, tp, a2
                  c.addiw      a3, -1
                  lh           gp, 174(sp)
                  c.sub        s0, a4
                  sb           a3, -37(sp)
                  c.xor        a4, a3
                  divw         s8, s5, tp
                  sb           s5, -9(sp)
                  c.mv         s4, ra
                  c.addiw      t6, -1
                  lbu          a5, -28(sp) #end riscv_load_store_rand_instr_stream_12
                  la           t6, region_0+1956 #start load_store_instr_stream_1
                  lb           ra, -9(t6)
                  la           a1, region_1+42 #start load_store_instr_stream_0
                  sb           s6, -10(t6)
                  lbu          t0, 17(a1)
                  lbu          s3, 15(t6)
                  lbu          a2, 11(a1)
                  sw           t0, 2(a1)
                  sh           a0, 8(t6)
                  lbu          ra, 9(t6)
                  lhu          tp, 32(a1)
                  lb           s10, -3(t6) #end load_store_instr_stream_1
                  lb           s4, 31(a1) #end load_store_instr_stream_0
sub_4_27:         jal          s5, 3f
0:                jal          ra, 20f
1:                c.j          4f
2:                c.j          5f
3:                jal          ra, 25f
4:                c.j          26f
5:                jal          gp, 10f
6:                jal          ra, 21f
7:                jal          ra, 8f
8:                c.j          18f
9:                jal          s2, 7b
10:               jal          s10, 13f
11:               jal          ra, 9b
12:               c.j          16f
13:               c.j          1b
14:               c.j          19f
15:               jal          t1, 27f
16:               jal          ra, 6b
17:               jal          ra, 15b
18:               c.j          2b
19:               c.j          22f
20:               c.j          11b
21:               jal          ra, 14b
22:               c.j          0b
23:               jal          ra, 17b
24:               jal          t1, 28f
25:               jal          tp, 24b
26:               jal          ra, 23b
27:               jal          s10, 29f
28:               jal          t3, 12b
29:               addi         t0, zero, -114
                  la           a7, region_0+1228 #start load_store_instr_stream_1
                  la           t1, region_0+1892 #start load_store_instr_stream_0
                  la           t3, region_0+266 #start load_store_instr_stream_2
                  sb           s7, -137(t1)
                  sb           s8, 48(a7)
                  lbu          a5, -1725(t1)
                  lb           a0, 1084(t3)
                  lbu          s3, -1377(t1)
                  lb           ra, -1(a7)
                  sb           t3, -143(t1)
                  lbu          s7, 935(t3)
                  lbu          s4, -13(a7)
                  lb           s5, -126(t3)
                  lbu          ra, -331(t1)
                  sb           a3, 897(t3)
                  lw           s0, 1098(t3)
                  sb           a4, -1291(t1)
                  lb           tp, -265(t3)
                  sb           tp, 23(a7)
                  lb           a1, 53(t3)
                  sb           t5, 1379(t3)
                  lbu          s2, 1405(t3)
                  sh           tp, -1390(t1)
                  ld           s4, 12(a7)
                  lhu          s3, -156(t3) #end load_store_instr_stream_2
                  lbu          s3, -37(a7) #end load_store_instr_stream_1
                  lbu          s0, -295(t1) #end load_store_instr_stream_0
sub_4_21:         jal          s5, 14f
0:                c.j          6f
1:                c.j          8f
2:                c.j          11f
3:                jal          ra, 15f
4:                jal          t1, 10f
5:                c.j          1b
6:                c.j          12f
7:                jal          ra, 0b
8:                jal          ra, 13f
9:                c.j          2b
10:               jal          ra, 7b
11:               c.j          4b
12:               jal          s2, 3b
13:               jal          ra, 9b
14:               jal          ra, 5b
15:               sub          s9, a1, s4
sub_4_28:         jal          s5, 23f
0:                jal          ra, 1f
1:                jal          t1, 8f
2:                jal          t3, 19f
3:                jal          t1, 12f
4:                jal          s0, 16f
5:                jal          ra, 18f
6:                jal          ra, 4b
7:                jal          s2, 20f
8:                jal          ra, 6b
9:                jal          ra, 15f
10:               jal          t1, 24f
11:               jal          ra, 7b
12:               jal          ra, 22f
13:               jal          t1, 21f
14:               c.j          0b
15:               c.j          5b
16:               c.j          10b
17:               jal          t1, 13b
18:               jal          sp, 17b
19:               c.j          14b
20:               jal          ra, 25f
21:               jal          ra, 2b
22:               c.j          11b
23:               jal          s11, 3b
24:               jal          t1, 26f
25:               jal          ra, 9b
26:               divu         t0, gp, s3
sub_4_31:         jal          s5, 10f
0:                jal          ra, 12f
1:                jal          sp, 13f
2:                c.j          14f
3:                jal          ra, 7f
4:                c.j          1b
5:                c.j          9f
6:                c.j          11f
7:                c.j          2b
8:                jal          ra, 16f
9:                c.j          4b
10:               c.j          0b
11:               jal          t1, 5b
12:               c.j          6b
13:               jal          t1, 15f
14:               c.j          8b
15:               c.j          3b
16:               sraw         t0, s6, sp
                  la           s7, region_0+1118 #start riscv_hazard_instr_stream_9
                  auipc        s10, 170705
                  remu         s10, s10, a3
                  mulhu        s10, s10, t0
                  lhu          s10, -252(s7)
                  fence.i
                  sb           a2, -282(s7)
                  lh           a2, -1072(s7)
                  sb           s10, -516(s7)
                  lbu          a4, -8(s7)
                  remu         a3, a4, tp
                  divw         a3, tp, a4
                  lb           a2, -617(s7)
                  sraiw        t0, t0, 9
                  mulhsu       s10, t0, t0
                  lb           t0, -883(s7)
                  c.li         tp, 25
                  c.srli       a4, 8
                  addiw        a3, a3, 817
                  mulw         a3, a4, a2
                  lhu          a2, -924(s7)
                  lbu          a2, -981(s7)
                  srai         a3, a3, 62
                  remw         a2, s10, tp
                  c.and        a3, a3
                  lb           t0, 718(s7)
                  remu         a4, a4, a2
                  sd           a3, 90(s7)
                  sb           tp, -333(s7)
                  lhu          a3, 656(s7) #end riscv_hazard_instr_stream_9
                  la           s8, region_0+506 #start load_store_instr_stream_1
                  la           t1, region_0+862 #start load_store_instr_stream_0
                  sh           ra, 4(s8)
                  lb           t3, 13(t1)
                  sb           s2, 64(t1)
                  la           a0, region_0+1940 #start load_store_instr_stream_2
                  c.lw         a2, 36(a0)
                  lbu          t6, -26(t1)
                  lbu          a5, -27(a0)
                  sb           s10, 2(s8)
                  lb           t3, -12(t1)
                  lbu          s0, -11(a0)
                  sb           s11, 16(a0)
                  lb           zero, -37(t1)
                  lb           a7, -1(a0)
                  sb           sp, 4(t1)
                  lb           a7, -4(a0)
                  lb           t2, 7(t1)
                  lb           a6, -37(t1)
                  sb           s4, 15(s8)
                  lwu          a7, 10(t1)
                  sb           s8, 0(s8)
                  lbu          ra, -52(a0) #end load_store_instr_stream_2
                  sb           s7, 12(s8) #end load_store_instr_stream_1
                  lwu          a2, 58(t1) #end load_store_instr_stream_0
                  la           t1, region_1+1060 #start riscv_hazard_instr_stream_2
                  c.addiw      t5, -1
                  c.or         a1, a1
                  srai         s4, s5, 33
                  sb           a1, 430(t1)
                  nop
                  sh           ra, 638(t1)
                  lbu          a1, 604(t1)
                  sw           ra, -216(t1)
                  ori          s5, a1, -187
                  lbu          s2, -1007(t1)
                  mulh         s4, ra, s2
                  sltu         s5, t5, a1
                  csrrc        t5, 0x340, a1
                  lb           s4, 365(t1)
                  lh           a1, -178(t1)
                  andi         t5, s5, 1495
                  or           s5, ra, s4
                  lui          s2, 813702
                  sw           s5, -24(t1)
                  lhu          t5, -810(t1)
                  sh           s5, 878(t1)
                  mulhu        s2, s2, a1
                  c.lui        s4, 22
                  fence.i
                  sll          a1, ra, t5
                  sb           t5, 429(t1)
                  lbu          s2, 617(t1) #end riscv_hazard_instr_stream_2
                  addi         ra, zero, 5 #init loop 0 counter
                  or           zero, a2, s5
                  c.xor        s0, a3
                  or           t2, s3, t3
                  addw         t6, gp, sp
                  addi         s8, zero, 8 #init loop 0 limit
                  andi         t0, sp, -840
sub_4_65_0_t:     remuw        s11, s2, t2
                  lui          a6, 752775
                  addi         ra, ra, 10 #update loop 0 counter
                  bltu         ra, s8, sub_4_65_0_t #branch for loop 0
                  mulh         t5, a2, sp
                  la           t5, region_0+139 #start riscv_hazard_instr_stream_8
                  csrrc        a2, 0x340, a0
                  lb           a0, -88(t5)
                  lbu          a0, -49(t5)
                  mulw         a5, a0, a0
                  sb           a0, 120(t5)
                  csrrwi       s4, 0x340, 24
                  sd           s4, 13(t5)
                  sb           a3, -64(t5)
                  sb           a3, 180(t5)
                  mulw         a3, t6, t6
                  lbu          s4, -46(t5)
                  csrrs        a3, 0x340, a2
                  auipc        a0, 799496
                  lb           a3, -57(t5)
                  lbu          a3, 156(t5)
                  lhu          a2, 157(t5)
                  lb           a0, 220(t5)
                  sb           a0, 60(t5)
                  c.addw       a3, a3
                  sw           a3, -103(t5)
                  csrrc        a5, 0x340, a0
                  xor          a3, a0, a5
                  divw         a5, a2, s4
                  div          a3, a3, s4
                  sltiu        a3, t6, 938
                  c.srli       a2, 13
                  sb           s4, 152(t5)
                  xor          s4, s4, a2
                  lb           s4, 145(t5)
                  lhu          a5, 49(t5)
                  c.xor        a0, a5
                  c.srai       a3, 15
                  lb           s4, 42(t5)
                  lhu          a3, 159(t5) #end riscv_hazard_instr_stream_8
                  addi         a5, zero, -4 #init loop 0 counter
                  mul          a2, t4, s11
                  c.mv         s4, t2
                  srliw        a7, s6, 11
                  addi         sp, zero, 18 #init loop 0 limit
                  divu         s5, ra, sp
                  mulh         t5, a4, tp
                  c.lui        gp, 5
                  c.and        a3, a2
sub_4_74_0_t:     auipc        gp, 829556
                  sltu         s0, a1, s10
                  c.add        a6, a2
                  c.slli       gp, 27
                  addi         a5, a5, 7 #update loop 0 counter
                  c.addiw      a6, 0
                  xori         s3, s10, -558
                  c.addi       a2, -1
                  csrrci       t1, 0x340, 9
                  c.or         a2, a4
                  subw         a1, s5, t0
                  bltu         a5, sp, sub_4_74_0_t #branch for loop 0
                  sraw         gp, t3, s11
                  la           sp, region_1+1655 #start riscv_hazard_instr_stream_15
                  lbu          s5, 14(sp)
                  csrrw        s10, 0x340, s7
                  xori         s0, ra, 1925
                  remu         ra, s0, s0
                  addi         a0, s10, -1780
                  mul          a0, a0, s7
                  lbu          a0, -14(sp)
                  ld           s10, 9(sp)
                  srliw        a0, a0, 30
                  c.ebreak;c.nop;
                  sh           ra, 9(sp)
                  lb           ra, 6(sp)
                  csrrsi       s7, 0x340, 0
                  lbu          ra, 13(sp)
                  lbu          s5, -12(sp)
                  c.ebreak;c.nop;
                  or           a0, a0, a0
                  lbu          s10, 10(sp)
                  lb           s0, -10(sp)
                  lbu          ra, -16(sp)
                  lbu          s0, 0(sp)
                  c.xor        s0, a0
                  lhu          ra, 11(sp)
                  mulhu        s10, a0, s5
                  fence
                  sh           s10, 7(sp)
                  sltu         s7, s0, s7
                  c.lui        s10, 30
                  xori         ra, s0, 712
                  c.add        a0, s5
                  srlw         s5, s10, a0
                  lh           a0, 7(sp)
                  lwu          a0, 1(sp)
                  sb           s7, 0(sp)
                  lbu          s7, 7(sp)
                  lhu          s10, 15(sp)
                  lb           s0, -1(sp)
                  csrrsi       ra, 0x340, 0
                  lbu          s10, 13(sp)
                  sb           s10, 10(sp)
                  lwu          ra, 1(sp)
                  lb           ra, -8(sp)
                  c.addi       a0, -1
                  xori         s5, s7, 1432
                  slti         a0, s0, 1056
                  lw           ra, -15(sp)
                  sra          s5, s5, s5
                  sb           ra, -14(sp)
                  mul          s10, s10, s7
                  sh           s7, 5(sp)
                  sraiw        s10, s0, 4
                  sb           a0, 12(sp)
                  c.nop
                  sllw         ra, a0, s5
                  or           s10, ra, s10
                  sb           ra, -7(sp)
                  lbu          a0, 2(sp) #end riscv_hazard_instr_stream_15
                  la           tp, region_0+481 #start load_store_instr_stream_1
                  sb           s0, 6(tp)
                  la           s11, region_1+1500 #start load_store_instr_stream_0
                  lb           a7, 29(s11)
                  sb           s0, -5(tp)
                  sb           a5, -52(s11)
                  sw           t3, 15(tp)
                  lb           a2, 5(s11)
                  sb           s10, 0(tp)
                  lb           gp, -57(s11)
                  lbu          a4, -14(tp)
                  lh           s9, 28(s11)
                  sb           s7, -3(tp)
                  sb           s3, -6(tp)
                  lbu          t0, -4(tp)
                  sb           s1, -63(s11)
                  sb           s2, -14(tp)
                  sh           s4, -3(tp) #end load_store_instr_stream_1
                  lb           s2, 43(s11) #end load_store_instr_stream_0
sub_4_23:         jal          s5, 5f
0:                c.j          4f
1:                c.j          6f
2:                c.j          7f
3:                c.j          0b
4:                jal          s7, 9f
5:                c.j          13f
6:                jal          ra, 3b
7:                c.j          8f
8:                c.j          1b
9:                c.j          14f
10:               jal          ra, 2b
11:               c.j          10b
12:               c.j          15f
13:               c.j          11b
14:               c.j          12b
15:               xor          a6, t0, s8
                  la           a6, region_1+651 #start riscv_load_store_rand_instr_stream_11
                  lhu          s5, 27(a6)
                  lb           t3, -57(a6)
                  sb           s2, 61(a6)
                  nop
                  lhu          ra, 43(a6)
                  sb           t2, 4(a6)
                  remu         s9, s2, a1
                  lb           s2, -42(a6)
                  sb           t4, 47(a6)
                  sb           a1, -24(a6)
                  sraiw        a3, t6, 23
                  sb           tp, -55(a6)
                  sb           a4, -36(a6)
                  andi         t5, s7, -559
                  sllw         a7, a6, s1
                  lbu          ra, -52(a6)
                  andi         tp, t6, 1850
                  mulhu        s9, s6, a1
                  c.lui        t1, 25
                  sh           t5, 39(a6)
                  sb           s8, -2(a6)
                  xori         s4, s4, 88
                  lb           s5, 46(a6)
                  sd           a1, -11(a6)
                  lb           t3, 33(a6)
                  mulw         s4, s1, s6
                  lb           t6, -1(a6)
                  lbu          t3, 4(a6)
                  lb           a7, 2(a6)
                  auipc        a0, 907566
                  remw         a2, a6, s4
                  srli         gp, s10, 45
                  c.mv         a3, s4
                  sb           a0, -32(a6)
                  lbu          t1, -29(a6)
                  c.addw       s0, a0
                  lb           t6, 0(a6)
                  sh           a3, -53(a6)
                  c.subw       a3, a2
                  lb           a4, -49(a6)
                  lbu          s9, -13(a6)
                  srliw        s11, a1, 30
                  lh           s0, 47(a6) #end riscv_load_store_rand_instr_stream_11
                  la           s11, region_1+1596 #start riscv_load_store_rand_instr_stream_7
                  sb           a2, -15(s11)
                  lbu          a6, -5(s11)
                  srli         a0, t6, 59
                  c.addi16sp   sp, -16
                  mulh         a0, s4, s3
                  addiw        s2, s7, 328
                  lb           gp, 9(s11)
                  lbu          zero, 16(s11)
                  sh           t0, -10(s11)
                  mulhsu       a0, gp, t0
                  div          t3, sp, t1
                  lhu          a1, 10(s11)
                  lbu          t6, -1(s11)
                  auipc        s0, 433667
                  lbu          a5, 9(s11)
                  lhu          t2, 4(s11)
                  lhu          t6, -12(s11)
                  subw         s2, a1, s0
                  lb           ra, -15(s11)
                  lbu          t0, -10(s11)
                  c.nop
                  lh           tp, -10(s11)
                  lbu          a0, 11(s11)
                  lb           tp, 11(s11)
                  lb           a4, -3(s11)
                  sb           sp, -15(s11)
                  c.addiw      s0, 8
                  ld           ra, -12(s11)
                  sb           a5, 7(s11)
                  mulhsu       s7, s9, s3
                  c.nop
                  sb           a7, 5(s11)
                  andi         t1, s10, 1663
                  lbu          s7, 15(s11)
                  sb           zero, 7(s11)
                  divuw        t3, s11, gp
                  lbu          s0, 6(s11)
                  lbu          a3, -7(s11)
                  c.subw       a5, a5
                  sraw         a2, t4, s7
                  sh           zero, 16(s11)
                  sb           s7, 11(s11)
                  lbu          s3, 7(s11)
                  andi         sp, s0, -1105
                  lb           a2, -10(s11)
                  lbu          a0, 12(s11) #end riscv_load_store_rand_instr_stream_7
                  la           ra, region_0+61 #start load_store_instr_stream_1
                  lwu          a1, 1323(ra)
                  la           a7, region_0+854 #start load_store_instr_stream_0
                  lbu          a6, 1744(ra)
                  lbu          gp, -61(a7)
                  lbu          a0, 53(a7)
                  lbu          tp, 1863(ra)
                  sb           tp, -9(a7)
                  sb           t5, 1532(ra)
                  lb           s3, 1726(ra)
                  sh           s5, 48(a7)
                  lh           s10, 1017(ra)
                  lb           t5, -47(a7)
                  lbu          s10, 887(ra) #end load_store_instr_stream_1
                  sb           t5, 26(a7) #end load_store_instr_stream_0
                  la           sp, region_1+1361 #start riscv_load_store_hazard_instr_stream_2
                  lbu          a6, 22(sp)
                  remw         a7, a1, a5
                  lb           t5, 40(sp)
                  sb           s0, 13(sp)
                  csrrwi       ra, 0x340, 22
                  lb           t1, 13(sp)
                  lw           s4, 63(sp)
                  sh           s5, 63(sp)
                  lbu          a2, -46(sp)
                  sb           a3, -62(sp)
                  sb           t2, -62(sp)
                  lbu          s2, -62(sp)
                  sb           zero, -62(sp)
                  lbu          s9, -62(sp)
                  sb           ra, -10(sp)
                  lb           a3, -10(sp)
                  lbu          gp, -10(sp)
                  lb           s3, -54(sp)
                  xori         t2, s11, -1187
                  sb           t4, -2(sp) #end riscv_load_store_hazard_instr_stream_2
                  la           s0, region_1+1594 #start load_store_instr_stream_0
                  la           a4, region_1+1241 #start load_store_instr_stream_1
                  lb           t3, -13(s0)
                  sh           s6, 136(s0)
                  lh           s9, 579(a4)
                  lb           a6, -89(s0)
                  sw           s1, 163(a4)
                  lbu          s2, 194(s0)
                  lbu          a2, -424(a4)
                  sb           sp, 231(s0)
                  lbu          t2, -223(s0)
                  sh           tp, -74(s0)
                  lbu          t0, 182(a4)
                  lb           s10, 44(s0)
                  sw           s0, 118(s0)
                  sb           s10, 357(a4)
                  lb           a3, 553(a4) #end load_store_instr_stream_1
                  lb           s4, -249(s0) #end load_store_instr_stream_0
                  la           a7, region_1+1675 #start load_store_instr_stream_1
                  la           s7, region_0+1440 #start load_store_instr_stream_0
                  lhu          a4, -874(s7)
                  sb           t2, -55(a7)
                  lbu          a3, -745(s7)
                  lh           s11, -25(a7)
                  lbu          a2, -865(s7)
                  lhu          sp, 484(s7)
                  lbu          t3, -26(a7)
                  sb           a5, -759(s7)
                  lh           s8, -370(s7)
                  lh           t2, -41(a7)
                  lbu          t2, -46(a7)
                  lbu          ra, 38(a7) #end load_store_instr_stream_1
                  lbu          a3, -20(s7)
                  lb           s8, 481(s7) #end load_store_instr_stream_0
                  la           t2, region_0+256 #start riscv_load_store_hazard_instr_stream_7
                  lb           t5, 806(t2)
                  lb           s4, 806(t2)
                  lb           a3, 806(t2)
                  lb           t0, 169(t2)
                  sh           s1, 106(t2)
                  lb           s8, 723(t2)
                  lb           s2, 1569(t2)
                  lb           a2, 1569(t2)
                  lbu          t1, 891(t2)
                  lb           s11, 891(t2)
                  ld           a3, 520(t2)
                  lb           t6, 520(t2)
                  div          s8, a1, t1
                  lbu          gp, 1562(t2)
                  lbu          a6, 810(t2)
                  lbu          a1, 810(t2)
                  lhu          s2, 810(t2) #end riscv_load_store_hazard_instr_stream_7
                  la           a5, region_0+638 #start riscv_hazard_instr_stream_13
                  sra          a2, sp, a0
                  remw         a0, a2, a1
                  sb           a0, 14(a5)
                  lbu          sp, -7(a5)
                  c.add        a0, s11
                  lui          a0, 281327
                  fence
                  sh           t6, -16(a5)
                  c.and        a0, a2
                  slliw        s11, a1, 5
                  c.mv         a1, a2
                  c.srai       a1, 24
                  lbu          sp, -1(a5)
                  sra          t6, t6, a2
                  lbu          a1, 6(a5)
                  slti         a1, t6, 1786
                  divuw        sp, a0, sp
                  lb           a1, 11(a5)
                  c.ebreak;c.nop;
                  c.addi       a1, -1
                  xor          a0, a0, a0
                  sw           a2, -10(a5)
                  .4byte 0x00100073 # ebreak
                  sll          a0, t6, t6
                  sh           a1, 16(a5)
                  lbu          a0, 13(a5)
                  lhu          a0, -8(a5)
                  lb           a0, 11(a5)
                  sb           sp, -4(a5)
                  sll          a2, s11, a0
                  lb           sp, -7(a5)
                  remu         sp, sp, a0
                  addw         a1, s11, a0
                  div          t6, t6, a1
                  c.add        t6, a0
                  remu         a2, s11, a0
                  lbu          a2, -7(a5)
                  sb           a0, -10(a5)
                  mulhsu       a1, t6, t6
                  lw           a2, -10(a5)
                  c.mv         a1, sp
                  sb           a1, 5(a5)
                  sb           a0, -4(a5)
                  c.lui        s11, 18
                  divuw        t6, a0, sp
                  lbu          sp, 9(a5)
                  lb           a0, -15(a5)
                  lbu          sp, -8(a5)
                  rem          a2, a2, a2
                  csrrs        t6, 0x340, t6
                  lb           t6, 0(a5)
                  sh           a0, 8(a5)
                  sll          a2, t6, a0
                  lbu          a0, 8(a5)
                  sb           t6, -6(a5) #end riscv_hazard_instr_stream_13
                  addi         a0, zero, 10 #init loop 1 counter
                  fence
                  xori         t0, s7, 1340
                  addi         t3, zero, -20 #init loop 1 limit
sub_4_64_1_t:     c.subw       a1, a4
                  c.srai       a5, 7
                  addi         a0, a0, -10 #update loop 1 counter
                  addi         t2, zero, 7 #init loop 0 counter
                  slti         t6, s2, -1309
                  c.addi16sp   sp, 240
                  c.addw       a4, a2
                  addi         a7, zero, 3 #init loop 0 limit
sub_4_64_0_t:     addw         zero, a1, s10
                  csrrci       ra, 0x340, 28
                  addi         t2, t2, -1 #update loop 0 counter
                  mulhsu       zero, s9, a6
                  bgeu         t2, a7, sub_4_64_0_t #branch for loop 0
                  c.or         a3, s0
                  csrrw        t0, 0x340, a0
                  c.addi       a2, 29
                  beq          a0, t3, sub_4_64_1_t #branch for loop 1
                  c.addi16sp   sp, 448
                  la           sp, region_0+93 #start riscv_load_store_hazard_instr_stream_12
                  lb           t1, 104(sp)
                  lb           t5, -86(sp)
                  sh           a5, 143(sp)
                  lhu          t6, 143(sp)
                  lw           t1, 79(sp)
                  c.or         a1, a4
                  sh           a2, 173(sp)
                  lh           a6, 173(sp)
                  lhu          s3, 173(sp)
                  c.ebreak;c.nop;
                  sb           s11, 75(sp)
                  lbu          s0, -81(sp)
                  lh           a1, -81(sp)
                  lbu          s7, 54(sp)
                  sw           sp, -93(sp)
                  lb           tp, -36(sp)
                  lbu          s5, -36(sp)
                  sb           ra, -36(sp) #end riscv_load_store_hazard_instr_stream_12
                  la           a0, region_1+1126 #start load_store_instr_stream_1
                  ld           a4, 106(a0)
                  la           s4, region_1+1664 #start load_store_instr_stream_3
                  la           sp, region_1+1650 #start load_store_instr_stream_0
                  la           a3, region_1+1574 #start load_store_instr_stream_4
                  lh           s10, -482(s4)
                  lh           s11, -988(a3)
                  la           s9, region_1+400 #start load_store_instr_stream_2
                  sb           t6, 7(a0)
                  sw           s2, 238(a0)
                  sb           a3, -68(s9)
                  lbu          a5, -39(sp)
                  lbu          a1, -1470(a3)
                  lb           a1, 429(s9)
                  sb           zero, -237(a3)
                  lbu          t2, 31(sp)
                  sb           t3, -231(a3)
                  lb           t0, -1287(s4)
                  sb           t0, 179(s9)
                  ld           s0, 154(a0)
                  sb           a7, 79(s9)
                  lhu          s5, 52(sp)
                  lb           a4, 1235(s9)
                  lb           a1, -58(s9)
                  lbu          zero, -207(a0)
                  lb           t5, 7(sp)
                  lb           zero, 330(s4)
                  lbu          s10, 369(a3)
                  lb           a6, -215(a0)
                  sb           a2, 322(s4)
                  lhu          s2, 2(s9)
                  lbu          s3, -33(sp)
                  lb           s3, 1535(s9)
                  ld           s7, -50(sp)
                  lb           tp, -112(a0)
                  sw           a6, 2(sp)
                  lw           a6, 1196(s9)
                  lb           tp, -287(a3)
                  lb           t5, -333(s4)
                  sb           a1, -1575(s4)
                  lb           t3, -1437(a3)
                  lb           t2, -231(a0)
                  lbu          ra, -1359(s4)
                  sw           s1, 282(a3) #end load_store_instr_stream_4
                  lhu          gp, -1134(s4) #end load_store_instr_stream_3
                  lb           a2, 58(sp)
                  sh           a6, -122(s9) #end load_store_instr_stream_2
                  sb           s0, 130(a0) #end load_store_instr_stream_1
                  lb           s3, -31(sp) #end load_store_instr_stream_0
                  la           sp, region_1+264 #start riscv_load_store_hazard_instr_stream_10
                  lbu          a5, 31(sp)
                  sb           t3, 31(sp)
                  sb           s5, 31(sp)
                  lb           a7, 31(sp)
                  csrrsi       tp, 0x340, 0
                  sb           s7, 31(sp)
                  lbu          t0, 31(sp)
                  lb           a6, 31(sp)
                  lb           a7, 31(sp)
                  subw         s9, s0, a2
                  lb           a0, 31(sp)
                  lbu          a6, 31(sp)
                  lb           s3, 31(sp)
                  lb           s8, 31(sp)
                  slt          a7, t0, t4
                  c.andi       a0, 1
                  c.xor        a0, a0
                  lbu          tp, 31(sp)
                  lb           t2, 31(sp)
                  lbu          s8, 31(sp)
                  sb           zero, 31(sp)
                  lbu          a4, 31(sp)
                  sb           t5, 31(sp)
                  lbu          t0, 31(sp)
                  divw         t5, a5, s2
                  srai         s0, s1, 40
                  lbu          a0, 31(sp) #end riscv_load_store_hazard_instr_stream_10
                  la           sp, region_1+299 #start riscv_hazard_instr_stream_10
                  c.lui        a3, 17
                  ld           a6, 85(sp)
                  srliw        s2, zero, 18
                  addw         s8, a3, t6
                  ori          s2, s8, 2015
                  ld           a6, 189(sp)
                  sh           t6, -157(sp)
                  sw           t6, 1257(sp)
                  lbu          a6, 1305(sp)
                  or           a6, a6, zero
                  sra          t6, a3, s8
                  lbu          s8, 636(sp)
                  sra          a6, s2, a3
                  sb           zero, 951(sp)
                  sltu         s8, t6, s2
                  srlw         a6, a6, a6
                  lb           a3, -68(sp)
                  sb           a6, -157(sp)
                  mulhu        t6, a3, a6
                  lb           a3, 832(sp)
                  remw         zero, t6, zero
                  lh           s2, 71(sp)
                  lb           a6, 1450(sp)
                  lb           s2, 670(sp)
                  srli         s2, s8, 39
                  lh           a6, 1397(sp)
                  sw           s8, -159(sp)
                  lhu          a6, 1259(sp)
                  slli         a3, a3, 56
                  sh           a3, 1403(sp)
                  lb           zero, 308(sp)
                  lbu          a3, 97(sp)
                  sra          zero, t6, s2
                  lwu          a6, 1437(sp)
                  sb           a3, 1023(sp)
                  fence
                  lb           s2, 824(sp)
                  lb           s8, 1298(sp)
                  sw           zero, 393(sp)
                  addi         s8, a6, 205
                  sllw         s2, s8, s8
                  lbu          a3, 1408(sp)
                  lw           zero, 1393(sp) #end riscv_hazard_instr_stream_10
                  la           s11, region_0+1865 #start riscv_load_store_rand_instr_stream_15
                  c.xor        a0, a0
                  addi         s3, zero, 785
                  lbu          s5, -139(s11)
                  divuw        t0, s5, s3
                  lb           t1, -78(s11)
                  sraw         s4, s8, a6
                  lbu          a1, -62(s11)
                  sb           a6, -6(s11)
                  lb           a5, -127(s11)
                  lbu          s4, -234(s11)
                  andi         zero, t2, 315
                  lbu          a0, -153(s11)
                  c.or         a0, a2
                  c.mv         a7, s8
                  sb           s7, -139(s11)
                  lb           s4, 116(s11)
                  srlw         s2, s9, s11
                  lb           sp, -112(s11)
                  lbu          a1, 86(s11)
                  lbu          t2, -140(s11)
                  or           t5, t6, s1
                  divuw        s2, s6, s8
                  lb           s5, 123(s11)
                  addiw        t2, t6, -389
                  lbu          zero, -238(s11)
                  c.srai       a3, 26
                  lb           zero, -27(s11)
                  lh           s2, -225(s11)
                  lbu          a7, 74(s11)
                  lbu          a0, -8(s11) #end riscv_load_store_rand_instr_stream_15
sub_4_26:         jal          s5, 4f
0:                jal          a4, 8f
1:                jal          t1, 2f
2:                jal          s8, 0b
3:                c.j          7f
4:                jal          ra, 6f
5:                c.j          3b
6:                jal          ra, 10f
7:                c.j          1b
8:                jal          t1, 11f
9:                jal          t1, 5b
10:               c.j          9b
11:               c.addiw      gp, 8
sub_4_19:         jal          s5, 1f
0:                c.j          11f
1:                jal          t0, 2f
2:                jal          ra, 6f
3:                jal          ra, 9f
4:                c.j          5f
5:                jal          ra, 13f
6:                c.j          3b
7:                c.j          0b
8:                jal          ra, 4b
9:                c.j          10f
10:               c.j          12f
11:               c.j          8b
12:               c.j          7b
13:               srli         a1, t2, 6
                  la           t2, region_0+685 #start load_store_instr_stream_3
                  la           s4, region_0+384 #start load_store_instr_stream_0
                  la           a2, region_0+948 #start load_store_instr_stream_2
                  la           s5, region_0+1760 #start load_store_instr_stream_1
                  lbu          t1, -1341(s5)
                  sb           a7, -23(t2)
                  sh           a5, -264(a2)
                  sb           s7, 231(s4)
                  lb           a6, 623(a2)
                  lb           s9, 0(t2)
                  sb           t2, -1442(s5)
                  sh           s7, -150(s4)
                  lbu          t3, -1593(s5)
                  lb           s10, -216(t2)
                  lb           a7, -199(t2)
                  lh           a4, -714(s5)
                  lb           t3, -31(s4)
                  lbu          a6, -538(a2)
                  sh           t2, -506(s5)
                  lh           a4, 212(s4)
                  sh           a1, -284(a2)
                  sb           t5, 703(a2)
                  sb           sp, -154(s5)
                  sh           a2, 107(t2)
                  lh           zero, -78(s4)
                  lh           t6, -1464(s5)
                  lb           a1, 24(t2)
                  lbu          s8, 821(a2)
                  lh           s7, -73(t2)
                  sh           s1, 258(a2) #end load_store_instr_stream_2
                  lb           s7, -1496(s5) #end load_store_instr_stream_1
                  lb           a4, -234(t2)
                  lb           a3, -36(t2) #end load_store_instr_stream_3
                  sw           a2, 140(s4) #end load_store_instr_stream_0
                  la           a5, region_0+1129 #start riscv_load_store_rand_instr_stream_6
                  lb           tp, -8(a5)
                  lh           s10, 11(a5)
                  sh           s3, -5(a5)
                  srlw         s3, a2, gp
                  c.srli       a1, 22
                  lhu          s2, -15(a5)
                  lb           t3, -9(a5)
                  c.mv         s11, a3
                  c.srai       s0, 17
                  lb           a0, -16(a5)
                  .4byte 0x00100073 # ebreak
                  ori          gp, t4, -453
                  c.li         s0, 22
                  lui          s7, 805088
                  lh           s7, 5(a5)
                  lh           a1, 5(a5)
                  lb           s5, 12(a5)
                  mulh         s4, ra, a0
                  lb           a4, -4(a5)
                  lbu          a4, 0(a5)
                  c.mv         a6, s9
                  csrrw        s11, 0x340, ra
                  lbu          t6, 16(a5)
                  slliw        a6, a5, 8
                  slli         t0, t3, 13
                  sb           t0, 16(a5)
                  csrrw        s2, 0x340, t5
                  c.nop
                  c.mv         t2, a3
                  sb           a3, 5(a5)
                  lbu          t1, -1(a5)
                  lbu          sp, -2(a5)
                  lbu          a0, -8(a5)
                  lb           a2, -11(a5)
                  addw         s7, a3, t6
                  sd           s3, -9(a5)
                  csrrc        ra, 0x340, t4
                  srli         t1, s4, 59
                  csrrsi       a0, 0x340, 0
                  sh           s0, 1(a5)
                  c.ebreak;c.nop;
                  sw           a1, 3(a5)
                  csrrwi       a4, 0x340, 23
                  sh           t0, 11(a5)
                  lbu          t5, 11(a5)
                  mul          t3, a0, gp
                  lb           a7, -12(a5)
                  lh           s2, 5(a5)
                  lb           s11, -8(a5)
                  c.li         s2, -1
                  sb           s10, -3(a5)
                  sd           t4, -1(a5) #end riscv_load_store_rand_instr_stream_6
                  la           tp, region_1+897 #start riscv_load_store_hazard_instr_stream_1
                  csrrc        s5, 0x340, sp
                  sra          s5, s4, s7
                  lbu          sp, 0(tp)
                  sb           t5, 0(tp)
                  sb           a2, 12(tp)
                  sb           a2, 12(tp)
                  .4byte 0x00100073 # ebreak
                  lbu          a5, -52(tp)
                  lbu          a0, 2(tp)
                  sb           s9, 2(tp)
                  sb           a7, 22(tp)
                  sllw         a0, t5, s9
                  sb           s7, -16(tp)
                  lb           t0, 43(tp)
                  lh           s7, 43(tp) #end riscv_load_store_hazard_instr_stream_1
                  la           sp, region_0+1519 #start riscv_load_store_hazard_instr_stream_14
                  lb           t1, 15(sp)
                  lb           gp, 15(sp)
                  c.ebreak;c.nop;
                  lbu          ra, 15(sp)
                  lb           a4, 15(sp)
                  lbu          a7, 16(sp)
                  lbu          zero, 9(sp)
                  lbu          t1, 3(sp)
                  lh           s5, 3(sp)
                  lb           t3, 0(sp)
                  slti         s0, a0, 1574
                  lb           t6, 14(sp)
                  lb           s0, -8(sp)
                  lbu          t2, -8(sp)
                  sb           s2, 16(sp)
                  lbu          s7, 4(sp)
                  lb           s9, 4(sp)
                  lbu          s2, 4(sp)
                  lw           s2, 1(sp)
                  sb           t2, -4(sp)
                  lb           a3, -12(sp)
                  lb           t5, -14(sp) #end riscv_load_store_hazard_instr_stream_14
                  la           a4, region_0+668 #start riscv_load_store_rand_instr_stream_4
                  lb           a0, -5(a4)
                  lb           t0, 1(a4)
                  lb           s2, 10(a4)
                  slli         s4, s3, 46
                  lw           t1, 8(a4)
                  lbu          t0, 9(a4)
                  csrrw        a3, 0x340, s6
                  lbu          a6, -14(a4)
                  lb           a7, 2(a4)
                  lbu          t3, 15(a4)
                  lb           a6, 13(a4)
                  sb           t3, -2(a4)
                  sb           tp, -9(a4)
                  slti         a3, s2, 493
                  div          zero, zero, a3
                  csrrci       a3, 0x340, 0
                  lh           a0, 10(a4)
                  csrrwi       s4, 0x340, 22
                  mulhsu       a3, zero, zero
                  c.li         s9, 20
                  lb           s2, 15(a4)
                  lhu          t5, -8(a4)
                  c.add        t0, a5
                  lbu          t5, -5(a4)
                  remw         s10, s8, a5
                  c.or         s0, a5
                  nop
                  lh           t6, -2(a4)
                  ori          s9, s3, 451
                  lwu          a2, -4(a4)
                  remuw        s10, a6, tp
                  csrrwi       s3, 0x340, 22
                  srai         zero, ra, 42
                  c.slli       s5, 6
                  c.add        s3, t5
                  sb           a5, -15(a4)
                  addi         t0, a2, -310
                  lw           s3, -8(a4) #end riscv_load_store_rand_instr_stream_4
sub_4_29:         jal          s5, 1f
0:                c.j          18f
1:                c.j          4f
2:                jal          ra, 8f
3:                c.j          20f
4:                c.j          14f
5:                jal          t0, 11f
6:                jal          s4, 19f
7:                c.j          2b
8:                jal          t1, 3b
9:                jal          ra, 17f
10:               jal          ra, 15f
11:               c.j          10b
12:               c.j          5b
13:               c.j          22f
14:               c.j          9b
15:               jal          ra, 21f
16:               jal          t1, 12b
17:               jal          ra, 0b
18:               jal          ra, 13b
19:               jal          gp, 16b
20:               c.j          6b
21:               c.j          23f
22:               jal          a1, 7b
23:               sra          t0, a1, t5
                  la           t5, region_1+64 #start load_store_instr_stream_1
                  la           a3, region_1+1827 #start load_store_instr_stream_0
                  lh           s9, -227(a3)
                  sh           t4, 154(t5)
                  sb           t4, 1(t5)
                  lbu          t0, -244(a3)
                  sb           a5, 36(t5)
                  lb           a7, -246(a3)
                  lb           s0, 39(t5)
                  sb           s10, 247(t5)
                  lbu          s7, 34(a3)
                  lbu          t3, -1(t5)
                  lw           t6, 132(t5)
                  lw           a4, -23(a3)
                  sh           s2, 35(a3)
                  lhu          tp, 142(t5)
                  lw           a6, 204(t5) #end load_store_instr_stream_1
                  sb           sp, -44(a3) #end load_store_instr_stream_0
                  la           t5, region_1+1025 #start load_store_instr_stream_1
                  la           s9, region_0+970 #start load_store_instr_stream_0
                  sb           a2, 121(t5)
                  lhu          a6, -64(s9)
                  lbu          sp, -174(t5)
                  lbu          t3, 19(s9)
                  lh           a3, -4(s9)
                  lb           s11, -21(s9)
                  sb           zero, 15(s9)
                  sb           s4, -20(s9)
                  lw           sp, 215(t5)
                  lbu          s3, 45(s9)
                  sb           s3, -39(t5)
                  sb           s5, 104(t5)
                  lb           sp, 3(s9)
                  lh           a5, -245(t5)
                  lw           s8, -81(t5)
                  lbu          s0, 124(t5) #end load_store_instr_stream_1
                  lb           tp, 55(s9)
                  sd           s10, -50(s9) #end load_store_instr_stream_0
sub_4_18:         jal          s5, 19f
0:                c.j          24f
1:                jal          ra, 0b
2:                jal          ra, 26f
3:                c.j          21f
4:                jal          s11, 8f
5:                jal          ra, 12f
6:                jal          ra, 13f
7:                c.j          15f
8:                c.j          25f
9:                jal          ra, 14f
10:               c.j          22f
11:               c.j          2b
12:               jal          s2, 28f
13:               jal          t1, 9b
14:               jal          ra, 20f
15:               c.j          17f
16:               jal          ra, 23f
17:               jal          sp, 10b
18:               c.j          4b
19:               jal          ra, 7b
20:               c.j          16b
21:               c.j          18b
22:               c.j          11b
23:               jal          a4, 1b
24:               c.j          29f
25:               jal          ra, 6b
26:               c.j          5b
27:               jal          s9, 3b
28:               jal          t1, 27b
29:               xor          a5, s8, s9
                  la           sp, region_0+491 #start riscv_load_store_rand_instr_stream_14
                  c.srai       a1, 3
                  sltiu        s3, s4, 950
                  slli         t2, t5, 11
                  c.srai       s0, 12
                  lbu          t0, -472(sp)
                  rem          zero, t0, s5
                  or           zero, t3, s1
                  xori         a3, zero, -731
                  c.addw       a3, s1
                  lb           s0, 1061(sp)
                  sb           t0, 1400(sp)
                  c.andi       a5, -1
                  lbu          s3, -156(sp)
                  auipc        s5, 597227
                  sraiw        s7, a5, 13
                  div          t3, sp, s1
                  fence.i
                  sll          t3, s6, t2
                  c.li         a3, 11
                  lwu          t5, 861(sp)
                  lh           s11, 179(sp)
                  lb           s10, 939(sp)
                  lbu          a3, 634(sp)
                  addiw        ra, a6, -468
                  sb           s0, -477(sp)
                  c.xor        a3, s0
                  divw         t6, a7, s11
                  lhu          a1, 1067(sp)
                  c.srli       s0, 12
                  sllw         a5, s6, t5
                  rem          zero, a5, s10
                  divw         a7, a4, s10
                  sb           sp, 374(sp)
                  sraiw        s7, t0, 14
                  sb           sp, -270(sp)
                  srl          t2, a4, s3
                  lbu          t2, -33(sp)
                  lb           s9, 792(sp) #end riscv_load_store_rand_instr_stream_14
                  la           s8, region_1+115 #start load_store_instr_stream_1
                  lhu          a2, -9(s8)
                  la           t1, region_0+1140 #start load_store_instr_stream_0
                  lbu          a6, 20(s8)
                  sb           t2, 27(s8)
                  lbu          a2, -24(t1)
                  sb           tp, -62(s8)
                  lb           t2, 21(s8)
                  sb           a6, 20(s8)
                  lbu          a3, 7(t1)
                  sb           gp, 41(s8)
                  lb           s11, 59(s8)
                  lwu          t6, 36(t1)
                  lh           a7, -3(s8) #end load_store_instr_stream_1
                  sh           s7, -30(t1)
                  sb           ra, -8(t1) #end load_store_instr_stream_0
                  addi         a4, zero, 10 #init loop 1 counter
                  c.srli       a2, 10
                  c.slli       a0, 18
                  addi         zero, zero, 0 #init loop 1 limit
sub_4_71_1_t:     sub          s2, t3, s11
                  csrrci       a5, 0x340, 0
                  c.li         t1, -1
                  csrrc        t1, 0x340, a4
                  addi         a4, a4, -5 #update loop 1 counter
                  xor          a2, s10, t0
                  addi         s10, zero, -9 #init loop 0 counter
                  divuw        s7, t6, a5
                  remuw        t0, s0, t6
                  c.xor        a1, a5
                  c.lui        s0, 31
                  sltu         gp, s10, s9
                  addi         s4, zero, 17 #init loop 0 limit
                  c.srai       a1, 8
sub_4_71_0_t:     rem          ra, a3, ra
                  sllw         a6, s11, s11
                  addi         s10, s10, 1 #update loop 0 counter
                  csrrw        s2, 0x340, s3
                  csrrc        a3, 0x340, s5
                  bltu         s10, s4, sub_4_71_0_t #branch for loop 0
                  csrrw        t5, 0x340, s2
                  andi         s3, t0, 1319
                  srl          ra, s3, a0
                  c.beqz       a4, sub_4_71_1_t #branch for loop 1
                  c.addw       s0, a2
                  la           sp, region_1+788 #start riscv_hazard_instr_stream_5
                  sb           s7, -187(sp)
                  remuw        t5, a3, s0
                  slti         a3, s0, 1791
                  c.subw       s0, a3
                  addi         s10, a4, 276
                  sllw         s10, a3, s0
                  c.mv         s0, s0
                  slt          s7, a3, a3
                  mulhu        s7, t5, a3
                  lb           s7, -17(sp)
                  csrrwi       s7, 0x340, 23
                  mulhsu       a3, s10, s10
                  lb           a4, 657(sp)
                  srliw        a4, s0, 23
                  lbu          s10, -184(sp)
                  add          a4, s0, a3
                  addiw        a4, t5, -1401
                  csrrci       s7, 0x340, 0
                  csrrci       t5, 0x340, 19
                  sb           s10, 129(sp)
                  c.swsp       a3, 108(sp)
                  sb           t5, -433(sp)
                  csrrc        s7, 0x340, s10
                  slti         t5, s10, 805
                  c.addi       s10, 1
                  lbu          t5, -733(sp)
                  mulhu        s7, t5, t5
                  divuw        s10, s10, a3
                  srli         s0, a3, 49
                  lb           a3, -358(sp)
                  c.xor        a3, a4
                  c.ebreak;c.nop;
                  sb           a4, 367(sp)
                  lbu          s10, -559(sp)
                  lb           s7, 299(sp)
                  sb           s0, 19(sp)
                  sra          t5, s0, s0
                  addw         s0, s0, a3
                  csrrwi       a4, 0x340, 24
                  sraiw        s7, a3, 1
                  divuw        s7, s10, s7
                  div          a4, s10, a4
                  add          s10, s10, a4
                  lb           t5, -138(sp)
                  lw           s10, 432(sp) #end riscv_hazard_instr_stream_5
sub_4_16:         jal          s5, 22f
0:                jal          ra, 30f
1:                c.j          10f
2:                c.j          11f
3:                jal          ra, 1b
4:                jal          ra, 18f
5:                c.j          27f
6:                c.j          5b
7:                jal          ra, 6b
8:                jal          sp, 21f
9:                jal          ra, 23f
10:               jal          ra, 0b
11:               c.j          4b
12:               jal          s2, 15f
13:               jal          ra, 17f
14:               c.j          25f
15:               jal          a2, 24f
16:               jal          s0, 14b
17:               jal          t1, 2b
18:               jal          ra, 3b
19:               jal          ra, 8b
20:               c.j          12b
21:               c.j          16b
22:               c.j          29f
23:               c.j          7b
24:               c.j          19b
25:               c.j          13b
26:               c.j          28f
27:               jal          gp, 26b
28:               c.j          20b
29:               c.j          9b
30:               c.li         a1, 5
                  la           sp, region_0+414 #start riscv_load_store_hazard_instr_stream_4
                  lbu          s2, 83(sp)
                  sh           s10, 12(sp)
                  divuw        a4, a2, a5
                  c.slli       t2, 12
                  lh           s5, -178(sp)
                  lbu          a2, -61(sp)
                  lh           t2, 112(sp)
                  sh           gp, 112(sp)
                  c.ebreak;c.nop;
                  lh           s5, 112(sp)
                  lhu          s10, 112(sp)
                  lb           s10, -164(sp)
                  lh           tp, -164(sp)
                  sh           tp, 32(sp)
                  c.lui        t5, 13
                  sh           a6, 32(sp)
                  lhu          t2, 32(sp)
                  divu         zero, a2, a7
                  lb           s10, -239(sp)
                  lb           t5, -243(sp)
                  lb           a4, -243(sp)
                  sb           a0, -32(sp)
                  lh           ra, -32(sp)
                  slliw        t1, ra, 9
                  sb           t6, -32(sp)
                  and          s10, a5, a1
                  lbu          a5, -32(sp) #end riscv_load_store_hazard_instr_stream_4
                  la           sp, region_0+675 #start riscv_hazard_instr_stream_7
                  c.or         a2, s0
                  sb           s0, 4(sp)
                  sltiu        a7, a7, 159
                  sh           s4, -1(sp)
                  divuw        a7, s0, a2
                  mulh         a3, s5, s4
                  srliw        a7, a7, 16
                  c.and        a2, a3
                  slt          s4, s5, s5
                  lb           a7, -6(sp)
                  sb           s5, 14(sp)
                  c.addiw      a7, -1
                  sltiu        s0, s5, 1371
                  c.addiw      s4, -1
                  lhu          a3, -15(sp)
                  addiw        s5, s0, -1318
                  sb           s0, -14(sp)
                  sraw         a2, s0, s4
                  sb           s5, 1(sp)
                  lbu          s5, 10(sp)
                  sb           s0, 6(sp)
                  divuw        a7, a3, s0
                  sraiw        s5, a7, 29
                  sb           a2, 15(sp)
                  slliw        s4, a7, 8
                  lhu          a2, 7(sp)
                  c.nop
                  lhu          s5, 13(sp)
                  lbu          a3, 2(sp)
                  csrrsi       s0, 0x340, 0
                  lb           a7, -6(sp)
                  srai         s5, a7, 53
                  lhu          s0, 15(sp)
                  slt          a7, s5, a7
                  srlw         s0, a7, a3
                  c.xor        s0, a3
                  sh           s4, 11(sp)
                  subw         s5, a2, s5
                  sraiw        a7, s0, 11
                  c.li         a3, -1
                  lb           s0, -2(sp) #end riscv_hazard_instr_stream_7
sub_4_25:         jal          s5, 28f
0:                jal          t1, 15f
1:                c.j          14f
2:                c.j          7f
3:                c.j          8f
4:                jal          t1, 0b
5:                c.j          21f
6:                c.j          17f
7:                jal          a3, 12f
8:                jal          t1, 20f
9:                c.j          26f
10:               c.j          23f
11:               c.j          25f
12:               c.j          3b
13:               jal          ra, 16f
14:               jal          t1, 13b
15:               jal          t1, 29f
16:               jal          gp, 4b
17:               c.j          5b
18:               c.j          22f
19:               c.j          10b
20:               jal          tp, 6b
21:               c.j          11b
22:               c.j          1b
23:               c.j          24f
24:               c.j          9b
25:               c.j          19b
26:               c.j          27f
27:               c.j          18b
28:               jal          tp, 2b
29:               div          s4, t3, s5
                  la           a1, region_1+1928 #start riscv_load_store_rand_instr_stream_3
                  c.add        ra, sp
                  sb           sp, -1068(a1)
                  and          s11, s7, s3
                  csrrc        s4, 0x340, s3
                  lhu          s7, -810(a1)
                  lh           t6, -968(a1)
                  lbu          s2, -270(a1)
                  c.andi       a2, -1
                  lhu          a3, -1576(a1)
                  sltu         t5, t3, a1
                  mulh         a7, a5, a2
                  sb           gp, -391(a1)
                  sw           s5, -1836(a1)
                  lbu          s0, -921(a1)
                  c.addw       a5, a4
                  csrrsi       a7, 0x340, 0
                  srliw        gp, s0, 29
                  srlw         zero, a4, a4
                  csrrw        a3, 0x340, s10
                  sb           s2, -656(a1)
                  lbu          zero, -354(a1)
                  slli         s11, s6, 7
                  sd           t6, -1248(a1)
                  lbu          t5, -155(a1)
                  lb           zero, -1377(a1)
                  lbu          zero, -1269(a1)
                  lhu          t3, -1324(a1)
                  fence.i
                  nop
                  sb           a3, -949(a1)
                  lb           s7, -1397(a1) #end riscv_load_store_rand_instr_stream_3
                  la           sp, region_1+528 #start riscv_load_store_hazard_instr_stream_15
                  lb           s5, -175(sp)
                  sb           s4, -175(sp)
                  lb           t1, -162(sp)
                  c.andi       a5, -1
                  c.lwsp       s11, 68(sp)
                  c.swsp       s11, 68(sp)
                  c.ebreak;c.nop;
                  divuw        s7, s5, t1
                  c.swsp       a0, 68(sp)
                  c.lwsp       t2, 68(sp)
                  lbu          s4, -181(sp)
                  lb           ra, -187(sp)
                  sb           a5, -221(sp)
                  sb           t2, -221(sp)
                  c.xor        a0, s1
                  sb           a1, -221(sp)
                  sb           s5, -221(sp)
                  lb           t2, -221(sp)
                  lbu          s9, -229(sp)
                  lbu          s4, -229(sp)
                  lb           a6, 90(sp) #end riscv_load_store_hazard_instr_stream_15
                  nop
                  auipc        a2, 576728
                  c.xor        a2, a0
                  csrrs        a3, 0x340, t3
                  bne          sp, a2, 21f
                  slt          sp, s3, ra
                  c.xor        a4, s0
                  csrrc        s2, 0x340, t0
                  bgeu         ra, s11, 26f
                  fence.i
                  remu         t6, s5, gp
                  c.subw       a2, s0
                  c.sub        a3, s0
                  sltiu        s11, tp, 1362
                  div          zero, t4, s10
                  c.addi       tp, -1
                  c.or         a3, s0
                  beq          a0, s1, 22f
                  c.addi16sp   sp, -16
                  subw         s10, t3, s0
                  mulhu        s10, t4, t5
21:               srl          s8, tp, a2
22:               c.subw       a5, a4
                  sraiw        zero, a2, 13
                  c.srli       a0, 16
                  c.beqz       a0, 32f
26:               addi         s10, a5, 704
                  bge          t2, tp, 47f
                  mulhu        gp, t2, a4
                  c.srli       a0, 24
                  remuw        a4, t3, t1
                  ori          a4, s10, 1465
32:               blt          s9, s1, 37f
                  or           s2, t5, a2
                  srliw        t0, s10, 23
                  csrrc        s0, 0x340, sp
                  bltu         t6, s9, 54f
37:               bltu         t3, ra, 55f
                  csrrw        t1, 0x340, s2
                  sraiw        ra, a5, 9
                  c.addiw      s9, -1
                  c.li         s4, 9
                  srai         gp, s2, 55
                  nop
                  fence.i
                  c.or         a3, a4
                  lui          s10, 286194
47:               c.li         a6, -1
                  c.bnez       a5, 64f
                  remu         a2, s4, t6
                  srlw         t1, t3, zero
                  bne          t2, s10, 64f
                  remuw        a1, s11, t0
                  c.slli       a5, 9
54:               sllw         s9, a7, s11
55:               addw         s0, s2, t4
                  c.addi16sp   sp, -16
                  bgeu         s10, t1, 75f
                  c.and        a1, a4
                  slt          a4, s5, zero
                  mulhsu       a7, gp, s5
                  mul          s8, s3, a4
                  add          s4, s11, t5
                  ori          s2, s11, -1702
64:               mul          a1, s0, s8
                  csrrc        a6, 0x340, sp
                  mulw         gp, s2, s2
                  bltu         t1, a3, 82f
                  mulhsu       s0, s3, s4
                  lui          s2, 248835
                  xori         t2, s2, 1950
                  c.beqz       a4, 85f
                  csrrwi       s9, 0x340, 3
                  srliw        s8, t3, 29
                  c.slli       s4, 1
75:               div          s4, a0, a5
                  c.and        a1, a3
                  fence.i
                  c.nop
                  mulh         a0, s11, s1
                  srli         s11, a4, 29
                  slti         a4, t5, 1921
82:               slliw        s9, s2, 15
                  divw         a7, s5, s11
                  c.addi16sp   sp, 464
85:               slt          s11, s3, a1
                  beq          a6, s8, 88f
                  bge          s0, s2, 95f
88:               sraiw        tp, t5, 28
                  .4byte 0x00100073 # ebreak
                  mulh         zero, a0, t2
                  c.srai       a0, 31
                  c.bnez       a4, 111f
                  csrrwi       a5, 0x340, 10
                  slt          zero, tp, s5
95:               slli         s11, t0, 20
                  nop
                  bltu         ra, zero, 106f
                  c.slli       ra, 25
                  c.srai       s0, 29
                  fence
                  mulh         s2, s1, s4
                  or           ra, s10, a7
                  mul          gp, a7, a3
                  c.addiw      a3, 1
                  sll          s7, a0, t3
106:              addw         a0, a5, s11
                  remw         s11, t4, zero
                  mul          a3, ra, a4
                  mulhu        s0, a0, a5
                  ori          ra, gp, -1479
111:              csrrw        t3, 0x340, t2
                  and          a2, a1, ra
                  c.slli       a1, 7
                  addi         a5, t3, 1398
                  c.addw       a2, s1
                  nop
                  ori          t5, a6, -167
                  sll          s7, s1, s1
                  beq          s10, t3, 126f
                  addiw        s0, s2, -1774
                  c.xor        a2, s0
                  andi         s3, s6, -642
                  auipc        s8, 707958
                  c.srai       a2, 5
                  srlw         s5, sp, s10
126:              csrrsi       a1, 0x340, 12
                  beq          t2, t5, 141f
                  lui          a7, 89976
                  sll          s3, zero, a2
                  nop
                  c.slli       t5, 26
                  or           s8, ra, gp
                  c.add        s0, s2
                  bgeu         a4, t0, 137f
                  c.addi16sp   sp, -16
                  beq          t2, a4, 148f
137:              andi         t6, a5, -1515
                  slliw        s4, t1, 22
                  srlw         s5, s10, t0
                  csrrwi       sp, 0x340, 20
141:              fence
                  xor          a7, s10, a5
                  mulw         s5, s9, zero
                  andi         t2, s7, 843
                  slli         t6, a5, 47
                  csrrci       gp, 0x340, 0
                  sub          s3, s2, s10
148:              bltu         s2, t3, 159f
                  mulhu        a2, zero, t1
                  c.and        a5, s0
                  divuw        t3, t5, s2
                  remw         t6, a1, s6
                  csrrci       tp, 0x340, 7
                  sraiw        s7, s0, 19
                  sub          s8, s9, t0
                  c.li         s5, -1
                  csrrci       a3, 0x340, 0
                  c.or         a1, a4
159:              srlw         s2, t4, a0
                  c.sub        a2, s0
                  c.nop
                  c.nop
                  sltu         s4, s7, s7
                  c.addiw      s7, -1
                  nop
                  c.bnez       a5, 186f
                  csrrwi       zero, 0x340, 30
                  c.addw       a2, a3
                  sllw         s9, s11, a0
                  sltiu        tp, t0, -1762
                  addi         s5, s5, -1723
                  csrrw        a5, 0x340, a3
                  csrrci       a2, 0x340, 23
                  csrrwi       s7, 0x340, 2
                  rem          sp, s7, t5
                  divw         zero, t3, a7
                  mulhu        a5, s7, a2
                  slliw        tp, t3, 7
                  sllw         a3, s6, a5
                  rem          tp, s1, s9
                  bne          t5, a6, 184f
                  mulhu        a3, a6, s10
                  blt          t3, t5, 197f
184:              csrrci       s0, 0x340, 0
                  sub          s4, t1, s4
186:              sll          a0, s3, t0
                  rem          a6, gp, a2
                  remw         s7, s3, s3
                  sraiw        a5, s6, 4
                  sltu         t2, zero, t4
                  csrrwi       t3, 0x340, 7
                  c.addi4spn   a5, sp, 400
                  ori          a6, t5, -1129
                  sra          a0, s0, a6
                  bltu         t6, t1, 201f
                  c.sub        a4, a3
197:              sraiw        t1, a7, 12
                  bltu         s0, a6, 212f
                  fence.i
                  csrrci       t5, 0x340, 0
201:              c.or         a5, a4
                  sllw         s10, a6, sp
                  sra          zero, s5, s0
                  c.addi       s9, -1
                  addw         s0, t1, s2
                  slliw        s8, a7, 7
                  divw         s0, t2, gp
                  c.nop
                  c.srai       a2, 20
                  rem          s8, t1, s3
                  slli         s3, s10, 26
212:              c.addi16sp   sp, 352
                  auipc        t2, 150641
                  addiw        s3, t2, -1808
                  blt          s0, zero, 227f
                  sltu         ra, s4, a7
                  srli         s11, t5, 4
                  bgeu         t5, t6, 232f
                  c.or         a4, a4
                  fence.i
                  andi         a4, gp, 1330
                  c.addw       a1, a2
                  c.beqz       a2, 225f
                  srliw        s5, a4, 24
225:              slliw        t5, s1, 17
                  xori         t0, s8, -1100
227:              csrrci       t3, 0x340, 0
                  sub          t2, a5, a0
                  bne          s2, a1, 232f
                  c.add        gp, a3
                  bgeu         t6, t2, 245f
232:              slt          a6, s6, s2
                  bgeu         a4, s1, 253f
                  andi         s5, zero, -1250
                  ori          s7, t3, 1534
                  sraw         s3, t1, a6
                  remw         s4, s1, a0
                  fence.i
                  c.srli       a0, 6
                  c.sub        s0, a4
                  sltiu        a4, s10, 932
                  .4byte 0x00100073 # ebreak
                  mul          t2, t3, a0
                  divu         a2, sp, s0
245:              mulw         s9, t2, s9
                  remw         tp, s10, s8
                  sra          ra, s8, a7
                  xor          t6, t2, a0
                  mulw         t2, a7, s5
                  srliw        ra, sp, 18
                  c.sub        a5, s0
                  subw         s3, s6, t4
253:              mul          a0, s7, a3
                  remuw        t6, a1, a6
                  mul          zero, zero, s0
                  rem          a7, t6, t5
                  addi         s9, tp, -115
                  and          s11, s8, a5
                  remuw        s11, t0, a5
                  sra          t5, s2, s1
                  mulhsu       t1, sp, a1
                  div          s2, s6, a3
                  remuw        s8, s7, ra
                  slliw        s2, ra, 13
                  csrrw        t1, 0x340, a4
                  slti         t3, t1, 1090
                  c.nop
                  bne          s8, s9, 274f
                  c.addi16sp   sp, -16
                  addi         s5, a6, -207
                  bge          gp, s6, 285f
                  fence.i
                  rem          s2, s9, s3
274:              sraw         s9, s10, a2
                  bgeu         a4, s7, 293f
                  and          a4, a5, s6
                  bge          a5, t0, 285f
                  csrrci       tp, 0x340, 1
                  blt          s4, ra, 286f
                  or           a7, ra, s8
                  beq          s4, s1, 299f
                  mulhu        ra, a0, a6
                  c.nop
                  bne          t4, t1, 286f
285:              slti         t2, s1, 13
286:              remu         s7, gp, gp
                  sltu         a0, a6, gp
                  la           a4, region_1+1252 #start load_store_instr_stream_1
                  la           a3, region_1+1263 #start load_store_instr_stream_4
                  la           s0, region_1+1038 #start load_store_instr_stream_3
                  la           gp, region_1+658 #start load_store_instr_stream_2
                  lhu          a2, -10(s0)
                  lw           s10, 10(gp)
                  sb           ra, 5(a4)
                  lb           a1, -13(gp)
                  lb           t1, -11(gp)
                  la           a6, region_1+482 #start load_store_instr_stream_0
                  sh           a2, 119(a3)
                  lhu          s8, 4(gp)
                  sb           s10, -15(a4)
                  lb           s3, -186(a3)
                  sw           gp, -2(s0)
                  lhu          s8, -6(a6)
                  lbu          a5, 9(gp)
                  sh           a4, -217(a3)
                  lb           zero, -5(a4)
                  sw           a4, 2(gp)
                  sb           s11, 11(s0)
                  lbu          s5, 9(gp)
                  sh           t4, 39(a3)
                  lb           t5, -9(a4)
                  lb           zero, 6(a3)
                  sb           s4, 1(gp) #end load_store_instr_stream_2
                  lb           t3, 5(s0)
                  sb           a2, -6(s0)
                  sb           zero, -60(a3)
                  lhu          a1, 14(s0)
                  lhu          s5, -1(a3)
                  sb           s4, 30(a3) #end load_store_instr_stream_4
                  sw           gp, -14(a6)
                  lb           a0, -9(a4)
                  lb           a1, 12(s0)
                  sb           s11, 11(a4)
                  sh           s11, 16(a6)
                  lbu          s4, -8(s0) #end load_store_instr_stream_3
                  sb           a4, -6(a4)
                  lbu          s2, -15(a4) #end load_store_instr_stream_1
                  lh           a0, 14(a6)
                  lh           a0, -12(a6) #end load_store_instr_stream_0
                  subw         a1, a2, a3
                  bge          a5, zero, 307f
                  c.add        s4, s0
                  remu         gp, a5, s4
                  c.add        s10, t4
293:              mulhsu       t6, t1, t0
                  srl          s2, s9, s6
                  csrrci       s4, 0x340, 0
                  c.addi       t5, -1
                  csrrwi       t1, 0x340, 10
                  c.beqz       a4, 312f
299:              mulhu        tp, t5, s4
                  c.srli       a4, 23
                  c.beqz       a2, 315f
                  lui          sp, 538415
                  ori          a2, tp, 352
                  addw         s8, a1, a0
                  .4byte 0x00100073 # ebreak
                  remu         a3, sp, s3
307:              bne          a2, s5, 325f
                  c.nop
                  bne          t3, s11, 311f
                  c.addi       s9, -1
311:              slt          gp, t2, t4
312:              or           t3, a2, s7
                  .4byte 0x00100073 # ebreak
                  c.andi       a0, -1
315:              c.addi16sp   sp, -16
                  sra          t6, t0, t4
                  c.bnez       s0, 329f
                  csrrw        t1, 0x340, s10
                  srli         a7, t2, 63
                  c.add        s4, s4
                  c.addi16sp   sp, 80
                  subw         t0, s7, t5
                  bgeu         zero, s7, 332f
                  c.xor        a3, s1
325:              csrrwi       s7, 0x340, 28
                  c.beqz       a3, 343f
                  sraiw        t1, sp, 18
                  xori         gp, t3, 1558
329:              csrrci       ra, 0x340, 31
                  andi         t6, s11, -2022
                  bltu         zero, s7, 350f
332:              srl          s9, a5, s3
                  c.addi4spn   a3, sp, 624
                  add          s4, t6, t0
                  c.addi16sp   sp, -16
                  srli         a5, zero, 30
                  c.lui        a6, 17
                  srli         a1, s3, 63
                  sub          t3, s7, t3
                  c.li         s9, -1
                  mulhu        a6, s7, a4
                  c.add        s7, a1
343:              xor          a5, ra, t6
                  csrrs        s4, 0x340, s0
                  div          t6, gp, s5
                  mulhu        tp, a1, gp
                  andi         s11, t1, -1078
                  csrrci       t2, 0x340, 5
                  c.addi4spn   a5, sp, 112
350:              c.addiw      a6, 19
                  sll          tp, s1, s1
                  mulhsu       t3, t6, s0
                  c.addi       a7, -1
                  slti         tp, t4, 787
                  xori         a3, s3, 43
                  c.andi       a3, -1
                  addw         s2, s4, a5
                  sll          tp, s2, a5
                  c.add        a2, a3
                  c.addi16sp   sp, -16
                  c.srai       a4, 6
                  sltu         s8, zero, t1
                  bge          a3, t4, 366f
                  c.addi16sp   sp, -16
                  mulhsu       s9, a2, s4
366:              bltu         a2, s3, 386f
                  slt          a5, t1, s10
                  c.mv         a1, a4
                  ori          a0, a6, -604
                  srli         s10, zero, 33
                  sub          ra, a1, s6
                  slt          a5, a1, t4
                  blt          a4, s8, 378f
                  fence.i
                  c.or         a2, s0
                  c.add        t2, s9
                  sra          t3, s4, a4
378:              c.addiw      s5, 6
                  divu         sp, s6, tp
                  addiw        t3, t6, -344
                  bne          t0, t5, 393f
                  subw         a3, s8, a6
                  auipc        s5, 221460
                  c.mv         s3, t5
                  sltu         t2, s5, s2
386:              addw         s2, a6, gp
                  c.li         s4, 24
                  slli         sp, s7, 12
                  subw         t6, ra, a4
                  fence
                  c.addw       a0, s1
                  slt          t3, a3, s0
393:              remuw        t6, t3, t5
                  c.beqz       a1, 408f
                  mulh         a1, sp, a1
                  srlw         zero, t3, t5
                  sltiu        t1, tp, -1574
                  c.addiw      s2, 3
                  c.srai       a4, 5
                  srli         s11, s8, 54
                  remuw        t2, t4, s2
                  c.xor        a2, s1
                  c.addi       s5, -1
                  remuw        a7, a4, t2
                  sltu         s7, t1, t6
                  remu         t5, s7, ra
                  remuw        t5, a0, a6
408:              srai         s2, s11, 56
                  c.srli       a0, 19
                  beq          t3, a7, 417f
                  c.srli       a3, 23
                  bltu         t1, s7, 427f
                  xor          ra, gp, t5
                  c.addi16sp   sp, 272
                  c.srli       a3, 2
                  ori          s3, s0, -950
417:              c.slli       t6, 30
                  srlw         a0, t5, s3
                  c.andi       a0, -1
                  auipc        zero, 968317
                  sraw         a6, tp, t5
                  or           a2, a6, t3
                  and          gp, t2, s2
                  divw         t1, s4, t0
                  c.li         s8, 0
                  c.addi       s8, 16
427:              c.addi4spn   a3, sp, 384
                  csrrsi       sp, 0x340, 0
                  remu         t5, sp, a0
                  csrrci       zero, 0x340, 0
                  c.addw       s0, a1
                  bne          a3, zero, 437f
                  sraw         s5, t2, t4
                  sllw         gp, t0, a0
                  c.xor        a4, s0
                  srliw        t2, t6, 19
437:              sllw         gp, tp, tp
                  mulw         ra, s0, s8
                  divuw        t6, t1, a0
                  slliw        t0, sp, 20
                  bne          t4, s5, 457f
                  mulhsu       zero, t0, tp
                  remw         s7, gp, s10
                  divuw        a2, a6, a4
                  c.nop
                  c.ebreak;c.nop;
                  c.ebreak;c.nop;
                  c.srli       a4, 28
                  srliw        s3, s4, 14
                  srl          t1, t1, s11
                  or           s5, s6, a6
                  csrrc        s9, 0x340, a4
                  addiw        a2, a2, 528
                  sltiu        a2, a6, -1375
                  c.andi       a0, -1
                  srai         t5, a4, 10
457:              slt          t0, t4, s11
                  divu         a0, zero, t0
                  csrrwi       a1, 0x340, 7
                  mulhsu       s0, a3, a1
                  csrrw        a4, 0x340, a1
                  csrrs        zero, 0x340, s1
                  remw         s0, t1, s2
                  beq          t6, tp, 477f
                  sltiu        s7, a3, 1363
                  srl          a4, a0, s6
                  c.addi4spn   s0, sp, 384
                  c.or         s0, s0
                  c.subw       a3, a1
                  sll          a6, t3, a3
                  addiw        t3, s7, -461
                  xori         s10, a1, -494
                  c.addiw      t2, -1
                  fence
                  sltiu        a4, t1, -1115
                  srlw         t2, t1, s8
477:              c.sub        s0, a5
                  c.addi16sp   sp, 416
                  mulh         ra, s5, zero
                  slt          a1, a6, gp
                  div          s9, a2, zero
                  mul          s7, tp, t3
                  srlw         t2, t1, a6
                  xor          t6, a4, a3
                  csrrci       a0, 0x340, 0
                  rem          tp, a7, t1
                  sllw         s5, a2, tp
                  or           gp, s1, gp
                  sraiw        a5, s4, 3
                  bltu         s8, a4, 501f
                  add          a2, s3, a5
                  addiw        t2, t1, -1016
                  c.andi       a2, -1
                  mulh         s11, a0, a2
                  srlw         a0, gp, a4
                  rem          t3, t0, a4
                  mul          s2, ra, t3
                  sub          a4, s11, s6
                  c.srli       a0, 5
                  xor          a4, a2, tp
501:              c.li         s5, -1
                  slti         gp, s4, -2013
                  nop
                  fence.i
                  srlw         zero, t6, s9
                  csrrs        sp, 0x340, s2
                  bltu         gp, s6, 525f
                  sub          s10, s10, s6
                  c.add        ra, t6
                  c.subw       a2, a1
                  csrrsi       sp, 0x340, 0
                  sltu         tp, ra, a4
                  c.srai       a5, 10
                  sub          t2, a2, s11
                  div          a2, t5, s2
                  srli         s5, t4, 63
                  c.ebreak;c.nop;
                  c.nop
                  remu         sp, a0, s5
                  divu         ra, a2, s7
                  mulhu        a6, t4, s6
                  slli         s2, t0, 13
                  c.bnez       a0, 528f
                  mulh         s7, t6, t0
525:              div          a6, s1, s7
                  c.subw       s0, a1
                  remuw        s0, a7, ra
528:              csrrsi       a2, 0x340, 20
                  c.bnez       a2, 535f
                  c.addi       a7, -1
                  c.lui        t2, 5
                  mulhsu       s8, a4, s0
                  bge          s7, s6, 536f
                  sub          t2, tp, a3
535:              addiw        zero, s6, -859
536:              mulw         s5, t0, t2
                  c.xor        a2, a2
                  c.add        a6, s5
                  c.xor        a0, s1
                  c.slli       a0, 28
                  srliw        a3, s7, 24
                  mulw         s2, t4, ra
                  xor          a0, t6, s8
                  c.li         s0, -1
                  remuw        a3, s6, zero
                  c.beqz       s0, 564f
                  and          a6, s0, s1
                  srl          s11, a0, s3
                  mulh         s5, ra, t4
                  sra          a6, a6, t6
                  c.addiw      t6, -1
                  c.srai       a3, 22
                  mul          tp, a6, t5
                  c.srli       a4, 21
                  andi         ra, a1, 1941
                  blt          a3, a2, 565f
                  bge          s4, s6, 571f
                  mulhu        zero, a1, t2
                  bgeu         s2, tp, 570f
                  c.or         a3, a5
                  mul          gp, s1, t6
                  xori         a6, s3, -178
                  slliw        s0, t4, 19
564:              c.srli       a5, 30
565:              csrrsi       t1, 0x340, 3
                  c.xor        a0, a2
                  c.addi16sp   sp, -16
                  ori          t0, a6, -727
                  mulhsu       a6, s6, a6
570:              andi         s10, s11, 900
571:              divuw        t6, t5, s7
                  slti         gp, s10, -1005
                  and          tp, a2, a3
                  srli         a1, s1, 59
                  c.sub        a5, a0
                  sltiu        t3, gp, -720
                  c.beqz       a4, 595f
                  c.lui        a6, 1
                  c.bnez       a4, 599f
                  xori         a0, s10, -695
                  nop
                  divuw        sp, a1, s1
                  csrrw        t1, 0x340, sp
                  c.add        s0, s7
                  c.lui        a7, 20
                  c.subw       a0, a5
                  fence.i
                  c.xor        a0, s0
                  c.addi16sp   sp, -16
                  remu         t2, a2, s4
                  c.lui        s5, 28
                  andi         a0, t1, 2046
                  csrrsi       s2, 0x340, 0
                  c.nop
595:              c.addiw      s10, -1
                  srl          t2, t1, a3
                  xor          s5, t5, gp
                  slt          s3, s4, t6
599:              c.addi       t0, 31
                  srlw         t6, s5, s6
                  addw         t6, s5, a6
                  add          a3, s0, t0
                  mul          a7, s0, a5
                  fence.i
                  mul          a2, a6, tp
                  sltu         a6, ra, s8
                  divu         a1, a3, s3
                  andi         a4, s0, -1195
                  xor          t0, a0, s9
                  blt          t4, s3, 630f
                  lui          a1, 881522
                  sll          s7, t5, s3
                  slt          s0, a5, a2
                  sra          t0, s3, s7
                  c.add        gp, a3
                  c.subw       a5, s1
                  nop
                  c.bnez       a1, 626f
                  srli         s9, t3, 27
                  c.slli       s9, 20
                  csrrsi       a1, 0x340, 0
                  xor          gp, t0, tp
                  csrrci       a0, 0x340, 0
                  c.addi       s7, -1
                  mulhsu       s7, s6, s10
626:              blt          s11, s7, 628f
                  c.addw       a0, a0
628:              sraw         s4, s2, s6
                  srlw         t3, s3, s10
630:              c.ebreak;c.nop;
                  divuw        a0, a2, sp
                  c.and        a2, a1
                  csrrw        s8, 0x340, sp
                  blt          a0, t0, 641f
                  bgeu         a5, s5, 649f
                  nop
                  srlw         gp, s9, t6
                  bge          s10, ra, 652f
                  csrrc        sp, 0x340, s1
                  lui          a1, 427943
641:              remuw        s9, t6, s11
                  c.mv         t6, a7
                  c.slli       t5, 22
                  xor          a3, s0, tp
                  c.sub        a1, a3
                  addi         sp, s6, 1749
                  or           t3, sp, a2
                  lui          a5, 212926
649:              mulhsu       t6, s7, a4
                  sraw         s0, s1, t3
                  c.add        t2, s6
652:              srliw        t6, t3, 30
                  ori          s0, a0, -1647
                  fence.i
                  c.li         a3, -1
                  or           s3, s6, a1
                  remu         t3, gp, a1
                  sll          sp, s2, a2
                  slt          tp, a2, s4
                  c.xor        s0, a5
                  div          s4, a7, s11
                  add          t2, s11, a6
                  remw         a3, s8, t6
                  c.addw       a1, a1
                  c.and        a1, a3
                  remuw        t1, t1, s10
                  or           a2, ra, a4
                  fence.i
                  subw         a0, a4, t0
                  c.bnez       s0, 686f
                  c.xor        s0, a0
                  bgeu         a3, s1, 684f
                  blt          t3, ra, 685f
                  rem          a2, t0, t5
                  divuw        tp, s9, s9
                  fence
                  xor          t2, s5, s4
                  remw         s5, gp, t5
                  or           s10, s8, a7
                  div          sp, a2, s2
                  fence.i
                  slt          zero, a4, t2
                  beq          s7, s9, 698f
684:              and          a3, a5, ra
685:              slti         a5, t1, -614
686:              remw         a5, a4, s11
                  divuw        t2, s8, t4
                  addiw        s11, t1, 357
                  sltiu        a2, tp, -294
                  csrrc        a6, 0x340, s0
                  sltu         zero, s5, t2
                  c.slli       tp, 27
                  c.li         s4, -1
                  fence.i
                  remw         s7, s4, a0
                  csrrci       zero, 0x340, 0
                  c.srli       s0, 18
698:              c.addi4spn   a5, sp, 576
                  csrrsi       zero, 0x340, 0
                  fence.i
                  c.subw       a2, a0
                  xori         s3, a1, 445
                  c.ebreak;c.nop;
                  divu         a3, s6, s7
                  c.addi16sp   sp, 496
                  c.mv         t5, s7
                  bgeu         t3, s6, 714f
                  sll          ra, zero, s7
                  srliw        t1, t6, 2
                  divu         s10, gp, t3
                  blt          ra, a4, 724f
                  c.sub        a4, s1
                  c.addi16sp   sp, -16
714:              c.bnez       a3, 719f
                  c.mv         s8, s9
                  csrrwi       s2, 0x340, 6
                  c.subw       a1, a2
                  mulhu        s10, s4, ra
719:              sraiw        t5, s11, 31
                  fence.i
                  csrrc        t5, 0x340, a7
                  blt          t4, s1, 724f
                  .4byte 0x00100073 # ebreak
724:              fence
                  csrrw        s9, 0x340, a3
                  addw         sp, tp, a7
                  sra          gp, s6, a7
                  bltu         t1, s2, 742f
                  c.addiw      a7, 21
                  addw         a7, zero, a0
                  bge          s5, t6, 749f
                  div          tp, t5, s5
                  c.srai       a0, 21
                  nop
                  c.addw       a4, a2
                  fence
                  srliw        sp, s8, 8
                  fence
                  c.srai       a1, 17
                  nop
                  nop
742:              sllw         a1, a2, s9
                  c.addiw      s10, -1
                  c.addw       a0, a2
                  addi         t5, s1, -1137
                  c.ebreak;c.nop;
                  csrrwi       gp, 0x340, 23
                  mulhu        a1, t5, s2
749:              slli         s7, s1, 34
                  c.mv         s7, s11
                  sraw         a1, a5, t6
                  slliw        a0, t0, 28
                  c.sub        a5, a2
                  sll          s8, s1, s9
                  bge          a2, ra, 774f
                  c.srai       a5, 22
                  .4byte 0x00100073 # ebreak
                  nop
                  sltiu        gp, t2, 2010
                  c.or         a0, s1
                  bne          s2, t4, 778f
                  c.mv         tp, a1
                  sll          zero, a0, t5
                  csrrw        t2, 0x340, s0
                  remu         tp, s11, s3
                  sllw         t0, a2, t5
                  andi         a6, s3, 19
                  beq          s11, tp, 782f
                  srlw         tp, a6, t5
                  csrrc        s2, 0x340, a4
                  c.or         a2, a5
                  beq          zero, t6, 775f
                  slliw        s8, zero, 7
774:              sub          s3, a3, s3
775:              c.bnez       a0, 792f
                  divuw        sp, t1, t4
                  addiw        zero, s9, -1657
778:              c.or         a2, s0
                  c.addw       a3, s1
                  remw         t1, s0, s0
                  slli         s8, s9, 61
782:              sub          s3, ra, a2
                  remw         a0, tp, s1
                  divw         t2, s1, s5
                  c.slli       s7, 11
                  ori          a6, a7, 1017
                  sra          t6, s9, s6
                  bne          t2, t1, 791f
                  c.add        a4, s6
                  c.ebreak;c.nop;
791:              csrrci       sp, 0x340, 0
792:              bltu         t4, s11, 803f
                  lui          a3, 867851
                  slt          t5, s8, s2
                  c.or         a4, a1
                  c.slli       a1, 5
                  csrrw        a2, 0x340, zero
                  c.addw       s0, a2
                  c.lui        a1, 25
                  srli         t2, s10, 44
                  remu         s7, s5, a6
                  csrrci       a6, 0x340, 15
803:              bne          ra, a6, 808f
                  c.nop
                  divuw        a7, s2, s0
                  c.addi16sp   sp, -16
                  c.li         s5, -1
808:              csrrci       a6, 0x340, 0
                  c.addw       a1, a4
                  c.mv         tp, t6
                  nop
                  mulw         s8, a4, tp
                  bge          s2, s1, 822f
                  mulh         s11, sp, a5
                  sra          a5, s4, a4
                  addiw        a2, s9, -1341
                  c.slli       ra, 5
                  slt          a0, t0, a3
                  srl          tp, s11, s1
                  c.bnez       a0, 822f
                  remw         t1, a7, gp
822:              c.addi16sp   sp, 416
                  sub          t2, s0, t0
                  remuw        t5, a4, s0
                  xori         ra, a4, -476
                  csrrsi       a1, 0x340, 0
                  c.addi       a6, 24
                  c.ebreak;c.nop;
                  c.and        a4, a5
                  fence.i
                  c.li         a2, -1
                  sll          s8, tp, t1
                  nop
                  mulw         s0, s10, a2
                  rem          ra, a7, s5
                  subw         a7, gp, zero
                  slti         a4, t4, 261
                  rem          s3, sp, ra
                  divw         s0, s4, tp
                  subw         zero, a2, zero
                  c.addw       a2, a0
                  csrrci       a0, 0x340, 0
                  csrrc        s10, 0x340, s4
                  or           s7, s6, s8
                  sltiu        t0, t1, 843
                  lui          t0, 625462
                  c.srli       a2, 28
                  mul          a3, t5, sp
                  csrrc        sp, 0x340, ra
                  c.andi       a1, 26
                  lui          zero, 494997
                  c.addi       a7, 8
                  sll          zero, a1, s6
                  c.addiw      a3, 21
                  remw         t1, s0, a2
                  sra          s9, a7, s0
                  div          zero, s2, tp
                  bltu         a0, tp, 865f
                  xori         a4, ra, 663
                  c.sub        a3, a5
                  sra          a6, a1, ra
                  c.sub        a0, a3
                  bne          zero, s4, 875f
                  mulh         s5, t2, s4
865:              or           a4, a6, s7
                  c.xor        a0, a4
                  remw         s11, tp, a4
                  and          a1, s9, t4
                  c.addi16sp   sp, 400
                  sllw         t1, s0, t1
                  sllw         a1, sp, s0
                  and          zero, a1, s6
                  sltiu        sp, t3, -607
                  csrrw        s3, 0x340, t2
875:              c.srli       a2, 16
                  fence
                  c.or         a3, a1
                  slt          a5, s1, a0
                  blt          s0, s2, 898f
                  srlw         t1, a5, a1
                  nop
                  ori          a4, t0, 1166
                  xor          t1, s4, a5
                  srlw         a5, t5, s3
                  srl          t2, tp, s5
                  sub          gp, s9, a1
                  mulhu        t3, a0, a0
                  divuw        s3, a4, t6
                  or           t0, s5, s7
                  c.addi       s11, 14
                  csrrs        gp, 0x340, s8
                  blt          t6, t3, 895f
                  srl          sp, s4, s5
                  slli         s0, s7, 50
895:              divu         t2, a0, a2
                  fence
                  c.ebreak;c.nop;
898:              c.beqz       a4, 903f
                  sra          t1, a7, s6
                  slli         t6, a6, 46
                  slliw        t5, a6, 9
                  srli         s8, s1, 56
903:              slli         s2, t0, 55
                  blt          s4, s3, 924f
                  sll          t0, t4, s11
                  sub          t5, t6, s11
                  c.nop
                  srai         s3, a4, 55
                  remw         a0, t0, ra
                  c.beqz       a4, 930f
                  c.addi16sp   sp, -16
                  c.and        a5, a2
                  auipc        ra, 213344
                  slli         tp, s0, 55
                  srai         s3, a3, 39
                  c.addi16sp   sp, 128
                  blt          s4, s7, 935f
                  c.ebreak;c.nop;
                  beq          t4, a7, 931f
                  c.srli       a1, 30
                  csrrw        s5, 0x340, a1
                  addiw        t3, s8, -783
                  c.addi4spn   a0, sp, 384
924:              sra          t1, a3, a6
                  slti         t6, t5, 1031
                  auipc        s5, 265368
                  beq          t6, s6, 933f
                  add          s9, a2, a5
                  c.li         t6, 10
930:              c.nop
931:              c.srai       a0, 2
                  c.addi16sp   sp, -16
933:              c.ebreak;c.nop;
                  csrrsi       a3, 0x340, 0
935:              sraw         t3, s5, sp
                  c.bnez       a5, 950f
                  csrrs        t6, 0x340, a0
                  c.lui        s5, 24
                  srl          a0, a2, a6
                  c.mv         t2, s5
                  addi         t1, zero, 2 #init loop 0 counter
                  csrrci       t6, 0x340, 0
                  c.addw       a2, a3
                  csrrwi       s0, 0x340, 25
                  sll          a4, tp, t0
                  and          t6, tp, a7
                  slti         zero, gp, 1054
                  divuw        s8, t1, tp
                  c.srai       a5, 31
                  subw         a2, t6, s10
                  csrrsi       sp, 0x340, 0
                  mulw         s3, s0, t6
                  sll          s7, t5, a5
                  addi         a0, zero, 10 #init loop 0 limit
                  c.slli       a4, 24
                  mul          s4, a2, sp
sub_4_73_0_t:     addiw        a6, a0, -946
                  c.subw       s0, a5
                  c.or         s0, a2
                  c.srli       a3, 21
                  c.xor        a5, a1
                  addi         t1, t1, 4 #update loop 0 counter
                  c.addw       s0, a4
                  c.srai       s0, 7
                  andi         s11, s11, 1618
                  slt          a2, gp, s9
                  sltiu        zero, a2, -1172
                  auipc        t6, 352468
                  bltu         t1, a0, sub_4_73_0_t #branch for loop 0
                  mulw         s9, a5, zero
                  sub          a2, s2, t2
                  c.li         s11, 29
                  mulw         s7, s0, s5
                  c.beqz       a3, 962f
                  c.addiw      s5, -1
                  la           sp, region_0+909 #start load_store_instr_stream_3
                  la           a5, region_0+1618 #start load_store_instr_stream_0
                  sb           a5, -192(sp)
                  la           s10, region_0+111 #start load_store_instr_stream_1
                  lh           a2, 75(s10)
                  la           s8, region_0+982 #start load_store_instr_stream_2
                  sb           ra, -130(sp)
                  lh           gp, 156(s8)
                  lb           t6, 88(sp)
                  lb           s4, -231(a5)
                  sb           a6, -96(sp)
                  lbu          a0, -969(s8)
                  lbu          t3, -364(s8)
                  sb           t1, 80(s10)
                  sb           s6, 298(s8)
                  sh           a1, 71(s10)
                  lb           ra, 114(sp)
                  sb           a7, 138(a5)
                  lh           a3, -296(s8)
                  sb           s8, -445(s8) #end load_store_instr_stream_2
                  lbu          ra, 26(s10)
                  lbu          t1, 75(a5)
                  lb           t0, 216(sp)
                  sb           zero, 212(s10) #end load_store_instr_stream_1
                  sh           s6, 69(sp) #end load_store_instr_stream_3
                  lhu          s0, -126(a5)
                  lh           t0, 48(a5)
                  sh           s3, 64(a5)
                  sw           s6, 118(a5) #end load_store_instr_stream_0
                  slliw        t6, a3, 25
                  sltu         s10, s8, a2
                  sll          s9, s1, t0
                  csrrwi       gp, 0x340, 28
950:              c.addi       s2, 24
                  c.ebreak;c.nop;
                  c.nop
                  c.addi4spn   a2, sp, 128
                  bge          t1, s1, 968f
                  csrrw        a5, 0x340, s5
                  mul          s2, s11, a1
                  bne          s4, a4, 971f
                  add          a3, s9, a2
                  bltu         s1, s10, 967f
                  ori          gp, tp, 1259
                  c.mv         s0, a6
962:              c.beqz       s0, 976f
                  csrrsi       t6, 0x340, 0
                  auipc        ra, 931327
                  csrrwi       s5, 0x340, 26
                  xor          t5, s0, s5
967:              fence.i
968:              c.sub        a3, a2
                  div          a1, a0, tp
                  remuw        a1, t1, t1
971:              srliw        s2, a3, 17
                  c.addi4spn   a3, sp, 16
                  srl          s4, a6, s11
                  srl          zero, a0, a4
                  fence
976:              div          s3, t4, a1
                  addw         a0, a7, sp
                  sra          s4, zero, a7
                  lui          a1, 165398
                  subw         t6, t6, s11
                  srl          a4, zero, s7
                  c.lui        a7, 21
                  xori         t1, s9, -389
                  remw         t2, s2, s0
                  c.addi16sp   sp, 16
                  beq          t4, s7, 1002f
                  c.mv         a1, s6
                  c.addi4spn   a4, sp, 128
                  c.beqz       a1, 1007f
                  divuw        t5, s8, ra
                  lui          a1, 357838
                  srlw         s11, sp, s8
                  remw         a2, s2, a6
                  csrrc        t3, 0x340, a6
                  xor          a7, a7, zero
                  andi         s8, s10, -303
                  bltu         s8, a4, 1011f
                  csrrci       s7, 0x340, 0
                  csrrci       s9, 0x340, 0
                  c.lui        s11, 2
                  slli         t5, s0, 52
1002:             slliw        a4, t3, 16
                  beq          s7, t0, 1018f
                  sll          zero, s4, a1
                  sub          gp, s9, s4
                  slti         tp, s8, 322
1007:             xor          s10, s10, tp
                  bge          gp, a0, 1010f
                  auipc        a3, 155713
1010:             srli         s7, s7, 18
1011:             sltu         a5, s5, s4
                  or           s9, s9, tp
                  csrrsi       a5, 0x340, 9
                  xor          t5, sp, a2
                  blt          t6, tp, 1022f
                  remw         s0, s1, t5
                  srliw        a0, t4, 15
1018:             slliw        a0, t6, 10
                  bltu         t0, s4, 1032f
                  subw         a2, t2, a5
                  sraw         t6, s2, s3
1022:             c.mv         a5, t2
                  csrrs        s7, 0x340, s11
                  c.or         a2, a5
                  c.beqz       a4, 1043f
                  c.li         a0, 7
                  sub          s4, s5, a1
                  c.srai       a3, 16
                  c.addw       a0, s1
                  sltu         zero, gp, s9
                  fence.i
1032:             mulh         tp, s10, s8
                  remu         t1, ra, s5
                  srl          s5, a0, s7
                  sltiu        s9, zero, -1509
                  sllw         s5, t3, sp
                  bne          a2, s1, 1056f
                  c.beqz       a5, 1052f
                  subw         t5, s5, gp
                  c.subw       s0, a1
                  c.mv         t6, s2
                  rem          s7, s3, zero
1043:             auipc        t1, 763614
                  div          t1, s5, zero
                  divuw        s0, t1, a3
                  addw         s2, t6, a4
                  xori         s2, t0, -1008
                  c.addi       ra, 30
                  c.addi4spn   a4, sp, 176
                  c.nop
                  c.slli       t0, 9
1052:             csrrci       s3, 0x340, 19
                  bge          t5, s0, 1067f
                  c.add        a1, a0
                  csrrw        t3, 0x340, s8
1056:             sraw         a7, s6, t3
                  beq          t0, sp, 1059f
                  c.addi16sp   sp, 16
1059:             or           ra, ra, t1
                  sltu         s8, zero, s2
                  .4byte 0x00100073 # ebreak
                  mulhu        a4, a6, s0
                  sltu         ra, a2, s2
                  bne          a1, s5, 1078f
                  sll          s10, a1, t6
                  c.srli       a1, 9
1067:             csrrwi       a6, 0x340, 21
                  srli         a4, s10, 17
                  bgeu         t3, s5, 1082f
                  sllw         a7, t5, a2
                  sltiu        sp, t6, -497
                  c.addi       a3, -1
                  sltu         t0, sp, t5
                  srlw         t5, a7, zero
                  sltiu        tp, ra, 400
                  addw         a2, tp, t2
                  csrrci       s10, 0x340, 2
1078:             divuw        a2, t4, s5
                  sraiw        s10, s1, 23
                  c.add        a6, t0
                  c.xor        a1, a1
1082:             c.srli       a1, 25
                  lui          t1, 593367
                  slt          a3, t6, s7
                  lui          s3, 1025546
                  nop
                  sll          a0, t1, a0
                  mul          s2, a1, s6
                  csrrc        zero, 0x340, s4
                  divu         t5, t1, a4
                  slli         zero, s6, 14
                  sltiu        s10, t4, 898
                  auipc        s7, 993859
                  .4byte 0x00100073 # ebreak
                  c.srai       a5, 22
                  and          tp, s7, t0
                  slli         ra, a5, 7
                  sllw         s2, t1, a4
                  andi         tp, t1, -1324
                  srai         s3, a6, 36
                  c.subw       a4, a4
                  divu         gp, s0, a4
                  addw         a0, s1, t1
                  csrrsi       a2, 0x340, 12
                  csrrw        a5, 0x340, tp
                  fence
                  c.and        a4, a4
                  c.ebreak;c.nop;
                  sltu         s7, a2, a3
                  c.li         t3, -1
                  csrrsi       a2, 0x340, 18
                  and          t1, s10, ra
                  c.addiw      a3, 9
                  c.addi       s2, 18
                  remu         a7, t4, a0
                  csrrci       a6, 0x340, 10
                  c.bnez       a1, 1135f
                  subw         s11, t1, t5
                  c.addi16sp   sp, -16
                  sraw         t6, t5, ra
                  sub          s9, a5, a3
                  c.or         a4, s0
                  bge          a5, tp, 1132f
                  srai         t5, a4, 34
                  mulw         s5, t4, t6
                  addiw        zero, s9, -1136
                  c.beqz       a5, 1138f
                  xor          s11, t2, t0
                  addiw        a1, s7, -629
                  slt          zero, t4, t2
                  addi         s10, a2, 682
1132:             csrrc        t5, 0x340, ra
                  rem          s2, a4, s9
                  add          s0, s5, s2
1135:             c.xor        a4, a0
                  c.addiw      s7, 11
                  slti         s3, a3, -1438
1138:             slt          t6, t0, s11
                  divu         s10, a5, a0
                  c.addw       a1, a3
                  srl          t0, ra, t2
                  bgeu         a4, s8, 1150f
                  sll          a5, gp, a0
                  mulhsu       s3, a3, zero
                  auipc        s5, 623350
                  c.srai       a3, 2
                  bltu         s9, a2, 1152f
                  srli         gp, t5, 46
                  mulh         t1, t5, s6
1150:             c.or         a0, a5
                  c.lui        s11, 29
1152:             bltu         a3, t0, 1154f
                  c.slli       s2, 11
1154:             .4byte 0x00100073 # ebreak
                  srlw         a7, a5, s2
                  c.srli       a2, 25
                  c.sub        a2, s0
                  mulw         a3, s6, s8
                  c.addi4spn   a5, sp, 1008
                  addi         t0, t2, -20
                  c.mv         t1, a1
sub_4_30:         jal          s5, 10f
0:                c.j          11f
1:                c.j          17f
2:                c.j          27f
3:                c.j          2b
4:                c.j          15f
5:                jal          t6, 24f
6:                c.j          5b
7:                c.j          4b
8:                jal          a6, 12f
9:                jal          ra, 18f
10:               c.j          0b
11:               jal          t5, 26f
12:               c.j          25f
13:               jal          ra, 3b
14:               jal          t1, 8b
15:               c.j          19f
16:               c.j          23f
17:               jal          ra, 14b
18:               jal          a7, 21f
19:               jal          ra, 9b
20:               c.j          6b
21:               jal          ra, 1b
22:               c.j          16b
23:               jal          ra, 7b
24:               c.j          13b
25:               c.j          20b
26:               jal          ra, 22b
27:               mulw         a5, a2, s7
                  sllw         t5, a7, t0
                  addi         zero, a4, 1981
                  or           t3, s0, a3
                  c.and        a4, a2
                  sub          sp, t1, s5
                  bge          s7, a4, 1185f
                  beq          s4, a6, 1185f
                  c.sub        a1, s0
                  c.srli       a3, 30
                  c.nop
                  c.bnez       a0, 1179f
                  remu         s0, t2, s10
                  mulhu        s7, t2, s7
                  c.or         a5, a1
                  bltu         tp, s2, 1196f
                  c.and        a4, a1
                  mulhsu       tp, s1, s10
1179:             c.mv         a7, t0
                  c.slli       t1, 12
                  divu         a0, sp, ra
                  remu         gp, a4, s0
                  fence.i
                  mul          t0, a3, a1
1185:             sltu         a5, a7, gp
                  srai         gp, s7, 59
                  addi         a0, tp, 1128
                  mulw         s3, t6, a1
                  divw         sp, a5, a0
                  andi         s11, s11, 733
                  addiw        s0, t0, 941
                  bgeu         s4, t6, 1210f
                  c.mv         a5, s1
                  csrrw        s5, 0x340, ra
                  sltu         s3, t2, a7
1196:             lui          gp, 609110
                  c.srli       a2, 29
                  c.addiw      a3, 12
                  mulhsu       t0, t2, s2
                  c.xor        a2, a4
                  sll          s5, zero, a6
                  c.addi4spn   s0, sp, 544
                  beq          s3, gp, 1206f
                  bltu         t4, s4, 1224f
                  remw         s4, s7, t2
1206:             div          zero, t3, t4
                  srli         s3, s2, 35
                  nop
                  sll          ra, t3, t3
1210:             sra          s7, a2, t1
                  csrrwi       s9, 0x340, 28
                  c.li         gp, 6
                  lui          tp, 398793
                  subw         t0, s2, t2
                  mul          t6, a0, a5
                  c.addw       s0, s1
                  c.and        a0, a2
                  mulhsu       t3, a2, s8
                  sra          tp, s5, t0
                  c.srli       a5, 3
                  bltu         s11, s2, 1237f
                  slti         s11, s10, 483
                  sltu         s0, t5, s1
1224:             or           t0, s7, s6
                  csrrci       sp, 0x340, 0
                  bltu         s8, t2, 1233f
                  c.or         a3, a3
                  slti         tp, s3, -1418
                  srlw         a2, zero, sp
                  bne          t4, gp, 1242f
                  slli         s9, s0, 7
                  beq          s5, s10, 1246f
1233:             bge          s3, s3, 1245f
                  c.addi4spn   a2, sp, 928
                  c.andi       a5, -1
                  csrrw        t0, 0x340, t1
1237:             slliw        s2, t4, 11
                  ori          a3, sp, 509
                  sraw         a0, zero, s3
                  auipc        t0, 382288
                  c.lui        t5, 20
1242:             csrrc        t1, 0x340, tp
                  c.or         a0, a3
                  csrrs        a4, 0x340, s3
1245:             srliw        a1, t2, 7
1246:             nop
                  sltiu        zero, zero, 1766
                  mul          t2, t3, a6
                  mul          t1, t5, s11
                  c.or         a3, s0
                  auipc        s11, 68599
                  bgeu         zero, tp, 1266f
                  addi         s10, tp, -432
                  csrrw        s0, 0x340, t6
                  c.add        s7, s10
                  mulhsu       s4, s9, s3
                  and          s0, a3, t4
                  .4byte 0x00100073 # ebreak
                  c.add        t1, ra
                  c.addi16sp   sp, -16
                  subw         t5, s5, s9
                  csrrs        tp, 0x340, t1
                  bltu         a5, s11, 1269f
                  bgeu         a4, s10, 1279f
                  auipc        s10, 985944
1266:             xor          sp, t4, t1
                  addiw        tp, sp, 1498
                  c.slli       a2, 7
1269:             c.and        a2, a1
                  srai         tp, s8, 4
                  srliw        s11, s11, 31
                  sll          a6, s8, a0
                  bge          s3, s3, 1278f
                  c.srai       a5, 29
                  bne          a2, t4, 1278f
                  csrrc        s2, 0x340, t4
                  c.andi       a2, 17
1278:             mulhsu       a7, t2, sp
1279:             sra          a6, t5, s5
                  bltu         a0, a7, 1298f
                  fence
                  sltu         a1, s4, a7
                  divu         a4, t0, s0
                  srlw         s10, gp, a2
                  auipc        s9, 935153
                  c.andi       a3, -1
                  c.or         a3, a2
                  mulhsu       a1, a0, s2
                  auipc        t6, 653056
                  addw         a7, s8, s8
                  c.srli       s0, 9
                  srliw        zero, s4, 7
                  andi         s9, t5, 623
                  subw         s9, s2, a4
                  slt          t0, s4, t3
                  addi         s2, a1, 212
                  bne          a7, t0, 1310f
1298:             beq          t5, a2, 1300f
                  slti         s0, t5, 1290
1300:             addiw        s11, a2, 1788
                  sraw         s10, a2, t0
                  xori         sp, a0, 833
                  c.beqz       a1, 1321f
                  c.and        a3, s1
                  csrrs        s10, 0x340, t2
                  divu         s0, gp, t2
                  slti         tp, t2, 1665
                  csrrci       t0, 0x340, 24
                  slli         s8, a6, 38
                  la           t1, region_0+643 #start riscv_load_store_hazard_instr_stream_0
                  lb           a5, 48(t1)
                  lb           s5, 48(t1)
                  csrrc        t0, 0x340, zero
                  lbu          t6, 48(t1)
                  srliw        s9, s3, 6
                  lb           s3, 48(t1)
                  lb           zero, 48(t1)
                  lbu          t3, 48(t1)
                  lb           t2, 48(t1)
                  sb           s11, 48(t1)
                  lbu          t0, 48(t1)
                  srai         a1, t5, 19
                  lb           gp, 48(t1)
                  sb           s7, 48(t1)
                  lb           a5, 48(t1)
                  c.addi       t2, -1
                  lbu          s2, 48(t1)
                  lb           a1, 48(t1)
                  lbu          s3, 48(t1)
                  lbu          s2, 48(t1)
                  lb           a5, 48(t1) #end riscv_load_store_hazard_instr_stream_0
1310:             srlw         a1, s0, t4
                  bge          t6, a5, 1325f
                  csrrwi       t3, 0x340, 26
                  c.addi16sp   sp, 496
                  c.addi4spn   s0, sp, 224
                  c.or         a2, a3
                  c.bnez       s0, 1322f
                  addw         sp, s4, a1
                  c.addi16sp   sp, 16
                  blt          zero, t2, 1321f
                  xor          t0, s10, a1
1321:             slt          a5, gp, t5
1322:             div          t6, a2, t6
                  srliw        s7, t0, 25
                  slliw        s10, a0, 3
1325:             beq          s1, sp, 1339f
                  c.srli       a5, 23
                  sltiu        s11, a0, -188
                  bne          a6, ra, 1333f
                  and          a0, a2, t5
                  auipc        s11, 115123
                  sltu         s4, s3, s10
                  csrrs        t6, 0x340, s9
1333:             and          s9, a7, t2
                  csrrw        zero, 0x340, ra
                  or           t6, a0, tp
                  sraiw        ra, a7, 7
                  c.srai       s0, 10
                  remu         a6, t6, a1
1339:             fence.i
                  mulw         ra, s5, a7
                  bne          a3, a5, 1359f
                  bltu         a7, t0, 1351f
                  c.mv         s8, s2
                  srlw         s11, s5, s1
                  auipc        ra, 312960
                  c.bnez       a5, 1353f
                  bgeu         t6, t0, 1365f
                  csrrc        tp, 0x340, s11
                  divuw        t3, s9, t5
                  c.addi16sp   sp, 48
1351:             andi         s11, a5, 1858
                  addi         s8, a3, 287
1353:             csrrs        t5, 0x340, t1
                  srl          s5, zero, s10
                  remuw        s10, s8, a5
                  rem          t3, s9, s8
                  lui          a4, 211436
                  divuw        t6, a2, t0
1359:             remw         a7, zero, t6
                  c.xor        a3, s1
                  c.sub        a5, s1
                  c.addiw      ra, 16
                  bgeu         s6, a1, 1381f
                  nop
1365:             blt          a0, s0, 1372f
                  srai         s11, s1, 13
                  sraiw        s3, ra, 22
                  add          s10, t4, a1
                  c.subw       a5, a2
                  c.andi       a0, -1
                  csrrwi       ra, 0x340, 15
1372:             srli         s7, a2, 42
                  .4byte 0x00100073 # ebreak
                  sll          s7, gp, s6
                  andi         a5, t0, 187
                  c.add        s8, s2
                  sltu         s10, s4, gp
                  srai         t5, s9, 45
                  addw         a7, t6, ra
                  remw         t1, s5, ra
1381:             csrrsi       s7, 0x340, 0
                  slliw        s10, s5, 15
                  c.subw       a1, a4
                  srliw        s11, a2, 31
                  csrrci       s10, 0x340, 0
                  c.nop
                  csrrs        s5, 0x340, a2
                  blt          s8, s0, 1402f
                  beq          s10, a3, 1405f
                  csrrc        t1, 0x340, gp
                  add          zero, s5, s7
                  auipc        sp, 7343
                  subw         s7, a1, s5
                  rem          s11, sp, s3
                  bltu         tp, s1, 1398f
                  sub          ra, s10, s1
                  ori          s5, s1, 314
1398:             c.andi       a2, 12
                  fence.i
                  auipc        s7, 484951
                  sllw         a5, s7, s0
1402:             c.addi4spn   a4, sp, 752
                  mulw         a6, zero, s6
                  mulhu        s8, a1, s6
1405:             sllw         a5, a0, tp
                  sllw         t6, gp, t5
                  csrrci       t5, 0x340, 0
                  ori          tp, s2, -1357
                  nop
                  mulhsu       s7, a5, s5
                  c.addw       a5, a4
                  csrrs        t6, 0x340, t2
                  addw         a7, t0, t0
                  mulhsu       gp, a4, ra
                  c.srai       a3, 3
                  .4byte 0x00100073 # ebreak
                  subw         a5, s9, s11
                  addiw        a5, s3, 809
                  c.slli       s9, 18
                  c.mv         a3, t3
                  lui          s11, 797847
                  remw         a3, s10, t4
                  srl          s7, a0, s0
                  csrrw        s11, 0x340, zero
                  c.bnez       a1, 1436f
                  sltiu        zero, a0, -1225
                  srliw        a6, a7, 5
                  c.addi       tp, 17
                  c.srai       a3, 12
                  sll          t2, t0, s6
                  c.addiw      t6, 9
                  csrrwi       s4, 0x340, 30
                  xori         a4, a6, 1929
                  slti         tp, zero, -1650
                  c.addi4spn   a0, sp, 880
1436:             c.subw       a5, s0
                  remw         sp, s2, s0
                  sub          zero, t0, s11
                  bltu         a5, a0, 1442f
                  bge          t2, a4, 1448f
                  c.li         t5, -1
1442:             mulh         a2, t0, t1
                  remw         s4, s11, a0
                  c.or         a2, a0
                  xor          a1, a6, t3
                  auipc        a3, 784422
                  c.li         ra, 21
1448:             ori          t1, a7, 1409
                  srl          s2, s4, a0
                  auipc        ra, 248829
                  xori         a6, t5, -304
                  c.xor        a0, a2
                  csrrwi       t1, 0x340, 0
                  andi         a2, s10, -1715
                  addi         s9, s0, 1676
                  remw         t2, s6, zero
                  sltu         s9, s7, t3
                  sltiu        s0, s5, -1623
                  c.beqz       a3, 1479f
                  c.addi       a3, -1
                  c.ebreak;c.nop;
                  divu         a3, t4, zero
                  sll          gp, t3, a0
                  or           a7, a6, a6
                  slli         a2, a0, 47
                  c.lui        t0, 4
                  c.slli       s4, 6
                  srai         a3, a6, 28
                  beq          t2, a3, 1486f
                  addw         s11, s1, s4
                  mul          s8, t0, a3
                  srli         a5, t2, 47
                  c.add        s10, t5
                  remuw        s2, s8, t6
                  divuw        s8, s2, t4
                  auipc        s5, 860503
                  or           s3, s8, a6
                  c.slli       a1, 4
1479:             fence
                  c.li         a7, -1
                  c.addi4spn   s0, sp, 592
                  c.addiw      a6, -1
                  srliw        t5, a5, 18
                  c.addiw      s11, -1
                  xor          zero, s9, t1
1486:             sra          a0, s6, t5
                  bge          s4, t1, 1507f
                  fence.i
                  and          zero, t3, a1
                  c.addi4spn   a3, sp, 816
                  divuw        s3, ra, s10
                  remuw        t5, s5, a7
                  srl          s7, a4, s1
                  divuw        gp, t3, gp
                  andi         s7, s4, 292
                  c.sub        a5, a4
                  and          s3, zero, s11
                  c.mv         a5, t5
                  mulh         a7, a0, a4
                  lui          t0, 238628
                  sra          gp, s10, s6
                  csrrsi       s2, 0x340, 0
                  bltu         t1, ra, 1518f
                  bltu         s5, a2, 1516f
                  la           s5, region_0+961 #start load_store_instr_stream_1
                  la           tp, region_0+818 #start load_store_instr_stream_2
                  la           a0, region_0+65 #start load_store_instr_stream_0
                  lw           a4, -6(tp)
                  sb           s8, 218(a0)
                  sb           t1, -56(a0)
                  sb           s6, 244(a0)
                  lwu          s9, 671(s5)
                  lbu          s9, 56(a0)
                  lb           t1, 352(s5)
                  lb           s2, -28(tp)
                  sb           s0, 174(s5)
                  lb           s3, 32(a0)
                  lh           s0, 141(a0)
                  lb           a3, 119(s5)
                  sw           a6, 179(a0)
                  sb           a7, -49(tp)
                  sb           s2, -806(s5)
                  lb           a1, 74(a0)
                  sb           t5, -6(tp)
                  lhu          s9, 301(s5)
                  sb           t5, -1(tp)
                  lhu          a4, 183(a0)
                  lbu          a3, -6(s5)
                  sb           a0, 604(s5) #end load_store_instr_stream_1
                  sb           sp, 42(tp)
                  sb           a7, -5(tp) #end load_store_instr_stream_2
                  sb           gp, 16(a0) #end load_store_instr_stream_0
                  bgeu         a3, s2, 1510f
                  add          s8, s8, s7
1507:             mul          a1, sp, s5
                  c.beqz       a3, 1527f
                  auipc        t6, 379379
1510:             rem          s8, a0, a0
                  bltu         s2, t4, 1525f
                  subw         t1, s0, a2
                  divuw        s9, t0, t3
                  c.lui        a2, 26
                  c.xor        s0, a5
1516:             c.addi4spn   a1, sp, 672
                  sltiu        t1, a5, 1789
1518:             xori         a0, s11, 227
                  c.xor        a3, a4
                  slli         a4, t2, 8
                  fence
                  mul          s8, t0, s8
                  subw         ra, t4, t1
                  addi         s4, s3, 535
1525:             csrrsi       ra, 0x340, 0
                  c.sub        a0, a0
1527:             c.nop
                  csrrci       a5, 0x340, 23
                  divw         s0, sp, zero
                  c.addi4spn   a3, sp, 816
                  c.or         a0, s1
                  fence
                  bne          t1, a6, 1547f
                  remw         zero, t6, s6
                  bltu         zero, s8, 1547f
                  bltu         a4, s0, 1550f
                  c.slli       t1, 11
                  lui          sp, 510602
                  bltu         a3, a4, 1553f
                  srlw         a4, s11, a7
                  mulw         s8, s7, s8
                  add          zero, a2, tp
                  sllw         gp, t1, s2
                  fence.i
                  mulhsu       a4, t4, t5
                  mul          s3, a6, tp
1547:             csrrsi       a4, 0x340, 0
                  sra          a7, s7, ra
                  divu         s7, s1, t6
1550:             mul          a1, t0, a5
                  divu         a6, s0, sp
                  bge          a6, ra, 1565f
1553:             sltiu        a5, s6, -1055
                  c.ebreak;c.nop;
                  xor          a4, s3, s2
                  c.or         a5, s1
                  c.bnez       a3, 1571f
                  xor          ra, t0, s2
                  c.sub        a3, a1
                  slti         a4, a1, 1892
                  divw         t3, s9, a4
                  remw         s10, gp, a1
                  c.lui        ra, 10
                  fence
1565:             divw         s10, a1, s9
                  c.sub        a5, s1
                  slti         t3, s8, 1879
                  bge          gp, s11, 1588f
                  beq          a7, a4, 1576f
                  mulh         s5, s6, s8
1571:             divu         zero, tp, ra
                  sraiw        s10, ra, 11
                  c.sub        a0, a1
                  remu         a5, t1, zero
                  rem          a2, t3, a0
1576:             srliw        t3, s0, 3
                  c.addw       a2, a0
                  divu         s2, sp, tp
                  bgeu         a1, s7, 1582f
                  csrrci       s11, 0x340, 0
                  c.xor        a4, a4
1582:             csrrwi       a4, 0x340, 5
                  c.ebreak;c.nop;
                  sra          s4, a7, s4
                  mulhu        s11, s5, s9
                  auipc        s4, 940167
                  slt          t3, ra, ra
1588:             bltu         t0, s2, 1594f
                  c.addi16sp   sp, -16
                  rem          a6, s2, a3
                  div          a3, s8, t2
                  addw         zero, s11, a2
                  csrrs        a0, 0x340, a3
1594:             bltu         t0, s2, 1597f
                  blt          zero, t6, 1612f
                  addi         s11, sp, 1863
1597:             csrrci       s8, 0x340, 21
                  c.srai       a0, 3
                  c.and        a3, a2
                  add          ra, a3, a4
                  sra          t3, a7, sp
                  .4byte 0x00100073 # ebreak
                  srliw        s5, t2, 28
                  divuw        a5, a7, s8
                  csrrwi       a3, 0x340, 31
                  c.subw       a4, a3
                  addw         s0, s0, t0
                  slti         s0, s9, 1258
                  c.andi       a2, -1
                  and          ra, a1, s2
                  sra          a4, t0, s10
1612:             c.subw       a3, a5
                  remuw        s0, a3, s0
                  slt          s11, s2, a2
                  csrrci       a3, 0x340, 3
                  addiw        zero, a5, -456
                  ori          t1, a7, 216
                  bne          s1, t5, 1638f
                  csrrwi       t3, 0x340, 15
                  csrrci       s8, 0x340, 0
                  lui          a6, 728314
                  c.addi4spn   a0, sp, 832
                  csrrwi       a2, 0x340, 13
                  xori         s9, sp, -1638
                  c.andi       a0, 8
                  or           s4, t0, ra
                  c.add        s10, s5
                  csrrw        gp, 0x340, s5
                  srli         s11, s5, 41
                  remw         ra, t6, s0
                  add          s0, tp, gp
                  and          a5, s4, s3
                  csrrw        t2, 0x340, s9
                  c.xor        a0, a3
                  bltu         s4, sp, 1653f
                  slli         a2, s7, 39
                  c.lui        a6, 1
1638:             divu         s2, a7, a5
                  xor          t2, a7, t5
                  xori         s2, t5, 555
                  div          a5, s9, a4
                  c.slli       a7, 14
                  c.li         t5, 0
                  c.sub        a1, a2
                  addi         s9, s2, 584
                  addiw        a7, sp, -1663
                  divu         a6, s10, a5
                  xor          zero, s5, s11
                  srlw         t1, a6, zero
                  sraiw        sp, s9, 15
                  slt          s3, a0, a1
                  and          ra, s11, t1
1653:             c.sub        a0, a0
                  c.addw       a4, s1
                  addw         a4, t5, s4
                  addw         gp, tp, a3
                  addi         s5, s8, 194
                  c.bnez       a0, 1672f
                  div          tp, sp, a5
                  slt          s4, s0, sp
                  sltiu        t5, s10, -2046
                  auipc        t1, 322507
                  csrrwi       s5, 0x340, 25
                  slli         a7, tp, 7
                  srai         a7, a7, 20
                  c.subw       a5, s0
                  add          zero, s5, zero
                  csrrsi       s2, 0x340, 0
                  sub          s4, a3, t2
                  c.or         a0, a3
                  sra          s8, a0, t5
1672:             c.addi16sp   sp, 64
                  c.add        s2, a1
                  subw         gp, s4, s6
                  remu         a4, s5, t3
                  remuw        zero, a7, t4
                  c.addw       a2, s0
                  sllw         a7, s10, ra
                  auipc        gp, 962044
                  addw         s8, s11, a5
                  slliw        a5, a1, 1
                  c.bnez       a5, 1689f
                  srl          t3, t6, t3
                  remu         s7, a3, s1
                  csrrwi       t5, 0x340, 4
                  c.lui        tp, 26
                  divw         t0, tp, a1
                  c.add        a3, s8
1689:             c.beqz       s0, 1707f
                  c.lui        tp, 24
                  c.ebreak;c.nop;
                  lui          tp, 262551
                  csrrwi       a2, 0x340, 11
                  c.xor        a3, a4
                  mulhu        a2, a5, s5
                  sraw         s8, a1, a7
                  nop
                  c.xor        a3, a1
                  mulw         s4, t0, s1
                  bne          t3, s10, 1718f
                  mulhsu       s2, s10, ra
                  nop
                  divu         a3, t3, s4
                  sraw         t5, a2, s3
                  sraiw        tp, s9, 12
                  addw         a4, a2, a2
1707:             xor          ra, t1, s7
                  slti         a7, t2, 1525
                  c.subw       a0, a5
                  sraiw        s11, sp, 5
                  fence
                  c.addi       s0, -1
                  xori         t6, a3, 856
                  c.srai       a3, 15
                  subw         a1, s9, t4
                  c.subw       a3, a2
                  c.addw       s0, a3
1718:             c.addiw      s11, 28
                  xori         s7, s8, -1868
                  fence.i
                  add          a5, a6, s9
                  remu         a7, s4, s8
                  div          a7, s5, s1
                  slliw        s4, t3, 5
                  sltiu        s10, a7, 644
                  srliw        s0, s10, 13
                  andi         a3, a1, 1210
                  sra          a2, s6, tp
                  c.and        s0, s1
                  lui          t1, 707715
                  fence
                  blt          s8, s2, 1744f
                  fence.i
                  c.srai       a3, 28
                  fence
                  or           gp, a2, tp
                  and          a0, s4, t5
                  csrrs        zero, 0x340, gp
                  nop
                  csrrc        a6, 0x340, zero
                  c.subw       a1, a4
                  c.and        a3, s0
                  add          t0, zero, t0
1744:             or           t2, s2, a4
                  mulw         s2, sp, s8
                  sltiu        t0, s5, -820
                  c.lui        a3, 24
                  xor          s8, s0, s1
                  c.addw       a2, s0
                  slti         t5, s0, 1650
                  c.sub        a5, a0
                  xori         a7, ra, -866
                  c.srli       a3, 7
                  sltiu        sp, s9, -2010
                  slt          a0, s2, t4
                  remuw        t2, gp, t0
                  sub          t0, a0, s10
                  mulhu        a1, t2, a3
                  srl          a5, ra, s6
                  srlw         s5, tp, s5
                  c.srli       a4, 21
                  .4byte 0x00100073 # ebreak
                  c.ebreak;c.nop;
                  remu         gp, s3, s9
                  srl          s10, s3, t5
                  sltu         t1, a3, s6
                  c.addiw      s9, -1
                  sraw         sp, a2, t4
                  addiw        t5, gp, 1774
                  csrrw        s0, 0x340, s4
                  subw         a7, a5, t1
                  c.subw       a2, a4
                  srli         t6, s3, 30
                  csrrs        s3, 0x340, s10
                  c.addi4spn   a0, sp, 624
                  addiw        a5, s2, -2011
                  fence.i
                  sra          ra, a4, s4
                  c.subw       a4, a0
                  addw         gp, a7, t0
                  csrrsi       s11, 0x340, 1
                  divw         t5, s11, s10
                  fence.i
                  rem          t1, s0, s7
                  remuw        t3, s7, s0
                  or           s2, s7, s11
                  srliw        s3, a2, 23
                  slliw        sp, ra, 8
                  slti         t0, sp, -1484
                  slt          sp, t5, t3
                  c.or         a5, a3
                  srli         sp, t4, 7
                  xori         t1, s1, 567
                  csrrs        t5, 0x340, s3
                  or           s3, s1, a4
                  rem          a5, s5, a7
                  slti         sp, s5, -1313
                  slt          s3, t5, sp
                  sub          s8, ra, s6
                  remw         t6, s1, t0
                  c.srai       a5, 22
                  c.ebreak;c.nop;
                  sltu         ra, gp, s2
                  c.or         a3, a2
                  slti         a3, s4, -76
                  bge          s9, a0, 1817f
                  mulhu        t2, t5, t4
                  sltiu        gp, s5, 77
                  c.lui        a6, 23
                  mulhu        s5, s11, s11
                  mulhu        a7, s4, tp
                  c.srli       a5, 22
                  c.ebreak;c.nop;
                  bltu         s3, s8, 1829f
                  c.addi16sp   sp, 32
                  beq          sp, t6, 1821f
1817:             srli         s9, s3, 33
                  c.sub        a4, a0
                  csrrs        t1, 0x340, s2
                  sll          a4, a0, t1
1821:             c.addi4spn   a2, sp, 976
                  bltu         sp, t5, 1841f
                  sra          t1, a1, a2
                  c.ebreak;c.nop;
                  c.addi       a4, 8
                  blt          s5, a2, 1828f
                  c.nop
1828:             .4byte 0x00100073 # ebreak
1829:             ori          t3, t0, 920
                  sltiu        a5, s3, 1067
                  csrrc        ra, 0x340, t6
                  srli         t3, s0, 3
                  srli         s11, a7, 3
                  bne          s5, s1, 1852f
                  c.srai       a3, 29
                  mul          a0, ra, zero
                  c.or         a5, a0
                  c.mv         t1, t6
                  slliw        a3, t3, 13
                  c.subw       s0, a0
1841:             beq          a6, a5, 1857f
                  sltiu        s2, t0, -558
                  c.lui        s11, 7
                  bne          s3, t6, 1858f
                  divu         a1, t1, s3
                  mulhu        s10, a4, t0
                  c.addi4spn   a0, sp, 576
                  slt          t6, a5, a0
                  sub          s8, zero, a6
                  c.or         a4, a4
                  addw         s7, s0, a3
1852:             remu         gp, s11, t0
                  div          s5, s4, t1
                  csrrwi       s7, 0x340, 25
                  sra          s2, sp, s7
                  c.addiw      t1, 2
1857:             c.addi16sp   sp, -16
1858:             auipc        a4, 179222
                  divuw        s3, s1, a2
                  sltu         a2, s11, t4
                  .4byte 0x00100073 # ebreak
                  c.li         a2, -1
                  sraiw        a1, t4, 26
                  and          s0, tp, s1
                  addw         s3, a1, t3
                  srl          s10, zero, t5
                  c.add        a6, t4
                  slt          sp, s2, s0
                  c.addw       s0, a3
                  xori         a5, a7, 1222
                  sub          zero, s11, zero
                  csrrs        s2, 0x340, s3
                  mulhu        zero, s0, t2
                  srai         ra, s9, 14
                  csrrsi       t3, 0x340, 0
                  subw         s8, a2, t1
                  sra          a7, s2, s3
                  c.ebreak;c.nop;
                  csrrci       t5, 0x340, 0
                  mulh         gp, a3, a1
                  csrrw        t0, 0x340, t1
                  xori         t0, a1, 705
                  beq          tp, a6, 1888f
                  sraiw        a3, s1, 9
                  remw         sp, s4, s7
                  c.addi       s3, -1
                  c.add        a5, ra
1888:             slliw        a1, s1, 26
                  c.and        a4, a1
                  sllw         s7, a6, s6
                  divu         a0, s4, a4
                  sltu         s5, t1, a6
                  nop
                  andi         gp, s3, 415
                  csrrw        a3, 0x340, t3
                  divuw        gp, a4, zero
                  srl          s8, s6, t5
                  srai         zero, s3, 45
                  or           a7, a3, s6
                  mulh         sp, a1, s0
                  csrrw        s5, 0x340, s3
                  auipc        s5, 528607
                  slliw        t1, a7, 4
                  nop
                  c.bnez       a2, 1917f
                  c.andi       a4, 15
                  remuw        a5, a5, sp
                  lui          s0, 1012238
                  c.bnez       a0, 1918f
                  c.addi16sp   sp, 448
                  remw         ra, tp, a7
                  c.or         a5, s0
                  sltiu        s8, s0, -824
                  csrrci       a1, 0x340, 0
                  fence
                  bge          a2, t6, 1918f
1917:             c.xor        s0, a2
1918:             sltu         s10, tp, s7
                  c.and        a3, a3
                  xori         s9, s1, -1979
                  and          a0, sp, t5
                  mul          s9, a3, a4
                  bltu         tp, tp, 1931f
                  bne          t2, t2, 1938f
                  nop
                  add          s8, sp, s1
                  remu         t0, s3, a7
                  slliw        t1, s1, 6
                  srl          s2, t3, s7
                  c.subw       a5, a1
1931:             subw         a5, t6, a0
                  divuw        t3, t6, t5
                  c.addi       t0, -1
                  subw         zero, sp, a3
                  lui          s11, 943226
                  sra          s3, t5, a3
                  rem          tp, s10, t2
1938:             c.add        t2, s2
                  bge          s9, t4, 1946f
                  or           a6, s10, s11
                  subw         ra, a3, t5
                  csrrwi       t1, 0x340, 7
                  srliw        zero, s8, 0
                  fence
                  auipc        a3, 363724
1946:             xori         a2, s2, -120
                  bne          t5, a7, 1961f
                  divw         t1, t5, s7
                  sllw         a2, gp, a4
                  sraiw        ra, t4, 25
                  c.lui        t0, 22
                  fence.i
                  sraw         tp, s0, t0
                  c.or         a3, s0
                  lui          t3, 743110
                  c.slli       s9, 29
                  slt          a5, t4, ra
                  sraiw        gp, a2, 24
                  fence.i
                  c.sub        a1, a2
1961:             c.ebreak;c.nop;
                  csrrsi       t3, 0x340, 14
                  remw         t5, a7, s9
                  slli         a7, zero, 24
                  divw         s7, t1, s0
                  addw         a0, s3, s2
                  addi         t1, t5, 1019
                  c.subw       s0, a2
                  blt          tp, s4, 1983f
                  c.xor        a1, a5
                  auipc        s8, 727459
                  remw         a1, zero, s1
                  c.beqz       a4, 1993f
                  or           a0, a3, a5
                  nop
                  sltu         t5, t3, t5
                  srli         a2, a7, 31
                  mulw         t0, ra, t4
                  srli         tp, s6, 38
                  c.xor        a4, a0
                  mul          s11, a5, t1
                  c.lui        s5, 29
1983:             bltu         t5, s5, 1986f
                  srai         t2, s2, 25
                  c.addi       a4, -1
1986:             beq          t3, s11, 1988f
                  add          s7, t1, s3
1988:             c.slli       a7, 13
                  c.beqz       a4, 1991f
                  c.andi       a5, 4
1991:             c.ebreak;c.nop;
                  bne          a3, zero, 2006f
1993:             sltiu        s10, s8, -165
                  c.slli       t1, 8
                  c.nop
                  divuw        s10, t6, gp
                  csrrci       ra, 0x340, 0
                  slti         t6, s1, -198
                  fence
                  c.addw       a2, a0
                  divu         s10, a2, s0
                  mulhu        a2, a7, s6
                  remuw        gp, a3, s0
                  lui          s11, 776904
                  csrrci       s2, 0x340, 24
2006:             srai         a3, t4, 40
                  mulhsu       a1, zero, sp
                  rem          s8, t3, s1
                  and          gp, a4, a2
                  slt          s9, t3, t2
                  auipc        gp, 693435
                  c.addw       a4, a1
                  subw         s10, s0, t1
                  bge          s8, sp, 2032f
                  addw         a6, a4, t4
                  csrrc        a3, 0x340, a2
                  mulw         s5, s1, t4
                  divuw        s10, t2, gp
                  slt          sp, s8, s5
                  srai         ra, s7, 30
                  slti         t0, a3, -1520
                  ori          a4, zero, -1134
                  c.li         ra, 14
                  c.srli       s0, 5
                  c.add        a0, a4
                  slti         a5, tp, 987
                  c.addi       s10, 26
                  c.srai       a1, 3
                  c.ebreak;c.nop;
                  srl          zero, s3, s0
                  c.addi4spn   s0, sp, 576
2032:             mulw         t0, s0, s9
                  c.addw       a5, a0
                  divuw        s2, t0, a5
                  c.or         a3, a4
                  sllw         ra, t1, ra
                  sll          s7, t5, s3
                  c.srli       a4, 6
                  c.srli       a3, 4
                  mulw         s0, a0, t6
                  srli         t6, t4, 56
                  xor          a5, a3, ra
                  c.add        a3, tp
                  sll          sp, a6, s5
                  srlw         s7, s11, s2
                  csrrwi       tp, 0x340, 8
                  remw         ra, s4, a4
                  sraw         s8, a1, a5
                  csrrw        zero, 0x340, a0
                  c.addi       t5, -1
                  subw         a5, t0, t3
                  c.addi       a4, -1
                  c.lui        t5, 3
                  xor          zero, t4, a5
                  srlw         t0, s7, a1
                  c.ebreak;c.nop;
                  csrrwi       a5, 0x340, 15
                  bne          s10, s1, 2071f
                  csrrsi       t5, 0x340, 0
                  mulhu        a0, s11, s6
                  c.srli       s0, 25
                  sll          s9, t1, gp
                  subw         t3, s11, s7
                  add          s4, tp, t2
                  csrrwi       s8, 0x340, 12
                  divuw        a3, s6, sp
                  sra          s10, s8, sp
                  c.ebreak;c.nop;
                  divw         a3, s11, t5
                  c.addi       s3, 8
2071:             sub          a0, s2, t5
                  slliw        t6, s6, 5
                  srlw         s8, tp, s6
                  srli         a3, a1, 29
                  bge          s3, t4, 2093f
                  c.addi       a6, -1
                  csrrci       s7, 0x340, 0
                  srai         t2, t5, 37
                  rem          s11, s8, s0
                  mul          s11, s4, a0
                  c.addw       s0, s0
                  srliw        s8, s11, 20
                  ori          t5, t3, 1586
                  c.andi       s0, 7
                  bgeu         s6, t0, 2096f
                  c.addi4spn   a2, sp, 464
                  csrrci       a6, 0x340, 19
                  sub          s5, a3, a4
                  c.addi4spn   a3, sp, 544
                  mulh         s11, s2, s3
                  la           a4, region_1+229 #start load_store_instr_stream_1
                  la           a3, region_0+307 #start load_store_instr_stream_0
                  lb           ra, 24(a4)
                  lbu          s11, -14(a3)
                  lbu          a2, 246(a4)
                  lbu          t1, 143(a4)
                  sb           a0, -82(a4)
                  lh           zero, -111(a4)
                  lb           ra, -4(a3)
                  lb           a0, -14(a3)
                  lbu          ra, -105(a4)
                  sh           s3, 9(a3)
                  sb           a3, 122(a4)
                  lhu          zero, -11(a3)
                  lbu          s8, 100(a4) #end load_store_instr_stream_1
                  lbu          t2, 15(a3) #end load_store_instr_stream_0
                  srai         s3, gp, 29
                  slti         a1, s10, 1347
2093:             addi         s3, a3, 1581
                  sra          s0, s11, a5
                  remw         t1, s4, s9
2096:             c.or         a2, a0
                  slliw        t2, t5, 8
                  c.addi4spn   a0, sp, 80
                  mulhsu       s2, zero, t6
                  c.srli       a3, 19
                  c.mv         t5, a1
                  c.addi4spn   a5, sp, 688
                  sraw         a3, a3, s11
                  srai         gp, a7, 4
                  csrrci       a0, 0x340, 0
                  c.addi4spn   a0, sp, 832
                  csrrs        s2, 0x340, a7
                  csrrci       s10, 0x340, 21
                  csrrs        a4, 0x340, a7
                  sll          s2, a0, tp
                  c.xor        a4, s1
                  remw         a0, a4, t2
                  .4byte 0x00100073 # ebreak
                  blt          tp, sp, 2126f
                  sll          a1, t2, s11
                  xor          a4, s10, a6
                  c.li         a2, 16
                  fence.i
                  mulw         s10, tp, a2
                  ori          sp, a5, -1427
                  c.addi4spn   a3, sp, 640
                  beq          t3, gp, 2142f
                  c.srli       s0, 23
                  xori         s10, t5, -29
                  xor          tp, a5, s9
2126:             c.or         a5, s1
                  srl          t3, s3, a3
                  csrrc        s0, 0x340, a3
                  c.addi       a1, -1
                  mulhsu       a1, gp, s11
                  slli         a6, s8, 35
                  mul          a4, a0, gp
                  xori         a4, t3, -366
                  c.and        a1, a3
                  slliw        sp, s7, 8
                  and          s11, s1, a2
                  c.nop
                  srlw         t5, s1, s5
                  srai         a5, a1, 46
                  remuw        sp, zero, s8
                  fence.i
2142:             auipc        a3, 821622
                  c.addi16sp   sp, -16
                  c.addi4spn   s0, sp, 496
                  divuw        a2, t0, s4
                  .4byte 0x00100073 # ebreak
                  divu         s11, t1, zero
                  bge          t6, s6, 2162f
                  bne          ra, s6, 2167f
                  c.lui        a5, 18
                  andi         a4, ra, 277
                  lui          sp, 295214
                  c.add        s9, t0
                  csrrs        s3, 0x340, s3
                  csrrw        a6, 0x340, a5
                  mul          t2, t0, tp
                  srliw        s0, s7, 2
                  c.addi4spn   a2, sp, 944
                  addiw        s7, t3, -1682
                  srlw         s5, s4, s3
                  add          a1, s4, a7
2162:             srliw        a0, s5, 4
                  div          a1, s10, a7
                  sub          a4, a3, s11
                  add          s0, a7, a4
                  sraw         s8, s3, s2
2167:             sub          s4, a5, t2
                  csrrci       ra, 0x340, 21
                  c.slli       s5, 13
                  addw         sp, s11, t5
                  fence
                  csrrw        zero, 0x340, s1
                  mulw         sp, t5, tp
                  c.or         a3, a3
                  subw         s3, t6, t2
                  csrrwi       sp, 0x340, 6
                  c.subw       s0, a4
                  lui          s3, 225478
                  c.subw       a0, a0
                  c.lui        s2, 22
                  csrrci       s7, 0x340, 0
                  addiw        s7, s3, -1675
                  mul          t1, a5, t4
                  .4byte 0x00100073 # ebreak
                  slli         s4, zero, 6
                  xor          s7, sp, s8
                  csrrci       s3, 0x340, 0
                  mul          a7, s7, a2
                  blt          t4, t3, 2198f
                  or           s0, a1, a2
                  csrrci       tp, 0x340, 7
                  csrrc        a6, 0x340, s8
                  slti         s2, s9, 1851
                  bne          t6, t2, 2211f
                  addw         a1, s3, s6
                  sub          t3, s9, ra
                  remuw        t5, a1, a3
2198:             c.srli       a0, 7
                  c.xor        s0, a3
                  sltu         t6, t5, s3
                  fence
                  sltu         a2, a1, s5
                  auipc        tp, 663201
                  mulw         t6, a5, s10
                  slt          a5, s2, t6
                  c.lui        a7, 31
                  slli         s9, a3, 60
                  c.mv         t5, s10
                  c.and        a4, a5
                  c.nop
2211:             rem          t3, t1, a2
                  add          t1, s7, sp
                  addw         a1, s2, a5
                  .4byte 0x00100073 # ebreak
                  csrrci       s10, 0x340, 0
                  mulw         s9, s9, t5
                  .4byte 0x00100073 # ebreak
                  sraiw        a0, s8, 12
                  c.beqz       a1, 2224f
                  mulw         a4, t5, a3
                  blt          s3, a5, 2239f
                  div          t2, s0, s7
                  sll          gp, s11, s2
2224:             divuw        s8, tp, s1
                  c.nop
                  or           sp, tp, t3
                  sltiu        t6, s7, 1586
                  sraiw        t1, s3, 1
                  c.bnez       a4, 2232f
                  addiw        a6, s6, 1529
                  remw         s0, zero, s0
2232:             srai         t6, s5, 31
                  addiw        s7, t1, 1670
                  beq          a1, a3, 2241f
                  divuw        s2, t0, t4
                  c.addi16sp   sp, 48
                  sra          gp, s1, a6
                  slti         t1, ra, 1785
2239:             divuw        a1, t6, t4
                  subw         a1, ra, a6
2241:             c.mv         a7, s0
                  srli         t5, s10, 19
                  mulh         s5, t3, a6
                  slt          sp, a3, a1
                  div          a3, s0, s4
                  c.ebreak;c.nop;
                  slti         ra, ra, -960
                  bge          s6, s4, 2263f
                  c.andi       a1, 27
                  c.bnez       a5, 2258f
                  addi         a2, s3, 747
                  div          s7, sp, a7
                  c.li         tp, -1
                  slti         s10, a6, -414
                  c.addi16sp   sp, 160
                  csrrw        a0, 0x340, t2
                  c.andi       s0, -1
2258:             divw         gp, a0, s11
                  c.sub        a1, a0
                  c.ebreak;c.nop;
                  sltu         s11, gp, s1
                  divw         gp, s4, a4
2263:             c.ebreak;c.nop;
                  c.ebreak;c.nop;
                  mulh         tp, s3, zero
                  c.beqz       a0, 2282f
                  remuw        a7, t4, a1
                  divw         s3, zero, a2
                  bne          t1, t2, 2281f
                  bltu         s4, s1, 2276f
                  divu         s3, s3, s7
                  andi         a7, t4, 222
                  lui          t3, 944938
                  c.addiw      a4, 30
                  c.ebreak;c.nop;
2276:             c.addi4spn   a1, sp, 864
                  c.addiw      s4, 1
                  sra          s11, s3, sp
                  bge          a1, s8, 2284f
                  mulhsu       t1, s6, zero
2281:             .4byte 0x00100073 # ebreak
2282:             sraiw        t1, a5, 0
                  xori         t0, t6, -1504
2284:             and          a7, s2, ra
                  c.srli       a2, 30
                  c.xor        a2, s1
                  mulw         ra, zero, gp
                  rem          a2, t4, s11
                  c.addiw      s2, 27
                  slti         a2, t2, 229
                  sltiu        t2, a3, -1998
                  rem          s4, a2, zero
                  auipc        t2, 314240
                  srlw         t1, s3, sp
                  mulhsu       t3, s11, sp
                  c.and        a3, a1
                  nop
                  mulw         s11, a1, t5
                  divuw        s10, s11, a4
                  sltu         s7, a1, s11
                  fence
                  subw         zero, a5, a1
                  divuw        a5, t0, tp
                  c.addiw      a3, -1
                  bltu         sp, s9, 2324f
                  nop
                  c.srli       a1, 2
                  and          zero, a1, zero
                  fence
                  c.addiw      t1, 25
                  mulw         sp, a0, gp
                  c.li         a7, -1
                  c.beqz       a3, 2316f
                  sub          tp, t5, t2
                  c.nop
2316:             c.li         ra, 9
                  csrrw        a4, 0x340, a2
                  blt          gp, a6, 2320f
                  c.subw       a4, a0
2320:             remu         a7, s1, a0
                  and          t5, t0, s7
                  sraiw        gp, t0, 9
                  sltiu        a4, t4, -1146
2324:             c.nop
                  subw         a4, ra, s6
                  andi         a1, s8, 1421
                  srl          s7, s9, t3
                  c.addiw      s3, -1
                  c.ebreak;c.nop;
                  c.li         a5, 8
                  c.bnez       a2, 2344f
                  div          a3, a3, gp
                  srliw        s4, zero, 10
                  remuw        s9, a6, s4
                  sllw         zero, t1, s7
                  xor          a2, a3, s10
                  mulh         a2, t3, s9
                  xor          s8, t5, a2
                  fence.i
                  subw         s11, zero, t4
                  divu         s11, s7, s10
                  c.addi4spn   a4, sp, 960
                  or           sp, s5, s5
2344:             c.li         a6, -1
                  remuw        a1, s10, a6
                  mul          s7, s5, s3
                  csrrci       sp, 0x340, 0
                  xori         s7, s11, 1193
                  divu         ra, s4, s5
                  bge          a7, s5, 2368f
                  c.and        a3, a2
                  slli         a5, s6, 7
                  blt          s10, s4, 2367f
                  remw         gp, a4, s10
                  beq          s4, ra, 2375f
                  mulhsu       t3, s10, a4
                  auipc        s4, 552743
                  c.sub        a4, a0
                  c.add        ra, sp
                  nop
                  csrrs        s3, 0x340, a0
                  bgeu         zero, s2, 2376f
                  csrrwi       a5, 0x340, 21
                  c.andi       a2, 10
                  c.srai       a3, 12
                  .4byte 0x00100073 # ebreak
2367:             sll          s11, s9, a0
2368:             or           s3, s1, t3
                  add          sp, s6, s3
                  subw         a2, t3, s3
                  add          s7, s0, s2
                  slliw        gp, a4, 7
                  or           s2, t4, s1
                  mulhu        a0, sp, a7
2375:             divw         a0, s1, s0
2376:             blt          zero, t5, 2388f
                  rem          s0, s11, a6
                  srli         a7, t0, 44
                  mul          zero, s4, a7
                  srli         s9, a0, 29
                  sraiw        s9, s6, 22
                  auipc        s9, 557939
                  csrrsi       s3, 0x340, 17
                  sub          sp, s11, a4
                  c.addi16sp   sp, 176
                  fence.i
                  c.addi16sp   sp, 16
2388:             fence.i
                  fence
                  slli         t0, t4, 56
                  sltu         t6, s0, s6
                  csrrwi       a0, 0x340, 27
                  addw         gp, s9, s11
                  beq          a2, a0, 2396f
                  remw         s7, gp, s10
2396:             or           ra, a1, tp
                  c.addi4spn   a4, sp, 304
                  c.mv         s2, ra
                  c.slli       s7, 10
                  bltu         t1, a0, 2414f
                  ori          t3, s8, 1319
                  addiw        s10, tp, 16
                  c.sub        a3, a2
                  c.or         a3, a4
                  c.li         s3, -1
                  c.add        sp, a3
                  csrrw        a7, 0x340, a2
                  c.bnez       a0, 2427f
                  remw         t6, t0, a7
                  rem          gp, s5, t0
                  c.nop
                  slliw        t3, t1, 14
                  sltu         a2, a1, s5
2414:             c.srai       a3, 23
                  slliw        a4, tp, 18
                  lui          t5, 940205
                  c.li         s5, -1
                  c.addi4spn   a3, sp, 160
                  csrrc        t1, 0x340, ra
                  slliw        s8, s0, 13
                  bge          a3, zero, 2439f
                  c.slli       s11, 26
                  c.nop
                  slliw        a2, s11, 29
                  c.beqz       a1, 2430f
                  csrrc        s8, 0x340, sp
2427:             remuw        t1, s1, sp
                  mulw         s5, a2, s11
                  c.srli       a3, 20
2430:             c.li         a5, -1
                  csrrs        s3, 0x340, ra
                  c.addi       t5, 4
                  sub          sp, s5, a6
                  lui          tp, 602937
                  remw         s8, s11, s5
                  slli         sp, gp, 58
                  csrrw        a3, 0x340, s11
                  divuw        tp, a5, s0
2439:             c.mv         s7, s2
                  slli         gp, t1, 61
                  subw         ra, t3, a7
                  slli         s7, s7, 18
                  c.lui        tp, 4
                  srli         s4, a5, 55
                  c.slli       a4, 29
                  c.or         a4, a4
                  c.mv         t5, sp
                  mulhsu       t5, a1, s9
                  c.slli       tp, 3
                  c.beqz       s0, 2455f
                  srliw        t1, s11, 13
                  sraiw        t3, s10, 31
                  bge          s2, gp, 2465f
                  c.li         s3, -1
2455:             rem          a4, a4, a5
                  .4byte 0x00100073 # ebreak
                  c.ebreak;c.nop;
                  and          s8, zero, t2
                  c.li         sp, 14
                  sll          s3, s10, s1
                  addiw        s7, t6, -1299
                  subw         a5, t6, tp
                  sltiu        a0, s8, 1470
                  c.bnez       a1, 2480f
2465:             mulh         ra, a7, gp
                  slliw        a4, zero, 29
                  divuw        s0, s2, s4
                  xori         a6, ra, 1087
                  sraiw        a5, tp, 20
                  srlw         s11, s6, t5
                  csrrwi       t2, 0x340, 5
                  subw         s11, t1, t3
                  c.bnez       a2, 2490f
                  sra          s2, s1, s0
                  csrrs        t5, 0x340, t1
                  csrrc        s8, 0x340, t4
                  blt          a4, zero, 2491f
                  c.xor        a3, a1
                  sub          gp, a4, s11
2480:             c.andi       a4, -1
                  c.mv         a6, s9
                  remu         t2, t2, a0
                  div          a0, a4, a2
                  csrrwi       s2, 0x340, 8
                  xor          a7, a2, s3
                  c.beqz       a5, 2500f
                  bge          s11, a4, 2494f
                  c.mv         s2, s5
                  c.addw       a4, a2
2490:             c.or         s0, s1
2491:             srai         s4, sp, 44
                  sra          t6, a0, s10
                  mulhsu       ra, t1, a3
2494:             c.srai       a5, 30
                  addi         t1, s5, -848
                  srli         gp, t4, 3
                  remu         s5, s3, tp
                  c.addi4spn   a1, sp, 656
                  c.addi16sp   sp, -16
2500:             sltu         s0, t4, a3
                  slti         a7, s3, -241
                  bltu         a7, s4, 2520f
                  c.or         a1, a2
                  c.xor        a1, a1
                  sub          s9, sp, a0
                  csrrc        ra, 0x340, a3
                  srai         a4, a5, 10
                  c.xor        a3, s1
                  sll          t5, s6, zero
                  csrrs        a5, 0x340, s6
                  xori         gp, a6, -1392
                  divuw        s0, s8, t5
                  fence
                  remu         zero, tp, t1
                  subw         a5, a2, t6
                  addw         s0, a2, zero
                  c.and        a4, a3
                  and          s9, s0, a0
                  sra          sp, tp, sp
2520:             c.add        s8, s2
                  csrrci       a7, 0x340, 0
                  c.ebreak;c.nop;
                  c.srai       a1, 5
                  sltu         s5, s2, s7
                  sll          t1, s8, tp
                  beq          a2, t3, 2546f
                  mulw         s3, s2, a5
                  c.mv         s7, ra
                  c.and        a1, s1
                  bgeu         s4, s7, 2536f
                  c.lui        t1, 10
                  c.addiw      a6, 2
                  c.subw       a5, a3
                  csrrw        sp, 0x340, s4
                  beq          t6, t2, 2543f
2536:             slt          a0, s2, ra
                  mulhu        s10, s1, s9
                  c.slli       a2, 12
                  ori          a2, a3, 2046
                  c.or         a1, s1
                  srl          s7, s11, t1
                  c.addiw      t0, -1
2543:             c.mv         tp, a6
                  c.srli       s0, 1
                  bne          s11, t4, 2548f
2546:             mulhsu       zero, s6, s6
                  c.add        t2, s8
2548:             c.addi       t1, -1
                  sub          s9, a0, s8
                  remw         s9, t2, sp
                  slti         t0, s10, -1427
                  c.nop
                  or           a1, s0, a2
                  remu         ra, zero, s7
                  c.mv         s4, s4
                  c.srai       a3, 6
                  bgeu         s10, s5, 2564f
                  blt          s1, a0, 2573f
                  c.subw       s0, a3
                  sllw         s9, t5, a1
                  c.add        t2, s7
                  c.or         a1, a5
                  nop
2564:             divw         t1, s8, t2
                  addiw        sp, t4, 70
                  sraw         a5, zero, sp
                  mulhu        s3, t0, a2
                  c.srai       a4, 11
                  addw         t3, s3, t0
                  sraw         a4, a5, gp
                  bne          sp, a4, 2582f
                  srlw         s0, s0, s2
2573:             bltu         t6, a3, 2591f
                  mulhsu       tp, t3, sp
                  remw         s8, a4, a1
                  c.nop
                  csrrc        s0, 0x340, s0
                  addi         s0, ra, 510
                  c.andi       a4, 6
                  rem          a7, t3, t4
                  srli         t6, t5, 12
2582:             blt          t0, t4, 2591f
                  bge          a0, t3, 2586f
                  xori         t6, s4, -859
                  c.or         a3, s0
2586:             csrrc        s3, 0x340, a3
                  sraiw        zero, s5, 2
                  bge          a4, a5, 2602f
                  xor          a2, s7, t2
                  ori          a4, s6, -676
2591:             auipc        s11, 894979
                  sltiu        t0, a7, -1472
                  rem          sp, s5, s6
                  srliw        gp, t3, 4
                  c.li         s9, -1
                  c.addi       a7, 2
                  mulhsu       s0, s8, s10
                  c.bnez       a1, 2616f
                  fence.i
                  c.addw       a5, a3
                  c.andi       a0, 8
2602:             srli         s10, s10, 50
                  c.or         a0, a4
                  addiw        s5, s8, -72
                  c.srli       a0, 10
                  sraiw        a3, gp, 30
                  remw         a0, s0, t5
                  csrrs        a4, 0x340, t2
                  c.subw       a0, s0
                  divw         a0, tp, t5
                  srli         a2, t5, 21
                  csrrwi       tp, 0x340, 22
                  .4byte 0x00100073 # ebreak
                  c.slli       a5, 5
                  mulhsu       s4, zero, s3
2616:             c.srai       a2, 27
                  remuw        t0, s1, a1
                  sraiw        t2, t5, 3
                  c.nop
                  fence.i
                  sub          t3, gp, t3
                  addw         t0, gp, s5
                  slti         a5, ra, -834
                  csrrw        tp, 0x340, a0
                  sltiu        a1, s5, -1946
                  addi         a5, zero, 6 #init loop 1 counter
                  c.addw       a4, a4
                  rem          s10, zero, ra
                  mulh         a3, t0, zero
                  addi         zero, zero, 0 #init loop 1 limit
                  srli         sp, a3, 48
                  c.li         sp, -1
sub_4_75_1_t:     subw         a3, t5, t0
                  c.slli       s3, 13
                  c.subw       a3, a1
                  c.and        a3, a5
                  addi         a5, a5, -2 #update loop 1 counter
                  c.addi       t6, -1
                  addi         t0, zero, 8 #init loop 0 counter
                  divw         t2, s0, t3
                  div          s2, a1, a2
                  addi         a1, zero, 5 #init loop 0 limit
                  remu         tp, s7, t1
                  .4byte 0x00100073 # ebreak
sub_4_75_0_t:     c.mv         s10, s9
                  and          a0, s11, s6
                  addi         t0, t0, -4 #update loop 0 counter
                  remuw        tp, t6, s11
                  bgeu         t0, a1, sub_4_75_0_t #branch for loop 0
                  csrrs        tp, 0x340, a1
                  c.andi       a0, -1
                  subw         a7, a4, t5
                  sraw         a2, s6, sp
                  c.bnez       a5, sub_4_75_1_t #branch for loop 1
                  auipc        s9, 475359
                  sllw         s7, zero, s4
                  ori          a5, a2, 1537
                  addi         t3, s2, -22
                  slti         s4, a0, -492
                  srai         s7, t0, 33
                  csrrsi       tp, 0x340, 0
                  sllw         gp, t3, s3
                  srli         t5, s3, 44
                  rem          s2, a2, t5
                  fence.i
                  mulhu        zero, a7, s0
                  c.addi16sp   sp, 208
                  remw         a0, s3, gp
                  and          a5, s9, s5
                  c.add        s0, s6
                  nop
                  c.ebreak;c.nop;
                  addw         t1, a5, t1
                  mul          a6, t2, a4
                  c.beqz       a3, 2658f
                  csrrwi       s4, 0x340, 5
                  mulhu        t6, s3, a0
                  slt          a4, a1, t3
                  c.nop
                  slli         s11, tp, 8
                  c.beqz       a2, 2669f
                  c.srli       a4, 1
                  c.beqz       a4, 2662f
                  slti         s0, t4, -1798
                  mulh         s11, a0, t0
                  remuw        s4, tp, sp
                  c.sub        a3, s1
2658:             blt          ra, t5, 2672f
                  csrrc        s8, 0x340, s6
                  mulhu        a3, t3, s2
                  blt          t5, a5, 2669f
2662:             mulw         s8, s0, s0
                  c.srai       a3, 8
                  ori          a6, s2, -1979
                  csrrw        a3, 0x340, s11
                  sub          ra, a4, s4
                  sub          t6, gp, t0
                  c.andi       a2, -1
2669:             c.lui        a7, 25
                  auipc        a0, 948678
                  auipc        a7, 429929
2672:             ori          a6, s2, -522
                  mulw         s8, s9, t3
                  c.xor        a4, a1
                  addiw        s7, t3, 1669
                  srli         t5, s8, 15
                  c.xor        a3, a2
                  c.addi16sp   sp, 112
                  remuw        s8, a2, t1
                  sll          a4, a3, tp
                  csrrw        s9, 0x340, t3
                  c.addi16sp   sp, -16
                  c.srli       a3, 27
                  addiw        sp, t0, 1982
                  c.ebreak;c.nop;
                  and          tp, s11, a5
                  c.or         a5, a3
                  mulh         gp, a5, t1
                  divu         t3, tp, t5
                  addi         t5, s0, -662
                  sltu         t2, zero, t5
                  c.ebreak;c.nop;
                  c.addi16sp   sp, -16
                  andi         s7, t1, -838
                  c.bnez       a1, 2713f
                  sraw         t0, a1, t2
                  mulh         a5, s2, s6
                  divu         a4, zero, t6
                  c.beqz       s0, 2704f
                  sub          a5, a7, t6
                  fence.i
                  fence.i
                  c.srai       a4, 17
2704:             c.beqz       a4, 2706f
                  rem          s2, t4, ra
2706:             c.lui        t6, 9
                  sll          gp, t5, a0
                  mulhsu       a4, tp, a4
                  sltiu        a2, s6, 1442
                  sra          tp, tp, t4
                  srai         sp, a3, 52
                  slti         gp, t5, -1875
2713:             mulhsu       t1, zero, sp
                  c.addw       a4, s0
                  slliw        s11, zero, 31
                  remuw        a0, a2, gp
                  c.beqz       s0, 2728f
                  addi         s4, t2, 1717
                  lui          a6, 396267
                  xor          a7, a4, s3
                  csrrs        a6, 0x340, a4
                  c.andi       a4, -1
                  mulhu        a2, a1, s4
                  divuw        s7, sp, a1
                  c.slli       t2, 14
                  srliw        a0, s2, 28
                  c.addi16sp   sp, -16
2728:             blt          s0, sp, 2748f
                  csrrci       t0, 0x340, 0
                  divu         gp, s0, t3
                  mulhsu       s8, s0, gp
                  c.addiw      s9, -1
                  divw         s4, s4, t3
                  remw         s10, t6, t6
                  sltu         s0, t4, s1
                  remuw        a6, s1, a1
                  addiw        t0, s10, 1945
                  csrrwi       ra, 0x340, 19
                  mulw         s11, s6, s0
                  fence
                  c.sub        s0, a1
                  srliw        s0, a1, 3
                  sll          t0, s0, s4
                  .4byte 0x00100073 # ebreak
                  mulhu        a5, ra, t6
                  c.ebreak;c.nop;
                  addi         s0, a5, 622
2748:             addiw        t5, s4, -1693
                  c.nop
                  addiw        t1, sp, 513
                  addi         a2, s9, -1273
                  csrrwi       a5, 0x340, 23
                  ori          s2, a4, -1752
                  rem          t3, a0, zero
                  la           sp, region_0+999 #start riscv_hazard_instr_stream_3
                  divw         s3, a4, a4
                  sb           s3, -789(sp)
                  remuw        s0, a4, a4
                  mulhu        s0, a3, s3
                  fence
                  remu         a3, a4, s0
                  auipc        zero, 598721
                  c.or         a4, a4
                  lhu          a4, -201(sp)
                  srlw         s9, s3, s0
                  mulw         s0, a4, a4
                  addi         s0, s9, 733
                  lhu          a3, -809(sp)
                  lb           s3, 812(sp)
                  lb           s9, 820(sp)
                  sb           s0, -47(sp)
                  lb           s9, 230(sp)
                  lw           zero, 669(sp)
                  lb           s9, 256(sp)
                  srli         a3, s3, 1
                  .4byte 0x00100073 # ebreak
                  lb           a3, 596(sp)
                  or           a3, a4, s3
                  remw         s3, s3, a4
                  sd           s0, 729(sp)
                  lh           a3, 23(sp)
                  lh           s0, 531(sp)
                  c.sub        a3, s0
                  sb           a3, 924(sp)
                  sh           s9, 3(sp)
                  lh           a4, 327(sp)
                  addw         s3, s3, a3
                  lbu          s3, 882(sp)
                  .4byte 0x00100073 # ebreak
                  andi         s3, a4, 1332
                  c.li         a3, 0
                  andi         a4, a3, -1861
                  sb           a4, 698(sp)
                  c.sub        a3, a3
                  addi         a4, s9, -1041
                  c.nop
                  sllw         zero, zero, a4
                  lb           a4, 466(sp)
                  or           a4, zero, s3
                  sb           a3, -115(sp)
                  remuw        s0, s9, a4
                  sb           zero, -244(sp)
                  lbu          s0, -216(sp) #end riscv_hazard_instr_stream_3
                  c.srli       a2, 19
                  slti         t1, s6, 2002
                  c.beqz       a0, 2764f
                  mulhsu       a3, s3, s10
                  sll          a2, a5, s11
                  sll          a5, a5, t6
                  csrrwi       tp, 0x340, 10
                  sra          t0, s10, s3
                  div          t1, a1, s4
2764:             sub          a0, s3, s9
                  csrrwi       gp, 0x340, 17
                  c.addi       s10, 5
                  csrrci       s0, 0x340, 0
                  rem          s2, t1, a3
                  c.andi       a4, -1
                  srai         s4, t5, 8
                  c.xor        a0, a4
                  sraiw        s2, a6, 3
                  remuw        ra, s10, s0
                  divw         zero, zero, t4
                  srli         a6, s5, 39
                  c.bnez       a3, 2788f
                  addw         s3, s1, s3
                  c.addw       a0, a0
                  addiw        gp, s7, -1787
                  nop
                  add          s7, s6, s11
                  sra          t0, a7, s3
                  c.bnez       s0, 2785f
                  or           a6, a3, a1
2785:             c.addi       ra, 5
                  addiw        a0, s9, -1544
                  csrrw        t1, 0x340, a4
2788:             c.mv         a1, s11
                  srl          a6, t3, s10
                  srlw         gp, s11, gp
                  csrrsi       s0, 0x340, 0
                  sll          t6, t2, s5
                  nop
                  remu         s5, s0, t5
                  addiw        sp, t5, -1799
                  blt          t4, a1, 2812f
                  srli         s8, s0, 11
                  sra          s0, s5, zero
                  mulhu        s11, s10, t2
                  bgeu         s10, zero, 2805f
                  csrrwi       zero, 0x340, 4
                  csrrsi       s11, 0x340, 0
                  mulh         a4, t1, s3
                  c.addi       t3, 7
2805:             or           a1, gp, a2
                  bge          t6, a4, 2825f
                  c.slli       s4, 18
                  c.xor        a3, a0
                  beq          s4, s11, 2816f
                  divu         t2, s8, t1
                  sltu         t1, t6, t0
2812:             beq          a4, t5, 2832f
                  sll          s9, s1, s9
                  c.sub        a5, a4
                  c.and        a0, s0
2816:             remuw        s0, a1, a3
                  c.addi       ra, -1
                  fence.i
                  csrrwi       t1, 0x340, 10
                  c.xor        a3, a2
                  sll          ra, a4, s8
                  andi         t5, a7, 1093
                  c.subw       a0, a4
                  rem          s9, s9, s5
2825:             sltiu        s7, s8, 109
                  divu         s10, a6, t3
                  bne          s9, s1, 2833f
                  remw         s9, s11, s4
                  mulh         a5, a5, t2
                  add          s3, s10, tp
                  c.mv         gp, t4
2832:             mul          a5, s0, s3
2833:             sltiu        s10, s10, 1093
                  c.andi       a1, -1
                  fence
                  mulw         s5, t5, a7
                  csrrw        s3, 0x340, a1
                  c.li         a2, -1
                  c.ebreak;c.nop;
                  xori         s2, s4, 1306
                  mul          ra, t2, zero
                  srliw        a6, a5, 13
                  xor          a0, sp, s0
                  c.addi16sp   sp, -16
                  slt          a3, s6, t6
                  bltu         s9, s1, 2861f
                  and          s11, s9, s2
                  xori         s0, s5, 644
                  divu         s2, a5, s11
                  c.mv         a6, t4
                  divw         s9, t4, a6
                  rem          a4, t6, t1
                  srl          s8, a4, a4
                  sub          a1, s2, s1
                  srli         s10, s2, 51
                  bge          t4, s5, 2873f
                  nop
                  c.slli       a5, 29
                  sll          gp, t6, t6
                  c.ebreak;c.nop;
2861:             c.add        a2, tp
                  c.or         a4, a0
                  mulw         t5, tp, a7
                  srliw        a3, a7, 18
                  subw         s9, t3, s1
                  remuw        tp, a7, t6
                  c.sub        a1, a3
                  sltu         t2, a2, s7
                  addiw        tp, s6, -1364
                  sllw         tp, a2, s0
                  mulw         a4, a7, s6
                  csrrsi       a7, 0x340, 0
2873:             .4byte 0x00100073 # ebreak
                  remw         tp, t1, s7
                  srli         s7, a3, 0
                  bge          s11, s4, 2888f
                  remuw        t1, t1, s4
                  csrrc        t1, 0x340, tp
                  nop
                  or           a3, sp, a7
                  c.and        a3, a4
                  c.andi       a5, -1
                  c.slli       s4, 4
                  csrrwi       a5, 0x340, 2
                  subw         a6, t6, a0
                  bge          t1, s11, 2900f
                  c.beqz       a0, 2901f
2888:             c.and        a0, s1
                  addi         a2, zero, -10 #init loop 1 counter
                  sraiw        s5, t2, 9
                  sltu         s11, s9, s7
                  .4byte 0x00100073 # ebreak
                  addi         s9, zero, -9 #init loop 1 limit
                  ori          ra, s0, 1747
                  c.addiw      a3, 0
sub_4_72_1_t:     div          s5, a0, s6
                  addi         a2, a2, 2 #update loop 1 counter
                  add          t2, s0, s3
                  divu         s7, s11, a2
                  c.sub        a3, a1
                  addi         t0, zero, 9 #init loop 0 counter
                  slti         sp, a4, -1742
                  addi         t5, zero, -9 #init loop 0 limit
                  c.or         s0, s0
                  sraiw        s3, tp, 8
                  andi         s4, gp, -1690
sub_4_72_0_t:     c.mv         s8, t2
                  csrrs        s2, 0x340, s2
                  addi         t0, t0, -2 #update loop 0 counter
                  c.addi       s3, -1
                  beq          t0, t5, sub_4_72_0_t #branch for loop 0
                  divw         t2, a5, s3
                  blt          a2, s9, sub_4_72_1_t #branch for loop 1
                  slti         gp, s4, -21
                  c.subw       a0, a0
                  slli         sp, t0, 36
                  c.addiw      t0, -1
                  c.bnez       a3, 2910f
                  c.sub        a3, a3
                  sltu         s3, zero, t3
                  slliw        t1, s9, 20
                  remw         t5, t5, a3
                  csrrwi       t2, 0x340, 17
                  bne          t5, t0, 2901f
                  c.li         s10, -1
2900:             blt          t4, a0, 2914f
2901:             c.li         sp, -1
                  srl          tp, a0, t6
                  csrrw        a4, 0x340, a0
                  c.sub        s0, a4
                  c.or         a0, a3
                  csrrci       gp, 0x340, 0
                  andi         zero, t3, -619
                  mulw         a3, zero, tp
                  bge          s9, sp, 2916f
2910:             c.mv         s2, s8
                  bne          zero, t4, 2928f
                  csrrc        s5, 0x340, a5
                  c.beqz       a3, 2920f
2914:             mul          a6, t2, t1
                  or           s2, s8, s7
2916:             c.slli       a7, 14
                  srai         s11, a6, 21
                  c.addi       t2, 28
                  srl          a7, s1, s11
2920:             bgeu         t6, t5, 2923f
                  remw         s3, a7, t4
                  c.bnez       a5, 2937f
2923:             mulhu        t6, s0, s2
                  slli         s9, s0, 32
                  c.addiw      tp, 1
                  c.add        t6, s1
                  csrrw        t2, 0x340, t4
2928:             c.li         s7, -1
                  slt          a2, t5, s10
                  csrrwi       t1, 0x340, 20
                  andi         s5, a0, -1752
                  remw         a2, s8, s1
                  beq          t1, a6, 2951f
                  divu         t5, t0, s5
                  sll          zero, a4, s0
                  c.addi16sp   sp, -16
2937:             or           s0, s10, t4
                  slliw        a5, s8, 0
                  auipc        s5, 819670
                  sra          s5, a2, t6
                  sra          a3, s11, t5
                  csrrci       t5, 0x340, 0
                  divuw        s5, a0, ra
                  xor          zero, s6, a7
                  remu         s7, s2, t6
                  c.and        a1, a0
                  csrrs        a0, 0x340, a4
                  remu         t2, s11, s3
                  srlw         s0, a5, a4
                  csrrci       sp, 0x340, 0
2951:             c.xor        a2, a4
                  addi         t1, ra, 1777
                  sllw         s10, t4, a3
                  xori         s11, t6, -291
                  csrrs        sp, 0x340, t0
                  and          s5, a2, a3
                  c.mv         s7, t3
                  lui          t2, 859539
                  c.srli       a1, 21
                  c.sub        a2, a2
                  fence.i
                  .4byte 0x00100073 # ebreak
                  ori          s10, a2, 930
                  srlw         s5, t5, tp
                  c.srai       a2, 8
                  srl          a3, ra, s8
                  lui          t1, 833415
                  remu         s10, ra, a0
                  sllw         tp, sp, a2
                  addi         a3, t0, -1363
                  c.srai       a5, 15
                  slt          s3, sp, s10
                  sub          a7, a7, a2
                  sra          a2, s11, t1
                  c.xor        s0, a2
                  mul          t3, a5, t5
                  csrrsi       tp, 0x340, 0
                  c.slli       a2, 15
                  c.andi       a0, -1
                  c.li         a6, -1
                  c.srai       a3, 15
                  srl          gp, a5, a1
                  slli         sp, t4, 63
                  slti         s7, s0, -847
                  slli         ra, tp, 23
                  c.nop
                  add          s2, t2, t0
                  bgeu         a6, t3, 3004f
                  srl          a7, ra, a7
                  sltiu        tp, a7, -1028
                  csrrsi       a4, 0x340, 0
                  remu         s0, t6, s6
                  sub          ra, s0, s0
                  c.srli       a3, 23
                  remu         s2, s7, s10
                  srai         s9, ra, 56
                  mulh         s10, s10, sp
                  c.srai       a1, 13
                  csrrs        ra, 0x340, t0
                  slt          a1, s11, a1
                  c.addi       t5, -1
                  c.addi4spn   a2, sp, 640
                  c.ebreak;c.nop;
3004:             bne          a6, s8, 3007f
                  slt          t3, a2, s7
                  c.addw       a3, a4
3007:             bge          a4, a5, 3019f
                  nop
                  c.and        a3, a2
                  subw         t5, zero, s0
                  c.andi       a3, 13
                  srai         s9, s4, 21
                  c.lui        t3, 20
                  mulw         tp, t4, a4
                  srl          t5, tp, s3
                  addw         zero, s6, t0
                  fence
                  c.nop
3019:             bgeu         a1, gp, 3030f
                  sllw         tp, t4, t4
                  c.add        s3, s3
                  c.li         a5, -1
                  c.srai       a5, 1
                  bne          s4, t5, 3038f
                  slliw        a2, s10, 16
                  beq          t4, s7, 3031f
                  subw         s10, s6, gp
                  mul          zero, t2, zero
                  add          s5, tp, a7
3030:             .4byte 0x00100073 # ebreak
3031:             c.xor        a2, a2
                  c.addi4spn   a2, sp, 608
                  sllw         a2, s2, s0
                  c.srli       s0, 23
                  divuw        gp, s7, t3
                  rem          a0, gp, gp
                  c.slli       s9, 3
3038:             addi         sp, a2, -361
                  lui          t1, 959887
                  c.or         a1, a3
                  divuw        sp, s4, s2
                  slli         s3, s8, 45
                  csrrsi       s0, 0x340, 0
                  fence
                  xori         t2, s10, 970
                  csrrwi       s0, 0x340, 12
                  sra          t1, gp, a7
                  srli         a3, gp, 38
                  c.addi4spn   a1, sp, 128
                  c.addw       a5, a1
                  c.subw       a4, a4
                  c.mv         a5, t2
                  c.add        sp, s5
                  sra          a4, gp, s9
                  addiw        t5, ra, 1433
                  sll          s0, s7, t0
                  addiw        a4, s8, -798
                  c.mv         gp, s10
                  la           s7, region_0+1088 #start load_store_instr_stream_1
                  la           t1, region_1+1967 #start load_store_instr_stream_0
                  lbu          s4, 307(s7)
                  lb           s0, -331(s7)
                  lbu          a1, 487(s7)
                  lbu          a1, -1(t1)
                  lb           a6, 282(s7)
                  sb           sp, -843(t1)
                  lb           a7, 739(s7)
                  lh           s5, -1147(t1)
                  sh           sp, -484(s7)
                  sh           sp, -203(t1)
                  lb           s0, -879(s7)
                  sb           gp, -789(s7)
                  sd           s3, 312(s7)
                  lb           a6, -393(t1)
                  lb           s11, 396(s7) #end load_store_instr_stream_1
                  lb           t3, -1110(t1) #end load_store_instr_stream_0
                  remuw        s3, t2, s7
                  or           tp, gp, t2
                  mulw         s10, t6, s9
                  auipc        a4, 146394
                  c.addw       a1, a5
                  csrrwi       s8, 0x340, 13
                  addiw        t5, s10, 1192
                  c.lui        tp, 16
                  slt          s11, s2, s7
                  c.addi4spn   a3, sp, 176
                  srlw         t1, s10, s4
                  sltiu        a3, s4, -1521
                  c.lui        s10, 5
                  csrrc        s5, 0x340, ra
                  slli         s3, a2, 15
                  addi         tp, s4, -412
                  fence
                  sub          t0, s1, gp
                  subw         a0, s8, t1
                  .4byte 0x00100073 # ebreak
                  divuw        a3, gp, s7
                  slti         s9, a0, -1734
                  blt          s1, s8, 3083f
                  sra          t0, a5, t1
3083:             c.slli       sp, 23
                  divu         s11, ra, a5
                  slliw        t1, t2, 7
                  xori         a3, a5, 2014
                  c.li         s3, -1
                  bgeu         tp, s3, 3093f
                  c.srli       a3, 20
                  divuw        a4, s7, s5
                  slti         t5, a7, -622
                  c.addiw      s0, 30
3093:             xor          t2, zero, s1
                  c.ebreak;c.nop;
                  xori         a7, s1, -636
                  c.addi4spn   a1, sp, 704
                  and          t2, a3, a6
                  csrrwi       sp, 0x340, 0
                  subw         s3, a3, s10
                  csrrwi       s8, 0x340, 15
                  csrrc        s2, 0x340, s6
                  xori         t1, s4, 1673
                  xori         s10, t2, -1226
                  lui          a3, 899380
                  srl          s0, s10, s8
                  blt          sp, s7, 3108f
                  csrrsi       tp, 0x340, 0
3108:             csrrwi       t2, 0x340, 29
                  c.addw       a2, a1
                  remw         t6, gp, gp
                  srai         s4, s8, 59
                  blt          s9, a3, 3126f
                  beq          s0, t6, 3119f
                  c.addiw      s4, -1
                  sltu         t5, a7, a1
                  mulh         sp, s4, s3
                  bltu         s10, s11, 3137f
                  andi         s8, s10, -1156
3119:             bgeu         ra, s9, 3133f
                  andi         s9, a4, 319
                  nop
                  fence.i
                  sra          s9, a0, s5
                  bltu         s3, a2, 3136f
                  c.mv         t1, a2
3126:             c.xor        a1, a4
                  andi         a1, a6, 1607
                  sltu         s2, t2, a6
                  c.or         a0, s1
                  sllw         s11, a3, s11
                  c.addi16sp   sp, -16
                  blt          ra, a4, 3141f
3133:             slliw        t5, a3, 30
                  subw         a6, s7, a3
                  c.bnez       s0, 3155f
3136:             add          a3, s5, a1
3137:             addw         t6, a3, a0
                  c.beqz       a0, 3156f
                  bgeu         s0, gp, 3158f
                  remw         s10, sp, s3
3141:             csrrsi       s2, 0x340, 9
                  c.bnez       s0, 3160f
                  c.addiw      a3, 25
                  addiw        t5, s9, -1888
                  bgeu         s4, s1, 3153f
                  rem          a1, s8, s11
                  c.sub        a5, a3
                  fence
                  andi         zero, s5, -1617
                  c.nop
                  c.ebreak;c.nop;
                  c.li         gp, -1
3153:             divw         s8, s4, a3
                  csrrw        a6, 0x340, gp
3155:             sll          s9, s1, t2
3156:             c.mv         ra, t0
                  ori          s3, s9, 1368
3158:             div          s5, a2, ra
                  divw         tp, a4, t5
3160:             xor          a6, t4, s7
                  c.srli       s0, 29
                  c.addw       a4, a0
                  srai         zero, gp, 4
                  rem          sp, t3, a5
                  or           t6, s9, s5
                  mulhu        s8, sp, t0
                  slli         s8, s11, 7
                  bltu         t1, a4, 3182f
                  fence.i
                  sraw         ra, s6, gp
                  c.mv         a2, tp
                  fence
                  ori          a2, s3, -926
                  mulhsu       a3, t1, s2
                  divw         a5, s0, a3
                  mulhsu       a1, tp, s1
                  csrrw        s2, 0x340, t2
                  lui          a4, 203943
                  c.bnez       a1, 3197f
                  ori          a5, t5, -1616
                  divu         a4, s4, t6
3182:             sub          a1, t5, t3
                  mul          sp, t5, a3
                  c.and        a2, a4
                  srl          s3, t2, t5
                  c.addw       a5, a1
                  slti         a2, a3, -1658
                  addw         s9, a6, t5
                  c.mv         a2, tp
                  addi         s2, zero, -1721
                  csrrs        t3, 0x340, ra
                  csrrci       a6, 0x340, 0
                  sll          a2, a0, s6
                  c.xor        a0, a5
                  srliw        t0, s0, 29
                  mul          a4, a4, t2
3197:             bgeu         s5, t2, 3211f
                  or           zero, s6, a6
                  srl          a4, s11, t0
                  add          a4, sp, s8
                  sll          s7, s3, s5
                  csrrwi       s7, 0x340, 13
                  c.addw       a2, a1
                  auipc        t5, 1011218
                  rem          a4, a5, t6
                  c.add        a6, a3
                  bgeu         s8, s10, 3220f
                  mulw         s8, t1, s2
                  c.or         a2, s0
                  srl          s11, t0, ra
3211:             addw         a4, a4, gp
                  c.or         s0, a5
                  auipc        s4, 87253
                  fence.i
                  slti         t6, ra, -1657
                  srai         s3, a1, 19
                  c.andi       s0, -1
                  xor          s4, zero, t1
                  add          s7, a4, t4
3220:             c.andi       a3, 2
                  subw         s9, s2, t6
                  fence.i
                  sub          t2, ra, t1
                  sub          t6, t3, s7
                  c.or         s0, s0
                  sllw         t0, t0, s8
                  xor          s5, tp, t5
                  csrrsi       t1, 0x340, 26
                  divuw        a0, s9, gp
                  csrrci       sp, 0x340, 0
                  mulw         s0, s6, t3
                  sltiu        s4, s0, 259
                  bgeu         gp, gp, 3251f
                  mulhsu       t0, a5, t3
                  remuw        a0, s6, s2
                  c.srai       a5, 17
                  sllw         t1, sp, s8
                  c.nop
                  csrrs        t6, 0x340, zero
                  mulhsu       s2, t3, a3
                  lui          a3, 724337
                  bne          a0, a3, 3256f
                  fence.i
                  csrrwi       a3, 0x340, 1
                  csrrs        s11, 0x340, t3
                  c.andi       a5, -1
                  rem          t3, a2, a4
                  c.andi       a5, -1
                  slli         t3, s4, 2
                  divu         t1, s1, a6
3251:             srai         s5, ra, 21
                  divuw        t2, s10, a6
                  c.nop
                  c.srai       a1, 31
                  c.ebreak;c.nop;
3256:             c.xor        a2, a2
                  c.lui        s9, 17
                  c.beqz       s0, 3276f
                  srai         a1, t0, 38
                  c.subw       a0, a5
                  addiw        t2, a3, 638
                  bltu         s10, s3, 3265f
                  c.ebreak;c.nop;
                  c.or         a2, a2
3265:             c.and        a0, a2
                  remu         a0, tp, s4
                  addw         a2, t5, s5
                  sltiu        s2, s9, -277
                  remu         a7, s3, t2
                  andi         t2, s8, -1817
                  xori         s7, t5, -1951
                  and          s11, a6, a3
                  csrrci       t3, 0x340, 0
                  c.nop
                  c.addi       a6, -1
3276:             ori          a1, s4, 1206
                  mulhsu       tp, s11, a3
                  c.srli       a1, 3
                  xori         a2, a0, -1931
                  csrrsi       s4, 0x340, 0
                  csrrc        t6, 0x340, gp
                  divuw        sp, s8, a1
                  c.lui        t1, 31
                  andi         a4, s10, -791
                  c.sub        a2, a3
                  c.xor        a0, a3
                  sll          s3, s0, s7
                  c.addw       a3, a2
                  auipc        s7, 262732
                  slliw        t1, a2, 21
                  auipc        s0, 918909
                  csrrw        s0, 0x340, s5
                  divu         s9, s4, t3
                  subw         a4, ra, a7
                  andi         a2, a3, 2015
                  c.xor        a2, a2
                  remuw        tp, a4, a1
                  c.li         t3, 27
                  c.sub        a4, s0
                  bge          a2, t2, 3314f
                  csrrw        a7, 0x340, s5
                  c.srai       a1, 14
                  blt          t6, s2, 3311f
                  sraw         t0, a3, t2
                  c.ebreak;c.nop;
                  divuw        gp, ra, s6
                  c.subw       a0, a3
                  sra          a3, t0, t4
                  csrrs        a5, 0x340, s9
                  nop
3311:             mulhsu       a5, t6, s8
                  sub          tp, a7, s10
                  sraiw        a4, a0, 3
3314:             add          a4, a3, s10
                  c.slli       s5, 8
                  srlw         s11, s6, a0
                  c.addi4spn   a0, sp, 80
                  xori         t1, s11, 1269
                  addw         s8, s1, s7
                  srli         zero, zero, 20
                  sltiu        t6, s1, -181
                  c.addi       gp, 14
                  bgeu         t4, sp, 3339f
                  slti         t0, gp, 1284
                  lui          s10, 984873
                  slti         a1, s6, -1903
                  .4byte 0x00100073 # ebreak
                  sltiu        a2, s9, 1889
                  c.addw       s0, s0
                  sraw         s10, sp, t0
                  ori          a3, t6, -1935
                  mulw         s4, t0, sp
                  divw         t5, t3, gp
                  c.xor        a3, s1
                  slti         a4, s2, 252
                  slli         s10, gp, 58
                  sraw         a2, tp, s5
                  srliw        s8, t6, 22
3339:             and          a7, a5, s2
                  div          t3, tp, s7
                  bgeu         s8, a0, 3347f
                  mulhsu       a7, zero, a1
                  c.slli       a0, 20
                  slt          a6, s11, a3
                  srlw         t2, s0, s7
                  sllw         t2, s0, zero
3347:             add          a3, a4, a0
                  addi         ra, s3, -1204
                  c.slli       s7, 3
                  csrrci       s10, 0x340, 28
                  add          a6, a4, s5
                  slli         a5, s7, 39
                  c.beqz       a1, 3365f
                  addi         s8, s7, -1106
                  c.li         t1, -1
                  ori          zero, t1, 103
                  srli         sp, tp, 60
                  addi         a1, t3, -1825
                  or           t5, s8, t3
                  c.and        s0, s1
                  c.subw       s0, a3
                  addi         s2, t5, -237
                  divu         t3, gp, s1
                  bge          t3, tp, 3382f
3365:             c.beqz       a2, 3385f
                  sraiw        t0, ra, 28
                  c.addw       a0, s0
                  c.xor        a1, s0
                  srlw         s11, t1, a4
                  sra          s11, t2, s10
                  bge          s6, a6, 3390f
                  mulw         s9, t3, t1
                  subw         ra, gp, s3
                  beq          s6, t0, 3392f
                  c.mv         t2, tp
                  c.li         s5, -1
                  srai         s8, a6, 46
                  csrrc        t5, 0x340, s4
                  fence.i
                  csrrwi       ra, 0x340, 16
                  bne          tp, a1, 3398f
3382:             c.subw       a2, a4
                  sltu         s9, a7, a4
                  fence.i
3385:             c.ebreak;c.nop;
                  csrrci       a5, 0x340, 10
                  slti         t3, a1, 111
                  mul          s10, t1, s10
                  c.nop
3390:             addiw        tp, s11, -830
                  c.andi       a5, -1
3392:             rem          t0, t6, a3
                  bgeu         s11, t0, 3406f
                  nop
                  slti         t0, s6, 212
                  c.nop
                  mulh         t0, s8, tp
3398:             csrrc        a6, 0x340, s1
                  c.add        t3, t5
                  subw         a1, ra, a1
                  slt          ra, a3, s5
                  mulhu        t3, s7, s1
                  xori         s9, gp, 2028
                  fence.i
                  c.or         a2, s0
3406:             auipc        s4, 164378
                  div          s5, t4, t0
                  div          a6, s7, t6
                  divu         t2, s10, a1
                  c.li         t0, 6
                  auipc        t1, 908180
                  and          a1, a0, s9
                  srliw        zero, a3, 25
                  c.xor        a3, s0
                  c.lui        a3, 24
                  c.slli       a2, 13
                  xor          s7, s3, a0
                  or           s9, s3, s7
                  csrrci       a1, 0x340, 10
                  andi         a1, t3, 714
                  remu         t5, s11, t1
                  slt          s8, a5, s6
                  c.srli       a1, 18
                  remw         s3, a5, t6
                  remw         a1, t6, s1
                  lui          tp, 263840
                  auipc        a5, 458627
                  srl          t0, a6, s10
                  beq          s10, tp, 3443f
                  addw         a5, s7, s4
                  c.lui        t1, 9
                  sltu         s7, s1, s6
                  c.sub        s0, s1
                  mulhu        sp, s2, zero
                  divu         ra, s2, s8
                  c.andi       a4, 7
                  xor          a3, s11, s7
                  mulh         a3, t2, t3
                  c.mv         s2, a0
                  c.beqz       a3, 3451f
                  xori         a6, s0, -816
                  sltiu        t0, a7, 96
3443:             c.srai       a1, 25
                  sll          t5, tp, a3
                  slliw        a7, t2, 2
                  ori          s11, a4, -213
                  subw         t2, a3, ra
                  c.addi       a4, -1
                  rem          a2, zero, t3
                  csrrwi       a7, 0x340, 25
3451:             sra          tp, s1, s1
                  sub          a5, a0, a6
                  bge          s5, s5, 3473f
                  addw         a5, s10, s9
                  mulh         a2, a5, s4
                  c.and        a4, s0
                  fence.i
                  sraiw        a6, a1, 14
                  c.and        a0, s0
                  c.li         t5, 2
                  srl          a6, t4, s0
                  sltu         t1, t1, t2
                  or           a2, a0, s8
                  bltu         s5, t0, 3471f
                  c.addi16sp   sp, 16
                  mulhsu       a5, a6, a2
                  add          a1, a1, a1
                  srliw        a1, s5, 9
                  srliw        sp, t1, 8
                  c.lui        t1, 3
3471:             sll          s11, t2, a6
                  c.addw       a3, a5
3473:             c.subw       a5, a1
                  c.lui        s2, 3
                  bgeu         t2, t3, 3482f
                  c.addi       t5, -1
                  srli         a2, t0, 27
                  csrrs        a5, 0x340, t6
                  slti         s11, a5, 132
                  sra          s3, s1, a2
                  c.and        a0, a0
3482:             beq          s5, a6, 3484f
                  srai         a2, a7, 44
3484:             and          a5, t0, s3
                  srliw        s0, tp, 31
                  c.mv         t3, a3
                  c.addw       a3, a5
                  srai         a1, a3, 33
                  sraiw        ra, a2, 28
                  sraw         a0, s6, s3
                  csrrsi       sp, 0x340, 19
                  remw         s10, a3, s7
                  sllw         s0, s8, ra
                  addi         s9, a7, 1091
                  c.addiw      gp, -1
                  subw         s3, a6, a1
                  sraiw        a6, s0, 19
                  bgeu         s11, gp, 3512f
                  srai         a0, zero, 29
                  .4byte 0x00100073 # ebreak
                  c.slli       s9, 20
                  slt          s10, a5, ra
                  c.sub        a1, a2
                  sltiu        t2, a4, 196
                  sllw         t5, t3, s4
                  csrrs        s8, 0x340, t1
                  sll          a5, s11, tp
                  c.addi       a6, -1
                  remw         s0, a0, a7
                  bgeu         t0, a6, 3512f
                  divu         t3, a0, t4
3512:             c.srai       s0, 8
                  srlw         t2, s10, a3
                  divw         s2, s11, s0
                  csrrw        zero, 0x340, s3
                  sraiw        sp, s9, 20
                  srl          a7, ra, a0
                  .4byte 0x00100073 # ebreak
                  mulh         s10, ra, a7
                  subw         t5, t4, s4
                  beq          s10, a7, 3536f
                  mulw         a5, t6, s10
                  andi         s4, t5, 1819
                  add          t2, t1, s7
                  sra          a6, a7, gp
                  c.subw       s0, a1
                  blt          s1, ra, 3536f
                  addiw        a4, s5, -158
                  srliw        a1, t6, 27
                  addiw        a1, sp, 1487
                  sraiw        a1, a2, 13
                  srai         a4, t4, 34
                  addi         s2, t6, -71
                  c.li         a6, 1
                  remw         s4, t0, zero
3536:             nop
                  c.addiw      s11, -1
                  bne          tp, ra, 3543f
                  sllw         s7, a0, a7
                  mulw         t1, s1, t4
                  fence
                  divuw        s9, t3, t6
3543:             bgeu         ra, t2, 3555f
                  div          a7, t4, a1
                  bge          t3, s4, 3559f
                  c.addiw      a5, -1
                  divu         t1, s9, t2
                  c.addi       s3, -1
                  slti         gp, ra, -482
                  rem          sp, tp, t1
                  subw         s4, s4, a2
                  mulw         s2, s10, a4
                  slli         a0, t0, 14
                  ori          s10, s3, -327
3555:             sraiw        tp, t3, 11
                  ori          ra, s5, -1513
                  srai         a4, a1, 60
                  srl          s2, s3, a1
3559:             rem          s7, s0, gp
                  c.xor        a4, a5
                  csrrwi       s0, 0x340, 7
                  xori         zero, zero, -216
                  slliw        s4, t0, 17
                  sltu         t5, ra, t5
                  remu         s9, t1, s4
                  c.sub        a5, s1
                  fence.i
                  sub          t0, a7, a4
                  srlw         a1, t3, t5
                  srai         s10, a6, 37
                  bne          a6, s6, 3576f
                  remuw        a3, zero, s6
                  c.beqz       a0, 3576f
                  or           a4, t1, s2
                  c.addi16sp   sp, 464
3576:             addi         a2, a7, 855
                  sraiw        s8, t5, 16
                  c.mv         a1, ra
                  csrrw        t3, 0x340, s7
                  lui          t2, 521248
                  csrrwi       ra, 0x340, 12
                  srliw        a0, tp, 26
                  divu         ra, sp, a0
                  add          a3, t2, s3
                  andi         t6, s6, 1455
                  c.or         a0, a0
                  csrrsi       t5, 0x340, 0
                  bltu         zero, a2, 3590f
                  csrrwi       s0, 0x340, 28
3590:             slliw        s2, s9, 18
                  c.addi16sp   sp, -16
                  csrrwi       ra, 0x340, 21
                  sltu         gp, a3, s4
                  srl          sp, a1, s6
                  mulh         t5, s5, t1
                  slti         s11, ra, 1927
                  add          s11, t5, sp
                  srliw        t0, sp, 15
                  c.slli       gp, 31
                  c.beqz       a1, 3617f
                  ori          t5, a7, 1768
                  c.li         s5, 1
                  blt          s9, a3, 3623f
                  c.sub        s0, a4
                  c.slli       a7, 7
                  blt          s5, a0, 3624f
                  subw         a7, a2, a6
                  csrrc        s7, 0x340, a5
                  slli         s2, s7, 52
                  sltiu        s5, a0, -1252
                  divuw        gp, a6, a2
                  c.lui        a7, 7
                  mul          a3, t5, tp
                  csrrc        tp, 0x340, a1
                  fence
                  csrrs        s2, 0x340, s2
3617:             or           tp, s10, t1
                  addi         t2, t1, 207
                  c.bnez       s0, 3630f
                  c.ebreak;c.nop;
                  c.andi       a3, -1
                  c.bnez       a4, 3636f
3623:             addi         ra, s10, 1613
3624:             c.li         a1, -1
                  fence
                  sra          s0, s1, s1
                  c.subw       a5, a1
                  addw         t2, s4, s8
                  div          a1, zero, s4
                  la           a4, region_0+1760 #start riscv_hazard_instr_stream_0
                  lh           a1, -14(a4)
                  c.or         a1, s0
                  ld           s0, -16(a4)
                  lb           a3, -1(a4)
                  csrrci       s0, 0x340, 20
                  addiw        zero, a3, -1365
                  lbu          gp, -12(a4)
                  lbu          a3, 10(a4)
                  sra          a1, a3, s0
                  lb           a3, -11(a4)
                  xor          a1, a3, gp
                  fence.i
                  srli         a1, a3, 45
                  lh           zero, 2(a4)
                  mul          zero, a7, a3
                  sllw         gp, s0, s0
                  sra          a3, a7, s0
                  subw         gp, a3, zero
                  c.nop
                  lb           zero, 5(a4)
                  c.ebreak;c.nop;
                  andi         a7, zero, 461
                  andi         a3, zero, -1954
                  sh           a3, -6(a4)
                  mul          gp, zero, zero
                  c.xor        s0, a3
                  lhu          a1, 4(a4)
                  c.addw       a1, a3
                  lb           gp, -5(a4)
                  lb           a3, 2(a4)
                  rem          a3, zero, a1
                  c.ebreak;c.nop;
                  sb           zero, -3(a4)
                  sh           zero, -6(a4)
                  mulhsu       zero, a1, gp
                  remuw        gp, a7, zero
                  addw         s0, a3, a7
                  lbu          a3, 9(a4)
                  sb           a7, 7(a4) #end riscv_hazard_instr_stream_0
3630:             or           s5, s0, zero
                  divw         s0, s4, ra
                  sraiw        s10, a3, 9
                  andi         s11, a1, 1106
                  blt          t2, a1, 3640f
                  c.lui        a7, 5
3636:             srliw        s11, s4, 26
                  c.add        s7, s7
                  nop
                  rem          s0, t3, t4
3640:             c.and        a0, a4
                  c.srli       a2, 7
                  .4byte 0x00100073 # ebreak
                  sllw         t2, a0, a5
                  c.addi16sp   sp, 400
                  addw         sp, t0, t2
                  remuw        s9, s11, s7
                  csrrs        ra, 0x340, t5
                  c.or         a5, s1
                  c.addw       a0, a4
                  fence.i
                  sra          t0, s9, s8
                  add          s7, sp, s1
                  .4byte 0x00100073 # ebreak
                  c.sub        s0, a2
                  remu         t1, a1, t4
                  and          a7, ra, gp
                  srliw        s9, a5, 17
                  slliw        a4, t2, 23
                  sltiu        a7, a4, -1567
                  srliw        sp, a3, 14
                  c.or         a4, a2
                  sllw         t3, s4, a5
                  slliw        s7, gp, 25
                  sub          a6, s7, s10
                  c.srli       a3, 11
                  mulhsu       t2, s7, gp
                  remu         s7, s6, sp
                  sll          t3, a7, s9
                  xori         a4, s5, 1544
                  fence
                  sltu         s9, sp, t0
                  c.srai       a4, 29
                  c.li         s8, 21
                  c.lui        t1, 15
                  sltu         a4, zero, t6
                  c.add        s8, t5
                  addiw        s2, a5, -1223
                  rem          a3, s3, a4
                  csrrci       tp, 0x340, 2
                  srai         t6, s6, 19
                  sllw         a1, t1, gp
                  c.nop
                  c.addi16sp   sp, -16
                  sllw         s4, tp, ra
                  srl          zero, a6, t0
                  sraw         ra, t4, tp
                  c.addi       s9, -1
                  c.addiw      ra, 6
                  xor          gp, sp, s2
                  sra          t6, s8, s8
                  sra          s4, t5, t0
                  sltu         s3, s2, a6
                  sltu         s9, s5, t6
                  c.and        a2, a3
                  srlw         t3, t2, s10
                  csrrsi       s11, 0x340, 14
                  c.addi16sp   sp, -16
                  c.and        a1, s1
                  sub          a5, s3, s2
                  rem          t6, gp, t2
                  slli         t1, gp, 14
                  srli         a6, s2, 54
                  srli         s5, gp, 43
                  or           tp, t1, a5
                  srlw         a0, a3, ra
                  beq          a1, zero, 3720f
                  mulhu        a1, tp, s5
                  c.bnez       a3, 3715f
                  addw         zero, a2, a1
                  csrrw        s2, 0x340, s6
                  mul          sp, a2, s1
                  slli         t0, s1, 27
                  c.addi4spn   a4, sp, 320
                  or           gp, a7, a4
3715:             c.add        a3, s5
                  sll          t1, zero, s4
                  srli         t3, t1, 60
                  c.xor        a5, s0
                  mulw         ra, s1, t0
3720:             or           t0, s3, s4
                  divw         s8, zero, s1
                  c.subw       a3, a1
                  remw         t6, a4, s4
                  c.srli       s0, 17
                  sra          a3, a1, t1
                  srl          a4, a4, a2
                  c.addi       t0, -1
                  sra          t1, t4, s5
                  fence.i
                  remuw        s0, a2, s11
                  mulw         a2, a3, sp
                  remw         s8, t1, a4
                  andi         a1, a0, 1083
                  c.addi       t0, 20
                  slliw        t3, s10, 24
                  lui          a7, 198114
                  c.xor        s0, a4
                  c.addi4spn   a1, sp, 288
                  add          a1, t5, s1
                  add          a3, a5, a2
                  mulhu        a2, zero, s1
                  c.beqz       a3, 3761f
                  andi         s9, sp, -343
                  c.or         a0, a0
                  csrrc        a6, 0x340, tp
                  c.sub        a1, a2
                  srli         s8, t0, 15
                  bge          a5, t0, 3750f
                  mulh         s5, ra, a7
3750:             srliw        s2, a3, 8
                  c.addi4spn   a5, sp, 864
                  xori         t6, a0, -317
                  slliw        zero, t6, 11
                  c.and        a4, a3
                  slti         s11, s6, 818
                  mulh         t0, t1, t1
                  bgeu         t3, t5, 3775f
                  c.add        a1, t6
                  bgeu         a7, t4, 3771f
                  sltiu        a4, a6, -380
3761:             lui          t0, 133517
                  xor          t6, t0, s3
                  sraw         tp, ra, zero
                  c.lui        ra, 17
                  c.addi4spn   a2, sp, 528
                  srlw         t5, s1, t3
                  nop
                  sra          a3, s10, s3
                  xor          a4, s11, a6
                  slliw        a2, a6, 28
3771:             slt          t5, zero, s1
                  csrrwi       a7, 0x340, 31
                  csrrci       a4, 0x340, 13
                  c.ebreak;c.nop;
3775:             remw         a3, t2, a2
                  remw         a4, s0, s8
                  c.ebreak;c.nop;
                  addi         a6, tp, -403
                  sra          t5, s0, t1
                  auipc        a4, 228119
                  sllw         s5, a4, t3
                  c.li         a4, -1
                  c.addw       a0, a0
                  sraiw        a2, a4, 29
                  c.subw       a5, s0
                  add          a1, ra, sp
                  c.srai       a4, 24
                  divu         t0, t0, s5
                  c.addi       s5, 28
                  c.or         a4, a2
                  srlw         s0, t1, sp
                  and          ra, gp, s11
                  slti         t5, tp, 659
                  c.srai       a4, 19
                  sll          s10, t4, a4
                  bgeu         s2, t5, 3801f
                  sll          s0, s2, gp
                  auipc        t3, 525413
                  srlw         s7, a2, s10
                  sraw         t2, s5, a1
3801:             srl          zero, t1, sp
                  c.xor        a0, a3
                  slliw        a5, zero, 28
                  c.beqz       a3, 3816f
                  slti         t2, s8, 602
                  c.addi16sp   sp, -16
                  c.beqz       a0, 3821f
                  addiw        a2, t6, 190
                  c.ebreak;c.nop;
                  bge          s0, ra, 3830f
                  lui          zero, 812182
                  auipc        s2, 939400
                  mulh         tp, t0, s7
                  c.subw       a3, a3
                  sltiu        t5, s10, -1460
3816:             addw         t2, s4, s0
                  c.addi16sp   sp, 352
                  mulhu        a1, a6, s4
                  srai         t6, t1, 47
                  divu         t5, s11, a7
3821:             c.slli       sp, 4
                  remw         t6, s0, a5
                  .4byte 0x00100073 # ebreak
                  slli         s9, a4, 36
                  lui          tp, 1006680
                  srai         s10, s1, 12
                  c.slli       s11, 7
                  c.srai       s0, 25
                  remu         a6, s9, tp
3830:             c.subw       a3, a1
                  addiw        t0, zero, 857
                  div          s3, t2, s2
                  csrrc        t2, 0x340, a3
                  slt          s7, a5, gp
                  sltu         a6, t6, a4
                  csrrwi       sp, 0x340, 13
                  divuw        gp, s2, sp
                  lui          sp, 525897
                  add          a4, t5, s10
                  c.or         a2, a2
                  csrrwi       s10, 0x340, 6
                  bge          s10, a5, 3856f
                  and          a2, a5, a4
                  xori         t3, ra, 851
                  slt          t3, s9, s2
                  and          s0, s0, t6
                  sraw         s2, zero, a3
                  .4byte 0x00100073 # ebreak
                  nop
                  c.nop
                  mulw         t2, tp, t4
                  c.slli       t2, 8
                  csrrs        sp, 0x340, t3
                  c.add        s9, s9
                  c.subw       a1, a5
3856:             xori         a5, zero, -656
                  fence.i
                  csrrc        s8, 0x340, zero
                  c.addi       t1, 14
                  srl          s2, t3, a6
                  sltiu        a2, sp, -910
                  bltu         s3, t6, 3867f
                  c.subw       s0, a5
                  beq          s6, t2, 3879f
                  bge          a7, zero, 3878f
                  c.subw       a5, a0
3867:             lui          s3, 1025331
                  c.bnez       a1, 3871f
                  mulh         s11, sp, ra
                  c.mv         s3, t4
3871:             xori         gp, t2, -1011
                  sraw         a3, tp, t0
                  fence
                  c.beqz       a2, 3877f
                  csrrs        s2, 0x340, ra
                  ori          ra, a1, 1874
3877:             srli         sp, s2, 36
3878:             sra          t3, s4, s1
3879:             rem          s0, tp, a3
                  c.srai       a1, 7
                  divw         a4, a5, ra
                  c.slli       s11, 6
                  c.sub        a4, a3
                  rem          t5, ra, s11
                  c.subw       a1, a2
                  addw         s3, s10, s8
                  bne          a7, t3, 3896f
                  csrrc        s3, 0x340, ra
                  slti         s11, gp, 567
                  sra          t5, a5, s1
                  csrrw        sp, 0x340, a6
                  c.or         a3, s1
                  c.xor        a0, a0
                  c.add        t3, a0
                  blt          a4, s11, 3911f
3896:             csrrci       t3, 0x340, 13
                  c.or         a0, a4
                  srl          a6, a3, a2
                  mulhu        a6, a5, a4
                  slli         s2, s6, 51
                  csrrsi       ra, 0x340, 2
                  blt          t6, a3, 3909f
                  c.ebreak;c.nop;
                  bgeu         s10, a0, 3922f
                  divw         s4, s5, t0
                  c.xor        a1, a0
                  c.addi       a6, -1
                  addi         s2, s3, 1337
3909:             .4byte 0x00100073 # ebreak
                  c.srli       a4, 11
3911:             remu         s8, a4, t5
                  bltu         a4, s10, 3926f
                  c.bnez       s0, 3921f
                  sub          a1, t4, t4
                  bltu         t2, t5, 3933f
                  xori         s5, s10, -372
                  csrrsi       t3, 0x340, 0
                  sllw         s3, a5, s0
                  c.srli       a1, 24
                  xori         t2, a7, 2011
3921:             srai         a3, t6, 0
3922:             mulhsu       gp, s4, s5
                  sll          tp, s11, zero
                  csrrci       s2, 0x340, 0
                  c.addi16sp   sp, 496
3926:             c.addi16sp   sp, -16
                  slti         tp, a6, 2008
                  srlw         tp, s4, t1
                  c.ebreak;c.nop;
                  slt          t3, zero, tp
                  sll          a1, a7, t0
                  sub          a1, s5, s0
3933:             sub          a7, t6, s11
                  bgeu         a5, s3, 3952f
                  c.addi       t5, 31
                  fence
                  divuw        a1, gp, s10
                  c.srli       a3, 15
                  xor          a1, t0, t0
                  subw         s7, a2, a7
                  c.lui        t0, 18
                  c.addi       a7, 23
                  subw         zero, s9, a0
                  add          t0, a3, a2
                  ori          s9, t0, 1068
                  c.sub        a0, s1
                  c.mv         s4, s0
                  xor          s0, s10, a5
                  csrrci       gp, 0x340, 21
                  and          t2, s0, a7
                  beq          s0, a4, 3968f
3952:             c.ebreak;c.nop;
                  c.addw       a2, a1
                  add          s0, t3, s1
                  fence.i
                  remw         t0, s0, s7
                  fence
                  srl          tp, ra, s4
                  csrrwi       a6, 0x340, 3
                  c.andi       a2, -1
                  divw         a0, a6, s8
                  csrrwi       t0, 0x340, 26
                  srlw         s10, sp, a2
                  sltu         s7, s5, t2
                  fence
                  c.andi       a5, -1
                  c.slli       ra, 11
3968:             mul          t6, s7, s5
                  c.addi       a4, -1
                  fence.i
                  mulh         s2, sp, t3
                  c.beqz       a0, 3987f
                  bgeu         a0, s8, 3987f
                  c.addi       sp, -1
                  c.srli       a1, 14
                  sll          s3, zero, t5
                  and          a0, t3, a6
                  bne          tp, a6, 3983f
                  sraiw        t5, a5, 6
                  auipc        s5, 67570
                  remw         t6, s11, t0
                  mul          t2, t0, s3
3983:             c.add        a2, a1
                  subw         s3, s0, s9
                  .4byte 0x00100073 # ebreak
                  c.addw       a2, a2
3987:             c.and        a2, a2
                  sra          s7, s6, a0
                  srli         s11, s7, 62
                  c.addi       s11, -1
                  csrrwi       t3, 0x340, 22
                  c.sub        a2, a1
                  sraiw        a0, s7, 31
                  c.lui        s0, 9
                  srliw        sp, t5, 11
                  csrrs        t2, 0x340, s9
                  c.bnez       a5, 4015f
                  c.sub        s0, a4
                  auipc        t0, 9421
                  div          s4, a2, ra
                  sraw         a0, a1, zero
                  csrrwi       t3, 0x340, 15
                  sltiu        s10, t1, 1795
                  slt          gp, sp, s8
                  c.addi       s9, 5
                  csrrs        a3, 0x340, s8
                  c.or         a4, a2
                  auipc        t3, 641464
                  srliw        s2, t5, 17
                  csrrwi       t5, 0x340, 24
                  srli         a0, s2, 50
                  c.addw       a0, a1
                  sll          s9, s3, a0
                  c.addw       a0, a5
4015:             mulhu        t6, s2, s2
                  c.addi16sp   sp, -16
                  sraw         s2, a6, s9
                  ld           s5, 8(t4)
                  c.addi       a3, 27
                  csrrsi       t6, 0x340, 26
                  c.xor        a0, a1
                  c.subw       a3, a2
                  rem          gp, a5, s7
                  addi         t4, t4, 120
                  remu         tp, s11, t0
                  c.subw       a4, a1
7167:             addi x13, x21, 1
7167:             c.jalr x13
sub_5:            bne          t1, s7, sub_5_stack_p
                  divuw        a5, s1, t5
sub_5_stack_p:    addi         t4, t4, -72
                  c.ebreak;c.nop;
                  and          a2, s5, gp
                  c.li         t2, 8
                  sd           s5, 8(t4)
                  sub          s9, a4, s3
                  remu         ra, s4, s2
                  c.nop
                  divu         a1, ra, t4
                  c.addi       s3, 18
                  mulhsu       t3, t3, ra
                  c.add        t3, s0
                  csrrs        s0, 0x340, ra
                  csrrwi       s5, 0x340, 13
                  sltu         a0, s8, s5
                  auipc        t2, 347204
                  fence
                  sltu         s3, zero, t3
                  bgeu         ra, a5, 13f
                  srliw        a3, s8, 12
                  beq          s7, a0, 20f
13:               remu         ra, t5, t3
                  csrrs        tp, 0x340, zero
                  sll          t0, tp, s10
                  srai         s5, s7, 9
                  xor          a3, s4, a5
                  sll          a4, a0, tp
                  c.subw       a4, a2
20:               csrrci       s10, 0x340, 27
                  mulhu        t6, t0, t3
                  c.addi       sp, 26
                  blt          s1, s11, 43f
                  csrrsi       t2, 0x340, 0
                  csrrci       a5, 0x340, 0
                  addi         zero, ra, 972
                  mulhu        s2, a5, t0
                  .4byte 0x00100073 # ebreak
                  slt          s3, a6, a7
                  sltiu        s5, t2, -1704
                  c.addiw      s3, -1
                  sll          a4, t4, zero
                  mul          t6, tp, ra
                  beq          s0, a0, 46f
                  csrrc        a3, 0x340, s2
                  addi         a3, s1, 1434
                  c.nop
                  c.bnez       a0, 46f
                  mulw         s10, s9, a2
                  c.andi       s0, -1
                  rem          t0, ra, t0
                  csrrw        s4, 0x340, a6
43:               auipc        t0, 757058
                  sltiu        a2, s5, 83
                  divw         s2, s0, t5
46:               c.nop
                  remw         t5, t4, a5
                  divuw        sp, s2, a7
                  c.addiw      a7, 30
                  subw         a7, s1, s4
                  ld           s5, 8(t4)
                  addi         t4, t4, 72
                  c.and        a5, a4
                  c.addi       s4, 23
                  c.subw       a0, a5
66:               addi x15, x21, 1
66:               c.jalr x15
sub_2:            addi         t4, t4, -32
                  srliw        s7, t0, 8
                  sraw         t3, a1, a6
                  sd           s5, 8(t4)
                  divuw        sp, a1, gp
                  remw         s0, zero, t6
                  la           a0, region_0+992 #start riscv_load_store_rand_instr_stream_11
                  lbu          ra, 18(a0)
                  lbu          t5, -20(a0)
                  sb           t1, -8(a0)
                  divuw        ra, s8, a1
                  csrrwi       t3, 0x340, 31
                  lb           s8, 61(a0)
                  addw         t5, a7, a3
                  lb           a6, 2(a0)
                  lbu          s11, -6(a0)
                  slt          ra, a3, s2
                  lb           a1, -23(a0)
                  sh           s3, 48(a0)
                  lh           zero, 14(a0)
                  lb           t5, 35(a0)
                  divuw        s2, s3, zero
                  csrrci       a5, 0x340, 3
                  sb           a4, 47(a0)
                  addiw        a2, s4, -788
                  lbu          s7, -27(a0)
                  divw         t2, t0, s9
                  c.addw       s0, a5
                  c.slli       a2, 4
                  lb           s5, -24(a0)
                  lbu          t2, 41(a0) #end riscv_load_store_rand_instr_stream_11
                  addi         a0, zero, -3 #init loop 0 counter
                  divu         s3, t5, s0
                  remuw        a3, a4, s10
                  csrrsi       a6, 0x340, 0
                  remw         s11, s2, a0
                  auipc        a7, 164248
                  srli         s0, a1, 13
                  srl          sp, s5, a3
                  sraiw        t2, t1, 24
                  lui          a2, 684524
                  mul          s9, s4, zero
                  addi         zero, zero, 0 #init loop 0 limit
                  c.addi16sp   sp, 112
                  remuw        s5, t2, a7
                  c.or         s0, a1
sub_2_71_0_t:     c.and        a5, a2
                  csrrwi       a4, 0x340, 11
                  addi         a0, a0, 3 #update loop 0 counter
                  csrrc        t2, 0x340, a5
                  c.bnez       a0, sub_2_71_0_t #branch for loop 0
                  c.mv         s5, s0
                  la           a3, region_0+1712 #start load_store_instr_stream_1
                  la           s5, region_0+251 #start load_store_instr_stream_0
                  lbu          s8, -7(s5)
                  lbu          a4, -12(s5)
                  lb           s7, -459(a3)
                  la           s11, region_0+837 #start load_store_instr_stream_2
                  lh           t5, -1414(a3)
                  sw           s8, 19(s11)
                  lhu          t2, 3(s5)
                  sw           s10, -1584(a3)
                  sb           s6, 0(s5)
                  sw           s9, -37(s11)
                  sb           a4, -987(a3)
                  lb           s10, 47(s11)
                  lb           t1, -990(a3)
                  lh           t0, 132(a3)
                  lb           a2, 62(s11)
                  lbu          s9, 7(s5)
                  sb           a0, 257(a3) #end load_store_instr_stream_1
                  lhu          t2, -23(s11) #end load_store_instr_stream_2
                  lbu          t6, -11(s5)
                  lb           t0, 2(s5) #end load_store_instr_stream_0
                  la           sp, region_1+782 #start riscv_load_store_hazard_instr_stream_14
                  lh           a3, -12(sp)
                  sraw         ra, a6, gp
                  divu         s9, t2, t5
                  lb           gp, 11(sp)
                  mulhu        s11, s2, s7
                  lwu          s5, -6(sp)
                  sra          t3, a1, t6
                  lh           s7, -6(sp)
                  lwu          a5, -6(sp)
                  lwu          a2, -6(sp)
                  lw           a2, 10(sp)
                  lhu          a5, 10(sp)
                  lb           s10, 14(sp)
                  lhu          a1, 14(sp) #end riscv_load_store_hazard_instr_stream_14
                  la           s7, region_0+1500 #start riscv_hazard_instr_stream_4
                  sb           a2, -913(s7)
                  lb           s10, -831(s7)
                  lb           s3, -745(s7)
                  lh           gp, 262(s7)
                  lb           sp, 216(s7)
                  lb           s3, 66(s7)
                  sb           a2, 193(s7)
                  srai         s10, s10, 61
                  sltu         s10, s10, s3
                  lhu          s3, -492(s7)
                  mulh         s10, a6, sp
                  c.addi4spn   a2, sp, 192
                  lbu          a6, -1267(s7)
                  ld           s3, 300(s7)
                  c.or         a2, a2
                  sw           s10, -796(s7)
                  ld           sp, -652(s7)
                  sb           a6, -637(s7)
                  c.srli       a2, 3
                  sb           a6, -33(s7)
                  sraiw        gp, gp, 1
                  sb           a2, -1373(s7)
                  lui          gp, 79011
                  sh           s3, -834(s7)
                  lhu          a6, 136(s7)
                  lb           s10, 373(s7)
                  sh           a6, -1454(s7)
                  c.andi       a2, -1
                  lw           s3, -424(s7)
                  sraw         a2, a6, gp
                  sb           a6, -451(s7)
                  sh           a2, 54(s7)
                  lbu          gp, -997(s7)
                  slt          sp, s10, s10
                  lb           s3, -1046(s7) #end riscv_hazard_instr_stream_4
                  addi         s7, zero, -5 #init loop 0 counter
                  srai         s0, sp, 13
                  nop
                  mulw         t2, a6, s0
                  div          zero, t3, t3
                  c.xor        a3, a0
                  mulw         s8, t3, t3
                  c.lui        t0, 20
                  addi         s2, zero, 5 #init loop 0 limit
                  divuw        s4, s10, s4
                  c.subw       a5, a5
                  csrrci       ra, 0x340, 23
                  addw         a0, s9, s7
                  sub          s4, a6, s8
sub_2_79_0_t:     mulw         ra, s3, s9
                  addi         s7, s7, 10 #update loop 0 counter
                  addw         t5, ra, s2
                  sraw         sp, a5, zero
                  mulhu        zero, a2, sp
                  c.addw       a5, a0
                  c.addi       a2, -1
                  subw         a5, a2, a5
                  srai         s9, a7, 50
                  beq          s7, s2, sub_2_79_0_t #branch for loop 0
                  rem          ra, a7, s11
                  la           sp, region_0+785 #start riscv_load_store_rand_instr_stream_9
                  sra          s11, a4, zero
                  lbu          a0, 2(sp)
                  lb           s11, -12(sp)
                  fence
                  lhu          t6, -3(sp)
                  c.li         ra, 9
                  lb           s11, 3(sp)
                  slliw        s9, s4, 2
                  c.li         ra, 23
                  srl          s3, a0, t2
                  sh           t5, 3(sp)
                  divu         a5, t6, tp
                  lbu          zero, -6(sp)
                  sb           a7, -16(sp)
                  srai         s0, a2, 50
                  csrrs        t3, 0x340, s10
                  lb           s10, -9(sp)
                  divuw        a3, s9, t1
                  srliw        s2, s9, 5
                  sb           s4, -12(sp)
                  lbu          s2, -12(sp)
                  c.sub        a0, s0
                  c.li         gp, 15
                  c.and        a1, a2
                  csrrsi       s2, 0x340, 0
                  lbu          t2, 4(sp)
                  c.xor        a0, a3
                  lh           a4, 1(sp)
                  lb           s0, 10(sp)
                  c.srai       a1, 19
                  lb           t5, 6(sp) #end riscv_load_store_rand_instr_stream_9
                  la           a6, region_0+401 #start riscv_load_store_rand_instr_stream_6
                  ld           s11, 1295(a6)
                  andi         t2, zero, 798
                  sh           tp, 467(a6)
                  sb           a2, 1136(a6)
                  c.subw       a4, a5
                  add          sp, s9, zero
                  sh           s0, 1273(a6)
                  c.add        sp, s6
                  remu         a1, a7, t2
                  sb           t2, 128(a6)
                  c.li         a5, 14
                  add          a7, a5, s5
                  mulw         s2, zero, s9
                  lb           s7, 137(a6)
                  lh           a1, -87(a6)
                  lbu          s10, 50(a6)
                  addw         ra, a4, a7
                  srliw        t5, t2, 30
                  sh           s8, 1473(a6)
                  fence
                  lh           s5, -225(a6)
                  mulw         s3, t5, a7
                  mulh         a7, s0, tp
                  c.add        gp, a3
                  c.li         a7, 18
                  lbu          s10, -192(a6)
                  c.ebreak;c.nop;
                  lbu          s11, 412(a6)
                  lbu          tp, 516(a6)
                  sb           tp, 614(a6)
                  mulhu        ra, a1, a2
                  lw           t2, 443(a6)
                  srlw         a1, s10, s7
                  lui          s0, 214174
                  sh           a5, 661(a6) #end riscv_load_store_rand_instr_stream_6
                  la           t3, region_0+738 #start riscv_load_store_rand_instr_stream_8
                  c.addi       t6, 18
                  c.addi4spn   a3, sp, 128
                  srli         a5, ra, 63
                  addiw        s4, t4, 1524
                  addw         a2, t3, s3
                  rem          a2, a5, s0
                  sb           a1, -11(t3)
                  srliw        s3, a2, 23
                  sra          t5, t1, tp
                  lb           tp, -15(t3)
                  .4byte 0x00100073 # ebreak
                  c.ebreak;c.nop;
                  mulhu        t2, a7, sp
                  sb           a2, -11(t3)
                  c.xor        a0, a2
                  sb           a7, 3(t3)
                  lbu          a5, 11(t3)
                  addi         sp, s0, -1363
                  c.mv         a0, s5
                  rem          s5, t2, t1
                  c.srai       a2, 15
                  subw         s5, s11, a4
                  lh           a6, 8(t3)
                  c.addi16sp   sp, -16
                  c.addi16sp   sp, 464
                  c.mv         a0, s4
                  addiw        a0, t6, -703
                  sb           a6, -15(t3)
                  mulh         sp, s9, sp
                  c.xor        a0, a5
                  lh           s11, -14(t3)
                  lbu          s0, 9(t3)
                  lb           a6, 1(t3) #end riscv_load_store_rand_instr_stream_8
                  la           a1, region_0+639 #start riscv_load_store_hazard_instr_stream_12
                  sb           t3, -101(a1)
                  lbu          t5, 61(a1)
                  lb           s3, 61(a1)
                  srlw         t1, a6, s8
                  sb           zero, -160(a1)
                  lb           s4, -160(a1)
                  lbu          s3, -3(a1)
                  sb           a3, 161(a1)
                  lhu          sp, 161(a1)
                  lhu          gp, 161(a1)
                  srliw        tp, a6, 4
                  sub          a4, s11, a7
                  nop
                  lwu          t0, -47(a1)
                  lwu          a4, 217(a1)
                  add          zero, s0, s7
                  lbu          s9, 217(a1)
                  lb           ra, 217(a1)
                  lhu          a2, -185(a1)
                  c.addi       s4, 30
                  c.addiw      sp, -1
                  lhu          sp, -221(a1) #end riscv_load_store_hazard_instr_stream_12
                  addi         s11, zero, 8 #init loop 1 counter
                  c.li         t5, -1
                  addi         t2, zero, 10 #init loop 1 limit
                  ori          t1, s1, 496
sub_2_68_1_t:     or           s3, s10, a7
                  sltu         a1, s1, s11
                  addi         s11, s11, 2 #update loop 1 counter
                  c.and        a1, a3
                  add          t5, s2, s3
                  addi         ra, zero, 10 #init loop 0 counter
                  divw         s7, a6, tp
                  addi         sp, zero, 0 #init loop 0 limit
sub_2_68_0_t:     addiw        s4, s7, 1643
                  remuw        a3, a0, t0
                  addi         ra, ra, -2 #update loop 0 counter
                  srai         a1, gp, 48
                  beq          ra, sp, sub_2_68_0_t #branch for loop 0
                  blt          s11, t2, sub_2_68_1_t #branch for loop 1
                  xori         s3, a3, 1592
                  la           t1, region_1+1495 #start load_store_instr_stream_0
                  la           a2, region_1+1736 #start load_store_instr_stream_3
                  la           t5, region_1+238 #start load_store_instr_stream_4
                  la           a0, region_1+1015 #start load_store_instr_stream_2
                  la           s11, region_1+963 #start load_store_instr_stream_1
                  lbu          s4, -37(t1)
                  sb           a3, 18(t1)
                  lbu          tp, -11(s11)
                  lbu          s7, -14(a0)
                  lbu          s0, -8(s11)
                  sb           a4, -36(a0)
                  lb           t3, -37(t5)
                  lh           s0, -20(t5)
                  lb           s8, -8(s11)
                  lbu          t0, 0(a0)
                  lh           s0, -54(a2)
                  lb           t2, -18(t5)
                  lbu          a5, 45(t1)
                  sd           tp, 50(t5)
                  lb           sp, 229(a2)
                  lbu          ra, -63(t5)
                  lb           t6, 60(t1)
                  lb           s5, 23(t5)
                  lb           s3, 1(a0)
                  lb           sp, 0(s11)
                  lb           gp, -16(s11)
                  lb           a5, 60(t5)
                  lb           a4, 15(s11)
                  sb           tp, -1(t1)
                  lhu          ra, -150(a2)
                  sb           t1, -12(s11)
                  lb           a1, 14(s11)
                  lh           t2, 63(t1)
                  sb           a4, -254(a2)
                  lbu          t2, 30(t1)
                  lb           t6, 206(a2) #end load_store_instr_stream_3
                  sb           s7, 14(t5)
                  lbu          t0, -23(a0)
                  lw           s9, 1(s11) #end load_store_instr_stream_1
                  lhu          sp, -45(t1)
                  sb           s1, -52(a0)
                  sb           s8, 41(t5)
                  ld           a1, -23(a0) #end load_store_instr_stream_2
                  lhu          a5, 16(t5) #end load_store_instr_stream_4
                  sb           tp, -46(t1) #end load_store_instr_stream_0
sub_2_24:         jal          s5, 4f
0:                c.j          22f
1:                jal          gp, 15f
2:                jal          ra, 25f
3:                jal          t1, 5f
4:                jal          ra, 6f
5:                c.j          21f
6:                c.j          2b
7:                jal          t1, 24f
8:                jal          a1, 26f
9:                jal          tp, 16f
10:               jal          gp, 19f
11:               c.j          12f
12:               jal          t5, 1b
13:               c.j          17f
14:               jal          ra, 27f
15:               jal          ra, 7b
16:               jal          t1, 11b
17:               c.j          18f
18:               c.j          20f
19:               c.j          9b
20:               jal          ra, 8b
21:               c.j          14b
22:               jal          ra, 23f
23:               c.j          10b
24:               c.j          13b
25:               jal          s10, 0b
26:               c.j          3b
27:               csrrc        t5, 0x340, zero
                  la           s5, region_1+1619 #start load_store_instr_stream_1
                  lbu          sp, -170(s5)
                  la           ra, region_0+913 #start load_store_instr_stream_0
                  sw           sp, -325(ra)
                  sh           a4, -507(ra)
                  sb           s7, -1448(s5)
                  lb           t1, -1020(s5)
                  sb           s1, -858(ra)
                  lb           s4, -534(s5)
                  lbu          t5, -234(ra)
                  sb           t6, -830(s5)
                  lh           a5, -749(ra)
                  lbu          zero, -1289(s5)
                  lb           sp, -278(ra)
                  lb           t3, 200(s5)
                  sb           s8, -1092(s5)
                  sw           a7, 423(ra)
                  lbu          a6, 334(s5) #end load_store_instr_stream_1
                  lbu          a7, 155(ra) #end load_store_instr_stream_0
sub_2_26:         jal          s5, 4f
0:                c.j          11f
1:                c.j          2f
2:                jal          ra, 13f
3:                c.j          14f
4:                c.j          1b
5:                c.j          12f
6:                jal          s5, 20f
7:                jal          ra, 0b
8:                c.j          7b
9:                jal          t1, 16f
10:               jal          t1, 19f
11:               jal          ra, 15f
12:               jal          t3, 6b
13:               c.j          17f
14:               c.j          8b
15:               jal          a7, 10b
16:               c.j          5b
17:               c.j          18f
18:               jal          t1, 3b
19:               c.j          9b
20:               srl          s11, t3, a2
                  addi         a0, zero, 5 #init loop 1 counter
                  sllw         t3, t6, s2
                  addi         t1, zero, -19 #init loop 1 limit
                  and          a2, a4, a1
                  mulhu        s3, gp, s5
                  c.srai       a1, 1
                  sub          s10, s0, a1
                  sraw         tp, s1, s3
                  csrrci       s8, 0x340, 11
                  addi         s4, a7, 1518
                  nop
sub_2_77_1_t:     andi         t3, tp, -1454
                  addi         a0, a0, -1 #update loop 1 counter
                  c.li         s0, -1
                  addi         a7, zero, 10 #init loop 0 counter
                  c.ebreak;c.nop;
                  mulh         s3, s0, gp
                  srliw        sp, a4, 15
                  addi         a4, zero, 13 #init loop 0 limit
sub_2_77_0_t:     addw         t6, tp, a0
                  addi         a7, a7, 8 #update loop 0 counter
                  divu         a2, a0, a6
                  fence.i
                  c.slli       s2, 3
                  subw         zero, gp, t1
                  c.addi       tp, -1
                  sub          s11, a0, s8
                  bltu         a7, a4, sub_2_77_0_t #branch for loop 0
                  srliw        s7, s7, 1
                  bge          a0, t1, sub_2_77_1_t #branch for loop 1
                  divw         t3, s6, s0
                  la           gp, region_1+1083 #start load_store_instr_stream_3
                  la           t0, region_1+1194 #start load_store_instr_stream_1
                  la           a0, region_1+611 #start load_store_instr_stream_0
                  lb           t5, 30(gp)
                  lh           a1, 163(a0)
                  lbu          s9, 48(gp)
                  lbu          zero, -21(a0)
                  lwu          t2, -19(gp)
                  sb           s11, 19(gp)
                  lbu          s7, 63(t0)
                  lb           a6, -156(a0)
                  lbu          s7, -33(gp)
                  sb           a4, 111(a0)
                  lhu          ra, 1(gp)
                  lb           s3, 15(gp)
                  lbu          s0, -69(a0)
                  lbu          s5, 38(gp)
                  la           a3, region_1+1304 #start load_store_instr_stream_2
                  sb           s5, -13(t0)
                  lbu          t2, -98(a3)
                  lh           a4, 47(a0)
                  lbu          t1, 2(gp)
                  sb           t2, 35(t0)
                  lbu          s11, -898(a3)
                  lbu          t6, -1097(a3)
                  sd           t6, 22(t0)
                  lb           a5, -38(a0)
                  sw           t3, -164(a3)
                  lw           s5, -27(gp) #end load_store_instr_stream_3
                  sb           s5, -62(t0)
                  lh           s2, 20(a3)
                  lbu          sp, -4(a0)
                  lbu          s9, -13(a0)
                  lb           s3, -965(a3) #end load_store_instr_stream_2
                  lwu          t2, 30(t0) #end load_store_instr_stream_1
                  lh           a6, -241(a0) #end load_store_instr_stream_0
                  la           ra, region_0+1029 #start riscv_hazard_instr_stream_16
                  slliw        t5, tp, 9
                  c.addw       a1, a2
                  divuw        tp, a2, t5
                  xor          a2, s8, s8
                  sh           t2, 5(ra)
                  lh           tp, 5(ra)
                  ori          tp, t5, 1966
                  srliw        s8, t5, 7
                  lw           t2, 3(ra)
                  lb           t5, 7(ra)
                  sh           a1, -3(ra)
                  lbu          t5, -8(ra)
                  srai         tp, a1, 61
                  lb           t5, -2(ra)
                  csrrwi       tp, 0x340, 8
                  divuw        a1, s8, s8
                  sb           t2, 7(ra)
                  lh           t2, -13(ra)
                  sd           s8, 11(ra)
                  sb           a1, -2(ra)
                  lb           s8, -14(ra)
                  lhu          t2, 7(ra)
                  divw         a2, tp, s8
                  lbu          t5, 3(ra)
                  mul          tp, t5, a1
                  c.addi       a2, -1
                  sb           t2, 0(ra)
                  c.add        t5, a2
                  sd           a2, 11(ra)
                  lb           t5, 13(ra)
                  sraiw        a1, a1, 18
                  sh           t2, 9(ra)
                  sb           t2, -7(ra)
                  c.andi       a1, -1
                  lbu          a2, -2(ra)
                  c.li         a2, -1
                  c.andi       a2, -1
                  lbu          s8, -12(ra)
                  lbu          t2, -11(ra)
                  slti         t5, t5, 1767
                  lbu          t5, 12(ra)
                  c.addiw      a2, 20
                  c.subw       a1, a2
                  sllw         a2, a2, tp
                  lbu          tp, 4(ra)
                  lb           a1, 4(ra)
                  sraiw        t5, a1, 15
                  sh           s8, 7(ra) #end riscv_hazard_instr_stream_16
                  la           t0, region_1+491 #start riscv_load_store_rand_instr_stream_1
                  lh           a7, 479(t0)
                  nop
                  lbu          t2, 1365(t0)
                  lhu          s9, -335(t0)
                  sb           t3, 1098(t0)
                  sll          t1, s4, t1
                  lbu          sp, 363(t0)
                  lb           a1, 215(t0)
                  csrrc        t5, 0x340, s3
                  sb           s6, 1122(t0)
                  c.li         tp, -1
                  nop
                  xor          t2, zero, s1
                  divuw        s7, a7, t3
                  sh           s6, -455(t0)
                  c.srai       a2, 21
                  lhu          a0, 1439(t0)
                  c.addw       a0, a5
                  mulhu        ra, s2, t0
                  lbu          s8, 562(t0)
                  lb           gp, 1218(t0)
                  lhu          a0, 833(t0)
                  or           t1, a5, t5
                  lh           s5, -253(t0)
                  lb           a5, 1192(t0)
                  divw         tp, s3, t4
                  lb           s11, 1200(t0)
                  c.addi4spn   s0, sp, 592
                  sb           tp, 16(t0)
                  fence.i
                  ori          a1, zero, 584
                  c.sub        a1, s0
                  c.srli       s0, 1
                  lhu          s3, 757(t0)
                  lbu          gp, -272(t0)
                  slt          ra, a3, s1
                  lh           s8, 165(t0)
                  mul          sp, s10, a6
                  lb           a2, 762(t0)
                  lb           s4, -142(t0)
                  csrrci       a2, 0x340, 0
                  c.ebreak;c.nop;
                  lbu          sp, -216(t0)
                  lb           a0, 1381(t0)
                  lh           a7, -477(t0)
                  sub          s9, a2, s6
                  srl          a3, zero, s5
                  xor          gp, a6, t1
                  c.srai       a4, 4
                  sltiu        gp, s5, -236
                  c.and        s0, s1
                  lb           a5, -32(t0)
                  addiw        t6, a0, 1439
                  lbu          a5, -481(t0)
                  lbu          a6, 1105(t0)
                  lh           s8, 445(t0)
                  sraiw        a7, s3, 19
                  lhu          a4, -453(t0) #end riscv_load_store_rand_instr_stream_1
                  la           s9, region_1+340 #start riscv_hazard_instr_stream_6
                  sb           t6, -43(s9)
                  lbu          t5, 33(s9)
                  mulhsu       s5, t5, a4
                  lbu          s3, -3(s9)
                  csrrs        t6, 0x340, t6
                  c.addw       a4, a4
                  subw         t6, t5, t6
                  c.ebreak;c.nop;
                  andi         sp, sp, -1330
                  c.xor        a4, a4
                  sb           a4, -33(s9)
                  c.sub        a4, a4
                  subw         t5, a4, s3
                  lh           sp, -60(s9)
                  lh           s3, 24(s9)
                  sb           a4, -62(s9)
                  sh           a4, 36(s9)
                  lb           t6, -37(s9)
                  c.andi       a4, 11
                  slliw        a4, a4, 26
                  lbu          sp, -21(s9)
                  addi         a4, s5, 1952
                  lbu          sp, 35(s9)
                  addiw        s3, t6, 1724
                  mulhu        sp, t5, sp
                  lbu          s3, -1(s9)
                  lhu          s5, 10(s9)
                  or           s3, t6, t6
                  lhu          s5, -20(s9)
                  lb           sp, 23(s9)
                  c.addiw      sp, -1
                  lbu          a4, -9(s9)
                  sra          t5, s5, s3
                  lbu          t6, 59(s9)
                  sh           s3, -20(s9)
                  sb           a4, 44(s9)
                  csrrw        sp, 0x340, t6
                  xor          a4, a4, a4
                  sb           s5, 29(s9)
                  lh           sp, -8(s9)
                  lb           sp, 26(s9)
                  srai         s5, sp, 47
                  csrrsi       s3, 0x340, 0
                  slti         sp, s3, 1028
                  lbu          s3, 39(s9)
                  sd           t6, -44(s9)
                  add          s5, a4, t6
                  sb           t6, -41(s9)
                  c.xor        a4, a4
                  .4byte 0x00100073 # ebreak
                  lb           sp, -40(s9)
                  lbu          t6, -25(s9) #end riscv_hazard_instr_stream_6
sub_2_19:         jal          s5, 21f
0:                jal          ra, 8f
1:                c.j          6f
2:                jal          ra, 24f
3:                jal          ra, 16f
4:                jal          ra, 10f
5:                jal          ra, 1b
6:                jal          ra, 18f
7:                c.j          22f
8:                c.j          25f
9:                c.j          19f
10:               c.j          5b
11:               jal          ra, 13f
12:               jal          ra, 11b
13:               c.j          7b
14:               jal          t1, 23f
15:               c.j          14b
16:               c.j          2b
17:               jal          t1, 12b
18:               jal          ra, 3b
19:               jal          t1, 4b
20:               c.j          26f
21:               c.j          15b
22:               jal          t1, 9b
23:               jal          t0, 17b
24:               jal          ra, 0b
25:               jal          ra, 20b
26:               slli         s8, a5, 11
                  la           s4, region_0+1965 #start riscv_load_store_hazard_instr_stream_1
                  lbu          s11, -34(s4)
                  sb           s2, -64(s4)
                  sb           s4, -64(s4)
                  lh           s10, -59(s4)
                  lb           ra, -6(s4)
                  lbu          gp, -6(s4)
                  c.mv         a4, a5
                  lb           s7, -6(s4)
                  sub          s0, ra, t1
                  lbu          s10, -6(s4)
                  sraw         t5, t0, s10
                  lb           s7, -2(s4)
                  lw           ra, -53(s4)
                  lw           sp, 23(s4)
                  lbu          tp, 16(s4)
                  lb           s3, -42(s4)
                  sb           t3, -42(s4) #end riscv_load_store_hazard_instr_stream_1
                  la           sp, region_0+918 #start riscv_load_store_hazard_instr_stream_0
                  c.xor        a4, a3
                  lh           a0, -232(sp)
                  lb           gp, -34(sp)
                  sb           a2, 156(sp)
                  slt          a6, a4, s2
                  lb           t3, -5(sp)
                  sb           s2, -218(sp)
                  sb           s10, -193(sp)
                  lbu          s8, -65(sp)
                  sw           a7, -110(sp)
                  csrrwi       t6, 0x340, 23
                  lbu          a0, -110(sp)
                  sllw         t3, t5, a7
                  lb           a2, -107(sp)
                  lb           s8, -40(sp)
                  sb           s4, -249(sp)
                  sb           a2, -249(sp)
                  sb           t3, -249(sp) #end riscv_load_store_hazard_instr_stream_0
                  la           s4, region_1+1088 #start riscv_load_store_rand_instr_stream_0
                  c.addiw      a3, 22
                  c.addi       s8, 18
                  addw         t1, s3, s10
                  addiw        t1, s1, -242
                  lb           s7, -41(s4)
                  sh           t2, 44(s4)
                  sh           t3, -54(s4)
                  or           s8, t0, s4
                  sltiu        t2, s7, -171
                  csrrs        gp, 0x340, t1
                  lb           t2, -45(s4)
                  sh           a5, -26(s4)
                  c.andi       a4, -1
                  lbu          tp, 3(s4)
                  lbu          s5, 10(s4)
                  sll          t3, t1, s4
                  add          zero, a4, a3
                  lb           s7, -7(s4)
                  auipc        zero, 758376
                  c.ebreak;c.nop;
                  sb           s4, -13(s4)
                  sllw         s9, t0, a7
                  lb           s9, 41(s4)
                  sh           s3, -14(s4)
                  lb           t2, -6(s4)
                  sb           a4, -1(s4)
                  srai         s5, s0, 40
                  c.li         a2, 13
                  lbu          t0, -46(s4)
                  lb           s9, 60(s4)
                  lhu          a6, -14(s4)
                  slt          s11, tp, t4
                  lbu          t1, 64(s4)
                  sb           ra, 9(s4)
                  sw           s7, -8(s4)
                  sh           a2, 42(s4)
                  sb           tp, 64(s4)
                  c.lui        a0, 22
                  lb           t2, 6(s4)
                  xor          s10, s5, s2
                  auipc        t1, 95550
                  sh           s8, -4(s4)
                  sraw         s3, s4, s3
                  sb           t2, 9(s4)
                  c.subw       a2, a5
                  sltu         a2, t3, s5
                  lbu          t1, -63(s4)
                  lb           t3, -39(s4)
                  lbu          s7, 37(s4)
                  c.addi16sp   sp, 272
                  slt          t0, a2, a1
                  c.lui        a2, 28
                  c.addi4spn   a1, sp, 208
                  c.addw       a4, a0
                  lb           sp, -57(s4) #end riscv_load_store_rand_instr_stream_0
sub_2_21:         jal          s5, 16f
0:                c.j          7f
1:                jal          t1, 2f
2:                c.j          20f
3:                c.j          13f
4:                c.j          17f
5:                c.j          22f
6:                jal          t1, 4b
7:                c.j          25f
8:                jal          tp, 23f
9:                c.j          24f
10:               jal          ra, 3b
11:               jal          ra, 15f
12:               jal          ra, 18f
13:               jal          ra, 26f
14:               c.j          27f
15:               jal          s0, 29f
16:               c.j          19f
17:               jal          sp, 10b
18:               jal          ra, 1b
19:               jal          ra, 6b
20:               c.j          11b
21:               c.j          5b
22:               c.j          14b
23:               c.j          9b
24:               c.j          0b
25:               jal          s5, 12b
26:               c.j          28f
27:               c.j          8b
28:               jal          ra, 21b
29:               remw         a6, a5, t3
                  la           sp, region_1+1290 #start load_store_instr_stream_2
                  la           t1, region_1+132 #start load_store_instr_stream_0
                  sb           t3, -119(sp)
                  la           s4, region_1+1863 #start load_store_instr_stream_1
                  lb           s10, 495(sp)
                  lbu          a4, 29(s4)
                  lbu          a5, 58(t1)
                  lh           gp, 178(sp)
                  lhu          s8, -93(s4)
                  lb           a2, -791(sp)
                  lb           a7, -418(sp)
                  lh           s8, 706(t1)
                  sb           t4, 66(t1)
                  lb           a0, -887(sp)
                  sh           s8, -41(s4)
                  lb           s11, -189(s4)
                  lbu          s8, -826(sp)
                  lb           t2, 801(t1)
                  lb           a2, 228(sp)
                  lb           a2, -197(s4)
                  sh           s6, 1584(t1)
                  sb           s1, 527(sp) #end load_store_instr_stream_2
                  lb           ra, 197(t1)
                  sb           gp, -74(s4) #end load_store_instr_stream_1
                  lbu          t6, 625(t1) #end load_store_instr_stream_0
                  la           sp, region_0+743 #start riscv_load_store_hazard_instr_stream_5
                  fence
                  sb           t3, -4(sp)
                  lhu          s9, 43(sp)
                  lh           s11, 43(sp)
                  lb           s7, 43(sp)
                  lbu          t0, -6(sp)
                  sb           s8, 27(sp)
                  sb           s2, 27(sp)
                  sb           gp, -32(sp)
                  lbu          s4, 15(sp)
                  sb           s5, 15(sp)
                  sh           s3, 15(sp)
                  lbu          s5, 15(sp)
                  sh           a3, 15(sp)
                  lh           s11, 41(sp)
                  ld           gp, 41(sp)
                  sh           s9, 11(sp)
                  sh           a7, 11(sp) #end riscv_load_store_hazard_instr_stream_5
sub_2_30:         jal          s5, 6f
0:                jal          s3, 14f
1:                jal          a6, 18f
2:                jal          ra, 17f
3:                c.j          2b
4:                jal          gp, 12f
5:                c.j          21f
6:                jal          a2, 1b
7:                jal          t1, 15f
8:                c.j          4b
9:                c.j          8b
10:               c.j          3b
11:               c.j          24f
12:               jal          a1, 13f
13:               c.j          20f
14:               jal          ra, 23f
15:               c.j          11b
16:               c.j          22f
17:               c.j          0b
18:               c.j          19f
19:               jal          ra, 9b
20:               jal          ra, 5b
21:               jal          ra, 10b
22:               c.j          7b
23:               jal          gp, 16b
24:               sltiu        s11, t2, -747
sub_2_32:         jal          s5, 1f
0:                jal          ra, 2f
1:                jal          s8, 5f
2:                c.j          11f
3:                jal          s5, 4f
4:                c.j          10f
5:                jal          ra, 3b
6:                c.j          12f
7:                jal          ra, 6b
8:                c.j          13f
9:                c.j          16f
10:               jal          s10, 0b
11:               c.j          17f
12:               c.j          14f
13:               jal          t1, 9b
14:               jal          ra, 18f
15:               c.j          8b
16:               c.j          7b
17:               jal          ra, 15b
18:               mul          s7, t5, s10
                  la           t6, region_0+144 #start riscv_hazard_instr_stream_5
                  lb           sp, -1(t6)
                  sh           gp, -14(t6)
                  sb           a0, 1(t6)
                  c.mv         s7, s4
                  sb           s7, 3(t6)
                  xor          sp, s4, t1
                  lb           t1, -7(t6)
                  lb           gp, -10(t6)
                  lh           t1, -14(t6)
                  c.xor        a0, a0
                  sb           s7, -5(t6)
                  lbu          t1, -1(t6)
                  sb           gp, -14(t6)
                  c.andi       a0, -1
                  srlw         s7, gp, a0
                  c.xor        a0, a0
                  lh           gp, -2(t6)
                  lbu          a0, -1(t6)
                  lh           sp, 4(t6)
                  c.or         a0, a0
                  csrrsi       s4, 0x340, 0
                  lb           s4, 11(t6)
                  fence
                  addw         s7, sp, a0
                  lb           a0, 16(t6)
                  sra          t1, t1, t1
                  sllw         a0, a0, gp
                  xori         gp, a0, 495
                  sh           s7, -12(t6)
                  lbu          t1, -3(t6)
                  fence.i
                  csrrw        s4, 0x340, s7
                  lb           t1, 13(t6)
                  sh           s7, 6(t6)
                  sb           gp, -2(t6)
                  lbu          t1, 14(t6)
                  lbu          t1, 0(t6)
                  mulhu        a0, sp, sp
                  lbu          t1, 15(t6)
                  lhu          s4, 2(t6)
                  slt          sp, t1, s4
                  lbu          gp, -1(t6)
                  sb           sp, 11(t6)
                  nop
                  sub          s7, s7, s7
                  sd           sp, -8(t6)
                  sb           a0, -7(t6)
                  remw         t1, gp, gp
                  sh           t1, 2(t6) #end riscv_hazard_instr_stream_5
                  la           sp, region_1+1113 #start riscv_load_store_rand_instr_stream_5
                  sb           tp, -992(sp)
                  sltu         zero, t5, a0
                  lh           a1, -667(sp)
                  srl          s10, t5, sp
                  sllw         a4, gp, a6
                  lbu          t2, -642(sp)
                  lh           a6, -919(sp)
                  slti         a6, a2, 1608
                  lh           s4, -1099(sp)
                  sb           a2, -348(sp)
                  csrrci       s7, 0x340, 0
                  sb           a6, -189(sp)
                  lb           ra, 660(sp)
                  c.lui        a1, 9
                  remw         t5, s1, s5
                  remu         s3, sp, t4
                  srl          s2, t2, s7
                  lh           t0, -1091(sp)
                  lhu          t6, -781(sp)
                  mulhu        a3, a1, gp
                  sw           s5, -737(sp)
                  sb           s1, 488(sp)
                  slti         t0, s3, 140
                  and          t6, ra, zero
                  lhu          s5, 293(sp)
                  sh           s10, 345(sp) #end riscv_load_store_rand_instr_stream_5
                  la           t6, region_1+1985 #start load_store_instr_stream_1
                  lb           t1, 10(t6)
                  la           a0, region_0+1886 #start load_store_instr_stream_0
                  lbu          s5, 5(a0)
                  sh           s3, -59(t6)
                  lbu          gp, -27(t6)
                  lbu          a7, -13(a0)
                  lhu          t2, -39(t6)
                  sb           s8, -64(t6)
                  lb           t1, -3(a0)
                  lbu          t5, -47(t6)
                  lbu          s8, -38(t6)
                  sb           s5, -3(a0)
                  sb           s1, -42(t6) #end load_store_instr_stream_1
                  sh           a0, -4(a0) #end load_store_instr_stream_0
                  la           s3, region_1+1064 #start riscv_load_store_hazard_instr_stream_7
                  sb           s8, -3(s3)
                  lbu          a7, 3(s3)
                  srai         s2, s1, 0
                  lb           sp, 1(s3)
                  lw           t3, 4(s3)
                  lb           t5, 16(s3)
                  lh           tp, -8(s3)
                  addiw        s7, s7, -1064
                  mulh         a0, s9, a3
                  sb           t4, 10(s3)
                  ld           a4, -16(s3)
                  lb           a2, -1(s3)
                  lb           t5, -1(s3)
                  lb           a2, 2(s3)
                  lbu          ra, 5(s3)
                  sb           s7, 5(s3)
                  lb           s9, 5(s3)
                  lbu          gp, 5(s3)
                  sb           t1, -7(s3) #end riscv_load_store_hazard_instr_stream_7
                  la           sp, region_1+642 #start load_store_instr_stream_0
                  la           ra, region_0+1999 #start load_store_instr_stream_1
                  lbu          s0, -192(ra)
                  lb           t1, 50(sp)
                  lhu          a7, -41(ra)
                  lhu          t2, 0(sp)
                  sh           a2, -1(ra)
                  lbu          a1, -41(ra)
                  lb           tp, -43(sp)
                  lb           a4, -61(ra)
                  sh           s8, -64(sp)
                  lbu          s2, 42(sp)
                  sb           sp, 57(sp)
                  lbu          t5, -210(ra)
                  lb           s3, 27(sp)
                  lb           a6, -52(ra) #end load_store_instr_stream_1
                  sb           s2, 7(sp)
                  lhu          s0, -28(sp)
                  sb           s11, -35(sp) #end load_store_instr_stream_0
                  la           s7, region_0+1407 #start riscv_load_store_rand_instr_stream_4
                  lbu          a5, -746(s7)
                  sb           t1, -488(s7)
                  sw           zero, -1319(s7)
                  lbu          s5, 116(s7)
                  divw         zero, ra, a6
                  lbu          t5, -1192(s7)
                  lbu          a1, -1393(s7)
                  addw         gp, a1, ra
                  sraw         s5, a4, s7
                  lbu          gp, -408(s7)
                  sb           s10, 392(s7)
                  sb           s10, -928(s7)
                  sb           a0, -626(s7)
                  sh           t0, -761(s7)
                  lbu          a2, 102(s7)
                  sll          tp, s2, t1
                  lbu          s4, -162(s7)
                  lh           gp, -161(s7)
                  divuw        s2, t5, s10
                  slt          zero, a7, s1
                  lbu          t0, -1326(s7)
                  sllw         a3, s8, a0
                  fence
                  lui          a3, 403321
                  c.or         s0, a3
                  lbu          t3, -957(s7)
                  divw         tp, a3, s7
                  c.li         t3, 27
                  lhu          a7, -195(s7)
                  lhu          s3, -1157(s7)
                  lb           s8, 400(s7)
                  lbu          t1, -50(s7)
                  lb           gp, -1306(s7)
                  mul          s10, zero, s1
                  c.subw       a2, s1
                  lbu          a0, 91(s7)
                  lb           s8, -733(s7)
                  lbu          a2, -840(s7)
                  nop
                  remuw        tp, a6, tp
                  sw           a4, -503(s7)
                  srliw        ra, s9, 15
                  sb           t3, -1209(s7) #end riscv_load_store_rand_instr_stream_4
                  la           s3, region_1+1507 #start load_store_instr_stream_3
                  la           a6, region_1+1967 #start load_store_instr_stream_2
                  la           tp, region_1+188 #start load_store_instr_stream_1
                  lh           a0, -49(a6)
                  lbu          a4, 9(tp)
                  la           s2, region_1+1760 #start load_store_instr_stream_0
                  lhu          t3, -75(s3)
                  lbu          a0, -42(a6)
                  sb           t2, -904(s2)
                  sh           t4, 7(a6)
                  sw           s0, -1116(s2)
                  lhu          t0, -209(s3)
                  lbu          a3, -18(a6)
                  lhu          s7, -282(s2)
                  lb           a0, 7(s3)
                  lb           s7, -26(a6)
                  sh           t6, 21(s3)
                  sh           s6, 29(a6)
                  sb           s11, -979(s2)
                  lb           s10, 58(s2)
                  lbu          a1, -14(a6)
                  sb           s11, 13(tp)
                  sb           sp, 5(tp)
                  lbu          s7, -78(s3)
                  sb           ra, 93(s2)
                  sb           a6, 23(a6)
                  lhu          a7, -234(s2)
                  lbu          t2, 14(tp)
                  lh           a1, 47(s3)
                  lb           s7, 15(tp)
                  lhu          a3, -3(a6)
                  lw           t1, -808(s2)
                  lb           s7, 9(tp)
                  sb           t6, 236(s3) #end load_store_instr_stream_3
                  lb           a2, -9(tp)
                  lb           s7, 15(tp) #end load_store_instr_stream_1
                  lb           s0, -54(a6) #end load_store_instr_stream_2
                  sb           s0, -1597(s2) #end load_store_instr_stream_0
                  la           gp, region_0+530 #start load_store_instr_stream_1
                  la           t6, region_1+936 #start load_store_instr_stream_0
                  lbu          a1, -39(gp)
                  lb           s11, -52(gp)
                  lb           a6, 15(t6)
                  lh           s7, -44(gp)
                  lh           s9, 52(gp)
                  lb           zero, -11(t6)
                  lb           a4, 3(gp)
                  lb           s5, -3(t6)
                  sh           t4, -42(gp)
                  lbu          a7, 64(gp)
                  sb           t0, 30(gp)
                  ld           t3, 0(t6)
                  sh           t3, -4(gp) #end load_store_instr_stream_1
                  sh           s5, 10(t6) #end load_store_instr_stream_0
                  la           s7, region_1+1450 #start riscv_hazard_instr_stream_2
                  lhu          a5, 210(s7)
                  c.andi       a5, -1
                  sw           a3, 190(s7)
                  sh           a5, -40(s7)
                  sltu         a5, s11, t1
                  sb           t5, -122(s7)
                  sb           t1, 87(s7)
                  sltiu        t5, t0, -1832
                  lb           a5, 188(s7)
                  andi         t1, a5, -966
                  fence.i
                  mulhu        t1, a3, t0
                  sh           t0, 176(s7)
                  c.addi       s11, -1
                  lh           s11, -120(s7)
                  sh           s11, 184(s7)
                  lbu          t5, -185(s7)
                  sb           t1, -224(s7)
                  sh           a5, -94(s7)
                  lbu          a3, -129(s7)
                  sb           a5, -113(s7)
                  sb           s11, 217(s7)
                  lb           t0, -153(s7)
                  and          a5, t1, a3
                  lb           s11, 47(s7)
                  lb           s11, 243(s7)
                  sb           t1, -147(s7)
                  sh           t5, 230(s7)
                  c.srli       a3, 11
                  c.andi       a3, -1
                  csrrs        t5, 0x340, a5
                  lb           t5, -237(s7)
                  lbu          s11, 89(s7)
                  slliw        s11, a5, 9
                  lbu          a3, -53(s7) #end riscv_hazard_instr_stream_2
                  la           tp, region_1+177 #start load_store_instr_stream_1
                  lbu          t5, -90(tp)
                  la           s3, region_0+935 #start load_store_instr_stream_0
                  sh           s10, 43(tp)
                  lb           s0, 198(tp)
                  sb           s1, -633(s3)
                  lhu          a6, -79(tp)
                  lwu          t6, -895(s3)
                  sb           t6, 126(tp)
                  lb           a7, -164(tp)
                  lb           ra, -918(s3)
                  lhu          a6, 469(s3)
                  sb           s7, 109(tp)
                  lh           s5, -21(tp) #end load_store_instr_stream_1
                  sb           s3, -277(s3) #end load_store_instr_stream_0
                  la           sp, region_1+1110 #start riscv_hazard_instr_stream_1
                  c.addw       a2, a2
                  c.addiw      t6, -1
                  and          ra, ra, t2
                  lbu          t2, 52(sp)
                  c.sub        a5, a2
                  sb           a2, 5(sp)
                  sra          a7, t2, a2
                  andi         t2, a2, 602
                  c.nop
                  lhu          a7, 56(sp)
                  lh           t2, -10(sp)
                  c.srli       a5, 24
                  lw           a5, 30(sp)
                  .4byte 0x00100073 # ebreak
                  csrrci       ra, 0x340, 2
                  lbu          ra, 41(sp)
                  sb           t2, 7(sp)
                  slliw        a5, a5, 21
                  lhu          t2, 32(sp)
                  .4byte 0x00100073 # ebreak
                  lw           a2, -46(sp)
                  sb           a2, -42(sp)
                  lh           ra, -60(sp)
                  lb           a5, -33(sp)
                  srlw         t6, a2, a5
                  sb           t6, 53(sp)
                  lb           t2, 43(sp)
                  lbu          ra, 11(sp)
                  lbu          a7, 34(sp)
                  lhu          ra, 26(sp)
                  lh           a7, -24(sp)
                  srl          a5, t6, a5
                  sb           ra, -1(sp)
                  sh           a7, 14(sp)
                  divuw        a7, a2, a7
                  lh           a7, -38(sp)
                  lbu          a7, 57(sp)
                  lbu          t2, 16(sp)
                  lh           ra, -20(sp)
                  lbu          t2, -59(sp)
                  sllw         a7, ra, t6
                  sh           a5, -20(sp)
                  remuw        a5, t2, ra
                  c.sub        a5, a5
                  lbu          ra, -19(sp)
                  lbu          a5, 45(sp)
                  ld           a7, 10(sp)
                  lbu          a2, -2(sp) #end riscv_hazard_instr_stream_1
                  la           a6, region_0+1841 #start load_store_instr_stream_3
                  la           s9, region_0+891 #start load_store_instr_stream_4
                  la           a5, region_0+655 #start load_store_instr_stream_2
                  la           a1, region_0+1614 #start load_store_instr_stream_1
                  la           a0, region_0+797 #start load_store_instr_stream_0
                  lhu          a4, -133(a5)
                  lbu          s0, -247(a6)
                  lhu          a3, 169(a5)
                  sb           ra, 192(a5)
                  lb           s10, -36(s9)
                  sb           t4, 15(a1)
                  lwu          s11, 2(a1)
                  lbu          a3, -136(a6)
                  sb           s8, -34(a0)
                  lbu          t3, 4(a1)
                  lbu          s7, -223(a6)
                  lbu          t6, -16(a1)
                  lb           t3, -24(s9)
                  lb           s3, -120(a6)
                  lbu          tp, -21(s9)
                  sb           t4, -62(s9)
                  lhu          t5, 197(a5)
                  lbu          gp, -13(a1)
                  sb           tp, 237(a5)
                  sb           t5, 48(s9)
                  sw           tp, 21(s9)
                  lbu          ra, 62(a0)
                  lb           s10, 102(a6)
                  sb           s2, 84(a5)
                  lb           t0, 12(a1)
                  lb           s0, -10(s9)
                  lhu          s4, -249(a5)
                  lb           s4, 77(a5)
                  lbu          ra, -240(a6)
                  lbu          a4, -46(s9)
                  sb           t5, -72(a6)
                  lhu          s2, -3(s9) #end load_store_instr_stream_4
                  sb           t1, -113(a5)
                  lb           a3, 10(a0)
                  lbu          s0, -15(a1)
                  lh           s0, -43(a6)
                  lb           s4, 113(a5) #end load_store_instr_stream_2
                  lbu          s8, 53(a0)
                  lbu          a4, 0(a1)
                  sb           s4, 60(a6) #end load_store_instr_stream_3
                  lbu          s0, -15(a1) #end load_store_instr_stream_1
                  sb           a2, -5(a0) #end load_store_instr_stream_0
                  addi         t3, zero, 1 #init loop 0 counter
                  sraw         sp, s5, a2
                  remu         s11, a2, a5
                  divuw        s0, a1, s7
                  csrrwi       a4, 0x340, 30
                  ori          s4, s6, -373
                  slli         t2, a4, 29
                  c.sub        a1, a0
                  c.addi16sp   sp, -16
                  sub          s7, s3, s0
                  fence
                  rem          a5, s9, t5
                  .4byte 0x00100073 # ebreak
                  srlw         tp, a4, s4
                  addi         a2, zero, -19 #init loop 0 limit
                  csrrs        s8, 0x340, t0
                  fence.i
                  c.ebreak;c.nop;
                  remu         a1, s5, ra
sub_2_73_0_t:     sub          sp, a4, s2
                  addi         t3, t3, -7 #update loop 0 counter
                  c.li         t0, -1
                  bge          t3, a2, sub_2_73_0_t #branch for loop 0
                  srlw         tp, a1, t4
                  la           t0, region_0+212 #start load_store_instr_stream_1
                  sh           s4, -96(t0)
                  la           s11, region_1+1233 #start load_store_instr_stream_0
                  sb           a0, -209(t0)
                  lb           a7, 275(s11)
                  lb           sp, 141(t0)
                  lwu          tp, 47(s11)
                  sb           s8, 27(t0)
                  sb           s2, 170(t0)
                  lbu          gp, -239(s11)
                  lbu          s3, 9(t0)
                  lwu          s7, 671(s11)
                  lbu          sp, 142(s11)
                  lhu          a7, 34(t0)
                  sh           t0, 30(t0) #end load_store_instr_stream_1
                  sb           zero, -90(s11)
                  lw           s0, -841(s11) #end load_store_instr_stream_0
                  la           t1, region_0+1168 #start riscv_hazard_instr_stream_14
                  divw         tp, a4, zero
                  lbu          s4, -15(t1)
                  mulw         a4, s4, tp
                  c.srli       a4, 22
                  csrrc        t0, 0x340, t0
                  div          a1, s4, a1
                  sraiw        tp, a4, 31
                  sraiw        t0, s4, 26
                  lb           s4, -5(t1)
                  lhu          a1, -16(t1)
                  nop
                  sw           tp, 16(t1)
                  csrrs        t0, 0x340, tp
                  lbu          zero, -3(t1)
                  sb           s4, -4(t1)
                  lbu          zero, 10(t1)
                  lb           a4, 13(t1)
                  sh           a1, 6(t1)
                  lwu          a4, -16(t1)
                  lhu          s4, 6(t1)
                  c.or         a4, a4
                  lbu          s4, 9(t1)
                  lbu          a4, -13(t1)
                  sra          tp, t0, zero
                  c.nop
                  lh           s4, 12(t1)
                  fence
                  xori         zero, a1, 754
                  sb           t0, -13(t1)
                  sra          zero, t0, a4
                  lbu          tp, 7(t1)
                  sw           t0, 12(t1)
                  andi         tp, a4, -481
                  lbu          zero, 2(t1)
                  and          a4, tp, s4
                  sra          tp, a4, a1
                  lb           s4, -13(t1)
                  lb           a4, 1(t1)
                  remw         tp, s4, a1
                  lw           a1, -4(t1)
                  sh           t0, 12(t1)
                  sraiw        a1, a4, 6
                  lb           s4, 16(t1)
                  ld           s4, 0(t1)
                  lbu          zero, -2(t1)
                  lb           a1, 6(t1)
                  lb           a1, 13(t1)
                  sb           a4, -3(t1) #end riscv_hazard_instr_stream_14
                  la           sp, region_0+932 #start riscv_load_store_rand_instr_stream_14
                  mulh         s4, s9, s7
                  add          s8, zero, s5
                  sh           a2, -16(sp)
                  lb           a6, -31(sp)
                  and          a0, a2, ra
                  c.addw       a0, a2
                  sb           t2, 5(sp)
                  rem          s7, t6, sp
                  andi         t5, t0, 1443
                  nop
                  c.lwsp       a2, 40(sp)
                  rem          s2, t0, a2
                  lbu          tp, 33(sp)
                  c.nop
                  c.addi       s0, -1
                  sll          ra, s10, s11
                  lb           s11, 54(sp)
                  c.or         a2, a0
                  c.addiw      a4, 11
                  lui          a3, 961365
                  lb           a2, -1(sp)
                  lhu          a4, 50(sp)
                  lbu          gp, 1(sp)
                  lbu          s8, -48(sp)
                  sb           a7, 39(sp)
                  sll          zero, s8, a2
                  lb           s2, 27(sp) #end riscv_load_store_rand_instr_stream_14
                  la           s10, region_0+251 #start load_store_instr_stream_1
                  la           ra, region_0+1743 #start load_store_instr_stream_2
                  sb           tp, -110(ra)
                  la           t0, region_0+1526 #start load_store_instr_stream_0
                  lb           a1, 80(ra)
                  sb           t0, -15(s10)
                  sb           s3, -112(ra)
                  lb           s8, 7(t0)
                  lbu          s9, 15(s10)
                  sb           a4, 9(s10)
                  lb           t3, 51(ra)
                  lbu          a6, 41(t0)
                  sb           sp, 8(s10)
                  sb           a1, 158(ra)
                  lb           a7, -19(t0)
                  lb           a3, -8(s10)
                  lh           a7, 35(ra)
                  lbu          a5, -11(s10)
                  lb           a2, -20(t0)
                  lh           sp, 183(ra)
                  lb           t5, 12(s10)
                  lhu          s4, -49(ra)
                  lbu          a3, -171(ra)
                  lh           gp, -69(ra) #end load_store_instr_stream_2
                  sh           a6, 13(s10)
                  sb           s8, -8(s10)
                  sb           t3, 27(t0)
                  lb           s7, 12(s10) #end load_store_instr_stream_1
                  lbu          a2, 45(t0) #end load_store_instr_stream_0
                  la           a2, region_1+987 #start load_store_instr_stream_1
                  la           a0, region_1+580 #start load_store_instr_stream_0
                  la           a6, region_1+760 #start load_store_instr_stream_2
                  lb           s11, -204(a2)
                  sh           t0, 10(a0)
                  lb           a5, -163(a6)
                  lbu          t1, 95(a6)
                  lb           s4, -80(a2)
                  lb           tp, -9(a0)
                  lb           s9, -169(a6)
                  lw           t0, 229(a2)
                  lbu          zero, 86(a2)
                  sb           s2, 10(a0)
                  lbu          t6, -50(a2)
                  sb           zero, -7(a0)
                  lhu          t6, -79(a2) #end load_store_instr_stream_1
                  lbu          tp, 47(a6)
                  lhu          s2, -4(a0)
                  lbu          tp, 91(a6)
                  sh           t0, 98(a6) #end load_store_instr_stream_2
                  lhu          gp, 6(a0)
                  sh           tp, 16(a0)
                  sb           s11, -8(a0) #end load_store_instr_stream_0
sub_2_29:         jal          s5, 3f
0:                jal          tp, 2f
1:                jal          s10, 21f
2:                c.j          6f
3:                c.j          5f
4:                jal          ra, 0b
5:                jal          ra, 8f
6:                c.j          11f
7:                c.j          4b
8:                c.j          20f
9:                c.j          7b
10:               jal          ra, 22f
11:               jal          ra, 19f
12:               c.j          15f
13:               jal          ra, 10b
14:               jal          ra, 12b
15:               jal          ra, 17f
16:               c.j          18f
17:               jal          ra, 1b
18:               c.j          14b
19:               c.j          13b
20:               jal          s3, 16b
21:               c.j          9b
22:               sraiw        a2, s5, 6
sub_2_17:         jal          s5, 10f
0:                c.j          13f
1:                c.j          0b
2:                jal          a0, 9f
3:                jal          ra, 1b
4:                jal          s0, 7f
5:                c.j          8f
6:                c.j          12f
7:                jal          t1, 6b
8:                c.j          17f
9:                c.j          11f
10:               c.j          14f
11:               jal          ra, 16f
12:               jal          ra, 2b
13:               jal          ra, 5b
14:               c.j          4b
15:               jal          ra, 3b
16:               jal          ra, 15b
17:               nop
                  la           sp, region_1+370 #start riscv_hazard_instr_stream_13
                  sb           gp, 7(sp)
                  sllw         gp, a4, s0
                  div          s0, gp, a6
                  c.nop
                  c.srli       a4, 17
                  addi         tp, gp, 852
                  lbu          s0, -9(sp)
                  c.addiw      a7, -1
                  csrrw        tp, 0x340, a4
                  lb           gp, -16(sp)
                  sb           a4, -14(sp)
                  csrrs        a6, 0x340, tp
                  xori         tp, a7, 1230
                  remu         tp, s0, gp
                  csrrci       a7, 0x340, 0
                  c.srai       s0, 18
                  c.srli       a4, 16
                  sh           a4, 6(sp)
                  sb           gp, -4(sp)
                  sb           a7, -13(sp)
                  sh           tp, -6(sp)
                  sb           s0, -5(sp)
                  lb           a6, 11(sp)
                  mul          gp, a6, a6
                  lb           a7, -1(sp)
                  csrrci       a7, 0x340, 16
                  remw         gp, a6, s0
                  lb           a6, 8(sp)
                  fence.i
                  lbu          a6, -7(sp)
                  lwu          gp, -2(sp)
                  csrrsi       gp, 0x340, 0
                  lbu          tp, -13(sp)
                  c.and        a4, s0
                  sh           s0, -12(sp)
                  and          tp, a6, tp
                  srl          a4, a6, a4
                  csrrwi       s0, 0x340, 31
                  add          a4, a7, a7
                  sh           gp, -12(sp) #end riscv_hazard_instr_stream_13
sub_2_33:         jal          s5, 25f
0:                jal          t1, 17f
1:                jal          t1, 5f
2:                c.j          26f
3:                jal          ra, 6f
4:                c.j          18f
5:                c.j          10f
6:                jal          ra, 22f
7:                c.j          3b
8:                jal          tp, 14f
9:                c.j          11f
10:               c.j          12f
11:               jal          ra, 21f
12:               c.j          8b
13:               c.j          19f
14:               jal          ra, 9b
15:               jal          t1, 27f
16:               c.j          4b
17:               c.j          13b
18:               jal          ra, 15b
19:               c.j          2b
20:               jal          sp, 24f
21:               jal          ra, 16b
22:               jal          tp, 20b
23:               c.j          1b
24:               c.j          0b
25:               c.j          7b
26:               c.j          23b
27:               sra          s8, t1, zero
                  la           s9, region_1+1091 #start load_store_instr_stream_0
                  sb           s2, 710(s9)
                  la           t5, region_1+694 #start load_store_instr_stream_2
                  la           s5, region_1+1720 #start load_store_instr_stream_3
                  lbu          sp, -646(s5)
                  sb           zero, 195(s9)
                  la           s3, region_1+825 #start load_store_instr_stream_1
                  sb           a3, 275(s5)
                  sb           a3, 476(s9)
                  sh           ra, 36(s5)
                  sh           a1, -28(t5)
                  sb           t2, 55(t5)
                  sb           a3, -813(s5)
                  sb           a7, -18(s3)
                  sb           s5, 234(s3)
                  lbu          a0, 41(t5)
                  lh           s10, -58(t5)
                  lbu          a7, -144(s3)
                  sw           a6, -22(t5)
                  lbu          tp, 585(s9)
                  sh           s9, 743(s9)
                  sd           t2, -25(s3)
                  lb           s11, 83(s5)
                  sb           ra, 121(s3)
                  lbu          ra, 48(t5) #end load_store_instr_stream_2
                  lh           a2, 121(s3)
                  sb           tp, -443(s9)
                  lbu          a0, -28(s3)
                  lb           s10, -188(s5)
                  sb           s3, 137(s9)
                  lbu          s10, -505(s9)
                  sb           a2, 218(s3)
                  sb           a5, 158(s3) #end load_store_instr_stream_1
                  sb           t0, -1265(s5)
                  lbu          s0, -1503(s5) #end load_store_instr_stream_3
                  sb           s5, -287(s9)
                  lb           sp, -742(s9) #end load_store_instr_stream_0
                  la           sp, region_0+1958 #start riscv_hazard_instr_stream_9
                  sd           zero, -1398(sp)
                  sd           zero, -1510(sp)
                  divw         s10, s10, s4
                  remuw        s10, s4, t5
                  lbu          t5, -1755(sp)
                  lb           s10, -124(sp)
                  c.ebreak;c.nop;
                  csrrwi       s4, 0x340, 25
                  csrrci       t5, 0x340, 0
                  lb           s10, -19(sp)
                  lb           s4, -1111(sp)
                  lb           zero, -1420(sp)
                  lbu          a2, -233(sp)
                  c.slli       a2, 29
                  xori         a2, s10, 1601
                  c.sub        a2, a2
                  lw           a2, -1202(sp)
                  csrrw        zero, 0x340, ra
                  sb           a2, -1607(sp)
                  srai         t5, zero, 45
                  auipc        ra, 101449
                  lh           ra, -1666(sp)
                  lh           a2, -1094(sp)
                  lbu          t5, -821(sp)
                  lhu          s10, -400(sp)
                  add          a2, zero, ra
                  divuw        t5, s4, a2
                  sb           s10, -883(sp)
                  divw         t5, t5, s10
                  lb           t5, -1209(sp)
                  sb           s10, -771(sp)
                  lhu          t5, -650(sp)
                  lb           zero, -1045(sp)
                  srlw         s10, zero, a2
                  sb           s4, -976(sp)
                  lbu          s10, -909(sp)
                  c.add        s4, s4
                  lbu          s10, -1588(sp) #end riscv_hazard_instr_stream_9
                  la           t3, region_0+1782 #start riscv_load_store_hazard_instr_stream_8
                  lbu          t5, 11(t3)
                  fence.i
                  lb           a0, 11(t3)
                  sb           t4, 11(t3)
                  lbu          t5, 11(t3)
                  lb           a4, 11(t3)
                  lb           s8, 11(t3)
                  lb           ra, 11(t3)
                  lbu          s11, 11(t3)
                  lbu          a6, 11(t3)
                  sw           t6, -2(t3)
                  lw           sp, -2(t3)
                  sh           t2, -2(t3)
                  lw           a3, -2(t3)
                  lh           ra, -12(t3) #end riscv_load_store_hazard_instr_stream_8
                  la           a6, region_1+318 #start riscv_load_store_rand_instr_stream_15
                  srliw        a3, a2, 29
                  mul          s10, s9, t2
                  lui          t1, 141329
                  sw           t3, -10(a6)
                  c.mv         a2, s10
                  c.add        s7, gp
                  fence.i
                  nop
                  andi         t0, ra, 1012
                  ori          tp, s1, 1206
                  c.srli       a4, 23
                  sraiw        s10, s3, 7
                  c.lui        a7, 24
                  lwu          s9, 50(a6)
                  add          s5, t5, s4
                  lb           t0, -21(a6)
                  addi         s7, t1, 1002
                  lbu          t3, -13(a6)
                  srlw         a5, s1, s0
                  divw         s10, s2, s0
                  csrrc        s9, 0x340, gp
                  divu         tp, t2, s8
                  sllw         s5, s10, a3
                  lbu          s2, -35(a6)
                  c.add        s8, s8
                  lbu          s9, -61(a6)
                  c.andi       a5, 6
                  div          s11, s9, s3
                  .4byte 0x00100073 # ebreak
                  lhu          t6, -60(a6)
                  lui          a2, 700303
                  mulhu        s3, a1, t2
                  c.lui        a0, 1
                  lbu          s3, 27(a6)
                  slliw        t6, a7, 8
                  sb           s11, 64(a6)
                  mulw         a4, a4, zero
                  lb           t1, -14(a6) #end riscv_load_store_rand_instr_stream_15
                  la           sp, region_0+1309 #start riscv_hazard_instr_stream_11
                  lhu          a4, 257(sp)
                  lb           a2, 361(sp)
                  lui          s8, 187965
                  sltu         t2, s8, a0
                  srliw        t2, a0, 29
                  c.lui        a2, 30
                  sllw         a0, s8, a4
                  lb           a2, -1242(sp)
                  lbu          a0, -510(sp)
                  lhu          t2, -1003(sp)
                  mulhu        t5, t2, s8
                  mul          t2, a2, a4
                  lw           t5, -529(sp)
                  srai         a0, a2, 33
                  sb           t2, -1080(sp)
                  lb           a4, -458(sp)
                  sb           t5, -825(sp)
                  lbu          a4, -280(sp)
                  remw         t5, t5, t2
                  srliw        a4, a0, 15
                  csrrci       t5, 0x340, 0
                  c.add        a2, a0
                  lbu          a4, 440(sp)
                  csrrwi       s8, 0x340, 19
                  c.sub        a0, a4
                  sb           s8, 518(sp)
                  sh           t2, -769(sp)
                  slt          a4, t2, t5
                  sltiu        a0, a4, 625
                  sb           s8, -784(sp)
                  sb           a0, 585(sp)
                  rem          t2, a4, t5
                  csrrci       t2, 0x340, 0
                  lbu          t2, -427(sp)
                  sraw         a4, t2, t5
                  sll          t2, t5, a2
                  srl          a2, a4, a2
                  lb           t2, -780(sp)
                  lbu          t2, -1215(sp)
                  xori         t5, t5, 21
                  sb           a2, -1267(sp)
                  lb           t2, 656(sp)
                  lb           a4, -451(sp) #end riscv_hazard_instr_stream_11
                  la           a5, region_1+1006 #start riscv_load_store_rand_instr_stream_3
                  addw         zero, s6, a7
                  sltiu        t6, t6, -1917
                  sb           t6, -29(a5)
                  divu         s0, a4, ra
                  lw           s4, 38(a5)
                  add          s11, a0, t2
                  ld           s2, 58(a5)
                  sd           a0, -14(a5)
                  divw         ra, gp, a1
                  subw         t1, a1, s4
                  c.mv         s5, a3
                  lbu          zero, -59(a5)
                  or           a3, a3, s8
                  add          t5, s0, t3
                  remuw        a7, s6, t2
                  sb           t6, -22(a5)
                  lb           a2, -9(a5)
                  divw         s11, t6, s5
                  lh           s3, 18(a5)
                  c.subw       a1, a4
                  .4byte 0x00100073 # ebreak
                  sb           t0, 33(a5)
                  sllw         t6, s11, s5
                  c.add        a4, s10
                  lhu          a6, 64(a5)
                  lb           a3, 4(a5)
                  lbu          s8, 62(a5)
                  csrrc        sp, 0x340, a4
                  c.sub        a2, a4
                  csrrsi       t6, 0x340, 3
                  sb           s3, -29(a5)
                  lbu          s9, 15(a5)
                  nop
                  c.srli       a3, 30
                  sh           s4, -24(a5)
                  sraw         a0, s3, t2
                  sb           t0, -15(a5)
                  divuw        t0, t0, s1
                  c.addi16sp   sp, -16
                  srl          sp, a3, a1
                  mulhu        t6, a1, a0
                  sraw         a4, s2, t4
                  lb           s0, 55(a5)
                  or           s4, a7, s8
                  c.add        a0, s3
                  lb           a2, 57(a5)
                  lb           t2, -41(a5)
                  c.nop
                  srli         a0, s11, 9
                  lh           s11, 32(a5)
                  lb           t6, 23(a5) #end riscv_load_store_rand_instr_stream_3
                  la           sp, region_1+1010 #start riscv_hazard_instr_stream_7
                  sb           t3, -401(sp)
                  lui          a3, 777111
                  xori         a6, s5, -1091
                  lh           s5, 560(sp)
                  xor          s11, s5, s11
                  lhu          a4, 516(sp)
                  sh           t3, -424(sp)
                  sb           a4, -73(sp)
                  lhu          s5, -918(sp)
                  c.slli       s5, 7
                  srl          t3, a3, t3
                  lb           t3, 621(sp)
                  sb           a6, 51(sp)
                  sb           s11, -204(sp)
                  sb           t3, 277(sp)
                  lb           t3, 663(sp)
                  divu         s5, a4, a3
                  sb           t3, -70(sp)
                  sb           a6, 161(sp)
                  lb           a4, 365(sp)
                  srl          s5, s11, a4
                  lbu          a4, 706(sp)
                  lb           a3, -987(sp)
                  sb           a6, -285(sp)
                  sb           a3, -853(sp)
                  xor          s5, s11, a6
                  sb           a3, -181(sp)
                  sb           t3, -529(sp)
                  lbu          s5, 953(sp)
                  lh           a4, 168(sp)
                  c.xor        a3, a3
                  sb           a4, 553(sp)
                  srlw         a6, s11, s5
                  sw           s11, -470(sp)
                  lbu          a3, 262(sp)
                  remw         a3, a6, t3
                  mulhu        s11, a3, t3
                  lb           a3, 699(sp)
                  sw           s5, -746(sp) #end riscv_hazard_instr_stream_7
                  la           sp, region_1+1806 #start riscv_load_store_rand_instr_stream_10
                  addi         ra, s4, -1728
                  lb           a0, 45(sp)
                  lh           t1, 0(sp)
                  lhu          t1, -60(sp)
                  lbu          t6, 33(sp)
                  srliw        s10, s0, 25
                  remw         s10, s0, sp
                  slli         s7, a6, 9
                  sb           tp, 42(sp)
                  lbu          a4, 21(sp)
                  sraw         s7, s9, t6
                  c.xor        s0, s0
                  slliw        s10, tp, 17
                  sh           s1, 64(sp)
                  sb           a4, 30(sp)
                  lbu          s8, -18(sp)
                  sb           s11, -15(sp)
                  sw           s6, -34(sp)
                  csrrsi       s0, 0x340, 7
                  sb           t3, -46(sp)
                  rem          s5, t6, s4
                  sb           s5, -63(sp)
                  lb           t6, -11(sp)
                  lui          a1, 121173
                  sb           s4, -44(sp)
                  lhu          s9, 46(sp)
                  mul          t1, t0, a1
                  sb           sp, 22(sp)
                  sh           s6, -22(sp)
                  c.nop
                  lbu          a6, 23(sp)
                  srli         s5, s0, 60
                  csrrci       s11, 0x340, 0
                  lh           s9, 12(sp)
                  sb           t4, 59(sp) #end riscv_load_store_rand_instr_stream_10
                  la           s3, region_0+224 #start load_store_instr_stream_1
                  la           s5, region_0+1218 #start load_store_instr_stream_0
                  sb           t4, 13(s5)
                  sw           s10, -46(s5)
                  lhu          gp, 48(s3)
                  lh           s4, 36(s5)
                  sb           t6, -57(s3)
                  la           a4, region_0+1266 #start load_store_instr_stream_2
                  sb           s8, -31(s3)
                  lbu          ra, 13(a4)
                  sb           s6, 27(s3)
                  lh           s10, -16(a4)
                  lb           a1, -53(s5)
                  sb           a2, 21(s3)
                  lb           sp, 35(s3)
                  sb           t1, 15(a4)
                  lbu          sp, 156(s5)
                  lbu          s2, -15(a4)
                  lb           s9, 12(a4)
                  sh           zero, -44(s3)
                  lbu          t2, -11(a4)
                  sb           s6, 214(s5)
                  lh           s0, -4(a4) #end load_store_instr_stream_2
                  sh           t5, 4(s3) #end load_store_instr_stream_1
                  lw           a2, 126(s5) #end load_store_instr_stream_0
                  la           sp, region_0+999 #start riscv_load_store_hazard_instr_stream_3
                  c.ebreak;c.nop;
                  lbu          t3, -255(sp)
                  lh           t3, 195(sp)
                  slt          s0, ra, t1
                  lh           a7, 195(sp)
                  lbu          a7, 195(sp)
                  lbu          a1, 84(sp)
                  lb           zero, 84(sp)
                  sb           s4, 84(sp)
                  lb           a6, 203(sp)
                  rem          t2, s7, s2
                  lbu          t0, 71(sp)
                  lbu          gp, 71(sp) #end riscv_load_store_hazard_instr_stream_3
                  la           s4, region_0+545 #start load_store_instr_stream_0
                  lbu          t3, 146(s4)
                  la           a7, region_0+1745 #start load_store_instr_stream_1
                  lw           s9, -61(a7)
                  lb           ra, -28(s4)
                  lhu          t5, -29(s4)
                  lb           t5, -11(a7)
                  sb           s6, 38(a7)
                  lb           a0, -4(a7)
                  lbu          t6, 4(a7)
                  lhu          gp, 241(s4)
                  lbu          ra, -64(a7)
                  lh           s3, -37(a7) #end load_store_instr_stream_1
                  lb           s10, -170(s4)
                  lb           a1, -74(s4) #end load_store_instr_stream_0
                  la           t6, region_0+1513 #start load_store_instr_stream_0
                  la           s2, region_0+167 #start load_store_instr_stream_3
                  la           s9, region_0+87 #start load_store_instr_stream_1
                  la           sp, region_0+1585 #start load_store_instr_stream_4
                  lbu          t3, 552(s9)
                  la           a2, region_0+1499 #start load_store_instr_stream_2
                  lb           a3, 58(t6)
                  lhu          t0, 9(a2)
                  sb           s10, 795(s9)
                  lh           s8, 1283(s9)
                  sb           s8, 33(sp)
                  sb           s8, 62(t6)
                  lh           s11, 869(s9)
                  lb           a1, -9(s2)
                  lbu          tp, -39(a2)
                  lbu          s11, 52(sp)
                  sb           s8, -48(t6)
                  lb           t1, -4(a2)
                  lbu          a7, -28(a2)
                  lbu          s0, 977(s9)
                  lb           t5, -47(t6)
                  lbu          a0, -22(sp)
                  sh           s10, 1741(s9)
                  lbu          a0, 44(sp)
                  sb           a2, 15(s2)
                  sb           a0, -10(s2)
                  lh           a5, -33(t6)
                  sb           zero, -53(a2)
                  lb           s0, 1748(s9)
                  lb           a0, 49(t6)
                  lh           s8, -3(s2)
                  lbu          tp, -6(s2)
                  lbu          a7, 1784(s9)
                  lhu          s4, -3(s2)
                  lbu          tp, 49(t6)
                  sb           s4, -36(sp)
                  sb           t4, 25(sp)
                  lb           a5, 426(s9) #end load_store_instr_stream_1
                  sb           t5, -36(a2) #end load_store_instr_stream_2
                  sb           s8, 58(sp)
                  lbu          ra, -57(sp) #end load_store_instr_stream_4
                  sb           t1, -4(s2) #end load_store_instr_stream_3
                  lb           ra, 58(t6) #end load_store_instr_stream_0
                  la           sp, region_0+1878 #start riscv_hazard_instr_stream_15
                  lbu          s8, -685(sp)
                  c.addiw      a1, -1
                  csrrw        a2, 0x340, t5
                  .4byte 0x00100073 # ebreak
                  mulhsu       a2, t5, t5
                  ori          s8, t5, -66
                  sb           t5, -1225(sp)
                  divw         s8, zero, zero
                  divu         s8, a2, zero
                  sb           a2, -1836(sp)
                  c.addiw      t5, 10
                  subw         zero, s8, a0
                  remuw        a0, a0, a2
                  divuw        t5, zero, a1
                  lb           a2, -1034(sp)
                  c.mv         a0, a1
                  divu         a0, zero, zero
                  sh           a1, -804(sp)
                  lh           a2, -464(sp)
                  sb           s8, -1258(sp)
                  sll          t5, t5, a0
                  lw           a1, -1370(sp)
                  sllw         a0, a2, s8
                  lhu          a2, -306(sp)
                  c.andi       a0, 1
                  sd           a1, -198(sp)
                  sb           s8, -1030(sp)
                  sltiu        a1, t5, -860
                  xori         t5, s8, 232
                  lb           s8, -519(sp)
                  sraw         t5, a2, a2
                  sllw         t5, a1, t5
                  lw           s8, -798(sp)
                  lh           a2, -240(sp)
                  csrrw        s8, 0x340, zero
                  c.slli       t5, 29
                  sb           t5, -343(sp)
                  lwu          t5, -302(sp)
                  sb           a2, 47(sp)
                  lw           a2, -838(sp)
                  sltiu        a0, t5, -602
                  lw           a1, -98(sp)
                  mul          a1, t5, a0
                  c.and        a1, a2
                  lb           t5, -1514(sp)
                  lhu          a2, -644(sp)
                  c.xor        a2, a1
                  c.add        a0, t5
                  lb           t5, -1543(sp)
                  sb           a2, -103(sp)
                  c.lui        s8, 3
                  divw         s8, t5, a0
                  sb           t5, 45(sp) #end riscv_hazard_instr_stream_15
sub_2_25:         jal          s5, 4f
0:                c.j          8f
1:                c.j          0b
2:                jal          t0, 5f
3:                jal          t1, 14f
4:                jal          t1, 2b
5:                c.j          11f
6:                jal          ra, 1b
7:                jal          ra, 10f
8:                c.j          13f
9:                c.j          6b
10:               c.j          3b
11:               jal          t2, 9b
12:               c.j          7b
13:               c.j          12b
14:               srliw        t6, s8, 4
sub_2_22:         jal          s5, 10f
0:                c.j          1f
1:                c.j          9f
2:                jal          t1, 0b
3:                c.j          2b
4:                c.j          7f
5:                c.j          8f
6:                jal          ra, 4b
7:                jal          ra, 11f
8:                jal          t1, 6b
9:                jal          ra, 5b
10:               jal          ra, 3b
11:               add          s7, s6, t3
                  la           a2, region_1+1890 #start load_store_instr_stream_1
                  la           s9, region_1+114 #start load_store_instr_stream_2
                  lw           a1, -182(a2)
                  sb           t4, 1407(s9)
                  la           t5, region_1+1800 #start load_store_instr_stream_3
                  la           a6, region_1+1098 #start load_store_instr_stream_0
                  lbu          t6, 31(t5)
                  lbu          sp, 33(s9)
                  lbu          t6, -13(t5)
                  sb           a5, 39(t5)
                  lb           t6, 1099(s9)
                  lb           s0, -99(a2)
                  lb           a7, 42(a6)
                  lbu          t6, -39(t5)
                  lw           gp, 8(t5)
                  lwu          gp, 40(t5)
                  sb           t3, 603(s9)
                  lb           s11, -36(a6)
                  sb           t3, -11(t5)
                  lbu          t0, -137(a2)
                  lbu          s4, -29(a6)
                  lb           t2, -225(a2)
                  lb           zero, -55(t5) #end load_store_instr_stream_3
                  lw           zero, 250(s9)
                  lb           zero, 911(s9)
                  sw           zero, 10(a6)
                  sb           ra, -69(a2)
                  lb           t1, 1015(s9)
                  sb           t1, 55(a6)
                  lbu          sp, -171(a2)
                  lbu          tp, 15(a6)
                  lb           t6, 751(s9) #end load_store_instr_stream_2
                  sb           t6, -25(a2) #end load_store_instr_stream_1
                  sb           a2, 13(a6) #end load_store_instr_stream_0
                  la           s0, region_0+392 #start riscv_hazard_instr_stream_0
                  lb           s5, 13(s0)
                  srai         s5, a2, 36
                  c.li         t1, 1
                  mulhsu       t6, t1, s5
                  lb           sp, 28(s0)
                  slti         t1, t1, -1192
                  c.lui        a2, 14
                  sh           s5, -22(s0)
                  auipc        a2, 152685
                  lbu          a2, 47(s0)
                  lbu          a2, -49(s0)
                  lbu          a2, -42(s0)
                  lh           gp, 54(s0)
                  add          t1, a2, t1
                  sb           a2, 9(s0)
                  sb           s5, -29(s0)
                  lb           s5, -37(s0)
                  lbu          gp, 27(s0)
                  add          sp, t1, a2
                  lhu          gp, 2(s0)
                  sll          t6, gp, gp
                  c.andi       a2, -1
                  lhu          t1, 62(s0)
                  lw           gp, 48(s0)
                  lhu          t6, -32(s0)
                  slli         gp, t1, 58
                  addiw        t1, gp, -1040
                  lh           t6, -42(s0)
                  lh           gp, -2(s0)
                  sub          sp, t6, t1
                  sb           t1, 14(s0)
                  lbu          sp, 22(s0)
                  c.andi       a2, 30
                  lb           t6, 17(s0)
                  lb           a2, 45(s0)
                  slliw        sp, t1, 30
                  lbu          sp, 32(s0)
                  or           t1, sp, gp
                  sb           gp, -41(s0)
                  c.subw       a2, a2
                  sh           s5, -54(s0)
                  sll          sp, t6, t1
                  and          gp, sp, s5
                  lbu          s5, -30(s0)
                  sb           a2, -3(s0)
                  lh           s5, -10(s0)
                  lb           a2, -27(s0)
                  csrrwi       gp, 0x340, 1
                  sb           s5, 50(s0) #end riscv_hazard_instr_stream_0
                  la           a7, region_1+786 #start load_store_instr_stream_1
                  la           s4, region_1+1541 #start load_store_instr_stream_0
                  sb           a7, 6(s4)
                  sb           t4, 8(a7)
                  sb           t3, -7(a7)
                  lh           gp, -16(a7)
                  lbu          sp, -7(s4)
                  lb           s0, 0(s4)
                  sb           t1, 15(a7)
                  sb           s2, 14(s4)
                  lbu          ra, -8(s4)
                  lb           t0, -1(a7) #end load_store_instr_stream_1
                  lb           s0, -6(s4)
                  sw           t4, -5(s4)
                  lb           zero, 3(s4) #end load_store_instr_stream_0
                  la           sp, region_1+861 #start riscv_load_store_rand_instr_stream_12
                  fence.i
                  xori         s7, ra, 1837
                  andi         t1, s11, -1272
                  lbu          s7, -62(sp)
                  lw           t5, 59(sp)
                  csrrc        a0, 0x340, t2
                  lb           s3, -28(sp)
                  lhu          t3, -61(sp)
                  csrrc        a5, 0x340, s0
                  csrrs        s5, 0x340, sp
                  c.add        gp, s8
                  lb           s9, 10(sp)
                  csrrc        a7, 0x340, ra
                  fence
                  mulw         ra, a7, tp
                  lbu          s3, -24(sp)
                  div          zero, s6, a4
                  lb           a5, 19(sp)
                  lb           t3, -2(sp)
                  c.srli       s0, 14
                  srli         s2, t4, 55
                  sb           s6, 57(sp)
                  lbu          s7, 20(sp)
                  lhu          a2, 13(sp)
                  csrrsi       t3, 0x340, 0
                  auipc        s2, 165286
                  c.sub        a4, a1
                  lbu          a2, -51(sp)
                  c.addw       a4, s0
                  c.lui        t2, 8
                  lb           s5, 29(sp)
                  addiw        a6, tp, 1487
                  srlw         s0, a6, t1
                  lbu          zero, -34(sp)
                  sraw         t5, s6, a2
                  sb           a2, -8(sp)
                  csrrw        t0, 0x340, s5
                  lb           t6, 22(sp) #end riscv_load_store_rand_instr_stream_12
                  la           t1, region_1+153 #start load_store_instr_stream_1
                  lbu          a3, 0(t1)
                  la           t2, region_0+239 #start load_store_instr_stream_0
                  lbu          a2, 13(t1)
                  lbu          s5, -118(t2)
                  lh           s10, -13(t1)
                  sb           t1, -3(t1)
                  lbu          a3, -238(t2)
                  lb           a0, 2(t1)
                  lb           s9, -14(t1)
                  sb           s1, -198(t2)
                  lh           a5, 5(t1)
                  lb           tp, 84(t2)
                  lw           a3, -1(t1)
                  lbu          t0, 11(t1) #end load_store_instr_stream_1
                  lb           a1, 197(t2) #end load_store_instr_stream_0
sub_2_18:         jal          s5, 0f
0:                jal          ra, 22f
1:                jal          sp, 9f
2:                c.j          10f
3:                c.j          20f
4:                jal          ra, 13f
5:                c.j          6f
6:                jal          t1, 3b
7:                jal          s8, 1b
8:                jal          s0, 11f
9:                jal          ra, 2b
10:               c.j          14f
11:               jal          ra, 4b
12:               jal          t2, 5b
13:               jal          ra, 7b
14:               c.j          23f
15:               jal          t0, 17f
16:               jal          t1, 12b
17:               jal          ra, 18f
18:               jal          t2, 8b
19:               c.j          24f
20:               c.j          21f
21:               jal          t1, 15b
22:               jal          ra, 16b
23:               jal          gp, 19b
24:               subw         t3, s0, t5
                  la           s3, region_1+1218 #start load_store_instr_stream_0
                  la           s2, region_0+1094 #start load_store_instr_stream_1
                  lb           gp, -4(s3)
                  lb           a0, -9(s3)
                  sb           t6, -85(s2)
                  sb           a1, -2(s3)
                  lhu          sp, 20(s2)
                  lhu          s8, -8(s3)
                  sh           t3, -32(s2)
                  lhu          ra, -4(s3)
                  lb           t1, 144(s2)
                  lb           s4, -41(s2)
                  lb           a5, 3(s3)
                  lb           s10, -45(s2) #end load_store_instr_stream_1
                  lbu          s11, -1(s3)
                  sb           t0, -3(s3) #end load_store_instr_stream_0
                  la           s11, region_1+341 #start load_store_instr_stream_0
                  la           t2, region_0+854 #start load_store_instr_stream_1
                  sb           sp, 104(s11)
                  lbu          a4, -87(s11)
                  sb           ra, -20(s11)
                  lhu          s0, 438(t2)
                  sh           s2, -175(s11)
                  lb           s10, -220(s11)
                  lbu          s4, 581(t2)
                  lbu          s7, -8(s11)
                  sb           a5, 68(s11)
                  sb           ra, 951(t2)
                  lbu          ra, 120(s11)
                  lhu          s9, -332(t2)
                  sw           sp, 162(t2) #end load_store_instr_stream_1
                  lb           a6, 208(s11) #end load_store_instr_stream_0
                  la           s8, region_1+1219 #start load_store_instr_stream_1
                  sh           a6, -7(s8)
                  la           a7, region_1+1188 #start load_store_instr_stream_2
                  la           t0, region_1+161 #start load_store_instr_stream_0
                  sb           s10, -13(a7)
                  lb           s3, 7(a7)
                  lw           a6, -55(s8)
                  lh           a2, 14(a7)
                  sh           t2, 17(t0)
                  lbu          zero, -34(s8)
                  lbu          s9, 9(a7)
                  sb           s11, 1(t0)
                  lb           t3, 28(s8)
                  lbu          a4, 58(t0)
                  lh           s9, 11(s8)
                  sb           a0, 6(a7)
                  lhu          a2, 61(s8)
                  sh           s6, 14(a7)
                  lb           ra, 24(t0)
                  lh           s7, 55(s8)
                  sw           t3, -16(a7) #end load_store_instr_stream_2
                  lhu          t5, -53(s8)
                  lb           s10, -62(t0)
                  sh           s6, -21(s8) #end load_store_instr_stream_1
                  lhu          a4, -11(t0) #end load_store_instr_stream_0
                  addi         a2, zero, 7 #init loop 1 counter
                  remw         s5, ra, gp
                  addi         zero, zero, 0 #init loop 1 limit
                  add          s7, a7, s9
sub_2_80_1_t:     lui          s5, 273888
                  divu         t3, zero, t1
                  addi         a2, a2, -7 #update loop 1 counter
                  andi         s11, s1, -1919
                  addi         s3, zero, -4 #init loop 0 counter
                  addi         s9, zero, -14 #init loop 0 limit
                  sll          s4, ra, s6
                  addi         s8, s7, -254
sub_2_80_0_t:     c.lui        s7, 23
                  addi         s3, s3, -10 #update loop 0 counter
                  beq          s3, s9, sub_2_80_0_t #branch for loop 0
                  c.bnez       a2, sub_2_80_1_t #branch for loop 1
                  mulw         s2, s1, a3
                  la           s4, region_0+1473 #start load_store_instr_stream_0
                  la           s2, region_1+53 #start load_store_instr_stream_1
                  sb           sp, 58(s2)
                  lb           t0, 64(s4)
                  lw           s11, 43(s2)
                  sb           s0, -18(s2)
                  lbu          s9, -60(s4)
                  lbu          t0, -16(s4)
                  lb           s10, 21(s4)
                  sh           a1, -19(s2)
                  sw           s1, 43(s4)
                  lhu          a2, 59(s4)
                  lb           t1, -40(s2)
                  lbu          a0, 25(s4)
                  lb           s11, -41(s2) #end load_store_instr_stream_1
                  lhu          zero, 29(s4) #end load_store_instr_stream_0
                  la           t2, region_0+49 #start riscv_hazard_instr_stream_10
                  and          t3, t3, s2
                  lh           gp, 3(t2)
                  sd           a1, 15(t2)
                  lbu          t3, -11(t2)
                  sb           gp, -2(t2)
                  xori         s2, a1, 38
                  lb           a1, -16(t2)
                  sltiu        t3, s2, -478
                  c.andi       a1, -1
                  lbu          t3, 9(t2)
                  addw         t6, a1, t3
                  srli         gp, t6, 54
                  c.mv         gp, t3
                  lbu          a1, -16(t2)
                  csrrw        s5, 0x340, a1
                  mulhsu       t6, s5, a1
                  sb           gp, -7(t2)
                  lbu          gp, 16(t2)
                  lb           s2, 13(t2)
                  mul          t6, t6, s5
                  divw         t6, s5, s5
                  mulw         t3, s5, t6
                  fence.i
                  lbu          t6, -1(t2)
                  c.nop
                  mulhu        s2, gp, gp
                  lbu          s2, 6(t2)
                  xor          gp, t6, a1
                  lw           s5, -1(t2)
                  csrrs        s5, 0x340, t3
                  csrrwi       t6, 0x340, 1
                  sllw         a1, s5, a1
                  slt          s2, t3, t6
                  sh           s5, 5(t2)
                  mulhu        t6, s5, s5
                  sb           a1, -4(t2)
                  lb           gp, -14(t2)
                  csrrs        t6, 0x340, t3
                  addiw        s2, t3, -860
                  csrrw        s2, 0x340, s2
                  lbu          s5, -12(t2)
                  srai         a1, t6, 45
                  lbu          s2, 6(t2) #end riscv_hazard_instr_stream_10
sub_2_27:         jal          s5, 12f
0:                jal          s10, 4f
1:                c.j          0b
2:                jal          ra, 11f
3:                c.j          21f
4:                jal          sp, 18f
5:                c.j          20f
6:                jal          ra, 9f
7:                c.j          13f
8:                c.j          22f
9:                jal          t5, 7b
10:               jal          s8, 8b
11:               c.j          14f
12:               c.j          23f
13:               jal          s11, 17f
14:               jal          ra, 10b
15:               jal          gp, 25f
16:               jal          ra, 5b
17:               jal          t1, 19f
18:               jal          sp, 24f
19:               jal          s10, 3b
20:               c.j          2b
21:               c.j          16b
22:               jal          sp, 15b
23:               jal          a0, 1b
24:               jal          tp, 6b
25:               sraiw        a1, s4, 31
                  la           a7, region_1+1044 #start load_store_instr_stream_1
                  la           t3, region_0+985 #start load_store_instr_stream_0
                  lb           t5, -13(t3)
                  lh           a5, 286(a7)
                  sb           s8, -14(t3)
                  lb           s7, 13(t3)
                  ld           s9, 452(a7)
                  sb           sp, -210(a7)
                  lwu          a2, 15(t3)
                  sb           s9, 686(a7)
                  sh           a0, -9(t3)
                  sb           zero, 8(t3)
                  sb           a3, -3(t3)
                  sb           s8, -643(a7) #end load_store_instr_stream_1
                  lb           gp, 8(t3)
                  lbu          a6, 4(t3) #end load_store_instr_stream_0
                  la           sp, region_1+166 #start riscv_hazard_instr_stream_3
                  divu         t0, s4, s0
                  .4byte 0x00100073 # ebreak
                  lbu          s4, 13(sp)
                  lbu          tp, 3(sp)
                  srai         s0, s8, 55
                  lbu          s11, -51(sp)
                  lb           s0, -17(sp)
                  c.subw       s0, s0
                  sb           t0, -4(sp)
                  lhu          s4, -24(sp)
                  lbu          s4, -39(sp)
                  xori         tp, s8, 438
                  c.subw       s0, s0
                  lh           tp, -54(sp)
                  lb           s8, -2(sp)
                  remw         s8, s4, s0
                  sraw         s4, t0, s8
                  lw           s4, 62(sp)
                  lh           s4, 8(sp)
                  nop
                  lbu          tp, 32(sp)
                  lb           tp, -35(sp)
                  auipc        s11, 276775
                  lbu          t0, -35(sp)
                  sub          t0, s4, tp
                  lb           s0, -47(sp)
                  xori         t0, s8, 1830
                  lbu          s11, 43(sp)
                  lb           s11, -43(sp)
                  lhu          s8, 64(sp)
                  lh           s0, -18(sp) #end riscv_hazard_instr_stream_3
                  la           sp, region_0+1612 #start riscv_load_store_hazard_instr_stream_2
                  sb           a2, -165(sp)
                  sw           tp, -72(sp)
                  lhu          t1, -72(sp)
                  lh           t5, -192(sp)
                  lhu          t1, -156(sp)
                  lb           gp, -156(sp)
                  lbu          s0, -156(sp)
                  xori         t3, a6, -823
                  lhu          t1, -218(sp)
                  csrrwi       s3, 0x340, 21
                  lb           tp, 209(sp)
                  c.swsp       a0, 76(sp)
                  ori          s11, t6, 552
                  srlw         t3, a0, a1
                  ld           a2, 76(sp)
                  lhu          a7, -180(sp)
                  ld           s10, -180(sp)
                  lbu          t1, -180(sp)
                  sra          s2, t3, s4
                  sltu         a5, t0, gp
                  lw           ra, -180(sp)
                  lbu          a6, -47(sp)
                  sb           a5, -47(sp)
                  sb           s6, -91(sp)
                  lh           zero, -158(sp) #end riscv_load_store_hazard_instr_stream_2
                  addi         gp, zero, -1 #init loop 1 counter
                  c.and        a2, s1
                  c.subw       a5, a5
                  remu         a5, a5, t0
                  srliw        s7, s8, 16
                  c.nop
                  remw         s11, t3, t3
                  c.nop
                  c.li         a0, -1
                  slt          a2, s1, ra
                  addi         ra, zero, -13 #init loop 1 limit
                  mulhsu       a2, s5, s2
                  c.addi4spn   a0, sp, 992
sub_2_70_1_t:     c.mv         s9, a0
                  addi         gp, gp, -3 #update loop 1 counter
                  srlw         s4, a5, a4
                  c.srai       a2, 23
                  sltiu        a3, a4, 1656
                  addi         t5, zero, 3 #init loop 0 counter
                  srl          tp, s0, a3
                  addi         t3, zero, -7 #init loop 0 limit
                  sub          zero, a7, s6
sub_2_70_0_t:     slt          t2, s0, s8
                  divw         zero, s0, s1
                  addi         t5, t5, -10 #update loop 0 counter
                  beq          t5, t3, sub_2_70_0_t #branch for loop 0
                  slti         s4, t3, 785
                  sllw         s5, s10, s2
                  addi         s8, t0, 614
                  add          a6, ra, a3
                  sll          tp, s11, s9
                  c.andi       a4, -1
                  divu         s2, t0, s2
                  bge          gp, ra, sub_2_70_1_t #branch for loop 1
                  add          a6, a4, s6
sub_2_23:         jal          s5, 10f
0:                jal          s7, 11f
1:                c.j          21f
2:                c.j          4f
3:                jal          ra, 13f
4:                jal          ra, 25f
5:                c.j          9f
6:                c.j          18f
7:                c.j          5b
8:                jal          ra, 15f
9:                jal          t1, 17f
10:               c.j          1b
11:               jal          t1, 23f
12:               c.j          6b
13:               jal          ra, 28f
14:               jal          ra, 29f
15:               c.j          30f
16:               c.j          12b
17:               c.j          3b
18:               c.j          7b
19:               jal          s8, 22f
20:               jal          t1, 24f
21:               c.j          2b
22:               jal          ra, 26f
23:               jal          ra, 14b
24:               c.j          0b
25:               c.j          19b
26:               jal          t1, 27f
27:               jal          t0, 16b
28:               c.j          20b
29:               c.j          8b
30:               fence.i
sub_2_28:         jal          s5, 17f
0:                jal          ra, 5f
1:                jal          ra, 21f
2:                c.j          13f
3:                c.j          8f
4:                c.j          26f
5:                c.j          14f
6:                c.j          0b
7:                c.j          12f
8:                jal          t1, 18f
9:                jal          a6, 25f
10:               c.j          3b
11:               c.j          10b
12:               c.j          6b
13:               jal          a2, 27f
14:               c.j          11b
15:               c.j          4b
16:               c.j          23f
17:               c.j          9b
18:               jal          ra, 16b
19:               jal          ra, 2b
20:               jal          ra, 1b
21:               jal          ra, 7b
22:               jal          sp, 24f
23:               c.j          28f
24:               jal          s0, 19b
25:               jal          t6, 15b
26:               c.j          22b
27:               c.j          20b
28:               c.subw       s0, a5
                  la           s11, region_1+1248 #start riscv_load_store_hazard_instr_stream_6
                  lb           s4, 69(s11)
                  c.xor        a2, a1
                  sb           a7, 69(s11)
                  addw         a7, s4, a0
                  lbu          s3, 69(s11)
                  lbu          s8, -219(s11)
                  .4byte 0x00100073 # ebreak
                  lb           gp, -219(s11)
                  fence
                  sb           s4, -213(s11)
                  c.addw       a1, a4
                  sb           a0, -213(s11)
                  c.slli       a1, 1
                  lhu          s3, -220(s11)
                  lb           a5, -220(s11)
                  lb           t0, -220(s11)
                  lb           s9, -220(s11)
                  sb           s4, -78(s11)
                  sb           gp, -74(s11)
                  lh           s9, -74(s11)
                  lh           t1, -74(s11)
                  csrrc        ra, 0x340, t5
                  lbu          s2, -74(s11)
                  sh           s5, -74(s11)
                  sh           a3, -74(s11) #end riscv_load_store_hazard_instr_stream_6
                  addi         a1, zero, 7 #init loop 0 counter
                  csrrsi       a7, 0x340, 0
                  addi         a4, s2, -1744
                  addi         zero, zero, 0 #init loop 0 limit
                  csrrw        a5, 0x340, s5
sub_2_76_0_t:     mulw         a3, a3, gp
                  slli         a0, a3, 41
                  mulhsu       ra, a3, ra
                  c.li         t6, 5
                  c.ebreak;c.nop;
                  srl          t6, t1, s11
                  c.addi16sp   sp, 208
                  c.addi       a3, -1
                  mul          s5, ra, s7
                  c.addi16sp   sp, 480
                  c.subw       s0, a4
                  addi         a1, a1, -7 #update loop 0 counter
                  or           a6, t3, s2
                  sltu         t2, ra, a4
                  c.or         a0, a1
                  c.sub        a3, a1
                  csrrwi       t2, 0x340, 27
                  srlw         s7, a4, a4
                  remu         s11, t1, s2
                  lui          t3, 498995
                  andi         s0, s7, 1187
                  csrrw        s2, 0x340, t6
                  c.bnez       a1, sub_2_76_0_t #branch for loop 0
                  mulw         a4, s5, s1
sub_2_31:         jal          s5, 10f
0:                jal          ra, 3f
1:                c.j          5f
2:                jal          sp, 0b
3:                jal          a4, 8f
4:                c.j          12f
5:                jal          ra, 13f
6:                c.j          2b
7:                c.j          1b
8:                jal          t1, 11f
9:                c.j          4b
10:               jal          t1, 6b
11:               jal          t1, 9b
12:               jal          ra, 7b
13:               ori          ra, s9, -620
                  la           a1, region_0+848 #start riscv_load_store_rand_instr_stream_16
                  lb           s0, 7(a1)
                  lb           s10, -13(a1)
                  csrrwi       t6, 0x340, 29
                  c.lui        t1, 7
                  divw         s4, s7, s6
                  c.srli       a4, 2
                  slti         s8, a0, 485
                  lb           s2, -7(a1)
                  addw         t3, s8, t0
                  csrrsi       a6, 0x340, 18
                  sw           a5, -8(a1)
                  ori          t5, s0, 102
                  xori         gp, s10, 1133
                  sb           t0, -11(a1)
                  lb           t6, 14(a1)
                  sb           s2, -7(a1)
                  slliw        a7, a6, 10
                  slli         s5, s9, 0
                  srl          t3, a4, s2
                  lbu          sp, -1(a1)
                  mulh         s0, t6, gp
                  lh           s9, 14(a1)
                  subw         s8, t2, a0
                  lbu          a0, -1(a1)
                  auipc        a0, 500529
                  sb           s9, -10(a1)
                  lb           tp, 2(a1)
                  mul          s2, zero, t4
                  divw         a4, s11, zero
                  .4byte 0x00100073 # ebreak
                  lh           s4, -16(a1)
                  divu         a5, s0, s3
                  sw           t6, 4(a1)
                  sltiu        t5, s10, 604
                  srli         t0, t3, 13
                  mulw         a5, s6, s10
                  add          a7, s7, sp
                  lb           a2, -7(a1)
                  lbu          ra, -5(a1)
                  csrrs        s8, 0x340, s9
                  remu         t6, a5, s11
                  sb           zero, -11(a1)
                  lb           t2, -3(a1)
                  lb           a2, -4(a1)
                  c.sub        a4, a3
                  mulh         t0, a2, zero
                  sraiw        gp, s3, 1
                  lbu          s7, -9(a1) #end riscv_load_store_rand_instr_stream_16
                  la           sp, region_1+583 #start riscv_hazard_instr_stream_8
                  lb           a4, -3(sp)
                  csrrci       zero, 0x340, 26
                  or           zero, t6, s8
                  mulw         s8, tp, a2
                  rem          a2, zero, t6
                  lhu          zero, 5(sp)
                  lbu          zero, -15(sp)
                  lbu          a2, -16(sp)
                  sllw         s8, t6, t6
                  sub          tp, t6, a2
                  lbu          a2, -2(sp)
                  sb           a2, 4(sp)
                  mulw         zero, tp, a2
                  sb           a4, -13(sp)
                  lbu          t6, -13(sp)
                  c.andi       a4, 20
                  divw         t6, s8, zero
                  lbu          tp, -12(sp)
                  lh           s8, -9(sp)
                  and          a2, s8, s8
                  lbu          t6, -4(sp)
                  c.addw       a2, a2
                  ori          a4, a4, 1968
                  sraiw        a2, a2, 24
                  c.slli       t6, 29
                  lbu          a2, 6(sp)
                  lb           tp, 2(sp)
                  c.addw       a2, a2
                  sra          a2, t6, a4
                  lh           tp, -13(sp)
                  c.addw       a4, a4
                  lhu          s8, -3(sp)
                  csrrwi       zero, 0x340, 27
                  c.addiw      t6, -1
                  lbu          a2, 14(sp)
                  lbu          zero, -2(sp)
                  sb           zero, -2(sp)
                  ori          tp, s8, 1333
                  andi         tp, a2, 943
                  lbu          tp, -7(sp)
                  c.slli       tp, 25
                  lhu          s8, 7(sp)
                  sw           tp, -7(sp)
                  lb           tp, 10(sp)
                  sltiu        a2, s8, 941
                  lhu          a4, -7(sp)
                  sb           t6, 16(sp)
                  c.lui        a2, 2
                  ld           a4, -15(sp) #end riscv_hazard_instr_stream_8
                  addi         t3, zero, -8 #init loop 0 counter
                  divuw        a5, a3, a0
                  nop
                  csrrc        t0, 0x340, t1
                  csrrsi       a6, 0x340, 29
                  ori          ra, s0, 770
                  c.nop
                  addi         s10, zero, -13 #init loop 0 limit
                  divw         gp, s3, s7
                  c.srai       a0, 27
                  csrrwi       a7, 0x340, 22
sub_2_69_0_t:     subw         s5, t2, s11
                  xor          s3, zero, s11
                  .4byte 0x00100073 # ebreak
                  andi         a6, a5, 834
                  xor          s4, t3, ra
                  divu         a3, s11, sp
                  addi         t3, t3, -5 #update loop 0 counter
                  sra          a6, s2, a1
                  mul          a4, t3, a6
                  nop
                  addi         t5, s7, 184
                  fence.i
                  lui          s9, 177368
                  addi         s2, tp, -1075
                  andi         t6, s8, -435
                  c.addiw      s7, -1
                  beq          t3, s10, sub_2_69_0_t #branch for loop 0
                  ori          a0, t5, 1743
                  la           a7, region_1+585 #start load_store_instr_stream_0
                  lhu          t5, 147(a7)
                  la           tp, region_0+633 #start load_store_instr_stream_1
                  lbu          s7, 214(a7)
                  lbu          s10, 533(a7)
                  sb           s10, 2(tp)
                  lw           s2, -49(tp)
                  sb           s5, 7(tp)
                  lb           t3, 370(a7)
                  lb           s5, 969(a7)
                  lhu          t1, 61(tp)
                  sb           t1, 120(a7)
                  sh           s9, -63(tp)
                  lb           s5, 36(tp) #end load_store_instr_stream_1
                  lb           s10, -4(a7) #end load_store_instr_stream_0
                  c.ebreak;c.nop;
                  addi         t5, s2, 1495
                  auipc        s11, 816524
                  srli         s4, a7, 63
                  remuw        t3, a4, t3
                  nop
                  xor          t3, s10, t3
                  lui          a2, 859848
                  mulhsu       s2, s2, t2
                  c.subw       a1, a3
                  srli         a6, s0, 9
                  slti         s11, t1, -1952
                  c.lui        tp, 25
                  sub          s7, t2, t4
                  or           ra, t2, t2
                  andi         sp, sp, -835
                  auipc        a1, 544259
                  fence.i
                  srai         s0, a6, 49
                  divuw        s0, s2, a0
                  nop
                  c.addi       tp, 5
                  fence.i
                  sraiw        a0, a7, 14
                  rem          s5, t6, s8
                  csrrw        ra, 0x340, s8
sub_2_20:         jal          s5, 2f
0:                c.j          11f
1:                jal          ra, 5f
2:                c.j          8f
3:                c.j          14f
4:                jal          ra, 6f
5:                c.j          3b
6:                jal          t1, 0b
7:                c.j          12f
8:                jal          t1, 13f
9:                c.j          4b
10:               c.j          1b
11:               jal          t1, 10b
12:               c.j          9b
13:               c.j          7b
14:               remw         zero, ra, s3
                  auipc        a7, 1031604
                  and          a6, s6, a1
                  c.addw       s0, a0
                  bltu         s5, s7, 31f
                  c.lui        a0, 25
31:               divu         a0, gp, s3
                  c.bnez       a0, 47f
                  c.or         s0, a3
                  divw         ra, s0, s3
                  srl          t2, t0, a7
                  rem          t6, s0, s0
                  srli         s11, gp, 8
                  sraw         t5, a1, zero
                  csrrw        s8, 0x340, a5
                  div          s11, s9, s3
                  c.xor        a4, s1
                  sll          a1, a6, a6
                  c.and        a2, s0
                  fence.i
                  srlw         s5, s9, s5
                  c.srai       a1, 19
47:               andi         a5, a2, 1292
                  srl          t1, s2, s0
                  sllw         s2, t2, a2
                  remw         sp, a0, tp
                  xor          a1, a4, t1
                  add          t2, a6, a5
                  c.beqz       a0, 55f
                  c.beqz       a5, 67f
55:               c.ebreak;c.nop;
                  c.bnez       a3, 70f
                  sraiw        s10, t6, 4
                  mul          a1, s3, a6
                  bltu         a6, a7, 77f
                  c.mv         s11, a5
                  mul          t5, gp, sp
                  bne          a4, a6, 68f
                  divu         a6, a6, a7
                  c.ebreak;c.nop;
                  slli         a3, a5, 50
                  c.addiw      gp, 18
67:               c.subw       a0, a5
68:               sll          s8, t4, s6
                  c.subw       a5, a5
70:               sll          t2, s11, s4
                  c.and        a1, a0
                  divuw        tp, sp, s1
                  sllw         a3, s7, a3
                  rem          a6, s0, s9
                  csrrsi       a1, 0x340, 0
                  c.andi       a2, -1
77:               sub          s9, s4, t5
                  slti         s4, a0, -1342
                  or           a7, s0, a0
                  divuw        a1, s6, t2
                  c.addiw      s4, -1
                  c.addw       a4, s1
                  andi         t3, zero, -1812
                  slli         s9, s5, 56
                  mulw         sp, gp, s4
                  c.nop
                  remu         s10, zero, a4
                  mulhsu       s11, a6, a4
                  andi         a1, a7, -1597
                  c.srai       a3, 24
                  bge          s5, s10, 104f
                  c.li         s10, -1
                  sub          s2, a1, a7
                  csrrs        t2, 0x340, t2
                  remu         s11, a7, t2
                  srli         s5, gp, 46
                  rem          s0, a0, a4
                  auipc        t6, 972627
                  bne          s2, a2, 106f
                  srl          a0, zero, a6
                  remu         s0, s10, gp
                  fence
                  c.ebreak;c.nop;
104:              c.andi       a2, 29
                  c.andi       a0, -1
106:              sltiu        a0, a2, -1052
                  sltiu        a2, s1, -1867
                  fence.i
                  c.or         a3, a5
                  csrrwi       sp, 0x340, 25
                  slt          a6, t2, t6
                  c.lui        s3, 30
                  mulhsu       sp, a7, s6
                  slt          s11, s7, t4
                  or           a0, s5, s8
                  mulw         t1, s2, s8
                  csrrci       s11, 0x340, 18
                  bne          t2, t3, 120f
                  c.subw       a5, s0
120:              slt          a3, s5, a4
                  divw         s8, t6, t1
                  blt          a4, tp, 125f
                  csrrwi       t1, 0x340, 19
                  srliw        t2, s4, 31
125:              blt          gp, tp, 140f
                  lui          a3, 156138
                  c.addi16sp   sp, -16
                  sltiu        t5, gp, -1612
                  sllw         zero, s0, zero
                  nop
                  slti         s8, s3, 600
                  c.add        s10, t2
                  divw         a6, a2, gp
                  srliw        s9, zero, 12
                  xori         a1, t1, -1673
                  c.addi       s5, 17
                  bge          a5, a1, 138f
138:              bge          a3, a0, 150f
                  beq          a2, t6, 147f
140:              c.beqz       a1, 150f
                  mulhu        s10, s10, a1
                  c.sub        s0, s1
                  sraiw        s9, t2, 31
                  addw         a4, t4, s3
                  sraiw        s3, s7, 20
                  fence
147:              xor          s10, t2, tp
                  sllw         t3, a6, a3
                  c.addiw      gp, -1
150:              c.addw       a2, a5
                  beq          s9, ra, 160f
                  c.sub        a5, s0
                  bne          t0, s8, 168f
                  c.mv         a3, t3
                  c.or         s0, s1
                  or           sp, gp, t4
                  and          a2, sp, t6
                  c.addi4spn   s0, sp, 752
                  c.slli       s11, 20
160:              slt          t0, s11, a0
                  rem          a1, s1, t6
                  c.addi4spn   a5, sp, 832
                  mul          a1, s4, a6
                  and          t3, zero, a4
                  srai         a0, s3, 55
                  addiw        t3, s10, 1849
                  addi         s3, zero, -5 #init loop 0 counter
                  addi         a2, zero, 19 #init loop 0 limit
                  sub          s2, gp, a3
sub_2_72_0_t:     c.and        s0, a5
                  lui          t3, 844110
                  addi         s3, s3, 2 #update loop 0 counter
                  blt          s3, a2, sub_2_72_0_t #branch for loop 0
                  sllw         s4, t3, s5
                  slliw        s2, s10, 14
168:              srli         tp, t3, 56
                  addiw        a3, t4, -1971
                  c.srli       a3, 27
                  remuw        sp, t0, s6
                  add          s4, a5, a2
                  sraiw        a4, a5, 24
                  mulw         zero, a3, zero
                  mulhsu       a0, a0, ra
                  blt          t2, s6, 191f
                  rem          t1, zero, t2
                  c.addi4spn   a2, sp, 336
                  mulhsu       s5, s5, s3
                  xori         ra, t4, -1827
                  c.li         s3, 24
                  srlw         a2, t2, s2
                  sra          s5, s9, gp
                  sltu         s11, s8, t2
                  csrrwi       s8, 0x340, 4
                  fence.i
                  divw         t2, s7, s0
                  divu         a5, s1, s6
                  rem          s3, a6, s1
                  c.addi4spn   a4, sp, 976
191:              lui          t5, 370918
                  bltu         t1, sp, 198f
                  sra          gp, t6, s3
                  c.ebreak;c.nop;
                  or           a6, a7, a1
                  srl          sp, sp, t6
                  c.srli       a5, 9
198:              nop
                  and          t2, t3, t3
                  lui          s7, 46143
                  c.addw       a5, a2
                  slt          a7, a1, s7
                  c.mv         tp, s6
                  fence
                  mulhu        t2, a7, sp
                  addiw        a1, s9, 250
                  div          a6, t2, zero
                  c.add        s5, s6
                  subw         a6, zero, a4
                  c.mv         s9, s6
                  c.sub        a4, s0
                  rem          s7, s4, s9
                  c.slli       s5, 30
                  c.addi       s11, -1
                  c.ebreak;c.nop;
                  remw         t3, t3, t1
                  srl          s7, a0, s10
                  auipc        t2, 344543
                  bne          a7, s6, 237f
                  csrrwi       a4, 0x340, 17
                  nop
                  sra          t2, a7, s9
                  bne          s8, t1, 225f
                  fence
225:              subw         a6, s6, t1
                  ori          s3, s8, 1217
                  xori         a4, gp, 1303
                  bge          sp, zero, 233f
                  andi         ra, s6, -2037
                  c.addiw      s4, 4
                  bge          s5, t3, 247f
                  divw         a6, s9, t4
233:              csrrci       s4, 0x340, 0
                  c.nop
                  auipc        t2, 127492
                  nop
237:              .4byte 0x00100073 # ebreak
                  divw         s7, s6, a3
                  bne          sp, t3, 259f
                  sub          zero, a6, a1
                  sraw         zero, gp, s7
                  slli         s0, s0, 27
                  c.lui        a4, 2
                  lui          zero, 999985
                  divw         s3, zero, t6
                  sub          s8, s6, t2
247:              fence
                  c.ebreak;c.nop;
                  mul          s10, t4, t1
                  srliw        s7, t6, 16
                  c.xor        a3, a4
                  bgeu         t0, a3, 256f
                  c.addw       a0, s0
                  mulw         a2, ra, s2
                  sraiw        a7, s9, 8
256:              rem          a1, t3, t3
                  c.li         s10, 3
                  subw         a3, s9, a0
259:              div          s0, s3, s4
                  sra          tp, s2, a7
                  csrrsi       sp, 0x340, 0
                  sll          gp, s8, s2
                  fence.i
                  bltu         s5, s9, 272f
                  c.addi4spn   s0, sp, 384
                  remw         s0, gp, s0
                  c.andi       a2, -1
                  mulh         s0, a4, t2
                  srli         a6, t0, 30
                  rem          a6, s11, s4
                  slli         s4, a0, 59
272:              c.add        a2, sp
                  div          gp, sp, a0
                  remw         s9, s5, s8
                  bge          t0, t1, 293f
                  c.mv         s7, s0
                  la           t2, region_1+1234 #start load_store_instr_stream_1
                  la           s3, region_1+1331 #start load_store_instr_stream_2
                  la           t5, region_1+89 #start load_store_instr_stream_3
                  lbu          s2, 216(t5)
                  sb           a2, 58(s3)
                  lhu          t0, -179(s3)
                  sb           a3, -66(t5)
                  lb           ra, -146(s3)
                  lbu          s0, -151(t2)
                  lw           a1, -19(s3)
                  la           s4, region_1+391 #start load_store_instr_stream_0
                  sb           s1, 187(s3)
                  lw           zero, 1381(s4)
                  lb           s11, 182(t5)
                  sw           s7, 202(t2)
                  sb           s9, 1492(s4)
                  lw           s0, 1(s3)
                  lbu          s2, 33(t2)
                  lhu          a1, 1407(s4)
                  lbu          s10, -107(s3)
                  lhu          sp, 779(s4)
                  sw           a6, 533(s4)
                  lbu          s11, 377(s4)
                  sb           ra, 220(t2)
                  sb           a3, -10(t5)
                  lb           s7, 440(s4)
                  lbu          a7, 136(t2)
                  lh           s9, -221(s3)
                  ld           s9, 213(s3) #end load_store_instr_stream_2
                  lh           gp, -140(t2) #end load_store_instr_stream_1
                  lb           a7, -75(t5) #end load_store_instr_stream_3
                  lb           s8, -112(s4) #end load_store_instr_stream_0
                  c.addw       a3, a1
                  ori          s2, s1, 1538
                  xori         s3, a4, 780
                  c.bnez       a5, 284f
                  bge          a7, t3, 287f
                  remu         a0, s1, s10
                  c.nop
284:              divuw        a7, t2, s6
                  rem          a0, s11, a3
                  la           t1, region_1+478 #start riscv_load_store_hazard_instr_stream_11
                  sb           s1, -39(t1)
                  lhu          s10, -70(t1)
                  sra          s11, s5, s0
                  lhu          a3, -70(t1)
                  lwu          a1, -70(t1)
                  lwu          sp, -70(t1)
                  .4byte 0x00100073 # ebreak
                  lwu          a3, -70(t1)
                  ld           s11, -70(t1)
                  sh           ra, -70(t1)
                  sb           sp, -70(t1)
                  sb           t5, 111(t1)
                  lbu          a4, 111(t1)
                  lb           s7, 145(t1)
                  lb           s3, 145(t1)
                  lbu          t2, 145(t1)
                  sb           s1, 145(t1)
                  sb           s5, 145(t1)
                  sb           s2, 145(t1)
                  lb           a7, 145(t1)
                  lbu          a4, 145(t1)
                  lbu          a4, 145(t1) #end riscv_load_store_hazard_instr_stream_11
                  addiw        s8, ra, 1031
287:              c.srli       a1, 22
                  auipc        s8, 627197
                  mulhsu       ra, t2, t5
                  mulh         s3, a6, t3
                  sltiu        s10, gp, 298
                  remw         s8, sp, sp
293:              .4byte 0x00100073 # ebreak
                  c.mv         a4, t3
                  slliw        a5, s10, 6
                  c.addw       a2, a5
                  srai         a0, sp, 35
                  c.andi       a1, -1
                  csrrw        a4, 0x340, a7
                  slliw        t6, a5, 4
                  addiw        t1, t1, -1740
                  csrrci       t6, 0x340, 0
                  csrrci       s0, 0x340, 0
                  mulhsu       a0, sp, t2
                  c.srli       a1, 10
                  rem          a2, a2, s10
                  c.and        a3, a0
                  srlw         ra, s8, s2
                  mulhsu       tp, a6, t5
                  c.sub        a1, a1
                  .4byte 0x00100073 # ebreak
                  sltu         t0, s2, s11
                  .4byte 0x00100073 # ebreak
                  sltiu        s0, a3, 1714
                  csrrsi       s4, 0x340, 14
                  addw         s3, t4, tp
                  mulh         t1, a1, s8
                  mulh         s10, s10, t4
                  c.add        a1, sp
                  beq          s2, s2, 329f
                  xor          a6, t6, t5
                  or           t0, a6, t6
                  c.sub        a0, a3
                  divuw        a2, gp, s9
                  mul          t0, a1, s2
                  mulh         a5, s11, s1
                  fence
                  slli         s3, a4, 23
329:              ori          zero, s3, -94
                  c.and        a2, a0
                  srli         s7, s3, 8
                  c.sub        s0, a1
                  slt          t1, a5, s0
                  divw         a6, t2, s4
                  bge          s2, t6, 347f
                  c.or         s0, a0
                  csrrci       a1, 0x340, 26
                  sll          a6, a2, s10
                  xor          ra, a0, a7
                  c.xor        a5, a4
                  srlw         a1, gp, t0
                  srli         s9, s3, 40
                  sraw         t6, a4, s0
                  mulw         tp, s1, a3
                  c.srai       s0, 30
                  srliw        ra, s2, 6
347:              add          t1, s0, a0
                  bne          t5, a7, 368f
                  fence
                  srai         zero, s6, 45
                  divw         t3, t3, t1
                  c.subw       a3, a2
                  subw         a1, s6, s11
                  sllw         ra, s5, a5
                  divuw        s7, s2, a1
                  lui          t6, 619842
                  c.srli       a5, 29
                  c.li         a0, -1
                  andi         gp, s5, -1763
                  c.addiw      a1, -1
                  mulhu        s9, s11, a6
                  or           gp, t3, zero
                  sltiu        s8, t6, -301
                  c.addw       a5, a3
                  fence.i
                  csrrci       s7, 0x340, 0
                  mulhsu       t2, gp, zero
368:              c.srli       a1, 3
                  divuw        s11, s6, s8
                  c.sub        a0, a5
                  rem          s3, s4, s0
                  c.andi       a3, 17
                  add          a2, s3, t2
                  addiw        t2, a6, -1747
                  c.ebreak;c.nop;
                  c.addiw      a3, 6
                  sraw         a3, t5, a6
                  divu         s2, s3, t0
                  mul          t2, t6, a3
                  c.addi4spn   a0, sp, 912
                  xori         sp, s1, -1725
                  csrrci       a3, 0x340, 22
                  c.add        s2, t5
                  blt          t4, t2, 400f
                  addiw        a3, s11, 460
                  addi         t1, a3, 1671
                  c.lui        t6, 20
                  mul          tp, s11, s8
                  c.li         a2, 4
                  c.lui        s4, 20
                  sub          s11, sp, a5
                  bge          a2, a3, 396f
                  subw         t2, t4, t1
                  srliw        a7, a4, 24
                  c.xor        a2, a4
396:              remuw        a6, a5, t4
                  remu         s11, a6, t5
                  csrrw        s8, 0x340, a1
                  c.li         s3, 20
400:              c.andi       a5, 28
                  sllw         s5, a4, s0
                  c.srai       a5, 20
                  c.and        a3, a5
                  mulh         s9, a4, t4
                  lui          a2, 699064
                  srliw        gp, s3, 31
                  or           zero, a4, t4
                  c.addi16sp   sp, -16
                  c.nop
                  addiw        zero, sp, 1824
                  mul          a5, t6, s7
                  srl          a3, t2, sp
                  bge          a2, gp, 428f
                  c.or         a2, a1
                  c.slli       s10, 1
                  addiw        s3, a2, 1940
                  div          s2, a5, s3
                  csrrc        t1, 0x340, sp
                  or           s8, gp, a6
                  sub          a1, t4, a6
                  sltiu        a6, sp, 279
                  sltiu        s3, a4, -1368
                  c.xor        s0, a5
                  andi         a1, zero, 10
                  ori          a4, s6, 613
                  subw         a4, tp, a5
                  srliw        ra, a1, 22
428:              fence
                  bge          t1, t1, 431f
                  subw         ra, a6, ra
431:              bgeu         t1, t0, 446f
                  bne          a2, t6, 445f
                  c.addi       gp, -1
                  slti         a4, s2, -623
                  rem          sp, s1, a2
                  sllw         s7, s5, zero
                  bgeu         s2, s3, 443f
                  c.beqz       a0, 456f
                  or           gp, t2, sp
                  sraw         a0, s6, a2
                  ori          s10, s7, 1389
                  csrrs        gp, 0x340, tp
443:              xor          t1, s3, a0
                  c.addw       a0, a4
445:              c.or         a3, a0
446:              remuw        a2, sp, a4
                  mulhu        s7, s7, gp
                  mulh         a7, s7, t6
                  slt          t1, s3, s1
                  c.subw       a5, a5
                  csrrsi       s9, 0x340, 22
                  c.and        a2, s1
                  bge          a7, ra, 467f
                  csrrs        t5, 0x340, s11
                  bgeu         s8, t4, 473f
456:              c.addw       a3, s1
                  c.andi       a5, 29
                  sraiw        s0, s10, 3
                  slliw        s4, s11, 16
                  divuw        s0, sp, gp
                  c.or         s0, a1
                  bgeu         s7, gp, 468f
                  or           t3, s6, t0
                  c.srai       a1, 14
                  c.slli       s2, 19
                  bltu         t3, s8, 476f
467:              srlw         t5, t6, s10
468:              c.add        t5, a5
                  mul          s9, a6, sp
                  c.add        t6, tp
                  sraw         s11, a7, a3
                  ori          a6, zero, 2022
473:              add          s8, a3, t4
                  xor          a7, t0, gp
                  c.srai       a0, 20
476:              c.li         gp, 11
                  remw         s9, a3, s10
                  c.andi       a3, 19
                  sll          a5, s5, t2
                  auipc        s11, 829164
                  mulhsu       s5, s5, s1
                  nop
                  csrrci       s4, 0x340, 0
                  c.addi4spn   a2, sp, 560
                  c.add        s9, s6
                  csrrci       t6, 0x340, 0
                  subw         a6, a7, s7
                  slti         s2, a6, 1892
                  sraw         t2, s8, a6
                  c.sub        s0, a4
                  c.subw       a0, s1
                  divuw        a1, s6, t4
                  srai         s5, s10, 8
                  csrrs        zero, 0x340, s8
                  c.lui        a3, 3
                  or           a0, s1, s2
                  c.slli       t1, 20
                  srliw        a7, a4, 5
                  srlw         s9, s1, a5
                  add          s8, s1, t2
                  divuw        a3, a1, a1
                  slli         t6, s3, 14
                  slliw        a1, s5, 10
                  csrrw        t5, 0x340, t1
                  fence
                  mulh         a4, a1, t5
                  csrrw        s3, 0x340, a5
                  slt          gp, a2, s6
                  remuw        ra, ra, a3
                  c.addw       a2, a3
                  subw         t1, a6, ra
                  sllw         tp, t4, t1
                  .4byte 0x00100073 # ebreak
                  c.nop
                  c.addi       a1, 2
                  addi         t0, gp, 1353
                  c.addi4spn   a1, sp, 320
                  mulw         tp, t1, a4
                  blt          s3, s7, 537f
                  addi         s8, t0, 211
                  c.nop
                  csrrwi       gp, 0x340, 11
                  andi         t6, a1, -1862
                  ori          t0, a6, 1451
                  slli         a5, sp, 34
                  srl          a6, t0, t6
                  rem          a6, s7, s4
                  beq          a3, s7, 543f
                  csrrci       a7, 0x340, 0
                  slliw        sp, s4, 7
                  sll          tp, s7, t2
                  csrrwi       s2, 0x340, 3
                  sub          t2, a0, t2
                  c.nop
                  remuw        s4, s8, s5
                  addw         tp, t4, tp
537:              srli         a3, t1, 38
                  sraiw        s5, a5, 23
                  srai         a3, t3, 28
                  xor          s10, s2, a1
                  srai         s4, s2, 31
                  sltiu        t2, a5, 1734
543:              c.subw       s0, a4
                  srai         t0, t0, 2
                  remu         a0, s5, t4
                  c.subw       a0, a5
                  csrrw        a1, 0x340, gp
                  remuw        t5, s5, s11
                  c.bnez       s0, 555f
                  srl          sp, s6, s11
                  auipc        s8, 458221
                  c.li         a7, 0
                  csrrci       s9, 0x340, 0
                  sraw         t5, a3, t5
555:              csrrs        t0, 0x340, s11
                  csrrwi       s2, 0x340, 7
                  c.srli       a1, 13
                  div          s2, a3, s9
                  addi         sp, s0, -871
                  srliw        t6, zero, 12
                  c.addiw      s0, -1
                  c.srli       a4, 13
                  divw         t1, s9, a5
                  divw         s9, s3, s9
                  sub          s7, s9, zero
                  sraiw        t6, s11, 11
                  sltu         gp, gp, s8
                  mul          s2, t3, a4
                  andi         s8, s7, -225
                  fence
                  c.addi4spn   a5, sp, 896
                  c.slli       s5, 21
                  .4byte 0x00100073 # ebreak
                  csrrci       a3, 0x340, 0
                  mulw         t1, s4, t3
                  c.nop
                  addiw        s7, t5, -996
                  csrrc        sp, 0x340, a0
                  divuw        a1, a2, s10
                  xor          a7, a7, s5
                  beq          t6, sp, 583f
                  sll          ra, t6, s11
583:              divuw        a0, ra, s4
                  c.addiw      s2, 18
                  divuw        a3, s4, s4
                  csrrci       a5, 0x340, 15
                  c.lui        a4, 22
                  c.addi4spn   a0, sp, 384
                  divw         t6, t2, t2
                  la           a5, region_0+787 #start riscv_load_store_hazard_instr_stream_16
                  sb           t5, 2(a5)
                  lbu          a4, 2(a5)
                  lb           s2, 842(a5)
                  sb           s11, 842(a5)
                  lbu          t2, 842(a5)
                  lb           s0, 842(a5)
                  lbu          t6, 842(a5)
                  lb           a7, 842(a5)
                  lb           s11, 842(a5)
                  sb           t2, 842(a5)
                  sb           s9, 874(a5)
                  lbu          s10, 918(a5)
                  lbu          a6, 918(a5)
                  lb           a1, 918(a5)
                  sb           s9, 918(a5)
                  c.lui        s5, 1
                  lb           sp, 918(a5)
                  sra          gp, t1, t3
                  lb           zero, 918(a5)
                  lbu          s8, 918(a5)
                  lbu          a3, 918(a5)
                  sb           sp, 918(a5) #end riscv_load_store_hazard_instr_stream_16
                  mulh         t2, s7, a2
                  csrrw        s9, 0x340, a2
                  c.srai       a0, 20
                  c.srai       a1, 6
                  c.addw       a1, a4
                  c.srai       a3, 14
                  sub          tp, s2, s0
                  srli         s0, t1, 37
                  divuw        a4, ra, t5
                  mulhu        s4, a0, t4
                  bge          ra, a2, 615f
                  sllw         zero, a3, gp
                  c.andi       a5, -1
                  sllw         s9, s1, t5
                  c.or         a4, a3
                  or           gp, s9, s4
                  c.mv         s5, a5
                  sll          tp, s2, s1
                  csrrsi       t2, 0x340, 0
                  addi         a7, t6, 281
                  ori          s10, s8, -1116
                  c.xor        s0, s1
                  xori         s4, t2, -1751
                  divw         t0, s5, sp
                  mulhu        s9, a3, a0
615:              c.addiw      sp, 20
                  sraiw        t5, s3, 2
                  remu         t2, a0, t3
                  c.li         t1, 20
                  c.add        t2, s8
                  slt          tp, t0, t1
                  addi         a4, a3, 783
                  csrrwi       s9, 0x340, 7
                  addiw        t3, s6, 1213
                  divw         a7, s9, s1
                  remu         a1, s3, s4
                  c.add        s2, ra
                  srai         s7, a0, 44
                  div          a0, s8, ra
                  c.slli       a4, 22
                  sraiw        t2, s9, 17
                  c.srli       a3, 1
                  nop
                  slti         s10, s9, 383
                  and          t0, s8, t6
                  bne          a1, gp, 640f
                  c.addw       a0, a2
                  subw         s10, s10, s2
                  bltu         t1, a6, 639f
639:              sltiu        s9, a6, 1642
640:              c.mv         a0, s8
                  mulhu        s8, s8, a0
                  divuw        s7, ra, a7
                  c.addi16sp   sp, -16
                  c.sub        a4, s1
                  csrrc        a3, 0x340, s5
                  c.nop
                  c.and        a5, a3
                  csrrs        s10, 0x340, tp
                  c.mv         a5, ra
                  divw         a5, s1, s3
                  andi         s2, s4, 1099
                  srli         sp, s1, 30
                  c.addw       a2, s1
                  fence
                  sltu         sp, zero, t3
                  nop
                  srli         a6, s3, 25
                  c.addw       s0, a4
                  la           a2, region_0+1450 #start load_store_instr_stream_0
                  la           t3, region_1+1885 #start load_store_instr_stream_1
                  sh           s3, -193(t3)
                  lbu          t2, 63(a2)
                  lbu          sp, 38(t3)
                  sh           sp, 26(a2)
                  lh           a5, -13(t3)
                  lbu          s10, -153(t3)
                  lb           tp, -154(t3)
                  sb           s0, -87(t3)
                  lhu          a5, 44(a2)
                  sh           s1, -223(t3)
                  sb           t4, 14(a2)
                  lh           t6, -253(t3)
                  sh           a0, 48(a2)
                  lb           s5, 68(t3)
                  sh           a7, 8(a2)
                  lbu          s2, 50(t3) #end load_store_instr_stream_1
                  sb           t4, -53(a2) #end load_store_instr_stream_0
                  remuw        t0, a5, s8
                  srliw        a1, a6, 6
                  mulw         s9, a5, s3
                  slliw        s5, s6, 11
                  c.ebreak;c.nop;
                  divu         s5, t5, s6
                  blt          a1, a4, 669f
                  bgeu         s11, s2, 679f
                  auipc        s9, 461803
                  csrrsi       t2, 0x340, 0
669:              addw         t2, t6, tp
                  or           s0, a1, s8
                  remu         s4, s4, s6
                  c.li         s2, -1
                  c.slli       s9, 4
                  c.bnez       a0, 676f
                  addw         a6, s6, gp
676:              csrrsi       gp, 0x340, 5
                  slli         t1, a5, 2
                  xori         a6, zero, 334
679:              c.ebreak;c.nop;
                  mulhu        t1, s9, s5
                  csrrw        s3, 0x340, s11
                  c.xor        a5, a5
                  mulw         tp, t3, a4
                  c.add        a6, t3
                  bge          s1, a4, 692f
                  add          s4, a3, s3
                  c.srli       s0, 4
                  mulw         a5, s11, t4
                  c.addiw      t1, -1
                  srli         t0, a5, 11
                  mul          s10, a2, t4
692:              mulh         ra, ra, a0
                  xor          s3, t0, t5
                  mul          t3, a2, t2
                  sltiu        sp, a6, -1638
                  divu         s10, zero, t6
                  c.slli       a1, 10
                  divuw        a1, zero, t2
                  c.srai       a5, 16
                  c.lui        s5, 6
                  sll          a4, s3, s6
                  remw         tp, s6, s10
                  mulhu        s9, t0, a1
                  fence.i
                  addw         a1, s2, t5
                  div          a3, t5, a0
                  divw         a0, s8, a4
                  c.addw       a2, a5
                  divw         a1, t1, s3
                  mulhu        s7, s0, s1
                  c.mv         a3, t0
                  rem          t1, s6, a7
                  srli         a7, s2, 41
                  blt          a0, s2, 722f
                  csrrci       s3, 0x340, 0
                  csrrsi       t5, 0x340, 14
                  addi         s3, s6, 763
                  c.bnez       a2, 721f
                  c.beqz       a5, 727f
                  divu         s10, s11, t5
721:              mulh         s0, s1, gp
722:              divu         ra, s10, gp
                  sraiw        a3, s7, 30
                  rem          t5, s10, a1
                  c.nop
                  bltu         zero, s8, 728f
727:              c.srli       a5, 13
728:              c.addi16sp   sp, 384
                  sra          s3, s1, a4
                  sltiu        s9, t4, -414
                  slli         a1, t2, 0
                  remw         a5, s10, t1
                  slt          zero, s11, s0
                  c.addi       t1, -1
                  mulh         sp, a2, ra
                  divu         a3, sp, sp
                  c.srai       a2, 17
                  addiw        s11, s4, -882
                  srli         sp, t0, 45
                  c.addi4spn   a3, sp, 592
                  c.bnez       s0, 759f
                  sub          t0, s6, t1
                  csrrs        a7, 0x340, a0
                  sra          a4, a3, s7
                  c.li         s0, -1
                  bne          s11, s0, 760f
                  c.addi4spn   a5, sp, 64
                  sub          a6, sp, s11
                  c.lui        t1, 6
                  andi         a4, s9, 812
                  c.srli       a3, 11
                  c.li         s2, -1
                  c.addi4spn   a0, sp, 336
                  c.subw       a1, a2
                  add          s11, s1, t5
                  blt          s9, a2, 774f
                  remuw        s9, t5, s2
                  c.li         s10, 27
759:              remu         tp, a4, zero
760:              c.bnez       a5, 773f
                  c.addi       s0, 19
                  subw         zero, gp, tp
                  mulhu        a4, tp, a3
                  sraiw        a3, s9, 20
                  c.bnez       a2, 780f
                  c.lui        s0, 20
                  c.lui        tp, 13
                  andi         s8, a3, 623
                  addiw        a0, s1, -1247
                  c.srai       a2, 9
                  fence.i
                  bgeu         t5, ra, 781f
773:              c.addi16sp   sp, -16
774:              srl          a1, zero, a2
                  subw         tp, t2, a3
                  rem          s0, s0, t2
                  csrrw        t5, 0x340, t2
                  mulhu        s4, a3, sp
                  csrrc        a3, 0x340, a7
780:              sra          s0, a5, a1
781:              c.beqz       a3, 793f
                  mulh         s11, t1, s9
                  mul          s9, ra, a3
                  csrrw        s8, 0x340, a2
                  mulh         t0, s11, s8
                  beq          s3, tp, 794f
                  and          t2, s2, s7
                  mul          t5, t1, s9
                  c.add        tp, a3
                  lui          tp, 414705
                  lui          s2, 244055
                  c.bnez       a4, 794f
793:              csrrs        gp, 0x340, a1
794:              c.and        s0, s0
                  c.and        a0, a0
                  c.addi16sp   sp, -16
                  lui          s9, 987484
                  bne          s3, t5, 813f
                  or           s2, s5, s8
                  c.beqz       a1, 813f
                  csrrsi       sp, 0x340, 22
                  slliw        a2, a1, 14
                  c.li         s5, 8
                  or           s2, a4, zero
                  srlw         sp, t2, s3
                  lui          s2, 158587
                  srlw         a6, s5, s7
                  mulhu        s5, t3, s6
                  csrrw        a0, 0x340, t1
                  fence
                  beq          a1, s10, 827f
                  c.and        a4, a2
813:              bgeu         s6, ra, 828f
                  bgeu         a4, t1, 819f
                  blt          zero, a0, 830f
                  andi         s2, t1, -2007
                  add          s7, s6, t2
                  c.lui        t5, 2
819:              c.ebreak;c.nop;
                  slti         a6, s4, 1737
                  slti         tp, a7, 1951
                  c.slli       t3, 16
                  c.lui        a0, 12
                  addw         t3, s11, s9
                  c.bnez       a5, 826f
826:              c.xor        a0, a3
827:              c.addw       a3, s1
828:              srli         s4, s6, 39
                  subw         s8, s3, t2
830:              .4byte 0x00100073 # ebreak
                  rem          s2, s2, a2
                  c.srai       a2, 20
                  c.mv         s7, s6
                  c.srli       s0, 1
                  fence.i
                  divuw        a6, s11, t2
                  auipc        gp, 977474
                  c.lui        t5, 22
                  xor          s8, t2, s9
                  bltu         t1, t3, 848f
                  c.addiw      s3, 30
                  sltiu        s3, a1, -1032
                  slli         s3, a2, 25
                  srai         s3, s2, 36
                  c.subw       a4, a4
                  mulh         a7, t4, s6
                  addi         t3, a3, 1161
848:              andi         s7, s10, 543
                  c.addi       s11, -1
                  c.xor        a1, s1
                  c.addi       s11, -1
                  c.add        s4, a1
                  slt          a1, a7, s6
                  sraw         s9, sp, a3
                  bge          s4, s9, 861f
                  remu         a3, a6, a1
                  remuw        t3, gp, a1
                  sub          a6, t6, s3
                  mulh         a1, s10, a0
                  remu         t0, t6, a3
861:              div          a0, a2, s4
                  sraw         s5, t2, s2
                  c.sub        a2, a1
                  c.and        a3, a4
                  c.li         s10, -1
                  c.lui        gp, 24
                  c.or         a3, a1
                  srliw        s0, s3, 2
                  c.addi16sp   sp, -16
                  bne          ra, s0, 872f
                  fence.i
872:              sllw         t1, gp, s9
                  c.lui        s5, 27
                  remu         s10, t3, s9
                  sub          s7, s7, s2
                  bge          s0, t6, 878f
                  csrrsi       s2, 0x340, 0
878:              c.nop
                  fence
                  remw         s7, t6, s0
                  slli         a5, s11, 62
                  c.nop
                  subw         s4, t0, a1
                  c.beqz       a4, 904f
                  c.bnez       a1, 892f
                  c.addi16sp   sp, 448
                  addw         ra, t5, a2
                  c.lui        s2, 8
                  xori         t6, s6, -875
                  mulw         s2, s4, t5
                  c.bnez       a4, 894f
892:              csrrw        a6, 0x340, a6
                  sltu         t3, zero, t0
894:              and          s4, t2, t1
                  sub          a7, ra, a0
                  c.addi       a1, 2
                  csrrw        t5, 0x340, tp
                  c.lui        a4, 14
                  c.andi       a4, 9
                  sllw         ra, a2, a3
                  xor          a5, a6, s9
                  auipc        zero, 822416
                  c.mv         s11, t6
904:              c.addiw      a4, 31
                  nop
                  c.or         a2, a4
                  sra          a1, s7, s5
                  c.addw       a3, a5
                  c.beqz       s0, 919f
                  subw         t1, a7, a1
                  csrrci       a6, 0x340, 3
                  divuw        a3, zero, a0
                  mulhu        zero, s7, s8
                  and          t6, s11, s4
                  mulhu        s7, a6, t0
                  sub          t6, s2, ra
                  blt          t5, a1, 923f
                  csrrs        s3, 0x340, s5
919:              rem          a5, a6, t1
                  remu         s7, a7, s3
                  c.nop
                  c.addw       a3, s0
923:              c.or         s0, s0
                  xori         s2, sp, 302
                  remu         tp, ra, s0
                  c.xor        a0, a0
                  mulhu        a2, t6, tp
                  mulhsu       zero, a1, t4
                  c.add        ra, t6
                  c.srai       a1, 10
                  nop
                  divu         tp, a7, t0
                  xor          sp, s0, a7
                  sll          s4, s11, s1
                  mulhsu       s2, a4, gp
                  c.addi4spn   a5, sp, 736
                  sra          a0, t1, t1
                  srl          s5, sp, a7
                  c.lui        a1, 21
                  divuw        a3, s4, t5
                  c.mv         s10, s11
                  or           a3, ra, s8
                  sltu         s11, a2, s10
                  c.srli       a1, 31
                  c.addw       a2, a1
                  fence
                  divu         a2, t0, s2
                  bltu         s5, s1, 950f
                  c.andi       s0, -1
950:              bge          s8, s7, 968f
                  fence.i
                  bgeu         a2, gp, 956f
                  c.addw       a4, a4
                  or           s7, t2, gp
                  or           s7, a6, a0
956:              srlw         tp, sp, a6
                  c.sub        s0, a3
                  nop
                  mulw         t1, t4, t6
                  remw         a0, ra, t2
                  blt          a3, s0, 967f
                  srai         ra, t2, 38
                  sraw         t6, s6, t4
                  slliw        s8, s1, 3
                  csrrci       a6, 0x340, 0
                  sll          a3, s11, s0
967:              csrrsi       t1, 0x340, 0
968:              bge          t1, s11, 972f
                  c.srli       s0, 1
                  nop
                  c.addi16sp   sp, 256
972:              c.or         a3, s1
                  c.srai       a3, 5
                  csrrs        a2, 0x340, t4
                  srliw        s11, s1, 15
                  .4byte 0x00100073 # ebreak
                  c.addiw      s2, 15
                  c.beqz       s0, 980f
                  mul          s9, s11, a6
980:              c.slli       t5, 3
                  csrrwi       a3, 0x340, 26
                  .4byte 0x00100073 # ebreak
                  div          s10, t1, a7
                  srlw         a5, sp, t4
                  c.srli       s0, 29
                  mul          sp, ra, a5
                  srl          a5, a4, s8
                  sraiw        s0, s4, 21
                  slti         a6, a2, -289
                  divu         s9, tp, a1
                  remw         s10, t1, s9
                  csrrc        t5, 0x340, t3
                  sub          s2, t5, s3
                  c.nop
                  addw         sp, t1, a2
                  csrrsi       s7, 0x340, 0
                  csrrc        s7, 0x340, t1
                  srli         ra, t3, 2
                  c.add        gp, s8
                  blt          a2, s2, 1007f
                  c.addiw      a4, 16
                  sraw         a3, s5, s10
                  c.slli       t0, 13
                  c.li         s10, -1
                  csrrwi       gp, 0x340, 2
                  slliw        t6, tp, 5
1007:             c.ebreak;c.nop;
                  slli         s10, s10, 17
                  srai         s4, s1, 34
                  rem          t6, t5, tp
                  divu         a4, s10, s1
                  divuw        s7, t1, ra
                  .4byte 0x00100073 # ebreak
                  c.addw       s0, s0
                  mulh         s2, a7, s8
                  c.addw       a3, a5
                  lui          t0, 772201
                  bne          a5, a5, 1031f
                  c.sub        s0, a2
                  lui          tp, 6612
                  srlw         s11, s4, t6
                  srliw        t3, s3, 9
                  lui          t5, 525052
                  addiw        t2, s3, -1051
                  c.ebreak;c.nop;
                  remu         ra, a6, s0
                  c.add        s0, s6
                  divu         a2, t4, t4
                  csrrc        a3, 0x340, s7
                  c.srli       a2, 30
1031:             c.srai       a2, 29
                  c.srli       a4, 5
                  bltu         s0, s2, 1045f
                  c.addi16sp   sp, -16
                  c.mv         a7, a4
                  mulhu        t1, s2, t0
                  c.addi16sp   sp, -16
                  sraw         a7, s9, a7
                  slti         s8, s2, -763
                  ori          a2, ra, 1421
                  c.addi16sp   sp, -16
                  remw         a6, s3, a1
                  addiw        t0, a1, 1390
                  csrrsi       a2, 0x340, 0
1045:             srai         s4, zero, 33
                  c.addiw      s7, 23
                  lui          s3, 201053
                  c.addw       a2, a1
                  divuw        a7, s0, t1
                  srli         s7, t6, 32
                  srlw         tp, gp, t4
                  bge          tp, s10, 1070f
                  c.li         a6, -1
                  c.beqz       a3, 1062f
                  sltiu        zero, t5, 19
                  sltiu        a2, t4, -1557
                  fence.i
                  c.addi       gp, 14
                  sub          a1, a4, s0
                  srliw        t0, t4, 29
                  c.lui        a1, 29
1062:             bne          a2, s10, 1077f
                  csrrci       s8, 0x340, 17
                  slti         s9, ra, 588
                  mulh         s10, t4, t1
                  c.sub        a2, a3
                  nop
                  sltu         s0, s11, t1
                  bge          t6, s8, 1079f
1070:             add          a6, a3, ra
                  c.bnez       a1, 1073f
                  mulhsu       tp, a3, t3
1073:             bne          a5, s5, 1082f
                  mul          sp, s4, t4
                  csrrc        tp, 0x340, s11
                  mulhu        sp, a4, t0
1077:             sub          sp, t5, sp
                  subw         a5, t5, s2
1079:             bge          s0, s7, 1094f
                  sub          a2, zero, s11
                  c.srai       a2, 26
1082:             and          s9, s4, s3
                  mulw         t5, t1, s8
                  sub          a1, t1, t4
                  c.andi       a4, 20
                  .4byte 0x00100073 # ebreak
                  addi         a2, zero, 7 #init loop 0 counter
                  sraiw        a7, s3, 24
                  c.mv         t2, gp
                  c.slli       a6, 26
                  remu         a5, s8, s7
                  addi         zero, zero, 0 #init loop 0 limit
                  add          s9, t6, s2
                  ori          t6, t0, 465
                  slti         t5, zero, -736
                  slt          a3, s7, tp
                  c.andi       s0, 20
                  remuw        s9, s7, s7
sub_2_75_0_t:     subw         a4, s0, s1
                  c.addi4spn   s0, sp, 896
                  addi         a2, a2, -7 #update loop 0 counter
                  remu         gp, tp, a2
                  c.xor        a0, a4
                  divuw        tp, s8, s1
                  c.bnez       a2, sub_2_75_0_t #branch for loop 0
                  c.ebreak;c.nop;
                  blt          s1, s8, 1093f
                  sllw         s0, t5, a7
                  c.mv         s0, s4
                  beq          t1, s4, 1094f
                  .4byte 0x00100073 # ebreak
                  or           s5, t5, a5
1093:             slli         a6, s9, 4
1094:             c.addw       s0, s0
                  c.bnez       a4, 1115f
                  csrrsi       a5, 0x340, 0
                  fence.i
                  xor          s11, t5, a4
                  beq          t0, t5, 1117f
                  xori         s11, t0, -49
                  csrrwi       s0, 0x340, 16
                  mulhsu       a6, t3, ra
                  c.and        a4, s1
                  sltiu        s2, zero, 1907
                  subw         s3, s7, s2
                  sraiw        a7, a6, 18
                  mulhu        s2, s4, s11
                  sub          t6, s7, t2
                  c.srai       a3, 2
                  c.addiw      ra, 25
                  sraiw        a0, t1, 19
                  slt          t1, t1, a0
                  sltu         s4, s0, s4
                  srlw         a5, t0, a7
1115:             or           s3, a7, a7
                  srlw         ra, s0, t6
1117:             rem          a7, s2, a5
                  blt          a5, s3, 1136f
                  csrrw        t1, 0x340, a4
                  lui          a4, 678541
                  slti         s9, t0, 693
                  srli         gp, a1, 19
                  csrrs        s5, 0x340, a2
                  c.addw       s0, a5
                  remw         a0, s4, a1
                  and          a6, s2, s10
                  subw         s10, a1, t3
                  fence
                  c.addi16sp   sp, 240
                  mulhsu       a5, s5, t2
                  c.slli       s8, 30
                  sraw         s10, s3, s7
                  beq          s3, a7, 1141f
                  bne          s6, s5, 1147f
                  c.xor        a1, a0
1136:             subw         s11, t3, t5
                  sraw         tp, s10, s9
                  csrrc        a4, 0x340, zero
                  c.beqz       a5, 1153f
                  c.srai       a5, 6
1141:             auipc        s10, 537603
                  csrrc        a0, 0x340, t6
                  csrrsi       t1, 0x340, 25
                  c.bnez       a0, 1160f
                  slli         s10, ra, 3
                  slt          ra, a0, s10
1147:             slti         s4, s5, 924
                  c.srai       a1, 22
                  c.ebreak;c.nop;
                  c.andi       a5, -1
                  .4byte 0x00100073 # ebreak
                  div          a7, a5, a5
1153:             divuw        tp, s9, t6
                  csrrw        s5, 0x340, t6
                  c.ebreak;c.nop;
                  c.subw       a1, s0
                  beq          tp, t1, 1159f
                  divu         s5, t2, s9
1159:             bne          t5, a5, 1160f
1160:             remuw        a6, a3, gp
                  mulhsu       t1, s9, gp
                  slli         a6, a5, 5
                  mulhu        t0, a7, a4
                  xori         sp, s2, -1914
                  blt          s1, s9, 1180f
                  c.nop
                  sub          ra, s5, s10
                  c.addi4spn   a1, sp, 208
                  sra          t2, a2, a6
                  sltu         t0, s10, t3
                  srlw         zero, s6, ra
                  c.subw       a1, a4
                  c.addi4spn   a2, sp, 608
                  slt          a2, t3, s9
                  fence
                  csrrci       gp, 0x340, 0
                  sltu         t3, a1, a4
                  csrrsi       ra, 0x340, 24
                  slti         a0, t1, -250
1180:             bge          t0, s4, 1184f
                  divuw        s5, t6, s1
                  c.srai       a2, 20
                  mulh         t5, t6, tp
1184:             bne          t5, zero, 1186f
                  bltu         s10, t6, 1188f
1186:             srliw        a3, ra, 22
                  xori         t5, sp, -797
1188:             c.sub        a4, a1
                  divw         t3, s6, s5
                  ori          s11, a3, 255
                  remuw        s10, t5, s1
                  srlw         zero, s11, s0
                  add          t0, s5, s6
                  andi         s4, s5, -1654
                  sltu         t1, s10, s9
                  remuw        a0, a1, a1
                  addi         ra, s9, -1247
                  ori          a2, zero, 1277
                  fence
                  c.srli       a3, 19
                  divuw        ra, s0, t4
                  ori          s2, a7, -258
                  srli         zero, tp, 62
                  addw         s2, t3, a1
                  sra          a1, s1, s4
                  nop
                  sllw         a4, a5, s9
                  c.subw       s0, a0
                  csrrci       t5, 0x340, 0
                  srai         t5, s4, 14
                  csrrwi       t2, 0x340, 26
                  srliw        t6, t1, 7
                  c.nop
                  sub          s7, a7, a7
                  remw         a1, a0, a2
                  remu         a4, t1, s0
                  addi         s3, t2, 1466
                  bltu         s7, a7, 1224f
                  div          s0, tp, a5
                  srl          s0, s3, t0
                  divu         t6, sp, t1
                  andi         t2, t5, 1709
                  sub          a0, s3, a0
1224:             mulhsu       s2, t2, s8
                  sll          s4, a7, t3
                  mulh         a6, s3, sp
                  xori         a0, sp, -659
                  srai         s4, s9, 18
                  csrrs        tp, 0x340, a2
                  c.andi       a2, -1
                  sraiw        a3, s8, 26
                  rem          t2, a1, t6
                  c.addi16sp   sp, -16
                  subw         s2, a4, gp
                  c.addi       s2, -1
                  sllw         s3, t1, s3
                  blt          s9, s6, 1252f
                  or           tp, s3, a0
                  nop
                  xor          s7, s4, gp
                  sub          s2, t3, s5
                  nop
                  c.beqz       a4, 1248f
                  srlw         a7, a4, s6
                  sltiu        t5, a6, 166
                  c.beqz       a2, 1252f
                  csrrs        a3, 0x340, a0
1248:             c.addi4spn   a1, sp, 208
                  sra          sp, a7, t6
                  c.addiw      s2, 17
                  slti         ra, s3, 1589
1252:             sltiu        s11, a7, -723
                  c.and        a1, s0
                  c.srai       a5, 29
                  fence.i
                  sub          zero, zero, a1
                  slli         s8, tp, 17
                  rem          s0, a0, a5
                  remuw        a1, a2, a5
                  c.beqz       a2, 1269f
                  mul          a0, s6, s5
                  sub          t0, a4, a6
                  nop
                  c.addi       a3, -1
                  subw         s7, s1, t5
                  srai         s10, t2, 39
                  srlw         zero, a7, a6
                  lui          t0, 679070
1269:             lui          a3, 493218
                  c.and        a3, s1
                  c.addi       s5, -1
                  c.srai       s0, 20
                  c.nop
                  addw         a5, s7, t1
                  and          s10, gp, s8
                  c.addi       ra, -1
                  bne          s8, s7, 1284f
                  remuw        s5, s3, ra
                  or           sp, tp, a1
                  lui          a3, 328890
                  xor          t1, s2, gp
                  csrrci       a0, 0x340, 0
                  srli         a3, zero, 26
1284:             sll          s5, t1, s7
                  c.bnez       a4, 1303f
                  mul          t2, t6, t3
                  c.addiw      a3, 1
                  c.sub        a3, a2
                  c.add        a2, s4
                  sltu         tp, a2, ra
                  nop
                  andi         a6, a6, -29
                  c.mv         gp, s1
                  subw         a2, a6, gp
                  div          s9, t0, sp
                  sltu         tp, s6, a7
                  divw         t5, sp, s10
                  mul          t3, t0, t5
                  slliw        t6, a7, 30
                  c.xor        s0, a3
                  c.bnez       a2, 1307f
                  ori          a5, s6, 1854
1303:             c.and        a5, a1
                  and          sp, s6, s0
                  c.addi       s7, -1
                  sraw         a6, a6, s9
1307:             sraw         ra, a1, a3
                  c.srli       s0, 27
                  nop
                  remu         a2, s6, a4
                  remuw        t2, a2, t3
                  .4byte 0x00100073 # ebreak
                  addw         a5, a2, s0
                  c.li         t5, 26
                  c.bnez       s0, 1319f
                  beq          a1, a3, 1318f
                  sraw         a0, s1, s8
1318:             addw         a7, a0, t5
1319:             c.slli       gp, 6
                  or           t2, t4, zero
                  sll          a3, t4, a4
                  c.ebreak;c.nop;
                  slt          t0, s9, tp
                  sltiu        s9, s2, -925
                  mulh         s10, a6, s11
                  bne          s4, s9, 1342f
                  c.or         a2, s1
                  csrrs        a4, 0x340, t2
                  subw         s7, s7, a4
                  sraiw        t3, sp, 3
                  c.nop
                  c.nop
                  c.mv         s2, s4
                  sllw         t6, s11, a4
                  mulhsu       a7, a4, t0
                  lui          s2, 737249
                  slt          a2, a0, t0
                  c.addi       a2, -1
                  slti         zero, sp, 536
                  c.sub        s0, a2
                  fence
1342:             csrrsi       a2, 0x340, 0
                  c.nop
                  csrrc        a6, 0x340, t1
                  c.addiw      s2, 19
                  mulw         t6, s9, ra
                  remw         tp, s10, s11
                  c.or         a2, s0
                  c.ebreak;c.nop;
                  c.slli       t3, 8
                  or           s4, gp, s1
                  c.subw       a4, s1
                  srai         t5, tp, 49
                  subw         a7, sp, t5
                  divu         s9, s0, ra
                  c.lui        s3, 22
                  c.mv         a0, gp
                  c.li         a1, 5
                  blt          a2, s1, 1365f
                  slti         s5, t3, 269
                  sraw         s7, s8, zero
                  xori         a7, a4, -476
                  .4byte 0x00100073 # ebreak
                  mulh         a6, s1, sp
1365:             c.beqz       a0, 1378f
                  slt          s2, t4, a7
                  fence
                  sraw         s10, a0, a7
                  auipc        zero, 98671
                  mulhsu       zero, a3, a0
                  c.addw       a5, a2
                  mulhu        a6, s1, sp
                  c.addi16sp   sp, -16
                  fence
                  c.subw       a2, a0
                  c.addi       t2, -1
                  sraiw        s8, gp, 14
1378:             c.beqz       a2, 1381f
                  divuw        a7, s10, a1
                  xori         a0, tp, 551
1381:             c.li         t2, 26
                  remu         t5, a5, sp
                  slliw        s8, ra, 12
                  c.li         t0, 30
                  addw         a5, s9, t1
                  mul          s10, a0, t4
                  bge          s2, zero, 1392f
                  c.ebreak;c.nop;
                  slliw        t2, t2, 21
                  mulhu        s0, s1, s6
                  bne          a2, s10, sub_2_j4 #branch to jump instr
                  .4byte 0x00100073 # ebreak
                  remu         tp, a1, tp
                  c.addw       s0, a5
                  slti         a2, a6, -2010
sub_2_j4:         jal          s5, sub_4 #jump sub_2 -> sub_4
                  slliw        s5, a5, 6
                  slt          a7, a0, s3
                  mul          a3, ra, a5
                  csrrsi       sp, 0x340, 0
1392:             c.xor        s0, a2
                  xor          t3, s9, s9
                  c.bnez       a5, 1400f
                  c.addw       a0, a2
                  slliw        t6, t2, 27
                  c.bnez       a4, 1410f
                  mul          s3, s0, s9
                  srai         tp, s5, 62
1400:             blt          zero, a3, 1408f
                  srl          t2, s0, tp
                  addiw        zero, s8, 1429
                  addi         gp, t0, -377
                  sub          sp, zero, a0
                  c.addw       a0, s0
                  sraw         t6, t1, a7
                  lui          s9, 372920
1408:             xor          t3, s9, t1
                  fence
1410:             addiw        s10, t6, 1557
                  auipc        a7, 591803
                  sra          gp, tp, t5
                  fence.i
                  csrrs        a4, 0x340, s4
                  c.lui        t0, 21
                  csrrwi       t5, 0x340, 25
                  srliw        t3, t3, 31
                  sraiw        s8, t5, 24
                  and          a0, a2, s0
                  slliw        s2, a2, 29
                  mulh         gp, a3, t1
                  c.beqz       a5, 1437f
                  sllw         s8, t1, s2
                  bge          s11, s6, 1439f
                  csrrw        s10, 0x340, s8
                  mulh         ra, s9, s2
                  auipc        a1, 967580
                  c.sub        a1, a4
                  c.bnez       a3, 1444f
                  fence.i
                  ori          t1, s9, -369
                  lui          a2, 871669
                  c.lui        a6, 5
                  beq          t0, sp, 1448f
                  sub          t3, a5, s7
                  sllw         sp, t6, a6
1437:             c.addw       a4, a2
                  fence.i
1439:             fence
                  srli         s3, a2, 53
                  c.nop
                  slt          a2, s6, t6
                  c.or         a3, a5
1444:             slti         a6, a6, 517
                  sll          s10, s2, t1
                  srlw         gp, s0, s4
                  sraiw        sp, s7, 30
1448:             csrrwi       a6, 0x340, 0
                  csrrc        s0, 0x340, a6
                  c.srai       s0, 24
                  csrrsi       s2, 0x340, 0
                  blt          t6, a5, 1467f
                  mul          a7, t2, t5
                  sra          a4, ra, s1
                  c.addi       s9, 19
                  c.ebreak;c.nop;
                  bne          zero, s9, 1475f
                  c.slli       t5, 21
                  c.lui        gp, 24
                  srai         a2, t1, 33
                  slli         a0, zero, 45
                  c.ebreak;c.nop;
                  csrrwi       t1, 0x340, 0
                  mulh         s8, s10, s9
                  rem          a1, s11, s8
                  c.add        a2, t5
1467:             c.andi       a1, -1
                  nop
                  divu         s0, s11, a5
                  bgeu         a4, sp, 1488f
                  sllw         sp, t5, t5
                  divw         tp, ra, a4
                  auipc        t1, 105831
                  c.beqz       a5, 1476f
1475:             .4byte 0x00100073 # ebreak
1476:             xori         s10, s3, -1546
                  sllw         s10, ra, s11
                  c.addiw      ra, -1
                  c.xor        a1, a4
                  remu         t5, ra, s10
                  c.li         s4, -1
                  addi         s10, tp, 25
                  mulw         s8, s6, s2
                  beq          s11, a6, 1494f
                  c.subw       a2, a5
                  beq          s2, a2, 1488f
                  remu         s2, a5, a6
1488:             bne          s8, t2, 1489f
1489:             mulw         a1, s6, tp
                  slliw        s3, a4, 22
                  slti         t3, s3, -295
                  blt          s5, s11, 1494f
                  xor          t5, sp, t5
1494:             c.ebreak;c.nop;
                  c.mv         s9, t0
                  c.subw       a3, a1
                  lui          a2, 375194
                  xori         a7, s8, 721
                  c.or         a4, a4
                  c.or         a2, a0
                  rem          a6, t3, s11
                  mulhu        a4, t0, t5
                  csrrsi       s8, 0x340, 1
                  mulhsu       s10, t2, tp
                  mulh         t5, a4, s6
                  mulw         s2, t6, t5
                  slti         t1, s6, -1539
                  xor          t2, a3, s0
                  div          a1, a4, gp
                  csrrsi       a1, 0x340, 9
                  c.ebreak;c.nop;
                  la           t3, region_0+912 #start riscv_load_store_hazard_instr_stream_4
                  ori          s7, s8, -1057
                  lw           a2, -16(t3)
                  mulh         t5, a4, t4
                  lw           s7, -16(t3)
                  lw           s3, -16(t3)
                  c.srai       a5, 6
                  sh           zero, -16(t3)
                  sw           t1, -16(t3)
                  lwu          a6, -16(t3)
                  sb           t1, -6(t3)
                  lhu          s10, -6(t3)
                  lhu          a7, -6(t3)
                  lb           s7, -6(t3)
                  csrrwi       a5, 0x340, 23
                  lb           t6, -6(t3)
                  xori         a7, s0, -67
                  sd           a2, -8(t3)
                  sh           sp, 6(t3)
                  lb           a1, 6(t3)
                  sb           s1, 6(t3)
                  lhu          s0, 6(t3) #end riscv_load_store_hazard_instr_stream_4
                  c.bnez       a0, 1532f
                  sra          a6, s5, s2
                  remuw        s10, s4, a0
                  remw         sp, a2, sp
                  fence
                  c.ebreak;c.nop;
                  mulh         a5, s1, s2
                  nop
                  bgeu         s9, a5, 1532f
                  ori          s3, sp, -1751
                  c.mv         tp, t6
                  lui          t3, 231039
                  xori         t1, s11, -460
                  c.slli       s5, 6
                  c.addw       a4, a1
                  c.or         a5, a1
                  blt          s7, a3, 1532f
                  add          s11, t6, t2
                  remuw        a0, s11, a6
                  c.or         a3, s1
1532:             andi         sp, a1, 402
                  csrrwi       t0, 0x340, 19
                  subw         a6, s6, gp
                  auipc        gp, 854407
                  divuw        s9, s2, t5
                  addw         t2, t0, s0
                  sra          a5, gp, s3
                  la           ra, region_1+1362 #start riscv_load_store_rand_instr_stream_7
                  divuw        a3, t2, a0
                  lbu          s2, -708(ra)
                  csrrci       s7, 0x340, 0
                  remw         s0, a5, a6
                  lbu          t3, -1330(ra)
                  sll          t3, a5, s8
                  lb           s4, 417(ra)
                  sb           gp, 373(ra)
                  lbu          t5, -1213(ra)
                  lb           s7, -449(ra)
                  lb           tp, -367(ra)
                  lbu          s2, -731(ra)
                  sb           tp, -93(ra)
                  c.and        a2, s1
                  sb           s3, 321(ra)
                  addi         a2, s11, 1939
                  xori         t5, s0, -370
                  c.srli       a0, 21
                  sltu         a0, t2, a0
                  srlw         a5, s9, a5
                  addiw        zero, a7, 250
                  lb           a1, 415(ra)
                  lbu          s9, -83(ra)
                  sb           s1, -3(ra)
                  lb           s11, -893(ra)
                  sh           s2, -260(ra)
                  lbu          a7, 223(ra)
                  csrrwi       t6, 0x340, 6
                  sd           s2, -1138(ra)
                  sh           s5, -470(ra)
                  sra          a1, t5, a4
                  c.add        a6, t5
                  lbu          a2, 215(ra)
                  mulw         t2, a5, s2
                  slli         a0, s1, 55
                  c.addw       a0, a4
                  sb           s3, -903(ra)
                  sra          s4, a1, s9
                  sllw         a1, t3, t5
                  sb           s6, 376(ra)
                  lb           s0, -1187(ra)
                  lb           t3, 528(ra)
                  sb           sp, 427(ra) #end riscv_load_store_rand_instr_stream_7
                  sllw         a7, s4, s10
                  mulw         s11, sp, zero
                  andi         a6, a2, 394
                  mulw         a2, gp, t3
                  slli         s4, s7, 39
                  sraiw        s0, a6, 30
                  bltu         t4, t0, 1553f
                  srlw         a3, s8, t2
                  addi         s2, t0, 1778
                  addi         t6, gp, 1115
                  subw         t5, s10, t2
                  lui          tp, 957328
                  lui          s7, 86063
                  div          s7, t2, s5
1553:             rem          sp, t0, s5
                  sltu         a5, s3, a1
                  sra          s10, a1, s11
                  auipc        t6, 415114
                  csrrci       t3, 0x340, 0
                  addw         t6, s11, t4
                  c.srli       a4, 8
                  sltiu        t2, a7, -23
                  c.or         a3, a5
                  csrrs        t2, 0x340, a7
                  subw         s9, t0, sp
                  fence
                  slti         a3, t5, -720
                  c.ebreak;c.nop;
                  addw         s11, tp, a5
                  divu         a7, s4, a2
                  c.addi16sp   sp, -16
                  slli         s0, a6, 37
                  srliw        sp, s1, 4
                  la           sp, region_0+1086 #start riscv_load_store_hazard_instr_stream_9
                  sb           s2, 828(sp)
                  lbu          t3, 788(sp)
                  lhu          t0, 788(sp)
                  divuw        s2, s11, a5
                  lhu          a2, 788(sp)
                  lb           s3, 788(sp)
                  lhu          s8, 788(sp)
                  lbu          t6, 668(sp)
                  fence
                  lb           ra, -1067(sp)
                  lb           s5, -1067(sp)
                  lb           a7, -1067(sp)
                  remu         s11, tp, s8
                  lb           a5, -1067(sp)
                  lb           s0, -1067(sp)
                  lbu          a5, 486(sp)
                  lbu          t5, 486(sp)
                  lh           a4, 486(sp)
                  lb           tp, 486(sp)
                  lb           a1, 286(sp)
                  c.add        a2, t5
                  lbu          s9, 286(sp)
                  lbu          s4, 286(sp) #end riscv_load_store_hazard_instr_stream_9
                  sltu         s0, s2, t0
                  csrrwi       s3, 0x340, 21
                  c.or         a4, a4
                  c.slli       a5, 10
                  lui          a6, 483785
                  c.mv         t6, a1
                  blt          a3, sp, 1584f
                  bgeu         s3, ra, 1597f
                  remw         s8, s2, sp
                  c.addw       a0, a0
                  srai         a0, tp, 35
                  c.addi4spn   a5, sp, 672
1584:             slliw        s2, s2, 7
                  mulhsu       a1, a3, ra
                  c.xor        s0, a1
                  rem          s2, s5, t4
                  slliw        tp, sp, 6
                  mul          a2, s3, s2
                  .4byte 0x00100073 # ebreak
                  sll          s11, s3, s5
                  sltu         s5, tp, s4
                  c.slli       t3, 13
                  nop
                  c.addw       a5, a2
                  sll          a1, a1, s10
1597:             c.and        a2, s1
                  bge          s0, a4, 1600f
                  c.bnez       a5, 1614f
1600:             fence
                  slt          t5, a6, ra
                  slliw        a5, s6, 12
                  sraiw        s0, a3, 0
                  remu         gp, ra, t3
                  c.bnez       a1, 1621f
                  mulhsu       s10, s3, sp
                  c.xor        a1, s0
                  blt          t2, s6, 1614f
                  divw         t2, zero, s6
                  addiw        s4, t3, 750
                  divu         a1, s5, t0
                  sraw         sp, s9, s10
                  c.addi4spn   s0, sp, 528
1614:             .4byte 0x00100073 # ebreak
                  c.or         a3, a2
                  and          a7, a2, s1
                  srlw         a6, s9, s11
                  fence
                  rem          tp, a0, a3
                  divuw        s2, a0, s1
1621:             c.add        s11, s9
                  c.mv         s7, t6
                  mulhu        t6, a0, a4
                  c.lui        a6, 29
                  c.addi16sp   sp, -16
                  andi         ra, t1, -1401
                  and          s5, t3, t0
                  bne          a5, a3, 1632f
                  sraw         tp, t0, ra
                  remw         t3, gp, a0
                  c.addi16sp   sp, 112
1632:             c.li         s4, 0
                  lui          a3, 616112
                  c.andi       a0, 7
                  sll          gp, s9, t3
                  add          t6, a7, a2
                  c.slli       s7, 2
                  bltu         s2, a1, 1644f
                  c.addiw      a5, -1
                  bgeu         s5, t4, 1641f
1641:             bltu         s7, tp, 1656f
                  slti         a4, a1, 921
                  divw         t0, a2, s11
1644:             c.subw       a5, a2
                  remw         s10, ra, s9
                  sllw         gp, t6, zero
                  addiw        tp, t2, -1295
                  csrrwi       s8, 0x340, 16
                  fence.i
                  rem          s0, s4, tp
                  auipc        ra, 429805
                  slliw        s7, tp, 2
                  c.srai       a5, 21
                  c.lui        s10, 10
                  sra          s11, s4, t6
1656:             fence
                  c.ebreak;c.nop;
                  sllw         zero, a0, t0
                  mulh         s11, s4, tp
                  bne          a2, a5, 1672f
                  c.slli       a3, 11
                  c.addi4spn   s0, sp, 816
                  slliw        a6, sp, 20
                  bltu         a3, a3, 1667f
                  rem          s5, s3, a3
                  sraiw        s10, t3, 8
1667:             sll          s4, s11, a3
                  slli         s3, s4, 58
                  c.mv         s2, tp
                  bltu         s9, a6, 1679f
                  c.or         s0, a3
1672:             .4byte 0x00100073 # ebreak
                  divu         t1, t4, a1
                  c.addw       a2, a2
                  c.addi4spn   a1, sp, 992
                  sub          s8, a7, sp
                  remw         zero, s6, t2
                  sraw         a4, tp, t6
1679:             mulw         s10, a0, s4
                  c.lui        a5, 4
                  c.subw       a4, a5
                  blt          s5, a4, 1695f
                  c.beqz       a0, 1685f
                  divw         t0, t3, a5
1685:             slti         gp, s3, 238
                  auipc        s4, 497417
                  sub          a5, s4, s10
                  c.lui        s4, 27
                  addiw        a3, s6, 1671
                  c.xor        a5, s0
                  c.nop
                  blt          a1, t0, 1707f
                  srliw        t1, t2, 8
                  sub          s11, t1, tp
1695:             ori          a0, t3, 642
                  and          s4, s3, s3
                  mulh         a1, a5, a5
                  c.sub        a0, a1
                  slliw        a6, s7, 11
                  divu         s7, t6, s2
                  c.addi4spn   s0, sp, 96
                  .4byte 0x00100073 # ebreak
                  csrrci       a5, 0x340, 26
                  subw         a0, ra, a2
                  sltu         s9, a6, s2
                  addw         s10, s1, s0
1707:             sll          s4, s0, t0
                  div          t6, t6, s3
                  bltu         sp, a3, 1723f
                  c.srai       a4, 30
                  sltu         gp, a1, gp
                  csrrwi       ra, 0x340, 8
                  c.sub        a2, a1
                  or           a2, s2, s7
                  srlw         t5, t6, tp
                  c.srai       a3, 23
                  srli         a4, s3, 43
                  lui          gp, 911849
                  csrrc        s8, 0x340, a2
                  bge          s8, a5, 1728f
                  csrrs        s11, 0x340, s7
                  slt          t0, s3, s6
1723:             fence.i
                  c.mv         s10, s6
                  bne          s9, a4, 1738f
                  mulw         t6, t6, gp
                  blt          t1, t3, 1745f
1728:             bltu         s7, a4, 1730f
                  c.li         s10, -1
1730:             srai         t6, s9, 46
                  mulhu        a3, a7, s2
                  divuw        a3, s4, a0
                  csrrsi       a7, 0x340, 3
                  addi         s3, t1, -642
                  divuw        t1, s2, s3
                  sraw         a6, s11, s4
                  mulhu        gp, s10, ra
1738:             csrrw        tp, 0x340, s6
                  xor          s11, t4, t0
                  mulhsu       zero, t3, s10
                  mulh         gp, s2, s4
                  srli         s0, t3, 9
                  slliw        ra, s1, 2
                  srliw        a1, a7, 13
1745:             remw         t1, t2, sp
                  andi         t2, a5, -556
                  sub          tp, s0, t1
                  c.nop
                  sra          tp, t6, ra
                  subw         a1, t3, s5
                  c.or         a5, a2
                  mul          a5, s9, s3
                  sraw         tp, a7, s9
                  srl          t0, t3, s3
                  sltiu        s7, t1, -741
                  sraw         gp, a6, a4
                  srlw         a3, zero, s9
                  or           t6, a2, s9
                  srliw        tp, s8, 12
                  fence.i
                  c.add        sp, t2
                  c.add        gp, s2
                  xori         tp, tp, 1245
                  mulh         a3, s4, a4
                  srlw         ra, a6, zero
                  addw         a3, a1, a7
                  remu         t1, s9, a5
                  srl          a2, a2, s3
                  c.bnez       a5, 1774f
                  remw         tp, s0, s3
                  csrrsi       a7, 0x340, 10
                  auipc        t2, 28541
                  c.addi4spn   a3, sp, 80
1774:             c.and        a4, a2
                  remuw        tp, s7, gp
                  c.nop
                  sltu         s4, zero, a6
                  mul          s11, s1, a2
                  bltu         a3, tp, 1794f
                  srli         gp, sp, 49
                  bgeu         a5, zero, 1785f
                  c.addi16sp   sp, -16
                  addiw        s11, s3, -201
                  bltu         a1, s1, 1804f
1785:             mulh         a6, a1, t1
                  srai         a0, t0, 19
                  c.addi       a7, 17
                  sraiw        sp, s11, 24
                  slt          s0, s7, s8
                  csrrs        a2, 0x340, t6
                  csrrs        gp, 0x340, a1
                  lui          a5, 1018041
                  divw         t5, s8, a2
1794:             mulw         a1, tp, a7
                  divw         t1, a6, zero
                  slliw        s4, s8, 25
                  addiw        a0, t5, 1066
                  srliw        a5, s3, 7
                  c.or         a4, s1
                  srl          a0, ra, t1
                  bne          sp, s5, 1809f
                  sra          t0, t1, s5
                  slti         a0, sp, 1652
1804:             sraiw        sp, s2, 15
                  xor          t2, s4, s11
                  c.andi       a5, 28
                  mulhsu       t5, t2, a1
                  add          t2, a1, s0
1809:             csrrs        a0, 0x340, s2
                  addw         t0, t6, t4
                  csrrci       sp, 0x340, 0
                  c.ebreak;c.nop;
                  sll          s4, t6, s0
                  csrrc        s0, 0x340, a0
                  c.and        a5, a3
                  andi         sp, s2, -1390
                  c.addi4spn   a4, sp, 16
                  nop
                  add          gp, t0, a7
                  fence.i
                  c.mv         s9, t2
                  fence
                  srlw         s4, gp, ra
                  mulhsu       a3, s10, a1
                  srli         s10, ra, 34
                  csrrc        s2, 0x340, t5
                  csrrw        a0, 0x340, a6
                  c.and        a2, a2
                  bne          s6, t4, 1839f
                  auipc        a6, 159002
                  sraw         sp, s3, zero
                  c.ebreak;c.nop;
                  nop
                  slliw        t1, s1, 21
                  addi         s10, s8, -687
                  c.lui        s5, 24
                  remuw        s7, t6, a0
                  c.srai       a4, 16
1839:             lui          s9, 731597
                  sraiw        s9, s3, 21
                  csrrs        a7, 0x340, a4
                  c.slli       s9, 17
                  slliw        a0, s8, 23
                  andi         sp, s7, 1979
                  sraw         a5, a2, t1
                  sltiu        a2, t6, -421
                  csrrci       s8, 0x340, 29
                  c.andi       a3, -1
                  c.nop
                  mulhsu       s9, a0, s2
                  c.addw       a5, a2
                  fence
                  bgeu         t5, s4, 1855f
                  c.addi4spn   s0, sp, 480
1855:             mulw         a3, zero, s2
                  slti         t3, s1, -1574
                  c.add        a5, s8
                  fence.i
                  ori          s11, t6, -653
                  c.li         t5, 1
                  fence
                  la           s2, region_1+1442 #start riscv_load_store_hazard_instr_stream_13
                  lbu          s11, -981(s2)
                  sb           a7, -981(s2)
                  lbu          sp, -981(s2)
                  sb           s4, -981(s2)
                  lb           t6, -1398(s2)
                  lhu          t0, -1398(s2)
                  lh           a3, -1398(s2)
                  lh           gp, -1398(s2)
                  xor          a6, a2, s9
                  lhu          t1, -1398(s2)
                  lbu          a0, 308(s2)
                  sb           t6, 253(s2)
                  lb           s3, 253(s2)
                  lb           gp, 253(s2)
                  lb           zero, 253(s2) #end riscv_load_store_hazard_instr_stream_13
                  bge          a6, s2, 1880f
                  c.nop
                  rem          a7, s10, a6
                  addi         a3, t1, 870
                  mul          s7, ra, t3
                  lui          a1, 777754
                  c.addi       a1, 15
                  lui          a3, 819938
                  c.andi       a0, 10
                  c.bnez       s0, 1878f
                  slliw        s7, s9, 14
                  c.subw       a3, a5
                  nop
                  c.or         a3, s1
                  csrrci       a7, 0x340, 0
                  lui          tp, 941332
1878:             c.lui        a7, 11
                  c.addw       a0, a1
1880:             c.addw       a0, s1
                  sllw         gp, s3, a0
                  c.nop
                  c.andi       a3, -1
                  sllw         a3, t6, a5
                  addiw        t1, a6, -97
                  sllw         t1, s5, a6
                  c.add        s10, a5
                  c.bnez       a5, 1904f
                  sraw         a6, t6, a1
                  sltu         a6, sp, a0
                  c.and        a2, a3
                  c.beqz       a0, 1894f
                  c.or         s0, a0
1894:             addw         s11, s2, zero
                  csrrsi       a7, 0x340, 0
                  sll          a0, zero, s6
                  subw         t0, s6, s8
                  srai         a7, t6, 45
                  csrrsi       sp, 0x340, 2
                  c.lui        t1, 8
                  xori         s4, s9, -1027
                  addiw        s8, s11, -517
                  c.lui        s4, 31
1904:             c.addiw      t2, -1
                  or           sp, a3, a4
                  addw         a5, gp, a2
                  xori         s7, a2, 861
                  c.and        s0, s0
                  sltu         t1, t4, s2
                  c.subw       a1, s1
                  c.xor        a1, a2
                  bne          a2, a1, 1925f
                  csrrc        t2, 0x340, gp
                  c.srli       a3, 22
                  div          s5, t2, ra
                  fence
                  slliw        a5, a4, 0
                  remu         a3, s3, ra
                  divw         a1, s8, s7
                  mulw         a6, s8, t4
                  subw         s3, a0, s8
                  mulw         a1, zero, s3
                  c.srai       a5, 12
                  c.bnez       a5, 1938f
1925:             beq          a7, s9, 1926f
1926:             srlw         t3, s5, s3
                  blt          a5, s10, 1933f
                  csrrc        gp, 0x340, sp
                  c.lui        t6, 4
                  bgeu         s3, s1, 1932f
                  mul          t5, s11, s9
1932:             sltiu        a1, s7, 846
1933:             subw         a0, tp, t2
                  csrrwi       sp, 0x340, 14
                  fence.i
                  c.beqz       a0, 1938f
                  csrrci       sp, 0x340, 16
1938:             c.andi       a5, 4
                  blt          t4, s4, 1947f
                  srai         t6, a6, 49
                  divuw        a4, a5, ra
                  blt          zero, a3, 1952f
                  sraw         tp, ra, s3
                  c.addi4spn   a3, sp, 192
                  and          t2, s6, zero
                  c.xor        a5, a0
1947:             c.or         a0, a3
                  c.add        s3, a2
                  mul          a3, s11, a7
                  xori         s10, a5, 777
                  sltiu        t6, s10, 180
1952:             sub          a1, s1, s5
                  blt          t4, tp, 1968f
                  c.ebreak;c.nop;
                  fence
                  lui          a4, 145012
                  remu         s9, s2, sp
                  remw         s10, a4, s9
                  c.subw       a2, a1
                  andi         a4, s8, -1026
                  c.bnez       a1, 1963f
                  csrrsi       s10, 0x340, 0
1963:             ori          gp, s10, 1052
                  c.ebreak;c.nop;
                  blt          s5, a2, 1983f
                  div          a6, t5, s2
                  c.nop
1968:             remu         a4, t1, t2
                  sltiu        s9, gp, -29
                  slli         s8, a4, 62
                  sltu         s8, gp, a1
                  c.mv         s2, s7
                  sllw         a7, t6, s11
                  xor          s2, s4, s10
                  lui          a2, 437582
                  srlw         a5, s11, s10
                  srliw        t0, t5, 5
                  c.addi       ra, -1
                  bne          s7, t6, 1992f
                  divuw        t5, a5, a1
                  ori          a6, s8, -1567
                  csrrs        a3, 0x340, t1
1983:             srliw        a1, a6, 0
                  fence
                  srlw         t0, zero, s11
                  c.or         a4, a5
                  csrrs        s5, 0x340, gp
                  sra          a7, s11, a6
                  bge          a1, t1, 2001f
                  csrrs        gp, 0x340, s8
                  c.add        a4, ra
1992:             c.subw       a3, a1
                  bne          sp, t3, 1999f
                  c.ebreak;c.nop;
                  ori          t6, gp, -757
                  ori          s11, t3, -306
                  c.addi4spn   s0, sp, 176
                  sllw         s10, s8, s0
1999:             div          a7, s11, a4
                  sltiu        a1, s8, 1071
2001:             c.xor        a5, s0
                  ori          s7, s7, 1533
                  c.addw       a2, a2
                  addw         s3, tp, ra
                  and          a4, t3, s3
                  csrrw        a6, 0x340, s7
                  blt          gp, a6, 2025f
                  xori         s11, s9, -455
                  remuw        s4, a1, s9
                  c.srli       s0, 24
                  srli         s8, gp, 43
                  sraw         tp, s4, t1
                  srai         a4, s10, 47
                  c.or         a2, a2
                  c.mv         a0, s9
                  remuw        t1, s5, a0
                  beq          t3, t4, 2032f
                  c.beqz       s0, 2027f
                  remw         t6, s10, t4
                  remuw        a1, tp, tp
                  mul          s8, s1, a4
                  sub          s7, s6, a5
                  andi         ra, sp, 879
                  bge          a3, t2, 2044f
2025:             c.lui        t0, 1
                  mul          s3, s0, s11
2027:             xor          s10, t3, s3
                  sraiw        sp, a3, 10
                  srlw         tp, t1, tp
                  c.or         s0, a0
                  sll          a2, a6, s5
2032:             srl          t0, t6, zero
                  srliw        s9, a5, 1
                  c.srai       a5, 15
                  c.and        a3, a3
                  c.add        ra, s3
                  c.slli       a2, 9
                  c.addiw      s4, -1
                  sra          ra, a3, t5
                  c.addw       a1, a2
                  bne          s2, s7, 2045f
                  c.slli       s9, 1
                  sra          a4, t3, tp
2044:             bne          s11, a1, 2059f
2045:             c.srli       a4, 15
                  c.li         s5, -1
                  sraiw        a7, s9, 0
                  c.srli       a0, 2
                  c.mv         a3, s8
                  beq          s1, s4, 2065f
                  addi         s10, a3, -1741
                  xori         a0, ra, 451
                  srliw        tp, sp, 10
                  srai         t3, a7, 52
                  slti         a2, tp, 1580
                  bgeu         t1, gp, 2059f
                  addi         s5, s0, 1521
                  srai         zero, s10, 42
2059:             blt          s3, t5, 2066f
                  fence.i
                  div          ra, ra, ra
                  csrrc        t5, 0x340, s1
                  nop
                  addw         s2, s6, s6
2065:             fence.i
2066:             csrrsi       a5, 0x340, 0
                  csrrc        s11, 0x340, tp
                  nop
                  srai         s3, gp, 26
                  c.bnez       a5, 2075f
                  mulhsu       ra, zero, t6
                  bne          s1, t4, 2090f
                  slli         s3, zero, 40
                  sra          s4, a1, t1
2075:             remu         s4, t2, gp
                  sraw         s2, s2, sp
                  blt          a7, s6, 2081f
                  sll          s10, s3, t2
                  sllw         s4, s5, tp
                  bgeu         a6, s6, 2088f
2081:             nop
                  slti         a2, tp, -435
                  csrrc        a6, 0x340, tp
                  csrrc        sp, 0x340, a3
                  mulh         t6, s3, t5
                  remu         s7, s7, s4
                  slt          t5, t1, s7
2088:             sltu         s2, t1, a3
                  xori         a0, s1, -543
2090:             srai         a4, t4, 27
                  bltu         t1, a3, 2097f
                  c.or         a5, a2
                  c.lui        gp, 25
                  fence
                  remu         s5, s4, s0
                  bge          s9, a1, 2114f
2097:             csrrci       s11, 0x340, 21
                  or           a1, s11, a0
                  addw         t2, s5, s3
                  c.xor        a2, a3
                  and          s10, zero, t0
                  c.addw       a4, a4
                  addiw        s11, t4, 1517
                  divw         t3, s0, a4
                  srai         t2, s3, 42
                  c.srli       a0, 11
                  c.ebreak;c.nop;
                  c.add        a3, a1
                  c.sub        a1, a3
                  c.nop
                  slliw        a3, s11, 20
                  c.srai       a3, 13
                  csrrs        a2, 0x340, a5
2114:             c.li         s3, -1
                  sltu         s11, sp, s4
                  mulh         tp, s0, a6
                  c.addiw      a3, 27
                  c.andi       a3, 16
                  c.beqz       a0, 2132f
                  div          a1, s8, gp
                  c.sub        a4, a0
                  divu         t0, a2, t4
                  remw         s10, tp, s10
                  c.nop
                  mulhsu       t2, s6, a2
                  c.andi       a3, -1
                  c.addi16sp   sp, -16
                  remw         a5, s3, a6
                  c.and        a5, a0
                  divw         t2, s0, a1
                  c.addiw      s0, 4
2132:             srl          zero, a1, s5
                  csrrs        ra, 0x340, a6
                  c.ebreak;c.nop;
                  blt          s9, t4, 2137f
                  c.or         a2, a5
2137:             c.srai       s0, 25
                  add          a4, t3, sp
                  c.bnez       a0, 2145f
                  lui          s2, 491791
                  srlw         a0, a0, t1
                  csrrs        s3, 0x340, t5
                  c.lui        a3, 12
                  c.ebreak;c.nop;
2145:             beq          zero, t4, 2147f
                  sllw         a7, t6, s9
2147:             c.slli       a4, 22
                  sraiw        gp, t2, 22
                  sll          a6, a3, s0
                  beq          s5, t6, 2165f
                  remw         t1, s3, sp
                  c.addi16sp   sp, 128
                  c.sub        a0, a5
                  addw         s7, t4, s4
                  divu         a6, a1, a7
                  divuw        a0, tp, a4
                  mulhu        a7, s1, a5
                  xori         t2, t6, 67
                  add          a6, s0, s6
                  srai         gp, a4, 1
                  c.add        a2, s2
                  sllw         s11, s0, a1
                  c.addiw      s2, 25
                  c.slli       s2, 7
2165:             c.sub        s0, s1
                  slt          tp, t2, ra
                  srlw         sp, a1, s0
                  ori          s9, s6, 1670
                  andi         a6, a5, 487
                  bne          s11, ra, 2185f
                  and          t1, sp, a7
                  c.and        s0, s1
                  c.subw       a3, s0
                  sllw         a7, s1, s9
                  mulhu        t3, s3, s6
                  mulhsu       a5, t3, sp
                  srli         a1, t6, 37
                  c.addi16sp   sp, -16
                  c.slli       a1, 16
                  mul          gp, s10, a5
                  c.lui        s9, 22
                  auipc        s2, 155306
                  mulhu        a0, sp, t1
                  add          a1, s5, a4
2185:             sub          t5, a0, s9
                  slli         s10, t4, 43
                  divuw        s0, a0, s2
                  andi         a1, tp, 1899
                  srai         t2, a0, 7
                  mulhu        s9, a1, a2
                  remu         s2, gp, ra
                  sllw         a4, a1, a1
                  .4byte 0x00100073 # ebreak
                  c.nop
                  srai         s0, ra, 9
                  div          a1, t5, t2
                  mulhsu       a2, s10, s1
                  sraw         t3, s6, s6
                  c.beqz       a4, 2203f
                  auipc        s0, 727160
                  c.subw       a1, a2
                  c.addi16sp   sp, -16
2203:             fence
                  c.addi       sp, -1
                  subw         s9, a5, s6
                  andi         s10, s4, -1627
                  c.mv         s11, t3
                  remw         s11, a0, a5
                  sraiw        t2, sp, 8
                  mulh         zero, s10, t4
                  c.lui        a2, 16
                  bgeu         s0, a5, 2217f
                  c.add        a0, s9
                  csrrwi       t6, 0x340, 26
                  slliw        a5, s0, 17
                  c.ebreak;c.nop;
2217:             sltu         a4, s9, t6
                  srai         a7, a1, 37
                  bgeu         s5, gp, 2237f
                  srliw        s0, s9, 5
                  xori         a1, t0, 1838
                  sub          ra, s2, zero
                  c.addi4spn   a3, sp, 880
                  addw         s2, t0, a0
                  mul          a2, s6, zero
                  nop
                  c.srli       s0, 13
                  divuw        t5, gp, t2
                  bne          s2, a6, 2243f
                  csrrci       a6, 0x340, 27
                  mulh         t2, s5, a3
                  bge          a6, a5, 2252f
                  c.or         a0, a4
                  csrrw        a2, 0x340, s5
                  slliw        s9, t4, 0
                  mulh         a4, s8, s5
2237:             srlw         t0, a3, a4
                  c.xor        s0, s0
                  c.addw       a3, a1
                  fence
                  c.bnez       a1, 2245f
                  beq          s5, s11, 2245f
2243:             c.sub        s0, a1
                  csrrci       a7, 0x340, 23
2245:             bge          t6, t5, 2260f
                  sra          t3, a1, a3
                  mulh         t3, s4, a6
                  addw         tp, s8, a7
                  mulhu        gp, s6, s11
                  mul          t3, a2, a1
                  c.subw       a1, a5
2252:             sllw         s9, s7, s2
                  c.addiw      gp, -1
                  div          a2, a5, t2
                  bne          a5, a1, 2257f
                  c.beqz       a1, 2266f
2257:             c.bnez       a4, 2263f
                  slt          s2, s11, s5
                  divuw        gp, t6, gp
2260:             nop
                  c.li         a2, 9
                  xor          tp, s4, s1
2263:             sraiw        tp, s1, 4
                  c.nop
                  sllw         a4, a7, ra
2266:             slt          tp, t3, s6
                  csrrs        sp, 0x340, s1
                  c.xor        a3, a1
                  la           t0, region_0+830 #start load_store_instr_stream_3
                  la           s4, region_0+654 #start load_store_instr_stream_2
                  lb           t2, -81(t0)
                  la           t5, region_0+180 #start load_store_instr_stream_0
                  lbu          a6, -12(s4)
                  lbu          a7, 59(s4)
                  la           sp, region_0+716 #start load_store_instr_stream_1
                  sb           s9, 1281(t5)
                  lb           zero, -28(s4)
                  ld           t6, 212(sp)
                  sb           s2, 64(s4)
                  sb           a0, 39(s4)
                  sb           a5, 718(t5)
                  lbu          s7, 47(s4)
                  sb           t6, -43(sp)
                  sh           t4, -60(s4)
                  lb           t6, 57(s4)
                  lh           zero, 204(t0)
                  lbu          s3, 147(sp)
                  lbu          a2, -175(t0)
                  lhu          a0, 102(t0)
                  sw           a0, -26(s4)
                  lbu          gp, 876(t5)
                  lh           s3, -172(t0)
                  sb           s6, 249(t0)
                  lbu          t1, 135(sp)
                  sb           t6, 253(t0) #end load_store_instr_stream_3
                  lh           a4, 50(s4) #end load_store_instr_stream_2
                  sh           a1, 690(t5)
                  sh           t5, 38(sp) #end load_store_instr_stream_1
                  lb           s11, 1605(t5) #end load_store_instr_stream_0
                  sub          a6, a4, zero
                  c.and        a0, a2
                  srl          s11, s6, t3
                  c.ebreak;c.nop;
                  mulh         a3, t3, s6
                  sll          a7, tp, t1
                  csrrci       a7, 0x340, 11
                  mulhsu       s3, s6, s8
                  csrrc        s2, 0x340, s2
                  ori          s0, s6, 1621
                  sraw         tp, a7, gp
                  remu         s10, s2, s5
                  subw         s3, gp, s5
                  or           a6, s8, s10
                  fence
                  ori          s0, s7, -1073
                  c.slli       s11, 4
                  c.nop
                  sra          s9, a0, gp
                  bne          ra, a0, 2296f
                  srlw         ra, s6, sp
                  addw         t2, gp, s5
                  remuw        s2, s2, zero
                  remu         s5, s11, a6
                  srai         a1, s7, 38
                  beq          s1, a4, 2309f
                  srai         t5, s1, 38
2296:             c.subw       a3, a2
                  c.slli       t1, 29
                  blt          s1, s2, 2299f
2299:             c.add        s7, s0
                  csrrwi       t5, 0x340, 11
                  divuw        t0, s3, a4
                  c.add        a1, a1
                  c.addiw      a5, -1
                  addw         s10, s3, a0
                  addiw        t6, t1, -901
                  c.sub        a3, a4
                  sllw         s9, s8, t2
                  slt          a4, a5, t4
2309:             div          sp, s9, s10
                  or           t6, s3, zero
                  sraw         t5, a3, s8
                  bne          sp, tp, 2314f
                  remu         s9, ra, a1
2314:             c.xor        a2, a1
                  divw         a2, t0, s0
                  ori          tp, s0, -221
                  c.li         t5, 17
                  lui          s7, 527913
                  c.or         a4, a4
                  sub          a0, t2, s0
                  srlw         t2, a1, s8
                  c.ebreak;c.nop;
                  or           s10, t3, t3
                  bge          sp, a5, 2330f
                  c.and        a2, a5
                  c.addi4spn   a2, sp, 944
                  c.bnez       a0, 2340f
                  sraiw        a7, ra, 6
                  mulhu        t1, a5, s10
2330:             c.mv         a3, s11
                  csrrsi       a1, 0x340, 11
                  c.and        a2, a1
                  mulhsu       a7, t6, a1
                  slt          a4, s9, s11
                  c.addi16sp   sp, 48
                  la           gp, sub_5
                  auipc        a4, 421756
                  addi         gp, gp, -416
                  mulw         s4, tp, a4
                  c.addi16sp   sp, 224
                  c.or         a1, s0
                  bgeu         s11, s5, sub_2_j5 #branch to jump instr
                  auipc        t6, 564146
                  c.srai       s0, 7
                  sltiu        t0, a2, -776
sub_2_j5:         jalr         s5, gp, 417 #jump sub_2 -> sub_5
                  addiw        a7, t3, -588
                  xori         s3, sp, 1533
                  c.ebreak;c.nop;
                  slti         s3, a0, 1680
2340:             c.andi       a2, 20
                  divw         s4, s0, a3
                  remuw        t5, t4, zero
                  mulh         s5, s6, t2
                  blt          s6, s3, 2352f
                  c.andi       a0, -1
                  c.addi4spn   a1, sp, 320
                  c.add        t1, t3
                  sllw         a2, t5, a1
                  csrrsi       t1, 0x340, 0
                  c.slli       s5, 7
                  srl          a1, t4, a7
2352:             mulhsu       tp, s9, a0
                  addiw        t0, s9, 600
                  slti         s4, a3, -1704
                  csrrw        zero, 0x340, a3
                  mulhu        a7, t3, a7
                  srliw        a3, a5, 28
                  c.addiw      a6, -1
                  sltiu        s4, s9, 992
                  srlw         tp, t4, s6
                  divuw        t1, t2, a5
                  csrrs        s7, 0x340, a1
                  csrrsi       tp, 0x340, 0
                  bne          s1, gp, 2376f
                  bgeu         s5, t6, 2381f
                  sllw         s2, t5, s11
                  slliw        s7, a5, 31
                  xor          s2, tp, a4
                  divuw        sp, s7, a4
                  sraw         t5, t0, s9
                  c.slli       s10, 27
                  div          s4, zero, t2
                  slt          t5, ra, s8
                  c.sub        a3, a5
                  c.beqz       a3, 2393f
2376:             mul          t2, s3, s5
                  c.mv         a4, a0
                  csrrw        a6, 0x340, t5
                  c.addiw      a1, 26
                  blt          a2, a0, 2389f
2381:             srli         a6, s8, 0
                  sra          s2, ra, gp
                  c.addw       a0, a3
                  mulhsu       s9, t0, a3
                  sllw         gp, s0, s10
                  sra          s9, s2, s5
                  mulh         s9, sp, tp
                  divw         s2, a3, t2
2389:             sra          gp, t3, t1
                  csrrwi       t0, 0x340, 8
                  sraiw        a7, t4, 11
                  c.mv         a6, t0
2393:             c.addi4spn   a2, sp, 656
                  csrrci       s3, 0x340, 23
                  c.srai       a3, 19
                  rem          s4, s6, a3
                  c.lui        t1, 13
                  csrrsi       t1, 0x340, 0
                  addiw        t3, a0, 975
                  andi         a2, s8, -1980
                  .4byte 0x00100073 # ebreak
                  and          s7, s0, a1
                  remw         zero, s0, a1
                  c.addi16sp   sp, 448
                  bgeu         a4, s0, 2412f
                  csrrci       t6, 0x340, 7
                  c.xor        a5, a0
                  c.beqz       s0, 2410f
                  sra          ra, t2, t2
2410:             ori          t1, sp, -1824
                  bne          a5, a0, 2426f
2412:             sltu         a5, s4, s11
                  srliw        gp, t6, 17
                  sraw         tp, a4, t4
                  sllw         s11, zero, a3
                  srl          ra, tp, s11
                  srai         t2, tp, 26
                  c.add        s5, t4
                  sllw         a0, s8, s7
                  divw         t6, s4, s0
                  fence
                  ori          s11, t6, 169
                  .4byte 0x00100073 # ebreak
                  addw         a2, a6, s11
                  srlw         ra, a5, t4
2426:             sll          ra, a5, s5
                  c.add        t5, a3
                  c.sub        s0, s0
                  remuw        t1, s5, t5
                  bltu         a7, t0, 2439f
                  fence
                  csrrsi       s7, 0x340, 16
                  c.bnez       a1, 2437f
                  c.ebreak;c.nop;
                  srlw         a6, zero, s4
                  mulhsu       s3, a2, s6
2437:             c.lui        s4, 24
                  mul          s10, s4, s10
2439:             slt          tp, zero, s7
                  slli         t5, t3, 25
                  slt          zero, a1, t4
                  c.addi16sp   sp, 304
                  slliw        s3, sp, 0
                  beq          s0, s3, 2446f
                  c.or         a3, s0
2446:             slt          a0, tp, a5
                  c.addiw      a0, 28
                  csrrw        a5, 0x340, a5
                  divuw        s10, t5, t6
                  srli         a2, a0, 14
                  sltiu        s2, a1, -407
                  sraiw        t0, s0, 31
                  add          a0, a6, t1
                  bltu         a5, a0, 2467f
                  xor          t6, s1, a7
                  csrrc        a2, 0x340, s10
                  subw         a1, s0, a5
                  c.addi       a6, 31
                  bltu         t3, a3, 2467f
                  c.lui        s4, 8
                  addiw        a3, t0, 1930
                  srl          t5, s5, a3
                  divw         s2, s0, a7
                  c.addi4spn   a3, sp, 848
                  sll          a3, s6, s2
                  fence.i
2467:             nop
                  c.or         a4, a1
                  div          s7, s8, a0
                  remu         s5, s2, s1
                  divu         a0, t0, s9
                  mul          zero, sp, s1
                  addw         t0, zero, t0
                  mulhsu       ra, s11, a4
                  or           zero, s1, t0
                  c.slli       tp, 9
                  c.addiw      a7, -1
                  c.slli       s9, 4
                  c.beqz       a4, 2485f
                  divu         s5, t4, a4
                  c.mv         s3, s5
                  csrrci       s3, 0x340, 8
                  c.subw       a5, a5
                  c.bnez       s0, 2496f
2485:             csrrsi       s11, 0x340, 0
                  sraiw        s0, a3, 6
                  slli         t1, s8, 22
                  srai         tp, zero, 44
                  csrrci       s2, 0x340, 0
                  c.li         a1, -1
                  srai         a2, t2, 56
                  c.bnez       s0, 2493f
2493:             c.li         s2, 23
                  slliw        s2, a7, 5
                  c.addiw      s5, 22
2496:             c.addi16sp   sp, -16
                  csrrsi       t6, 0x340, 0
                  mulh         t3, a2, a7
                  beq          a1, gp, 2519f
                  srai         s8, a6, 61
                  csrrwi       s0, 0x340, 11
                  .4byte 0x00100073 # ebreak
                  beq          s3, a1, 2521f
                  bge          t6, s9, 2514f
                  c.xor        a5, a1
                  bge          a0, s4, 2521f
                  csrrc        sp, 0x340, s3
                  sraiw        a6, a4, 0
                  addiw        ra, a2, -987
                  c.andi       a4, -1
                  c.sub        a3, a0
                  divu         s9, a6, t5
                  c.andi       a1, -1
2514:             blt          s9, s10, 2516f
                  mulh         a4, t2, s9
2516:             c.addi4spn   a1, sp, 176
                  divu         a7, s8, a5
                  srlw         s4, t6, t5
2519:             sraw         a3, t0, a0
                  srlw         s4, s8, a5
2521:             sllw         s0, a7, a5
                  slti         s2, s1, 1003
                  sllw         s8, s9, gp
                  lui          t0, 22007
                  c.or         a1, a0
                  mulhsu       s4, t3, s1
                  and          s3, s3, t1
                  bne          sp, s0, 2546f
                  div          a4, s1, a5
                  blt          s1, a3, 2545f
                  sll          s11, s0, a4
                  auipc        a1, 1010048
                  c.addi       a4, 28
                  srliw        s11, s2, 24
                  divuw        s7, t2, s3
                  c.addi       t0, -1
                  c.slli       sp, 1
                  c.addi16sp   sp, 272
                  c.li         s8, -1
                  lui          tp, 161644
                  sraiw        a1, s0, 5
                  c.bnez       a0, 2558f
                  fence
                  c.nop
2545:             sltu         s10, s2, s3
2546:             beq          a3, a2, 2549f
                  sraw         s4, a2, s9
                  bge          t3, s9, 2553f
2549:             mul          s7, s10, zero
                  c.li         s8, -1
                  sll          a5, s10, a2
                  bne          s11, s10, 2556f
2553:             bltu         t4, s9, 2559f
                  sltu         a1, sp, s1
                  csrrc        t0, 0x340, s4
2556:             rem          s4, t2, a2
                  and          a1, sp, s7
2558:             srliw        s5, a7, 27
2559:             bne          a3, s9, 2572f
                  divu         t6, s10, sp
                  csrrci       s4, 0x340, 21
                  c.or         a3, a5
                  sll          gp, t5, s9
                  lui          s9, 226299
                  lui          s8, 82211
                  remw         t3, s5, t6
                  xori         t6, zero, -1290
                  c.addiw      s5, 10
                  c.srli       a4, 4
                  csrrwi       a7, 0x340, 28
                  srai         gp, t4, 8
2572:             mulw         s4, a7, s10
                  slliw        t2, a6, 4
                  divuw        s4, a3, t1
                  addiw        s4, s3, 842
                  slti         a4, t5, 467
                  c.beqz       a3, 2595f
                  bge          t3, zero, 2585f
                  sllw         a0, a7, ra
                  fence
                  fence.i
                  lui          s2, 248897
                  mulw         ra, a4, a7
                  mulw         zero, s8, tp
2585:             c.nop
                  slli         s11, s0, 47
                  c.add        tp, s10
                  c.addiw      t5, 25
                  c.addi4spn   a5, sp, 128
                  sltu         s5, s10, t5
                  bge          a7, s5, 2606f
                  c.add        s5, t6
                  auipc        tp, 621298
                  c.or         a4, a2
2595:             c.srli       a4, 20
                  slliw        sp, s10, 3
                  fence
                  c.sub        a3, s0
                  c.sub        a2, a3
                  sraw         a1, s11, a4
                  csrrc        s9, 0x340, a1
                  mulh         s3, a7, t0
                  sra          zero, s0, a6
                  remw         s8, s8, a3
                  srliw        t3, s8, 29
2606:             c.xor        s0, a0
                  addw         t3, s7, t0
                  addiw        s8, s3, 1923
                  c.bnez       s0, 2615f
                  c.lui        a5, 12
                  c.addi       t3, -1
                  sllw         s10, s9, s6
                  c.and        a3, a1
                  remu         a5, s1, s6
2615:             srliw        t6, a7, 12
                  csrrs        gp, 0x340, s7
                  remw         s2, gp, s3
                  subw         s2, sp, s8
                  addiw        s11, s0, -412
                  c.nop
                  bltu         ra, gp, 2623f
                  srlw         t3, s9, s6
2623:             divuw        tp, zero, s2
                  c.or         a5, a3
                  nop
                  c.nop
                  bgeu         t6, zero, 2641f
                  bgeu         sp, s0, 2636f
                  nop
                  add          s10, a2, s6
                  slli         a7, a5, 27
                  bgeu         s4, t4, 2638f
                  c.addi4spn   a4, sp, 288
                  fence.i
                  csrrw        s3, 0x340, zero
2636:             c.addw       a3, a3
                  addi         t6, a1, -345
2638:             c.addi4spn   a5, sp, 176
                  c.addiw      s0, 3
                  lui          tp, 827386
2641:             divw         s9, ra, s10
                  lui          tp, 714922
                  slliw        t3, gp, 0
                  blt          t3, a0, 2662f
                  mulh         s4, zero, sp
                  csrrs        a0, 0x340, sp
                  bgeu         t1, a3, 2660f
                  mulhu        s4, s2, s5
                  srl          a6, a7, tp
                  csrrci       a0, 0x340, 0
                  csrrci       a7, 0x340, 7
                  fence
                  c.addiw      a2, -1
                  mulh         zero, a5, t5
                  c.srli       s0, 23
                  .4byte 0x00100073 # ebreak
                  c.srai       a2, 26
                  slli         gp, t1, 28
                  csrrsi       s2, 0x340, 0
2660:             sll          sp, s7, a2
                  c.beqz       a4, 2671f
2662:             slt          tp, t4, s8
                  div          s7, gp, zero
                  slli         a4, a7, 29
                  auipc        s9, 717187
                  c.add        t5, s1
                  fence.i
                  subw         ra, s9, t5
                  srai         s0, s6, 35
                  sll          t3, gp, t0
2671:             bge          s5, t3, 2686f
                  c.beqz       a1, 2676f
                  fence
                  sllw         zero, a4, t2
                  divuw        a1, s3, a2
2676:             c.ebreak;c.nop;
                  slti         a4, zero, 1826
                  addi         a1, a3, 534
                  fence
                  remu         s3, a6, s1
                  mulhsu       t2, a1, s6
                  andi         t3, s5, -1504
                  c.addiw      s9, 31
                  c.lui        gp, 24
                  c.or         s0, a2
2686:             beq          t2, ra, 2688f
                  remw         s2, a0, t2
2688:             sra          zero, s6, ra
                  c.xor        a0, a3
                  mulhsu       s4, zero, a0
                  csrrs        s2, 0x340, t4
                  sub          zero, t6, t3
                  csrrsi       a2, 0x340, 0
                  addi         a0, t4, 212
                  divu         t0, t0, t4
                  beq          zero, a7, 2714f
                  fence
                  c.addi       s3, 8
                  srlw         t6, s2, t4
                  csrrsi       a3, 0x340, 27
                  srlw         a3, zero, s11
                  c.xor        s0, s0
                  c.addiw      t2, -1
                  mulhsu       sp, ra, gp
                  xori         a5, t1, -1735
                  bgeu         t5, s7, 2708f
                  c.addiw      a7, -1
2708:             slli         s0, a3, 44
                  mulhsu       a3, a4, a0
                  c.and        a3, s1
                  c.xor        a5, a1
                  c.beqz       a1, 2717f
                  c.sub        a4, a0
2714:             remuw        s10, t5, t1
                  xor          sp, s5, s11
                  c.xor        a1, a0
2717:             and          t5, a2, a0
                  c.lui        s7, 1
                  or           s2, tp, s5
                  fence.i
                  c.xor        a0, a0
                  subw         a3, t1, s7
                  c.srai       a0, 28
                  csrrc        t2, 0x340, zero
                  nop
                  bgeu         t3, s11, 2741f
                  sltu         s5, s0, s0
                  c.subw       a5, a1
                  c.li         s3, 12
                  srliw        a2, gp, 18
                  sllw         s9, t6, s6
                  c.addi       t2, 6
                  c.li         s11, 17
                  or           t5, a5, s4
                  c.addiw      a2, -1
                  srli         a7, a5, 36
                  sll          t0, s5, t3
                  and          s11, tp, t3
                  divw         t5, a2, a7
                  c.addi16sp   sp, -16
                  addi         s5, zero, 7 #init loop 1 counter
                  nop
                  addi         s0, zero, 6 #init loop 1 limit
                  c.slli       t1, 31
                  addi         t2, s2, -1905
sub_2_78_1_t:     c.andi       a2, 19
                  addi         s5, s5, -5 #update loop 1 counter
                  add          a7, s6, t4
                  subw         t6, s9, s5
                  mul          t3, s6, a5
                  slt          s9, s4, a3
                  c.addiw      a2, 26
                  addi         s4, zero, 10 #init loop 0 counter
                  sltu         s2, s9, t2
                  addi         a4, zero, 9 #init loop 0 limit
                  divuw        sp, t3, sp
sub_2_78_0_t:     slti         a7, t1, 69
                  addi         s4, s4, -7 #update loop 0 counter
                  bgeu         s4, a4, sub_2_78_0_t #branch for loop 0
                  c.mv         a3, s5
                  addw         zero, a1, gp
                  remw         t1, s4, s8
                  andi         zero, gp, -1806
                  sraw         a3, zero, a3
                  remuw        s2, t5, t1
                  divuw        s8, s11, t2
                  bgeu         s5, s0, sub_2_78_1_t #branch for loop 1
                  c.sub        a2, a2
2741:             c.mv         t0, a3
                  bltu         t3, t6, 2745f
                  bgeu         t1, t5, 2763f
                  remw         s7, a3, zero
2745:             csrrsi       s0, 0x340, 28
                  bltu         a0, s4, 2762f
                  sltu         a1, t3, a3
                  xori         t3, a4, -1024
                  remw         ra, s7, a6
                  csrrsi       s11, 0x340, 23
                  bne          a3, s9, 2753f
                  div          a7, s6, a1
2753:             mulw         s11, t5, a0
                  csrrsi       t0, 0x340, 0
                  addiw        gp, s3, 1620
                  mul          tp, a5, t3
                  c.addiw      a2, -1
                  mul          s9, s7, a4
                  srlw         gp, a2, s0
                  slli         s8, t3, 29
                  andi         a6, s2, -1220
2762:             c.ebreak;c.nop;
2763:             srlw         s8, a2, s2
                  xor          a2, s10, a5
                  srliw        a2, a4, 19
                  sltiu        gp, a0, -540
                  c.or         a4, a1
                  subw         t2, t3, t0
                  csrrc        t3, 0x340, a7
                  divw         a3, t3, t0
                  c.addi16sp   sp, -16
                  nop
                  divuw        t5, a4, a7
                  sraw         a6, a7, s2
                  div          s7, s7, a5
                  csrrw        a1, 0x340, s3
                  fence.i
                  sltu         ra, s8, a4
                  c.add        a2, a3
                  sltu         tp, t5, a0
                  c.and        s0, a0
                  xor          a3, s5, t5
                  c.lui        t0, 10
                  srli         a5, tp, 18
                  la           sp, region_0+626 #start riscv_load_store_rand_instr_stream_13
                  sb           s5, 122(sp)
                  sraiw        s4, s7, 30
                  sub          a3, s0, s6
                  xori         t3, a2, 1916
                  sb           s10, 7(sp)
                  sb           s5, -233(sp)
                  c.addi       s0, 9
                  mulhsu       t3, t6, t1
                  srl          t5, s3, a3
                  sltu         t1, a7, s2
                  addiw        t3, a3, 1010
                  addw         t1, t3, s6
                  sra          a3, t1, a7
                  lh           a6, -248(sp)
                  sh           a4, -232(sp)
                  lhu          a3, 50(sp)
                  sh           s2, -234(sp)
                  lb           s7, 126(sp)
                  c.addi       s2, 18
                  lb           s11, 235(sp)
                  lb           a4, -131(sp)
                  sb           t4, -47(sp)
                  sb           sp, -120(sp)
                  rem          tp, s1, t5
                  sb           a0, -204(sp)
                  lbu          a3, -43(sp)
                  lb           a6, -109(sp)
                  rem          t5, a7, a1
                  xori         a1, t6, 264
                  csrrs        a6, 0x340, s1
                  lh           a6, -166(sp)
                  lb           a2, 71(sp)
                  lhu          s11, 24(sp)
                  lbu          s0, 194(sp)
                  c.or         a4, a1
                  lb           a0, 58(sp)
                  c.srai       a4, 30
                  sra          s10, t6, s0
                  lhu          t3, 232(sp)
                  slti         a2, a2, -690
                  sb           t0, 109(sp)
                  auipc        s7, 738653
                  ori          t1, s4, -1716
                  auipc        a5, 585380
                  lbu          s8, 249(sp)
                  xori         zero, a4, 310
                  andi         a4, a1, -413
                  slt          a2, zero, s6
                  remuw        s8, s3, s8
                  lh           s11, -214(sp)
                  sb           s9, -110(sp)
                  sb           a4, 240(sp) #end riscv_load_store_rand_instr_stream_13
                  addi         s2, sp, -1203
                  ori          t6, s1, 377
                  mulw         s3, a7, s4
                  c.addw       a1, s0
                  csrrci       s10, 0x340, 0
                  bgeu         t1, s4, 2792f
                  sltu         t0, s0, s2
2792:             xori         tp, s7, -994
                  lui          t0, 357745
                  c.addi16sp   sp, -16
                  c.subw       a2, a1
                  lui          gp, 690362
                  divuw        a6, gp, s6
                  remw         a4, s1, a7
                  slt          s10, t0, s3
                  c.addw       a3, a3
                  c.and        a5, s1
                  c.mv         s7, s1
                  sll          s9, s5, sp
                  ori          t6, ra, -234
                  remu         ra, tp, a3
                  mulhsu       tp, a0, a7
                  sllw         s5, t6, t4
                  lui          a4, 51864
                  slliw        a3, t0, 14
                  srai         sp, a7, 6
                  c.addi       gp, -1
                  csrrc        zero, 0x340, a7
                  addi         t6, zero, 1195
                  ori          zero, a6, -1821
                  srli         a6, s5, 35
                  divu         s7, s11, s0
                  slti         ra, sp, 417
                  divw         s11, gp, s6
                  mulhu        s5, s4, s7
                  nop
                  sltu         s8, gp, t4
                  csrrsi       gp, 0x340, 0
                  mulhsu       s9, t5, a7
                  fence.i
                  sra          t1, s0, s10
                  c.sub        a3, s1
                  c.beqz       a2, 2836f
                  c.srli       a0, 1
                  sub          t5, t0, tp
                  andi         s7, gp, -1415
                  divuw        a0, a2, s2
                  divu         s8, s9, a0
                  csrrs        tp, 0x340, t0
                  bge          t3, s2, 2848f
                  ori          s8, s5, -1702
2836:             remuw        s0, t3, a1
                  nop
                  c.bnez       a5, 2856f
                  sll          s9, s2, a7
                  c.add        t5, s5
                  mul          a0, s7, s11
                  sraiw        ra, s11, 28
                  c.beqz       a5, 2858f
                  blt          t1, s0, 2856f
                  div          s0, a7, t3
                  blt          s11, t2, 2854f
                  remw         a5, s4, s9
2848:             nop
                  c.addiw      s3, 23
                  bltu         s3, a4, 2858f
                  c.addi16sp   sp, 256
                  sraiw        gp, s0, 28
                  or           s9, sp, a0
2854:             xor          t2, t4, t5
                  c.or         a0, a4
2856:             blt          s3, gp, 2857f
2857:             c.addi       a4, 25
2858:             csrrw        a3, 0x340, sp
                  mulw         s4, t2, s10
                  c.srai       a4, 6
                  c.addi4spn   a1, sp, 352
                  xori         s7, s0, 483
                  bge          a4, s3, 2870f
                  c.srai       a2, 3
                  c.nop
                  mul          s10, t0, s5
                  c.beqz       a1, 2873f
                  c.slli       s4, 17
                  beq          s10, s2, 2884f
2870:             mulhu        t2, a4, t5
                  csrrwi       a4, 0x340, 15
                  mulhsu       s4, t3, a2
2873:             sraiw        a1, s7, 18
                  addw         a1, t3, t4
                  div          t5, sp, tp
                  srai         s7, s11, 1
                  c.srai       s0, 2
                  c.srli       a4, 15
                  c.add        t3, t4
                  c.bnez       a3, 2886f
                  sraiw        s3, a1, 25
                  c.slli       s3, 15
                  c.ebreak;c.nop;
2884:             slli         s4, t6, 57
                  remw         zero, a5, a0
2886:             sllw         s5, t3, s8
                  mulhsu       a4, a6, t1
                  addw         s10, s7, sp
                  sraw         s10, ra, s1
                  slti         gp, t1, 798
                  srai         s5, a1, 50
                  remuw        t3, s2, s5
                  beq          ra, s2, 2906f
                  bgeu         a2, s8, 2898f
                  auipc        a0, 586986
                  c.addi4spn   a2, sp, 880
                  c.srai       a0, 29
2898:             c.bnez       a5, 2913f
                  .4byte 0x00100073 # ebreak
                  slt          s0, a7, a6
                  c.addw       a4, a3
                  xori         t3, a3, -878
                  lui          s2, 135479
                  sllw         s4, t5, t5
                  csrrc        t2, 0x340, s11
2906:             nop
                  fence.i
                  divu         gp, t6, zero
                  sll          zero, a3, s1
                  sra          a7, sp, s1
                  and          t1, t1, a5
                  add          s8, a1, t3
2913:             fence
                  srli         ra, s11, 25
                  c.subw       a0, a5
                  srlw         ra, t1, sp
                  c.li         s9, 11
                  slt          a0, a1, sp
                  c.addiw      t5, -1
                  remuw        tp, sp, a2
                  slti         t5, t1, 1496
                  csrrci       s4, 0x340, 0
                  csrrsi       s7, 0x340, 0
                  c.li         s5, 17
                  bltu         t3, t4, 2928f
                  mul          a7, s10, a6
                  add          s4, s1, s4
2928:             c.bnez       a4, 2930f
                  addw         a1, tp, s1
2930:             c.addi16sp   sp, 16
                  slt          a4, t6, s8
                  and          s9, s2, s10
                  bne          ra, s7, 2948f
                  c.sub        a0, a0
                  addi         t2, s2, -1723
                  beq          t5, t6, 2938f
                  c.addi16sp   sp, -16
2938:             bgeu         s5, a7, 2958f
                  sraw         s8, zero, t4
                  srai         s5, a2, 10
                  .4byte 0x00100073 # ebreak
                  sllw         t5, a6, t0
                  c.slli       a3, 17
                  fence.i
                  fence.i
                  remuw        a0, tp, a1
                  bge          a6, a0, 2956f
2948:             c.lui        t5, 17
                  c.beqz       a0, 2957f
                  csrrci       a1, 0x340, 24
                  remuw        s4, s5, tp
                  csrrci       ra, 0x340, 10
                  bge          sp, s4, 2959f
                  lui          t6, 105669
                  c.subw       a3, a3
2956:             beq          a3, t6, 2962f
2957:             auipc        t3, 275788
2958:             mulhu        s11, s3, a3
2959:             mulhsu       t5, t2, a0
                  bltu         s9, t0, 2978f
                  csrrs        a0, 0x340, t6
2962:             and          s11, a1, sp
                  beq          s2, t0, 2975f
                  remw         a2, sp, ra
                  remuw        t3, s11, a1
                  rem          s11, s2, t5
                  beq          s6, t0, 2980f
                  mulhsu       a4, t5, ra
                  srai         a6, s9, 59
                  .4byte 0x00100073 # ebreak
                  c.srli       a4, 26
                  remuw        t3, a0, tp
                  .4byte 0x00100073 # ebreak
                  slti         s2, sp, 1979
2975:             mulw         a3, t4, s2
                  subw         s9, s9, ra
                  sraw         s8, s0, t0
2978:             c.andi       a0, -1
                  csrrwi       tp, 0x340, 16
2980:             mulw         t6, s5, sp
                  srl          t2, t1, s11
                  xor          a4, t3, s5
                  mulhu        s4, s7, t2
                  subw         a0, s4, a4
                  divu         a3, t1, t6
                  c.andi       s0, -1
                  c.lui        s3, 27
                  csrrs        a5, 0x340, s0
                  subw         tp, a7, a4
                  sltiu        sp, t2, 988
                  csrrw        s3, 0x340, s3
                  csrrwi       s9, 0x340, 4
                  srlw         s8, s3, t3
                  slt          tp, s7, a3
                  c.beqz       a2, 2997f
                  c.andi       s0, 7
2997:             c.nop
                  c.slli       t6, 8
                  divu         s9, sp, a5
                  mulh         t6, s1, a3
                  andi         t2, s2, -121
                  slt          a5, a2, a6
                  srai         a7, sp, 48
                  or           t1, t4, s10
                  ori          s11, a3, -1343
                  nop
                  slliw        tp, t6, 18
                  c.subw       s0, a4
                  c.lui        a7, 3
                  csrrsi       s8, 0x340, 0
                  divuw        t6, t0, s9
                  mulw         s5, s8, t2
                  c.addw       a2, a1
                  c.nop
                  sllw         zero, a0, zero
                  c.andi       a0, -1
                  c.lui        s11, 4
                  c.xor        a4, a2
                  c.or         a5, a0
                  remw         s11, a1, ra
                  slt          t3, s9, tp
                  c.slli       s11, 8
                  srai         a1, s8, 41
                  sub          s9, s0, s6
                  mulhu        s7, a0, s1
                  c.srai       a1, 2
                  c.or         a0, a5
                  sltu         s0, s4, zero
                  .4byte 0x00100073 # ebreak
                  sub          t6, sp, zero
                  srli         a2, a7, 49
                  srlw         s11, a0, s3
                  c.addw       s0, a4
                  c.andi       a3, -1
                  subw         s3, a0, t2
                  c.mv         s10, t5
                  fence.i
                  div          a5, tp, t0
                  mulhsu       a3, t5, s3
                  slt          t1, a2, s4
                  remuw        a4, a1, s2
                  srai         s5, s3, 4
                  sllw         a4, a7, t3
                  srlw         s3, s6, s8
                  remuw        tp, gp, t2
                  sraw         s0, a5, t6
                  rem          t3, a2, t5
                  bge          a0, a0, 3062f
                  c.addw       a0, s1
                  sllw         s3, t2, s5
                  bge          t0, a0, 3069f
                  c.bnez       a1, 3054f
                  slli         s11, s2, 5
3054:             slli         a4, zero, 40
                  sraw         t0, t1, a1
                  subw         s2, t2, a3
                  c.bnez       a1, 3075f
                  csrrsi       s8, 0x340, 0
                  mulh         gp, t6, zero
                  mulw         a7, s6, s1
                  xori         a2, s5, 745
3062:             .4byte 0x00100073 # ebreak
                  addiw        s8, t6, 1415
                  c.and        a3, a2
                  c.addiw      t0, -1
                  slti         s8, s10, 736
                  sltu         s8, ra, a1
                  sraw         a3, zero, gp
3069:             c.ebreak;c.nop;
                  remw         sp, s11, a3
                  csrrci       s8, 0x340, 17
                  srai         a5, a1, 10
                  xor          a4, t4, s5
                  c.sub        a5, a3
3075:             remw         a2, ra, sp
                  c.subw       a3, s1
                  sraw         s11, s4, a5
                  c.andi       a4, 22
                  csrrsi       s10, 0x340, 29
                  slliw        s4, s10, 2
                  auipc        a6, 171544
                  c.subw       a0, s0
                  addiw        zero, t1, -1097
                  addi         s7, t4, 639
                  c.andi       a4, 2
                  addi         t0, t1, 1107
                  c.addi       a6, -1
                  c.subw       a1, s1
                  .4byte 0x00100073 # ebreak
                  addi         a4, s8, -182
                  .4byte 0x00100073 # ebreak
                  .4byte 0x00100073 # ebreak
                  c.andi       a2, 2
                  srliw        a7, a1, 5
                  srl          s11, a0, a1
                  csrrc        t5, 0x340, t3
                  xor          s4, t6, s1
                  mul          s5, s5, t3
                  csrrwi       t0, 0x340, 4
                  c.mv         t6, t3
                  bge          tp, gp, 3111f
                  beq          t0, t2, 3115f
                  slliw        a6, s3, 31
                  sltiu        a4, s8, -607
                  andi         s4, a7, 1971
                  c.sub        a5, a1
                  c.and        a4, a3
                  c.addiw      a2, 17
                  sll          s10, a1, s3
                  srlw         s11, a0, a5
3111:             slti         a5, a7, 493
                  divuw        a2, a6, t1
                  .4byte 0x00100073 # ebreak
                  .4byte 0x00100073 # ebreak
3115:             divu         s8, s8, t3
                  c.addi       t2, -1
                  c.addi       t6, 12
                  divu         t2, s4, a5
                  csrrsi       t2, 0x340, 0
                  c.andi       a1, -1
                  c.andi       a4, 10
                  addw         s2, a3, s10
                  rem          s4, t2, a4
                  slliw        a0, s4, 27
                  c.bnez       a1, 3141f
                  sra          s3, t4, sp
                  fence
                  c.mv         gp, t1
                  c.addi16sp   sp, -16
                  or           s7, a0, t6
                  beq          t2, a5, 3135f
                  srai         s10, t2, 41
                  c.sub        a2, a1
                  divuw        a0, s10, s10
3135:             or           a1, t1, a1
                  nop
                  csrrc        t5, 0x340, a0
                  divu         s3, a4, a5
                  c.addi4spn   a4, sp, 752
                  mulhu        s3, gp, a0
3141:             mulw         s10, ra, s8
                  nop
                  ori          t2, s3, -197
                  mulhu        s8, s10, gp
                  fence
                  bgeu         a5, s10, 3147f
3147:             c.srai       a3, 8
                  bge          s0, s4, 3152f
                  bltu         a3, t0, 3164f
                  c.and        a4, a2
                  remuw        a4, s7, t1
3152:             srai         a1, a0, 16
                  c.srli       a3, 12
                  divuw        a1, s3, s1
                  c.addi16sp   sp, -16
                  mulh         a0, a3, a0
                  c.slli       t3, 4
                  slli         s10, s1, 11
                  c.srli       a5, 15
                  div          s10, s10, a1
                  fence
                  mulw         s2, a3, a1
                  srlw         t0, s9, t6
3164:             nop
                  addi         s4, s6, 1358
                  .4byte 0x00100073 # ebreak
                  mulh         s9, a0, a3
                  subw         a4, a4, t3
                  srl          a1, sp, a6
                  nop
                  c.xor        a2, s1
                  divu         gp, gp, s11
                  bgeu         s2, a6, 3179f
                  sltiu        s7, a6, 1924
                  c.addi4spn   a4, sp, 704
                  c.mv         t3, a5
                  csrrs        gp, 0x340, tp
                  mulhu        a4, t6, zero
3179:             c.addi       s9, 25
                  ori          s11, sp, 1677
                  c.mv         ra, s10
                  auipc        a7, 945878
                  c.or         a3, a1
                  c.ebreak;c.nop;
                  c.slli       s4, 2
                  sra          t1, s5, a3
                  sub          s2, a6, s9
                  c.xor        a1, s0
                  auipc        a7, 857220
                  mul          a1, t3, tp
                  sra          zero, gp, s5
                  andi         gp, s10, -1441
                  addiw        t0, a7, -2021
                  csrrwi       s0, 0x340, 4
                  bge          a4, t6, 3202f
                  sll          a7, s6, ra
                  slli         s8, t3, 18
                  c.addi16sp   sp, 464
                  csrrs        tp, 0x340, a7
                  c.li         t3, 3
                  add          t2, a5, t6
3202:             slli         s2, zero, 16
                  bgeu         a7, t4, 3208f
                  remu         sp, a2, s4
                  remuw        a7, a4, s8
                  c.srli       a5, 19
                  div          a2, a6, s1
3208:             and          s10, sp, s9
                  c.or         a0, a1
                  xor          t5, s2, gp
                  sltiu        a3, a4, 1940
                  c.srai       a0, 21
                  subw         s11, s4, s10
                  slli         t0, gp, 11
                  or           s2, s6, ra
                  srlw         a1, s4, s5
                  div          a3, s3, s3
                  c.li         s8, -1
                  c.nop
                  slli         s8, t3, 51
                  addiw        sp, a7, -1227
                  srli         a4, sp, 25
                  and          s2, s3, a6
                  c.sub        a0, a1
                  c.addw       s0, a4
                  rem          sp, t6, a2
                  beq          t4, s4, 3242f
                  fence
                  csrrw        a3, 0x340, a0
                  and          a2, a7, s2
                  c.srai       a5, 4
                  fence
                  c.lui        t0, 12
                  or           s10, s5, a2
                  mulw         sp, a2, t1
                  add          s4, a1, a6
                  c.addiw      s8, 29
                  xori         zero, ra, -1692
                  c.mv         tp, t1
                  remu         a1, t2, a0
                  mulh         t1, a2, a6
3242:             or           a4, gp, s9
                  srlw         sp, s11, s10
                  srl          s9, gp, t3
                  srli         s2, t1, 16
                  c.addi16sp   sp, 256
                  slli         a1, a5, 27
                  c.ebreak;c.nop;
                  auipc        s2, 56346
                  c.lui        a4, 16
                  srai         s11, t5, 42
                  addw         s9, a7, s0
                  c.srli       a2, 17
                  divw         a1, ra, t4
                  c.xor        a5, a1
                  auipc        tp, 670183
                  c.addi       t5, -1
                  div          a4, a0, zero
                  beq          a3, s3, 3267f
                  c.lui        t3, 1
                  csrrwi       a3, 0x340, 14
                  srliw        s7, a6, 15
                  beq          a4, t4, 3266f
                  ori          t5, ra, -259
                  sllw         a3, sp, a6
3266:             srli         s7, t4, 23
3267:             div          s4, s10, s2
                  divu         sp, t3, s4
                  slli         a1, a6, 46
                  c.xor        a1, a5
                  c.sub        s0, a3
                  c.andi       a5, -1
                  srli         a6, a0, 13
                  slli         ra, s11, 60
                  sltu         t3, s2, s4
                  sraw         a0, s10, a3
                  sra          sp, a7, a7
                  ori          gp, s6, 1940
                  xor          zero, a5, t3
                  c.mv         a1, a2
                  slliw        t3, s3, 8
                  mulh         s5, s8, s1
                  csrrci       a4, 0x340, 15
                  mul          s7, s0, s11
                  mul          a0, s11, t5
                  c.addi       t1, -1
                  slliw        t2, t4, 8
                  srai         a6, zero, 19
                  beq          t6, a0, 3296f
                  rem          t2, s1, zero
                  slt          a0, s8, s6
                  c.andi       a3, 1
                  c.or         a5, s0
                  remw         t2, t1, s3
                  addw         zero, t6, s8
3296:             c.subw       s0, a4
                  addi         a0, s2, 987
                  divw         a5, s5, s3
                  bgeu         gp, t4, 3314f
                  c.or         a1, s1
                  c.li         s0, 20
                  rem          a0, s5, s0
                  xor          t5, tp, t1
                  lui          a4, 240571
                  sraw         tp, t1, t4
                  ori          a1, a5, -1817
                  addiw        s2, s7, 1218
                  c.beqz       s0, 3316f
                  fence
                  bgeu         s1, s9, 3330f
                  c.bnez       a0, 3316f
                  c.slli       t1, 20
                  bltu         a5, a3, 3331f
3314:             .4byte 0x00100073 # ebreak
                  c.or         a0, a3
3316:             remw         sp, s3, t6
                  c.subw       a5, a2
                  c.srli       a3, 31
                  la           s10, region_1+1610 #start load_store_instr_stream_1
                  lhu          s4, -372(s10)
                  sb           s6, -1101(s10)
                  la           t0, region_0+120 #start load_store_instr_stream_0
                  sh           gp, -796(s10)
                  sb           t2, -239(s10)
                  sb           s7, -916(s10)
                  sw           t2, 956(t0)
                  lw           s3, 1492(t0)
                  lb           s3, -569(s10)
                  sb           t0, 1495(t0)
                  lhu          s5, -736(s10)
                  lbu          sp, 363(s10)
                  lh           a0, 394(t0)
                  sb           s9, -57(s10)
                  lb           s8, -533(s10) #end load_store_instr_stream_1
                  lbu          t2, 673(t0) #end load_store_instr_stream_0
                  sltu         s10, s5, gp
                  beq          s11, sp, 3322f
                  addi         t0, s4, 909
3322:             c.nop
                  srai         a6, a0, 12
                  sra          t0, t6, a3
                  c.or         a5, a2
                  remu         a1, a6, t2
                  divw         t3, t0, s9
                  srlw         s11, s5, s9
                  c.or         a5, a4
3330:             blt          s1, a1, 3332f
3331:             andi         t3, a3, 601
3332:             c.or         a2, s1
                  mulhsu       a0, t3, s8
                  mulhsu       t5, s3, s4
                  csrrw        t3, 0x340, tp
                  srai         s9, t3, 14
                  c.bnez       s0, 3350f
                  rem          s0, a5, t6
                  addi         ra, a6, 1371
                  c.add        s9, s11
                  nop
                  lui          a2, 820203
                  sltu         a1, a6, s8
                  c.srai       a4, 19
                  mulhu        t3, t2, s8
                  srl          s4, s9, ra
                  sll          s3, a6, a7
                  c.lui        s5, 2
                  mulhsu       zero, t4, a5
3350:             mulhsu       s4, ra, a7
                  remu         a5, s4, s6
                  sll          a5, sp, t3
                  c.lui        t0, 5
                  c.ebreak;c.nop;
                  or           zero, gp, a4
                  slliw        a5, a4, 24
                  auipc        t2, 718462
                  remuw        s4, s4, gp
                  sll          a0, a4, s0
                  rem          s2, s0, a6
                  slti         a1, a0, -568
                  auipc        t6, 255593
                  fence
                  c.nop
                  subw         a0, s11, s0
                  divw         s11, t5, a3
                  c.srai       a3, 21
                  addw         a6, s5, t3
                  or           t3, a3, t4
                  slli         t1, s9, 39
                  slli         a7, t4, 48
                  divu         a6, s0, t4
                  c.xor        a3, s0
                  c.addw       a1, a5
                  slli         s8, a1, 3
                  slli         s11, t0, 12
                  sltu         s0, s3, s9
                  csrrw        a3, 0x340, t2
                  sra          zero, t3, s6
                  add          a0, ra, a4
                  remw         s2, a7, a2
                  c.subw       a2, s1
                  c.andi       s0, -1
                  c.sub        a1, s0
                  .4byte 0x00100073 # ebreak
                  csrrw        a1, 0x340, s7
                  csrrsi       s2, 0x340, 0
                  csrrsi       a6, 0x340, 0
                  sraiw        s0, s6, 2
                  divu         a1, s4, a6
                  rem          s2, a2, s0
                  c.bnez       a4, 3394f
                  sub          s8, s10, a1
3394:             csrrw        a2, 0x340, a2
                  c.mv         s4, a2
                  bltu         s6, a2, 3400f
                  nop
                  mul          a5, zero, t3
                  csrrwi       a1, 0x340, 17
3400:             srai         gp, sp, 49
                  andi         t2, a3, 1680
                  mulhu        s11, s3, s6
                  csrrw        s0, 0x340, s8
                  srl          sp, s8, s9
                  c.sub        a2, a0
                  xori         t6, s9, 1505
                  csrrci       a0, 0x340, 0
                  c.li         s7, 4
                  addi         s9, zero, -3 #init loop 1 counter
                  remw         ra, s6, a0
                  lui          t0, 737381
                  c.nop
                  fence.i
                  addi         s7, zero, 7 #init loop 1 limit
                  sltu         a3, sp, a7
sub_2_74_1_t:     divw         a5, s11, t4
                  sraw         s5, t2, t0
                  addi         s9, s9, 10 #update loop 1 counter
                  ori          s8, t5, -678
                  c.mv         tp, t6
                  addi         s10, zero, -9 #init loop 0 counter
                  csrrci       gp, 0x340, 23
                  addi         a7, zero, 18 #init loop 0 limit
sub_2_74_0_t:     sltiu        ra, gp, 1026
                  c.or         s0, s0
                  addi         s10, s10, 1 #update loop 0 counter
                  srliw        s3, s6, 8
                  remw         t5, t6, s7
                  c.mv         t6, a6
                  bltu         s10, a7, sub_2_74_0_t #branch for loop 0
                  auipc        tp, 127687
                  csrrsi       t1, 0x340, 0
                  c.addi       t5, 17
                  slt          t3, s11, s2
                  mulhsu       a1, a3, a1
                  bltu         s9, s7, sub_2_74_1_t #branch for loop 1
                  and          t0, s9, sp
                  csrrci       sp, 0x340, 0
                  fence.i
                  addiw        s0, s8, 1669
                  divu         a3, s8, a4
                  and          a5, t6, s9
                  or           s8, gp, a0
                  csrrwi       s9, 0x340, 16
                  divu         s11, s11, s9
                  c.addi16sp   sp, -16
                  c.bnez       s0, 3436f
                  c.addi16sp   sp, 176
                  and          s0, s9, tp
                  c.li         sp, -1
                  c.add        s3, s11
                  c.slli       t3, 13
                  c.xor        a1, a3
                  and          a2, s5, s0
                  c.bnez       a4, 3444f
                  srliw        s7, s1, 24
                  .4byte 0x00100073 # ebreak
                  c.sub        a1, a5
                  csrrs        a0, 0x340, sp
                  mulw         t0, s8, a5
                  srai         s4, s8, 7
                  srl          zero, t4, tp
                  or           sp, s4, t3
                  sltu         t1, t6, t2
3436:             auipc        s8, 837621
                  csrrw        a2, 0x340, ra
                  remu         s4, s0, a6
                  srliw        tp, a3, 3
                  csrrc        a3, 0x340, s10
                  c.slli       t1, 15
                  auipc        zero, 651994
                  c.bnez       a2, 3453f
3444:             addw         a4, a4, t5
                  slliw        s4, s9, 6
                  srli         tp, s8, 0
                  rem          zero, a1, ra
                  bge          t4, a2, 3449f
3449:             csrrsi       t1, 0x340, 0
                  beq          t6, t0, 3465f
                  c.addiw      a0, -1
                  remw         a4, s5, t5
3453:             ori          t0, a1, -641
                  sraw         a0, a5, gp
                  xori         s3, t4, -797
                  c.beqz       a3, 3469f
                  bge          s0, s0, 3471f
                  slti         a1, t6, 111
                  c.add        s10, a6
                  nop
                  sltu         sp, s11, sp
                  c.li         t0, 17
                  addiw        gp, t0, -1538
                  c.subw       a5, s0
3465:             c.add        a1, a2
                  remuw        a5, s7, a3
                  c.li         s3, 2
                  c.addi16sp   sp, -16
3469:             c.addi16sp   sp, 368
                  c.addw       a1, a0
                  fence
                  la           s0, sub_3
                  auipc        a4, 814786
                  addi         s0, s0, -831
                  remuw        ra, ra, ra
                  csrrwi       t5, 0x340, 30
                  xor          s4, s4, s0
                  divu         ra, s9, ra
                  add          a0, s5, s11
                  bgeu         s4, s8, sub_2_j3 #branch to jump instr
                  fence.i
                  srliw        s3, s5, 14
sub_2_j3:         jalr         s5, s0, 831 #jump sub_2 -> sub_3
3471:             csrrw        s2, 0x340, t2
                  c.sub        a5, s0
                  sllw         t6, s0, ra
                  add          t5, gp, s3
                  or           s3, a0, t1
                  c.bnez       a1, 3484f
                  c.beqz       a2, 3493f
                  c.subw       a0, a2
                  c.or         s0, a3
                  addw         t5, s11, t2
                  srliw        s5, a4, 15
                  sraw         t0, a6, s9
                  bgeu         ra, t0, 3489f
3484:             divu         s4, s11, a5
                  sra          s5, s9, a5
                  c.nop
                  mul          t5, s4, t1
                  c.subw       a3, a0
3489:             divw         zero, tp, a2
                  c.beqz       a4, 3496f
                  c.subw       a3, s1
                  nop
                  la           s11, region_1+1850 #start riscv_load_store_rand_instr_stream_2
                  sb           a1, -6(s11)
                  slti         zero, s8, -1361
                  srl          t1, s10, tp
                  addw         s0, t4, a2
                  csrrs        a6, 0x340, a2
                  slli         s8, t1, 13
                  c.add        t5, s2
                  slt          a5, s6, t1
                  c.and        a0, a2
                  lbu          ra, 13(s11)
                  addiw        gp, s6, -1120
                  lhu          a5, -6(s11)
                  lbu          a4, -7(s11)
                  sw           a2, 6(s11)
                  sb           a3, -2(s11)
                  divuw        a5, s11, t3
                  lb           a0, 9(s11)
                  .4byte 0x00100073 # ebreak
                  c.subw       a1, a5
                  lb           s5, 11(s11)
                  srli         a0, ra, 30
                  lhu          t6, -12(s11)
                  sb           s11, 7(s11)
                  c.add        s3, t0
                  lb           t2, -11(s11)
                  div          t5, s8, ra
                  lbu          a6, 3(s11)
                  srl          a1, a6, t3
                  auipc        s8, 534929
                  c.li         s10, -1
                  sra          a5, t3, s6
                  sb           s5, 7(s11)
                  lw           s0, -10(s11)
                  .4byte 0x00100073 # ebreak
                  mulh         s10, zero, gp
                  lb           s8, -5(s11)
                  mulh         s9, s5, s2
                  c.srli       s0, 13
                  subw         t5, s7, t5
                  sb           t6, 5(s11)
                  lb           t3, 5(s11)
                  c.sub        a4, s1
                  sb           sp, 8(s11)
                  ori          t1, s2, -69
                  and          s4, a2, t4
                  lui          s3, 309576
                  mulh         a1, a2, s1
                  lbu          t2, -7(s11)
                  sb           a4, 5(s11)
                  lwu          a4, -2(s11)
                  c.addi16sp   sp, -16
                  sb           t5, -7(s11) #end riscv_load_store_rand_instr_stream_2
3493:             sra          gp, t6, s9
                  c.addi16sp   sp, 352
                  divu         gp, t6, s0
3496:             c.addiw      a2, -1
                  slli         s10, t3, 27
                  mulh         s0, t6, a6
                  .4byte 0x00100073 # ebreak
                  srl          a5, s5, s4
                  divw         s4, a4, t6
                  divuw        tp, gp, tp
                  remuw        t6, t5, s7
                  mul          tp, gp, s5
                  rem          a5, s4, t2
                  c.sub        a3, s0
                  c.mv         sp, s10
                  c.nop
                  srli         sp, s3, 35
                  c.slli       s8, 10
                  slli         s10, a4, 11
                  subw         t1, a0, tp
                  bge          s6, zero, 3528f
                  c.ebreak;c.nop;
                  srlw         s0, ra, s10
                  csrrsi       a2, 0x340, 0
                  c.srli       a0, 18
                  c.beqz       a3, 3533f
                  c.addi16sp   sp, 416
                  la           a4, region_0+1239 #start load_store_instr_stream_1
                  la           a5, region_1+1010 #start load_store_instr_stream_0
                  sb           a0, 28(a4)
                  sb           t2, -56(a5)
                  lb           t1, 36(a4)
                  sh           t6, 55(a4)
                  lhu          s4, 172(a5)
                  lbu          s5, 34(a4)
                  lbu          tp, -205(a5)
                  lhu          t0, 194(a5)
                  lb           ra, 4(a5)
                  sw           s0, -210(a5)
                  lb           t2, 3(a4) #end load_store_instr_stream_1
                  sh           sp, 154(a5) #end load_store_instr_stream_0
                  rem          s4, s3, a4
                  sraw         s9, s7, t3
                  c.addiw      t6, -1
                  c.addw       a4, a2
                  srliw        tp, t4, 9
                  lui          s0, 718036
                  bgeu         a4, t2, 3528f
                  csrrw        a4, 0x340, t3
3528:             c.srli       a3, 14
                  csrrw        t2, 0x340, t2
                  c.sub        a5, a2
                  csrrwi       s2, 0x340, 23
                  bge          s4, gp, 3538f
3533:             subw         zero, t0, s6
                  c.mv         a0, s6
                  slt          t5, a4, s11
                  sraiw        ra, a0, 28
                  or           t5, a3, a7
3538:             xor          tp, a7, s1
                  c.addi       t6, 1
                  c.and        a5, a0
                  divuw        s7, sp, a0
                  andi         t3, s5, 1871
                  srliw        s4, s11, 5
                  sllw         t5, a3, s10
                  slliw        s10, a1, 23
                  and          a0, s9, s0
                  fence.i
                  addw         a4, a7, s5
                  c.or         a4, a0
                  mulw         t5, s7, t1
                  c.addiw      a7, -1
                  andi         s2, s0, -505
                  csrrs        a2, 0x340, s11
                  slti         t0, a7, -568
                  srai         s8, t6, 45
                  divu         s7, s9, a4
                  or           s10, t3, a0
                  subw         s5, t4, s7
                  c.addi16sp   sp, 16
                  remw         t1, a1, a4
                  addiw        t2, sp, 599
                  sll          t2, s9, t6
                  remu         s10, t3, t5
                  bge          a5, t6, 3568f
                  c.ebreak;c.nop;
                  sltu         t6, a5, gp
                  remu         t0, t4, s8
3568:             .4byte 0x00100073 # ebreak
                  csrrci       t0, 0x340, 0
                  srl          s9, t1, t0
                  srai         t6, s3, 41
                  auipc        a6, 629832
                  addiw        s7, t3, -1937
                  andi         a6, a4, -1921
                  bge          t1, a7, 3587f
                  mulhsu       s7, gp, s4
                  mul          zero, s0, s8
                  xori         s7, s0, -1382
                  beq          t5, zero, 3588f
                  srli         gp, s8, 38
                  c.lui        a6, 18
                  c.slli       sp, 19
                  csrrw        s5, 0x340, a6
                  sll          zero, s5, s11
                  bne          a4, gp, 3601f
                  c.ebreak;c.nop;
3587:             srlw         a4, s0, t5
3588:             c.bnez       a1, 3606f
                  c.srai       a2, 26
                  bge          s4, s6, 3598f
                  c.or         a1, a0
                  c.nop
                  mulw         zero, s4, tp
                  beq          ra, a3, 3609f
                  c.addiw      ra, 24
                  csrrw        t5, 0x340, a7
                  bge          t1, s4, 3604f
3598:             divu         a6, gp, t1
                  ori          t3, zero, -615
                  slt          s2, s3, t3
3601:             c.subw       a3, s0
                  andi         a4, a7, -1588
                  addi         ra, a1, -1692
3604:             slt          s5, t6, t5
                  c.andi       a4, -1
3606:             slliw        s9, a4, 29
                  slli         a6, t1, 18
                  c.nop
3609:             c.addi16sp   sp, 32
                  mulhsu       s5, s2, a7
                  remw         s7, s5, s5
                  csrrw        t6, 0x340, s5
                  bltu         s11, s0, 3627f
                  csrrwi       gp, 0x340, 23
                  c.addi4spn   a4, sp, 752
                  csrrci       t6, 0x340, 11
                  c.sub        a5, s1
                  srli         gp, a6, 22
                  c.slli       a0, 9
                  c.add        a3, s4
                  la           s4, region_1+1927 #start load_store_instr_stream_1
                  lbu          s9, -20(s4)
                  la           s11, region_0+1702 #start load_store_instr_stream_0
                  lbu          s5, 5(s11)
                  sb           sp, -1456(s4)
                  lb           t3, -736(s4)
                  lb           t5, -3(s11)
                  lbu          sp, -799(s4)
                  sb           a7, 3(s11)
                  sb           t6, -1756(s4)
                  lbu          a1, 7(s11)
                  lbu          t0, -1604(s4) #end load_store_instr_stream_1
                  lw           s3, 2(s11) #end load_store_instr_stream_0
                  slti         zero, a6, 1351
                  csrrc        s4, 0x340, a2
                  divw         ra, a1, s7
                  bgeu         tp, s8, 3636f
                  mulhsu       s5, t5, s2
                  subw         s8, t0, sp
3627:             sll          t0, zero, s8
                  .4byte 0x00100073 # ebreak
                  sll          t0, s5, gp
                  srl          s5, s5, s7
                  c.beqz       a5, 3646f
                  c.li         t2, -1
                  c.lui        t2, 15
                  csrrw        a6, 0x340, t5
                  c.and        s0, a3
3636:             addiw        t0, t3, 1582
                  addi         s0, a1, -1846
                  c.addi4spn   a2, sp, 448
                  c.srai       a4, 24
                  srl          ra, a2, s3
                  auipc        a2, 347391
                  srliw        ra, s6, 2
                  rem          s3, t4, ra
                  bgeu         s10, a0, 3650f
                  xor          ra, s8, t1
3646:             and          t5, gp, a2
                  subw         s9, s5, a6
                  c.srli       a4, 13
                  bne          gp, a4, 3664f
3650:             addi         a2, t5, 205
                  c.lui        t3, 24
                  .4byte 0x00100073 # ebreak
                  sltu         ra, t2, s11
                  c.addi16sp   sp, 64
                  bne          s5, s9, 3673f
                  xor          s10, s11, a1
                  mul          a2, a1, ra
                  c.slli       a1, 16
                  auipc        gp, 142051
                  slliw        ra, a3, 14
                  or           s0, s6, s5
                  c.ebreak;c.nop;
                  .4byte 0x00100073 # ebreak
3664:             c.addw       a2, a0
                  c.srai       a0, 20
                  c.nop
                  remuw        ra, a5, s10
                  c.addi       sp, 19
                  c.ebreak;c.nop;
                  c.lui        ra, 3
                  bltu         zero, a3, 3672f
3672:             divuw        sp, a6, s0
3673:             mulh         s10, ra, a2
                  c.lui        t6, 12
                  srai         t3, s2, 1
                  c.addi16sp   sp, -16
                  remw         sp, s0, s9
                  .4byte 0x00100073 # ebreak
                  c.xor        a3, a3
                  slliw        s0, s4, 13
                  or           t3, s2, a7
                  c.slli       a5, 30
                  c.mv         s10, a3
                  bne          a7, a4, 3688f
                  c.srai       a4, 4
                  blt          a2, t3, 3701f
                  rem          tp, s1, s3
3688:             c.li         t6, 2
                  c.nop
                  remw         a7, s11, s11
                  xor          t2, a6, s4
                  sllw         a4, s9, s0
                  mulhsu       a5, zero, ra
                  c.xor        a2, a0
                  slliw        gp, t1, 29
                  c.ebreak;c.nop;
                  remw         sp, s6, s1
                  mul          zero, a1, s2
                  slti         t0, s4, -179
                  add          a6, a1, s4
3701:             sub          a7, s4, s8
                  slt          s2, s4, s10
                  mulhu        a1, tp, zero
                  csrrc        s2, 0x340, t1
                  beq          s6, s10, 3723f
                  mul          t5, s7, t0
                  csrrwi       sp, 0x340, 29
                  addw         a5, gp, t3
                  rem          gp, s9, s0
                  sraw         s0, s4, s4
                  addi         a3, t3, -1023
                  remuw        s3, s4, zero
                  slt          t5, t0, sp
                  srlw         s5, ra, s4
                  c.subw       a2, s1
                  sltu         a0, s0, s0
                  divuw        ra, tp, s3
                  nop
                  c.and        a1, a5
                  sllw         s8, gp, tp
                  c.srai       a3, 9
                  bne          s6, s5, 3730f
3723:             mul          tp, s4, s11
                  c.xor        s0, a2
                  csrrwi       s8, 0x340, 14
                  blt          s9, s5, 3728f
                  divuw        s2, sp, t2
3728:             sraiw        ra, a5, 10
                  sraiw        a5, a0, 25
3730:             slli         s4, t1, 44
                  sltu         a1, a5, s4
                  sltiu        s11, s9, -1102
                  remu         a2, s5, t0
                  srl          s3, t6, s3
                  c.and        a1, s1
                  mulh         a2, s2, a7
                  c.addi       s4, 12
                  c.nop
                  rem          s7, s6, a6
                  c.addi16sp   sp, -16
                  c.mv         t3, s11
                  mulw         tp, s10, a4
                  c.lui        a0, 26
                  csrrci       a7, 0x340, 21
                  bgeu         t4, a0, 3750f
                  csrrw        t6, 0x340, a7
                  div          t6, a6, s4
                  c.addw       a5, a2
                  mulhu        a5, a6, sp
3750:             sraiw        s8, t0, 3
                  srl          t1, t4, t2
                  divuw        t1, t5, s3
                  andi         t1, s11, -998
                  c.sub        a3, a0
                  c.srli       a0, 17
                  c.addi16sp   sp, -16
                  .4byte 0x00100073 # ebreak
                  slti         a3, a5, -810
                  c.ebreak;c.nop;
                  srli         a6, s2, 55
                  srai         a5, zero, 4
                  csrrci       t1, 0x340, 0
                  fence.i
                  c.sub        a3, s0
                  divw         a7, t4, a2
                  blt          t3, t0, 3775f
                  remu         a1, a1, a5
                  slliw        t0, a3, 3
                  sraiw        a0, zero, 27
                  c.srli       a3, 4
                  fence.i
                  c.lui        t5, 27
                  c.addi16sp   sp, 304
                  srai         ra, s8, 14
3775:             andi         tp, zero, 1460
                  c.srli       a3, 30
                  beq          t2, t4, 3779f
                  c.srli       a2, 24
3779:             add          s9, a3, a3
                  mul          a4, s1, zero
                  bge          ra, a3, 3783f
                  slti         gp, s7, 858
3783:             slti         a0, s0, 1288
                  c.sub        a4, a1
                  beq          s0, s4, 3788f
                  sra          a4, a1, a0
                  c.addi16sp   sp, -16
3788:             c.andi       a0, 3
                  c.nop
                  remu         a5, a4, s4
                  c.ebreak;c.nop;
                  c.andi       s0, -1
                  srlw         s11, s6, zero
                  sra          t5, s4, a2
                  divw         sp, zero, zero
                  srl          tp, a7, t3
                  and          t1, s10, t4
                  srai         tp, a6, 23
                  mulhsu       s11, a3, a1
                  remu         t6, s3, t5
                  slti         t0, t4, 1864
                  bne          sp, s8, 3815f
                  c.srai       a3, 14
                  and          a3, t0, sp
                  xor          t2, s11, a1
                  csrrc        ra, 0x340, t1
                  bge          a1, s7, 3813f
                  lui          s8, 420857
                  c.addi       a3, 2
                  csrrs        a2, 0x340, s7
                  c.li         s11, 23
                  c.add        a7, s4
3813:             remw         s2, gp, t6
                  mul          ra, tp, t3
3815:             bge          t4, t0, 3825f
                  addw         zero, s11, s2
                  c.addw       a0, s0
                  auipc        a3, 519816
                  csrrs        s11, 0x340, t5
                  c.addi4spn   a5, sp, 992
                  srai         a1, a4, 26
                  div          a3, t1, a5
                  c.or         s0, s0
                  slt          a0, s9, t4
3825:             fence.i
                  divuw        t1, s6, ra
                  c.addi16sp   sp, -16
                  auipc        s11, 33136
                  c.subw       a2, s0
                  divw         s4, a5, s3
                  csrrsi       a6, 0x340, 0
                  andi         s10, t6, -1508
                  slliw        a0, s10, 30
                  mulw         s11, a0, tp
                  csrrc        s7, 0x340, s2
                  c.add        s11, s0
                  srai         s0, t0, 42
                  sraw         s4, t6, a0
                  subw         ra, s11, s1
                  beq          a5, tp, 3846f
                  la           s11, region_1+1686 #start load_store_instr_stream_1
                  lbu          s2, 7(s11)
                  lbu          s5, 8(s11)
                  la           t5, region_0+1215 #start load_store_instr_stream_0
                  lb           a3, -11(s11)
                  lhu          s4, 103(t5)
                  lb           t1, 3(s11)
                  lb           sp, 5(s11)
                  lbu          a0, 26(t5)
                  lw           zero, -10(s11)
                  lh           t2, -213(t5)
                  lh           t3, 12(s11)
                  sb           s5, -14(s11)
                  lbu          s9, -190(t5)
                  lh           zero, -14(s11)
                  lbu          ra, 232(t5)
                  lbu          a3, -2(s11) #end load_store_instr_stream_1
                  lhu          t2, -217(t5) #end load_store_instr_stream_0
                  c.mv         ra, s10
                  srl          s0, s11, t5
                  sraw         a7, s9, s6
                  csrrs        sp, 0x340, ra
                  sraw         a5, ra, gp
3846:             bgeu         s7, s5, 3859f
                  auipc        a1, 952115
                  c.addw       s0, a4
                  xori         zero, t5, -563
                  mulhu        s0, a2, tp
                  c.nop
                  c.ebreak;c.nop;
                  csrrwi       a1, 0x340, 19
                  csrrc        s2, 0x340, a2
                  c.and        a4, a5
                  bgeu         t5, a0, 3860f
                  xori         a7, a1, -2027
                  csrrsi       s2, 0x340, 20
3859:             c.addw       a5, a2
3860:             c.xor        a3, a0
                  sllw         s0, s7, s4
                  srlw         s2, t3, s1
                  sra          zero, a0, s8
                  csrrci       t6, 0x340, 9
                  c.and        a3, a5
                  add          s11, s7, t4
                  csrrc        a7, 0x340, s5
                  remu         sp, t2, a0
                  mulw         t0, s9, tp
                  c.srai       a0, 24
                  fence
                  c.add        t0, s4
                  srliw        s8, a2, 10
                  andi         s2, t1, 1907
                  csrrs        t5, 0x340, s6
                  divw         sp, t0, t3
                  divuw        a2, s10, a7
                  srliw        t6, ra, 2
                  srai         a3, t0, 43
                  c.addi       a1, -1
                  sraw         s4, sp, s11
                  c.lui        s3, 30
                  c.and        a3, a0
                  addiw        s5, a4, -539
                  andi         a7, t4, 1596
                  c.bnez       a4, 3888f
                  csrrwi       t2, 0x340, 21
3888:             slti         a2, sp, -67
                  c.addi4spn   a0, sp, 752
                  fence
                  or           gp, s7, sp
                  c.lui        a4, 17
                  addw         s7, ra, a5
                  sraiw        s8, t6, 8
                  c.andi       a3, -1
                  srlw         a2, t1, s0
                  mul          s10, a3, s8
                  c.lui        t2, 5
                  c.add        s10, s11
                  mulw         s7, s1, s8
                  blt          sp, s2, 3921f
                  srl          sp, gp, tp
                  sra          t0, zero, ra
                  lui          s4, 813877
                  rem          s2, t0, a4
                  remw         a3, t5, s7
                  srli         s11, a3, 62
                  c.subw       a0, a2
                  c.bnez       a3, 3914f
                  c.beqz       s0, 3917f
                  c.ebreak;c.nop;
                  c.addi       tp, 25
                  c.lui        t5, 26
3914:             sltiu        ra, s0, -1317
                  andi         a2, sp, -772
                  srli         sp, s6, 28
3917:             mulw         s7, a7, a6
                  auipc        a7, 58765
                  remuw        gp, s6, ra
                  sraiw        a6, s1, 0
3921:             div          s10, a6, t5
                  c.or         a1, s1
                  sllw         a2, t2, a6
                  srl          a4, s7, t4
                  divu         a7, sp, sp
                  c.ebreak;c.nop;
                  slli         tp, a2, 11
                  xori         s7, s2, -855
                  srl          a7, s0, s2
                  srliw        s11, t6, 21
                  srl          s7, t0, s1
                  add          s2, a2, a3
                  remuw        a0, s7, a3
                  beq          s8, a2, 3942f
                  srl          t2, s5, t4
                  bne          a1, a2, 3950f
                  slli         tp, s6, 59
                  divu         a7, a1, t5
                  mul          gp, s6, t1
                  mulw         ra, s0, s7
                  c.add        a2, a4
3942:             csrrsi       s3, 0x340, 0
                  c.srai       s0, 22
                  remu         a2, a1, a4
                  c.ebreak;c.nop;
                  rem          s8, t1, s6
                  c.lui        tp, 29
                  andi         a3, s5, -697
                  addi         s3, s0, 1634
3950:             remw         a2, a3, ra
                  slt          a2, tp, sp
                  c.li         s4, -1
                  sllw         s5, s8, tp
                  c.bnez       a3, 3960f
                  addiw        s5, sp, 926
                  addi         s9, a7, -1896
                  slti         t6, s1, -524
                  slti         a3, s3, 53
                  csrrw        s11, 0x340, t1
3960:             divu         s4, sp, a7
                  la           sp, region_1+1978 #start riscv_load_store_hazard_instr_stream_10
                  lhu          a7, -1350(sp)
                  lbu          ra, -237(sp)
                  lbu          a4, -237(sp)
                  lb           s5, -237(sp)
                  sb           a7, -237(sp)
                  sb           zero, -237(sp)
                  csrrwi       s10, 0x340, 4
                  lb           s0, -237(sp)
                  lh           s7, -958(sp)
                  lbu          s10, -1517(sp)
                  csrrc        tp, 0x340, s11
                  lb           t1, -1517(sp) #end riscv_load_store_hazard_instr_stream_10
                  beq          s3, tp, 3979f
                  c.bnez       a4, 3964f
                  mulw         s4, s9, a1
3964:             c.slli       t5, 29
                  slliw        s11, gp, 25
                  remu         t5, s0, s7
                  or           t1, a5, a4
                  c.addi       a2, -1
                  divuw        s4, t4, a3
                  c.or         a0, a0
                  beq          t4, s2, 3986f
                  addw         a5, tp, gp
                  csrrwi       s0, 0x340, 14
                  csrrci       t6, 0x340, 0
                  c.and        a0, a1
                  sltiu        sp, s1, 1570
                  srai         a6, a3, 24
                  c.slli       a0, 29
3979:             addiw        s8, s10, -1853
                  sll          s10, a7, s3
                  c.addi16sp   sp, -16
                  c.add        s10, s10
                  mulhsu       t5, gp, s2
                  lui          s2, 306541
                  remuw        tp, a0, a2
3986:             remw         a7, s10, t5
                  c.addi       ra, 29
                  beq          t4, t6, 4006f
                  mulhu        t1, a4, s10
                  srai         tp, s5, 54
                  ori          t5, zero, 898
                  divu         a1, s6, sp
                  addi         s5, t2, -1107
                  c.addi4spn   a5, sp, 64
                  csrrc        a5, 0x340, a5
                  mulhu        a0, s2, t0
                  sra          t6, t3, sp
                  remuw        a2, a7, zero
                  sltiu        a6, a3, -1415
                  csrrc        sp, 0x340, s6
                  srl          s2, s3, a2
                  c.lui        a5, 7
                  slli         a5, a6, 42
                  remuw        t5, a4, s0
                  c.addiw      t1, -1
4006:             divu         t5, s10, s2
                  andi         s10, tp, -913
                  srai         s9, zero, 63
                  andi         a7, s0, 509
                  add          s4, a5, tp
                  slt          s8, s2, s0
                  srai         a3, ra, 33
                  c.add        t5, s1
                  or           t2, tp, s10
                  ori          s8, a6, 2029
                  mulw         a0, s6, t6
                  sltu         t0, gp, t0
                  blt          a5, gp, 4028f
                  csrrw        s3, 0x340, s6
                  csrrci       a6, 0x340, 0
                  c.nop
                  csrrc        s9, 0x340, a3
                  csrrsi       s8, 0x340, 0
                  blt          a3, s11, 4030f
                  c.addiw      a2, 20
                  .4byte 0x00100073 # ebreak
                  c.srai       s0, 17
4028:             c.srai       a0, 14
                  divuw        s11, t5, t2
4030:             mulhsu       s8, t4, t6
                  sltu         s8, a6, s7
                  remuw        s10, s8, gp
                  slliw        s10, zero, 26
                  fence
                  xor          t3, s7, tp
                  sltu         t0, s8, a1
                  c.bnez       s0, 4041f
                  xori         s9, t1, 1531
                  lui          s4, 592675
                  xori         s9, a0, 1670
4041:             c.srai       a2, 20
                  c.and        s0, a0
                  bgeu         a6, s1, 4049f
                  c.mv         t2, s4
                  srli         s0, a1, 62
                  c.addi4spn   a2, sp, 896
                  addiw        s7, sp, -581
                  c.add        t0, s4
4049:             sraiw        sp, t5, 0
                  csrrc        a5, 0x340, a6
                  beq          gp, t1, 4066f
                  csrrci       s9, 0x340, 0
                  c.addi       a3, -1
                  c.and        s0, a5
                  divu         a0, a5, t4
                  c.slli       s3, 13
                  sraw         a6, zero, a0
                  sra          s10, a6, s10
                  slli         a2, t1, 34
                  c.bnez       a3, 4068f
                  andi         zero, s11, -1809
                  remuw        s0, a3, s4
                  remuw        s7, t5, s9
                  blt          ra, s5, 4076f
                  xori         s7, gp, -1956
4066:             c.andi       s0, 3
                  c.mv         a0, t6
4068:             srai         s9, s9, 3
                  c.addi4spn   s0, sp, 160
                  sltiu        zero, t2, -478
                  div          t3, zero, t5
                  sltiu        a7, zero, -1765
                  fence.i
                  srlw         a5, gp, zero
                  addiw        a7, gp, -1914
4076:             sltu         a7, s0, s3
                  sraw         s0, ra, s1
                  sra          zero, t1, t2
                  c.li         s11, -1
                  addiw        tp, tp, 1985
                  c.sub        a4, a4
                  c.or         a4, a0
                  c.andi       a4, -1
                  c.xor        s0, a1
                  srl          a5, a5, ra
                  addw         t2, tp, s11
                  addi         s5, s2, -1868
                  c.lui        t1, 2
                  mul          s4, s7, s8
                  sra          t0, s5, s1
                  .4byte 0x00100073 # ebreak
                  divw         t6, a7, a0
                  add          sp, s11, t0
                  slti         s10, a2, 1524
                  divuw        a2, t2, a5
                  subw         a7, a0, t2
                  csrrw        s9, 0x340, s0
                  bgeu         a5, sp, 4102f
                  divw         s7, a6, a4
                  sra          a3, a0, s3
                  mulw         a6, sp, s3
4102:             addw         s11, t5, a3
                  c.srai       a2, 25
                  mul          sp, s3, s2
                  nop
                  mul          zero, s9, s10
                  bgeu         ra, gp, 4109f
                  srli         t5, sp, 20
4109:             slt          t3, s0, ra
                  divw         t0, a0, s1
                  xor          sp, ra, t1
                  c.slli       s11, 24
                  beq          s2, t5, 4126f
                  mulhu        s2, sp, s1
                  csrrci       tp, 0x340, 0
                  addi         a5, ra, -1056
                  c.addi4spn   s0, sp, 80
                  srl          s4, a1, s8
                  mulw         ra, sp, t1
                  addiw        tp, gp, 1794
                  sraiw        a0, s5, 8
                  divw         a4, s0, s5
                  c.lui        s5, 27
                  lui          tp, 946191
                  bltu         t2, tp, 4145f
4126:             remuw        sp, ra, t3
                  bne          t3, a2, 4129f
                  subw         t0, s10, gp
4129:             sub          s10, a0, gp
                  c.and        s0, a4
                  c.and        s0, a4
                  srlw         s3, t3, s8
                  addiw        a5, s3, -308
                  mulhsu       t1, ra, s2
                  nop
                  mul          t0, t4, s1
                  or           t2, a5, a2
                  remu         a2, ra, t5
                  sra          a1, s6, s9
                  auipc        zero, 508480
                  srai         t1, t3, 44
                  c.nop
                  c.addw       a1, a2
                  sraiw        a5, t1, 4
4145:             srli         zero, t1, 16
                  c.beqz       a1, 4162f
                  fence.i
                  c.li         s3, -1
                  slliw        s8, s11, 28
                  c.addw       a5, a0
                  slti         s8, s11, -1828
                  c.li         t1, -1
                  addiw        t5, s4, 1955
                  addw         s8, s0, a7
                  sltiu        a3, s7, 487
                  slt          s10, s6, s6
                  mul          t1, s6, s9
                  csrrwi       t5, 0x340, 3
                  slli         s9, sp, 51
                  c.or         a1, a1
                  sllw         s3, t0, t1
4162:             andi         t1, s5, 439
                  csrrc        s2, 0x340, gp
                  auipc        s9, 94585
                  rem          s10, s9, a7
                  rem          a7, a6, a0
                  c.bnez       a4, 4176f
                  divu         t2, s6, ra
                  subw         a2, a7, s6
                  remw         t2, t3, t4
                  slliw        a6, gp, 28
                  sltu         t1, s11, s3
                  c.subw       a3, a3
                  mulhsu       s10, a7, a4
                  subw         s8, s8, sp
4176:             srliw        a0, t2, 5
                  srliw        s10, s2, 28
                  div          t0, s4, t0
                  sll          t0, s2, a2
                  csrrs        a1, 0x340, t0
                  mulhu        t6, t6, t1
                  sltu         s5, s10, sp
                  bge          a6, a7, 4184f
4184:             rem          s7, a7, a0
                  xori         sp, t3, 1369
                  mulhu        a5, s8, t6
                  c.or         a1, s1
                  c.nop
                  csrrc        s2, 0x340, a0
                  c.bnez       a4, 4192f
                  add          t3, a0, gp
4192:             csrrsi       s10, 0x340, 0
                  sltiu        s10, s6, -874
                  addi         ra, a7, 1083
                  srlw         s4, a4, t4
                  c.subw       a4, a4
                  srai         s0, s1, 2
                  remw         s4, a4, s8
                  sra          a2, t2, t6
                  c.andi       a2, 21
                  c.nop
                  mulw         a6, tp, a6
                  slli         s11, s7, 29
                  nop
                  bgeu         s3, a4, 4208f
                  mulh         a7, gp, s5
                  srli         sp, a7, 34
4208:             c.srli       a1, 31
                  c.srli       s0, 26
                  c.lui        s11, 1
                  csrrsi       a2, 0x340, 9
                  or           a5, s3, t3
                  c.andi       a4, -1
                  csrrsi       a3, 0x340, 18
                  csrrsi       a5, 0x340, 0
                  c.srli       a4, 30
                  fence.i
                  csrrsi       a4, 0x340, 28
                  mulw         s10, t1, t6
                  .4byte 0x00100073 # ebreak
                  slti         t0, s3, -1230
                  bgeu         a0, a6, 4237f
                  sraiw        sp, t3, 1
                  mulhu        t6, gp, s0
                  bne          gp, sp, 4238f
                  srl          t6, a1, s9
                  la           sp, region_1+376 #start riscv_load_store_hazard_instr_stream_15
                  sb           s3, 33(sp)
                  lbu          a5, 33(sp)
                  lb           ra, 33(sp)
                  sb           a4, 33(sp)
                  sb           sp, 33(sp)
                  sb           t5, 33(sp)
                  sb           sp, 33(sp)
                  lbu          s10, 33(sp)
                  sb           t5, 33(sp)
                  sb           t4, 33(sp)
                  srliw        a0, t5, 22
                  lb           a2, 33(sp)
                  c.or         a0, a4
                  lbu          zero, 33(sp)
                  c.lui        a6, 30
                  remu         t0, a0, s7
                  sb           s11, 33(sp)
                  lbu          s0, 33(sp) #end riscv_load_store_hazard_instr_stream_15
                  auipc        a3, 624038
                  c.add        a5, t4
                  c.ebreak;c.nop;
                  div          t2, s8, tp
                  c.subw       a0, a5
                  bltu         t4, s4, 4247f
                  ori          s11, t0, 4
                  add          s3, s4, s6
                  bgeu         s10, s0, 4253f
                  divw         s0, t2, s0
4237:             .4byte 0x00100073 # ebreak
4238:             divw         a3, a2, a0
                  sra          s0, s6, a6
                  or           t0, s4, s0
                  rem          s9, tp, s11
                  sllw         t5, a6, t1
                  rem          t0, t2, s8
                  beq          a7, s0, 4262f
                  sltiu        s10, s8, 1109
                  sraw         t2, t6, s9
4247:             srai         s4, t1, 24
                  addi         s7, s9, -228
                  sraiw        s2, s3, 11
                  mulhsu       t5, s4, a4
                  mulh         s10, a0, a4
                  csrrc        s3, 0x340, s10
4253:             mulh         s11, t4, s6
                  c.andi       a0, 25
                  addiw        a7, s7, -126
                  addi         t5, t5, -1563
                  divu         t6, s10, t1
                  ori          ra, s6, -897
                  c.xor        a1, a0
                  slli         ra, sp, 1
                  bge          s9, sp, 4276f
4262:             c.srai       a2, 20
                  xori         t0, s2, 398
                  sra          a2, t0, s0
                  div          tp, s4, a4
                  slliw        s7, t6, 14
                  remu         a5, zero, a1
                  c.xor        a2, a1
                  div          s9, s3, a1
                  or           t5, s3, t1
                  ori          t6, a3, -978
                  c.addi16sp   sp, 496
                  or           s0, tp, t5
                  addw         a7, s5, a7
                  c.slli       s7, 19
4276:             srl          tp, t6, s2
                  xori         s10, a0, 620
                  c.andi       a2, -1
                  fence
                  mul          a0, a1, gp
                  andi         t3, a3, 1219
                  c.sub        a0, a5
                  sub          s10, s1, s7
                  sraw         zero, t1, s9
                  c.addi       s5, 17
                  c.slli       s7, 11
                  c.srli       a4, 29
                  c.subw       a2, a1
                  c.or         a2, a3
                  c.srli       a3, 30
                  auipc        tp, 119396
                  csrrw        a6, 0x340, s7
                  srliw        t2, s6, 11
                  srlw         a2, a7, s8
                  c.subw       a3, a0
                  mulh         gp, s9, a4
                  divuw        s8, a1, a5
                  c.subw       a0, a5
                  remw         ra, t0, s4
                  addw         s10, a6, t1
                  csrrs        s8, 0x340, s5
                  divuw        s0, t4, gp
                  bne          t0, s11, 4315f
                  sltu         zero, tp, s11
                  add          sp, t1, a2
                  csrrw        s2, 0x340, s7
                  mulh         a3, s2, a7
                  c.srai       a3, 18
                  srliw        s7, s7, 26
                  c.and        a2, a4
                  sll          a4, a7, a5
                  mulhsu       a7, a1, t0
                  csrrc        t6, 0x340, s2
                  srl          a4, s7, a4
4315:             mulh         s3, zero, s1
                  srai         s8, ra, 44
                  sltu         t0, a2, a0
                  c.addi       s10, 12
                  c.addi4spn   a1, sp, 304
                  c.addi4spn   a5, sp, 544
                  bgeu         ra, s8, 4339f
                  or           t0, s10, s6
                  c.li         s4, -1
                  sll          s9, s9, t1
                  xori         sp, tp, -1101
                  mulhu        s11, ra, t4
                  srliw        zero, s7, 31
                  lui          a4, 198395
                  csrrc        t0, 0x340, s8
                  sllw         a0, s5, s7
                  slliw        s11, tp, 27
                  fence.i
                  c.andi       a4, 26
                  sllw         t5, s3, zero
                  remuw        s5, t4, a6
                  or           a7, t2, t6
                  remu         a5, a4, t2
                  divuw        a1, t4, a7
4339:             addw         ra, s11, a5
                  slli         t1, t4, 61
                  c.srai       a5, 12
                  bltu         s5, s11, 4350f
                  mul          a3, sp, gp
                  mulhsu       s9, t5, a2
                  and          a3, a6, zero
                  addi         a5, s1, -1604
                  rem          s9, a0, t4
                  mul          s11, s1, a4
                  c.ebreak;c.nop;
4350:             andi         s4, s7, 335
                  blt          a2, a7, 4364f
                  sll          tp, a2, tp
                  remuw        s0, gp, t4
                  c.nop
                  c.subw       a1, a4
                  c.srai       a2, 11
                  addw         a0, s3, s5
                  csrrsi       a7, 0x340, 17
                  sltiu        a2, s5, 323
                  sub          s4, s3, zero
                  blt          t5, t0, 4374f
                  div          s2, a5, t2
                  c.xor        s0, s0
4364:             c.slli       t5, 20
                  csrrci       t6, 0x340, 0
                  remuw        gp, a6, t3
                  c.ebreak;c.nop;
                  fence
                  la           sp, region_1+190 #start riscv_hazard_instr_stream_12
                  mul          s2, s0, s2
                  lbu          gp, 315(sp)
                  lbu          gp, 653(sp)
                  lb           gp, -124(sp)
                  mulh         s0, a4, a7
                  lb           t2, 499(sp)
                  lh           a7, 1116(sp)
                  slt          a7, a4, a4
                  c.addw       s0, s0
                  remw         a4, s2, s2
                  lhu          s0, 944(sp)
                  sltu         s0, s2, s0
                  lb           a4, 871(sp)
                  sb           s0, -79(sp)
                  mul          a4, t2, s2
                  remuw        s2, a7, t2
                  div          gp, s2, s0
                  addiw        s2, s0, -107
                  c.add        gp, a7
                  lb           s2, 1590(sp)
                  lbu          s0, 1779(sp) #end riscv_hazard_instr_stream_12
                  divw         s0, s8, a4
                  slliw        t2, s10, 0
                  auipc        s11, 864675
                  c.bnez       a4, 4373f
4373:             remw         s10, t2, s1
4374:             c.add        ra, a6
                  sraiw        t3, t3, 28
                  ld           s5, 8(t4)
                  sraiw        tp, s4, 14
                  addi         t4, t4, 32
                  srli         t6, a4, 8
7716:             addi x15, x21, 1
7716:             jalr x15, x15, 0
sub_1:            addi         t4, t4, -64
                  or           a5, s0, a7
                  c.addi       t3, -1
                  mulh         a2, t1, s4
                  c.li         s3, 31
                  slti         t6, s9, -1312
                  sd           s5, 8(t4)
                  and          tp, zero, a0
                  divuw        s9, gp, s9
                  csrrwi       t2, 0x340, 27
                  c.lui        a2, 19
                  bge          s3, t1, sub_1_j2 #branch to jump instr
                  c.addi4spn   a5, sp, 656
                  c.addi       a1, 7
                  div          a1, s0, a0
                  c.addi4spn   a4, sp, 64
                  srlw         s11, a4, s5
                  xor          ra, s9, s3
                  c.addiw      a6, -1
sub_1_j2:         jal          s5, sub_2 #jump sub_1 -> sub_2
                  mulw         t2, s11, a7
                  bltu         t3, t1, 14f
                  srli         s9, ra, 32
                  srl          gp, t2, a2
                  slti         a1, s11, 604
                  c.srai       a0, 5
                  c.and        a4, s0
                  andi         tp, s7, 682
                  csrrw        s11, 0x340, s9
                  csrrwi       a7, 0x340, 29
                  lui          t0, 786115
                  bgeu         a6, ra, 16f
                  mulw         ra, a5, t1
                  bne          s9, t5, 23f
14:               c.xor        a0, a3
                  slli         t2, t1, 17
16:               c.li         a1, 22
                  remu         t2, a1, s4
                  xori         a1, t4, -13
                  mulhu        sp, a7, s3
                  csrrc        tp, 0x340, tp
                  bltu         s10, s2, 30f
                  and          t6, a2, t0
23:               addi         ra, gp, -974
                  and          s4, s5, s1
                  csrrw        s4, 0x340, a2
                  remuw        a1, a2, ra
                  srli         t5, sp, 1
                  csrrw        s9, 0x340, s6
                  csrrci       t6, 0x340, 2
30:               csrrwi       s9, 0x340, 4
                  ld           s5, 8(t4)
                  sllw         a5, s7, t4
                  addi         t4, t4, 64
                  fence
                  c.xor        a5, a3
                  c.subw       a0, a5
57:               addi x25, x21, 0
57:               c.jalr x25
sub_3:            addi         t4, t4, -16
                  slli         s2, t6, 15
                  sd           s5, 8(t4)
                  c.andi       a4, 15
                  csrrci       t3, 0x340, 0
sub_3_6:          jal          s5, 8f
0:                c.j          16f
1:                c.j          17f
2:                c.j          1b
3:                jal          ra, 4f
4:                c.j          9f
5:                jal          t3, 2b
6:                jal          ra, 11f
7:                c.j          23f
8:                c.j          14f
9:                jal          s11, 20f
10:               c.j          21f
11:               jal          ra, 3b
12:               c.j          6b
13:               c.j          10b
14:               c.j          19f
15:               jal          ra, 7b
16:               jal          ra, 5b
17:               jal          tp, 18f
18:               c.j          15b
19:               jal          a6, 0b
20:               c.j          22f
21:               c.j          24f
22:               jal          ra, 13b
23:               c.j          12b
24:               mulhu        a6, s10, s2
                  la           sp, region_0+67 #start riscv_hazard_instr_stream_3
                  sllw         t2, gp, t5
                  mulh         s3, gp, a2
                  sb           gp, 1727(sp)
                  sb           s3, 709(sp)
                  lhu          gp, 925(sp)
                  lwu          s3, -51(sp)
                  c.slli       t5, 17
                  sh           gp, 655(sp)
                  lbu          ra, 1881(sp)
                  slliw        a2, s3, 14
                  lbu          ra, -38(sp)
                  srl          a2, ra, t5
                  c.addiw      ra, 21
                  lb           gp, 712(sp)
                  mulhu        t2, a2, s3
                  sb           a2, 1239(sp)
                  csrrci       ra, 0x340, 19
                  lwu          a2, 941(sp)
                  lbu          gp, 1800(sp)
                  lh           ra, 1703(sp)
                  or           ra, ra, gp
                  lw           t5, 277(sp)
                  c.lui        a2, 31
                  c.li         t5, 16
                  remuw        s3, gp, t5
                  lhu          ra, 1057(sp)
                  sh           t2, 1091(sp)
                  sb           t2, 1724(sp)
                  sb           s3, 418(sp)
                  mulhu        ra, s3, s3
                  sh           t5, 1753(sp)
                  sraw         ra, ra, t5
                  srl          a2, t5, gp
                  .4byte 0x00100073 # ebreak
                  c.addw       a2, a2
                  lh           a2, -67(sp)
                  lbu          a2, 1294(sp)
                  sw           t5, 1381(sp)
                  c.add        t5, t2
                  c.addi       t2, 1
                  lhu          t5, 467(sp) #end riscv_hazard_instr_stream_3
                  la           s7, region_1+871 #start load_store_instr_stream_1
                  la           t5, region_1+1346 #start load_store_instr_stream_2
                  lb           gp, -12(s7)
                  la           s5, region_1+765 #start load_store_instr_stream_0
                  sb           a2, 3(s7)
                  lb           s11, -60(t5)
                  sb           s7, -10(s7)
                  lbu          a4, 14(t5)
                  la           s2, region_1+1364 #start load_store_instr_stream_3
                  lbu          gp, -16(s5)
                  lh           t0, -7(s7)
                  lb           t1, -1(t5)
                  lb           s4, 15(s5)
                  sd           t5, 12(s2)
                  sb           a0, 16(s5)
                  lh           s10, 2(s2)
                  lhu          a0, 5(s7)
                  sb           t2, -12(s2)
                  lb           t2, -5(s2)
                  lbu          t3, 10(s5)
                  lhu          tp, -28(t5)
                  sb           s3, 8(s7)
                  lbu          zero, -14(s5)
                  lb           a1, 7(t5)
                  lb           a7, 51(t5)
                  sh           a1, -1(s5)
                  lbu          a1, 23(t5)
                  lbu          gp, 15(s7)
                  sb           t1, 4(s5)
                  lhu          tp, 16(s2)
                  sb           tp, -6(s7) #end load_store_instr_stream_1
                  lbu          s8, -45(t5)
                  lbu          a6, 20(t5) #end load_store_instr_stream_2
                  sb           s5, 8(s2) #end load_store_instr_stream_3
                  sb           ra, -2(s5)
                  lbu          a0, 6(s5) #end load_store_instr_stream_0
                  la           a5, region_1+213 #start load_store_instr_stream_1
                  lb           a7, -116(a5)
                  la           sp, region_1+1143 #start load_store_instr_stream_0
                  lwu          s0, 51(a5)
                  lb           a4, -28(sp)
                  lh           a1, 171(sp)
                  lb           a0, 204(a5)
                  sb           a1, 174(a5)
                  lb           s5, 44(sp)
                  lb           t3, 174(a5) #end load_store_instr_stream_1
                  lbu          s0, -190(sp)
                  lbu          a6, 96(sp) #end load_store_instr_stream_0
                  la           s10, region_1+1541 #start load_store_instr_stream_1
                  la           a0, region_0+221 #start load_store_instr_stream_0
                  lb           sp, 82(a0)
                  sh           tp, -107(a0)
                  sb           a7, -251(s10)
                  lbu          t5, -1088(s10)
                  lbu          a7, 183(a0)
                  lbu          a5, -1182(s10)
                  sd           s6, -557(s10)
                  lb           s11, 242(a0)
                  ld           a4, 363(s10)
                  sb           t3, -892(s10)
                  sb           t1, 148(a0)
                  lh           a6, 261(s10)
                  lb           a5, 86(a0)
                  lhu          a1, -235(s10)
                  lhu          s8, 399(s10)
                  sb           a4, -1250(s10) #end load_store_instr_stream_1
                  lb           t1, -18(a0) #end load_store_instr_stream_0
                  la           t5, region_1+36 #start riscv_load_store_hazard_instr_stream_2
                  mulhu        sp, t0, a7
                  sw           s8, -8(t5)
                  lw           s8, -8(t5)
                  sb           s7, -8(t5)
                  mulhu        a3, t3, sp
                  lh           a0, -8(t5)
                  lb           a5, -1(t5)
                  sb           s2, -1(t5)
                  lbu          a2, -1(t5)
                  sub          a7, a7, t6
                  lhu          s8, 14(t5)
                  sb           sp, 14(t5)
                  lbu          a2, -13(t5)
                  sb           t2, -13(t5)
                  sltu         ra, gp, s9
                  divw         a6, s10, t5
                  sb           s10, -13(t5) #end riscv_load_store_hazard_instr_stream_2
                  la           s4, region_0+156 #start riscv_hazard_instr_stream_0
                  ld           s2, 116(s4)
                  lb           t3, 72(s4)
                  lb           tp, 111(s4)
                  divu         a7, s2, s3
                  sh           s2, 68(s4)
                  c.subw       a3, a3
                  sb           tp, 180(s4)
                  slt          s2, t3, t3
                  sltu         t3, tp, t3
                  xori         t3, s3, -1256
                  xori         a3, tp, -883
                  lbu          tp, -17(s4)
                  sb           a7, -3(s4)
                  fence.i
                  addiw        tp, a7, -933
                  c.add        t3, s3
                  lb           a7, 233(s4)
                  nop
                  c.lui        s3, 6
                  lbu          t3, -123(s4)
                  lb           t3, 71(s4)
                  csrrsi       tp, 0x340, 0
                  lw           s2, -12(s4)
                  mul          s3, a7, a7
                  slt          a7, a7, t3
                  lbu          t3, -64(s4)
                  lh           tp, 110(s4)
                  c.andi       a3, -1
                  csrrwi       s2, 0x340, 3
                  c.andi       a3, 18
                  sllw         tp, s3, tp
                  lw           tp, -100(s4)
                  and          tp, a7, tp
                  lhu          a3, 52(s4)
                  ori          a3, a3, -1268
                  sh           s3, 4(s4)
                  sb           a3, 235(s4)
                  lb           s3, -138(s4)
                  lbu          tp, -46(s4)
                  fence.i
                  lb           a3, 165(s4)
                  sb           a3, -93(s4) #end riscv_hazard_instr_stream_0
                  la           s5, region_0+1653 #start riscv_load_store_rand_instr_stream_3
                  lb           s3, 112(s5)
                  rem          s10, s3, s6
                  sraiw        s0, s4, 28
                  c.add        s9, s2
                  add          t0, ra, a2
                  rem          s9, gp, s4
                  addi         s10, a5, -1042
                  addi         t0, s6, 1246
                  csrrwi       t1, 0x340, 1
                  csrrc        s11, 0x340, s8
                  lb           sp, 55(s5)
                  lw           zero, -45(s5)
                  lui          s0, 461515
                  srli         gp, t3, 3
                  csrrc        a6, 0x340, t6
                  srl          s4, t2, s9
                  addiw        a2, t3, -609
                  divw         zero, t3, t3
                  fence
                  subw         t6, a5, s8
                  addw         sp, s9, s5
                  or           s7, s7, s2
                  c.slli       t2, 4
                  csrrsi       ra, 0x340, 21
                  lbu          s9, -170(s5)
                  lbu          sp, -54(s5)
                  srai         t3, zero, 32
                  xor          s7, s7, s9
                  auipc        gp, 310976
                  c.addi16sp   sp, 192
                  lhu          s11, -127(s5)
                  lbu          a0, -80(s5)
                  sb           t3, -192(s5)
                  srli         t5, ra, 53
                  lb           tp, -81(s5)
                  sb           t3, 134(s5)
                  sb           a5, 225(s5) #end riscv_load_store_rand_instr_stream_3
sub_3_8:          jal          s5, 20f
0:                jal          a1, 16f
1:                c.j          21f
2:                c.j          13f
3:                jal          a5, 12f
4:                c.j          17f
5:                jal          ra, 18f
6:                c.j          14f
7:                jal          ra, 1b
8:                jal          ra, 19f
9:                c.j          2b
10:               jal          t1, 9b
11:               c.j          6b
12:               jal          ra, 7b
13:               c.j          5b
14:               jal          ra, 0b
15:               c.j          10b
16:               jal          sp, 15b
17:               jal          t5, 8b
18:               jal          ra, 3b
19:               jal          ra, 11b
20:               jal          ra, 4b
21:               mul          t1, gp, a6
                  la           a3, region_1+1433 #start riscv_load_store_rand_instr_stream_1
                  lb           t2, 35(a3)
                  slliw        a0, a3, 1
                  remuw        zero, ra, s10
                  c.and        a5, a2
                  .4byte 0x00100073 # ebreak
                  lb           a6, -22(a3)
                  divu         t5, s8, a7
                  remw         a2, s1, a4
                  xori         s4, sp, -1119
                  mulhu        tp, s1, gp
                  lw           s9, -5(a3)
                  lb           a2, 29(a3)
                  andi         s10, s3, -2032
                  lbu          s0, 6(a3)
                  lwu          s3, 39(a3)
                  c.slli       ra, 27
                  sb           s6, 41(a3)
                  sraiw        s9, s1, 14
                  lbu          t6, 44(a3)
                  c.addi4spn   a5, sp, 544
                  lh           ra, -47(a3)
                  csrrsi       a6, 0x340, 21
                  c.srli       a5, 19
                  slli         s8, t4, 45
                  sra          a6, s8, s1
                  lh           ra, -39(a3)
                  c.li         t6, -1
                  sb           a0, 11(a3)
                  c.ebreak;c.nop;
                  auipc        s2, 1017748
                  andi         gp, s10, -1722
                  lui          sp, 95684
                  csrrs        sp, 0x340, a1
                  mul          s11, s1, s10
                  sllw         s9, t3, s8
                  c.srai       a4, 25
                  mul          ra, s11, s2
                  srlw         t6, t6, t3
                  sb           t2, -6(a3)
                  lb           a2, -53(a3) #end riscv_load_store_rand_instr_stream_1
                  la           t0, region_1+110 #start riscv_load_store_hazard_instr_stream_0
                  csrrc        a6, 0x340, s0
                  sh           a0, 22(t0)
                  sw           t3, -2(t0)
                  lb           s5, -2(t0)
                  lhu          s11, -2(t0)
                  sh           a4, 28(t0)
                  lb           a2, -20(t0)
                  subw         ra, a4, tp
                  lb           a0, -59(t0)
                  lui          s11, 763545
                  lh           a6, 54(t0)
                  sb           s5, 54(t0)
                  c.andi       a4, 2
                  lhu          sp, -60(t0)
                  rem          a6, s9, t4
                  lhu          s7, -38(t0)
                  lbu          s4, 9(t0)
                  sb           s9, 9(t0) #end riscv_load_store_hazard_instr_stream_0
                  addi         a5, zero, 6 #init loop 1 counter
                  addi         zero, zero, 0 #init loop 1 limit
                  c.mv         a2, s5
sub_3_20_1_t:     c.mv         tp, tp
                  c.mv         t1, s6
                  csrrwi       s10, 0x340, 19
                  sub          s11, a5, a4
                  addi         s10, t3, -409
                  addi         a5, a5, -6 #update loop 1 counter
                  .4byte 0x00100073 # ebreak
                  addi         a7, zero, -1 #init loop 0 counter
                  add          a1, t1, t5
                  addi         s2, zero, 17 #init loop 0 limit
                  csrrw        a1, 0x340, a1
sub_3_20_0_t:     mulhu        t6, s3, a7
                  remuw        s10, t1, s0
                  addi         a7, a7, 9 #update loop 0 counter
                  remw         s7, s5, zero
                  mulhsu       s3, s9, s7
                  c.xor        a3, s1
                  beq          a7, s2, sub_3_20_0_t #branch for loop 0
                  slti         sp, sp, 1745
                  c.beqz       a5, sub_3_20_1_t #branch for loop 1
                  div          s4, tp, a6
                  la           t5, region_1+919 #start riscv_hazard_instr_stream_4
                  srliw        s8, s11, 3
                  lb           a6, 447(t5)
                  c.srai       a3, 28
                  lb           a3, -778(t5)
                  sb           a3, -232(t5)
                  lbu          a3, 935(t5)
                  and          a7, a7, a7
                  lb           a7, 826(t5)
                  sb           s9, -877(t5)
                  sh           a7, 807(t5)
                  divw         a7, a3, a3
                  sb           s8, -598(t5)
                  lb           a3, -633(t5)
                  lbu          a7, 684(t5)
                  sb           s8, 906(t5)
                  lh           a3, -685(t5)
                  sb           a7, -254(t5)
                  sh           a3, 991(t5)
                  lh           s9, 1019(t5)
                  lbu          s9, 709(t5)
                  lhu          a7, 825(t5)
                  lbu          a6, 107(t5)
                  nop
                  lbu          s9, 684(t5)
                  sraiw        a3, s9, 30
                  lbu          s11, 751(t5)
                  lui          a6, 235231
                  lbu          a7, -488(t5)
                  sb           a3, 384(t5)
                  sb           s8, -84(t5)
                  c.li         s11, 17
                  lbu          s8, -396(t5)
                  rem          s8, a3, a7
                  .4byte 0x00100073 # ebreak
                  lwu          s11, -711(t5)
                  lhu          a3, -101(t5)
                  lhu          s9, -299(t5) #end riscv_hazard_instr_stream_4
                  la           t2, region_1+1095 #start load_store_instr_stream_1
                  lw           a3, 169(t2)
                  la           t0, region_0+1197 #start load_store_instr_stream_0
                  lbu          a4, 242(t2)
                  sb           t0, -13(t2)
                  lb           a5, 745(t0)
                  lbu          a4, 14(t2)
                  lb           s2, -244(t2)
                  lh           s8, 323(t0)
                  lb           tp, 40(t2)
                  lb           t3, -873(t0)
                  sb           s0, -60(t2)
                  lh           s5, 713(t0)
                  sb           s10, -210(t2)
                  sh           s5, -99(t0)
                  lbu          t6, -678(t0)
                  lhu          a0, 119(t2) #end load_store_instr_stream_1
                  sb           t3, 62(t0)
                  lbu          a5, -859(t0)
                  lbu          s11, -464(t0) #end load_store_instr_stream_0
                  la           s9, region_1+147 #start riscv_load_store_hazard_instr_stream_3
                  lb           a5, -4(s9)
                  lb           t1, -4(s9)
                  sb           a3, -4(s9)
                  lbu          s10, -4(s9)
                  c.ebreak;c.nop;
                  lb           s3, -6(s9)
                  lb           t6, -6(s9)
                  lbu          t1, 6(s9)
                  csrrsi       gp, 0x340, 14
                  addw         a6, a6, s1
                  lbu          a7, 2(s9)
                  lbu          t5, 2(s9)
                  lbu          a4, 2(s9)
                  sltu         tp, a0, a7
                  sh           a5, -5(s9)
                  sb           a0, -5(s9)
                  lhu          s10, -5(s9)
                  lbu          t1, -5(s9)
                  lb           tp, 4(s9)
                  lbu          s7, 4(s9) #end riscv_load_store_hazard_instr_stream_3
sub_3_7:          jal          s5, 11f
0:                jal          ra, 9f
1:                jal          ra, 8f
2:                c.j          7f
3:                c.j          10f
4:                jal          s8, 6f
5:                jal          t1, 3b
6:                c.j          2b
7:                c.j          1b
8:                c.j          5b
9:                jal          t1, 12f
10:               c.j          0b
11:               c.j          4b
12:               c.srai       a0, 21
sub_3_9:          jal          s5, 11f
0:                jal          ra, 16f
1:                jal          ra, 4f
2:                jal          ra, 9f
3:                c.j          15f
4:                c.j          8f
5:                jal          s11, 12f
6:                c.j          14f
7:                jal          ra, 0b
8:                jal          ra, 7b
9:                c.j          1b
10:               jal          ra, 2b
11:               jal          t2, 5b
12:               c.j          13f
13:               jal          t1, 6b
14:               jal          ra, 3b
15:               jal          tp, 10b
16:               c.xor        a4, a1
                  la           t2, region_0+1911 #start load_store_instr_stream_0
                  la           s2, region_1+1922 #start load_store_instr_stream_1
                  lb           t5, -17(s2)
                  lbu          zero, -194(s2)
                  sb           a0, 0(t2)
                  sh           s4, 36(s2)
                  lh           s0, -9(t2)
                  lw           t1, -70(s2)
                  sh           t0, 7(t2)
                  sb           a1, -142(s2)
                  lbu          sp, 10(t2)
                  sb           gp, -120(s2)
                  lbu          a0, -185(s2)
                  lbu          s7, -43(s2)
                  sw           s4, -3(t2)
                  sb           a2, 12(t2)
                  sb           s3, -220(s2) #end load_store_instr_stream_1
                  sb           s4, 1(t2) #end load_store_instr_stream_0
                  addi         a4, zero, 6 #init loop 1 counter
                  addi         zero, zero, 0 #init loop 1 limit
sub_3_22_1_t:     c.or         a5, s0
                  addi         a4, a4, -2 #update loop 1 counter
                  addi         tp, zero, 0 #init loop 0 counter
                  addi         s10, zero, 2 #init loop 0 limit
sub_3_22_0_t:     ori          a0, t6, -987
                  addi         tp, tp, 7 #update loop 0 counter
                  blt          tp, s10, sub_3_22_0_t #branch for loop 0
                  c.beqz       a4, sub_3_22_1_t #branch for loop 1
                  c.addi16sp   sp, -16
                  la           a2, region_0+1827 #start riscv_load_store_rand_instr_stream_2
                  c.addi       s7, 30
                  sb           a1, 62(a2)
                  slt          a5, t3, tp
                  lb           t1, -207(a2)
                  c.addi16sp   sp, 192
                  c.addi       s0, 14
                  sb           a7, -36(a2)
                  c.nop
                  lb           tp, -237(a2)
                  fence.i
                  sraiw        t3, a5, 9
                  csrrsi       s5, 0x340, 8
                  sltu         s0, s3, s4
                  div          tp, tp, a0
                  sb           s7, -134(a2)
                  lhu          a7, -49(a2)
                  c.or         a0, s1
                  c.add        s0, ra
                  .4byte 0x00100073 # ebreak
                  sw           t1, 21(a2)
                  xor          s8, t6, a6
                  lbu          t6, -101(a2)
                  sb           s10, -104(a2)
                  lhu          s4, -237(a2)
                  csrrw        s5, 0x340, a5
                  ori          tp, s10, -1284
                  csrrs        t0, 0x340, a5
                  c.addi16sp   sp, -16
                  c.nop
                  srai         sp, t0, 6
                  c.subw       s0, s1
                  divuw        s3, a1, t1
                  c.li         a0, 27
                  csrrs        t5, 0x340, s8
                  lhu          t6, 129(a2)
                  lb           t0, 83(a2)
                  lbu          s8, -12(a2) #end riscv_load_store_rand_instr_stream_2
                  la           gp, region_1+1364 #start riscv_load_store_hazard_instr_stream_4
                  add          a4, a0, gp
                  sb           s6, -1095(gp)
                  lbu          s7, -1095(gp)
                  lb           a7, -1095(gp)
                  sb           s1, -922(gp)
                  lb           t2, -922(gp)
                  lhu          t1, -922(gp)
                  sh           s2, -922(gp)
                  lh           a4, -922(gp)
                  sh           s8, -922(gp)
                  sb           s0, -922(gp)
                  srai         s4, sp, 29
                  lbu          a4, -922(gp) #end riscv_load_store_hazard_instr_stream_4
                  la           t5, region_0+1824 #start load_store_instr_stream_2
                  la           t0, region_0+1268 #start load_store_instr_stream_0
                  lbu          zero, -13(t5)
                  la           a3, region_0+1417 #start load_store_instr_stream_1
                  lbu          s4, -593(t0)
                  lbu          gp, -237(t5)
                  la           t3, region_0+1761 #start load_store_instr_stream_3
                  sb           a3, 0(a3)
                  sb           s6, -882(t0)
                  lb           sp, -15(t3)
                  sh           a0, -3(a3)
                  la           a5, region_0+411 #start load_store_instr_stream_4
                  lh           a6, 11(t3)
                  lb           s7, -16(t3)
                  lb           s2, -6(a3)
                  lbu          s10, -51(a5)
                  lbu          s0, -11(t3)
                  lb           ra, -224(t5)
                  lb           a1, 112(a5)
                  sh           sp, 9(a3)
                  lw           s10, 308(t0)
                  lbu          s8, -705(t0)
                  lbu          gp, -170(a5)
                  lbu          s7, -1223(t0)
                  lb           t2, -217(a5)
                  lbu          s7, -95(t5)
                  lw           s2, -232(t5)
                  lb           s10, -7(t3)
                  lbu          a4, -2(a3)
                  sb           zero, 167(a5)
                  sb           tp, 4(t3)
                  lb           s5, -117(t5)
                  sb           a0, -6(t3)
                  sb           s8, -549(t0)
                  sh           tp, -1(a3)
                  lbu          s2, 24(a5)
                  lb           tp, -655(t0)
                  lb           a6, 15(a3)
                  lbu          t1, 76(t5) #end load_store_instr_stream_2
                  lb           s2, -4(a3) #end load_store_instr_stream_1
                  lbu          s10, -214(a5) #end load_store_instr_stream_4
                  sb           a0, -11(t3) #end load_store_instr_stream_3
                  lb           t2, -385(t0) #end load_store_instr_stream_0
                  la           t1, region_0+341 #start load_store_instr_stream_0
                  lb           a7, -236(t1)
                  la           a6, region_1+1917 #start load_store_instr_stream_1
                  lbu          s4, 18(a6)
                  sw           tp, 3(a6)
                  sd           t2, 131(t1)
                  lhu          zero, 225(t1)
                  sb           a2, 22(a6)
                  sb           a2, 178(t1)
                  lhu          a4, 13(a6)
                  lbu          s7, -231(t1)
                  lb           tp, 18(a6)
                  sb           s7, 6(a6)
                  lhu          t2, 229(t1)
                  lb           s3, 8(a6) #end load_store_instr_stream_1
                  lhu          a3, -125(t1)
                  lh           a0, 65(t1)
                  lh           s8, 221(t1)
                  sh           gp, -139(t1) #end load_store_instr_stream_0
                  la           sp, region_0+1253 #start riscv_hazard_instr_stream_2
                  sb           t2, -99(sp)
                  slt          t2, a0, t0
                  lb           t2, 116(sp)
                  sltiu        s0, t6, 936
                  c.slli       s0, 8
                  and          t0, a0, a0
                  sb           t2, -170(sp)
                  xori         t6, t2, 1047
                  c.ebreak;c.nop;
                  sw           t0, -121(sp)
                  lwu          a3, -173(sp)
                  lb           t2, 84(sp)
                  sh           a3, 223(sp)
                  addi         t6, t6, 1035
                  c.mv         t6, a0
                  div          t2, t2, a3
                  c.subw       s0, a0
                  sraiw        t2, t2, 22
                  divw         t6, t2, t2
                  lbu          t2, -16(sp)
                  lhu          t0, -81(sp)
                  sb           t0, -194(sp)
                  sw           t6, -21(sp)
                  lbu          a3, 65(sp)
                  lb           t0, -195(sp)
                  lh           a0, -3(sp)
                  lb           a3, 200(sp)
                  sb           t6, 42(sp)
                  lb           t0, -70(sp)
                  slliw        t6, a0, 30
                  fence.i
                  mulw         t2, a0, a3
                  c.nop
                  sb           a3, -210(sp)
                  lbu          t6, 118(sp)
                  lb           t2, -31(sp)
                  sw           s0, -189(sp)
                  lh           t0, -149(sp)
                  sh           t2, 49(sp)
                  lbu          t0, 186(sp)
                  .4byte 0x00100073 # ebreak
                  lb           t0, 40(sp)
                  lb           t2, -13(sp)
                  subw         s0, s0, t6
                  lbu          t6, -166(sp) #end riscv_hazard_instr_stream_2
                  la           t2, region_0+639 #start load_store_instr_stream_1
                  la           s5, region_1+1990 #start load_store_instr_stream_0
                  lb           a7, -5(t2)
                  lbu          s3, -7(s5)
                  lbu          s4, 57(t2)
                  sb           t3, -8(s5)
                  lb           a6, -44(t2)
                  sb           s11, -13(s5)
                  lbu          tp, 12(t2)
                  sd           t4, -39(t2)
                  lbu          a4, -12(s5)
                  lb           a6, -13(t2)
                  sw           s7, 13(t2)
                  lbu          t5, -13(s5)
                  lb           t1, 54(t2)
                  sb           a6, 51(t2)
                  lbu          s4, -11(s5)
                  sb           s1, -44(t2) #end load_store_instr_stream_1
                  lbu          t5, -2(s5) #end load_store_instr_stream_0
                  addi         s9, zero, -8 #init loop 0 counter
                  addi         s3, zero, -7 #init loop 0 limit
                  c.ebreak;c.nop;
sub_3_21_0_t:     divu         s7, a7, ra
                  sub          t5, s10, t5
                  addi         s9, s9, 6 #update loop 0 counter
                  blt          s9, s3, sub_3_21_0_t #branch for loop 0
                  c.srli       a5, 25
                  la           s5, region_0+28 #start riscv_load_store_rand_instr_stream_0
                  csrrsi       a6, 0x340, 5
                  c.addi16sp   sp, -16
                  srlw         s3, s0, s2
                  sra          t6, t4, a2
                  lb           s7, 82(s5)
                  sb           a6, 115(s5)
                  c.addi4spn   a5, sp, 240
                  lb           t1, 1061(s5)
                  c.nop
                  lbu          s11, 468(s5)
                  c.addi4spn   s0, sp, 912
                  csrrw        a3, 0x340, t1
                  srl          t0, s8, s4
                  divu         t5, t6, ra
                  lbu          tp, 1881(s5)
                  c.ebreak;c.nop;
                  addw         t2, s9, t5
                  c.srai       a4, 23
                  remuw        s8, a1, ra
                  addiw        s11, ra, 1971
                  lh           a1, 408(s5)
                  and          t2, s3, s6
                  xor          s8, a1, s3
                  c.xor        s0, s0
                  lb           a1, 341(s5)
                  add          t3, s8, s1
                  sb           a0, 303(s5)
                  sd           a7, 100(s5)
                  divuw        t3, a4, t2
                  and          t0, sp, a2
                  c.addiw      a0, -1
                  csrrci       t6, 0x340, 7
                  c.srai       a3, 12
                  div          ra, gp, a5
                  lb           a3, 1300(s5)
                  lh           zero, 934(s5) #end riscv_load_store_rand_instr_stream_0
sub_3_5:          jal          s5, 10f
0:                c.j          5f
1:                jal          t1, 13f
2:                jal          ra, 6f
3:                jal          ra, 8f
4:                c.j          11f
5:                c.j          2b
6:                c.j          3b
7:                jal          ra, 17f
8:                jal          t1, 12f
9:                jal          ra, 16f
10:               c.j          4b
11:               jal          ra, 14f
12:               c.j          7b
13:               c.j          15f
14:               jal          s3, 9b
15:               c.j          18f
16:               c.j          0b
17:               jal          ra, 1b
18:               c.srai       a2, 9
                  la           ra, region_1+1661 #start load_store_instr_stream_0
                  la           s9, region_1+1047 #start load_store_instr_stream_1
                  lbu          a3, 4(s9)
                  lhu          s0, -3(ra)
                  sd           t5, 3(ra)
                  lh           t1, 3(s9)
                  lbu          a5, 8(s9)
                  lb           a1, 14(ra)
                  lbu          s11, 0(ra)
                  lb           s5, -11(s9)
                  lb           a4, 3(s9)
                  lb           a7, -9(ra)
                  lhu          gp, -9(s9) #end load_store_instr_stream_1
                  lb           s3, -12(ra)
                  lb           a5, -2(ra) #end load_store_instr_stream_0
                  la           t2, region_0+1233 #start load_store_instr_stream_2
                  la           s8, region_0+1684 #start load_store_instr_stream_1
                  la           gp, region_0+568 #start load_store_instr_stream_3
                  lb           t5, 4(s8)
                  la           a7, region_0+703 #start load_store_instr_stream_0
                  lbu          zero, 39(s8)
                  la           t6, region_0+931 #start load_store_instr_stream_4
                  sb           t6, -6(gp)
                  lb           t5, 2(a7)
                  lhu          tp, -15(t2)
                  lbu          a5, 252(t6)
                  lbu          s11, 46(s8)
                  sb           s2, -69(t6)
                  lbu          zero, 6(t2)
                  lb           a1, 5(a7)
                  lbu          t3, -41(gp)
                  lb           s7, -250(t6)
                  sb           a1, 6(t2)
                  lbu          ra, -6(t2)
                  sb           a2, 37(s8)
                  sd           s0, 0(gp)
                  sh           s3, 33(a7)
                  lh           t0, -255(t6)
                  sb           t3, -80(t6)
                  sb           t1, 58(s8)
                  lb           a4, -6(a7)
                  lh           sp, -233(t6)
                  lhu          tp, 44(s8)
                  sb           s7, 23(gp)
                  lbu          s2, -35(gp)
                  sw           s9, 61(a7)
                  lb           s0, -53(gp)
                  lb           s2, -63(gp)
                  lb           zero, -24(a7)
                  lbu          t0, -9(t2)
                  sb           s2, -47(gp)
                  lb           a6, 53(s8)
                  lb           s10, -102(t6)
                  lb           s4, -46(gp)
                  sb           t2, -47(gp) #end load_store_instr_stream_3
                  sb           s3, 6(t2)
                  sb           t3, 193(t6) #end load_store_instr_stream_4
                  lbu          s10, 57(s8)
                  lbu          t5, 4(t2) #end load_store_instr_stream_2
                  sb           t4, -8(a7)
                  lbu          s11, 51(s8) #end load_store_instr_stream_1
                  sb           s2, -50(a7) #end load_store_instr_stream_0
                  sraw         s9, s3, s9
                  c.addi       a3, 3
                  c.and        a2, a5
                  lui          s5, 538511
                  csrrs        t5, 0x340, s4
                  beq          s8, s1, 25f
                  bltu         s10, t1, 15f
                  bgeu         t6, a4, 27f
                  sraw         t0, tp, s2
                  c.srli       a2, 15
                  c.slli       s11, 3
                  c.and        a2, a2
                  slti         t0, a2, 427
                  sltiu        s0, s7, -2025
                  c.nop
15:               srai         t1, s5, 29
                  div          s0, s4, t3
                  c.addi       sp, 2
                  c.andi       a4, 9
                  nop
                  mul          t3, a7, s9
                  sraw         t3, s0, t1
                  c.srli       a0, 12
                  mulw         s11, a1, tp
                  c.addi4spn   a2, sp, 800
25:               divw         a4, t6, s3
                  sraiw        a0, gp, 19
27:               sllw         s3, a4, s0
                  addi         t2, a5, -1740
                  slti         s7, a0, 1328
                  c.addi16sp   sp, 480
                  beq          ra, a5, 46f
                  add          a1, s2, t4
                  bgeu         t1, t6, 49f
                  mulhsu       s9, zero, s10
                  addw         ra, a0, t1
                  subw         t6, zero, s9
                  c.addw       a1, a5
                  bge          a0, gp, 57f
                  add          a2, ra, s9
                  c.li         gp, 1
                  srliw        t0, a2, 17
                  c.li         s4, -1
                  mul          t0, tp, a7
                  slt          s3, s11, t6
                  c.lui        a4, 17
46:               and          sp, s7, s3
                  srliw        s7, s9, 24
                  xori         a5, gp, -1541
49:               c.beqz       s0, 50f
50:               and          t6, t2, a3
                  bgeu         t4, a4, 71f
                  bgeu         t6, a1, 62f
                  c.subw       a2, a0
                  lui          s11, 858029
                  slliw        t1, sp, 14
                  srliw        a4, a4, 1
57:               srai         s7, sp, 21
                  c.addw       s0, s1
                  c.addi4spn   a0, sp, 624
                  sraiw        a4, s2, 19
                  mulw         s10, zero, s10
62:               mulw         s2, ra, sp
                  c.addi       t5, -1
                  sltiu        ra, a5, -663
                  remuw        t6, t4, t0
                  bltu         s2, s1, 82f
                  sraiw        gp, ra, 11
                  or           t1, a5, s5
                  xor          t1, t2, gp
                  c.mv         s5, a3
71:               slti         s8, s1, -760
                  srlw         tp, t0, a1
                  mulhsu       zero, t5, s11
                  c.addw       a1, a1
                  addi         gp, t4, -1990
                  .4byte 0x00100073 # ebreak
                  sltu         s7, tp, tp
                  sltu         a3, a0, t4
                  blt          s11, a3, 82f
                  srli         s5, t6, 45
                  andi         s2, t0, -1176
82:               csrrwi       gp, 0x340, 16
                  csrrs        t0, 0x340, s8
                  c.nop
                  remu         s7, t6, s10
                  div          s5, a1, t5
                  c.li         s10, -1
                  addi         gp, a6, -29
                  or           a6, s5, s4
                  div          t1, s4, zero
                  mulh         s7, s8, s3
                  sltiu        t1, s10, 1847
                  divu         s11, gp, s1
                  bge          a3, ra, 109f
                  slti         s11, a0, 1316
                  c.nop
                  sub          t2, zero, s11
                  addi         t5, t5, -1520
                  bge          s1, a1, 114f
                  remu         sp, s4, a2
                  c.bnez       a1, 108f
                  c.mv         s9, s0
                  xori         a7, t3, -1182
                  csrrsi       a7, 0x340, 0
                  c.srli       a4, 18
                  c.addiw      t6, -1
                  bge          a3, t6, 126f
108:              mulhsu       s8, a0, s3
109:              rem          ra, t1, s8
                  mulh         t1, a5, a6
                  fence.i
                  fence
                  auipc        t5, 347020
114:              c.xor        a0, s0
                  lui          gp, 125762
                  .4byte 0x00100073 # ebreak
                  csrrwi       a6, 0x340, 30
                  srl          s5, s1, a0
                  slli         s3, t4, 52
                  srlw         t0, s6, s0
                  sllw         s3, t6, t2
                  c.mv         t5, gp
                  srli         s9, a2, 30
                  c.slli       s8, 26
                  divuw        s9, s4, s9
126:              sub          s7, s3, s3
                  divu         s10, s2, ra
                  sraw         s0, t1, s8
                  addiw        t2, s6, 1490
                  add          s9, t4, t6
                  remw         s5, s0, s9
                  andi         tp, tp, 1887
                  c.or         a5, s1
                  csrrw        s10, 0x340, tp
                  c.addi       a4, 17
                  sub          a1, s9, sp
                  bgeu         a0, s8, 150f
                  rem          s9, a1, a1
                  remu         tp, a2, s10
                  sllw         s10, a0, tp
                  c.lui        a6, 30
                  c.ebreak;c.nop;
                  andi         t6, s5, -335
                  c.lui        a7, 13
                  sraw         zero, s10, s10
                  srl          a7, s5, a2
                  sraiw        s5, a4, 6
                  addi         a2, gp, -630
                  srliw        t2, a2, 20
150:              bltu         s10, a2, 166f
                  div          t6, tp, s10
                  srai         s0, s3, 36
                  divu         a6, s10, a0
                  add          s7, gp, a5
                  c.xor        s0, a2
                  c.lui        s8, 19
                  slti         s3, s8, 857
                  csrrs        s10, 0x340, t4
                  srliw        a6, t4, 31
                  sraw         s8, s6, t1
                  slli         s5, t2, 6
                  xori         s7, t4, 1162
                  c.xor        a5, a3
                  lui          s4, 1022293
                  c.or         a0, a0
166:              fence.i
                  csrrci       t0, 0x340, 0
                  andi         s2, a6, -1088
                  c.addi16sp   sp, 128
                  la           t2, region_0+194 #start riscv_hazard_instr_stream_1
                  sh           zero, -8(t2)
                  lhu          t3, -16(t2)
                  sra          s4, zero, s0
                  c.xor        s0, a4
                  sb           s0, 5(t2)
                  c.lui        a1, 30
                  c.sub        s0, s0
                  lhu          zero, 2(t2)
                  and          s0, a4, s4
                  c.addiw      a1, 23
                  c.nop
                  fence
                  lbu          s4, 3(t2)
                  sh           s4, -16(t2)
                  lh           s0, 4(t2)
                  lhu          zero, -14(t2)
                  lbu          t3, 3(t2)
                  csrrw        t3, 0x340, s0
                  c.mv         s0, s4
                  lb           t3, -8(t2)
                  lb           s4, -7(t2)
                  sh           a1, 2(t2)
                  lb           t3, 1(t2)
                  nop
                  srli         a4, a1, 7
                  sb           s4, -16(t2)
                  lbu          zero, -5(t2)
                  fence
                  sltiu        a4, t3, 1484
                  c.ebreak;c.nop;
                  sb           zero, -7(t2)
                  lb           t3, 11(t2)
                  lb           s4, -4(t2)
                  lbu          t3, -12(t2)
                  lh           s4, -14(t2)
                  lbu          zero, -15(t2)
                  c.mv         a1, a4
                  lhu          s4, 10(t2)
                  lbu          a4, 9(t2)
                  lh           s0, 4(t2) #end riscv_hazard_instr_stream_1
                  mulh         s10, a2, s8
                  andi         t1, t6, -1807
                  subw         s8, t4, s2
                  subw         s3, t1, a2
                  auipc        t0, 117395
                  c.srai       a5, 27
                  subw         a1, t3, s7
                  srli         a1, s3, 9
                  mulh         a5, s7, ra
                  c.nop
                  sub          ra, s3, t0
                  fence.i
                  srlw         a0, gp, s11
                  csrrci       tp, 0x340, 0
                  csrrsi       tp, 0x340, 9
                  divuw        t2, a1, a2
                  blt          s0, t3, 190f
                  csrrw        gp, 0x340, sp
                  addi         s5, a5, 399
                  c.srli       a2, 18
190:              divuw        t6, t1, s1
                  c.mv         t6, gp
                  sllw         s8, s11, t3
                  srliw        s0, t2, 23
                  c.mv         s7, a3
                  slli         ra, a6, 17
                  csrrsi       t1, 0x340, 0
                  divuw        t0, gp, t1
                  remw         a5, s6, a5
                  fence.i
                  remuw        tp, s5, t0
                  mulh         s11, a7, s2
                  c.li         s7, -1
                  slli         zero, s3, 60
                  fence
                  c.srli       a3, 3
                  fence.i
                  c.or         a1, s1
                  csrrc        ra, 0x340, a5
                  c.subw       a4, s0
                  c.sub        a5, s0
                  csrrc        a3, 0x340, t2
                  bltu         a5, a4, 220f
                  csrrs        tp, 0x340, zero
                  blt          t0, s1, 219f
                  c.sub        a2, s1
                  sub          a1, t3, a2
                  srliw        a6, s7, 9
                  bge          a0, a0, 235f
219:              csrrs        zero, 0x340, a4
220:              bltu         sp, ra, 234f
                  c.addiw      gp, -1
                  sll          gp, a2, a7
                  ori          s10, s1, -1269
                  c.srli       a4, 13
                  c.li         t2, 20
                  bltu         s8, a5, 231f
                  c.subw       a1, a3
                  srai         s9, s11, 8
                  sraw         t6, zero, s6
                  divu         ra, a1, a2
231:              divu         s7, s0, a1
                  bgeu         s9, a4, 233f
233:              fence.i
234:              bltu         t4, a1, 236f
235:              bge          sp, ra, 239f
236:              div          s10, t4, t4
                  sraiw        s5, t4, 15
                  slt          a0, gp, a5
239:              srl          a4, t6, a6
                  andi         s11, a4, 45
                  c.srai       a4, 20
                  sraiw        s7, a6, 19
                  csrrc        s8, 0x340, t5
                  slliw        t3, tp, 4
                  c.and        a0, a5
                  csrrwi       gp, 0x340, 7
                  srl          t5, a4, s8
                  c.or         a1, a1
                  c.andi       a5, -1
                  sraw         tp, a5, sp
                  csrrsi       t1, 0x340, 28
                  c.slli       t5, 8
                  c.addw       a0, a0
                  and          a5, a3, t4
                  or           a5, a7, s2
                  divw         ra, gp, a1
                  sub          s0, s9, s4
                  sll          a1, s5, t0
                  sll          t6, a2, a6
                  bne          a4, t3, 275f
                  div          a1, t1, s10
                  csrrw        s9, 0x340, s4
                  c.slli       s4, 27
                  srlw         s7, a3, a4
                  addiw        t3, t0, -581
                  srlw         a2, a0, a2
                  sraw         s7, t6, s10
                  addiw        s9, t3, 584
                  sraiw        a6, tp, 22
                  beq          t4, s0, 283f
                  divw         zero, sp, a1
                  fence
                  csrrs        s0, 0x340, s0
                  sltiu        t3, tp, -1581
275:              bltu         t3, zero, 283f
                  c.slli       s3, 8
                  divw         s3, a1, s9
                  mulhu        a7, t1, gp
                  add          a6, s3, gp
                  srliw        tp, t5, 21
                  bltu         a0, a7, 287f
                  div          s8, t1, s2
283:              sra          a6, s0, s0
                  c.lui        s4, 7
                  subw         a4, t2, s8
                  c.xor        a0, a2
287:              bge          gp, s11, 300f
                  c.srai       a0, 2
                  srlw         ra, a4, a4
                  c.srli       a5, 22
                  c.add        s0, a6
                  slli         tp, t6, 55
                  c.addi       a5, -1
                  addw         a3, t2, s2
                  srl          a5, s11, ra
                  c.addw       a4, s0
                  csrrs        s4, 0x340, a0
                  c.add        a3, t0
                  addi         gp, s3, -192
300:              mul          a0, a7, a6
                  .4byte 0x00100073 # ebreak
                  c.addi16sp   sp, -16
                  srli         ra, t1, 52
                  xori         a7, t5, 1078
                  c.add        s2, s7
                  subw         s7, t5, t5
                  sraiw        s9, ra, 11
                  divw         a3, s10, t5
                  nop
                  c.xor        a0, a3
                  csrrci       sp, 0x340, 17
                  c.beqz       s0, 320f
                  add          a5, a0, s0
                  bgeu         a5, a2, 334f
                  mulh         a7, t2, s6
                  slt          a7, a1, t3
                  c.add        t6, t6
                  srai         t2, s6, 22
                  slliw        t1, t4, 29
320:              c.ebreak;c.nop;
                  mulhsu       s10, a6, a3
                  srai         s2, tp, 50
                  c.li         a7, -1
                  csrrwi       a4, 0x340, 23
                  c.subw       a0, s0
                  mulhsu       t2, t4, s10
                  subw         s10, a2, t0
                  sltiu        t5, s3, -1956
                  sltiu        a7, s11, 74
                  addw         s8, s4, s8
                  div          s8, zero, t6
                  c.andi       a5, 11
                  slliw        s4, a5, 3
334:              ori          ra, t3, -10
                  c.andi       a2, -1
                  sltiu        s0, s0, -1338
                  c.or         a3, s1
                  csrrw        s11, 0x340, s0
                  csrrci       s8, 0x340, 8
                  sra          s3, t4, s7
                  fence.i
                  sllw         sp, s11, a3
                  sll          s0, t6, a6
                  c.or         s0, s1
                  srl          a4, tp, sp
                  srl          a7, sp, a3
                  srli         s3, s3, 36
                  srlw         gp, s2, s1
                  divuw        gp, t5, t2
                  addi         a7, s3, -1128
                  mulh         t3, t1, s6
                  c.bnez       a0, 367f
                  lui          s4, 726014
                  srli         tp, gp, 30
                  bltu         s3, s4, 372f
                  c.nop
                  srai         ra, ra, 31
                  blt          a0, t4, 374f
                  xor          t2, zero, a5
                  c.subw       a2, a5
                  sraiw        a2, ra, 2
                  blt          tp, s9, 370f
                  c.lui        a3, 8
                  sllw         s11, s10, a4
                  c.addiw      t2, -1
                  srlw         zero, t6, s0
367:              c.or         a5, a5
                  auipc        sp, 803248
                  c.and        a5, s0
370:              c.mv         s3, sp
                  c.subw       a1, a1
372:              mulhu        s7, t0, s9
                  nop
374:              rem          tp, t6, t6
                  c.srli       a4, 14
                  addi         t3, tp, 1209
                  srlw         zero, ra, s8
                  csrrc        s10, 0x340, zero
                  srl          t1, s3, s7
                  c.and        a1, a5
                  sltu         a6, t1, s4
                  sltiu        t3, a4, 1443
                  blt          ra, t6, 402f
                  or           a5, a6, a1
                  auipc        t2, 507785
                  and          a1, t3, s0
                  csrrci       ra, 0x340, 0
                  c.addiw      ra, -1
                  srlw         sp, t0, s11
                  sltiu        a1, a5, -1488
                  addiw        tp, s1, -431
                  andi         s5, tp, -747
                  csrrc        a4, 0x340, s6
                  lui          tp, 583120
                  ori          zero, s1, -209
                  xor          tp, tp, s10
                  c.bnez       a5, 399f
                  sltu         t2, s2, a5
399:              mul          ra, t3, s7
                  csrrsi       t2, 0x340, 0
                  divuw        s9, t2, a3
402:              .4byte 0x00100073 # ebreak
                  csrrs        s5, 0x340, t5
                  slt          s10, a2, s6
                  addi         zero, t6, 935
                  sra          s8, s10, s4
                  fence.i
                  srl          a1, t2, t3
                  csrrsi       t6, 0x340, 0
                  c.or         a2, a5
                  csrrw        a3, 0x340, t5
                  c.subw       a4, s0
                  srliw        tp, a7, 7
                  beq          t0, a3, 434f
                  c.bnez       s0, 434f
                  c.ebreak;c.nop;
                  rem          a5, s11, s7
                  c.mv         ra, s10
                  srl          s7, a1, a3
                  c.mv         sp, s9
                  nop
                  c.ebreak;c.nop;
                  c.andi       a3, -1
                  c.xor        a5, a4
                  slti         s8, a5, 859
                  sraw         a7, a4, a6
                  bgeu         s8, t1, 442f
                  sraw         t0, s11, s6
                  sra          s8, sp, t3
                  c.addw       s0, a4
                  fence.i
                  srl          a3, s6, a3
                  bgeu         t4, s0, 453f
434:              c.nop
                  mulhsu       a1, t6, s7
                  c.nop
                  c.addi       t5, 3
                  xor          a6, a1, zero
                  addw         sp, a4, sp
                  csrrwi       a3, 0x340, 8
                  mulw         a2, tp, s8
442:              addw         zero, s7, s4
                  div          a5, a1, s8
                  sllw         s10, t5, a2
                  csrrw        s7, 0x340, a7
                  srli         sp, t6, 42
                  bgeu         s11, s6, 450f
                  bltu         a6, s4, 455f
                  mulhsu       a7, t5, s6
450:              beq          t0, t6, 459f
                  c.beqz       a5, 461f
                  sub          a1, t5, t4
453:              c.addiw      s8, -1
                  blt          s6, sp, 470f
455:              bltu         t3, s3, 468f
                  csrrs        s11, 0x340, a1
                  c.andi       a4, 4
                  c.addiw      a7, 24
459:              remuw        a4, t3, sp
                  c.or         a4, s0
461:              add          t6, a0, t5
                  c.mv         s4, s11
                  c.srli       a1, 3
                  c.sub        a5, a4
                  remw         s10, a5, t2
                  sltu         s10, s11, s1
                  divw         sp, t1, s4
468:              subw         zero, t1, t5
                  lui          zero, 688647
470:              divu         s4, gp, s9
                  mul          a0, zero, t5
                  srl          a4, tp, tp
                  remu         t2, t6, s1
                  csrrs        tp, 0x340, s6
                  bge          t1, s5, 490f
                  c.mv         a4, t1
                  sltiu        a5, ra, 1918
                  add          a5, s3, a0
                  sltu         t2, t6, t1
                  sllw         ra, s2, zero
                  andi         a1, a0, -260
                  c.bnez       a2, 488f
                  c.lui        tp, 4
                  c.xor        a3, s0
                  sraw         a3, a4, s5
                  ori          s3, sp, -235
                  mulhsu       tp, s10, s2
488:              c.or         s0, s1
                  nop
490:              and          t0, ra, s0
                  srli         a5, s3, 23
                  mulhu        a5, s6, a4
                  and          a4, s6, a4
                  mul          a4, s3, t6
                  bltu         s10, t0, 499f
                  divw         a5, s10, t0
                  c.subw       a3, a0
                  srai         a7, s0, 49
499:              c.bnez       s0, 515f
                  c.or         a2, a3
                  sub          s9, s6, a4
                  c.and        a3, s0
                  c.and        a0, a2
                  slli         s11, s4, 21
                  c.beqz       a5, 509f
                  sra          s0, t2, s6
                  nop
                  c.addi       s8, -1
509:              subw         t6, s6, t3
                  addiw        s11, s8, -1182
                  sra          a4, a7, t2
                  sltiu        s4, tp, -294
                  sraiw        s7, a6, 1
                  c.beqz       a3, 519f
515:              remuw        s7, s5, t5
                  nop
                  c.subw       a0, a0
                  c.sub        a3, a4
519:              srai         a6, a3, 58
                  c.addi16sp   sp, -16
                  slli         s2, s2, 39
                  nop
                  c.addi4spn   a0, sp, 880
                  xor          t3, s10, s2
                  beq          s1, s2, 539f
                  c.or         a4, s1
                  c.or         a1, a2
                  csrrsi       s9, 0x340, 5
                  addiw        s3, a5, -474
                  addi         s4, zero, 10 #init loop 1 counter
                  div          s3, s5, ra
                  fence.i
                  c.and        a4, a0
                  divu         s8, a7, s11
                  c.addiw      a4, 9
                  addi         s11, zero, 7 #init loop 1 limit
sub_3_23_1_t:     c.addiw      s2, -1
                  slti         t0, s11, 957
                  addi         s4, s4, -4 #update loop 1 counter
                  remuw        t1, s11, t6
                  addi         t6, zero, 6 #init loop 0 counter
                  fence
                  addi         gp, zero, -15 #init loop 0 limit
sub_3_23_0_t:     c.sub        a3, s0
                  remuw        t2, s1, s9
                  addi         t6, t6, -1 #update loop 0 counter
                  bge          t6, gp, sub_3_23_0_t #branch for loop 0
                  nop
                  divw         t3, t1, s11
                  bge          s4, s11, sub_3_23_1_t #branch for loop 1
                  or           t3, s8, a7
                  bge          a3, sp, 531f
531:              addw         s0, s6, a4
                  sraiw        gp, ra, 24
                  srai         s0, s8, 48
                  c.slli       t2, 20
                  remuw        a5, s0, s1
                  auipc        s5, 852282
                  c.ebreak;c.nop;
                  c.andi       a1, 24
539:              sraiw        a5, s0, 18
                  andi         t0, t6, 1003
                  slli         s4, s6, 14
                  divuw        a5, s1, s6
                  .4byte 0x00100073 # ebreak
                  andi         s10, t2, 1988
                  mulh         s9, s6, sp
                  c.srai       a0, 29
                  mulh         s2, sp, zero
                  c.sub        a5, a1
                  c.li         s10, 31
                  c.srli       a0, 30
                  csrrsi       s4, 0x340, 0
                  srai         s0, tp, 6
                  fence
                  c.andi       a5, -1
                  blt          tp, s7, 560f
                  xori         t5, s3, -985
                  csrrwi       t3, 0x340, 17
                  csrrs        s8, 0x340, s10
                  c.sub        a3, s1
560:              sra          a0, tp, s7
                  slti         a7, a4, -1628
                  and          a7, s4, s10
                  sra          s0, s11, ra
                  slti         zero, t1, -886
                  c.li         a6, 26
                  auipc        a4, 634241
                  srl          t5, a3, s6
                  bgeu         s0, s6, 583f
                  csrrwi       t0, 0x340, 7
                  c.addiw      s0, 3
                  c.srli       a1, 8
                  sllw         a4, s6, a7
                  c.addi16sp   sp, -16
                  addiw        a6, s7, 1367
                  remuw        s3, a1, a1
                  c.addi16sp   sp, 336
                  c.and        a4, a4
                  xori         a5, t4, 883
                  csrrsi       a4, 0x340, 4
                  csrrc        t1, 0x340, s3
                  c.addiw      a3, -1
                  remuw        gp, s5, a0
583:              c.slli       s7, 9
                  nop
                  sllw         s2, s0, s4
                  csrrs        t3, 0x340, s10
                  csrrwi       a2, 0x340, 21
                  bltu         s10, ra, 589f
589:              remuw        s11, t5, s8
                  srl          t6, a4, a3
                  mulh         s11, a0, ra
                  c.srai       a5, 15
                  beq          zero, s9, 609f
                  andi         a3, t1, -1123
                  ori          t6, s9, 310
                  c.addw       a0, a4
                  fence
                  xori         a5, t2, -1369
                  fence.i
                  add          sp, t4, s10
                  sraiw        s11, a1, 17
                  nop
                  sltu         a7, t2, t3
                  c.addi       s9, -1
                  csrrs        a2, 0x340, zero
                  c.addw       a3, a3
                  or           ra, s4, a4
                  add          t2, a7, t0
609:              mulhu        s9, gp, s1
                  sraiw        s2, a7, 22
                  blt          a5, t5, 616f
                  csrrs        a5, 0x340, a0
                  srli         s9, a5, 50
                  c.and        a5, a1
                  csrrw        tp, 0x340, a4
616:              slli         t0, zero, 33
                  remu         a2, a3, t2
                  beq          t4, s8, 634f
                  c.mv         s0, s4
                  sltiu        zero, s6, 658
                  c.addiw      s0, 26
                  blt          t5, s1, 628f
                  srliw        s5, s8, 21
                  c.srli       a1, 21
                  div          t0, a3, s9
                  csrrs        sp, 0x340, a6
                  csrrwi       a3, 0x340, 5
628:              c.addi       a3, -1
                  c.addi16sp   sp, -16
                  csrrs        t1, 0x340, a5
                  c.addw       a0, a0
                  bgeu         gp, ra, 649f
                  mul          t5, s9, s0
634:              c.lui        t2, 30
                  sltu         s7, a3, s3
                  csrrs        gp, 0x340, t3
                  c.addi       a3, -1
                  c.srai       a4, 30
                  slt          a3, t4, a6
                  mulh         s3, t6, t6
                  c.lui        a3, 19
                  xori         a6, t6, -834
                  sltu         a2, a0, t0
                  la           a1, region_0+1297 #start riscv_load_store_rand_instr_stream_4
                  sb           s3, -1204(a1)
                  csrrc        s0, 0x340, a6
                  c.srli       a5, 6
                  sub          a6, s11, t4
                  mulhsu       zero, ra, s10
                  csrrci       t6, 0x340, 28
                  ori          t3, s7, -726
                  lbu          a7, -951(a1)
                  sd           zero, -793(a1)
                  sh           a7, -801(a1)
                  sd           s10, -377(a1)
                  lbu          s11, 180(a1)
                  sb           s0, -942(a1)
                  remuw        ra, a0, s3
                  lbu          gp, -772(a1)
                  lbu          t3, 344(a1)
                  csrrc        t3, 0x340, gp
                  sh           zero, 23(a1)
                  sb           ra, -959(a1)
                  addi         t0, s9, 1544
                  lhu          t6, 317(a1)
                  lhu          t2, -927(a1)
                  lbu          t1, 470(a1)
                  csrrc        zero, 0x340, s6
                  c.addw       a3, a5
                  or           s0, a7, t2
                  lh           a5, -503(a1) #end riscv_load_store_rand_instr_stream_4
                  c.xor        a1, a2
                  sltiu        tp, zero, 1999
                  csrrsi       t6, 0x340, 0
                  c.slli       s11, 9
                  and          s8, t1, a7
649:              sltiu        a4, t6, 413
                  sltiu        t5, t2, -914
                  slli         a7, a1, 10
                  srli         gp, a2, 24
                  csrrw        s3, 0x340, ra
                  c.sub        a3, a3
                  c.li         a2, -1
                  c.ebreak;c.nop;
                  c.mv         s11, s10
                  div          a3, a5, s3
                  srai         a3, s1, 32
                  c.ebreak;c.nop;
                  c.addi       s9, -1
                  remw         t6, a7, s5
                  fence
                  blt          a5, a0, 666f
                  mulhu        zero, a5, t1
666:              c.addw       a3, a1
                  c.srli       a2, 20
                  c.or         a5, a2
                  add          s7, t4, a3
                  c.nop
                  or           s9, ra, t3
                  c.srai       a2, 27
                  c.andi       a0, -1
                  auipc        t3, 1002884
                  c.bnez       a3, 680f
                  csrrsi       gp, 0x340, 0
                  c.subw       a3, a0
                  c.lui        t0, 15
                  mul          a1, gp, s7
680:              sltu         s5, a2, sp
                  sltu         a5, t2, t2
                  csrrs        gp, 0x340, t1
                  c.lui        a6, 12
                  c.mv         s11, a6
                  c.mv         s3, s5
                  ori          a5, s11, 1502
                  mulhsu       s9, sp, s1
                  slli         t0, s3, 52
                  csrrw        tp, 0x340, s5
                  c.addiw      s3, 19
                  srli         zero, a2, 1
                  sltiu        s3, sp, 1552
                  bge          a4, a4, 712f
                  c.xor        a1, a1
                  c.ebreak;c.nop;
                  lui          a6, 581783
                  sltiu        t1, s8, -1035
                  andi         s7, s5, -66
                  remuw        gp, s3, s9
                  c.srai       a5, 5
                  csrrw        a2, 0x340, a7
                  divu         s7, t3, t6
                  sltu         s0, t6, s4
                  .4byte 0x00100073 # ebreak
                  c.srai       a3, 15
                  remu         t3, a7, a4
                  sllw         gp, a1, a1
                  srl          a4, t4, t4
                  addi         s2, tp, -1814
                  fence
                  c.srai       a3, 27
712:              c.addi4spn   a5, sp, 592
                  xori         t6, zero, -1583
                  sllw         t1, a7, s10
                  c.andi       a2, -1
                  divuw        t0, a4, s5
                  la           sp, region_1+183 #start riscv_load_store_hazard_instr_stream_1
                  sb           zero, 1389(sp)
                  ld           t5, 1401(sp)
                  lbu          s9, 1401(sp)
                  div          s10, s9, t4
                  subw         s8, s4, a1
                  sb           s2, 1774(sp)
                  sb           t3, 240(sp)
                  lh           a1, -93(sp)
                  auipc        gp, 895298
                  sb           a5, 1563(sp)
                  andi         s10, a7, -739
                  lb           a1, 1563(sp)
                  sb           tp, -142(sp)
                  sw           a6, 1409(sp) #end riscv_load_store_hazard_instr_stream_1
                  csrrw        s7, 0x340, ra
                  csrrc        s3, 0x340, sp
                  .4byte 0x00100073 # ebreak
                  c.addi16sp   sp, 288
                  nop
                  csrrci       t6, 0x340, 0
                  c.ebreak;c.nop;
                  csrrs        a7, 0x340, s2
                  c.addi4spn   s0, sp, 320
                  srliw        a1, s6, 13
                  auipc        s4, 369798
                  div          s8, a2, s2
                  remw         a3, t5, t2
                  fence
                  csrrc        t6, 0x340, a2
                  c.xor        a3, s0
                  bge          ra, tp, 748f
                  c.li         s7, 9
                  addiw        s9, a3, -1020
                  bgeu         sp, ra, 740f
                  sraiw        t2, a1, 29
                  c.beqz       a4, 748f
                  c.addi16sp   sp, 112
740:              lui          t1, 516567
                  xori         s9, ra, -577
                  c.add        a0, a1
                  divu         ra, t0, t5
                  bne          t1, a5, 753f
                  nop
                  csrrwi       s4, 0x340, 19
                  c.add        s2, s0
748:              sra          s9, s11, gp
                  sub          tp, gp, t6
                  ori          s2, a6, 534
                  fence
                  c.addi       a0, -1
753:              sraw         s11, t3, a0
                  remw         t3, sp, ra
                  c.or         a0, s1
                  c.srli       a3, 13
                  c.bnez       s0, 765f
                  fence
                  c.sub        a2, a3
                  bge          s0, s1, 775f
                  mulh         a0, t1, s10
                  div          a6, a7, s3
                  c.lui        a2, 15
                  slliw        a1, a0, 4
765:              mulhsu       a7, a4, a7
                  c.slli       a4, 24
                  c.srai       a0, 3
                  c.addi       s7, -1
                  c.nop
                  xori         s4, ra, 1548
                  divu         s3, t3, t4
                  mulhu        s0, tp, s9
                  divw         a7, a4, t2
                  rem          s5, s7, a0
775:              csrrsi       a7, 0x340, 0
                  slliw        a6, ra, 21
                  c.li         a0, -1
                  divuw        t6, a4, s10
                  sub          s9, s3, s10
                  c.addi       a0, -1
                  remu         a3, t4, s7
                  c.and        a5, a3
                  c.bnez       a0, 803f
                  c.srai       a2, 30
                  c.slli       tp, 12
                  c.ebreak;c.nop;
                  divuw        gp, t2, tp
                  c.andi       a5, -1
                  sraw         a7, s9, ra
                  slti         s3, a7, -337
                  mulhsu       s3, t0, a1
                  lui          t0, 707107
                  sra          zero, a4, s9
                  srliw        a3, s5, 31
                  csrrsi       a6, 0x340, 18
                  mulhsu       t0, a6, a2
                  c.addi       s2, 5
                  slt          s9, t3, t4
                  srliw        s0, s9, 22
                  c.addi       a1, -1
                  c.addw       a2, a5
                  csrrw        t0, 0x340, gp
803:              c.slli       a0, 29
                  c.addi       s11, 17
                  c.slli       t1, 12
                  sraw         t6, t6, a3
                  nop
                  sra          ra, zero, a2
                  c.slli       gp, 21
                  slli         s7, s8, 39
                  c.addi       tp, -1
                  and          tp, s5, s6
                  c.mv         tp, t2
                  rem          s10, s2, s3
                  remuw        s5, s4, s7
                  mulw         t1, s9, t4
                  c.bnez       s0, 820f
                  sllw         a6, a3, a0
                  mul          a3, gp, t4
820:              beq          a1, s8, 840f
                  mulw         s3, s0, a4
                  divuw        s3, t2, t0
                  csrrci       ra, 0x340, 0
                  mul          a7, s8, s5
                  bne          a3, t2, 832f
                  csrrs        tp, 0x340, s6
                  blt          s3, a6, 842f
                  srliw        a2, s8, 15
                  csrrci       t6, 0x340, 0
                  fence
                  csrrs        s3, 0x340, a1
832:              bge          t3, t6, 846f
                  remu         s2, s2, s2
                  remu         ra, a2, a4
                  c.mv         a7, t0
                  .4byte 0x00100073 # ebreak
                  c.srai       s0, 13
                  xori         t0, t4, 989
                  .4byte 0x00100073 # ebreak
840:              c.addi       s0, 3
                  addi         a3, a3, 1104
842:              fence.i
                  c.addi16sp   sp, -16
                  c.bnez       a3, 859f
                  bne          sp, s11, 858f
846:              rem          a7, s8, zero
                  c.lui        ra, 24
                  sll          tp, a6, a4
                  mulhu        s4, s9, s9
                  andi         ra, sp, -2035
                  fence.i
                  csrrsi       t6, 0x340, 28
                  addw         s4, t6, s10
                  slli         a1, s5, 52
                  remuw        a4, s8, s8
                  c.li         s8, 18
                  andi         s8, t5, -1293
858:              sll          s5, t0, a6
859:              c.subw       a2, a2
                  c.nop
                  bltu         s5, a2, 881f
                  mulh         s5, s1, a5
                  andi         t1, zero, 1821
                  csrrwi       s5, 0x340, 24
                  beq          zero, s4, 884f
                  srl          s2, ra, a2
                  csrrs        t3, 0x340, s10
                  c.or         a2, a0
                  xor          tp, zero, t5
                  c.or         a3, a1
                  blt          a4, t4, 872f
872:              c.addiw      tp, 8
                  c.addiw      s0, -1
                  sllw         s4, s2, ra
                  and          a0, s6, t5
                  c.nop
                  addi         a6, a2, -2014
                  .4byte 0x00100073 # ebreak
                  c.beqz       a0, 887f
                  c.addi16sp   sp, 224
881:              add          tp, sp, s2
                  c.lui        ra, 9
                  c.lui        a1, 2
884:              divw         t3, t2, zero
                  csrrci       a7, 0x340, 0
                  .4byte 0x00100073 # ebreak
887:              srai         ra, a0, 63
                  mul          s0, a1, s0
                  lui          a7, 211195
                  fence
                  csrrw        t5, 0x340, s3
                  andi         tp, a3, 432
                  csrrci       a3, 0x340, 29
                  c.li         sp, 7
                  c.lui        t1, 29
                  srai         tp, zero, 22
                  mulhu        s9, s9, gp
                  sraw         ra, t0, sp
                  c.add        s11, s8
                  c.nop
                  c.addi16sp   sp, -16
                  rem          a2, a3, t2
                  slli         s8, s3, 8
                  or           a4, s4, t0
                  c.addw       a4, s1
                  srli         s5, t1, 53
                  bne          t6, s6, 908f
908:              addi         a4, sp, -1834
                  remw         a3, zero, s1
                  srl          ra, t3, s3
                  csrrci       a6, 0x340, 0
                  srlw         s8, s3, s3
                  c.bnez       s0, 926f
                  remuw        a5, a5, t0
                  div          a5, t5, a6
                  c.bnez       a0, 920f
                  c.li         gp, -1
                  srlw         s0, ra, s6
                  sllw         s4, a3, s10
920:              csrrwi       a7, 0x340, 1
                  c.andi       a3, 30
                  c.xor        a1, a5
                  sraiw        gp, s1, 21
                  c.srai       a2, 17
                  divuw        a0, a0, s10
926:              csrrw        s5, 0x340, t3
                  mulhu        s11, a5, s3
                  srai         t2, ra, 33
                  or           s10, s3, sp
                  srl          t6, a2, t0
                  c.slli       s10, 1
                  srlw         t6, s8, a7
                  sll          s3, s1, s2
                  bltu         s1, a4, 950f
                  bltu         s2, s4, 950f
                  sltu         a7, a4, t4
                  csrrwi       a3, 0x340, 23
                  c.andi       a4, -1
                  fence.i
                  sraw         s2, s6, s4
                  divw         sp, zero, s10
                  mulh         a6, s11, s2
                  c.ebreak;c.nop;
                  c.slli       ra, 13
                  lui          s0, 897811
                  blt          zero, s0, 966f
                  fence.i
                  c.or         a1, a3
                  csrrs        s10, 0x340, zero
950:              auipc        t3, 820444
                  c.sub        a0, a5
                  sltiu        s10, a0, 837
                  c.sub        a3, a1
                  sraw         s8, s5, s1
                  divu         s4, s8, s5
                  sraiw        t6, s0, 9
                  c.nop
                  c.slli       s9, 10
                  c.andi       a1, -1
                  addiw        a6, t2, -417
                  c.li         s8, 14
                  c.addiw      s9, 13
                  csrrs        a4, 0x340, s0
                  csrrsi       tp, 0x340, 0
                  remuw        t3, t0, a6
966:              c.xor        a2, a0
                  bne          a5, a6, 976f
                  fence.i
                  beq          t3, a7, 973f
                  sltu         a0, t0, a5
                  or           s0, a0, a1
                  fence.i
973:              srl          t1, ra, a3
                  divu         s2, ra, zero
                  remw         a6, a0, a2
976:              csrrw        t5, 0x340, s5
                  xor          a6, s0, a6
                  csrrw        a3, 0x340, gp
                  xor          sp, t5, t0
                  auipc        s7, 990194
                  nop
                  add          a2, s3, t5
                  c.addiw      t6, 24
                  c.subw       a5, a1
                  mulh         s7, s0, a1
                  .4byte 0x00100073 # ebreak
                  fence.i
                  srlw         t1, t5, zero
                  ori          a7, a2, -853
                  c.mv         a7, s10
                  csrrci       s10, 0x340, 25
                  divuw        a3, a6, s3
                  mulhsu       s3, s3, t4
                  sub          ra, s1, a6
                  c.xor        a4, a1
                  sll          a1, sp, t5
                  remw         s0, t6, gp
                  c.addi       a4, -1
                  auipc        a5, 924999
                  lui          a6, 115606
                  add          s8, s5, a1
                  c.beqz       a4, 1012f
                  srai         a7, s8, 38
                  bgeu         s11, s3, 1009f
                  csrrsi       s0, 0x340, 13
                  bne          ra, t3, 1012f
                  sll          t5, s8, zero
                  slli         t5, gp, 20
1009:             c.mv         a6, t6
                  subw         s4, gp, ra
                  bge          s0, t3, 1026f
1012:             bgeu         t0, t2, 1020f
                  csrrsi       s2, 0x340, 13
                  blt          sp, a6, 1029f
                  bge          s11, t1, 1019f
                  andi         t6, s10, 1886
                  remw         a2, a3, s4
                  slli         ra, t1, 62
1019:             divw         t6, t4, s7
1020:             auipc        a3, 1026219
                  bne          t0, a4, 1040f
                  divw         t2, tp, a1
                  c.add        tp, a1
                  c.mv         s8, s7
                  c.addiw      a4, -1
1026:             divu         s0, s2, s6
                  remw         t3, a7, a5
                  csrrci       t5, 0x340, 0
1029:             mul          s11, s8, s11
                  c.beqz       a5, 1045f
                  divw         s7, a0, s1
                  c.slli       a7, 17
                  addiw        t1, s11, -1975
                  srl          a3, zero, a3
                  mulw         t0, s8, s5
                  beq          s11, s8, 1041f
                  divuw        t2, a3, s6
                  divu         s3, s3, s2
                  mulh         a7, a6, t0
1040:             slt          s3, t3, a4
1041:             csrrsi       t0, 0x340, 24
                  csrrs        a0, 0x340, s7
                  slti         s10, s3, -614
                  add          sp, ra, t2
1045:             srlw         t5, s7, a6
                  beq          t3, s0, 1066f
                  c.sub        a2, a4
                  srl          t0, s0, a0
                  ori          s7, s8, 1765
                  c.ebreak;c.nop;
                  c.lui        ra, 3
                  c.srli       a1, 9
                  sll          t0, s8, s6
                  fence
                  divuw        t2, a2, a0
                  remu         a1, a0, t2
                  addi         t1, gp, -198
                  slliw        a6, tp, 1
                  csrrsi       s5, 0x340, 0
                  c.srai       a3, 16
                  c.add        t1, s11
                  sub          t0, t0, s10
                  fence
                  add          s7, ra, s8
                  addiw        t0, gp, 1461
1066:             csrrs        s9, 0x340, t0
                  or           t0, s10, s1
                  csrrw        a5, 0x340, t1
                  xor          s4, a2, s7
                  auipc        s3, 563760
                  sraiw        a7, zero, 6
                  mulhsu       t6, s7, s3
                  c.and        a1, s1
                  remu         t1, a3, ra
                  addw         t2, t5, ra
                  subw         s9, s11, a7
                  c.mv         s0, a2
                  divw         a4, t6, s0
                  c.andi       a0, -1
                  c.addw       a5, s0
                  csrrc        a5, 0x340, a3
                  remuw        s4, t2, a1
                  csrrwi       ra, 0x340, 21
                  subw         gp, a4, s5
                  c.addi4spn   a5, sp, 112
                  ori          a5, t0, -1256
                  c.addw       a3, a1
                  remuw        s4, s7, t2
                  c.li         sp, -1
                  sraw         tp, t3, t2
                  c.addiw      a0, 31
                  nop
                  c.ebreak;c.nop;
                  and          s10, t3, s1
                  c.addi       s0, 24
                  csrrw        s8, 0x340, a4
                  c.addi16sp   sp, -16
                  addw         s4, s0, a7
                  beq          s6, s10, 1119f
                  c.beqz       a3, 1108f
                  sub          t5, a0, a1
                  rem          a5, a6, s1
                  c.and        a3, a3
                  blt          s3, a2, 1111f
                  remu         a7, s1, s6
                  remu         ra, s2, t3
                  beq          t6, a2, 1124f
1108:             remu         t5, s4, zero
                  sraw         ra, s3, a0
                  c.nop
1111:             bne          s11, s10, 1124f
                  csrrci       a5, 0x340, 14
                  divu         tp, zero, ra
                  c.srli       s0, 13
                  sltu         s11, s2, s7
                  sltiu        t0, s9, -1356
                  srl          s7, s0, a0
                  c.slli       gp, 10
1119:             andi         s7, s9, 1676
                  slti         tp, t2, 1145
                  .4byte 0x00100073 # ebreak
                  divuw        s3, t6, s11
                  slliw        s7, a5, 31
1124:             auipc        t0, 1003550
                  remu         s0, t0, t2
                  addw         s11, t4, a6
                  mul          a2, t3, s8
                  csrrwi       a2, 0x340, 2
                  mul          a7, t4, a0
                  blt          s7, s8, 1146f
                  c.addi4spn   a2, sp, 544
                  bgeu         t0, t2, 1134f
                  c.nop
1134:             csrrc        t1, 0x340, s7
                  or           t6, t5, s2
                  c.srli       a4, 29
                  blt          sp, s4, 1138f
1138:             addw         s2, s11, t6
                  mulw         s3, a4, s6
                  c.sub        a1, s0
                  c.andi       a5, 6
                  c.srai       a5, 11
                  srlw         s5, s11, zero
                  c.addiw      a7, 22
                  remu         s5, t3, s7
1146:             c.slli       s4, 16
                  c.ebreak;c.nop;
                  beq          sp, sp, 1164f
                  csrrci       t0, 0x340, 3
                  c.or         a0, s1
                  mulhu        s10, s10, a3
                  csrrwi       zero, 0x340, 15
                  c.addi       a2, 9
                  .4byte 0x00100073 # ebreak
                  c.slli       s9, 29
                  csrrc        s3, 0x340, s1
                  c.mv         s11, sp
                  c.bnez       a5, 1161f
                  csrrs        t2, 0x340, a6
                  c.xor        a4, a1
1161:             c.sub        a1, a5
                  mul          t6, a1, ra
                  c.sub        a0, a3
1164:             c.or         a4, a4
                  c.sub        s0, a2
                  c.srli       a2, 5
                  sub          t2, s1, a5
                  mulhu        t5, s6, a7
                  remu         a7, zero, s4
                  c.srai       a5, 26
                  remu         t1, t0, a6
                  auipc        s9, 866371
                  csrrsi       s8, 0x340, 0
                  nop
                  rem          s5, t3, a6
                  mulhsu       t2, s4, a6
                  or           a6, t2, s9
                  sra          t0, a7, t4
                  srlw         t6, t5, t4
                  sllw         ra, s8, ra
                  c.nop
                  .4byte 0x00100073 # ebreak
                  divw         a2, s5, t5
                  nop
                  subw         gp, t2, tp
                  sraiw        sp, a0, 9
                  sll          t1, sp, a3
                  beq          a4, s6, 1207f
                  addi         gp, a3, -280
                  rem          s8, s5, a6
                  c.li         s9, 19
                  sub          a3, a0, t6
                  c.and        a1, a1
                  c.nop
                  divu         tp, tp, a3
                  divw         s4, a4, zero
                  mulhu        a2, s6, s5
                  slliw        zero, s9, 11
                  or           a0, t2, s10
                  or           gp, s9, s6
                  c.add        s2, s3
                  bne          ra, a3, 1203f
1203:             sraw         t2, a3, a5
                  sraiw        s9, a5, 18
                  sraiw        s11, s3, 28
                  c.and        a5, a2
1207:             sraiw        a3, s8, 5
                  c.mv         s11, s6
                  blt          sp, t1, 1222f
                  rem          s0, s10, t2
                  c.srai       a2, 18
                  srliw        a4, t5, 9
                  sra          s5, gp, s10
                  c.sub        a4, a2
                  lui          a4, 910576
                  sub          s10, t1, sp
                  add          s10, a3, a1
                  c.slli       t6, 18
                  addiw        a5, t6, 1667
                  srlw         a6, a1, gp
                  subw         sp, t2, t5
1222:             csrrc        t3, 0x340, t5
                  addi         s10, s2, -1151
                  fence
                  slli         gp, t2, 5
                  c.addw       a5, a3
                  csrrw        a3, 0x340, t2
                  slli         s4, s8, 60
                  beq          a3, s7, 1245f
                  slliw        s7, sp, 24
                  slt          s10, tp, s4
                  csrrw        s5, 0x340, t2
                  fence
                  csrrwi       gp, 0x340, 12
                  csrrs        t1, 0x340, zero
                  c.nop
                  lui          s4, 773251
                  slliw        s3, s4, 13
                  mulh         a4, s11, t6
                  csrrwi       tp, 0x340, 17
                  mulhsu       s10, s0, s6
                  sub          a7, a0, s6
                  sltu         s8, s7, t6
                  slti         t3, t3, -906
1245:             remuw        s10, s6, tp
                  c.addi       s0, 19
                  div          s4, t5, t1
                  c.and        a2, a4
                  sub          s7, s7, ra
                  remu         a7, s7, t4
                  c.beqz       a0, 1265f
                  sraiw        a5, t4, 2
                  divw         ra, a6, t1
                  xor          s8, a3, a0
                  srl          s4, a3, a0
                  or           ra, tp, gp
                  c.li         s7, 3
                  c.addi       a5, -1
                  bne          a2, ra, 1274f
                  sltu         gp, s6, a1
                  mul          t2, s5, a6
                  c.subw       a2, s0
                  c.slli       s9, 5
                  blt          t2, a7, 1268f
1265:             bne          a5, s11, 1284f
                  c.addi16sp   sp, -16
                  addw         s10, t1, t4
1268:             blt          a1, t1, 1277f
                  remw         t0, s3, s3
                  xori         s2, t3, -1803
                  remuw        s8, s5, zero
                  c.ebreak;c.nop;
                  mulhsu       s0, a5, sp
1274:             .4byte 0x00100073 # ebreak
                  sraiw        s5, t1, 14
                  c.subw       a0, a0
1277:             csrrw        gp, 0x340, s1
                  mulh         gp, a0, a7
                  c.lui        a7, 21
                  slt          gp, s3, s8
                  c.addi       s2, 28
                  remu         a7, gp, s7
                  bgeu         s11, a0, 1298f
1284:             blt          t4, s2, 1292f
                  srai         a7, a4, 8
                  add          t6, a6, a1
                  c.addiw      sp, -1
                  sub          t5, s4, a7
                  subw         a4, gp, a0
                  sraiw        a7, s2, 9
                  divu         sp, a1, a3
1292:             c.lui        s9, 12
                  fence
                  c.srli       a5, 5
                  c.slli       t5, 9
                  c.ebreak;c.nop;
                  bne          s10, s1, 1303f
1298:             c.addw       a2, a1
                  remuw        a5, s1, s0
                  bne          s2, s0, 1315f
                  remu         ra, t1, s1
                  csrrs        zero, 0x340, s10
1303:             beq          t4, a1, 1316f
                  or           s11, a2, s3
                  c.addw       s0, s0
                  c.srli       a4, 16
                  slli         t2, sp, 49
                  sra          s0, gp, zero
                  and          s5, s9, tp
                  ori          a4, t4, 657
                  c.or         a2, a5
                  csrrsi       a7, 0x340, 17
                  c.add        t6, s1
                  auipc        s9, 956090
1315:             c.bnez       a0, 1332f
1316:             bltu         s4, a4, 1321f
                  slt          s2, s11, s4
                  slli         t2, ra, 62
                  c.add        a3, a0
                  srai         t0, a7, 2
1321:             c.sub        s0, s1
                  srli         s7, a4, 43
                  sllw         s0, t5, s5
                  rem          a3, t2, tp
                  srl          gp, sp, a5
                  sltiu        a7, sp, -1670
                  rem          ra, tp, t6
                  c.srli       s0, 25
                  c.lui        s0, 13
                  or           s10, a3, s10
                  c.mv         s0, s6
1332:             csrrs        s0, 0x340, t2
                  fence
                  sub          a7, t5, ra
                  mulhu        a3, t0, t5
                  c.or         a1, s0
                  c.sub        s0, a1
                  c.mv         t6, s9
                  .4byte 0x00100073 # ebreak
                  c.andi       a4, 22
                  srli         a1, s0, 51
                  nop
                  c.xor        a4, a3
                  c.addi16sp   sp, -16
                  c.xor        a2, a5
                  csrrci       zero, 0x340, 0
                  slti         t2, zero, -227
                  bgeu         s1, sp, 1364f
                  beq          s7, s9, 1362f
                  lui          s8, 834387
                  srlw         a2, s8, tp
                  c.addi16sp   sp, 32
                  nop
                  mul          a7, s11, t6
                  c.ebreak;c.nop;
                  c.ebreak;c.nop;
                  nop
                  sll          gp, t0, s9
                  .4byte 0x00100073 # ebreak
                  mulhsu       t0, ra, a3
                  auipc        a6, 30905
1362:             c.nop
                  csrrci       a1, 0x340, 0
1364:             bltu         t2, sp, 1384f
                  div          s0, t3, a3
                  add          s7, sp, tp
                  fence
                  csrrw        a7, 0x340, t0
                  c.li         gp, -1
                  or           s7, ra, s6
                  bge          s1, s2, 1378f
                  sllw         a6, a5, t2
                  nop
                  sltu         s9, s5, s3
                  or           t6, a2, a3
                  c.add        a1, s2
                  c.srli       a2, 6
1378:             c.slli       a6, 12
                  divw         tp, s1, a0
                  fence.i
                  or           a1, s11, s11
                  c.andi       s0, -1
                  or           s5, s3, s2
1384:             auipc        sp, 1022420
                  beq          a2, ra, 1401f
                  divu         s3, a5, s10
                  c.addiw      a5, 7
                  c.andi       a3, -1
                  rem          s7, s10, a3
                  divu         a0, sp, a3
                  remu         gp, a2, t2
                  andi         a0, a4, 434
                  blt          tp, t5, 1413f
                  fence
                  sltu         s9, gp, s1
                  slti         s3, a1, 892
                  c.beqz       a4, 1401f
                  c.addi16sp   sp, -16
                  c.li         a6, -1
                  bne          t0, zero, 1419f
1401:             divw         a1, tp, s6
                  c.nop
                  sltiu        tp, ra, 1195
                  sub          a4, s7, a6
                  sraiw        t6, a2, 5
                  and          gp, a5, t0
                  c.or         a1, a3
                  srlw         a2, a5, a2
                  c.xor        a2, a2
                  bgeu         s0, s6, 1430f
                  c.subw       s0, a1
                  c.beqz       a1, 1417f
1413:             remuw        tp, gp, sp
                  divuw        t6, s7, sp
                  remu         zero, a5, gp
                  ori          s8, s7, -459
1417:             remuw        a5, s5, s8
                  sllw         s5, a6, gp
1419:             bgeu         a5, s10, 1433f
                  div          a7, t2, s5
                  or           s5, t3, s7
                  c.addi4spn   a1, sp, 480
                  sltu         s10, s5, s1
                  sltu         sp, t0, ra
                  divw         a7, t5, ra
                  c.lui        s9, 1
                  c.and        a5, a4
                  xor          a6, s8, t0
                  rem          ra, t1, a1
1430:             c.srai       a2, 26
                  bgeu         s8, a5, 1433f
                  slti         a4, ra, 1054
1433:             c.add        a5, s6
                  beq          s5, t0, 1444f
                  srli         ra, s10, 54
                  srliw        a3, s1, 13
                  c.bnez       a4, 1444f
                  slliw        a6, s1, 14
                  addiw        a2, s4, -1717
                  c.srai       a2, 14
                  sll          s9, s5, a5
                  lui          s9, 367257
                  srli         s7, sp, 23
1444:             c.addiw      s4, 1
                  lui          s8, 255986
                  ld           s5, 8(t4)
                  addi         t4, t4, 16
                  csrrs        tp, 0x340, a4
                  sraiw        t3, a5, 30
2348:             addi x19, x21, 0
2348:             jalr x19, x19, 0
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
                  addi x9, x9, -4
                  sd  x29, (x9)
                  add x29, x9, zero
                  addi x29, x29, -256
                  sd  x1, 8(x29)
                  sd  x2, 16(x29)
                  sd  x3, 24(x29)
                  sd  x4, 32(x29)
                  sd  x5, 40(x29)
                  sd  x6, 48(x29)
                  sd  x7, 56(x29)
                  sd  x8, 64(x29)
                  sd  x9, 72(x29)
                  sd  x10, 80(x29)
                  sd  x11, 88(x29)
                  sd  x12, 96(x29)
                  sd  x13, 104(x29)
                  sd  x14, 112(x29)
                  sd  x15, 120(x29)
                  sd  x16, 128(x29)
                  sd  x17, 136(x29)
                  sd  x18, 144(x29)
                  sd  x19, 152(x29)
                  sd  x20, 160(x29)
                  sd  x21, 168(x29)
                  sd  x22, 176(x29)
                  sd  x23, 184(x29)
                  sd  x24, 192(x29)
                  sd  x25, 200(x29)
                  sd  x26, 208(x29)
                  sd  x27, 216(x29)
                  sd  x28, 224(x29)
                  sd  x29, 232(x29)
                  sd  x30, 240(x29)
                  sd  x31, 248(x29)
                  add x9, x29, zero
                  csrr x7, 0x342 # MCAUSE
                  srli x7, x7, 0x3f
                  beqz x7, 1f
                  j mmode_intr_handler
                  1: la x22, test_done
                  jalr x0, x22, 0

mmode_intr_vector_2:
                  addi x9, x9, -4
                  sd  x29, (x9)
                  add x29, x9, zero
                  addi x29, x29, -256
                  sd  x1, 8(x29)
                  sd  x2, 16(x29)
                  sd  x3, 24(x29)
                  sd  x4, 32(x29)
                  sd  x5, 40(x29)
                  sd  x6, 48(x29)
                  sd  x7, 56(x29)
                  sd  x8, 64(x29)
                  sd  x9, 72(x29)
                  sd  x10, 80(x29)
                  sd  x11, 88(x29)
                  sd  x12, 96(x29)
                  sd  x13, 104(x29)
                  sd  x14, 112(x29)
                  sd  x15, 120(x29)
                  sd  x16, 128(x29)
                  sd  x17, 136(x29)
                  sd  x18, 144(x29)
                  sd  x19, 152(x29)
                  sd  x20, 160(x29)
                  sd  x21, 168(x29)
                  sd  x22, 176(x29)
                  sd  x23, 184(x29)
                  sd  x24, 192(x29)
                  sd  x25, 200(x29)
                  sd  x26, 208(x29)
                  sd  x27, 216(x29)
                  sd  x28, 224(x29)
                  sd  x29, 232(x29)
                  sd  x30, 240(x29)
                  sd  x31, 248(x29)
                  add x9, x29, zero
                  csrr x7, 0x342 # MCAUSE
                  srli x7, x7, 0x3f
                  beqz x7, 1f
                  j mmode_intr_handler
                  1: la x22, test_done
                  jalr x0, x22, 0

mmode_intr_vector_3:
                  addi x9, x9, -4
                  sd  x29, (x9)
                  add x29, x9, zero
                  addi x29, x29, -256
                  sd  x1, 8(x29)
                  sd  x2, 16(x29)
                  sd  x3, 24(x29)
                  sd  x4, 32(x29)
                  sd  x5, 40(x29)
                  sd  x6, 48(x29)
                  sd  x7, 56(x29)
                  sd  x8, 64(x29)
                  sd  x9, 72(x29)
                  sd  x10, 80(x29)
                  sd  x11, 88(x29)
                  sd  x12, 96(x29)
                  sd  x13, 104(x29)
                  sd  x14, 112(x29)
                  sd  x15, 120(x29)
                  sd  x16, 128(x29)
                  sd  x17, 136(x29)
                  sd  x18, 144(x29)
                  sd  x19, 152(x29)
                  sd  x20, 160(x29)
                  sd  x21, 168(x29)
                  sd  x22, 176(x29)
                  sd  x23, 184(x29)
                  sd  x24, 192(x29)
                  sd  x25, 200(x29)
                  sd  x26, 208(x29)
                  sd  x27, 216(x29)
                  sd  x28, 224(x29)
                  sd  x29, 232(x29)
                  sd  x30, 240(x29)
                  sd  x31, 248(x29)
                  add x9, x29, zero
                  csrr x7, 0x342 # MCAUSE
                  srli x7, x7, 0x3f
                  beqz x7, 1f
                  j mmode_intr_handler
                  1: la x22, test_done
                  jalr x0, x22, 0

mmode_intr_vector_4:
                  addi x9, x9, -4
                  sd  x29, (x9)
                  add x29, x9, zero
                  addi x29, x29, -256
                  sd  x1, 8(x29)
                  sd  x2, 16(x29)
                  sd  x3, 24(x29)
                  sd  x4, 32(x29)
                  sd  x5, 40(x29)
                  sd  x6, 48(x29)
                  sd  x7, 56(x29)
                  sd  x8, 64(x29)
                  sd  x9, 72(x29)
                  sd  x10, 80(x29)
                  sd  x11, 88(x29)
                  sd  x12, 96(x29)
                  sd  x13, 104(x29)
                  sd  x14, 112(x29)
                  sd  x15, 120(x29)
                  sd  x16, 128(x29)
                  sd  x17, 136(x29)
                  sd  x18, 144(x29)
                  sd  x19, 152(x29)
                  sd  x20, 160(x29)
                  sd  x21, 168(x29)
                  sd  x22, 176(x29)
                  sd  x23, 184(x29)
                  sd  x24, 192(x29)
                  sd  x25, 200(x29)
                  sd  x26, 208(x29)
                  sd  x27, 216(x29)
                  sd  x28, 224(x29)
                  sd  x29, 232(x29)
                  sd  x30, 240(x29)
                  sd  x31, 248(x29)
                  add x9, x29, zero
                  csrr x7, 0x342 # MCAUSE
                  srli x7, x7, 0x3f
                  beqz x7, 1f
                  j mmode_intr_handler
                  1: la x22, test_done
                  jalr x0, x22, 0

mmode_intr_vector_5:
                  addi x9, x9, -4
                  sd  x29, (x9)
                  add x29, x9, zero
                  addi x29, x29, -256
                  sd  x1, 8(x29)
                  sd  x2, 16(x29)
                  sd  x3, 24(x29)
                  sd  x4, 32(x29)
                  sd  x5, 40(x29)
                  sd  x6, 48(x29)
                  sd  x7, 56(x29)
                  sd  x8, 64(x29)
                  sd  x9, 72(x29)
                  sd  x10, 80(x29)
                  sd  x11, 88(x29)
                  sd  x12, 96(x29)
                  sd  x13, 104(x29)
                  sd  x14, 112(x29)
                  sd  x15, 120(x29)
                  sd  x16, 128(x29)
                  sd  x17, 136(x29)
                  sd  x18, 144(x29)
                  sd  x19, 152(x29)
                  sd  x20, 160(x29)
                  sd  x21, 168(x29)
                  sd  x22, 176(x29)
                  sd  x23, 184(x29)
                  sd  x24, 192(x29)
                  sd  x25, 200(x29)
                  sd  x26, 208(x29)
                  sd  x27, 216(x29)
                  sd  x28, 224(x29)
                  sd  x29, 232(x29)
                  sd  x30, 240(x29)
                  sd  x31, 248(x29)
                  add x9, x29, zero
                  csrr x7, 0x342 # MCAUSE
                  srli x7, x7, 0x3f
                  beqz x7, 1f
                  j mmode_intr_handler
                  1: la x22, test_done
                  jalr x0, x22, 0

mmode_intr_vector_6:
                  addi x9, x9, -4
                  sd  x29, (x9)
                  add x29, x9, zero
                  addi x29, x29, -256
                  sd  x1, 8(x29)
                  sd  x2, 16(x29)
                  sd  x3, 24(x29)
                  sd  x4, 32(x29)
                  sd  x5, 40(x29)
                  sd  x6, 48(x29)
                  sd  x7, 56(x29)
                  sd  x8, 64(x29)
                  sd  x9, 72(x29)
                  sd  x10, 80(x29)
                  sd  x11, 88(x29)
                  sd  x12, 96(x29)
                  sd  x13, 104(x29)
                  sd  x14, 112(x29)
                  sd  x15, 120(x29)
                  sd  x16, 128(x29)
                  sd  x17, 136(x29)
                  sd  x18, 144(x29)
                  sd  x19, 152(x29)
                  sd  x20, 160(x29)
                  sd  x21, 168(x29)
                  sd  x22, 176(x29)
                  sd  x23, 184(x29)
                  sd  x24, 192(x29)
                  sd  x25, 200(x29)
                  sd  x26, 208(x29)
                  sd  x27, 216(x29)
                  sd  x28, 224(x29)
                  sd  x29, 232(x29)
                  sd  x30, 240(x29)
                  sd  x31, 248(x29)
                  add x9, x29, zero
                  csrr x7, 0x342 # MCAUSE
                  srli x7, x7, 0x3f
                  beqz x7, 1f
                  j mmode_intr_handler
                  1: la x22, test_done
                  jalr x0, x22, 0

mmode_intr_vector_7:
                  addi x9, x9, -4
                  sd  x29, (x9)
                  add x29, x9, zero
                  addi x29, x29, -256
                  sd  x1, 8(x29)
                  sd  x2, 16(x29)
                  sd  x3, 24(x29)
                  sd  x4, 32(x29)
                  sd  x5, 40(x29)
                  sd  x6, 48(x29)
                  sd  x7, 56(x29)
                  sd  x8, 64(x29)
                  sd  x9, 72(x29)
                  sd  x10, 80(x29)
                  sd  x11, 88(x29)
                  sd  x12, 96(x29)
                  sd  x13, 104(x29)
                  sd  x14, 112(x29)
                  sd  x15, 120(x29)
                  sd  x16, 128(x29)
                  sd  x17, 136(x29)
                  sd  x18, 144(x29)
                  sd  x19, 152(x29)
                  sd  x20, 160(x29)
                  sd  x21, 168(x29)
                  sd  x22, 176(x29)
                  sd  x23, 184(x29)
                  sd  x24, 192(x29)
                  sd  x25, 200(x29)
                  sd  x26, 208(x29)
                  sd  x27, 216(x29)
                  sd  x28, 224(x29)
                  sd  x29, 232(x29)
                  sd  x30, 240(x29)
                  sd  x31, 248(x29)
                  add x9, x29, zero
                  csrr x7, 0x342 # MCAUSE
                  srli x7, x7, 0x3f
                  beqz x7, 1f
                  j mmode_intr_handler
                  1: la x22, test_done
                  jalr x0, x22, 0

mmode_intr_vector_8:
                  addi x9, x9, -4
                  sd  x29, (x9)
                  add x29, x9, zero
                  addi x29, x29, -256
                  sd  x1, 8(x29)
                  sd  x2, 16(x29)
                  sd  x3, 24(x29)
                  sd  x4, 32(x29)
                  sd  x5, 40(x29)
                  sd  x6, 48(x29)
                  sd  x7, 56(x29)
                  sd  x8, 64(x29)
                  sd  x9, 72(x29)
                  sd  x10, 80(x29)
                  sd  x11, 88(x29)
                  sd  x12, 96(x29)
                  sd  x13, 104(x29)
                  sd  x14, 112(x29)
                  sd  x15, 120(x29)
                  sd  x16, 128(x29)
                  sd  x17, 136(x29)
                  sd  x18, 144(x29)
                  sd  x19, 152(x29)
                  sd  x20, 160(x29)
                  sd  x21, 168(x29)
                  sd  x22, 176(x29)
                  sd  x23, 184(x29)
                  sd  x24, 192(x29)
                  sd  x25, 200(x29)
                  sd  x26, 208(x29)
                  sd  x27, 216(x29)
                  sd  x28, 224(x29)
                  sd  x29, 232(x29)
                  sd  x30, 240(x29)
                  sd  x31, 248(x29)
                  add x9, x29, zero
                  csrr x7, 0x342 # MCAUSE
                  srli x7, x7, 0x3f
                  beqz x7, 1f
                  j mmode_intr_handler
                  1: la x22, test_done
                  jalr x0, x22, 0

mmode_intr_vector_9:
                  addi x9, x9, -4
                  sd  x29, (x9)
                  add x29, x9, zero
                  addi x29, x29, -256
                  sd  x1, 8(x29)
                  sd  x2, 16(x29)
                  sd  x3, 24(x29)
                  sd  x4, 32(x29)
                  sd  x5, 40(x29)
                  sd  x6, 48(x29)
                  sd  x7, 56(x29)
                  sd  x8, 64(x29)
                  sd  x9, 72(x29)
                  sd  x10, 80(x29)
                  sd  x11, 88(x29)
                  sd  x12, 96(x29)
                  sd  x13, 104(x29)
                  sd  x14, 112(x29)
                  sd  x15, 120(x29)
                  sd  x16, 128(x29)
                  sd  x17, 136(x29)
                  sd  x18, 144(x29)
                  sd  x19, 152(x29)
                  sd  x20, 160(x29)
                  sd  x21, 168(x29)
                  sd  x22, 176(x29)
                  sd  x23, 184(x29)
                  sd  x24, 192(x29)
                  sd  x25, 200(x29)
                  sd  x26, 208(x29)
                  sd  x27, 216(x29)
                  sd  x28, 224(x29)
                  sd  x29, 232(x29)
                  sd  x30, 240(x29)
                  sd  x31, 248(x29)
                  add x9, x29, zero
                  csrr x7, 0x342 # MCAUSE
                  srli x7, x7, 0x3f
                  beqz x7, 1f
                  j mmode_intr_handler
                  1: la x22, test_done
                  jalr x0, x22, 0

mmode_intr_vector_10:
                  addi x9, x9, -4
                  sd  x29, (x9)
                  add x29, x9, zero
                  addi x29, x29, -256
                  sd  x1, 8(x29)
                  sd  x2, 16(x29)
                  sd  x3, 24(x29)
                  sd  x4, 32(x29)
                  sd  x5, 40(x29)
                  sd  x6, 48(x29)
                  sd  x7, 56(x29)
                  sd  x8, 64(x29)
                  sd  x9, 72(x29)
                  sd  x10, 80(x29)
                  sd  x11, 88(x29)
                  sd  x12, 96(x29)
                  sd  x13, 104(x29)
                  sd  x14, 112(x29)
                  sd  x15, 120(x29)
                  sd  x16, 128(x29)
                  sd  x17, 136(x29)
                  sd  x18, 144(x29)
                  sd  x19, 152(x29)
                  sd  x20, 160(x29)
                  sd  x21, 168(x29)
                  sd  x22, 176(x29)
                  sd  x23, 184(x29)
                  sd  x24, 192(x29)
                  sd  x25, 200(x29)
                  sd  x26, 208(x29)
                  sd  x27, 216(x29)
                  sd  x28, 224(x29)
                  sd  x29, 232(x29)
                  sd  x30, 240(x29)
                  sd  x31, 248(x29)
                  add x9, x29, zero
                  csrr x7, 0x342 # MCAUSE
                  srli x7, x7, 0x3f
                  beqz x7, 1f
                  j mmode_intr_handler
                  1: la x22, test_done
                  jalr x0, x22, 0

mmode_intr_vector_11:
                  addi x9, x9, -4
                  sd  x29, (x9)
                  add x29, x9, zero
                  addi x29, x29, -256
                  sd  x1, 8(x29)
                  sd  x2, 16(x29)
                  sd  x3, 24(x29)
                  sd  x4, 32(x29)
                  sd  x5, 40(x29)
                  sd  x6, 48(x29)
                  sd  x7, 56(x29)
                  sd  x8, 64(x29)
                  sd  x9, 72(x29)
                  sd  x10, 80(x29)
                  sd  x11, 88(x29)
                  sd  x12, 96(x29)
                  sd  x13, 104(x29)
                  sd  x14, 112(x29)
                  sd  x15, 120(x29)
                  sd  x16, 128(x29)
                  sd  x17, 136(x29)
                  sd  x18, 144(x29)
                  sd  x19, 152(x29)
                  sd  x20, 160(x29)
                  sd  x21, 168(x29)
                  sd  x22, 176(x29)
                  sd  x23, 184(x29)
                  sd  x24, 192(x29)
                  sd  x25, 200(x29)
                  sd  x26, 208(x29)
                  sd  x27, 216(x29)
                  sd  x28, 224(x29)
                  sd  x29, 232(x29)
                  sd  x30, 240(x29)
                  sd  x31, 248(x29)
                  add x9, x29, zero
                  csrr x7, 0x342 # MCAUSE
                  srli x7, x7, 0x3f
                  beqz x7, 1f
                  j mmode_intr_handler
                  1: la x22, test_done
                  jalr x0, x22, 0

mmode_intr_vector_12:
                  addi x9, x9, -4
                  sd  x29, (x9)
                  add x29, x9, zero
                  addi x29, x29, -256
                  sd  x1, 8(x29)
                  sd  x2, 16(x29)
                  sd  x3, 24(x29)
                  sd  x4, 32(x29)
                  sd  x5, 40(x29)
                  sd  x6, 48(x29)
                  sd  x7, 56(x29)
                  sd  x8, 64(x29)
                  sd  x9, 72(x29)
                  sd  x10, 80(x29)
                  sd  x11, 88(x29)
                  sd  x12, 96(x29)
                  sd  x13, 104(x29)
                  sd  x14, 112(x29)
                  sd  x15, 120(x29)
                  sd  x16, 128(x29)
                  sd  x17, 136(x29)
                  sd  x18, 144(x29)
                  sd  x19, 152(x29)
                  sd  x20, 160(x29)
                  sd  x21, 168(x29)
                  sd  x22, 176(x29)
                  sd  x23, 184(x29)
                  sd  x24, 192(x29)
                  sd  x25, 200(x29)
                  sd  x26, 208(x29)
                  sd  x27, 216(x29)
                  sd  x28, 224(x29)
                  sd  x29, 232(x29)
                  sd  x30, 240(x29)
                  sd  x31, 248(x29)
                  add x9, x29, zero
                  csrr x7, 0x342 # MCAUSE
                  srli x7, x7, 0x3f
                  beqz x7, 1f
                  j mmode_intr_handler
                  1: la x22, test_done
                  jalr x0, x22, 0

mmode_intr_vector_13:
                  addi x9, x9, -4
                  sd  x29, (x9)
                  add x29, x9, zero
                  addi x29, x29, -256
                  sd  x1, 8(x29)
                  sd  x2, 16(x29)
                  sd  x3, 24(x29)
                  sd  x4, 32(x29)
                  sd  x5, 40(x29)
                  sd  x6, 48(x29)
                  sd  x7, 56(x29)
                  sd  x8, 64(x29)
                  sd  x9, 72(x29)
                  sd  x10, 80(x29)
                  sd  x11, 88(x29)
                  sd  x12, 96(x29)
                  sd  x13, 104(x29)
                  sd  x14, 112(x29)
                  sd  x15, 120(x29)
                  sd  x16, 128(x29)
                  sd  x17, 136(x29)
                  sd  x18, 144(x29)
                  sd  x19, 152(x29)
                  sd  x20, 160(x29)
                  sd  x21, 168(x29)
                  sd  x22, 176(x29)
                  sd  x23, 184(x29)
                  sd  x24, 192(x29)
                  sd  x25, 200(x29)
                  sd  x26, 208(x29)
                  sd  x27, 216(x29)
                  sd  x28, 224(x29)
                  sd  x29, 232(x29)
                  sd  x30, 240(x29)
                  sd  x31, 248(x29)
                  add x9, x29, zero
                  csrr x7, 0x342 # MCAUSE
                  srli x7, x7, 0x3f
                  beqz x7, 1f
                  j mmode_intr_handler
                  1: la x22, test_done
                  jalr x0, x22, 0

mmode_intr_vector_14:
                  addi x9, x9, -4
                  sd  x29, (x9)
                  add x29, x9, zero
                  addi x29, x29, -256
                  sd  x1, 8(x29)
                  sd  x2, 16(x29)
                  sd  x3, 24(x29)
                  sd  x4, 32(x29)
                  sd  x5, 40(x29)
                  sd  x6, 48(x29)
                  sd  x7, 56(x29)
                  sd  x8, 64(x29)
                  sd  x9, 72(x29)
                  sd  x10, 80(x29)
                  sd  x11, 88(x29)
                  sd  x12, 96(x29)
                  sd  x13, 104(x29)
                  sd  x14, 112(x29)
                  sd  x15, 120(x29)
                  sd  x16, 128(x29)
                  sd  x17, 136(x29)
                  sd  x18, 144(x29)
                  sd  x19, 152(x29)
                  sd  x20, 160(x29)
                  sd  x21, 168(x29)
                  sd  x22, 176(x29)
                  sd  x23, 184(x29)
                  sd  x24, 192(x29)
                  sd  x25, 200(x29)
                  sd  x26, 208(x29)
                  sd  x27, 216(x29)
                  sd  x28, 224(x29)
                  sd  x29, 232(x29)
                  sd  x30, 240(x29)
                  sd  x31, 248(x29)
                  add x9, x29, zero
                  csrr x7, 0x342 # MCAUSE
                  srli x7, x7, 0x3f
                  beqz x7, 1f
                  j mmode_intr_handler
                  1: la x22, test_done
                  jalr x0, x22, 0

mmode_intr_vector_15:
                  addi x9, x9, -4
                  sd  x29, (x9)
                  add x29, x9, zero
                  addi x29, x29, -256
                  sd  x1, 8(x29)
                  sd  x2, 16(x29)
                  sd  x3, 24(x29)
                  sd  x4, 32(x29)
                  sd  x5, 40(x29)
                  sd  x6, 48(x29)
                  sd  x7, 56(x29)
                  sd  x8, 64(x29)
                  sd  x9, 72(x29)
                  sd  x10, 80(x29)
                  sd  x11, 88(x29)
                  sd  x12, 96(x29)
                  sd  x13, 104(x29)
                  sd  x14, 112(x29)
                  sd  x15, 120(x29)
                  sd  x16, 128(x29)
                  sd  x17, 136(x29)
                  sd  x18, 144(x29)
                  sd  x19, 152(x29)
                  sd  x20, 160(x29)
                  sd  x21, 168(x29)
                  sd  x22, 176(x29)
                  sd  x23, 184(x29)
                  sd  x24, 192(x29)
                  sd  x25, 200(x29)
                  sd  x26, 208(x29)
                  sd  x27, 216(x29)
                  sd  x28, 224(x29)
                  sd  x29, 232(x29)
                  sd  x30, 240(x29)
                  sd  x31, 248(x29)
                  add x9, x29, zero
                  csrr x7, 0x342 # MCAUSE
                  srli x7, x7, 0x3f
                  beqz x7, 1f
                  j mmode_intr_handler
                  1: la x22, test_done
                  jalr x0, x22, 0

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
                  addi x9, x9, -4
                  sd  x29, (x9)
                  add x29, x9, zero
                  addi x29, x29, -256
                  sd  x1, 8(x29)
                  sd  x2, 16(x29)
                  sd  x3, 24(x29)
                  sd  x4, 32(x29)
                  sd  x5, 40(x29)
                  sd  x6, 48(x29)
                  sd  x7, 56(x29)
                  sd  x8, 64(x29)
                  sd  x9, 72(x29)
                  sd  x10, 80(x29)
                  sd  x11, 88(x29)
                  sd  x12, 96(x29)
                  sd  x13, 104(x29)
                  sd  x14, 112(x29)
                  sd  x15, 120(x29)
                  sd  x16, 128(x29)
                  sd  x17, 136(x29)
                  sd  x18, 144(x29)
                  sd  x19, 152(x29)
                  sd  x20, 160(x29)
                  sd  x21, 168(x29)
                  sd  x22, 176(x29)
                  sd  x23, 184(x29)
                  sd  x24, 192(x29)
                  sd  x25, 200(x29)
                  sd  x26, 208(x29)
                  sd  x27, 216(x29)
                  sd  x28, 224(x29)
                  sd  x29, 232(x29)
                  sd  x30, 240(x29)
                  sd  x31, 248(x29)
                  add x9, x29, zero
                  csrr x7, 0x341 # MEPC
                  csrr x7, 0x342 # MCAUSE
                  li x24, 0x3 # BREAKPOINT
                  beq x7, x24, ebreak_handler
                  li x24, 0x8 # ECALL_UMODE
                  beq x7, x24, ecall_handler
                  li x24, 0x9 # ECALL_SMODE
                  beq x7, x24, ecall_handler
                  li x24, 0xb # ECALL_MMODE
                  beq x7, x24, ecall_handler
                  li x24, 0x1
                  beq x7, x24, instr_fault_handler
                  li x24, 0x5
                  beq x7, x24, load_fault_handler
                  li x24, 0x7
                  beq x7, x24, store_fault_handler
                  li x24, 0xc
                  beq x7, x24, pt_fault_handler
                  li x24, 0xd
                  beq x7, x24, pt_fault_handler
                  li x24, 0xf
                  beq x7, x24, pt_fault_handler
                  li x24, 0x2 # ILLEGAL_INSTRUCTION
                  beq x7, x24, illegal_instr_handler
                  csrr x24, 0x343 # MTVAL
                  1: la x22, test_done
                  jalr x1, x22, 0

ecall_handler:    
                  la x7, _start
                  sd x0, 0(x7)
                  sd x1, 8(x7)
                  sd x2, 16(x7)
                  sd x3, 24(x7)
                  sd x4, 32(x7)
                  sd x5, 40(x7)
                  sd x6, 48(x7)
                  sd x7, 56(x7)
                  sd x8, 64(x7)
                  sd x9, 72(x7)
                  sd x10, 80(x7)
                  sd x11, 88(x7)
                  sd x12, 96(x7)
                  sd x13, 104(x7)
                  sd x14, 112(x7)
                  sd x15, 120(x7)
                  sd x16, 128(x7)
                  sd x17, 136(x7)
                  sd x18, 144(x7)
                  sd x19, 152(x7)
                  sd x20, 160(x7)
                  sd x21, 168(x7)
                  sd x22, 176(x7)
                  sd x23, 184(x7)
                  sd x24, 192(x7)
                  sd x25, 200(x7)
                  sd x26, 208(x7)
                  sd x27, 216(x7)
                  sd x28, 224(x7)
                  sd x29, 232(x7)
                  sd x30, 240(x7)
                  sd x31, 248(x7)
                  la x22, write_tohost
                  jalr x0, x22, 0

instr_fault_handler:
                  add x29, x9, zero
                  ld  x1, 8(x29)
                  ld  x2, 16(x29)
                  ld  x3, 24(x29)
                  ld  x4, 32(x29)
                  ld  x5, 40(x29)
                  ld  x6, 48(x29)
                  ld  x7, 56(x29)
                  ld  x8, 64(x29)
                  ld  x9, 72(x29)
                  ld  x10, 80(x29)
                  ld  x11, 88(x29)
                  ld  x12, 96(x29)
                  ld  x13, 104(x29)
                  ld  x14, 112(x29)
                  ld  x15, 120(x29)
                  ld  x16, 128(x29)
                  ld  x17, 136(x29)
                  ld  x18, 144(x29)
                  ld  x19, 152(x29)
                  ld  x20, 160(x29)
                  ld  x21, 168(x29)
                  ld  x22, 176(x29)
                  ld  x23, 184(x29)
                  ld  x24, 192(x29)
                  ld  x25, 200(x29)
                  ld  x26, 208(x29)
                  ld  x27, 216(x29)
                  ld  x28, 224(x29)
                  ld  x29, 232(x29)
                  ld  x30, 240(x29)
                  ld  x31, 248(x29)
                  addi x29, x29, 256
                  add x9, x29, zero
                  ld  x29, (x9)
                  addi x9, x9, 4
                  mret

load_fault_handler:
                  add x29, x9, zero
                  ld  x1, 8(x29)
                  ld  x2, 16(x29)
                  ld  x3, 24(x29)
                  ld  x4, 32(x29)
                  ld  x5, 40(x29)
                  ld  x6, 48(x29)
                  ld  x7, 56(x29)
                  ld  x8, 64(x29)
                  ld  x9, 72(x29)
                  ld  x10, 80(x29)
                  ld  x11, 88(x29)
                  ld  x12, 96(x29)
                  ld  x13, 104(x29)
                  ld  x14, 112(x29)
                  ld  x15, 120(x29)
                  ld  x16, 128(x29)
                  ld  x17, 136(x29)
                  ld  x18, 144(x29)
                  ld  x19, 152(x29)
                  ld  x20, 160(x29)
                  ld  x21, 168(x29)
                  ld  x22, 176(x29)
                  ld  x23, 184(x29)
                  ld  x24, 192(x29)
                  ld  x25, 200(x29)
                  ld  x26, 208(x29)
                  ld  x27, 216(x29)
                  ld  x28, 224(x29)
                  ld  x29, 232(x29)
                  ld  x30, 240(x29)
                  ld  x31, 248(x29)
                  addi x29, x29, 256
                  add x9, x29, zero
                  ld  x29, (x9)
                  addi x9, x9, 4
                  mret

store_fault_handler:
                  add x29, x9, zero
                  ld  x1, 8(x29)
                  ld  x2, 16(x29)
                  ld  x3, 24(x29)
                  ld  x4, 32(x29)
                  ld  x5, 40(x29)
                  ld  x6, 48(x29)
                  ld  x7, 56(x29)
                  ld  x8, 64(x29)
                  ld  x9, 72(x29)
                  ld  x10, 80(x29)
                  ld  x11, 88(x29)
                  ld  x12, 96(x29)
                  ld  x13, 104(x29)
                  ld  x14, 112(x29)
                  ld  x15, 120(x29)
                  ld  x16, 128(x29)
                  ld  x17, 136(x29)
                  ld  x18, 144(x29)
                  ld  x19, 152(x29)
                  ld  x20, 160(x29)
                  ld  x21, 168(x29)
                  ld  x22, 176(x29)
                  ld  x23, 184(x29)
                  ld  x24, 192(x29)
                  ld  x25, 200(x29)
                  ld  x26, 208(x29)
                  ld  x27, 216(x29)
                  ld  x28, 224(x29)
                  ld  x29, 232(x29)
                  ld  x30, 240(x29)
                  ld  x31, 248(x29)
                  addi x29, x29, 256
                  add x9, x29, zero
                  ld  x29, (x9)
                  addi x9, x9, 4
                  mret

ebreak_handler:   
                  csrr  x7, 0x341
                  addi  x7, x7, 4
                  csrw  0x341, x7
                  add x29, x9, zero
                  ld  x1, 8(x29)
                  ld  x2, 16(x29)
                  ld  x3, 24(x29)
                  ld  x4, 32(x29)
                  ld  x5, 40(x29)
                  ld  x6, 48(x29)
                  ld  x7, 56(x29)
                  ld  x8, 64(x29)
                  ld  x9, 72(x29)
                  ld  x10, 80(x29)
                  ld  x11, 88(x29)
                  ld  x12, 96(x29)
                  ld  x13, 104(x29)
                  ld  x14, 112(x29)
                  ld  x15, 120(x29)
                  ld  x16, 128(x29)
                  ld  x17, 136(x29)
                  ld  x18, 144(x29)
                  ld  x19, 152(x29)
                  ld  x20, 160(x29)
                  ld  x21, 168(x29)
                  ld  x22, 176(x29)
                  ld  x23, 184(x29)
                  ld  x24, 192(x29)
                  ld  x25, 200(x29)
                  ld  x26, 208(x29)
                  ld  x27, 216(x29)
                  ld  x28, 224(x29)
                  ld  x29, 232(x29)
                  ld  x30, 240(x29)
                  ld  x31, 248(x29)
                  addi x29, x29, 256
                  add x9, x29, zero
                  ld  x29, (x9)
                  addi x9, x9, 4
                  mret

illegal_instr_handler:
                  csrr  x7, 0x341
                  addi  x7, x7, 4
                  csrw  0x341, x7
                  add x29, x9, zero
                  ld  x1, 8(x29)
                  ld  x2, 16(x29)
                  ld  x3, 24(x29)
                  ld  x4, 32(x29)
                  ld  x5, 40(x29)
                  ld  x6, 48(x29)
                  ld  x7, 56(x29)
                  ld  x8, 64(x29)
                  ld  x9, 72(x29)
                  ld  x10, 80(x29)
                  ld  x11, 88(x29)
                  ld  x12, 96(x29)
                  ld  x13, 104(x29)
                  ld  x14, 112(x29)
                  ld  x15, 120(x29)
                  ld  x16, 128(x29)
                  ld  x17, 136(x29)
                  ld  x18, 144(x29)
                  ld  x19, 152(x29)
                  ld  x20, 160(x29)
                  ld  x21, 168(x29)
                  ld  x22, 176(x29)
                  ld  x23, 184(x29)
                  ld  x24, 192(x29)
                  ld  x25, 200(x29)
                  ld  x26, 208(x29)
                  ld  x27, 216(x29)
                  ld  x28, 224(x29)
                  ld  x29, 232(x29)
                  ld  x30, 240(x29)
                  ld  x31, 248(x29)
                  addi x29, x29, 256
                  add x9, x29, zero
                  ld  x29, (x9)
                  addi x9, x9, 4
                  mret

pt_fault_handler: 
                  nop

.align 2
mmode_intr_handler:
                  csrr  x7, 0x300 # MSTATUS;
                  csrr  x7, 0x304 # MIE;
                  csrr  x7, 0x344 # MIP;
                  csrrc x7, 0x344, x7 # MIP;
                  add x29, x9, zero
                  ld  x1, 8(x29)
                  ld  x2, 16(x29)
                  ld  x3, 24(x29)
                  ld  x4, 32(x29)
                  ld  x5, 40(x29)
                  ld  x6, 48(x29)
                  ld  x7, 56(x29)
                  ld  x8, 64(x29)
                  ld  x9, 72(x29)
                  ld  x10, 80(x29)
                  ld  x11, 88(x29)
                  ld  x12, 96(x29)
                  ld  x13, 104(x29)
                  ld  x14, 112(x29)
                  ld  x15, 120(x29)
                  ld  x16, 128(x29)
                  ld  x17, 136(x29)
                  ld  x18, 144(x29)
                  ld  x19, 152(x29)
                  ld  x20, 160(x29)
                  ld  x21, 168(x29)
                  ld  x22, 176(x29)
                  ld  x23, 184(x29)
                  ld  x24, 192(x29)
                  ld  x25, 200(x29)
                  ld  x26, 208(x29)
                  ld  x27, 216(x29)
                  ld  x28, 224(x29)
                  ld  x29, 232(x29)
                  ld  x30, 240(x29)
                  ld  x31, 248(x29)
                  addi x29, x29, 256
                  add x9, x29, zero
                  ld  x29, (x9)
                  addi x9, x9, 4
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
