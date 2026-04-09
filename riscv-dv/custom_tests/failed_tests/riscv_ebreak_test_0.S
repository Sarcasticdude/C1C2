.include "user_define.h"
.globl _start
.section .text
_start:           
                  .include "user_init.s"
                  csrr x5, 0xf14
                  li x6, 0
                  beq x5, x6, 0f

0: la x9, h0_start
jalr x0, x9, 0
h0_start:
                  li x14, 0x8000000000001105
                  csrw 0x301, x14
kernel_sp:        
                  la x31, kernel_stack_end

trap_vec_init:    
                  la x14, mtvec_handler
                  ori x14, x14, 1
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
                  li x0, 0x0
                  li x1, 0xf0ee3103
                  li x2, 0xf3541f64
                  li x3, 0xf6e03181
                  li x4, 0xf915034d
                  li x5, 0xfca465be
                  li x6, 0xf7d35617
                  li x7, 0x0
                  li x8, 0x80000000
                  li x9, 0x9
                  li x10, 0x5
                  li x11, 0x80000000
                  li x12, 0x4
                  li x13, 0x9e93cadd
                  li x14, 0x0
                  li x15, 0x0
                  li x16, 0xf13893cc
                  li x17, 0x30b79f6c
                  li x18, 0x80000000
                  li x19, 0xa
                  li x20, 0xeb9167fb
                  li x21, 0x0
                  li x22, 0xf20abdde
                  li x23, 0x80000000
                  li x24, 0x7
                  li x25, 0xb
                  li x26, 0x6a787781
                  li x28, 0xb
                  li x29, 0x0
                  li x30, 0x80000000
                  la x27, user_stack_end
main:             jal          a4, 11f
0:                c.j          20f
1:                c.j          17f
2:                jal          a3, 18f
3:                c.j          14f
4:                c.j          16f
5:                c.j          21f
6:                jal          ra, 7f
7:                c.j          5b
8:                c.j          19f
9:                jal          ra, 10f
10:               jal          ra, 8b
11:               c.j          4b
12:               c.j          3b
13:               c.j          1b
14:               c.j          0b
15:               jal          ra, 12b
16:               c.j          15b
17:               c.j          6b
18:               c.j          9b
19:               c.j          13b
20:               c.j          2b
21:               xor          a0, s9, t0
                  la           t3, region_0+747 #start riscv_hazard_instr_stream_0
                  lb           a4, -226(t3)
                  sllw         s2, s2, s6
                  c.subw       a4, a5
                  sh           s6, -465(t3)
                  srliw        t0, s0, 20
                  lbu          s6, 764(t3)
                  csrrc        s2, 0x340, s6
                  lb           a5, 358(t3)
                  sd           s6, 205(t3)
                  mulhu        a5, a5, t0
                  lwu          s2, -99(t3)
                  addi         a5, a4, 249
                  lw           t0, 473(t3)
                  c.and        a4, a4
                  lb           s6, 298(t3)
                  andi         s2, a5, -49
                  sraw         s0, s2, t0
                  c.add        t0, a5
                  addw         s2, a4, t0
                  remu         s6, t0, s6
                  lb           s6, -672(t3)
                  remuw        a4, s0, a5
                  csrrc        s2, 0x340, s6
                  sh           s2, 445(t3)
                  divw         s2, s0, t0
                  lhu          s2, 335(t3)
                  c.add        a5, a5
                  slti         s0, a4, 224
                  or           a4, s2, s2
                  lbu          s6, -230(t3)
                  lbu          s6, -440(t3)
                  lui          a5, 743123
                  lbu          s0, 848(t3)
                  lh           a5, -3(t3)
                  sb           s2, -626(t3)
                  remu         s0, t0, s6
                  sb           t0, -654(t3)
                  lbu          s2, 794(t3)
                  sh           a4, 1113(t3)
                  slti         a4, a5, -409
                  lb           s6, 604(t3)
                  fence
                  lhu          t0, 223(t3)
                  sh           t0, -477(t3)
                  sub          s0, a5, a4
                  remuw        a5, a5, a4
                  srliw        a5, a5, 30
                  lbu          s6, -163(t3)
                  csrrc        a5, 0x340, s6
                  srl          t0, s0, a5
                  sb           s0, 177(t3) #end riscv_hazard_instr_stream_0
                  la           sp, region_0+68 #start riscv_load_store_hazard_instr_stream_5
                  srai         s3, t2, 55
                  mul          t0, a0, sp
                  divw         s10, s7, s11
                  sra          ra, a1, t5
                  lh           s7, -38(sp)
                  lw           s8, -4(sp)
                  lhu          a5, -4(sp)
                  lhu          t4, -4(sp)
                  lwu          zero, -4(sp)
                  lbu          s9, -4(sp)
                  lw           s4, -4(sp)
                  sw           s2, -4(sp)
                  lb           t1, -4(sp)
                  sb           a1, -4(sp)
                  sb           s5, -17(sp)
                  lb           s9, -1(sp)
                  sraw         a6, s1, t5
                  lbu          ra, -1(sp)
                  mulh         t4, s7, sp
                  lb           a3, -1(sp) #end riscv_load_store_hazard_instr_stream_5
                  la           sp, region_0+1771 #start riscv_load_store_rand_instr_stream_6
                  lh           s3, -9(sp)
                  mulh         s0, s5, s8
                  lb           a7, -58(sp)
                  mulhu        a7, zero, s2
                  slti         t2, a5, 1214
                  remu         a3, s0, s10
                  sh           t6, 15(sp)
                  c.andi       s0, 7
                  srai         a6, ra, 41
                  lbu          t0, 53(sp)
                  slliw        tp, a5, 30
                  rem          a6, zero, s9
                  addiw        a2, a7, 687
                  lb           t5, -39(sp)
                  c.addw       a3, a0
                  csrrci       s7, 0x340, 0
                  sllw         s10, s3, a0
                  c.addiw      ra, -1
                  or           ra, t0, t5
                  sraw         s4, s3, s1
                  divuw        s3, s0, s4
                  lb           s10, -34(sp)
                  lbu          s7, 60(sp)
                  csrrwi       s6, 0x340, 14
                  csrrc        s5, 0x340, s10
                  c.lui        s8, 13
                  lb           t1, -24(sp)
                  fence
                  andi         s8, s3, -1868
                  sh           a6, -29(sp)
                  c.addi       s6, -1
                  addi         t1, s0, 1884
                  lh           s0, 57(sp)
                  c.or         a3, a4
                  slli         a3, t5, 16
                  lb           s7, 17(sp)
                  slliw        t3, a1, 7
                  rem          s4, tp, s6
                  auipc        gp, 743506
                  sb           t4, 50(sp)
                  lbu          ra, -26(sp)
                  lbu          a1, -5(sp)
                  csrrci       t4, 0x340, 0
                  c.andi       a0, -1
                  lb           a7, 38(sp) #end riscv_load_store_rand_instr_stream_6
                  la           t2, region_0+114 #start load_store_instr_stream_2
                  la           t3, region_0+292 #start load_store_instr_stream_0
                  lhu          s0, 206(t2)
                  sb           s7, 1019(t3)
                  la           a0, region_0+1538 #start load_store_instr_stream_1
                  lbu          sp, 161(t2)
                  lbu          s2, 0(a0)
                  lb           ra, 1020(t3)
                  sb           a4, 16(a0)
                  lbu          s7, 8(a0)
                  lb           s0, 60(t2)
                  lbu          zero, 1094(t3)
                  sb           s3, -1(a0)
                  lbu          s2, -39(t2)
                  lbu          s2, 185(t2)
                  lb           a1, 105(t3)
                  sb           t6, 191(t2) #end load_store_instr_stream_2
                  lbu          s8, 902(t3)
                  lhu          s6, -12(a0)
                  sb           a4, 2(a0)
                  sh           t2, 2(a0)
                  sb           zero, -5(a0)
                  ld           a5, 660(t3)
                  lb           a2, -15(a0) #end load_store_instr_stream_1
                  lhu          a7, 364(t3) #end load_store_instr_stream_0
                  addi         t2, zero, 10 #init loop 0 counter
                  c.or         a1, s0
                  addi         tp, zero, 9 #init loop 0 limit
                  c.slli       a7, 16
main_33_0_t:      addiw        a5, s8, -1151
                  c.and        a2, a1
                  andi         t4, a7, -662
                  addi         s10, a3, -1101
                  xori         a1, t4, -1182
                  c.xor        a1, s0
                  addi         t2, t2, -6 #update loop 0 counter
                  div          a6, a7, ra
                  srai         s3, gp, 53
                  c.li         s3, 4
                  c.mv         t3, ra
                  sraw         a2, tp, s2
                  bgeu         t2, tp, main_33_0_t #branch for loop 0
                  divuw        a3, t6, s2
main_11:          jal          a4, 11f
0:                jal          s5, 1f
1:                c.j          9f
2:                jal          t1, 17f
3:                jal          ra, 7f
4:                jal          ra, 15f
5:                jal          t1, 2b
6:                c.j          14f
7:                c.j          6b
8:                jal          s8, 10f
9:                jal          ra, 18f
10:               c.j          5b
11:               c.j          8b
12:               jal          t1, 3b
13:               c.j          16f
14:               c.j          0b
15:               c.j          13b
16:               c.j          19f
17:               c.j          4b
18:               c.j          20f
19:               jal          t1, 12b
20:               addiw        s0, a4, -1502
                  la           sp, region_0+1881 #start riscv_hazard_instr_stream_2
                  srliw        t3, s0, 11
                  fence
                  lb           a5, -60(sp)
                  lh           s0, 55(sp)
                  csrrc        s4, 0x340, s0
                  sraw         s4, a5, s0
                  lh           t3, -13(sp)
                  csrrwi       a0, 0x340, 30
                  slli         a5, t3, 30
                  lb           s4, 30(sp)
                  lh           t3, -29(sp)
                  lb           t0, 2(sp)
                  sb           t3, -9(sp)
                  sw           a0, 7(sp)
                  lhu          a0, -35(sp)
                  addiw        a0, a5, 798
                  lbu          s4, 2(sp)
                  lbu          a0, -56(sp)
                  lbu          a0, 11(sp)
                  sb           a5, -48(sp)
                  sll          s4, a0, s4
                  lhu          a5, 1(sp)
                  lbu          a0, 36(sp)
                  c.addw       s0, a5
                  sltu         s4, a0, t3
                  xori         s0, t3, 32
                  lwu          s0, 63(sp)
                  srliw        s0, s0, 9
                  sb           t3, 52(sp)
                  c.lui        t0, 31
                  sb           a5, 18(sp)
                  c.or         a5, s0
                  lbu          a0, -21(sp)
                  sw           s0, 51(sp)
                  lbu          s4, 16(sp)
                  lbu          t3, 60(sp)
                  lbu          a5, -19(sp)
                  addiw        a0, t3, -2027
                  sh           s4, -21(sp)
                  lbu          t3, 48(sp) #end riscv_hazard_instr_stream_2
                  la           a2, region_1+845 #start load_store_instr_stream_2
                  la           a0, region_1+941 #start load_store_instr_stream_3
                  sb           t3, -896(a0)
                  lbu          s0, -182(a2)
                  lw           sp, 767(a0)
                  lbu          s2, -330(a0)
                  sb           a6, 145(a0)
                  lb           s9, 102(a2)
                  la           t5, region_1+743 #start load_store_instr_stream_1
                  lbu          s6, -22(a2)
                  sb           s7, 2(t5)
                  lbu          t0, 116(a2)
                  lb           s5, 97(a0)
                  sh           t0, -253(a2)
                  la           a7, region_1+172 #start load_store_instr_stream_0
                  lbu          s7, 855(a7)
                  sb           t1, 831(a0)
                  sb           s5, 6(t5)
                  lbu          tp, -9(t5)
                  lh           s9, 1008(a7)
                  lb           s0, 8(t5)
                  lb           t2, 1028(a7)
                  lb           zero, -6(a2)
                  sh           s5, 453(a0)
                  lbu          a1, 34(a2)
                  lhu          zero, -13(t5)
                  lh           s3, -147(a2)
                  lb           a1, -324(a0)
                  sb           s2, 849(a7)
                  lb           s10, 1038(a7)
                  lb           a6, -2(t5) #end load_store_instr_stream_1
                  lbu          t1, 1020(a7)
                  sh           s9, -21(a0)
                  lb           s3, 443(a0) #end load_store_instr_stream_3
                  lbu          a1, -73(a2) #end load_store_instr_stream_2
                  sb           a7, 157(a7) #end load_store_instr_stream_0
                  la           sp, region_0+1815 #start riscv_load_store_rand_instr_stream_0
                  slli         s7, t3, 56
                  divu         s8, tp, t6
                  sh           t0, 49(sp)
                  sb           s8, -202(sp)
                  sb           t3, -221(sp)
                  sub          tp, s7, t3
                  fence.i
                  lb           a4, -118(sp)
                  csrrc        s4, 0x340, zero
                  remw         tp, s9, a6
                  ori          s8, a4, 1219
                  csrrw        s5, 0x340, s3
                  lhu          s0, -241(sp)
                  sb           a6, 171(sp)
                  sraw         s9, s7, a3
                  lw           s4, -115(sp)
                  sraw         a3, t1, s3
                  auipc        a4, 458402
                  sub          t0, s1, s9
                  sllw         a5, s2, s7
                  xor          t4, t4, s1
                  addi         a4, s10, -1272
                  csrrsi       s10, 0x340, 21
                  csrrw        s0, 0x340, s7
                  lb           a5, -4(sp)
                  rem          a6, t6, a4
                  c.slli       s4, 26
                  sb           a4, -101(sp)
                  lh           a1, -213(sp)
                  csrrci       tp, 0x340, 0
                  c.addi       s5, -1
                  sraw         s8, t5, s9
                  sb           tp, -41(sp)
                  csrrsi       s0, 0x340, 0
                  lh           s10, -225(sp) #end riscv_load_store_rand_instr_stream_0
                  la           t3, region_0+183 #start riscv_load_store_hazard_instr_stream_7
                  lbu          s0, 1034(t3)
                  sb           ra, 1034(t3)
                  lbu          s7, 1034(t3)
                  lb           a7, 1034(t3)
                  lbu          s3, 1034(t3)
                  sb           s6, 1034(t3)
                  c.add        s9, t3
                  lb           s10, 424(t3)
                  lbu          a7, 424(t3)
                  lb           t4, 424(t3)
                  srlw         s8, s6, s4
                  lbu          a0, 424(t3)
                  lb           zero, 424(t3)
                  srliw        a2, a0, 7
                  sb           ra, 424(t3)
                  sb           t6, 424(t3)
                  lbu          t2, 424(t3)
                  lbu          ra, 424(t3) #end riscv_load_store_hazard_instr_stream_7
main_15:          jal          a4, 1f
0:                jal          t1, 3f
1:                c.j          5f
2:                c.j          9f
3:                c.j          10f
4:                c.j          6f
5:                c.j          8f
6:                jal          t1, 7f
7:                jal          ra, 0b
8:                jal          t3, 4b
9:                c.j          11f
10:               jal          ra, 2b
11:               mulw         zero, s5, ra
                  la           s10, region_0+1366 #start load_store_instr_stream_2
                  la           s6, region_0+1518 #start load_store_instr_stream_4
                  la           t3, region_0+1608 #start load_store_instr_stream_0
                  sb           a6, -44(s10)
                  la           t1, region_0+1210 #start load_store_instr_stream_1
                  lbu          a6, 565(t1)
                  lwu          a6, -8(t3)
                  lb           s5, 293(t1)
                  lbu          a4, 23(s10)
                  sb           s10, -43(t3)
                  lb           s3, -111(t1)
                  la           a0, region_0+1060 #start load_store_instr_stream_3
                  lb           tp, 61(s10)
                  lbu          s4, 15(s6)
                  lb           s5, 45(t3)
                  lbu          gp, 57(t3)
                  lbu          s8, 101(t1)
                  sd           s8, 50(s10)
                  lbu          t4, -15(s6)
                  sh           t6, 240(t1)
                  lh           a1, 62(t3)
                  lb           a3, 42(a0)
                  lbu          tp, 49(s10)
                  lb           t5, -3(s6)
                  lh           s9, 28(a0)
                  sb           a1, 665(t1) #end load_store_instr_stream_1
                  lb           s9, 19(s10)
                  lb           t4, -7(a0)
                  lhu          gp, 50(t3)
                  lb           s3, -33(a0)
                  sh           s1, 0(s10)
                  lhu          zero, 10(s6)
                  lb           gp, 9(s6)
                  sh           s9, 0(t3)
                  lb           a1, 17(s10) #end load_store_instr_stream_2
                  sb           s9, 33(t3)
                  lbu          t0, 13(a0) #end load_store_instr_stream_3
                  lbu          s8, -7(s6) #end load_store_instr_stream_4
                  lbu          tp, 13(t3) #end load_store_instr_stream_0
                  la           t4, region_1+83 #start load_store_instr_stream_0
                  la           t3, region_0+803 #start load_store_instr_stream_1
                  sb           t2, -7(t3)
                  lhu          s0, 617(t4)
                  lbu          a0, 3(t3)
                  lb           a4, 2(t3)
                  lh           s2, 495(t4)
                  lhu          a4, 1(t3)
                  sb           t6, 1304(t4)
                  lbu          s6, -14(t3)
                  lbu          zero, -7(t3)
                  lbu          a0, 495(t4)
                  lbu          t0, 1623(t4)
                  lb           t0, 10(t3)
                  sb           tp, -16(t3)
                  lh           sp, 15(t3) #end load_store_instr_stream_1
                  lbu          a3, 456(t4) #end load_store_instr_stream_0
main_9:           jal          a4, 8f
0:                c.j          7f
1:                c.j          13f
2:                jal          ra, 3f
3:                c.j          1b
4:                c.j          2b
5:                jal          t1, 0b
6:                jal          t1, 12f
7:                jal          ra, 11f
8:                jal          ra, 6b
9:                jal          ra, 5b
10:               jal          ra, 4b
11:               c.j          10b
12:               c.j          9b
13:               srl          t1, s6, s0
                  la           t2, region_0+1653 #start riscv_load_store_hazard_instr_stream_4
                  sb           tp, 18(t2)
                  srlw         gp, t0, s1
                  lbu          s6, 18(t2)
                  lb           a3, 18(t2)
                  lbu          a2, 18(t2)
                  sd           t6, 3(t2)
                  andi         a4, sp, -1439
                  .4byte 0x00100073 # ebreak
                  lb           s0, -49(t2)
                  sb           t1, -49(t2)
                  lh           zero, -53(t2)
                  ld           t0, -53(t2)
                  lw           a4, -53(t2)
                  lwu          s5, -53(t2)
                  sh           a4, -55(t2)
                  lbu          s9, 6(t2)
                  sb           ra, 6(t2)
                  lb           t1, 57(t2)
                  lbu          zero, 28(t2)
                  lbu          zero, 2(t2) #end riscv_load_store_hazard_instr_stream_4
                  la           t5, region_0+1803 #start load_store_instr_stream_1
                  la           ra, region_1+1001 #start load_store_instr_stream_0
                  lb           s9, -714(ra)
                  lbu          a4, -192(t5)
                  ld           a6, -609(ra)
                  lb           s3, -1092(t5)
                  sh           t6, -1575(t5)
                  sb           gp, -268(ra)
                  lbu          s7, -1350(t5)
                  sw           t5, -885(ra)
                  lb           s6, 140(ra)
                  lb           a5, -54(t5) #end load_store_instr_stream_1
                  lb           a5, -855(ra) #end load_store_instr_stream_0
                  la           a1, region_1+1615 #start load_store_instr_stream_0
                  lw           a6, -3(a1)
                  la           a0, region_0+1462 #start load_store_instr_stream_1
                  lbu          a6, 43(a0)
                  lhu          s8, -7(a1)
                  sd           s8, 9(a1)
                  sb           a6, 6(a1)
                  sw           s9, 34(a0)
                  lh           t5, -3(a1)
                  sb           a5, -3(a0)
                  lbu          tp, 7(a1)
                  lbu          s3, 10(a1)
                  lb           s5, 29(a0)
                  lbu          s7, 63(a0)
                  lh           a4, 7(a1)
                  lbu          s8, 15(a0) #end load_store_instr_stream_1
                  lb           a5, -9(a1)
                  sh           t0, -9(a1) #end load_store_instr_stream_0
                  la           sp, region_0+838 #start riscv_load_store_rand_instr_stream_1
                  lbu          t4, 59(sp)
                  c.li         s5, -1
                  or           gp, a7, a7
                  c.slli       a0, 2
                  c.xor        a1, a3
                  slt          ra, ra, s2
                  lbu          a2, -55(sp)
                  andi         s9, a6, 1011
                  sll          t5, t1, s2
                  sb           ra, -64(sp)
                  lh           t1, 198(sp)
                  nop
                  c.subw       a0, s0
                  lui          s2, 135210
                  auipc        t1, 839992
                  sb           a0, -239(sp)
                  lbu          a2, 245(sp)
                  sb           a3, -127(sp)
                  lb           s7, 15(sp)
                  lbu          s3, 3(sp)
                  c.lui        tp, 24
                  sltiu        s9, gp, 437
                  lbu          t0, 210(sp)
                  lbu          a1, 7(sp)
                  c.addw       a2, a2
                  lb           s2, 76(sp)
                  c.srli       a3, 22
                  add          gp, a2, a6
                  sw           t1, -150(sp)
                  sh           t1, 6(sp)
                  add          t1, ra, a3
                  lbu          t4, -256(sp)
                  c.addiw      s2, -1
                  lbu          tp, 59(sp)
                  sraiw        a2, a1, 20
                  c.xor        a4, a5
                  slli         a0, s1, 46
                  c.srli       a1, 20
                  lh           s9, -100(sp)
                  auipc        a0, 955399
                  sb           sp, 162(sp)
                  sb           a3, 83(sp)
                  sw           t6, -106(sp)
                  lbu          tp, 89(sp)
                  lbu          t3, 40(sp)
                  c.addi       a4, 11
                  sb           zero, -34(sp)
                  lw           a3, 118(sp) #end riscv_load_store_rand_instr_stream_1
                  la           sp, region_0+1939 #start riscv_load_store_hazard_instr_stream_2
                  sb           s6, 54(sp)
                  divuw        s9, a2, s11
                  sh           a7, -23(sp)
                  lb           s5, -23(sp)
                  lb           gp, -1250(sp)
                  sb           a6, -1250(sp)
                  lb           s5, -336(sp)
                  sb           sp, -336(sp)
                  addi         a6, a7, -605
                  lb           t5, -936(sp)
                  lb           s9, -434(sp)
                  lbu          s9, -434(sp)
                  sb           s4, -1575(sp)
                  sb           a6, -292(sp)
                  lb           t0, -1482(sp)
                  lh           s8, -1253(sp)
                  sh           t3, -1253(sp)
                  lbu          s4, -673(sp)
                  lbu          zero, -332(sp)
                  lb           a1, -1284(sp)
                  lhu          s7, -447(sp) #end riscv_load_store_hazard_instr_stream_2
                  la           tp, region_1+215 #start load_store_instr_stream_1
                  lh           s4, 11(tp)
                  la           a4, region_0+442 #start load_store_instr_stream_0
                  lbu          s3, -5(a4)
                  sb           s10, -4(a4)
                  sb           t3, 12(tp)
                  sb           zero, -10(tp)
                  lb           gp, -12(tp)
                  lb           sp, -3(a4)
                  lw           s9, 13(tp) #end load_store_instr_stream_1
                  lbu          s0, 9(a4)
                  sh           s11, 8(a4) #end load_store_instr_stream_0
                  addi         gp, zero, -4 #init loop 0 counter
                  lui          a6, 269467
                  c.srai       a0, 19
                  auipc        zero, 902401
                  and          a1, s0, s6
                  addi         s10, zero, 16 #init loop 0 limit
                  mulhu        a3, s7, s6
main_34_0_t:      remuw        a4, s4, a7
                  addi         gp, gp, 5 #update loop 0 counter
                  auipc        s8, 141010
                  bne          gp, s10, main_34_0_t #branch for loop 0
                  c.addi4spn   a5, sp, 832
                  la           a5, region_1+0 #start riscv_hazard_instr_stream_3
                  srl          a1, t2, s0
                  srlw         t2, s0, t4
                  lui          t4, 299270
                  lh           a2, 102(a5)
                  .4byte 0x00100073 # ebreak
                  srl          s0, ra, a2
                  c.addiw      t4, 13
                  csrrwi       s0, 0x340, 24
                  srli         t2, a1, 13
                  lhu          t4, 194(a5)
                  sb           ra, 28(a5)
                  lbu          t4, 109(a5)
                  xor          a1, a2, a1
                  andi         s0, ra, 93
                  sb           t4, 91(a5)
                  and          t2, ra, s0
                  lbu          t4, 251(a5)
                  lb           t4, 163(a5)
                  mul          t4, a1, t4
                  sb           t4, 1(a5)
                  andi         s0, t2, -998
                  lhu          t2, 238(a5)
                  lb           a1, 63(a5)
                  fence
                  sltiu        t2, t2, -936
                  lh           a1, 206(a5)
                  lw           ra, 120(a5)
                  c.li         a2, 11
                  c.ebreak;c.nop;
                  mulw         t4, ra, t2
                  sltiu        s0, ra, -1627
                  c.lui        s0, 20
                  sd           t2, 256(a5)
                  sb           s0, 33(a5)
                  xori         a1, a1, 275
                  csrrc        a2, 0x340, t4
                  ori          t2, t2, -1565
                  sraw         t2, s0, a1
                  lhu          ra, 6(a5)
                  c.srai       a1, 9
                  sd           s0, 184(a5)
                  nop
                  lb           t4, 94(a5)
                  c.lui        a2, 22
                  lbu          s0, 159(a5)
                  srlw         s0, a2, ra
                  c.lw         a2, 12(a5)
                  c.li         a1, -1
                  lh           t4, 66(a5)
                  sb           s0, 129(a5)
                  sb           a1, 250(a5)
                  or           t4, t4, a1
                  lb           t4, 145(a5) #end riscv_hazard_instr_stream_3
                  la           sp, region_1+455 #start riscv_load_store_hazard_instr_stream_0
                  auipc        t5, 953643
                  c.addw       s0, s1
                  lb           ra, -16(sp)
                  lbu          a3, -16(sp)
                  lbu          s5, -16(sp)
                  lbu          s6, -16(sp)
                  sb           s4, -16(sp)
                  sb           a0, -16(sp)
                  lbu          s10, -16(sp)
                  lbu          zero, -12(sp)
                  sb           s0, -12(sp)
                  sb           s1, -10(sp)
                  lbu          t3, -10(sp)
                  srlw         s8, a7, a1
                  sb           tp, -10(sp)
                  divw         s10, tp, s0
                  sb           t0, -10(sp)
                  div          t5, tp, s8
                  lb           a3, -10(sp)
                  lb           t0, -10(sp)
                  lb           a1, -10(sp)
                  lb           a1, -10(sp)
                  sb           a6, -10(sp)
                  c.srli       a2, 8
                  lb           a7, -10(sp)
                  lbu          t2, 12(sp) #end riscv_load_store_hazard_instr_stream_0
                  la           t5, region_1+14 #start riscv_load_store_rand_instr_stream_7
                  lbu          s7, -1(t5)
                  mulh         s4, t0, a4
                  sh           t0, 16(t5)
                  divu         s5, s10, t1
                  lhu          s10, 4(t5)
                  sb           a6, -4(t5)
                  sb           t5, -1(t5)
                  lb           t0, 7(t5)
                  c.srli       a2, 1
                  c.lui        t1, 21
                  c.mv         s10, ra
                  addi         s6, t6, -378
                  auipc        s2, 785733
                  c.add        sp, a2
                  sltiu        s2, s0, -1789
                  sltiu        s2, t4, 1327
                  add          t2, t5, s7
                  lbu          t1, 11(t5)
                  sraiw        s6, a3, 24
                  lbu          ra, -3(t5)
                  slliw        ra, t4, 11
                  srli         s5, s9, 18
                  mulhsu       gp, a2, a0
                  lb           t2, -3(t5)
                  sw           t1, 6(t5)
                  lb           s5, -3(t5)
                  lh           s0, -6(t5)
                  lb           s6, 3(t5)
                  divw         s8, s6, a7
                  csrrw        s7, 0x340, a5
                  sb           s4, 11(t5)
                  sb           t5, 3(t5) #end riscv_load_store_rand_instr_stream_7
                  la           sp, region_1+255 #start riscv_hazard_instr_stream_4
                  lbu          a0, -58(sp)
                  lhu          t1, 21(sp)
                  lbu          s8, -14(sp)
                  sw           t1, 33(sp)
                  lbu          t1, 52(sp)
                  lb           s8, -50(sp)
                  c.lui        s8, 3
                  xori         s6, s6, -1662
                  lbu          t1, -22(sp)
                  lhu          a0, 29(sp)
                  c.addiw      s6, 25
                  sb           t1, 10(sp)
                  lh           a0, -57(sp)
                  lbu          s8, -53(sp)
                  remuw        zero, s2, s6
                  sb           zero, -62(sp)
                  remw         zero, t1, s6
                  c.slli       s2, 15
                  csrrc        s2, 0x340, t1
                  sb           s8, -62(sp)
                  sh           s6, 5(sp)
                  lbu          s8, -36(sp)
                  sb           s6, -30(sp)
                  xor          s6, a0, s8
                  lh           t1, -49(sp)
                  sb           a0, -29(sp)
                  sb           s8, 46(sp)
                  sb           s6, -42(sp)
                  lbu          s8, 46(sp)
                  lb           s6, 15(sp)
                  sllw         s6, s2, s2
                  sllw         t1, t1, zero
                  sb           t1, 40(sp)
                  srai         s2, s6, 32
                  addw         t1, a0, a0
                  lb           zero, 42(sp)
                  c.sub        a0, a0
                  xori         zero, s2, -1760
                  lw           s2, 25(sp)
                  srlw         s2, t1, s2
                  sraw         s8, t1, s6
                  lbu          s6, 10(sp)
                  fence.i
                  c.add        s6, t1
                  lb           s2, 22(sp)
                  sb           s8, -8(sp)
                  sh           zero, 55(sp)
                  slti         s8, zero, -331
                  lbu          s2, 4(sp) #end riscv_hazard_instr_stream_4
                  la           a3, region_0+783 #start riscv_load_store_rand_instr_stream_2
                  srli         t5, a6, 8
                  lhu          a4, -49(a3)
                  csrrwi       s2, 0x340, 4
                  lhu          sp, -3(a3)
                  c.addw       s0, a0
                  c.addw       a2, s1
                  lh           a4, -29(a3)
                  lhu          s3, -19(a3)
                  lui          a0, 362914
                  and          zero, t5, a2
                  lh           a2, 49(a3)
                  sraw         a7, s1, t5
                  lw           t3, 13(a3)
                  fence
                  lbu          t3, 36(a3)
                  lbu          s7, -62(a3)
                  sb           t3, 6(a3)
                  auipc        t1, 155961
                  lbu          t3, 18(a3)
                  rem          t0, s7, a7
                  lh           a0, 11(a3)
                  c.andi       a1, -1
                  mulh         s6, ra, t2
                  slliw        a1, t1, 8
                  addiw        s7, s6, 1856
                  slt          t5, s5, a7
                  sraw         s3, a3, s2
                  csrrs        sp, 0x340, t1
                  sb           a5, 28(a3)
                  lhu          s7, -1(a3)
                  sltu         s6, t1, tp
                  add          ra, s1, a2
                  lb           s5, -20(a3)
                  lb           a6, -46(a3)
                  mulh         s9, s8, zero
                  slliw        t4, t6, 20
                  srliw        a6, s7, 19
                  slli         s4, s3, 6
                  c.li         a6, -1
                  c.andi       s0, 14
                  lbu          s8, -27(a3)
                  lb           t1, 15(a3)
                  lb           s3, 20(a3)
                  lhu          gp, 13(a3)
                  srl          t5, s1, s2
                  lb           s6, -48(a3)
                  lh           s7, -41(a3) #end riscv_load_store_rand_instr_stream_2
                  addi         a2, zero, 9 #init loop 1 counter
                  subw         t0, s2, a2
                  mulhsu       a0, s6, t5
                  addi         t1, zero, 7 #init loop 1 limit
                  andi         s9, t4, 1508
                  div          gp, t1, s6
main_37_1_t:      c.addiw      s9, 11
                  sraw         a3, s2, t1
                  addi         a2, a2, -4 #update loop 1 counter
                  addi         a5, zero, -6 #init loop 0 counter
                  sll          a7, t6, s8
                  addi         zero, zero, 0 #init loop 0 limit
                  slt          a1, gp, s5
main_37_0_t:      mulhsu       a6, s10, t6
                  slliw        t0, ra, 31
                  fence.i
                  slliw        a7, s1, 15
                  addi         a5, a5, 6 #update loop 0 counter
                  addi         a1, s2, -923
                  csrrw        t3, 0x340, a1
                  lui          s4, 683226
                  c.bnez       a5, main_37_0_t #branch for loop 0
                  c.slli       t5, 21
                  bgeu         a2, t1, main_37_1_t #branch for loop 1
                  csrrs        t5, 0x340, s5
                  la           t4, region_0+1515 #start load_store_instr_stream_1
                  la           a4, region_1+32 #start load_store_instr_stream_0
                  lb           s2, 7(t4)
                  sb           t0, 48(t4)
                  c.sw         a0, 32(a4)
                  lbu          s8, 6(t4)
                  lbu          tp, 23(a4)
                  sb           s7, 50(a4)
                  sb           t2, 43(t4)
                  lhu          tp, 26(a4)
                  sb           s2, -29(t4)
                  lb           a3, 39(a4)
                  ld           a5, 0(a4)
                  ld           s3, -51(t4) #end load_store_instr_stream_1
                  lbu          s3, 5(a4) #end load_store_instr_stream_0
                  la           t4, region_0+57 #start riscv_load_store_rand_instr_stream_5
                  lb           a7, -52(t4)
                  lb           a3, 59(t4)
                  sb           a7, 148(t4)
                  lb           s9, 176(t4)
                  divuw        s5, s4, a7
                  lui          a7, 1025098
                  sb           s0, 202(t4)
                  lhu          ra, 197(t4)
                  lbu          a0, 227(t4)
                  lb           zero, 171(t4)
                  sb           zero, 113(t4)
                  c.mv         s6, a3
                  lbu          s0, -46(t4)
                  div          s10, t2, a7
                  sltu         s3, t2, a2
                  divu         t3, s11, s11
                  xori         s5, t6, 567
                  sw           t6, 227(t4)
                  ld           s4, -49(t4)
                  fence.i
                  sd           tp, 207(t4)
                  srlw         s0, a4, s0
                  c.srli       a3, 10
                  csrrci       a2, 0x340, 24
                  add          t1, s7, tp
                  lh           t1, 133(t4)
                  lh           a5, -43(t4)
                  lb           s8, 152(t4)
                  lhu          t5, 51(t4)
                  sb           sp, 97(t4)
                  c.add        a4, gp
                  sb           s9, 18(t4)
                  lwu          s8, -41(t4)
                  sb           s2, 132(t4)
                  mulhsu       a2, zero, sp
                  sll          a0, s1, t5
                  slti         s7, tp, -1764
                  csrrw        zero, 0x340, zero
                  sh           a6, 125(t4)
                  c.slli       t1, 18
                  lb           s0, 63(t4)
                  c.andi       a4, 23
                  lbu          s2, 176(t4)
                  lh           t5, 229(t4)
                  fence
                  and          s9, a7, a3
                  lbu          sp, 19(t4)
                  lh           a6, 53(t4)
                  mulhu        s0, s9, s8
                  fence.i
                  sraw         s7, s9, a6
                  lh           ra, 247(t4) #end riscv_load_store_rand_instr_stream_5
                  la           s9, region_0+1659 #start riscv_load_store_hazard_instr_stream_6
                  lbu          a5, -810(s9)
                  remw         a3, s10, s4
                  lb           s8, -220(s9)
                  sllw         s7, s2, sp
                  slti         sp, s3, 1923
                  lb           s4, -157(s9)
                  lb           s2, -1470(s9)
                  lbu          a0, -80(s9)
                  sb           t1, -1280(s9)
                  sb           t5, -1280(s9)
                  c.sub        a0, a5
                  sllw         t5, s1, s9
                  lbu          s8, -1049(s9)
                  c.addw       s0, a4
                  sb           a3, 296(s9)
                  sb           ra, -1529(s9)
                  lhu          a2, -1529(s9) #end riscv_load_store_hazard_instr_stream_6
                  la           s9, region_1+1391 #start riscv_hazard_instr_stream_6
                  lb           a4, 6(s9)
                  slli         s3, s3, 51
                  .4byte 0x00100073 # ebreak
                  slti         tp, s3, -509
                  sra          s3, a4, a4
                  sh           zero, -1(s9)
                  lbu          t3, -11(s9)
                  c.sub        a4, a0
                  subw         a0, tp, zero
                  rem          zero, a4, s3
                  lw           tp, 9(s9)
                  sra          a0, tp, a4
                  add          zero, tp, zero
                  lbu          a0, -8(s9)
                  and          s3, tp, zero
                  lbu          t3, 11(s9)
                  sh           t3, 7(s9)
                  xor          a4, zero, a4
                  nop
                  lbu          s3, -4(s9)
                  sltu         zero, s3, zero
                  andi         zero, t3, 117
                  divu         t3, a4, tp
                  sw           s3, 13(s9)
                  c.nop
                  c.xor        a4, a0
                  lh           t3, 9(s9)
                  c.ebreak;c.nop;
                  srliw        s3, tp, 31
                  sh           a4, 1(s9) #end riscv_hazard_instr_stream_6
                  la           sp, region_0+40 #start riscv_load_store_rand_instr_stream_3
                  lb           a7, 9(sp)
                  fence.i
                  lh           a7, -10(sp)
                  c.ebreak;c.nop;
                  sltu         s4, t2, a6
                  lbu          s0, -5(sp)
                  c.addi       a5, 11
                  c.addi       gp, 7
                  mul          s6, a7, a0
                  slliw        a7, s0, 8
                  sb           t6, -13(sp)
                  remu         a0, t0, ra
                  c.srai       a5, 18
                  sh           s11, -14(sp)
                  lbu          a3, -3(sp)
                  c.xor        s0, s0
                  lb           zero, 6(sp)
                  csrrwi       s5, 0x340, 3
                  c.srli       a3, 18
                  fence
                  c.swsp       s4, 12(sp)
                  andi         s7, a3, -1833
                  lb           a1, -7(sp)
                  auipc        s4, 596185
                  sub          a7, a4, s9
                  srliw        zero, a6, 19
                  auipc        s10, 750552
                  lbu          a3, -9(sp)
                  fence.i
                  c.addiw      s0, -1
                  c.addw       a5, a0
                  srliw        s5, s8, 14
                  sb           gp, 9(sp)
                  divu         a2, zero, a3
                  c.xor        a4, a1
                  lb           s3, -13(sp)
                  sh           s11, -10(sp)
                  sb           t6, -13(sp)
                  lbu          a6, 1(sp) #end riscv_load_store_rand_instr_stream_3
                  la           gp, region_0+85 #start riscv_hazard_instr_stream_7
                  sb           s8, 204(gp)
                  csrrc        t4, 0x340, tp
                  lbu          a5, -32(gp)
                  lbu          s8, 256(gp)
                  c.slli       a5, 22
                  csrrs        a4, 0x340, a5
                  sb           t2, -43(gp)
                  csrrwi       s8, 0x340, 20
                  sd           t2, 11(gp)
                  srli         a5, t4, 32
                  lw           tp, 63(gp)
                  remw         t2, a5, t4
                  lb           tp, 142(gp)
                  and          a5, t4, tp
                  lwu          t4, 3(gp)
                  lb           a5, 246(gp)
                  sb           a4, 76(gp)
                  lb           a4, 59(gp)
                  or           tp, tp, tp
                  sh           s8, 155(gp)
                  lh           s8, 31(gp)
                  c.or         a5, a5
                  c.srai       a5, 23
                  slt          a4, s8, a5
                  lbu          t4, 141(gp)
                  lb           t4, 45(gp)
                  add          a4, s8, a5
                  subw         t4, t2, a4
                  sh           a5, 181(gp)
                  sllw         t4, t4, a5
                  srl          t2, a4, a5
                  lbu          t2, 66(gp)
                  sb           tp, 68(gp)
                  or           t2, s8, a5
                  sh           a5, 63(gp)
                  sd           t4, 251(gp)
                  srai         a4, t2, 29
                  lbu          t4, 22(gp)
                  lb           t2, 33(gp)
                  lbu          t2, 61(gp)
                  lhu          a5, 213(gp)
                  sb           a4, 105(gp)
                  mulhsu       a4, s8, a5
                  sb           t4, 112(gp) #end riscv_hazard_instr_stream_7
                  la           t2, region_1+1467 #start riscv_hazard_instr_stream_5
                  sh           t3, -367(t2)
                  lbu          t3, -462(t2)
                  sh           gp, -1453(t2)
                  sb           s2, -877(t2)
                  lb           s2, -296(t2)
                  lbu          s2, -74(t2)
                  c.srai       a5, 17
                  lb           s6, -58(t2)
                  sb           a3, -954(t2)
                  lbu          a3, -890(t2)
                  lbu          gp, -1386(t2)
                  lw           a5, -1139(t2)
                  slliw        a5, a3, 14
                  lh           gp, 13(t2)
                  divw         a3, a5, s6
                  mulhsu       gp, s2, s6
                  div          a3, t3, gp
                  lwu          a5, 165(t2)
                  lbu          s2, 504(t2)
                  lh           a3, 17(t2)
                  sb           a5, 54(t2)
                  csrrwi       s2, 0x340, 30
                  slliw        s6, gp, 18
                  divu         gp, gp, s2
                  lb           t3, -281(t2)
                  lbu          a3, -670(t2)
                  sltu         a5, gp, s6
                  lb           gp, -118(t2)
                  lb           gp, -340(t2)
                  lb           a3, -986(t2)
                  lb           a3, 476(t2)
                  lb           t3, -824(t2)
                  or           s2, s6, t3
                  sltu         a3, t3, s6
                  lbu          a5, -456(t2)
                  lbu          s2, -101(t2)
                  div          a5, s6, s2
                  mulw         a3, s2, t3
                  sb           a3, -40(t2)
                  c.mv         s6, s6
                  sb           s2, -326(t2) #end riscv_hazard_instr_stream_5
                  la           sp, region_1+1052 #start riscv_load_store_rand_instr_stream_4
                  divw         s10, s0, sp
                  sub          a3, tp, t3
                  sll          a6, a2, s1
                  c.ebreak;c.nop;
                  lb           a4, -11(sp)
                  lb           a5, 11(sp)
                  sb           gp, 5(sp)
                  addw         s9, s10, s2
                  lb           a5, -9(sp)
                  lb           s5, -9(sp)
                  lbu          s7, 7(sp)
                  mulhu        t1, ra, s11
                  remu         zero, s11, a7
                  xor          s8, s10, s9
                  sltiu        s8, s0, -1675
                  subw         a4, s11, s0
                  sllw         s2, s5, s11
                  sb           s6, -5(sp)
                  and          t5, s10, s10
                  c.or         a0, a2
                  srlw         s0, s1, s6
                  lb           a0, -15(sp)
                  divuw        a7, t0, tp
                  lbu          t2, -10(sp)
                  lb           ra, 15(sp)
                  fence.i
                  sub          a6, a4, a6
                  lhu          t1, -2(sp)
                  lbu          zero, -8(sp)
                  remu         t3, s5, s11
                  c.andi       a2, 7
                  lh           s0, 2(sp)
                  lb           s8, -5(sp)
                  divu         a5, a4, a4
                  fence.i
                  sll          gp, t3, a7
                  c.mv         a7, s9
                  mulhsu       s10, s6, t0
                  lh           t5, -6(sp)
                  sb           t0, 3(sp)
                  mulhsu       a3, s0, a4
                  xori         s0, a6, 572
                  lb           s4, -9(sp)
                  c.lwsp       a3, 8(sp)
                  sb           a7, 11(sp) #end riscv_load_store_rand_instr_stream_4
                  la           s8, region_1+1525 #start load_store_instr_stream_0
                  la           sp, region_1+1116 #start load_store_instr_stream_3
                  la           s9, region_1+296 #start load_store_instr_stream_2
                  lb           s6, 107(sp)
                  lb           a7, -35(s8)
                  lb           s0, -244(s9)
                  la           a6, region_1+1486 #start load_store_instr_stream_1
                  sb           tp, 21(a6)
                  lb           t1, 85(s8)
                  sb           s5, -59(a6)
                  lw           t3, -1016(sp)
                  lhu          s7, 256(s9)
                  lhu          tp, 243(s8)
                  lhu          zero, 512(sp)
                  lb           t0, 193(s9)
                  lb           s2, 388(sp)
                  lb           t3, -50(a6)
                  lbu          a4, 53(s9)
                  lbu          a2, 216(s8)
                  lb           gp, -669(sp)
                  sw           s10, 544(sp)
                  lh           a1, -70(s9)
                  lwu          a3, -420(sp)
                  lb           a2, 16(a6)
                  lb           s0, -187(s9)
                  sw           s7, -244(s9) #end load_store_instr_stream_2
                  sb           zero, -41(a6) #end load_store_instr_stream_1
                  lh           a7, -776(sp) #end load_store_instr_stream_3
                  lb           a4, 256(s8) #end load_store_instr_stream_0
                  la           a2, region_0+781 #start load_store_instr_stream_1
                  la           s3, region_0+1157 #start load_store_instr_stream_3
                  la           t3, region_0+465 #start load_store_instr_stream_2
                  la           t2, region_0+1937 #start load_store_instr_stream_0
                  lb           s4, 0(t3)
                  lb           s10, -16(s3)
                  lbu          s2, -2(t3)
                  lbu          ra, -15(s3)
                  lbu          a4, -28(t2)
                  lbu          a4, -62(t2)
                  lb           t5, 42(t2)
                  sb           s4, 35(t3)
                  lb           ra, 14(a2)
                  lb           a3, 4(t3)
                  sw           zero, -1(a2)
                  la           a5, region_0+9 #start load_store_instr_stream_4
                  lb           s0, 42(t3)
                  sw           s8, 27(a2)
                  lbu          s9, -5(a2)
                  sb           a7, 54(a5)
                  lw           a3, -5(s3)
                  sw           gp, 27(a5)
                  sb           zero, -8(t2)
                  lbu          sp, 42(a5)
                  sb           gp, 2(s3)
                  sb           sp, 60(a5)
                  sb           t5, -4(t3)
                  lbu          s0, -58(a2)
                  lbu          t4, 46(s3)
                  ld           ra, 7(a5)
                  lbu          a0, 41(t3)
                  lh           s8, 49(a5)
                  ld           t5, -53(s3)
                  lw           s10, -9(a5) #end load_store_instr_stream_4
                  lb           zero, 7(t3)
                  sb           s6, 1(t2)
                  lb           s7, 16(s3)
                  lw           s4, -45(t2)
                  lbu          zero, 30(t3) #end load_store_instr_stream_2
                  lb           a4, -20(a2)
                  lbu          t0, -31(a2) #end load_store_instr_stream_1
                  lb           a6, 0(s3)
                  lhu          t5, -11(t2)
                  lb           s8, 28(s3) #end load_store_instr_stream_3
                  sh           t2, -7(t2) #end load_store_instr_stream_0
main_10:          jal          a4, 19f
0:                c.j          18f
1:                jal          s8, 27f
2:                c.j          9f
3:                c.j          7f
4:                c.j          2b
5:                c.j          10f
6:                c.j          14f
7:                c.j          0b
8:                c.j          15f
9:                c.j          17f
10:               c.j          21f
11:               c.j          25f
12:               jal          ra, 6b
13:               c.j          1b
14:               c.j          30f
15:               c.j          23f
16:               jal          ra, 20f
17:               c.j          26f
18:               c.j          22f
19:               c.j          8b
20:               jal          t1, 29f
21:               c.j          13b
22:               jal          ra, 28f
23:               c.j          5b
24:               jal          ra, 3b
25:               jal          ra, 16b
26:               c.j          12b
27:               c.j          11b
28:               c.j          4b
29:               jal          ra, 24b
30:               mulh         a0, t1, s4
main_8:           jal          a4, 1f
0:                jal          t1, 4f
1:                jal          ra, 2f
2:                c.j          11f
3:                c.j          12f
4:                c.j          9f
5:                jal          t3, 10f
6:                c.j          3b
7:                jal          ra, 6b
8:                c.j          7b
9:                c.j          8b
10:               jal          t1, 13f
11:               jal          ra, 0b
12:               c.j          5b
13:               c.addiw      sp, -1
                  addi         a1, zero, -4 #init loop 1 counter
                  divuw        s5, a3, t4
                  addi         zero, zero, 0 #init loop 1 limit
                  and          s7, t2, t3
main_32_1_t:      mul          ra, tp, s8
                  addi         a1, a1, 4 #update loop 1 counter
                  addi         a5, zero, -10 #init loop 0 counter
                  csrrc        a0, 0x340, a1
                  addi         s6, zero, -17 #init loop 0 limit
main_32_0_t:      c.add        a3, t5
                  addi         a5, a5, -7 #update loop 0 counter
                  or           t0, sp, s6
                  beq          a5, s6, main_32_0_t #branch for loop 0
                  mul          a3, s11, a5
                  c.bnez       a1, main_32_1_t #branch for loop 1
                  addi         s3, a1, 1809
main_13:          jal          a4, 9f
0:                jal          ra, 8f
1:                c.j          5f
2:                c.j          10f
3:                jal          ra, 0b
4:                c.j          6f
5:                jal          ra, 3b
6:                jal          ra, 7f
7:                c.j          1b
8:                c.j          11f
9:                c.j          2b
10:               c.j          4b
11:               jal          ra, 12f
12:               jal          ra, 13f
13:               .4byte 0x00100073 # ebreak
                  la           t3, region_1+1095 #start load_store_instr_stream_3
                  la           tp, region_1+710 #start load_store_instr_stream_0
                  sh           t0, 57(t3)
                  sh           ra, -144(tp)
                  lb           a2, 9(tp)
                  la           s3, region_1+281 #start load_store_instr_stream_2
                  la           s8, region_1+1853 #start load_store_instr_stream_1
                  lw           t2, 15(s8)
                  sb           zero, -54(t3)
                  lh           s5, -240(tp)
                  sb           s0, 12(t3)
                  sw           t1, 9(t3)
                  lbu          ra, 15(s8)
                  lb           s10, -241(tp)
                  sh           gp, -15(s8)
                  lb           t0, -134(s3)
                  lwu          a7, -13(s8)
                  lh           s7, -13(s8)
                  lb           t4, -227(tp)
                  lhu          s6, -9(s8)
                  lh           s5, -40(tp)
                  sb           a0, 42(t3)
                  lw           s9, 123(s3)
                  sb           t1, 159(tp)
                  sb           a3, -27(tp)
                  lb           t5, 31(t3)
                  lh           t2, -253(s3)
                  lb           a3, -163(tp)
                  sb           a3, -43(t3) #end load_store_instr_stream_3
                  lbu          a7, -2(s8)
                  lbu          a0, -14(s8) #end load_store_instr_stream_1
                  lh           a1, -221(s3)
                  lbu          sp, -51(s3) #end load_store_instr_stream_2
                  sb           a0, -152(tp) #end load_store_instr_stream_0
                  la           t1, region_0+93 #start load_store_instr_stream_1
                  la           s7, region_1+1052 #start load_store_instr_stream_0
                  lbu          t0, 46(t1)
                  lb           ra, -9(s7)
                  sb           s7, 8(t1)
                  lhu          a2, -10(s7)
                  lbu          t5, 34(t1)
                  lhu          gp, -4(s7)
                  lb           s9, -3(s7)
                  lb           a3, 21(t1)
                  lb           t5, 3(s7)
                  sb           t0, 8(t1)
                  lw           zero, 12(s7)
                  sh           zero, 49(t1)
                  lbu          a7, -8(t1) #end load_store_instr_stream_1
                  lb           s8, 15(s7)
                  lbu          a0, -9(s7)
                  sh           a2, -2(s7) #end load_store_instr_stream_0
                  la           sp, region_0+1617 #start riscv_load_store_hazard_instr_stream_1
                  lbu          t0, 78(sp)
                  c.nop
                  srli         t0, s0, 28
                  sb           t2, 78(sp)
                  lbu          t4, 78(sp)
                  lbu          a6, 78(sp)
                  sb           s10, 78(sp)
                  lb           t1, 78(sp)
                  lbu          a3, 78(sp)
                  lb           a3, 78(sp)
                  lbu          s4, 78(sp)
                  lbu          t3, 78(sp)
                  lb           tp, 78(sp)
                  lbu          tp, 78(sp)
                  lbu          ra, 78(sp)
                  lbu          a6, 78(sp)
                  sb           a7, 78(sp)
                  sb           gp, 78(sp)
                  lbu          t0, -72(sp)
                  lb           a4, -72(sp)
                  lbu          s7, -72(sp) #end riscv_load_store_hazard_instr_stream_1
                  la           s3, region_0+1886 #start load_store_instr_stream_0
                  sb           s0, 99(s3)
                  la           t5, region_1+1316 #start load_store_instr_stream_1
                  lb           zero, -13(t5)
                  lbu          ra, -246(s3)
                  lhu          s5, -12(t5)
                  lb           t2, -179(s3)
                  lbu          a3, 2(t5)
                  lh           t2, -44(s3)
                  lb           gp, 16(t5)
                  sb           a5, 1(t5)
                  lb           a6, -156(s3)
                  lb           tp, -6(s3)
                  lb           a2, -5(t5)
                  sb           a0, -15(t5)
                  lb           s10, 7(t5) #end load_store_instr_stream_1
                  lbu          t3, -81(s3) #end load_store_instr_stream_0
                  sraiw        s8, t5, 28
                  c.li         s6, 24
                  divuw        a7, t3, s2
                  sll          zero, s9, a1
                  nop
                  ori          t5, a4, 1321
                  slli         t1, t2, 46
                  sub          s6, zero, t6
                  remw         t3, s0, a3
                  c.slli       s8, 12
                  sltiu        ra, s4, -1086
                  mulh         s10, s1, s1
                  mul          a1, s7, a6
                  mulh         zero, a4, t1
                  c.subw       a1, a5
                  addw         s3, ra, a1
                  remw         a3, a5, s7
                  mul          t2, s9, a5
                  srli         s5, sp, 12
                  andi         t0, t0, 396
                  beq          s6, a2, 21f
21:               divuw        a1, a0, s8
                  c.addi16sp   sp, 208
                  c.xor        a0, a4
                  c.addiw      s6, -1
                  srai         a1, sp, 38
                  csrrw        a7, 0x340, a4
                  c.or         a1, s0
                  divuw        zero, s5, tp
                  addw         a0, s0, a3
                  c.sub        a5, a5
                  divuw        t4, t5, a6
                  csrrsi       a1, 0x340, 25
                  sraw         s8, a6, a0
                  sltu         t4, t6, s1
                  lui          s9, 344615
                  c.addi4spn   a2, sp, 208
                  srl          a1, t4, a0
                  bge          gp, s6, 44f
                  c.addw       a5, a0
                  c.or         a1, a4
                  sltu         t2, s1, s2
                  c.srai       a4, 2
                  c.subw       a2, a5
44:               add          tp, s9, ra
                  remuw        a5, a0, a4
                  sraw         t5, s2, ra
                  addiw        a4, t0, -1863
                  div          a7, s2, t0
                  sltiu        t5, t2, -271
                  mulw         t4, s1, a3
                  srl          zero, a1, a7
                  c.addi4spn   a1, sp, 400
                  csrrwi       s5, 0x340, 4
                  c.addi4spn   a2, sp, 816
                  c.srai       a4, 9
                  c.srai       a4, 27
                  addiw        a1, s6, -713
                  c.lui        s10, 25
                  c.addiw      s4, 15
                  divu         s8, t0, s5
                  c.li         t1, -1
                  nop
                  beq          a2, a3, 64f
64:               c.addi16sp   sp, 128
                  mulw         a5, t0, s6
                  sll          s3, t2, s10
                  addi         a0, a3, 758
                  andi         t1, s4, -1913
                  sll          t5, s0, s5
                  divuw        s6, s8, t1
                  c.or         s0, a5
                  csrrci       s10, 0x340, 0
                  c.or         a4, a4
                  divuw        ra, s5, a3
                  addiw        s4, s3, 522
                  sllw         t1, tp, a7
                  andi         a5, gp, -928
                  c.addw       a0, s1
                  c.subw       a5, a2
                  c.slli       sp, 18
                  sub          a6, sp, s1
                  sraw         s4, a6, t4
                  remu         s9, s5, a0
                  c.nop
                  mulhu        a7, a1, gp
                  divu         t0, t5, s1
                  bltu         zero, a4, 105f
                  addiw        s0, t4, -1926
                  sraiw        t0, tp, 14
                  slt          t5, s7, a4
                  sllw         a5, a3, s4
                  bltu         a0, a5, 102f
                  c.addi16sp   sp, 304
                  srlw         s0, s6, s10
                  bltu         s1, t5, 111f
                  xor          a4, a1, sp
                  sub          a6, s8, t3
                  auipc        s6, 874338
                  c.mv         a2, a0
                  c.srli       a4, 23
                  xori         s4, s7, 1697
102:              c.addi4spn   a3, sp, 816
                  c.andi       a4, 11
                  csrrs        gp, 0x340, s0
105:              c.srai       a5, 22
                  c.li         a0, -1
                  mul          a6, ra, s7
                  remu         s7, gp, s11
                  c.srli       a4, 15
                  sll          a6, ra, gp
111:              bge          t0, a6, 113f
                  srli         t5, t3, 24
113:              sub          t2, s10, s7
                  blt          t5, ra, 130f
                  andi         ra, s10, -1261
                  divu         a1, a5, a1
                  c.addi4spn   a4, sp, 176
                  divu         s2, t0, ra
                  lui          gp, 383469
                  c.add        s10, t0
                  beq          s9, a7, 141f
                  mulhsu       s8, s11, t0
                  c.and        a4, s1
                  rem          t1, s4, a2
                  lui          sp, 704695
                  lui          zero, 252812
                  c.xor        a4, a2
                  sra          t1, ra, s9
                  c.addi       s8, -1
130:              xori         s10, zero, -1267
                  andi         s3, a2, 2035
                  bltu         a0, t0, 137f
                  c.slli       s6, 12
                  c.xor        a5, a4
                  mulhsu       ra, s9, a5
                  c.addi       a3, -1
137:              fence.i
                  sllw         tp, a4, gp
                  sraiw        s7, a0, 26
                  add          t5, t3, s3
141:              addw         a6, t3, a2
                  bltu         t3, s10, 152f
                  andi         s3, sp, 1992
                  c.bnez       a3, 163f
                  remu         s0, s10, s6
                  c.addi       a1, -1
                  srliw        t1, s7, 16
                  bge          t4, s5, 149f
149:              auipc        s6, 219682
                  c.xor        a1, a2
                  la           a7, region_0+614 #start load_store_instr_stream_1
                  la           t5, region_1+237 #start load_store_instr_stream_0
                  lbu          s10, -200(t5)
                  lbu          a6, -62(t5)
                  lw           ra, 982(a7)
                  sh           s9, 516(a7)
                  lb           a0, 1014(a7)
                  sb           a0, -189(t5)
                  sb           a6, -595(a7)
                  lhu          s3, 129(t5)
                  sh           ra, 115(t5)
                  lbu          t4, -263(a7)
                  lb           s7, -37(a7) #end load_store_instr_stream_1
                  sb           s3, -136(t5) #end load_store_instr_stream_0
                  c.mv         t1, a6
152:              c.and        a1, a3
                  sraiw        a6, s4, 18
                  lui          ra, 828592
                  slli         s2, t5, 36
                  c.addi4spn   a2, sp, 48
                  or           a2, a3, a5
                  c.srai       a0, 29
                  c.addi16sp   sp, 192
                  lui          a1, 233060
                  csrrw        tp, 0x340, sp
                  andi         tp, s10, -1462
163:              c.add        t2, s1
                  remuw        gp, s4, s0
                  c.add        t3, s2
                  csrrw        a7, 0x340, s7
                  c.srli       a2, 8
                  slli         a5, s5, 12
                  c.addi16sp   sp, 192
                  mul          s6, s3, tp
                  divu         t0, sp, t1
                  sll          t4, s11, s0
                  mulw         zero, s4, a0
                  remuw        t2, s0, a4
                  sltiu        t3, s4, -96
                  csrrw        s5, 0x340, t6
                  srli         s10, a0, 30
                  or           t3, a4, a4
                  addw         s5, a1, t1
                  mulh         a4, a3, ra
                  sra          gp, t4, a6
                  xori         s8, a0, -699
                  sra          a2, t3, a4
                  c.li         a2, -1
                  c.nop
                  srliw        t2, t3, 0
                  c.or         a5, a3
                  c.li         t4, -1
                  addi         a3, a4, 359
                  c.or         a0, a4
                  srai         zero, a0, 1
                  c.add        a7, a3
                  remw         s5, s11, a6
                  csrrs        t5, 0x340, t3
                  slli         s0, a3, 56
                  add          t0, s6, t5
                  lui          t0, 1047673
                  addi         a2, s8, 484
                  slti         s4, a7, 1686
                  xori         s6, a3, -394
                  bltu         ra, s8, 214f
                  c.mv         a1, tp
                  add          zero, t1, a6
                  addiw        s4, s11, 233
                  .4byte 0x00100073 # ebreak
                  mul          t3, t3, a0
                  and          s4, a1, s11
                  bne          t0, s9, 222f
                  or           s8, s8, s7
                  c.bnez       a2, 228f
                  mul          t4, s7, s0
                  fence.i
                  .4byte 0x00100073 # ebreak
214:              csrrsi       a2, 0x340, 0
                  lui          a3, 205948
                  remuw        s2, s6, a1
                  fence.i
                  c.subw       s0, a1
                  lui          s9, 46001
                  csrrw        a5, 0x340, s0
                  addi         s5, a0, 426
222:              blt          a4, t0, 237f
                  sltu         a1, a0, t6
                  c.add        s0, a1
                  mulh         s6, s1, sp
                  xor          t2, a5, a6
                  c.lui        gp, 16
228:              c.sub        a5, a1
                  csrrsi       t2, 0x340, 0
                  c.addiw      a7, 17
                  srai         s0, t6, 63
                  blt          ra, t5, 237f
                  rem          a5, a7, zero
                  xor          a0, s9, zero
                  mulhsu       s7, sp, s3
                  csrrc        a1, 0x340, t6
237:              csrrc        s9, 0x340, a7
                  rem          t2, t5, s9
                  sub          s0, a0, s1
                  slt          s0, a2, a3
                  c.nop
                  srai         zero, ra, 48
                  csrrw        t2, 0x340, s2
                  c.or         s0, s0
                  sltu         t4, s7, a6
                  c.addw       a4, a1
                  csrrwi       s0, 0x340, 19
                  srli         t4, t1, 51
                  remu         t5, a7, s10
                  c.srai       a4, 2
                  fence
                  sraw         t1, zero, t1
                  sll          gp, a6, t1
                  c.slli       t1, 2
                  slti         s0, a5, 932
                  divw         a6, t5, a4
                  c.subw       a5, a2
                  sub          t2, s8, gp
                  c.beqz       s0, 261f
                  divu         s7, s6, a3
261:              c.li         s5, -1
                  srliw        t4, a0, 2
                  add          s10, t2, zero
                  c.addi4spn   a4, sp, 448
                  remuw        s0, s9, a7
                  sraw         s3, a4, a6
                  subw         t4, tp, gp
                  c.subw       a2, a3
                  sraiw        s10, s7, 9
                  slt          s10, s3, s8
                  c.xor        a0, a0
                  csrrw        s5, 0x340, gp
                  srli         t1, ra, 33
                  srli         t3, t0, 53
                  sub          zero, tp, s6
                  blt          t6, s10, 294f
                  mulh         t4, a3, a7
                  remw         a4, a0, a0
                  c.xor        a0, a0
                  xori         t3, s0, 1469
                  subw         t3, a6, t2
                  or           s2, s7, s10
                  subw         ra, t1, s6
                  c.addi16sp   sp, 320
                  add          zero, a7, s3
                  addw         a2, s11, ra
                  divuw        a4, s8, a4
                  sraiw        s5, a0, 16
                  blt          s7, sp, 298f
                  auipc        t1, 311671
                  csrrwi       s4, 0x340, 29
                  remuw        s10, a7, s0
                  sraw         tp, gp, sp
294:              csrrci       a6, 0x340, 0
                  mulhsu       s9, s7, s6
                  c.addw       a0, a3
                  c.mv         a4, s0
298:              c.beqz       a0, 315f
                  c.ebreak;c.nop;
                  c.addw       a2, a1
                  c.xor        a0, s0
                  sraiw        s9, s11, 3
                  sra          zero, a5, tp
                  lui          s9, 257118
                  srl          s10, a0, s8
                  and          t4, a4, s11
                  slli         s8, s7, 1
                  csrrc        s10, 0x340, tp
                  c.lui        a6, 9
                  csrrwi       a1, 0x340, 20
                  c.subw       a4, s0
                  mul          tp, sp, s8
                  c.andi       a2, 9
                  csrrci       ra, 0x340, 27
315:              auipc        t2, 89299
                  csrrci       t5, 0x340, 21
                  csrrs        t5, 0x340, zero
                  addw         zero, t1, s9
                  mulh         a5, tp, a3
                  nop
                  c.slli       t4, 2
                  fence.i
                  c.li         ra, -1
                  sltu         s6, s1, t5
                  auipc        t5, 179770
                  c.addi16sp   sp, -16
                  c.li         s9, 7
                  or           tp, a1, s1
                  c.addi       s9, 11
                  c.addw       a2, a2
                  sllw         s2, ra, sp
                  add          gp, t2, a6
                  srai         s2, t1, 7
                  csrrc        t0, 0x340, s7
                  bgeu         a2, a0, 348f
                  c.subw       a1, a1
                  sraiw        gp, t0, 29
                  bge          s10, gp, 358f
                  c.ebreak;c.nop;
                  remw         s5, a0, a5
                  mulh         sp, gp, a0
                  add          s4, t6, s9
                  csrrc        a3, 0x340, t3
                  c.addw       a0, s0
                  fence
                  remw         a1, t2, a3
                  add          a6, s9, s0
348:              remu         t2, zero, s9
                  c.mv         a1, s5
                  mulhu        zero, s11, a7
                  c.nop
                  and          tp, s5, s2
                  c.subw       a3, a1
                  div          s3, t5, t1
                  sraiw        t2, t6, 7
                  mulw         a5, zero, s0
                  auipc        s7, 201300
358:              mul          s8, t0, s4
                  mul          zero, s7, s6
                  c.nop
                  srl          s2, a0, t6
                  c.srai       a4, 5
                  remuw        s3, t5, ra
                  divuw        t0, t6, s1
                  bne          t4, ra, 383f
                  or           s4, zero, sp
                  c.andi       a5, -1
                  or           a5, s9, gp
                  fence
                  c.slli       s10, 10
                  c.and        a1, a0
                  srai         t0, a2, 36
                  c.addw       a1, s1
                  or           gp, s11, zero
                  remu         zero, s9, s1
                  divu         t5, t3, tp
                  c.srli       a5, 22
                  or           a3, t3, t6
                  sraiw        s2, t6, 9
                  c.addi       a7, 26
                  srlw         t1, s7, a2
                  la           s4, sub_2
                  sltiu        t2, s0, -1765
                  ori          a1, t3, -78
                  addi         s4, s4, -286
                  add          a1, a1, a5
main_j3:          jalr         a4, s4, 286 #jump main -> sub_2
                  srlw         s0, s0, s1
                  c.slli       tp, 19
                  xor          tp, zero, s6
                  remuw        gp, a7, s11
                  sub          s3, a6, t3
383:              auipc        t3, 751939
                  c.beqz       s0, 389f
                  c.srli       a4, 25
                  bgeu         ra, t1, 393f
                  add          a0, a6, a7
                  c.addw       a0, s1
389:              c.bnez       a4, 405f
                  bge          t1, a2, 410f
                  srliw        s5, s1, 1
                  srai         s5, s4, 27
393:              blt          s6, s1, 411f
                  slli         a1, gp, 4
                  and          zero, a3, t6
                  andi         s7, s3, -217
                  addi         a2, zero, -9 #init loop 1 counter
                  auipc        s4, 518244
                  c.subw       a5, a3
                  c.andi       a4, -1
                  nop
                  c.mv         a3, s4
                  sltiu        t3, t2, 457
                  or           s2, s1, s3
                  mulhu        tp, s7, s3
                  ori          s4, ra, -1157
                  c.slli       t3, 14
                  addi         zero, zero, 0 #init loop 1 limit
                  xori         s4, a4, 1134
main_36_1_t:      mulw         s10, s8, ra
                  addi         a2, a2, 9 #update loop 1 counter
                  addi         a1, zero, 2 #init loop 0 counter
                  ori          tp, s8, -269
                  csrrc        a0, 0x340, s2
                  srlw         t1, s6, s6
                  mulhsu       ra, a3, t4
                  addi         s3, zero, -19 #init loop 0 limit
main_36_0_t:      c.sub        a0, s0
                  c.subw       a4, a5
                  c.nop
                  addi         a1, a1, -1 #update loop 0 counter
                  mulhsu       ra, a0, s1
                  or           s2, a3, a4
                  bge          a1, s3, main_36_0_t #branch for loop 0
                  xor          s8, s9, s9
                  c.beqz       a2, main_36_1_t #branch for loop 1
                  c.or         s0, a5
                  c.li         a5, 7
                  mul          a6, a7, s2
                  blt          sp, gp, 401f
                  c.li         t1, -1
401:              srai         a3, ra, 62
                  c.andi       a0, -1
                  remw         s5, a2, t6
                  srli         t5, s9, 36
405:              .4byte 0x00100073 # ebreak
                  csrrci       s4, 0x340, 0
                  fence.i
                  ori          a6, s2, -319
                  bgeu         s4, tp, 429f
410:              mul          s3, s7, a1
411:              sll          s2, s4, s5
                  and          t1, s4, s10
                  c.ebreak;c.nop;
                  fence.i
                  mulhu        a0, s1, a0
                  remw         sp, a4, s0
                  ori          s3, a1, -581
                  rem          s4, t4, gp
                  csrrwi       a4, 0x340, 5
                  c.srli       a1, 21
                  csrrsi       t4, 0x340, 10
                  remuw        t1, a3, s2
                  srli         s7, a2, 6
                  ori          s0, a6, 609
                  c.and        a3, a1
                  c.andi       a2, -1
                  xor          a0, s9, s10
                  csrrwi       a5, 0x340, 15
429:              c.mv         sp, ra
                  remu         ra, t2, s2
                  mul          s8, a7, t1
                  c.addi4spn   s0, sp, 528
                  csrrc        t1, 0x340, a5
                  c.nop
                  fence
                  csrrwi       a3, 0x340, 17
                  ori          sp, s11, -1758
                  c.add        t2, a7
                  andi         t0, s8, -302
                  srl          s10, s11, a1
                  srlw         ra, s8, s4
                  ori          s4, s10, 1410
                  csrrc        s4, 0x340, s2
                  la           sp, region_1+1089 #start riscv_hazard_instr_stream_1
                  lhu          s4, -9(sp)
                  c.addiw      a2, -1
                  c.or         a2, a2
                  sb           s9, -16(sp)
                  lh           s7, -5(sp)
                  lb           s9, 6(sp)
                  csrrc        s7, 0x340, a2
                  csrrs        s4, 0x340, tp
                  sh           s4, 9(sp)
                  lb           s9, 2(sp)
                  divw         s9, a2, a2
                  c.lui        s3, 31
                  subw         a2, s4, s9
                  sb           s9, 15(sp)
                  sb           s3, -4(sp)
                  sraiw        tp, s4, 6
                  c.srli       a2, 28
                  lbu          tp, -10(sp)
                  c.mv         a2, s3
                  lb           s7, 10(sp)
                  c.add        a2, tp
                  sb           tp, -6(sp)
                  addi         s9, s4, -882
                  mulhsu       tp, tp, s7
                  c.and        a2, a2
                  sh           tp, 1(sp)
                  mul          s7, s3, s4
                  c.addi       s3, -1
                  lbu          s7, 1(sp)
                  lb           s4, 16(sp)
                  sb           tp, -6(sp)
                  lbu          s9, -8(sp)
                  lb           s9, 14(sp)
                  sb           s9, -8(sp)
                  lhu          tp, -9(sp)
                  lb           tp, 6(sp)
                  addiw        tp, s3, -1698
                  slt          s4, tp, s3
                  sll          tp, a2, s3
                  sb           a2, -4(sp)
                  sb           tp, -16(sp) #end riscv_hazard_instr_stream_1
                  c.sub        a3, a2
                  c.add        s8, s2
                  mulhu        s5, s9, a6
                  mul          t2, a6, a5
                  fence
                  c.sub        a2, a4
                  lui          ra, 596336
                  divu         t4, a0, t0
                  sub          s5, s0, gp
                  c.sub        a1, a1
                  .4byte 0x00100073 # ebreak
                  auipc        a4, 146547
                  srlw         a4, t3, s4
                  fence.i
                  c.slli       s5, 30
                  c.xor        a1, a3
                  c.sub        a3, s0
                  divuw        a6, t4, tp
                  c.andi       a3, 19
                  div          ra, t3, s9
                  slt          a4, a4, gp
                  sltiu        t5, zero, 393
                  c.or         s0, s0
                  beq          s2, s4, 481f
                  nop
                  c.slli       s2, 10
                  divu         s4, a7, a4
                  sra          t1, t2, s11
                  ori          t3, s3, 1619
                  csrrwi       s4, 0x340, 22
                  srliw        gp, a6, 17
                  sub          a4, s0, s10
                  csrrwi       a6, 0x340, 1
                  csrrw        a4, 0x340, a7
                  c.srai       a1, 18
                  c.addw       a2, s1
                  mulhsu       t3, a5, a6
481:              c.slli       s6, 2
                  csrrci       a3, 0x340, 0
                  mulh         s2, gp, gp
                  slli         t4, a2, 30
                  c.addw       a0, s1
                  c.mv         s3, t4
                  sra          a1, t5, a1
                  c.addi16sp   sp, 400
                  csrrwi       a3, 0x340, 27
                  c.srai       a0, 21
                  csrrw        ra, 0x340, gp
                  xori         s9, s9, 1716
                  subw         s3, tp, s2
                  mulhsu       t3, s0, s4
                  csrrs        s7, 0x340, ra
                  remw         ra, ra, a3
                  mul          s0, t4, s4
                  c.and        s0, a2
                  bge          t1, t6, 514f
                  xori         sp, a5, 1496
                  remw         s8, ra, s7
                  xor          t1, tp, a2
                  csrrc        a7, 0x340, ra
                  slt          s3, a0, s11
                  csrrci       t0, 0x340, 0
                  srl          s10, t5, s2
                  c.addi16sp   sp, 48
                  mulhsu       zero, ra, t1
                  bge          sp, t3, 525f
                  c.ebreak;c.nop;
                  csrrw        s6, 0x340, a3
                  andi         a2, t1, -1792
                  rem          s7, t6, a4
514:              slt          ra, tp, s8
                  slt          t3, a5, s8
                  c.mv         a3, s9
                  c.lui        s4, 11
                  addw         s7, gp, t0
                  sraw         a6, t5, s9
                  sllw         s7, a3, s11
                  csrrs        s7, 0x340, s3
                  xor          s5, a3, s3
                  srl          a2, t1, s9
                  sra          a5, a3, sp
525:              beq          a7, s7, 545f
                  remuw        t1, zero, a7
                  sub          a0, s2, s11
                  divuw        a0, s1, s4
                  srl          tp, s4, s7
                  sltiu        s4, s10, 648
                  c.addiw      s0, -1
                  c.and        s0, a4
                  fence
                  csrrs        sp, 0x340, a2
                  or           s7, a1, s2
                  sraw         sp, s8, t3
                  .4byte 0x00100073 # ebreak
                  c.mv         t1, s2
                  sraiw        t1, s4, 13
                  fence.i
                  bne          t1, s7, 557f
                  or           a3, a0, a7
                  sra          s8, s1, a4
                  .4byte 0x00100073 # ebreak
545:              addiw        t2, s11, 1766
                  c.ebreak;c.nop;
                  c.ebreak;c.nop;
                  fence.i
                  sub          s3, s6, gp
                  mulhu        a0, t3, s9
                  remuw        t5, s8, s9
                  remuw        a6, a4, s3
                  mulhu        a4, t6, a2
                  srli         s8, ra, 49
                  sll          a7, t4, a0
                  bltu         a1, s5, 569f
557:              mulhsu       s6, a6, zero
                  sll          s3, sp, s0
                  c.li         s6, -1
                  xor          zero, sp, s3
                  srlw         a4, sp, s7
                  auipc        t2, 154659
                  mulhsu       s3, s7, s6
                  addw         a3, s1, zero
                  addw         t4, s7, t4
                  c.addi16sp   sp, -16
                  c.sub        a0, a2
                  sub          t4, t1, ra
569:              rem          t5, a2, t4
                  c.sub        a0, s1
                  slli         s6, gp, 51
                  divuw        s10, s2, s11
                  csrrsi       t2, 0x340, 0
                  addi         ra, zero, -7 #init loop 0 counter
                  c.mv         gp, gp
                  addi         a2, zero, -15 #init loop 0 limit
                  sraw         s7, s3, a1
main_35_0_t:      addw         t5, s11, s9
                  xori         gp, a7, 1076
                  addi         ra, ra, -8 #update loop 0 counter
                  ori          s6, gp, 1514
                  bne          ra, a2, main_35_0_t #branch for loop 0
                  subw         a1, s0, s1
                  csrrwi       s2, 0x340, 2
                  sub          a5, t3, sp
                  xori         s7, s6, 26
                  c.srai       a1, 1
                  csrrc        a0, 0x340, a2
                  blt          s10, sp, 592f
                  c.or         a0, a0
                  sraiw        s5, tp, 14
                  sra          t4, a4, s7
                  bne          sp, s2, 592f
                  c.addi16sp   sp, -16
                  add          a4, tp, gp
                  sll          a3, s1, zero
                  remw         ra, a6, a3
                  sra          s3, a1, ra
                  c.subw       a0, s0
                  bgeu         zero, a5, 608f
                  bgeu         ra, s0, 592f
592:              c.mv         a5, a7
                  c.srli       a1, 7
                  c.add        tp, a4
                  srai         s6, zero, 39
                  rem          s10, tp, s10
                  xor          t5, s11, s6
                  csrrs        a0, 0x340, a1
                  c.nop
                  c.bnez       a1, 610f
                  auipc        sp, 79766
                  c.bnez       a2, 620f
                  fence.i
                  subw         a1, s8, s0
                  sraw         ra, sp, a0
                  remuw        a1, s2, sp
                  sltiu        s0, a7, 1882
608:              beq          t3, zero, 609f
609:              c.addi4spn   a4, sp, 416
610:              c.sub        a0, s0
                  slliw        gp, a6, 5
                  sllw         t3, sp, t6
                  c.slli       sp, 3
                  c.add        gp, t1
                  slt          t0, s11, t1
                  and          t2, s1, a2
                  bgeu         t3, t3, 623f
                  c.mv         a1, a2
                  c.srai       a4, 8
620:              addi         s5, a7, -332
                  csrrw        t2, 0x340, a7
                  sltiu        tp, s10, 1815
623:              sub          t1, ra, t2
                  c.addi       t5, -1
                  xori         s4, s7, -839
                  remw         s9, a7, t5
                  c.addi16sp   sp, 144
                  srlw         s2, s11, s2
                  srai         t4, zero, 30
                  andi         s0, s6, -1999
                  c.srai       a5, 8
                  sraiw        t0, a3, 17
                  or           a0, s7, t6
                  sub          gp, a1, s5
                  c.addi16sp   sp, -16
                  sllw         s4, s9, s9
                  csrrwi       a5, 0x340, 26
                  sraiw        a1, sp, 30
                  andi         a4, tp, -459
                  c.addw       s0, a5
                  nop
                  sraiw        ra, a5, 24
                  c.ebreak;c.nop;
                  fence.i
                  and          t5, t2, s5
                  sllw         s10, a1, a0
                  mulhu        a3, s2, a4
                  c.sub        a5, a2
                  blt          s11, tp, 665f
                  c.addiw      s5, 30
                  c.subw       a5, s1
                  c.xor        a5, a5
                  c.addw       s0, s0
                  c.addi16sp   sp, 416
                  addw         a7, s7, a1
                  srlw         a0, s9, a5
                  c.lui        a3, 30
                  c.addw       a4, s0
                  mul          a7, t0, t0
                  or           s9, t4, s8
                  div          t5, sp, s10
                  c.and        a0, a2
                  c.addiw      s3, -1
                  addiw        t5, t0, 539
665:              c.bnez       a2, 666f
666:              c.addw       a2, s1
                  addiw        t4, t1, -1946
                  mulhu        a4, s10, gp
                  sub          a3, s6, a5
                  c.addi4spn   a5, sp, 848
                  addiw        s7, s7, -531
                  nop
                  mulhsu       s7, a0, s2
                  fence
                  xori         ra, a5, -668
                  srlw         s9, tp, zero
                  slt          a2, t2, s3
                  .4byte 0x00100073 # ebreak
                  sraw         s10, t1, s3
                  c.lui        s4, 5
                  c.subw       a1, a4
                  addw         t3, a3, sp
                  c.ebreak;c.nop;
                  auipc        s5, 100860
                  csrrc        s10, 0x340, a4
                  srliw        s10, t3, 23
                  c.and        a4, s1
                  la           a6, sub_3
                  addi         a6, a6, -410
                  c.addi       t1, -1
                  remu         a1, zero, s7
                  c.li         s9, 2
                  xori         t3, s2, 1155
                  fence.i
                  mulw         s2, t2, t6
                  c.addi16sp   sp, -16
                  bne          gp, t1, main_j1 #branch to jump instr
                  addw         s10, t1, s1
main_j1:          jalr         a4, a6, 410 #jump main -> sub_3
                  csrrwi       a5, 0x340, 29
                  remuw        zero, s0, gp
                  c.slli       sp, 7
                  subw         s10, a7, s7
                  add          a0, t1, t2
                  add          s10, a7, a3
                  xori         a3, zero, 1915
                  sltiu        a5, s2, 1450
                  or           a5, t4, zero
                  addiw        t5, t0, 1826
                  mulhsu       ra, t6, a6
                  sltu         a3, s9, s10
                  remw         a7, gp, s4
                  mulw         t5, zero, s11
                  c.addi       a6, -1
                  c.addi       a6, 2
                  divu         a3, ra, a7
                  c.and        a0, s1
                  c.srai       a2, 7
                  c.or         a5, a0
                  c.slli       s6, 9
                  c.addiw      s6, -1
                  c.mv         s4, t3
                  c.lui        s6, 23
                  mul          a4, a1, t6
                  mulhsu       s10, s9, tp
                  divu         s9, s3, t0
                  bne          zero, s7, 719f
                  add          t2, t0, s7
                  xori         s9, s2, 813
                  c.beqz       a4, 727f
                  addi         a7, zero, 582
719:              c.nop
                  addw         s6, a7, s0
                  srai         a1, s9, 48
                  slliw        a7, s8, 2
                  sraiw        s9, a7, 10
                  nop
                  slliw        t4, s7, 5
                  bge          t5, a5, 744f
727:              srl          a1, sp, a4
                  nop
                  sll          sp, gp, s11
                  bne          s5, a3, 748f
                  remw         s2, a5, a2
                  srliw        t4, a5, 30
                  .4byte 0x00100073 # ebreak
                  csrrc        s10, 0x340, t6
                  c.and        a3, a2
                  c.or         a0, s0
                  c.nop
                  c.srai       a3, 13
                  csrrw        t2, 0x340, zero
                  addw         a2, zero, sp
                  andi         t4, s1, 1581
                  sllw         s5, s3, a5
                  srli         t1, a6, 10
744:              c.mv         s6, s6
                  remu         a2, t6, s8
                  or           a1, a1, a2
                  bgeu         t5, t5, 752f
748:              c.andi       a2, 24
                  fence.i
                  ori          a1, a4, -486
                  remu         t5, a6, zero
752:              addw         s5, s10, a6
                  c.addi16sp   sp, 48
                  c.add        t2, s10
                  sraiw        a7, t1, 4
                  add          s7, s5, a7
                  fence
                  fence.i
                  divw         s6, t3, s1
                  sraiw        a3, s4, 3
                  mulw         t4, s5, t4
                  subw         a7, s6, t6
                  bge          s5, ra, 782f
                  mulhu        a3, a7, sp
                  bne          a3, s3, 785f
                  bltu         s0, sp, 768f
                  remu         gp, ra, t0
768:              andi         s5, sp, 60
                  c.ebreak;c.nop;
                  divuw        s10, gp, s3
                  auipc        s4, 815181
                  c.addiw      a4, -1
                  c.sub        a0, a2
                  xori         a4, a7, -479
                  sraiw        s2, t2, 10
                  rem          a0, t1, s10
                  bgeu         s11, a7, 782f
                  c.srai       a1, 29
                  sltu         a5, t5, gp
                  srl          a6, a5, t4
                  mulhu        s9, sp, t2
782:              addiw        t1, t2, 254
                  ori          s0, a4, -1470
                  beq          s4, t0, 802f
785:              nop
                  csrrsi       t1, 0x340, 0
                  remuw        t5, s8, a7
                  ori          zero, zero, -1107
                  csrrw        sp, 0x340, s6
                  csrrci       s3, 0x340, 0
                  c.addi       t2, 23
                  c.or         a1, a5
                  c.slli       t0, 8
                  csrrwi       zero, 0x340, 13
                  bge          a2, t4, 802f
                  bltu         a1, s4, 813f
                  c.bnez       a0, 813f
                  auipc        s4, 103879
                  c.addw       a1, s1
                  mulhu        a0, s1, gp
                  csrrw        s0, 0x340, a7
802:              add          ra, zero, s11
                  c.nop
                  csrrs        a0, 0x340, s2
                  c.subw       a1, a2
                  srl          a4, ra, a1
                  xori         s8, ra, -623
                  rem          a3, s10, a4
                  csrrsi       s10, 0x340, 0
                  or           ra, t5, a4
                  srai         t2, a0, 39
                  srliw        t0, gp, 9
813:              c.add        s8, s8
                  c.mv         a1, s7
                  c.and        a2, a1
                  sub          t2, s7, tp
                  sll          tp, t5, a5
                  bgeu         s6, a0, 824f
                  csrrwi       t2, 0x340, 11
                  remw         a7, zero, zero
                  divw         a7, s8, sp
                  sraiw        ra, gp, 14
                  srai         s10, t5, 28
824:              srai         s2, a6, 19
                  sll          s3, s2, a7
                  csrrs        a5, 0x340, s11
                  csrrc        t3, 0x340, s4
                  sll          s5, t4, t6
                  sraiw        s7, s11, 19
                  divu         a0, a6, t6
                  c.addi       a1, -1
                  addiw        gp, s4, 1948
                  beq          zero, t3, 849f
                  c.addi       s6, 13
                  srli         s6, zero, 31
                  sra          s10, a0, s2
                  slt          tp, s3, a4
                  c.add        a4, a4
                  srliw        s0, a5, 29
                  bgeu         t3, s8, 845f
                  bgeu         s2, a5, 843f
                  csrrsi       sp, 0x340, 0
843:              divw         gp, sp, t4
                  xori         ra, s2, 1146
845:              .4byte 0x00100073 # ebreak
                  rem          s0, t4, s1
                  mul          s6, a1, s7
                  xori         a6, t4, 1728
849:              auipc        a1, 832738
                  c.xor        a1, a0
                  c.subw       a2, a3
                  fence.i
                  divu         t4, gp, t4
                  c.srai       a3, 17
                  srliw        zero, a0, 22
                  sraw         t4, s0, t2
                  subw         ra, s6, t1
                  c.beqz       a1, 867f
                  slt          a2, s3, s8
                  addi         s9, s5, 688
                  fence.i
                  blt          t4, zero, 880f
                  csrrs        s3, 0x340, s10
                  slti         ra, a4, 708
                  c.beqz       a5, 882f
                  ori          sp, s6, 1576
867:              csrrs        a4, 0x340, a7
                  csrrs        s4, 0x340, s5
                  subw         s3, s7, s8
                  bltu         s8, s8, 880f
                  addiw        a2, s2, 424
                  slti         s0, s10, 610
                  csrrwi       a2, 0x340, 18
                  bltu         a4, t2, 879f
                  bge          t1, t6, 888f
                  fence.i
                  srl          t4, a5, a5
                  c.slli       t3, 12
879:              andi         s4, s7, -1214
880:              and          sp, gp, s5
                  divu         s9, s1, t1
882:              c.andi       a1, -1
                  c.addi       t5, -1
                  remuw        a3, a6, ra
                  c.addi4spn   a1, sp, 544
                  remw         s5, s8, s3
                  mulhu        t2, t6, s4
888:              auipc        tp, 543442
                  c.srai       s0, 6
                  c.or         a5, a1
                  .4byte 0x00100073 # ebreak
                  sll          a3, a0, a2
                  ori          s4, s8, 1787
                  c.or         a2, a1
                  csrrwi       ra, 0x340, 7
                  and          t3, a7, t2
                  bge          t0, gp, 915f
                  csrrw        a1, 0x340, s3
                  addw         s7, a1, s1
                  sltu         zero, t2, s6
                  bgeu         s8, a2, 908f
                  remuw        s0, t2, s8
                  c.add        tp, a0
                  c.srai       a1, 25
                  c.addi4spn   a3, sp, 816
                  remw         s8, s2, zero
                  c.andi       a2, 22
908:              mulhsu       s9, s5, gp
                  srliw        s10, s4, 29
                  divu         tp, t0, s0
                  csrrsi       s3, 0x340, 24
                  sra          s7, s0, s9
                  c.andi       s0, -1
                  csrrs        a5, 0x340, gp
915:              slliw        a0, ra, 15
                  or           a5, a7, s3
                  div          a5, a6, t5
                  addi         s7, gp, 1651
                  c.lui        a0, 15
                  bne          t0, zero, 922f
                  div          ra, s8, t6
922:              .4byte 0x00100073 # ebreak
                  srl          t4, t5, t6
                  bgeu         t4, s0, 944f
                  srlw         a3, s8, tp
                  mulhu        t2, a0, s8
                  blt          a4, s5, 945f
                  c.li         ra, -1
                  beq          s9, a6, 939f
                  slti         s3, t3, 1855
                  remu         a6, t6, a0
                  slli         a2, gp, 15
                  fence
                  srliw        s3, s4, 13
                  and          zero, tp, tp
                  remu         t4, t1, s8
                  mulhsu       s6, a3, a3
                  .4byte 0x00100073 # ebreak
939:              divuw        gp, s8, s1
                  mulhu        s9, t1, t1
                  divuw        a5, ra, t3
                  remuw        s3, a4, s3
                  csrrs        s2, 0x340, s4
944:              c.xor        a0, a4
945:              c.srai       a0, 10
                  bne          t5, s9, 947f
947:              addw         s0, a1, a3
                  rem          gp, t0, t2
                  bge          a2, t1, 963f
                  addi         s7, t2, -1494
                  slli         s6, t1, 40
                  mulhu        s6, s8, s9
                  csrrs        a5, 0x340, sp
                  c.andi       s0, -1
                  slli         zero, s6, 59
                  and          t3, t6, tp
                  c.beqz       a1, 958f
958:              c.nop
                  mulw         s6, s7, t1
                  nop
                  mulhsu       s10, t0, s8
                  nop
963:              sub          t0, t0, s9
                  c.addi16sp   sp, -16
                  c.add        a5, t5
                  csrrc        t4, 0x340, t3
                  sub          gp, zero, zero
                  addi         s5, s11, 774
                  divuw        s2, a6, gp
                  divuw        a3, t3, s9
                  srai         t3, s7, 3
                  fence.i
                  .4byte 0x00100073 # ebreak
                  auipc        t5, 221618
                  csrrwi       t4, 0x340, 6
                  mulw         a0, s10, s9
                  beq          t6, t5, 993f
                  sllw         a7, s7, zero
                  fence.i
                  xori         a1, t4, 1917
                  c.ebreak;c.nop;
                  srai         s0, s10, 57
                  c.beqz       a3, 998f
                  divw         a0, s9, s4
                  blt          s10, a0, 998f
                  csrrs        gp, 0x340, a1
                  c.srai       a5, 18
                  c.subw       a5, a3
                  c.or         a0, a4
                  sraw         a1, tp, gp
                  bne          a0, s3, 992f
992:              addi         a6, t2, 1929
993:              csrrc        s0, 0x340, t2
                  c.add        s7, sp
                  .4byte 0x00100073 # ebreak
                  lui          a0, 349634
                  blt          s2, a2, 1016f
998:              div          s0, t1, t0
                  andi         a3, t4, 1602
                  csrrw        a4, 0x340, t2
                  srl          a1, s10, t1
                  c.xor        a4, s1
                  c.bnez       a2, 1021f
                  c.addi16sp   sp, -16
                  sltu         a0, s11, a0
                  c.addw       a2, a2
                  sub          a6, a5, a5
                  srliw        a2, s9, 28
                  nop
                  c.addiw      s7, 31
                  srl          t0, a4, s6
                  sub          t3, s1, ra
                  c.lui        t2, 14
                  sllw         a3, s11, s3
                  blt          a1, s7, 1033f
1016:             sltiu        s0, a1, -1780
                  mulh         s8, a3, s7
                  andi         a1, a7, 1979
                  and          a2, a2, t6
                  xori         sp, gp, 1843
1021:             mulhsu       s2, a4, s5
                  divuw        t5, a5, a1
                  bgeu         ra, a2, 1043f
                  c.lui        t1, 5
                  srai         s4, t4, 29
                  c.addi       s4, -1
                  bltu         a7, s6, 1032f
                  ori          t5, a3, -1232
                  sllw         sp, a7, ra
                  addi         a6, t2, -110
                  div          s8, s6, sp
1032:             sub          zero, tp, ra
1033:             sraiw        a6, s6, 1
                  c.beqz       a2, 1054f
                  divuw        s8, s3, t5
                  slti         ra, t5, -66
                  csrrc        s8, 0x340, s3
                  c.lui        a5, 31
                  c.beqz       a2, 1052f
                  nop
                  csrrsi       a0, 0x340, 0
                  mulhsu       t5, t3, t3
1043:             c.nop
                  csrrc        s3, 0x340, s5
                  csrrs        s2, 0x340, a3
                  beq          tp, s9, 1048f
                  sllw         a5, s9, a7
1048:             c.andi       s0, 30
                  add          t0, t0, t5
                  ori          tp, s7, 985
                  sraw         tp, t0, s10
1052:             ori          t0, a3, 1928
                  subw         s4, ra, s3
1054:             addiw        a4, s0, -180
                  c.or         a1, a5
                  c.xor        a0, s1
                  srli         tp, tp, 33
                  slti         t2, a0, 1587
                  c.beqz       a3, 1077f
                  divw         a2, t1, s4
                  addiw        a0, t6, 362
                  ori          sp, ra, 1291
                  c.and        a4, a4
                  csrrs        a2, 0x340, s8
                  bne          a4, t5, 1083f
                  c.bnez       a0, 1075f
                  xori         s0, a5, 1550
                  c.lui        gp, 18
                  csrrsi       s10, 0x340, 0
                  c.beqz       s0, 1086f
                  c.add        s2, s3
                  srli         a4, a5, 0
                  sra          t2, t1, a1
                  srlw         s3, s5, a1
1075:             sll          tp, s4, t1
                  beq          s6, ra, 1082f
1077:             c.beqz       a5, 1093f
                  addiw        zero, a5, -1178
                  c.subw       a1, a5
                  sub          s6, ra, t4
                  addw         a4, t1, a5
1082:             subw         gp, a1, t1
1083:             divu         a4, a1, ra
                  subw         s4, s5, t1
                  addi         a4, s6, -541
1086:             c.subw       a4, a3
                  c.andi       a0, 16
                  fence.i
                  addw         s8, s9, a6
                  c.addi       s5, -1
                  c.slli       s2, 19
                  rem          a2, s9, s2
1093:             mul          s4, a6, a6
                  csrrw        a6, 0x340, a2
                  .4byte 0x00100073 # ebreak
                  divw         a5, s9, s10
                  csrrw        a4, 0x340, s9
                  c.lui        a5, 27
                  c.addw       a4, s1
                  sllw         s6, s2, a2
                  c.mv         ra, a2
                  c.and        a5, a1
                  .4byte 0x00100073 # ebreak
                  csrrc        ra, 0x340, s4
                  c.add        sp, ra
                  c.addi16sp   sp, 256
                  fence.i
                  srlw         s2, s4, s3
                  fence
                  c.addi16sp   sp, 304
                  csrrsi       ra, 0x340, 12
                  mulh         s6, s4, s7
                  sltiu        a0, t0, 1306
                  c.bnez       a1, 1129f
                  c.addi       t1, -1
                  bge          s10, a4, 1136f
                  and          a0, t4, a4
                  c.bnez       a0, 1123f
                  sltiu        t1, s9, -597
                  sll          s0, s3, s11
                  add          a0, a0, t2
                  sllw         s9, a3, s6
1123:             c.addi4spn   s0, sp, 1008
                  c.li         s7, -1
                  divuw        s6, ra, a7
                  c.addw       a2, a4
                  csrrci       gp, 0x340, 0
                  xor          t5, a1, t0
1129:             c.li         a6, 25
                  csrrs        ra, 0x340, tp
                  andi         a2, a0, 478
                  subw         t3, a2, a7
                  bne          t1, s0, 1134f
1134:             c.addi16sp   sp, 112
                  c.addiw      s8, 5
1136:             xori         a0, t0, 1900
                  slti         s5, s5, 647
                  c.srai       a5, 28
                  srliw        s8, s2, 12
                  c.addi       s0, -1
                  divw         a3, s6, zero
                  csrrwi       a5, 0x340, 22
                  auipc        zero, 746485
                  c.andi       a4, -1
                  addiw        s2, s5, -744
                  mulw         s8, t2, t3
                  sraw         a7, s10, t6
                  xor          gp, t6, t6
                  csrrsi       s4, 0x340, 11
                  c.addi4spn   a5, sp, 720
                  blt          a6, s4, 1171f
                  csrrs        gp, 0x340, t6
                  subw         s2, s11, a3
                  c.li         a5, 12
                  slti         ra, s2, 341
                  c.or         a1, s1
                  c.or         a0, a0
                  la           sp, region_1+1818 #start riscv_load_store_hazard_instr_stream_3
                  slti         gp, t3, -474
                  sra          a0, t3, sp
                  mul          t1, t5, sp
                  lb           t2, -1160(sp)
                  lbu          s4, -329(sp)
                  lb           a4, 113(sp)
                  lbu          s9, -392(sp)
                  sb           s10, -392(sp)
                  lb           a4, -1467(sp)
                  lb           a0, -1467(sp)
                  sh           s3, -692(sp)
                  lbu          s0, -671(sp)
                  auipc        s3, 192723
                  sb           s3, -743(sp)
                  lbu          a0, -827(sp)
                  remuw        t4, gp, s11
                  lh           a0, -596(sp)
                  lb           gp, -199(sp)
                  lb           a7, -199(sp)
                  lbu          s8, -199(sp)
                  lb           a0, -199(sp)
                  slliw        t3, s2, 20
                  sb           a7, -375(sp)
                  lb           s0, -977(sp)
                  lb           s7, -977(sp)
                  sw           s5, -106(sp) #end riscv_load_store_hazard_instr_stream_3
                  mulhu        a5, t3, s7
                  srl          sp, t1, t3
                  and          s5, a0, s1
                  remuw        s10, s3, s1
                  csrrci       ra, 0x340, 5
                  c.addi4spn   a2, sp, 240
                  divu         sp, s7, s0
                  c.slli       s7, 4
                  mul          a7, s6, s2
                  c.li         a2, -1
                  c.or         a3, a4
                  xori         s7, t3, -1598
                  srli         s5, s9, 43
1171:             c.andi       a5, 19
                  blt          s11, a2, 1191f
                  remw         t3, t5, a3
                  sraw         a3, s11, s5
                  rem          s10, s9, s5
                  csrrsi       a5, 0x340, 0
                  bgeu         a1, gp, 1195f
                  c.or         a2, s0
                  c.sub        a2, a1
                  mulhsu       sp, a0, a3
                  c.or         a1, a1
                  c.xor        a1, a3
                  beq          s4, ra, 1193f
                  c.srli       a5, 12
                  bge          a7, s6, 1205f
                  c.addi       t2, 10
                  add          s0, s3, t0
                  bgeu         t3, sp, 1206f
                  slt          t0, s1, s0
                  remu         s4, s1, a1
1191:             mulw         a1, a6, s10
                  c.andi       a1, -1
1193:             c.srai       a3, 3
                  srai         a5, a6, 54
1195:             c.xor        a4, s0
                  c.or         a3, s1
                  c.xor        a0, s1
                  xor          s7, a6, s0
                  addw         s4, a5, s2
                  remuw        gp, s7, s6
                  and          s6, s10, t1
                  xori         s3, a4, 1097
                  sub          a4, t3, s1
                  c.addi16sp   sp, -16
1205:             fence.i
1206:             c.addw       s0, a3
                  sraiw        t4, a3, 12
                  add          a0, s0, s6
                  c.li         s2, -1
                  mulhsu       s3, s11, s2
                  divuw        zero, s11, s4
                  c.andi       a3, 19
                  sraiw        t3, t6, 2
                  sltu         t3, s5, t1
                  ori          s3, t4, 759
                  c.nop
                  remu         s8, a7, t0
                  remu         s9, s9, a0
                  sub          t4, s2, t6
                  addw         a5, gp, sp
                  srliw        s6, t0, 2
                  c.slli       t0, 29
                  divu         s6, t6, t1
                  auipc        zero, 257509
                  sraiw        s4, t3, 7
                  srl          s3, a7, s5
                  div          t2, ra, s0
                  xori         a2, ra, 730
                  slli         t2, s9, 26
                  sltiu        t3, a5, 1901
                  slti         sp, a1, 62
                  c.ebreak;c.nop;
                  c.addi16sp   sp, 368
                  c.bnez       a0, 1250f
                  blt          sp, s7, 1242f
                  c.ebreak;c.nop;
                  and          a0, s3, a3
                  c.addiw      gp, -1
                  csrrw        s6, 0x340, a4
                  srli         s6, t3, 49
                  add          s6, s4, s10
1242:             c.subw       a5, a4
                  remw         t3, t4, tp
                  bltu         t5, s7, 1249f
                  subw         a6, t5, s11
                  slt          t5, zero, s11
                  divuw        t5, a1, a0
                  bltu         s2, s4, 1250f
1249:             add          tp, a5, s6
1250:             slt          a0, s10, a4
                  slli         a1, t2, 60
                  csrrci       s6, 0x340, 0
                  fence.i
                  addw         a3, a2, s10
                  c.mv         a7, t0
                  slliw        s8, a0, 3
                  csrrs        s8, 0x340, s8
                  c.addiw      s2, 3
                  mulhu        a7, a0, t4
                  bltu         s6, a7, 1277f
                  subw         a2, t1, a7
                  csrrc        s9, 0x340, a5
                  lui          gp, 458754
                  srlw         tp, s7, a1
                  divw         a0, ra, gp
                  slli         t0, gp, 12
                  c.xor        a1, a2
                  c.andi       s0, -1
                  srl          ra, t6, s1
                  c.add        t1, s7
                  divuw        t3, s4, s6
                  c.sub        a4, s1
                  c.add        a2, s6
                  csrrwi       t3, 0x340, 19
                  srliw        s4, t4, 31
                  c.srli       a2, 17
1277:             c.sub        s0, a1
                  and          t3, a6, a5
                  csrrsi       t1, 0x340, 0
                  c.li         a1, -1
                  fence
                  rem          gp, sp, s1
                  sllw         s8, a7, s9
                  remw         t3, t4, a3
                  bgeu         a5, t2, 1298f
                  andi         t2, zero, 682
                  slti         a4, t1, 867
                  fence.i
                  c.add        a0, s2
                  csrrci       a3, 0x340, 0
                  xor          a3, t6, ra
                  div          s9, a1, t4
                  ori          s0, a1, -1042
                  remu         s5, a1, s7
                  slliw        a6, zero, 17
                  sraiw        s9, s4, 0
                  c.nop
1298:             mul          a5, t3, s9
                  sraiw        s6, s0, 22
                  andi         s8, a0, 1225
                  bne          s5, gp, 1319f
                  divu         s6, ra, t2
                  subw         s5, tp, s2
                  sll          s9, t2, a5
                  addiw        t5, s10, 1876
                  addw         s8, a3, s2
                  remw         t5, a3, s7
                  csrrwi       a3, 0x340, 19
                  c.addi4spn   a1, sp, 992
                  srlw         t1, t5, s11
                  sltiu        s7, a3, 1457
                  c.subw       a0, s1
                  sll          s7, s10, t3
                  subw         t4, a0, a6
                  bltu         a4, s11, 1325f
                  srlw         tp, a7, sp
                  c.ebreak;c.nop;
                  c.addi4spn   s0, sp, 960
1319:             c.and        a4, a3
                  remuw        a1, a2, s3
                  bge          s3, a2, 1322f
1322:             bne          ra, s11, 1327f
                  c.addi4spn   a4, sp, 32
                  remw         s2, t6, a5
1325:             c.add        a3, t1
                  mulhu        ra, t3, s10
1327:             add          s8, s7, s11
                  mulhu        s5, t1, s1
                  slti         a4, s6, 411
                  c.ebreak;c.nop;
                  sraiw        s8, t4, 5
                  slli         s0, s6, 19
                  div          sp, t4, s9
                  bge          s0, a7, 1335f
1335:             c.li         s9, 16
                  sra          a7, ra, sp
                  csrrwi       s5, 0x340, 8
                  addi         s9, tp, -814
                  add          a3, a7, t4
                  c.or         s0, a2
                  csrrsi       a0, 0x340, 22
                  lui          s7, 249560
                  sub          t2, t5, s11
                  blt          a3, sp, 1358f
                  c.ebreak;c.nop;
                  sll          s2, s3, sp
                  c.beqz       a2, 1363f
                  sll          a6, t2, s6
                  divw         t0, t5, s5
                  mulhu        s6, s2, a4
                  sraiw        sp, a5, 22
                  srl          s6, s3, t0
                  mulhu        s10, s3, gp
                  csrrc        ra, 0x340, t1
                  xori         a0, a2, 1741
                  c.and        s0, s0
                  fence
1358:             sub          sp, s3, s8
                  c.sub        s0, a2
                  c.xor        a0, s1
                  bge          s10, s0, 1371f
                  blt          a5, s11, 1380f
1363:             srli         s3, t2, 8
                  c.subw       a2, a0
                  slt          s9, a4, s6
                  c.addi       s5, 19
                  c.srai       a0, 22
                  div          s3, a7, zero
                  c.addw       a5, a4
                  csrrs        t0, 0x340, s0
1371:             divuw        a6, sp, s0
                  bne          ra, a4, 1392f
                  lui          s4, 839760
                  sltiu        s3, s5, -827
                  c.li         a2, -1
                  c.beqz       a2, 1394f
                  csrrw        s4, 0x340, a5
                  mulhsu       s3, a4, t4
                  srliw        tp, s2, 17
1380:             addw         t5, s4, s4
                  srl          t2, a1, a3
                  nop
                  add          s9, s3, t1
                  divuw        tp, t6, a4
                  auipc        s9, 298557
                  sub          s7, tp, tp
                  addi         t4, t3, 1914
                  bne          s10, zero, 1405f
                  c.and        a4, a0
                  c.lui        s0, 12
                  bgeu         s7, a6, 1398f
1392:             andi         s3, s9, -866
                  csrrc        a5, 0x340, a1
1394:             csrrsi       sp, 0x340, 0
                  slliw        t1, s0, 9
                  sllw         a5, s11, a0
                  srli         s4, s7, 46
1398:             c.ebreak;c.nop;
                  addi         s3, s11, 612
                  c.xor        a5, a3
                  lui          s6, 184261
                  sllw         t2, s8, s8
                  fence.i
                  addw         s0, t0, a5
1405:             c.addi4spn   a5, sp, 400
                  sllw         s7, s6, t0
                  csrrw        gp, 0x340, s4
                  fence.i
                  divuw        gp, ra, s4
                  slti         t3, s4, -291
                  remu         t2, t0, s10
                  slti         s7, s0, -1162
                  divw         a3, ra, s1
                  ori          zero, s2, -837
                  sltiu        a2, s11, 901
                  srlw         a0, s0, a0
                  la           s8, sub_1
                  c.sub        a3, a4
                  mulw         s10, a6, s9
                  auipc        s0, 451798
                  addi         s8, s8, -6
                  or           sp, zero, ra
                  c.sub        a4, a2
                  xor          s5, t6, t6
                  slli         s5, t5, 33
                  bgeu         t4, s4, main_j2 #branch to jump instr
                  and          s3, tp, t0
main_j2:          jalr         a4, s8, 6 #jump main -> sub_1
                  c.xor        a5, a3
                  c.srli       a3, 29
                  srl          t5, s10, s1
                  sll          a5, s10, t0
                  mulhu        t4, s9, s6
                  mulhu        a1, s7, tp
                  fence.i
                  rem          s8, t4, s5
                  srai         s5, a7, 9
                  csrrsi       s7, 0x340, 10
                  remuw        t5, zero, t0
                  slli         s10, a0, 11
                  xor          s7, s8, a7
                  addw         s2, t6, s2
                  xor          s9, a5, s0
                  mul          tp, a1, t6
                  c.addiw      a7, 13
                  addw         a7, a7, s7
                  sra          sp, t3, a3
                  andi         s9, sp, 1267
                  csrrci       a2, 0x340, 6
                  c.mv         gp, a7
                  c.beqz       a0, 1449f
                  csrrwi       t0, 0x340, 22
                  add          s6, a1, s4
                  srlw         a0, gp, a4
                  mulw         tp, s7, ra
                  remuw        s9, s0, s3
                  ori          a2, a0, -393
                  sub          t0, t0, gp
                  c.li         tp, 20
                  csrrsi       s4, 0x340, 1
1449:             c.nop
                  c.addi       s3, 27
                  c.beqz       a2, 1469f
                  add          a0, tp, t0
                  sraw         s10, a0, a2
                  slliw        gp, s4, 14
                  c.nop
                  bgeu         s8, ra, 1474f
                  mulh         a7, ra, s10
                  beq          a1, zero, 1463f
                  csrrs        a4, 0x340, s7
                  sltiu        s0, t2, -565
                  srliw        a7, t4, 27
                  auipc        s4, 442512
1463:             divw         s3, a1, gp
                  .4byte 0x00100073 # ebreak
                  xor          a7, t4, t3
                  c.srli       a2, 2
                  c.addi4spn   a4, sp, 464
                  lui          s3, 277560
1469:             divw         t1, s9, a3
                  c.addi4spn   a0, sp, 288
                  or           t2, s1, t2
                  c.add        s0, s0
                  or           s4, a6, s8
1474:             srlw         s9, s5, a0
                  div          a2, t2, t4
                  csrrw        a4, 0x340, s6
                  divu         sp, t4, a7
                  c.bnez       a0, 1491f
                  bge          a4, s9, 1498f
                  addi         zero, s0, -818
                  sllw         s4, s2, ra
                  csrrs        s7, 0x340, t1
                  mulh         a7, sp, a4
                  sub          a1, tp, t4
                  addi         s5, s4, -34
                  slli         t0, s2, 56
                  mulw         s5, a7, s5
                  c.addw       a0, a5
                  c.srai       s0, 26
                  auipc        t3, 196732
1491:             c.mv         t1, t6
                  mulh         s6, a3, s11
                  c.srai       a3, 19
                  srai         a5, s11, 23
                  bne          s2, sp, 1515f
                  c.subw       a4, a1
                  csrrsi       gp, 0x340, 0
1498:             rem          t3, a6, ra
                  divu         t1, tp, s0
                  c.addi16sp   sp, 208
                  sllw         a0, a6, a1
                  remu         s8, t0, a1
                  csrrci       a5, 0x340, 8
                  csrrs        tp, 0x340, s7
                  c.ebreak;c.nop;
                  fence
                  c.andi       a1, 6
                  c.xor        a2, a4
                  mul          a3, gp, s5
                  srl          ra, tp, a6
                  c.srai       a0, 16
                  c.addw       a4, s0
                  xori         ra, s5, -1328
                  mulh         s2, s0, a2
1515:             remu         tp, a6, t4
                  c.bnez       a4, 1521f
                  remuw        s10, t2, s10
                  subw         t5, sp, s8
                  c.mv         s2, a1
                  remw         a2, t4, s7
                  la           s3, sub_3
                  xori         ra, zero, 1896
                  mulw         a0, a7, s1
                  andi         a5, s8, 1170
                  c.xor        a3, a2
                  xor          s7, a1, t0
                  auipc        s7, 463117
                  divu         a2, s8, tp
                  addi         s3, s3, 331
                  slliw        a5, s6, 5
main_j4:          jalr         a4, s3, -331 #jump main -> sub_3
                  srli         t2, t4, 59
                  c.or         s0, a4
1521:             sraiw        a4, a6, 12
                  slt          s0, ra, a5
                  srlw         s3, s9, a4
                  slti         s3, s3, -1436
                  c.addw       a5, a5
                  slliw        s4, s7, 16
                  mulh         t2, t3, s8
                  bltu         s5, sp, 1544f
                  c.srai       s0, 5
                  mulhu        s6, t6, a2
                  csrrsi       a1, 0x340, 18
                  div          t3, sp, s8
                  slli         a3, t1, 61
                  c.addi16sp   sp, 496
                  bne          t4, s3, 1550f
                  c.addi16sp   sp, -16
                  sub          t0, a5, s7
                  csrrci       a7, 0x340, 0
                  mulhu        t2, a2, t1
                  div          s4, s11, s5
                  srli         a4, s10, 54
                  c.andi       s0, 26
                  slliw        s5, t3, 14
1544:             beq          s10, a4, 1557f
                  sltu         s8, s6, tp
                  csrrs        s9, 0x340, t4
                  ori          s9, a2, 1171
                  c.or         a4, a4
                  c.slli       a0, 29
main_14:          jal          a4, 2f
0:                c.j          4f
1:                c.j          6f
2:                c.j          9f
3:                jal          s9, 5f
4:                c.j          3b
5:                c.j          10f
6:                c.j          8f
7:                jal          t1, 1b
8:                jal          a1, 0b
9:                c.j          7b
10:               sraiw        a4, t4, 21
1550:             csrrwi       s3, 0x340, 8
                  divuw        t5, t6, sp
                  sra          a7, s4, t5
                  csrrwi       s4, 0x340, 19
                  divw         t3, s4, t1
                  bltu         t5, s0, 1556f
1556:             csrrw        s4, 0x340, s11
1557:             or           s4, s9, a5
                  csrrw        t1, 0x340, a5
                  mul          a4, a3, s6
                  .4byte 0x00100073 # ebreak
                  srli         sp, sp, 0
                  c.add        a0, s1
                  addi         s8, a6, -1665
                  sraw         a5, a1, a0
                  c.ebreak;c.nop;
                  srai         t0, a7, 9
                  bne          t0, t2, 1585f
                  csrrw        a0, 0x340, gp
                  c.mv         ra, ra
                  xori         t2, s7, 1907
                  bne          s1, s7, 1572f
1572:             c.lui        s10, 19
                  rem          t4, zero, a7
                  xori         ra, s1, 1601
                  sraw         a0, s5, tp
                  c.sub        a4, a1
                  fence
                  bgeu         a4, s1, 1584f
                  rem          s8, s4, s11
                  srli         s6, s4, 60
                  xori         a7, a2, -175
                  csrrs        s2, 0x340, t6
                  c.nop
1584:             subw         s10, s5, t2
1585:             sraw         zero, a2, a7
                  nop
                  rem          zero, a3, s1
                  or           t0, s8, t0
                  bne          t4, s0, 1591f
                  xor          gp, s10, sp
1591:             c.or         a4, a1
                  c.addi16sp   sp, -16
                  srli         s6, a6, 9
                  c.xor        a1, a5
                  c.slli       t5, 2
                  slt          a4, a2, t0
                  addiw        s7, zero, -358
                  slliw        gp, s8, 30
                  c.add        a6, a0
                  bne          s6, s3, 1616f
                  csrrw        t4, 0x340, s1
                  c.addw       a1, a4
                  bge          t4, a3, 1612f
                  bge          a4, s8, 1618f
                  c.beqz       a1, 1610f
                  or           s10, s6, t5
                  mulhu        ra, s5, a1
                  or           s5, t4, t4
                  c.andi       s0, 2
1610:             andi         t0, a4, 1540
                  xori         s0, tp, -1074
1612:             sraiw        s9, s10, 1
                  slli         t4, s5, 43
                  c.andi       a2, 12
                  fence
1616:             xor          t1, s7, a6
                  c.and        a4, a1
1618:             blt          zero, t2, 1638f
                  nop
                  srl          gp, s5, a2
                  c.addi       s9, 9
                  c.li         t3, -1
                  c.addw       a5, a4
                  addw         s5, tp, t1
                  srai         a7, s8, 54
                  bne          t6, t3, 1628f
                  csrrs        s10, 0x340, a4
1628:             csrrs        tp, 0x340, s6
                  slli         t5, sp, 50
                  fence
                  slti         s5, s5, 1604
                  mulhu        s8, a1, t4
                  c.addiw      s5, -1
                  slti         zero, s2, 983
                  c.and        a3, s1
                  srl          a1, t3, t5
                  add          s7, s0, a7
1638:             div          s4, a1, s9
                  lui          zero, 818218
                  fence.i
                  mulhu        t2, a3, a5
                  csrrci       sp, 0x340, 6
                  blt          s5, s5, 1644f
1644:             sltu         s0, gp, zero
                  mulhsu       s5, s9, t3
                  c.srai       a0, 15
                  bgeu         t5, a2, 1648f
1648:             bgeu         tp, sp, 1666f
                  sllw         s9, s0, s11
                  add          tp, gp, a3
                  bge          tp, a4, 1653f
                  c.bnez       s0, 1665f
1653:             divw         a2, s0, s1
                  divu         t4, t6, s5
                  sraiw        a2, s1, 24
                  remu         ra, a4, tp
                  div          a0, t0, t3
                  c.li         s2, 16
                  or           a3, a4, s9
                  c.srli       a3, 13
                  divuw        s5, a3, a5
                  csrrc        a7, 0x340, t0
                  sltiu        s5, s4, -1239
                  nop
1665:             slt          s6, s10, s0
1666:             divu         t4, sp, t1
                  sltiu        a0, t2, 460
                  srlw         ra, t4, s3
                  xori         s3, s2, 1540
                  c.and        a1, a5
                  addw         a2, t5, zero
                  subw         a2, sp, s7
                  c.or         a3, a0
                  c.slli       s7, 12
                  c.addiw      s7, 5
                  slli         t2, s11, 15
                  c.srai       a4, 22
                  bge          s1, tp, 1680f
                  slli         s5, a0, 23
1680:             sllw         a1, ra, s7
                  sra          a6, a2, s6
                  lui          s4, 353117
                  remw         t3, t6, tp
                  csrrwi       t3, 0x340, 24
                  remu         t2, s1, s6
                  sraiw        t4, a3, 20
                  c.srli       s0, 27
                  c.bnez       a5, 1706f
                  mulhsu       s8, a0, a3
                  blt          t1, s3, 1706f
                  c.addw       a1, a3
                  sraiw        t4, s8, 3
                  mul          a1, t5, a3
                  c.addiw      s4, -1
                  sub          t5, a3, s5
                  csrrci       s3, 0x340, 11
                  divu         s7, s2, t2
                  slt          s2, a2, zero
                  csrrwi       s9, 0x340, 17
                  rem          gp, s2, s11
                  mulw         sp, t6, a0
                  c.slli       s0, 30
                  nop
                  srli         a5, a3, 28
                  bge          s5, s9, 1718f
1706:             subw         s9, s5, a7
                  xori         s4, s0, -1985
                  sra          s5, a7, a2
                  remu         t0, s5, s2
                  slli         t4, t5, 50
                  divuw        s7, a4, s11
                  or           s9, t1, s6
                  c.addiw      s3, 11
                  srai         a6, a3, 8
                  addi         gp, t6, -581
                  remu         gp, t4, t6
                  sra          sp, s6, t3
1718:             mulhsu       gp, s2, a6
                  c.or         a3, a0
                  slliw        s0, s8, 29
                  addi         a2, a7, 854
                  c.andi       a2, -1
                  csrrw        t0, 0x340, t3
                  and          s5, a0, ra
                  csrrci       s10, 0x340, 0
                  fence.i
                  c.addw       a4, a3
                  div          a2, t0, a0
                  sraiw        s10, a3, 2
                  addw         s8, a5, s6
                  fence.i
                  slti         a5, s10, -88
                  c.li         a2, -1
                  c.subw       a2, a3
                  bgeu         s5, a3, 1753f
                  csrrci       s10, 0x340, 15
                  mulhsu       s4, ra, s9
                  csrrwi       t2, 0x340, 3
                  c.slli       t4, 23
                  remw         s9, t5, t2
                  subw         s0, gp, s2
                  c.add        s4, t5
                  sltiu        tp, a5, -627
                  slli         a5, a3, 31
                  csrrwi       s5, 0x340, 26
                  subw         a4, a6, s11
                  mulh         sp, s5, a3
                  c.addw       a4, a2
                  mulhsu       s5, zero, s7
                  mulhu        zero, a5, t2
                  srli         a4, a6, 22
                  c.add        a6, s1
1753:             mul          tp, s4, s5
                  remu         s7, t0, a2
                  csrrwi       t3, 0x340, 11
                  bltu         s0, s0, 1763f
                  fence.i
                  c.addi4spn   a2, sp, 496
                  csrrc        s10, 0x340, t3
                  divuw        t0, zero, a2
                  c.addi4spn   a4, sp, 896
                  mulw         a1, a3, s11
1763:             csrrci       ra, 0x340, 0
                  c.addw       a1, a4
                  c.beqz       a5, 1766f
1766:             remuw        tp, t5, a1
                  csrrc        s7, 0x340, a1
                  c.subw       s0, a4
                  divu         a3, s3, t4
                  c.addi16sp   sp, -16
                  c.or         a5, a3
                  sub          s6, zero, gp
                  fence.i
                  mulh         a0, s7, a2
                  addw         s9, a3, t5
                  slt          s4, t3, a4
                  csrrs        a7, 0x340, ra
                  sllw         s0, s5, gp
                  c.ebreak;c.nop;
                  divuw        t4, t2, a2
                  remuw        zero, ra, s5
                  sll          s2, a4, s11
                  subw         s5, t0, a2
                  c.slli       a4, 25
                  c.addi4spn   a1, sp, 80
                  c.srli       s0, 26
                  c.srai       a5, 17
                  c.sub        a1, a3
                  rem          gp, t6, ra
                  c.ebreak;c.nop;
                  bgeu         a1, s6, 1807f
                  mul          s10, a0, s8
                  addw         s6, t1, s0
                  div          t0, a1, s7
                  mul          a5, s9, a4
                  slliw        s10, t5, 14
                  c.addi16sp   sp, -16
                  c.slli       a5, 14
                  bgeu         s0, s3, 1814f
                  divw         t0, s11, a2
                  sllw         ra, a2, t5
                  bgeu         s1, a1, 1808f
                  c.addi16sp   sp, 112
                  slliw        t4, sp, 11
                  remuw        a6, tp, tp
                  fence.i
1807:             c.li         ra, 29
1808:             csrrwi       a3, 0x340, 17
                  mul          s10, s7, t0
                  srlw         gp, gp, s8
                  c.and        s0, a4
                  bltu         s4, s0, 1828f
                  mul          a6, t0, s11
1814:             fence
                  c.addi16sp   sp, -16
                  addw         sp, s4, s2
                  c.andi       a1, -1
                  sub          tp, s7, a2
                  bne          s7, s6, 1837f
                  srai         t4, s0, 12
                  c.ebreak;c.nop;
                  c.bnez       a0, 1823f
1823:             c.ebreak;c.nop;
                  srlw         a7, sp, a6
                  csrrc        a4, 0x340, t2
                  srli         s6, s5, 5
                  la           s2, region_1+1363 #start load_store_instr_stream_1
                  la           a4, region_1+424 #start load_store_instr_stream_2
                  la           s8, region_1+1531 #start load_store_instr_stream_0
                  la           s6, region_1+1956 #start load_store_instr_stream_3
                  sd           s0, -155(s8)
                  lb           a2, -14(s2)
                  sb           gp, -86(s8)
                  sb           s7, 27(s6)
                  lb           a1, -14(a4)
                  sb           t0, -36(a4)
                  sb           a2, -205(s8)
                  lh           a1, -52(s6)
                  lh           t0, -193(s8)
                  lwu          s10, 48(a4)
                  sw           s2, 1(s2)
                  sb           a3, -45(s6)
                  sh           tp, 7(s2)
                  sb           s11, 31(a4)
                  ld           s9, -12(s6)
                  lhu          a6, 115(s8)
                  lh           gp, -34(a4)
                  lb           a0, 0(s2)
                  lb           ra, 1(a4)
                  lbu          s0, 12(s2)
                  lb           t4, -46(s6)
                  lb           s4, 59(a4)
                  lbu          s5, -252(s8)
                  lbu          s3, 136(s8)
                  sb           a0, -22(a4) #end load_store_instr_stream_2
                  lb           tp, -11(s6) #end load_store_instr_stream_3
                  lbu          t5, 13(s2) #end load_store_instr_stream_1
                  lbu          gp, 183(s8)
                  lb           s4, -84(s8) #end load_store_instr_stream_0
                  csrrwi       a3, 0x340, 3
1828:             divw         s7, zero, a5
                  c.addi       t1, 16
                  srliw        t5, a1, 14
                  c.or         s0, a0
                  c.addi       s7, -1
                  c.li         sp, -1
                  slti         t1, a0, -1073
                  csrrci       s10, 0x340, 0
                  slt          t3, s0, s11
1837:             sltu         s9, sp, s3
                  subw         t5, s6, s4
                  c.slli       s6, 19
                  c.nop
                  c.addi       a6, -1
                  c.addw       a3, a1
                  sltu         t5, s2, t5
                  sltiu        ra, ra, -799
                  c.addiw      t3, 13
                  csrrci       s9, 0x340, 6
                  slli         a3, a6, 57
                  fence
                  divuw        s3, a1, t5
                  csrrci       a2, 0x340, 0
                  auipc        t5, 278766
                  sraw         s6, s1, t5
                  or           a6, a3, s1
                  srliw        s3, a5, 14
                  sra          a0, a7, s7
                  beq          t1, s4, 1861f
                  lui          s0, 72008
                  xor          t4, s7, t4
                  c.addiw      a7, 25
                  bltu         s10, a3, 1880f
1861:             c.addw       a1, a2
                  add          t5, s10, t4
                  srliw        t4, t4, 0
                  c.andi       a0, 10
                  c.subw       a1, a3
                  bne          zero, ra, 1876f
                  c.and        a0, a0
                  csrrc        s5, 0x340, tp
                  addiw        a4, s3, 1927
                  srai         a3, t4, 20
                  c.srli       a0, 3
                  slti         gp, t1, -1528
                  c.lui        s0, 6
                  sraw         s0, t5, s11
                  c.bnez       a4, 1889f
1876:             nop
                  srlw         s9, a7, s5
                  c.addi16sp   sp, -16
                  csrrsi       s0, 0x340, 6
1880:             srl          s10, t4, s2
                  sra          t4, a5, s5
                  c.ebreak;c.nop;
                  srai         a2, t0, 1
                  mul          t5, t6, s6
                  slti         a4, a6, -1695
                  csrrwi       t4, 0x340, 30
                  beq          s11, s8, 1892f
                  mulw         s4, a3, s7
1889:             mulhu        tp, s7, t2
                  addiw        a2, s6, -423
                  c.addiw      gp, -1
1892:             sltiu        s0, sp, -702
                  c.xor        s0, a2
                  andi         s3, s2, -1542
                  auipc        s8, 616991
                  srli         s10, s9, 17
                  slli         t1, sp, 16
                  c.beqz       a4, 1915f
                  sraw         s2, s10, a0
                  and          a6, t4, s8
                  c.ebreak;c.nop;
                  .4byte 0x00100073 # ebreak
                  sub          a3, tp, a6
                  c.xor        a2, s1
                  slliw        t3, t5, 30
                  addiw        t1, s11, 690
                  c.addiw      s10, -1
                  subw         ra, t5, s5
                  c.nop
                  c.beqz       a0, 1930f
                  srlw         t0, a2, t2
                  and          s4, s4, zero
                  xori         a2, a5, 1608
                  xori         tp, gp, -1946
1915:             mulhu        s9, a2, s0
                  add          t5, t5, a6
                  andi         t3, ra, -1615
                  c.mv         a5, t4
                  csrrsi       a0, 0x340, 20
                  c.or         a4, a1
                  mulhsu       s6, s4, sp
                  mulhsu       s9, a1, a5
                  c.lui        s5, 9
                  srli         t0, a3, 58
                  mulhu        s5, s4, s6
                  or           a6, s9, tp
                  divuw        zero, tp, a3
                  c.lui        a5, 9
                  c.addi       a2, -1
1930:             mulh         a1, s8, s1
                  sub          ra, a0, a1
                  srlw         ra, a3, s11
                  remu         sp, t1, s8
                  addi         sp, s4, 1956
                  c.bnez       a1, 1954f
                  addw         s9, zero, s7
                  addi         t4, a0, 663
                  srliw        t5, s7, 22
                  slli         t0, s7, 17
                  rem          s3, a7, a3
                  sub          s3, a3, s11
                  remw         t0, s7, a2
                  xori         a2, a0, -1037
                  c.sub        a1, a3
                  addi         a5, t4, 644
                  csrrwi       s6, 0x340, 24
                  mulhu        a5, a3, t4
                  divu         t4, a2, t5
                  sll          a2, a6, t3
                  sub          a1, s9, a7
                  c.srai       a2, 3
                  bge          a5, s7, 1962f
                  c.bnez       a2, 1971f
1954:             mul          a3, a3, s6
                  srai         t0, ra, 17
                  addi         s10, sp, -1611
                  remu         s2, gp, a0
                  c.srli       a4, 23
                  bne          sp, s8, 1964f
                  c.add        t0, s7
                  c.ebreak;c.nop;
1962:             mul          gp, s7, t0
                  c.bnez       s0, 1983f
1964:             csrrci       sp, 0x340, 0
                  mulhu        a4, ra, t1
                  c.addiw      s3, 27
                  c.lui        s7, 14
                  c.addi       sp, -1
                  srliw        a3, s10, 3
                  sraw         a7, a0, t2
1971:             sraiw        t1, s9, 3
                  srli         t4, tp, 48
                  csrrsi       t0, 0x340, 21
                  addi         t2, a7, 1433
                  bne          s11, gp, 1984f
                  csrrci       a1, 0x340, 0
                  c.addi       gp, -1
                  mulw         s0, t2, s8
                  xori         a7, s2, -102
                  c.andi       a5, -1
                  srai         ra, t0, 55
                  c.ebreak;c.nop;
1983:             slt          s6, s1, s0
1984:             andi         s0, t2, 417
                  sllw         a4, zero, zero
                  c.lui        s8, 6
                  beq          t4, a7, 1996f
                  c.addiw      sp, -1
                  ori          t4, s10, -1760
                  c.addi16sp   sp, 16
                  bge          a4, a2, 2007f
                  csrrw        a0, 0x340, a6
                  beq          tp, a0, 2011f
                  bge          s0, zero, 2012f
                  nop
1996:             beq          t1, s1, 2001f
                  c.add        gp, a3
                  c.srli       s0, 5
                  srli         zero, a4, 13
                  slliw        a7, zero, 28
2001:             csrrsi       a4, 0x340, 0
                  csrrc        s8, 0x340, s3
                  rem          s8, a0, s7
                  mul          a4, t3, a2
                  andi         s2, t1, -1686
                  sltiu        s4, a0, -196
2007:             andi         s6, sp, 1789
                  sraw         a5, ra, a2
                  addw         s7, t3, t3
                  sraiw        a0, tp, 22
2011:             c.slli       sp, 30
2012:             c.addi4spn   a0, sp, 1008
                  or           a3, s7, s4
                  ori          t0, ra, -1350
                  and          sp, a2, s0
                  mulhu        a4, a4, zero
                  slliw        s6, a4, 9
                  c.nop
                  xori         s7, a4, -1640
                  c.srli       a0, 31
                  ori          t5, t1, 1576
                  c.addw       a2, a2
                  sub          s2, t0, tp
                  add          t3, a4, tp
                  c.addi16sp   sp, -16
                  addiw        a5, sp, -1559
                  srlw         a2, s3, s2
                  mulhu        s6, t3, t6
                  addw         a6, a1, t3
                  remu         s7, a7, s3
                  sraiw        s6, s11, 16
                  or           s2, a2, t6
                  sraiw        s0, t5, 24
                  sllw         s10, s3, t0
                  bgeu         sp, t0, 2049f
                  slliw        t2, t4, 14
                  c.sub        s0, a4
                  andi         a1, sp, 1054
                  bge          s11, a6, 2049f
                  remw         ra, s5, gp
                  c.sub        a2, a0
                  srliw        s3, a2, 11
                  sra          a2, s4, a7
                  slt          gp, a0, a4
                  mulhsu       a0, t1, s5
                  c.add        t4, a1
                  sltiu        a0, ra, 1213
                  c.addi       t1, -1
                  la           a2, region_1+1035 #start load_store_instr_stream_1
                  la           s9, region_1+1858 #start load_store_instr_stream_3
                  sb           t0, -25(s9)
                  la           gp, region_1+322 #start load_store_instr_stream_0
                  lhu          a6, -40(s9)
                  lb           a5, -32(a2)
                  sb           t2, 32(s9)
                  sh           s2, 8(gp)
                  sb           a0, 19(s9)
                  lbu          s10, -11(gp)
                  la           t4, region_1+850 #start load_store_instr_stream_2
                  lbu          a4, -2(a2)
                  sb           sp, -37(t4)
                  lb           t5, -5(s9)
                  lb           t1, -56(a2)
                  sh           s5, 14(gp)
                  lb           s10, -9(gp)
                  lb           a5, -64(a2)
                  lb           t1, 3(t4)
                  lbu          s8, -3(t4)
                  ld           tp, -35(a2)
                  lbu          a3, -16(a2)
                  lb           zero, -12(a2) #end load_store_instr_stream_1
                  lbu          t5, -53(t4)
                  lhu          zero, -30(t4)
                  lh           a4, 10(gp)
                  lb           s5, -5(s9)
                  sb           s7, 23(s9) #end load_store_instr_stream_3
                  lb           s4, 14(gp)
                  lbu          t1, -7(gp)
                  sh           t1, 12(gp)
                  lbu          s7, -53(t4) #end load_store_instr_stream_2
                  sb           s11, 1(gp)
                  sh           gp, -4(gp) #end load_store_instr_stream_0
2049:             mulhsu       s7, s10, zero
                  divw         s7, s7, t2
                  xor          s10, s5, t5
                  auipc        a4, 369504
                  xori         s2, t3, -1710
                  addw         a0, s2, s6
                  bgeu         a7, s3, 2070f
                  slti         s3, a4, -485
                  srli         zero, a0, 58
                  mulw         a7, ra, s7
                  srliw        s0, s5, 29
                  blt          sp, s4, 2076f
                  c.subw       a3, s1
                  div          gp, a7, a7
                  slli         a2, a1, 7
                  add          a5, s7, t6
                  subw         a5, s8, a7
                  sllw         t3, t5, a3
                  c.andi       a3, -1
                  srli         s8, s3, 33
                  c.xor        a3, a2
2070:             blt          sp, a1, 2071f
2071:             sraiw        ra, s5, 0
                  c.andi       s0, -1
                  and          t1, t3, gp
                  and          gp, t6, t1
                  csrrwi       tp, 0x340, 4
2076:             c.bnez       a3, 2096f
                  c.addi4spn   a1, sp, 928
                  slt          a3, a0, a3
                  sub          a7, a3, a2
                  div          a6, s4, a4
                  c.addw       a0, a4
                  c.srai       a3, 4
                  subw         s7, a4, s11
                  divuw        s3, zero, s5
                  csrrw        s0, 0x340, s6
                  blt          s10, s4, 2099f
                  xor          a7, gp, zero
                  divw         t5, tp, s7
                  divuw        gp, a2, a4
                  csrrw        zero, 0x340, a6
                  csrrs        s4, 0x340, s5
                  csrrc        sp, 0x340, s5
                  c.addi       s10, 2
                  mulhu        a4, a2, s0
                  c.addiw      gp, 8
2096:             remw         sp, a6, a1
                  and          s0, a0, s9
                  c.addi       sp, 6
2099:             slliw        tp, s5, 7
                  csrrs        s5, 0x340, sp
                  c.addi4spn   a3, sp, 928
                  slliw        t2, t3, 27
                  add          ra, s5, a4
                  csrrci       s5, 0x340, 30
                  c.addw       a3, a0
                  sltu         a6, s9, a2
                  andi         a5, s5, 689
                  mulhsu       a4, a4, ra
                  srl          a0, t3, a5
                  divw         s2, s0, s5
                  xori         s9, s7, 1196
                  mulhu        t1, a7, s7
                  c.or         a3, s1
                  bne          a6, ra, 2124f
                  sraiw        tp, a3, 21
                  rem          t1, t4, s8
                  c.mv         t4, s2
                  csrrc        a2, 0x340, s10
                  sltu         tp, s3, a3
                  beq          t3, a6, 2140f
                  nop
                  remu         tp, s0, s9
                  xor          s8, s7, gp
2124:             fence.i
                  mul          t3, ra, s4
                  sltu         t3, s7, a6
                  c.li         t4, -1
                  c.addi4spn   a4, sp, 64
                  c.andi       a0, -1
                  add          t2, s2, ra
                  divw         a7, ra, a1
                  sraiw        t1, a1, 1
                  addiw        t1, s2, 2013
                  sra          a3, a5, s1
                  addi         s7, s11, -1044
                  divuw        a3, sp, t5
                  add          tp, t3, t1
                  divu         s5, s1, t1
                  csrrwi       ra, 0x340, 11
2140:             c.add        s2, s10
                  c.addi4spn   a3, sp, 896
                  sltiu        a0, a7, -449
                  c.addw       a0, a2
                  c.add        sp, a6
                  bne          s5, s5, 2147f
                  c.ebreak;c.nop;
2147:             lui          s2, 864392
                  la x9, test_done
                  jalr x0, x9, 0
test_done:        
                  li gp, 1
                  ecall
sub_2:            bgeu         t4, a7, sub_2_stack_p
                  c.slli       s6, 7
                  div          a7, t2, t4
sub_2_stack_p:    addi         s11, s11, -32
                  sd           a4, 8(s11)
                  ori          sp, s7, -278
                  mulw         a2, s4, a6
                  la           s4, region_1+1545 #start riscv_hazard_instr_stream_6
                  lbu          zero, -188(s4)
                  addiw        a4, t4, 1380
                  sb           s0, -830(s4)
                  lbu          a4, -1090(s4)
                  sb           a4, -990(s4)
                  mulw         gp, s0, a4
                  lb           t4, -205(s4)
                  lbu          t4, 264(s4)
                  sb           s8, -86(s4)
                  lbu          s0, -86(s4)
                  sraiw        s8, gp, 13
                  divw         s0, zero, s8
                  lbu          s8, -1064(s4)
                  lb           a4, -282(s4)
                  sd           a4, 351(s4)
                  sb           gp, -637(s4)
                  .4byte 0x00100073 # ebreak
                  sh           s8, -1311(s4)
                  sltiu        zero, s0, 209
                  divw         s0, zero, s0
                  sll          zero, t4, gp
                  mulw         gp, gp, s0
                  sh           s8, 85(s4)
                  c.or         a4, a4
                  lb           t4, -762(s4)
                  c.ebreak;c.nop;
                  lw           s8, -1085(s4)
                  mulhsu       s8, t4, s8
                  sb           zero, -1037(s4)
                  lbu          t4, -951(s4)
                  sb           zero, 310(s4)
                  sb           gp, -332(s4)
                  sb           zero, -852(s4)
                  lb           s8, -1505(s4)
                  div          zero, s0, gp
                  mul          s8, gp, s8
                  csrrci       gp, 0x340, 0
                  srai         t4, s0, 25
                  andi         a4, a4, -418
                  lbu          gp, -35(s4)
                  sltu         s8, t4, a4
                  mulh         t4, t4, a4
                  lb           s0, -1090(s4) #end riscv_hazard_instr_stream_6
                  la           t2, region_0+1648 #start load_store_instr_stream_1
                  sb           a4, 27(t2)
                  la           tp, region_1+1333 #start load_store_instr_stream_0
                  lh           t4, 28(t2)
                  sb           s11, 32(t2)
                  sd           a7, -40(t2)
                  lb           a7, -246(tp)
                  sh           s11, 225(tp)
                  sb           a5, -36(t2)
                  sb           s2, -108(tp)
                  sw           s0, 55(tp)
                  sh           s6, 40(t2)
                  lb           a4, 31(t2)
                  lhu          s2, 22(t2)
                  lbu          a2, 192(tp)
                  lbu          s7, -25(t2) #end load_store_instr_stream_1
                  lbu          a2, -228(tp)
                  lb           s8, 214(tp) #end load_store_instr_stream_0
                  la           sp, region_0+851 #start riscv_load_store_rand_instr_stream_7
                  divuw        zero, t4, s5
                  sb           s3, 1034(sp)
                  lhu          a6, -177(sp)
                  sb           sp, 941(sp)
                  csrrwi       a1, 0x340, 4
                  divu         s2, a7, a5
                  sub          s8, t3, s10
                  sb           s9, -47(sp)
                  divu         ra, t1, s6
                  sb           s9, -513(sp)
                  mul          ra, a3, s10
                  c.xor        a2, s1
                  lh           s10, 843(sp)
                  sltiu        a0, s0, 10
                  addiw        t3, a6, 225
                  lh           s10, -157(sp)
                  csrrsi       ra, 0x340, 3
                  lhu          t2, 403(sp)
                  mulw         a2, tp, tp
                  lw           a4, 865(sp)
                  sraiw        s4, a5, 26
                  c.srai       a2, 13
                  lhu          t3, 713(sp)
                  lb           s2, -393(sp)
                  lb           s9, 934(sp)
                  divw         s7, s0, t3
                  c.nop
                  sb           t0, 918(sp)
                  csrrw        s5, 0x340, sp
                  sh           a5, -737(sp)
                  sb           s2, 380(sp)
                  sb           s2, 44(sp)
                  sw           s1, 25(sp)
                  mulhsu       ra, tp, t5
                  lb           s9, -154(sp) #end riscv_load_store_rand_instr_stream_7
sub_2_16:         jal          a4, 6f
0:                jal          t2, 3f
1:                c.j          5f
2:                c.j          4f
3:                c.j          12f
4:                jal          a3, 0b
5:                jal          a0, 10f
6:                jal          t1, 11f
7:                c.j          2b
8:                c.j          7b
9:                jal          ra, 1b
10:               jal          t5, 13f
11:               c.j          8b
12:               jal          ra, 9b
13:               sraw         t5, a7, s11
                  la           a0, region_1+186 #start riscv_load_store_rand_instr_stream_6
                  lbu          s4, -77(a0)
                  lb           s4, -71(a0)
                  c.sub        a1, a2
                  c.addi4spn   a4, sp, 528
                  lbu          t4, 72(a0)
                  rem          s8, zero, s2
                  c.andi       a3, 26
                  mulhu        a4, t5, s2
                  lb           tp, 245(a0)
                  lb           sp, 34(a0)
                  c.addiw      t4, 16
                  sraw         s4, zero, t3
                  remu         ra, s11, a0
                  sb           a5, -21(a0)
                  subw         s6, t5, s3
                  c.andi       a4, 12
                  sb           s0, -87(a0)
                  lbu          a3, 191(a0)
                  lbu          a3, -49(a0)
                  addw         a5, sp, a5
                  sb           a5, -177(a0)
                  c.ebreak;c.nop;
                  ld           a1, -114(a0)
                  remw         a3, t6, s1
                  sb           t6, -75(a0)
                  csrrci       t5, 0x340, 0
                  srlw         sp, a3, ra
                  sb           sp, -24(a0)
                  c.addi4spn   a4, sp, 880
                  csrrc        s3, 0x340, s0
                  c.srai       a1, 27
                  sh           a0, 182(a0)
                  lb           a2, 96(a0)
                  lw           t3, -62(a0)
                  lh           s3, -170(a0)
                  lbu          s6, 137(a0)
                  lb           tp, 203(a0)
                  lwu          tp, -114(a0)
                  csrrwi       s3, 0x340, 23
                  lbu          t0, -39(a0)
                  lbu          t5, 80(a0)
                  sb           ra, 187(a0)
                  lbu          t2, 207(a0)
                  sraiw        sp, t4, 26
                  lb           gp, 95(a0)
                  lui          a6, 854084
                  sllw         s8, s6, a1
                  sb           s11, 169(a0)
                  lb           s2, -87(a0)
                  sb           a4, -147(a0)
                  ld           t1, 14(a0)
                  c.srai       a3, 24
                  subw         zero, t4, s1
                  sw           t5, 78(a0) #end riscv_load_store_rand_instr_stream_6
                  addi         t4, zero, -5 #init loop 1 counter
                  and          s8, s6, a2
                  addi         s6, zero, 3 #init loop 1 limit
sub_2_38_1_t:     lui          t2, 591050
                  addi         t4, t4, 10 #update loop 1 counter
                  addi         s0, zero, 7 #init loop 0 counter
                  andi         s10, s4, -628
                  addi         s2, zero, 19 #init loop 0 limit
sub_2_38_0_t:     c.addiw      s5, 24
                  addi         s0, s0, 6 #update loop 0 counter
                  c.ebreak;c.nop;
                  beq          s0, s2, sub_2_38_0_t #branch for loop 0
                  blt          t4, s6, sub_2_38_1_t #branch for loop 1
                  c.slli       a4, 21
                  la           t4, region_1+415 #start riscv_load_store_hazard_instr_stream_3
                  sb           a6, -76(t4)
                  sb           t2, -74(t4)
                  csrrs        s2, 0x340, t3
                  lbu          sp, -74(t4)
                  lbu          a1, -74(t4)
                  add          a5, t0, s10
                  lbu          a5, -74(t4)
                  lbu          s6, -74(t4)
                  lb           s5, -74(t4)
                  mulw         a3, ra, a2
                  lbu          s0, -74(t4)
                  sb           s6, -74(t4)
                  lbu          s9, -74(t4)
                  c.lui        ra, 3
                  sb           t0, -74(t4)
                  lbu          sp, -234(t4)
                  csrrsi       a1, 0x340, 29
                  sb           t1, -234(t4)
                  lb           a1, -234(t4) #end riscv_load_store_hazard_instr_stream_3
                  addi         a0, zero, 10 #init loop 0 counter
                  c.mv         s6, s0
                  addi         zero, zero, 0 #init loop 0 limit
                  csrrw        a2, 0x340, t5
                  srai         a2, t4, 52
                  addiw        s3, t2, 262
                  c.li         tp, 9
                  sub          a5, s7, s9
                  srlw         sp, s9, s8
sub_2_42_0_t:     c.subw       a4, s0
                  srlw         s10, s7, zero
                  fence.i
                  addi         a0, a0, -10 #update loop 0 counter
                  csrrci       t0, 0x340, 0
                  c.beqz       a0, sub_2_42_0_t #branch for loop 0
                  div          a4, s1, t5
                  addi         t3, zero, -2 #init loop 0 counter
                  srlw         t0, sp, t6
                  srli         s4, s0, 43
                  c.xor        a4, a4
                  addi         t2, zero, 20 #init loop 0 limit
                  sllw         sp, t1, a3
                  slt          a0, s7, s8
                  fence.i
sub_2_40_0_t:     div          a1, s3, s4
                  divw         t5, a1, s4
                  sllw         a7, a3, s0
                  slt          s8, s9, s0
                  slli         t1, sp, 63
                  addi         t3, t3, 2 #update loop 0 counter
                  c.lui        a7, 13
                  sltiu        a2, gp, -289
                  c.addi4spn   a1, sp, 848
                  remu         a1, t1, s5
                  sra          s9, t5, zero
                  slt          s0, a2, a2
                  mulhu        a6, gp, a7
                  srliw        zero, t5, 0
                  .4byte 0x00100073 # ebreak
                  sraw         t1, tp, t1
                  addw         a6, a4, a0
                  bltu         t3, t2, sub_2_40_0_t #branch for loop 0
                  and          zero, sp, s9
                  la           sp, region_0+1936 #start riscv_load_store_hazard_instr_stream_0
                  sb           t1, 2(sp)
                  lbu          s6, 2(sp)
                  lhu          ra, 2(sp)
                  lh           t4, 2(sp)
                  lhu          s8, 2(sp)
                  sh           t4, 2(sp)
                  or           s0, s2, ra
                  lbu          s10, 2(sp)
                  lb           a5, 2(sp)
                  lhu          s10, 2(sp)
                  ld           s6, -8(sp)
                  lh           t5, -6(sp)
                  sw           s10, -16(sp)
                  sb           t4, -16(sp)
                  mulh         a3, a2, s1
                  c.lwsp       s7, 4(sp)
                  c.lwsp       s3, 4(sp)
                  .4byte 0x00100073 # ebreak
                  c.swsp       zero, 4(sp)
                  rem          ra, s4, t0
                  c.or         a2, a4
                  c.lwsp       a6, 4(sp)
                  sw           t4, -8(sp)
                  c.ldsp       t2, 0(sp)
                  c.sdsp       s9, 0(sp) #end riscv_load_store_hazard_instr_stream_0
sub_2_9:          jal          a4, 15f
0:                jal          ra, 18f
1:                c.j          14f
2:                c.j          7f
3:                jal          s4, 16f
4:                jal          ra, 1b
5:                jal          ra, 11f
6:                c.j          8f
7:                c.j          6b
8:                jal          ra, 9f
9:                c.j          19f
10:               jal          ra, 4b
11:               c.j          17f
12:               c.j          5b
13:               c.j          2b
14:               c.j          0b
15:               jal          ra, 12b
16:               c.j          10b
17:               jal          s5, 3b
18:               jal          s9, 13b
19:               srlw         s0, a2, tp
                  la           t5, region_0+1734 #start riscv_hazard_instr_stream_3
                  c.mv         s4, s6
                  lb           a1, 7(t5)
                  fence
                  c.or         a5, s0
                  sh           s6, 8(t5)
                  csrrs        s4, 0x340, s4
                  mul          a0, a1, s6
                  lbu          a1, -8(t5)
                  lw           a0, 14(t5)
                  lbu          s0, 9(t5)
                  sltu         a1, s4, s4
                  lbu          s0, 4(t5)
                  lb           s4, 0(t5)
                  c.or         s0, a5
                  add          a0, a5, a5
                  sb           a5, 7(t5)
                  sb           a1, -3(t5)
                  sb           s4, 15(t5)
                  lbu          a0, 3(t5)
                  div          a5, s4, a0
                  c.andi       s0, 12
                  ld           a1, -6(t5)
                  lbu          s0, 3(t5)
                  nop
                  lw           s0, 14(t5)
                  mulhsu       s4, s4, s0
                  lh           s0, 8(t5)
                  lw           s0, -10(t5)
                  lbu          s4, -1(t5)
                  csrrc        s4, 0x340, a5
                  csrrw        s0, 0x340, s6
                  sb           s4, 12(t5)
                  sw           s4, 6(t5) #end riscv_hazard_instr_stream_3
                  la           sp, region_0+16 #start riscv_load_store_rand_instr_stream_3
                  add          s7, gp, t5
                  sb           s11, -9(sp)
                  or           tp, s6, s8
                  lb           gp, 10(sp)
                  div          t4, s1, s3
                  c.and        a2, a5
                  c.nop
                  fence.i
                  lb           s5, 11(sp)
                  lh           s5, -12(sp)
                  lhu          gp, -8(sp)
                  sllw         a1, zero, sp
                  c.ldsp       t1, 8(sp)
                  csrrw        a2, 0x340, gp
                  lh           a0, 6(sp)
                  c.or         a1, a4
                  lb           gp, 6(sp)
                  sraiw        a2, a5, 3
                  c.and        s0, a3
                  srai         s4, s2, 31
                  slt          s3, s3, ra
                  remw         a2, a2, zero
                  srl          t5, sp, t0
                  lhu          s5, 14(sp)
                  csrrsi       a6, 0x340, 31
                  nop
                  addw         s6, t6, a2
                  remw         a3, s8, a0
                  sll          t3, s9, a3
                  lb           s9, -4(sp)
                  c.sdsp       s10, 0(sp)
                  remw         a4, a7, s4
                  c.xor        a0, a0
                  sllw         a6, t4, s0
                  c.andi       a3, 29
                  c.subw       a5, a1
                  lbu          a2, -12(sp)
                  c.srli       a1, 2
                  lb           s6, -13(sp)
                  lb           a6, -5(sp) #end riscv_load_store_rand_instr_stream_3
                  la           sp, region_1+1817 #start riscv_load_store_rand_instr_stream_2
                  sb           t3, 20(sp)
                  srliw        s8, s10, 11
                  nop
                  sb           t0, -33(sp)
                  lh           t3, -57(sp)
                  andi         ra, s1, -248
                  divuw        s3, a6, t0
                  sb           t4, 0(sp)
                  sraw         a1, a5, t4
                  addiw        a4, gp, 892
                  srli         s7, s9, 55
                  mul          a0, s3, a5
                  csrrsi       gp, 0x340, 0
                  sra          a4, s0, s6
                  fence
                  sb           sp, 48(sp)
                  lbu          ra, -57(sp)
                  c.li         s2, 31
                  slliw        a2, t4, 18
                  ori          a4, sp, 412
                  slt          t5, ra, a7
                  sub          t0, s1, tp
                  c.li         a7, 3
                  lb           gp, 28(sp)
                  slliw        zero, ra, 16
                  sltiu        s6, t1, 1786
                  c.xor        a3, a5
                  sllw         s7, a3, s2
                  csrrci       a2, 0x340, 0
                  sb           gp, -56(sp)
                  .4byte 0x00100073 # ebreak
                  mulhsu       s4, t1, s4
                  lhu          s3, -33(sp)
                  srlw         a7, a3, a3
                  csrrci       s0, 0x340, 0
                  lh           s10, -3(sp) #end riscv_load_store_rand_instr_stream_2
                  la           t5, region_1+873 #start riscv_hazard_instr_stream_4
                  sw           s6, 7(t5)
                  mul          a1, s6, s8
                  lb           a1, -15(t5)
                  lh           gp, 9(t5)
                  lbu          gp, -8(t5)
                  divuw        gp, s10, gp
                  sh           s6, 1(t5)
                  sltu         s6, a0, a1
                  lb           s8, 12(t5)
                  srliw        gp, s6, 13
                  sw           a0, -5(t5)
                  sb           a1, -8(t5)
                  sb           a1, -16(t5)
                  mulh         gp, gp, s8
                  lbu          s8, -16(t5)
                  sh           s8, -7(t5)
                  divuw        gp, s6, a1
                  csrrsi       a0, 0x340, 20
                  lbu          s6, -2(t5)
                  sb           s6, -12(t5)
                  c.xor        a1, a0
                  sltu         a1, s10, gp
                  c.addi       a0, 7
                  lbu          a0, -14(t5)
                  sh           a1, 13(t5)
                  and          s6, s10, a0
                  lbu          gp, 0(t5)
                  remu         a1, a1, s8
                  c.addi       s6, 19
                  slli         a1, a0, 22
                  lb           gp, -11(t5)
                  lbu          s8, -15(t5)
                  sll          a0, s10, s8
                  sb           gp, -2(t5)
                  c.addiw      s10, 8
                  sh           gp, -3(t5)
                  lbu          s8, 0(t5)
                  sub          s10, s6, s8
                  srliw        s8, a1, 20
                  c.addw       a0, a1
                  mul          gp, s10, s8
                  divw         s10, s8, a1
                  xor          s10, s10, s10
                  sh           a0, 7(t5)
                  srai         gp, s10, 24
                  lhu          a1, 15(t5)
                  lb           s10, -15(t5)
                  lb           a0, -10(t5)
                  lhu          s10, 15(t5) #end riscv_hazard_instr_stream_4
sub_2_17:         jal          a4, 7f
0:                jal          t1, 25f
1:                jal          ra, 27f
2:                c.j          8f
3:                c.j          22f
4:                jal          ra, 20f
5:                jal          ra, 23f
6:                jal          t1, 18f
7:                jal          ra, 9f
8:                jal          ra, 14f
9:                jal          ra, 12f
10:               c.j          11f
11:               c.j          1b
12:               jal          a7, 5b
13:               c.j          3b
14:               c.j          13b
15:               jal          sp, 26f
16:               c.j          10b
17:               c.j          2b
18:               c.j          15b
19:               c.j          17b
20:               jal          ra, 21f
21:               jal          ra, 24f
22:               jal          ra, 6b
23:               c.j          0b
24:               jal          ra, 16b
25:               c.j          19b
26:               jal          t3, 4b
27:               divuw        s7, s1, t3
                  addi         a4, zero, 9 #init loop 1 counter
                  addi         a1, t3, -686
                  subw         a1, t2, s0
                  c.addiw      s2, 18
                  addi         t5, zero, 5 #init loop 1 limit
sub_2_41_1_t:     mul          t0, s10, s10
                  addi         a4, a4, -2 #update loop 1 counter
                  rem          s2, ra, s11
                  addi         sp, zero, 4 #init loop 0 counter
                  addw         a3, t0, sp
                  addi         t4, zero, 8 #init loop 0 limit
sub_2_41_0_t:     sltiu        s5, gp, -1875
                  csrrs        gp, 0x340, s3
                  addi         sp, sp, 6 #update loop 0 counter
                  mulw         s9, a3, a6
                  bltu         sp, t4, sub_2_41_0_t #branch for loop 0
                  xor          a6, ra, s5
                  div          s7, s6, s9
                  bgeu         a4, t5, sub_2_41_1_t #branch for loop 1
                  csrrwi       s2, 0x340, 1
                  la           t1, region_1+318 #start load_store_instr_stream_1
                  la           a1, region_0+1443 #start load_store_instr_stream_0
                  lhu          s4, 14(t1)
                  sb           a5, 14(a1)
                  lh           s0, 3(a1)
                  lbu          s2, 4(t1)
                  lbu          a2, -14(t1)
                  lb           t4, -9(a1)
                  lbu          s0, -7(t1)
                  lb           a4, 6(a1)
                  sh           ra, -11(a1)
                  sb           a7, -11(a1)
                  sb           t5, 6(t1)
                  lb           s4, -9(a1)
                  sb           ra, -1(t1)
                  lbu          s3, -6(t1) #end load_store_instr_stream_1
                  lb           a0, -8(a1) #end load_store_instr_stream_0
                  la           s6, region_0+1640 #start riscv_load_store_hazard_instr_stream_6
                  lb           a6, 168(s6)
                  auipc        a6, 929454
                  sb           t1, -66(s6)
                  sb           t4, -187(s6)
                  sb           zero, 66(s6)
                  lhu          ra, 164(s6)
                  lh           s8, 164(s6)
                  sb           s9, 164(s6)
                  lbu          a7, 123(s6)
                  sb           a0, -138(s6)
                  sh           t2, -138(s6)
                  lb           t5, 248(s6)
                  sb           s8, 229(s6)
                  sh           s6, 80(s6)
                  lb           t3, -105(s6)
                  lwu          t1, -96(s6)
                  lh           t5, -196(s6) #end riscv_load_store_hazard_instr_stream_6
sub_2_10:         jal          a4, 14f
0:                jal          a6, 16f
1:                jal          ra, 0b
2:                c.j          8f
3:                jal          ra, 5f
4:                c.j          21f
5:                jal          ra, 1b
6:                jal          t1, 27f
7:                jal          ra, 19f
8:                c.j          6b
9:                c.j          3b
10:               jal          ra, 18f
11:               jal          ra, 12f
12:               c.j          13f
13:               jal          s2, 28f
14:               jal          ra, 15f
15:               jal          a4, 10b
16:               jal          ra, 2b
17:               jal          s5, 22f
18:               c.j          9b
19:               jal          a5, 26f
20:               c.j          24f
21:               jal          ra, 25f
22:               c.j          23f
23:               jal          t1, 20b
24:               c.j          4b
25:               jal          ra, 11b
26:               c.j          17b
27:               c.j          7b
28:               remw         t5, a6, gp
                  la           s10, region_0+1221 #start load_store_instr_stream_1
                  lb           a4, -84(s10)
                  la           a5, region_0+126 #start load_store_instr_stream_0
                  sb           a5, 157(s10)
                  lbu          t1, 198(s10)
                  la           t4, region_0+1649 #start load_store_instr_stream_2
                  lbu          s6, -2(a5)
                  lb           a3, 234(t4)
                  lb           s5, -11(a5)
                  sb           a3, -150(s10)
                  sb           s6, -196(t4)
                  lbu          s6, 15(a5)
                  sw           ra, 35(t4)
                  lb           t3, -120(t4)
                  sh           s0, 151(s10)
                  lbu          s9, 86(t4)
                  lbu          tp, -7(a5)
                  lb           t1, -52(t4)
                  sb           s10, 23(s10)
                  lb           t2, -92(t4)
                  lh           sp, -251(t4)
                  sb           s2, 14(a5)
                  sw           t4, 75(s10)
                  sb           t6, -166(t4)
                  sw           t2, 171(t4) #end load_store_instr_stream_2
                  sw           gp, -49(s10) #end load_store_instr_stream_1
                  lb           t2, -11(a5) #end load_store_instr_stream_0
                  la           t2, region_1+1519 #start riscv_load_store_hazard_instr_stream_5
                  lb           t3, 62(t2)
                  c.or         a0, a4
                  lb           s0, 62(t2)
                  lb           t5, 62(t2)
                  lbu          a5, -49(t2)
                  lh           a4, -49(t2)
                  sb           t1, -8(t2)
                  lbu          a1, -8(t2)
                  lb           a4, -26(t2)
                  lb           s7, -26(t2)
                  sb           a0, -26(t2)
                  lbu          s3, -26(t2)
                  lbu          t4, -26(t2)
                  sb           t2, -26(t2)
                  lbu          t5, -26(t2)
                  sb           s2, -24(t2)
                  lb           a6, -24(t2)
                  lb           s7, -40(t2)
                  sb           a3, -40(t2)
                  lbu          sp, 31(t2)
                  lbu          t3, -31(t2) #end riscv_load_store_hazard_instr_stream_5
                  la           t0, region_0+588 #start load_store_instr_stream_0
                  la           s9, region_1+715 #start load_store_instr_stream_1
                  sb           t4, 375(s9)
                  lbu          s0, 19(t0)
                  lh           s8, 603(s9)
                  sb           a0, 5(t0)
                  lbu          tp, -240(s9)
                  lb           s7, -59(t0)
                  sh           a5, -48(t0)
                  lbu          s7, -386(s9)
                  lb           s8, 1001(s9)
                  lb           s0, -62(t0)
                  lbu          s5, -132(s9)
                  lb           s5, -352(s9)
                  lbu          a7, -583(s9)
                  lb           zero, 1(t0)
                  lb           t4, 431(s9) #end load_store_instr_stream_1
                  sb           s3, 11(t0) #end load_store_instr_stream_0
sub_2_15:         jal          a4, 20f
0:                jal          t1, 5f
1:                jal          t3, 12f
2:                jal          s0, 7f
3:                c.j          6f
4:                c.j          3b
5:                c.j          14f
6:                c.j          24f
7:                c.j          8f
8:                jal          sp, 13f
9:                jal          a5, 22f
10:               c.j          21f
11:               jal          ra, 18f
12:               jal          t1, 10b
13:               c.j          16f
14:               c.j          25f
15:               jal          ra, 9b
16:               c.j          19f
17:               c.j          26f
18:               jal          ra, 15b
19:               jal          ra, 23f
20:               c.j          1b
21:               c.j          11b
22:               jal          ra, 2b
23:               c.j          4b
24:               jal          a7, 0b
25:               c.j          17b
26:               c.xor        a2, a0
                  la           a3, region_1+70 #start load_store_instr_stream_1
                  la           a2, region_0+944 #start load_store_instr_stream_0
                  lb           s2, -5(a2)
                  lhu          s5, -30(a2)
                  lb           a0, 7(a3)
                  lb           s3, 37(a2)
                  sb           t1, 33(a3)
                  lh           t2, -30(a2)
                  sw           t0, 62(a3)
                  lbu          t5, 25(a3)
                  lb           ra, 31(a2)
                  lbu          a0, 10(a3)
                  lhu          s3, 92(a3) #end load_store_instr_stream_1
                  sh           sp, -34(a2) #end load_store_instr_stream_0
                  la           s9, region_1+1951 #start riscv_hazard_instr_stream_2
                  c.lui        a1, 3
                  c.mv         a7, a5
                  sraw         a1, a5, a1
                  csrrc        s3, 0x340, t0
                  mulhu        a1, a7, s5
                  csrrci       s3, 0x340, 29
                  slt          a1, a5, t0
                  lbu          a7, -129(s9)
                  sb           a1, -141(s9)
                  sw           a7, -15(s9)
                  sb           s3, -187(s9)
                  c.mv         a5, s5
                  csrrsi       s3, 0x340, 0
                  sb           t0, -44(s9)
                  sltu         a7, a1, a7
                  sh           a7, -55(s9)
                  lbu          a7, -37(s9)
                  lb           a5, -16(s9)
                  ori          a5, a5, -1
                  srlw         t0, s3, a1
                  lw           t0, -187(s9)
                  lbu          t0, -206(s9)
                  ori          a7, s5, -1902
                  lbu          t0, -32(s9)
                  auipc        s3, 523752
                  csrrw        a7, 0x340, a1
                  sra          s3, a5, a7
                  lbu          a1, -158(s9)
                  lhu          t0, -109(s9)
                  mulhu        t0, s3, s3
                  ld           a7, -31(s9)
                  mul          a1, a7, a1
                  sb           s5, 34(s9)
                  lbu          a5, 12(s9)
                  sb           a7, 14(s9)
                  c.addw       a1, a5
                  lw           s3, -95(s9)
                  lhu          s3, -11(s9)
                  lhu          s5, -93(s9)
                  lbu          s5, -241(s9)
                  c.andi       a5, -1
                  mulw         a7, s3, a7
                  divu         a1, a1, s3
                  sb           s3, -91(s9)
                  lui          a7, 713663
                  sb           a7, -168(s9)
                  lh           a7, -97(s9)
                  .4byte 0x00100073 # ebreak
                  lbu          a5, -186(s9) #end riscv_hazard_instr_stream_2
                  la           a5, region_1+1442 #start load_store_instr_stream_0
                  la           s2, region_1+1826 #start load_store_instr_stream_1
                  la           s7, region_1+1670 #start load_store_instr_stream_3
                  la           ra, region_1+1662 #start load_store_instr_stream_2
                  lbu          t0, 32(s7)
                  lh           a3, -532(a5)
                  sb           gp, -189(s2)
                  lw           s5, -74(ra)
                  sb           t4, -250(a5)
                  lwu          tp, 154(s7)
                  lh           s4, 148(s7)
                  sb           a0, -1035(a5)
                  lw           t1, -102(ra)
                  sb           a7, -145(s2)
                  lb           s10, -135(s2)
                  lb           t1, -591(ra)
                  sb           a4, -13(s7)
                  sw           a2, 258(a5)
                  sb           s1, -177(ra)
                  lb           t3, -1419(ra)
                  sw           a1, -462(a5)
                  lw           s4, -238(a5)
                  sb           t0, -1198(ra)
                  lbu          sp, -335(ra) #end load_store_instr_stream_2
                  lwu          s8, 134(s2)
                  sb           a0, 557(a5)
                  sb           t2, 129(a5)
                  sb           a4, -716(a5)
                  lbu          gp, 218(s7) #end load_store_instr_stream_3
                  sw           a7, -94(s2) #end load_store_instr_stream_1
                  lbu          gp, -212(a5) #end load_store_instr_stream_0
                  la           a4, region_0+855 #start load_store_instr_stream_1
                  la           gp, region_1+62 #start load_store_instr_stream_0
                  sb           a2, -567(a4)
                  sb           a7, -202(a4)
                  lbu          s6, -36(gp)
                  lb           s8, -803(a4)
                  lbu          a5, -500(a4)
                  sb           s3, -30(gp)
                  sw           sp, -15(a4)
                  sh           s0, 4(gp)
                  lbu          s5, 244(a4) #end load_store_instr_stream_1
                  lbu          t1, 52(gp)
                  lhu          t2, -6(gp)
                  lb           s0, -35(gp) #end load_store_instr_stream_0
                  addi         a4, zero, -7 #init loop 1 counter
                  sll          a6, t4, s0
                  nop
                  addi         zero, zero, 0 #init loop 1 limit
sub_2_36_1_t:     slti         a7, a3, 737
                  srlw         s4, a3, s5
                  c.or         a2, a0
                  addi         a4, a4, 7 #update loop 1 counter
                  sll          t0, a3, a6
                  addi         s8, zero, -1 #init loop 0 counter
                  c.addi16sp   sp, 16
                  divw         s5, t0, s4
                  srli         t2, zero, 9
                  addi         a0, zero, 11 #init loop 0 limit
                  c.slli       s6, 24
sub_2_36_0_t:     addw         s2, gp, s4
                  srai         s2, a2, 28
                  subw         a1, t3, s2
                  addi         s8, s8, 4 #update loop 0 counter
                  c.nop
                  c.and        a5, s0
                  sll          s6, s8, a0
                  beq          s8, a0, sub_2_36_0_t #branch for loop 0
                  slliw        s7, t4, 21
                  c.beqz       a4, sub_2_36_1_t #branch for loop 1
                  divu         s7, sp, zero
                  la           t0, region_0+1161 #start load_store_instr_stream_1
                  lh           s4, -39(t0)
                  lh           s9, -49(t0)
                  la           s5, region_1+1842 #start load_store_instr_stream_0
                  sb           sp, -51(t0)
                  lb           s7, -792(s5)
                  sw           sp, 19(t0)
                  lbu          a7, -20(t0)
                  sb           gp, -1180(s5)
                  lb           s8, -657(s5)
                  lb           s8, -107(s5)
                  sd           ra, -1522(s5)
                  sb           s11, -56(t0)
                  lbu          t4, 12(t0)
                  sb           zero, 13(t0) #end load_store_instr_stream_1
                  sb           s7, -487(s5) #end load_store_instr_stream_0
sub_2_11:         jal          a4, 10f
0:                jal          t1, 23f
1:                c.j          17f
2:                jal          t1, 8f
3:                c.j          19f
4:                jal          ra, 12f
5:                jal          t1, 21f
6:                jal          a0, 20f
7:                jal          t1, 5b
8:                jal          ra, 3b
9:                jal          ra, 25f
10:               jal          ra, 22f
11:               jal          ra, 15f
12:               jal          ra, 18f
13:               jal          t1, 16f
14:               c.j          26f
15:               jal          gp, 6b
16:               c.j          7b
17:               jal          t1, 2b
18:               jal          ra, 0b
19:               jal          ra, 4b
20:               c.j          13b
21:               c.j          24f
22:               c.j          11b
23:               jal          ra, 9b
24:               c.j          1b
25:               c.j          14b
26:               mul          s6, sp, s2
                  la           t0, region_0+1447 #start load_store_instr_stream_1
                  la           ra, region_0+329 #start load_store_instr_stream_3
                  la           a7, region_0+757 #start load_store_instr_stream_2
                  sh           a3, 1361(ra)
                  la           a5, region_0+1211 #start load_store_instr_stream_0
                  sh           a3, 903(a7)
                  lb           s7, 10(t0)
                  lbu          s2, 1042(a7)
                  sb           zero, 377(ra)
                  sb           a3, -12(a5)
                  lb           t2, 49(t0)
                  sb           t5, -59(t0)
                  lbu          t2, -2(a5)
                  lhu          a3, -369(a7)
                  lb           s0, -58(t0)
                  lbu          s5, 706(ra)
                  lbu          t1, 2(a5)
                  sd           s7, 13(a5)
                  lb           a2, -614(a7)
                  sb           s7, 732(a7)
                  lh           t2, 29(t0)
                  lb           s0, 510(ra)
                  sb           s3, 16(a5)
                  lh           a6, 689(a7)
                  sb           a7, -23(t0) #end load_store_instr_stream_1
                  sh           tp, -63(ra) #end load_store_instr_stream_3
                  lb           a6, -755(a7) #end load_store_instr_stream_2
                  lbu          sp, 2(a5) #end load_store_instr_stream_0
                  la           t1, region_0+1703 #start riscv_load_store_rand_instr_stream_0
                  divuw        t0, a6, s0
                  nop
                  c.ebreak;c.nop;
                  sb           sp, -577(t1)
                  slli         s9, s2, 15
                  sh           a5, 51(t1)
                  lh           s10, -527(t1)
                  mulw         t3, t4, s5
                  sll          s5, s9, gp
                  c.addw       a3, a4
                  .4byte 0x00100073 # ebreak
                  lbu          zero, -360(t1)
                  lh           s8, -1381(t1)
                  c.mv         s4, s5
                  sraiw        ra, a3, 24
                  c.nop
                  sb           a5, 20(t1)
                  lb           a1, -809(t1)
                  srli         tp, sp, 58
                  sra          a0, a4, s7
                  lw           a0, -11(t1)
                  srliw        t4, s6, 2
                  lb           a0, -419(t1)
                  sb           a0, 116(t1)
                  xori         tp, a6, -772
                  sh           t4, -1575(t1)
                  ori          gp, zero, -138
                  add          a3, s2, a2
                  lb           t2, -1552(t1)
                  lbu          ra, -298(t1)
                  srliw        tp, s1, 19
                  mulhsu       a5, s7, s5
                  mulw         s5, s7, t6
                  sh           t4, -1101(t1)
                  lbu          a0, -595(t1)
                  remw         s7, a6, t0
                  sb           s3, 164(t1)
                  lb           t2, -1014(t1) #end riscv_load_store_rand_instr_stream_0
sub_2_13:         jal          a4, 0f
0:                c.j          9f
1:                c.j          6f
2:                jal          t1, 1b
3:                c.j          10f
4:                jal          t1, 7f
5:                c.j          4b
6:                jal          t1, 5b
7:                c.j          3b
8:                c.j          2b
9:                c.j          11f
10:               jal          t1, 12f
11:               c.j          8b
12:               jal          ra, 13f
13:               jal          ra, 14f
14:               csrrw        t2, 0x340, s0
                  la           s2, region_0+317 #start load_store_instr_stream_2
                  la           t5, region_0+206 #start load_store_instr_stream_1
                  lbu          s6, -1(s2)
                  sh           a3, -3(s2)
                  la           s10, region_0+728 #start load_store_instr_stream_0
                  lbu          a0, 7(s2)
                  lbu          s7, 1582(t5)
                  sh           s11, 2(s10)
                  sb           a5, -5(s2)
                  lb           a6, -62(t5)
                  la           sp, region_0+36 #start load_store_instr_stream_3
                  sb           gp, -11(s10)
                  sw           s7, 1782(t5)
                  lbu          gp, 14(s2)
                  lh           s6, -14(s10)
                  sb           s10, -19(sp)
                  sb           a7, 26(sp)
                  lbu          a3, 345(t5)
                  sb           s7, -10(s10)
                  lbu          s8, -17(sp)
                  lbu          a1, 127(sp)
                  sb           s10, 1424(t5)
                  sh           a5, 536(t5)
                  lbu          ra, 3(s10)
                  lb           s8, 1773(t5)
                  lh           a7, -10(s10)
                  lb           a3, -14(s2) #end load_store_instr_stream_2
                  lb           a7, 1025(t5)
                  lbu          t2, 10(sp)
                  lbu          a3, -15(sp) #end load_store_instr_stream_3
                  lbu          t0, -15(s10)
                  sb           t1, 33(t5) #end load_store_instr_stream_1
                  sh           s1, 0(s10) #end load_store_instr_stream_0
                  la           a4, region_0+1990 #start load_store_instr_stream_1
                  lh           t4, -1664(a4)
                  la           ra, region_1+1416 #start load_store_instr_stream_0
                  lb           t2, -551(ra)
                  lbu          s4, -1983(a4)
                  lb           s5, -532(a4)
                  lb           zero, -759(ra)
                  sb           gp, -1850(a4)
                  ld           t2, -630(a4)
                  lbu          zero, -697(ra)
                  lw           a7, -1270(a4)
                  lb           zero, -1831(a4)
                  lh           tp, -8(ra)
                  ld           t4, -414(a4)
                  sw           a0, -1380(ra)
                  sb           a5, -623(a4) #end load_store_instr_stream_1
                  lbu          s10, -261(ra)
                  sb           a6, -28(ra) #end load_store_instr_stream_0
sub_2_14:         jal          a4, 2f
0:                jal          s2, 13f
1:                c.j          3f
2:                c.j          10f
3:                c.j          4f
4:                jal          s8, 5f
5:                jal          a0, 6f
6:                c.j          7f
7:                c.j          12f
8:                jal          t0, 0b
9:                c.j          8b
10:               c.j          1b
11:               c.j          9b
12:               c.j          11b
13:               andi         gp, a5, -525
                  la           a7, region_0+1262 #start load_store_instr_stream_1
                  la           s0, region_1+1632 #start load_store_instr_stream_0
                  lhu          s6, -908(a7)
                  c.lw         a4, 4(s0)
                  sw           t3, 16(s0)
                  sh           sp, 428(a7)
                  lh           s7, 14(s0)
                  lw           tp, 78(a7)
                  lb           t2, -13(s0)
                  lb           a4, -628(a7)
                  lw           t0, -902(a7)
                  sw           a5, -4(s0)
                  lhu          a4, 10(s0)
                  lbu          t5, 137(a7) #end load_store_instr_stream_1
                  lhu          s6, 10(s0)
                  lb           t2, 9(s0) #end load_store_instr_stream_0
                  la           tp, region_1+844 #start load_store_instr_stream_2
                  la           s2, region_1+4 #start load_store_instr_stream_0
                  lbu          s6, 16(s2)
                  la           t5, region_1+374 #start load_store_instr_stream_1
                  lb           t4, 498(t5)
                  lhu          a1, 16(s2)
                  sb           a3, -67(t5)
                  lbu          a7, 455(t5)
                  lbu          s8, 10(s2)
                  lb           s4, 925(t5)
                  sb           s5, 1505(t5)
                  sb           t3, 3(s2)
                  lbu          ra, 1475(t5)
                  lh           t2, 54(tp)
                  lw           s4, -56(tp)
                  sw           a0, 0(s2)
                  lb           t0, 800(t5)
                  sb           s5, -25(tp)
                  sh           t2, 946(t5)
                  sb           gp, -30(tp)
                  lbu          zero, -5(t5)
                  lb           a0, 1424(t5) #end load_store_instr_stream_1
                  lbu          s4, 5(tp) #end load_store_instr_stream_2
                  lb           s10, 6(s2) #end load_store_instr_stream_0
                  la           a7, region_1+377 #start load_store_instr_stream_2
                  lh           t0, 9(a7)
                  la           s7, region_1+1063 #start load_store_instr_stream_1
                  sb           a4, 1(a7)
                  la           s8, region_1+436 #start load_store_instr_stream_4
                  la           ra, region_1+1298 #start load_store_instr_stream_0
                  sb           t6, -49(s8)
                  lb           s5, -287(ra)
                  lbu          a6, -14(a7)
                  la           a0, region_1+1371 #start load_store_instr_stream_3
                  sb           s7, 8(s7)
                  ld           s9, -35(a0)
                  lbu          sp, -6(a7)
                  sb           s5, -1117(ra)
                  sb           s2, -13(s8)
                  sb           zero, -5(s8)
                  sh           s2, -39(a0)
                  sb           s3, -58(a7)
                  sd           a4, -15(s7)
                  sb           t5, -10(a0)
                  lh           a1, -1182(ra)
                  lb           t1, -40(s8)
                  sh           t1, -1006(ra)
                  lbu          a6, 37(s8)
                  lbu          a1, 3(s7)
                  lhu          s6, 39(a7)
                  lb           t0, 12(s7)
                  lh           s0, 62(s8)
                  lb           t4, 57(s8)
                  sb           a6, -269(ra)
                  sb           s1, 0(s7)
                  lh           t5, 26(s8)
                  lb           t1, -60(a0)
                  lb           s10, -1173(ra)
                  sb           tp, 30(a0)
                  lhu          a4, -1(s7)
                  lbu          a2, 64(a7)
                  sb           s5, -55(a0)
                  lb           a4, 4(s7)
                  lhu          s10, 55(a0)
                  sb           gp, 20(s8)
                  lb           s4, 60(a0)
                  lbu          a1, 27(a7) #end load_store_instr_stream_2
                  lbu          tp, -860(ra)
                  sb           t6, -1(a0) #end load_store_instr_stream_3
                  sd           zero, -60(s8) #end load_store_instr_stream_4
                  lbu          t1, 9(s7) #end load_store_instr_stream_1
                  lh           tp, 98(ra) #end load_store_instr_stream_0
                  la           sp, region_1+1001 #start riscv_load_store_rand_instr_stream_5
                  lbu          a3, -24(sp)
                  sb           tp, -148(sp)
                  lb           t4, -91(sp)
                  csrrci       s8, 0x340, 0
                  lb           s8, 88(sp)
                  ori          a1, s1, 881
                  sb           s10, -166(sp)
                  andi         a7, a2, -936
                  sb           s5, 53(sp)
                  lw           a4, 163(sp)
                  lbu          a4, -97(sp)
                  sw           t4, 219(sp)
                  lbu          s3, -142(sp)
                  srai         s6, s4, 20
                  lbu          t1, -228(sp)
                  lb           a7, -82(sp)
                  lbu          s5, -12(sp)
                  sb           t1, 190(sp)
                  remuw        t4, a3, a1
                  lb           s6, -4(sp)
                  lbu          s10, 60(sp)
                  subw         t0, t0, a6
                  lb           a1, 109(sp)
                  sb           t2, 114(sp)
                  lb           s7, 42(sp)
                  lb           zero, 160(sp)
                  remw         s2, t4, a0
                  lhu          s9, -229(sp)
                  c.and        a0, a0
                  remw         a3, a2, t3
                  c.srai       a5, 16
                  addi         s3, t1, -2013
                  sb           s10, 70(sp) #end riscv_load_store_rand_instr_stream_5
                  la           s3, region_1+827 #start riscv_load_store_rand_instr_stream_8
                  c.andi       a4, -1
                  ld           zero, 13(s3)
                  csrrwi       s4, 0x340, 22
                  sh           s7, 15(s3)
                  lwu          t5, -11(s3)
                  divuw        s10, s2, a7
                  rem          t5, s8, t5
                  remw         zero, t1, s8
                  srl          t4, t5, a7
                  srl          s9, a0, s0
                  sb           t3, -4(s3)
                  c.srli       a3, 23
                  addw         gp, a6, a6
                  lui          gp, 721528
                  div          s2, t1, s2
                  mulh         s9, sp, a6
                  lb           t5, -15(s3)
                  c.mv         a3, sp
                  xor          a3, a3, a3
                  srli         ra, t5, 15
                  mulhsu       t5, a7, s10
                  c.addw       s0, a0
                  c.add        a1, t4
                  srli         a3, s3, 0
                  sb           s9, 10(s3)
                  lbu          sp, -5(s3)
                  lbu          gp, -2(s3)
                  remuw        t1, a1, zero
                  andi         t2, a6, 1904
                  c.srai       a3, 13
                  remu         t0, a4, s9
                  c.addi       s2, 20
                  lh           zero, -15(s3)
                  sh           a7, 15(s3)
                  c.addw       s0, a5
                  lb           s9, 11(s3)
                  lbu          sp, 14(s3)
                  nop
                  sltiu        s10, t0, -1979
                  sb           s4, -1(s3)
                  .4byte 0x00100073 # ebreak
                  lbu          s7, 4(s3) #end riscv_load_store_rand_instr_stream_8
                  la           sp, region_0+1793 #start riscv_load_store_hazard_instr_stream_7
                  lhu          a4, -1389(sp)
                  sh           ra, -241(sp)
                  remw         a0, t0, s6
                  c.add        s5, t2
                  lw           ra, -241(sp)
                  lb           a3, 56(sp)
                  lb           a4, 56(sp)
                  sw           s2, -757(sp)
                  csrrsi       s5, 0x340, 0
                  lbu          s8, -520(sp)
                  lb           a1, -120(sp)
                  csrrwi       a0, 0x340, 19
                  lb           s10, -730(sp)
                  sll          t0, s0, s7
                  c.srli       a1, 16
                  lb           t2, -928(sp)
                  fence.i
                  lb           a6, -684(sp) #end riscv_load_store_hazard_instr_stream_7
                  la           sp, region_1+470 #start riscv_hazard_instr_stream_5
                  slt          ra, a0, ra
                  lb           t5, 355(sp)
                  sb           ra, 1512(sp)
                  sltiu        t5, a0, 992
                  and          ra, a0, t5
                  lbu          s8, 1344(sp)
                  lb           a0, -462(sp)
                  divw         a0, a0, a4
                  ori          a4, s8, -1847
                  lhu          a4, -244(sp)
                  lw           t1, 1454(sp)
                  slli         s8, t5, 21
                  div          t1, a0, t5
                  lbu          a4, 87(sp)
                  sb           s8, 1062(sp)
                  lbu          t5, 179(sp)
                  c.or         a0, a0
                  divuw        s8, t5, s8
                  sb           s8, 275(sp)
                  sraw         s8, a0, t5
                  fence
                  sd           a0, -230(sp)
                  sb           t1, 1001(sp)
                  lbu          a0, 877(sp)
                  lb           a4, 1517(sp)
                  lbu          a4, 811(sp)
                  sra          t5, s8, a4
                  lbu          ra, 88(sp)
                  xor          a4, a4, a0
                  sw           a4, 706(sp)
                  lhu          ra, 866(sp)
                  nop
                  lbu          ra, 516(sp)
                  sb           ra, 377(sp)
                  div          a4, a4, ra
                  csrrc        t5, 0x340, ra
                  sh           t1, 992(sp)
                  sb           ra, 157(sp)
                  ld           t5, -134(sp)
                  lbu          t1, 351(sp)
                  sb           t5, 1209(sp)
                  lw           ra, 1478(sp)
                  sh           ra, 436(sp)
                  or           ra, s8, s8
                  lbu          t1, 1037(sp)
                  lh           a0, 1168(sp)
                  lb           ra, 1151(sp) #end riscv_hazard_instr_stream_5
sub_2_12:         jal          a4, 15f
0:                c.j          6f
1:                c.j          5f
2:                c.j          1b
3:                jal          s8, 0b
4:                c.j          3b
5:                jal          ra, 4b
6:                c.j          17f
7:                jal          s4, 20f
8:                jal          t0, 18f
9:                jal          t1, 14f
10:               c.j          16f
11:               c.j          9b
12:               c.j          2b
13:               c.j          10b
14:               c.j          8b
15:               c.j          11b
16:               c.j          7b
17:               c.j          19f
18:               c.j          12b
19:               jal          ra, 13b
20:               c.sub        a1, a3
                  la           sp, region_1+924 #start riscv_load_store_rand_instr_stream_1
                  lb           t5, 762(sp)
                  c.and        a2, a5
                  sh           zero, 1062(sp)
                  or           t4, s7, gp
                  mulh         s7, a1, a4
                  slt          ra, a4, s8
                  lbu          t1, 1009(sp)
                  lb           s6, 91(sp)
                  mulhsu       a7, ra, s3
                  lb           a1, -809(sp)
                  lhu          t5, -888(sp)
                  lb           a0, -864(sp)
                  csrrsi       s10, 0x340, 30
                  mulhu        s0, s10, t5
                  sb           s5, 355(sp)
                  sb           sp, -62(sp)
                  lhu          s0, -160(sp)
                  lhu          s9, 606(sp)
                  c.nop
                  rem          a6, a7, s10
                  lb           s8, 373(sp)
                  divw         s8, t4, t1
                  sb           t4, 473(sp)
                  sb           s10, -181(sp)
                  sb           zero, -483(sp)
                  lb           t0, 2(sp)
                  sll          a1, a5, s6
                  lb           s3, 467(sp)
                  lbu          a3, 61(sp)
                  subw         t2, ra, t1
                  sllw         t3, s9, ra
                  c.li         s5, -1
                  lbu          s9, 61(sp)
                  sb           t4, 984(sp)
                  csrrw        tp, 0x340, a6
                  lhu          ra, 360(sp)
                  lbu          s7, 601(sp)
                  lb           zero, -121(sp)
                  lbu          a5, 843(sp)
                  lb           s4, -835(sp)
                  lb           s7, 283(sp)
                  fence
                  sb           a3, 1072(sp)
                  c.subw       a5, s0
                  lb           s0, 69(sp) #end riscv_load_store_rand_instr_stream_1
                  la           sp, region_1+2 #start riscv_hazard_instr_stream_1
                  sll          zero, s5, s4
                  addi         s5, s6, 1798
                  remw         s4, t5, t5
                  sb           zero, 56(sp)
                  sb           s5, 60(sp)
                  c.andi       a5, -1
                  slliw        zero, s5, 21
                  lbu          a5, 19(sp)
                  c.addw       a5, a5
                  lb           s5, 40(sp)
                  sb           t5, 9(sp)
                  csrrc        a5, 0x340, s5
                  lbu          s4, 39(sp)
                  sh           t5, 46(sp)
                  lbu          zero, 59(sp)
                  srlw         t5, s5, a5
                  sltiu        a5, a5, -1476
                  addiw        a5, t5, -1094
                  sb           a5, 55(sp)
                  sb           t5, 41(sp)
                  div          zero, t5, s4
                  mulh         s4, s5, s5
                  sraiw        s5, t5, 6
                  lb           zero, 23(sp)
                  mulw         s5, s4, s4
                  c.addi       a5, 15
                  sb           s6, 1(sp)
                  ld           t5, -2(sp)
                  lwu          s6, 38(sp)
                  csrrsi       s6, 0x340, 28
                  fence.i
                  .4byte 0x00100073 # ebreak
                  c.lui        a5, 4
                  addi         s4, t5, 1680
                  lbu          s6, 53(sp)
                  lbu          s4, 23(sp) #end riscv_hazard_instr_stream_1
                  la           s7, region_1+325 #start riscv_load_store_hazard_instr_stream_2
                  lb           a4, 202(s7)
                  lb           t0, 1542(s7)
                  lbu          s9, 1319(s7)
                  lw           zero, 1319(s7)
                  lhu          gp, 1319(s7)
                  lb           t5, 1319(s7)
                  lui          t5, 59318
                  lw           sp, 1319(s7)
                  lhu          s9, 1319(s7)
                  remw         a5, s7, s10
                  lb           t1, 1319(s7)
                  sw           s6, 1319(s7)
                  sh           gp, 1319(s7) #end riscv_load_store_hazard_instr_stream_2
                  la           a0, region_0+849 #start riscv_load_store_hazard_instr_stream_8
                  div          s8, s9, s6
                  lb           a5, 22(a0)
                  lb           s6, -38(a0)
                  lb           ra, -38(a0)
                  csrrwi       a2, 0x340, 10
                  andi         t4, gp, 1248
                  addw         s4, t0, s8
                  lbu          gp, -38(a0)
                  lbu          s2, -38(a0)
                  lb           s9, -38(a0)
                  sb           s11, -38(a0)
                  lb           s0, -38(a0)
                  sb           s5, -38(a0)
                  addi         t2, gp, -923
                  lb           t0, -38(a0) #end riscv_load_store_hazard_instr_stream_8
                  sraw         s5, t4, a2
                  div          s5, a0, t5
                  c.or         a5, s0
                  slli         s4, t0, 27
                  c.bnez       a0, 5f
5:                xor          a4, a6, t2
                  c.addw       a0, a5
                  bge          a5, t6, 12f
                  mulh         sp, gp, t1
                  sub          s10, s3, tp
                  slliw        a7, a0, 15
                  c.srli       a0, 1
12:               csrrs        tp, 0x340, tp
                  lui          s10, 14177
                  c.subw       a2, a5
                  andi         sp, gp, 2023
                  c.addw       a5, a5
                  c.nop
                  sra          s2, gp, s0
                  and          s8, t0, s3
                  sub          s7, s3, s4
                  c.beqz       a1, 31f
                  bgeu         t2, sp, 39f
                  csrrw        a5, 0x340, t0
                  c.andi       a4, -1
                  beq          s5, s10, 33f
                  bgeu         t5, s5, 37f
                  mul          s8, a1, a0
                  divw         s3, s3, s4
                  beq          a6, t3, 30f
30:               sra          a4, s2, a6
31:               c.bnez       s0, 34f
                  ori          a1, t4, 378
33:               and          t5, s8, s10
34:               c.slli       t1, 22
                  slliw        s6, ra, 13
                  c.subw       a0, a3
37:               srl          a0, t3, s2
                  sll          t1, a3, t4
39:               beq          s4, a7, 53f
                  sltiu        zero, s9, -1178
                  srlw         a2, zero, s10
                  bne          t6, t6, 53f
                  divw         a7, s7, t1
                  c.add        gp, sp
                  sltu         t0, s1, zero
                  nop
                  divuw        s4, a6, t2
                  xori         a1, a4, -1824
                  and          s6, s7, t6
                  bne          t0, t4, 67f
                  divuw        t0, a0, a7
                  auipc        tp, 190500
53:               srai         t1, s8, 6
                  c.xor        a0, s1
                  c.srli       a3, 20
                  subw         t2, a1, a4
                  sllw         s3, t4, t1
                  sraiw        a3, t5, 6
                  mulhsu       s6, sp, tp
                  csrrci       gp, 0x340, 0
                  add          a0, sp, s7
                  slt          s9, s9, sp
                  srl          t3, a1, sp
                  auipc        a2, 934789
                  sra          a1, s8, s6
                  c.addi4spn   a3, sp, 144
67:               c.xor        a1, a3
                  sltu         t5, tp, t0
                  slli         s4, t0, 41
                  div          a4, s2, s5
                  blt          s8, t3, 90f
                  bge          s6, s11, 89f
                  beq          s7, s4, 77f
                  c.or         a3, a2
                  add          s0, a3, a1
                  srai         s5, a6, 25
77:               c.xor        a4, a5
                  mulhsu       s4, a7, ra
                  addw         a7, t5, s0
                  c.addw       a2, a1
                  c.addiw      sp, -1
                  c.addw       a0, a2
                  c.lui        t3, 19
                  remw         t2, t5, a0
                  c.sub        a0, a2
                  c.and        a0, a1
                  xori         t0, t6, -532
                  bgeu         s6, zero, 106f
89:               slli         a1, tp, 63
90:               sll          a6, t5, t2
                  divw         s3, t1, s4
                  add          zero, s4, a5
                  fence.i
                  and          s2, zero, s0
                  csrrw        s6, 0x340, t2
                  srai         s7, s2, 49
                  sraiw        s7, t3, 21
                  c.andi       a1, -1
                  slti         s0, s0, 1947
                  add          gp, sp, s2
                  c.xor        a3, s0
                  slli         a5, s7, 13
                  csrrci       a3, 0x340, 0
                  auipc        sp, 1037644
                  mulhu        s3, a0, a3
106:              c.addiw      a1, 24
                  slli         s5, t6, 55
                  and          gp, t1, a7
                  mulhsu       t1, s11, a7
                  mulh         a3, s9, s3
                  add          t0, gp, a7
                  slliw        s9, s5, 12
                  and          s8, s2, t3
                  c.lui        a6, 1
                  beq          t1, t1, 124f
                  c.li         a6, 23
                  c.subw       a3, s1
                  xori         s2, t6, -137
                  add          a0, a4, t2
                  c.beqz       s0, 138f
                  csrrc        t4, 0x340, a2
                  addiw        t2, a5, 776
                  slti         s4, a3, 1171
124:              c.lui        t0, 1
                  sub          a5, a3, a0
                  c.xor        s0, s1
                  c.ebreak;c.nop;
                  blt          s2, s11, 131f
                  srl          t0, a4, s1
                  srai         s7, t3, 18
131:              sub          t5, s11, a4
                  c.ebreak;c.nop;
                  bne          t6, ra, 139f
                  divu         a1, t1, a0
                  c.and        s0, s0
                  c.sub        a2, a4
                  c.mv         a5, a1
138:              c.addi       t2, -1
139:              slliw        zero, a2, 16
                  c.addi4spn   a0, sp, 272
                  auipc        s10, 860704
                  c.srli       a5, 15
                  c.addi4spn   a2, sp, 864
                  csrrc        t5, 0x340, t5
                  c.subw       a2, a5
                  srai         ra, a3, 19
                  c.xor        a4, a0
                  srl          s8, sp, s2
                  bge          t0, gp, 169f
                  beq          t1, a2, 154f
                  blt          s11, s9, 162f
                  c.lui        s7, 26
                  c.andi       a0, -1
154:              addi         t5, s3, -364
                  fence.i
                  lui          t3, 53709
                  fence.i
                  csrrw        s0, 0x340, s6
                  c.nop
                  divuw        s0, gp, s4
                  c.lui        t3, 19
162:              sltu         a3, t6, s10
                  c.addw       a3, s0
                  c.xor        a4, s0
                  fence.i
                  remuw        a7, s8, s9
                  fence.i
                  sll          a3, s8, s4
169:              remu         a1, t4, a3
                  c.add        a5, ra
                  c.xor        a1, s0
                  srliw        t4, t5, 28
                  bne          sp, s5, 181f
                  c.addi       s5, -1
                  addiw        s10, a1, -773
                  or           gp, s3, a0
                  divu         zero, s10, a1
                  srli         gp, a6, 3
                  srli         s2, s5, 61
                  mulh         s4, a3, s1
181:              slliw        s2, t1, 4
                  c.andi       a1, 26
                  c.add        s5, t5
                  c.nop
                  divu         s0, s2, gp
                  srlw         zero, sp, tp
                  addw         t2, s3, ra
                  xor          a3, t2, s8
                  xori         s3, t2, -369
                  xor          t5, t3, s1
                  nop
                  csrrs        sp, 0x340, s4
                  mulhu        t4, gp, s3
                  c.srli       a4, 23
                  .4byte 0x00100073 # ebreak
                  c.li         a3, -1
                  sub          sp, s5, a3
                  addiw        a4, s1, 1312
                  remuw        a1, a3, a0
                  divw         s8, a5, a4
                  divw         s3, s5, s0
                  c.addi       tp, 13
                  xor          s3, s4, tp
                  bne          sp, a1, 217f
                  c.add        gp, a1
                  nop
                  and          s6, t5, sp
                  c.addiw      s10, -1
                  sll          s3, s4, sp
                  addw         a5, s1, s9
                  mulhsu       s7, s2, t0
                  srli         a7, s11, 60
                  srliw        zero, gp, 0
                  c.or         s0, a2
                  sltiu        t4, a6, -1873
                  sll          a3, sp, zero
217:              beq          a2, s1, 223f
                  c.srli       a5, 7
                  auipc        s3, 171243
                  c.and        a4, a3
                  c.addi       a0, -1
                  sraiw        tp, s2, 3
223:              c.and        a2, s0
                  div          zero, a6, s4
                  c.or         a4, a2
                  c.srli       a5, 18
                  sllw         tp, s10, s11
                  xori         s5, s4, 412
                  divuw        s10, ra, a5
                  srli         t2, sp, 31
                  srlw         t2, t4, t4
                  ori          t2, a4, 1392
                  rem          s3, a6, s2
                  c.beqz       s0, 245f
                  bgeu         a6, t4, 240f
                  sraiw        a0, sp, 23
                  div          s0, a4, a6
                  srlw         a3, t1, zero
                  csrrsi       zero, 0x340, 17
240:              srliw        t1, s11, 12
                  c.ebreak;c.nop;
                  mulw         t4, s0, t6
                  sllw         t2, t3, gp
                  c.bnez       a0, 264f
245:              addw         s7, s1, tp
                  xori         a6, t4, -99
                  sll          a4, a3, t1
                  ori          t1, a0, 1341
                  mulhsu       s2, zero, s1
                  csrrc        s9, 0x340, sp
                  c.add        s8, t1
                  ori          s3, s10, -766
                  beq          s7, gp, 261f
                  c.subw       a5, a3
                  sllw         t0, a4, a6
                  c.add        s9, s7
                  remuw        s9, a3, a5
                  c.addiw      s0, -1
                  srliw        s5, t0, 27
                  c.and        s0, a3
261:              c.ebreak;c.nop;
                  slli         s0, s7, 51
                  c.beqz       a1, 270f
264:              csrrwi       sp, 0x340, 23
                  add          a4, s1, tp
                  auipc        a3, 843570
                  .4byte 0x00100073 # ebreak
                  mul          s10, s9, a5
                  mulhsu       a6, tp, a4
270:              sltu         s6, ra, sp
                  c.addiw      tp, 21
                  sltiu        zero, t5, -634
                  ori          a5, s0, 960
                  slliw        tp, s11, 24
                  rem          sp, t1, t4
                  add          a1, s5, tp
                  and          a6, t4, s9
                  mul          t4, s7, t1
                  sll          a7, t6, t4
                  addi         a0, s0, -686
                  beq          s8, s8, 289f
                  mulhsu       tp, t6, t4
                  auipc        a4, 885063
                  slt          t3, s3, t2
                  sraw         t3, t0, s10
                  c.bnez       a3, 306f
                  sll          a7, s10, t3
                  srli         a5, a3, 34
289:              c.subw       a0, s1
                  c.andi       a4, -1
                  auipc        ra, 921209
                  c.addw       a1, a5
                  divuw        t3, s6, s5
                  addw         t5, t0, s0
                  slti         s7, a5, 1799
                  bge          t0, s9, 313f
                  srl          s10, zero, s0
                  sltiu        gp, s2, 1409
                  csrrwi       a2, 0x340, 5
                  c.addi16sp   sp, 432
                  sraw         s6, s5, t1
                  divw         a4, a4, t5
                  srli         tp, a0, 53
                  c.lui        a5, 23
                  remuw        zero, a3, tp
306:              c.sub        s0, a5
                  and          s7, a1, s10
                  c.andi       a1, -1
                  .4byte 0x00100073 # ebreak
                  c.addi       sp, -1
                  c.add        a4, t3
                  c.srli       s0, 17
313:              c.bnez       a3, 321f
                  mulhu        s0, sp, s11
                  bltu         s3, s4, 321f
                  c.addiw      s6, 21
                  slli         s8, t5, 42
                  c.addiw      t2, 28
                  mulhsu       ra, tp, ra
                  c.beqz       a3, 330f
321:              mulw         s6, s2, a6
                  divw         s8, s10, s4
                  c.addi       s3, -1
                  ori          t0, a5, 144
                  csrrsi       t2, 0x340, 8
                  and          s10, a5, s6
                  c.lui        s9, 28
                  srli         a2, t2, 35
                  c.li         a3, 17
330:              c.sub        a1, s0
                  c.andi       s0, 12
                  div          t2, a6, a0
                  fence
                  remu         a0, gp, gp
                  mulw         s3, a2, s5
                  srli         tp, t0, 19
                  c.beqz       a4, 354f
                  divw         ra, s10, t2
                  bltu         s8, sp, 345f
                  bgeu         s5, a4, 344f
                  nop
                  c.or         s0, s0
                  remw         s5, s10, s0
344:              subw         s4, a7, t1
345:              srl          t2, a2, s8
                  c.subw       a4, a0
                  sraw         s3, a3, s8
                  mulhsu       sp, t5, tp
                  divuw        a5, s1, s4
                  sub          a5, a1, a3
                  xor          t2, t2, a6
                  ori          tp, a0, -164
                  csrrs        ra, 0x340, ra
354:              c.srai       a3, 6
                  subw         s3, a3, s1
                  auipc        s3, 579772
                  divw         t4, s7, s9
                  srai         a0, s1, 30
                  sll          s5, s3, a4
                  c.slli       t3, 21
                  c.srai       a4, 12
                  xor          a7, a5, a2
                  addw         t3, t2, a6
                  .4byte 0x00100073 # ebreak
                  remuw        a2, s4, a1
                  sltu         a5, a0, a0
                  sraw         s9, s4, s7
                  divw         t1, a4, s3
                  mulh         s3, a1, s10
                  mulh         s3, t0, t5
                  addiw        t5, t2, 1615
                  lui          s3, 559377
                  c.li         a5, 30
                  slti         sp, s7, 1652
                  c.and        a3, a5
                  csrrs        a0, 0x340, a1
                  sraw         s2, t4, s2
                  c.or         a3, a4
                  c.nop
                  addi         t1, t0, -1290
                  c.ebreak;c.nop;
                  sraw         a3, zero, a1
                  slti         s2, s2, 1398
                  addi         s2, t5, 1895
                  mulhu        a7, t6, s9
                  ori          t2, s10, -1215
                  subw         a3, t2, s8
                  or           t3, ra, a4
                  sraw         tp, a2, s10
                  addiw        tp, zero, 1458
                  remw         a3, a3, s9
                  c.mv         a6, s10
                  xor          a2, s3, t4
                  bne          s1, sp, 399f
                  addiw        s7, t0, 1451
                  slli         ra, t2, 45
                  c.bnez       s0, 415f
                  c.andi       a0, 13
399:              srli         a7, s1, 62
                  divuw        s4, s9, sp
                  slli         t5, a5, 36
                  slliw        s5, s6, 17
                  c.bnez       a2, 414f
                  slti         a3, a4, -177
                  addiw        t4, s8, -1666
                  csrrci       a6, 0x340, 24
                  c.lui        ra, 19
                  mul          s10, a3, s2
                  remuw        tp, a4, t4
                  c.srli       a4, 29
                  blt          a7, t6, 412f
412:              divu         a4, a6, zero
                  mul          s5, s3, t6
414:              c.add        t1, s3
415:              blt          zero, s10, 423f
                  slti         a7, a0, 1101
                  remw         t0, t3, tp
                  c.ebreak;c.nop;
                  c.mv         s4, s5
                  bltu         t4, a7, 440f
                  c.add        s7, a4
                  bne          zero, s6, 423f
423:              mulh         t0, s5, s3
                  c.xor        a0, s0
                  mulw         a4, ra, s10
                  sra          t3, zero, t4
                  c.or         a3, a5
                  xori         s3, ra, -666
                  c.srai       s0, 23
                  or           a4, a3, a7
                  c.subw       s0, a2
                  mulhu        s9, s2, zero
                  srai         gp, a5, 32
                  c.beqz       s0, 441f
                  sll          s2, s9, ra
                  srli         a2, s11, 34
                  xori         gp, t4, 1414
                  c.nop
                  csrrc        a2, 0x340, s10
440:              divw         s9, s5, t0
441:              sltiu        t1, t1, -965
                  fence
                  addi         s0, s3, 1945
                  bltu         t2, s11, 455f
                  addi         ra, a2, -2007
                  ori          s3, s4, -210
                  c.mv         t2, t0
                  c.addi4spn   a5, sp, 416
                  xor          t3, a2, a7
                  c.addi16sp   sp, -16
                  mulw         s10, a0, a2
                  c.li         t4, -1
                  mulhu        a4, a3, t0
                  csrrw        s10, 0x340, a5
455:              csrrsi       t0, 0x340, 0
                  slliw        ra, s1, 8
                  sub          s9, s4, t1
                  srli         t5, a7, 23
                  sub          s6, sp, s10
                  sllw         s7, a5, s7
                  fence.i
                  c.addi4spn   a4, sp, 128
                  addi         t2, a6, 32
                  mul          gp, ra, t0
                  bltu         t2, s1, 470f
                  c.srai       a1, 12
                  or           t5, zero, tp
                  slt          t3, s11, t6
                  csrrsi       a1, 0x340, 0
470:              c.beqz       a0, 488f
                  mulhu        t1, s10, s5
                  nop
                  csrrci       a2, 0x340, 20
                  c.srli       a1, 16
                  c.li         a5, 20
                  xori         t2, t1, 665
                  slti         s0, s1, 1906
                  c.mv         t5, a1
                  addi         gp, ra, -1496
                  slli         a7, a2, 43
                  c.addiw      tp, -1
                  mulw         s4, t5, a2
                  c.mv         ra, a5
                  c.sub        a1, a1
                  rem          a5, t4, gp
                  c.add        s2, s9
                  xori         t4, a3, 1907
488:              or           a7, a0, s7
                  mulw         a5, a4, ra
                  slti         a2, s0, 1549
                  sltu         t2, s8, s7
                  c.andi       a2, 31
                  c.srli       a5, 13
                  fence
                  srai         a1, t6, 44
                  csrrw        s8, 0x340, s8
                  c.nop
                  c.add        s10, sp
                  c.addi16sp   sp, 256
                  c.slli       tp, 21
                  slt          s6, gp, s7
                  bge          s1, s3, 519f
                  c.srai       a3, 24
                  divu         s4, s1, a6
                  and          a7, a0, s6
                  slt          a6, t5, t1
                  divuw        s7, a0, s1
                  c.nop
                  slt          zero, sp, sp
                  rem          s7, t1, a3
                  c.addiw      t0, 3
                  c.lui        a1, 26
                  c.sub        a2, s1
                  c.addiw      a5, 26
                  addiw        zero, t0, 1392
                  c.or         a0, a4
                  or           s3, a1, t5
                  slt          s3, s0, s7
519:              srli         a7, t2, 40
                  fence
                  addw         a4, a2, a6
                  csrrc        a5, 0x340, ra
                  subw         s2, t0, a5
                  csrrc        s2, 0x340, s9
                  c.nop
                  csrrw        gp, 0x340, t4
                  addi         s3, gp, 733
                  mul          t1, tp, s3
                  c.addi4spn   a4, sp, 848
                  remu         a4, a4, s10
                  bge          s2, t4, 544f
                  beq          t0, s10, 546f
                  c.ebreak;c.nop;
                  c.subw       s0, a0
                  mulw         a2, s1, s3
                  sraiw        t0, t4, 28
                  and          gp, a1, t3
                  xori         s7, t0, -1406
                  and          t3, a5, zero
                  c.xor        a3, a5
                  c.andi       a3, 10
                  mul          tp, t2, s5
                  subw         a5, a4, a0
544:              divw         gp, t3, t5
                  bgeu         t1, tp, 548f
546:              bne          s7, ra, 565f
                  srai         s9, t5, 14
548:              srli         s7, t3, 34
                  subw         a5, s9, s8
                  c.srai       s0, 16
                  c.srai       a3, 12
                  slli         s0, a5, 18
                  srliw        s6, t0, 10
                  mul          t1, s8, a2
                  sraiw        s8, a6, 24
                  rem          a3, t1, t2
                  slt          a0, t2, s9
                  c.andi       a4, 4
                  slti         a4, s1, 1515
                  divu         a1, t2, s2
                  c.ebreak;c.nop;
                  remu         gp, s0, s7
                  fence.i
                  c.andi       a1, 28
565:              subw         s3, sp, s1
                  bne          tp, s1, 570f
                  c.sub        a0, a1
                  bltu         s11, t6, 579f
                  sraw         s5, a6, t3
570:              c.addi4spn   a0, sp, 976
                  srai         sp, t1, 27
                  mulw         tp, t0, s6
                  xor          t2, s9, a7
                  srli         s3, ra, 48
                  c.nop
                  bge          a1, s9, 587f
                  sub          a0, tp, s7
                  slli         tp, t3, 54
579:              csrrwi       zero, 0x340, 2
                  .4byte 0x00100073 # ebreak
                  sltu         s2, ra, zero
                  c.srli       a3, 29
                  mulhu        ra, sp, a7
                  c.addiw      a0, -1
                  mulhu        t2, s10, t2
                  or           s7, s2, t4
587:              sltiu        s0, a4, -151
                  ori          t2, s7, -339
                  fence
                  sra          s8, t3, sp
                  xori         s7, gp, -948
                  c.addi       a1, -1
                  remw         s7, a0, t3
                  c.xor        a5, a1
                  c.xor        a0, a1
                  sra          sp, s10, a3
                  bltu         t2, a4, 606f
                  c.srli       a1, 16
                  sllw         s4, a6, zero
                  sllw         a3, s5, t6
                  c.andi       a1, 6
                  c.subw       s0, a3
                  blt          tp, a6, 606f
                  csrrw        a0, 0x340, t3
                  sub          tp, gp, s0
606:              c.mv         a0, t0
                  beq          a1, s9, 612f
                  csrrwi       s7, 0x340, 12
                  csrrci       t4, 0x340, 0
                  mulw         s7, s7, s7
                  csrrci       s2, 0x340, 0
612:              nop
                  slliw        ra, zero, 3
                  nop
                  remw         a4, a1, a7
                  srl          s0, s9, s7
                  c.addw       a0, a1
                  beq          s1, s1, 621f
                  c.nop
                  divuw        s8, a0, t6
621:              c.addi16sp   sp, 368
                  c.li         t0, 28
                  sra          zero, t1, s4
                  c.add        s9, a0
                  divu         s8, s2, t0
                  slti         a5, tp, -1065
                  xor          a1, t6, t5
                  c.add        s8, a0
                  csrrs        s3, 0x340, a4
                  c.srai       a4, 25
                  srlw         t0, a1, a4
                  mulw         a7, s10, sp
                  bgeu         t6, ra, 639f
                  remu         a1, s8, s1
                  or           s4, s6, a0
                  c.or         a4, s1
                  c.addw       a2, a2
                  c.andi       a3, 1
639:              addw         s3, t2, t1
                  bge          s8, t3, 643f
                  sraw         t1, s4, gp
                  slti         s2, s2, -1875
643:              bltu         a7, t2, 651f
                  c.ebreak;c.nop;
                  csrrwi       t0, 0x340, 19
                  nop
                  sll          t5, s8, tp
                  xor          a7, s7, t1
                  .4byte 0x00100073 # ebreak
                  divu         t3, s8, s8
651:              auipc        s9, 218037
                  srliw        sp, s3, 20
                  c.ebreak;c.nop;
                  srli         t0, s10, 40
                  auipc        s0, 191966
                  bgeu         t0, a5, 673f
                  divw         a2, s11, s1
                  c.addw       a5, a0
                  c.addw       a5, s0
                  srai         t5, s11, 46
                  fence
                  bne          s7, s9, 663f
663:              rem          t2, s8, s4
                  sub          zero, a2, t3
                  slt          zero, t2, a1
                  fence.i
                  csrrci       t3, 0x340, 10
                  c.andi       a5, -1
                  c.srai       a1, 23
                  bge          s1, s6, 680f
                  andi         a5, s10, 134
                  sll          s8, t6, s9
673:              sub          s3, s4, t5
                  xori         s7, a1, 1064
                  c.li         t0, 7
                  mulhu        t1, a2, zero
                  c.srli       a4, 18
                  xori         ra, s5, 2030
                  c.xor        a5, s1
680:              add          s9, zero, tp
                  srai         a4, a2, 39
                  sub          s5, s4, t2
                  sltu         a3, t0, t3
                  xor          a1, a0, t0
                  subw         a3, s10, t3
                  c.addi4spn   a5, sp, 896
                  sll          s10, a7, zero
                  c.sub        a3, s0
                  c.xor        a4, a2
                  c.and        a2, s0
                  ori          s8, gp, -634
                  andi         ra, s1, 583
                  la           a5, region_1+728 #start riscv_hazard_instr_stream_7
                  fence.i
                  lb           s10, 234(a5)
                  lb           gp, -66(a5)
                  ori          s9, s10, 632
                  sh           s9, 6(a5)
                  lb           t1, 198(a5)
                  sb           gp, -118(a5)
                  lbu          gp, -191(a5)
                  c.sub        a0, a0
                  lwu          s10, 16(a5)
                  sb           zero, -31(a5)
                  remu         zero, t1, s10
                  mul          zero, s10, zero
                  c.addi       a0, -1
                  c.addw       a0, a0
                  sra          s10, t1, a0
                  lbu          s9, 52(a5)
                  srl          s9, s10, s10
                  mulh         zero, s9, s9
                  c.and        a0, a0
                  and          t1, a0, s10
                  lb           zero, 225(a5)
                  lbu          gp, 245(a5)
                  lb           gp, -130(a5)
                  slti         a0, gp, -1655
                  c.srai       a0, 19
                  mulw         s9, s9, zero
                  sb           zero, -178(a5)
                  lb           a0, 121(a5)
                  sb           zero, 17(a5)
                  lbu          a0, -171(a5)
                  sb           a0, -37(a5)
                  lh           zero, 252(a5)
                  sh           s10, 34(a5)
                  c.li         a0, 7
                  sh           t1, 158(a5) #end riscv_hazard_instr_stream_7
                  c.addi4spn   a4, sp, 816
                  auipc        t5, 276341
                  addi         a4, gp, -299
                  c.addiw      s4, -1
                  c.addw       a3, s0
                  mulhu        tp, a3, t2
                  c.mv         s0, s0
                  csrrw        gp, 0x340, s8
                  slti         a3, zero, 1389
                  div          t5, ra, s8
                  xor          t3, t3, gp
                  bltu         a7, s9, 710f
                  add          t4, gp, s9
                  bgeu         t2, t0, 715f
                  remuw        a1, s7, s6
                  bne          t6, s7, 719f
                  slt          s8, s8, t6
710:              c.srai       a5, 16
                  c.bnez       a4, 722f
                  c.sub        a2, a5
                  divu         t1, s2, s1
                  sltu         s7, gp, t1
715:              sraw         a2, t5, ra
                  addi         a1, gp, -662
                  c.ebreak;c.nop;
                  xor          tp, s11, ra
719:              c.addi16sp   sp, 496
                  srlw         s10, t3, a7
                  beq          s9, ra, 739f
722:              divw         zero, t6, a1
                  bltu         a1, a2, 734f
                  c.sub        s0, a5
                  c.andi       a5, 13
                  sll          s0, s0, t2
                  bge          s2, s1, 747f
                  bge          ra, s4, 732f
                  sraiw        s5, s4, 22
                  addiw        s6, s9, -1335
                  c.add        ra, a3
732:              csrrc        a6, 0x340, s2
                  sllw         s10, t6, tp
734:              mulh         t2, s4, s7
                  csrrc        t4, 0x340, t4
                  srai         a5, a2, 34
                  ori          s8, t0, -586
                  bge          s9, t6, 743f
739:              div          s10, s6, t3
                  remu         t1, s10, sp
                  add          a6, a6, a6
                  and          tp, a6, s2
743:              csrrwi       s6, 0x340, 1
                  c.xor        s0, a2
                  c.addw       a5, a5
                  beq          a5, a3, 753f
747:              remuw        s3, ra, s7
                  blt          s5, s7, 766f
                  bne          gp, s9, 757f
                  csrrc        s9, 0x340, a1
                  beq          ra, s4, 752f
752:              c.slli       s4, 23
753:              xor          s5, a6, s0
                  c.li         a5, -1
                  sll          s6, s10, sp
                  addiw        t2, sp, -216
757:              and          s8, t6, t0
                  .4byte 0x00100073 # ebreak
                  srli         t2, a3, 40
                  mulh         tp, t0, gp
                  and          s4, t2, ra
                  mulh         t1, ra, t4
                  c.andi       a3, 16
                  csrrci       t5, 0x340, 9
                  nop
766:              or           t4, a7, sp
                  c.beqz       a0, 781f
                  c.nop
                  mulhsu       t4, a1, s7
                  bne          s4, zero, 783f
                  rem          s6, t1, a2
                  c.or         a4, a4
                  c.nop
                  c.bnez       a5, 794f
                  c.xor        a5, a0
                  nop
                  mulw         zero, a1, s10
                  remw         s7, a0, s6
                  c.andi       a2, 10
                  remuw        t4, ra, s9
781:              sub          t1, s3, s5
                  c.or         a5, s0
783:              slliw        a1, s3, 31
                  c.addiw      a5, 2
                  csrrwi       sp, 0x340, 30
                  mul          s0, s8, s10
                  xor          s3, ra, s0
                  bgeu         t3, s2, 805f
                  addi         t1, ra, -752
                  c.add        tp, s11
                  csrrw        ra, 0x340, a0
                  csrrwi       a1, 0x340, 31
                  c.mv         s10, a3
794:              lui          a4, 627756
                  bgeu         s2, zero, 799f
                  c.beqz       a4, 807f
                  ori          a1, ra, 1520
                  c.nop
799:              c.nop
                  slt          zero, a1, a2
                  blt          t1, a7, 818f
                  csrrci       s6, 0x340, 0
                  c.andi       a5, -1
                  c.addi16sp   sp, -16
805:              c.lui        ra, 11
                  nop
807:              c.andi       a5, -1
                  xor          a0, sp, a5
                  add          t2, s7, t5
                  c.andi       a3, -1
                  sra          s8, s9, a0
                  andi         a3, s1, 1805
                  slt          s9, a7, s8
                  divw         t4, a6, a7
                  c.addi       a7, 2
                  slt          a7, s6, s0
                  beq          s2, a1, 825f
818:              add          a6, s9, s8
                  beq          s2, s4, 838f
                  csrrci       ra, 0x340, 0
                  addw         s7, a6, s3
                  slliw        t3, s4, 21
                  ori          sp, t1, -674
                  sltu         t4, a4, s2
825:              c.bnez       a2, 826f
826:              .4byte 0x00100073 # ebreak
                  c.lui        t4, 30
                  divw         a7, t3, t6
                  slt          a4, t5, t6
                  c.subw       s0, a5
                  c.andi       a0, 11
                  c.srai       a4, 23
                  bltu         t3, t2, 841f
                  c.xor        a0, a0
                  addiw        t0, t6, 668
                  csrrci       t1, 0x340, 11
                  srli         sp, s6, 19
838:              remw         tp, sp, a5
                  c.sub        s0, a5
                  c.addi4spn   a0, sp, 464
841:              addi         s2, a2, -1817
                  mul          ra, zero, a2
                  lui          s7, 281152
                  or           a6, a5, t0
                  c.addi4spn   a3, sp, 784
                  divw         t0, a4, ra
                  xor          a0, s8, s11
                  sllw         s9, s2, t3
                  c.ebreak;c.nop;
                  c.addi4spn   a4, sp, 560
                  nop
                  fence.i
                  bge          s2, gp, 873f
                  slliw        t2, zero, 17
                  c.andi       s0, -1
                  addiw        a5, s4, 1675
                  sub          tp, a1, gp
                  sltiu        a6, s7, -1941
                  remw         s7, a7, a7
                  c.addi16sp   sp, -16
                  slli         s0, t0, 27
                  beq          zero, t2, 873f
                  remw         t5, s3, t0
                  c.lui        s8, 16
                  add          t2, a6, sp
                  xor          a4, s11, t2
                  bltu         s11, s0, 884f
                  and          t2, s3, a1
                  c.add        s9, a4
                  sltu         a0, a5, t0
                  and          a1, a5, s11
                  sraiw        a2, s9, 19
                  la           a1, region_1+897 #start riscv_load_store_rand_instr_stream_4
                  csrrs        a5, 0x340, s3
                  sd           s10, 207(a1)
                  c.ebreak;c.nop;
                  slt          t1, s10, t0
                  lh           s9, -299(a1)
                  sb           tp, 790(a1)
                  sb           s3, 216(a1)
                  lbu          a2, -738(a1)
                  lhu          s2, 779(a1)
                  remuw        ra, s7, s6
                  mulw         a4, a0, s4
                  sw           s11, 547(a1)
                  mulh         s6, s3, s3
                  divw         a4, sp, ra
                  srai         zero, sp, 48
                  divuw        s6, t5, a6
                  .4byte 0x00100073 # ebreak
                  div          t0, t2, a3
                  c.srai       a5, 24
                  slli         s0, t4, 16
                  lbu          gp, -844(a1)
                  lbu          zero, -189(a1)
                  csrrsi       t4, 0x340, 7
                  sub          tp, s2, a2
                  slliw        t5, a2, 31
                  sw           gp, 95(a1)
                  fence
                  c.ebreak;c.nop;
                  sltiu        s4, s1, 580
                  lbu          s8, -4(a1)
                  sb           t4, -667(a1)
                  c.addi4spn   a4, sp, 656
                  c.nop
                  sb           t4, -160(a1)
                  c.addi16sp   sp, -16
                  lhu          a7, 397(a1)
                  csrrc        t0, 0x340, s8
                  lbu          a7, 449(a1)
                  lb           a3, 319(a1)
                  remuw        ra, a0, ra
                  .4byte 0x00100073 # ebreak
                  lbu          zero, 648(a1) #end riscv_load_store_rand_instr_stream_4
873:              c.beqz       a1, 891f
                  subw         s10, s6, a1
                  c.nop
                  csrrsi       t0, 0x340, 0
                  addw         tp, s0, s1
                  c.slli       s7, 9
                  c.subw       a5, a1
                  c.add        s0, s10
                  srliw        a3, s7, 8
                  csrrs        t5, 0x340, a4
                  lui          a5, 261810
                  addi         a0, zero, -10 #init loop 1 counter
                  addi         zero, zero, 0 #init loop 1 limit
sub_2_37_1_t:     divuw        ra, a5, tp
                  addi         a0, a0, 10 #update loop 1 counter
                  addi         s0, zero, -3 #init loop 0 counter
                  addi         tp, zero, -19 #init loop 0 limit
sub_2_37_0_t:     c.andi       a1, -1
                  addi         s0, s0, -7 #update loop 0 counter
                  bge          s0, tp, sub_2_37_0_t #branch for loop 0
                  c.beqz       a0, sub_2_37_1_t #branch for loop 1
                  c.add        s2, t1
884:              sllw         tp, a3, s8
                  slt          s8, tp, s4
                  srliw        t2, s9, 3
                  sllw         s4, t1, s11
                  addw         s4, t3, t5
                  div          sp, s4, s11
                  rem          t4, s5, s7
891:              mulhsu       t0, s10, t3
                  remuw        s2, s2, s4
                  .4byte 0x00100073 # ebreak
                  srli         t0, a3, 39
                  csrrsi       a6, 0x340, 0
                  c.addi4spn   a0, sp, 832
                  csrrci       gp, 0x340, 20
                  csrrci       s4, 0x340, 0
                  or           t3, a5, t5
                  c.srai       s0, 29
                  srai         t0, a6, 5
                  srl          zero, zero, a2
                  fence.i
                  divw         a7, t4, t5
                  sraiw        s6, a5, 9
                  auipc        s10, 967991
                  c.addiw      a5, -1
                  sltiu        s9, s7, 1389
                  srl          t2, t3, t6
                  subw         sp, t6, a3
                  andi         zero, a2, 120
                  slti         gp, a6, -1501
                  bge          s3, s9, 919f
                  csrrwi       sp, 0x340, 5
                  mulw         s2, gp, s1
                  and          s10, s4, a2
                  add          a2, s8, a5
                  c.addiw      sp, 2
919:              sltu         t0, s4, s10
                  bltu         t4, sp, 937f
                  c.nop
                  xori         s10, a7, 1439
                  slliw        s9, t1, 23
                  slliw        a2, s1, 16
                  c.bnez       a3, 942f
                  subw         s0, a0, a1
                  fence.i
                  c.and        a2, a5
                  fence
                  csrrc        a6, 0x340, t6
                  divu         s9, s10, s5
                  c.and        a1, a5
                  bne          a3, a7, 938f
                  sraiw        t0, s7, 2
                  ori          s5, t3, 598
                  xori         a2, s11, 1899
937:              mulhu        s0, s5, ra
938:              sltu         s9, tp, a3
                  mulw         s0, gp, t3
                  sllw         a2, a0, s8
                  divu         a3, t6, t4
942:              slli         t1, zero, 63
                  lui          t4, 513210
                  slt          t1, s9, ra
                  divu         gp, s11, t2
                  remu         s7, a4, a7
                  srliw        zero, s2, 13
                  nop
                  add          tp, t2, tp
                  srlw         a0, s7, a2
                  csrrc        a4, 0x340, s11
                  beq          s2, t3, 966f
                  csrrc        sp, 0x340, a6
                  addw         gp, t0, gp
                  xori         ra, gp, -914
                  sltiu        t2, s8, 40
                  csrrc        sp, 0x340, s6
                  c.li         t4, 17
                  srlw         ra, s3, s2
                  divw         s9, s8, sp
                  c.bnez       a2, 966f
                  c.srli       s0, 2
                  divuw        zero, a3, a4
                  srli         sp, s8, 50
                  c.addi4spn   a1, sp, 640
966:              sllw         tp, sp, a6
                  c.and        a2, a3
                  or           t1, s8, a0
                  c.xor        a3, a5
                  c.mv         s4, t3
                  addw         t0, a1, s1
                  bge          a1, ra, 976f
                  csrrc        a3, 0x340, a4
                  c.addi4spn   a5, sp, 960
                  c.srli       a2, 19
976:              sltu         s4, s2, s2
                  c.beqz       a4, 988f
                  c.sub        a0, a2
                  beq          sp, s5, 992f
                  mul          t5, a7, a2
                  csrrw        s10, 0x340, s4
                  c.lui        s0, 28
                  c.addi       t3, 17
                  subw         s2, tp, a4
                  c.andi       a0, -1
                  blt          s11, t3, 992f
                  c.srli       a5, 10
988:              bne          t3, s0, 991f
                  slti         s0, t2, 274
                  add          s3, gp, s8
991:              c.sub        a3, a2
992:              lui          s2, 761858
                  fence.i
                  div          s3, t1, s3
                  addi         tp, a5, 1857
                  blt          t6, t0, 1006f
                  rem          a0, a7, gp
                  sllw         t2, s1, a6
                  fence.i
                  c.srai       a3, 16
                  c.sub        a3, s1
                  c.addiw      a0, 14
                  slti         t1, a4, 588
                  bne          gp, t1, 1024f
                  c.addw       a4, s0
                  la           sp, region_0+322 #start riscv_hazard_instr_stream_0
                  c.srli       a0, 20
                  lb           a5, 801(sp)
                  remuw        a0, t0, a5
                  lb           t0, 895(sp)
                  and          a5, a7, s0
                  srlw         t0, s0, s10
                  lhu          a7, 1456(sp)
                  ld           s10, 694(sp)
                  srl          s10, t0, s10
                  slt          s0, s0, a5
                  sb           s10, 409(sp)
                  sh           t0, 876(sp)
                  mul          a0, t0, s10
                  lbu          a0, 1651(sp)
                  c.addi       a5, 31
                  addi         s10, t0, -536
                  mulhu        s0, a7, s0
                  divu         s0, a7, a5
                  sltu         t0, s10, s0
                  lb           a0, 260(sp)
                  lb           a5, 1391(sp)
                  slliw        s10, t0, 14
                  srliw        a5, s10, 17
                  lb           s10, 1048(sp)
                  c.xor        s0, a0
                  csrrc        a0, 0x340, a7
                  slti         s10, a0, 1398
                  srai         t0, a5, 30
                  sb           t0, 942(sp)
                  sb           t0, 87(sp)
                  lhu          s10, -54(sp)
                  csrrsi       t0, 0x340, 31
                  xor          s10, t0, a0
                  xor          t0, s10, s10
                  lh           a0, 1136(sp)
                  lb           s10, 1458(sp)
                  c.addi       a0, 7
                  lbu          a0, 1381(sp) #end riscv_hazard_instr_stream_0
1006:             mulhsu       s7, s9, tp
                  c.subw       a0, s1
                  c.addi4spn   a1, sp, 80
                  c.addw       a4, a4
                  sraiw        sp, s6, 30
                  fence.i
                  c.xor        a3, a4
                  divw         t3, zero, s8
                  c.andi       a4, -1
                  addi         t1, t3, 860
                  add          t2, a0, t6
                  mul          t3, a6, a3
                  c.bnez       a1, 1029f
                  fence
                  remuw        tp, s9, a2
                  bne          a2, s3, 1025f
                  nop
                  andi         s8, a5, -1789
1024:             c.and        a5, a0
1025:             beq          a1, s5, 1026f
1026:             subw         s9, s3, zero
                  bltu         t5, s11, 1030f
                  sltu         a6, sp, s1
1029:             remu         a5, s10, ra
1030:             c.li         a4, 7
                  c.addi       tp, 28
                  remu         t3, tp, a2
                  c.nop
                  subw         t1, a6, s11
                  c.andi       a1, -1
                  c.slli       s7, 30
                  c.subw       a0, a4
                  auipc        t5, 950605
                  mul          a5, t6, zero
                  mulhsu       t1, zero, t2
                  beq          t2, ra, 1059f
                  sltiu        a2, s7, -1457
                  remu         t0, s7, a4
                  srl          gp, s0, t3
                  auipc        s4, 36976
                  sltiu        t3, a0, 717
                  sltu         t3, s6, t6
                  sraiw        s2, s9, 12
                  mulh         s7, a0, s2
                  mul          t0, s6, zero
                  lui          s10, 789920
                  add          a2, a7, t3
                  c.addi4spn   a5, sp, 832
                  c.xor        a0, s1
                  divuw        t4, s8, s2
                  mulhu        s10, a7, t6
                  slliw        a1, s0, 24
                  or           a2, s6, a7
1059:             csrrw        zero, 0x340, t0
                  rem          s8, a3, a1
                  srliw        a5, a7, 16
                  or           a4, s3, s1
                  c.srli       a2, 10
                  sraiw        s7, s11, 14
                  c.addi       t2, 9
                  divu         s2, t2, a2
                  c.slli       s2, 17
                  c.sub        a4, a2
                  sraiw        s5, zero, 3
                  mulw         t1, s7, ra
                  addw         gp, s11, a7
                  c.sub        a1, s0
                  c.lui        a7, 11
                  c.and        a5, a3
                  or           s9, s6, t4
                  nop
                  bltu         a1, a3, 1088f
                  fence
                  sltiu        s0, sp, -713
                  sraiw        sp, a2, 22
                  lui          s6, 548870
                  andi         s2, s9, -1298
                  c.nop
                  remw         a6, zero, gp
                  c.beqz       a1, 1093f
                  rem          a6, s4, t4
                  c.addi4spn   a3, sp, 320
1088:             lui          ra, 748276
                  divu         s5, s6, s1
                  lui          s10, 974070
                  mulw         t0, a2, s8
                  c.sub        a3, a3
1093:             beq          t5, t5, 1112f
                  andi         a2, s7, -83
                  sltiu        s6, t5, 43
                  c.addw       a3, a2
                  sra          sp, a5, s6
                  fence
                  bltu         s3, t5, 1108f
                  c.add        gp, s1
                  c.srli       a2, 21
                  srl          t0, s7, sp
                  c.addi       a7, -1
                  csrrc        s4, 0x340, tp
                  addw         s0, s0, a0
                  c.addw       s0, s1
                  c.add        s6, s4
1108:             blt          s11, a2, 1116f
                  mulhsu       t3, s11, t0
                  slti         s9, s0, -1491
                  c.nop
1112:             fence.i
                  c.nop
                  c.add        ra, t6
                  csrrci       ra, 0x340, 0
1116:             remw         s2, a4, a2
                  c.addi16sp   sp, 128
                  c.beqz       a4, 1125f
                  c.srai       a2, 24
                  c.addi       s4, 22
                  add          sp, s9, t5
                  slliw        a3, t1, 27
                  sraw         t0, gp, s6
                  bltu         a0, t1, 1144f
1125:             lui          a3, 490964
                  subw         tp, s8, t2
                  mulw         t5, s7, a2
                  csrrs        s3, 0x340, s4
                  mulhsu       s9, a6, sp
                  nop
                  divu         zero, ra, a3
                  c.lui        t3, 13
                  divw         t0, a2, t5
                  srli         t5, a7, 19
                  or           a5, s6, s11
                  srlw         gp, s1, t2
                  mulhsu       a0, s1, s5
                  sll          t1, zero, a3
                  remuw        s9, s1, t6
                  divu         t3, a3, t1
                  srai         s5, s9, 23
                  xor          a2, t3, s8
                  bne          t0, s9, 1147f
1144:             c.and        a0, s0
                  c.addw       a5, s0
                  c.li         sp, -1
1147:             xor          s6, a6, a0
                  bltu         s2, a1, 1158f
                  addw         s5, s8, s4
                  slti         zero, a3, -1133
                  csrrs        a6, 0x340, s3
                  slt          a3, t5, s3
                  divuw        a7, s11, zero
                  div          s7, s2, s10
                  mulh         a7, a5, t6
                  beq          s3, s5, 1175f
                  csrrci       gp, 0x340, 0
1158:             sltu         t3, a6, s3
                  mulhsu       t5, a6, t5
                  bne          s3, sp, 1161f
1161:             divu         t0, s3, a6
                  c.mv         a1, a7
                  srai         a1, s8, 48
                  mulhu        a0, s0, a4
                  c.addiw      gp, -1
                  c.li         a0, 21
                  add          zero, t3, s6
                  c.or         a1, s1
                  sltiu        s3, s10, 1869
                  c.lui        ra, 31
                  beq          s5, s4, 1176f
                  bne          s4, a2, 1178f
                  c.or         a2, a5
                  sll          t4, s4, zero
1175:             c.xor        a5, a3
1176:             addiw        t3, a4, 552
                  lui          a2, 821700
1178:             c.addiw      s3, -1
                  csrrsi       s9, 0x340, 0
                  auipc        ra, 326386
                  xori         s4, s1, -874
                  beq          t5, a2, 1190f
                  srl          s4, gp, t0
                  mulh         a6, a3, a4
                  or           s9, t3, t0
                  blt          a5, s0, 1199f
                  sub          zero, a0, s4
                  slti         s0, s9, -1485
                  c.subw       s0, s0
1190:             c.addw       a2, s1
                  srai         a4, a1, 52
                  bgeu         s4, a3, 1203f
                  c.xor        a5, a5
                  lui          a6, 808628
                  mulhsu       gp, a4, s10
                  sllw         tp, s6, s2
                  bgeu         s8, a3, 1201f
                  c.addi4spn   s0, sp, 624
1199:             srliw        zero, t4, 19
                  sllw         ra, zero, t6
1201:             c.slli       a7, 24
                  c.addiw      a4, -1
1203:             slliw        s7, sp, 6
                  srlw         t2, t2, s5
                  srl          a4, t1, s7
                  auipc        s7, 359847
                  divw         sp, a5, s2
                  csrrs        tp, 0x340, s9
                  c.bnez       a2, 1226f
                  xor          gp, s10, t6
                  beq          sp, a7, 1216f
                  slli         s0, s9, 38
                  srlw         a5, s7, s8
                  sra          s10, t2, t4
                  mulw         tp, t1, sp
1216:             fence.i
                  sll          zero, s8, s7
                  divw         gp, s3, a0
                  slti         s4, zero, 268
                  mulhu        ra, zero, sp
                  bgeu         zero, s5, 1241f
                  fence
                  csrrci       gp, 0x340, 10
                  c.nop
                  c.bnez       a4, 1236f
1226:             srai         a2, s11, 5
                  rem          t3, a2, a5
                  ori          s2, a3, 1753
                  csrrs        a5, 0x340, a6
                  c.sub        a2, a2
                  remw         a3, sp, t4
                  c.ebreak;c.nop;
                  sll          t4, s2, ra
                  c.slli       s3, 20
                  c.beqz       a5, 1252f
1236:             srli         t0, t1, 0
                  c.sub        s0, s0
                  c.mv         a0, s6
                  c.mv         s8, t6
                  csrrc        s2, 0x340, tp
1241:             bge          s1, s4, 1248f
                  ori          a2, zero, -1355
                  slt          tp, t3, a7
                  csrrw        s10, 0x340, t3
                  andi         zero, s5, 749
                  sra          a7, a6, s7
                  c.andi       a3, -1
1248:             c.addi4spn   a1, sp, 816
                  and          s9, s3, gp
                  c.xor        a3, a2
                  srlw         tp, s10, t3
1252:             srl          a2, zero, a3
                  bltu         s2, t4, 1254f
1254:             csrrwi       a0, 0x340, 4
                  mulw         s10, s9, a6
                  or           t2, t0, s11
                  auipc        tp, 292954
                  srl          ra, s4, zero
                  subw         a4, s9, s10
                  nop
                  rem          s9, t4, tp
                  sltu         a1, t0, s10
                  remw         a5, s8, t0
                  srliw        a7, a0, 11
                  nop
                  addi         s5, t5, 1835
                  slt          t0, a7, a2
                  c.and        a4, a1
                  srl          a3, t0, s9
                  srli         t1, a7, 25
                  c.slli       s5, 24
                  divu         a2, gp, t0
                  sra          ra, t4, s10
                  srlw         t4, s11, s6
                  addw         sp, zero, t2
                  slt          sp, t0, s7
                  divu         a5, t6, s1
                  sll          gp, s1, a3
                  srl          t3, t5, s10
                  andi         a0, a6, 1472
                  c.subw       a5, a1
                  lui          zero, 479449
                  ori          a4, s5, 1877
                  mul          s9, tp, s5
                  c.ebreak;c.nop;
                  beq          a3, t4, 1289f
                  divw         s0, s0, gp
                  sub          t5, ra, t6
1289:             fence.i
                  c.bnez       s0, 1301f
                  slt          t1, t4, s1
                  csrrci       a5, 0x340, 30
                  xori         t3, s1, -1671
                  remw         a7, s10, ra
                  sllw         s8, tp, a3
                  csrrci       t1, 0x340, 3
                  mulhsu       sp, a7, t1
                  csrrci       a7, 0x340, 13
                  xori         s5, t0, 794
                  mul          a2, s9, tp
1301:             sraw         a2, a7, tp
                  subw         s8, a7, t3
                  addiw        s9, a6, -1619
                  nop
                  c.addi16sp   sp, 384
                  c.sub        a2, a5
                  mulhu        t1, s11, a0
                  sraw         t2, a3, s11
                  srlw         zero, s7, s7
                  csrrwi       t5, 0x340, 29
                  srli         s6, a3, 47
                  c.addi16sp   sp, 160
                  c.add        a6, s10
                  c.srai       a5, 21
                  c.subw       a1, a3
                  subw         a1, t5, s10
                  mulhu        s2, s1, s6
                  csrrwi       gp, 0x340, 25
                  xor          s9, s8, t2
                  remu         s8, s5, s6
                  or           a0, a1, a4
                  c.beqz       a2, 1336f
                  slli         a3, t1, 45
                  c.addiw      gp, 14
                  sraiw        s3, gp, 4
                  addiw        t1, s0, 1944
                  blt          t6, s6, 1335f
                  c.xor        a0, a4
                  c.beqz       a5, 1347f
                  remuw        t0, s7, a6
                  mulhsu       t5, s11, s7
                  c.lui        s3, 18
                  subw         tp, t2, s10
                  csrrc        t4, 0x340, t0
1335:             srlw         a1, s8, s9
1336:             divw         a3, s9, a2
                  divuw        s0, s10, tp
                  add          s2, t0, s3
                  sraw         a1, t4, s7
                  c.mv         a0, a3
                  srai         tp, t2, 16
                  addi         a5, t4, 1840
                  c.addw       a2, a1
                  c.xor        a3, a1
                  c.sub        a0, s0
                  c.addw       a1, a2
1347:             csrrsi       a5, 0x340, 7
                  c.andi       a2, 10
                  c.li         sp, 4
                  sll          zero, a6, t1
                  c.addi       s6, -1
                  slti         ra, s2, 477
                  sraiw        a3, t3, 25
                  bne          a0, t4, 1362f
                  c.sub        a3, s1
                  c.nop
                  csrrw        a6, 0x340, a7
                  c.sub        a1, s1
                  bne          a3, s9, 1365f
                  srlw         s2, s1, s2
                  addi         sp, a2, -51
1362:             csrrs        t1, 0x340, s8
                  csrrci       s0, 0x340, 1
                  sraw         sp, t3, s1
1365:             c.addi       a6, -1
                  c.addiw      a2, -1
                  auipc        a5, 516385
                  c.addi       t3, -1
                  srlw         s3, ra, s7
                  andi         s5, t3, 770
                  c.slli       t2, 9
                  auipc        s5, 60219
                  xori         t4, ra, -1444
                  lui          s9, 967546
                  srliw        s3, gp, 12
                  subw         a3, t6, a4
                  mulhsu       gp, s11, t5
                  nop
                  addiw        s10, ra, 1924
                  addw         s2, a1, ra
                  mulw         s8, s0, t3
                  addi         a1, s2, -322
                  ori          a6, a2, -616
                  c.addi16sp   sp, 128
                  addi         gp, zero, 5 #init loop 1 counter
                  addi         a7, zero, -11 #init loop 1 limit
                  c.addi16sp   sp, 480
sub_2_39_1_t:     mulw         a0, a4, s6
                  addi         gp, gp, -5 #update loop 1 counter
                  addi         a3, zero, -8 #init loop 0 counter
                  addi         zero, zero, 0 #init loop 0 limit
sub_2_39_0_t:     addw         t4, s11, t5
                  srli         t2, s9, 60
                  addi         a3, a3, 4 #update loop 0 counter
                  c.bnez       a3, sub_2_39_0_t #branch for loop 0
                  bge          gp, a7, sub_2_39_1_t #branch for loop 1
                  addw         s6, s6, t6
                  bgeu         a6, a0, 1394f
                  csrrc        t1, 0x340, s8
                  c.xor        a0, s1
                  c.andi       a5, -1
                  csrrsi       s7, 0x340, 0
                  c.xor        a5, a2
                  xor          s3, a1, sp
                  c.lui        a1, 5
                  sraiw        s9, s7, 22
1394:             c.bnez       a4, 1405f
                  fence.i
                  srli         a4, a7, 54
                  srl          t4, s9, tp
                  sll          s10, a1, t6
                  c.srli       a0, 28
                  remw         s3, s5, s9
                  c.addi4spn   a2, sp, 688
                  mulhsu       a0, t2, zero
                  fence.i
                  xor          s10, t2, sp
1405:             mulw         sp, a1, t0
                  mulh         s8, a5, s0
                  c.mv         t1, s8
                  sra          s8, t6, a6
                  c.subw       a2, a5
                  c.addi16sp   sp, 176
                  c.beqz       a4, 1414f
                  c.sub        a1, a2
                  addw         s7, a2, t4
1414:             lui          a4, 430319
                  addw         t2, s10, gp
                  c.andi       a5, 8
                  c.bnez       s0, 1435f
                  bltu         s0, s1, 1435f
                  c.srli       s0, 29
                  mulw         s6, a2, a4
                  or           a7, s6, s0
                  bne          a6, a2, 1426f
                  c.ebreak;c.nop;
                  c.and        a2, a4
                  bgeu         a2, a0, 1434f
1426:             c.addi4spn   a3, sp, 784
                  c.xor        a4, a2
                  bne          s10, a6, 1433f
                  c.addiw      s2, 10
                  sra          a5, t0, a5
                  srai         s8, gp, 36
                  bge          s1, sp, 1445f
1433:             csrrci       s7, 0x340, 0
1434:             srlw         s2, s10, t5
1435:             remuw        a5, t3, s4
                  c.sub        a4, a0
                  slli         a5, s1, 14
                  xor          a7, a4, s5
                  mulhu        a6, a1, a4
                  sltu         a1, s1, s3
                  remw         sp, s4, s0
                  c.add        t5, gp
                  and          a0, t2, a5
                  slliw        t0, a3, 12
1445:             bge          s4, s4, 1455f
                  bne          s5, s3, 1463f
                  mulh         tp, s3, t6
                  add          t0, t3, s9
                  div          a7, s4, a2
                  c.xor        a3, a5
                  c.subw       a1, a1
                  sllw         t2, t0, s5
                  fence
                  bltu         s9, s6, 1471f
1455:             c.mv         t5, t4
                  mulh         s9, s5, t3
                  bne          a0, s5, 1465f
                  addi         s0, t3, -1381
                  bne          s10, a1, 1473f
                  xor          s7, s8, a2
                  c.ebreak;c.nop;
                  csrrw        a7, 0x340, s9
1463:             csrrwi       s9, 0x340, 3
                  c.lui        s7, 23
1465:             rem          sp, a5, s9
                  c.srai       a1, 22
                  bgeu         a7, s10, 1478f
                  sltiu        s4, s3, -620
                  rem          s9, t0, tp
                  rem          a4, a5, s6
1471:             srliw        gp, a7, 10
                  bgeu         t3, a5, 1490f
1473:             addw         s7, a0, t3
                  remw         s10, a3, s1
                  bge          tp, ra, 1478f
                  csrrs        s2, 0x340, a4
                  divuw        s6, t6, s7
1478:             bltu         t3, t4, 1479f
1479:             nop
                  subw         a1, a0, t1
                  fence
                  c.beqz       a5, 1486f
                  fence.i
                  c.mv         a0, s11
                  slliw        tp, t4, 12
1486:             fence
                  c.mv         ra, s11
                  srliw        sp, s2, 23
                  c.mv         sp, a2
1490:             c.mv         tp, a4
                  c.add        s5, ra
                  csrrsi       s6, 0x340, 3
                  srliw        s4, ra, 10
                  la           ra, sub_4
                  csrrwi       s8, 0x340, 12
                  slliw        a6, tp, 9
                  addi         ra, ra, -878
                  csrrwi       s10, 0x340, 4
sub_2_j6:         jalr         a4, ra, 878 #jump sub_2 -> sub_4
                  c.srli       a3, 26
                  csrrwi       s6, 0x340, 25
                  c.ebreak;c.nop;
                  .4byte 0x00100073 # ebreak
                  mulhu        s4, a0, s5
                  divuw        s9, a5, t6
                  c.add        t4, sp
                  c.ebreak;c.nop;
                  c.nop
                  csrrs        t1, 0x340, zero
                  srliw        s6, a0, 13
                  c.addi16sp   sp, 480
                  csrrci       sp, 0x340, 13
                  slti         zero, s9, -1002
                  c.srai       a5, 27
                  rem          s4, a7, s4
                  mulw         s5, s1, gp
                  c.ebreak;c.nop;
                  csrrw        s10, 0x340, t6
                  csrrw        s4, 0x340, gp
                  add          a7, s6, a0
                  or           t3, s11, t5
                  c.add        s5, a3
                  c.li         gp, -1
                  srliw        a5, t0, 8
                  c.ebreak;c.nop;
                  c.nop
                  sraw         tp, a6, a6
                  c.addi       a2, -1
                  slt          s2, t0, t2
                  mulh         a2, ra, s8
                  c.and        a3, a2
                  csrrsi       t5, 0x340, 0
                  srliw        zero, t3, 6
                  sra          sp, gp, a0
                  slli         tp, s5, 52
                  srl          a5, s0, s8
                  slliw        s4, s10, 9
                  bne          a4, t2, 1547f
                  slli         s3, t5, 63
                  nop
                  sll          s5, t4, t1
                  sub          s8, a6, a6
                  divw         a5, s10, zero
                  sra          a3, s9, a4
                  bge          s1, s11, 1557f
                  srai         s6, s0, 29
                  beq          a6, t0, 1550f
                  ori          t4, s1, -1559
                  sll          a2, s10, a1
                  remuw        a0, s8, s10
                  subw         s3, s7, t4
                  addi         a7, a4, 637
                  divu         tp, t5, gp
                  c.mv         s4, ra
1547:             c.srli       s0, 21
                  or           s10, t4, t0
                  c.addw       a1, a1
1550:             mulhu        s3, s0, s9
                  mulh         s0, zero, a0
                  c.slli       s8, 10
                  remuw        a7, a2, a7
                  srli         s6, a0, 42
                  c.srli       s0, 19
                  c.xor        a2, a2
1557:             divu         s6, s4, s7
                  sraw         gp, a1, s0
                  sltu         sp, t6, t6
                  divu         s7, a0, a6
                  csrrs        s6, 0x340, a4
                  c.mv         t0, t1
                  addiw        s5, a2, 1818
                  mul          gp, a7, s4
                  srli         s2, a5, 36
                  .4byte 0x00100073 # ebreak
                  addi         a1, a5, -611
                  c.lui        t0, 26
                  c.addi16sp   sp, -16
                  fence.i
                  remw         tp, ra, zero
                  mulhsu       zero, s10, a5
                  slliw        a2, s7, 30
                  csrrci       a2, 0x340, 19
                  c.mv         s10, s6
                  sll          a0, gp, gp
                  blt          a2, s10, 1580f
                  sltu         a6, s8, zero
                  bltu         s0, t3, 1580f
1580:             fence.i
                  c.bnez       a3, 1586f
                  slliw        t5, s8, 21
                  c.and        a3, a4
                  or           s7, t3, t2
                  slti         zero, s8, -1124
1586:             remu         s10, s8, s3
                  c.beqz       a5, 1606f
                  divu         s7, gp, t5
                  remu         a1, s7, a6
                  c.subw       a0, s0
                  csrrw        s9, 0x340, a5
                  andi         zero, t3, -1626
                  srlw         tp, sp, t0
                  divw         s7, s0, s0
                  xori         a1, s8, 1843
                  c.srai       a5, 9
                  srai         a5, s3, 45
                  c.subw       a2, a1
                  csrrs        tp, 0x340, t5
                  sll          sp, sp, a2
                  slti         a3, s11, 1173
                  csrrsi       a2, 0x340, 8
                  srl          a0, a5, t5
                  c.or         a0, a4
                  csrrw        t2, 0x340, s5
1606:             c.mv         s9, s0
                  bne          a7, a7, 1627f
                  lui          s9, 698645
                  mulw         s7, t2, a7
                  divuw        a0, s5, s7
                  sraiw        t5, t3, 26
                  mulw         t2, t6, t3
                  c.slli       t3, 24
                  c.add        a4, s8
                  c.or         a0, a4
                  subw         a1, a2, s4
                  la           s0, region_0+434 #start load_store_instr_stream_0
                  la           t3, region_1+175 #start load_store_instr_stream_1
                  lb           a2, -60(t3)
                  lh           t1, 16(s0)
                  sh           a5, 30(s0)
                  lh           a0, -5(t3)
                  lwu          s10, 49(t3)
                  lb           a4, 31(s0)
                  sb           t3, -23(s0)
                  sb           s6, 36(t3)
                  lbu          s10, 57(s0)
                  sb           t2, 9(s0)
                  sb           a4, 24(s0)
                  lb           s8, 51(s0)
                  lb           s5, -58(t3) #end load_store_instr_stream_1
                  lh           a7, 6(s0)
                  lbu          s3, 19(s0) #end load_store_instr_stream_0
                  nop
                  csrrc        t0, 0x340, a1
                  srli         t2, tp, 63
                  divuw        gp, gp, t1
                  c.and        s0, s0
                  c.xor        a5, a5
                  sraw         s0, a1, a2
                  csrrc        s2, 0x340, s4
                  div          s8, s4, a1
                  remu         a0, s4, s1
1627:             xori         a4, s10, -906
                  blt          a0, s9, 1636f
                  sraiw        s3, s5, 9
                  c.addi16sp   sp, -16
                  c.andi       a3, -1
                  csrrwi       s0, 0x340, 14
                  c.and        a1, s1
                  addw         t5, a2, a1
                  sra          a4, t5, t1
1636:             divu         s4, a6, zero
                  divu         tp, s5, ra
                  nop
                  c.addi16sp   sp, -16
                  bge          gp, a3, 1646f
                  andi         gp, a6, -1035
                  mulhu        sp, a2, s9
                  c.and        a5, a0
                  c.bnez       s0, 1655f
                  c.subw       a2, a4
1646:             srl          s9, a2, s1
                  c.and        s0, a1
                  bgeu         s0, a5, 1666f
                  fence
                  subw         t1, s9, s9
                  fence.i
                  sll          s7, a2, s8
                  c.lui        a0, 18
                  c.sub        s0, a4
1655:             add          t4, t3, a6
                  xor          s9, t0, s2
                  remuw        a1, s3, t0
                  remw         gp, t0, s2
                  c.mv         t4, s1
                  c.slli       s3, 19
                  remu         s2, t1, a1
                  mulw         s0, s1, t0
                  addiw        s2, s5, -1110
                  blt          t1, gp, 1670f
                  c.addi       s8, 14
1666:             fence.i
                  sraiw        a7, a3, 6
                  c.or         a0, s0
                  c.lui        t2, 1
1670:             addi         a3, s6, -1257
                  add          sp, t4, s9
                  c.addw       s0, s1
                  addiw        a2, ra, -1290
                  xori         t0, a6, -1428
                  or           s10, a3, t4
                  bne          s5, s2, 1683f
                  slliw        a1, t6, 11
                  csrrc        t2, 0x340, t5
                  c.addi16sp   sp, -16
                  mulhu        a5, a2, tp
                  c.addw       s0, a0
                  c.or         a0, s1
1683:             auipc        a1, 155082
                  c.add        t3, t2
                  remu         s10, s4, t0
                  divuw        a4, a7, s9
                  csrrci       ra, 0x340, 29
                  sltiu        s3, a7, 1626
                  bgeu         zero, ra, 1697f
                  c.xor        a4, s0
                  c.nop
                  c.beqz       a1, 1703f
                  csrrci       t4, 0x340, 5
                  c.srai       a4, 19
                  c.or         a1, s1
                  c.addi       a4, 2
1697:             c.and        a3, a5
                  auipc        t3, 818364
                  addw         s5, sp, s8
                  c.ebreak;c.nop;
                  csrrci       s0, 0x340, 0
                  ori          tp, s3, -201
1703:             c.sub        a1, s0
                  srai         a2, t5, 31
                  addw         t5, a6, ra
                  mulhu        s6, t6, s9
                  sraiw        a5, s3, 0
                  fence.i
                  addiw        a7, a5, 505
                  remw         s3, s11, gp
                  blt          t0, a3, 1719f
                  mulhu        t0, t6, s3
                  addw         a5, s0, a4
                  c.mv         s2, s11
                  sraw         a1, s0, sp
                  fence
                  addi         zero, a6, -1337
                  csrrs        a0, 0x340, t5
1719:             mulh         gp, s1, s8
                  slt          a5, a6, t1
                  c.nop
                  nop
                  c.slli       a5, 17
                  mulhu        a2, a3, s7
                  beq          t0, t2, 1736f
                  rem          s7, tp, s2
                  mul          t0, t2, s0
                  sub          a5, t6, a6
                  csrrci       s0, 0x340, 2
                  remuw        zero, a1, a6
                  la           t1, region_0+1084 #start riscv_hazard_instr_stream_8
                  lbu          a3, 55(t1)
                  sb           s6, 101(t1)
                  slti         a4, t2, -931
                  lb           a3, 243(t1)
                  sb           a3, -19(t1)
                  c.ebreak;c.nop;
                  c.addw       s0, a4
                  sraiw        t2, s0, 21
                  sb           s6, 85(t1)
                  sraiw        a4, s0, 1
                  srlw         s0, a4, s0
                  lbu          a4, 21(t1)
                  lbu          a4, -73(t1)
                  lbu          t3, 135(t1)
                  subw         s6, a4, s0
                  lb           s6, -70(t1)
                  lw           a4, -44(t1)
                  lw           s0, 172(t1)
                  sb           a4, -25(t1)
                  .4byte 0x00100073 # ebreak
                  c.li         t3, 18
                  srai         t3, a3, 22
                  divuw        a3, s6, t2
                  lbu          t2, -73(t1)
                  sh           a4, 120(t1)
                  c.lui        t2, 24
                  sll          t3, a4, t2
                  lb           t3, 2(t1)
                  lb           a3, 243(t1)
                  lh           t2, 80(t1)
                  mulhu        s0, s6, t3
                  csrrci       s0, 0x340, 0
                  c.ebreak;c.nop;
                  divuw        a3, t3, a3
                  slliw        t2, a4, 15
                  xor          t3, s0, s0
                  sb           t3, 158(t1)
                  lb           a4, -95(t1) #end riscv_hazard_instr_stream_8
                  la           tp, region_0+916 #start load_store_instr_stream_2
                  la           s10, region_0+422 #start load_store_instr_stream_0
                  la           s4, region_0+910 #start load_store_instr_stream_1
                  la           a7, region_0+511 #start load_store_instr_stream_3
                  lb           gp, 76(a7)
                  lbu          s7, -197(s4)
                  lbu          s8, 252(a7)
                  lh           s5, 2(tp)
                  lb           t2, -155(a7)
                  lbu          a1, 163(a7)
                  lb           s9, 763(s10)
                  lb           s6, -2(tp)
                  sb           s8, 121(s4)
                  sb           t5, -13(tp)
                  sd           s4, 4(tp)
                  sh           t1, 138(s4)
                  lb           t2, 221(s10)
                  lb           a5, -13(tp)
                  lh           s5, 13(a7)
                  lh           s5, 40(s10)
                  sh           s6, 158(s4)
                  sb           s9, 740(s10)
                  lbu          s0, -18(s4)
                  sh           a6, 43(a7)
                  lwu          a5, -110(s4) #end load_store_instr_stream_1
                  sh           zero, -31(a7) #end load_store_instr_stream_3
                  sd           a0, -4(tp)
                  lbu          s0, 1106(s10)
                  lb           a1, 977(s10)
                  sd           gp, -12(tp)
                  sb           gp, 15(tp) #end load_store_instr_stream_2
                  sb           s2, 716(s10)
                  lb           zero, -177(s10) #end load_store_instr_stream_0
                  fence.i
                  lui          gp, 278240
                  ori          sp, s4, 931
                  srl          a3, s8, sp
                  bne          s2, s1, 1752f
1736:             andi         s9, s0, -999
                  srlw         s7, s2, s4
                  mul          a0, a0, ra
                  c.addw       s0, a2
                  c.srli       a2, 21
                  c.andi       a1, -1
                  sraw         zero, sp, a6
                  remuw        ra, s5, gp
                  csrrwi       t3, 0x340, 1
                  or           s4, ra, s1
                  c.and        a5, a2
                  xori         a0, s0, 1464
                  srlw         a2, t3, t5
                  sub          a1, gp, s7
                  srli         s0, s9, 0
                  sub          s5, a3, t4
1752:             fence.i
                  auipc        t0, 552851
                  mul          s6, t2, tp
                  fence
                  bgeu         t1, a0, 1766f
                  csrrs        s10, 0x340, t6
                  c.slli       a6, 23
                  nop
                  sllw         gp, s4, sp
                  c.ebreak;c.nop;
                  sra          s0, a4, gp
                  add          sp, a6, s3
                  mulhu        a1, zero, s1
                  bge          sp, s2, 1784f
1766:             c.addi16sp   sp, -16
                  sraw         a4, a2, a7
                  ori          s0, a2, 996
                  c.addw       a1, a2
                  c.li         a5, -1
                  c.lui        s10, 20
                  slliw        s9, t2, 26
                  beq          t2, s9, 1774f
1774:             c.addi16sp   sp, 144
                  c.srai       a3, 3
                  sraiw        t4, gp, 25
                  c.addi4spn   s0, sp, 1008
                  c.srai       a3, 31
                  bgeu         a5, zero, 1786f
                  c.xor        a4, a0
                  sub          ra, a6, s1
                  sub          s5, t2, t0
                  fence.i
1784:             remuw        s5, tp, a1
                  c.ebreak;c.nop;
1786:             csrrc        sp, 0x340, a5
                  or           gp, a0, t5
                  c.addi4spn   s0, sp, 128
                  or           zero, s3, s3
                  nop
                  srl          a6, ra, t0
                  c.addiw      a4, 9
                  addi         gp, t0, 840
                  and          t1, t0, a4
                  c.subw       a0, a4
                  bltu         a2, t0, 1814f
                  sllw         t3, t2, t3
                  c.add        tp, a4
                  sltiu        a5, s1, -1941
                  c.beqz       a2, 1805f
                  blt          s6, s10, 1807f
                  addiw        t0, a1, 272
                  c.nop
                  divw         sp, sp, s3
1805:             sltu         s9, tp, a5
                  slt          t4, a1, a3
1807:             c.or         a4, a0
                  srl          t5, s4, t0
                  add          gp, zero, t5
                  c.li         t2, -1
                  remuw        s4, s1, a1
                  bne          t0, a0, 1821f
                  c.beqz       a4, 1824f
1814:             sub          a7, t4, a2
                  csrrsi       s4, 0x340, 11
                  bltu         a2, s9, 1829f
                  c.or         a1, a1
                  slt          a7, s3, s2
                  auipc        a2, 227535
                  addw         a4, t2, sp
1821:             sraw         a0, a2, s7
                  andi         a6, s9, -1979
                  c.bnez       a1, 1831f
1824:             csrrwi       t3, 0x340, 26
                  srlw         a2, zero, t3
                  c.addw       s0, a2
                  sraw         a1, a6, s0
                  c.addi4spn   a1, sp, 144
1829:             mulhsu       a3, sp, t5
                  fence
1831:             and          a4, a7, t6
                  auipc        a2, 889762
                  csrrci       s2, 0x340, 17
                  c.nop
                  addi         tp, tp, 1293
                  sraiw        a6, s2, 2
                  slti         t0, s5, -1956
                  csrrc        tp, 0x340, a6
                  c.nop
                  csrrci       a2, 0x340, 0
                  c.sub        a2, a5
                  sraw         a6, zero, sp
                  xor          t4, t4, s8
                  c.xor        a4, s0
                  c.xor        a2, s0
                  rem          s6, s7, t1
                  sub          t3, a2, s9
                  c.and        a0, s1
                  mulhu        s10, s9, s1
                  c.andi       a3, 6
                  srli         a4, t3, 48
                  divu         t2, s2, s9
                  blt          a0, a1, 1873f
                  divw         s6, gp, zero
                  c.srai       a0, 15
                  c.add        gp, sp
                  mulhu        a0, s6, t2
                  c.addw       a2, a3
                  sraw         t3, s1, s1
                  c.nop
                  c.mv         a5, s11
                  bgeu         s2, s4, 1870f
                  slli         s10, zero, 5
                  c.addi       s0, 16
                  c.addi4spn   a0, sp, 832
                  xor          t4, a7, t6
                  c.addw       s0, a3
                  fence.i
                  c.nop
1870:             sraiw        s5, t3, 20
                  sltu         t4, a6, a1
                  c.andi       a3, -1
1873:             div          s5, s10, s6
                  sraw         t5, s11, a0
                  srai         t2, s0, 37
                  ori          s0, s5, -1613
                  mul          s10, s7, ra
                  csrrsi       t1, 0x340, 22
                  sltiu        s8, a7, 1515
                  or           zero, a0, t0
                  c.add        t0, a7
                  srlw         a2, s5, s3
                  c.mv         s9, a6
                  subw         sp, a4, zero
                  lui          t1, 339968
                  la           sp, region_1+794 #start riscv_load_store_hazard_instr_stream_1
                  sb           t4, -33(sp)
                  lbu          tp, 38(sp)
                  lb           a3, 20(sp)
                  sb           s0, 29(sp)
                  slt          a7, s8, t0
                  lbu          t4, 39(sp)
                  sb           t2, 39(sp)
                  lbu          a4, 39(sp)
                  sb           a6, 35(sp)
                  ori          s8, a5, 684
                  lb           t1, -29(sp)
                  sb           t3, -34(sp)
                  lhu          a0, -34(sp)
                  sb           a3, -11(sp)
                  lb           s3, -11(sp)
                  lb           a0, -11(sp)
                  sb           a1, -18(sp)
                  sw           t6, -18(sp)
                  lb           a5, -18(sp)
                  lb           s4, 45(sp) #end riscv_load_store_hazard_instr_stream_1
                  sllw         t4, t2, a5
                  sraw         ra, s3, t6
                  slti         s0, s7, -143
                  c.li         s7, -1
                  srai         t4, s6, 53
                  fence
                  slt          s10, a4, s2
                  c.and        a3, a4
                  slliw        s2, t1, 11
                  csrrsi       a6, 0x340, 18
                  la           t3, region_1+1055 #start load_store_instr_stream_2
                  lhu          tp, 893(t3)
                  la           a4, region_1+403 #start load_store_instr_stream_1
                  la           s10, region_1+44 #start load_store_instr_stream_0
                  lbu          s8, 14(a4)
                  lwu          s5, 13(a4)
                  sb           s9, 11(a4)
                  lb           t4, 827(s10)
                  lbu          gp, 1181(s10)
                  lbu          a1, -14(a4)
                  lb           t5, -683(t3)
                  lh           gp, -5(a4)
                  sb           a3, -6(a4)
                  lb           a1, 312(s10)
                  sb           s4, -3(a4) #end load_store_instr_stream_1
                  lb           ra, 352(t3)
                  sb           s9, 766(t3)
                  sw           a0, 364(s10)
                  sb           s7, -982(t3) #end load_store_instr_stream_2
                  lbu          s4, 1772(s10) #end load_store_instr_stream_0
                  sraiw        sp, t6, 16
                  sltu         gp, a2, a6
                  nop
                  c.and        s0, a3
                  remu         s4, ra, a1
                  c.subw       a2, a5
                  slli         t2, ra, 11
                  c.beqz       s0, 1921f
                  c.addi4spn   a2, sp, 240
                  csrrwi       s3, 0x340, 19
                  addiw        s8, ra, -1950
                  fence.i
                  mulw         zero, a1, s6
                  csrrwi       s5, 0x340, 1
                  c.and        a5, a4
                  csrrsi       s5, 0x340, 18
                  slliw        t2, a2, 0
                  c.beqz       a0, 1916f
                  srl          s5, zero, t3
                  c.li         a6, 28
1916:             c.nop
                  fence.i
                  remw         s10, t3, ra
                  sll          zero, t1, s11
                  bne          s4, a4, 1937f
1921:             c.xor        a2, s0
                  c.and        a3, s1
                  csrrci       t5, 0x340, 16
                  sraiw        t1, s5, 15
                  c.add        a2, s0
                  c.bnez       a1, 1929f
                  c.xor        a2, a2
                  remu         t4, ra, a7
1929:             c.bnez       a4, 1930f
1930:             bne          t0, t3, 1934f
                  c.slli       t2, 24
                  remu         t1, a7, a5
                  bge          t4, s5, 1937f
1934:             fence.i
                  srai         a1, t2, 14
                  beq          a5, a5, 1942f
1937:             c.sub        a4, a5
                  c.srai       a1, 5
                  csrrs        a2, 0x340, s1
                  c.slli       t3, 14
                  addiw        a3, zero, -1359
1942:             ori          a2, a3, -194
                  divuw        s10, s1, a2
                  c.srai       a5, 27
                  c.li         s2, 7
                  sltiu        a4, s10, 473
                  sltu         a4, t3, tp
                  c.addw       a4, a3
                  srli         gp, s2, 47
                  fence
                  andi         s3, a4, 364
                  fence.i
                  c.mv         a6, a3
                  auipc        s6, 592376
                  beq          s8, a2, 1966f
                  bltu         a7, ra, 1970f
                  c.li         t3, 20
                  c.subw       s0, a1
                  nop
                  c.addi4spn   a3, sp, 912
                  csrrwi       t3, 0x340, 26
                  c.subw       a5, a1
                  beq          a0, t1, 1968f
                  csrrw        t0, 0x340, s8
                  addw         sp, s5, a4
1966:             divu         ra, s5, s7
                  mulh         ra, a2, zero
1968:             sllw         t2, s9, s8
                  c.sub        a3, a2
1970:             mulhsu       a3, a7, s11
                  fence.i
                  c.addi       s10, 30
                  add          s10, a3, s0
                  bne          a6, s6, 1985f
                  remu         s6, a5, sp
                  mulhu        a2, a3, s3
                  ori          ra, t6, 609
                  bltu         t4, t1, 1995f
                  c.bnez       a5, 1999f
                  divw         ra, t6, gp
                  c.li         t1, 24
                  sraw         a6, s8, a3
                  bne          a2, t1, 2001f
                  srl          ra, s0, a7
1985:             srli         s4, s6, 63
                  c.andi       s0, -1
                  c.subw       a3, a2
                  sltiu        s6, t0, -1639
                  addi         a3, t4, 700
                  csrrsi       gp, 0x340, 0
                  bgeu         a4, a2, 2011f
                  mulh         a7, t4, a4
                  lui          s0, 723387
                  csrrs        s6, 0x340, s11
1995:             slli         ra, s11, 35
                  fence
                  c.beqz       a4, 2004f
                  c.addw       a4, s0
1999:             addw         ra, s4, s1
                  csrrs        s4, 0x340, t5
2001:             .4byte 0x00100073 # ebreak
                  rem          sp, a4, a7
                  sub          s5, tp, t6
2004:             bge          t6, t4, 2010f
                  sub          a1, a0, a3
                  divw         s5, s6, s10
                  slli         s2, s9, 29
                  bge          a5, s1, 2013f
                  divu         t4, s3, s10
2010:             sraw         a4, ra, s2
2011:             csrrs        t5, 0x340, t2
                  mul          a6, a5, s1
2013:             slli         s3, sp, 18
                  addiw        s7, tp, 462
                  fence.i
                  addw         tp, zero, s4
                  mulhsu       a1, tp, t1
                  add          a3, gp, a6
                  divw         gp, a2, s10
                  c.bnez       a3, 2021f
2021:             mul          s4, a1, a7
                  c.andi       a3, 10
                  csrrwi       a6, 0x340, 25
                  c.slli       ra, 1
                  addi         t0, s0, 558
                  andi         a1, a0, -124
                  sra          a7, a3, t4
                  remu         s0, s10, t3
                  divu         t1, a2, sp
                  csrrw        a5, 0x340, s4
                  add          t4, t6, tp
                  c.nop
                  sllw         a0, t3, t2
                  bge          t6, s1, 2054f
                  csrrw        t0, 0x340, tp
                  c.addi16sp   sp, -16
                  mulhsu       t2, gp, t5
                  srliw        t2, s10, 23
                  auipc        s3, 381680
                  sub          t5, t3, s5
                  srai         s3, t0, 31
                  remuw        t5, a4, ra
                  sra          s10, s9, gp
                  sll          ra, s2, t3
                  slti         a7, zero, 1915
                  c.sub        a1, s0
                  c.and        a5, a3
                  csrrw        t0, 0x340, t2
                  c.sub        a0, s0
                  bne          a6, s6, 2054f
                  mulhu        s9, s5, s1
                  sllw         t0, tp, a4
                  addw         s9, gp, t2
2054:             nop
                  csrrsi       s6, 0x340, 0
                  beq          s0, t5, 2073f
                  c.srai       a0, 20
                  lui          zero, 880469
                  sraw         t4, ra, zero
                  bgeu         a4, t2, 2074f
                  c.addw       a2, a2
                  addw         s6, t0, a5
                  csrrsi       s8, 0x340, 1
                  sub          a7, s7, s2
                  c.bnez       a0, 2071f
                  rem          t5, a2, s3
                  .4byte 0x00100073 # ebreak
                  rem          t0, a2, s5
                  remuw        s0, t2, s6
                  sllw         s5, s3, s7
2071:             remu         s0, t3, ra
                  subw         s0, s8, s8
2073:             c.beqz       a4, 2081f
2074:             lui          s6, 734232
                  sra          a4, a6, ra
                  csrrsi       t4, 0x340, 11
                  c.sub        a3, s1
                  c.ebreak;c.nop;
                  beq          a5, zero, 2087f
                  divw         s4, gp, a0
2081:             srl          s5, s1, s0
                  c.nop
                  c.addi       s7, -1
                  beq          t1, s11, 2101f
                  sll          t0, a3, s9
                  c.andi       a2, 19
2087:             nop
                  lui          a1, 938752
                  andi         zero, zero, -1928
                  srl          a4, a6, s9
                  slti         a0, s10, 250
                  rem          s8, a1, s7
                  divu         t4, t1, gp
                  blt          tp, s11, 2107f
                  fence.i
                  c.srli       a0, 12
                  c.sub        a5, s1
                  c.slli       ra, 1
                  mulw         s6, tp, a0
                  slli         zero, s2, 29
2101:             mulhu        tp, a6, a3
                  mulh         s2, gp, t0
                  mulw         a6, t6, s1
                  sub          t2, a0, a5
                  c.mv         s10, tp
                  fence.i
2107:             divw         s5, t5, a0
                  .4byte 0x00100073 # ebreak
                  ori          s7, ra, -1771
                  srai         a0, t4, 25
                  c.and        a0, a1
                  srlw         a7, a6, t2
                  remu         s8, a6, s6
                  andi         a0, a7, -718
                  bltu         s10, gp, 2134f
                  sra          s7, s3, s2
                  csrrw        s7, 0x340, s0
                  addiw        tp, s1, 984
                  divw         t0, s8, t4
                  c.beqz       s0, 2129f
                  sraiw        s10, a4, 5
                  csrrsi       s7, 0x340, 0
                  c.addi4spn   s0, sp, 368
                  sll          a4, a4, s6
                  c.li         s5, -1
                  xor          t3, t3, s10
                  remu         t3, a1, t2
                  and          sp, sp, s8
2129:             sra          s7, s8, a3
                  c.or         a3, a3
                  addiw        t0, a1, 1669
                  or           a1, a0, a6
                  .4byte 0x00100073 # ebreak
2134:             remuw        a4, t6, s4
                  addw         t3, a6, t4
                  divu         s0, s4, a6
                  remuw        a2, s0, a0
                  xor          a6, a0, s4
                  c.xor        a4, a5
                  sraw         s8, t6, s1
                  remw         s6, a6, t6
                  sll          s6, a4, a5
                  srlw         t5, s1, s10
                  blt          a4, s1, 2155f
                  nop
                  c.addi       a2, 2
                  csrrwi       t0, 0x340, 3
                  c.add        s9, s8
                  c.li         a5, 19
                  srlw         s9, gp, a0
                  c.addiw      t3, 22
                  c.beqz       a4, 2155f
                  and          t3, s10, a0
                  div          a0, s7, s2
2155:             sllw         t1, a0, s11
                  srli         a2, s1, 21
                  divu         tp, t1, s10
                  divw         s6, s7, t1
                  slt          s6, s10, s10
                  nop
                  rem          a6, s4, a7
                  slli         s2, a6, 52
                  slti         t5, ra, -1824
                  srl          t5, tp, s8
                  xor          sp, s2, a0
                  divuw        s10, t6, ra
                  c.andi       a4, 4
                  bge          sp, s4, 2178f
                  csrrsi       a7, 0x340, 0
                  or           s3, zero, s1
                  c.mv         s4, sp
                  addw         gp, a1, s7
                  div          a1, s5, s8
                  sltiu        s0, tp, -603
                  addw         s3, t1, t2
                  add          ra, a4, s3
                  csrrc        t1, 0x340, s4
2178:             mulhu        ra, a5, s11
                  lui          s6, 274583
                  sllw         s7, t6, s10
                  mulhu        t1, zero, sp
                  sll          a0, gp, a7
                  srliw        t3, t1, 30
                  addi         zero, a1, 33
                  c.ebreak;c.nop;
                  csrrwi       s2, 0x340, 16
                  subw         s10, s8, t0
                  bgeu         sp, ra, 2192f
                  sraw         s3, a1, s3
                  rem          s4, t2, s3
                  andi         s3, t2, -1255
2192:             c.mv         s8, s5
                  c.addiw      a7, 17
                  xor          s2, t4, a6
                  c.andi       a0, -1
                  remw         a4, s9, s3
                  bne          t1, a3, 2200f
                  c.andi       a4, -1
                  la           sp, region_1+302 #start riscv_load_store_hazard_instr_stream_4
                  sb           t6, -10(sp)
                  lh           s5, 8(sp)
                  lh           s0, -16(sp)
                  sb           s3, 7(sp)
                  sb           a3, 15(sp)
                  sb           ra, 15(sp)
                  sw           a2, 6(sp)
                  lhu          a1, -2(sp)
                  lhu          t1, 14(sp)
                  sw           a7, 14(sp)
                  sb           s2, 14(sp)
                  lhu          s4, -8(sp)
                  sb           t3, 8(sp)
                  subw         t5, t2, t3
                  lbu          t2, -9(sp)
                  sb           a5, -9(sp)
                  c.li         t4, 23
                  lbu          s2, -9(sp)
                  sb           s4, -9(sp) #end riscv_load_store_hazard_instr_stream_4
                  c.addw       a0, s0
2200:             mulhsu       ra, ra, a2
                  c.addw       a5, a5
                  srli         s9, s0, 53
                  slli         tp, a5, 49
                  srliw        a4, a7, 4
                  auipc        t1, 600894
                  c.srai       a4, 24
                  fence.i
                  blt          a2, gp, 2219f
                  c.li         a2, 0
                  c.nop
                  mulh         ra, s3, s10
                  c.add        s2, a2
                  csrrc        zero, 0x340, zero
                  csrrs        a6, 0x340, s0
                  csrrs        tp, 0x340, sp
                  c.slli       a4, 8
                  mulw         a6, zero, tp
                  csrrc        a5, 0x340, t6
2219:             c.li         a0, 4
                  mulh         s2, s6, t6
                  csrrsi       a5, 0x340, 0
                  sll          t3, t3, s11
                  c.srli       a0, 31
                  remu         tp, zero, a5
                  lui          a1, 249528
                  fence.i
                  sra          t2, s7, s4
                  mulhsu       a1, s4, sp
                  rem          s5, t4, s2
                  addi         s6, t3, -1366
                  blt          t6, t6, 2239f
                  c.li         t1, -1
                  csrrc        sp, 0x340, a1
                  slt          s3, zero, a3
                  nop
                  auipc        s0, 1047939
                  c.xor        a3, a1
                  add          s0, s9, gp
2239:             or           s7, tp, s2
                  bgeu         a5, s6, 2257f
                  srlw         a2, a7, t1
                  c.subw       a4, s0
                  mulh         t2, t4, sp
                  subw         s10, tp, gp
                  remuw        ra, t0, s0
                  c.srai       a0, 1
                  sub          t2, gp, a4
                  csrrc        s0, 0x340, t5
                  mulh         sp, s7, s2
                  ori          tp, t0, -2016
                  mulw         zero, s0, t4
                  addi         ra, s2, -123
                  div          a7, a3, t2
                  mul          t4, a7, s0
                  mulh         a7, s10, sp
                  c.sub        a3, a2
2257:             c.xor        a0, s1
                  sltiu        a7, a7, -119
                  subw         s6, a5, t5
                  divu         sp, s0, zero
                  csrrci       zero, 0x340, 0
                  bge          a5, s2, 2273f
                  c.add        t0, sp
                  rem          s6, s3, a1
                  slt          s9, tp, a7
                  addw         gp, s10, s0
                  c.addi       ra, 14
                  slli         a1, t1, 27
                  remw         s2, s9, a3
                  andi         t1, s10, -184
                  sra          s3, s9, s2
                  c.subw       a0, s0
2273:             sll          s9, a2, s10
                  sll          t2, s4, t0
                  divw         s3, t2, sp
                  ori          s5, a6, 1077
                  csrrs        s5, 0x340, t1
                  .4byte 0x00100073 # ebreak
                  srli         s4, s3, 49
                  sltiu        zero, s7, 1476
                  bgeu         a3, ra, 2282f
2282:             add          a5, t2, a2
                  slli         a6, tp, 26
                  c.xor        a3, a5
                  slt          t3, t2, t3
                  srliw        a2, a2, 17
                  mulh         t5, s6, t0
                  mulh         zero, s8, a6
                  sltu         t5, t5, s9
                  sllw         a5, a2, t0
                  or           s7, s9, gp
                  c.sub        a0, a1
                  c.or         a5, a0
                  c.subw       a5, a4
                  sub          a3, t0, t2
                  srliw        a2, s4, 8
                  sllw         s0, a4, s7
                  sra          s10, s5, s10
                  c.addiw      a5, -1
                  sub          ra, a3, t2
                  c.addw       s0, s1
                  c.srai       a1, 6
                  ori          tp, tp, -1564
                  c.bnez       a2, 2315f
                  nop
                  c.mv         t3, a5
                  sltu         s10, t4, a3
                  sraw         t4, t1, s9
                  csrrsi       s9, 0x340, 0
                  blt          a5, a6, 2315f
                  sltiu        s8, s8, 300
                  c.subw       a2, a3
                  c.lui        t1, 9
                  c.srli       a4, 26
2315:             sraiw        a4, s10, 12
                  c.add        a3, s9
                  mulhsu       s10, ra, s1
                  sraiw        tp, a4, 5
                  csrrsi       a6, 0x340, 19
                  divw         a2, s8, s8
                  srliw        s2, sp, 7
                  la           a5, region_0+1965 #start load_store_instr_stream_1
                  la           a2, region_0+1904 #start load_store_instr_stream_0
                  la           t3, region_0+1275 #start load_store_instr_stream_3
                  la           ra, region_0+329 #start load_store_instr_stream_2
                  lbu          t2, -11(a2)
                  lhu          s3, -177(t3)
                  sb           t6, -528(t3)
                  lb           t2, 2(ra)
                  lb           zero, -14(a5)
                  sh           t2, -15(ra)
                  sb           t6, -23(a5)
                  lbu          a6, 147(t3)
                  lbu          t2, -36(a5)
                  lwu          a1, 7(ra)
                  lw           s8, -5(a5)
                  lh           a0, -623(t3)
                  lb           s8, -7(a2)
                  sh           s8, -13(ra)
                  c.sw         a1, 28(a2)
                  lb           sp, -42(a5)
                  lb           s8, -1214(t3)
                  sb           s8, 22(a5)
                  sb           s1, 29(a2)
                  lb           s10, 326(t3)
                  sb           a6, 43(a2)
                  lbu          s6, 32(a5) #end load_store_instr_stream_1
                  sh           s2, 13(ra)
                  lb           s5, -1096(t3) #end load_store_instr_stream_3
                  lbu          t1, -126(a2)
                  lh           s2, -206(a2)
                  sb           t0, 2(ra) #end load_store_instr_stream_2
                  lb           t5, -147(a2) #end load_store_instr_stream_0
                  c.or         a1, s0
                  remu         a0, s11, s8
                  addiw        s7, s2, 1438
                  sllw         a0, s3, a5
                  srliw        t5, a6, 22
                  sltiu        a5, s7, 693
                  srlw         s0, a4, ra
                  c.add        s9, t2
                  csrrs        t5, 0x340, s4
                  srli         t5, s11, 44
                  mulw         t1, a1, gp
                  sub          a1, a2, t4
                  c.nop
                  srli         s0, tp, 53
                  addiw        s4, zero, 22
                  csrrc        a1, 0x340, s4
                  addi         t4, t1, -1200
                  c.and        a2, s1
                  sraw         s5, a2, a5
                  slli         a3, tp, 12
                  c.subw       s0, a4
                  csrrc        s7, 0x340, zero
                  c.addw       a1, a0
                  c.addi4spn   a5, sp, 48
                  andi         t5, ra, -1576
                  bltu         a0, s0, 2365f
                  srliw        a7, a2, 21
                  c.srli       a1, 11
                  remu         s10, s8, s0
                  sraw         a5, t1, s7
                  c.mv         s4, t6
                  c.addw       a3, a0
                  c.mv         t1, gp
                  bge          t0, s2, 2359f
                  or           a1, s9, t0
                  c.addi16sp   sp, 384
                  sltu         s3, s3, zero
2359:             c.addi       s0, 17
                  c.nop
                  c.or         a0, a0
                  bge          tp, t4, 2369f
                  srliw        t0, t5, 23
                  c.bnez       a3, 2365f
2365:             beq          a3, a1, 2382f
                  c.addiw      a1, 31
                  sra          s3, a6, ra
                  fence
2369:             csrrc        s10, 0x340, a6
                  c.add        a2, s6
                  fence.i
                  andi         a1, t6, -273
                  and          t0, s2, s0
                  csrrwi       t2, 0x340, 24
                  c.srli       a2, 22
                  nop
                  csrrsi       t4, 0x340, 0
                  slli         s6, ra, 9
                  addi         a4, s3, -492
                  srl          a4, t2, s6
                  srlw         a3, s1, s3
2382:             c.andi       a1, -1
                  bne          sp, ra, 2388f
                  c.addw       a2, a5
                  auipc        s3, 944086
                  srliw        a0, a3, 30
                  addw         a0, a3, s8
2388:             mulhu        a4, s6, gp
                  slliw        s6, a6, 19
                  sllw         s9, a3, gp
                  beq          s11, t1, 2409f
                  slti         ra, a0, -1734
                  mul          a2, zero, s11
                  bne          s5, t1, 2405f
                  auipc        s9, 859566
                  auipc        s4, 528390
                  c.srai       a5, 23
                  slliw        a2, t1, 19
                  slliw        s6, a2, 30
                  divw         s0, t3, s8
                  c.xor        a2, a3
                  c.addi       s10, 31
                  remw         gp, s9, t1
                  slli         s10, s7, 58
2405:             beq          a0, s3, 2412f
                  divuw        a3, s0, s1
                  c.li         s9, 21
                  csrrc        s3, 0x340, t3
2409:             fence
                  addiw        s6, gp, -94
                  or           t4, a4, t2
2412:             sraiw        a2, t3, 23
                  ld           a4, 8(s11)
                  andi         a6, a6, -644
                  divu         s4, ra, s9
                  addw         a2, s11, s8
                  addi         s11, s11, 32
                  .4byte 0x00100073 # ebreak
4117:             addi x8, x14, 0
4117:             c.jalr x8
sub_4:            add          a1, a5, zero
                  addi         s11, s11, -72
                  sd           a4, 8(s11)
                  fence
                  slt          a3, s0, t1
                  la           t3, region_0+1082 #start load_store_instr_stream_1
                  la           a1, region_0+1390 #start load_store_instr_stream_0
                  lb           s6, 55(a1)
                  lb           a7, 46(a1)
                  sw           t2, 214(a1)
                  lbu          t5, 64(t3)
                  lbu          a3, 57(a1)
                  ld           a7, -10(t3)
                  lhu          t0, 44(a1)
                  lh           s10, -4(t3)
                  lb           tp, -209(a1)
                  lb           t0, 112(a1)
                  sb           t6, 44(t3)
                  ld           s0, -30(a1)
                  lbu          s3, -17(t3)
                  lbu          s9, 119(a1)
                  sb           zero, -5(t3)
                  sd           sp, 54(t3) #end load_store_instr_stream_1
                  lbu          a5, 107(a1) #end load_store_instr_stream_0
                  la           a4, region_1+551 #start riscv_load_store_hazard_instr_stream_0
                  c.sub        a2, s1
                  sh           t5, 531(a4)
                  sb           ra, 531(a4)
                  lhu          s4, 531(a4)
                  lh           t1, 531(a4)
                  lbu          t4, 531(a4)
                  sh           t1, 1003(a4)
                  sh           t5, 1003(a4)
                  c.li         s4, -1
                  sh           s11, 1003(a4)
                  srai         zero, t0, 51
                  sra          t4, gp, s9
                  sh           s7, 1003(a4)
                  sh           s2, 1003(a4)
                  lh           a5, 1003(a4)
                  lbu          a1, 538(a4)
                  lbu          t2, 538(a4) #end riscv_load_store_hazard_instr_stream_0
                  la           t4, region_0+1423 #start load_store_instr_stream_1
                  lbu          t3, 206(t4)
                  la           s5, region_1+1155 #start load_store_instr_stream_0
                  lbu          t0, -5(t4)
                  lb           t2, -26(s5)
                  lhu          s3, -3(t4)
                  lbu          s0, -27(t4)
                  lb           a7, -113(t4)
                  lhu          a2, -29(s5)
                  sh           s6, 1(s5)
                  lhu          sp, 253(t4)
                  lbu          zero, 0(t4)
                  lbu          s6, 47(s5)
                  lbu          ra, 20(t4)
                  sb           a1, 18(s5)
                  lhu          t3, 189(t4) #end load_store_instr_stream_1
                  lbu          sp, 12(s5)
                  sb           s11, -46(s5) #end load_store_instr_stream_0
sub_4_2:          jal          a4, 12f
0:                c.j          5f
1:                jal          t1, 20f
2:                jal          t1, 9f
3:                jal          ra, 0b
4:                c.j          14f
5:                jal          t1, 19f
6:                c.j          10f
7:                c.j          13f
8:                c.j          17f
9:                c.j          4b
10:               c.j          7b
11:               jal          t1, 15f
12:               c.j          2b
13:               jal          t2, 1b
14:               jal          ra, 3b
15:               c.j          8b
16:               jal          ra, 11b
17:               c.j          6b
18:               jal          ra, 16b
19:               jal          ra, 18b
20:               remuw        s5, a4, sp
                  la           s10, region_0+1199 #start riscv_load_store_rand_instr_stream_1
                  sh           s9, -759(s10)
                  srli         gp, tp, 33
                  lbu          a7, -472(s10)
                  lwu          t3, -935(s10)
                  lb           a6, -508(s10)
                  add          s3, t5, gp
                  lb           a3, -818(s10)
                  srai         ra, a3, 58
                  sb           s2, -618(s10)
                  lb           a6, -652(s10)
                  sb           a1, 388(s10)
                  lb           a1, 502(s10)
                  sh           tp, -263(s10)
                  c.li         t1, -1
                  sltiu        sp, s10, -996
                  ori          t5, a6, -175
                  lbu          t3, -259(s10)
                  ld           a0, -327(s10)
                  sltu         t3, a7, t4
                  lbu          t0, -386(s10)
                  lbu          a6, 561(s10)
                  sb           t2, -60(s10)
                  lh           t3, 439(s10)
                  sb           s6, 562(s10)
                  lbu          s5, -80(s10)
                  andi         a7, s6, -1516
                  csrrsi       s9, 0x340, 22
                  lbu          ra, -780(s10)
                  c.addi4spn   a0, sp, 992
                  mulhu        s8, a1, t5
                  lb           t5, -462(s10)
                  lwu          sp, -559(s10)
                  and          s8, s4, a1
                  lb           sp, 734(s10)
                  sb           t4, -958(s10)
                  c.addiw      s6, 1
                  ori          s5, s11, 666
                  lbu          a5, -709(s10)
                  .4byte 0x00100073 # ebreak
                  sb           s7, 82(s10) #end riscv_load_store_rand_instr_stream_1
                  la           s9, region_1+1979 #start load_store_instr_stream_2
                  la           s8, region_1+1295 #start load_store_instr_stream_0
                  la           tp, region_1+1839 #start load_store_instr_stream_4
                  lh           s2, 125(s8)
                  la           t1, region_1+1615 #start load_store_instr_stream_1
                  sh           s10, 251(s8)
                  lh           a0, 145(tp)
                  la           a7, region_1+31 #start load_store_instr_stream_3
                  lhu          a6, 3(t1)
                  lhu          t2, -17(s9)
                  sb           ra, -18(tp)
                  lhu          a0, -225(s8)
                  lwu          t3, -7(a7)
                  sb           s1, -50(s9)
                  lbu          a3, -89(s8)
                  lbu          gp, 15(a7)
                  lbu          a0, -205(tp)
                  sb           s1, 8(a7)
                  lbu          s10, -64(s8)
                  lhu          s4, 105(s8)
                  lh           a5, 11(a7)
                  sb           s4, 108(tp)
                  lh           s3, -33(s9)
                  lb           gp, -38(s9)
                  lbu          t4, 30(tp)
                  lw           s2, 5(s8)
                  lbu          s3, -1(t1)
                  sw           s11, -55(s9)
                  lb           sp, -9(a7)
                  lbu          t2, 16(s9)
                  lbu          s0, 115(tp)
                  lh           s5, -59(s9)
                  lb           t3, 234(s8)
                  sb           s3, 26(t1)
                  lbu          a6, -14(a7) #end load_store_instr_stream_3
                  sd           s3, 57(tp) #end load_store_instr_stream_4
                  sb           s7, -57(s9)
                  lb           a2, -27(t1)
                  lw           s2, -11(s9) #end load_store_instr_stream_2
                  lb           s5, -78(s8)
                  sb           t5, 16(t1)
                  lbu          s4, -14(t1) #end load_store_instr_stream_1
                  lw           t2, 109(s8) #end load_store_instr_stream_0
                  la           t2, region_0+442 #start riscv_load_store_rand_instr_stream_0
                  lbu          a7, 389(t2)
                  divw         zero, s2, t3
                  lbu          t3, 511(t2)
                  divu         a4, s8, t5
                  sraiw        a1, a2, 6
                  sh           a2, 1520(t2)
                  lb           gp, 1148(t2)
                  csrrsi       t1, 0x340, 0
                  sh           s0, 660(t2)
                  sltu         tp, s7, t5
                  div          s5, a4, t3
                  lbu          s8, 170(t2)
                  c.addi       s0, 4
                  c.nop
                  sb           t3, 789(t2)
                  sraiw        s3, s3, 24
                  lb           tp, 1322(t2)
                  slliw        s4, s2, 12
                  sb           t1, 1363(t2)
                  divu         a0, a5, t0
                  slt          a4, s0, a5
                  sll          zero, t3, s6
                  sb           tp, 1513(t2)
                  mulh         ra, s6, a5
                  c.or         a2, s1
                  and          a2, s2, t0
                  c.andi       a0, 5
                  divw         a2, t4, s8
                  lb           s2, -175(t2) #end riscv_load_store_rand_instr_stream_0
                  addi         s0, zero, 8 #init loop 1 counter
                  mulw         t0, a1, a3
                  c.li         s2, -1
                  addi         zero, zero, 0 #init loop 1 limit
                  mulhsu       s9, s4, gp
sub_4_8_1_t:      c.li         a3, -1
                  addi         s0, s0, -4 #update loop 1 counter
                  srli         s5, zero, 38
                  andi         sp, t6, 790
                  or           a0, gp, t2
                  addi         t4, zero, -6 #init loop 0 counter
                  c.or         a4, a0
                  mulh         a6, a3, a2
                  slti         s2, s1, -1239
                  addi         a7, zero, 10 #init loop 0 limit
sub_4_8_0_t:      remw         a4, a1, a1
                  srli         s10, s10, 24
                  addi         t4, t4, 4 #update loop 0 counter
                  blt          t4, a7, sub_4_8_0_t #branch for loop 0
                  fence
                  addw         t0, a4, zero
                  c.beqz       s0, sub_4_8_1_t #branch for loop 1
                  c.srai       a4, 30
                  la           a5, region_1+838 #start riscv_hazard_instr_stream_0
                  c.add        s8, a2
                  c.addi4spn   s0, sp, 480
                  sb           sp, 21(a5)
                  sh           s8, 64(a5)
                  divuw        a1, s0, a1
                  c.srai       s0, 28
                  lh           a2, 48(a5)
                  lbu          a2, -47(a5)
                  srl          s0, a7, a2
                  nop
                  div          a2, sp, s8
                  sh           a7, 10(a5)
                  slli         sp, a2, 50
                  sltu         s0, a1, a2
                  c.subw       a2, s0
                  c.li         a7, 13
                  sllw         s0, a1, a2
                  remw         sp, a1, a1
                  c.slli       s8, 12
                  lb           sp, -14(a5)
                  srlw         sp, a2, s8
                  sd           sp, 42(a5)
                  lb           a1, 4(a5)
                  lui          sp, 126563
                  slt          s0, s0, a2
                  andi         a2, s0, 1043
                  lb           a1, 34(a5)
                  sltiu        a1, a1, 1919
                  csrrsi       a7, 0x340, 3
                  lbu          s0, -53(a5)
                  sw           s0, 14(a5)
                  c.andi       s0, 22
                  remuw        a7, a7, a1
                  csrrc        sp, 0x340, sp
                  sltiu        a7, a1, -1938
                  ori          a7, s0, 1685
                  sub          sp, a2, a2
                  fence
                  c.or         a1, a1
                  sb           sp, -25(a5) #end riscv_hazard_instr_stream_0
sub_4_3:          jal          a4, 3f
0:                jal          ra, 20f
1:                jal          ra, 19f
2:                c.j          14f
3:                jal          t0, 22f
4:                c.j          21f
5:                c.j          11f
6:                jal          ra, 16f
7:                c.j          4b
8:                c.j          17f
9:                jal          ra, 23f
10:               c.j          15f
11:               jal          gp, 9b
12:               jal          t4, 6b
13:               c.j          1b
14:               c.j          18f
15:               jal          ra, 0b
16:               c.j          10b
17:               jal          s0, 13b
18:               jal          ra, 5b
19:               c.j          24f
20:               c.j          2b
21:               jal          ra, 8b
22:               c.j          12b
23:               c.j          7b
24:               csrrw        a7, 0x340, s2
                  la           t5, region_1+1636 #start riscv_hazard_instr_stream_1
                  sh           t4, 226(t5)
                  div          t4, ra, tp
                  lb           t4, -87(t5)
                  lh           tp, 226(t5)
                  remw         t4, t0, t0
                  csrrci       tp, 0x340, 29
                  remu         t4, t0, t0
                  add          tp, tp, a3
                  lb           tp, 174(t5)
                  c.srli       a3, 4
                  mul          t4, s2, tp
                  srai         tp, ra, 42
                  lb           tp, -233(t5)
                  sb           ra, 247(t5)
                  csrrw        ra, 0x340, s2
                  slli         s2, t0, 34
                  remw         t0, a3, t4
                  divuw        tp, tp, a3
                  lhu          a3, -226(t5)
                  sub          a3, s2, t0
                  mulw         t0, t4, tp
                  lbu          a3, -207(t5)
                  csrrsi       ra, 0x340, 19
                  rem          ra, s2, ra
                  csrrw        t0, 0x340, t0
                  addiw        a3, t0, -666
                  remu         tp, tp, ra
                  sb           tp, 109(t5)
                  lhu          ra, -28(t5)
                  sh           t4, 208(t5)
                  csrrc        ra, 0x340, s2
                  mulh         t0, tp, t0
                  lb           t0, -11(t5)
                  c.addw       a3, a3
                  lhu          a3, 22(t5)
                  slliw        s2, t0, 25
                  c.addi       ra, 3
                  sb           a3, -26(t5)
                  sh           tp, -30(t5)
                  slti         t4, ra, 169
                  sltu         s2, tp, ra
                  sh           t0, 86(t5)
                  sb           t0, -30(t5)
                  lb           s2, 147(t5)
                  lbu          s2, -104(t5) #end riscv_hazard_instr_stream_1
                  xor          a1, a7, sp
                  sllw         zero, t4, a5
                  sltu         t5, s6, a5
                  csrrw        a3, 0x340, t3
                  remw         s6, s2, gp
                  c.xor        a2, a3
                  c.sub        s0, s0
                  c.xor        s0, a1
                  remu         a7, a4, a1
                  and          zero, a4, s11
                  addiw        t1, s11, 1854
                  mul          zero, t1, zero
                  csrrs        a0, 0x340, s0
                  slti         t0, s10, 1550
                  sll          s2, tp, s4
                  divu         tp, s5, a1
                  fence.i
                  c.addw       a2, a3
                  bge          t4, a3, 20f
                  fence
20:               c.sub        a0, s0
                  bgeu         s11, t4, 41f
                  c.sub        a0, s1
                  bltu         s11, s9, 34f
                  csrrci       gp, 0x340, 24
                  subw         s0, tp, a0
                  sra          t0, s8, t2
                  mul          s4, a1, s9
                  sra          a2, a7, t4
                  beq          t3, a0, 33f
                  c.srli       a2, 9
                  xor          t0, s0, t3
                  addiw        t0, t4, 1937
33:               csrrwi       sp, 0x340, 4
34:               addiw        s2, ra, -1559
                  slt          t5, a6, s9
                  mulhu        s0, s6, a6
                  blt          ra, s4, 52f
                  and          s9, sp, s4
                  remuw        s6, zero, s4
                  xor          ra, s11, t4
41:               c.mv         a7, t5
                  fence.i
                  c.andi       a3, -1
                  sraiw        t1, a1, 10
                  mulhu        a7, tp, zero
                  c.addi16sp   sp, -16
                  divw         s2, a5, a0
                  c.ebreak;c.nop;
                  csrrwi       a4, 0x340, 9
                  csrrwi       zero, 0x340, 27
                  c.nop
52:               csrrwi       t0, 0x340, 2
                  and          s3, sp, t4
                  csrrw        s4, 0x340, a3
                  bne          t5, a3, 74f
                  divw         a4, gp, a1
                  bltu         a6, s2, 71f
                  mul          t0, t2, t3
                  bgeu         t5, zero, 64f
                  sltu         s9, tp, a2
                  c.andi       a2, -1
                  c.addiw      a1, -1
                  srl          a7, a3, a0
64:               c.and        s0, a1
                  sub          sp, s9, a5
                  sra          tp, t3, a7
                  mulw         s4, a1, t4
                  mulhu        s7, s10, s11
                  slli         t1, t1, 40
                  c.xor        a2, a5
71:               addw         sp, a2, a3
                  sll          gp, a4, s6
                  mulw         a2, a4, a7
74:               rem          s2, gp, t5
                  bne          s10, s6, 87f
                  srl          a3, tp, s3
                  c.and        a4, s1
                  subw         s0, t4, a6
                  c.addw       a4, a2
                  rem          gp, a5, s10
                  c.addw       s0, a1
                  sltu         sp, a0, a3
                  srlw         tp, a4, s10
                  c.and        s0, s0
                  sllw         s7, s11, s11
                  c.or         a0, a4
87:               srl          a5, a3, s4
                  remuw        gp, s3, a5
                  and          s3, s0, a6
                  c.and        a2, a5
                  divuw        s4, t5, s4
                  sll          s7, a7, s10
                  mulhsu       t5, zero, s5
                  la           ra, region_1+1556 #start riscv_load_store_hazard_instr_stream_1
                  lbu          s5, 237(ra)
                  lbu          a0, 237(ra)
                  addi         sp, t5, -1757
                  sb           s8, 237(ra)
                  lbu          s10, 237(ra)
                  sb           ra, -414(ra)
                  lh           s9, -414(ra)
                  ld           s4, -660(ra)
                  lwu          s8, -660(ra)
                  sb           a7, 269(ra)
                  lbu          t1, 424(ra)
                  lbu          tp, -1086(ra)
                  lbu          zero, -1086(ra)
                  sb           s0, -1086(ra) #end riscv_load_store_hazard_instr_stream_1
                  auipc        a4, 69143
                  remw         a2, t1, t0
                  addiw        a4, t0, 1594
                  mulhsu       s7, s5, ra
                  c.add        tp, s0
                  srli         s0, t2, 34
                  bgeu         s5, t0, 119f
                  csrrci       s7, 0x340, 0
                  sltu         t0, s7, t6
                  csrrs        s10, 0x340, gp
                  sraw         a5, t0, s8
                  sltu         s6, a5, a5
                  csrrci       a2, 0x340, 0
                  c.and        a4, s1
                  bne          zero, sp, 121f
                  remu         a3, s6, a3
                  csrrw        s6, 0x340, s8
                  lui          s3, 702486
                  c.ebreak;c.nop;
                  and          a1, s7, t0
                  sllw         a6, s7, tp
                  add          t5, tp, a1
                  c.addi16sp   sp, -16
                  mulhu        tp, s5, s4
                  c.add        t0, s6
119:              addw         t0, s4, t3
                  c.srai       a0, 20
121:              c.srli       a5, 4
                  srai         s4, s4, 6
                  c.xor        a1, s1
                  blt          a1, s7, 132f
                  beq          t4, s5, 134f
                  csrrwi       gp, 0x340, 9
                  c.lui        t1, 1
                  c.srai       a0, 10
                  sraw         tp, t1, s3
                  slliw        s7, a1, 5
                  c.andi       a0, 29
132:              mulh         a2, a7, t4
                  c.subw       a4, a5
134:              c.add        t2, s2
                  srl          s0, t0, ra
                  xori         s5, a2, 484
                  c.addi16sp   sp, 256
                  csrrs        t5, 0x340, a2
                  c.srli       a0, 27
                  nop
                  mulhu        a7, s9, s11
                  remw         t1, s0, a4
                  c.and        a1, a2
                  divu         gp, a6, a5
                  c.xor        s0, a2
                  fence
                  srliw        s6, t4, 13
                  .4byte 0x00100073 # ebreak
                  remu         t5, t5, a0
                  srai         t4, a5, 57
                  csrrc        a7, 0x340, s11
                  divu         s8, t0, gp
                  c.slli       s9, 17
                  bne          a3, a7, 161f
                  mulhu        tp, s5, a2
                  mulhsu       a1, s4, t4
                  mulw         s4, t2, s10
                  srliw        t2, s2, 27
                  csrrci       a2, 0x340, 24
                  c.addiw      t3, 29
161:              c.nop
                  c.lui        s9, 13
                  or           s3, t1, t1
                  sraiw        t2, a2, 6
                  sraiw        s8, a5, 12
                  beq          a0, zero, 176f
                  auipc        s8, 872967
                  xori         s8, sp, -891
                  sraiw        sp, t1, 8
                  csrrci       s0, 0x340, 0
                  addw         sp, s5, s11
                  csrrc        t1, 0x340, s9
                  bne          a7, a1, 178f
                  fence
                  fence.i
176:              .4byte 0x00100073 # ebreak
                  c.srli       s0, 5
178:              c.and        a1, a5
                  add          a7, s7, t3
                  addw         zero, tp, t0
                  xori         a0, a5, -1104
                  csrrci       a5, 0x340, 0
                  sllw         a0, gp, t2
                  addi         t0, zero, 918
                  sllw         a6, s0, t3
                  and          s3, s2, s1
                  slti         a2, a1, -1097
                  lui          s10, 961112
                  c.subw       a4, a5
                  blt          s9, ra, 195f
                  remw         ra, a2, t0
                  srai         t4, t5, 44
                  lui          s0, 997997
                  ori          t5, a1, 1420
195:              srl          a0, ra, s0
                  subw         ra, a6, gp
                  auipc        t2, 546525
                  remu         s4, a7, s10
                  add          a3, s7, s10
                  .4byte 0x00100073 # ebreak
                  subw         gp, s7, a5
                  bgeu         gp, zero, 207f
                  csrrw        a5, 0x340, s8
                  slliw        tp, a5, 13
                  div          a7, zero, a0
                  sllw         s10, t5, a4
207:              sltu         tp, a4, s11
                  blt          a5, a7, 227f
                  c.lui        a5, 6
                  xori         s2, t3, 2011
                  bltu         t4, s6, 229f
                  c.slli       s4, 29
                  c.addi4spn   a4, sp, 208
                  srli         a0, ra, 13
                  sub          t2, s7, gp
                  sraiw        gp, s11, 1
                  auipc        sp, 940720
                  fence
                  mulhsu       t1, zero, ra
                  c.andi       a3, -1
                  add          a5, a7, s5
                  ori          s2, s0, 1827
                  mulw         s5, sp, t4
                  csrrci       sp, 0x340, 15
                  sraiw        a4, t1, 28
                  blt          t5, t5, 237f
227:              xor          s10, a6, t1
                  c.subw       a0, s1
229:              nop
                  sra          t1, s6, a1
                  csrrw        zero, 0x340, a7
                  or           a4, s5, t1
                  csrrwi       s7, 0x340, 20
                  mulw         s2, s5, s3
                  c.addi16sp   sp, 128
                  bge          s11, gp, 256f
237:              c.add        a4, s10
                  addw         s7, zero, s11
                  c.subw       s0, s1
                  and          s9, a1, s10
                  c.addi       a1, 1
                  c.addi4spn   a2, sp, 656
                  csrrs        t0, 0x340, s9
                  sltu         a3, a1, a2
                  srlw         s9, a4, s8
                  bge          a0, s11, 250f
                  bgeu         s8, a7, 267f
                  sll          t3, zero, s10
                  mulh         a0, s1, s9
250:              c.bnez       a3, 252f
                  c.addi       a1, -1
252:              mul          gp, t2, s0
                  div          gp, s10, t3
                  sraw         a0, s10, zero
                  c.addw       s0, a3
256:              xor          t4, s8, sp
                  fence
                  beq          s8, a0, 267f
                  nop
                  la           s6, region_1+1525 #start load_store_instr_stream_1
                  lbu          s3, 12(s6)
                  la           t3, region_0+1946 #start load_store_instr_stream_0
                  sb           a7, 12(s6)
                  sb           t3, -15(s6)
                  lbu          t5, -8(s6)
                  sb           a5, 44(t3)
                  sh           t2, -64(t3)
                  lb           t2, -57(t3)
                  sb           t6, 30(t3)
                  sh           s10, 42(t3)
                  lbu          s8, -9(t3)
                  lh           s8, 15(s6) #end load_store_instr_stream_1
                  sb           a3, -3(t3)
                  sh           s8, -16(t3)
                  lb           tp, -28(t3) #end load_store_instr_stream_0
                  and          s4, t5, s7
                  addiw        s5, s3, -1882
                  divuw        zero, s0, s2
                  sll          a0, sp, sp
                  c.srli       a4, 22
                  and          s6, s10, a7
                  srlw         gp, tp, a2
267:              csrrsi       a2, 0x340, 6
                  mulhsu       t2, t5, a7
                  divw         t4, s6, sp
                  divw         a2, s1, t0
                  slli         a0, ra, 59
                  addiw        a0, a1, 1236
                  remu         s2, t3, a5
                  csrrw        s5, 0x340, ra
                  rem          a1, a5, ra
                  bgeu         t0, s7, 286f
                  c.sub        a5, a3
                  xor          a3, sp, t3
                  remw         t4, s6, s11
                  lui          s7, 730595
                  csrrc        s7, 0x340, a5
                  rem          tp, s0, t1
                  .4byte 0x00100073 # ebreak
                  sraw         t2, tp, a4
                  c.srai       a2, 1
286:              ori          s3, s8, 1735
                  c.bnez       s0, 295f
                  xori         s3, a1, -278
                  or           s6, t5, t6
                  c.slli       ra, 5
                  srliw        tp, s1, 16
                  remu         s0, t2, a6
                  c.add        a7, s10
                  sub          t1, a1, t0
295:              mulhsu       sp, s10, s1
                  c.lui        a2, 20
                  c.addw       a2, a4
                  c.beqz       a5, 316f
                  addi         t0, t1, 640
                  c.slli       a3, 24
                  srli         a0, t4, 38
                  slt          gp, s3, t1
                  srai         s0, s3, 53
                  remu         s6, s8, s11
                  c.addiw      a4, -1
                  add          s8, a4, ra
                  sll          zero, s3, a4
                  addiw        a3, s10, 781
                  ori          s3, s11, -922
                  slli         ra, a6, 7
                  csrrs        a5, 0x340, t2
                  bgeu         s3, ra, 326f
                  bne          s3, s4, 324f
                  bge          zero, s0, 327f
                  c.addi       a5, -1
316:              csrrsi       s9, 0x340, 0
                  bge          t4, t1, 322f
                  slti         s7, zero, -656
                  c.srli       a0, 10
                  c.srli       s0, 7
                  slli         gp, t4, 9
322:              addi         ra, s7, 1382
                  lui          tp, 273139
324:              bne          s5, t0, 336f
                  or           a2, t2, t6
326:              auipc        a0, 543626
327:              auipc        s7, 63497
                  fence
                  sllw         tp, t1, zero
                  csrrwi       s8, 0x340, 11
                  addi         zero, gp, -1291
                  srai         s0, s0, 3
                  addw         t0, s8, a1
                  srai         a1, t3, 60
                  div          t3, t0, s3
336:              andi         s9, sp, -505
                  srliw        a6, sp, 16
                  c.addi4spn   a5, sp, 448
                  sll          s8, s0, a4
                  xor          t3, s0, t3
                  add          a6, s7, sp
                  mulw         s8, t0, s10
                  c.mv         t1, t1
                  bne          s0, t4, 354f
                  bgeu         a0, tp, 354f
                  c.srai       a2, 12
                  csrrw        ra, 0x340, s7
                  c.sub        a2, a2
                  subw         s6, s0, t5
                  c.addiw      a6, -1
                  sraw         sp, s1, s3
                  andi         s5, t3, -574
                  c.add        s0, s10
354:              add          s8, s8, s5
                  c.lui        a7, 7
                  srai         s6, a0, 28
                  bgeu         tp, s1, 361f
                  c.slli       s9, 11
                  bge          a3, t4, 379f
                  beq          a5, t2, 378f
361:              csrrc        sp, 0x340, a6
                  addiw        s9, tp, -760
                  auipc        s0, 298684
                  sraiw        t3, s11, 7
                  c.sub        a5, s0
                  sub          t3, ra, t3
                  xori         t4, a1, -761
                  .4byte 0x00100073 # ebreak
                  sra          t0, s11, a6
                  sraw         s7, t0, a4
                  bne          tp, a5, 390f
                  c.add        s8, t5
                  slt          a7, s11, zero
                  csrrc        t1, 0x340, s1
                  csrrci       gp, 0x340, 11
                  srai         t4, t1, 43
                  blt          s0, a2, 382f
378:              srlw         t2, s0, s9
379:              auipc        s4, 445220
                  mulhsu       s10, t5, tp
                  c.addw       a3, a5
382:              bne          a2, a0, 401f
                  c.addi4spn   a1, sp, 752
                  blt          a1, gp, 403f
                  fence
                  fence
                  mul          s4, s0, t3
                  c.and        a0, a5
                  xor          a6, s7, s11
390:              c.srli       a3, 17
                  divw         s2, a3, t6
                  subw         s5, a5, s7
                  c.srai       a4, 24
                  mulhu        s5, sp, s0
                  sraw         gp, a0, tp
                  add          t1, sp, t3
                  sll          s8, a6, a1
                  c.srai       a3, 27
                  divuw        s6, s5, s1
                  sll          zero, s3, zero
401:              sraiw        s5, a1, 19
                  c.srai       a5, 4
403:              sltu         a7, a7, a0
                  csrrci       t1, 0x340, 25
                  c.srli       a0, 26
                  slli         s0, sp, 24
                  sra          t0, s7, s2
                  mulhu        a7, s6, a7
                  c.lui        s6, 28
                  addiw        a4, t1, -204
                  sraiw        zero, t5, 3
                  nop
                  c.addi16sp   sp, -16
                  slt          t2, t4, gp
                  andi         t2, tp, 1388
                  addi         t0, s0, -767
                  csrrs        t0, 0x340, a0
                  c.srli       a3, 27
                  sra          s2, t3, zero
                  mulh         a3, s10, s4
                  c.li         t4, 12
                  c.andi       a3, 19
                  srai         gp, s3, 15
                  c.li         s0, 20
                  remw         a1, sp, s0
                  rem          s6, a1, zero
                  divuw        t5, s0, s11
                  remw         a3, t4, s9
                  subw         a5, s7, t1
                  srai         sp, t4, 1
                  c.srai       a2, 11
                  fence.i
                  add          a6, a3, s0
                  csrrwi       s10, 0x340, 10
                  ori          a5, s8, -1635
                  remw         s3, s0, gp
                  c.ebreak;c.nop;
                  sraiw        a1, s11, 22
                  c.slli       tp, 17
                  c.or         a3, a4
                  c.add        s10, a7
                  csrrsi       t5, 0x340, 0
                  remu         s6, t2, t3
                  nop
                  c.slli       a3, 31
                  bge          s1, t1, 448f
                  sltu         a3, t5, a4
448:              c.addi       s8, -1
                  bgeu         a5, s1, 463f
                  slliw        s6, s3, 13
                  remu         s4, s0, s9
                  c.ebreak;c.nop;
                  rem          t0, a2, s3
                  lui          t1, 755915
                  sraw         t0, t3, s5
                  csrrsi       sp, 0x340, 0
                  sra          a1, a2, t5
                  sll          t0, t6, s9
                  c.add        gp, a2
                  slliw        s9, s6, 11
                  div          t1, s6, a4
                  slti         s9, t1, 1676
463:              slt          t2, t3, t4
                  srl          sp, t3, s10
                  rem          sp, s10, s9
                  c.andi       a2, -1
                  c.addiw      a0, -1
                  nop
                  mulw         s2, a2, s9
                  c.ebreak;c.nop;
                  andi         sp, s4, -125
                  csrrs        s8, 0x340, s10
                  nop
                  c.xor        a0, a2
                  lui          s0, 912699
                  c.srai       a4, 26
                  c.srli       a1, 9
                  c.sub        a2, a2
                  nop
                  csrrw        zero, 0x340, s0
                  divu         s0, a5, a7
                  divu         t4, s7, t4
                  c.addw       a1, s1
                  c.addi16sp   sp, 32
                  fence.i
                  c.srai       a5, 21
                  andi         t0, a0, -749
                  slli         t2, s9, 50
                  csrrc        s3, 0x340, zero
                  subw         a2, t3, gp
                  or           a5, sp, a3
                  sltiu        s5, s1, 602
                  div          zero, s3, a2
                  c.add        t2, a4
                  or           a3, a2, a2
                  slti         a5, s0, -1029
                  slli         s3, t1, 27
                  lui          gp, 48860
                  c.subw       a3, s0
                  addiw        sp, sp, 421
                  c.sub        a3, a4
                  la           s2, sub_5
                  srli         ra, a2, 19
                  csrrs        a2, 0x340, a3
                  addi         s2, s2, 187
                  c.add        t0, t0
                  srl          t5, s1, sp
                  slliw        a1, s6, 15
                  mulhu        t4, s7, sp
sub_4_j7:         jalr         a4, s2, -186 #jump sub_4 -> sub_5
                  c.lui        t0, 1
                  mulhu        t4, t5, zero
                  .4byte 0x00100073 # ebreak
                  sllw         s5, tp, a7
                  c.addiw      t5, 21
                  slliw        t5, s8, 4
                  slti         a3, t5, -1778
                  sraiw        a7, a1, 17
                  csrrc        t4, 0x340, t1
                  c.srli       a3, 26
                  csrrsi       zero, 0x340, 0
                  c.slli       s7, 7
                  xori         tp, s8, 1394
                  ori          t3, tp, 442
                  sllw         s8, a7, s5
                  sraiw        a7, s0, 9
                  rem          a3, s0, a7
                  c.slli       t5, 12
                  fence
                  sraiw        s6, t4, 5
                  bne          t6, t4, 530f
                  rem          t4, s0, sp
                  mul          zero, zero, a0
                  csrrwi       a1, 0x340, 6
                  remu         s0, tp, t2
                  fence
                  sraiw        a4, t2, 25
                  csrrs        s9, 0x340, t1
530:              slliw        s8, a2, 8
                  divw         s6, sp, s1
                  c.addi4spn   a4, sp, 800
                  c.sub        a1, a1
                  sllw         a4, gp, t5
                  bge          a2, tp, 545f
                  c.slli       tp, 1
                  andi         a6, t3, -1856
                  c.beqz       a5, 543f
                  subw         t5, s0, a1
                  addw         t2, a2, s5
                  c.beqz       a4, 545f
                  slti         s4, a0, 1672
543:              sllw         s10, s6, s4
                  sra          zero, t3, t5
545:              andi         s10, gp, -1904
                  srliw        a7, t0, 4
                  c.addi       s0, 31
                  ld           a4, 8(s11)
                  c.li         s7, -1
                  addi         s11, s11, 72
                  c.lui        s10, 21
                  add          a0, a2, t6
                  and          zero, s0, sp
                  nop
                  c.and        a3, a1
                  mulhu        ra, s6, s7
929:              addi x22, x14, 0
929:              jalr x22, x22, 0
sub_3:            subw         s8, gp, s8
                  bltu         s8, ra, sub_3_stack_p
                  c.add        a5, t3
                  srl          ra, s5, sp
sub_3_stack_p:    addi         s11, s11, -96
                  c.ebreak;c.nop;
                  divuw        t2, s8, s7
                  sd           a4, 8(s11)
                  slti         t5, a5, -2004
                  slt          t3, a2, s7
                  c.addiw      t1, -1
                  sub          s4, t0, s10
                  c.srli       a0, 4
                  div          sp, t1, a7
                  beq          zero, s9, 17f
                  sraiw        a7, s3, 10
                  c.lui        s9, 18
                  c.addiw      s6, 4
                  srl          s6, t1, a6
                  sra          s0, s10, a6
                  sraiw        s8, gp, 20
                  srlw         tp, t2, a3
                  .4byte 0x00100073 # ebreak
                  subw         a6, t6, sp
                  fence
                  sll          s4, s5, a2
17:               divuw        gp, s6, a5
                  csrrc        a6, 0x340, s5
                  srl          s0, s4, s7
                  srlw         s4, t2, a2
                  c.sub        a2, a5
                  add          ra, s7, t3
                  srli         a4, t0, 49
                  sub          s6, s10, a0
                  addw         t0, s1, a6
                  subw         s9, s9, s8
                  c.srai       s0, 5
                  bge          s5, a6, 38f
                  fence.i
                  c.ebreak;c.nop;
                  mulh         s8, s10, a1
                  add          s0, t1, a0
                  mulhsu       tp, s3, sp
                  ori          s9, a2, -156
                  rem          s6, t6, s8
                  mulh         s7, s6, t2
                  srli         s4, a2, 24
38:               nop
                  c.mv         a1, ra
                  nop
                  add          s5, s5, s6
                  remuw        a2, sp, t3
                  addiw        a3, s11, 963
                  mulh         a7, a7, s8
                  sltiu        a0, t4, -1990
                  remuw        a5, a2, a4
                  csrrc        s5, 0x340, a0
                  csrrw        a1, 0x340, s3
                  c.srli       a2, 28
                  add          s0, gp, t4
                  slti         s10, s3, -392
                  beq          s8, s10, 70f
                  mulw         a1, s0, s3
                  c.addiw      s8, -1
                  sra          zero, s3, a1
                  slli         s8, t2, 27
                  blt          s6, s1, 75f
                  sraw         s9, s6, a3
                  divu         a6, s7, s3
                  sraiw        a7, a5, 6
                  c.or         s0, a1
                  c.bnez       a0, 80f
                  slli         s9, s5, 27
                  subw         s5, s0, t5
                  sltiu        zero, t3, -1782
                  srli         a2, t1, 19
                  c.srai       a3, 26
                  c.add        t5, a5
                  .4byte 0x00100073 # ebreak
70:               addw         a4, t5, t2
                  fence
                  subw         t4, a2, t1
                  slli         t0, t6, 30
                  xori         tp, s3, -424
75:               c.addi4spn   s0, sp, 720
                  slliw        s0, ra, 25
                  auipc        a7, 881622
                  mulw         s10, a6, s6
                  slli         a4, a5, 25
80:               bge          t0, s0, 96f
                  srliw        t4, t1, 16
                  c.addiw      gp, -1
                  sub          tp, t5, t5
                  mulw         a1, zero, s7
                  addw         s10, t5, tp
                  mulh         t5, s5, s0
                  c.nop
                  c.add        a2, s4
                  srliw        s5, tp, 1
                  c.andi       a4, -1
                  bltu         s5, a0, 94f
                  srlw         t2, s0, a2
                  fence
94:               fence.i
                  sltu         s8, s2, sp
96:               addiw        a0, s1, -1470
                  sraiw        s4, gp, 30
                  c.andi       a3, 0
                  xori         tp, sp, 91
                  c.mv         a6, ra
                  beq          t6, t0, 112f
                  csrrs        t2, 0x340, t3
                  bge          a4, t0, 112f
                  bge          ra, sp, 109f
                  c.subw       a5, a3
                  c.addw       a5, a5
                  ori          t3, zero, -1756
                  remw         a3, s0, s6
109:              srl          t4, gp, s8
                  fence.i
                  srl          s9, s10, t5
112:              addi         t1, t3, -1021
                  c.lui        s2, 31
                  xori         a5, a5, 1260
                  csrrci       t2, 0x340, 25
                  ld           a4, 8(s11)
                  ori          s0, s0, -199
                  addi         s11, s11, 96
                  c.or         a0, a4
129:              addi x18, x14, 0
129:              c.jalr x18
sub_5:            or           tp, ra, a2
                  div          tp, s6, s4
                  c.addiw      a2, -1
                  bltu         s8, tp, sub_5_stack_p
                  slliw        t1, s3, 17
sub_5_stack_p:    addi         s11, s11, -96
                  sd           a4, 8(s11)
                  xor          s5, s7, t4
                  c.andi       s0, -1
                  remw         s8, s3, a0
                  csrrw        a1, 0x340, t2
                  lui          a6, 84369
                  and          s9, a4, s6
                  mulhsu       s9, t5, s4
                  .4byte 0x00100073 # ebreak
                  or           sp, s8, a7
                  sub          a1, s0, t3
                  c.beqz       a4, 9f
                  xor          t0, a4, sp
9:                slt          s2, s6, t0
                  ld           a4, 8(s11)
                  c.ebreak;c.nop;
                  csrrci       s10, 0x340, 0
                  c.srli       a0, 1
                  c.sub        a1, a2
                  csrrw        s8, 0x340, s7
                  auipc        gp, 870576
                  subw         s6, a6, s11
                  addi         s11, s11, 96
                  remu         s8, s8, a6
30:               addi x14, x14, 0
30:               c.jr x14
sub_1:            remw         a1, zero, s1
                  c.mv         a6, a2
                  addi         s11, s11, -72
                  sd           a4, 8(s11)
                  c.or         a3, a2
                  la           s5, region_0+1656 #start riscv_load_store_rand_instr_stream_4
                  lbu          s2, 63(s5)
                  remw         a1, tp, t6
                  slli         gp, tp, 6
                  lbu          t2, 9(s5)
                  sw           s3, 24(s5)
                  sraiw        s8, sp, 3
                  sb           s0, -23(s5)
                  lb           a5, 21(s5)
                  c.addi16sp   sp, 480
                  c.mv         t5, s7
                  sw           a4, 28(s5)
                  lhu          a2, 60(s5)
                  lhu          t4, -10(s5)
                  csrrci       t4, 0x340, 30
                  sb           a0, 28(s5)
                  srl          a6, tp, t0
                  remuw        sp, a7, t4
                  sraiw        a7, a0, 26
                  divu         t5, s9, s9
                  mul          s0, t1, tp
                  slli         a3, t2, 39
                  lbu          s9, 3(s5)
                  c.addi16sp   sp, -16
                  lb           t1, 23(s5)
                  lh           a7, 26(s5)
                  auipc        s6, 901166
                  c.slli       s3, 23
                  sraiw        t0, s2, 8
                  sb           s7, -33(s5)
                  lbu          gp, -9(s5)
                  csrrci       tp, 0x340, 15
                  sh           a6, -44(s5)
                  mul          s4, t0, s4
                  c.xor        s0, a2
                  and          s6, a7, tp
                  mulh         tp, t3, s2
                  sllw         t0, t3, s6
                  divuw        a6, t3, t5
                  c.nop
                  csrrc        a6, 0x340, s10
                  xor          t1, s0, s4
                  lbu          ra, 54(s5)
                  sb           a6, 35(s5)
                  sb           a5, -26(s5)
                  rem          s6, s1, tp
                  lbu          tp, 19(s5)
                  sb           s4, 51(s5)
                  lhu          s2, 14(s5)
                  sb           s0, 53(s5) #end riscv_load_store_rand_instr_stream_4
                  la           sp, region_0+622 #start riscv_load_store_rand_instr_stream_13
                  lw           a3, 14(sp)
                  lbu          s9, 6(sp)
                  sllw         s2, s8, s2
                  ori          s3, t5, 150
                  mulh         s3, s3, a7
                  c.srai       a5, 8
                  .4byte 0x00100073 # ebreak
                  subw         a0, ra, a7
                  lbu          a3, -9(sp)
                  lb           t1, -5(sp)
                  sw           a4, -10(sp)
                  slt          t4, a0, s5
                  c.andi       a0, 1
                  remu         a4, s7, s4
                  nop
                  c.or         a0, a2
                  mul          gp, s0, s2
                  lbu          s6, -9(sp)
                  c.subw       a5, a4
                  c.mv         t0, s2
                  sb           a1, 8(sp)
                  divuw        a3, s8, sp
                  ld           t1, 2(sp)
                  fence
                  lbu          s0, 1(sp)
                  addiw        tp, a4, -1722
                  lb           t2, 14(sp)
                  c.slli       t4, 25
                  sltiu        a0, a1, 483
                  andi         s4, tp, 1764
                  sb           s9, -8(sp)
                  sh           s6, -4(sp)
                  sb           s1, -9(sp)
                  lb           s3, 11(sp)
                  addiw        ra, t1, -1664
                  divuw        s7, a0, t6
                  add          a3, t1, s11
                  c.li         a4, -1
                  c.addiw      s10, -1
                  c.or         a2, a1
                  and          zero, s9, a1
                  lw           t1, -14(sp)
                  fence
                  lb           t1, -13(sp)
                  lbu          s4, -15(sp) #end riscv_load_store_rand_instr_stream_13
                  la           s8, region_1+1085 #start load_store_instr_stream_3
                  la           sp, region_1+11 #start load_store_instr_stream_1
                  la           t4, region_1+1474 #start load_store_instr_stream_2
                  lh           gp, 21(sp)
                  ld           t5, 46(t4)
                  lb           a7, -20(t4)
                  lb           ra, 134(sp)
                  lhu          gp, 32(t4)
                  la           t1, region_1+1113 #start load_store_instr_stream_0
                  lb           s5, -16(t1)
                  lh           s5, -103(s8)
                  lbu          a1, 115(sp)
                  lb           t3, 14(t1)
                  lh           a3, 12(t4)
                  lbu          a6, -204(s8)
                  lb           a5, -12(t1)
                  lbu          t3, 159(s8)
                  lb           a3, -4(t1)
                  lb           a2, -11(sp)
                  sb           s11, -122(s8)
                  lw           s0, -13(t1)
                  sb           a5, 64(sp)
                  sb           a1, -53(t4)
                  lb           ra, 52(t4)
                  lbu          t2, -3(t1)
                  lb           a4, 194(sp) #end load_store_instr_stream_1
                  lbu          t3, 251(s8) #end load_store_instr_stream_3
                  sb           s4, 35(t4) #end load_store_instr_stream_2
                  sb           t1, 8(t1) #end load_store_instr_stream_0
                  la           s5, region_0+1023 #start load_store_instr_stream_1
                  la           s10, region_0+37 #start load_store_instr_stream_0
                  lw           gp, -5(s10)
                  lbu          s0, 12(s10)
                  lbu          t2, -96(s5)
                  lhu          t2, 7(s5)
                  lbu          t4, 256(s5)
                  sb           s9, -12(s10)
                  lb           a2, 215(s5)
                  lb           t2, -111(s5)
                  lb           s8, 27(s5)
                  sb           t6, -16(s10)
                  lw           a7, 189(s5)
                  sd           s7, 1(s5)
                  lb           a5, 11(s10)
                  lbu          s6, 138(s5)
                  lh           a2, -145(s5) #end load_store_instr_stream_1
                  lbu          tp, 3(s10) #end load_store_instr_stream_0
                  la           gp, region_1+433 #start load_store_instr_stream_0
                  la           t5, region_1+13 #start load_store_instr_stream_2
                  lhu          a6, -63(gp)
                  la           s3, region_1+1155 #start load_store_instr_stream_1
                  lb           t2, -10(gp)
                  sb           a4, 143(t5)
                  sb           zero, 240(t5)
                  sb           a4, -10(gp)
                  lhu          t0, -9(s3)
                  sb           s11, 2(t5)
                  sb           s4, -12(s3)
                  lb           t0, 111(t5)
                  lb           t4, 6(s3)
                  sh           s4, -45(gp)
                  lh           a2, 203(t5)
                  sb           s0, -4(s3)
                  lb           a2, 34(gp)
                  lbu          a7, -16(s3)
                  sb           a4, 16(s3) #end load_store_instr_stream_1
                  sb           tp, 132(t5)
                  lbu          a1, 18(gp)
                  sb           t3, 23(t5) #end load_store_instr_stream_2
                  lbu          sp, 41(gp)
                  sb           gp, 32(gp)
                  sb           tp, -30(gp)
                  sb           a2, -38(gp) #end load_store_instr_stream_0
                  addi         a3, zero, 7 #init loop 0 counter
                  c.ebreak;c.nop;
                  auipc        a4, 156048
                  mulhu        a4, s7, ra
                  c.andi       a4, 26
                  auipc        t1, 160996
                  addiw        sp, t4, 994
                  fence
                  sll          s9, s9, t0
                  csrrw        t5, 0x340, t2
                  c.addi16sp   sp, -16
                  addi         a2, zero, -5 #init loop 0 limit
                  c.and        s0, a2
                  c.addw       a4, a4
                  srli         ra, t6, 30
                  mulhsu       t1, a3, s3
                  c.or         a1, a2
                  c.xor        a1, a4
                  addiw        sp, s4, -1616
                  and          gp, t6, a3
sub_1_87_0_t:     remu         s4, zero, t1
                  addi         a3, a3, -7 #update loop 0 counter
                  slli         gp, s2, 13
                  remu         s2, gp, s4
                  bge          a3, a2, sub_1_87_0_t #branch for loop 0
                  add          t2, s9, ra
                  la           tp, region_1+1711 #start riscv_load_store_hazard_instr_stream_14
                  sw           ra, -11(tp)
                  c.mv         a6, t0
                  lw           s5, -11(tp)
                  sb           tp, 12(tp)
                  lbu          a6, 12(tp)
                  lb           ra, 12(tp)
                  sb           a6, 12(tp)
                  lbu          t4, 12(tp)
                  lb           s2, 12(tp)
                  lb           s10, 12(tp)
                  lb           zero, -14(tp)
                  sb           sp, -14(tp)
                  lhu          sp, -3(tp) #end riscv_load_store_hazard_instr_stream_14
sub_1_37:         jal          a4, 23f
0:                c.j          14f
1:                c.j          17f
2:                c.j          5f
3:                jal          ra, 24f
4:                jal          s2, 22f
5:                c.j          20f
6:                jal          ra, 4b
7:                c.j          12f
8:                c.j          11f
9:                jal          ra, 2b
10:               c.j          1b
11:               c.j          10b
12:               c.j          15f
13:               jal          ra, 8b
14:               jal          t1, 19f
15:               jal          ra, 26f
16:               jal          ra, 21f
17:               jal          a6, 16b
18:               c.j          0b
19:               c.j          13b
20:               c.j          25f
21:               c.j          3b
22:               c.j          18b
23:               jal          a2, 9b
24:               jal          ra, 7b
25:               c.j          6b
26:               srlw         s7, t6, a5
                  la           a0, region_1+815 #start load_store_instr_stream_3
                  la           a1, region_1+1283 #start load_store_instr_stream_1
                  sb           t4, 4(a1)
                  la           s8, region_1+1174 #start load_store_instr_stream_0
                  ld           gp, 57(a0)
                  la           s4, region_1+626 #start load_store_instr_stream_4
                  lb           sp, 13(s4)
                  sb           t0, -56(a1)
                  lb           a3, -32(a0)
                  lb           s7, -7(s8)
                  sb           s7, 7(a1)
                  lbu          s10, -8(a1)
                  lb           t3, 27(a1)
                  sb           t5, 9(a1)
                  la           a5, region_1+153 #start load_store_instr_stream_2
                  lb           zero, -1(s4)
                  sb           s7, 229(s8)
                  lh           t3, -57(a5)
                  lbu          s0, -97(s8)
                  lbu          zero, -25(a1)
                  sb           a3, -4(s4)
                  lb           a6, -39(a0)
                  lh           s9, 61(a0)
                  lb           tp, 7(s4)
                  lb           s9, 76(s8)
                  sb           s9, -5(s4)
                  lhu          t0, 16(s4)
                  sb           s8, -13(s4)
                  lbu          ra, 32(a5)
                  sb           a4, -14(a5)
                  lbu          zero, 223(s8)
                  sh           a1, -108(s8)
                  sb           t4, -57(a0)
                  sb           a4, 50(a5)
                  sb           s1, -61(a0)
                  lh           s3, -57(a5)
                  sb           s8, 56(a0)
                  sd           a0, 53(a1)
                  lbu          t5, -16(s4)
                  sh           t6, -41(a5) #end load_store_instr_stream_2
                  sb           gp, -171(s8)
                  sb           t3, -22(a0) #end load_store_instr_stream_3
                  sw           s2, -70(s8)
                  sw           s10, 9(a1)
                  lwu          a3, 21(a1) #end load_store_instr_stream_1
                  lbu          t1, 9(s4) #end load_store_instr_stream_4
                  sb           ra, 154(s8) #end load_store_instr_stream_0
                  la           t4, region_0+97 #start riscv_load_store_hazard_instr_stream_16
                  andi         a3, s7, -942
                  sh           t5, 19(t4)
                  lb           a2, 32(t4)
                  sb           a1, 32(t4)
                  sb           s8, 32(t4)
                  lbu          a2, 32(t4)
                  .4byte 0x00100073 # ebreak
                  lbu          s10, -27(t4)
                  sb           s11, -27(t4)
                  lbu          s7, 99(t4)
                  lb           s2, 99(t4)
                  lw           s3, 99(t4)
                  lw           s5, 99(t4)
                  lbu          ra, 9(t4)
                  lhu          s3, 9(t4)
                  lhu          a0, 9(t4)
                  lbu          tp, 256(t4) #end riscv_load_store_hazard_instr_stream_16
                  addi         a6, zero, 5 #init loop 0 counter
                  auipc        s8, 87943
                  xori         s0, s4, 1778
                  addi         sp, zero, -5 #init loop 0 limit
                  xori         s9, s8, -745
sub_1_78_0_t:     c.addiw      a0, -1
                  csrrc        a1, 0x340, s7
                  addi         a6, a6, -10 #update loop 0 counter
                  csrrsi       a7, 0x340, 13
                  beq          a6, sp, sub_1_78_0_t #branch for loop 0
                  srai         s8, s0, 62
                  addi         s3, zero, -5 #init loop 1 counter
                  nop
                  addi         a4, zero, -19 #init loop 1 limit
                  c.sub        a0, a5
sub_1_79_1_t:     ori          t4, a4, -2001
                  c.andi       a0, -1
                  c.lui        s0, 10
                  sltu         a0, s0, sp
                  sraiw        s8, s4, 19
                  sll          a5, t3, s9
                  or           zero, s11, t1
                  mulhsu       s6, s2, a1
                  addi         s3, s3, -7 #update loop 1 counter
                  xori         ra, t0, -270
                  addi         t3, zero, 8 #init loop 0 counter
                  c.srli       a5, 26
                  addw         a1, t0, a3
                  slti         a7, zero, 1226
                  sllw         a7, t0, a7
                  rem          a6, t2, s10
                  addi         s2, zero, 8 #init loop 0 limit
                  c.addi4spn   s0, sp, 608
                  sll          s0, s3, a7
                  srai         gp, a3, 26
sub_1_79_0_t:     addw         sp, a7, s2
                  c.add        gp, s8
                  addi         t3, t3, -4 #update loop 0 counter
                  mulhu        s10, s2, a4
                  csrrc        a0, 0x340, a3
                  bgeu         t3, s2, sub_1_79_0_t #branch for loop 0
                  slt          s9, ra, s6
                  bne          s3, a4, sub_1_79_1_t #branch for loop 1
                  mulhsu       sp, s9, a1
                  la           s3, region_1+855 #start riscv_load_store_hazard_instr_stream_9
                  lb           a7, 94(s3)
                  lbu          t4, 94(s3)
                  sb           s7, 94(s3)
                  lb           s4, -65(s3)
                  lh           t5, -65(s3)
                  sb           s7, -65(s3)
                  srai         t1, a6, 7
                  sb           s5, 112(s3)
                  lbu          t4, -56(s3)
                  sb           s5, -56(s3)
                  lbu          a1, -102(s3)
                  sb           t6, -102(s3)
                  sb           a4, -102(s3) #end riscv_load_store_hazard_instr_stream_9
                  la           sp, region_0+689 #start riscv_load_store_hazard_instr_stream_5
                  lbu          s2, 210(sp)
                  lb           t2, 210(sp)
                  sb           a4, 210(sp)
                  sb           s4, 728(sp)
                  lbu          t5, 728(sp)
                  xor          t2, tp, t5
                  c.add        s3, t0
                  lbu          t3, 728(sp)
                  lbu          t5, 728(sp)
                  csrrs        t5, 0x340, s5
                  c.addiw      t4, 16
                  lbu          t5, 728(sp)
                  lb           gp, 728(sp)
                  lb           t4, 728(sp)
                  sb           t5, 728(sp)
                  c.nop
                  lb           zero, 728(sp)
                  lbu          s7, 728(sp)
                  sb           a4, 728(sp) #end riscv_load_store_hazard_instr_stream_5
                  la           a6, region_1+1079 #start load_store_instr_stream_0
                  lwu          s4, 121(a6)
                  la           a0, region_0+1130 #start load_store_instr_stream_1
                  lbu          a5, 49(a0)
                  sb           s0, -75(a6)
                  lh           t0, 95(a6)
                  lhu          t5, 61(a6)
                  lhu          s8, 24(a0)
                  sb           ra, -1(a0)
                  lbu          s3, 4(a0)
                  lb           gp, -16(a6)
                  ld           a4, 38(a0)
                  lw           t0, 58(a0)
                  lh           t4, -44(a0) #end load_store_instr_stream_1
                  lhu          s0, -83(a6) #end load_store_instr_stream_0
                  la           t1, region_0+501 #start load_store_instr_stream_1
                  lbu          t3, 226(t1)
                  lb           zero, -205(t1)
                  la           a5, region_1+1096 #start load_store_instr_stream_0
                  lbu          a3, 1(a5)
                  lbu          s6, 15(a5)
                  sw           s11, -4(a5)
                  lwu          s8, 147(t1)
                  lb           a4, 15(a5)
                  sh           a2, 61(t1)
                  sh           t3, 127(t1)
                  sb           s1, 15(a5)
                  sb           s1, 92(t1)
                  sd           s6, -77(t1)
                  lhu          tp, 12(a5)
                  sb           s7, -7(a5)
                  lb           s10, -196(t1) #end load_store_instr_stream_1
                  lbu          s7, 14(a5) #end load_store_instr_stream_0
sub_1_28:         jal          a4, 19f
0:                c.j          13f
1:                jal          ra, 22f
2:                c.j          3f
3:                jal          t1, 24f
4:                jal          t1, 17f
5:                jal          t1, 26f
6:                jal          ra, 21f
7:                c.j          12f
8:                c.j          0b
9:                c.j          11f
10:               c.j          6b
11:               jal          t1, 4b
12:               jal          sp, 15f
13:               c.j          1b
14:               jal          s10, 2b
15:               c.j          14b
16:               jal          ra, 5b
17:               c.j          20f
18:               c.j          10b
19:               c.j          7b
20:               jal          s3, 18b
21:               c.j          16b
22:               jal          ra, 23f
23:               c.j          9b
24:               c.j          25f
25:               c.j          8b
26:               ori          sp, zero, 876
                  la           s8, region_1+839 #start load_store_instr_stream_0
                  la           sp, region_1+523 #start load_store_instr_stream_3
                  la           s7, region_1+1276 #start load_store_instr_stream_2
                  la           t1, region_1+1352 #start load_store_instr_stream_1
                  lw           tp, -4(s7)
                  lw           a7, 12(s7)
                  la           a6, region_1+638 #start load_store_instr_stream_4
                  lb           s9, -469(t1)
                  lw           tp, -7(sp)
                  sb           a7, 41(a6)
                  lb           gp, -56(s8)
                  sb           s10, -2(s7)
                  lhu          tp, -40(a6)
                  lbu          s2, 463(t1)
                  lb           a7, -13(s7)
                  ld           a0, 34(a6)
                  lb           s2, -15(s7)
                  lbu          a3, 62(a6)
                  sh           t5, -10(s7)
                  lhu          s9, -181(s8)
                  lbu          t4, -38(sp)
                  sb           s11, 56(sp)
                  lhu          zero, -49(s8)
                  sb           s9, -34(sp)
                  lbu          t3, 19(sp)
                  lb           s5, -282(t1)
                  lhu          s6, 4(a6)
                  sh           sp, 7(sp)
                  lw           s3, -280(t1)
                  sw           a0, 29(sp)
                  sb           tp, 6(s8)
                  lhu          t5, 181(s8)
                  ld           a2, -4(s7)
                  lbu          a7, -124(s8)
                  lb           s0, -220(s8)
                  sh           s8, -212(t1)
                  lhu          s5, -53(sp)
                  lw           s3, 13(s8)
                  lbu          a3, 505(t1)
                  sb           s5, -267(t1) #end load_store_instr_stream_1
                  lb           a3, -32(a6)
                  sb           t1, 14(s7) #end load_store_instr_stream_2
                  sb           s0, -55(a6) #end load_store_instr_stream_4
                  lbu          t5, -106(s8)
                  lh           a4, 47(sp) #end load_store_instr_stream_3
                  lb           tp, 106(s8) #end load_store_instr_stream_0
                  la           sp, region_1+1630 #start riscv_hazard_instr_stream_9
                  lb           ra, 32(sp)
                  lb           a2, -4(sp)
                  lb           t2, -7(sp)
                  sb           ra, 54(sp)
                  lb           s8, 9(sp)
                  csrrci       a2, 0x340, 6
                  lbu          t2, -25(sp)
                  c.addiw      ra, -1
                  lb           a4, -26(sp)
                  c.xor        a2, a1
                  sh           a1, -20(sp)
                  sb           ra, -60(sp)
                  srli         a4, t2, 9
                  sb           s8, 52(sp)
                  lbu          t2, -25(sp)
                  c.slli       s8, 8
                  c.srli       a4, 22
                  sh           ra, 36(sp)
                  lbu          a2, -21(sp)
                  lhu          a2, -28(sp)
                  csrrc        a1, 0x340, ra
                  mulhsu       ra, ra, s8
                  sh           ra, 46(sp)
                  lbu          a2, 63(sp)
                  add          t2, a1, t2
                  c.xor        a4, a1
                  addw         a1, ra, a2
                  lb           s8, -51(sp)
                  lb           a4, -48(sp)
                  sw           a1, 50(sp)
                  c.mv         a2, t2
                  lhu          a1, 16(sp)
                  lb           s8, -20(sp)
                  lbu          ra, -31(sp) #end riscv_hazard_instr_stream_9
                  la           t0, region_0+193 #start load_store_instr_stream_0
                  la           tp, region_1+1891 #start load_store_instr_stream_1
                  sh           zero, 15(t0)
                  sw           t3, 3(t0)
                  lbu          a2, 22(tp)
                  lhu          s8, -13(t0)
                  sb           t6, -23(tp)
                  sb           s0, -33(tp)
                  lb           a5, -6(t0)
                  sb           t0, 0(t0)
                  lb           a2, -56(tp)
                  ld           a4, -1(t0)
                  lbu          s0, -32(tp) #end load_store_instr_stream_1
                  lbu          ra, -2(t0) #end load_store_instr_stream_0
                  la           sp, region_0+817 #start riscv_load_store_rand_instr_stream_14
                  lb           tp, 211(sp)
                  lh           s4, -811(sp)
                  slliw        a4, a7, 3
                  sw           a5, -477(sp)
                  lb           s4, 944(sp)
                  sw           a0, 27(sp)
                  lb           a6, -316(sp)
                  lb           a5, -772(sp)
                  lhu          t4, -667(sp)
                  lbu          s7, 158(sp)
                  c.subw       a0, a5
                  lbu          s10, 889(sp)
                  mul          s7, ra, a6
                  lhu          a2, -735(sp)
                  sb           s8, -772(sp)
                  lw           a4, 855(sp)
                  sb           s5, 988(sp)
                  ld           zero, -761(sp)
                  lb           a3, -312(sp)
                  c.mv         a3, s6
                  lh           a5, 477(sp)
                  sb           a4, 42(sp)
                  lbu          a4, -611(sp)
                  lhu          a1, 653(sp)
                  remw         t3, t2, t6
                  lb           s0, -419(sp)
                  sb           s11, 201(sp)
                  lbu          tp, -327(sp)
                  lw           s4, -701(sp)
                  lwu          s0, -369(sp)
                  remuw        s7, a4, s3
                  lhu          zero, -571(sp)
                  sb           a0, 114(sp)
                  srliw        s3, s2, 8
                  ori          s4, a2, 880
                  lbu          t2, 1082(sp)
                  c.srli       a5, 14
                  and          s0, s0, t2
                  srl          s2, s1, tp
                  lwu          s6, -793(sp)
                  lbu          ra, 584(sp) #end riscv_load_store_rand_instr_stream_14
                  la           t3, region_1+1999 #start load_store_instr_stream_1
                  la           s2, region_0+795 #start load_store_instr_stream_0
                  lbu          a5, -5(t3)
                  lhu          s3, -51(t3)
                  lhu          s3, 1(s2)
                  sh           s8, 3(s2)
                  lb           tp, 14(s2)
                  lbu          s6, 15(s2)
                  sb           t0, -30(t3)
                  sb           a7, -12(s2)
                  lbu          s4, -22(t3)
                  sb           sp, -12(s2)
                  lb           a7, -12(s2)
                  lbu          sp, -26(t3)
                  lhu          zero, -61(t3)
                  lhu          a6, 13(s2)
                  lb           a2, -2(s2)
                  sh           s11, -53(t3) #end load_store_instr_stream_1
                  lb           zero, -12(s2) #end load_store_instr_stream_0
                  addi         a0, zero, -8 #init loop 0 counter
                  or           s3, a1, a4
                  sll          t4, t5, s9
                  addi         a6, zero, 5 #init loop 0 limit
                  c.andi       a5, 18
sub_1_84_0_t:     c.sub        a4, a0
                  slti         t3, s5, -151
                  slti         s2, t2, 834
                  addi         a0, a0, 9 #update loop 0 counter
                  c.nop
                  csrrsi       sp, 0x340, 1
                  blt          a0, a6, sub_1_84_0_t #branch for loop 0
                  or           s6, a1, t2
                  la           sp, region_0+1827 #start riscv_load_store_rand_instr_stream_1
                  lbu          tp, -1164(sp)
                  addi         s8, t4, 1479
                  lhu          a4, -21(sp)
                  lb           s2, -1016(sp)
                  sraw         a3, a7, t2
                  sw           s7, -675(sp)
                  sd           s11, -1123(sp)
                  c.add        s6, tp
                  srliw        gp, t3, 31
                  lbu          a6, -857(sp)
                  fence
                  sb           a6, -1804(sp)
                  c.ebreak;c.nop;
                  lbu          s6, -1136(sp)
                  lb           tp, -1378(sp)
                  lh           t1, -655(sp)
                  lbu          a0, -724(sp)
                  c.and        a1, s0
                  lhu          t3, -1661(sp)
                  lb           a5, -760(sp)
                  lui          gp, 792317
                  lb           a2, -352(sp)
                  lbu          s3, -493(sp)
                  sb           t4, -366(sp)
                  lbu          zero, -252(sp)
                  srl          s8, t6, a2
                  or           t0, t4, s9
                  sb           s0, -536(sp)
                  lhu          s4, -1031(sp)
                  c.lui        s9, 17
                  lbu          a4, -725(sp)
                  lbu          gp, -937(sp)
                  lw           a2, -163(sp)
                  sh           s4, 111(sp)
                  nop
                  lh           a7, -577(sp)
                  lb           t5, -1352(sp)
                  lw           a7, -1619(sp)
                  lbu          a2, -1048(sp)
                  mulhsu       s4, s7, a2
                  divu         t0, tp, t2
                  sb           ra, -584(sp)
                  slti         zero, zero, -1298
                  csrrs        t2, 0x340, s7
                  lb           s4, -268(sp) #end riscv_load_store_rand_instr_stream_1
                  addi         t0, zero, -1 #init loop 0 counter
                  srai         ra, a2, 39
                  c.lui        s9, 22
                  addw         tp, tp, s0
                  c.li         sp, 25
                  addw         zero, t3, s10
                  and          t1, a1, sp
                  addi         t2, zero, 17 #init loop 0 limit
                  csrrc        s3, 0x340, tp
                  .4byte 0x00100073 # ebreak
sub_1_80_0_t:     c.and        a2, a2
                  srl          s4, ra, t2
                  addi         t0, t0, 3 #update loop 0 counter
                  bltu         t0, t2, sub_1_80_0_t #branch for loop 0
                  mulhu        s9, s4, s2
                  la           sp, region_0+469 #start riscv_hazard_instr_stream_14
                  fence.i
                  lb           s7, 1088(sp)
                  divu         s7, s6, s6
                  csrrsi       s4, 0x340, 0
                  lb           a5, -260(sp)
                  sb           s0, 1372(sp)
                  lbu          t4, 704(sp)
                  sltiu        s7, s0, 1135
                  xori         s6, s6, -1219
                  c.ebreak;c.nop;
                  lbu          t4, 1384(sp)
                  sh           t4, 1453(sp)
                  sh           s0, -337(sp)
                  sll          s0, s0, t4
                  lwu          t4, 771(sp)
                  lb           s7, 689(sp)
                  lhu          s6, 441(sp)
                  lh           s4, 547(sp)
                  fence
                  c.srai       a5, 19
                  lh           s0, 101(sp)
                  sb           s4, 1319(sp)
                  csrrci       s6, 0x340, 13
                  lb           s4, 142(sp)
                  remu         a5, a5, s0
                  lui          a5, 346355
                  and          s7, a5, s7
                  sh           a5, 1425(sp)
                  csrrci       s0, 0x340, 0
                  c.add        t4, t4
                  sd           s7, 1195(sp)
                  lbu          s4, -257(sp)
                  lb           t4, -108(sp)
                  c.addi       t4, -1
                  fence
                  sb           s4, -246(sp)
                  sb           t4, 918(sp)
                  sh           s7, -183(sp)
                  sb           a5, -331(sp)
                  c.sub        a5, s0
                  c.subw       s0, a5
                  lb           a5, 1362(sp)
                  remu         s4, s6, s4
                  c.lui        s0, 2
                  sb           s6, 1127(sp)
                  auipc        s4, 1018906
                  addi         s4, s4, 424
                  c.andi       a5, 13
                  lh           s7, 1359(sp)
                  .4byte 0x00100073 # ebreak
                  sltu         s6, s4, s0
                  lb           s4, -363(sp)
                  lh           s0, -167(sp)
                  c.ebreak;c.nop;
                  lhu          t4, 271(sp)
                  sb           s7, -459(sp) #end riscv_hazard_instr_stream_14
                  addi         a4, zero, -10 #init loop 0 counter
                  c.addi16sp   sp, -16
                  and          s0, t1, a5
                  c.sub        a1, a5
                  addi         zero, zero, 0 #init loop 0 limit
                  c.xor        a3, a1
                  slti         s7, t2, -216
                  sra          s4, a3, a4
                  xori         s7, s9, 961
                  c.addiw      s5, 16
                  c.srai       a0, 18
                  csrrc        s3, 0x340, a0
                  srli         a3, s10, 50
                  divu         t1, s11, tp
                  c.addw       s0, a4
                  remw         a6, s1, tp
                  div          s7, s1, s3
                  c.ebreak;c.nop;
sub_1_77_0_t:     divu         a1, s9, s9
                  lui          s9, 823450
                  c.mv         t0, t1
                  sraiw        ra, a6, 14
                  addi         a4, a4, 10 #update loop 0 counter
                  sllw         s7, t4, sp
                  srli         s0, s4, 21
                  remuw        a0, s5, t6
                  srlw         t3, t1, s6
                  csrrci       t0, 0x340, 24
                  c.beqz       a4, sub_1_77_0_t #branch for loop 0
                  c.or         a3, a1
                  la           s9, region_1+1604 #start load_store_instr_stream_3
                  la           t4, region_1+381 #start load_store_instr_stream_1
                  lb           zero, 17(t4)
                  la           s3, region_1+1255 #start load_store_instr_stream_2
                  lh           zero, 35(t4)
                  lb           t5, 60(s9)
                  la           s0, region_1+451 #start load_store_instr_stream_0
                  sb           s4, -12(t4)
                  sb           s4, -46(s9)
                  lh           s5, 31(s0)
                  lbu          t0, 256(s3)
                  sb           s1, 18(s0)
                  sh           a5, -117(s3)
                  sb           s9, -9(t4)
                  sh           a1, -34(s9)
                  sh           s6, 667(s3)
                  lbu          s4, -36(s0)
                  lbu          t0, -56(t4)
                  lb           t2, -59(s0)
                  lb           s5, -54(s9)
                  lb           zero, 467(s3)
                  sb           s10, -31(s9)
                  lb           t3, 14(t4) #end load_store_instr_stream_1
                  lbu          t5, -38(s9)
                  sb           t4, 53(s9)
                  sh           t0, 317(s3)
                  sw           a5, -48(s9)
                  sb           a4, -703(s3) #end load_store_instr_stream_2
                  lh           a3, 0(s9) #end load_store_instr_stream_3
                  lb           gp, -8(s0) #end load_store_instr_stream_0
sub_1_23:         jal          a4, 14f
0:                jal          ra, 9f
1:                c.j          3f
2:                jal          ra, 15f
3:                c.j          5f
4:                c.j          12f
5:                c.j          6f
6:                c.j          10f
7:                jal          ra, 1b
8:                c.j          0b
9:                c.j          2b
10:               jal          t1, 13f
11:               c.j          8b
12:               c.j          16f
13:               c.j          4b
14:               c.j          11b
15:               jal          ra, 7b
16:               csrrw        a4, 0x340, s6
                  la           t2, region_1+1394 #start load_store_instr_stream_0
                  sb           s10, 9(t2)
                  la           gp, region_0+1590 #start load_store_instr_stream_1
                  sb           a5, 11(t2)
                  lbu          tp, -415(gp)
                  sb           a2, 165(gp)
                  lbu          s2, 7(t2)
                  sb           s0, -1(t2)
                  lbu          a5, 224(gp)
                  lbu          a1, 13(t2)
                  ld           zero, -10(t2)
                  lhu          t5, -1232(gp)
                  lhu          a5, 2(t2)
                  lhu          a1, 0(t2)
                  lhu          s2, -780(gp)
                  sb           t1, -961(gp)
                  lb           s8, -15(t2)
                  lb           t5, -952(gp)
                  sb           s11, -575(gp)
                  ld           a3, -1310(gp) #end load_store_instr_stream_1
                  lbu          t1, 14(t2) #end load_store_instr_stream_0
sub_1_21:         jal          a4, 21f
0:                c.j          19f
1:                jal          ra, 11f
2:                jal          s6, 0b
3:                jal          s7, 10f
4:                c.j          1b
5:                jal          a4, 18f
6:                c.j          9f
7:                jal          ra, 6b
8:                jal          ra, 5b
9:                c.j          20f
10:               jal          ra, 13f
11:               jal          t1, 12f
12:               jal          s5, 15f
13:               jal          tp, 8b
14:               c.j          17f
15:               c.j          22f
16:               jal          ra, 14b
17:               jal          s4, 7b
18:               c.j          4b
19:               c.j          16b
20:               jal          s8, 3b
21:               jal          gp, 2b
22:               c.addiw      t4, -1
                  la           s5, region_0+41 #start riscv_hazard_instr_stream_6
                  lb           s6, -12(s5)
                  sb           a0, 2(s5)
                  srliw        gp, s7, 25
                  lh           gp, -5(s5)
                  sb           t3, 8(s5)
                  c.sub        a1, a1
                  lbu          s7, -7(s5)
                  sw           t3, -5(s5)
                  sra          s7, a0, gp
                  lbu          a1, 1(s5)
                  slti         a0, a0, 770
                  c.addw       a0, a1
                  subw         s6, s7, t3
                  lbu          gp, 14(s5)
                  c.nop
                  slt          gp, gp, a1
                  sb           s6, -9(s5)
                  slti         a1, a0, -1673
                  sb           s6, 2(s5)
                  fence.i
                  sh           a1, -3(s5)
                  lb           a1, 0(s5)
                  lh           s6, -15(s5)
                  c.xor        a1, a1
                  srlw         s7, s7, t3
                  auipc        s6, 1007494
                  andi         a0, s6, -898
                  sb           a1, -8(s5)
                  sh           s7, 1(s5)
                  c.sub        a0, a1
                  c.andi       a1, -1
                  lb           s7, 7(s5)
                  sh           s7, 9(s5)
                  remuw        a1, s7, a0
                  c.li         t3, 20
                  sb           s6, 3(s5)
                  sw           s6, 7(s5)
                  c.and        a0, a1
                  divw         s6, s6, t3
                  lb           s7, -14(s5)
                  c.xor        a1, a0
                  sb           a0, -2(s5)
                  lbu          a0, -16(s5) #end riscv_hazard_instr_stream_6
                  la           sp, region_0+1980 #start riscv_load_store_rand_instr_stream_9
                  divuw        s9, a4, ra
                  lb           tp, -10(sp)
                  c.add        a5, s7
                  .4byte 0x00100073 # ebreak
                  sub          t5, t2, s6
                  c.slli       s0, 17
                  divuw        ra, t3, t5
                  csrrs        a3, 0x340, s9
                  c.srai       a2, 24
                  srlw         tp, a2, a2
                  addw         tp, t6, s4
                  c.addiw      tp, 16
                  csrrw        a0, 0x340, a5
                  lbu          t1, -15(sp)
                  xor          t0, s9, s1
                  ld           t0, 4(sp)
                  addi         tp, a5, 858
                  sb           t3, 14(sp)
                  sb           s9, 7(sp)
                  csrrsi       a3, 0x340, 14
                  sb           zero, -16(sp)
                  fence.i
                  sb           s4, 7(sp)
                  lbu          t5, 5(sp)
                  c.addw       a5, a2
                  lb           a1, 9(sp)
                  addw         a0, s5, a3
                  csrrsi       a2, 0x340, 27
                  remu         gp, s8, a2
                  nop
                  lbu          a6, -11(sp)
                  csrrs        t4, 0x340, t0
                  fence.i
                  remu         a3, a5, ra
                  lb           s9, -7(sp)
                  c.lwsp       a4, 4(sp)
                  c.andi       a5, -1
                  lbu          s2, -3(sp)
                  nop
                  lw           t2, -4(sp) #end riscv_load_store_rand_instr_stream_9
                  la           t1, region_0+1602 #start riscv_hazard_instr_stream_0
                  lhu          a2, 4(t1)
                  andi         t0, a2, -124
                  csrrwi       zero, 0x340, 19
                  csrrwi       a2, 0x340, 30
                  lbu          a2, 143(t1)
                  fence
                  csrrsi       s7, 0x340, 12
                  slli         gp, gp, 30
                  lb           a0, -69(t1)
                  sb           t0, -249(t1)
                  divw         a2, a2, zero
                  and          a2, gp, zero
                  ori          t0, t0, 1961
                  div          a2, s7, gp
                  c.addi       s7, 15
                  c.ebreak;c.nop;
                  lhu          a0, -8(t1)
                  andi         t0, a0, -1307
                  mulw         a2, a2, s7
                  sb           zero, -36(t1)
                  c.addi       t0, 5
                  sraw         zero, gp, t0
                  c.mv         s7, s7
                  rem          gp, a0, t0
                  slt          a2, s7, s7
                  srliw        zero, a0, 6
                  srliw        gp, a2, 14
                  sllw         t0, s7, a0
                  lh           s7, 128(t1)
                  divuw        s7, t0, t0
                  ori          a0, zero, -340
                  lh           gp, -120(t1)
                  c.addi       a0, 14
                  c.srli       a0, 1
                  sll          s7, a2, a2
                  c.sub        a0, a0
                  lhu          zero, -142(t1)
                  fence
                  lbu          s7, -177(t1) #end riscv_hazard_instr_stream_0
                  la           sp, region_0+1547 #start riscv_load_store_rand_instr_stream_10
                  lb           t4, 34(sp)
                  srli         a6, a1, 20
                  or           a5, s7, a3
                  c.andi       a0, -1
                  sh           s8, -29(sp)
                  sb           s11, 32(sp)
                  lh           a2, 3(sp)
                  div          a0, t3, s8
                  lb           t2, 43(sp)
                  sltiu        a3, a6, -31
                  csrrw        a7, 0x340, tp
                  subw         a6, s11, s5
                  subw         ra, t4, t6
                  lb           s5, 64(sp)
                  lw           a2, -39(sp)
                  lb           s10, 60(sp)
                  csrrsi       s7, 0x340, 17
                  addi         s10, t6, 209
                  c.srai       a5, 21
                  slli         s7, a2, 61
                  c.li         a7, -1
                  c.slli       s3, 14
                  slti         a6, a4, -1743
                  sraiw        s6, s9, 13
                  c.addi       t4, 7
                  c.slli       s10, 5
                  sw           t6, -7(sp)
                  sb           s1, 28(sp)
                  lhu          a5, 47(sp)
                  srai         t0, a1, 2
                  sh           t0, 19(sp)
                  lbu          s10, -26(sp)
                  remuw        a6, t2, s6
                  lbu          t4, -34(sp)
                  sh           s2, 59(sp)
                  c.ebreak;c.nop;
                  lb           s4, 28(sp)
                  lbu          zero, -32(sp)
                  lh           t5, 9(sp)
                  lbu          a6, 27(sp)
                  lhu          s5, 59(sp)
                  lbu          s10, -35(sp)
                  lb           s8, -16(sp) #end riscv_load_store_rand_instr_stream_10
                  la           t3, region_0+1593 #start riscv_load_store_rand_instr_stream_0
                  add          s4, t4, t2
                  sb           t3, 11(t3)
                  sh           t1, -11(t3)
                  sb           s11, -8(t3)
                  sraiw        tp, s10, 13
                  lh           s8, 1(t3)
                  lb           t5, 14(t3)
                  c.srai       a0, 30
                  mulh         t4, a1, a6
                  divuw        gp, s4, sp
                  lw           s9, 3(t3)
                  c.li         a7, 15
                  c.andi       a2, 30
                  sb           s5, -2(t3)
                  sh           t0, -7(t3)
                  lbu          s2, 13(t3)
                  lb           t1, -1(t3)
                  mulh         a1, a5, s0
                  sb           s11, -4(t3)
                  lbu          a3, -2(t3)
                  lbu          a6, -14(t3)
                  sb           t2, -8(t3)
                  sltu         zero, s1, s0
                  c.addw       a2, a5
                  sb           sp, -3(t3)
                  sb           s4, -6(t3)
                  c.add        a1, t1
                  lbu          t1, -12(t3)
                  sb           s3, 8(t3)
                  c.li         s7, 8
                  sw           s3, -1(t3)
                  sb           zero, 1(t3)
                  lw           s2, 11(t3)
                  lhu          s7, -15(t3) #end riscv_load_store_rand_instr_stream_0
                  la           s5, region_0+1463 #start riscv_load_store_hazard_instr_stream_8
                  c.slli       t5, 23
                  divw         s3, gp, t1
                  lw           s4, 157(s5)
                  sh           ra, -173(s5)
                  lb           sp, 203(s5)
                  lb           sp, 30(s5)
                  lb           t3, 30(s5)
                  lb           s3, -99(s5)
                  lwu          ra, 177(s5)
                  lh           a3, 177(s5)
                  lb           a5, -222(s5)
                  lbu          ra, 160(s5)
                  andi         zero, s0, -808
                  sb           s4, 160(s5)
                  lbu          zero, -123(s5)
                  lh           s9, 125(s5) #end riscv_load_store_hazard_instr_stream_8
                  la           a4, region_0+494 #start load_store_instr_stream_4
                  la           a5, region_0+994 #start load_store_instr_stream_3
                  la           t4, region_0+467 #start load_store_instr_stream_0
                  la           gp, region_0+955 #start load_store_instr_stream_1
                  lbu          a6, -5(a4)
                  la           s3, region_0+851 #start load_store_instr_stream_2
                  ld           s6, 230(a5)
                  sb           a1, 384(s3)
                  lw           s7, 5(gp)
                  lhu          s7, -156(a5)
                  lb           t5, 0(t4)
                  lb           s0, -742(s3)
                  sb           s3, 14(t4)
                  sb           s9, -714(s3)
                  lb           s4, 975(s3)
                  sb           s4, 49(a4)
                  sb           a0, -808(s3)
                  sw           tp, -94(a5)
                  lwu          a0, 13(t4)
                  lb           s4, -11(a4)
                  lb           a1, 0(gp)
                  lh           t3, 9(gp)
                  lbu          t0, -35(a4)
                  sd           t2, 13(t4)
                  sb           ra, 219(a5)
                  lb           zero, 207(a5)
                  sw           ra, 2(a5) #end load_store_instr_stream_3
                  sh           t6, -13(gp)
                  sb           t5, 276(s3) #end load_store_instr_stream_2
                  lbu          s6, 0(t4)
                  sb           a0, 8(a4)
                  lb           s2, -10(gp)
                  lb           a2, -15(gp) #end load_store_instr_stream_1
                  lbu          s7, 53(a4) #end load_store_instr_stream_4
                  sb           zero, 0(t4) #end load_store_instr_stream_0
                  la           a3, region_0+39 #start riscv_hazard_instr_stream_15
                  or           t4, s9, s10
                  lb           t4, 228(a3)
                  c.addiw      s10, 15
                  srl          t4, s7, s7
                  c.or         a2, a2
                  csrrs        t3, 0x340, t4
                  addiw        s9, a2, -1921
                  addi         s10, t4, 669
                  c.or         a2, a2
                  c.sub        a2, a2
                  sd           s7, 153(a3)
                  sll          t4, s9, a2
                  lh           t4, 195(a3)
                  sh           s10, 51(a3)
                  sb           t3, 63(a3)
                  csrrw        s10, 0x340, s7
                  lbu          s10, 149(a3)
                  lbu          s9, 219(a3)
                  lbu          s9, 222(a3)
                  sb           s7, 108(a3)
                  sb           a2, 148(a3)
                  lbu          t3, 218(a3)
                  lb           s9, 21(a3)
                  csrrci       s10, 0x340, 0
                  sraw         a2, a2, t3
                  lhu          s7, 165(a3)
                  c.add        t3, s9
                  lbu          a2, 46(a3)
                  sb           s7, 83(a3)
                  sb           s10, 64(a3) #end riscv_hazard_instr_stream_15
                  addi         a4, zero, 1 #init loop 0 counter
                  csrrsi       s2, 0x340, 0
                  c.or         a0, s0
                  ori          t0, s7, -1187
                  lui          sp, 176238
                  c.andi       a3, -1
                  and          a0, gp, tp
                  c.add        s9, s10
                  addi         a2, zero, 4 #init loop 0 limit
                  csrrc        tp, 0x340, s11
                  csrrc        a3, 0x340, s9
sub_1_83_0_t:     c.li         t2, -1
                  csrrc        s7, 0x340, t2
                  c.and        a5, a5
                  addw         a7, t4, t4
                  remu         a0, s6, t0
                  slt          zero, s1, gp
                  mulhu        ra, a7, t4
                  csrrc        s8, 0x340, a1
                  addi         a4, a4, 3 #update loop 0 counter
                  mulhsu       a6, s3, sp
                  remuw        ra, a6, s2
                  nop
                  c.andi       a5, 24
                  srl          s6, t3, sp
                  bltu         a4, a2, sub_1_83_0_t #branch for loop 0
                  sll          s2, t1, s10
                  la           s6, region_0+1427 #start riscv_hazard_instr_stream_1
                  lui          t0, 213047
                  sb           s8, 2(s6)
                  lbu          t0, 5(s6)
                  c.ebreak;c.nop;
                  lbu          s9, -6(s6)
                  csrrwi       t0, 0x340, 12
                  mulhu        s7, a4, zero
                  sb           t0, -8(s6)
                  sraw         s7, s7, s9
                  lb           s9, 16(s6)
                  or           a4, t0, zero
                  xor          s9, zero, a4
                  lbu          s9, -15(s6)
                  addiw        a4, zero, 1462
                  lbu          s7, -4(s6)
                  sw           s9, -7(s6)
                  srliw        s7, s7, 11
                  xor          s7, s7, s7
                  sh           zero, 3(s6)
                  fence.i
                  lb           zero, -7(s6)
                  sub          zero, zero, s9
                  srliw        a4, s9, 6
                  lb           s7, -12(s6)
                  lhu          zero, 9(s6)
                  lhu          t0, 11(s6)
                  csrrs        s8, 0x340, zero
                  lhu          s9, 11(s6)
                  sb           s9, 10(s6) #end riscv_hazard_instr_stream_1
                  la           a5, region_0+1562 #start load_store_instr_stream_3
                  la           gp, region_0+844 #start load_store_instr_stream_2
                  la           t2, region_0+543 #start load_store_instr_stream_0
                  la           t1, region_0+436 #start load_store_instr_stream_1
                  sb           a6, -45(a5)
                  sb           t6, -4(a5)
                  lb           s10, -112(t1)
                  lbu          s5, -17(gp)
                  lbu          s6, -7(a5)
                  sb           t1, 49(a5)
                  sb           s2, 1303(t2)
                  lb           t3, -125(gp)
                  lhu          a0, 10(a5)
                  sw           s10, 84(t1)
                  lb           sp, -334(t2)
                  lbu          s3, -135(gp)
                  lh           s2, 56(t1)
                  lbu          a0, 177(gp)
                  lbu          s6, 152(t2)
                  sb           a3, 33(a5)
                  sw           a0, 244(t1)
                  lb           s4, -57(a5)
                  lhu          a2, 82(gp)
                  sw           t6, -240(t1)
                  lb           s6, 60(a5)
                  sb           a6, -42(t2)
                  lb           s8, 13(gp)
                  lb           s8, 197(gp)
                  lb           ra, 50(t1)
                  lbu          t5, -452(t2)
                  lwu          a6, -92(gp)
                  ld           s8, -18(a5) #end load_store_instr_stream_3
                  lbu          a3, 55(t2)
                  lb           s6, 474(t2)
                  lb           s7, -98(t1) #end load_store_instr_stream_1
                  lhu          s9, -148(gp) #end load_store_instr_stream_2
                  sb           zero, -438(t2) #end load_store_instr_stream_0
                  la           sp, region_0+1900 #start riscv_hazard_instr_stream_5
                  srliw        t1, a5, 4
                  lh           s8, 62(sp)
                  mulhu        tp, tp, tp
                  c.slli       a6, 16
                  sb           t1, -419(sp)
                  sltiu        tp, s8, -1520
                  c.xor        a2, a5
                  fence.i
                  sb           tp, -1587(sp)
                  sh           a2, -820(sp)
                  lbu          a6, -1841(sp)
                  fence
                  c.addiw      a6, -1
                  sb           tp, -477(sp)
                  sb           a5, -353(sp)
                  sb           t1, -1394(sp)
                  lbu          a6, -278(sp)
                  sb           a5, -1187(sp)
                  lh           a6, -1094(sp)
                  csrrsi       s8, 0x340, 0
                  sh           a5, -262(sp)
                  lbu          a2, -140(sp)
                  mul          tp, a2, s8
                  lb           a5, -696(sp)
                  rem          a6, tp, a6
                  lui          a2, 821625
                  srli         s8, a6, 42
                  lbu          a2, -1683(sp)
                  c.mv         tp, tp
                  sltiu        s8, a5, 1772
                  sb           t1, 59(sp)
                  c.srai       a5, 1
                  div          tp, a5, a2
                  csrrwi       t1, 0x340, 11
                  sltu         a6, a6, a2
                  sb           tp, -1399(sp)
                  ld           a6, -1276(sp)
                  sb           s8, -165(sp) #end riscv_hazard_instr_stream_5
                  la           s4, region_1+1746 #start riscv_hazard_instr_stream_11
                  c.srai       s0, 2
                  lbu          t0, 5(s4)
                  lbu          a7, -7(s4)
                  ori          a7, t1, 1155
                  csrrc        s5, 0x340, t0
                  divw         t1, t0, t1
                  sb           s0, -13(s4)
                  lb           s8, 7(s4)
                  lb           t1, 3(s4)
                  addw         s0, s8, s8
                  lb           a7, 12(s4)
                  auipc        s8, 849990
                  sub          s0, t0, s8
                  sb           s8, -1(s4)
                  lbu          s0, 11(s4)
                  slt          s5, a7, t0
                  c.ebreak;c.nop;
                  lbu          t0, 1(s4)
                  sw           a7, -6(s4)
                  lbu          s0, -3(s4)
                  lh           s0, -8(s4)
                  srai         s0, t0, 25
                  lhu          s8, -4(s4)
                  .4byte 0x00100073 # ebreak
                  andi         t1, t1, -1380
                  sh           s0, -6(s4)
                  divuw        s8, t1, s0
                  lw           s5, 6(s4)
                  remu         s5, a7, t0
                  lbu          t0, 9(s4)
                  divu         s8, t1, s8
                  c.addi       a7, 19
                  c.andi       s0, 29
                  xor          s8, s8, s5
                  srai         s0, a7, 8
                  srliw        s5, a7, 16
                  rem          s0, s5, t1
                  sb           s5, -1(s4)
                  lhu          s8, 4(s4)
                  sb           t1, -1(s4)
                  c.or         s0, s0
                  sh           s8, 2(s4)
                  andi         s5, s8, 509
                  lbu          t0, -13(s4)
                  lbu          a7, 12(s4)
                  lb           a7, 9(s4)
                  sh           s8, 8(s4)
                  c.nop
                  sb           t1, -13(s4)
                  sb           a7, -3(s4) #end riscv_hazard_instr_stream_11
sub_1_34:         jal          a4, 11f
0:                jal          ra, 4f
1:                jal          s4, 14f
2:                jal          a5, 9f
3:                jal          ra, 2b
4:                jal          t0, 3b
5:                c.j          13f
6:                jal          t1, 10f
7:                jal          sp, 8f
8:                jal          ra, 0b
9:                jal          t1, 12f
10:               c.j          5b
11:               jal          sp, 7b
12:               c.j          6b
13:               c.j          1b
14:               slti         a2, s7, -1237
                  la           s8, region_1+1763 #start load_store_instr_stream_1
                  la           a6, region_1+224 #start load_store_instr_stream_0
                  lb           s6, 256(a6)
                  lbu          t4, 871(a6)
                  sb           s5, -52(s8)
                  sb           s1, 11(a6)
                  lbu          t2, -42(s8)
                  lbu          s3, 981(a6)
                  lhu          t0, 1746(a6)
                  lb           s0, 1003(a6)
                  lb           a7, 1743(a6)
                  lb           zero, -40(s8)
                  sb           a2, 19(s8)
                  lwu          s4, 53(s8) #end load_store_instr_stream_1
                  sb           tp, -70(a6)
                  lbu          a5, 1211(a6) #end load_store_instr_stream_0
sub_1_31:         jal          a4, 14f
0:                jal          ra, 23f
1:                jal          t1, 26f
2:                jal          gp, 22f
3:                c.j          5f
4:                c.j          13f
5:                jal          a2, 16f
6:                c.j          11f
7:                jal          ra, 4b
8:                jal          t1, 9f
9:                c.j          24f
10:               jal          ra, 28f
11:               jal          ra, 2b
12:               c.j          0b
13:               c.j          8b
14:               jal          t1, 1b
15:               jal          ra, 21f
16:               c.j          19f
17:               c.j          6b
18:               c.j          15b
19:               c.j          18b
20:               c.j          3b
21:               jal          t1, 10b
22:               jal          ra, 7b
23:               jal          ra, 27f
24:               c.j          25f
25:               c.j          12b
26:               jal          t0, 17b
27:               c.j          20b
28:               c.nop
                  la           a3, region_1+1972 #start load_store_instr_stream_0
                  lb           a2, -238(a3)
                  la           s8, region_0+1417 #start load_store_instr_stream_1
                  lbu          tp, -22(a3)
                  lb           s0, -65(a3)
                  lbu          a0, -8(s8)
                  sw           s1, 19(s8)
                  lb           gp, -127(a3)
                  sb           ra, 56(s8)
                  lb           a0, 14(a3)
                  sb           s3, -164(a3)
                  lb           a7, -64(s8)
                  sd           s11, 20(a3)
                  lb           s3, -114(a3)
                  lh           t0, 13(s8)
                  lb           s10, -105(a3)
                  sw           s5, 3(s8) #end load_store_instr_stream_1
                  lbu          a0, -231(a3) #end load_store_instr_stream_0
                  la           sp, region_0+548 #start riscv_load_store_rand_instr_stream_3
                  remu         a2, a2, t3
                  div          s8, t6, s8
                  or           s8, a1, tp
                  mulhu        s5, s3, a0
                  c.or         a3, a1
                  sb           s5, -7(sp)
                  csrrci       a4, 0x340, 12
                  c.swsp       s5, 0(sp)
                  ori          s7, s3, -1972
                  lhu          t0, -12(sp)
                  lbu          s2, -7(sp)
                  lbu          t0, -13(sp)
                  lbu          ra, 5(sp)
                  lhu          s7, 14(sp)
                  remw         t3, gp, a4
                  c.mv         t5, t6
                  lb           t2, -11(sp)
                  lb           s8, -14(sp)
                  sh           t1, -10(sp)
                  remw         gp, s7, a6
                  csrrci       a6, 0x340, 22
                  sb           a0, -3(sp)
                  lb           gp, -12(sp)
                  sh           tp, -10(sp)
                  c.and        a4, a0
                  sraiw        a4, s3, 7
                  mulhu        a5, s2, ra
                  lb           s7, 1(sp)
                  lbu          a3, -7(sp)
                  slli         a3, a2, 1
                  sh           s1, -2(sp)
                  div          t1, t2, t1
                  c.slli       s0, 27
                  and          s3, ra, s9
                  lbu          tp, -9(sp) #end riscv_load_store_rand_instr_stream_3
sub_1_35:         jal          a4, 4f
0:                c.j          14f
1:                jal          t1, 24f
2:                c.j          0b
3:                jal          t0, 23f
4:                jal          s7, 21f
5:                jal          ra, 6f
6:                jal          gp, 8f
7:                jal          ra, 17f
8:                jal          t1, 22f
9:                jal          ra, 19f
10:               c.j          12f
11:               jal          ra, 18f
12:               jal          t1, 7b
13:               c.j          15f
14:               c.j          9b
15:               c.j          10b
16:               jal          ra, 1b
17:               c.j          2b
18:               c.j          13b
19:               c.j          3b
20:               jal          ra, 11b
21:               jal          ra, 20b
22:               c.j          16b
23:               jal          ra, 5b
24:               c.xor        a0, a2
sub_1_27:         jal          a4, 9f
0:                jal          t1, 7f
1:                c.j          6f
2:                c.j          0b
3:                c.j          20f
4:                c.j          16f
5:                c.j          21f
6:                c.j          27f
7:                jal          t1, 4b
8:                jal          ra, 12f
9:                c.j          5b
10:               c.j          2b
11:               jal          s2, 24f
12:               jal          t1, 15f
13:               c.j          28f
14:               jal          ra, 18f
15:               jal          ra, 14b
16:               jal          t5, 25f
17:               c.j          22f
18:               jal          ra, 3b
19:               jal          ra, 1b
20:               jal          t3, 17b
21:               c.j          10b
22:               c.j          26f
23:               c.j          13b
24:               jal          ra, 8b
25:               c.j          19b
26:               jal          t1, 23b
27:               c.j          11b
28:               sub          s10, zero, t4
                  la           s0, region_0+228 #start load_store_instr_stream_1
                  la           a5, region_1+1187 #start load_store_instr_stream_0
                  lb           t5, -2(a5)
                  sb           a5, 58(s0)
                  sb           ra, 55(s0)
                  sb           zero, 0(a5)
                  lw           s8, -63(a5)
                  lbu          s2, 12(s0)
                  sb           zero, 62(s0)
                  sb           s2, 57(s0)
                  lbu          sp, -14(s0)
                  lb           zero, -54(a5)
                  lb           a7, 40(s0)
                  lh           a3, -62(s0)
                  lhu          t0, 63(a5)
                  lbu          a3, -35(s0) #end load_store_instr_stream_1
                  sh           s1, -35(a5)
                  lbu          t1, -32(a5) #end load_store_instr_stream_0
                  la           t4, region_0+533 #start load_store_instr_stream_1
                  la           s0, region_1+336 #start load_store_instr_stream_0
                  lh           a2, -279(t4)
                  sh           s4, 1257(t4)
                  lw           s3, 36(s0)
                  lb           s6, 1226(t4)
                  lb           a1, 204(s0)
                  sh           a1, 1035(t4)
                  lbu          a6, 68(s0)
                  lhu          s8, 621(t4)
                  lb           sp, 1449(t4)
                  sb           s1, -199(s0)
                  sb           a6, 1005(t4) #end load_store_instr_stream_1
                  lbu          t3, -78(s0) #end load_store_instr_stream_0
                  la           s7, region_1+170 #start load_store_instr_stream_1
                  la           s9, region_1+795 #start load_store_instr_stream_0
                  sb           gp, 231(s7)
                  lb           s4, 14(s9)
                  ld           a5, 13(s9)
                  lwu          s3, 14(s7)
                  lbu          a6, 8(s9)
                  lb           t5, -138(s7)
                  lbu          ra, 16(s9)
                  sb           s7, 168(s7)
                  lhu          s6, 166(s7)
                  sb           s2, -13(s9)
                  lb           s6, -91(s7)
                  lb           gp, 11(s9)
                  sh           a4, 18(s7)
                  lb           s3, -151(s7)
                  lb           gp, 1(s9)
                  lb           s10, -4(s9)
                  sb           ra, -56(s7) #end load_store_instr_stream_1
                  sb           a6, 10(s9) #end load_store_instr_stream_0
sub_1_33:         jal          a4, 12f
0:                c.j          8f
1:                c.j          11f
2:                c.j          5f
3:                c.j          15f
4:                jal          ra, 2b
5:                c.j          17f
6:                c.j          14f
7:                c.j          3b
8:                c.j          1b
9:                jal          ra, 13f
10:               c.j          18f
11:               jal          t1, 16f
12:               c.j          9b
13:               jal          ra, 6b
14:               c.j          4b
15:               c.j          10b
16:               jal          ra, 7b
17:               c.j          0b
18:               srlw         ra, a5, s2
                  la           s3, region_0+138 #start load_store_instr_stream_1
                  la           s2, region_1+586 #start load_store_instr_stream_0
                  lbu          t0, 1813(s3)
                  sb           s7, -10(s2)
                  lbu          t3, 1129(s3)
                  sb           s7, 1545(s3)
                  sb           ra, -233(s2)
                  lh           s8, 472(s3)
                  lbu          sp, -43(s2)
                  lb           a0, -161(s2)
                  lbu          s9, 168(s3) #end load_store_instr_stream_1
                  lb           s9, -185(s2)
                  lbu          a0, -195(s2)
                  lb           a1, -231(s2) #end load_store_instr_stream_0
sub_1_20:         jal          a4, 13f
0:                c.j          10f
1:                jal          ra, 6f
2:                c.j          5f
3:                c.j          7f
4:                c.j          21f
5:                jal          t1, 15f
6:                jal          gp, 18f
7:                c.j          0b
8:                jal          ra, 11f
9:                c.j          2b
10:               c.j          1b
11:               jal          s2, 20f
12:               c.j          4b
13:               jal          ra, 12b
14:               c.j          22f
15:               jal          t1, 3b
16:               jal          ra, 19f
17:               jal          s2, 9b
18:               c.j          14b
19:               c.j          17b
20:               jal          t1, 16b
21:               c.j          8b
22:               fence
                  la           t0, region_1+1318 #start load_store_instr_stream_1
                  la           s6, region_0+1542 #start load_store_instr_stream_0
                  lb           a7, -11(t0)
                  lb           s7, -7(t0)
                  lb           s3, -59(s6)
                  sh           gp, -544(s6)
                  sb           s7, -7(t0)
                  lb           t4, 35(s6)
                  lb           t2, -141(s6)
                  sh           s2, -1168(s6)
                  lh           s2, -16(t0)
                  sh           t1, -8(t0)
                  lh           a5, -76(s6)
                  sb           s7, -9(t0)
                  lbu          t4, -1013(s6)
                  lb           s5, 15(t0)
                  sd           ra, 2(t0)
                  sb           s4, -12(t0) #end load_store_instr_stream_1
                  sh           s5, -820(s6) #end load_store_instr_stream_0
                  addi         a2, zero, -8 #init loop 1 counter
                  c.lui        a7, 21
                  srlw         ra, t1, s4
                  remu         s3, gp, s8
                  andi         t5, a5, 198
                  sra          a6, sp, ra
                  addi         zero, zero, 0 #init loop 1 limit
                  xor          s8, s3, s1
sub_1_85_1_t:     add          s6, s3, s5
                  addi         a2, a2, 4 #update loop 1 counter
                  remw         t2, s0, s3
                  addi         s7, zero, -7 #init loop 0 counter
                  csrrs        a6, 0x340, s6
                  addi         s9, zero, -20 #init loop 0 limit
                  divuw        t5, sp, a1
sub_1_85_0_t:     c.nop
                  addi         s7, s7, -4 #update loop 0 counter
                  c.subw       a3, a3
                  csrrci       a7, 0x340, 0
                  c.xor        a1, a4
                  bge          s7, s9, sub_1_85_0_t #branch for loop 0
                  c.nop
                  c.andi       a3, -1
                  lui          s4, 373305
                  c.bnez       a2, sub_1_85_1_t #branch for loop 1
                  nop
                  la           t0, region_0+932 #start riscv_load_store_hazard_instr_stream_0
                  lhu          s3, -78(t0)
                  c.srai       a4, 30
                  c.addi16sp   sp, 64
                  sb           a6, 199(t0)
                  sb           t0, 199(t0)
                  sra          a5, t3, a6
                  lb           tp, 199(t0)
                  sb           s4, 199(t0)
                  lbu          s7, -51(t0)
                  lb           s6, 197(t0)
                  .4byte 0x00100073 # ebreak
                  auipc        a2, 775357
                  lb           ra, 197(t0)
                  lbu          a1, -81(t0)
                  sh           s9, -222(t0)
                  lh           a7, -222(t0)
                  ld           t2, -124(t0)
                  sw           t4, -124(t0)
                  srlw         ra, s1, t3
                  lhu          zero, -124(t0)
                  addiw        s8, s3, -1728
                  lhu          s0, -124(t0)
                  lb           t2, -198(t0)
                  lh           a4, -198(t0) #end riscv_load_store_hazard_instr_stream_0
sub_1_29:         jal          a4, 0f
0:                jal          t0, 5f
1:                jal          sp, 7f
2:                jal          ra, 8f
3:                jal          t1, 11f
4:                c.j          6f
5:                c.j          10f
6:                jal          ra, 3b
7:                c.j          9f
8:                c.j          4b
9:                c.j          2b
10:               jal          ra, 1b
11:               sltiu        a6, s6, -830
                  la           a3, region_0+429 #start riscv_load_store_hazard_instr_stream_13
                  addi         s2, a2, 362
                  lbu          s9, 15(a3)
                  sw           t6, 7(a3)
                  sb           s11, 7(a3)
                  sw           a2, 7(a3)
                  lbu          t0, -2(a3)
                  lbu          a2, -2(a3)
                  lb           s2, -2(a3)
                  sb           sp, -2(a3)
                  lb           ra, -16(a3)
                  lb           gp, -8(a3)
                  or           a4, s2, a2
                  csrrci       s0, 0x340, 0
                  lb           a6, 16(a3) #end riscv_load_store_hazard_instr_stream_13
                  la           sp, region_0+1648 #start riscv_load_store_hazard_instr_stream_4
                  sh           t1, 212(sp)
                  mul          a1, a6, t6
                  lb           a4, 212(sp)
                  lhu          s4, 212(sp)
                  sb           zero, 212(sp)
                  lbu          zero, 212(sp)
                  sb           t1, -131(sp)
                  sb           t1, -131(sp)
                  lbu          a6, -131(sp)
                  lbu          s0, -187(sp)
                  lb           s2, -187(sp)
                  lbu          s2, -187(sp)
                  lbu          t2, -187(sp)
                  lbu          a6, 245(sp)
                  sb           t3, 9(sp)
                  sb           s11, 9(sp)
                  xori         a4, s5, -1695
                  lbu          tp, -91(sp)
                  lb           s2, -160(sp)
                  sb           t0, -156(sp)
                  sll          a5, tp, tp
                  csrrci       a3, 0x340, 0
                  lbu          s9, -156(sp) #end riscv_load_store_hazard_instr_stream_4
                  la           a7, region_0+1496 #start riscv_load_store_rand_instr_stream_7
                  remuw        ra, s5, a1
                  lbu          a0, 341(a7)
                  lw           s6, -1380(a7)
                  sw           s11, 404(a7)
                  sllw         s6, a6, t1
                  fence.i
                  csrrci       a4, 0x340, 0
                  sb           t3, 23(a7)
                  lb           t0, -331(a7)
                  lbu          s8, -706(a7)
                  csrrw        t2, 0x340, s2
                  sll          s5, t3, tp
                  sb           a7, -508(a7)
                  addi         a2, s6, -1128
                  srlw         s0, zero, gp
                  divuw        s6, a3, sp
                  sb           ra, -301(a7)
                  sb           a0, -921(a7)
                  sw           s4, 128(a7)
                  srliw        ra, s11, 25
                  lb           s8, -1129(a7)
                  sra          t1, zero, t0
                  srli         gp, a1, 15
                  c.and        a1, a0
                  csrrwi       s0, 0x340, 10
                  slt          t0, s7, ra
                  lbu          s2, 349(a7)
                  lbu          ra, -303(a7)
                  csrrsi       a4, 0x340, 0
                  addiw        t3, t1, 1474
                  lb           s7, -789(a7)
                  lh           a3, -862(a7)
                  sb           s10, -584(a7)
                  sltiu        s6, a3, -1612
                  slli         s7, t4, 26
                  sb           a2, 309(a7)
                  c.addw       a0, a4
                  lwu          a4, 248(a7)
                  or           a0, a6, t2
                  sllw         t3, a3, s0
                  srli         s10, t5, 45
                  sb           s11, -1401(a7)
                  slt          a2, t4, s9
                  c.or         a3, a1
                  lbu          s8, 401(a7)
                  sb           a1, -437(a7)
                  csrrsi       t5, 0x340, 19
                  ld           t3, 120(a7)
                  csrrwi       s3, 0x340, 21
                  lb           s10, -343(a7)
                  c.addi       a1, -1
                  divw         tp, s3, a4
                  sw           s9, 44(a7)
                  sb           s6, 422(a7)
                  lbu          zero, -1197(a7)
                  subw         s4, t1, t4
                  lb           sp, -676(a7) #end riscv_load_store_rand_instr_stream_7
                  la           a6, region_0+1320 #start load_store_instr_stream_0
                  sh           t2, -890(a6)
                  la           s4, region_1+1500 #start load_store_instr_stream_1
                  lbu          t4, 15(s4)
                  sb           t0, -651(a6)
                  sb           a6, 3(s4)
                  sb           s7, 5(s4)
                  lb           t4, -1223(a6)
                  lhu          gp, -332(a6)
                  lbu          a0, -15(s4)
                  sw           s3, 16(s4)
                  lb           t2, 12(s4)
                  lbu          sp, -505(a6)
                  sh           gp, -1236(a6)
                  lbu          t5, 3(s4)
                  lb           a4, -15(s4)
                  lbu          t1, 3(s4) #end load_store_instr_stream_1
                  sb           s2, -286(a6) #end load_store_instr_stream_0
                  la           sp, region_0+1838 #start riscv_hazard_instr_stream_7
                  srl          s0, a1, a0
                  sraiw        s0, a0, 17
                  divw         s0, s4, s0
                  mulw         s5, s5, t5
                  lh           t5, -42(sp)
                  lh           s4, 22(sp)
                  fence
                  or           a0, s0, a1
                  sb           s4, -13(sp)
                  lb           t5, 15(sp)
                  lh           t5, -4(sp)
                  sb           a0, 46(sp)
                  lbu          t5, 53(sp)
                  sll          t5, t5, a0
                  sh           s5, -28(sp)
                  rem          a1, t5, a1
                  sb           s0, 31(sp)
                  mulw         a1, a1, t5
                  sb           a1, -46(sp)
                  lbu          a0, -60(sp)
                  remw         s0, s5, s5
                  ori          a1, s4, -1474
                  sb           s4, 39(sp)
                  mulhsu       s4, a0, a1
                  lb           s0, -22(sp)
                  fence
                  sb           s5, -57(sp)
                  sb           t5, 4(sp)
                  lh           s5, 46(sp)
                  sb           t5, 53(sp)
                  c.sub        a1, a1
                  c.addw       a0, a1
                  sb           t5, 9(sp)
                  csrrci       s0, 0x340, 0
                  sb           a0, 6(sp)
                  csrrwi       a1, 0x340, 11
                  lbu          t5, -56(sp)
                  sb           s0, 17(sp)
                  sh           a1, 12(sp)
                  divw         a0, t5, a0
                  lb           s0, -39(sp)
                  divuw        a1, a0, a0
                  ld           s0, 2(sp)
                  lb           a1, -16(sp)
                  c.addw       a0, s0
                  c.and        a0, s0
                  sh           s0, 46(sp)
                  ld           a0, 26(sp)
                  lbu          s0, -47(sp)
                  sb           t5, -43(sp) #end riscv_hazard_instr_stream_7
                  la           sp, region_0+1833 #start riscv_load_store_hazard_instr_stream_1
                  lbu          s7, -42(sp)
                  csrrs        s4, 0x340, s3
                  sb           a6, 20(sp)
                  csrrwi       tp, 0x340, 18
                  sb           s7, 20(sp)
                  lbu          t3, 22(sp)
                  sb           s0, 36(sp)
                  lb           s7, 36(sp)
                  sb           t6, 36(sp)
                  addw         t2, s10, s3
                  sb           a1, -30(sp)
                  c.and        a1, a1
                  lb           s7, -46(sp)
                  lbu          t0, -46(sp)
                  sh           a1, 17(sp)
                  lh           t2, 29(sp)
                  lh           s7, 29(sp)
                  slt          s6, s5, a6
                  lhu          s7, -11(sp)
                  lhu          s9, 45(sp)
                  lbu          s9, 45(sp)
                  sraiw        gp, s9, 9
                  sb           t4, -6(sp) #end riscv_load_store_hazard_instr_stream_1
                  la           sp, region_1+1600 #start riscv_load_store_hazard_instr_stream_15
                  c.nop
                  lb           t4, -74(sp)
                  lb           gp, -74(sp)
                  lh           s5, -178(sp)
                  lbu          a0, -178(sp)
                  lbu          s9, -178(sp)
                  sb           a6, 99(sp)
                  divu         s3, s9, s9
                  lhu          t3, 118(sp)
                  lhu          a4, -2(sp)
                  lbu          zero, 7(sp)
                  sb           a3, 7(sp)
                  sb           a6, 7(sp)
                  sb           s3, 7(sp)
                  sb           s2, 247(sp)
                  sh           s0, 98(sp)
                  lb           tp, -19(sp)
                  lb           a0, -166(sp)
                  sb           a1, -100(sp)
                  sb           zero, -39(sp)
                  lb           gp, -39(sp)
                  lh           t1, -62(sp) #end riscv_load_store_hazard_instr_stream_15
                  la           gp, region_0+1481 #start load_store_instr_stream_0
                  sb           tp, 14(gp)
                  lbu          a0, 10(gp)
                  la           s8, region_1+110 #start load_store_instr_stream_1
                  lb           s4, 24(gp)
                  lb           a3, 7(s8)
                  lb           zero, -24(gp)
                  sb           a6, -15(s8)
                  sb           s11, 4(s8)
                  lb           s10, -5(s8)
                  lhu          s6, 49(gp)
                  sb           a7, -15(s8)
                  lb           t5, -7(s8) #end load_store_instr_stream_1
                  lb           a2, 62(gp)
                  sh           t0, -49(gp) #end load_store_instr_stream_0
                  la           sp, region_1+741 #start riscv_load_store_rand_instr_stream_15
                  sb           a1, -36(sp)
                  sll          s6, s0, a3
                  sb           a3, 48(sp)
                  lb           s3, 50(sp)
                  ori          ra, t1, -444
                  xor          s6, t4, a3
                  sd           s11, -29(sp)
                  c.add        a7, t5
                  slli         a6, s0, 49
                  lb           a0, -52(sp)
                  sh           t0, 15(sp)
                  fence
                  sltu         t2, s10, s0
                  remu         t0, a4, s0
                  sraw         t2, a2, t5
                  sb           a2, 30(sp)
                  c.addiw      s8, 19
                  .4byte 0x00100073 # ebreak
                  divuw        s8, s11, s10
                  slliw        s6, a7, 5
                  sb           s4, 5(sp)
                  sb           s0, -25(sp)
                  .4byte 0x00100073 # ebreak
                  sraiw        t5, a7, 31
                  lw           a6, -61(sp)
                  mulh         gp, a2, s11
                  subw         s7, a2, zero
                  remuw        tp, t6, a7
                  lbu          t2, 19(sp)
                  addiw        a4, zero, 1619
                  csrrwi       s0, 0x340, 26
                  sub          a4, a1, a7
                  mulh         zero, a0, t5
                  lbu          t1, -37(sp)
                  lbu          t0, -48(sp)
                  rem          a3, gp, a2
                  lb           t0, -52(sp)
                  c.subw       a3, a3
                  csrrc        a6, 0x340, t6
                  sb           t4, -7(sp)
                  lb           zero, -7(sp) #end riscv_load_store_rand_instr_stream_15
                  addi         a2, zero, -10 #init loop 1 counter
                  c.addiw      a1, -1
                  slliw        s2, s7, 30
                  sltiu        s8, ra, 1486
                  addi         a7, zero, -14 #init loop 1 limit
                  div          t5, a5, s10
                  c.ebreak;c.nop;
sub_1_86_1_t:     rem          tp, s0, s7
                  addi         a2, a2, -7 #update loop 1 counter
                  addw         t3, s3, s5
                  div          s7, s2, a7
                  addi         a3, zero, -7 #init loop 0 counter
                  addi         zero, zero, 0 #init loop 0 limit
                  c.or         a1, a3
sub_1_86_0_t:     divw         s2, s0, a5
                  addi         a3, a3, 7 #update loop 0 counter
                  div          s2, t6, s0
                  c.bnez       a3, sub_1_86_0_t #branch for loop 0
                  srai         sp, t6, 16
                  bge          a2, a7, sub_1_86_1_t #branch for loop 1
                  c.srli       a0, 18
                  la           t3, region_0+1338 #start riscv_load_store_rand_instr_stream_8
                  c.slli       tp, 8
                  sb           a4, 3(t3)
                  c.subw       a0, a1
                  c.addw       a4, a3
                  lb           s7, 10(t3)
                  lbu          s0, 15(t3)
                  c.or         a2, a5
                  sraiw        a6, s3, 10
                  c.or         s0, a1
                  lwu          s5, -2(t3)
                  c.addi4spn   a0, sp, 336
                  c.srli       a1, 30
                  srl          a2, zero, t2
                  lh           t0, 4(t3)
                  slliw        s8, a7, 26
                  add          s5, ra, s6
                  addiw        s3, s11, 572
                  div          t2, a2, a0
                  sb           t0, 12(t3)
                  subw         a4, sp, s10
                  lb           t0, 13(t3)
                  add          s7, t5, a4
                  sh           t5, 14(t3)
                  lb           a4, -5(t3)
                  sraw         t1, s8, s10
                  lh           a4, 14(t3)
                  sraw         tp, zero, s8
                  sub          s6, s9, t2
                  lb           s9, -7(t3)
                  csrrwi       t5, 0x340, 11
                  divu         s5, s7, s5
                  sb           s9, 8(t3)
                  auipc        s6, 345009
                  remuw        a3, s7, a3
                  sllw         s7, t1, t2
                  sraw         a6, s9, a4
                  divu         t0, s1, s8
                  c.lui        s6, 30
                  c.addiw      s3, 9
                  c.add        t0, s6
                  sra          a6, t6, a0
                  lh           a2, 10(t3) #end riscv_load_store_rand_instr_stream_8
                  la           a1, region_0+1660 #start riscv_hazard_instr_stream_10
                  sra          a4, a4, a4
                  mul          a7, a7, s0
                  c.xor        s0, a4
                  sltiu        a5, a7, -820
                  sb           s0, -5(a1)
                  lh           s2, 6(a1)
                  sb           s2, 2(a1)
                  lb           s0, 15(a1)
                  sb           t1, 5(a1)
                  lbu          a7, 15(a1)
                  sh           a5, 8(a1)
                  div          a7, a7, a4
                  lbu          s0, 9(a1)
                  lbu          a7, 7(a1)
                  lb           s0, -5(a1)
                  sb           a5, 7(a1)
                  srlw         t1, a7, a7
                  srli         a5, a7, 8
                  lwu          a5, 4(a1)
                  c.ebreak;c.nop;
                  c.srai       a5, 17
                  lb           s0, -11(a1)
                  lb           a7, 5(a1)
                  lhu          a7, 10(a1)
                  sb           s0, 5(a1)
                  lb           t1, -8(a1)
                  csrrw        a7, 0x340, a5
                  sb           s2, -11(a1)
                  c.add        s2, a5
                  c.xor        s0, s0
                  lbu          t1, -1(a1)
                  lb           s0, 3(a1)
                  addiw        a5, a4, -370
                  lb           a4, 9(a1)
                  sltiu        a7, a4, 914
                  lbu          t1, -14(a1)
                  remw         a7, a5, s2
                  lwu          a4, 4(a1)
                  ori          a5, a5, -577
                  lb           a7, 4(a1)
                  sb           t1, 2(a1)
                  sll          a5, a7, a5
                  csrrc        t1, 0x340, s0
                  csrrw        s2, 0x340, a7
                  divuw        s0, t1, s2
                  .4byte 0x00100073 # ebreak
                  lb           s2, 9(a1)
                  c.srli       a4, 27
                  .4byte 0x00100073 # ebreak
                  c.ebreak;c.nop;
                  csrrw        a4, 0x340, s0
                  div          a7, a5, t1
                  csrrc        s0, 0x340, t1
                  sh           a7, -6(a1)
                  lbu          t1, 1(a1)
                  sb           s0, 13(a1)
                  rem          s0, a7, s0
                  divu         a7, s0, a4
                  mulw         a5, a4, a4
                  lbu          a7, 16(a1) #end riscv_hazard_instr_stream_10
                  la           sp, region_0+386 #start riscv_load_store_hazard_instr_stream_3
                  lbu          s6, 53(sp)
                  lbu          s3, 53(sp)
                  sb           a4, 53(sp)
                  lbu          a7, 53(sp)
                  sb           t4, 53(sp)
                  lb           s2, 53(sp)
                  lb           tp, 53(sp)
                  lb           a0, 53(sp)
                  sb           a0, 53(sp)
                  sb           t5, 53(sp)
                  c.nop
                  sb           a2, 53(sp)
                  lbu          s9, 53(sp) #end riscv_load_store_hazard_instr_stream_3
sub_1_25:         jal          a4, 1f
0:                c.j          16f
1:                jal          gp, 8f
2:                jal          t1, 9f
3:                c.j          20f
4:                c.j          13f
5:                c.j          10f
6:                c.j          14f
7:                jal          t1, 21f
8:                jal          ra, 6b
9:                jal          ra, 18f
10:               jal          t1, 7b
11:               c.j          4b
12:               c.j          15f
13:               jal          ra, 19f
14:               jal          ra, 11b
15:               c.j          0b
16:               jal          t1, 3b
17:               c.j          5b
18:               c.j          17b
19:               jal          ra, 12b
20:               c.j          2b
21:               sltiu        t1, a7, 1998
                  la           t3, region_0+1884 #start riscv_load_store_rand_instr_stream_17
                  sd           sp, -4(t3)
                  c.and        a4, s0
                  lh           s4, -16(t3)
                  sb           t6, -13(t3)
                  c.srli       a4, 4
                  lb           s0, -15(t3)
                  lb           s10, -3(t3)
                  lb           a7, -15(t3)
                  lb           s10, 7(t3)
                  sltiu        a0, ra, 1258
                  c.slli       t0, 31
                  lb           a6, -14(t3)
                  sraw         s7, a7, s2
                  fence.i
                  lb           t2, -7(t3)
                  lbu          sp, 11(t3)
                  sh           a3, -6(t3)
                  sllw         s9, t0, sp
                  lh           a7, 8(t3)
                  c.add        s4, a4
                  c.addi16sp   sp, 448
                  slliw        a7, s9, 19
                  divu         s0, s1, a2
                  lbu          sp, 1(t3)
                  div          gp, a1, a6
                  sb           t2, 12(t3)
                  lb           a1, 10(t3)
                  lbu          t5, -6(t3)
                  lbu          a2, -10(t3)
                  lh           a3, -6(t3)
                  lb           t5, -7(t3)
                  remw         zero, s11, a4
                  divuw        ra, s1, a5
                  csrrsi       t0, 0x340, 19
                  lb           a2, 6(t3)
                  sh           s7, 16(t3)
                  lb           tp, -3(t3)
                  csrrci       a2, 0x340, 0
                  xor          t2, a3, t5
                  c.add        s8, gp
                  lb           a6, 16(t3)
                  lb           a5, -11(t3)
                  sb           s9, -16(t3)
                  sb           zero, 1(t3)
                  sb           s0, -5(t3)
                  lb           a5, -7(t3)
                  lb           a0, 13(t3) #end riscv_load_store_rand_instr_stream_17
                  la           t3, region_0+1876 #start riscv_hazard_instr_stream_4
                  csrrc        s5, 0x340, a2
                  lwu          sp, -44(t3)
                  c.or         a5, a0
                  sllw         sp, a2, a0
                  rem          a2, a0, zero
                  add          a2, zero, a5
                  srl          zero, a0, a5
                  lbu          a2, -206(t3)
                  sb           s5, -701(t3)
                  sb           a5, -979(t3)
                  mulhsu       s5, a2, a5
                  remu         a5, zero, a0
                  sb           s5, -242(t3)
                  sw           a0, -544(t3)
                  lbu          sp, -638(t3)
                  sh           sp, -610(t3)
                  sub          a5, a2, sp
                  sh           a5, -1034(t3)
                  c.addi       a0, 12
                  sb           sp, -1415(t3)
                  c.or         a0, a5
                  c.addi       sp, 26
                  lbu          a2, -19(t3)
                  lbu          sp, -1589(t3) #end riscv_hazard_instr_stream_4
                  la           s2, region_1+1228 #start load_store_instr_stream_0
                  la           ra, region_1+49 #start load_store_instr_stream_1
                  ld           s4, -220(s2)
                  lb           a7, 1678(ra)
                  sb           s10, 1206(ra)
                  lbu          s10, -245(s2)
                  lh           s8, 1701(ra)
                  lhu          s9, -74(s2)
                  sb           a1, 1380(ra)
                  lbu          a1, 1184(ra)
                  lb           s5, -141(s2)
                  lb           t4, 167(s2)
                  sb           s5, 646(ra)
                  sb           s8, -209(s2)
                  lh           s3, 1787(ra)
                  lhu          s0, -110(s2)
                  sb           gp, 1021(ra)
                  lbu          a6, -212(s2)
                  lhu          a0, 252(s2)
                  lh           t1, 325(ra) #end load_store_instr_stream_1
                  lhu          a0, 242(s2) #end load_store_instr_stream_0
                  la           sp, region_0+1710 #start riscv_hazard_instr_stream_2
                  divw         tp, a1, ra
                  sb           s7, 15(sp)
                  nop
                  lb           tp, 9(sp)
                  sb           a1, 4(sp)
                  subw         tp, ra, ra
                  c.srai       a1, 10
                  lbu          s7, -12(sp)
                  andi         t1, ra, -55
                  lbu          a1, -5(sp)
                  xor          tp, tp, t1
                  c.and        a1, a1
                  sltu         tp, s7, t1
                  sh           s3, 2(sp)
                  lbu          s3, 2(sp)
                  addiw        s7, s7, 397
                  c.mv         t1, s3
                  sw           tp, 10(sp)
                  lb           t1, -5(sp)
                  lb           a1, -8(sp)
                  sllw         ra, s3, tp
                  auipc        t1, 908681
                  sllw         tp, ra, a1
                  srai         s3, a1, 48
                  sb           ra, -11(sp)
                  sub          t1, a1, s3
                  sb           s7, 0(sp)
                  lbu          t1, 7(sp)
                  lb           tp, -15(sp)
                  sb           tp, 11(sp)
                  srli         a1, t1, 19
                  sb           a1, -13(sp)
                  srliw        a1, ra, 12
                  sw           a1, -14(sp)
                  mulw         ra, t1, a1
                  sb           tp, -1(sp)
                  slti         ra, s7, -1240
                  c.ebreak;c.nop;
                  lw           t1, -2(sp)
                  sb           tp, 11(sp)
                  lhu          ra, 16(sp)
                  c.subw       a1, a1
                  lui          a1, 873013
                  c.or         a1, a1
                  sb           s7, 15(sp)
                  or           t1, a1, s3
                  sb           tp, -13(sp)
                  lbu          ra, 7(sp)
                  lh           tp, -8(sp) #end riscv_hazard_instr_stream_2
                  la           t3, region_1+146 #start riscv_load_store_rand_instr_stream_11
                  c.lui        a5, 21
                  divw         a3, zero, gp
                  lh           s5, 24(t3)
                  lhu          s0, -28(t3)
                  sllw         t1, s8, s8
                  csrrc        t2, 0x340, t2
                  sb           a7, -35(t3)
                  lh           s3, 58(t3)
                  c.addw       s0, s0
                  sraiw        s2, ra, 25
                  .4byte 0x00100073 # ebreak
                  lbu          a1, 31(t3)
                  lbu          s0, -5(t3)
                  sb           s7, -3(t3)
                  lwu          s8, -2(t3)
                  sb           s5, 53(t3)
                  c.ebreak;c.nop;
                  mulhsu       t4, a5, s10
                  csrrci       gp, 0x340, 0
                  lb           sp, -9(t3)
                  sh           s11, -14(t3)
                  lb           s8, 47(t3)
                  lb           tp, 31(t3)
                  xor          a6, ra, t4
                  lb           s4, 29(t3)
                  sh           t6, -32(t3) #end riscv_load_store_rand_instr_stream_11
sub_1_19:         jal          a4, 1f
0:                c.j          7f
1:                jal          t1, 10f
2:                c.j          6f
3:                c.j          4f
4:                c.j          19f
5:                jal          t1, 2b
6:                jal          a1, 0b
7:                c.j          8f
8:                c.j          17f
9:                jal          ra, 18f
10:               c.j          11f
11:               c.j          12f
12:               jal          ra, 13f
13:               c.j          5b
14:               c.j          3b
15:               jal          a3, 9b
16:               jal          ra, 14b
17:               c.j          15b
18:               c.j          16b
19:               srli         s3, a2, 59
                  la           sp, region_0+261 #start riscv_load_store_hazard_instr_stream_6
                  lbu          s2, -2(sp)
                  sb           t5, -8(sp)
                  sb           a7, -11(sp)
                  sb           s4, 14(sp)
                  mul          ra, s7, a6
                  sh           s11, -13(sp)
                  sltu         s6, s8, t6
                  sb           s6, 14(sp)
                  lbu          s9, 5(sp)
                  lbu          t1, 4(sp)
                  lwu          s3, -5(sp)
                  sb           a0, 2(sp)
                  lb           s8, 2(sp)
                  fence.i
                  sb           s2, 2(sp)
                  lbu          a7, -8(sp)
                  lbu          a1, -14(sp)
                  lb           gp, -16(sp)
                  c.li         tp, 25
                  csrrwi       a1, 0x340, 6
                  lh           s2, 3(sp)
                  lb           s5, 7(sp)
                  lbu          s3, 15(sp) #end riscv_load_store_hazard_instr_stream_6
                  la           sp, region_1+1655 #start riscv_load_store_hazard_instr_stream_12
                  sraw         t5, a7, s4
                  c.srli       a4, 3
                  sllw         a5, s8, t2
                  sh           a2, -1339(sp)
                  lh           s10, -799(sp)
                  mulhu        s5, gp, s3
                  sd           s10, -647(sp)
                  lbu          t0, 212(sp)
                  csrrsi       s0, 0x340, 1
                  sb           sp, 212(sp)
                  sb           a1, -1536(sp)
                  sb           a0, -1396(sp)
                  lb           s10, -1396(sp)
                  sb           a1, -1396(sp)
                  c.or         a4, a1
                  lbu          a3, -470(sp)
                  lbu          t3, -1408(sp)
                  lhu          ra, 121(sp) #end riscv_load_store_hazard_instr_stream_12
                  la           a1, region_0+1169 #start riscv_load_store_hazard_instr_stream_2
                  lbu          a2, -25(a1)
                  lb           a4, 108(a1)
                  slti         a6, s0, -1567
                  lb           zero, -95(a1)
                  c.subw       a5, a1
                  lhu          s3, -95(a1)
                  lw           s8, 99(a1)
                  sw           t2, 99(a1)
                  lhu          a3, 43(a1)
                  lbu          s10, -154(a1)
                  lwu          s5, -177(a1)
                  c.xor        a5, a1
                  lb           s3, 22(a1) #end riscv_load_store_hazard_instr_stream_2
                  la           t1, region_1+935 #start riscv_hazard_instr_stream_13
                  lhu          s0, 25(t1)
                  lb           s0, 43(t1)
                  lbu          sp, -36(t1)
                  sb           s5, 26(t1)
                  lh           sp, -5(t1)
                  lbu          s0, -44(t1)
                  sd           sp, 41(t1)
                  sltiu        a2, sp, 1344
                  srli         s9, s9, 25
                  lb           s5, 38(t1)
                  div          s0, a2, s5
                  lbu          a2, -54(t1)
                  lb           sp, -7(t1)
                  ld           t0, 25(t1)
                  c.and        a2, a2
                  lb           sp, -41(t1)
                  c.srai       a2, 17
                  lb           s9, 30(t1)
                  lh           s0, -15(t1)
                  c.addi16sp   sp, -16
                  csrrwi       sp, 0x340, 3
                  lbu          s9, -38(t1)
                  lbu          s9, -1(t1)
                  subw         a2, s0, s0
                  lb           a2, -62(t1)
                  lbu          s9, -55(t1)
                  lhu          sp, -47(t1)
                  csrrci       s0, 0x340, 2
                  sb           a2, 18(t1)
                  csrrc        sp, 0x340, sp
                  lh           t0, -29(t1)
                  lb           s0, -50(t1)
                  slli         t0, s0, 4
                  lb           t0, -21(t1)
                  sh           a2, 63(t1)
                  c.slli       s0, 20
                  slt          s5, s9, a2
                  csrrs        s0, 0x340, s5
                  mulh         sp, sp, s5
                  c.lui        s0, 30
                  lb           s5, 15(t1)
                  lbu          t0, 30(t1)
                  lb           s9, 22(t1)
                  .4byte 0x00100073 # ebreak
                  lbu          s5, -16(t1)
                  lbu          s0, -37(t1)
                  lhu          s9, 55(t1) #end riscv_hazard_instr_stream_13
sub_1_22:         jal          a4, 7f
0:                c.j          1f
1:                c.j          5f
2:                c.j          3f
3:                c.j          6f
4:                jal          t0, 10f
5:                jal          ra, 2b
6:                c.j          8f
7:                c.j          12f
8:                jal          t3, 9f
9:                jal          sp, 4b
10:               jal          ra, 11f
11:               c.j          13f
12:               c.j          0b
13:               xori         a5, gp, 1437
                  la           t2, region_1+883 #start load_store_instr_stream_1
                  la           s8, region_0+1836 #start load_store_instr_stream_0
                  lbu          a4, 107(s8)
                  lb           a2, 86(t2)
                  lbu          a4, -252(t2)
                  lh           ra, -118(s8)
                  lbu          s9, -186(t2)
                  lbu          zero, 24(t2)
                  sb           zero, 117(s8)
                  lh           s10, -197(t2)
                  sh           a7, 43(t2)
                  lhu          s7, -241(t2)
                  lbu          sp, -110(s8)
                  lb           a6, 147(t2) #end load_store_instr_stream_1
                  lh           t5, 158(s8) #end load_store_instr_stream_0
                  la           a7, region_1+1549 #start riscv_load_store_rand_instr_stream_5
                  subw         sp, gp, s2
                  lbu          s5, -3(a7)
                  lh           s6, 7(a7)
                  xori         s3, sp, 1809
                  c.addi       a4, -1
                  c.and        s0, a4
                  lbu          zero, 12(a7)
                  c.addi4spn   a3, sp, 864
                  lbu          a4, -14(a7)
                  lbu          a5, 8(a7)
                  sllw         s5, a2, t3
                  lb           s4, 14(a7)
                  lh           a3, 3(a7)
                  sb           tp, -10(a7)
                  sb           s1, 16(a7)
                  divw         s0, a1, t1
                  c.subw       a2, a3
                  c.addi       s5, 12
                  div          t4, s8, zero
                  add          a6, s4, s11
                  srl          s5, s7, t1
                  lbu          gp, 15(a7)
                  sb           a3, -7(a7)
                  lbu          t2, 0(a7)
                  sb           a6, 9(a7)
                  sb           sp, -3(a7)
                  c.xor        a2, a4
                  lhu          a2, -11(a7)
                  c.lui        s5, 8
                  mulhu        s9, a1, t6
                  addiw        a1, a1, 1027
                  remw         a0, t3, ra
                  c.srai       a2, 29
                  mulh         s8, s10, s8
                  lbu          t1, 2(a7)
                  auipc        a5, 147185
                  c.srai       s0, 26
                  lb           a3, 10(a7) #end riscv_load_store_rand_instr_stream_5
                  la           ra, region_1+1822 #start load_store_instr_stream_2
                  la           tp, region_1+1120 #start load_store_instr_stream_1
                  lhu          s10, -32(ra)
                  la           s9, region_1+807 #start load_store_instr_stream_0
                  la           s7, region_1+1355 #start load_store_instr_stream_4
                  la           a0, region_1+1743 #start load_store_instr_stream_3
                  lbu          a1, -573(ra)
                  lbu          s5, 10(a0)
                  lhu          t1, -2(tp)
                  lbu          a5, 13(a0)
                  lb           s3, 48(s9)
                  lh           a5, 23(s7)
                  sb           s4, -1(a0)
                  lbu          a1, 235(s7)
                  lhu          t2, -1280(ra)
                  lb           zero, 4(a0)
                  lbu          s5, -9(tp)
                  lh           s0, -195(s7)
                  sh           t3, -133(s9)
                  lb           gp, 190(s9)
                  sb           s4, -485(ra)
                  lw           a2, -87(s7)
                  lb           a5, -106(s7)
                  lwu          a2, -7(a0)
                  sh           gp, -790(ra)
                  sb           tp, 29(s9)
                  lb           s0, -11(a0)
                  lb           a1, 202(s7)
                  sb           s8, -1235(ra)
                  sb           s7, 232(s7)
                  lhu          t2, -13(a0)
                  lbu          a5, 72(s7)
                  lb           gp, -60(s7)
                  lb           t5, -9(tp)
                  lb           gp, 1(a0)
                  lh           t0, 31(s9)
                  lh           zero, 0(ra)
                  lbu          t4, 3(tp)
                  sw           t0, 12(tp) #end load_store_instr_stream_1
                  ld           gp, 1(a0) #end load_store_instr_stream_3
                  lb           a5, 26(ra) #end load_store_instr_stream_2
                  lbu          a2, 220(s7) #end load_store_instr_stream_4
                  lbu          s0, -90(s9) #end load_store_instr_stream_0
                  addi         a3, zero, 3 #init loop 1 counter
                  auipc        s2, 371572
                  slliw        s4, t3, 26
                  sraw         t5, s6, t5
                  c.sub        a2, s1
                  c.addw       a4, s0
                  fence.i
                  remuw        zero, t3, s11
                  xori         s9, a1, 1138
                  addi         t4, zero, 18 #init loop 1 limit
                  addiw        s4, s10, 422
                  csrrc        tp, 0x340, ra
                  addw         s8, zero, t0
sub_1_82_1_t:     mulh         a2, s0, ra
                  ori          s8, s10, 733
                  addi         a3, a3, 3 #update loop 1 counter
                  srl          s6, a2, s8
                  addi         s3, zero, 10 #init loop 0 counter
                  addi         sp, zero, 15 #init loop 0 limit
                  slti         zero, a6, -133
                  mul          s10, s2, s2
                  divu         ra, t3, t3
                  xor          gp, s11, s4
sub_1_82_0_t:     c.nop
                  srl          t1, a2, zero
                  addi         s3, s3, 5 #update loop 0 counter
                  c.add        t3, s9
                  beq          s3, sp, sub_1_82_0_t #branch for loop 0
                  csrrsi       a6, 0x340, 26
                  divu         tp, t3, a0
                  sra          s7, zero, ra
                  slt          s9, a1, t6
                  beq          a3, t4, sub_1_82_1_t #branch for loop 1
                  c.and        s0, a5
                  la           s9, region_0+1613 #start riscv_load_store_hazard_instr_stream_11
                  sb           t3, -62(s9)
                  lbu          t4, -62(s9)
                  fence.i
                  lbu          zero, -62(s9)
                  sb           t3, 58(s9)
                  lh           t2, 173(s9)
                  sh           s8, 173(s9)
                  sb           s1, 173(s9)
                  sb           t6, 173(s9)
                  lbu          s8, -16(s9)
                  lbu          t3, -16(s9)
                  lbu          s10, 110(s9)
                  c.mv         s4, a5
                  sub          t5, a2, a3
                  lb           s4, 110(s9)
                  sw           s0, -233(s9)
                  lb           s10, -233(s9)
                  lw           a1, -233(s9)
                  lw           a3, 127(s9)
                  lh           t4, 127(s9)
                  lhu          sp, -145(s9)
                  slti         s7, a2, 839
                  rem          a7, s7, a7
                  lb           tp, 256(s9)
                  lb           tp, 256(s9) #end riscv_load_store_hazard_instr_stream_11
                  la           sp, region_1+381 #start riscv_hazard_instr_stream_17
                  mulhu        t0, t2, t0
                  c.srai       a5, 26
                  nop
                  xori         zero, zero, 1779
                  addi         zero, t0, -471
                  lb           t1, 951(sp)
                  addw         zero, t2, zero
                  slli         zero, a5, 8
                  csrrwi       a5, 0x340, 15
                  auipc        t0, 675055
                  lhu          zero, 1565(sp)
                  sraiw        t1, ra, 10
                  c.xor        a5, a5
                  lbu          t2, 274(sp)
                  lwu          t0, 75(sp)
                  lhu          t1, 659(sp)
                  srlw         t2, ra, zero
                  lw           zero, 991(sp)
                  csrrs        ra, 0x340, t1
                  csrrsi       a5, 0x340, 0
                  andi         zero, ra, -639
                  slti         t2, t1, -677
                  lh           zero, 229(sp)
                  divw         t0, ra, ra
                  sh           ra, 933(sp)
                  sllw         a5, a5, ra
                  csrrsi       zero, 0x340, 15
                  lwu          t1, 931(sp)
                  .4byte 0x00100073 # ebreak
                  sb           ra, 556(sp)
                  lbu          a5, -310(sp)
                  divu         a5, t0, t0
                  lb           zero, -162(sp)
                  remu         t2, t0, zero
                  slli         a5, a5, 9
                  nop
                  csrrsi       ra, 0x340, 29
                  csrrsi       t1, 0x340, 10
                  sh           t0, 1401(sp)
                  sh           t0, 1507(sp)
                  divuw        a5, a5, t2
                  lhu          t2, 1461(sp)
                  lbu          a5, 562(sp) #end riscv_hazard_instr_stream_17
                  la           s5, region_0+792 #start load_store_instr_stream_2
                  la           s2, region_0+1960 #start load_store_instr_stream_0
                  la           ra, region_0+968 #start load_store_instr_stream_1
                  sb           s11, 1097(s5)
                  lb           s8, -197(s2)
                  lhu          s10, -78(s2)
                  lb           s3, -113(s2)
                  lhu          tp, -90(s2)
                  lbu          s8, 45(s5)
                  lbu          s8, -198(s2)
                  lh           a4, 0(s5)
                  sb           a2, 15(ra)
                  sb           s10, 239(s5)
                  lbu          a1, -12(ra)
                  lb           sp, -169(s2)
                  lwu          s0, -48(s2)
                  sb           s2, -603(s5)
                  lbu          t2, -11(ra)
                  lbu          a1, -9(ra)
                  lb           t0, 331(s5)
                  lhu          s3, -148(s2)
                  lb           s0, 195(s5) #end load_store_instr_stream_2
                  lb           t5, -121(s2)
                  sh           a2, -14(ra) #end load_store_instr_stream_1
                  lh           a5, -178(s2) #end load_store_instr_stream_0
                  la           s0, region_1+1613 #start load_store_instr_stream_4
                  la           sp, region_1+478 #start load_store_instr_stream_2
                  la           s5, region_1+728 #start load_store_instr_stream_1
                  lb           t0, -25(s5)
                  lbu          a6, 12(sp)
                  lhu          a0, 34(s5)
                  lw           a5, -6(sp)
                  la           s6, region_1+1604 #start load_store_instr_stream_0
                  lh           tp, -16(sp)
                  lbu          zero, 218(s0)
                  la           gp, region_1+1270 #start load_store_instr_stream_3
                  lh           s9, -10(s5)
                  sh           a4, -184(gp)
                  lw           a1, 392(s6)
                  lb           ra, -145(s0)
                  lb           a0, -242(s0)
                  sh           a7, -26(s5)
                  lh           a3, 196(gp)
                  lhu          s9, 8(sp)
                  sb           s10, 11(sp)
                  lw           a1, 256(s6)
                  lb           tp, -3(sp)
                  lb           s8, 59(gp)
                  lhu          s4, -1298(s6)
                  lbu          tp, 134(s0)
                  lhu          a2, 0(sp)
                  sh           a4, -121(s0)
                  sb           sp, -19(s5)
                  lh           a5, 4(s5)
                  lbu          s10, 227(gp)
                  sb           t3, 234(s0)
                  lb           t2, 1(s6)
                  lb           a4, -498(s6)
                  lh           a2, -47(s0)
                  lb           ra, -207(s0)
                  lhu          s4, -194(s6)
                  lw           a0, -28(s5)
                  sh           a5, -20(gp) #end load_store_instr_stream_3
                  lhu          ra, -854(s6)
                  lbu          t2, 144(s0) #end load_store_instr_stream_4
                  lb           s8, 15(s5)
                  lbu          a1, -13(sp) #end load_store_instr_stream_2
                  lbu          a5, -47(s5) #end load_store_instr_stream_1
                  lb           ra, -390(s6) #end load_store_instr_stream_0
                  la           sp, region_0+1884 #start riscv_hazard_instr_stream_8
                  c.nop
                  sb           s8, -253(sp)
                  add          t3, a0, a3
                  sb           t3, 25(sp)
                  sb           a4, 6(sp)
                  srl          t3, s8, a3
                  and          t3, a0, a0
                  remu         a4, a0, ra
                  divw         t3, t3, a3
                  sb           a0, -45(sp)
                  sd           a3, -68(sp)
                  sb           ra, -131(sp)
                  or           s8, t3, a4
                  c.nop
                  lb           t3, -199(sp)
                  sb           a0, -191(sp)
                  sraw         a4, a4, a0
                  lbu          ra, -155(sp)
                  lw           ra, -216(sp)
                  c.swsp       a0, 100(sp)
                  csrrs        a4, 0x340, a4
                  mulh         t3, ra, a3
                  sb           s8, -133(sp)
                  c.ebreak;c.nop;
                  addi         a3, a4, 2046
                  lhu          a4, -142(sp)
                  sb           t3, -209(sp)
                  or           s8, a3, s8
                  c.mv         a3, a0
                  xori         a0, a0, -2006
                  csrrc        a3, 0x340, a3
                  and          a3, a3, t3
                  lh           a4, 58(sp)
                  lbu          a0, -121(sp)
                  lhu          t3, 82(sp)
                  divw         a3, s8, a0
                  sraiw        a4, a0, 8
                  xor          a4, a0, a0
                  srl          s8, s8, a0
                  fence.i
                  divuw        t3, t3, s8
                  mulh         ra, a0, a0
                  sb           ra, 19(sp)
                  srai         a0, a3, 32
                  lwu          a4, 4(sp) #end riscv_hazard_instr_stream_8
                  la           a3, region_1+9 #start load_store_instr_stream_0
                  la           t0, region_1+1438 #start load_store_instr_stream_1
                  lbu          s4, 22(a3)
                  lbu          s0, 261(t0)
                  sb           a0, 12(a3)
                  sb           s7, 36(t0)
                  lb           s4, -1097(t0)
                  lbu          s10, 52(a3)
                  sb           a0, 505(t0)
                  lb           t4, -75(t0)
                  lw           s2, 7(a3)
                  lbu          s0, -65(t0)
                  lbu          sp, 50(a3)
                  sb           a6, -439(t0)
                  lhu          gp, -510(t0) #end load_store_instr_stream_1
                  sw           t6, 3(a3) #end load_store_instr_stream_0
                  la           a6, region_0+1014 #start riscv_load_store_rand_instr_stream_16
                  sh           t0, -14(a6)
                  lb           s5, 15(a6)
                  c.mv         a2, t5
                  addi         tp, a4, 1990
                  divw         a7, a1, s11
                  .4byte 0x00100073 # ebreak
                  slli         s6, a5, 18
                  slt          s2, s1, t2
                  lhu          a4, -2(a6)
                  c.lui        t4, 31
                  lbu          sp, -4(a6)
                  lbu          t4, -9(a6)
                  ori          a2, s6, -1545
                  lb           s7, 3(a6)
                  xor          a3, s7, s4
                  sb           s5, 13(a6)
                  rem          a7, s9, t3
                  sra          s6, a7, a0
                  addiw        sp, t4, -911
                  sll          gp, a6, s6
                  ori          s2, a5, -1000
                  remw         s9, a6, t0
                  rem          t5, s1, s8
                  sllw         a3, a2, t3
                  lbu          t3, -1(a6)
                  ld           sp, -14(a6)
                  mulw         tp, tp, tp
                  sb           a6, 14(a6)
                  c.li         s3, -1
                  lb           t5, 3(a6)
                  remuw        tp, t3, s9
                  mulhu        tp, s4, sp
                  sb           gp, 11(a6)
                  sb           s8, -7(a6)
                  lw           gp, -2(a6) #end riscv_load_store_rand_instr_stream_16
                  la           s4, region_1+794 #start load_store_instr_stream_1
                  lh           s8, -56(s4)
                  sh           a7, -38(s4)
                  la           s2, region_0+1098 #start load_store_instr_stream_0
                  lb           t0, 31(s2)
                  lbu          s9, -48(s2)
                  sh           t2, -10(s2)
                  lb           t0, 11(s4)
                  sb           t4, 50(s2)
                  lbu          s9, -43(s2)
                  sb           s3, 3(s4)
                  lb           a7, -14(s2)
                  lhu          t2, 64(s4) #end load_store_instr_stream_1
                  lb           a4, -7(s2) #end load_store_instr_stream_0
sub_1_24:         jal          a4, 4f
0:                jal          ra, 11f
1:                jal          ra, 24f
2:                jal          ra, 25f
3:                jal          t1, 10f
4:                c.j          7f
5:                jal          s8, 6f
6:                c.j          18f
7:                jal          t1, 1b
8:                jal          ra, 15f
9:                c.j          20f
10:               c.j          27f
11:               c.j          8b
12:               jal          ra, 3b
13:               jal          t1, 14f
14:               c.j          9b
15:               c.j          21f
16:               c.j          19f
17:               jal          t3, 13b
18:               jal          ra, 26f
19:               jal          t0, 5b
20:               c.j          23f
21:               c.j          12b
22:               jal          ra, 2b
23:               c.j          16b
24:               c.j          22b
25:               jal          ra, 17b
26:               jal          t5, 0b
27:               rem          s4, a0, t6
                  addi         s0, zero, -6 #init loop 0 counter
                  csrrs        t1, 0x340, zero
                  fence
                  fence.i
                  slliw        gp, s6, 26
                  addiw        s5, t3, 1188
                  mulhu        t1, sp, s11
                  c.andi       a1, -1
                  c.addw       a5, a3
                  mul          s10, a5, a7
                  slli         s8, sp, 34
                  mulw         t3, s9, a1
                  or           a6, s2, s10
                  addi         zero, zero, 0 #init loop 0 limit
sub_1_89_0_t:     c.add        s6, tp
                  csrrw        s8, 0x340, a1
                  addi         s0, s0, 6 #update loop 0 counter
                  andi         t5, a1, -167
                  sraiw        t1, t3, 30
                  subw         tp, t1, s11
                  c.bnez       s0, sub_1_89_0_t #branch for loop 0
                  c.xor        a1, a5
                  la           sp, region_1+481 #start riscv_load_store_rand_instr_stream_18
                  div          s10, t3, t2
                  srli         t2, s1, 31
                  mulw         s9, t0, s11
                  lb           s8, -158(sp)
                  sb           t5, 4(sp)
                  mulw         a7, s1, s3
                  lbu          ra, 73(sp)
                  lh           s2, 101(sp)
                  sb           zero, -112(sp)
                  c.ebreak;c.nop;
                  divu         t1, t5, s9
                  sh           s2, 85(sp)
                  lbu          a5, -18(sp)
                  sb           gp, 91(sp)
                  slt          s0, t2, a1
                  c.lui        s7, 28
                  lbu          a2, -149(sp)
                  sltiu        a1, s0, -1584
                  lb           s6, 100(sp)
                  lh           t2, 65(sp)
                  lbu          a5, 234(sp)
                  sb           sp, -154(sp)
                  or           s0, ra, s8
                  lh           a0, -219(sp)
                  sb           tp, -16(sp)
                  sh           a2, 237(sp)
                  lb           t2, 100(sp)
                  lhu          s8, -99(sp)
                  lb           zero, 18(sp)
                  lb           s4, 168(sp) #end riscv_load_store_rand_instr_stream_18
                  la           sp, region_1+942 #start riscv_load_store_hazard_instr_stream_7
                  lbu          a1, -45(sp)
                  lbu          s6, -45(sp)
                  subw         s4, t6, a3
                  lbu          s5, -45(sp)
                  lbu          gp, -45(sp)
                  lb           s2, -45(sp)
                  lb           a1, 38(sp)
                  sh           sp, -44(sp)
                  sb           s8, -15(sp)
                  lb           t3, -15(sp)
                  lbu          s9, -15(sp)
                  sb           a5, -15(sp)
                  lbu          a7, -15(sp)
                  lb           a3, -15(sp)
                  remuw        t3, tp, s0
                  srai         a7, s5, 25
                  lb           a3, -15(sp)
                  lhu          s2, -4(sp)
                  sb           a2, -4(sp)
                  c.add        t2, a4
                  lhu          a4, -4(sp) #end riscv_load_store_hazard_instr_stream_7
                  la           t5, region_0+1884 #start riscv_load_store_hazard_instr_stream_17
                  lb           sp, -9(t5)
                  remuw        tp, zero, s6
                  sb           t0, -9(t5)
                  lb           s9, -9(t5)
                  lb           t1, -9(t5)
                  lhu          a1, -2(t5)
                  lb           a4, -2(t5)
                  lhu          s10, -2(t5)
                  lb           t3, -2(t5)
                  lh           a2, -2(t5)
                  sb           s8, -2(t5) #end riscv_load_store_hazard_instr_stream_17
                  la           a7, region_1+879 #start load_store_instr_stream_1
                  la           s9, region_0+1729 #start load_store_instr_stream_0
                  lbu          s5, 218(a7)
                  sb           s2, -635(a7)
                  lhu          s6, -595(s9)
                  lhu          tp, -329(a7)
                  lb           a2, -586(s9)
                  lb           t2, 918(a7)
                  sb           a7, -1543(s9)
                  sb           a6, 1098(a7)
                  sb           s8, -474(s9)
                  sw           a4, -331(a7)
                  sw           s4, 127(s9)
                  lbu          t5, 200(a7)
                  sb           a2, -819(a7) #end load_store_instr_stream_1
                  sb           s8, -1210(s9)
                  sb           s10, -832(s9)
                  lbu          s2, -1463(s9)
                  lb           a6, -396(s9)
                  lbu          gp, -440(s9) #end load_store_instr_stream_0
                  la           a6, region_0+1187 #start riscv_hazard_instr_stream_3
                  lhu          s0, 207(a6)
                  lbu          s2, 210(a6)
                  rem          s2, s6, s2
                  srliw        a1, a1, 1
                  sh           t3, 51(a6)
                  c.sub        a1, a1
                  c.lui        s9, 18
                  sb           a1, 105(a6)
                  sw           s0, 161(a6)
                  lb           s0, 170(a6)
                  lh           s0, -9(a6)
                  lb           s6, 70(a6)
                  lb           s6, 66(a6)
                  lb           s2, 216(a6)
                  lbu          a1, 218(a6)
                  lh           s6, 207(a6)
                  lb           s6, 160(a6)
                  sb           s2, 114(a6)
                  csrrw        s9, 0x340, s9
                  lbu          a1, 18(a6)
                  lh           t3, -85(a6)
                  lb           s0, 116(a6)
                  sb           s0, -148(a6)
                  sllw         s9, t3, a1
                  remuw        a1, s0, t3
                  sb           t3, -202(a6)
                  csrrsi       t3, 0x340, 0
                  sb           t3, -192(a6)
                  c.slli       s0, 29
                  c.lui        a1, 27
                  c.andi       s0, -1
                  fence
                  lb           a1, -214(a6) #end riscv_hazard_instr_stream_3
                  la           s0, region_1+1198 #start riscv_load_store_hazard_instr_stream_10
                  lb           t5, -25(s0)
                  lb           s8, -25(s0)
                  mulh         s5, s3, t2
                  sll          a7, a5, s0
                  lb           t1, 45(s0)
                  lbu          a2, 45(s0)
                  lbu          t3, 57(s0)
                  nop
                  lb           s10, 57(s0)
                  sb           s2, 57(s0)
                  sb           s11, 57(s0)
                  lb           s5, 57(s0)
                  lhu          s6, 60(s0)
                  sraw         s6, t1, sp
                  sh           s9, 60(s0) #end riscv_load_store_hazard_instr_stream_10
                  la           t1, region_1+1296 #start load_store_instr_stream_1
                  la           s2, region_0+1707 #start load_store_instr_stream_0
                  lb           s8, -1450(s2)
                  lh           a4, -1065(s2)
                  sb           t3, -316(s2)
                  sb           a6, 167(t1)
                  lbu          s0, -1382(s2)
                  lh           t2, 172(t1)
                  lhu          t3, -28(t1)
                  lbu          s4, 41(t1)
                  sb           a7, -244(t1)
                  lbu          a3, -28(s2)
                  sd           t5, 152(t1)
                  sb           a4, 253(t1)
                  lbu          s8, -1116(s2)
                  lb           s8, -45(t1)
                  lh           a3, -345(s2)
                  lbu          s7, -50(s2)
                  lbu          s8, 69(t1) #end load_store_instr_stream_1
                  lb           s3, 44(s2)
                  lbu          s5, -1472(s2) #end load_store_instr_stream_0
                  la           s8, region_0+1433 #start load_store_instr_stream_0
                  sb           gp, -13(s8)
                  la           t3, region_1+257 #start load_store_instr_stream_1
                  lbu          a7, -8(s8)
                  lb           t4, 960(t3)
                  sh           s8, -147(t3)
                  sb           zero, 12(s8)
                  lhu          t5, 1(s8)
                  sb           a1, -2(s8)
                  lh           t5, 895(t3)
                  ld           s10, 15(s8)
                  lhu          s9, 451(t3)
                  sb           s2, 126(t3)
                  sb           a5, 53(t3)
                  sb           s5, 0(s8)
                  lb           s10, -11(s8)
                  sb           a1, -38(t3)
                  lbu          ra, -16(s8)
                  sh           ra, 445(t3) #end load_store_instr_stream_1
                  lb           s2, 1(s8) #end load_store_instr_stream_0
                  la           s8, region_1+475 #start riscv_load_store_rand_instr_stream_2
                  rem          gp, ra, a7
                  lw           s7, 317(s8)
                  sb           s2, 517(s8)
                  nop
                  lb           s0, -412(s8)
                  csrrwi       a3, 0x340, 31
                  sb           t6, 1268(s8)
                  lb           a4, -118(s8)
                  lbu          s2, 1364(s8)
                  sh           s4, 777(s8)
                  sll          t2, s1, a3
                  sb           s9, 1452(s8)
                  lh           t1, 1425(s8)
                  csrrsi       tp, 0x340, 0
                  lbu          a2, 934(s8)
                  lbu          sp, 904(s8)
                  lbu          s7, 1238(s8)
                  lb           s3, 1396(s8)
                  remu         t1, s7, s1
                  sb           s11, 658(s8)
                  lbu          zero, -382(s8)
                  mul          t1, s8, s11
                  lbu          s10, 1380(s8)
                  sb           s2, 125(s8)
                  c.srli       a4, 31
                  or           ra, s4, s7
                  lbu          s7, 106(s8)
                  lb           t1, 287(s8)
                  sb           sp, 525(s8)
                  lbu          t0, 1218(s8)
                  addiw        a3, s4, 617
                  div          sp, sp, t2
                  mul          t0, gp, s8
                  ori          a7, a3, -1900
                  lhu          t2, 269(s8)
                  or           a5, tp, s7
                  sh           s7, 1187(s8)
                  sw           gp, 393(s8)
                  mulhu        t4, t4, a6
                  sb           a5, 1492(s8)
                  srliw        s6, s10, 13
                  c.ebreak;c.nop;
                  sraiw        s4, a4, 29
                  lh           s4, 1451(s8)
                  sltu         a1, gp, t0
                  mulhsu       a4, a0, t3
                  csrrs        t1, 0x340, a4
                  c.srli       a1, 27
                  lhu          gp, 1117(s8)
                  c.andi       a1, -1
                  sra          ra, s11, sp
                  c.ebreak;c.nop;
                  fence.i
                  lbu          s4, 904(s8) #end riscv_load_store_rand_instr_stream_2
                  la           s4, region_0+1032 #start load_store_instr_stream_1
                  la           a6, region_0+625 #start load_store_instr_stream_2
                  lbu          s2, -177(s4)
                  lbu          a5, -106(s4)
                  sh           s8, 255(a6)
                  sb           s8, 249(a6)
                  lhu          s8, 234(s4)
                  la           t3, region_0+442 #start load_store_instr_stream_0
                  lbu          gp, -71(s4)
                  lbu          a0, -4(t3)
                  lbu          gp, 1(a6)
                  lb           s9, -79(s4)
                  lh           s7, 2(t3)
                  lhu          tp, -71(a6)
                  lw           s0, -253(a6)
                  lb           s2, -29(s4)
                  lbu          s7, -8(t3)
                  lb           s5, 3(t3)
                  lb           a3, 29(s4)
                  lb           a2, 158(s4)
                  lb           s8, -3(t3)
                  lbu          a1, 29(s4)
                  sb           t1, -198(a6)
                  lbu          zero, -162(a6) #end load_store_instr_stream_2
                  sw           t6, -14(t3)
                  sb           zero, -134(s4) #end load_store_instr_stream_1
                  lbu          s2, 13(t3) #end load_store_instr_stream_0
                  la           s2, region_0+467 #start riscv_load_store_rand_instr_stream_6
                  lb           t1, 6(s2)
                  div          s6, zero, s3
                  c.xor        a2, s1
                  sb           a4, -61(s2)
                  lbu          s8, 8(s2)
                  addiw        a7, s0, 247
                  remuw        t0, zero, gp
                  lbu          s9, -24(s2)
                  c.ebreak;c.nop;
                  srlw         s0, s1, a7
                  srliw        t2, ra, 9
                  sra          t0, a4, s6
                  mul          s8, s7, a6
                  lh           t2, 23(s2)
                  sb           s0, 18(s2)
                  slt          t1, s0, a0
                  lbu          a5, -34(s2)
                  lb           s8, 26(s2)
                  addw         a2, s0, t6
                  slliw        s4, a0, 18
                  csrrwi       s9, 0x340, 18
                  nop
                  div          t4, s3, a7
                  c.li         t4, 23
                  sh           s1, -61(s2)
                  c.add        a1, s8
                  lb           t2, -64(s2)
                  divu         t4, t1, s11
                  lbu          a2, 61(s2)
                  sw           s10, -63(s2)
                  lbu          a5, -27(s2)
                  lb           s7, -38(s2)
                  lhu          ra, 11(s2)
                  mulhsu       s10, t5, t0
                  remu         a6, t1, t6
                  c.lui        s5, 23
                  lhu          gp, -13(s2)
                  mulhu        a4, t6, s9
                  sh           t1, -13(s2)
                  csrrsi       t5, 0x340, 16
                  lb           a2, -62(s2)
                  c.nop
                  lb           a5, 43(s2)
                  lb           s7, 48(s2)
                  remw         s4, a1, zero
                  csrrw        t4, 0x340, a3
                  c.lui        tp, 8
                  c.slli       t0, 10
                  sh           s2, 59(s2) #end riscv_load_store_rand_instr_stream_6
sub_1_30:         jal          a4, 5f
0:                c.j          3f
1:                jal          ra, 12f
2:                jal          ra, 23f
3:                jal          ra, 15f
4:                c.j          0b
5:                c.j          9f
6:                jal          t1, 22f
7:                jal          ra, 17f
8:                jal          a4, 4b
9:                c.j          18f
10:               jal          ra, 7b
11:               c.j          19f
12:               jal          s0, 21f
13:               c.j          16f
14:               c.j          10b
15:               jal          a5, 13b
16:               c.j          20f
17:               c.j          11b
18:               c.j          14b
19:               c.j          8b
20:               c.j          1b
21:               jal          ra, 6b
22:               jal          t1, 2b
23:               .4byte 0x00100073 # ebreak
sub_1_36:         jal          a4, 26f
0:                jal          ra, 28f
1:                jal          ra, 22f
2:                jal          s2, 8f
3:                c.j          24f
4:                c.j          21f
5:                jal          a6, 11f
6:                jal          ra, 17f
7:                c.j          14f
8:                c.j          1b
9:                jal          sp, 29f
10:               jal          ra, 0b
11:               c.j          13f
12:               jal          s2, 3b
13:               jal          a5, 2b
14:               jal          ra, 9b
15:               c.j          12b
16:               jal          s6, 30f
17:               c.j          5b
18:               jal          ra, 23f
19:               jal          t3, 27f
20:               jal          sp, 18b
21:               jal          ra, 6b
22:               c.j          15b
23:               jal          a1, 16b
24:               jal          a2, 10b
25:               jal          ra, 7b
26:               c.j          4b
27:               jal          a4, 25b
28:               c.j          19b
29:               jal          ra, 20b
30:               slt          gp, s8, s3
                  sll          s3, zero, s9
                  subw         s2, s2, s4
                  c.andi       a2, -1
                  csrrw        s8, 0x340, a1
                  sltu         a5, s9, a2
                  csrrw        s2, 0x340, t0
                  addi         s2, t1, -1572
                  div          a6, s7, gp
                  bge          gp, a6, 17f
                  c.addw       a5, a5
                  addw         s3, tp, a4
                  srli         zero, a4, 4
                  c.addiw      s6, -1
                  c.slli       s3, 23
                  sraiw        t4, a0, 29
                  srl          a1, a4, a5
                  beq          a1, s5, 18f
17:               mulw         s7, t6, s5
18:               addiw        a6, s2, 1790
                  and          a6, t3, t6
                  sra          s8, t5, s4
                  divu         a0, s10, s6
                  blt          s9, s11, 27f
                  bltu         a1, gp, 33f
                  mulhsu       a4, t4, tp
                  srliw        t1, a1, 25
                  bltu         zero, s2, 41f
27:               mulh         s7, s9, sp
                  sltu         s0, tp, a2
                  addw         s6, t6, t2
                  mulh         s3, zero, t5
                  bge          s10, t3, 43f
                  bgeu         a5, s10, 40f
33:               c.beqz       a4, 47f
                  fence
                  addw         s4, s9, a0
                  sltu         t5, s3, gp
                  divw         tp, s11, sp
                  csrrci       a4, 0x340, 13
                  sll          s9, a0, a5
40:               slt          tp, a6, t4
41:               sltiu        t0, a6, -1259
                  c.beqz       s0, 49f
43:               bgeu         t0, t5, 58f
                  beq          a4, s5, 64f
                  slti         a1, s6, 654
                  sra          s5, a7, zero
47:               c.addi16sp   sp, 416
                  c.add        s8, s8
49:               c.andi       a0, 12
                  csrrw        ra, 0x340, a5
                  nop
                  slli         ra, sp, 21
                  c.li         a6, 15
                  sub          a4, s9, s1
                  subw         s4, s6, a4
                  c.xor        a3, a4
                  srliw        s4, a2, 23
58:               csrrw        s4, 0x340, sp
                  c.srli       a5, 2
                  csrrc        a0, 0x340, t0
                  remw         s2, a3, gp
                  c.and        a4, a1
                  ori          s6, a1, -781
64:               ori          s7, a7, -295
                  sllw         a1, s5, s11
                  c.addi4spn   a5, sp, 896
                  c.or         a2, a1
                  nop
                  c.bnez       a2, 74f
                  bgeu         a0, s2, 77f
                  c.li         t4, 25
                  csrrc        ra, 0x340, s1
                  and          a3, s9, ra
74:               c.bnez       a4, 85f
                  bltu         zero, gp, 83f
                  csrrc        t4, 0x340, s3
77:               slti         a0, a2, -1665
                  mulhsu       s3, s10, s3
                  c.lui        s4, 20
                  c.mv         a6, gp
                  srli         a1, a6, 37
                  c.ebreak;c.nop;
83:               subw         s9, a5, zero
                  fence.i
85:               bne          t0, s3, 105f
                  csrrw        s3, 0x340, tp
                  srliw        s7, ra, 18
                  c.nop
                  auipc        a6, 1013638
                  remuw        s5, t3, gp
                  ori          s5, s4, 1704
                  c.srli       a0, 30
                  c.addi16sp   sp, -16
                  divw         s8, t0, a4
                  .4byte 0x00100073 # ebreak
                  srliw        a3, s5, 29
                  divuw        a0, a6, gp
                  sllw         tp, s10, a2
                  nop
                  mulhu        a7, ra, a6
                  c.ebreak;c.nop;
                  div          s8, t6, s1
                  mulhsu       s9, s0, a2
                  mulh         a7, s0, t2
105:              c.srai       a4, 9
                  lui          t1, 616793
                  c.mv         a2, t1
                  bgeu         s6, t2, 109f
109:              c.ebreak;c.nop;
                  bgeu         ra, t0, 125f
                  slliw        t0, t2, 8
                  xor          s0, s3, t5
                  sllw         s10, s8, tp
                  srl          ra, a7, a6
                  bne          s4, t5, 117f
                  srl          s9, s7, s0
117:              c.beqz       a0, 136f
                  c.srli       a5, 14
                  divuw        sp, s5, t2
                  addiw        a7, t1, -1795
                  c.srli       a5, 5
                  remw         t2, s2, s4
                  and          a4, a1, t1
                  addw         a4, tp, ra
125:              blt          t0, s4, 138f
                  mulhsu       a1, t4, gp
                  sub          s9, a5, a1
                  sltu         a2, s11, s3
                  sllw         s0, t0, t4
                  c.ebreak;c.nop;
                  c.sub        a2, s0
                  mul          a1, s1, s7
                  xor          t4, s9, t1
                  c.addiw      a0, 1
                  .4byte 0x00100073 # ebreak
136:              nop
                  remuw        t1, s7, a6
138:              c.addi4spn   a2, sp, 576
                  fence.i
                  addiw        s10, tp, -516
                  c.srli       s0, 29
                  nop
                  sraiw        s5, ra, 19
                  c.mv         s3, s6
                  c.beqz       a1, 157f
                  ori          s0, s3, 623
                  mulhu        a2, a0, a5
                  c.nop
                  csrrci       s3, 0x340, 27
                  mulhu        zero, s5, t2
                  c.sub        a4, a0
                  addw         s6, a2, a5
                  c.srai       a5, 12
                  lui          s2, 250621
                  csrrci       ra, 0x340, 0
                  remu         s7, t0, t2
157:              c.add        t3, s10
                  bgeu         s3, s10, 159f
159:              addi         a1, a5, -831
                  xor          t0, sp, s2
                  divuw        s5, t6, a6
                  csrrsi       s2, 0x340, 31
                  addw         ra, tp, a0
                  slliw        a4, s6, 15
                  andi         s9, a2, 1820
                  csrrs        t4, 0x340, t1
                  csrrw        sp, 0x340, s1
                  c.srai       a4, 2
                  csrrs        a0, 0x340, a4
                  remw         tp, sp, s8
                  csrrwi       s7, 0x340, 18
                  divuw        t2, s9, s3
                  csrrs        s0, 0x340, zero
                  mulw         a3, s1, t2
                  fence
                  c.beqz       a4, 196f
                  srliw        a3, t1, 12
                  slliw        s4, a3, 25
                  srai         s0, t3, 43
                  c.li         a3, -1
                  bltu         t3, s8, 191f
                  bltu         gp, s7, 183f
183:              csrrci       a2, 0x340, 9
                  addw         a3, t5, t3
                  c.addi4spn   a3, sp, 976
                  c.lui        s2, 30
                  c.addi4spn   s0, sp, 992
                  sltiu        a3, a3, -1397
sub_1_32:         jal          a4, 10f
0:                c.j          4f
1:                jal          s3, 11f
2:                c.j          12f
3:                jal          ra, 19f
4:                c.j          15f
5:                c.j          6f
6:                c.j          9f
7:                jal          t1, 3b
8:                c.j          2b
9:                c.j          20f
10:               c.j          14f
11:               jal          tp, 18f
12:               jal          t1, 7b
13:               c.j          5b
14:               jal          a1, 8b
15:               c.j          13b
16:               jal          a6, 0b
17:               jal          t1, 1b
18:               c.j          16b
19:               c.j          17b
20:               csrrw        a3, 0x340, zero
                  remw         zero, s9, a7
                  addi         a4, t0, -520
191:              divu         a3, t4, t4
                  sraiw        t5, a5, 31
                  c.xor        s0, a4
                  bgeu         s5, s2, 205f
                  srlw         s6, s11, t0
196:              slti         ra, a7, 2
                  or           a7, tp, s4
                  c.and        s0, s0
                  addw         t3, t6, s6
                  blt          s1, s5, 220f
                  csrrwi       s2, 0x340, 12
                  addi         s6, a5, 1957
                  srliw        s8, s5, 22
                  csrrsi       sp, 0x340, 18
205:              divuw        tp, t6, t4
                  remuw        a7, t4, t5
                  sraiw        a6, s9, 7
                  mul          a5, a5, s11
                  csrrw        s10, 0x340, s11
                  slt          a0, a5, a5
                  sraw         s10, a7, s8
                  c.slli       gp, 27
                  c.bnez       s0, 224f
                  c.addi4spn   s0, sp, 992
                  csrrci       s3, 0x340, 0
                  .4byte 0x00100073 # ebreak
                  c.addi16sp   sp, -16
                  c.srai       a5, 4
                  csrrc        s9, 0x340, s9
220:              srai         s5, s1, 19
                  mulhsu       t2, a0, s0
                  auipc        s3, 417550
                  addiw        t1, a7, 1464
224:              auipc        a6, 493435
                  c.li         gp, -1
                  c.xor        a4, s1
                  beq          s0, s0, 228f
228:              addw         s0, a0, a0
                  c.srai       a5, 17
                  slt          s8, ra, t4
                  mulw         t0, s4, s9
                  c.sub        a1, a0
                  bge          tp, ra, 234f
234:              ori          a1, a3, -144
                  c.subw       a3, a1
                  nop
                  xori         s5, t5, -1917
                  bgeu         s6, a0, 251f
                  c.srli       a2, 17
                  srl          s2, s9, s8
                  mulh         gp, t1, t6
                  srl          a2, zero, a7
                  sll          t0, s11, s1
                  c.srai       a0, 16
                  bgeu         s1, s10, 260f
                  and          s0, a3, zero
                  lui          t3, 1034900
                  c.srli       a2, 16
                  fence.i
                  andi         t4, a7, 398
251:              csrrw        t4, 0x340, s5
                  remw         t1, tp, s0
                  c.addw       s0, a4
                  lui          t2, 82508
                  srli         t2, a7, 42
                  csrrwi       ra, 0x340, 14
                  srli         s0, zero, 35
                  csrrsi       gp, 0x340, 0
                  c.mv         t0, t5
260:              sll          s2, t1, a2
                  c.addi4spn   a3, sp, 400
                  c.andi       a2, 7
                  mulhsu       a1, t1, t0
                  fence
                  sltu         sp, a4, s3
                  c.addi4spn   a4, sp, 608
                  c.subw       a3, a5
                  addiw        a6, a5, -67
                  sub          s5, t3, s1
                  c.subw       a0, a0
                  add          t4, s11, t4
                  slli         t2, t4, 53
                  c.li         a6, 6
                  mulhu        s10, t2, s10
                  divw         s7, s2, t2
                  c.and        a3, a2
                  mul          t3, s7, gp
                  c.beqz       a0, 298f
                  and          s6, s2, s5
                  sllw         a5, a5, s6
                  srl          a1, a0, a5
                  la           t5, region_0+1907 #start riscv_load_store_rand_instr_stream_12
                  c.sub        a4, s1
                  lh           a7, 1(t5)
                  div          s8, s3, s11
                  lw           s2, 13(t5)
                  lbu          gp, -43(t5)
                  lhu          s6, 63(t5)
                  remuw        s8, s11, gp
                  lbu          s10, 34(t5)
                  sh           a4, -49(t5)
                  lb           s2, -27(t5)
                  sub          gp, s11, a6
                  sb           t5, -22(t5)
                  mulw         s4, a2, s9
                  c.srli       a0, 1
                  lw           gp, 5(t5)
                  lb           a3, -42(t5)
                  sraiw        a1, t0, 25
                  c.srli       a2, 31
                  slli         s10, s7, 42
                  andi         a4, tp, -836
                  mulh         a1, ra, s3
                  rem          t4, a5, s7
                  lbu          s9, -36(t5)
                  lb           t3, -24(t5)
                  c.addw       a2, a3
                  lb           a7, 0(t5)
                  sw           s8, -19(t5)
                  lh           t1, -1(t5)
                  mulw         a0, ra, s0
                  addi         s0, t1, -1136
                  fence.i
                  sllw         s3, t4, a5
                  sb           t6, -46(t5)
                  c.xor        a0, a2
                  auipc        s5, 737367
                  lbu          a4, 37(t5)
                  sltu         s2, a4, t0
                  mulhu        s9, a0, t1
                  sb           a5, -22(t5)
                  sraiw        s10, a2, 2
                  c.andi       a3, -1
                  lb           t2, -49(t5)
                  sub          a7, s2, a5
                  nop
                  lw           t3, -35(t5)
                  lw           tp, 21(t5)
                  lbu          zero, 26(t5)
                  lh           s5, -17(t5)
                  c.sub        a2, s0
                  lw           a7, 13(t5)
                  sh           s5, -43(t5) #end riscv_load_store_rand_instr_stream_12
                  sll          s8, s2, gp
                  fence.i
                  c.subw       a2, a5
                  csrrc        ra, 0x340, s10
                  divuw        s6, t1, t6
                  sub          s9, s11, ra
                  remw         a0, t3, t6
                  blt          t6, gp, 300f
                  blt          a2, zero, 291f
291:              div          t2, s3, t3
                  sltu         zero, a7, s3
                  csrrc        s8, 0x340, a6
                  mulh         t1, s7, a7
                  c.ebreak;c.nop;
                  sltu         a2, ra, s1
                  sll          a2, s10, s9
298:              sltiu        t3, a4, -1289
                  c.li         s2, -1
300:              xori         a7, s8, -323
                  c.or         a4, a3
                  c.nop
                  fence
                  sllw         a1, ra, t5
                  fence
                  remw         s8, s1, t4
                  sll          sp, s1, a2
                  rem          zero, s9, s10
                  c.srai       a4, 22
                  div          sp, s5, sp
                  xor          s2, s7, s5
                  csrrw        sp, 0x340, s9
                  csrrc        s0, 0x340, t4
                  slti         s2, tp, 1594
                  bne          s6, s5, 320f
                  c.ebreak;c.nop;
                  srliw        s7, s8, 13
                  c.srai       a1, 1
                  remuw        s7, gp, a2
320:              addw         a3, t5, a0
                  c.add        tp, t0
                  c.srai       a4, 23
                  sltu         t2, t5, s5
                  csrrwi       a4, 0x340, 16
                  c.bnez       a0, 326f
326:              c.add        s3, s6
                  srai         a0, s11, 22
                  bne          a4, tp, 330f
                  mulh         a2, tp, t6
330:              mulh         s6, s2, t6
                  c.slli       t2, 24
                  c.nop
                  bge          a1, s8, 340f
                  c.mv         s6, tp
                  c.or         a4, s0
                  csrrsi       a5, 0x340, 0
                  bne          t3, a0, 352f
                  c.mv         sp, t5
                  slt          t4, s6, s2
340:              mulhu        tp, s0, gp
                  slti         a6, a2, 1417
                  slliw        s2, a4, 10
                  sltu         tp, t2, t3
                  and          ra, a2, t5
                  srliw        t2, t0, 9
                  c.beqz       a3, 357f
                  nop
                  c.mv         a5, t3
                  c.mv         t0, ra
                  slti         s10, s7, -1746
                  c.addw       a0, a0
352:              csrrsi       a2, 0x340, 0
                  sltiu        gp, s9, 1222
                  csrrci       ra, 0x340, 31
                  c.addiw      s2, -1
                  mulhsu       t5, a6, a3
357:              addiw        a2, s11, -548
                  blt          s10, s7, 370f
                  divw         t4, s6, a4
                  slt          s5, t5, s1
                  addw         zero, t0, t2
                  auipc        s7, 427728
                  csrrci       tp, 0x340, 0
                  mulhsu       gp, ra, a5
                  srl          a3, s1, a0
                  bgeu         tp, s9, 386f
                  slli         s6, s0, 19
                  c.mv         a6, t3
                  slli         t4, t4, 26
370:              c.srai       a3, 2
                  c.sub        a0, s1
                  c.and        a3, s0
                  remw         sp, a2, s7
                  csrrs        a7, 0x340, s0
                  csrrsi       a3, 0x340, 0
                  remw         a1, t5, a5
                  c.addi4spn   a5, sp, 800
                  fence
                  or           tp, sp, t6
                  fence.i
                  c.li         s3, -1
                  subw         s2, s10, a5
                  slliw        s5, s10, 14
                  srli         t4, t1, 56
                  csrrw        s10, 0x340, a1
386:              sltu         a2, s7, s9
                  sraiw        a0, s5, 29
                  c.beqz       a4, 398f
                  srli         ra, tp, 36
                  c.addw       s0, a5
                  mulhsu       t4, s10, tp
                  c.ebreak;c.nop;
                  csrrw        tp, 0x340, tp
                  csrrc        s4, 0x340, t0
                  div          s2, s11, ra
                  csrrw        t3, 0x340, a1
                  c.li         s8, -1
398:              srl          a2, s4, t0
                  c.beqz       a3, 413f
                  blt          gp, a1, 407f
                  csrrw        a6, 0x340, s10
                  divw         gp, zero, a1
                  sltiu        a4, s11, 1393
                  addiw        s6, zero, -586
                  slliw        s4, t0, 12
                  divuw        s10, t1, t4
407:              mulhu        s7, a0, s8
                  c.nop
                  c.bnez       s0, 419f
                  fence
                  bge          t1, s6, 430f
                  sltu         tp, a0, s7
413:              fence
                  remu         s4, s10, a4
                  sraw         a1, t0, sp
                  c.nop
                  srl          s2, s6, zero
                  c.or         a0, a5
                  csrrwi       a1, 0x340, 8
                  andi         s8, s0, 1962
                  bne          t3, a6, sub_1_j5 #branch to jump instr
                  c.add        s3, t5
                  c.or         s0, a0
                  c.slli       a5, 31
                  xor          sp, s5, s1
                  .4byte 0x00100073 # ebreak
sub_1_j5:         jal          a4, sub_4 #jump sub_1 -> sub_4
                  csrrs        t0, 0x340, s0
                  divu         t2, t4, t5
                  csrrsi       zero, 0x340, 0
419:              c.addw       a3, a4
                  blt          s2, a7, 422f
                  csrrs        s2, 0x340, s11
422:              c.add        t5, a1
                  c.sub        a0, a2
                  sra          a1, s6, a1
                  c.and        s0, a1
                  xori         a4, s7, -1565
                  sraiw        a7, ra, 15
                  andi         t1, s1, -1940
                  addw         a2, tp, a2
430:              c.li         a3, 0
                  c.mv         s7, ra
                  c.mv         t4, s0
                  divu         t5, s11, a0
                  xor          a5, a5, ra
                  divu         s3, s10, s6
                  divuw        sp, s6, s10
                  c.and        s0, a5
                  add          s9, a5, s11
                  sllw         t0, ra, s5
                  c.ebreak;c.nop;
                  or           s10, tp, t4
                  bgeu         s7, t3, 450f
                  csrrs        t1, 0x340, s6
                  mulh         a3, s5, a7
                  fence.i
                  slt          t2, s4, a0
                  beq          a6, a5, 459f
                  subw         zero, s2, a3
                  c.addi16sp   sp, -16
450:              div          sp, s10, s7
                  and          gp, t6, s11
                  bgeu         gp, a6, 453f
453:              bge          s10, zero, 473f
                  c.addi16sp   sp, 480
                  mulhu        s4, t1, s10
                  addiw        a2, t4, 636
                  addw         s9, t5, t4
                  c.addi16sp   sp, -16
459:              bgeu         s1, s6, 470f
                  addiw        s3, zero, 74
                  mul          t2, a7, tp
                  c.beqz       a4, 477f
                  c.srai       a1, 3
                  bltu         s5, a0, 472f
                  c.mv         s6, gp
                  c.bnez       a0, 475f
                  csrrci       a4, 0x340, 0
                  .4byte 0x00100073 # ebreak
                  csrrwi       ra, 0x340, 31
470:              divuw        a2, s9, ra
                  c.mv         s7, s4
472:              c.srai       a0, 24
473:              csrrci       s0, 0x340, 0
                  c.subw       a3, a4
475:              slliw        s0, a7, 2
                  srl          s7, s3, s7
477:              srai         s5, t5, 63
                  c.xor        a3, a2
                  bltu         sp, sp, 484f
                  divuw        s5, s7, s5
                  divu         a0, a5, s1
                  beq          s2, gp, 502f
                  or           s8, t6, t3
484:              sra          s6, t6, zero
                  c.mv         a2, a3
                  csrrci       t0, 0x340, 20
                  and          t1, t1, s3
                  remw         a6, a7, gp
                  remu         a2, s3, ra
                  csrrc        ra, 0x340, ra
                  div          ra, tp, s3
                  c.li         a7, -1
                  c.andi       a1, -1
                  bgeu         t6, gp, 509f
                  bgeu         t3, s0, 509f
                  rem          a0, s2, a2
                  sllw         a3, a5, a7
                  xor          s8, zero, s5
                  c.lui        s8, 8
                  sltiu        a2, t0, -1302
                  addi         t5, s8, -1303
502:              srli         ra, t3, 22
                  c.sub        a5, a0
                  sraiw        a5, a6, 20
                  beq          s5, t1, 525f
                  remw         a4, gp, a4
                  ori          a7, t0, 1900
                  c.add        s6, gp
509:              c.addiw      a4, -1
                  fence
                  blt          a5, a7, 523f
                  csrrs        t4, 0x340, t0
                  slliw        s6, s3, 15
                  addi         s10, s6, -874
                  c.addi4spn   a1, sp, 672
                  c.andi       a0, -1
                  srliw        a3, s4, 30
                  remw         t0, s1, s4
                  bgeu         zero, a4, 520f
520:              csrrc        s9, 0x340, s5
                  slli         t3, a7, 41
                  c.addi4spn   a1, sp, 432
523:              srlw         s9, s5, s4
                  remu         s3, s7, t5
525:              csrrw        a5, 0x340, s7
                  xor          t4, t2, a6
                  c.li         t2, -1
                  bgeu         tp, zero, 538f
                  remu         a7, sp, a1
                  srliw        t4, s5, 18
                  addiw        s9, a4, -869
                  mulhu        s2, s5, a4
                  c.slli       s5, 31
                  c.andi       a2, 22
                  divu         s10, t3, s9
                  c.addiw      s3, -1
                  slt          s6, tp, s5
538:              mulh         a1, t3, t1
                  beq          a6, t4, 544f
                  c.nop
                  fence.i
                  c.addw       a3, a3
                  remu         s0, a1, a4
544:              c.addiw      s8, 2
                  fence
                  add          s2, a3, t3
                  nop
                  mulhu        t4, s7, s6
                  srl          a6, a2, t3
                  srli         t2, a5, 48
                  sltu         s7, t2, sp
                  srliw        s3, t3, 12
                  c.bnez       s0, 568f
                  c.addi4spn   a2, sp, 848
                  rem          a0, a7, s1
                  divw         s0, a5, a5
                  csrrwi       t0, 0x340, 24
                  remw         s10, s7, s0
                  c.srli       a0, 29
                  c.nop
                  fence.i
                  addiw        t4, s0, 1328
                  .4byte 0x00100073 # ebreak
                  c.or         a4, a4
                  bge          a1, t1, 574f
                  sll          ra, t0, s7
                  csrrs        s8, 0x340, ra
568:              srli         t1, zero, 48
                  sltu         gp, a0, s3
                  c.addw       a4, a3
                  xori         t5, s2, -803
                  bge          a1, s6, 592f
                  .4byte 0x00100073 # ebreak
574:              srl          a7, a7, a5
                  bltu         a0, a4, 576f
576:              csrrci       t2, 0x340, 0
                  or           s0, a2, a4
                  csrrwi       sp, 0x340, 14
                  slliw        s3, s7, 22
                  sub          tp, a5, s6
                  c.addi       t3, -1
                  sra          s7, ra, tp
                  fence.i
                  nop
                  mul          s2, s1, a3
                  addiw        t1, a4, 1187
                  srli         t0, a5, 9
                  mulhsu       sp, zero, t5
                  c.lui        gp, 3
                  auipc        s3, 1024763
                  csrrs        sp, 0x340, s5
592:              remu         t2, s5, a6
                  c.or         a3, a1
                  c.srai       a2, 29
                  rem          s2, gp, s5
                  lui          a4, 776906
                  c.addi4spn   a4, sp, 48
                  subw         a3, a2, s11
                  addiw        s0, s2, -61
                  bne          t0, s11, 608f
                  addw         s2, a6, a6
                  mulh         t4, a1, t0
                  srli         tp, ra, 24
                  beq          t5, s5, 624f
                  blt          s10, s1, 612f
                  c.addiw      a7, 21
                  add          t4, tp, s9
608:              add          s6, t5, s7
                  srli         t4, zero, 54
                  and          s10, s11, a1
                  divw         a2, s0, t1
612:              c.addi       t3, -1
                  and          a4, t1, s4
                  subw         s4, ra, a1
                  slliw        a6, sp, 13
                  xor          a2, s10, zero
                  c.xor        s0, s0
                  csrrsi       tp, 0x340, 0
                  sll          s5, s4, a3
                  sra          a1, s5, s11
                  sltu         t4, a6, s10
                  addw         s9, a0, s5
                  csrrw        sp, 0x340, a6
624:              c.subw       a5, a4
                  lui          zero, 209529
                  csrrci       a3, 0x340, 0
                  addiw        zero, a4, 146
                  mulh         tp, s10, tp
                  divw         t4, zero, zero
                  mulw         s10, t6, s8
                  sll          s7, t1, t1
                  c.addi4spn   a4, sp, 784
                  add          s5, s9, a5
                  .4byte 0x00100073 # ebreak
                  c.addiw      t3, -1
                  c.beqz       s0, 649f
                  csrrwi       s9, 0x340, 20
                  c.addi16sp   sp, -16
                  auipc        s10, 305789
                  auipc        a1, 686678
                  srli         t5, zero, 60
                  slliw        a3, sp, 2
                  ori          a6, s7, -1143
                  slli         s10, a7, 57
                  sraw         s5, s4, a5
                  bne          a0, s0, 661f
                  .4byte 0x00100073 # ebreak
                  auipc        t0, 757498
649:              csrrs        s6, 0x340, t4
                  csrrwi       s4, 0x340, 21
                  c.sub        a1, a2
                  add          s9, t0, a5
                  c.sub        a4, a3
                  bge          a2, a6, 661f
                  divw         s8, s4, t6
                  and          s7, s4, t3
                  c.subw       a4, a2
                  c.addi4spn   s0, sp, 224
                  csrrsi       a3, 0x340, 0
                  remu         t4, a1, t1
661:              bge          t2, s3, 671f
                  nop
                  slli         a1, s8, 25
                  remw         tp, t0, gp
                  ori          t0, t3, 962
                  divuw        t1, s11, t6
                  fence.i
                  mulh         t2, t3, t2
                  srliw        s8, s3, 18
                  subw         t5, s11, s9
671:              c.addi       t5, 8
                  c.add        s6, sp
                  mulh         s5, gp, ra
                  mulw         tp, s7, t5
                  subw         t3, t5, a4
                  or           t5, s4, t0
                  auipc        t1, 711925
                  lui          t0, 937454
                  remw         s5, s6, s9
                  c.mv         s6, s0
                  bgeu         a1, gp, 686f
                  mulw         s9, s8, a2
                  sllw         t0, sp, gp
                  lui          a2, 1034033
                  c.andi       a3, -1
686:              c.or         a3, a4
                  c.xor        a0, a1
                  srliw        s4, s0, 6
                  sltu         t4, t5, s0
                  srl          a2, t2, s5
                  sra          s3, a4, t6
                  c.beqz       s0, 703f
                  divuw        s6, a0, s6
                  sltiu        s7, t5, -1715
                  sra          s4, s9, t6
                  bge          a6, a1, 704f
                  c.lui        t4, 27
                  c.srai       s0, 5
                  bne          s2, a7, 700f
700:              bne          t3, s0, 711f
                  c.bnez       a5, 720f
                  remu         a7, s7, t0
703:              csrrwi       t4, 0x340, 4
704:              c.sub        a0, s1
                  csrrw        s5, 0x340, s11
                  divw         t5, sp, a7
                  c.srai       a4, 30
                  andi         s2, zero, 297
                  remuw        a5, a4, t1
                  csrrw        t3, 0x340, a4
711:              sltu         s5, a3, a2
                  subw         s10, t3, s4
                  sllw         t4, s5, ra
                  mulhsu       a7, t2, a2
                  c.or         s0, a5
                  bge          ra, s0, 718f
                  srai         s10, s3, 60
718:              slt          s10, s7, sp
                  csrrwi       t2, 0x340, 19
720:              divw         s3, s7, s7
                  bltu         a5, s9, 722f
722:              srl          t3, a1, t0
                  csrrci       t1, 0x340, 0
                  blt          s1, s5, 744f
                  c.beqz       a4, 736f
                  rem          s9, s8, t3
                  remw         s0, s10, a2
                  srlw         s10, s6, t4
                  slti         a5, t4, -1306
                  bgeu         s10, s5, 742f
                  c.subw       s0, a1
                  auipc        a3, 700685
                  lui          a6, 892115
                  ori          s8, a1, 270
                  c.sub        a0, a0
736:              c.addi4spn   a0, sp, 864
                  c.ebreak;c.nop;
                  .4byte 0x00100073 # ebreak
                  bge          sp, a3, 741f
                  sub          t2, a7, t6
741:              beq          s8, a0, 750f
742:              .4byte 0x00100073 # ebreak
                  add          a7, s4, tp
744:              rem          a7, a6, s1
                  c.addi4spn   a0, sp, 432
                  c.srai       s0, 22
                  c.beqz       a4, 749f
                  andi         a7, a6, -582
749:              c.mv         t3, a3
750:              mulhsu       s6, s2, tp
                  c.add        s0, t1
                  c.mv         s3, s4
                  c.addi       a4, 22
                  c.add        a3, s7
                  bge          s4, s8, 756f
756:              divw         s9, t3, zero
                  divu         t4, s10, s0
                  c.li         s7, 30
                  fence.i
                  andi         a1, s9, 622
                  mul          tp, a7, zero
                  c.addw       a2, s0
                  c.srli       a0, 30
                  sraw         s9, s11, s8
                  c.mv         sp, ra
                  c.addi       s5, -1
                  mulw         s8, t6, a5
                  srai         t0, t0, 46
                  slti         s7, ra, -1463
                  sltiu        a5, s5, 188
                  csrrc        t4, 0x340, gp
                  csrrs        s6, 0x340, s0
                  csrrsi       t5, 0x340, 0
                  c.nop
                  csrrw        a4, 0x340, a1
                  sub          gp, s5, sp
                  blt          a7, s10, 782f
                  bltu         a1, a1, 790f
                  remuw        tp, s6, s5
                  divuw        ra, a0, a4
                  divu         a6, s2, s7
782:              sraiw        a5, a2, 14
                  beq          s11, a4, 790f
                  divw         s2, s10, s3
                  auipc        t0, 251509
                  fence
                  ori          a6, a3, -980
                  srai         t2, tp, 29
                  sraiw        s9, sp, 3
790:              divuw        a0, a3, zero
                  addiw        ra, s8, 1079
                  slli         a7, s1, 36
                  and          gp, tp, s5
                  sub          a0, s11, s5
                  srli         t2, s10, 42
                  c.subw       a2, a2
                  c.nop
                  subw         s10, s3, a6
                  c.srai       a3, 14
                  mulhsu       s9, gp, t6
                  addw         a4, a0, s6
                  c.li         a7, 25
                  mulw         sp, a2, a0
                  csrrsi       t3, 0x340, 30
                  c.li         ra, -1
                  slliw        a4, a6, 16
                  remw         s6, t6, s7
                  srlw         a3, s1, t5
                  sltu         s8, a0, s2
                  bge          s10, s3, 811f
811:              srliw        a0, s5, 14
                  csrrw        s3, 0x340, s2
                  bgeu         a3, a4, 833f
                  sltiu        s2, t1, 101
                  xori         gp, a7, -239
                  c.lui        a3, 23
                  srl          a4, ra, a7
                  addi         s10, a7, 1269
                  srl          a4, a7, s9
                  divw         s7, s6, a4
                  ori          a1, tp, -830
                  .4byte 0x00100073 # ebreak
                  c.or         s0, a3
                  remu         s0, t2, a1
                  slliw        s10, s10, 11
                  xor          s6, a3, s8
                  c.addi4spn   a0, sp, 1008
                  sllw         s8, s9, s5
                  xori         gp, zero, -190
                  xor          s6, ra, s0
                  nop
                  and          a7, a5, t3
833:              srl          a2, t2, tp
                  slliw        sp, a0, 1
                  c.bnez       a0, 855f
                  c.add        s9, s4
                  slt          a6, t0, a3
                  c.bnez       a1, 849f
                  add          s10, s3, ra
                  slliw        t3, a1, 5
                  blt          s7, a7, 843f
                  srlw         s9, tp, s11
843:              c.subw       s0, s1
                  srlw         gp, t1, s3
                  c.addi       a2, -1
                  bne          a5, s5, 857f
                  c.addw       a1, a1
                  bge          t6, a1, 853f
849:              mul          a6, s6, s8
                  mulw         zero, t6, ra
                  xori         s7, t2, 1765
                  sub          s5, tp, s5
853:              sll          a6, t3, t6
                  c.sub        a1, a3
855:              slli         a3, s4, 15
                  c.nop
857:              c.nop
                  slliw        s0, s4, 16
                  c.beqz       a0, 873f
                  sllw         t5, s1, a4
                  slt          a7, t3, s0
                  mul          a1, t2, t2
                  c.mv         s0, s9
                  c.slli       s0, 4
                  bltu         s4, t0, 880f
                  bne          t4, a0, 881f
                  nop
                  subw         a1, t4, a5
                  c.addw       a5, a4
                  srl          s7, s1, s7
                  csrrs        s5, 0x340, s1
                  srliw        t5, ra, 10
873:              c.slli       sp, 17
                  mulh         tp, t4, s2
                  c.mv         s6, sp
                  slt          s3, a4, s6
                  sltiu        a3, zero, 1054
                  slti         s4, a6, 1555
                  sll          s4, s6, gp
880:              sltiu        s0, a4, 1596
881:              addi         sp, a5, -1555
                  bgeu         s7, a4, 897f
                  c.sub        a3, s1
                  xori         a4, a7, -662
                  bge          a5, a1, 895f
                  fence
                  or           s5, s8, a6
                  srl          s8, t3, tp
                  c.slli       ra, 1
                  c.andi       a1, -1
                  sltu         s7, t5, sp
                  or           a1, a0, s1
                  slli         gp, t6, 28
                  srliw        s0, gp, 28
895:              .4byte 0x00100073 # ebreak
                  csrrsi       s0, 0x340, 0
897:              c.li         s7, -1
                  c.bnez       a5, 899f
899:              sllw         s9, a2, s2
                  addw         a4, s8, a4
                  mul          t1, s5, ra
                  ori          a7, t4, 902
                  .4byte 0x00100073 # ebreak
                  csrrs        s0, 0x340, s7
                  c.nop
                  slti         a6, a3, 1353
                  divu         t0, t0, s10
                  blt          s1, s4, 928f
                  srlw         a4, s0, s0
                  c.addi4spn   a0, sp, 288
                  c.srai       a3, 25
                  bltu         a6, a6, 931f
                  sll          s4, t5, s3
                  c.li         t2, -1
                  csrrci       s7, 0x340, 5
                  slt          s8, s7, a3
                  c.beqz       s0, 928f
                  c.bnez       a2, 928f
                  auipc        t1, 934297
                  divw         a6, ra, s1
                  divu         s3, s0, s3
                  mul          t4, s6, s0
                  c.li         a5, 2
                  c.li         a7, 13
                  remu         s10, t4, s5
                  c.addiw      a1, -1
                  srl          a1, a0, s8
928:              bgeu         t5, s0, 936f
                  mulw         ra, s8, t2
                  sltu         s2, s3, t4
931:              c.addw       a3, a0
                  add          s6, s9, a1
                  csrrci       t2, 0x340, 26
                  ori          zero, t6, 984
                  c.andi       s0, 21
936:              bge          a2, a2, 948f
                  sllw         t3, a4, a3
                  srl          zero, s0, gp
                  add          a6, t5, t4
                  srli         s5, s3, 14
                  lui          a3, 164878
                  c.subw       a5, a5
                  andi         a4, s4, -1005
                  c.add        a7, a7
                  lui          s8, 468477
                  xor          sp, zero, zero
                  andi         t0, t6, 1460
948:              slt          zero, a2, a3
                  auipc        gp, 691269
                  csrrc        gp, 0x340, a6
                  bge          a7, t3, 959f
                  div          s10, t1, a3
                  srl          s6, s4, tp
                  mulw         zero, a0, s4
                  remw         a1, t1, s11
                  csrrw        s5, 0x340, s7
                  csrrw        s4, 0x340, a3
                  c.addi4spn   a1, sp, 976
959:              c.srai       a4, 16
                  slti         sp, ra, 1293
                  sub          s0, s10, s1
                  srliw        s0, a5, 26
                  c.andi       a2, -1
                  c.bnez       a1, 965f
965:              csrrs        s8, 0x340, zero
                  csrrw        a4, 0x340, tp
                  srl          tp, a2, tp
                  c.add        s10, a2
                  div          s8, s1, t0
                  slti         s9, s10, 1455
                  slli         tp, t5, 43
                  srai         a6, gp, 42
                  add          ra, s7, tp
                  divw         a5, a7, s6
                  or           t5, a5, tp
                  fence
                  slli         a4, t0, 42
                  lui          a4, 925426
                  fence
                  rem          s0, s6, sp
                  la           sp, region_0+543 #start riscv_load_store_hazard_instr_stream_18
                  lh           ra, -61(sp)
                  sb           t5, -61(sp)
                  lhu          a3, -61(sp)
                  lhu          t5, -61(sp)
                  remuw        s2, t6, ra
                  lhu          s5, 11(sp)
                  sb           ra, -30(sp)
                  lbu          ra, -30(sp)
                  lbu          s3, -30(sp)
                  divuw        s0, a1, t4
                  sb           a0, 53(sp)
                  lbu          s6, -47(sp)
                  lb           t2, -47(sp)
                  lbu          t5, -47(sp)
                  sw           t6, -47(sp)
                  lw           t2, -47(sp)
                  lbu          ra, -47(sp)
                  sd           a5, -47(sp)
                  sw           t3, -47(sp)
                  sb           a0, -47(sp)
                  divuw        tp, a2, s11
                  lh           tp, -47(sp) #end riscv_load_store_hazard_instr_stream_18
                  divuw        a3, t1, s6
                  mulw         a4, a4, gp
                  c.slli       t4, 22
                  bne          a0, a6, 1004f
                  bltu         zero, s3, 992f
                  addiw        a6, sp, 859
                  csrrci       sp, 0x340, 17
                  add          s0, s8, s9
                  remuw        s6, a7, s9
                  sltiu        s8, s10, -1914
                  c.lui        s2, 28
992:              remu         a4, a6, a2
                  c.srai       a2, 10
                  c.xor        a1, s0
                  blt          s0, sp, 1008f
                  c.nop
                  srliw        t4, t3, 10
                  divu         t2, zero, a1
                  c.beqz       a0, 1000f
1000:             c.addi16sp   sp, -16
                  slt          s5, gp, t5
                  and          a6, s1, t3
                  c.mv         a4, s6
1004:             fence.i
                  c.mv         a0, s11
                  xori         s5, s10, 387
                  sraw         s0, s4, a0
1008:             c.andi       a3, -1
                  sltu         gp, a0, s0
                  .4byte 0x00100073 # ebreak
                  csrrsi       s6, 0x340, 9
                  remuw        s6, s3, a2
                  slliw        s7, gp, 9
                  sub          s10, t4, s7
                  remuw        s5, a3, a4
                  addiw        a2, s2, 1275
                  sraiw        ra, s4, 13
                  fence.i
                  csrrs        s6, 0x340, a4
                  remw         gp, gp, s6
                  c.and        a3, a0
                  subw         s7, t1, s9
                  la           t5, region_0+1397 #start load_store_instr_stream_1
                  la           s6, region_0+1727 #start load_store_instr_stream_4
                  lb           a4, 206(s6)
                  la           s0, region_0+1480 #start load_store_instr_stream_0
                  sb           s1, -198(s6)
                  lb           tp, 8(t5)
                  lh           a1, 25(t5)
                  lb           a4, 186(s6)
                  lb           s4, 6(t5)
                  lbu          t4, 8(t5)
                  lb           tp, 77(s0)
                  lbu          a3, 131(s0)
                  sb           t2, 163(s6)
                  la           s7, region_0+785 #start load_store_instr_stream_3
                  la           s9, region_0+398 #start load_store_instr_stream_2
                  sh           s4, -254(s0)
                  lb           a5, 673(s9)
                  lb           a7, -38(s7)
                  lh           t0, -224(s9)
                  sb           a1, -40(s7)
                  lb           a3, -181(s0)
                  sh           ra, -21(s7)
                  lb           s4, 84(s6) #end load_store_instr_stream_4
                  lb           sp, 0(s9)
                  lhu          s5, -21(s7)
                  lbu          a4, -323(s9)
                  lbu          s10, 24(t5)
                  sh           t2, 5(s7)
                  lb           zero, 991(s9) #end load_store_instr_stream_2
                  sb           s8, -22(s7) #end load_store_instr_stream_3
                  sh           a7, -29(t5)
                  sb           t3, 46(t5) #end load_store_instr_stream_1
                  lw           t3, -76(s0) #end load_store_instr_stream_0
                  slliw        a5, s0, 24
                  lui          s4, 367537
                  add          a3, s9, s7
                  slli         s10, a5, 59
                  c.addi16sp   sp, -16
                  fence.i
                  c.addi4spn   a0, sp, 672
                  csrrw        a6, 0x340, s5
                  .4byte 0x00100073 # ebreak
                  c.addi16sp   sp, 160
                  subw         t0, s4, a2
                  sraiw        a4, s2, 6
                  bge          s3, t3, 1036f
1036:             beq          a5, ra, 1050f
                  slti         a5, t6, 902
                  bltu         a1, s8, 1050f
                  csrrw        tp, 0x340, s6
                  c.lui        t4, 31
                  fence
                  csrrw        a3, 0x340, sp
                  sltiu        s9, s7, -330
                  c.mv         a0, s7
                  sraiw        t1, s10, 28
                  c.sub        a4, a4
                  blt          s11, a7, 1052f
                  addi         a1, zero, 5 #init loop 0 counter
                  addi         zero, zero, 0 #init loop 0 limit
sub_1_81_0_t:     ori          s7, a1, 706
                  addi         a1, a1, -5 #update loop 0 counter
                  c.beqz       a1, sub_1_81_0_t #branch for loop 0
                  fence
                  addi         t4, s7, 1381
                  bge          s3, a4, 1061f
1050:             sra          s2, a6, a7
                  divu         a6, t5, s10
1052:             mulw         zero, s6, sp
                  srl          a6, zero, t5
                  c.addw       s0, s1
                  rem          t4, s0, s4
                  c.srai       a5, 15
                  auipc        sp, 408074
                  c.beqz       a5, 1069f
                  xor          gp, s2, s11
                  mulw         a0, t4, s8
1061:             sraw         a1, t4, s11
                  srlw         a7, a2, s5
                  sllw         a1, a0, s6
                  sub          zero, s4, s7
                  addw         a6, a7, a3
                  addiw        sp, t0, 856
                  c.beqz       a1, 1082f
                  srai         a7, t4, 59
1069:             sraw         s4, s7, a5
                  .4byte 0x00100073 # ebreak
                  c.li         sp, 15
                  srl          t5, a6, t3
                  mulw         t5, gp, s11
                  mulhu        s10, gp, a6
                  srli         t2, s9, 44
                  rem          s9, zero, t5
                  mulhsu       t5, a3, tp
                  xor          a0, t0, s10
                  srlw         t0, s6, t1
                  srai         s5, a4, 54
                  rem          s7, s5, gp
1082:             mulh         t4, t6, t0
                  c.nop
                  c.or         s0, a0
                  nop
                  sltiu        s5, t3, -53
                  c.addi4spn   a5, sp, 416
                  andi         s7, s11, -1836
                  c.mv         s2, sp
                  csrrwi       s2, 0x340, 8
                  slti         a0, s1, -239
                  mulh         s2, s1, a5
                  csrrs        t2, 0x340, s0
                  c.add        a3, a7
                  srl          s2, zero, ra
                  srli         a4, t2, 40
                  sub          s10, a5, s0
                  divw         s4, s4, s7
                  lui          s6, 1043359
                  remw         s7, ra, a2
                  fence
                  c.andi       a0, -1
                  bne          a1, a6, 1104f
1104:             mul          t5, s6, s0
                  blt          s6, a3, 1120f
                  remuw        s5, s6, t3
                  c.addi16sp   sp, 144
                  srl          s0, s0, t0
                  divw         t0, t0, s4
                  blt          s9, s5, 1120f
                  csrrc        sp, 0x340, a1
                  sllw         tp, t6, s11
                  sll          s9, t0, t2
                  slli         s0, s10, 50
                  csrrsi       a2, 0x340, 0
                  c.srli       a3, 31
                  sub          a1, s3, a0
                  sub          t5, a4, s10
                  sra          a3, s4, zero
1120:             bne          s5, t6, 1139f
                  c.and        a3, s1
                  csrrwi       a5, 0x340, 22
                  c.addi4spn   a2, sp, 848
                  .4byte 0x00100073 # ebreak
                  c.and        a0, s0
                  bge          a6, s0, 1128f
                  bltu         a3, a0, 1147f
1128:             xor          t4, t5, t2
                  c.xor        a5, a0
                  srai         t0, zero, 55
                  mulw         a0, a0, s3
                  srlw         t2, t6, t5
                  sltiu        a7, t2, 652
                  c.addi4spn   a3, sp, 944
                  bltu         s9, a3, 1155f
                  mulw         gp, s10, tp
                  csrrsi       s0, 0x340, 13
                  mulh         a3, t2, a7
1139:             c.addi       a4, 26
                  xori         a0, a1, -385
                  bgeu         sp, t6, 1146f
                  srliw        tp, t4, 30
                  auipc        a0, 386817
                  bltu         s0, a4, 1154f
                  mulh         zero, ra, tp
1146:             fence.i
1147:             add          sp, s10, s2
                  c.or         a0, a4
                  remuw        s3, a6, t4
                  c.addi16sp   sp, -16
                  div          t2, s3, sp
                  fence.i
                  c.srli       a5, 1
1154:             c.li         t1, 21
1155:             c.lui        s2, 31
                  rem          t2, gp, t5
                  divuw        a3, a4, a5
                  c.subw       a2, s0
                  bltu         zero, s11, 1174f
                  addi         a6, gp, -1610
                  mulhsu       s5, a3, s2
                  subw         ra, t5, t5
                  sraiw        a1, s5, 28
                  c.addi16sp   sp, 48
                  xori         ra, a1, 969
                  add          a0, a5, s2
                  slti         t4, s9, 197
                  auipc        a2, 1032222
                  addiw        a1, s6, -1187
                  bltu         s6, s8, 1181f
                  ori          s3, t1, 33
                  nop
                  c.srli       a0, 10
1174:             mulhu        s7, s10, t4
                  srl          a5, t1, s4
                  c.srai       a4, 2
                  auipc        a4, 884208
                  divu         a7, s9, s4
                  csrrs        a6, 0x340, sp
                  c.li         a4, -1
1181:             mulhu        s6, a6, a2
                  and          sp, t6, s5
                  divu         s3, s2, a6
                  sll          s7, a7, gp
                  auipc        s6, 156085
                  c.xor        a3, a2
                  srli         zero, s9, 46
                  c.nop
                  c.bnez       a2, 1196f
                  slt          s0, a1, s9
                  c.xor        a5, s0
                  divuw        a7, s0, zero
                  sraiw        t4, t2, 2
                  c.sub        a0, a0
                  csrrw        s0, 0x340, a5
1196:             bge          s9, s9, 1204f
                  addiw        a0, t6, -774
                  andi         a1, s2, 1545
                  srl          s9, t1, a0
                  c.subw       a1, a3
                  c.addi       tp, -1
                  srlw         gp, a3, s11
                  ori          t1, a1, 136
1204:             c.addi       t2, 29
                  divuw        s10, s10, s1
                  c.mv         t1, s4
                  andi         a2, s10, 572
                  sub          a3, s6, a6
                  remu         s6, a6, a0
                  mulhu        ra, s10, t3
                  bltu         a6, a2, 1222f
                  bne          tp, s4, 1232f
                  andi         tp, a7, 1139
                  mul          t5, s7, s6
                  sraw         a1, t4, t5
                  c.sub        a5, a3
                  remw         t2, ra, t4
                  sraiw        t1, a2, 24
                  ori          a4, t2, -1961
                  divu         s7, s10, s5
                  c.or         a1, a5
1222:             sub          s3, a0, s6
                  c.or         a3, a3
                  c.bnez       a0, 1231f
                  c.lui        s9, 16
                  sllw         a4, a2, t1
                  csrrci       gp, 0x340, 0
                  addi         s4, s8, 1218
                  csrrc        t1, 0x340, s5
                  divw         t0, gp, s9
1231:             csrrs        s8, 0x340, s0
1232:             divuw        s10, s0, s4
                  csrrci       t4, 0x340, 0
                  fence
                  csrrsi       a7, 0x340, 0
                  mulhu        t1, ra, t4
                  c.andi       a3, 12
                  c.nop
                  subw         a2, s9, gp
                  csrrci       a5, 0x340, 0
                  srai         ra, s11, 36
                  lui          ra, 618415
                  c.ebreak;c.nop;
                  c.srli       a3, 5
                  csrrc        s0, 0x340, s11
                  srai         a2, t5, 8
                  mul          sp, s5, a3
                  c.srai       a2, 18
                  addi         s3, t1, -501
                  divw         s3, t2, a1
                  sraiw        zero, s6, 30
                  beq          gp, t0, 1272f
                  mulh         s0, t6, t0
                  beq          s6, s6, 1263f
                  sub          s3, tp, t6
                  addi         t3, t0, -1918
                  remuw        a6, t3, s10
                  bne          s10, s7, 1260f
                  c.addi16sp   sp, 368
1260:             c.addiw      t3, -1
                  slliw        t0, t2, 1
                  sll          tp, s11, a4
1263:             sub          a0, s3, t4
                  remuw        a6, sp, s6
                  divw         t0, s6, t0
                  sllw         a2, a2, zero
                  and          ra, s1, s3
                  sltu         a1, s6, t2
                  and          sp, sp, a7
                  c.subw       a3, a5
                  andi         s8, gp, 1067
1272:             c.srli       a2, 17
                  addi         t1, s11, 1277
                  div          a5, t6, s9
                  divu         s0, t3, s3
                  c.xor        a4, s1
                  bne          s5, s1, 1278f
1278:             div          t3, s4, s10
                  c.and        a3, s1
                  remw         s5, s1, a7
                  c.add        t5, gp
                  divw         t2, a6, s0
                  div          sp, ra, a5
                  divuw        t4, t5, a7
                  remuw        gp, t3, t5
                  srl          t5, s6, s7
                  addw         t5, a7, s4
                  lui          t3, 1040515
                  addw         a1, a1, t5
                  csrrc        t3, 0x340, a1
                  bne          s7, t6, 1299f
                  c.mv         t4, sp
                  nop
                  csrrw        tp, 0x340, sp
                  divuw        s9, s10, t4
                  csrrci       a7, 0x340, 0
                  c.sub        a2, a5
                  c.addi       a0, 21
1299:             auipc        s10, 271720
                  srai         a0, s6, 60
                  srai         a5, gp, 6
                  subw         a6, s10, gp
                  c.add        a6, s10
                  remw         s0, s0, s8
                  sraiw        s4, ra, 27
                  srliw        t1, t3, 9
                  sllw         gp, s1, s0
                  nop
                  divu         a3, t5, s11
                  ori          s4, a2, -27
                  slt          t1, t5, s11
                  csrrc        s4, 0x340, t5
                  divu         sp, zero, gp
                  sllw         t0, s9, s11
                  slli         s7, a6, 30
                  srlw         t2, sp, s7
                  mulw         a1, gp, s6
                  subw         a7, ra, t5
                  and          a4, a5, zero
                  addiw        s5, s9, 277
                  c.beqz       s0, 1334f
                  subw         t5, s0, s8
                  c.nop
                  xor          s0, gp, t1
                  sraiw        t2, s1, 24
                  mulw         s6, zero, s7
                  srli         t5, a3, 60
                  .4byte 0x00100073 # ebreak
                  sltu         s10, t1, s4
                  rem          s2, a0, a3
                  c.srai       a3, 28
                  mulhu        t3, a5, t1
                  beq          tp, s1, 1334f
1334:             mulw         a4, t6, a2
                  c.subw       a5, a0
                  blt          t5, s3, 1351f
                  sraiw        t3, s10, 18
                  c.sub        s0, a5
                  sltu         a7, t5, tp
                  slt          gp, s2, a1
                  csrrc        s9, 0x340, s4
                  srli         t4, s3, 54
                  slt          a0, t5, s1
                  andi         t3, t4, -2001
                  bgeu         s5, s5, 1346f
1346:             bge          t6, ra, 1353f
                  c.andi       a5, 19
                  and          s7, a0, zero
                  srai         a4, s3, 47
                  mul          t0, s9, s8
1351:             c.bnez       a4, 1358f
                  xor          s3, s11, t3
1353:             mulh         tp, s8, a3
                  c.li         tp, -1
                  nop
                  bge          s8, s5, 1364f
                  c.li         s0, -1
1358:             andi         sp, sp, -169
                  sllw         t4, sp, t4
                  add          t4, s8, ra
                  or           t1, a1, s4
                  divuw        a3, sp, sp
                  mulh         a0, s10, s10
1364:             c.addi4spn   a4, sp, 352
                  c.bnez       a2, 1385f
                  c.srli       a2, 23
                  rem          a3, zero, a3
                  csrrw        s10, 0x340, tp
                  xor          s3, tp, t6
                  csrrs        zero, 0x340, a6
                  andi         s5, a7, -1346
                  sltiu        s3, s10, 1673
                  c.addi4spn   a3, sp, 336
                  bge          t4, s3, 1376f
                  c.srai       a1, 2
1376:             slt          s7, s4, zero
                  sub          a4, a5, s4
                  subw         s8, t6, s0
                  c.srai       a0, 7
                  addi         t5, t4, -461
                  addiw        t3, a1, 978
                  c.srli       a5, 28
                  fence.i
                  ori          a3, s1, -763
1385:             divuw        a5, t1, t1
                  slliw        s7, tp, 17
                  srlw         a5, t1, s6
                  slti         ra, tp, -1939
                  add          s10, s9, s1
                  add          s7, a1, s9
                  bge          t4, t5, 1401f
                  c.addiw      s0, 0
                  c.ebreak;c.nop;
                  subw         sp, s2, s11
                  csrrc        s6, 0x340, t2
                  slti         s0, a6, 1121
                  c.beqz       a0, 1407f
                  nop
                  c.mv         a2, t3
                  mulw         s9, a6, a6
1401:             csrrci       a0, 0x340, 17
                  c.li         a1, 4
                  c.subw       a2, a5
                  nop
                  sltiu        a2, s1, 1057
                  c.addiw      t2, 5
1407:             auipc        a6, 378370
                  sraiw        a6, a3, 6
                  nop
                  beq          zero, a3, 1430f
                  c.sub        a5, a0
                  and          s3, zero, a0
                  csrrs        a0, 0x340, a0
                  blt          t2, s5, 1425f
                  blt          s4, a5, 1424f
                  mulh         a7, s9, a4
                  sltu         sp, a1, a2
                  addi         s5, s7, 1085
                  .4byte 0x00100073 # ebreak
                  blt          t6, tp, 1435f
                  mulhsu       s7, s3, a4
                  srl          a4, s4, a5
                  xor          a6, a5, s5
1424:             mulw         t4, a4, a4
1425:             remuw        tp, zero, a7
                  c.sub        a2, a4
                  beq          t0, a3, 1439f
                  c.li         s6, 14
                  nop
1430:             c.xor        s0, a3
                  beq          a4, a4, 1436f
                  srai         s2, s8, 32
                  slli         s8, s2, 32
                  blt          t6, a2, 1454f
1435:             addw         t2, ra, a0
1436:             divuw        t4, sp, t3
                  c.addi       tp, 11
                  mulhsu       tp, a1, zero
1439:             sll          t2, s8, gp
                  sra          sp, s10, s2
                  mulhu        t3, t4, t6
                  mulhu        s9, s2, t4
                  srlw         t0, t5, s8
                  div          a4, s9, sp
                  csrrc        a1, 0x340, t1
                  mulhsu       s6, s2, ra
                  rem          a3, a0, t4
                  c.li         t3, 31
                  addiw        a7, s3, 117
                  xori         a2, s3, -1171
                  c.lui        t4, 19
                  blt          t2, a5, 1464f
                  srai         a3, s4, 28
1454:             subw         tp, s5, s2
                  sub          a1, s9, ra
                  rem          ra, zero, zero
                  sltu         t5, s8, s0
                  ori          a2, s1, 474
                  sll          s4, s2, t4
                  c.addw       s0, a2
                  addiw        gp, s2, -777
                  c.addi4spn   a0, sp, 288
                  blt          a6, s6, 1482f
1464:             addi         t2, s11, 1071
                  xor          t3, s10, tp
                  slt          a7, t3, s2
                  c.mv         t1, tp
                  sltu         zero, a3, s2
                  xor          a6, t4, t6
                  c.xor        a1, a5
                  csrrs        s3, 0x340, s3
                  c.srai       a5, 14
                  c.addiw      s10, -1
                  subw         a5, s4, s3
                  c.ebreak;c.nop;
                  srl          s3, t6, sp
                  c.mv         t2, t5
                  mulhu        s3, t4, s0
                  sub          t5, s5, s2
                  c.addw       a5, a2
                  srliw        a5, a2, 24
1482:             andi         t2, a6, -616
                  c.addw       a4, a4
                  mulh         s0, sp, a6
                  ori          a4, s2, -1522
                  addw         t0, s8, t5
                  srlw         gp, s1, s0
                  fence
                  csrrwi       a7, 0x340, 20
                  ori          t0, s4, -540
                  slti         a5, s10, 1843
                  sraw         zero, a4, a1
                  c.subw       a5, a5
                  srl          s8, a7, a3
                  c.bnez       a1, 1500f
                  xor          s4, s5, a5
                  c.add        t5, t5
                  and          s7, s2, a1
                  slliw        t4, s6, 31
1500:             srl          s4, a6, t0
                  la           s0, region_1+1339 #start riscv_hazard_instr_stream_16
                  addiw        s10, a4, 1349
                  or           a7, a7, a5
                  sraiw        a7, s10, 4
                  lb           a5, 4(s0)
                  csrrs        a4, 0x340, a4
                  lh           s2, 3(s0)
                  lb           s6, 16(s0)
                  remuw        a4, s6, a4
                  sb           a5, 2(s0)
                  sraw         a4, a4, a4
                  lb           s10, 7(s0)
                  lhu          s2, -9(s0)
                  addi         s6, a5, 317
                  sb           a4, -4(s0)
                  auipc        a5, 695768
                  sw           a5, 13(s0)
                  sb           a4, -6(s0)
                  srlw         a7, s2, s6
                  sb           s6, 8(s0)
                  lb           a4, 12(s0)
                  lbu          s10, 16(s0)
                  lbu          s2, 12(s0)
                  srl          s6, s6, s2
                  lb           a7, 10(s0)
                  lbu          s2, 6(s0)
                  csrrsi       s2, 0x340, 10
                  srl          s10, s6, s10
                  sw           a7, 1(s0) #end riscv_hazard_instr_stream_16
                  c.add        gp, t5
                  nop
                  c.ebreak;c.nop;
                  c.sub        a1, a1
                  c.lui        t1, 25
                  csrrs        tp, 0x340, s7
                  beq          t2, s8, 1508f
1508:             c.addi       s5, -1
                  fence.i
                  slli         s8, t5, 6
                  csrrci       s8, 0x340, 0
                  sra          tp, zero, s9
                  bne          sp, s1, 1527f
                  bne          s4, s3, 1525f
                  srli         gp, s3, 21
                  mul          t4, a7, t3
                  c.srai       a2, 13
                  mulhu        a5, a3, t6
                  mul          t0, sp, a5
                  or           s9, a5, ra
                  c.subw       a3, s0
                  mulhsu       s3, s3, t6
                  xori         t0, s10, 426
                  c.mv         s4, a5
1525:             sub          a2, gp, a6
                  bltu         t0, t3, 1541f
1527:             lui          s10, 390949
                  sltu         a5, a5, s8
                  sltiu        t0, a7, -1749
                  sra          a2, s2, s7
                  csrrw        s9, 0x340, t4
                  beq          tp, s0, 1540f
                  c.sub        a0, a4
                  blt          a3, s2, 1547f
                  bge          t2, t6, 1536f
1536:             fence.i
                  c.li         a3, 23
                  sub          a5, a0, t0
                  divu         zero, t4, a6
1540:             auipc        s3, 743782
1541:             sraw         a2, a0, s2
                  csrrc        tp, 0x340, t1
                  div          gp, s2, s0
                  div          t1, a1, a3
                  c.addw       s0, a4
                  mulh         s9, t6, t4
1547:             c.xor        a5, s1
                  c.add        s2, s0
                  csrrc        t5, 0x340, ra
                  sraiw        a3, a5, 17
                  c.or         a2, a5
                  sllw         s3, sp, a7
                  slti         s10, s2, -43
                  mulw         t0, s1, s1
                  slli         s8, s5, 15
                  addiw        s5, t6, 2032
                  slt          s9, a4, a1
                  csrrwi       a5, 0x340, 6
                  sra          t4, a0, s0
                  remu         t0, s1, t3
                  rem          t5, s5, t2
                  c.subw       a1, a3
                  mulhu        a6, t1, a7
                  slt          a0, s7, s7
                  xor          a6, t1, t0
                  mul          t1, ra, s3
                  blt          ra, sp, 1578f
                  c.addi16sp   sp, -16
                  c.sub        a5, s1
                  mulhu        s0, a7, a1
                  srliw        t3, t1, 1
                  nop
                  sll          sp, t2, s10
                  slliw        s6, a2, 7
                  csrrci       a2, 0x340, 16
                  lui          s0, 996752
                  slti         s2, sp, 1250
1578:             c.ebreak;c.nop;
                  ori          zero, t6, -1704
                  c.addi16sp   sp, 192
                  slli         s7, s9, 21
                  remu         s10, s10, gp
                  addi         gp, a3, -206
                  sraw         sp, a1, t3
                  csrrwi       s9, 0x340, 28
                  sraw         a7, s8, t0
                  slliw        s6, tp, 23
                  c.nop
                  div          gp, sp, gp
                  sra          t3, s2, a1
                  bltu         t4, a4, 1611f
                  addw         a4, t3, a7
                  div          s6, s10, t6
                  mulh         a7, s8, s3
                  sltiu        tp, s5, 1406
                  slti         s5, s8, -1407
                  rem          s0, zero, s6
                  c.slli       s6, 6
                  c.subw       a5, a4
                  blt          s1, a5, 1602f
                  auipc        s8, 312934
1602:             csrrci       a3, 0x340, 0
                  mulhu        s3, t3, t6
                  andi         s5, zero, -1460
                  csrrsi       tp, 0x340, 20
                  slli         t3, a0, 20
                  srl          t2, s1, s6
                  addi         a4, a5, 1971
                  divu         s0, s0, t1
                  .4byte 0x00100073 # ebreak
1611:             csrrc        a6, 0x340, t3
                  divuw        t5, a0, s6
                  add          t5, s2, a5
                  c.subw       a2, a2
                  subw         s0, t4, s2
                  mul          s7, s2, t4
                  bge          s0, t3, 1625f
                  sraw         gp, t4, s10
                  c.beqz       a0, 1630f
                  srl          a3, a3, a7
                  sraiw        s10, a0, 24
                  c.addw       a2, a5
                  auipc        a2, 58122
                  sraiw        t4, t0, 20
1625:             sltu         t5, a7, tp
                  c.lui        s4, 15
                  addiw        a1, a7, -618
                  c.li         t1, -1
                  csrrsi       t0, 0x340, 2
1630:             addw         s8, t4, s5
                  bne          t4, s3, 1651f
                  mulhsu       t5, a4, s2
                  lui          s10, 623442
                  bgeu         s4, s4, 1639f
                  c.lui        t3, 5
                  c.or         a5, a1
                  c.mv         a1, t2
                  c.add        s10, s11
1639:             srlw         a6, tp, a4
                  auipc        t1, 201129
                  c.ebreak;c.nop;
                  fence.i
                  sub          gp, s9, s9
                  nop
                  csrrci       s9, 0x340, 0
                  slti         t5, s9, -1950
                  divu         s7, s5, ra
                  bgeu         t2, s1, 1657f
                  srl          s3, a7, sp
                  fence
1651:             bgeu         s7, zero, 1658f
                  sltiu        s8, a3, -317
                  srli         a3, t5, 33
                  sra          a3, t5, s0
                  srai         zero, t6, 60
                  c.bnez       a2, 1669f
1657:             c.addi16sp   sp, 400
1658:             remuw        s2, t6, t0
                  fence.i
                  c.sub        a5, a1
                  mul          t4, a2, s4
                  slliw        s0, ra, 14
                  mulhsu       s4, t2, t5
                  srlw         ra, t2, t5
                  mulhsu       a0, s4, a0
                  c.xor        a5, a4
                  nop
                  c.addw       a3, s0
1669:             c.bnez       a0, 1679f
                  csrrs        zero, 0x340, t3
                  remuw        s7, t6, s4
                  c.addi       s3, -1
                  bltu         s1, s3, 1685f
                  csrrwi       t4, 0x340, 20
                  addi         a3, gp, 804
                  slti         zero, s0, -1496
                  c.bnez       a4, 1688f
                  bgeu         t6, a3, 1698f
1679:             bne          s11, s11, 1699f
                  fence.i
                  c.lui        a0, 16
                  slti         s5, zero, 1284
                  divu         s5, s4, a3
                  c.beqz       a4, 1685f
1685:             slli         sp, s4, 8
                  fence
                  addw         t3, a7, a4
1688:             and          a0, a5, a4
                  addw         s6, s1, s4
                  c.add        a3, s8
                  c.and        a3, a0
                  srliw        a7, s2, 7
                  csrrwi       s3, 0x340, 17
                  srli         a5, t4, 5
                  bne          a5, sp, 1707f
                  c.bnez       a1, 1711f
                  .4byte 0x00100073 # ebreak
1698:             c.addi4spn   a5, sp, 32
1699:             csrrw        t1, 0x340, s3
                  c.slli       s8, 3
                  mulhu        zero, s7, s10
                  or           s6, t2, ra
                  srliw        a0, s2, 4
                  csrrs        a7, 0x340, a6
                  srliw        t3, s10, 26
                  c.andi       a1, -1
1707:             sllw         t4, a3, t4
                  ori          s5, s9, 1592
                  mulhu        s5, a2, s11
                  nop
1711:             addw         s2, t5, a1
                  csrrsi       s4, 0x340, 12
                  c.beqz       a3, 1723f
                  and          sp, s11, a3
                  c.bnez       a1, 1730f
                  c.sub        a2, a5
                  c.addw       a2, s1
                  c.srli       a3, 19
                  mulhu        s6, s11, t4
                  srli         t1, t4, 42
                  bgeu         t4, a1, 1729f
                  c.srli       s0, 17
1723:             div          a5, t6, s7
                  srai         a3, s3, 61
                  csrrs        t0, 0x340, a3
                  c.li         s4, -1
                  csrrci       t0, 0x340, 0
                  c.subw       a1, a3
1729:             bgeu         s6, a2, 1748f
1730:             c.mv         s6, a3
                  beq          s4, s2, 1733f
                  c.andi       a1, -1
1733:             mulhsu       t5, a1, s3
                  xori         s6, a5, 889
                  slliw        t5, t6, 13
                  xor          s0, a2, s5
                  mulh         s3, t1, s7
                  sraw         a1, a1, s3
                  slt          s0, s6, s2
                  nop
                  mulhsu       t4, a7, a4
                  c.mv         a3, sp
                  addi         a3, a6, 233
                  mulw         a1, t6, zero
                  c.slli       t0, 3
                  bgeu         s0, t6, 1760f
                  c.add        t3, s0
1748:             csrrc        s7, 0x340, a3
                  .4byte 0x00100073 # ebreak
                  sraw         s5, t0, s10
                  c.lui        s9, 1
                  .4byte 0x00100073 # ebreak
                  fence
                  sllw         tp, s11, a0
                  remuw        t2, sp, t1
                  divuw        gp, a7, t6
                  mulw         tp, s3, gp
                  srliw        a3, t0, 21
                  c.or         a4, a0
1760:             remuw        a1, sp, t3
                  addw         s8, s3, s2
                  csrrsi       t4, 0x340, 0
                  ori          s7, zero, -2045
                  divu         s5, s3, t0
                  slli         s10, a0, 44
                  c.beqz       s0, 1767f
1767:             csrrwi       t5, 0x340, 15
                  csrrwi       a0, 0x340, 26
                  beq          a6, s8, 1771f
                  srai         s0, t3, 21
1771:             mulhu        s8, s3, s6
                  c.nop
                  andi         s10, tp, -1568
                  c.addi4spn   a5, sp, 640
                  csrrw        s0, 0x340, s9
                  c.and        a5, s0
                  nop
                  slli         a6, a0, 4
                  remw         t1, a6, s4
                  csrrwi       gp, 0x340, 6
                  c.srli       a5, 4
                  mulhsu       s9, t6, ra
                  bltu         s3, s11, 1790f
                  add          s2, s1, t4
                  c.srli       a4, 1
                  andi         ra, t6, -328
                  fence.i
                  remuw        a7, s8, s2
                  div          s6, t1, s8
1790:             bge          s11, t4, 1801f
                  sll          s6, a5, s9
                  c.nop
                  csrrwi       t5, 0x340, 21
                  csrrs        s9, 0x340, gp
                  c.bnez       a4, 1796f
1796:             csrrc        a0, 0x340, s1
                  sra          ra, s11, a7
                  c.or         a2, a3
                  c.addw       s0, a5
                  c.li         s5, 11
1801:             c.beqz       a2, 1806f
                  sraw         a3, s6, tp
                  mulh         a6, s8, t0
                  mulw         t1, zero, t2
                  bltu         a4, t0, 1806f
1806:             xori         t1, s8, -617
                  csrrc        s3, 0x340, t6
                  slli         sp, s2, 43
                  csrrsi       t5, 0x340, 13
                  .4byte 0x00100073 # ebreak
                  c.addi16sp   sp, 112
                  beq          a6, t3, 1832f
                  mulhsu       zero, s6, s5
                  c.addw       a5, a0
                  mul          tp, s8, a0
                  beq          tp, ra, 1831f
                  c.addi16sp   sp, -16
                  c.nop
                  divw         tp, t1, a2
                  c.lui        a2, 26
                  bge          a7, a5, 1828f
                  c.and        a3, a2
                  sraw         gp, s5, s9
                  c.and        a2, s0
                  sll          a1, t0, s11
                  blt          s8, s10, 1834f
                  c.andi       a2, -1
1828:             add          s2, a7, zero
                  slliw        sp, s8, 31
                  c.bnez       a2, 1850f
1831:             remuw        s2, t4, t1
1832:             srl          t2, s10, t6
                  divu         s2, t5, t6
1834:             c.addi16sp   sp, -16
                  csrrsi       a1, 0x340, 0
                  c.srai       a3, 7
                  addi         a5, s7, 1791
                  slti         s10, s0, 1618
                  sltu         s7, s10, t3
                  remuw        t2, a6, t2
                  addi         t1, s2, 898
                  divw         t5, s10, a1
                  bltu         s4, a1, 1844f
1844:             c.addi4spn   a0, sp, 960
                  ori          s9, t1, 937
                  csrrw        s5, 0x340, t2
                  c.slli       a3, 12
                  blt          s10, a3, 1860f
                  c.addw       a2, a5
1850:             slliw        s7, s11, 15
                  c.andi       a0, 21
                  slt          a7, t4, a2
                  add          gp, zero, s9
                  c.andi       a2, -1
                  xor          s6, s4, sp
                  sll          t2, t5, t1
                  blt          s8, s9, 1876f
                  c.add        s2, t2
                  c.andi       a0, 18
1860:             auipc        s6, 63739
                  c.mv         s3, s0
                  csrrw        t3, 0x340, t5
                  bltu         a4, s1, 1877f
                  c.li         a0, -1
                  csrrc        s10, 0x340, zero
                  divw         a0, a3, t3
                  srlw         t1, s11, a4
                  nop
                  addi         s2, zero, 9 #init loop 0 counter
                  remuw        a6, a1, t4
                  nop
                  addi         s4, zero, 15 #init loop 0 limit
                  mulw         a7, t2, gp
                  mulh         gp, ra, t3
sub_1_76_0_t:     sltu         t3, s1, a2
                  xori         s0, s6, 1604
                  remu         a7, t3, s7
                  csrrc        s0, 0x340, s5
                  or           sp, a3, a1
                  addi         s2, s2, 3 #update loop 0 counter
                  c.lui        a2, 8
                  c.sub        a4, a0
                  c.addw       a0, a5
                  beq          s2, s4, sub_1_76_0_t #branch for loop 0
                  csrrc        s8, 0x340, t3
                  slli         a4, s3, 12
                  c.add        s10, t5
                  sll          a1, s9, s8
                  xori         a3, t3, 268
                  csrrwi       t3, 0x340, 22
                  c.li         ra, -1
                  slli         t5, zero, 59
1876:             sltiu        s8, s2, -436
1877:             c.srli       a4, 19
                  slti         a5, s9, 1833
                  bne          t1, s0, 1899f
                  sraiw        gp, ra, 4
                  sll          t5, s1, s10
                  sllw         t3, s0, gp
                  c.or         s0, a3
                  c.ebreak;c.nop;
                  divu         ra, s3, s3
                  c.addi       s10, 16
                  divu         t1, a4, sp
                  .4byte 0x00100073 # ebreak
                  auipc        tp, 461904
                  rem          ra, sp, a5
                  csrrc        s10, 0x340, s11
                  rem          a0, s0, s8
                  srli         a0, t3, 20
                  srli         a6, a7, 53
                  sltu         gp, gp, sp
                  c.add        a6, s4
                  remu         zero, t0, t3
                  .4byte 0x00100073 # ebreak
1899:             c.addi16sp   sp, 448
                  csrrsi       t0, 0x340, 0
                  lui          a3, 251309
                  addw         t2, t4, t3
                  bltu         a0, a1, 1915f
                  addw         t4, ra, s6
                  addiw        a1, s5, -601
                  c.mv         s10, sp
                  sra          tp, a1, s0
                  sraw         s6, s2, t0
                  addiw        s2, s9, 1769
                  lui          s4, 614175
                  csrrci       t0, 0x340, 23
                  c.mv         s0, a5
                  remw         a5, s0, s9
                  c.and        a0, s1
1915:             bne          t5, s3, 1916f
1916:             remu         s6, a3, t4
                  bgeu         s4, a4, 1932f
                  nop
                  sra          a3, a3, sp
                  c.sub        a3, a1
                  srai         a6, a1, 56
                  and          t2, t1, ra
                  c.addi4spn   a5, sp, 96
                  fence
                  xori         a3, s6, 1231
                  and          s8, a5, s9
                  sraw         tp, s10, a5
                  c.sub        a0, a0
                  fence.i
                  rem          t3, t2, s3
                  c.slli       s2, 2
1932:             bne          s11, tp, 1947f
                  xori         s8, s9, 1578
                  c.andi       a3, -1
                  slli         t4, s7, 15
                  c.addi       t0, -1
                  csrrci       t2, 0x340, 0
                  c.subw       s0, a4
                  srli         t2, s2, 7
                  slli         a6, t3, 59
                  fence.i
                  ori          t3, a3, 2026
                  subw         s5, s8, s3
                  sltu         t5, s2, sp
                  csrrsi       s0, 0x340, 6
                  csrrwi       ra, 0x340, 31
1947:             bltu         s5, t5, 1948f
1948:             mul          a2, s4, a7
                  c.addiw      s3, -1
                  c.and        a0, a2
                  mul          t0, s2, a4
                  csrrsi       t5, 0x340, 8
                  addiw        a0, t3, 1509
                  c.srai       s0, 14
                  div          s2, t6, a0
                  fence
                  fence
                  rem          s0, t0, t5
                  mulhu        sp, s10, t6
                  csrrs        t0, 0x340, a4
                  fence
                  mulw         a6, a3, t2
                  slt          a1, s8, t5
                  and          a1, s10, a4
                  sltu         zero, s5, s0
                  slli         t0, s7, 6
                  la           sp, region_0+1402 #start riscv_hazard_instr_stream_18
                  srlw         t3, s8, a1
                  addi         s8, s8, 1014
                  c.li         a1, -1
                  sb           t3, 11(sp)
                  sltiu        a0, a1, 5
                  sb           t3, 14(sp)
                  srlw         s8, t3, s8
                  fence
                  c.ebreak;c.nop;
                  lbu          a0, 3(sp)
                  csrrwi       t3, 0x340, 23
                  c.or         a3, a2
                  subw         a1, a2, a1
                  sb           a1, 8(sp)
                  divw         a2, a2, a0
                  c.ebreak;c.nop;
                  lbu          a3, 11(sp)
                  lb           a1, 7(sp)
                  lh           a2, -8(sp)
                  remu         a1, a2, a2
                  slti         a3, a3, -1244
                  slli         a2, s8, 36
                  and          a3, s8, a0
                  slt          a3, a0, t3
                  remuw        a2, a3, a2
                  .4byte 0x00100073 # ebreak
                  lb           s8, -2(sp)
                  slt          a1, a3, s8
                  fence
                  lbu          a3, 9(sp)
                  sd           t3, -2(sp)
                  lb           s8, 3(sp)
                  remw         a1, t3, a0
                  ori          s8, t3, 844
                  lb           a0, -1(sp)
                  subw         a0, a1, a0
                  lbu          a1, 11(sp)
                  sltu         t3, a3, a2
                  mulhsu       a3, a3, a3
                  srlw         s8, a2, a1
                  divuw        t3, t3, a3
                  lb           s8, -1(sp)
                  sh           a0, -4(sp)
                  mul          t3, a2, a0
                  sb           s8, -11(sp)
                  lb           a2, 3(sp)
                  ld           s8, 6(sp)
                  lb           a0, 7(sp) #end riscv_hazard_instr_stream_18
                  bge          s1, s11, 1974f
                  sraiw        t1, gp, 3
                  csrrs        sp, 0x340, ra
                  remuw        a7, ra, s3
                  srl          gp, ra, sp
                  c.mv         t0, s3
                  csrrs        t4, 0x340, a1
1974:             srli         t2, tp, 62
                  sraiw        a1, t0, 29
                  c.addi16sp   sp, -16
                  divu         s6, t0, t4
                  slti         a3, gp, 1717
                  slt          s0, ra, s5
                  c.addi16sp   sp, 48
                  slti         a1, gp, -1472
                  c.srli       a4, 20
                  c.add        t4, t5
                  blt          s7, tp, 1995f
                  srai         t4, zero, 35
                  c.addw       a0, a4
                  csrrwi       s5, 0x340, 27
                  fence
                  mul          s5, a5, t3
                  c.mv         t1, s2
                  mul          s6, t4, s3
                  csrrs        t3, 0x340, t4
                  slti         s6, s0, -1074
                  remuw        s6, s4, s3
1995:             fence.i
                  sra          s6, s2, t5
                  auipc        s2, 911370
                  c.addi       a2, -1
                  srliw        t1, tp, 25
                  fence
                  div          s6, a1, s1
                  mulhsu       gp, t3, s0
                  slliw        s0, gp, 16
                  c.sub        a3, s1
                  divu         s9, s9, t6
                  srl          s9, s4, s10
                  c.mv         t1, a4
                  add          tp, a0, s11
                  fence
                  srl          a4, t3, s2
                  ori          t5, s5, -781
                  rem          t2, s2, sp
                  ori          t4, s9, -1645
                  c.subw       a5, a2
                  subw         s9, t4, gp
                  csrrci       t4, 0x340, 21
                  c.srli       a2, 22
                  mulw         a0, s6, t2
                  divw         t5, a1, a7
                  bgeu         s1, s5, 2022f
                  csrrwi       gp, 0x340, 18
2022:             add          a4, t2, s6
                  slli         t1, s8, 20
                  nop
                  divuw        t2, s1, a0
                  c.addi       ra, 19
                  div          s10, s0, s7
                  slli         s9, t2, 7
                  csrrsi       t3, 0x340, 10
                  slliw        s5, a3, 0
                  auipc        a4, 123453
                  bge          s11, a5, 2045f
                  and          sp, s10, s0
                  divw         tp, tp, s1
                  blt          t5, a2, 2040f
                  c.or         a4, s1
                  mulh         s0, a7, a4
                  c.beqz       a2, 2049f
                  slti         zero, gp, 959
2040:             c.li         t4, 28
                  mulw         sp, t2, t5
                  and          a5, a7, ra
                  sraiw        t4, t1, 8
                  csrrci       t2, 0x340, 0
2045:             c.addiw      gp, 19
                  .4byte 0x00100073 # ebreak
                  auipc        zero, 358273
                  sltiu        tp, t3, -1811
2049:             and          t2, tp, s3
                  remu         s4, t5, a0
                  sraiw        a6, s11, 16
                  bge          s0, t0, 2054f
                  srai         t0, s5, 62
2054:             add          s3, s0, s7
                  addw         s10, t2, a2
                  or           s5, zero, s0
                  mul          s6, t1, t1
                  c.addi4spn   a3, sp, 784
                  .4byte 0x00100073 # ebreak
                  sra          t4, a1, a5
                  c.add        s10, t4
                  c.or         a5, a3
                  c.nop
                  csrrw        s3, 0x340, ra
                  sllw         s9, s6, a0
                  remw         s3, a4, a3
                  csrrsi       s7, 0x340, 20
                  and          s3, a7, s1
                  c.andi       a4, -1
                  sllw         t3, a4, a4
                  sllw         s0, s5, ra
                  div          s6, a2, s11
                  and          tp, s6, a4
                  c.xor        a4, a3
                  divw         sp, sp, t0
                  c.ebreak;c.nop;
                  add          t0, sp, s4
                  remw         tp, gp, s3
                  slt          s3, a7, s0
                  fence.i
                  xor          tp, sp, a6
                  beq          s2, s6, 2090f
                  c.addiw      a1, -1
                  c.addi       a0, 1
                  bge          s8, a6, 2094f
                  .4byte 0x00100073 # ebreak
                  c.subw       a3, a4
                  c.li         sp, 27
                  remuw        s3, s3, s10
2090:             slti         t3, gp, -1654
                  nop
                  csrrc        tp, 0x340, a5
                  ori          t4, s11, -1591
2094:             c.li         a5, -1
                  add          t2, s4, a5
                  c.sub        a5, a3
                  c.li         s5, -1
                  sltiu        a6, t0, -1859
                  slliw        t4, t5, 14
                  ori          sp, t6, -1568
                  la           s0, region_0+1153 #start load_store_instr_stream_1
                  la           a2, region_1+285 #start load_store_instr_stream_0
                  lh           s4, -7(s0)
                  sb           s2, -42(a2)
                  sw           ra, 7(a2)
                  lbu          s3, -5(s0)
                  sb           a5, -27(a2)
                  lb           a1, -62(s0)
                  sb           s9, -10(s0)
                  sb           s4, 5(s0)
                  lbu          a0, -57(s0)
                  lbu          a1, -2(a2)
                  sb           a6, -8(a2)
                  sw           s3, 55(a2)
                  lwu          s5, -61(a2)
                  lbu          tp, -63(a2)
                  lhu          s4, 3(a2)
                  lh           a3, -1(s0) #end load_store_instr_stream_1
                  lb           t3, 40(a2) #end load_store_instr_stream_0
                  srli         s5, ra, 32
                  ori          a4, t5, -1546
                  c.addi4spn   a5, sp, 960
                  sltiu        ra, s0, -1707
                  c.or         a5, a2
                  blt          t6, a5, 2116f
                  rem          t0, s4, a1
                  beq          s4, s10, 2128f
                  c.subw       a4, a3
                  beq          s7, s3, 2125f
                  bltu         s10, s0, 2131f
                  subw         t1, s3, sp
                  nop
                  ori          t0, t5, -1856
                  bgeu         a0, t5, 2120f
2116:             slliw        s10, gp, 2
                  sraiw        a3, a3, 5
                  c.addiw      s4, 14
                  c.slli       s6, 29
2120:             csrrs        a7, 0x340, s8
                  mulh         a3, t1, s7
                  lui          a4, 521806
                  csrrw        s5, 0x340, t2
                  divu         s5, s7, s7
2125:             c.addi4spn   a3, sp, 752
                  remw         a0, t5, gp
                  bgeu         t1, s10, 2137f
2128:             mul          s3, t6, t2
                  c.and        a5, a4
                  mulw         a2, t2, s0
2131:             rem          t5, s9, sp
                  subw         t5, zero, a4
                  slti         t1, sp, -309
                  c.ebreak;c.nop;
                  csrrwi       s4, 0x340, 17
                  c.or         a3, a0
2137:             slt          zero, s5, s0
                  xor          s7, sp, tp
                  auipc        a4, 163042
                  div          t1, zero, s7
                  csrrwi       t5, 0x340, 1
                  addiw        ra, s1, -678
                  mulw         t0, s0, s2
                  auipc        a7, 763454
                  .4byte 0x00100073 # ebreak
                  sltiu        t3, a3, -44
                  c.slli       gp, 9
                  lui          t2, 738644
                  .4byte 0x00100073 # ebreak
                  c.slli       s0, 22
                  ori          a2, s11, -1126
                  sraiw        s8, a3, 4
                  xori         a1, t2, 1918
                  srai         a3, gp, 34
                  c.slli       a4, 17
                  sltu         t1, t5, a2
                  csrrwi       s4, 0x340, 1
                  c.addiw      t5, -1
                  srliw        sp, s2, 9
                  addiw        s7, a5, -448
                  c.srai       a4, 7
                  subw         s4, t4, s8
                  c.addi       t1, 31
                  xori         a2, s2, 1574
                  xor          s9, t5, ra
                  c.subw       a3, s1
                  srai         s3, s7, 6
                  sraw         t5, s10, t4
                  c.beqz       s0, 2170f
2170:             subw         t1, t3, a5
                  c.mv         a2, s6
                  addi         s6, s6, 1754
                  addiw        t0, t1, -673
                  divw         a5, a5, t0
                  c.addi4spn   a2, sp, 960
                  lui          s9, 524389
                  fence
                  div          a5, a2, t4
                  addi         t4, s8, -911
                  srliw        sp, t1, 12
                  mulhu        t4, a4, s11
                  .4byte 0x00100073 # ebreak
                  divu         a3, a4, t4
                  nop
                  ori          s0, ra, 582
                  csrrci       t1, 0x340, 0
                  csrrw        a5, 0x340, s5
                  c.add        s3, t4
                  c.slli       s6, 23
                  auipc        s7, 794685
                  sraiw        a0, t2, 4
                  or           sp, a0, t0
                  sub          t5, s6, s4
                  slli         s6, t0, 9
                  sll          t1, ra, s5
                  c.addi4spn   s0, sp, 288
                  c.subw       a3, a2
                  bgeu         s3, s7, 2209f
                  bne          s1, t2, 2200f
2200:             andi         zero, s4, 1192
                  remuw        s9, t6, a4
                  remu         t1, a6, a7
                  slt          s3, a3, a6
                  rem          sp, a3, t6
                  remw         a0, a1, s1
                  sltu         s10, a3, a0
                  c.and        a3, a5
                  c.xor        a0, a0
2209:             mulh         sp, s11, s5
                  c.addi       a6, -1
                  c.add        s0, s2
                  div          sp, sp, s2
                  c.and        a2, a3
                  rem          s8, sp, s3
                  c.slli       s3, 19
                  c.bnez       a3, 2226f
                  c.ebreak;c.nop;
                  c.addiw      t4, -1
                  c.or         a0, s1
                  c.subw       a4, s1
                  csrrsi       t1, 0x340, 0
                  addi         a0, s5, -684
                  mul          s9, t6, t0
                  xor          tp, s1, s8
                  bge          gp, t0, 2233f
2226:             sraw         tp, s1, a0
                  sllw         zero, s0, a5
                  beq          sp, s3, 2236f
                  c.add        a1, s5
                  fence
                  csrrci       t2, 0x340, 12
                  or           a1, tp, s3
2233:             c.addi16sp   sp, -16
                  remu         s9, tp, s6
                  xori         t2, t2, -467
2236:             addi         s8, a3, -209
                  c.sub        a3, s0
                  sll          t4, tp, s5
                  beq          s6, a5, 2246f
                  sra          a3, t2, a1
                  c.andi       a5, -1
                  sraiw        s9, s8, 24
                  c.add        sp, s5
                  c.addiw      s5, 25
                  sltu         a2, s7, t3
2246:             c.addi       s5, -1
                  slliw        s2, s0, 22
                  slti         a6, s3, -1421
                  sraiw        a5, sp, 12
                  slti         t2, a6, -291
                  c.sub        a1, a1
                  .4byte 0x00100073 # ebreak
                  sll          s10, s7, a7
                  .4byte 0x00100073 # ebreak
                  beq          gp, s10, 2266f
                  lui          t2, 334028
                  slti         t4, t3, 30
                  c.srai       a0, 6
                  la           tp, region_1+289 #start load_store_instr_stream_0
                  la           s3, region_0+141 #start load_store_instr_stream_1
                  sb           t2, 514(s3)
                  lbu          a4, 2(tp)
                  sh           s2, 861(s3)
                  sb           a1, -14(tp)
                  lb           s4, 498(s3)
                  lbu          t4, 4(tp)
                  lbu          t4, 199(s3)
                  sb           s6, 123(s3)
                  lhu          t0, 1507(s3)
                  sb           t5, 12(tp)
                  sh           t6, 5(tp)
                  lbu          s2, 50(s3)
                  sb           t1, 0(tp)
                  sb           s11, 2(tp)
                  lb           t3, 1650(s3) #end load_store_instr_stream_1
                  sb           s8, 5(tp)
                  lh           a0, 13(tp) #end load_store_instr_stream_0
                  c.li         t1, 8
                  c.addiw      a2, -1
                  mulw         s0, s4, a4
                  c.addw       a3, a4
                  auipc        t1, 481036
                  csrrwi       t1, 0x340, 27
                  sraw         s8, t1, a2
2266:             divuw        a2, s8, a5
                  fence
                  mulhu        a0, s9, tp
                  c.or         a5, a0
                  bne          t6, t6, 2282f
                  divu         gp, ra, t1
                  c.srli       s0, 3
                  mul          t0, a7, a7
                  csrrsi       a7, 0x340, 7
                  sra          s8, a3, s4
                  c.mv         s2, ra
                  sllw         s0, a2, a3
                  mul          a2, s4, a2
                  csrrc        t2, 0x340, s1
                  csrrsi       s10, 0x340, 0
                  blt          s8, s10, 2283f
2282:             addiw        gp, s1, -604
2283:             slliw        sp, t2, 1
                  c.mv         s2, s3
                  or           s3, ra, s10
                  c.addiw      t2, -1
                  beq          s9, t5, 2288f
2288:             c.srai       a5, 17
                  c.nop
                  csrrci       sp, 0x340, 8
                  csrrsi       t0, 0x340, 27
                  srliw        t0, a1, 19
                  divu         s6, t2, s5
                  and          s8, s2, t6
                  c.sub        a1, a3
                  csrrci       s5, 0x340, 24
                  fence.i
                  mulh         a1, t6, t2
                  c.addi16sp   sp, 288
                  csrrci       a3, 0x340, 0
                  fence
                  csrrw        s8, 0x340, s6
                  c.or         a5, a3
                  xori         s7, a0, -573
                  c.bnez       a1, 2315f
                  srlw         tp, a1, t2
                  fence.i
                  slt          ra, tp, s2
                  sllw         a1, a0, s9
                  blt          s10, s4, 2315f
                  c.addi16sp   sp, -16
                  div          a3, t6, a6
                  c.slli       a1, 9
                  .4byte 0x00100073 # ebreak
2315:             ori          a3, s2, 930
                  remw         s8, s11, s8
                  slti         t3, t3, 1884
                  srlw         s4, a4, a6
                  c.mv         s3, a0
                  slti         t2, s0, 574
                  xori         a6, t6, 755
                  remu         t1, gp, s1
                  srl          t1, s3, t5
                  c.li         gp, 13
                  c.addi4spn   a0, sp, 336
                  remu         ra, a2, s0
                  remu         a4, t6, t1
                  c.addi16sp   sp, -16
                  blt          s1, s0, 2344f
                  srlw         a7, s10, s11
                  mulhu        s2, s0, gp
                  c.add        sp, s0
                  slt          sp, s3, t1
                  or           sp, t0, a0
                  c.addiw      s9, -1
                  c.addi       t2, 10
                  srliw        a6, a0, 5
                  slt          t2, t1, s5
                  c.subw       s0, a5
                  c.xor        a0, a4
                  remuw        t0, s8, zero
                  mulh         s2, s3, a4
                  c.lui        t4, 27
2344:             fence
                  csrrci       a1, 0x340, 23
                  c.slli       t0, 8
                  c.addi16sp   sp, -16
                  bgeu         t4, tp, 2353f
                  rem          s9, t6, a0
                  c.mv         t3, a4
                  rem          s10, sp, s2
                  slli         a0, t0, 44
2353:             srliw        a7, a1, 21
                  csrrsi       a2, 0x340, 0
                  sub          s4, sp, s5
                  c.srli       a3, 23
                  c.and        s0, a0
                  c.srai       a0, 13
                  bge          s4, a3, 2372f
                  c.sub        a1, a5
                  c.addw       s0, a3
                  add          t4, t2, s9
                  c.addi16sp   sp, 288
                  c.add        s2, a0
                  c.mv         s9, a3
                  blt          s8, a5, 2373f
                  .4byte 0x00100073 # ebreak
                  sra          a0, a3, s1
                  div          s8, ra, t6
                  slliw        s2, sp, 25
                  c.bnez       a0, 2372f
2372:             c.or         a3, a1
2373:             addw         s4, s2, ra
                  slliw        a7, a0, 18
                  csrrsi       t0, 0x340, 0
                  andi         s5, a1, -1326
                  andi         t5, s2, -801
                  srli         s10, zero, 57
                  c.sub        a1, s1
                  remuw        s0, s8, t2
                  c.nop
                  slti         sp, s3, 1370
                  bne          t5, a1, 2394f
                  sll          s0, ra, s9
                  div          t1, a4, s3
                  mulh         zero, s9, t0
                  fence
                  srai         s6, s11, 59
                  c.add        t2, a2
                  csrrs        s3, 0x340, a1
                  mulhsu       s2, a0, a6
                  bne          t5, s2, 2412f
                  srli         s8, s10, 28
2394:             bge          a0, t6, 2405f
                  c.slli       t2, 14
                  c.srli       a5, 7
                  c.lui        t2, 15
                  srlw         t4, zero, s7
                  bne          a7, a7, 2414f
                  andi         a3, s8, 1650
                  csrrsi       t5, 0x340, 0
                  c.srai       a0, 31
                  divuw        a7, t3, a2
                  auipc        s5, 506630
2405:             c.addi16sp   sp, 208
                  c.subw       a1, a1
                  sll          zero, s2, t0
                  c.addi4spn   a1, sp, 784
                  c.addiw      t3, -1
                  addi         a5, a1, -2006
                  fence
2412:             c.addiw      t3, 3
                  srli         s9, a4, 0
2414:             sub          t3, s0, t5
                  divuw        a1, t4, s4
                  sltiu        s2, t6, 123
                  sll          zero, tp, gp
                  csrrwi       s9, 0x340, 7
                  or           sp, a6, s11
                  c.nop
                  c.addi       sp, 30
                  auipc        ra, 706198
                  srai         a4, a6, 30
                  auipc        t4, 198249
                  divw         s0, a3, t4
                  sll          s2, zero, s7
                  and          s0, s11, s8
                  csrrc        s10, 0x340, s5
                  c.bnez       a1, 2449f
                  addiw        a7, s10, -2019
                  c.lui        t1, 19
                  slt          s2, tp, zero
                  auipc        t0, 293045
                  sub          a4, a6, t4
                  c.subw       a0, a4
                  blt          t0, s10, 2451f
                  auipc        t1, 545290
                  sltiu        a6, s2, 7
                  sltiu        s4, t0, 1297
                  c.sub        a3, a3
                  c.andi       s0, -1
                  rem          a1, s9, t3
                  c.nop
                  sllw         s2, s10, tp
                  .4byte 0x00100073 # ebreak
                  ori          t2, a6, 1845
                  mulw         t2, gp, t2
                  slt          s5, a1, s3
2449:             slli         tp, s5, 18
                  andi         s0, s1, -1733
2451:             slli         t2, a0, 20
                  c.addiw      s10, -1
                  c.subw       a2, a2
                  c.addw       a1, s1
                  addw         s10, s11, t6
                  csrrci       s8, 0x340, 0
                  or           s0, zero, s1
                  csrrw        s10, 0x340, t1
                  c.beqz       a4, 2468f
                  c.addi4spn   a0, sp, 368
                  csrrci       ra, 0x340, 7
                  auipc        s2, 186981
                  c.andi       s0, 2
                  c.bnez       a1, 2483f
                  c.addi4spn   a2, sp, 896
                  remw         s8, t6, s3
                  div          a4, a7, a5
2468:             subw         t0, s4, gp
                  add          a4, t0, t4
                  c.addi       s9, -1
                  mulhsu       a3, a4, s0
                  c.subw       a5, a3
                  mulhu        a4, t1, s3
                  nop
                  mulhu        s4, t5, s11
                  fence.i
                  remu         sp, ra, s6
                  mulhsu       t3, t6, t3
                  c.nop
                  .4byte 0x00100073 # ebreak
                  addiw        s9, a1, 1308
                  srl          s7, s11, s10
2483:             c.subw       s0, s1
                  bne          a1, s0, 2496f
                  c.beqz       s0, 2499f
                  remuw        s4, s4, a1
                  srai         a6, s7, 41
                  bgeu         t5, s2, 2508f
                  csrrci       a0, 0x340, 0
                  remw         a6, s10, s4
                  xor          s2, ra, t0
                  c.sub        s0, a4
                  c.addi4spn   a5, sp, 336
                  c.addw       s0, a1
                  c.li         s7, 10
2496:             csrrs        sp, 0x340, s3
                  xor          s3, s8, t2
                  ori          a2, s4, -1620
2499:             beq          t4, a7, 2500f
2500:             c.sub        a4, a0
                  c.and        a1, a1
                  sraw         a5, s6, t6
                  sraw         t5, a0, s0
                  sltiu        t4, t1, 1968
                  bltu         a3, t1, 2507f
                  c.lui        a7, 25
2507:             slti         t5, s3, -1271
2508:             c.li         gp, 7
                  slti         a1, s3, 735
                  auipc        t1, 111364
                  nop
                  c.slli       s0, 17
                  bgeu         a1, a1, 2533f
                  c.addi4spn   a5, sp, 384
                  c.beqz       a5, 2530f
                  divuw        a1, sp, s4
                  csrrci       s2, 0x340, 0
                  srli         sp, a0, 38
                  c.slli       a4, 10
                  addiw        s9, s10, 1479
                  sraw         s2, t4, s11
                  divuw        s10, t0, a7
                  nop
                  auipc        a1, 48286
                  fence
                  lui          tp, 85265
                  c.xor        a5, a1
                  c.and        a3, s0
                  divuw        gp, s8, a4
2530:             bge          a2, t4, 2541f
                  mulh         sp, ra, zero
                  c.addiw      s9, 29
2533:             lui          t5, 1021405
                  add          t1, s4, s3
                  remw         t0, ra, s3
                  c.addi       t2, 26
                  csrrw        a4, 0x340, a0
                  srai         s9, s2, 45
                  bltu         t3, s9, 2549f
                  sra          s6, a6, s7
2541:             div          zero, s6, s3
                  c.li         s8, 1
                  andi         s10, ra, -1130
                  c.addi       a7, -1
                  srliw        sp, t0, 7
                  c.li         a3, 2
                  fence.i
                  srai         s7, sp, 49
2549:             auipc        t0, 638467
                  srlw         t3, s7, a7
                  mulhu        t2, a1, a3
                  addiw        s5, gp, -1048
                  srli         a1, t1, 11
                  bltu         s10, a1, 2569f
                  slti         s6, s3, 1480
                  sraw         zero, a7, t2
                  c.xor        a2, s1
                  xor          a4, zero, ra
                  fence.i
                  beq          t4, s1, 2565f
                  or           s6, a0, a3
                  ori          a2, t3, 1336
                  slli         sp, s2, 36
                  andi         s5, s9, -906
2565:             rem          s5, s0, gp
                  fence
                  c.slli       a4, 26
                  mulh         ra, s7, s3
2569:             c.or         a0, a2
                  bne          a2, s7, 2582f
                  ori          t2, gp, -832
                  c.ebreak;c.nop;
                  .4byte 0x00100073 # ebreak
                  c.andi       a2, 31
                  c.sub        a3, a2
                  .4byte 0x00100073 # ebreak
                  sraw         s4, s2, gp
                  slt          zero, s0, s10
                  auipc        a0, 566008
                  xori         a2, s9, 1352
                  srli         s8, a4, 35
2582:             ori          sp, s10, -98
                  c.ebreak;c.nop;
                  remw         a4, a1, s10
                  beq          s8, t4, 2592f
                  fence.i
                  ori          s7, s8, 342
                  c.mv         a6, ra
                  c.mv         s9, s5
                  csrrci       a1, 0x340, 0
                  mul          t2, t4, s5
2592:             c.srli       s0, 17
                  sraiw        a7, t6, 11
                  or           a6, a1, t3
                  srli         zero, ra, 40
                  remu         a2, a3, a7
                  c.ebreak;c.nop;
                  srai         a4, a6, 13
                  remu         a2, s2, s11
                  sllw         a0, tp, t3
                  fence.i
                  sltiu        t1, a5, -813
                  rem          zero, a5, gp
                  c.addi16sp   sp, 176
                  beq          s9, t1, 2625f
                  c.srai       a2, 4
                  c.addi       t1, 17
                  mul          a5, a2, a3
                  sltiu        s10, a3, -1627
                  c.andi       a3, 8
                  c.addw       a2, s0
                  andi         sp, t1, -1437
                  and          t5, s4, a7
                  andi         t5, s6, -1218
                  csrrc        zero, 0x340, t3
                  sltu         t1, t2, s8
                  c.addw       a2, a1
                  csrrci       a4, 0x340, 8
                  andi         a4, t4, 1179
                  mulhu        s0, t5, t3
                  div          a1, a6, a5
                  slliw        a5, s6, 24
                  csrrwi       a2, 0x340, 10
                  srl          tp, t1, s5
2625:             fence
                  c.mv         a1, t3
                  bgeu         s11, a4, 2638f
                  fence.i
                  mulh         zero, s3, t4
                  srli         a2, s8, 27
                  bgeu         a2, a5, 2632f
2632:             c.subw       a3, a2
                  c.addi4spn   a0, sp, 640
                  srliw        a0, gp, 0
                  sraw         s2, t6, t5
                  c.and        a1, s0
                  c.lui        t0, 31
2638:             addi         a0, s6, -1335
                  bltu         s5, a4, 2649f
                  nop
                  lui          s2, 453800
                  fence.i
                  add          t5, s7, s2
                  csrrwi       s4, 0x340, 6
                  c.bnez       a3, 2664f
                  xor          s5, s7, a6
                  nop
                  c.ebreak;c.nop;
2649:             bltu         a1, s8, 2657f
                  lui          s4, 998383
                  rem          a7, t5, a4
                  lui          a1, 1009794
                  srlw         s6, s3, s11
                  c.subw       a3, a3
                  sllw         gp, tp, s8
                  ori          s0, t1, -1482
2657:             beq          s9, ra, 2669f
                  sltiu        a4, a5, -1997
                  c.and        a2, s0
                  sltu         a3, s9, a2
                  remuw        ra, a1, s3
                  rem          s5, a5, s0
                  c.sub        a3, a0
2664:             ori          a4, s5, -1627
                  c.addi16sp   sp, 176
                  mulhsu       t2, t3, s6
                  srl          zero, a0, s9
                  andi         a0, tp, -1103
2669:             sllw         t2, a0, s4
                  c.add        ra, s2
                  nop
                  .4byte 0x00100073 # ebreak
                  c.bnez       a4, 2693f
                  xor          t4, a4, a7
                  .4byte 0x00100073 # ebreak
                  bgeu         a5, s4, 2685f
                  c.addw       a0, s1
                  csrrsi       s2, 0x340, 31
                  c.addiw      s9, 14
                  sraiw        a0, sp, 6
                  csrrw        tp, 0x340, t2
                  mulhu        a6, s9, a1
                  srl          t5, gp, s4
                  c.srai       s0, 9
2685:             c.xor        a1, a4
                  c.addiw      s3, 21
                  remuw        t2, t3, s6
                  rem          s7, t3, t4
                  c.bnez       a3, 2703f
                  div          sp, t2, a4
                  c.andi       a0, -1
                  c.srai       a2, 14
2693:             srlw         t1, a2, a7
                  mulw         a7, ra, a7
                  remuw        a4, a3, t3
                  sub          s7, s10, s6
                  mulw         a0, gp, s4
                  addi         s0, sp, -220
                  mulhsu       zero, a4, t4
                  c.and        s0, a5
                  lui          s5, 908140
                  c.addi4spn   a2, sp, 1008
2703:             slli         a1, t2, 2
                  addi         gp, zero, -10 #init loop 1 counter
                  srl          tp, s4, a2
                  addw         s4, s3, gp
                  sub          a5, ra, t3
                  c.addi4spn   a0, sp, 560
                  csrrs        a2, 0x340, t6
                  addi         t0, a2, -691
                  remuw        a1, s2, zero
                  subw         tp, a4, t3
                  ori          s8, t4, 261
                  sraw         a2, s1, zero
                  addi         s10, zero, -20 #init loop 1 limit
                  divw         a6, s4, t5
sub_1_88_1_t:     c.addi       t0, -1
                  addi         gp, gp, -2 #update loop 1 counter
                  mulhsu       a6, s2, s0
                  addi         t2, zero, 2 #init loop 0 counter
                  sub          a6, a4, a3
                  addi         s5, zero, 11 #init loop 0 limit
                  sraiw        t0, s2, 3
sub_1_88_0_t:     remuw        s8, gp, s7
                  c.subw       a5, s1
                  addi         t2, t2, 9 #update loop 0 counter
                  c.mv         t4, s5
                  c.addi       s2, -1
                  auipc        s9, 329365
                  fence.i
                  c.srai       s0, 19
                  bne          t2, s5, sub_1_88_0_t #branch for loop 0
                  bne          gp, s10, sub_1_88_1_t #branch for loop 1
                  auipc        s9, 785108
                  divw         s4, a3, t6
                  subw         tp, zero, t3
                  sltu         gp, zero, a1
                  c.mv         ra, a7
                  sra          ra, s2, zero
                  csrrsi       a1, 0x340, 6
                  c.beqz       a3, 2730f
                  addw         zero, s7, sp
                  xor          zero, s7, s3
                  xori         a6, s5, -1733
                  mulw         gp, sp, s10
                  fence.i
                  remu         t1, t6, s9
                  or           a0, t1, a3
                  srlw         a7, a2, sp
                  c.bnez       a1, 2720f
2720:             .4byte 0x00100073 # ebreak
                  remw         sp, t3, s9
                  beq          s1, t2, 2735f
                  or           tp, a3, t5
                  c.subw       a2, a5
                  srlw         s2, zero, s3
                  beq          gp, a4, 2727f
2727:             fence.i
                  c.lui        s10, 30
                  nop
2730:             add          t2, a4, t2
                  c.beqz       a3, 2733f
                  nop
2733:             c.li         s6, -1
                  sllw         a3, s3, t2
2735:             mul          t3, zero, s1
                  c.sub        a5, a5
                  c.sub        a1, s0
                  la           t4, region_0+22 #start riscv_hazard_instr_stream_12
                  mulw         tp, a0, a3
                  lh           a0, -6(t4)
                  addw         s3, a0, a6
                  srliw        a6, a0, 1
                  remu         t1, a3, a6
                  c.srai       a3, 3
                  lb           a6, -11(t4)
                  fence.i
                  lbu          a3, 13(t4)
                  xor          a6, s3, a0
                  sb           t1, 8(t4)
                  div          a0, a3, a0
                  lbu          a3, 7(t4)
                  lh           tp, 14(t4)
                  divuw        a3, tp, a0
                  lb           tp, 8(t4)
                  lbu          a6, 9(t4)
                  sb           a3, -1(t4)
                  mul          a3, a6, t1
                  mulhsu       tp, a0, tp
                  lb           tp, 11(t4)
                  c.addw       a0, a0
                  lbu          a6, -16(t4)
                  lh           a6, 4(t4)
                  lbu          a6, -15(t4)
                  lb           tp, 16(t4)
                  sb           t1, 15(t4)
                  lbu          a0, 3(t4)
                  sd           t1, 2(t4)
                  remuw        s3, t1, t1
                  c.or         a0, a3
                  sb           a0, -8(t4)
                  sh           a0, -14(t4)
                  lh           t1, 14(t4)
                  c.slli       a6, 18
                  sb           s3, -5(t4)
                  remu         a0, a6, tp
                  sd           s3, 2(t4)
                  addw         a6, t1, a3
                  mulw         a3, s3, s3
                  sltiu        s3, t1, -1278
                  sll          tp, a6, a6
                  lb           a0, 7(t4)
                  sb           a3, -10(t4)
                  c.srli       a0, 1
                  c.slli       a6, 13
                  srl          a0, a6, s3
                  lh           a3, -8(t4)
                  lb           t1, -13(t4)
                  lb           a6, -3(t4)
                  remw         tp, tp, s3
                  lb           a6, -11(t4) #end riscv_hazard_instr_stream_12
                  c.addi16sp   sp, 128
                  remuw        a4, t5, ra
                  slli         a3, ra, 5
                  sub          t4, a1, tp
                  remw         tp, s4, s4
                  .4byte 0x00100073 # ebreak
                  xori         gp, a6, 416
                  slli         a6, t4, 32
                  sraiw        a7, s10, 16
                  and          a0, a1, tp
                  slt          s9, a0, a7
                  ori          a2, a0, 1111
                  xor          a7, s11, s2
                  slliw        a4, t1, 11
                  srai         sp, t1, 5
                  csrrwi       t1, 0x340, 26
                  subw         sp, a0, s8
                  csrrci       s6, 0x340, 0
                  c.addw       a3, a5
                  csrrwi       t5, 0x340, 18
                  remw         t3, sp, s4
                  mulhsu       s2, a5, a5
                  sub          ra, a3, t2
                  c.or         a5, a0
                  sll          tp, s10, s10
                  bgeu         t5, a5, 2765f
                  sltu         s6, s10, tp
2765:             sub          a3, t0, a0
                  sra          s7, t4, s8
                  remw         s3, s8, t0
                  lui          s0, 523953
                  c.li         a3, 10
                  c.lui        a6, 30
                  bne          t0, a2, 2791f
                  slliw        t0, a7, 5
                  fence.i
                  addi         t2, s6, 1049
                  bltu         s0, gp, 2786f
                  csrrci       s4, 0x340, 0
                  mulh         s9, tp, t1
                  bltu         s0, t6, 2779f
2779:             auipc        t2, 217886
                  c.andi       a5, -1
                  mulhsu       a4, a7, t1
                  c.xor        a5, a1
                  add          ra, zero, t2
                  subw         a2, t4, a7
                  and          a5, s8, a6
2786:             c.subw       a3, a4
                  mulw         a5, a0, a0
                  c.addw       a0, a0
                  c.and        a2, a4
                  auipc        t2, 362702
2791:             fence.i
                  c.nop
                  c.subw       a3, s1
                  sll          a1, s8, a4
                  addiw        s3, s5, 1105
                  c.slli       a7, 17
                  div          gp, t4, a3
                  c.nop
                  csrrwi       zero, 0x340, 11
                  c.srli       a3, 13
                  beq          ra, t6, 2809f
                  csrrs        a3, 0x340, s1
                  c.bnez       a0, 2818f
                  c.beqz       a3, 2811f
                  srai         s3, t1, 32
                  c.beqz       a4, 2811f
                  srai         t4, tp, 40
                  srlw         s7, ra, a2
2809:             c.and        a1, a0
                  mulhsu       s3, a7, t3
2811:             bne          a4, t5, 2816f
                  sltiu        zero, a1, 1185
                  andi         s5, t4, 1088
                  c.sub        a0, a5
                  c.bnez       s0, 2825f
2816:             srai         ra, s3, 31
                  remu         t2, s9, a4
2818:             c.lui        s4, 6
                  la           t0, region_1+783 #start load_store_instr_stream_2
                  lbu          s4, -650(t0)
                  lh           gp, 1121(t0)
                  la           s3, region_1+653 #start load_store_instr_stream_1
                  sh           a3, -741(t0)
                  la           a5, region_1+1058 #start load_store_instr_stream_0
                  lbu          a2, -470(t0)
                  lbu          s6, -408(t0)
                  lb           s10, 244(s3)
                  sw           a7, 94(a5)
                  lb           zero, -772(a5)
                  sw           sp, -635(t0)
                  lbu          sp, 6(s3)
                  lbu          s10, 90(s3)
                  lh           t3, 624(a5)
                  lw           sp, 125(t0)
                  lbu          s10, 152(s3)
                  lb           t4, 396(t0)
                  lbu          t4, 819(a5)
                  lw           a3, 99(s3)
                  sb           s4, -230(s3) #end load_store_instr_stream_1
                  sb           s1, 517(t0)
                  sb           s6, -1023(a5)
                  sd           a1, -599(t0) #end load_store_instr_stream_2
                  lbu          s8, 937(a5) #end load_store_instr_stream_0
                  c.andi       a4, -1
                  c.sub        a1, a5
                  c.mv         s4, a1
                  csrrc        s8, 0x340, s7
                  .4byte 0x00100073 # ebreak
                  nop
2825:             c.addi4spn   s0, sp, 192
                  remuw        a5, s2, tp
                  c.lui        t4, 1
                  beq          t3, a7, 2843f
                  blt          s5, a5, 2838f
                  add          sp, s8, s2
                  divuw        zero, a0, a7
                  mul          sp, a7, s11
                  bltu         a4, tp, 2852f
                  xori         t4, s10, -556
                  c.srai       a0, 17
                  andi         sp, a2, 1124
                  csrrw        s0, 0x340, t3
2838:             beq          a1, a5, 2852f
                  lui          t0, 927155
                  c.nop
                  addiw        s0, tp, 1047
                  c.xor        s0, a2
2843:             c.or         a1, s1
                  andi         a2, zero, -1460
                  srl          t4, t4, s0
                  addi         a3, a5, 377
                  mulh         s3, sp, a0
                  c.andi       a0, 26
                  c.mv         t4, s1
                  remu         a6, s8, s1
                  slt          s8, s5, a2
2852:             remuw        s2, a0, s6
                  mulh         s5, s8, a7
                  sllw         s2, zero, a6
                  andi         sp, s6, -360
                  c.addi16sp   sp, -16
                  csrrsi       t4, 0x340, 0
                  fence.i
                  c.srai       a2, 29
                  c.or         a3, a3
                  divw         t3, gp, gp
                  c.slli       s0, 26
                  remu         s7, t5, a6
                  slli         t2, s1, 26
                  srl          s10, t5, t6
                  srai         gp, a1, 52
                  remu         a3, gp, t4
                  c.li         a6, -1
                  mulhu        t0, gp, a1
                  c.xor        a1, a4
                  blt          s10, t2, 2882f
                  sltiu        a7, a7, 1078
                  divw         t5, t5, t2
                  mulhsu       s2, t2, tp
                  sub          a3, a3, s10
                  c.slli       t1, 2
                  bne          ra, s11, 2897f
                  rem          s4, s8, t5
                  csrrci       s7, 0x340, 0
                  .4byte 0x00100073 # ebreak
                  csrrsi       a6, 0x340, 11
2882:             c.addi16sp   sp, 112
                  divu         t2, a4, a4
                  addiw        sp, a7, -1805
                  div          s6, s6, a2
                  remw         s4, t3, s9
                  csrrs        s7, 0x340, s1
                  csrrci       a4, 0x340, 0
                  mul          t5, s1, s4
                  sraiw        a7, s4, 30
                  sraw         s0, a5, zero
                  c.andi       a1, -1
                  c.addi       t5, 19
                  c.li         a7, -1
                  mulh         a5, s5, s6
                  c.addw       a2, a0
2897:             addw         a6, s3, t1
                  fence
                  nop
                  c.xor        a5, a4
                  csrrsi       t3, 0x340, 0
                  addiw        a1, a1, -324
                  lui          a4, 1046541
                  rem          sp, s4, s1
                  srlw         t0, s10, sp
                  addiw        gp, s10, 363
                  srli         tp, s11, 34
                  sllw         t4, s9, t0
                  c.beqz       a0, 2916f
                  c.addi4spn   a4, sp, 480
                  csrrwi       s10, 0x340, 24
                  c.sub        a3, a0
                  c.mv         t0, t0
                  sltu         s4, a5, a5
                  c.sub        a1, a5
2916:             ori          a3, t0, -132
                  sraiw        s3, t0, 12
                  sra          s0, s10, s7
                  andi         s2, a4, 1161
                  or           t1, s10, tp
                  slliw        t0, ra, 14
                  bltu         s2, s10, 2933f
                  c.addi       s10, -1
                  andi         t2, t1, 1572
                  srai         t2, s4, 62
                  srlw         s2, a3, a1
                  mulh         a6, s4, s2
                  bne          zero, s2, 2943f
                  remu         t1, t5, ra
                  subw         a3, sp, t0
                  csrrs        t4, 0x340, t0
                  c.andi       a2, 29
2933:             c.srai       a4, 27
                  bne          s8, t3, 2947f
                  auipc        s4, 293474
                  .4byte 0x00100073 # ebreak
                  divuw        a3, tp, sp
                  mulhsu       s2, t3, s7
                  c.addw       s0, a5
                  csrrs        a2, 0x340, s11
                  rem          s5, s3, zero
                  remw         a2, s2, ra
2943:             mulw         s6, a1, t6
                  c.addi16sp   sp, 224
                  ori          s2, s1, 79
                  c.subw       s0, a4
2947:             mulh         s4, s7, s7
                  divuw        s6, s6, zero
                  andi         gp, a7, 195
                  bgeu         s11, s10, 2951f
2951:             c.ebreak;c.nop;
                  divu         a2, a0, s0
                  mulhsu       t0, s5, s5
                  c.addi       a7, 19
                  subw         s4, t1, s10
                  lui          gp, 104992
                  and          s9, a0, s5
                  fence
                  and          s5, a2, a7
                  mulw         a5, s10, t3
                  bne          s8, s11, 2981f
                  csrrc        a0, 0x340, s5
                  c.subw       a3, a5
                  srliw        s4, t6, 4
                  c.andi       a1, 12
                  beq          s9, s6, 2967f
2967:             auipc        s8, 230057
                  bltu         s7, s0, 2983f
                  c.addi       sp, -1
                  bltu         ra, gp, 2978f
                  xori         t3, a7, -1695
                  sll          gp, t1, zero
                  fence
                  c.srli       a5, 25
                  addi         t3, tp, -1609
                  sltu         s0, gp, s0
                  remu         s7, t6, s9
2978:             xori         s10, ra, 940
                  c.bnez       a0, 2991f
                  sllw         a5, s6, s1
2981:             srliw        tp, a5, 24
                  div          ra, t6, s1
2983:             c.srli       a1, 6
                  c.xor        s0, a1
                  addw         s2, t4, tp
                  c.ebreak;c.nop;
                  xori         s9, s8, -419
                  c.sub        s0, a4
                  c.addi4spn   a1, sp, 1008
                  srlw         t3, t4, s9
2991:             mulhu        t1, t5, s8
                  c.bnez       a4, 3000f
                  srl          s5, tp, a2
                  srl          a1, t4, s8
                  fence
                  sraiw        ra, s7, 24
                  c.slli       a5, 17
                  mulhu        t2, s1, t2
                  slti         s7, s6, -1383
3000:             fence
                  c.li         a4, -1
                  subw         a6, t1, sp
                  mulhsu       a2, s10, t0
                  c.beqz       a1, 3014f
                  c.addi       tp, -1
                  divw         a0, t2, ra
                  bge          s8, sp, 3008f
3008:             .4byte 0x00100073 # ebreak
                  c.srai       a5, 10
                  sll          t3, s7, s10
                  blt          zero, a6, 3016f
                  andi         t3, s5, 1594
                  .4byte 0x00100073 # ebreak
3014:             srlw         a2, gp, t1
                  csrrwi       t3, 0x340, 25
3016:             csrrc        t0, 0x340, s7
                  c.ebreak;c.nop;
                  c.addi       ra, 18
                  c.li         tp, 11
                  csrrci       a6, 0x340, 29
                  xor          t2, tp, s9
                  ori          s4, s6, -1461
                  remu         gp, a5, a5
                  .4byte 0x00100073 # ebreak
                  c.li         t3, -1
                  sltu         s9, gp, s1
                  csrrc        s0, 0x340, a0
                  srlw         zero, a6, s1
                  beq          t3, t2, 3049f
                  csrrc        a7, 0x340, s1
                  srl          a3, t6, s4
                  fence
                  mulw         t1, s4, a1
                  c.ebreak;c.nop;
                  c.and        a0, a3
                  csrrsi       a5, 0x340, 0
                  sltiu        s0, s4, 776
                  c.addiw      t1, -1
                  c.addiw      t0, -1
                  addiw        s3, t5, -1288
                  slti         gp, a6, 1844
                  c.ebreak;c.nop;
                  c.bnez       a0, 3063f
                  c.sub        a0, a1
                  csrrci       a2, 0x340, 0
                  srai         s3, a6, 32
                  divu         sp, a5, tp
                  c.nop
3049:             slliw        a3, a4, 6
                  fence.i
                  sltiu        s6, ra, -1012
                  csrrc        s5, 0x340, t5
                  c.nop
                  add          tp, a6, s7
                  divuw        t4, t0, gp
                  slli         t1, a0, 10
                  fence.i
                  srliw        a5, a7, 23
                  andi         s4, s3, -962
                  addiw        a3, zero, 18
                  bgeu         t1, t1, 3062f
3062:             divw         a6, s10, s3
3063:             c.addi4spn   a3, sp, 448
                  bne          t1, s1, 3066f
                  c.slli       a0, 17
3066:             mulhu        s4, s0, a5
                  andi         t4, s11, 180
                  auipc        t1, 472227
                  remw         s2, s7, t2
                  c.xor        a0, a2
                  addw         a3, a0, a0
                  mulw         t4, a7, s4
                  srl          s7, s8, t6
                  c.beqz       a4, 3086f
                  slti         t0, t3, -1299
                  c.srli       a4, 15
                  c.subw       a2, a4
                  srliw        t3, t5, 3
                  c.srai       a2, 7
                  c.addiw      t5, -1
                  and          s5, s5, sp
                  c.addi       s5, -1
                  c.addi16sp   sp, 64
                  mulh         t0, s10, a7
                  c.subw       a5, a5
3086:             divuw        a5, t5, a1
                  sra          s7, a5, t0
                  xori         gp, t6, 1523
                  csrrs        a6, 0x340, tp
                  remw         t3, t2, s4
                  slliw        a0, zero, 6
                  srliw        s4, a1, 24
                  slli         sp, sp, 4
                  c.or         a3, s1
                  slti         zero, s8, 558
                  c.addi       a1, 12
                  or           t3, s5, a6
                  slti         a0, s8, 694
                  mulw         t4, a4, a7
                  c.beqz       s0, 3111f
                  slliw        t4, t0, 10
                  divuw        ra, s3, s8
                  slti         a0, t0, 1154
                  divw         ra, sp, t2
                  c.nop
                  c.bnez       a5, 3108f
                  c.bnez       a3, 3114f
3108:             bgeu         gp, s7, 3120f
                  mulw         s4, s9, t1
                  fence
3111:             srli         a6, a0, 51
                  beq          s6, t2, 3132f
                  c.nop
3114:             bgeu         s8, t1, 3125f
                  srliw        s2, t6, 11
                  addiw        s3, s1, 453
                  rem          s10, s5, a7
                  remuw        a7, s8, tp
                  and          s6, t2, s9
3120:             c.addi       s2, -1
                  c.srai       a5, 7
                  srai         s3, zero, 26
                  addiw        s7, s3, 1833
                  lui          gp, 971161
3125:             mulh         s8, s3, a6
                  nop
                  c.addiw      a4, 31
                  ori          tp, ra, -1311
                  csrrci       a0, 0x340, 0
                  c.add        t2, t2
                  c.srli       a2, 12
3132:             sll          s8, zero, s1
                  bgeu         s4, sp, 3148f
                  c.ebreak;c.nop;
                  c.nop
                  c.andi       a0, -1
                  slti         s0, a3, 647
                  fence.i
                  rem          s3, t2, t1
                  c.ebreak;c.nop;
                  c.addw       a3, a3
                  addi         s6, a0, 1575
                  c.addi16sp   sp, -16
                  sra          s7, gp, t1
                  c.add        s9, a2
                  bge          s11, s9, 3147f
3147:             nop
3148:             c.srai       a2, 4
                  srliw        a4, a2, 22
                  c.lui        a5, 14
                  slli         gp, s3, 58
                  fence
                  c.li         t0, 12
                  c.srli       a3, 23
                  csrrwi       s5, 0x340, 27
                  c.addw       a0, a4
                  xor          t5, s9, t6
                  fence
                  c.or         a5, a1
                  c.sub        a5, s0
                  srai         tp, s4, 8
                  bne          t4, a7, 3164f
                  andi         a6, s1, -1185
3164:             csrrci       s2, 0x340, 28
                  sltiu        s0, s2, 1827
                  subw         a1, t5, s9
                  rem          t4, a6, s0
                  c.addi16sp   sp, 48
                  remw         t0, t1, s6
                  ori          a4, sp, 644
                  rem          tp, t1, zero
                  c.subw       a4, a1
                  c.addi4spn   a0, sp, 368
                  ori          s6, a3, -1398
                  sll          a3, s11, tp
                  add          t5, zero, t0
                  srlw         s8, s1, t5
                  remuw        zero, s7, t2
                  c.slli       s3, 7
                  sraw         t0, s9, s3
                  xori         t5, tp, 1130
                  c.xor        a1, a5
                  sub          a1, a6, a3
                  remu         gp, s7, t0
                  xori         t3, t4, 426
                  c.sub        a4, a0
                  ori          tp, t0, 1378
                  mulhsu       s0, gp, a7
                  bgeu         sp, sp, 3196f
                  c.addi       s7, -1
                  sltiu        s7, t3, -2027
                  c.or         a3, a1
                  srliw        t2, s4, 9
                  remw         a1, a6, s7
                  sltiu        s0, s6, 1647
3196:             subw         s5, a0, a3
                  remw         s10, s2, s3
                  slti         a7, s8, -1689
                  bge          zero, s0, 3214f
                  addw         t1, t2, s7
                  addiw        a5, gp, 681
                  bne          s11, s8, 3222f
                  srlw         s6, s9, ra
                  c.addi16sp   sp, 480
                  sllw         t2, s6, s7
                  mulhu        s10, s2, a3
                  c.addi4spn   s0, sp, 448
                  divuw        t3, s0, s5
                  or           t3, a5, s1
                  c.mv         t2, a3
                  mulhu        a7, s1, s11
                  addi         s3, tp, -1381
                  mulh         a5, t3, s5
3214:             c.or         a2, a4
                  c.sub        a1, s0
                  c.addw       a1, s1
                  c.li         a0, 18
                  remuw        s7, s3, s5
                  addi         a3, ra, 257
                  nop
                  remu         a2, t2, s7
3222:             xor          a1, a4, s5
                  div          s9, s4, a0
                  xori         gp, s5, -1306
                  sub          a0, s6, t4
                  c.addi16sp   sp, -16
                  addiw        a5, a7, 1227
                  srliw        a6, t0, 24
                  andi         t5, s10, 1130
                  auipc        t1, 346898
                  srai         a0, a5, 27
                  c.lui        s10, 6
                  sraiw        s9, t5, 18
                  and          t2, t4, t5
                  c.add        a7, s3
                  srlw         zero, t2, t4
                  c.ebreak;c.nop;
                  sllw         s3, t4, s6
                  csrrwi       t3, 0x340, 2
                  csrrwi       t1, 0x340, 5
                  divu         a5, s7, t4
                  sltu         s9, a6, gp
                  c.sub        a5, s1
                  c.li         a2, 11
                  c.srli       a5, 23
                  csrrsi       t3, 0x340, 26
                  xor          s8, s11, s3
                  sraiw        a1, a4, 21
                  c.lui        t4, 21
                  sra          t2, a3, s0
                  c.slli       a3, 27
                  andi         s0, s5, -1788
                  .4byte 0x00100073 # ebreak
                  or           tp, s11, s6
                  sltiu        s6, s11, -1693
                  srlw         sp, zero, t3
                  c.andi       a1, -1
                  c.beqz       a0, 3265f
                  sub          gp, s2, s2
                  bne          s6, s0, 3261f
3261:             addiw        t3, s0, -1087
                  sra          s3, ra, t2
                  lui          gp, 534906
                  c.slli       a1, 15
3265:             fence.i
                  csrrsi       s3, 0x340, 29
                  c.subw       a2, s0
                  bne          s10, a2, 3283f
                  srlw         s7, a0, t2
                  c.srai       a5, 10
                  divw         a1, gp, a2
                  nop
                  c.nop
                  c.xor        a0, a4
                  mul          s4, a0, s7
                  slt          t4, s0, a0
                  bne          a5, a2, 3285f
                  c.srai       s0, 14
                  fence
                  addi         a7, zero, 1818
                  c.addi4spn   s0, sp, 48
                  csrrwi       s0, 0x340, 5
3283:             remu         s10, t2, zero
                  c.slli       a0, 4
3285:             sraw         s9, a4, s2
                  c.add        t0, a7
                  bltu         t1, s0, 3295f
                  divw         t0, s6, t2
                  and          s5, s7, a1
                  csrrc        t0, 0x340, a7
                  divu         s3, s8, s2
                  fence
                  sra          t1, t3, t3
                  beq          s8, s8, 3305f
3295:             slti         t2, ra, 885
                  slti         s0, a3, 964
                  c.or         a0, a3
                  div          t2, sp, t5
                  c.subw       a4, s1
                  c.or         a0, a3
                  mulh         a4, s2, s10
                  slli         s3, a0, 9
                  csrrw        s3, 0x340, t6
                  and          s6, a1, s1
3305:             divw         s9, t4, a7
                  c.lui        t3, 8
                  bne          t6, ra, 3327f
                  csrrs        s8, 0x340, t0
                  bltu         t3, a1, 3314f
                  c.slli       a2, 6
                  srai         s10, a4, 61
                  c.beqz       a2, 3313f
3313:             remu         s5, a1, s8
3314:             c.addiw      sp, -1
                  c.slli       a6, 11
                  div          s3, a2, t0
                  and          s3, s2, t2
                  addi         tp, t2, -858
                  div          s4, s4, s8
                  c.bnez       a5, 3330f
                  sra          a2, a1, s8
                  sllw         s2, zero, a4
                  bge          gp, s6, 3342f
                  remuw        t4, t2, s10
                  c.lui        a3, 26
                  sra          s4, a0, s0
3327:             sraiw        a3, s7, 30
                  c.add        a6, t5
                  c.addiw      s3, 5
3330:             srai         gp, s10, 15
                  rem          s10, sp, a2
                  subw         s8, t6, ra
                  slliw        tp, a5, 10
                  bge          s10, s6, 3343f
                  divu         s4, s8, a4
                  blt          sp, s1, 3338f
                  c.lui        tp, 9
3338:             srlw         a0, t5, t4
                  nop
                  sll          a2, s3, sp
                  csrrsi       a2, 0x340, 1
3342:             mulh         ra, a2, s0
3343:             c.addw       a0, a1
                  slt          s2, a6, s0
                  c.add        s4, gp
                  sraiw        s6, s7, 6
                  srliw        s2, s9, 29
                  sllw         s2, s7, t2
                  divu         zero, s2, s3
                  subw         s10, s8, t6
                  sraiw        s7, s8, 5
                  lui          zero, 65672
                  c.srai       a2, 21
                  slti         s4, a7, 1395
                  srai         tp, s3, 27
                  remw         s7, zero, a6
                  andi         zero, a6, 233
                  c.or         a4, a4
                  c.srai       a1, 11
                  or           t1, a1, tp
                  fence
                  mul          s3, a5, s9
                  ori          s10, a5, 1084
                  c.addi4spn   a5, sp, 736
                  c.ebreak;c.nop;
                  subw         t2, s11, a3
                  mulh         tp, a0, s9
                  c.xor        a2, a1
                  sll          a5, s8, ra
                  divu         a3, tp, t5
                  csrrs        t2, 0x340, sp
                  csrrci       s7, 0x340, 0
                  c.beqz       a0, 3374f
3374:             c.add        a7, t1
                  srl          s5, tp, s3
                  mulhu        sp, s7, a6
                  addi         s7, s4, -777
                  srliw        a2, s4, 4
                  c.bnez       a3, 3389f
                  addiw        s4, t2, -1908
                  ori          sp, t0, -1411
                  mul          s2, a3, t5
                  slt          a2, a2, s4
                  csrrwi       s4, 0x340, 5
                  sltiu        t4, sp, -452
                  c.xor        s0, a3
                  slli         a7, t1, 5
                  addw         a6, s3, tp
3389:             .4byte 0x00100073 # ebreak
                  bne          a5, zero, 3401f
                  c.sub        s0, a0
                  mulh         tp, s6, a6
                  sllw         t2, s11, s3
                  ori          t3, a4, 1225
                  slt          t4, a6, tp
                  sraw         s9, s4, t4
                  lui          s5, 554202
                  div          s0, s7, t6
                  divuw        zero, s8, a1
                  xor          a6, t5, t4
3401:             c.bnez       a3, 3413f
                  csrrci       a4, 0x340, 0
                  add          s7, t2, t5
                  slt          t1, a0, ra
                  srlw         a5, s6, s3
                  c.andi       a0, -1
                  c.beqz       s0, 3420f
                  addi         t4, s9, -182
                  xori         s0, t6, 200
                  sra          a0, t6, a1
                  remuw        s5, zero, s0
                  lui          a1, 722075
3413:             c.and        a1, a3
                  c.addw       a2, a5
                  c.and        s0, a3
                  fence
                  bge          ra, zero, 3422f
                  addi         a1, s2, 1206
                  subw         a7, a4, s4
3420:             divu         s8, t1, a6
                  csrrw        t0, 0x340, s5
3422:             rem          sp, tp, zero
                  c.ebreak;c.nop;
                  div          a1, a5, s0
                  bgeu         a5, s2, 3445f
                  c.nop
                  srliw        a5, s2, 8
                  div          a2, sp, t2
                  sra          t4, ra, t5
                  fence.i
                  bge          t4, s7, 3445f
                  c.addiw      t2, 4
                  mulw         s7, sp, s4
                  csrrsi       s8, 0x340, 17
                  sraiw        a4, s0, 22
                  fence.i
                  c.nop
                  c.or         s0, a3
                  mulhu        t1, gp, tp
                  srl          a4, s7, a0
                  srliw        t0, s2, 16
                  or           sp, a3, s6
                  blt          s5, t3, 3455f
                  bltu         s6, s5, 3453f
3445:             bge          tp, t3, 3456f
                  ori          t0, a0, 227
                  xor          a3, ra, a7
                  mulh         t4, s10, a6
                  auipc        s2, 984503
                  c.addiw      s3, -1
                  c.li         a6, 17
                  csrrci       a5, 0x340, 11
3453:             remu         t3, t0, s10
                  srl          s9, t0, s7
3455:             sll          t2, tp, tp
3456:             bne          a1, a0, 3467f
                  add          s7, s4, t5
                  mulhu        ra, s6, a2
                  sltiu        s10, s11, 563
                  slt          a3, s2, s7
                  subw         s5, s9, s0
                  csrrc        a6, 0x340, t3
                  srli         zero, s7, 12
                  .4byte 0x00100073 # ebreak
                  mulw         a2, s11, s8
                  sub          t5, a3, t3
3467:             remw         t5, a4, a0
                  mulh         s5, a2, sp
                  subw         s0, a1, s3
                  c.slli       t2, 28
                  c.andi       s0, -1
                  c.nop
                  c.addi16sp   sp, 16
                  srai         t4, s5, 24
                  sraw         a0, a5, ra
                  mulhu        a4, t2, a2
                  c.srli       a0, 23
                  remuw        s9, a7, a0
                  c.andi       a2, 1
                  ori          s4, s8, -1541
                  andi         a4, t3, 1826
                  c.addi4spn   a4, sp, 80
                  mulhu        t0, s3, a4
                  csrrs        s6, 0x340, a7
                  csrrci       a0, 0x340, 0
                  auipc        s0, 653349
                  csrrsi       sp, 0x340, 22
                  xori         t0, s11, -771
                  divuw        zero, s11, zero
                  remw         a6, t0, t0
                  srliw        t1, ra, 10
                  xor          a1, a1, a5
                  add          s0, s7, a2
                  c.li         s3, -1
                  or           s0, s0, s2
                  addw         t1, s0, t0
                  c.addi4spn   a4, sp, 208
                  slti         t4, s2, 899
                  bgeu         a7, s1, 3506f
                  blt          a1, zero, 3501f
3501:             c.nop
                  bne          a6, a0, 3521f
                  addiw        sp, zero, -951
                  nop
                  c.addi       a0, 31
3506:             c.add        gp, t1
                  c.lui        t1, 9
                  andi         ra, t1, 1916
                  ori          s5, t6, -1216
                  mulhu        a1, s1, t6
                  c.subw       a0, a3
                  sra          t1, a6, sp
                  bne          a4, t5, 3521f
                  csrrc        s10, 0x340, t5
                  csrrs        s4, 0x340, a0
                  nop
                  c.addiw      ra, 16
                  mulhsu       a1, s2, t0
                  fence.i
                  or           gp, a6, s1
3521:             bne          s1, a6, 3533f
                  c.beqz       a4, 3524f
                  sltu         a2, a1, a1
3524:             .4byte 0x00100073 # ebreak
                  c.addi16sp   sp, 256
                  andi         s9, a2, 1833
                  beq          tp, ra, 3547f
                  add          s6, a1, t6
                  c.and        s0, a4
                  c.and        a4, a3
                  bge          a4, gp, 3551f
                  .4byte 0x00100073 # ebreak
3533:             c.addi16sp   sp, 480
                  c.subw       a4, a2
                  csrrs        a0, 0x340, a3
                  c.addw       a3, a1
                  c.xor        a3, a5
                  c.mv         a2, a7
                  c.addi16sp   sp, -16
                  remu         tp, s6, a1
                  mulw         a7, s5, s2
                  csrrc        ra, 0x340, s1
                  srlw         s8, ra, t3
                  .4byte 0x00100073 # ebreak
                  c.addw       a2, a3
                  sra          s8, s4, a7
3547:             andi         t0, t1, -1150
                  mulhu        t4, s0, s4
                  c.li         a5, 11
                  and          s8, a5, t3
3551:             slli         t0, t0, 0
                  c.sub        a5, a1
                  sllw         s3, s6, a0
                  add          a4, s4, tp
                  csrrwi       a6, 0x340, 10
                  csrrsi       ra, 0x340, 0
                  ori          a5, s10, -311
                  c.mv         a6, a7
                  addiw        s8, s5, -319
                  xori         sp, t3, -1066
                  nop
                  lui          zero, 125571
                  mulhu        s6, s0, s7
                  slt          s4, gp, s9
                  c.addw       a4, a0
                  mulhu        s3, sp, t6
                  remu         ra, s2, s8
                  c.or         a2, a5
                  srlw         s3, a5, a7
                  andi         s5, sp, 563
                  addi         t3, a5, -1628
                  srl          t0, t5, s7
                  bgeu         t5, s5, 3574f
3574:             bgeu         a4, s1, 3587f
                  remuw        zero, zero, s9
                  csrrwi       a5, 0x340, 1
                  remw         gp, t6, tp
                  mulhsu       s5, ra, t4
                  c.ebreak;c.nop;
                  c.and        a5, s1
                  c.or         a0, s0
                  sltiu        sp, a5, -846
                  csrrci       a5, 0x340, 0
                  divw         a3, s10, a2
                  c.srli       a4, 30
                  srai         t1, s5, 40
3587:             andi         s9, s3, 581
                  addiw        s5, a5, -396
                  divu         a3, tp, s5
                  remw         s10, a2, gp
                  lui          a5, 493495
                  fence
                  c.or         a0, a1
                  c.srai       a1, 12
                  mulhu        s2, a1, s11
                  bltu         ra, t3, 3611f
                  remw         t4, s6, s0
                  xori         sp, s10, 1498
                  addw         s8, t3, t4
                  or           a2, s7, s3
                  mul          s5, a0, s1
                  lui          a5, 76501
                  addi         s5, s8, -1648
                  csrrsi       a5, 0x340, 22
                  rem          a2, s6, a2
                  bne          gp, a2, 3607f
3607:             c.nop
                  srli         a0, s5, 20
                  c.add        s2, s0
                  csrrs        s0, 0x340, s1
3611:             sllw         a6, s9, s4
                  remuw        s2, s6, t5
                  ori          a5, a3, -1254
                  c.addi16sp   sp, 480
                  c.addi4spn   a4, sp, 832
                  bge          sp, a0, 3621f
                  csrrci       a4, 0x340, 0
                  c.subw       a2, a0
                  bge          a6, t6, 3626f
                  bgeu         t4, s4, 3625f
3621:             bne          t2, a1, 3641f
                  mulh         t2, a5, a6
                  c.bnez       a3, 3625f
                  mulh         s3, s11, s10
3625:             xor          s10, t2, a2
3626:             slti         a4, ra, -1202
                  c.addiw      s10, 7
                  slli         s7, t1, 50
                  c.subw       a5, s1
                  sltiu        a3, a6, -431
                  addiw        a7, s10, -447
                  c.li         a0, -1
                  bne          a6, s3, 3641f
                  divw         s4, t6, a4
                  c.bnez       a1, 3645f
                  .4byte 0x00100073 # ebreak
                  fence
                  lui          t3, 643211
                  div          a1, s3, tp
                  mulh         s7, a5, s6
3641:             slli         tp, s5, 60
                  subw         t0, a0, s1
                  nop
                  c.srai       a0, 21
3645:             slt          s2, s2, zero
                  c.slli       a0, 14
                  mul          zero, gp, a3
                  sllw         s6, s0, s0
                  mulw         s9, t1, t4
                  slti         a4, t1, 476
                  srai         t5, t3, 25
                  sra          a2, t3, s3
                  lui          tp, 5960
                  mulh         s5, t4, s2
                  csrrw        t1, 0x340, a4
                  mul          t5, t4, t6
                  c.addw       a1, a3
                  c.srai       a0, 22
                  c.bnez       a2, 3674f
                  srli         t5, a0, 49
                  sra          gp, a2, t1
                  srlw         tp, zero, a1
                  c.subw       a5, a0
                  c.addw       s0, a0
                  sltu         a5, s0, a7
                  addw         s6, a7, sp
                  c.sub        a1, s0
                  csrrs        ra, 0x340, s9
                  srliw        a3, s1, 26
                  .4byte 0x00100073 # ebreak
                  c.addiw      t4, -1
                  addiw        s9, t2, -654
                  subw         t1, ra, a4
3674:             csrrc        t3, 0x340, t4
                  srlw         t0, t3, s2
                  srlw         s7, s2, t4
                  csrrs        a6, 0x340, gp
                  c.add        t5, t4
                  c.addi16sp   sp, -16
                  c.xor        a0, s0
                  andi         a1, s9, -520
                  andi         t3, a5, -562
                  remuw        a5, t6, s2
                  andi         a1, t0, -60
                  beq          gp, s4, 3699f
                  bne          s5, a5, 3706f
                  xori         s9, gp, -1229
                  lui          a1, 174332
                  bne          a7, s10, 3690f
3690:             csrrci       s3, 0x340, 0
                  sraw         a7, s8, tp
                  sraw         t2, a0, s4
                  csrrsi       tp, 0x340, 12
                  xor          a3, sp, ra
                  slti         t4, a4, 1317
                  c.slli       s10, 26
                  slli         s6, a1, 0
                  addw         a3, s0, t1
3699:             c.addiw      t1, -1
                  rem          tp, s0, s0
                  slliw        a1, a2, 22
                  srl          t1, t4, a2
                  csrrw        t1, 0x340, zero
                  bltu         a2, s4, 3715f
                  c.addi4spn   a4, sp, 208
3706:             c.slli       a7, 29
                  sra          a2, a2, s7
                  bge          a0, s4, 3718f
                  srliw        ra, gp, 9
                  mulh         s3, zero, s6
                  c.xor        a3, a5
                  srliw        t1, s6, 23
                  sraiw        s0, s6, 21
                  sub          s0, t4, s0
3715:             mul          t2, t4, t4
                  bgeu         s0, s7, 3731f
                  sraiw        a6, s1, 29
3718:             fence.i
                  csrrci       t5, 0x340, 0
                  c.xor        a2, s1
                  auipc        t4, 1019534
                  remw         zero, s4, s11
                  csrrs        a6, 0x340, gp
                  c.and        a2, a3
                  srl          s4, s9, zero
                  sltu         s0, a2, zero
                  mulh         a6, s10, tp
                  slliw        t5, t2, 25
                  c.addiw      a1, -1
                  c.addw       a3, a3
3731:             mulh         ra, a4, tp
                  c.add        s0, a5
                  c.nop
                  rem          a1, a0, s8
                  blt          t4, t6, 3754f
                  rem          t4, s3, s4
                  remw         s8, s7, a7
                  slt          a0, t0, t2
                  c.add        a2, a5
                  rem          zero, s6, a3
                  sraw         s10, t4, s6
                  slt          s6, a1, a5
                  and          s3, t0, s2
                  c.xor        a4, a4
                  csrrs        s0, 0x340, gp
                  nop
                  nop
                  sll          ra, t0, gp
                  slti         s4, s6, 99
                  c.lui        s2, 30
                  srlw         sp, s6, s11
                  xori         s9, t2, -1632
                  add          a3, a0, a3
3754:             c.mv         t0, s8
                  addiw        t5, a5, -1288
                  addiw        t5, t6, -484
                  and          s3, a7, zero
                  c.nop
                  c.addi4spn   a4, sp, 384
                  mul          tp, a4, t2
                  fence.i
                  remuw        sp, s2, s5
                  slliw        s2, s10, 6
                  addiw        t5, s5, -813
                  xor          a5, zero, t4
                  sltu         ra, s8, t3
                  c.xor        a2, a1
                  c.li         a3, 1
                  blt          a6, a5, 3777f
                  c.mv         s6, s1
                  csrrc        s7, 0x340, s1
                  remw         t3, gp, a4
                  bgeu         t1, zero, 3784f
                  and          a7, a6, t1
                  mulhu        a5, s3, s7
                  c.srai       a2, 4
3777:             lui          s9, 231140
                  bltu         a5, s3, 3793f
                  lui          zero, 853418
                  sub          s2, s4, zero
                  ori          s3, s1, 63
                  beq          t1, a5, 3797f
                  srlw         s0, tp, t1
3784:             auipc        zero, 555113
                  bne          a7, a4, 3800f
                  divu         zero, sp, s3
                  srli         a0, s1, 45
                  remuw        s7, s4, tp
                  andi         tp, s5, 1164
                  sllw         s5, s2, t0
                  sra          t4, t4, t1
                  srliw        sp, a5, 1
3793:             addw         a2, s7, s5
                  remw         t2, t4, t6
                  slli         s8, s5, 19
                  c.subw       a5, a3
3797:             remu         a5, a0, a2
                  slti         a3, ra, -741
                  xori         t2, s8, 691
3800:             c.li         a3, -1
                  sll          a6, a6, a2
                  c.addi       a4, 16
                  sraw         s0, t5, s4
                  .4byte 0x00100073 # ebreak
                  .4byte 0x00100073 # ebreak
                  slt          s2, tp, tp
                  bne          gp, a3, 3816f
                  mul          t4, zero, tp
                  fence.i
                  add          a2, s2, s1
                  c.lui        s0, 18
                  c.lui        s7, 5
                  add          t3, t3, a0
                  c.addi       t0, -1
                  c.xor        s0, s0
3816:             sub          sp, s7, a7
                  fence
                  c.nop
                  sraw         a4, a2, s10
                  c.li         a2, -1
                  srai         sp, a7, 11
                  nop
                  c.srli       a2, 26
                  sra          t3, s10, s6
                  c.bnez       s0, 3827f
                  c.srai       a2, 25
3827:             nop
                  csrrsi       s0, 0x340, 0
                  remw         s3, t4, s11
                  div          s4, a2, t4
                  addi         t2, gp, 596
                  divuw        tp, s10, gp
                  c.and        a2, a1
                  csrrci       t4, 0x340, 0
                  div          a2, t1, t5
                  ori          t3, s9, 1497
                  srli         t1, zero, 20
                  c.lui        a5, 18
                  sltu         s6, s2, tp
                  add          s4, s5, s3
                  slli         sp, t0, 35
                  c.addi16sp   sp, 16
                  auipc        a1, 544951
                  slli         s0, zero, 27
                  remuw        s7, t4, a3
                  srli         s5, a5, 29
                  sraw         s2, a7, zero
                  remuw        a6, a1, s8
                  c.xor        a1, a2
                  srliw        a4, a4, 18
                  c.and        a0, a0
                  sub          zero, t0, s7
                  csrrci       s2, 0x340, 26
                  csrrw        t4, 0x340, t4
                  c.ebreak;c.nop;
                  slt          s0, a0, s5
                  fence.i
                  sub          t4, a4, t4
                  and          t2, zero, a2
                  slt          t3, zero, s3
                  bgeu         t6, sp, 3872f
                  .4byte 0x00100073 # ebreak
                  c.sub        a3, a2
                  sra          a4, t3, s1
                  sub          t1, t5, t1
                  remuw        t2, a1, s7
                  sltu         zero, s5, a4
                  slt          a4, a4, s10
                  rem          s6, sp, s7
                  c.bnez       s0, 3875f
                  c.addi       tp, 24
3872:             srlw         t3, t5, a6
                  beq          a2, s8, 3886f
                  mulhu        s3, s4, t1
3875:             or           t3, s5, a4
                  remw         s4, t2, t6
                  sraw         a7, a3, s9
                  mulh         t5, gp, t2
                  divu         sp, t0, a3
                  c.addi16sp   sp, 448
                  c.ebreak;c.nop;
                  beq          t1, s2, 3889f
                  srli         s7, tp, 49
                  c.li         a7, 14
                  sltiu        s4, s10, -1364
3886:             div          s7, s2, a3
                  bgeu         s2, a3, 3907f
                  beq          s1, t6, 3895f
3889:             remw         t3, s2, s1
                  slti         sp, a6, -1161
                  mulhsu       s6, s2, s9
                  slt          a3, t3, s4
                  .4byte 0x00100073 # ebreak
                  c.srli       a0, 2
3895:             bgeu         s0, zero, 3906f
                  c.addi16sp   sp, -16
                  c.beqz       a0, 3899f
                  csrrsi       s4, 0x340, 0
3899:             csrrci       a5, 0x340, 3
                  sltu         t3, a6, s1
                  c.addi16sp   sp, 192
                  divu         a2, a0, t3
                  mulw         a6, a4, a7
                  auipc        s10, 942728
                  c.mv         t2, t6
3906:             csrrs        t3, 0x340, t2
3907:             c.srai       a1, 12
                  c.beqz       s0, 3918f
                  xor          a1, s0, t5
                  c.ebreak;c.nop;
                  or           s10, s1, t5
                  c.mv         ra, t6
                  sllw         s3, ra, a4
                  add          a1, s10, t1
                  c.or         a1, a3
                  srl          t2, t2, tp
                  sll          t1, ra, a7
3918:             remuw        a6, t1, s0
                  c.addw       a1, a2
                  mulhu        gp, s3, s9
                  sltu         s4, s3, s0
                  slliw        s0, s4, 19
                  c.srai       a4, 3
                  bge          s8, t4, 3944f
                  c.addi4spn   a1, sp, 576
                  mulhu        s8, a0, s9
                  c.srli       a3, 24
                  remw         a5, a6, sp
                  srl          t4, s8, gp
                  sra          a7, ra, s3
                  c.ebreak;c.nop;
                  slliw        a1, gp, 17
                  c.addi       s4, 6
                  c.add        s6, s0
                  blt          t6, s1, 3936f
3936:             c.subw       a1, a4
                  srliw        t2, s4, 17
                  c.addi4spn   s0, sp, 960
                  sltu         t4, t1, t0
                  sltu         t3, t1, a5
                  c.addiw      t4, 14
                  div          tp, t3, s4
                  slti         a5, zero, -2005
3944:             c.ebreak;c.nop;
                  .4byte 0x00100073 # ebreak
                  c.or         a2, s0
                  auipc        t5, 737367
                  addi         s0, tp, -2040
                  srliw        ra, a7, 12
                  sraw         zero, t4, ra
                  c.bnez       s0, 3952f
3952:             sltiu        gp, s3, 72
                  c.ebreak;c.nop;
                  c.addw       a2, s1
                  or           s7, t6, t1
                  sraiw        ra, gp, 1
                  addiw        s5, a4, -1065
                  c.ebreak;c.nop;
                  bltu         a5, s10, 3979f
                  c.srai       a4, 11
                  c.srli       a4, 28
                  c.xor        a3, a5
                  sltu         zero, t4, sp
                  mul          a7, s3, a6
                  bgeu         t5, s10, 3977f
                  rem          s8, a5, sp
                  srai         sp, t4, 17
                  addiw        s3, t3, 356
                  auipc        t3, 292090
                  andi         s2, a5, 699
                  subw         a7, a4, s5
                  ori          s0, a2, -1203
                  c.lui        a3, 20
                  remw         s2, a4, s5
                  bne          zero, t5, 3989f
                  remw         a2, t5, sp
3977:             sraw         ra, s9, s1
                  srl          a6, ra, s2
3979:             c.srli       a4, 15
                  c.or         a2, a4
                  c.or         a5, s1
                  csrrs        tp, 0x340, s4
                  divw         t4, a4, s8
                  csrrsi       t0, 0x340, 7
                  c.ebreak;c.nop;
                  srlw         s7, s0, s11
                  sll          t4, s11, sp
                  sll          s8, s6, t3
3989:             nop
                  c.addiw      ra, 9
                  c.subw       a3, a2
                  c.andi       a5, 24
                  div          t5, a7, a5
                  xori         a4, s2, -1938
                  sltu         a4, s8, s10
                  mulhu        t5, a2, a4
                  c.addi       a0, 8
                  c.bnez       a1, 3999f
3999:             c.nop
                  c.add        a0, a2
                  sub          a2, t3, ra
                  c.addw       a0, a4
                  mulw         t1, a6, s8
                  rem          ra, t5, s3
                  c.addi16sp   sp, -16
                  divuw        t1, s5, t6
                  srliw        a1, s8, 30
                  csrrw        a3, 0x340, t0
                  srliw        t4, a7, 21
                  c.beqz       a0, 4020f
                  slt          s8, a4, t6
                  c.ebreak;c.nop;
                  subw         s2, sp, s9
                  c.add        a5, s4
                  c.addi4spn   a5, sp, 592
                  divw         a6, t2, t5
                  addw         s7, a7, a6
                  ori          a3, s8, 327
                  .4byte 0x00100073 # ebreak
4020:             c.subw       a3, a0
                  remu         s10, t6, a0
                  csrrwi       t0, 0x340, 10
                  divuw        zero, t4, a3
                  slti         s9, s9, 661
                  slliw        s0, s8, 9
                  c.sub        s0, s1
                  c.add        a4, s3
                  bgeu         s10, s7, 4048f
                  c.add        s6, s2
                  .4byte 0x00100073 # ebreak
                  sltiu        zero, a4, -525
                  c.mv         s4, s0
                  xori         s8, tp, 374
                  csrrw        a2, 0x340, s7
                  c.and        a1, a1
                  slti         s10, s10, 24
                  srliw        a5, t2, 6
                  remuw        t1, t0, s3
                  c.addi       a7, 20
                  fence.i
                  divw         s4, s6, s9
                  xori         s6, sp, 660
                  c.addiw      ra, -1
                  srli         a5, s7, 48
                  divw         a3, a0, s4
                  c.addi4spn   a3, sp, 592
                  c.bnez       a5, 4055f
4048:             sraw         s6, a7, a5
                  csrrw        ra, 0x340, a0
                  auipc        gp, 250127
                  sltiu        gp, t3, -117
                  srai         a1, zero, 37
                  c.andi       a0, -1
                  csrrc        t4, 0x340, t5
4055:             csrrc        t1, 0x340, ra
                  c.sub        a1, a3
                  sub          s9, t3, ra
                  c.slli       a1, 6
                  nop
                  c.addi4spn   a5, sp, 96
                  auipc        t2, 660853
                  srl          t4, s9, a4
                  csrrs        a3, 0x340, t4
                  c.li         s2, 14
                  csrrw        s8, 0x340, a4
                  sll          a7, t2, s6
                  mul          a2, t1, a7
                  csrrwi       a5, 0x340, 27
                  sltiu        tp, gp, 1822
                  sltu         s2, s8, tp
                  bne          s4, t4, 4072f
4072:             or           s3, a3, t5
                  c.andi       a2, 17
                  and          t4, t1, t6
                  divw         a3, s0, tp
                  csrrci       t5, 0x340, 0
                  div          a6, s0, a5
                  xor          a6, a0, zero
                  mulhu        tp, s1, s8
                  remw         a1, s9, s2
                  slliw        a0, s4, 23
                  srl          s2, t2, zero
                  c.srli       a3, 2
                  c.srai       a3, 29
                  c.subw       a5, s1
                  c.addi       s8, 11
                  auipc        tp, 409827
                  c.bnez       a1, 4093f
                  slti         a6, t1, 1960
                  ori          s0, a0, 136
                  c.xor        a4, s0
                  addw         a1, a2, a6
4093:             mul          t1, a0, s10
                  lui          ra, 115072
                  bgeu         t0, ra, 4107f
                  srli         a4, t3, 60
                  csrrsi       t2, 0x340, 0
                  mul          s7, t0, s5
                  slliw        a5, t4, 31
                  c.slli       t1, 26
                  c.lui        a5, 25
                  or           a1, t0, s2
                  c.li         ra, 1
                  or           t5, a6, a5
                  csrrsi       s2, 0x340, 0
                  c.subw       a3, s1
4107:             divuw        t1, sp, s4
                  c.addi16sp   sp, -16
                  add          a1, s5, s4
                  div          t3, a6, t3
                  sub          a3, a4, t3
                  c.slli       s5, 8
                  sub          t2, s0, a0
                  xor          s5, s10, t2
                  sraiw        t0, a0, 18
                  c.beqz       a3, 4136f
                  c.andi       s0, 4
                  c.or         a4, a5
                  sltiu        a2, s11, 1988
                  rem          s8, s8, t1
                  slt          a1, a3, a5
                  sltu         t2, a4, t2
sub_1_26:         jal          a4, 1f
0:                jal          ra, 4f
1:                c.j          3f
2:                c.j          5f
3:                jal          ra, 11f
4:                c.j          8f
5:                c.j          0b
6:                jal          s6, 7f
7:                c.j          10f
8:                jal          t1, 6b
9:                c.j          12f
10:               c.j          9b
11:               jal          ra, 2b
12:               csrrs        a2, 0x340, t4
                  c.srai       a4, 23
                  sub          t1, t4, t1
                  csrrsi       ra, 0x340, 2
                  c.nop
                  csrrwi       tp, 0x340, 1
                  csrrwi       s8, 0x340, 9
                  c.slli       s6, 31
                  c.addi16sp   sp, -16
                  slliw        sp, s8, 13
                  addi         zero, t6, 65
                  slt          s3, a1, s11
                  csrrci       a0, 0x340, 0
                  andi         ra, t5, -1556
4136:             csrrc        s3, 0x340, sp
                  mulw         ra, t6, s10
                  c.addi16sp   sp, 480
                  divuw        gp, s5, s7
                  csrrw        tp, 0x340, t6
                  c.and        a3, a3
                  sll          s4, t3, t0
                  slti         a5, t2, 1670
                  divuw        s5, a7, t2
                  nop
                  subw         a6, s0, a6
                  auipc        s8, 164599
                  mul          t3, t6, s10
                  c.bnez       a1, 4150f
4150:             div          s6, t3, a4
                  mulh         s0, s2, s10
                  c.bnez       a1, 4172f
                  srli         t2, s7, 8
                  srli         s6, a4, 61
                  andi         s2, s0, -1856
                  remu         s3, a3, a3
                  addw         t3, ra, a2
                  csrrci       s10, 0x340, 1
                  remuw        ra, gp, a0
                  auipc        zero, 363432
                  c.nop
                  addw         s6, a2, a6
                  sraw         a4, s5, a2
                  srli         sp, s0, 51
                  ori          s3, s10, -1042
                  divw         zero, zero, s7
                  slt          t4, s4, a5
                  subw         ra, t6, sp
                  addiw        s5, s5, 1740
                  and          t1, s11, a5
                  lui          s4, 219778
4172:             fence
                  mulh         t5, zero, s3
                  bltu         a2, a3, 4175f
4175:             or           t1, s2, s8
                  c.or         a0, a1
                  addw         a3, a4, s4
                  addw         t4, a2, t3
                  auipc        a4, 463903
                  mulw         s5, t1, a0
                  srlw         s6, sp, t6
                  mulhsu       zero, a3, t3
                  sllw         a3, t4, t5
                  csrrsi       t5, 0x340, 15
                  bltu         tp, s10, 4200f
                  csrrw        s0, 0x340, t3
                  fence
                  mulhsu       zero, ra, s2
                  addi         t0, ra, 1265
                  sll          s4, a7, a4
                  rem          s0, tp, s1
                  divu         s8, ra, s9
                  c.addi16sp   sp, 176
                  c.ebreak;c.nop;
                  andi         s6, a2, -1134
                  remuw        t2, a3, t4
                  c.andi       a4, 1
                  slti         a1, a0, 1211
                  sltu         t4, t6, s3
4200:             mul          a6, sp, t0
                  div          sp, t5, t0
                  mulw         a3, sp, t5
                  bgeu         t2, a5, 4210f
                  c.add        s7, a0
                  c.addi       a2, 17
                  bltu         a3, s5, 4213f
                  mulw         s10, a0, s7
                  rem          t2, t2, s8
                  csrrc        a0, 0x340, s10
4210:             c.srai       a5, 17
                  auipc        gp, 789791
                  c.slli       sp, 26
4213:             or           a7, t3, s3
                  c.mv         a0, t1
                  csrrwi       a4, 0x340, 26
                  and          s6, s3, s7
                  xori         t4, s1, 1157
                  beq          s11, a7, 4220f
                  bge          s2, s1, 4230f
4220:             remu         a0, t2, s0
                  addw         s5, a3, s11
                  bltu         ra, a0, 4227f
                  remuw        s3, a6, t2
                  c.slli       t2, 3
                  c.li         gp, -1
                  sll          t2, s8, s9
4227:             lui          a2, 770619
                  c.srai       a5, 8
                  addi         t2, s6, 581
4230:             addi         a6, t1, -550
                  sllw         t5, t2, a7
                  nop
                  sll          a6, a2, a2
                  mul          sp, s11, a4
                  sra          a3, a3, t6
                  mulw         s3, tp, t1
                  c.ebreak;c.nop;
                  bgeu         s10, ra, 4248f
                  c.srai       a3, 15
                  sltu         t2, s7, a6
                  .4byte 0x00100073 # ebreak
                  bge          a3, a2, 4261f
                  csrrsi       gp, 0x340, 19
                  c.andi       a1, -1
                  mulhu        s3, tp, t3
                  srlw         t5, a4, s9
                  csrrw        s7, 0x340, t6
4248:             nop
                  csrrw        a4, 0x340, s4
                  c.andi       a5, -1
                  sll          a2, t6, a4
                  sllw         zero, a2, t1
                  bgeu         s2, t3, 4273f
                  csrrc        a4, 0x340, s0
                  c.addi16sp   sp, -16
                  c.beqz       a3, 4270f
                  sraiw        gp, s9, 4
                  c.srli       a3, 30
                  slliw        s0, a0, 22
                  c.srli       a3, 18
                  la           sp, region_0+508 #start load_store_instr_stream_0
                  la           a4, region_0+517 #start load_store_instr_stream_1
                  lb           a1, -17(sp)
                  lh           s6, -50(sp)
                  lb           t2, 759(a4)
                  lhu          ra, 62(sp)
                  sb           s6, 45(sp)
                  lh           a3, 765(a4)
                  lb           s5, 41(sp)
                  sb           a3, 1457(a4)
                  sb           s6, 41(sp)
                  lbu          t0, 302(a4)
                  lh           a6, -321(a4) #end load_store_instr_stream_1
                  sb           a7, 6(sp)
                  lh           s9, -2(sp)
                  lbu          t2, -51(sp) #end load_store_instr_stream_0
4261:             addi         s7, s3, -1731
                  csrrs        s0, 0x340, t3
                  sub          gp, t4, a5
                  add          t4, t4, zero
                  nop
                  bltu         t2, sp, 4276f
                  c.or         a2, a1
                  c.ebreak;c.nop;
                  div          t4, t5, s6
4270:             sraiw        t5, s5, 10
                  mulhsu       a0, a7, s1
                  c.slli       s4, 9
4273:             sltiu        s6, a3, -495
                  c.addi       s4, 18
                  c.and        a4, s1
4276:             bge          s5, a2, 4291f
                  sra          t3, t4, a6
                  auipc        zero, 632290
                  c.add        s5, s3
                  slli         s9, a7, 61
                  c.sub        s0, a1
                  srai         t5, zero, 37
                  slti         s6, a7, 1500
                  sll          a0, a6, t1
                  bne          zero, s10, 4296f
                  c.xor        a5, s0
                  or           s4, s4, s5
                  fence.i
                  bgeu         s9, a2, 4302f
                  slti         s6, gp, 1854
4291:             divu         s2, s10, s8
                  lui          s0, 235168
                  sra          a5, s3, tp
                  add          sp, t6, a7
                  c.nop
4296:             auipc        s2, 370285
                  c.or         s0, a4
                  c.nop
                  auipc        a4, 892416
                  remw         ra, s3, s5
                  c.addiw      s4, 10
4302:             srlw         tp, a3, t0
                  .4byte 0x00100073 # ebreak
                  bne          tp, t4, 4312f
                  divw         s3, a3, a4
                  sll          gp, t0, a7
                  c.subw       a1, s1
                  mulhsu       a0, s1, t3
                  c.andi       a3, -1
                  sltiu        s8, t1, 1700
                  beq          a2, a7, 4316f
4312:             divuw        s7, s7, a6
                  c.addi       a1, 21
                  csrrci       a1, 0x340, 0
                  sllw         s10, gp, s10
4316:             csrrw        a3, 0x340, s0
                  sll          ra, a6, s7
                  csrrci       a2, 0x340, 0
                  c.srli       s0, 14
                  c.and        s0, a5
                  c.bnez       a5, 4330f
                  srai         sp, s6, 53
                  c.addi4spn   a3, sp, 960
                  c.addi       a1, 6
                  srai         gp, a5, 56
                  sltiu        sp, gp, 1630
                  and          s4, a3, a3
                  slli         ra, t6, 54
                  csrrsi       sp, 0x340, 0
4330:             c.add        s0, a1
                  sra          a5, s1, s0
                  mul          s0, s10, s3
                  csrrc        a0, 0x340, a0
                  or           t1, zero, s7
                  sll          ra, s4, s0
                  c.beqz       a0, 4344f
                  xor          a0, t4, a7
                  .4byte 0x00100073 # ebreak
                  and          s2, a2, a2
                  c.slli       s5, 31
                  c.bnez       a2, 4352f
                  sllw         sp, s3, s8
                  sub          t4, t4, sp
4344:             srl          ra, s8, a1
                  c.addw       a2, a2
                  c.sub        a1, a4
                  c.or         a3, a5
                  c.srai       s0, 9
                  c.addi       ra, 18
                  c.lui        t0, 6
                  auipc        t0, 397980
4352:             blt          a1, t4, 4367f
                  sltiu        s0, t2, 298
                  sraw         s7, t4, t4
                  srai         zero, a4, 7
                  c.srai       a0, 21
                  mulhu        t3, a4, s1
                  remw         a5, s6, s3
                  c.sub        s0, a1
                  c.addiw      s4, -1
                  mulw         t5, s4, a1
                  c.ebreak;c.nop;
                  nop
                  c.ebreak;c.nop;
                  csrrs        s8, 0x340, s9
                  csrrs        a3, 0x340, s11
4367:             csrrwi       gp, 0x340, 24
                  csrrc        a7, 0x340, ra
                  csrrci       gp, 0x340, 0
                  c.ebreak;c.nop;
                  slt          t1, ra, s9
                  remuw        a3, ra, s3
                  csrrwi       s6, 0x340, 12
                  blt          t6, s10, 4375f
4375:             c.or         a4, s0
                  bge          s9, a6, 4396f
                  c.addi16sp   sp, -16
                  csrrsi       s5, 0x340, 0
                  slli         a2, s6, 37
                  sltiu        a1, s3, 1073
                  bgeu         s0, s0, 4393f
                  c.beqz       a0, 4384f
                  c.nop
4384:             ori          t4, s5, -1591
                  mulh         a0, a5, s9
                  fence
                  c.addi4spn   s0, sp, 960
                  .4byte 0x00100073 # ebreak
                  mul          s3, a1, t4
                  sll          sp, a1, ra
                  add          t4, ra, gp
                  c.bnez       s0, 4393f
4393:             xor          tp, s1, a6
                  c.addw       a0, a4
                  c.or         a2, a2
4396:             rem          s7, a1, t0
                  div          a1, a6, s4
                  c.addi16sp   sp, -16
                  csrrsi       t0, 0x340, 0
                  xori         s9, s4, 1041
                  c.mv         s4, s2
                  addw         tp, t0, a3
                  c.addiw      ra, 17
                  c.srai       a1, 2
                  c.andi       s0, 11
                  mul          sp, a6, t5
                  csrrs        t0, 0x340, s2
                  bltu         ra, s9, 4420f
                  c.addi       s10, 21
                  c.subw       a3, a1
                  blt          a6, s9, 4421f
                  fence
                  lui          a1, 454377
                  srli         s4, a3, 57
                  c.addi       t4, -1
                  rem          s5, s8, s6
                  c.and        a2, s1
                  c.mv         tp, a2
                  slli         a2, s10, 51
4420:             srai         t1, s11, 37
4421:             csrrwi       t3, 0x340, 7
                  beq          zero, s8, 4429f
                  c.ebreak;c.nop;
                  remu         s2, sp, a4
                  bltu         s2, a1, 4439f
                  csrrw        t1, 0x340, t6
                  sraw         ra, a3, a2
                  subw         s0, a3, t3
4429:             div          s0, t4, t4
                  c.add        a6, s6
                  c.andi       a0, 28
                  slliw        t5, gp, 6
                  srli         s5, ra, 50
                  c.li         a3, 30
                  xori         gp, tp, -607
                  c.xor        a2, a0
                  fence
                  c.beqz       a3, 4457f
4439:             blt          s6, t4, 4448f
                  c.addw       s0, a5
                  div          a4, s7, s4
                  c.or         a4, a3
                  c.addi4spn   s0, sp, 800
                  blt          sp, s2, 4455f
                  slt          ra, a5, a3
                  mul          s10, t6, t4
                  bgeu         tp, gp, 4455f
4448:             c.srai       a0, 16
                  subw         s0, s2, s0
                  div          a5, t3, s8
                  lui          s10, 666661
                  xori         gp, t1, 1467
                  srai         t1, tp, 4
                  c.lui        a3, 16
4455:             divu         a6, sp, a1
                  sub          a3, s0, s1
4457:             csrrw        s0, 0x340, s9
                  c.add        a5, s3
                  c.and        a0, a2
                  csrrci       s9, 0x340, 0
                  sll          s10, a1, s10
                  c.or         a3, a4
                  mul          s2, s4, zero
                  csrrs        t3, 0x340, s5
                  sraw         s7, s9, s1
                  csrrci       gp, 0x340, 8
                  c.beqz       a5, 4468f
4468:             mulhsu       t1, a7, zero
                  sll          tp, tp, t6
                  mulh         s9, a2, s9
                  c.lui        t2, 11
                  c.addiw      s2, -1
                  bge          sp, s11, 4474f
4474:             sll          t2, sp, a5
                  remw         zero, s7, s4
                  c.addw       s0, a5
                  lui          tp, 758762
                  c.beqz       a2, 4498f
                  lui          a2, 856933
                  c.mv         t2, a2
                  lui          t5, 168310
                  addw         t5, s11, s5
                  auipc        t3, 721141
                  c.mv         a0, a4
                  srai         a7, t1, 15
                  c.or         a5, s0
                  c.nop
                  fence
                  srl          s4, a5, s2
                  c.li         t1, -1
                  c.mv         t5, t0
                  lui          ra, 10012
                  srai         s7, t5, 28
                  slt          t1, a7, sp
                  andi         s4, t5, 1735
                  csrrwi       a7, 0x340, 28
                  c.addw       a0, a2
4498:             c.ebreak;c.nop;
                  bltu         t0, sp, 4506f
                  srl          s3, s10, t1
                  andi         a6, t6, 1481
                  csrrsi       t3, 0x340, 17
                  c.beqz       s0, 4514f
                  sltiu        t3, s9, 449
                  slli         ra, s8, 28
4506:             subw         s10, gp, ra
                  c.addi16sp   sp, 96
                  addiw        s5, t1, -996
                  sllw         a7, t5, zero
                  divu         a1, s0, ra
                  csrrs        s8, 0x340, s5
                  divw         s2, t2, a2
                  c.nop
4514:             c.mv         s2, sp
                  csrrs        gp, 0x340, a1
                  addiw        gp, t0, -982
                  mulh         s5, a0, a7
                  beq          tp, tp, 4531f
                  divuw        a4, t0, a3
                  addw         s10, a5, s11
                  c.or         s0, s0
                  c.ebreak;c.nop;
                  bge          s9, s1, 4534f
                  slt          a1, a0, t4
                  c.ebreak;c.nop;
                  lui          a4, 660505
                  c.xor        a3, a5
                  andi         t2, s4, 1903
                  or           t1, s10, tp
                  csrrci       ra, 0x340, 2
4531:             slt          t3, s5, a1
                  c.addw       a5, a1
                  mul          t5, a6, s11
4534:             mulhu        s7, t1, ra
                  and          t0, t1, a3
                  sub          s6, s4, s5
                  c.addi16sp   sp, -16
                  fence.i
                  addw         t3, t4, a3
                  auipc        a4, 326304
                  bltu         t2, s3, 4553f
                  c.slli       ra, 26
                  auipc        s3, 984903
                  sll          t1, ra, tp
                  csrrwi       a2, 0x340, 9
                  nop
                  srlw         a3, s4, s0
                  c.or         a4, a2
                  lui          zero, 703747
                  ori          t3, a2, -1353
                  csrrc        s10, 0x340, ra
                  c.bnez       a2, 4554f
4553:             c.beqz       a0, 4558f
4554:             and          t0, t6, s10
                  bge          t3, t5, 4575f
                  remw         a1, t2, s9
                  and          s9, zero, a4
4558:             c.lui        s9, 25
                  csrrc        ra, 0x340, a6
                  remuw        s7, t6, s2
                  slt          sp, a5, a2
                  slli         a5, t1, 58
                  c.beqz       a0, 4578f
                  sraw         sp, t0, a4
                  slliw        sp, t1, 10
                  csrrsi       s2, 0x340, 8
                  blt          t5, a0, 4568f
4568:             csrrc        s2, 0x340, s9
                  c.subw       a0, a4
                  c.addi16sp   sp, 176
                  divuw        a4, t3, ra
                  lui          a7, 320133
                  c.sub        a4, s0
                  addiw        zero, t3, -1069
4575:             mul          a7, t3, t2
                  addw         s4, t0, t0
                  blt          ra, t2, 4582f
4578:             csrrs        s8, 0x340, a5
                  subw         t1, s0, s7
                  csrrc        s7, 0x340, s10
                  and          s2, t6, s2
4582:             c.slli       t2, 18
                  c.sub        a3, a2
                  and          s8, a6, t4
                  c.srli       a4, 12
                  csrrc        a4, 0x340, a2
                  sra          tp, t6, t4
                  c.addi4spn   a0, sp, 944
                  sraw         s6, t3, a1
                  ori          t2, s11, 70
                  andi         t0, ra, 1743
                  mulw         sp, gp, zero
                  srlw         a6, t5, s3
                  sllw         t1, a2, t4
                  c.mv         s6, t0
                  c.ebreak;c.nop;
                  ori          s6, t5, -1209
                  div          s0, a5, a2
                  divuw        t5, a3, t0
                  c.sub        a5, a4
                  sll          t0, ra, s3
                  sraiw        a6, t4, 4
                  addiw        t2, tp, 671
                  fence
                  slli         s0, zero, 50
                  srliw        s5, s11, 22
                  ori          a0, a2, -41
                  andi         t5, tp, 459
                  bltu         s0, t4, 4624f
                  addi         a1, s4, 1693
                  .4byte 0x00100073 # ebreak
                  slliw        a5, s7, 28
                  ori          a6, ra, -1739
                  c.addi       sp, -1
                  add          a1, s3, s7
                  addw         tp, t0, s3
                  mulw         ra, tp, zero
                  slt          gp, s11, s0
                  csrrsi       a2, 0x340, 18
                  c.beqz       a1, 4622f
                  c.addi       tp, -1
4622:             bge          sp, a0, 4634f
                  div          s3, s0, a3
4624:             and          s5, s2, a6
                  sraw         t2, a3, s4
                  srai         gp, s9, 53
                  sraiw        t2, s8, 31
                  csrrsi       s8, 0x340, 17
                  csrrci       s2, 0x340, 25
                  or           s6, a6, s0
                  c.addw       a2, s0
                  c.addi4spn   a0, sp, 992
                  c.slli       s10, 28
4634:             xor          s3, a5, t2
                  c.slli       a7, 10
                  divu         a7, t4, tp
                  c.bnez       a5, 4652f
                  mul          a7, s5, t4
                  sltiu        s2, s8, -1667
                  sub          s7, a7, a0
                  sra          a2, s8, tp
                  rem          t5, s6, a3
                  add          t3, s3, t6
                  sll          t0, s11, a3
                  c.li         s0, -1
                  sll          a1, s3, t3
                  addw         a0, ra, s9
                  c.addi4spn   a1, sp, 656
                  sra          s5, s2, a1
                  rem          a0, s8, a0
                  addiw        s2, s10, -885
4652:             andi         s8, s1, -239
                  csrrw        zero, 0x340, zero
                  slt          s9, a0, s1
                  c.srli       a5, 28
                  divuw        s4, a3, t6
                  c.addi4spn   a2, sp, 288
                  slt          zero, sp, ra
                  c.addi       s8, 4
                  c.or         a3, a4
                  divw         sp, a6, t6
                  fence.i
                  c.srai       a4, 3
                  addi         t1, s11, -1514
                  sraiw        s9, a7, 22
                  c.add        t2, t6
                  slti         t0, tp, 2005
                  .4byte 0x00100073 # ebreak
                  divw         t3, tp, a2
                  addw         a5, a0, s5
                  mulhsu       t2, t4, s3
                  slti         a6, t5, 1895
                  bge          a5, a3, 4674f
4674:             blt          s2, zero, 4682f
                  c.and        a4, a1
                  csrrs        t2, 0x340, t3
                  srl          s4, t0, a5
                  mul          a7, t1, a6
                  sll          a6, s6, ra
                  and          s10, s1, sp
                  slliw        t4, zero, 18
4682:             c.or         s0, a4
                  divu         s2, a5, t1
                  andi         s7, a2, -1607
                  c.sub        a4, a1
                  c.addi16sp   sp, -16
                  bltu         s0, t2, 4697f
                  mul          s8, a6, t2
                  mulhsu       t2, tp, t4
                  addi         zero, s8, -145
                  c.beqz       s0, 4711f
                  add          s3, t1, a2
                  sra          a5, s4, s2
                  c.addw       a3, a5
                  srli         s9, gp, 63
                  c.or         a5, a3
4697:             remuw        t2, s8, s3
                  srl          a2, s1, a6
                  xor          s7, a5, t1
                  bne          s6, t3, 4720f
                  csrrc        s2, 0x340, sp
                  divu         ra, a3, s1
                  bge          t0, s1, 4723f
                  addi         s6, a0, -660
                  divu         s8, s0, s6
                  sra          tp, s3, a5
                  srlw         s2, s9, t1
                  c.or         a4, a0
                  c.or         a3, s1
                  sraw         ra, t0, t5
4711:             auipc        t1, 141173
                  blt          s2, s6, 4723f
                  sllw         a0, a1, s6
                  bgeu         t1, ra, 4725f
                  c.and        a4, a4
                  sraiw        t0, a7, 2
                  divu         s10, s2, tp
                  bge          s0, s7, 4720f
                  andi         t0, s9, -1496
4720:             c.mv         a3, gp
                  c.addi4spn   a2, sp, 128
                  nop
4723:             remu         tp, a2, s4
                  add          s9, t2, t5
4725:             c.sub        a1, a1
                  c.slli       s2, 1
                  sub          s2, s3, s7
                  .4byte 0x00100073 # ebreak
                  csrrc        a4, 0x340, s0
                  lui          a3, 986370
                  rem          a7, a7, s9
                  remw         zero, t3, s0
                  div          a4, s9, t2
                  csrrw        s9, 0x340, s6
                  c.slli       t2, 5
                  c.addw       a0, a0
                  rem          s5, s2, s8
                  mulw         ra, t4, t1
                  csrrsi       s6, 0x340, 10
                  sllw         a3, tp, s2
                  mulh         s7, a6, ra
                  c.sub        s0, a1
                  divu         a3, s4, t3
                  csrrci       a2, 0x340, 23
                  or           s9, s4, t3
                  slt          sp, a7, t4
                  sra          s5, a1, a5
                  divu         tp, s5, t1
                  srai         s6, s3, 41
                  c.srai       a4, 5
                  xori         s8, t6, -899
                  csrrc        gp, 0x340, sp
                  c.add        s4, s0
                  c.andi       a1, 14
                  mul          tp, s10, ra
                  mul          s8, s10, s6
                  c.subw       s0, s0
                  mulh         s5, a6, s9
                  c.andi       a3, 29
                  mulh         zero, tp, t2
                  blt          t4, a1, 4769f
                  remu         s4, t0, s3
                  c.addiw      a6, -1
                  or           s4, s7, t2
                  addi         s0, t4, -362
                  addw         t0, s6, s5
                  divw         s10, a0, s10
                  sll          s10, s8, t1
4769:             remuw        s4, a1, t4
                  c.xor        s0, a0
                  csrrw        tp, 0x340, sp
                  rem          sp, sp, a7
                  csrrc        a2, 0x340, zero
                  srliw        s8, s8, 21
                  xor          gp, sp, s3
                  ld           a4, 8(s11)
                  fence.i
                  srai         t2, s4, 13
                  sraw         s4, zero, a5
                  addi         s11, s11, 72
                  c.xor        a0, a5
8436:             addi x23, x14, 0
8436:             jalr x23, x23, 0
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
                  addi x31, x31, -4
                  sd  x27, (x31)
                  add x27, x31, zero
                  addi x27, x27, -256
                  sd  x1, 8(x27)
                  sd  x2, 16(x27)
                  sd  x3, 24(x27)
                  sd  x4, 32(x27)
                  sd  x5, 40(x27)
                  sd  x6, 48(x27)
                  sd  x7, 56(x27)
                  sd  x8, 64(x27)
                  sd  x9, 72(x27)
                  sd  x10, 80(x27)
                  sd  x11, 88(x27)
                  sd  x12, 96(x27)
                  sd  x13, 104(x27)
                  sd  x14, 112(x27)
                  sd  x15, 120(x27)
                  sd  x16, 128(x27)
                  sd  x17, 136(x27)
                  sd  x18, 144(x27)
                  sd  x19, 152(x27)
                  sd  x20, 160(x27)
                  sd  x21, 168(x27)
                  sd  x22, 176(x27)
                  sd  x23, 184(x27)
                  sd  x24, 192(x27)
                  sd  x25, 200(x27)
                  sd  x26, 208(x27)
                  sd  x27, 216(x27)
                  sd  x28, 224(x27)
                  sd  x29, 232(x27)
                  sd  x30, 240(x27)
                  sd  x31, 248(x27)
                  add x31, x27, zero
                  csrr x14, 0x342 # MCAUSE
                  srli x14, x14, 0x3f
                  beqz x14, 1f
                  j mmode_intr_handler
                  1: la x9, test_done
                  jalr x0, x9, 0

mmode_intr_vector_2:
                  addi x31, x31, -4
                  sd  x27, (x31)
                  add x27, x31, zero
                  addi x27, x27, -256
                  sd  x1, 8(x27)
                  sd  x2, 16(x27)
                  sd  x3, 24(x27)
                  sd  x4, 32(x27)
                  sd  x5, 40(x27)
                  sd  x6, 48(x27)
                  sd  x7, 56(x27)
                  sd  x8, 64(x27)
                  sd  x9, 72(x27)
                  sd  x10, 80(x27)
                  sd  x11, 88(x27)
                  sd  x12, 96(x27)
                  sd  x13, 104(x27)
                  sd  x14, 112(x27)
                  sd  x15, 120(x27)
                  sd  x16, 128(x27)
                  sd  x17, 136(x27)
                  sd  x18, 144(x27)
                  sd  x19, 152(x27)
                  sd  x20, 160(x27)
                  sd  x21, 168(x27)
                  sd  x22, 176(x27)
                  sd  x23, 184(x27)
                  sd  x24, 192(x27)
                  sd  x25, 200(x27)
                  sd  x26, 208(x27)
                  sd  x27, 216(x27)
                  sd  x28, 224(x27)
                  sd  x29, 232(x27)
                  sd  x30, 240(x27)
                  sd  x31, 248(x27)
                  add x31, x27, zero
                  csrr x14, 0x342 # MCAUSE
                  srli x14, x14, 0x3f
                  beqz x14, 1f
                  j mmode_intr_handler
                  1: la x9, test_done
                  jalr x0, x9, 0

mmode_intr_vector_3:
                  addi x31, x31, -4
                  sd  x27, (x31)
                  add x27, x31, zero
                  addi x27, x27, -256
                  sd  x1, 8(x27)
                  sd  x2, 16(x27)
                  sd  x3, 24(x27)
                  sd  x4, 32(x27)
                  sd  x5, 40(x27)
                  sd  x6, 48(x27)
                  sd  x7, 56(x27)
                  sd  x8, 64(x27)
                  sd  x9, 72(x27)
                  sd  x10, 80(x27)
                  sd  x11, 88(x27)
                  sd  x12, 96(x27)
                  sd  x13, 104(x27)
                  sd  x14, 112(x27)
                  sd  x15, 120(x27)
                  sd  x16, 128(x27)
                  sd  x17, 136(x27)
                  sd  x18, 144(x27)
                  sd  x19, 152(x27)
                  sd  x20, 160(x27)
                  sd  x21, 168(x27)
                  sd  x22, 176(x27)
                  sd  x23, 184(x27)
                  sd  x24, 192(x27)
                  sd  x25, 200(x27)
                  sd  x26, 208(x27)
                  sd  x27, 216(x27)
                  sd  x28, 224(x27)
                  sd  x29, 232(x27)
                  sd  x30, 240(x27)
                  sd  x31, 248(x27)
                  add x31, x27, zero
                  csrr x14, 0x342 # MCAUSE
                  srli x14, x14, 0x3f
                  beqz x14, 1f
                  j mmode_intr_handler
                  1: la x9, test_done
                  jalr x0, x9, 0

mmode_intr_vector_4:
                  addi x31, x31, -4
                  sd  x27, (x31)
                  add x27, x31, zero
                  addi x27, x27, -256
                  sd  x1, 8(x27)
                  sd  x2, 16(x27)
                  sd  x3, 24(x27)
                  sd  x4, 32(x27)
                  sd  x5, 40(x27)
                  sd  x6, 48(x27)
                  sd  x7, 56(x27)
                  sd  x8, 64(x27)
                  sd  x9, 72(x27)
                  sd  x10, 80(x27)
                  sd  x11, 88(x27)
                  sd  x12, 96(x27)
                  sd  x13, 104(x27)
                  sd  x14, 112(x27)
                  sd  x15, 120(x27)
                  sd  x16, 128(x27)
                  sd  x17, 136(x27)
                  sd  x18, 144(x27)
                  sd  x19, 152(x27)
                  sd  x20, 160(x27)
                  sd  x21, 168(x27)
                  sd  x22, 176(x27)
                  sd  x23, 184(x27)
                  sd  x24, 192(x27)
                  sd  x25, 200(x27)
                  sd  x26, 208(x27)
                  sd  x27, 216(x27)
                  sd  x28, 224(x27)
                  sd  x29, 232(x27)
                  sd  x30, 240(x27)
                  sd  x31, 248(x27)
                  add x31, x27, zero
                  csrr x14, 0x342 # MCAUSE
                  srli x14, x14, 0x3f
                  beqz x14, 1f
                  j mmode_intr_handler
                  1: la x9, test_done
                  jalr x0, x9, 0

mmode_intr_vector_5:
                  addi x31, x31, -4
                  sd  x27, (x31)
                  add x27, x31, zero
                  addi x27, x27, -256
                  sd  x1, 8(x27)
                  sd  x2, 16(x27)
                  sd  x3, 24(x27)
                  sd  x4, 32(x27)
                  sd  x5, 40(x27)
                  sd  x6, 48(x27)
                  sd  x7, 56(x27)
                  sd  x8, 64(x27)
                  sd  x9, 72(x27)
                  sd  x10, 80(x27)
                  sd  x11, 88(x27)
                  sd  x12, 96(x27)
                  sd  x13, 104(x27)
                  sd  x14, 112(x27)
                  sd  x15, 120(x27)
                  sd  x16, 128(x27)
                  sd  x17, 136(x27)
                  sd  x18, 144(x27)
                  sd  x19, 152(x27)
                  sd  x20, 160(x27)
                  sd  x21, 168(x27)
                  sd  x22, 176(x27)
                  sd  x23, 184(x27)
                  sd  x24, 192(x27)
                  sd  x25, 200(x27)
                  sd  x26, 208(x27)
                  sd  x27, 216(x27)
                  sd  x28, 224(x27)
                  sd  x29, 232(x27)
                  sd  x30, 240(x27)
                  sd  x31, 248(x27)
                  add x31, x27, zero
                  csrr x14, 0x342 # MCAUSE
                  srli x14, x14, 0x3f
                  beqz x14, 1f
                  j mmode_intr_handler
                  1: la x9, test_done
                  jalr x0, x9, 0

mmode_intr_vector_6:
                  addi x31, x31, -4
                  sd  x27, (x31)
                  add x27, x31, zero
                  addi x27, x27, -256
                  sd  x1, 8(x27)
                  sd  x2, 16(x27)
                  sd  x3, 24(x27)
                  sd  x4, 32(x27)
                  sd  x5, 40(x27)
                  sd  x6, 48(x27)
                  sd  x7, 56(x27)
                  sd  x8, 64(x27)
                  sd  x9, 72(x27)
                  sd  x10, 80(x27)
                  sd  x11, 88(x27)
                  sd  x12, 96(x27)
                  sd  x13, 104(x27)
                  sd  x14, 112(x27)
                  sd  x15, 120(x27)
                  sd  x16, 128(x27)
                  sd  x17, 136(x27)
                  sd  x18, 144(x27)
                  sd  x19, 152(x27)
                  sd  x20, 160(x27)
                  sd  x21, 168(x27)
                  sd  x22, 176(x27)
                  sd  x23, 184(x27)
                  sd  x24, 192(x27)
                  sd  x25, 200(x27)
                  sd  x26, 208(x27)
                  sd  x27, 216(x27)
                  sd  x28, 224(x27)
                  sd  x29, 232(x27)
                  sd  x30, 240(x27)
                  sd  x31, 248(x27)
                  add x31, x27, zero
                  csrr x14, 0x342 # MCAUSE
                  srli x14, x14, 0x3f
                  beqz x14, 1f
                  j mmode_intr_handler
                  1: la x9, test_done
                  jalr x0, x9, 0

mmode_intr_vector_7:
                  addi x31, x31, -4
                  sd  x27, (x31)
                  add x27, x31, zero
                  addi x27, x27, -256
                  sd  x1, 8(x27)
                  sd  x2, 16(x27)
                  sd  x3, 24(x27)
                  sd  x4, 32(x27)
                  sd  x5, 40(x27)
                  sd  x6, 48(x27)
                  sd  x7, 56(x27)
                  sd  x8, 64(x27)
                  sd  x9, 72(x27)
                  sd  x10, 80(x27)
                  sd  x11, 88(x27)
                  sd  x12, 96(x27)
                  sd  x13, 104(x27)
                  sd  x14, 112(x27)
                  sd  x15, 120(x27)
                  sd  x16, 128(x27)
                  sd  x17, 136(x27)
                  sd  x18, 144(x27)
                  sd  x19, 152(x27)
                  sd  x20, 160(x27)
                  sd  x21, 168(x27)
                  sd  x22, 176(x27)
                  sd  x23, 184(x27)
                  sd  x24, 192(x27)
                  sd  x25, 200(x27)
                  sd  x26, 208(x27)
                  sd  x27, 216(x27)
                  sd  x28, 224(x27)
                  sd  x29, 232(x27)
                  sd  x30, 240(x27)
                  sd  x31, 248(x27)
                  add x31, x27, zero
                  csrr x14, 0x342 # MCAUSE
                  srli x14, x14, 0x3f
                  beqz x14, 1f
                  j mmode_intr_handler
                  1: la x9, test_done
                  jalr x0, x9, 0

mmode_intr_vector_8:
                  addi x31, x31, -4
                  sd  x27, (x31)
                  add x27, x31, zero
                  addi x27, x27, -256
                  sd  x1, 8(x27)
                  sd  x2, 16(x27)
                  sd  x3, 24(x27)
                  sd  x4, 32(x27)
                  sd  x5, 40(x27)
                  sd  x6, 48(x27)
                  sd  x7, 56(x27)
                  sd  x8, 64(x27)
                  sd  x9, 72(x27)
                  sd  x10, 80(x27)
                  sd  x11, 88(x27)
                  sd  x12, 96(x27)
                  sd  x13, 104(x27)
                  sd  x14, 112(x27)
                  sd  x15, 120(x27)
                  sd  x16, 128(x27)
                  sd  x17, 136(x27)
                  sd  x18, 144(x27)
                  sd  x19, 152(x27)
                  sd  x20, 160(x27)
                  sd  x21, 168(x27)
                  sd  x22, 176(x27)
                  sd  x23, 184(x27)
                  sd  x24, 192(x27)
                  sd  x25, 200(x27)
                  sd  x26, 208(x27)
                  sd  x27, 216(x27)
                  sd  x28, 224(x27)
                  sd  x29, 232(x27)
                  sd  x30, 240(x27)
                  sd  x31, 248(x27)
                  add x31, x27, zero
                  csrr x14, 0x342 # MCAUSE
                  srli x14, x14, 0x3f
                  beqz x14, 1f
                  j mmode_intr_handler
                  1: la x9, test_done
                  jalr x0, x9, 0

mmode_intr_vector_9:
                  addi x31, x31, -4
                  sd  x27, (x31)
                  add x27, x31, zero
                  addi x27, x27, -256
                  sd  x1, 8(x27)
                  sd  x2, 16(x27)
                  sd  x3, 24(x27)
                  sd  x4, 32(x27)
                  sd  x5, 40(x27)
                  sd  x6, 48(x27)
                  sd  x7, 56(x27)
                  sd  x8, 64(x27)
                  sd  x9, 72(x27)
                  sd  x10, 80(x27)
                  sd  x11, 88(x27)
                  sd  x12, 96(x27)
                  sd  x13, 104(x27)
                  sd  x14, 112(x27)
                  sd  x15, 120(x27)
                  sd  x16, 128(x27)
                  sd  x17, 136(x27)
                  sd  x18, 144(x27)
                  sd  x19, 152(x27)
                  sd  x20, 160(x27)
                  sd  x21, 168(x27)
                  sd  x22, 176(x27)
                  sd  x23, 184(x27)
                  sd  x24, 192(x27)
                  sd  x25, 200(x27)
                  sd  x26, 208(x27)
                  sd  x27, 216(x27)
                  sd  x28, 224(x27)
                  sd  x29, 232(x27)
                  sd  x30, 240(x27)
                  sd  x31, 248(x27)
                  add x31, x27, zero
                  csrr x14, 0x342 # MCAUSE
                  srli x14, x14, 0x3f
                  beqz x14, 1f
                  j mmode_intr_handler
                  1: la x9, test_done
                  jalr x0, x9, 0

mmode_intr_vector_10:
                  addi x31, x31, -4
                  sd  x27, (x31)
                  add x27, x31, zero
                  addi x27, x27, -256
                  sd  x1, 8(x27)
                  sd  x2, 16(x27)
                  sd  x3, 24(x27)
                  sd  x4, 32(x27)
                  sd  x5, 40(x27)
                  sd  x6, 48(x27)
                  sd  x7, 56(x27)
                  sd  x8, 64(x27)
                  sd  x9, 72(x27)
                  sd  x10, 80(x27)
                  sd  x11, 88(x27)
                  sd  x12, 96(x27)
                  sd  x13, 104(x27)
                  sd  x14, 112(x27)
                  sd  x15, 120(x27)
                  sd  x16, 128(x27)
                  sd  x17, 136(x27)
                  sd  x18, 144(x27)
                  sd  x19, 152(x27)
                  sd  x20, 160(x27)
                  sd  x21, 168(x27)
                  sd  x22, 176(x27)
                  sd  x23, 184(x27)
                  sd  x24, 192(x27)
                  sd  x25, 200(x27)
                  sd  x26, 208(x27)
                  sd  x27, 216(x27)
                  sd  x28, 224(x27)
                  sd  x29, 232(x27)
                  sd  x30, 240(x27)
                  sd  x31, 248(x27)
                  add x31, x27, zero
                  csrr x14, 0x342 # MCAUSE
                  srli x14, x14, 0x3f
                  beqz x14, 1f
                  j mmode_intr_handler
                  1: la x9, test_done
                  jalr x0, x9, 0

mmode_intr_vector_11:
                  addi x31, x31, -4
                  sd  x27, (x31)
                  add x27, x31, zero
                  addi x27, x27, -256
                  sd  x1, 8(x27)
                  sd  x2, 16(x27)
                  sd  x3, 24(x27)
                  sd  x4, 32(x27)
                  sd  x5, 40(x27)
                  sd  x6, 48(x27)
                  sd  x7, 56(x27)
                  sd  x8, 64(x27)
                  sd  x9, 72(x27)
                  sd  x10, 80(x27)
                  sd  x11, 88(x27)
                  sd  x12, 96(x27)
                  sd  x13, 104(x27)
                  sd  x14, 112(x27)
                  sd  x15, 120(x27)
                  sd  x16, 128(x27)
                  sd  x17, 136(x27)
                  sd  x18, 144(x27)
                  sd  x19, 152(x27)
                  sd  x20, 160(x27)
                  sd  x21, 168(x27)
                  sd  x22, 176(x27)
                  sd  x23, 184(x27)
                  sd  x24, 192(x27)
                  sd  x25, 200(x27)
                  sd  x26, 208(x27)
                  sd  x27, 216(x27)
                  sd  x28, 224(x27)
                  sd  x29, 232(x27)
                  sd  x30, 240(x27)
                  sd  x31, 248(x27)
                  add x31, x27, zero
                  csrr x14, 0x342 # MCAUSE
                  srli x14, x14, 0x3f
                  beqz x14, 1f
                  j mmode_intr_handler
                  1: la x9, test_done
                  jalr x0, x9, 0

mmode_intr_vector_12:
                  addi x31, x31, -4
                  sd  x27, (x31)
                  add x27, x31, zero
                  addi x27, x27, -256
                  sd  x1, 8(x27)
                  sd  x2, 16(x27)
                  sd  x3, 24(x27)
                  sd  x4, 32(x27)
                  sd  x5, 40(x27)
                  sd  x6, 48(x27)
                  sd  x7, 56(x27)
                  sd  x8, 64(x27)
                  sd  x9, 72(x27)
                  sd  x10, 80(x27)
                  sd  x11, 88(x27)
                  sd  x12, 96(x27)
                  sd  x13, 104(x27)
                  sd  x14, 112(x27)
                  sd  x15, 120(x27)
                  sd  x16, 128(x27)
                  sd  x17, 136(x27)
                  sd  x18, 144(x27)
                  sd  x19, 152(x27)
                  sd  x20, 160(x27)
                  sd  x21, 168(x27)
                  sd  x22, 176(x27)
                  sd  x23, 184(x27)
                  sd  x24, 192(x27)
                  sd  x25, 200(x27)
                  sd  x26, 208(x27)
                  sd  x27, 216(x27)
                  sd  x28, 224(x27)
                  sd  x29, 232(x27)
                  sd  x30, 240(x27)
                  sd  x31, 248(x27)
                  add x31, x27, zero
                  csrr x14, 0x342 # MCAUSE
                  srli x14, x14, 0x3f
                  beqz x14, 1f
                  j mmode_intr_handler
                  1: la x9, test_done
                  jalr x0, x9, 0

mmode_intr_vector_13:
                  addi x31, x31, -4
                  sd  x27, (x31)
                  add x27, x31, zero
                  addi x27, x27, -256
                  sd  x1, 8(x27)
                  sd  x2, 16(x27)
                  sd  x3, 24(x27)
                  sd  x4, 32(x27)
                  sd  x5, 40(x27)
                  sd  x6, 48(x27)
                  sd  x7, 56(x27)
                  sd  x8, 64(x27)
                  sd  x9, 72(x27)
                  sd  x10, 80(x27)
                  sd  x11, 88(x27)
                  sd  x12, 96(x27)
                  sd  x13, 104(x27)
                  sd  x14, 112(x27)
                  sd  x15, 120(x27)
                  sd  x16, 128(x27)
                  sd  x17, 136(x27)
                  sd  x18, 144(x27)
                  sd  x19, 152(x27)
                  sd  x20, 160(x27)
                  sd  x21, 168(x27)
                  sd  x22, 176(x27)
                  sd  x23, 184(x27)
                  sd  x24, 192(x27)
                  sd  x25, 200(x27)
                  sd  x26, 208(x27)
                  sd  x27, 216(x27)
                  sd  x28, 224(x27)
                  sd  x29, 232(x27)
                  sd  x30, 240(x27)
                  sd  x31, 248(x27)
                  add x31, x27, zero
                  csrr x14, 0x342 # MCAUSE
                  srli x14, x14, 0x3f
                  beqz x14, 1f
                  j mmode_intr_handler
                  1: la x9, test_done
                  jalr x0, x9, 0

mmode_intr_vector_14:
                  addi x31, x31, -4
                  sd  x27, (x31)
                  add x27, x31, zero
                  addi x27, x27, -256
                  sd  x1, 8(x27)
                  sd  x2, 16(x27)
                  sd  x3, 24(x27)
                  sd  x4, 32(x27)
                  sd  x5, 40(x27)
                  sd  x6, 48(x27)
                  sd  x7, 56(x27)
                  sd  x8, 64(x27)
                  sd  x9, 72(x27)
                  sd  x10, 80(x27)
                  sd  x11, 88(x27)
                  sd  x12, 96(x27)
                  sd  x13, 104(x27)
                  sd  x14, 112(x27)
                  sd  x15, 120(x27)
                  sd  x16, 128(x27)
                  sd  x17, 136(x27)
                  sd  x18, 144(x27)
                  sd  x19, 152(x27)
                  sd  x20, 160(x27)
                  sd  x21, 168(x27)
                  sd  x22, 176(x27)
                  sd  x23, 184(x27)
                  sd  x24, 192(x27)
                  sd  x25, 200(x27)
                  sd  x26, 208(x27)
                  sd  x27, 216(x27)
                  sd  x28, 224(x27)
                  sd  x29, 232(x27)
                  sd  x30, 240(x27)
                  sd  x31, 248(x27)
                  add x31, x27, zero
                  csrr x14, 0x342 # MCAUSE
                  srli x14, x14, 0x3f
                  beqz x14, 1f
                  j mmode_intr_handler
                  1: la x9, test_done
                  jalr x0, x9, 0

mmode_intr_vector_15:
                  addi x31, x31, -4
                  sd  x27, (x31)
                  add x27, x31, zero
                  addi x27, x27, -256
                  sd  x1, 8(x27)
                  sd  x2, 16(x27)
                  sd  x3, 24(x27)
                  sd  x4, 32(x27)
                  sd  x5, 40(x27)
                  sd  x6, 48(x27)
                  sd  x7, 56(x27)
                  sd  x8, 64(x27)
                  sd  x9, 72(x27)
                  sd  x10, 80(x27)
                  sd  x11, 88(x27)
                  sd  x12, 96(x27)
                  sd  x13, 104(x27)
                  sd  x14, 112(x27)
                  sd  x15, 120(x27)
                  sd  x16, 128(x27)
                  sd  x17, 136(x27)
                  sd  x18, 144(x27)
                  sd  x19, 152(x27)
                  sd  x20, 160(x27)
                  sd  x21, 168(x27)
                  sd  x22, 176(x27)
                  sd  x23, 184(x27)
                  sd  x24, 192(x27)
                  sd  x25, 200(x27)
                  sd  x26, 208(x27)
                  sd  x27, 216(x27)
                  sd  x28, 224(x27)
                  sd  x29, 232(x27)
                  sd  x30, 240(x27)
                  sd  x31, 248(x27)
                  add x31, x27, zero
                  csrr x14, 0x342 # MCAUSE
                  srli x14, x14, 0x3f
                  beqz x14, 1f
                  j mmode_intr_handler
                  1: la x9, test_done
                  jalr x0, x9, 0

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
                  addi x31, x31, -4
                  sd  x27, (x31)
                  add x27, x31, zero
                  addi x27, x27, -256
                  sd  x1, 8(x27)
                  sd  x2, 16(x27)
                  sd  x3, 24(x27)
                  sd  x4, 32(x27)
                  sd  x5, 40(x27)
                  sd  x6, 48(x27)
                  sd  x7, 56(x27)
                  sd  x8, 64(x27)
                  sd  x9, 72(x27)
                  sd  x10, 80(x27)
                  sd  x11, 88(x27)
                  sd  x12, 96(x27)
                  sd  x13, 104(x27)
                  sd  x14, 112(x27)
                  sd  x15, 120(x27)
                  sd  x16, 128(x27)
                  sd  x17, 136(x27)
                  sd  x18, 144(x27)
                  sd  x19, 152(x27)
                  sd  x20, 160(x27)
                  sd  x21, 168(x27)
                  sd  x22, 176(x27)
                  sd  x23, 184(x27)
                  sd  x24, 192(x27)
                  sd  x25, 200(x27)
                  sd  x26, 208(x27)
                  sd  x27, 216(x27)
                  sd  x28, 224(x27)
                  sd  x29, 232(x27)
                  sd  x30, 240(x27)
                  sd  x31, 248(x27)
                  add x31, x27, zero
                  csrr x14, 0x341 # MEPC
                  csrr x14, 0x342 # MCAUSE
                  li x18, 0x3 # BREAKPOINT
                  beq x14, x18, ebreak_handler
                  li x18, 0x8 # ECALL_UMODE
                  beq x14, x18, ecall_handler
                  li x18, 0x9 # ECALL_SMODE
                  beq x14, x18, ecall_handler
                  li x18, 0xb # ECALL_MMODE
                  beq x14, x18, ecall_handler
                  li x18, 0x1
                  beq x14, x18, instr_fault_handler
                  li x18, 0x5
                  beq x14, x18, load_fault_handler
                  li x18, 0x7
                  beq x14, x18, store_fault_handler
                  li x18, 0xc
                  beq x14, x18, pt_fault_handler
                  li x18, 0xd
                  beq x14, x18, pt_fault_handler
                  li x18, 0xf
                  beq x14, x18, pt_fault_handler
                  li x18, 0x2 # ILLEGAL_INSTRUCTION
                  beq x14, x18, illegal_instr_handler
                  csrr x18, 0x343 # MTVAL
                  1: la x9, test_done
                  jalr x1, x9, 0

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
                  la x9, write_tohost
                  jalr x0, x9, 0

instr_fault_handler:
                  add x27, x31, zero
                  ld  x1, 8(x27)
                  ld  x2, 16(x27)
                  ld  x3, 24(x27)
                  ld  x4, 32(x27)
                  ld  x5, 40(x27)
                  ld  x6, 48(x27)
                  ld  x7, 56(x27)
                  ld  x8, 64(x27)
                  ld  x9, 72(x27)
                  ld  x10, 80(x27)
                  ld  x11, 88(x27)
                  ld  x12, 96(x27)
                  ld  x13, 104(x27)
                  ld  x14, 112(x27)
                  ld  x15, 120(x27)
                  ld  x16, 128(x27)
                  ld  x17, 136(x27)
                  ld  x18, 144(x27)
                  ld  x19, 152(x27)
                  ld  x20, 160(x27)
                  ld  x21, 168(x27)
                  ld  x22, 176(x27)
                  ld  x23, 184(x27)
                  ld  x24, 192(x27)
                  ld  x25, 200(x27)
                  ld  x26, 208(x27)
                  ld  x27, 216(x27)
                  ld  x28, 224(x27)
                  ld  x29, 232(x27)
                  ld  x30, 240(x27)
                  ld  x31, 248(x27)
                  addi x27, x27, 256
                  add x31, x27, zero
                  ld  x27, (x31)
                  addi x31, x31, 4
                  mret

load_fault_handler:
                  add x27, x31, zero
                  ld  x1, 8(x27)
                  ld  x2, 16(x27)
                  ld  x3, 24(x27)
                  ld  x4, 32(x27)
                  ld  x5, 40(x27)
                  ld  x6, 48(x27)
                  ld  x7, 56(x27)
                  ld  x8, 64(x27)
                  ld  x9, 72(x27)
                  ld  x10, 80(x27)
                  ld  x11, 88(x27)
                  ld  x12, 96(x27)
                  ld  x13, 104(x27)
                  ld  x14, 112(x27)
                  ld  x15, 120(x27)
                  ld  x16, 128(x27)
                  ld  x17, 136(x27)
                  ld  x18, 144(x27)
                  ld  x19, 152(x27)
                  ld  x20, 160(x27)
                  ld  x21, 168(x27)
                  ld  x22, 176(x27)
                  ld  x23, 184(x27)
                  ld  x24, 192(x27)
                  ld  x25, 200(x27)
                  ld  x26, 208(x27)
                  ld  x27, 216(x27)
                  ld  x28, 224(x27)
                  ld  x29, 232(x27)
                  ld  x30, 240(x27)
                  ld  x31, 248(x27)
                  addi x27, x27, 256
                  add x31, x27, zero
                  ld  x27, (x31)
                  addi x31, x31, 4
                  mret

store_fault_handler:
                  add x27, x31, zero
                  ld  x1, 8(x27)
                  ld  x2, 16(x27)
                  ld  x3, 24(x27)
                  ld  x4, 32(x27)
                  ld  x5, 40(x27)
                  ld  x6, 48(x27)
                  ld  x7, 56(x27)
                  ld  x8, 64(x27)
                  ld  x9, 72(x27)
                  ld  x10, 80(x27)
                  ld  x11, 88(x27)
                  ld  x12, 96(x27)
                  ld  x13, 104(x27)
                  ld  x14, 112(x27)
                  ld  x15, 120(x27)
                  ld  x16, 128(x27)
                  ld  x17, 136(x27)
                  ld  x18, 144(x27)
                  ld  x19, 152(x27)
                  ld  x20, 160(x27)
                  ld  x21, 168(x27)
                  ld  x22, 176(x27)
                  ld  x23, 184(x27)
                  ld  x24, 192(x27)
                  ld  x25, 200(x27)
                  ld  x26, 208(x27)
                  ld  x27, 216(x27)
                  ld  x28, 224(x27)
                  ld  x29, 232(x27)
                  ld  x30, 240(x27)
                  ld  x31, 248(x27)
                  addi x27, x27, 256
                  add x31, x27, zero
                  ld  x27, (x31)
                  addi x31, x31, 4
                  mret

ebreak_handler:   
                  csrr  x14, 0x341
                  addi  x14, x14, 4
                  csrw  0x341, x14
                  add x27, x31, zero
                  ld  x1, 8(x27)
                  ld  x2, 16(x27)
                  ld  x3, 24(x27)
                  ld  x4, 32(x27)
                  ld  x5, 40(x27)
                  ld  x6, 48(x27)
                  ld  x7, 56(x27)
                  ld  x8, 64(x27)
                  ld  x9, 72(x27)
                  ld  x10, 80(x27)
                  ld  x11, 88(x27)
                  ld  x12, 96(x27)
                  ld  x13, 104(x27)
                  ld  x14, 112(x27)
                  ld  x15, 120(x27)
                  ld  x16, 128(x27)
                  ld  x17, 136(x27)
                  ld  x18, 144(x27)
                  ld  x19, 152(x27)
                  ld  x20, 160(x27)
                  ld  x21, 168(x27)
                  ld  x22, 176(x27)
                  ld  x23, 184(x27)
                  ld  x24, 192(x27)
                  ld  x25, 200(x27)
                  ld  x26, 208(x27)
                  ld  x27, 216(x27)
                  ld  x28, 224(x27)
                  ld  x29, 232(x27)
                  ld  x30, 240(x27)
                  ld  x31, 248(x27)
                  addi x27, x27, 256
                  add x31, x27, zero
                  ld  x27, (x31)
                  addi x31, x31, 4
                  mret

illegal_instr_handler:
                  csrr  x14, 0x341
                  addi  x14, x14, 4
                  csrw  0x341, x14
                  add x27, x31, zero
                  ld  x1, 8(x27)
                  ld  x2, 16(x27)
                  ld  x3, 24(x27)
                  ld  x4, 32(x27)
                  ld  x5, 40(x27)
                  ld  x6, 48(x27)
                  ld  x7, 56(x27)
                  ld  x8, 64(x27)
                  ld  x9, 72(x27)
                  ld  x10, 80(x27)
                  ld  x11, 88(x27)
                  ld  x12, 96(x27)
                  ld  x13, 104(x27)
                  ld  x14, 112(x27)
                  ld  x15, 120(x27)
                  ld  x16, 128(x27)
                  ld  x17, 136(x27)
                  ld  x18, 144(x27)
                  ld  x19, 152(x27)
                  ld  x20, 160(x27)
                  ld  x21, 168(x27)
                  ld  x22, 176(x27)
                  ld  x23, 184(x27)
                  ld  x24, 192(x27)
                  ld  x25, 200(x27)
                  ld  x26, 208(x27)
                  ld  x27, 216(x27)
                  ld  x28, 224(x27)
                  ld  x29, 232(x27)
                  ld  x30, 240(x27)
                  ld  x31, 248(x27)
                  addi x27, x27, 256
                  add x31, x27, zero
                  ld  x27, (x31)
                  addi x31, x31, 4
                  mret

pt_fault_handler: 
                  nop

.align 2
mmode_intr_handler:
                  csrr  x14, 0x300 # MSTATUS;
                  csrr  x14, 0x304 # MIE;
                  csrr  x14, 0x344 # MIP;
                  csrrc x14, 0x344, x14 # MIP;
                  add x27, x31, zero
                  ld  x1, 8(x27)
                  ld  x2, 16(x27)
                  ld  x3, 24(x27)
                  ld  x4, 32(x27)
                  ld  x5, 40(x27)
                  ld  x6, 48(x27)
                  ld  x7, 56(x27)
                  ld  x8, 64(x27)
                  ld  x9, 72(x27)
                  ld  x10, 80(x27)
                  ld  x11, 88(x27)
                  ld  x12, 96(x27)
                  ld  x13, 104(x27)
                  ld  x14, 112(x27)
                  ld  x15, 120(x27)
                  ld  x16, 128(x27)
                  ld  x17, 136(x27)
                  ld  x18, 144(x27)
                  ld  x19, 152(x27)
                  ld  x20, 160(x27)
                  ld  x21, 168(x27)
                  ld  x22, 176(x27)
                  ld  x23, 184(x27)
                  ld  x24, 192(x27)
                  ld  x25, 200(x27)
                  ld  x26, 208(x27)
                  ld  x27, 216(x27)
                  ld  x28, 224(x27)
                  ld  x29, 232(x27)
                  ld  x30, 240(x27)
                  ld  x31, 248(x27)
                  addi x27, x27, 256
                  add x31, x27, zero
                  ld  x27, (x31)
                  addi x31, x31, 4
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
