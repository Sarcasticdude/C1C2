.include "user_define.h"
.globl _start
.section .text
_start:           
                  .include "user_init.s"
                  csrr x5, 0xf14
                  li x6, 0
                  beq x5, x6, 0f

0: la x30, h0_start
jalr x0, x30, 0
h0_start:
                  li x17, 0x8000000000001105
                  csrw 0x301, x17
kernel_sp:        
                  la x22, kernel_stack_end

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
                  li x1, 0xa
                  li x2, 0xff36d413
                  li x3, 0xf0f0db86
                  li x4, 0xf4c928bc
                  li x5, 0x0
                  li x6, 0xc954253b
                  li x7, 0x0
                  li x8, 0x0
                  li x9, 0xd69a470b
                  li x10, 0x0
                  li x11, 0x8681cba2
                  li x12, 0x0
                  li x13, 0x0
                  li x14, 0xf00d9a50
                  li x15, 0x530d2bd0
                  li x16, 0xf
                  li x17, 0x0
                  li x18, 0x9
                  li x20, 0x1
                  li x21, 0xc6e0a9d1
                  li x23, 0xff52c7f6
                  li x24, 0xf5b796e2
                  li x25, 0x0
                  li x26, 0x0
                  li x27, 0x80000000
                  li x28, 0x41cb565d
                  li x29, 0xf2d04e7c
                  li x30, 0xf
                  li x31, 0xfb66400d
                  la x19, user_stack_end
main:             la           a7, sub_4
                  csrrc        t2, 0x340, s7
                  andi         s2, a7, 175
                  c.or         s1, a5
                  sllw         a6, tp, gp
                  add          a0, gp, tp
                  c.subw       s1, a0
                  sraw         a5, t5, t3
                  addi         a7, a7, 591
                  sll          s2, s5, a6
                  c.subw       a4, s1
main_j3:          jalr         s10, a7, -590 #jump main -> sub_4
                  divuw        a5, t4, s11
                  c.subw       s0, a0
                  sll          gp, a1, ra
                  srlw         s4, a0, s10
                  la           s8, sub_3
                  div          a1, tp, a5
                  addi         s8, s8, 763
                  csrrsi       tp, 0x340, 0
                  auipc        a1, 932851
main_j4:          jalr         s10, s8, -762 #jump main -> sub_3
                  remuw        a0, gp, t1
                  or           t1, s6, a3
                  c.slli       sp, 20
                  sraw         s10, gp, t1
                  addi         tp, s6, 850
                  add          t1, s1, a1
                  la           t0, sub_5
                  sra          a7, tp, zero
                  mulhsu       a1, s0, a3
                  addi         t0, t0, 547
                  csrrwi       s7, 0x340, 7
                  slliw        s1, t1, 8
main_j5:          jalr         s10, t0, -547 #jump main -> sub_5
                  la           sp, region_0+1821 #start riscv_load_store_hazard_instr_stream_0
                  sb           sp, -316(sp)
                  lb           a7, -1351(sp)
                  lb           a6, -1421(sp)
                  sb           s10, -780(sp)
                  lbu          t2, -169(sp)
                  lw           a6, -169(sp)
                  lbu          ra, -1316(sp)
                  sb           a7, -1316(sp)
                  c.subw       a3, a1
                  lbu          zero, -1014(sp)
                  sb           t0, -1014(sp)
                  lb           a7, -1014(sp)
                  sb           s8, -22(sp)
                  sd           t3, -949(sp)
                  lhu          s5, -871(sp)
                  lb           ra, -248(sp)
                  auipc        zero, 262810
                  div          s8, a5, tp
                  c.addw       a3, a3
                  sh           t0, -153(sp)
                  lh           t1, -25(sp)
                  lbu          ra, -1093(sp) #end riscv_load_store_hazard_instr_stream_0
                  la           s7, region_1+935 #start riscv_load_store_rand_instr_stream_1
                  lw           s11, 13(s7)
                  sb           t5, -1(s7)
                  lbu          a5, 16(s7)
                  srli         s5, ra, 25
                  lbu          sp, -14(s7)
                  c.addiw      a0, 7
                  lbu          t6, -5(s7)
                  sb           s0, 15(s7)
                  lbu          a4, -6(s7)
                  c.srai       a2, 14
                  lbu          a6, 0(s7)
                  sraw         a1, a0, ra
                  c.srli       a0, 18
                  c.addi       s10, -1
                  sb           t3, -4(s7)
                  ori          s1, a6, -701
                  sd           a7, -7(s7)
                  lh           t2, -9(s7)
                  mulhu        s10, gp, ra
                  c.subw       a1, s0
                  sllw         t1, s10, a3
                  c.or         a0, s1
                  srli         s10, t5, 62
                  slliw        s9, s1, 12
                  lh           a2, 5(s7)
                  c.xor        a5, a5
                  mulhu        t3, t0, t1
                  c.li         s0, 23
                  c.xor        s1, a5
                  lb           a0, 1(s7)
                  remw         tp, t5, a1
                  sh           a7, 3(s7)
                  .4byte 0x00100073 # ebreak
                  rem          s9, a4, a5
                  csrrsi       t1, 0x340, 11
                  lb           s1, 2(s7)
                  lbu          zero, -8(s7)
                  c.addi16sp   sp, -16
                  c.slli       t3, 14
                  sh           a2, -3(s7)
                  srl          sp, s1, a5
                  sltu         t6, t4, t2
                  lh           a6, 11(s7)
                  sb           a7, 10(s7) #end riscv_load_store_rand_instr_stream_1
                  la           a2, region_1+554 #start load_store_instr_stream_0
                  lbu          a1, 235(a2)
                  la           t2, region_1+931 #start load_store_instr_stream_1
                  lwu          a7, 78(a2)
                  lb           s1, 618(t2)
                  sb           s1, 676(t2)
                  sb           sp, 168(a2)
                  lw           s10, 853(t2)
                  sb           s4, 39(a2)
                  lhu          gp, 10(a2)
                  sh           s2, -89(t2)
                  sb           a3, 117(a2)
                  lbu          t6, 294(t2)
                  lw           a7, 885(t2)
                  lbu          a5, -109(a2)
                  lbu          a5, -728(t2)
                  lb           s11, 801(t2)
                  lb           s0, -689(t2) #end load_store_instr_stream_1
                  lbu          a1, -145(a2) #end load_store_instr_stream_0
                  la           sp, region_0+1925 #start riscv_hazard_instr_stream_3
                  sb           t3, -76(sp)
                  srli         gp, a3, 22
                  andi         t3, a3, -448
                  sltu         s2, s2, s7
                  mulhu        s2, s2, s4
                  sb           t3, -146(sp)
                  lhu          a3, -145(sp)
                  sb           gp, -42(sp)
                  csrrc        a3, 0x340, a3
                  lbu          a3, -198(sp)
                  remuw        gp, s7, s4
                  c.addw       a3, a3
                  sltu         s7, s2, t3
                  srlw         s4, a3, t3
                  divu         s7, gp, s2
                  c.slli       gp, 5
                  lbu          t3, -161(sp)
                  lbu          s4, -189(sp)
                  c.lui        s2, 29
                  sh           s7, -45(sp)
                  csrrw        s4, 0x340, s7
                  divu         gp, s7, s4
                  mul          s2, s2, a3
                  mulw         s2, s2, s4
                  sw           a3, -5(sp)
                  lb           gp, -78(sp)
                  c.andi       a3, 13
                  lhu          s4, -113(sp)
                  c.slli       s2, 18
                  lbu          s2, -62(sp)
                  sh           t3, -127(sp)
                  c.xor        a3, a3
                  xor          a3, s2, t3
                  sb           s2, 70(sp)
                  lbu          a3, -101(sp)
                  lbu          s7, -6(sp)
                  lb           s7, -142(sp)
                  divw         s4, a3, s7
                  csrrwi       t3, 0x340, 5
                  lb           a3, -58(sp)
                  csrrc        a3, 0x340, s2
                  sraw         s7, gp, s2
                  sd           s7, -69(sp)
                  slli         s7, s4, 8
                  add          t3, s2, t3
                  c.lui        s2, 28
                  sb           s7, -162(sp) #end riscv_hazard_instr_stream_3
main_7:           jal          s10, 16f
0:                c.j          20f
1:                c.j          7f
2:                jal          s11, 3f
3:                c.j          14f
4:                jal          a2, 12f
5:                jal          gp, 23f
6:                c.j          10f
7:                c.j          18f
8:                jal          ra, 22f
9:                jal          ra, 21f
10:               jal          t1, 17f
11:               c.j          24f
12:               c.j          8b
13:               jal          ra, 2b
14:               c.j          15f
15:               c.j          1b
16:               c.j          9b
17:               jal          gp, 0b
18:               jal          ra, 5b
19:               jal          tp, 13b
20:               c.j          11b
21:               jal          ra, 19b
22:               jal          ra, 6b
23:               jal          t1, 4b
24:               mul          a7, s7, sp
                  la           s4, region_0+1434 #start riscv_load_store_hazard_instr_stream_3
                  sh           s0, 26(s4)
                  sb           tp, 36(s4)
                  sb           s6, 36(s4)
                  c.addi       t6, -1
                  sb           a3, 13(s4)
                  sb           ra, 26(s4)
                  lbu          s2, 26(s4)
                  lb           tp, 63(s4)
                  lb           a3, 33(s4)
                  lb           tp, 33(s4)
                  c.and        a0, a2
                  sb           s3, 33(s4)
                  lbu          s10, 33(s4)
                  lw           s11, 18(s4)
                  lh           a7, -16(s4)
                  sb           t5, -16(s4)
                  sb           a2, -11(s4)
                  sb           s6, -11(s4)
                  sh           s5, -62(s4)
                  lw           s10, -62(s4)
                  sb           t6, -62(s4)
                  lbu          gp, -62(s4) #end riscv_load_store_hazard_instr_stream_3
                  la           t0, region_1+153 #start riscv_load_store_rand_instr_stream_4
                  sw           tp, 1571(t0)
                  sb           s4, 1064(t0)
                  lbu          s5, 1388(t0)
                  lb           a5, -50(t0)
                  sll          a4, s4, gp
                  lbu          tp, -83(t0)
                  c.nop
                  c.slli       t3, 29
                  sh           zero, 265(t0)
                  lb           a3, 889(t0)
                  rem          zero, sp, s6
                  fence
                  lbu          s5, 378(t0)
                  addi         gp, t4, -892
                  lbu          s9, 243(t0)
                  slti         a0, s8, -1004
                  lb           s10, 1700(t0)
                  c.xor        a0, a2
                  sb           s4, 477(t0)
                  lbu          t1, 896(t0)
                  lb           s8, 1391(t0)
                  c.nop
                  c.srai       s0, 4
                  lhu          s11, 729(t0)
                  sllw         s11, a3, a3
                  sraiw        a1, a3, 16
                  xori         a2, s4, 1671
                  lb           s0, 818(t0)
                  c.srai       a2, 2
                  lb           a7, 822(t0)
                  addiw        t3, a6, 790
                  .4byte 0x00100073 # ebreak
                  sllw         s7, tp, s6
                  lb           tp, 1698(t0)
                  sh           s3, -103(t0)
                  c.addw       a4, a0
                  xor          zero, a6, a1
                  c.or         a3, a4
                  c.nop
                  rem          sp, tp, s9
                  sb           t4, 1494(t0)
                  sb           t4, 1253(t0)
                  c.sub        a5, a4
                  lbu          s2, 1346(t0)
                  slti         zero, a0, 608
                  c.nop
                  sb           a4, 204(t0)
                  slt          a1, t1, s9
                  subw         s7, tp, gp
                  sb           s6, 1538(t0)
                  lb           a1, 740(t0)
                  lbu          s7, 98(t0)
                  lbu          gp, 981(t0)
                  auipc        t1, 778913
                  lb           zero, 510(t0)
                  lh           s4, 99(t0)
                  divw         s10, a4, s11
                  c.xor        a2, a3
                  sb           a1, 786(t0)
                  lbu          s9, 1561(t0) #end riscv_load_store_rand_instr_stream_4
                  la           ra, region_1+1529 #start riscv_load_store_hazard_instr_stream_4
                  lb           s5, 1(ra)
                  lb           s4, -8(ra)
                  c.sub        a0, a5
                  lb           s11, -8(ra)
                  auipc        s10, 971182
                  lbu          a3, -7(ra)
                  lh           t0, -7(ra)
                  lbu          a1, -7(ra)
                  lh           s11, -7(ra)
                  lb           gp, -7(ra)
                  sb           s5, 6(ra)
                  sw           a1, 11(ra)
                  lbu          s1, 11(ra)
                  sw           s4, 11(ra) #end riscv_load_store_hazard_instr_stream_4
                  la           a3, region_0+1924 #start riscv_load_store_hazard_instr_stream_1
                  sb           gp, -245(a3)
                  lh           a6, 34(a3)
                  c.lui        t0, 28
                  sb           t2, -233(a3)
                  lbu          t0, -135(a3)
                  lh           t4, -256(a3)
                  sw           s2, -256(a3)
                  addiw        t4, s8, 555
                  lbu          s4, -231(a3)
                  lb           a4, -231(a3)
                  sb           s4, -231(a3)
                  sb           t6, -231(a3)
                  lbu          gp, -153(a3)
                  sb           a4, -153(a3)
                  c.xor        a5, a5
                  lb           a6, -115(a3)
                  lb           a0, -115(a3) #end riscv_load_store_hazard_instr_stream_1
                  la           s0, region_1+1668 #start load_store_instr_stream_1
                  la           a0, region_0+1890 #start load_store_instr_stream_0
                  sb           a4, 15(s0)
                  lb           s2, 10(s0)
                  lb           a5, -328(a0)
                  lb           zero, 9(s0)
                  sb           t4, -481(a0)
                  sb           t3, 3(s0)
                  sb           a3, -8(s0)
                  sb           a1, 5(a0)
                  lbu          t0, -13(s0)
                  lbu          s7, 9(s0)
                  lbu          a1, -1168(a0)
                  lhu          s11, 6(s0) #end load_store_instr_stream_1
                  sb           s4, -1232(a0) #end load_store_instr_stream_0
                  la           s0, region_1+1581 #start load_store_instr_stream_0
                  lbu          a5, -264(s0)
                  lh           s10, -1139(s0)
                  la           t4, region_0+1556 #start load_store_instr_stream_1
                  sb           s10, -25(t4)
                  lb           t1, -1244(s0)
                  sb           tp, -7(t4)
                  lhu          t1, -16(t4)
                  sh           s6, -339(s0)
                  lb           s11, -131(s0)
                  lbu          s11, -1263(s0)
                  lbu          t1, 47(t4)
                  lbu          gp, -648(s0)
                  lb           t2, -364(s0)
                  lhu          s7, -1425(s0)
                  sw           t5, -36(t4) #end load_store_instr_stream_1
                  sb           s2, -696(s0) #end load_store_instr_stream_0
                  la           a6, region_0+124 #start load_store_instr_stream_0
                  la           a4, region_1+1817 #start load_store_instr_stream_1
                  lbu          ra, 58(a6)
                  lbu          s4, -7(a4)
                  lb           s5, 45(a6)
                  sb           t3, 53(a4)
                  sh           s5, -28(a6)
                  sh           t5, -42(a6)
                  lb           s5, 14(a6)
                  sb           sp, 13(a4)
                  lbu          sp, -3(a6)
                  lbu          s10, -54(a4)
                  lbu          zero, -38(a4)
                  lw           s4, 36(a6)
                  sb           t2, -9(a6)
                  lb           a5, -51(a6)
                  lh           s10, 41(a4) #end load_store_instr_stream_1
                  lbu          a3, -31(a6) #end load_store_instr_stream_0
                  addi         t3, zero, -6 #init loop 0 counter
                  c.srai       a4, 2
                  mulhsu       a6, t3, t1
                  mulw         zero, s9, s8
                  fence.i
                  sll          t1, tp, t3
                  .4byte 0x00100073 # ebreak
                  c.nop
                  slli         a4, a1, 41
                  csrrsi       a1, 0x340, 0
                  c.addiw      a2, 15
                  auipc        t6, 629253
                  mulw         a6, a7, s6
                  lui          s11, 289789
                  slliw        a6, a4, 3
                  c.and        a1, a5
                  addiw        t2, t0, 178
                  c.add        s10, a5
                  addi         t0, zero, 7 #init loop 0 limit
                  c.addi       s7, -1
main_20_0_t:      c.lui        a5, 2
                  ori          s11, tp, -1392
                  addi         t3, t3, 7 #update loop 0 counter
                  xori         a2, t1, -990
                  divu         s2, s9, s6
                  ori          s1, s6, 33
                  bltu         t3, t0, main_20_0_t #branch for loop 0
                  sllw         a5, a1, a5
                  la           a3, region_1+37 #start riscv_hazard_instr_stream_2
                  sb           a0, 138(a3)
                  lb           t6, 189(a3)
                  lh           s7, 47(a3)
                  mul          s7, a0, a7
                  c.li         a5, -1
                  sb           t6, 134(a3)
                  lbu          s7, 188(a3)
                  c.addi       a5, 22
                  lhu          t2, -15(a3)
                  c.lui        t2, 1
                  sw           a7, 135(a3)
                  c.li         a7, 26
                  ld           a7, 43(a3)
                  sub          a0, a5, t6
                  csrrs        a5, 0x340, t2
                  auipc        t6, 800914
                  sll          a7, a0, a5
                  lbu          a7, 256(a3)
                  add          t6, s7, s7
                  sb           t2, 0(a3)
                  c.li         a7, 20
                  c.subw       a0, a5
                  srli         a0, t6, 28
                  mulhu        a0, s7, s7
                  sb           s7, 200(a3) #end riscv_hazard_instr_stream_2
main_6:           jal          s10, 7f
0:                jal          ra, 12f
1:                c.j          2f
2:                c.j          9f
3:                jal          ra, 10f
4:                jal          ra, 5f
5:                c.j          3b
6:                jal          ra, 4b
7:                jal          ra, 1b
8:                c.j          0b
9:                c.j          11f
10:               c.j          8b
11:               c.j          6b
12:               c.or         a5, a2
                  la           a1, region_1+1790 #start riscv_load_store_rand_instr_stream_2
                  fence
                  sh           tp, -40(a1)
                  sub          s8, t2, s10
                  c.nop
                  sw           s9, -18(a1)
                  srl          s10, s9, s4
                  c.sub        a2, s0
                  add          s1, s9, a4
                  remuw        s4, a2, t0
                  lbu          s4, 3(a1)
                  lw           t4, -38(a1)
                  sraw         a5, a6, s5
                  addiw        t4, sp, 1852
                  c.lui        a7, 29
                  lh           sp, -6(a1)
                  ld           s0, -6(a1)
                  csrrwi       a4, 0x340, 30
                  lb           s2, -17(a1)
                  lbu          a5, -40(a1)
                  csrrs        t1, 0x340, t2
                  srli         s9, s4, 4
                  c.addi       gp, 17
                  mulh         a4, t2, t3
                  srlw         a5, s8, a7
                  sb           s9, 55(a1)
                  lbu          tp, 15(a1) #end riscv_load_store_rand_instr_stream_2
main_5:           jal          s10, 5f
0:                c.j          12f
1:                c.j          10f
2:                jal          ra, 0b
3:                jal          t1, 11f
4:                jal          ra, 8f
5:                jal          tp, 4b
6:                c.j          14f
7:                c.j          1b
8:                c.j          13f
9:                jal          t1, 2b
10:               c.j          3b
11:               jal          a7, 6b
12:               jal          t1, 7b
13:               c.j          9b
14:               addw         a5, s2, a6
                  addi         s0, zero, 10 #init loop 1 counter
                  slli         s1, s6, 49
                  and          s4, a5, zero
                  addw         t2, s11, s5
                  addi         a6, zero, 14 #init loop 1 limit
                  fence.i
main_21_1_t:      remuw        a0, s10, t6
                  addi         s0, s0, 7 #update loop 1 counter
                  c.add        a4, t3
                  addi         a3, zero, 10 #init loop 0 counter
                  c.xor        a4, a4
                  addi         s10, zero, 10 #init loop 0 limit
                  c.ebreak;c.nop;
                  c.srli       a2, 21
main_21_0_t:      c.or         a4, a4
                  c.add        tp, s3
                  addi         a3, a3, -6 #update loop 0 counter
                  c.addi       a2, -1
                  bgeu         a3, s10, main_21_0_t #branch for loop 0
                  csrrwi       s8, 0x340, 3
                  blt          s0, a6, main_21_1_t #branch for loop 1
                  auipc        a1, 342406
main_9:           jal          s10, 21f
0:                jal          s7, 18f
1:                jal          ra, 5f
2:                c.j          11f
3:                c.j          24f
4:                jal          ra, 12f
5:                c.j          27f
6:                jal          ra, 20f
7:                jal          s0, 4b
8:                jal          t1, 25f
9:                jal          ra, 14f
10:               jal          t6, 17f
11:               jal          ra, 19f
12:               c.j          26f
13:               jal          s11, 22f
14:               c.j          13b
15:               jal          gp, 2b
16:               c.j          1b
17:               jal          t1, 8b
18:               jal          ra, 10b
19:               c.j          23f
20:               jal          t1, 7b
21:               c.j          0b
22:               jal          t1, 16b
23:               jal          t1, 9b
24:               jal          t1, 15b
25:               jal          ra, 6b
26:               c.j          3b
27:               c.subw       a1, a1
                  la           s5, region_1+1577 #start load_store_instr_stream_0
                  sb           tp, -515(s5)
                  lw           a4, -1489(s5)
                  la           s8, region_1+307 #start load_store_instr_stream_1
                  sb           t0, 24(s8)
                  lhu          s11, -37(s8)
                  lb           a3, -670(s5)
                  lbu          t0, -242(s5)
                  sh           s2, 63(s8)
                  sw           a7, -973(s5)
                  lw           sp, -227(s8)
                  sh           s4, 35(s8)
                  lbu          s1, -121(s8)
                  sb           s7, -738(s5)
                  lb           sp, 31(s8)
                  sb           sp, 3(s8)
                  sb           s8, -885(s5)
                  lbu          a0, 232(s8)
                  sb           sp, 16(s8) #end load_store_instr_stream_1
                  lbu          sp, 256(s5) #end load_store_instr_stream_0
                  la           a4, region_0+1696 #start riscv_hazard_instr_stream_0
                  lw           s11, -172(a4)
                  divuw        t1, a3, t6
                  lbu          t1, -95(a4)
                  lbu          a3, 97(a4)
                  sb           tp, 137(a4)
                  sb           a3, 19(a4)
                  sb           a3, -41(a4)
                  addw         s11, tp, tp
                  sllw         t6, t6, s11
                  div          t1, s11, t1
                  divu         s11, t6, s11
                  remw         t1, s11, t6
                  csrrs        s11, 0x340, tp
                  sd           s11, 152(a4)
                  lbu          s11, 183(a4)
                  sb           tp, -93(a4)
                  sllw         s11, a3, gp
                  c.addi       t6, 15
                  sra          t6, tp, gp
                  lb           tp, 212(a4)
                  div          a3, tp, gp
                  sb           tp, 95(a4)
                  lb           tp, 247(a4)
                  lbu          a3, 225(a4)
                  lb           t6, 113(a4)
                  lbu          tp, -169(a4)
                  lb           t1, -231(a4)
                  sh           gp, 68(a4)
                  lh           tp, 4(a4)
                  mulw         t1, s11, t1
                  lhu          gp, 8(a4)
                  sb           a3, -210(a4)
                  sraw         a3, t6, tp
                  sh           s11, -102(a4)
                  divuw        gp, a3, s11
                  c.ebreak;c.nop;
                  lbu          gp, -193(a4)
                  slti         gp, t1, -260
                  lb           gp, -65(a4)
                  srli         s11, gp, 5
                  sh           t6, 94(a4)
                  lb           t1, -8(a4) #end riscv_hazard_instr_stream_0
main_8:           jal          s10, 4f
0:                jal          t1, 5f
1:                c.j          17f
2:                jal          a1, 7f
3:                c.j          14f
4:                jal          t0, 9f
5:                c.j          1b
6:                jal          ra, 18f
7:                jal          ra, 10f
8:                c.j          16f
9:                c.j          19f
10:               jal          ra, 20f
11:               jal          ra, 15f
12:               jal          a1, 2b
13:               c.j          3b
14:               c.j          0b
15:               jal          ra, 13b
16:               jal          ra, 12b
17:               c.j          8b
18:               jal          ra, 11b
19:               jal          a1, 6b
20:               mulw         t6, a5, s9
                  la           s2, region_0+834 #start load_store_instr_stream_1
                  la           s9, region_0+1695 #start load_store_instr_stream_2
                  lbu          t1, 2(s9)
                  la           s0, region_0+1664 #start load_store_instr_stream_0
                  sb           a2, -9(s2)
                  sb           s11, 36(s9)
                  lb           a7, -3(s2)
                  lhu          s11, -59(s9)
                  la           a0, region_0+449 #start load_store_instr_stream_3
                  sh           a1, 110(s0)
                  lb           t2, 676(a0)
                  lb           t3, 59(s9)
                  sb           t2, 38(s9)
                  lbu          a5, -241(s0)
                  sb           a6, 1102(a0)
                  sb           s11, 121(s0)
                  lbu          a2, -403(a0)
                  lb           a2, -56(s9)
                  sb           a2, 37(s2)
                  lh           t2, 154(s0)
                  sb           a7, -64(s9) #end load_store_instr_stream_2
                  sh           s1, -4(s2)
                  lb           t0, 501(a0)
                  lbu          s5, 34(s2) #end load_store_instr_stream_1
                  lb           sp, 1239(a0)
                  lb           t0, 818(a0) #end load_store_instr_stream_3
                  lb           gp, -151(s0) #end load_store_instr_stream_0
                  la           s10, region_1+438 #start riscv_load_store_rand_instr_stream_3
                  sb           a0, 403(s10)
                  lb           a5, 358(s10)
                  lbu          a4, 1039(s10)
                  sw           a3, 890(s10)
                  sb           s1, 1127(s10)
                  lbu          s11, 437(s10)
                  srai         s8, t3, 41
                  lb           a3, -151(s10)
                  lbu          t1, 272(s10)
                  remu         s8, zero, s1
                  lbu          a3, -129(s10)
                  lb           a2, 1224(s10)
                  c.lui        tp, 28
                  sraiw        tp, s11, 2
                  lb           a3, 45(s10)
                  lhu          tp, 1188(s10)
                  sb           a6, 1291(s10)
                  c.srli       s1, 30
                  lhu          ra, 1436(s10)
                  sb           s9, 1005(s10)
                  lb           a5, 1105(s10)
                  slt          s4, t0, s9
                  sb           s4, 1317(s10)
                  c.ebreak;c.nop;
                  lh           a6, 24(s10)
                  c.srai       s0, 3
                  xori         ra, t6, -1858
                  c.addw       s1, a2
                  lw           a3, 418(s10)
                  sb           a6, 233(s10)
                  lb           gp, 1024(s10)
                  lh           s7, 1100(s10)
                  lbu          gp, 1523(s10)
                  lhu          gp, 762(s10)
                  lhu          gp, 40(s10)
                  csrrc        s0, 0x340, ra
                  lbu          t2, 1503(s10) #end riscv_load_store_rand_instr_stream_3
                  la           t6, region_0+320 #start load_store_instr_stream_1
                  sb           t1, -15(t6)
                  la           s1, region_0+1222 #start load_store_instr_stream_0
                  sb           s2, -10(s1)
                  lbu          s10, 129(t6)
                  sh           t1, 4(s1)
                  lh           a3, 16(s1)
                  lhu          a6, 8(s1)
                  sb           s2, -13(s1)
                  lh           ra, -14(t6)
                  lbu          s0, -73(t6)
                  lbu          s0, -1(s1)
                  lbu          a7, 3(s1)
                  sb           s6, 1(s1)
                  sw           t4, -196(t6)
                  sb           sp, 153(t6)
                  lb           a2, -59(t6) #end load_store_instr_stream_1
                  lhu          zero, -12(s1) #end load_store_instr_stream_0
                  la           sp, region_1+727 #start riscv_hazard_instr_stream_1
                  mulh         t0, s0, s11
                  nop
                  divw         a2, t0, s11
                  sw           s11, 705(sp)
                  c.subw       a2, s0
                  remu         t0, s11, s0
                  sb           s11, -96(sp)
                  lbu          s0, -510(sp)
                  sllw         t3, s11, a2
                  srliw        s11, t3, 26
                  sb           a2, 572(sp)
                  sb           t0, -129(sp)
                  lb           s11, 164(sp)
                  lb           s11, 170(sp)
                  auipc        t3, 280135
                  addw         a2, s0, t0
                  xor          t3, a2, s11
                  lb           t0, 1181(sp)
                  c.addw       a2, s0
                  fence
                  c.srli       s0, 1
                  lb           s0, -220(sp)
                  sb           a7, -368(sp)
                  c.add        t3, s0
                  c.li         a7, -1
                  c.slli       a2, 22
                  sh           a2, -451(sp)
                  slli         a7, s11, 21
                  lh           s11, -141(sp)
                  lbu          a7, -593(sp)
                  srlw         t3, a7, a7
                  lb           t3, 1210(sp)
                  csrrc        s0, 0x340, t0
                  lbu          s0, 154(sp) #end riscv_hazard_instr_stream_1
                  la           s1, region_1+1570 #start load_store_instr_stream_0
                  la           s10, region_0+908 #start load_store_instr_stream_1
                  sh           t1, -8(s10)
                  lbu          t6, -69(s1)
                  lw           s8, -134(s1)
                  sb           s5, -3(s10)
                  sh           s1, -4(s10)
                  lh           a2, -128(s1)
                  lbu          s7, 7(s10)
                  lbu          a1, 7(s10)
                  lbu          s4, -1(s10)
                  lhu          s5, 230(s1)
                  lbu          a7, -3(s10)
                  sh           s10, -6(s10) #end load_store_instr_stream_1
                  lb           s11, -21(s1)
                  lhu          t3, 170(s1) #end load_store_instr_stream_0
                  la           s10, region_0+482 #start riscv_load_store_hazard_instr_stream_2
                  lb           s11, 0(s10)
                  lb           t1, 0(s10)
                  sh           ra, 0(s10)
                  lb           s9, 0(s10)
                  lh           a3, 0(s10)
                  lb           a6, -8(s10)
                  lb           a0, -8(s10)
                  lh           a3, -8(s10)
                  c.nop
                  fence
                  lb           s0, -8(s10)
                  srli         a6, a5, 23
                  lhu          a5, -8(s10)
                  lb           s5, 8(s10)
                  lhu          s7, 8(s10)
                  lwu          a6, -2(s10)
                  sh           a1, 10(s10)
                  lh           zero, 10(s10)
                  lbu          s4, -13(s10) #end riscv_load_store_hazard_instr_stream_2
                  la           sp, region_1+1488 #start riscv_load_store_rand_instr_stream_0
                  lbu          t3, 121(sp)
                  lbu          s5, -843(sp)
                  sraiw        a2, ra, 23
                  sh           a6, -304(sp)
                  lb           s7, -787(sp)
                  sb           a1, -600(sp)
                  sra          t2, a3, s6
                  sb           t4, -1022(sp)
                  mul          t2, a7, t6
                  c.sdsp       ra, 80(sp)
                  c.subw       a5, s1
                  ori          t3, t5, -456
                  lb           a1, 271(sp)
                  lhu          t4, -1394(sp)
                  srl          a0, s9, t4
                  sh           sp, 444(sp)
                  lbu          gp, -931(sp)
                  c.mv         gp, gp
                  lbu          s11, -935(sp)
                  divuw        ra, s3, gp
                  sub          zero, a7, tp
                  lbu          zero, -1401(sp)
                  addw         s1, t0, a6
                  lbu          s9, 255(sp) #end riscv_load_store_rand_instr_stream_0
                  addi         t3, zero, 6 #init loop 0 counter
                  and          a7, t0, a7
                  addi         s4, zero, 9 #init loop 0 limit
                  csrrc        s7, 0x340, s8
main_22_0_t:      c.li         ra, -1
                  addi         t3, t3, 1 #update loop 0 counter
                  blt          t3, s4, main_22_0_t #branch for loop 0
                  csrrc        a5, 0x340, a4
                  mul          t1, s2, s5
                  divu         s9, t3, s10
                  mul          a5, a1, t0
                  c.beqz       a0, 4f
4:                c.srai       a2, 4
                  remuw        zero, s4, sp
                  csrrs        s4, 0x340, s9
                  c.ebreak;c.nop;
                  slt          tp, gp, a3
                  csrrci       t3, 0x340, 0
                  mulhsu       t2, s4, t0
                  c.srai       a3, 28
                  blt          s3, t5, 24f
                  c.addi       s1, -1
                  slli         t1, tp, 1
                  c.or         s0, a3
                  c.beqz       a2, 20f
                  slliw        a1, a1, 11
                  c.and        s1, a2
                  sltiu        s9, a1, -2037
20:               addi         s7, s3, -237
                  addi         a4, t1, 1322
                  c.andi       s1, -1
                  c.and        a3, a0
24:               c.nop
                  csrrsi       a3, 0x340, 3
                  c.addw       a4, a1
                  sub          t0, s3, gp
                  divu         ra, t4, t5
                  c.slli       a5, 1
                  auipc        s8, 698161
                  nop
                  divu         t6, s7, s7
                  c.andi       s0, 21
                  beq          a7, s2, 35f
35:               remw         a3, tp, a2
                  c.xor        s0, a2
                  csrrw        a3, 0x340, gp
                  bne          t6, s2, 57f
                  remuw        a3, s6, s7
                  divu         a0, s8, a5
                  mulhsu       a7, s10, ra
                  srlw         a4, s5, t0
                  bgeu         gp, ra, 44f
44:               mul          sp, a2, ra
                  beq          s3, s9, 59f
                  c.mv         t0, a2
                  c.xor        a5, a5
                  csrrwi       a0, 0x340, 23
                  nop
                  divw         t2, a2, t0
                  blt          tp, t1, 62f
                  xor          a7, t6, sp
                  slli         s5, sp, 12
                  c.srai       a2, 30
                  mulh         gp, s4, s6
                  sraiw        s11, s9, 28
57:               rem          a5, s6, ra
                  or           tp, a5, t2
59:               sll          s11, s10, gp
                  srli         s11, s0, 19
                  c.addiw      t0, 0
62:               xori         t6, ra, -212
                  c.andi       s1, 0
                  srli         zero, s6, 61
                  c.ebreak;c.nop;
                  c.li         t2, 0
                  csrrwi       t4, 0x340, 4
                  rem          t2, s7, t3
                  c.or         a1, a1
                  c.li         t6, -1
                  remu         s11, s11, a1
                  auipc        s7, 1004530
                  beq          t6, zero, 75f
                  sltiu        s7, s1, -602
75:               blt          s4, t5, 91f
                  xori         s4, zero, -1729
                  sllw         s8, a3, a0
                  blt          s11, a3, 91f
                  c.addi4spn   s1, sp, 48
                  andi         s8, s1, 265
                  mulw         s5, t2, t2
                  sllw         zero, s3, tp
                  bge          s3, s4, 87f
                  sra          s1, gp, s6
                  mulh         t6, s8, s7
                  .4byte 0x00100073 # ebreak
87:               rem          s2, s0, s5
                  c.add        s4, t6
                  srl          a5, a2, a7
                  sub          s1, s11, a2
91:               remuw        s4, tp, t2
                  sltu         gp, t6, t3
                  rem          a4, s6, s8
                  bne          a6, a5, 107f
                  srl          s7, a0, s2
                  remw         a4, a0, a0
                  c.add        t3, s5
                  slliw        s2, gp, 3
                  srai         t4, t2, 57
                  csrrc        tp, 0x340, a4
                  or           t0, a0, gp
                  srai         a5, t3, 34
                  bltu         a7, t6, 118f
                  ori          a7, t2, 1979
                  c.srai       a2, 13
                  nop
107:              srl          sp, s2, a2
                  c.mv         sp, a5
                  mulhsu       s10, s7, gp
                  c.bnez       a1, 115f
                  c.bnez       s1, 130f
                  blt          a7, s11, 114f
                  c.li         s11, 7
114:              srai         t6, t1, 13
115:              c.addw       a1, s1
                  ori          tp, t4, -945
                  sllw         s4, s6, s11
118:              remw         a7, zero, s6
                  bltu         s1, t5, 128f
                  remu         a4, s5, s3
                  addi         t3, zero, 364
                  csrrsi       t0, 0x340, 0
                  csrrsi       s0, 0x340, 0
                  c.slli       a0, 16
                  la           t0, region_0+1600 #start riscv_hazard_instr_stream_4
                  srlw         s1, ra, s2
                  lbu          s2, 2(t0)
                  sb           t3, 9(t0)
                  andi         s11, s1, -1576
                  lb           s2, -1(t0)
                  slti         s2, s1, 333
                  csrrw        s11, 0x340, s2
                  lb           a5, -3(t0)
                  lbu          s11, -7(t0)
                  lb           s2, -1(t0)
                  sraw         s2, s1, a5
                  sb           s2, 4(t0)
                  .4byte 0x00100073 # ebreak
                  sb           ra, -9(t0)
                  lb           t3, 2(t0)
                  mulw         s11, t3, s2
                  sb           a5, 3(t0)
                  sltiu        ra, a5, -1276
                  lh           t3, 12(t0)
                  lb           t3, 15(t0)
                  sub          s1, a5, s1
                  csrrw        s11, 0x340, t3
                  sh           s11, 0(t0)
                  lb           s2, -7(t0)
                  lb           s2, -6(t0) #end riscv_hazard_instr_stream_4
                  divu         s9, s11, a6
                  lui          t4, 1006313
                  c.beqz       a5, 145f
128:              mul          s2, a1, tp
                  sltiu        s1, a3, 1858
130:              sllw         s7, a4, t3
                  c.addi16sp   sp, -16
                  sll          a1, t1, s5
                  andi         gp, ra, 1896
                  xori         a5, a5, -89
                  bltu         s4, t3, 151f
                  remw         s1, s8, a0
                  mulw         s0, s0, t3
                  sllw         zero, a2, t3
                  sltiu        t0, s4, -1162
                  c.and        a2, s1
                  sraiw        t6, a1, 31
                  addiw        t0, s3, 1223
                  remw         s5, t6, s7
                  auipc        tp, 466175
145:              divw         s7, t6, t5
                  xor          gp, ra, s1
                  srai         sp, s10, 30
                  csrrci       s10, 0x340, 0
                  addiw        t3, a0, -1499
                  csrrs        s9, 0x340, s5
151:              andi         t1, s10, -436
                  and          a3, t4, gp
                  xor          a1, s6, s5
                  addi         gp, t1, -342
                  srliw        gp, s5, 28
                  srai         s0, t2, 53
                  c.beqz       a2, 169f
                  srliw        tp, s2, 10
                  c.ebreak;c.nop;
                  csrrc        t6, 0x340, t1
                  sub          s0, t5, s8
                  sltiu        s7, tp, -871
                  sllw         zero, s3, tp
                  bltu         a2, s7, 166f
                  remuw        s11, a7, s6
166:              sll          s11, s8, sp
                  mulw         s7, s10, t4
                  add          a2, a2, s1
169:              mulhu        s4, s4, s8
                  c.addi4spn   a5, sp, 64
                  and          a6, s10, a5
                  c.or         s0, a2
                  addw         ra, t5, zero
                  andi         a1, s8, -1489
                  sll          t6, s11, t4
                  slt          sp, s11, a3
                  xor          zero, t5, s1
                  c.slli       s1, 19
                  c.srli       s1, 11
                  div          t6, tp, a7
                  addw         t6, a1, tp
                  srliw        s1, t0, 24
                  addi         t1, a7, 775
                  remu         a5, t0, a6
                  remw         s9, s4, s10
                  rem          t0, t4, a5
                  sltu         a0, s11, s0
                  sltiu        t3, sp, -1362
                  nop
                  csrrci       s8, 0x340, 0
                  xori         sp, tp, 1829
                  c.andi       a4, 12
                  c.subw       a5, a5
                  mulhsu       t0, s7, a0
                  c.xor        s1, a0
                  sra          a3, s1, t3
                  add          tp, s7, gp
                  bge          s7, a3, 217f
                  bgeu         s6, s1, 212f
                  c.addi4spn   a2, sp, 848
                  fence.i
                  csrrci       a4, 0x340, 5
                  addi         s4, t3, 1600
                  subw         t3, a3, a0
                  sra          a4, t4, s6
                  mulh         s8, s11, zero
                  csrrci       a3, 0x340, 17
                  c.or         a0, a4
                  addw         a6, a1, t5
                  sltu         s9, s0, s9
                  auipc        t1, 869465
212:              c.add        t6, s8
                  mulh         s5, s8, t1
                  mulw         sp, a5, a7
                  or           a2, t5, a1
                  xori         s4, s7, 587
217:              mulhsu       a7, a2, t4
                  c.addi       a2, -1
                  c.slli       a1, 31
                  sub          a6, ra, s1
                  csrrsi       a4, 0x340, 3
                  addw         a4, zero, a5
                  divu         ra, s6, s1
                  slli         a7, s5, 32
                  mulw         a5, zero, s5
                  la           a5, region_1+1083 #start load_store_instr_stream_1
                  la           gp, region_0+535 #start load_store_instr_stream_0
                  sb           a6, 3(a5)
                  sb           t3, 942(gp)
                  lbu          t3, 30(a5)
                  lb           s7, -42(a5)
                  lw           s1, -31(a5)
                  sh           t1, 1151(gp)
                  lb           s1, 728(gp)
                  lbu          a4, 1090(gp)
                  sb           a6, 0(a5)
                  sb           s3, 1056(gp)
                  lb           s5, 54(a5)
                  lbu          t1, 1213(gp)
                  lb           s10, -58(a5) #end load_store_instr_stream_1
                  lb           t2, -228(gp)
                  sh           s4, 1169(gp)
                  lb           s11, 950(gp) #end load_store_instr_stream_0
                  c.addi4spn   a5, sp, 752
                  srlw         sp, s9, tp
                  bltu         gp, s3, 240f
                  c.slli       gp, 24
                  bltu         a3, s5, 238f
                  beq          a3, t5, 238f
                  c.beqz       a1, 233f
233:              divuw        a4, t5, zero
                  subw         sp, s7, a7
                  csrrsi       s8, 0x340, 12
                  addiw        s4, s0, 1138
                  c.andi       s1, 15
238:              addiw        s1, tp, 1469
                  c.sub        a4, s0
240:              mulhsu       t1, t1, tp
                  c.addi16sp   sp, 208
                  bne          s6, a4, 248f
                  addi         t1, a2, 217
                  c.add        ra, gp
                  c.addi       s0, 19
                  slliw        s2, a5, 17
                  c.nop
248:              csrrci       s0, 0x340, 23
                  bgeu         a6, t0, 253f
                  srliw        t2, t2, 2
                  sra          s1, a4, s1
                  slliw        a2, s6, 1
253:              csrrc        s1, 0x340, t0
                  auipc        t3, 551283
                  srai         a4, s3, 19
                  xori         t3, s6, 557
                  and          s9, a1, s11
                  csrrwi       s8, 0x340, 7
                  lui          ra, 857052
                  c.addi       t4, -1
                  bltu         a5, tp, 279f
                  csrrs        s5, 0x340, s5
                  bne          ra, a4, 274f
                  c.addi4spn   a3, sp, 112
                  fence
                  remu         a2, gp, s4
                  mulh         a6, t1, t6
                  bge          s6, s7, 281f
                  c.addi       t0, -1
                  mul          t1, s11, s11
                  srai         s9, gp, 38
                  fence.i
                  csrrci       gp, 0x340, 0
274:              c.addi16sp   sp, -16
                  c.or         a3, a2
                  div          a0, a4, s9
                  mulhsu       t1, zero, t3
                  bltu         a0, s5, 283f
279:              srli         s2, t4, 9
                  fence
281:              c.beqz       a3, 285f
                  slti         a6, tp, -1153
283:              c.add        a6, t1
                  c.li         a1, -1
285:              bltu         a3, a4, 286f
286:              sub          t4, a3, a2
                  c.sub        a4, a0
                  bltu         s9, ra, 307f
                  divu         s11, sp, t4
                  csrrsi       t4, 0x340, 25
                  c.srli       s1, 4
                  sltiu        s0, zero, -1157
                  c.addw       a0, a5
                  c.beqz       a5, 313f
                  or           a4, s2, t0
                  c.subw       a1, a1
                  fence.i
                  andi         t2, t3, 711
                  div          t0, ra, a2
                  bne          s8, t6, 302f
                  ori          zero, t5, -1867
302:              c.nop
                  c.ebreak;c.nop;
                  srai         a6, s5, 39
                  ori          a5, t2, 1492
                  c.andi       a5, -1
307:              fence
                  sra          t0, s6, s0
                  bne          a6, t6, 315f
                  blt          a0, t2, 329f
                  ori          s5, a5, -1780
                  c.sub        a2, a5
313:              lui          t0, 430026
                  and          t6, a0, t3
315:              add          s8, tp, tp
                  c.addiw      s10, -1
                  andi         tp, a5, 1024
                  ori          s2, s10, 1994
                  c.slli       a4, 26
                  addw         s1, s6, sp
                  andi         t3, sp, -1474
                  c.addi16sp   sp, -16
                  c.add        a6, s3
                  subw         s11, t0, s8
                  rem          tp, gp, sp
                  slt          a1, a7, s6
                  c.subw       s0, a2
                  fence.i
329:              slti         s8, zero, -1927
                  mulhsu       s9, gp, t3
                  addw         s2, s0, tp
                  ori          a6, tp, 1388
                  or           s5, s8, t1
                  bge          sp, a1, 336f
                  csrrc        a6, 0x340, a7
336:              c.nop
                  divw         t6, a4, a6
                  addi         a2, t2, -1475
                  sltu         s11, a4, a3
                  mulhsu       t2, s9, ra
                  divu         a5, a1, t1
                  c.addw       s1, a1
                  xori         a3, a1, -1126
                  bne          a4, a2, 346f
                  bltu         s9, s8, 349f
346:              csrrw        a1, 0x340, a0
                  c.ebreak;c.nop;
                  csrrw        zero, 0x340, a2
349:              bltu         s9, s11, 350f
350:              or           sp, t1, s10
                  remuw        a4, s3, a2
                  csrrsi       sp, 0x340, 0
                  ori          s2, t2, -1551
                  xori         a0, a2, 2028
                  and          t2, a5, a3
                  addi         s2, a5, -714
                  csrrsi       s4, 0x340, 0
                  sub          zero, a1, a0
                  slti         ra, t2, -1055
                  nop
                  add          s10, a6, s5
                  srl          t1, a0, s5
                  c.mv         a1, s11
                  mulh         s0, a3, a5
                  srliw        s11, s1, 19
                  mulhu        s2, t0, sp
                  mul          t2, a4, t3
                  slli         a4, t1, 37
                  ori          t1, t0, 750
                  c.or         a1, a2
                  csrrc        sp, 0x340, s3
                  or           s9, t1, s10
                  c.bnez       s0, 385f
                  c.srai       a3, 9
                  mulh         t2, s11, a7
                  sra          t4, a2, s3
                  mulh         t3, s8, t0
                  c.srli       a0, 10
                  sltiu        t2, t0, 1740
                  ori          a7, t6, -1067
                  xor          a4, a5, t4
                  c.beqz       a5, 396f
                  c.or         a1, a3
                  mulhu        zero, t0, t1
385:              divw         tp, s1, t5
                  mulhu        a3, t3, gp
                  c.mv         t3, s2
                  csrrsi       t2, 0x340, 0
                  c.xor        a4, a4
                  ori          a5, s9, -1074
                  divw         s4, s8, s6
                  c.andi       a1, -1
                  csrrsi       a4, 0x340, 0
                  c.ebreak;c.nop;
                  sll          s2, a6, t6
396:              sllw         s11, tp, s10
                  csrrsi       s0, 0x340, 0
                  c.andi       a0, -1
                  c.and        a2, a2
                  divw         s8, t3, a1
                  c.xor        a1, a0
                  c.addi       s7, -1
                  c.ebreak;c.nop;
                  c.bnez       a2, 413f
                  xor          a3, a3, a6
                  blt          s5, tp, 413f
                  div          zero, a0, s10
                  rem          t4, s4, t6
                  c.mv         t3, a6
                  nop
                  slt          s8, zero, tp
                  andi         s7, s1, 898
                  sra          zero, tp, s1
                  rem          t2, s2, ra
                  la           a7, sub_1
                  csrrc        a5, 0x340, a2
                  addi         a7, a7, -568
                  lui          a5, 661104
                  sraiw        a3, t4, 16
                  c.addw       a4, a3
main_j2:          jalr         s10, a7, 568 #jump main -> sub_1
                  remuw        t0, ra, gp
                  auipc        a3, 995605
413:              bne          s10, a0, 426f
                  mulhsu       a0, s2, s11
                  mulhsu       a7, s0, gp
                  nop
                  c.addiw      sp, 27
                  remw         s10, t4, a4
                  csrrw        a3, 0x340, t3
                  remw         t0, a3, s0
                  fence
                  remw         s1, s6, s11
                  c.subw       a2, a2
                  csrrw        t2, 0x340, t2
                  slliw        s5, a3, 28
426:              sraw         s4, s3, s4
                  c.andi       s1, -1
                  c.srai       a2, 10
                  c.slli       t4, 25
                  addw         a5, t3, s6
                  addw         s0, t2, t1
                  c.li         s1, 18
                  xor          t2, a3, t3
                  sllw         t2, s11, t5
                  or           t6, a6, s11
                  c.addi       t4, 10
                  sltiu        s11, s2, -1019
                  bltu         t6, s3, 451f
                  add          ra, gp, t1
                  addw         a6, s2, s10
                  c.li         s2, -1
                  mulh         ra, s2, a2
                  remw         a0, t0, a5
                  bne          t3, t1, 448f
                  lui          tp, 730358
                  c.slli       t1, 22
                  c.addiw      s8, -1
448:              bltu         a1, a3, 456f
                  sub          s5, t3, t1
                  rem          s0, a3, s4
451:              subw         s9, t3, zero
                  lui          a2, 689546
                  mulhu        zero, t3, s4
                  subw         s8, s11, t4
                  mulh         s10, s3, sp
456:              auipc        t4, 113355
                  sll          s10, t0, s7
                  c.slli       s4, 5
                  mulh         s0, a3, ra
                  mulh         s11, a4, a2
                  csrrci       a1, 0x340, 0
                  csrrci       a4, 0x340, 0
                  c.add        s9, s11
                  c.mv         a2, a3
                  slt          a4, tp, s11
                  c.or         a1, a4
                  c.and        s1, a5
                  c.addiw      s5, 17
                  and          t4, a1, ra
                  sllw         a3, a6, zero
                  sra          t3, a5, s2
                  rem          a6, s7, s10
                  c.and        a2, a2
                  bgeu         s5, s10, 475f
475:              c.li         a7, -1
                  srli         a4, s8, 54
                  slti         a0, t6, 1958
                  fence
                  sraw         ra, t0, s0
                  c.ebreak;c.nop;
                  c.bnez       a5, 497f
                  csrrsi       a4, 0x340, 0
                  sub          t1, t0, s0
                  c.srli       a2, 11
                  mulw         s8, s7, a2
                  c.and        s1, a4
                  sraw         a1, t0, a0
                  csrrsi       gp, 0x340, 21
                  c.beqz       a4, 490f
490:              c.sub        a2, s0
                  slli         a4, s2, 26
                  c.beqz       s0, 504f
                  addw         s7, s11, s0
                  sltu         ra, t2, s9
                  div          s10, s1, a4
                  fence
497:              c.xor        a2, a1
                  c.beqz       a5, 510f
                  sraw         s2, t1, a2
                  csrrc        zero, 0x340, a2
                  subw         sp, a3, a4
                  c.slli       a6, 20
                  nop
504:              nop
                  mulh         t4, a5, a0
                  mulhsu       t6, a6, s3
                  remw         s5, s6, a3
                  sll          s8, t6, s7
                  sub          t6, s7, a7
510:              rem          a5, ra, s6
                  sltu         s10, s3, s3
                  c.nop
                  csrrc        ra, 0x340, gp
                  sll          a3, s9, a1
                  or           s7, s0, s4
                  slti         s10, a3, 411
                  csrrs        tp, 0x340, a4
                  add          a3, t4, s6
                  rem          a3, s0, t5
                  c.li         a4, 18
                  srliw        sp, s1, 29
                  sllw         s11, a0, a3
                  c.bnez       a1, 538f
                  remw         s5, s3, s8
                  c.xor        a2, a0
                  and          s0, t5, s3
                  mulhsu       s0, zero, tp
                  c.lui        t0, 20
                  remw         a4, s0, a4
                  nop
                  addi         s1, t1, 185
                  c.andi       a3, -1
                  srliw        t3, s0, 13
                  .4byte 0x00100073 # ebreak
                  srliw        sp, s4, 2
                  c.beqz       a1, 552f
                  or           t3, zero, s2
538:              addw         s2, s11, a5
                  csrrw        sp, 0x340, a0
                  divuw        t2, s4, ra
                  rem          s9, zero, s4
                  bne          s3, a6, 543f
543:              sra          a7, s1, a6
                  mulhsu       a0, s5, s9
                  c.nop
                  srl          a5, zero, s4
                  slliw        tp, a4, 23
                  fence.i
                  c.bnez       s0, 551f
                  srli         s1, t4, 48
551:              sllw         s2, s2, t6
552:              auipc        a3, 87778
                  srl          zero, s9, t5
                  c.and        s0, s1
                  slti         a0, s6, -588
                  srli         a4, s8, 50
                  csrrci       s0, 0x340, 0
                  c.slli       t6, 2
                  c.addi       a4, 21
                  c.beqz       a3, 573f
                  fence.i
                  mulw         a7, t1, t5
                  csrrw        s11, 0x340, ra
                  or           a7, t4, zero
                  c.slli       s0, 30
                  slliw        a5, s2, 25
                  c.bnez       s1, 586f
                  c.sub        s0, a3
                  sraw         s2, a3, t6
                  lui          sp, 802624
                  mulhu        s10, t5, a7
                  slti         s9, s5, -1154
573:              mulw         gp, a3, a4
                  rem          sp, s10, s7
                  bltu         t5, t6, 584f
                  c.addi16sp   sp, 304
                  c.lui        t1, 2
                  c.addi16sp   sp, -16
                  remuw        t2, s7, s6
                  fence
                  c.slli       a1, 3
                  mulhu        s8, s6, a6
                  csrrwi       a4, 0x340, 14
584:              addw         a0, a5, s1
                  csrrwi       t1, 0x340, 14
586:              sll          s8, ra, s11
                  div          a2, s2, tp
                  remw         s2, t0, s3
                  c.addiw      s4, -1
                  bgeu         t0, s8, 594f
                  remw         t3, t4, a3
                  c.srai       a4, 25
                  div          t4, t2, s5
594:              fence.i
                  c.addw       a5, s0
                  sub          s9, ra, t4
                  srlw         t1, s0, s10
                  addw         s5, a7, s7
                  addw         ra, a4, t4
                  csrrw        s7, 0x340, s9
                  srl          tp, tp, s6
                  sub          t6, t4, s2
                  csrrs        s2, 0x340, tp
                  and          s2, t4, s6
                  divw         a1, s2, s8
                  c.lui        s4, 28
                  subw         s1, s4, s7
                  csrrc        t4, 0x340, s6
                  bltu         s0, a2, 614f
                  sraiw        tp, t5, 4
                  c.or         a3, a5
                  remw         a2, zero, t5
                  c.addi4spn   a2, sp, 384
614:              c.and        a1, a0
                  csrrsi       a0, 0x340, 13
                  sra          s9, a6, s7
                  bne          t6, s10, 630f
                  c.sub        s0, a3
                  c.sub        a3, a0
                  c.addi       t6, -1
                  c.xor        a1, a1
                  sltu         s11, s11, ra
                  bltu         ra, s0, 631f
                  c.mv         t4, s6
                  c.andi       a1, -1
                  divu         tp, a5, ra
                  divw         s4, sp, s5
                  c.addi4spn   a0, sp, 736
                  and          s10, s2, s2
630:              c.mv         a7, a1
631:              or           a1, s9, t3
                  mulhu        s2, ra, gp
                  remw         t4, s5, s10
                  addi         t3, s10, -1998
                  sraw         s10, s5, t3
                  bgeu         s8, a2, 640f
                  sub          s7, s0, s9
                  bgeu         a2, s9, 650f
                  beq          s4, a7, 653f
640:              csrrc        a0, 0x340, s2
                  csrrs        a5, 0x340, t3
                  csrrc        s11, 0x340, s7
                  divw         s1, t5, t3
                  c.subw       a2, a0
                  c.lui        s1, 7
                  c.and        a1, a2
                  fence.i
                  auipc        a3, 382272
                  add          s5, t4, s6
650:              c.beqz       a5, 668f
                  c.subw       s0, a0
                  bgeu         s0, s2, 654f
653:              c.addi       a3, -1
654:              addiw        t4, t1, -920
                  csrrw        a2, 0x340, zero
                  srl          s10, s6, s1
                  c.slli       s11, 1
                  c.add        s4, a2
                  sltu         s9, s5, ra
                  bge          t0, t4, 661f
661:              bge          t4, t5, 662f
662:              srai         s10, t1, 46
                  beq          s10, a2, 679f
                  lui          sp, 421557
                  xor          s1, s7, s6
                  subw         t6, a6, sp
                  divu         a0, zero, s0
668:              .4byte 0x00100073 # ebreak
                  addi         ra, a7, -1157
                  c.beqz       a1, 671f
671:              mulhu        gp, a7, s5
                  fence.i
                  addi         s0, s8, -1536
                  c.ebreak;c.nop;
                  la           s11, sub_2
                  divuw        s10, s8, s4
                  c.add        t2, sp
                  csrrci       a2, 0x340, 0
                  subw         zero, s2, t5
                  rem          a1, s8, gp
                  c.srai       a1, 14
                  addi         s11, s11, 136
                  csrrs        t6, 0x340, a1
main_j1:          jalr         s10, s11, -136 #jump main -> sub_2
                  mulw         a5, s9, s0
                  sraw         t2, t0, s2
                  bne          zero, s10, 684f
                  xori         a0, t2, 747
679:              fence.i
                  csrrw        a4, 0x340, gp
                  c.and        a3, a2
                  c.li         s0, 5
                  csrrw        s10, 0x340, t4
684:              lui          a1, 304287
                  c.li         a6, -1
                  ori          s2, ra, 1639
                  c.subw       a4, a4
                  srai         tp, a3, 43
                  c.addi       a4, 4
                  srl          t6, t6, ra
                  bltu         t6, t1, 695f
                  csrrw        s7, 0x340, a6
                  blt          t4, sp, 709f
                  addiw        s5, s11, -978
695:              subw         s10, t2, t1
                  remu         s10, s3, t0
                  subw         t3, sp, s9
                  srliw        a7, a3, 3
                  mul          s2, s4, tp
                  srli         t0, a2, 45
                  csrrwi       s2, 0x340, 18
                  sltu         s2, s0, a0
                  sllw         s7, tp, t0
                  c.mv         a1, s7
                  csrrc        s9, 0x340, s6
                  csrrsi       t6, 0x340, 0
                  xor          t0, a5, sp
                  srlw         a4, s5, a5
709:              divw         zero, a5, s4
                  mulh         tp, s6, ra
                  sra          a4, zero, a7
                  c.ebreak;c.nop;
                  mul          a7, t5, s2
                  c.slli       gp, 9
                  .4byte 0x00100073 # ebreak
                  .4byte 0x00100073 # ebreak
                  csrrci       a3, 0x340, 0
                  rem          ra, gp, s6
                  c.beqz       a4, 732f
                  c.mv         t2, a6
                  srliw        a0, tp, 1
                  mulw         t2, t5, t0
                  c.slli       a2, 31
                  slli         s8, t1, 18
                  add          a1, t0, s8
                  addi         s4, t6, 429
                  csrrw        s5, 0x340, ra
                  srl          gp, s0, t2
                  c.addi       a0, 28
                  c.addi4spn   s0, sp, 304
                  c.subw       a1, a4
732:              slli         t2, a6, 52
                  div          s1, t2, s0
                  remuw        t1, tp, t0
                  remu         a2, t5, s7
                  c.addi16sp   sp, 224
                  c.or         s0, a4
                  srlw         s4, t0, s5
                  xori         a1, t1, -195
                  addiw        s5, gp, 102
                  mul          t6, tp, s3
                  csrrwi       a7, 0x340, 6
                  sltiu        s10, s6, 1446
                  c.xor        a0, a0
                  csrrs        s4, 0x340, s11
                  csrrw        a5, 0x340, a5
                  and          zero, s10, s11
                  div          s10, t0, s3
                  nop
                  div          ra, a3, tp
                  blt          s0, t1, 770f
                  fence
                  sraw         a5, t0, a0
                  sraiw        t4, s5, 10
                  bltu         t3, t3, 766f
                  sltiu        t6, t2, 1982
                  mulhsu       s4, s8, s6
                  c.sub        a1, a2
                  bltu         a1, a4, 771f
                  xor          t1, a7, s11
                  c.subw       a5, s0
                  c.subw       s0, s0
                  mulw         s5, s10, a3
                  addw         a4, s10, s11
                  sra          a7, s5, t0
766:              fence.i
                  c.bnez       a5, 769f
                  csrrs        s9, 0x340, ra
769:              csrrs        s0, 0x340, t2
770:              c.srai       s1, 9
771:              csrrc        a4, 0x340, s4
                  or           s5, zero, s10
                  fence
                  bltu         a7, a0, 789f
                  csrrc        a2, 0x340, s6
                  csrrwi       s7, 0x340, 9
                  fence
                  sub          t4, a1, a3
                  divw         s4, a5, s7
                  mul          s1, gp, s8
                  sltiu        t1, t5, -1381
                  csrrwi       s7, 0x340, 15
                  sll          s5, a3, tp
                  c.addi4spn   s1, sp, 528
                  c.and        a3, a0
                  c.ebreak;c.nop;
                  c.addiw      a7, 5
                  mulh         ra, a3, s8
789:              auipc        a3, 403139
                  sllw         s4, s8, gp
                  addw         t2, t6, a6
                  mul          t4, a2, a5
                  sub          t1, a0, zero
                  c.mv         a1, ra
                  fence
                  .4byte 0x00100073 # ebreak
                  srli         t4, s1, 45
                  srai         t1, s10, 54
                  sll          zero, s8, zero
                  mulw         a4, a5, t5
                  mulhsu       s8, a7, s9
                  slli         tp, sp, 48
                  c.slli       s10, 16
                  srl          a6, t6, a2
                  addw         sp, t3, a1
                  andi         a4, s3, 1797
                  c.beqz       s1, 813f
                  csrrc        s5, 0x340, s8
                  remuw        s0, zero, s4
                  c.srai       a4, 31
                  c.nop
                  csrrsi       a3, 0x340, 20
813:              sll          t6, gp, gp
                  addiw        a2, a4, 1517
                  mul          s4, s3, t2
                  bgeu         s11, zero, 828f
                  bgeu         t6, a1, 836f
                  bne          sp, a3, 819f
819:              c.and        a2, a4
                  c.sub        a2, s0
                  c.mv         a3, s4
                  subw         s2, t0, a2
                  blt          ra, a4, 842f
                  divu         a1, s1, s11
                  la           a1, region_0+430 #start load_store_instr_stream_4
                  la           a6, region_0+1365 #start load_store_instr_stream_3
                  la           sp, region_0+1475 #start load_store_instr_stream_1
                  lbu          s10, -481(a6)
                  la           s2, region_0+1275 #start load_store_instr_stream_2
                  lb           gp, -64(sp)
                  la           s8, region_0+1584 #start load_store_instr_stream_0
                  sb           s11, 27(sp)
                  lb           a2, 1177(a1)
                  sb           s2, 768(a1)
                  lbu          s7, 18(sp)
                  sb           s11, -167(a6)
                  lb           t2, -602(s2)
                  sh           a0, 374(s8)
                  lbu          ra, -1411(s8)
                  lhu          t4, 152(s8)
                  sb           a6, -1227(a6)
                  lb           t2, -448(a6)
                  lb           a7, -110(s2)
                  sh           gp, -1046(s8)
                  lb           s9, 2(sp)
                  sh           a6, -113(s2)
                  lbu          a7, -1000(a6)
                  sb           s6, -699(s8)
                  lh           a2, -119(a6)
                  sb           sp, -398(s2)
                  lbu          s10, 3(sp)
                  sb           zero, 1172(a1)
                  lb           a2, -884(s2)
                  sb           a7, 1094(a1)
                  lb           a3, 53(sp)
                  lb           s9, -29(sp)
                  lb           s5, 615(a6)
                  sb           t6, 374(s2)
                  lh           s4, -204(a1)
                  lb           t2, 62(sp)
                  sb           t2, 348(s2)
                  lhu          s10, -384(s8)
                  sb           a7, 57(a1) #end load_store_instr_stream_4
                  lbu          a2, 218(a6)
                  lbu          t0, 152(s2)
                  sb           a2, -120(a6)
                  sb           s3, -54(sp)
                  lbu          s0, 331(s8)
                  sb           t1, -723(a6) #end load_store_instr_stream_3
                  lbu          s9, 52(sp) #end load_store_instr_stream_1
                  lbu          s4, -165(s2)
                  sb           gp, 92(s2) #end load_store_instr_stream_2
                  lbu          t3, -267(s8)
                  lb           a7, -873(s8) #end load_store_instr_stream_0
                  auipc        s4, 746739
                  c.sub        a2, a5
                  c.sub        s0, s1
828:              c.or         a1, a1
                  slliw        s4, sp, 0
                  srlw         ra, s4, sp
                  csrrci       t1, 0x340, 0
                  srai         s8, s5, 9
                  sraiw        sp, gp, 25
                  sltiu        a4, sp, 445
                  mulhu        s0, a1, t6
836:              c.sub        s1, a0
                  c.addiw      a4, -1
                  c.bnez       a0, 857f
                  slliw        t1, a5, 24
                  c.or         a5, a3
                  bne          s11, sp, 845f
842:              or           s1, gp, s10
                  bltu         s7, s11, 862f
                  csrrci       s11, 0x340, 17
845:              subw         a0, a7, a3
                  csrrci       s0, 0x340, 19
                  c.xor        a2, a5
                  csrrs        a0, 0x340, sp
                  sra          s1, t2, s9
                  csrrsi       t1, 0x340, 29
                  ori          s8, t0, 593
                  srli         a5, a6, 14
                  remu         t2, s7, zero
                  srliw        t2, a2, 8
                  csrrsi       t0, 0x340, 21
                  remw         s11, t1, zero
857:              srl          s0, a3, ra
                  subw         t3, t1, s5
                  blt          a0, t5, 866f
                  c.addi       a5, -1
                  auipc        s10, 594732
862:              slt          t1, a5, s4
                  sltiu        ra, s7, 1029
                  and          t2, t4, t6
                  c.srai       a3, 3
866:              auipc        s4, 230140
                  or           a5, a0, s0
                  addw         s7, gp, s4
                  auipc        t6, 413842
                  sltu         s1, t1, sp
                  sraiw        a2, t4, 29
                  bge          t3, t4, 887f
                  srai         s9, s11, 33
                  c.addi       s8, 2
                  c.beqz       a5, 889f
                  beq          s9, a3, 889f
                  auipc        s7, 478262
                  csrrc        tp, 0x340, sp
                  c.mv         s8, a7
                  srai         s5, s9, 10
                  c.slli       a2, 21
                  c.srli       a0, 30
                  c.nop
                  mul          s7, s8, gp
                  sll          sp, a4, s5
                  c.or         a2, a3
887:              sll          s7, s5, s5
                  or           ra, a1, t5
889:              c.slli       s11, 25
                  andi         s7, t5, 1710
                  c.sub        s1, a2
                  c.sub        a1, a2
                  c.subw       s0, a4
                  add          t0, t5, ra
                  divw         t1, a6, a2
                  c.addi16sp   sp, 272
                  c.or         a3, a0
                  slli         s0, s8, 24
                  .4byte 0x00100073 # ebreak
                  beq          t3, s1, 902f
                  divuw        a6, t5, a3
902:              c.bnez       a2, 904f
                  c.and        a4, a2
904:              c.nop
                  c.ebreak;c.nop;
                  sraiw        s7, t5, 8
                  c.bnez       s1, 919f
                  c.addiw      s4, -1
                  c.addi4spn   a1, sp, 208
                  c.subw       a1, a3
                  sraw         s1, s0, t6
                  mulhu        s7, s7, tp
                  c.slli       a7, 5
                  div          t2, a7, tp
                  c.addi4spn   a1, sp, 416
                  c.beqz       s0, 922f
                  nop
                  c.li         t0, 29
919:              srliw        s2, t1, 31
                  bne          s6, s9, 932f
                  srli         a7, s8, 30
922:              bne          t5, a3, 924f
                  addiw        t3, s4, -687
924:              xor          t1, s2, t3
                  sllw         t1, a4, a0
                  srli         a2, a0, 45
                  c.beqz       a4, 943f
                  c.mv         a6, t5
                  remw         s1, s0, a0
                  sraw         a6, s11, t6
                  nop
932:              fence.i
                  slli         t4, a5, 31
                  subw         a2, s7, s0
                  c.bnez       a0, 939f
                  sub          s4, s2, sp
                  srliw        s4, t5, 7
                  beq          a2, a6, 949f
939:              csrrsi       s0, 0x340, 23
                  c.addi4spn   s0, sp, 848
                  c.beqz       a2, 945f
                  c.sub        a1, a5
943:              remuw        s2, s9, a4
                  c.bnez       a5, 962f
945:              c.addiw      sp, 10
                  c.xor        a3, a0
                  csrrc        s11, 0x340, t6
                  remu         a5, s5, gp
949:              divu         t1, s3, t2
                  c.addi4spn   a5, sp, 992
                  ori          s4, s2, 696
                  auipc        a0, 309131
                  beq          t3, t6, 966f
                  c.subw       a3, a1
                  c.bnez       a5, 956f
956:              sltu         s7, t4, t6
                  bgeu         t0, a6, 973f
                  c.srai       a3, 5
                  beq          s0, s1, 967f
                  mulh         t6, t5, s1
                  bne          a6, s0, 974f
962:              mul          a6, a2, s7
                  c.addw       a0, s0
                  addi         t6, s1, -1405
                  csrrci       t2, 0x340, 6
966:              addi         s9, s5, 1341
967:              sra          s5, s10, s0
                  c.xor        s0, a3
                  c.srli       s0, 14
                  c.ebreak;c.nop;
                  c.lui        t2, 13
                  c.addi4spn   a5, sp, 224
973:              bgeu         sp, s3, 974f
974:              sra          s10, s3, a7
                  add          t6, s10, ra
                  csrrwi       s11, 0x340, 19
                  remuw        a7, t5, a6
                  csrrci       s1, 0x340, 0
                  srli         tp, s7, 34
                  srli         a0, s5, 9
                  div          s1, s11, t6
                  mulhu        a5, a2, s7
                  sraiw        t1, sp, 28
                  divw         a7, a3, s10
                  divu         ra, s4, a4
                  sub          s10, s10, t2
                  or           ra, a4, s2
                  c.srai       s1, 9
                  c.and        a1, a1
                  xor          s8, s6, s9
                  c.srli       a5, 8
                  or           ra, a3, a0
                  srl          a4, s10, s7
                  c.srli       s0, 30
                  c.addi4spn   s0, sp, 896
                  c.or         s0, a1
                  sraw         t3, zero, t2
                  bge          s11, ra, 1010f
                  c.addw       a1, a3
                  xori         ra, a3, 1212
                  ori          a4, s3, -1169
                  fence.i
                  blt          s10, s8, 1004f
1004:             c.bnez       a5, 1013f
                  add          s10, a2, zero
                  mul          s9, s3, s1
                  rem          s5, a2, s1
                  c.mv         ra, s11
                  lui          t6, 281202
1010:             slti         a1, s2, 1451
                  csrrc        s7, 0x340, s0
                  slt          tp, s7, a5
1013:             sraw         a0, tp, s11
                  xori         s8, s3, 963
                  div          sp, s1, a5
                  csrrs        tp, 0x340, s1
                  c.bnez       a0, 1022f
                  c.srai       a1, 27
                  srli         a6, s1, 55
                  slliw        t1, s3, 30
                  nop
1022:             addiw        t4, s1, 120
                  c.ebreak;c.nop;
                  add          s11, s2, s1
                  add          s10, s9, t4
                  c.andi       a2, -1
                  csrrs        t3, 0x340, ra
                  c.ebreak;c.nop;
                  bgeu         t4, s5, 1038f
                  .4byte 0x00100073 # ebreak
                  c.sub        s1, a3
                  csrrsi       s2, 0x340, 0
                  sub          a4, a2, t4
                  nop
                  c.srai       a0, 27
                  c.add        s11, a7
                  c.srli       s0, 17
1038:             divw         s2, tp, a0
                  srai         s11, tp, 62
                  blt          a0, a6, 1052f
                  addiw        s11, sp, 1726
                  c.addiw      s7, -1
                  c.addi       t0, 4
                  slti         tp, s6, -1496
                  slt          a2, s0, t3
                  add          a3, t3, a6
                  bgeu         tp, s0, 1066f
                  div          s8, t3, a3
                  and          a1, t5, a1
                  mulhsu       zero, s4, a6
                  xori         t2, t2, 1361
1052:             remuw        a6, t2, gp
                  and          s4, t4, s3
                  bltu         t5, s1, 1058f
                  c.srai       a1, 6
                  sraiw        s5, s1, 12
                  fence
1058:             c.beqz       a5, 1059f
1059:             c.and        a3, a1
                  addw         t0, sp, a4
                  c.srli       s1, 19
                  or           s7, t0, s6
                  rem          s7, t1, s6
                  addiw        sp, s7, -209
                  c.sub        a5, a2
1066:             c.nop
                  c.slli       t4, 3
                  xor          s2, s7, t1
                  c.srai       a0, 26
                  addw         s1, t4, s6
                  c.or         a5, s0
                  mulw         a5, s11, t0
                  mulw         t6, s8, s7
                  c.addi4spn   a3, sp, 912
                  csrrci       s9, 0x340, 0
                  ori          a6, a4, 1521
                  mul          a1, s11, s6
                  nop
                  c.li         a6, 25
                  csrrc        t1, 0x340, s6
                  xor          a5, s11, a4
                  sraw         a1, s3, t5
                  csrrc        a0, 0x340, s7
                  sltiu        s4, a3, 969
                  mulhsu       tp, a1, s0
                  csrrc        t0, 0x340, s11
                  sll          a0, a4, t6
                  c.or         a2, a0
                  nop
                  divuw        t1, t1, s9
                  c.and        a1, a5
                  or           s11, s8, gp
                  c.srai       a4, 23
                  subw         a2, a0, zero
                  c.or         a2, a4
                  sra          t2, a2, s4
                  xori         t2, gp, -331
                  c.nop
                  c.bnez       s0, 1101f
                  or           t6, s4, zero
1101:             nop
                  lui          a7, 24379
                  sraw         s5, tp, s3
                  rem          a1, t1, t6
                  mulh         s1, a7, s10
                  remu         t4, s11, s9
                  andi         a1, a4, 968
                  div          a3, a4, a6
                  sllw         t2, t0, sp
                  c.ebreak;c.nop;
                  rem          s2, a3, a4
                  srli         a7, s2, 63
                  c.addi16sp   sp, 464
                  xori         s10, s9, 1975
                  srli         t4, a3, 29
                  sraiw        a0, s11, 27
                  divw         s10, a2, a1
                  divw         tp, t0, s5
                  ori          s11, a3, -1230
                  fence
                  csrrsi       s8, 0x340, 17
                  srlw         a6, a5, s11
                  sub          sp, a7, s7
                  c.addi4spn   s1, sp, 752
                  csrrc        a4, 0x340, a1
                  .4byte 0x00100073 # ebreak
                  slliw        s7, a7, 11
                  sll          s2, s6, s10
                  or           s10, t3, s8
                  slti         ra, a6, -1036
                  fence
                  beq          s10, ra, 1136f
                  csrrs        gp, 0x340, zero
                  addw         t0, s11, s2
                  slti         s1, t4, 1396
1136:             sltu         t3, s6, t0
                  csrrci       a2, 0x340, 0
                  auipc        a4, 10807
                  mulhu        a0, a6, tp
                  csrrci       a5, 0x340, 27
                  blt          s11, a5, 1142f
1142:             blt          sp, s6, 1143f
1143:             divu         s7, s8, s9
                  ori          tp, s8, 1910
                  c.addi16sp   sp, -16
                  andi         a3, t1, 1422
                  xor          s11, gp, t6
                  and          ra, s2, t4
                  ori          a2, sp, 1971
                  blt          s7, a5, 1164f
                  and          t1, t6, s3
                  mulhu        t6, s6, a3
                  sllw         a6, s6, a2
                  .4byte 0x00100073 # ebreak
                  c.li         a0, -1
                  beq          s8, s11, 1167f
                  sllw         sp, gp, t5
                  rem          a5, s0, t4
                  divuw        gp, gp, s2
                  c.addw       a2, a2
                  rem          tp, s3, s3
                  sltu         s11, a0, a4
                  c.and        a5, a0
1164:             fence.i
                  csrrc        t1, 0x340, a2
                  sra          sp, t4, t4
1167:             slt          a4, a7, s0
                  divw         s4, t0, a3
                  sltiu        a7, zero, -752
                  c.beqz       a1, 1183f
                  remu         a6, sp, s9
                  c.addi       s4, -1
                  srli         a3, a1, 10
                  bgeu         a4, s11, 1181f
                  slt          a4, a4, a2
                  addw         a3, sp, s11
                  srl          zero, a7, t0
                  sra          a4, gp, t1
                  mul          tp, a4, a6
                  divu         s7, s0, a4
1181:             slti         s1, t1, -446
                  or           sp, t5, s5
1183:             csrrc        a1, 0x340, a4
                  slli         s10, s0, 26
                  div          zero, a0, s1
                  c.mv         a1, s4
                  divu         t3, a4, zero
                  divw         s2, t0, a1
                  remw         zero, s7, a3
                  bltu         s4, s2, 1206f
                  mulhu        a3, s7, s2
                  c.bnez       a5, 1210f
                  srl          s1, t6, s11
                  andi         s7, s5, -1721
                  slti         t4, s6, 1999
                  mulhu        tp, ra, gp
                  xori         s7, t6, 1736
                  c.mv         s1, a0
                  slli         t1, t6, 35
                  sltiu        tp, s0, 1880
                  subw         a0, s7, t0
                  sra          a0, t2, t6
                  remu         gp, t6, t4
                  sra          s0, s3, a6
                  sll          s1, ra, s1
1206:             c.slli       t2, 29
                  csrrsi       s9, 0x340, 26
                  add          zero, tp, s7
                  andi         a6, t5, 840
1210:             add          a4, s11, a2
                  c.add        t4, s10
                  lui          s0, 794907
                  lui          t6, 372521
                  srai         s11, s5, 30
                  divu         s4, s11, s5
                  c.srli       s0, 25
                  rem          a0, sp, s2
                  c.nop
                  divu         sp, t6, t4
                  c.nop
                  addi         t3, a2, 105
                  ori          s8, t3, -353
                  srl          t6, ra, zero
                  fence
                  xori         a7, s9, -1877
                  c.srli       a4, 5
                  rem          ra, a3, s1
                  rem          s5, s8, a5
                  add          t1, s3, t6
                  addiw        s1, a0, -468
                  sra          a2, a4, a1
                  addi         t6, s2, 728
                  mul          s2, s5, t3
                  c.slli       s8, 22
                  c.addw       a3, s1
                  mulh         zero, sp, t5
                  srlw         a5, t2, t1
                  sllw         t4, zero, s0
                  c.addi       s7, -1
                  csrrw        a7, 0x340, ra
                  div          t4, t0, s2
                  bgeu         tp, gp, 1257f
                  srl          t3, zero, a0
                  mulhu        t2, s1, tp
                  bne          a3, s11, 1257f
                  .4byte 0x00100073 # ebreak
                  csrrs        s0, 0x340, a0
                  srliw        s1, s10, 5
                  bltu         s11, t6, 1257f
                  c.lui        ra, 8
                  sraw         sp, a5, a3
                  rem          s2, t6, s10
                  c.addi       ra, -1
                  srliw        s7, s4, 4
                  csrrwi       t2, 0x340, 16
                  c.addi       t1, -1
1257:             c.and        s0, a3
                  la x30, test_done
                  jalr x0, x30, 0
test_done:        
                  li gp, 1
                  ecall
sub_5:            sub          s2, s5, a6
                  addi         s3, s3, -24
                  slt          s7, s7, a5
                  .4byte 0x00100073 # ebreak
                  c.subw       a1, a2
                  rem          a4, t6, t3
                  sd           s10, 8(s3)
                  divuw        t3, s10, t3
                  sltiu        t6, s7, -2045
                  divw         ra, s7, s9
                  addi         t4, zero, 1 #init loop 1 counter
                  addi         s10, zero, 19 #init loop 1 limit
                  csrrsi       s11, 0x340, 20
sub_5_20_1_t:     rem          a4, zero, s6
                  addi         t4, t4, 10 #update loop 1 counter
                  xor          s5, zero, a6
                  addi         a2, zero, -2 #init loop 0 counter
                  c.subw       s0, a5
                  mulhsu       t3, tp, t2
                  addi         zero, zero, 0 #init loop 0 limit
                  c.sub        a5, a5
                  c.mv         s2, s3
                  c.add        s1, s0
sub_5_20_0_t:     divu         t2, t5, s1
                  c.addw       s1, s1
                  addi         a2, a2, 1 #update loop 0 counter
                  c.beqz       a2, sub_5_20_0_t #branch for loop 0
                  lui          gp, 455424
                  slliw        s7, t4, 22
                  c.li         a1, -1
                  blt          t4, s10, sub_5_20_1_t #branch for loop 1
                  c.addi       s11, -1
                  la           a7, region_1+281 #start riscv_load_store_rand_instr_stream_0
                  lb           a3, 92(a7)
                  csrrc        tp, 0x340, s2
                  sw           s5, -73(a7)
                  lb           zero, 225(a7)
                  c.srli       a4, 1
                  sb           a0, -92(a7)
                  .4byte 0x00100073 # ebreak
                  lh           t1, 5(a7)
                  sw           a0, 67(a7)
                  c.ebreak;c.nop;
                  addi         tp, a0, -1395
                  lbu          s2, 165(a7)
                  lbu          a0, -112(a7)
                  lh           gp, 9(a7)
                  lb           s9, -222(a7)
                  sh           s6, 159(a7)
                  lbu          a6, 204(a7)
                  lhu          s2, 87(a7)
                  lbu          s5, -8(a7)
                  sb           t5, 98(a7)
                  sb           t3, 24(a7)
                  lbu          t2, -186(a7)
                  sb           a5, -230(a7)
                  slliw        t4, s3, 12
                  lh           tp, 31(a7)
                  sltu         a4, a6, s11
                  lui          tp, 265846
                  lb           s1, -130(a7)
                  lb           s11, -179(a7)
                  lb           sp, -48(a7)
                  lb           s9, -226(a7)
                  c.mv         tp, t3
                  sb           t1, 231(a7)
                  lb           s11, 221(a7)
                  lb           t6, -138(a7)
                  c.nop
                  subw         a6, a2, s10
                  ld           ra, -225(a7)
                  sd           t2, 39(a7)
                  sb           t5, -164(a7)
                  sltu         t6, s4, a2
                  lbu          a2, 42(a7) #end riscv_load_store_rand_instr_stream_0
sub_5_7:          jal          s10, 3f
0:                c.j          11f
1:                jal          s10, 10f
2:                jal          ra, 7f
3:                c.j          9f
4:                jal          t1, 13f
5:                c.j          1b
6:                jal          s1, 14f
7:                jal          ra, 5b
8:                c.j          4b
9:                c.j          0b
10:               c.j          6b
11:               c.j          8b
12:               c.j          2b
13:               c.j          12b
14:               div          s0, s1, a0
                  addi         a5, zero, 7 #init loop 0 counter
                  sra          a2, t4, s2
                  divuw        a1, a5, s9
                  fence
                  c.andi       a1, 25
                  nop
                  addi         zero, zero, 0 #init loop 0 limit
                  c.li         s9, 4
sub_5_22_0_t:     divw         s10, a1, s10
                  addi         a5, a5, -7 #update loop 0 counter
                  sub          ra, a6, s0
                  c.addi16sp   sp, -16
                  slti         t2, gp, -124
                  srai         a2, sp, 39
                  sllw         a6, a3, s8
                  csrrwi       t2, 0x340, 13
                  c.addi       gp, 17
                  sraw         s0, s8, zero
                  srlw         s11, s11, t0
                  sraiw        s0, s7, 20
                  divw         a0, t5, a0
                  mulh         gp, t5, a5
                  addi         t6, s2, 779
                  mulw         s1, tp, a3
                  sltiu        s7, s9, 1024
                  c.beqz       a5, sub_5_22_0_t #branch for loop 0
                  lui          gp, 1035757
sub_5_8:          jal          s10, 5f
0:                c.j          7f
1:                c.j          3f
2:                jal          ra, 8f
3:                c.j          2b
4:                jal          ra, 0b
5:                c.j          9f
6:                c.j          11f
7:                c.j          12f
8:                c.j          6b
9:                jal          t0, 1b
10:               jal          a3, 4b
11:               jal          s9, 10b
12:               sraiw        a4, s9, 23
sub_5_5:          jal          s10, 14f
0:                c.j          6f
1:                jal          t1, 2f
2:                jal          t1, 25f
3:                jal          ra, 11f
4:                jal          t6, 26f
5:                jal          ra, 21f
6:                c.j          9f
7:                jal          ra, 19f
8:                jal          sp, 20f
9:                jal          ra, 27f
10:               c.j          23f
11:               c.j          1b
12:               c.j          22f
13:               c.j          17f
14:               c.j          5b
15:               c.j          7b
16:               c.j          24f
17:               jal          ra, 3b
18:               c.j          12b
19:               c.j          0b
20:               c.j          4b
21:               c.j          18b
22:               jal          t1, 16b
23:               jal          s8, 8b
24:               jal          ra, 10b
25:               c.j          15b
26:               c.j          13b
27:               c.addw       a0, a4
                  la           sp, region_0+354 #start load_store_instr_stream_0
                  la           s1, region_1+588 #start load_store_instr_stream_1
                  sb           s1, -16(s1)
                  lb           a4, 149(sp)
                  lb           a5, 11(s1)
                  lw           s7, 0(s1)
                  sb           a0, -191(sp)
                  lbu          s2, -237(sp)
                  sh           a7, 10(s1)
                  lbu          a6, -15(s1)
                  lhu          a4, 12(s1)
                  lh           a1, 80(sp)
                  lb           s2, -3(s1)
                  lbu          tp, -16(s1) #end load_store_instr_stream_1
                  lbu          s10, 23(sp) #end load_store_instr_stream_0
sub_5_6:          jal          s10, 6f
0:                jal          t1, 5f
1:                jal          t1, 0b
2:                jal          ra, 4f
3:                jal          t1, 7f
4:                c.j          10f
5:                c.j          8f
6:                jal          s4, 3b
7:                jal          ra, 2b
8:                jal          t1, 9f
9:                jal          ra, 11f
10:               jal          t1, 1b
11:               mulw         a0, t3, a6
                  la           t6, region_0+121 #start riscv_hazard_instr_stream_2
                  add          s7, s0, a7
                  c.srli       s0, 19
                  or           a0, s9, a7
                  sraw         s0, s7, s0
                  sb           gp, -20(t6)
                  sb           s9, 37(t6)
                  csrrwi       a0, 0x340, 20
                  sb           a0, 46(t6)
                  c.addw       s0, a0
                  .4byte 0x00100073 # ebreak
                  c.mv         s7, s0
                  c.lui        a7, 30
                  lbu          a0, 10(t6)
                  srli         a0, s7, 24
                  sb           s0, -8(t6)
                  lb           s0, 52(t6)
                  remw         s9, s0, gp
                  c.mv         s0, a0
                  c.mv         s7, s9
                  lbu          a0, -62(t6)
                  sh           s9, 17(t6)
                  c.xor        a0, s0
                  mul          gp, s9, gp
                  sll          s0, s0, gp
                  c.ebreak;c.nop;
                  xori         gp, s7, 978
                  sb           a0, -19(t6)
                  lbu          s0, 16(t6) #end riscv_hazard_instr_stream_2
                  addi         t2, zero, -7 #init loop 1 counter
                  lui          s1, 921400
                  addi         a2, zero, 17 #init loop 1 limit
                  slli         a1, s1, 2
sub_5_23_1_t:     lui          s11, 452908
                  addi         t2, t2, 8 #update loop 1 counter
                  addi         a5, zero, -8 #init loop 0 counter
                  remu         t6, t1, t5
                  addi         zero, zero, 0 #init loop 0 limit
sub_5_23_0_t:     sltiu        t6, s10, -1372
                  slti         t3, t1, 1977
                  csrrw        t3, 0x340, s4
                  slliw        a4, s3, 29
                  addi         a5, a5, 8 #update loop 0 counter
                  sllw         s11, ra, t1
                  addiw        t0, t4, 1109
                  c.beqz       a5, sub_5_23_0_t #branch for loop 0
                  addw         a3, s11, a3
                  c.srli       a0, 9
                  c.add        gp, s2
                  beq          t2, a2, sub_5_23_1_t #branch for loop 1
                  sub          s0, s10, s11
                  la           sp, region_0+115 #start riscv_load_store_hazard_instr_stream_3
                  lbu          s1, 3(sp)
                  lh           t0, 3(sp)
                  sraw         tp, a5, zero
                  mul          a1, s1, s8
                  lhu          a3, 3(sp)
                  lb           zero, 3(sp)
                  lbu          t2, 3(sp)
                  and          a1, s11, a4
                  lbu          t6, -4(sp)
                  lb           a1, -6(sp)
                  lb           s9, -9(sp)
                  lb           s1, -8(sp)
                  lb           s1, -8(sp)
                  ld           t0, 13(sp)
                  remuw        s7, a3, t0
                  lhu          gp, 15(sp)
                  lh           tp, -13(sp)
                  lbu          a1, 15(sp)
                  add          s11, s8, a3
                  csrrwi       gp, 0x340, 16
                  sh           a7, 5(sp)
                  sb           zero, 5(sp)
                  lh           s7, 5(sp)
                  sh           s5, 5(sp)
                  sw           t4, 5(sp)
                  lhu          t0, 11(sp) #end riscv_load_store_hazard_instr_stream_3
                  la           a3, region_0+1805 #start riscv_load_store_rand_instr_stream_3
                  ori          t2, s2, 1162
                  c.subw       a0, a3
                  lhu          t3, -1111(a3)
                  lb           gp, -473(a3)
                  lb           a7, 78(a3)
                  sb           t1, -112(a3)
                  fence.i
                  lbu          ra, -1713(a3)
                  sb           a4, -834(a3)
                  c.slli       a0, 30
                  c.ebreak;c.nop;
                  c.addiw      s1, 25
                  lbu          t4, -924(a3)
                  sb           s8, -1692(a3)
                  sb           ra, -1132(a3)
                  slliw        s9, s6, 6
                  .4byte 0x00100073 # ebreak
                  subw         t6, a6, a0
                  ori          s5, s5, 1126
                  sb           s3, -1344(a3)
                  lhu          a1, -387(a3)
                  lb           t6, -912(a3)
                  sb           ra, -151(a3)
                  c.xor        a4, a0
                  c.sub        s0, s1
                  lbu          s1, -460(a3)
                  fence
                  srliw        tp, s1, 30
                  slli         a4, gp, 58
                  sb           t5, -2(a3)
                  csrrw        s7, 0x340, t3
                  lbu          a1, -889(a3)
                  lb           s1, -846(a3) #end riscv_load_store_rand_instr_stream_3
                  la           tp, region_0+65 #start riscv_hazard_instr_stream_3
                  lwu          a0, 15(tp)
                  slt          s11, a1, t2
                  srliw        a0, a0, 2
                  lbu          t2, 8(tp)
                  divu         a0, a0, sp
                  divw         s11, s11, s10
                  csrrci       a1, 0x340, 13
                  csrrwi       t2, 0x340, 21
                  .4byte 0x00100073 # ebreak
                  c.nop
                  sw           t2, -13(tp)
                  slliw        a0, sp, 10
                  lbu          a0, 14(tp)
                  csrrw        s11, 0x340, s11
                  c.addw       a0, a0
                  lb           s10, 8(tp)
                  srai         t2, s11, 49
                  sb           a1, 2(tp)
                  lbu          a0, -3(tp)
                  mulhsu       a1, s10, t2
                  mulhu        s10, s11, sp
                  xor          s10, t2, sp
                  lbu          s10, -2(tp)
                  lhu          t2, 13(tp)
                  lb           s11, -16(tp)
                  lbu          sp, 0(tp)
                  csrrs        t2, 0x340, a1
                  csrrci       t2, 0x340, 5
                  c.subw       a1, a1
                  c.lui        s10, 19
                  ld           s11, 7(tp)
                  lbu          a0, -8(tp)
                  lh           s11, 3(tp)
                  sb           s11, 4(tp) #end riscv_hazard_instr_stream_3
                  la           a6, region_0+665 #start load_store_instr_stream_0
                  la           t0, region_1+1942 #start load_store_instr_stream_1
                  sb           s9, 4(t0)
                  lh           a5, -12(t0)
                  sb           s7, -43(t0)
                  lb           s7, 28(a6)
                  lbu          s4, -178(t0)
                  lbu          a2, 16(a6)
                  lhu          s5, 29(a6)
                  sb           zero, 11(a6)
                  lh           t3, -80(t0) #end load_store_instr_stream_1
                  sb           t2, -12(a6)
                  lbu          a2, 58(a6)
                  lb           a1, 34(a6)
                  lbu          t4, 16(a6) #end load_store_instr_stream_0
                  la           s10, region_1+888 #start riscv_load_store_hazard_instr_stream_4
                  slti         ra, s10, -1507
                  lbu          a0, 13(s10)
                  lbu          s2, 13(s10)
                  lbu          t2, 13(s10)
                  lbu          sp, 13(s10)
                  nop
                  lbu          s7, 13(s10)
                  lbu          s9, 13(s10)
                  lbu          a3, 13(s10)
                  lb           t4, 13(s10)
                  lbu          a3, 3(s10)
                  lb           t6, 3(s10)
                  lb           a0, 3(s10)
                  lb           t4, 11(s10)
                  lh           s0, 8(s10)
                  lh           gp, 8(s10)
                  lw           s5, 8(s10)
                  lhu          t0, 8(s10)
                  c.xor        s1, s0
                  sw           a4, 8(s10) #end riscv_load_store_hazard_instr_stream_4
                  la           s9, region_1+377 #start riscv_load_store_rand_instr_stream_4
                  xor          s10, s9, s1
                  lbu          s11, -10(s9)
                  addiw        t4, s3, 1885
                  sb           s6, -2(s9)
                  sltiu        t6, sp, -1075
                  sb           t1, 15(s9)
                  nop
                  lbu          s10, 16(s9)
                  c.srli       a2, 23
                  lbu          a7, 4(s9)
                  sb           s7, 14(s9)
                  c.nop
                  rem          a4, s2, sp
                  fence.i
                  lb           a2, -5(s9)
                  c.subw       s1, a1
                  sllw         s8, tp, t0
                  lhu          a4, 5(s9)
                  lh           s1, -11(s9)
                  fence.i
                  c.xor        a1, a0
                  lb           s11, 2(s9)
                  lwu          a7, -9(s9)
                  lb           t3, 5(s9)
                  srli         gp, ra, 47
                  sb           s3, -11(s9)
                  sh           tp, -9(s9)
                  c.slli       s11, 22
                  sw           s10, 15(s9)
                  lbu          s5, -15(s9)
                  remu         s0, a6, a1
                  lh           a7, -7(s9)
                  csrrw        a2, 0x340, s8
                  lb           a1, -3(s9)
                  sb           a0, 6(s9)
                  mulw         t0, t3, t6
                  add          gp, a0, s6
                  c.addi16sp   sp, 16
                  c.mv         s10, t2
                  lhu          s11, -7(s9)
                  sb           s6, 6(s9)
                  lb           t3, 4(s9)
                  sltu         gp, s4, tp
                  lb           sp, -14(s9)
                  and          zero, a2, t1
                  lw           t1, 11(s9)
                  c.addiw      a6, -1
                  lb           a1, 10(s9) #end riscv_load_store_rand_instr_stream_4
                  la           s5, region_0+720 #start riscv_hazard_instr_stream_4
                  srl          s9, a6, a5
                  and          s9, s9, a5
                  c.slli       a6, 18
                  xor          a3, s9, a7
                  lb           a6, 153(s5)
                  c.andi       a3, -1
                  mul          a6, a3, a5
                  sh           t6, 166(s5)
                  lbu          s9, -161(s5)
                  lbu          s9, -85(s5)
                  lh           a3, -98(s5)
                  divu         a7, a5, s9
                  lh           s9, 42(s5)
                  csrrs        a6, 0x340, a7
                  slli         s9, t6, 53
                  csrrw        a7, 0x340, a3
                  sh           a7, -18(s5)
                  c.addw       a3, a5
                  addiw        a3, s9, -1264
                  slti         s9, a5, 1495
                  srl          a7, t6, a7
                  slt          a5, t6, a7
                  sb           t6, -146(s5)
                  lhu          a3, -236(s5)
                  lbu          a5, 17(s5)
                  srlw         s9, a5, s9
                  remuw        s9, a3, a6
                  xori         a3, a5, 881
                  xori         s9, s9, 987
                  csrrsi       a6, 0x340, 13
                  lbu          t6, 91(s5)
                  c.li         a6, 27
                  sh           a7, -18(s5)
                  lw           s9, 252(s5)
                  c.andi       a3, 2
                  sub          a5, s9, a6
                  csrrs        a5, 0x340, a3
                  mulhu        a5, t6, a3
                  c.srli       a5, 31
                  lb           a5, 35(s5) #end riscv_hazard_instr_stream_4
                  la           s8, region_0+4 #start riscv_load_store_hazard_instr_stream_0
                  sraw         sp, s2, t3
                  ld           s2, 332(s8)
                  sb           a3, 59(s8)
                  c.sub        a2, s1
                  sb           s2, 59(s8)
                  lbu          s9, 59(s8)
                  sltu         t3, a1, a7
                  addw         sp, s10, a2
                  sb           a1, 59(s8)
                  lbu          t1, 59(s8)
                  lbu          a6, 59(s8)
                  lbu          ra, 59(s8)
                  sb           s0, 59(s8)
                  lbu          a0, 59(s8)
                  lb           s10, 59(s8)
                  sb           s11, 59(s8)
                  c.xor        a4, a4
                  sb           s0, 59(s8)
                  sb           a7, 718(s8) #end riscv_load_store_hazard_instr_stream_0
                  la           s1, region_1+1677 #start load_store_instr_stream_0
                  lb           s0, -212(s1)
                  la           a4, region_0+1578 #start load_store_instr_stream_1
                  lb           gp, -76(a4)
                  lbu          t2, 71(a4)
                  lbu          a3, -218(a4)
                  lh           t6, -7(s1)
                  sh           a7, 228(a4)
                  lbu          a6, -2(s1)
                  lbu          tp, 176(a4)
                  lbu          s2, 69(a4)
                  lbu          a7, -196(s1)
                  lb           t0, -243(a4)
                  sh           a0, -50(a4)
                  sb           s7, 39(a4)
                  sw           s2, 55(s1)
                  lbu          a5, 186(a4) #end load_store_instr_stream_1
                  sb           gp, -132(s1) #end load_store_instr_stream_0
                  la           gp, region_1+1804 #start riscv_load_store_hazard_instr_stream_1
                  or           a5, s11, a1
                  lb           s11, 57(gp)
                  slti         zero, s3, -1889
                  c.mv         s7, sp
                  lbu          t1, 57(gp)
                  mulhu        sp, s8, s2
                  c.xor        a0, a3
                  sb           s7, 57(gp)
                  lbu          s1, 51(gp)
                  lbu          a1, 5(gp)
                  lb           a5, 12(gp)
                  lwu          sp, 12(gp)
                  lbu          tp, 21(gp)
                  andi         s9, a3, 1753
                  lbu          s5, 55(gp)
                  sb           s8, -46(gp)
                  lbu          a4, -43(gp)
                  lb           t0, -47(gp)
                  sb           a1, -43(gp) #end riscv_load_store_hazard_instr_stream_1
                  la           s1, region_0+84 #start load_store_instr_stream_2
                  la           t0, region_0+1438 #start load_store_instr_stream_1
                  sb           sp, 312(s1)
                  sh           s2, -62(t0)
                  lb           a6, 1835(s1)
                  la           a3, region_0+640 #start load_store_instr_stream_0
                  sb           gp, -27(t0)
                  lh           a5, 122(s1)
                  lb           s9, 28(t0)
                  sb           s2, -203(a3)
                  lbu          zero, 53(t0)
                  lwu          s11, -6(t0)
                  lh           s11, 110(a3)
                  ld           t6, 564(s1)
                  lb           a1, 31(t0)
                  sb           s5, 69(a3)
                  lb           gp, -187(a3)
                  sb           sp, 24(t0)
                  lbu          s2, 89(a3)
                  lb           tp, 739(s1)
                  sb           t3, 125(s1)
                  sb           a1, -39(t0) #end load_store_instr_stream_1
                  sb           t6, 773(s1) #end load_store_instr_stream_2
                  lbu          s7, -37(a3) #end load_store_instr_stream_0
                  la           t3, region_1+761 #start riscv_load_store_hazard_instr_stream_2
                  sh           t2, -27(t3)
                  mulhu        zero, a2, a0
                  c.andi       s0, 7
                  c.addw       a2, a2
                  sb           s2, -27(t3)
                  c.addw       a4, s0
                  lhu          a1, -57(t3)
                  sltiu        t4, zero, 1116
                  ld           a6, -57(t3)
                  lb           t0, -57(t3)
                  lbu          sp, -48(t3)
                  lb           t6, -48(t3)
                  lh           a2, 23(t3)
                  lb           s0, -26(t3)
                  lb           s7, -26(t3) #end riscv_load_store_hazard_instr_stream_2
                  la           a0, region_0+1233 #start load_store_instr_stream_2
                  la           a4, region_0+291 #start load_store_instr_stream_4
                  la           t4, region_0+1857 #start load_store_instr_stream_1
                  sb           tp, -1008(t4)
                  lw           sp, -207(a4)
                  lbu          t6, 0(a0)
                  sb           a3, 8(a0)
                  sb           a6, 426(a4)
                  la           t0, region_0+1302 #start load_store_instr_stream_3
                  la           s4, region_0+277 #start load_store_instr_stream_0
                  lbu          t3, -595(t4)
                  sb           s2, 1423(a4)
                  lb           s10, 35(s4)
                  lb           s2, -1500(t4)
                  lbu          ra, -1660(t4)
                  sb           t6, -1630(t4)
                  lhu          s9, 299(a4)
                  lb           a6, -226(s4)
                  lbu          gp, -21(t0)
                  lbu          gp, 77(s4)
                  sb           s9, 0(a0)
                  lhu          ra, 753(a4)
                  lhu          a6, 13(a0)
                  lbu          s8, 1376(a4)
                  sb           t3, 37(t0)
                  sb           a4, 1008(a4)
                  sb           a7, -596(t4)
                  lh           ra, 30(t0)
                  lbu          s9, -16(a0)
                  lh           s1, 48(t0)
                  lb           t6, 13(a0) #end load_store_instr_stream_2
                  lhu          t6, -143(s4)
                  sb           ra, -886(t4)
                  lw           t6, -171(a4)
                  sb           s6, -51(t0) #end load_store_instr_stream_3
                  lh           a7, 1697(a4)
                  sb           t1, -952(t4) #end load_store_instr_stream_1
                  ld           a6, 197(a4) #end load_store_instr_stream_4
                  lb           s9, -195(s4)
                  sb           s3, -57(s4) #end load_store_instr_stream_0
                  la           sp, region_0+1159 #start riscv_load_store_rand_instr_stream_2
                  lbu          zero, -12(sp)
                  c.srli       a5, 6
                  sra          a2, ra, ra
                  sltiu        t2, gp, 199
                  rem          gp, a3, sp
                  sb           a2, 18(sp)
                  slliw        t6, t1, 8
                  mulh         gp, t2, t6
                  srai         t6, s10, 51
                  c.srli       a2, 4
                  add          ra, a2, sp
                  c.srai       a1, 9
                  srlw         s5, s3, a0
                  lb           s4, -36(sp)
                  lb           tp, 47(sp)
                  c.lui        s4, 13
                  lh           a2, 61(sp)
                  lh           s7, -21(sp)
                  rem          t6, s9, s6
                  lh           t1, -3(sp)
                  c.mv         s8, t4
                  slli         t2, t0, 63
                  c.or         a2, a3
                  lhu          s4, 27(sp)
                  lb           s4, 52(sp)
                  srli         tp, s1, 33
                  slti         zero, a0, -1282
                  lbu          s1, -28(sp)
                  andi         t3, s2, 1438
                  c.addiw      a2, -1
                  sb           sp, -62(sp) #end riscv_load_store_rand_instr_stream_2
                  la           t6, region_1+1196 #start load_store_instr_stream_2
                  la           a0, region_1+1567 #start load_store_instr_stream_1
                  lb           sp, 5(t6)
                  la           s2, region_1+1411 #start load_store_instr_stream_0
                  sb           t5, 10(s2)
                  la           t0, region_1+1109 #start load_store_instr_stream_3
                  sh           s9, 13(t0)
                  lw           zero, -16(t6)
                  sb           a7, 54(a0)
                  sd           s10, 12(t6)
                  sb           a1, 12(s2)
                  lb           t3, 0(t0)
                  lb           zero, -3(a0)
                  sb           t4, -10(t6)
                  lb           t1, -15(t6)
                  lb           a4, -16(t0)
                  sb           t3, 1(t0)
                  lbu          s9, -10(s2)
                  lb           s0, -16(s2)
                  lb           t2, 10(a0)
                  sb           s0, -10(a0)
                  lbu          zero, 7(s2)
                  sw           s3, -15(a0)
                  sb           s9, -2(s2)
                  lb           s10, 8(t0)
                  lb           sp, -4(a0)
                  sb           t4, -5(t0)
                  sb           s6, 5(t6)
                  lb           s1, 2(t0)
                  sb           tp, 36(a0)
                  lb           s5, 6(t0)
                  lbu          a3, -13(t6)
                  lhu          s7, -16(t6) #end load_store_instr_stream_2
                  sb           a5, 8(t0) #end load_store_instr_stream_3
                  lb           s5, -8(s2)
                  lb           a7, 18(a0) #end load_store_instr_stream_1
                  lb           t3, 7(s2) #end load_store_instr_stream_0
                  la           a1, region_1+294 #start load_store_instr_stream_0
                  lbu          s0, -115(a1)
                  lhu          s0, 42(a1)
                  sh           s8, -162(a1)
                  la           t2, region_0+1174 #start load_store_instr_stream_1
                  lbu          s7, 395(t2)
                  lh           s4, -138(a1)
                  sd           zero, -598(t2)
                  sb           s8, 395(t2)
                  lb           zero, 253(a1)
                  lhu          zero, -160(a1)
                  sb           s6, 207(a1)
                  lh           s4, -632(t2)
                  lbu          t3, 184(a1)
                  lb           s1, -16(a1)
                  lbu          a5, -53(t2) #end load_store_instr_stream_1
                  lb           a2, -143(a1) #end load_store_instr_stream_0
                  la           s7, region_0+504 #start riscv_hazard_instr_stream_0
                  lh           s5, 10(s7)
                  sh           a1, -26(s7)
                  sb           t2, -53(s7)
                  sb           a1, -27(s7)
                  sb           s5, -3(s7)
                  sb           a4, -10(s7)
                  c.and        a4, a4
                  sb           a1, -61(s7)
                  csrrc        a1, 0x340, s5
                  sb           a5, -49(s7)
                  lhu          a1, -24(s7)
                  sh           s5, -50(s7)
                  mulhu        a5, t2, a5
                  sh           t2, 46(s7)
                  sb           t2, 29(s7)
                  mulh         s5, t2, t2
                  lbu          a4, -53(s7)
                  lbu          a5, -59(s7)
                  lb           s5, -6(s7)
                  lbu          a4, -56(s7)
                  sd           s5, -56(s7)
                  lb           s5, -28(s7)
                  lbu          a1, -29(s7)
                  lbu          a1, 21(s7)
                  lbu          gp, -30(s7)
                  c.andi       a5, 31
                  lbu          t2, -14(s7)
                  divuw        gp, a5, gp
                  c.addi       a5, -1
                  lbu          s5, 5(s7)
                  sb           gp, -63(s7)
                  c.addiw      a5, -1
                  div          t2, a4, a5
                  lb           a5, 18(s7)
                  mulhsu       t2, a1, a5
                  sb           t2, 17(s7)
                  lbu          gp, -55(s7)
                  sub          s5, gp, s5
                  remu         a5, s5, t2
                  lbu          t2, 11(s7)
                  slliw        gp, t2, 22
                  sb           a5, -48(s7)
                  lbu          s5, -3(s7) #end riscv_hazard_instr_stream_0
                  csrrs        a1, 0x340, a3
                  sraiw        s11, a7, 5
                  remw         t6, s11, a4
                  slli         a4, t5, 3
                  lui          a3, 661906
                  c.srai       a3, 21
                  csrrwi       s1, 0x340, 17
                  c.subw       a1, s0
                  srai         s11, t4, 13
                  c.add        a6, a4
                  ori          s5, a1, -584
                  c.subw       a1, a4
                  xori         t1, s2, 1291
                  c.bnez       a1, 16f
                  c.and        a3, s1
                  bne          t0, zero, 18f
16:               c.slli       a1, 31
                  sltiu        a3, tp, 763
18:               mulh         s10, t2, a7
                  remuw        s0, a0, t1
                  add          s7, zero, gp
                  sll          tp, s10, s7
                  srlw         gp, ra, s10
                  remu         a3, s6, t2
                  srliw        t2, ra, 5
                  c.mv         sp, a6
                  c.xor        a5, a0
                  beq          a4, t2, 44f
                  csrrsi       zero, 0x340, 0
                  sraiw        gp, s6, 4
                  subw         ra, a0, a4
                  csrrc        s1, 0x340, a7
                  sllw         sp, a3, s10
                  subw         s5, a6, a3
                  srlw         a6, t2, zero
                  slliw        a5, tp, 19
                  csrrw        s8, 0x340, s2
                  c.addw       s1, a2
                  c.sub        a0, a0
                  rem          s0, sp, a1
                  bltu         t5, s10, 54f
                  remu         tp, a3, s0
                  rem          s2, s4, a7
                  c.nop
44:               csrrci       s10, 0x340, 0
                  sltu         ra, a5, a0
                  nop
                  c.nop
                  c.sub        a0, a4
                  sltu         s1, s10, a6
                  bgeu         zero, s0, 69f
                  ori          tp, a4, -887
                  srliw        t0, a2, 7
                  bne          s6, s2, 63f
54:               csrrs        t2, 0x340, s0
                  bltu         s4, s10, 58f
                  rem          s5, zero, s2
                  c.nop
58:               .4byte 0x00100073 # ebreak
                  c.subw       a2, a5
                  srlw         s11, s3, a0
                  xor          a3, a2, a6
                  and          a6, s2, t6
63:               slli         sp, s3, 45
                  addi         t0, a1, -635
                  slli         s10, s10, 42
                  addiw        a6, t3, 1278
                  and          s11, a0, sp
                  xori         t3, t6, -759
69:               sllw         a2, a1, t2
                  divu         a0, a2, s10
                  sub          s9, sp, t0
                  c.addi4spn   s1, sp, 112
                  fence.i
                  csrrw        s11, 0x340, s4
                  sra          a5, a7, sp
                  xori         s10, s7, -843
                  c.beqz       a4, 93f
                  rem          t0, s1, t3
                  mulhsu       a5, t3, s7
                  mul          t4, a2, s8
                  add          a6, a0, s3
                  beq          a4, s8, 94f
                  c.and        a4, a5
                  c.nop
                  fence
                  remu         t4, a6, a7
                  bltu         t0, s8, 102f
                  div          ra, a3, a2
                  srlw         t4, t3, a6
                  c.addw       a2, a3
                  divu         s11, sp, a4
                  slti         a3, s5, 584
93:               c.sub        a1, a3
94:               c.subw       a4, s0
                  mulhsu       a3, zero, s9
                  srai         a3, a5, 52
                  .4byte 0x00100073 # ebreak
                  csrrs        s0, 0x340, s3
                  remu         s8, a5, s10
                  srl          s8, gp, a4
                  addi         s1, t0, 1999
102:              c.addiw      a2, 9
                  c.addi4spn   a0, sp, 336
                  slliw        t0, a6, 12
                  fence.i
                  srlw         a1, a7, s8
                  c.xor        s1, a5
                  c.li         s7, 15
                  slli         t6, t5, 43
                  c.sub        s0, a2
                  csrrwi       a2, 0x340, 16
                  .4byte 0x00100073 # ebreak
                  addi         t4, a1, 264
                  srliw        t2, a6, 28
                  addw         s7, t5, a7
                  mulh         a4, s1, tp
                  csrrc        a6, 0x340, ra
                  c.addi       t0, 14
                  sltu         zero, t5, a0
                  srl          s11, s9, s9
                  mulhsu       a6, s8, a4
                  beq          a3, t1, 123f
123:              addi         t3, s0, -534
                  srl          t3, a1, ra
                  sltiu        a3, gp, -1660
                  nop
                  fence.i
                  c.addw       a0, a2
                  srai         ra, a5, 50
                  sraw         s7, a5, t5
                  divw         s0, s2, s10
                  csrrs        s11, 0x340, a1
                  c.nop
                  xori         t2, t6, -135
                  mulh         s7, a6, t5
                  c.addw       a4, a5
                  .4byte 0x00100073 # ebreak
                  mulhu        a3, t1, a5
                  lui          a6, 994784
                  add          t3, t2, t4
                  andi         a3, s10, 1865
                  c.or         a4, s0
                  mulw         tp, ra, t1
                  c.or         a2, a0
                  c.li         a1, -1
                  or           a7, tp, s3
                  sll          a4, s4, a7
                  c.beqz       a0, 150f
                  addi         s10, s7, -1351
150:              slliw        s7, a3, 3
                  nop
                  c.addi16sp   sp, -16
                  c.addi       ra, -1
                  remuw        a7, tp, t2
                  c.addi4spn   a4, sp, 624
                  bne          zero, s10, 176f
                  add          s4, zero, s6
                  auipc        a0, 302008
                  c.addi       t6, -1
                  srl          a3, s1, a7
                  xori         s1, s1, 1412
                  sra          t6, s1, s11
                  remuw        t4, s7, t2
                  srl          s2, s3, gp
                  csrrc        s1, 0x340, tp
                  slt          t4, s7, a3
                  c.subw       a0, s0
                  sub          s1, a0, t4
                  div          s8, a5, s10
                  divw         tp, s3, gp
                  c.or         a4, s0
                  c.subw       a2, a3
                  nop
                  c.addi4spn   a0, sp, 48
                  and          t6, s8, a1
176:              and          sp, t0, t0
                  c.srai       a0, 22
                  srai         s11, s11, 22
                  c.srli       a3, 15
                  sllw         s1, t0, s7
                  c.subw       s1, a4
                  srl          s0, s11, s5
                  csrrc        t1, 0x340, ra
                  slti         a0, s1, 300
                  sraw         a0, ra, tp
                  xor          s0, s1, sp
                  csrrw        ra, 0x340, s4
                  and          sp, s7, s2
                  sltiu        a5, t1, 930
                  csrrw        ra, 0x340, t1
                  beq          a0, s1, 204f
                  mulw         a7, t1, a2
                  divu         t6, zero, a1
                  sub          t1, a3, a5
                  c.subw       a3, a2
                  sltiu        s4, sp, 519
                  xor          s7, t2, a2
                  c.srai       a0, 17
                  ori          sp, s1, -1961
                  sll          s8, s11, s3
                  xori         s11, t6, 228
                  blt          a4, gp, 216f
                  c.subw       a4, a4
204:              c.and        a2, a5
                  c.or         a4, a0
                  rem          s11, t1, s10
                  divu         a4, s5, tp
                  c.and        a3, a4
                  mulh         t4, t1, s6
                  c.slli       t1, 3
                  sub          gp, t2, a7
                  c.li         a0, 27
                  csrrw        a1, 0x340, a1
                  srai         s8, a3, 57
                  or           s7, sp, t0
216:              addiw        s9, a0, -1568
                  sraiw        s2, a3, 6
                  mulw         t6, a3, a7
                  csrrs        a5, 0x340, a0
                  subw         tp, s7, s3
                  c.srai       a4, 11
                  addi         a2, t6, 1711
                  blt          s5, a1, 234f
                  bgeu         a5, a6, 234f
                  mulw         ra, s2, t0
                  c.or         a2, s0
                  andi         a2, sp, -1038
                  xor          s8, t2, s7
                  .4byte 0x00100073 # ebreak
                  fence
                  or           gp, s6, s2
                  rem          s10, a0, a2
                  bgeu         ra, sp, 245f
234:              auipc        tp, 74819
                  srli         ra, a7, 45
                  c.addi       a4, 28
                  bgeu         a4, ra, 245f
                  remuw        s10, s7, s3
                  nop
                  c.and        a3, a1
                  csrrw        sp, 0x340, s7
                  xor          sp, t4, a5
                  add          a2, s2, a1
                  c.addi16sp   sp, 304
245:              andi         a0, s1, -293
                  blt          t6, s9, 247f
247:              .4byte 0x00100073 # ebreak
                  c.nop
                  xori         zero, s7, -75
                  xori         a7, s10, 1354
                  mulh         t6, t2, ra
                  remw         a0, s8, a4
                  csrrwi       a0, 0x340, 25
                  xori         t1, a0, -298
                  slti         a5, t5, 1703
                  c.addw       a5, a2
                  bge          t6, a0, 271f
                  c.addw       a5, a4
                  csrrc        a7, 0x340, a2
                  remw         s0, s7, a7
                  bne          a1, a2, 266f
                  c.ebreak;c.nop;
                  addiw        s5, a2, -914
                  c.srli       a5, 22
                  srli         t0, t5, 56
266:              remuw        s11, s5, gp
                  c.beqz       a5, 268f
268:              addiw        s10, a1, 1002
                  slti         a0, s7, -1150
                  csrrs        a6, 0x340, zero
271:              c.lui        a7, 1
                  mulhu        a6, t0, a1
                  remw         t6, gp, tp
                  xor          tp, t4, a0
                  c.nop
                  bgeu         t2, s4, 296f
                  subw         s7, s11, s6
                  c.slli       a2, 16
                  c.xor        a1, a5
                  csrrwi       sp, 0x340, 28
                  srai         t3, a7, 11
                  mulhu        tp, t6, gp
                  slt          s4, t4, a0
                  sll          s9, s6, t5
                  sub          s8, t2, sp
                  c.subw       a5, s0
                  and          t0, s5, t5
                  remw         a7, s11, t5
                  fence.i
                  csrrs        t1, 0x340, ra
                  subw         a6, s9, zero
                  sub          s2, s10, a7
                  sraw         s10, t2, t0
                  c.bnez       a0, 309f
                  divuw        a3, a0, a7
296:              blt          t1, s11, 309f
                  nop
                  c.addiw      s8, -1
                  bne          a3, tp, 318f
                  c.addi16sp   sp, -16
                  fence.i
                  subw         s2, s2, s10
                  mulhsu       a7, zero, t0
                  xori         sp, t3, 1702
                  c.addi       tp, -1
                  sll          s0, tp, t2
                  mulhu        s5, t4, gp
                  fence
309:              and          gp, a3, a6
                  mulhsu       s10, t0, gp
                  sll          gp, t4, s11
                  mulh         t2, zero, s9
                  bge          s6, a6, 326f
                  blt          t2, t1, 316f
                  c.srai       a5, 25
316:              slli         a0, s5, 45
                  fence.i
318:              subw         tp, s1, t0
                  rem          s0, s2, a6
                  mulhsu       t4, tp, a3
                  add          s11, gp, a4
                  divuw        a3, tp, a5
                  or           a0, a5, sp
                  c.add        s10, s8
                  srai         a2, gp, 58
326:              divuw        s7, s7, sp
                  mul          a6, ra, t5
                  sraiw        s11, t0, 2
                  divu         tp, a1, a7
                  sltiu        ra, s7, 1061
                  addiw        s1, s11, -1747
                  slt          a2, t5, s7
                  la           a4, region_0+1270 #start riscv_hazard_instr_stream_1
                  andi         a0, t3, -111
                  xor          a0, tp, s4
                  lhu          t3, 542(a4)
                  csrrci       a5, 0x340, 26
                  xor          s4, a0, t3
                  csrrw        s4, 0x340, a5
                  sraw         a5, tp, a5
                  lb           s4, 361(a4)
                  lb           a0, -884(a4)
                  lbu          t0, 157(a4)
                  sraiw        s4, s4, 6
                  mulw         s4, a0, t0
                  sub          t0, tp, s4
                  lb           a5, 692(a4)
                  sb           tp, -567(a4)
                  sb           t0, -738(a4)
                  lbu          a5, -49(a4)
                  andi         a0, s4, 1591
                  csrrwi       t3, 0x340, 9
                  nop
                  lb           s4, -759(a4)
                  c.or         a0, a0
                  lhu          t3, -554(a4)
                  lb           t3, -1255(a4)
                  lbu          a5, -383(a4)
                  c.ebreak;c.nop;
                  divw         t3, s4, t3
                  lbu          t3, -495(a4)
                  csrrc        s4, 0x340, a0
                  c.srli       a5, 4
                  lb           a5, -1151(a4)
                  sb           tp, -258(a4)
                  lb           t3, -1134(a4)
                  sb           t3, 457(a4)
                  lh           a5, -360(a4) #end riscv_hazard_instr_stream_1
                  sll          a1, t1, a3
                  c.addi       sp, -1
                  slliw        tp, t2, 0
                  sraw         s8, s9, a2
                  c.addw       a4, a1
                  c.addi4spn   a2, sp, 288
                  mulh         a6, s8, s11
                  sraw         a2, s3, t2
                  c.mv         a1, a0
                  divuw        tp, a2, s2
                  csrrc        t1, 0x340, tp
                  csrrs        a6, 0x340, gp
                  c.srli       a2, 15
                  mulh         s4, zero, s6
                  bltu         s6, t6, 352f
                  c.and        s0, a5
                  divw         s1, sp, a6
                  rem          ra, s6, a7
                  csrrs        s10, 0x340, s9
352:              ori          s1, s11, -912
                  c.addiw      gp, -1
                  slliw        s0, tp, 31
                  addiw        a5, t6, 1758
                  c.and        a5, s1
                  nop
                  c.or         a1, s0
                  slt          s8, a5, s3
                  remw         a2, a5, a7
                  beq          s9, tp, 363f
                  c.add        t1, t5
363:              csrrci       zero, 0x340, 0
                  xor          s0, s3, a1
                  c.nop
                  remw         s8, s7, t4
                  srl          t6, t1, t0
                  and          t2, a7, s11
                  bltu         tp, s5, 372f
                  and          a4, s7, s6
                  blt          t0, a1, 373f
372:              sraw         a5, a0, a0
373:              sub          s9, s9, a7
                  divu         a7, t4, t5
                  addw         s11, s9, a7
                  csrrwi       s10, 0x340, 17
                  slt          a4, s7, gp
                  divuw        s11, s6, gp
                  mulhu        a2, t0, a5
                  bne          a7, s5, 400f
                  addi         s5, tp, -302
                  lui          s8, 318640
                  divw         a6, sp, s9
                  c.mv         a0, s10
                  remw         a7, t6, t5
                  blt          s3, a1, 399f
                  csrrci       ra, 0x340, 22
                  divu         t3, t2, t4
                  nop
                  divuw        t0, t0, s0
                  sraw         tp, tp, a3
                  slliw        t0, a5, 9
                  and          a5, tp, zero
                  nop
                  nop
                  csrrsi       s5, 0x340, 0
                  bge          t0, tp, 414f
                  sllw         sp, s1, t6
399:              blt          a0, s1, 418f
400:              xori         a0, s4, 983
                  sltu         tp, s2, a5
                  c.bnez       s0, 416f
                  bge          tp, sp, 423f
                  sraiw        s9, t4, 31
                  addiw        a1, s4, 123
                  mulhsu       ra, t5, s4
                  c.and        a0, s1
                  srl          s10, s4, a6
                  blt          t1, sp, 423f
                  sub          s10, a7, zero
                  c.addi       s1, -1
                  srai         s8, t5, 48
                  divuw        t4, s4, t3
414:              andi         a1, a3, -1905
                  c.add        s9, s0
416:              fence
                  mulhu        a3, t3, s2
418:              remw         t0, s5, gp
                  c.beqz       a5, 434f
                  divu         ra, a4, a3
                  divw         s8, s1, s4
                  divw         s0, t2, s10
423:              beq          t5, a7, 426f
                  sltiu        t0, a5, 1059
                  addiw        s5, s5, 807
426:              div          a6, t5, a5
                  c.addw       a3, a5
                  c.or         a2, s1
                  csrrs        a4, 0x340, a4
                  subw         s7, s3, a7
                  ori          s1, ra, -409
                  add          t4, t0, s0
                  sub          s8, s3, a4
434:              addi         a3, s5, 492
                  sraw         s10, s5, s10
                  slliw        ra, tp, 12
                  ori          a4, ra, -589
                  sub          zero, s2, s3
                  c.xor        a4, a5
                  andi         a7, s0, -977
                  slt          a3, a7, a3
                  auipc        t6, 746148
                  c.addi4spn   s1, sp, 320
                  c.lui        a0, 11
                  c.andi       a5, 1
                  c.or         s1, a1
                  remuw        s9, s4, s11
                  add          t1, a3, a6
                  auipc        s10, 889817
                  c.sub        a4, a3
                  c.lui        a6, 6
                  fence
                  c.xor        a1, a0
                  c.li         t4, 10
                  xor          a1, t0, a5
                  bne          s1, s9, 457f
457:              sll          s0, s1, t3
                  c.bnez       a1, 468f
                  c.srli       s1, 12
                  addi         t0, gp, 1991
                  csrrc        s11, 0x340, tp
                  sra          s4, t5, sp
                  c.bnez       a2, 475f
                  addiw        a4, s3, -724
                  sra          s2, a7, t2
                  srli         zero, s10, 36
                  c.nop
468:              and          s1, t2, s3
                  slli         gp, t2, 4
                  csrrw        s4, 0x340, t1
                  c.sub        a5, a2
                  c.srli       a2, 5
                  fence.i
                  fence.i
475:              sllw         s5, s7, a5
                  lui          t4, 718300
                  c.beqz       s1, 487f
                  blt          t2, s8, 479f
479:              blt          s5, a6, 492f
                  slt          a3, a2, gp
                  nop
                  .4byte 0x00100073 # ebreak
                  addw         a3, t5, t6
                  mulhsu       t0, t2, a2
                  c.lui        a3, 21
                  fence
487:              sraw         t2, sp, s9
                  sraw         s10, sp, ra
                  and          s11, a4, s5
                  sraw         a1, t5, a7
                  c.beqz       s0, 494f
492:              remu         gp, zero, s3
                  or           s7, s7, s8
494:              c.andi       s1, -1
                  sll          s5, s6, s10
                  mulw         s2, t2, a5
                  c.mv         gp, t5
                  srai         s5, t5, 37
                  mul          t0, s2, s3
                  addiw        a0, tp, 1099
                  subw         t6, t3, a7
                  sllw         ra, a2, t6
                  divu         t2, s2, t4
                  sltu         s4, tp, t4
                  c.addi16sp   sp, -16
                  srli         s5, a7, 62
                  divu         t1, t1, t1
                  c.add        t0, s2
                  subw         t0, s5, tp
                  c.addiw      t6, 25
                  add          s1, s9, s1
                  beq          sp, a0, 517f
                  addi         a1, s2, -792
                  add          t2, s1, a3
                  divuw        s2, a3, s1
                  srai         a7, s4, 19
517:              c.addi       s7, -1
                  fence
                  slli         a0, s5, 52
                  srliw        s11, s8, 19
                  xori         t6, s0, -494
                  c.subw       a1, s1
                  mul          t2, t6, sp
                  c.ebreak;c.nop;
                  divw         s1, s8, s2
                  c.or         s0, s1
                  lui          ra, 718428
                  sub          a4, a4, a2
                  c.srai       a4, 15
                  csrrsi       s1, 0x340, 30
                  remw         a3, t3, s9
                  c.or         a1, a3
                  fence
                  c.addw       a4, a1
                  add          s1, a1, a2
                  divuw        t2, gp, s1
                  c.andi       a5, 8
                  addi         t0, t6, 1408
                  addiw        t6, s9, 116
                  c.sub        a5, a5
                  nop
                  c.slli       t4, 14
                  mulw         s8, t4, sp
                  remuw        s11, a6, s10
                  subw         s7, t4, a3
                  addiw        t2, t1, -217
                  c.mv         a1, s1
                  remu         a7, s0, gp
                  c.xor        a4, s1
                  sraw         s8, t4, a7
                  csrrwi       zero, 0x340, 28
                  div          t4, s10, t2
                  remw         t2, t2, a4
                  c.li         s0, 27
                  csrrs        s5, 0x340, s2
                  divuw        s8, a2, s6
                  c.addw       s0, a3
                  c.sub        s0, a5
                  c.addiw      s10, 10
                  csrrsi       s10, 0x340, 0
                  divu         a5, t6, s2
                  c.addi4spn   a0, sp, 240
                  sra          a0, a0, t0
                  blt          t0, t1, 565f
565:              c.xor        a5, s1
                  bge          t0, a6, 571f
                  c.mv         t1, a2
                  c.srli       a1, 8
                  c.bnez       a1, 584f
                  bgeu         s8, a1, 583f
571:              fence.i
                  slliw        a2, sp, 7
                  c.li         sp, 0
                  slt          a7, s7, t2
                  sra          zero, sp, sp
                  addi         s5, s1, -639
                  divw         a1, a0, a5
                  mul          s10, ra, s9
                  divu         a4, t3, a0
                  c.beqz       a4, 599f
                  addi         t0, zero, 9 #init loop 1 counter
                  c.srli       a0, 21
                  csrrc        a2, 0x340, t4
                  srl          ra, a2, a4
                  addi         s10, zero, 7 #init loop 1 limit
sub_5_21_1_t:     slti         s8, t0, 614
                  c.addiw      s8, 20
                  addi         t0, t0, -4 #update loop 1 counter
                  c.li         s5, -1
                  csrrc        a2, 0x340, a7
                  c.subw       s1, a5
                  addi         t6, zero, 6 #init loop 0 counter
                  csrrsi       zero, 0x340, 28
                  addi         a5, zero, -10 #init loop 0 limit
                  addw         a1, s1, gp
sub_5_21_0_t:     nop
                  addi         t6, t6, -2 #update loop 0 counter
                  ori          a7, tp, -133
                  bne          t6, a5, sub_5_21_0_t #branch for loop 0
                  bgeu         t0, s10, sub_5_21_1_t #branch for loop 1
                  divw         ra, a1, s7
                  srlw         t1, t3, t0
                  auipc        s9, 488860
583:              xor          a4, t2, t4
584:              c.srai       a2, 14
                  sra          tp, zero, a0
                  slliw        t0, s2, 21
                  c.addi       s0, -1
                  div          t2, s6, tp
                  mulh         t1, s9, t4
                  c.addi4spn   a3, sp, 160
                  .4byte 0x00100073 # ebreak
                  divu         t4, s2, s7
                  nop
                  or           sp, t0, a1
                  fence
                  mulhu        s5, s7, t0
                  .4byte 0x00100073 # ebreak
                  div          a7, a2, a0
599:              lui          sp, 91602
                  sltiu        a3, t0, 1707
                  c.srli       a3, 7
                  sraw         a5, t1, a6
                  .4byte 0x00100073 # ebreak
                  bltu         a5, s3, 616f
                  srlw         a2, t4, s8
                  slt          t3, s11, s6
                  subw         s2, t2, s2
                  c.slli       a4, 8
                  sll          t1, sp, s1
                  addi         s4, sp, -1731
                  beq          t3, a4, 627f
                  c.slli       tp, 8
                  or           tp, gp, s1
                  c.sub        s1, a1
                  c.addi16sp   sp, 432
616:              or           s0, zero, ra
                  srli         s11, ra, 18
                  sraiw        a5, a2, 9
                  srlw         s11, s7, t4
                  c.li         s1, 30
                  c.or         a0, s0
                  ori          a4, t0, -947
                  mul          a6, t6, s0
                  srlw         s11, s11, t6
                  sraw         s5, s10, a3
                  mulh         a4, t0, s1
627:              srli         a6, s9, 45
                  divw         a4, s11, t4
                  mulhu        t1, a7, t6
                  c.bnez       a2, 641f
                  c.lui        t1, 16
                  srai         gp, s11, 2
                  c.bnez       a1, 647f
                  c.addiw      t2, 30
                  bltu         t4, a0, 643f
                  c.subw       a1, a1
                  divu         a7, s6, zero
                  nop
                  slliw        a1, a3, 13
                  mul          s0, s2, t6
641:              csrrs        zero, 0x340, a6
                  nop
643:              c.addi16sp   sp, -16
                  csrrsi       gp, 0x340, 21
                  c.li         a6, -1
                  fence
647:              c.or         a1, a5
                  mulhu        t0, a4, a1
                  c.addiw      s0, -1
                  sltu         s11, a2, sp
                  slliw        t6, a7, 19
                  auipc        t6, 617440
                  add          s8, a3, t2
                  xor          s4, a2, a6
                  c.bnez       a2, 660f
                  c.addiw      s2, 9
                  c.lui        t3, 30
                  csrrci       s0, 0x340, 0
                  bge          a3, s1, 674f
660:              c.addi       t0, 27
                  srai         a2, a6, 33
                  xori         a0, t5, 56
                  addw         a6, t1, s1
                  c.addi       a1, 15
                  sraw         t4, t6, ra
                  c.addi16sp   sp, -16
                  slti         a2, s3, -131
                  fence
                  bltu         a5, a7, 670f
670:              bge          s2, t5, 683f
                  addi         a0, s7, 1019
                  c.addi16sp   sp, 64
                  mul          s4, a2, tp
674:              slt          a7, s3, a4
                  c.and        a2, a3
                  csrrci       gp, 0x340, 27
                  csrrw        a2, 0x340, s10
                  remuw        a7, a2, t1
                  bne          a2, s2, 698f
                  srai         s11, s11, 37
                  csrrwi       s4, 0x340, 10
                  mulw         sp, a5, s0
683:              divu         s1, s3, a3
                  sraw         a4, ra, t2
                  c.addi       t4, 23
                  remuw        s1, s3, s11
                  sraw         s11, a7, sp
                  ori          sp, a3, -264
                  auipc        gp, 602528
                  c.addiw      a0, 24
                  csrrs        t3, 0x340, a1
                  sll          s10, t4, t0
                  c.or         s0, s1
                  c.sub        a0, a0
                  sll          gp, t2, s10
                  c.xor        a3, s0
                  slt          a2, t1, t6
698:              ori          a4, s5, -1050
                  sltiu        s5, s7, -2035
                  srl          s0, a5, sp
                  sraw         a6, s7, s2
                  beq          a3, t2, 715f
                  c.addi16sp   sp, -16
                  c.addi4spn   a5, sp, 96
                  lui          a6, 634037
                  andi         a0, a6, -1295
                  bne          a5, t3, 719f
                  srliw        a7, sp, 15
                  .4byte 0x00100073 # ebreak
                  bge          a0, t3, 730f
                  remw         sp, s6, s1
                  blt          s7, s9, 726f
                  xor          s11, a3, s9
                  subw         t2, t3, a4
715:              c.and        a0, a1
                  .4byte 0x00100073 # ebreak
                  c.nop
                  srai         s1, s3, 40
719:              xori         t4, a7, 678
                  c.bnez       a3, 739f
                  remuw        s4, s1, s2
                  c.or         s1, a0
                  andi         a6, t0, 514
                  csrrci       gp, 0x340, 0
                  mul          t1, a7, a0
726:              mulh         zero, s4, zero
                  fence.i
                  xori         s10, sp, 1262
                  c.addi       t6, 11
730:              div          s7, s2, t3
                  c.subw       a2, a0
                  add          s0, s1, s4
                  csrrs        s7, 0x340, a4
                  addw         gp, a5, gp
                  sra          t3, s11, a1
                  c.addi16sp   sp, -16
                  csrrc        a0, 0x340, t3
                  auipc        a0, 97407
739:              srlw         s4, a5, t6
                  c.addi16sp   sp, 288
                  sllw         a0, tp, a0
                  remw         t1, t3, t6
                  fence.i
                  bltu         ra, s0, 760f
                  mulhu        a2, a0, a3
                  c.addi4spn   s0, sp, 560
                  subw         zero, tp, s3
                  mulw         tp, t0, t5
                  csrrwi       t0, 0x340, 26
                  div          sp, s9, a3
                  csrrc        t3, 0x340, s11
                  c.addw       s0, a1
                  blt          a2, a3, 766f
                  lui          s2, 433468
                  c.mv         a2, a0
                  la           t3, region_1+738 #start load_store_instr_stream_0
                  la           s8, region_0+1465 #start load_store_instr_stream_1
                  lbu          a1, -226(s8)
                  lb           a6, 187(s8)
                  lbu          a2, 256(s8)
                  lb           t6, 849(t3)
                  ld           a7, 151(s8)
                  lb           s9, -212(s8)
                  lh           a6, -646(t3)
                  lb           a0, -38(s8)
                  lb           zero, 1(s8)
                  sb           a6, 233(s8) #end load_store_instr_stream_1
                  sb           t6, 1116(t3)
                  lb           t4, -459(t3)
                  lbu          s7, 17(t3) #end load_store_instr_stream_0
                  csrrsi       t3, 0x340, 30
                  slti         t4, s8, 1702
                  csrrsi       ra, 0x340, 0
                  c.addiw      s7, 3
760:              nop
                  slliw        a1, s8, 25
                  sll          s9, gp, t0
                  divu         s9, gp, s6
                  c.mv         tp, a2
                  sltu         a2, s2, t0
766:              fence.i
                  c.mv         ra, a3
                  c.subw       a2, a1
                  addw         s8, s11, s3
                  c.srli       a0, 20
                  csrrsi       a7, 0x340, 27
                  c.addiw      a5, 4
                  subw         s8, a4, ra
                  c.addw       a4, s0
                  c.bnez       s0, 795f
                  bge          tp, a4, 791f
                  slliw        a2, t0, 4
                  andi         s5, a6, 957
                  slliw        tp, tp, 0
                  la           s11, region_1+498 #start load_store_instr_stream_2
                  lb           gp, -111(s11)
                  la           s9, region_1+805 #start load_store_instr_stream_0
                  lh           gp, 164(s11)
                  lbu          t0, 652(s9)
                  lbu          s10, -24(s11)
                  sh           s9, -226(s11)
                  la           a1, region_1+1085 #start load_store_instr_stream_1
                  lbu          a6, 83(s11)
                  lbu          s0, 4(s11)
                  sb           s9, -587(a1)
                  lbu          t0, 433(a1)
                  lbu          zero, 738(s9)
                  lhu          t6, 275(a1)
                  sb           s2, 231(s11) #end load_store_instr_stream_2
                  sb           a7, 813(s9)
                  lb           t4, -358(a1)
                  sb           t6, -112(s9)
                  lw           t4, 739(a1)
                  lbu          zero, 449(a1)
                  lb           a5, 367(s9)
                  sh           a3, 411(a1)
                  sb           t3, -793(s9)
                  sb           s5, -517(a1) #end load_store_instr_stream_1
                  lb           a3, 85(s9) #end load_store_instr_stream_0
                  mulw         a6, gp, tp
                  mulhsu       s11, tp, sp
                  xor          a5, a5, ra
                  csrrw        s10, 0x340, a2
                  and          sp, a2, a5
                  fence
                  c.lui        s10, 15
                  fence.i
                  blt          s4, a2, 789f
789:              srai         s10, t1, 46
                  la           t0, region_1+1971 #start riscv_load_store_rand_instr_stream_1
                  sb           ra, -24(t0)
                  c.slli       a5, 10
                  lb           ra, 12(t0)
                  remuw        a7, s7, t6
                  sltiu        a5, a4, 601
                  lb           sp, -2(t0)
                  sb           s1, 13(t0)
                  sw           s0, -63(t0)
                  lb           s4, -9(t0)
                  lb           sp, -29(t0)
                  sb           zero, -58(t0)
                  lbu          t6, -50(t0)
                  sltiu        a0, s4, 561
                  sb           a1, -4(t0)
                  lb           tp, -28(t0)
                  sll          s11, s6, s9
                  sb           s7, -56(t0)
                  sh           t6, -17(t0)
                  sb           s10, -44(t0)
                  lb           s7, -46(t0)
                  fence.i
                  mulhu        s7, s7, s3
                  and          t2, a2, a2
                  lb           a5, -42(t0)
                  lb           t4, -24(t0)
                  c.addi16sp   sp, 240
                  lb           a4, -49(t0)
                  sh           s8, -25(t0)
                  sb           s6, -20(t0)
                  slt          a6, t5, t6
                  lbu          t4, -18(t0)
                  lbu          a6, -60(t0)
                  c.li         a3, -1
                  lb           t3, -46(t0)
                  slliw        gp, t3, 7
                  lb           s11, 0(t0)
                  sb           s7, -40(t0)
                  or           s7, t3, s3
                  andi         sp, t4, -1024
                  sb           s5, -32(t0)
                  sw           a6, -23(t0)
                  sh           s5, -57(t0) #end riscv_load_store_rand_instr_stream_1
                  c.srai       a4, 5
791:              addiw        a0, t6, -695
                  mulw         tp, a3, gp
                  or           t2, s1, s4
                  c.subw       a0, a5
795:              remw         a4, a5, a1
                  srliw        s2, a6, 6
                  remuw        sp, s1, t4
                  add          s7, s5, s4
                  addi         zero, s11, -59
                  xor          s2, a2, a3
                  remu         a5, s1, t2
                  bne          a5, s1, 805f
                  fence.i
                  .4byte 0x00100073 # ebreak
805:              slt          a4, s5, s8
                  bge          a1, tp, 808f
                  c.sub        a1, a1
808:              sll          t6, a7, s3
                  bne          a7, s3, 811f
                  c.ebreak;c.nop;
811:              mulh         tp, a0, s8
                  sraiw        s8, t6, 19
                  srlw         a0, s0, s2
                  srlw         a6, s9, s9
                  mulhu        s2, sp, s10
                  fence
                  c.nop
                  sll          t0, s3, gp
                  addi         a1, t0, -539
                  divu         s9, s11, s0
                  remuw        s9, ra, a7
                  c.and        a2, a1
                  beq          s4, a4, 835f
                  beq          s6, s8, 835f
                  c.beqz       a0, 839f
                  andi         gp, s1, -639
                  c.subw       s1, s0
                  c.add        gp, ra
                  auipc        sp, 249029
                  c.add        s8, a7
                  csrrwi       t1, 0x340, 29
                  bgeu         a3, ra, 835f
                  csrrs        a3, 0x340, a6
                  csrrwi       gp, 0x340, 28
835:              c.nop
                  csrrs        s10, 0x340, t0
                  slti         a4, t0, -323
                  slliw        t3, a1, 12
839:              c.ebreak;c.nop;
                  c.add        t2, a7
                  c.addi       s0, 2
                  srl          ra, a5, t1
                  c.and        s1, a4
                  add          sp, s8, s9
                  or           t3, gp, gp
                  subw         a2, a5, sp
                  c.or         a4, a4
                  c.or         a2, a4
                  divw         s0, t4, s9
                  c.andi       s0, 21
                  slliw        a1, s6, 25
                  divu         a5, s7, ra
                  and          s5, a1, ra
                  fence
                  csrrsi       t0, 0x340, 28
                  c.srli       a5, 2
                  div          s4, a5, gp
                  divuw        t0, a4, t3
                  sltiu        s4, s5, 954
                  slti         s4, s2, -1650
                  blt          s5, a4, 871f
                  srliw        s7, a4, 23
                  rem          a2, tp, a6
                  or           s11, a1, a5
                  c.addi       s9, 5
                  mulw         s7, a5, t4
                  remw         a5, s1, a6
                  slli         s8, a3, 2
                  sltu         t2, s9, a0
                  c.or         a5, s0
871:              c.nop
                  mulw         s5, t5, zero
                  c.sub        a3, s1
                  rem          s11, s7, t6
                  c.beqz       a3, 880f
                  sub          a3, t5, s9
                  csrrsi       s7, 0x340, 27
                  bge          t0, t4, 892f
                  csrrsi       s5, 0x340, 1
880:              c.sub        s1, a5
                  c.addi4spn   a0, sp, 192
                  bgeu         a2, s0, 899f
                  c.addi       sp, -1
                  csrrw        sp, 0x340, t4
                  c.li         a1, -1
                  c.li         t0, 28
                  mulhsu       a2, a4, t0
                  addw         s0, s7, gp
                  mulh         t2, zero, a6
                  subw         s0, a7, t5
                  sra          a6, s5, a7
892:              c.and        a5, a0
                  bgeu         a5, t2, 903f
                  divuw        a6, a3, a0
                  c.subw       a1, a5
                  or           t4, t5, t1
                  c.nop
                  sub          s2, t0, a2
899:              c.addw       s1, a0
                  mul          s1, a3, t1
                  c.ebreak;c.nop;
                  c.mv         a3, a0
903:              csrrci       tp, 0x340, 0
                  sltiu        a0, s9, -1001
                  c.sub        s1, a5
                  bgeu         s11, s8, 907f
907:              ori          a1, s6, 508
                  sll          tp, a5, s0
                  c.and        a2, a1
                  andi         a1, a3, -1764
                  mulh         a4, t1, s1
                  c.andi       a1, -1
                  bgeu         s7, tp, 916f
                  c.slli       t2, 8
                  c.li         s10, 14
916:              addw         s4, a2, s0
                  bne          s4, s9, 925f
                  addw         s8, s0, a0
                  fence.i
                  c.slli       a3, 27
                  auipc        sp, 135378
                  and          s1, a6, s0
                  c.andi       a5, 28
                  divu         s0, a6, t1
925:              blt          t3, t6, 928f
                  .4byte 0x00100073 # ebreak
                  mulhsu       s0, a7, a3
928:              sraw         t1, t2, s3
                  bge          t0, a7, 931f
                  fence
931:              beq          s4, s10, 943f
                  csrrc        s10, 0x340, a2
                  c.ebreak;c.nop;
                  c.bnez       a2, 950f
                  c.and        a4, a0
                  bne          a2, tp, 939f
                  slti         t1, s11, 1258
                  c.subw       s0, a1
939:              slt          a1, ra, t3
                  slti         a3, s2, 621
                  slt          ra, s3, a7
                  mulw         a6, s3, s7
943:              c.srli       a3, 23
                  sltu         a0, s10, a7
                  remw         a3, s11, t6
                  div          s2, s7, s10
                  srlw         a0, s11, tp
                  c.addi       s9, -1
                  addw         tp, s9, gp
950:              c.addiw      t6, 14
                  remu         t0, a5, s7
                  blt          gp, sp, 972f
                  mulw         a4, s9, s9
                  mulhu        t1, s8, s3
                  slt          s1, a2, s1
                  nop
                  la           a7, region_0+1632 #start load_store_instr_stream_1
                  sb           s0, -34(a7)
                  la           sp, region_0+1090 #start load_store_instr_stream_0
                  sb           s10, 8(sp)
                  sb           s6, -33(a7)
                  lbu          s11, -53(a7)
                  lbu          a3, -43(a7)
                  sb           a4, 3(sp)
                  lb           zero, -24(a7)
                  lbu          a3, -12(sp)
                  sw           t3, 28(a7)
                  lbu          t3, -15(a7)
                  lbu          t0, 61(a7)
                  lb           t0, 5(sp)
                  sh           s1, -46(a7) #end load_store_instr_stream_1
                  sw           t0, -2(sp) #end load_store_instr_stream_0
                  c.andi       s0, -1
                  sra          s11, a0, s10
                  srai         a5, t1, 10
                  remu         a3, a5, ra
                  csrrsi       s2, 0x340, 22
                  slliw        a6, gp, 16
                  mulhsu       tp, gp, ra
                  xor          ra, t1, s6
                  slti         t3, a4, 1872
                  remu         a4, t2, s11
                  remu         a0, s0, s6
                  c.addiw      t2, 17
                  c.ebreak;c.nop;
                  sraw         t2, s10, s8
                  mulhsu       s7, a2, t6
972:              c.and        s0, a1
                  addw         a5, a7, s7
                  mulhsu       s1, t6, s11
                  c.ebreak;c.nop;
                  slli         ra, s3, 4
                  lui          a4, 687892
                  c.beqz       a1, 980f
                  slti         a3, t2, 701
980:              srliw        gp, s9, 7
                  sltu         s7, sp, a2
                  c.addw       a0, a0
                  and          s2, s11, t2
                  fence
                  xori         t0, zero, -31
                  .4byte 0x00100073 # ebreak
                  csrrc        a5, 0x340, t5
                  sraw         a7, gp, s9
                  mulw         a3, s9, s8
                  sll          t1, s1, a4
                  srliw        a4, sp, 13
                  .4byte 0x00100073 # ebreak
                  xor          s8, s4, a0
                  bne          gp, t0, 997f
                  csrrc        t1, 0x340, s0
                  bge          a7, t4, 1015f
997:              c.or         s0, a0
                  lui          gp, 540061
                  c.addw       a0, a3
                  bne          tp, s5, 1015f
                  c.srli       a1, 7
                  divu         s0, a3, s5
                  srli         s11, a5, 37
                  c.or         s1, s0
                  c.srli       s0, 25
                  subw         zero, s11, s4
                  sltu         s9, a6, a5
                  c.li         a1, 13
                  mulw         s8, a4, t1
                  c.addi       a6, 8
                  fence.i
                  sllw         s11, s2, s10
                  c.sub        s1, a2
                  c.andi       a1, -1
1015:             csrrwi       a3, 0x340, 22
                  sllw         t4, s10, t3
                  remu         s1, a5, a5
                  slti         a4, sp, 265
                  csrrwi       a2, 0x340, 7
                  xori         s0, s10, -1064
                  sltu         s7, s8, t0
                  c.addi4spn   a3, sp, 336
                  lui          ra, 552775
                  csrrs        gp, 0x340, a6
                  sll          a1, a5, t4
                  divu         a7, a2, s5
                  mulw         t0, t5, s9
                  bltu         t2, a0, 1041f
                  c.sub        a1, a1
                  slt          t1, a3, a7
                  rem          a1, a7, a4
                  .4byte 0x00100073 # ebreak
                  csrrwi       s0, 0x340, 29
                  fence
                  mul          s1, a2, s5
                  sltiu        s4, a5, 1917
                  and          tp, a4, ra
                  c.add        a6, gp
                  mulhsu       t3, sp, s10
                  c.lui        s7, 4
1041:             mulw         s1, s6, t0
                  mulw         a4, t6, s5
                  csrrci       t6, 0x340, 0
                  divw         a2, s4, s1
                  c.sub        s1, a3
                  c.beqz       a3, 1057f
                  csrrw        s2, 0x340, s1
                  sltu         s9, ra, t5
                  c.srai       a3, 8
                  remu         t3, t2, a7
                  xor          s0, s10, s11
                  rem          s5, s11, s8
                  or           a6, t5, a4
                  c.sub        s1, a4
                  and          a3, a0, t3
                  slti         gp, t1, 517
1057:             srai         gp, s7, 63
                  sraiw        s9, s4, 18
                  xor          ra, a3, s3
                  c.slli       sp, 3
                  c.and        a3, a3
                  lui          zero, 139247
                  xor          ra, s4, s1
                  c.addiw      a1, 27
                  remw         a2, ra, t1
                  beq          t5, s10, 1080f
                  bltu         a0, sp, 1087f
                  mulhu        t0, s7, s6
                  fence
                  c.beqz       a2, 1071f
1071:             mul          s0, t3, s1
                  div          t4, a0, tp
                  slli         s2, s4, 5
                  slliw        a4, gp, 23
                  csrrsi       t3, 0x340, 0
                  srliw        a7, s1, 16
                  sraw         a3, s1, s0
                  divu         a1, a1, a0
                  slt          a2, s7, s0
1080:             remw         gp, a0, gp
                  lui          a5, 30030
                  bgeu         t4, s10, 1096f
                  c.addi       s8, -1
                  div          a3, a1, a7
                  srai         a2, s3, 35
                  blt          a1, a0, 1091f
1087:             fence
                  fence.i
                  csrrc        s4, 0x340, gp
                  divw         a4, a3, s2
1091:             addw         s8, s7, a5
                  remu         t1, s11, ra
                  c.mv         s4, s10
                  sltiu        s1, zero, -1085
                  div          t0, s8, a6
1096:             c.srli       s0, 23
                  mul          gp, a2, s6
                  c.beqz       a4, 1108f
                  divuw        s4, gp, a2
                  and          a6, t3, s10
                  auipc        t3, 911340
                  beq          a5, sp, 1103f
1103:             andi         ra, gp, -1496
                  sllw         a1, s9, s3
                  c.sub        a0, a1
                  sllw         s0, a3, s10
                  c.and        a2, s1
1108:             bne          a6, a1, 1125f
                  c.lui        s10, 19
                  srai         t6, t0, 52
                  c.lui        a6, 18
                  auipc        a6, 323844
                  mulhu        a0, s6, ra
                  sltiu        s2, s0, -66
                  subw         gp, a3, s5
                  divw         a3, t6, a1
                  auipc        s9, 19022
                  csrrc        s7, 0x340, t4
                  c.addiw      s11, 15
                  divu         a4, t0, a1
                  .4byte 0x00100073 # ebreak
                  divw         t6, s5, t5
                  divw         s9, a7, a4
                  srlw         a2, a2, t3
1125:             remw         t3, t5, a7
                  and          t2, t3, t1
                  .4byte 0x00100073 # ebreak
                  sllw         s4, a2, a7
                  sll          s10, a0, zero
                  bgeu         t0, a0, 1143f
                  xori         a7, sp, 1022
                  csrrsi       s1, 0x340, 0
                  c.andi       a4, -1
                  addi         t0, s2, -1014
                  c.addi4spn   a3, sp, 1008
                  mulh         t0, t4, s2
                  c.addi       a0, 3
                  slli         a0, t4, 8
                  xori         s9, a7, -356
                  csrrci       s10, 0x340, 0
                  xori         s9, tp, -1157
                  sll          sp, a3, gp
1143:             c.srai       a5, 1
                  ori          s8, t4, -883
                  srliw        t1, s4, 7
                  c.xor        a4, a3
                  srliw        s4, t2, 24
                  c.add        s0, s3
                  xor          s4, a7, a7
                  c.addiw      t1, 16
                  c.srli       a2, 6
                  srlw         a1, s10, a0
                  divw         zero, zero, t6
                  sllw         s9, gp, s11
                  csrrc        a4, 0x340, s6
                  fence.i
                  sll          s11, a6, t2
                  slliw        a0, a6, 5
                  mulw         a6, t1, gp
                  ori          t6, t2, 328
                  slli         t2, s9, 62
                  csrrsi       t3, 0x340, 27
                  lui          a5, 391414
                  c.and        a2, a2
                  c.srai       a3, 30
                  csrrci       sp, 0x340, 2
                  sraw         s1, s5, a3
                  auipc        sp, 995735
                  divu         s9, t1, a0
                  srliw        t1, s4, 22
                  fence
                  srai         a0, tp, 33
                  csrrsi       a5, 0x340, 0
                  c.nop
                  srliw        t0, s10, 24
                  srli         t6, s0, 4
                  c.li         s9, 18
                  csrrsi       a3, 0x340, 0
                  div          ra, zero, a3
                  slli         t0, gp, 46
                  remuw        s2, s4, t5
                  remu         a7, s2, s0
                  mulhu        a6, a0, sp
                  addw         t2, s7, s5
                  c.xor        s1, a3
                  c.or         a1, a4
                  srai         s11, a1, 50
                  csrrwi       ra, 0x340, 23
                  beq          a6, s5, 1194f
                  c.or         a0, a5
                  c.addi       t0, -1
                  mulhu        s10, s4, a2
                  div          ra, s0, s11
1194:             ori          a5, a4, 1350
                  sraiw        s5, s3, 15
                  c.and        s0, a3
                  addw         s10, s7, a1
                  c.li         s1, -1
                  csrrsi       a4, 0x340, 0
                  and          s4, a3, t4
                  c.subw       a0, a5
                  srli         sp, s9, 20
                  remw         sp, a6, t1
                  xori         a4, s4, 458
                  srl          s8, t1, a7
                  c.bnez       a1, 1216f
                  slliw        t6, s6, 4
                  c.and        a4, s1
                  mulhsu       s1, tp, a4
                  ori          a0, a4, -665
                  mulhu        t3, a5, a4
                  c.or         a2, s1
                  sra          ra, t6, s7
                  divw         s9, s4, gp
                  c.li         t1, -1
1216:             slli         a5, s0, 48
                  add          tp, tp, tp
                  c.lui        a6, 6
                  divu         t6, gp, sp
                  c.lui        s9, 22
                  remu         gp, t3, t6
                  srai         sp, a7, 49
                  srl          a4, t2, s1
                  addi         s11, s2, -348
                  csrrw        s4, 0x340, zero
                  sltu         s11, t1, a7
                  nop
                  c.addi4spn   a3, sp, 800
                  andi         t1, s7, -519
                  bltu         t1, s2, 1243f
                  c.ebreak;c.nop;
                  srliw        a2, sp, 18
                  auipc        zero, 661767
                  sllw         a0, gp, s6
                  div          ra, t3, s6
                  bge          tp, s6, 1255f
                  addw         s2, gp, a3
                  mulh         a2, a4, t6
                  srlw         t1, a3, a1
                  c.lui        s7, 17
                  addw         s10, s7, t0
                  c.nop
1243:             or           zero, a6, s4
                  mulw         s9, a5, ra
                  c.nop
                  divw         s1, ra, a7
                  addi         gp, s11, 1299
                  andi         s2, zero, -359
                  nop
                  srli         s11, s1, 55
                  srai         gp, t6, 47
                  c.or         a3, a5
                  xori         s1, s9, -1018
                  c.or         a1, a0
1255:             auipc        s11, 785992
                  csrrci       a5, 0x340, 0
                  .4byte 0x00100073 # ebreak
                  xor          a1, sp, t1
                  lui          tp, 1018546
                  c.nop
                  divw         a4, s3, s7
                  slt          sp, a3, s3
                  csrrwi       t6, 0x340, 8
                  bgeu         s10, t0, 1276f
                  c.nop
                  mulhsu       sp, s8, a2
                  c.nop
                  sub          s10, s6, a1
                  lui          a3, 113361
                  c.ebreak;c.nop;
                  mulhsu       ra, s2, s1
                  mulhu        s10, ra, gp
                  csrrci       s7, 0x340, 6
                  c.slli       a6, 11
                  and          s5, s6, a6
1276:             subw         a4, s0, zero
                  srai         s7, a3, 2
                  c.sub        a4, a5
                  bgeu         sp, t1, 1280f
1280:             mulhsu       a3, a6, a5
                  c.subw       s1, a2
                  sltiu        s10, a6, -457
                  c.addi16sp   sp, -16
                  sraiw        a0, a5, 21
                  xor          a0, t4, s6
                  c.beqz       s0, 1301f
                  lui          t2, 295647
                  divuw        a1, t1, s11
                  bltu         s1, t5, 1297f
                  c.li         a1, 16
                  blt          a3, sp, 1305f
                  srai         s9, s9, 0
                  c.srli       a0, 22
                  c.srli       a4, 26
                  blt          t5, s5, 1310f
                  c.bnez       a5, 1313f
1297:             c.or         a1, s0
                  csrrwi       a3, 0x340, 19
                  csrrw        t0, 0x340, s1
                  sltiu        a1, gp, -1763
1301:             c.lui        s4, 16
                  c.and        a2, a4
                  addi         t0, t5, -1560
                  remw         s0, t0, ra
1305:             sllw         s5, t1, a1
                  c.srai       a0, 4
                  c.subw       a0, s0
                  sll          s5, s1, s3
                  fence.i
1310:             slli         a7, s5, 60
                  addiw        a2, s4, 1941
                  bgeu         t0, a4, 1327f
1313:             c.and        a3, a1
                  blt          s10, ra, 1319f
                  xor          a0, s6, t6
                  c.beqz       a4, 1324f
                  sltu         s1, ra, a4
                  slt          t2, zero, s5
1319:             c.andi       a2, 31
                  xor          t6, sp, gp
                  xori         s5, a2, -753
                  lui          t2, 774264
                  divw         s4, a2, a7
1324:             slti         s7, s1, -1322
                  srlw         s5, gp, s3
                  bge          a2, gp, 1329f
1327:             sltu         zero, a7, t0
                  srl          s11, s1, a4
1329:             subw         ra, a7, s8
                  bltu         a2, a2, 1331f
1331:             sll          zero, a6, a4
                  beq          ra, s0, 1343f
                  c.ebreak;c.nop;
                  c.srai       a0, 16
                  addi         s0, s3, 1133
                  srliw        sp, s7, 2
                  c.srai       a2, 24
                  c.slli       a4, 2
                  mulhsu       a7, tp, tp
                  c.or         s1, s0
                  lui          a7, 1014477
                  c.li         s1, -1
1343:             addi         a6, a7, 1525
                  c.addi16sp   sp, 160
                  sub          a2, s9, t4
                  fence
                  remuw        s10, s6, a5
                  c.add        a1, s3
                  or           gp, tp, s1
                  sltu         s7, t1, a1
                  c.addiw      a1, 30
                  sltiu        s0, s11, 907
                  bltu         a7, a1, 1354f
1354:             addw         a3, a7, s6
                  addw         s5, t6, s11
                  c.andi       a5, -1
                  divuw        gp, s6, t6
                  blt          s0, s8, 1360f
                  c.srai       a5, 29
1360:             addi         t4, s10, 1275
                  andi         t3, a2, -2030
                  c.lui        t4, 29
                  subw         s8, s2, a3
                  sltiu        t3, t5, 1448
                  bge          gp, sp, 1366f
1366:             slli         sp, t2, 28
                  slti         ra, s0, 249
                  c.nop
                  auipc        s5, 1000781
                  c.and        s0, a0
                  c.or         s1, s1
                  c.and        s1, a5
                  mulhsu       a6, s5, t2
                  srlw         t0, a0, t6
                  c.slli       t0, 1
                  or           a4, a6, t6
                  c.subw       a5, a1
                  bge          s11, s8, 1390f
                  slli         sp, a0, 62
                  bltu         s0, a3, 1382f
                  c.addi16sp   sp, -16
1382:             .4byte 0x00100073 # ebreak
                  c.sub        s0, a1
                  c.subw       a0, a0
                  srlw         sp, t0, a2
                  remw         t2, sp, a5
sub_5_9:          jal          s10, 29f
0:                c.j          18f
1:                c.j          30f
2:                jal          ra, 23f
3:                c.j          0b
4:                jal          t1, 26f
5:                c.j          22f
6:                c.j          21f
7:                c.j          1b
8:                c.j          24f
9:                c.j          20f
10:               c.j          5b
11:               jal          ra, 7b
12:               c.j          14f
13:               c.j          8b
14:               jal          ra, 13b
15:               c.j          17f
16:               jal          ra, 12b
17:               c.j          2b
18:               jal          ra, 9b
19:               jal          t1, 27f
20:               jal          ra, 25f
21:               jal          ra, 10b
22:               jal          sp, 11b
23:               c.j          19b
24:               jal          t1, 4b
25:               c.j          15b
26:               jal          ra, 6b
27:               jal          ra, 28f
28:               c.j          16b
29:               c.j          3b
30:               c.addi16sp   sp, -16
                  c.beqz       a0, 1407f
                  mulh         a3, s9, tp
                  c.bnez       s0, 1405f
1390:             c.or         a4, s1
                  sll          a7, a3, gp
                  xori         t4, t5, 575
                  subw         a6, a5, s8
                  srliw        t1, t0, 12
                  srli         gp, s8, 56
                  c.bnez       a1, 1416f
                  divuw        sp, t3, s1
                  slt          s0, a2, a6
                  c.addiw      s7, 3
                  divu         s4, s3, s5
                  bltu         s10, a2, 1414f
                  c.bnez       a4, 1405f
                  c.addi16sp   sp, -16
                  auipc        s10, 974905
1405:             c.li         a6, 20
                  c.subw       a3, a1
1407:             or           t4, s11, a3
                  c.or         s0, a0
                  sraiw        t4, a5, 30
                  addw         s5, sp, t6
                  csrrw        a4, 0x340, a6
                  fence
                  mulhu        s1, tp, zero
1414:             mulh         a1, s7, s2
                  c.mv         a1, s10
1416:             c.ebreak;c.nop;
                  remu         ra, s0, s11
                  srli         t6, zero, 57
                  c.addiw      s5, -1
                  c.addi4spn   s1, sp, 864
                  csrrwi       t4, 0x340, 7
                  subw         a7, a6, zero
                  remuw        s11, gp, tp
                  addw         t0, t3, s11
                  csrrc        gp, 0x340, s7
                  div          s11, s1, a6
                  div          gp, a1, s3
                  addw         s4, a7, t6
                  xor          t3, sp, a5
                  remu         s5, s4, t1
                  c.xor        a3, s0
                  c.or         a5, s0
                  bge          a6, s10, 1436f
                  xor          ra, a7, s6
                  mulh         a2, s1, s1
1436:             c.li         t3, -1
                  or           tp, s6, t4
                  bltu         t6, s9, 1451f
                  c.srai       a1, 15
                  mulw         a5, zero, s9
                  slt          s2, sp, s0
                  c.addi16sp   sp, -16
                  mulw         s4, t1, t6
                  csrrc        a0, 0x340, tp
                  c.subw       a4, a3
                  srli         gp, t5, 54
                  blt          t2, t3, 1461f
                  csrrsi       s1, 0x340, 0
                  mul          s7, s4, t2
                  csrrsi       t1, 0x340, 0
1451:             andi         s11, t3, -1222
                  nop
                  div          tp, s9, s4
                  srai         ra, a2, 11
                  c.or         a3, a4
                  sllw         sp, s6, zero
                  lui          t4, 541929
                  c.xor        a5, s1
                  bge          tp, a6, 1465f
                  csrrsi       ra, 0x340, 15
1461:             sltiu        s4, t2, 498
                  fence.i
                  csrrci       a0, 0x340, 23
                  sraiw        a6, zero, 26
1465:             sub          gp, s7, s7
                  c.andi       s0, 2
                  ld           s10, 8(s3)
                  srli         s2, t4, 24
                  sllw         sp, a1, s4
                  slliw        s11, a2, 6
                  remuw        zero, a1, a0
                  sllw         t4, tp, a2
                  addi         s3, s3, 24
                  mulhsu       t0, t3, a3
                  divuw        a1, a5, s10
2394:             addi x17, x26, 0
2394:             c.jalr x17
sub_4:            sraw         a7, a4, s10
                  remu         a6, zero, s1
                  srliw        a5, a2, 22
                  addi         s3, s3, -32
                  sltiu        a6, s7, 1714
                  srlw         s9, s6, a2
                  sd           s10, 8(s3)
                  c.li         s4, 12
                  srai         t6, s9, 55
                  addi         a5, zero, 10 #init loop 0 counter
                  sraw         s9, s1, sp
                  div          sp, s4, s6
                  c.sub        s1, a1
                  remuw        tp, t3, a5
                  addi         zero, zero, 0 #init loop 0 limit
                  sra          ra, s8, sp
                  sra          s1, s11, s9
sub_4_20_0_t:     mulh         tp, t3, t2
                  mulhu        a0, s6, s8
                  addi         a5, a5, -10 #update loop 0 counter
                  remu         a3, s11, s6
                  sll          a7, a3, a4
                  or           a7, s5, s0
                  c.beqz       a5, sub_4_20_0_t #branch for loop 0
                  fence
                  la           sp, region_0+873 #start riscv_hazard_instr_stream_2
                  lb           a0, -49(sp)
                  sh           a1, -43(sp)
                  xor          s7, a1, gp
                  mul          a0, a4, s7
                  remu         s7, a0, s7
                  sub          a4, t0, t0
                  lb           t0, 49(sp)
                  csrrci       t0, 0x340, 15
                  sraw         t0, s7, a1
                  and          a1, s7, a0
                  lb           a4, -25(sp)
                  csrrw        t0, 0x340, s7
                  remu         gp, a0, a1
                  slliw        s7, t0, 24
                  lb           s7, 50(sp)
                  remw         s7, a0, a4
                  srliw        s7, a0, 11
                  lhu          gp, -3(sp)
                  lbu          s7, 56(sp)
                  ori          gp, a1, 1303
                  sb           a1, -58(sp)
                  lh           s7, -27(sp)
                  lb           a0, -40(sp)
                  lbu          a1, -60(sp)
                  fence
                  lhu          a1, 1(sp)
                  c.mv         a4, t0
                  sh           t0, 51(sp) #end riscv_hazard_instr_stream_2
                  la           t2, region_0+1406 #start load_store_instr_stream_1
                  la           s1, region_1+871 #start load_store_instr_stream_0
                  lbu          gp, -14(t2)
                  lb           s9, -826(s1)
                  lbu          s11, -15(t2)
                  lb           ra, -27(s1)
                  sb           t5, -7(t2)
                  lbu          s2, -13(t2)
                  sb           t2, -48(s1)
                  sd           sp, 785(s1)
                  lb           t6, 3(t2)
                  lb           a1, -3(t2)
                  lbu          tp, -373(s1)
                  sw           zero, -707(s1)
                  lbu          a7, -3(t2)
                  sb           t0, -5(t2)
                  sh           a0, 0(t2)
                  lb           s10, 723(s1)
                  sb           a0, 7(t2) #end load_store_instr_stream_1
                  sh           s0, -427(s1) #end load_store_instr_stream_0
                  la           sp, region_0+1807 #start riscv_load_store_rand_instr_stream_1
                  sh           ra, 13(sp)
                  lb           s4, 10(sp)
                  c.ebreak;c.nop;
                  lb           t6, 0(sp)
                  sb           a5, -8(sp)
                  c.addi       t4, -1
                  lbu          s1, 0(sp)
                  mulhsu       tp, s3, t2
                  lbu          tp, -11(sp)
                  csrrwi       zero, 0x340, 19
                  lb           a3, -14(sp)
                  sb           zero, -22(sp)
                  sb           s8, 58(sp)
                  sb           s2, -43(sp)
                  fence.i
                  lbu          t2, -12(sp)
                  lb           s4, 36(sp)
                  sb           s9, 62(sp)
                  lbu          s9, -44(sp)
                  lh           s8, 19(sp)
                  addw         gp, t6, s0
                  lb           tp, 40(sp)
                  csrrci       a5, 0x340, 20
                  div          a7, gp, s8
                  c.ebreak;c.nop;
                  lhu          s9, -59(sp)
                  sh           a2, 61(sp)
                  lw           s10, 21(sp)
                  lb           t3, -9(sp)
                  lh           s1, -47(sp)
                  div          s8, s9, sp
                  lh           a4, 7(sp)
                  sraiw        s9, sp, 4
                  auipc        a0, 907746
                  sb           s9, -8(sp)
                  or           t4, gp, t3
                  slt          t3, t5, s9
                  sub          a2, s3, a3
                  slliw        s0, a2, 31
                  mulh         s9, sp, s0
                  nop
                  lbu          t3, 60(sp) #end riscv_load_store_rand_instr_stream_1
                  la           gp, region_0+437 #start riscv_hazard_instr_stream_4
                  lui          a1, 143304
                  lbu          a1, 10(gp)
                  divu         s10, s10, a1
                  lh           a0, 9(gp)
                  lbu          s10, -2(gp)
                  ld           s10, -5(gp)
                  lbu          a7, -1(gp)
                  lbu          a5, 10(gp)
                  sb           t6, -14(gp)
                  sb           a1, 10(gp)
                  lb           a1, 6(gp)
                  sb           a5, -6(gp)
                  divuw        t6, a0, s10
                  csrrwi       a7, 0x340, 16
                  srai         a7, a0, 63
                  srlw         a0, a0, a7
                  sb           a5, -6(gp)
                  c.mv         a5, t6
                  sub          t6, s10, s10
                  add          a1, s10, a0
                  xor          t6, a5, t6
                  lb           a7, -3(gp)
                  sb           a0, -2(gp)
                  sw           a1, -13(gp)
                  lbu          a1, -10(gp)
                  csrrsi       a7, 0x340, 0
                  lh           s10, -15(gp)
                  c.addw       a5, a1
                  lbu          t6, 14(gp)
                  sb           a5, -10(gp)
                  c.addi       a0, 8
                  lbu          t6, -16(gp)
                  addi         a5, s10, -175
                  mulh         t6, a7, a5
                  lb           a1, -4(gp)
                  lbu          s10, -9(gp)
                  rem          s10, t6, a7
                  lb           a1, 3(gp)
                  sb           a5, 6(gp)
                  lb           a1, -4(gp)
                  divu         a0, s10, a7
                  sb           a0, -4(gp)
                  and          a0, s10, a7
                  lwu          s10, 11(gp)
                  lbu          a5, 8(gp) #end riscv_hazard_instr_stream_4
sub_4_5:          jal          s10, 8f
0:                jal          s1, 12f
1:                jal          ra, 2f
2:                c.j          6f
3:                c.j          5f
4:                c.j          7f
5:                c.j          11f
6:                c.j          9f
7:                jal          a7, 10f
8:                c.j          14f
9:                c.j          16f
10:               c.j          3b
11:               jal          ra, 17f
12:               jal          ra, 1b
13:               c.j          0b
14:               jal          t1, 13b
15:               jal          ra, 4b
16:               jal          ra, 15b
17:               srl          t2, s3, t2
sub_4_8:          jal          s10, 13f
0:                c.j          8f
1:                jal          ra, 5f
2:                c.j          14f
3:                c.j          7f
4:                jal          sp, 9f
5:                jal          a5, 3b
6:                c.j          10f
7:                jal          s1, 12f
8:                jal          t1, 1b
9:                jal          a1, 0b
10:               c.j          11f
11:               jal          t2, 2b
12:               c.j          6b
13:               jal          ra, 4b
14:               sub          zero, s6, a6
                  la           sp, region_0+1218 #start riscv_load_store_rand_instr_stream_3
                  lb           s0, -1145(sp)
                  lb           s4, 135(sp)
                  lbu          a5, 741(sp)
                  lh           s11, -624(sp)
                  addiw        zero, a2, -776
                  sh           t1, -196(sp)
                  c.subw       a2, s1
                  lbu          t3, -102(sp)
                  sraiw        t1, ra, 7
                  lbu          ra, 403(sp)
                  csrrs        ra, 0x340, a3
                  srai         t3, zero, 18
                  rem          gp, s5, s4
                  c.slli       t6, 4
                  remu         s9, s6, t1
                  sh           s7, -594(sp)
                  c.nop
                  c.addiw      a7, 3
                  lbu          s10, -208(sp)
                  lbu          t2, -865(sp)
                  slt          t4, t4, t1
                  sb           a7, -319(sp)
                  divu         t0, a4, s5
                  c.srai       a3, 4
                  sllw         tp, s3, t1
                  csrrci       s2, 0x340, 0
                  sb           t3, -44(sp)
                  mulh         t3, t1, a3
                  lh           gp, -326(sp)
                  c.sub        s0, a5
                  sh           s2, -380(sp)
                  lb           t3, 157(sp)
                  lb           s0, 757(sp)
                  divuw        s7, a4, a2
                  lb           t0, 519(sp)
                  sw           t0, 414(sp)
                  lb           t3, 408(sp)
                  mulh         a3, t6, s6
                  c.andi       s0, 6
                  sh           t3, 216(sp)
                  slti         a0, a1, -91
                  c.ebreak;c.nop;
                  lh           s7, -860(sp)
                  lw           s1, -378(sp)
                  lb           a2, 596(sp)
                  lb           t3, -1097(sp)
                  lbu          gp, 135(sp)
                  lbu          s0, -768(sp) #end riscv_load_store_rand_instr_stream_3
                  la           a3, region_0+1184 #start riscv_load_store_hazard_instr_stream_2
                  sh           s1, 4(a3)
                  lh           sp, 4(a3)
                  lw           t1, -176(a3)
                  sb           s1, -131(a3)
                  lbu          t2, -131(a3)
                  lb           sp, -131(a3)
                  lb           a0, 98(a3)
                  sb           s2, -10(a3)
                  lb           a2, 94(a3)
                  ori          s1, a0, 917
                  xor          s10, s11, t5
                  lbu          tp, -135(a3)
                  lbu          t6, 165(a3)
                  lbu          s5, 6(a3)
                  lh           a5, 6(a3)
                  lbu          t1, 175(a3)
                  lbu          s11, -149(a3)
                  lb           s4, -149(a3) #end riscv_load_store_hazard_instr_stream_2
                  la           sp, region_1+409 #start riscv_hazard_instr_stream_3
                  lbu          a3, 0(sp)
                  sb           s2, 2(sp)
                  divw         zero, t2, s2
                  or           a4, a1, a3
                  c.srai       a4, 31
                  lb           zero, -13(sp)
                  sraiw        a4, zero, 30
                  and          s2, zero, a3
                  csrrsi       zero, 0x340, 25
                  and          s2, t2, t2
                  lb           a1, 8(sp)
                  sllw         t2, t2, t2
                  lh           s2, 3(sp)
                  sw           t2, 3(sp)
                  ori          a4, a1, 9
                  .4byte 0x00100073 # ebreak
                  lbu          s2, 4(sp)
                  auipc        a1, 967411
                  sb           s2, -7(sp)
                  mulw         s2, t2, a4
                  sw           a3, -13(sp)
                  divuw        zero, s2, zero
                  c.lui        a1, 24
                  lbu          a4, -4(sp)
                  lb           s2, 6(sp)
                  c.li         a3, -1
                  xor          a1, a4, a4
                  lb           zero, -8(sp)
                  lh           t2, -15(sp)
                  srai         zero, zero, 44
                  lbu          t2, -1(sp)
                  c.sub        a1, a3
                  add          a3, a4, zero
                  lbu          t2, -4(sp)
                  lb           a4, 14(sp) #end riscv_hazard_instr_stream_3
                  la           t1, region_1+664 #start riscv_load_store_hazard_instr_stream_0
                  lh           s10, -78(t1)
                  c.lui        gp, 5
                  sb           s8, -224(t1)
                  lb           a1, -99(t1)
                  lbu          zero, -99(t1)
                  xori         gp, s5, 1474
                  andi         a6, s10, 1522
                  lb           t0, -99(t1)
                  sb           a1, -181(t1)
                  slliw        t4, a2, 9
                  or           t2, tp, s4
                  lb           s7, 148(t1)
                  lb           a5, 148(t1)
                  or           gp, s6, s10
                  c.subw       a5, a3
                  sw           s4, 148(t1)
                  lbu          a7, 249(t1)
                  lb           t4, 249(t1)
                  lb           sp, -126(t1)
                  sb           s3, -126(t1)
                  sb           t1, -126(t1)
                  lbu          s5, -194(t1) #end riscv_load_store_hazard_instr_stream_0
sub_4_7:          jal          s10, 9f
0:                c.j          17f
1:                jal          ra, 2f
2:                c.j          14f
3:                c.j          22f
4:                jal          ra, 1b
5:                jal          ra, 10f
6:                jal          ra, 11f
7:                jal          a7, 5b
8:                c.j          6b
9:                jal          ra, 20f
10:               c.j          4b
11:               jal          t1, 15f
12:               c.j          3b
13:               c.j          7b
14:               jal          t1, 8b
15:               jal          ra, 19f
16:               c.j          12b
17:               jal          ra, 13b
18:               c.j          0b
19:               jal          tp, 21f
20:               c.j          18b
21:               c.j          16b
22:               and          t6, s11, a6
                  la           a3, region_1+557 #start riscv_load_store_hazard_instr_stream_3
                  lbu          s2, -2(a3)
                  sh           s2, -3(a3)
                  sb           s4, -10(a3)
                  lbu          t6, -10(a3)
                  lh           s8, -1(a3)
                  lbu          a1, 9(a3)
                  lb           s10, 9(a3)
                  remuw        a2, s10, s4
                  sb           t6, 1(a3)
                  lhu          s10, 1(a3)
                  sh           t6, 1(a3)
                  lh           t0, 1(a3)
                  lb           ra, 1(a3)
                  sb           t3, 12(a3)
                  lb           gp, -5(a3)
                  lwu          s0, -5(a3)
                  lhu          zero, -5(a3)
                  sw           s2, -5(a3) #end riscv_load_store_hazard_instr_stream_3
                  la           a2, region_1+646 #start load_store_instr_stream_1
                  la           s1, region_0+696 #start load_store_instr_stream_0
                  lb           t3, 43(a2)
                  lbu          a4, 25(s1)
                  lb           a4, 12(a2)
                  lb           s2, 55(s1)
                  sb           a4, 26(a2)
                  sh           a7, -46(a2)
                  lbu          gp, -37(a2)
                  sh           ra, 50(s1)
                  lbu          t4, 39(a2)
                  sb           s6, -13(s1)
                  lb           t2, 32(a2) #end load_store_instr_stream_1
                  lb           gp, -6(s1) #end load_store_instr_stream_0
                  la           ra, region_0+968 #start riscv_load_store_hazard_instr_stream_4
                  lb           s8, -82(ra)
                  lhu          a2, 348(ra)
                  sh           a1, 348(ra)
                  lbu          t3, 347(ra)
                  lb           s9, -812(ra)
                  lhu          t1, -812(ra)
                  lw           s5, -812(ra)
                  lw           sp, -812(ra)
                  sb           s0, -191(ra)
                  sb           s8, -191(ra)
                  c.addi       t6, -1
                  sb           s1, -191(ra)
                  lbu          t1, -191(ra)
                  lb           a7, -373(ra) #end riscv_load_store_hazard_instr_stream_4
                  la           a0, region_0+1264 #start load_store_instr_stream_2
                  la           a4, region_0+1964 #start load_store_instr_stream_1
                  la           t0, region_0+1118 #start load_store_instr_stream_0
                  lh           t2, 180(a0)
                  sb           t1, -977(t0)
                  lb           t1, 175(a0)
                  sh           s7, 82(a0)
                  lb           s5, -21(t0)
                  sb           s3, -1373(a4)
                  sh           a5, -86(a0)
                  sb           t2, 130(t0)
                  lwu          s11, -8(a0)
                  lb           gp, -1102(a4)
                  sh           t0, 104(a0)
                  lb           t6, -185(a0) #end load_store_instr_stream_2
                  lb           a2, -1229(a4)
                  sh           t3, -1058(t0)
                  lb           s4, -1329(a4)
                  lb           s11, -113(t0)
                  sb           t1, -1161(a4) #end load_store_instr_stream_1
                  sw           gp, -690(t0) #end load_store_instr_stream_0
                  la           t6, region_1+1535 #start load_store_instr_stream_1
                  lb           s1, -126(t6)
                  la           t4, region_1+1613 #start load_store_instr_stream_0
                  sb           a2, -128(t4)
                  la           a4, region_1+1201 #start load_store_instr_stream_2
                  lbu          t3, -16(a4)
                  lbu          a2, -628(t6)
                  lb           a3, -1213(t6)
                  sb           zero, 4(t4)
                  sb           s1, -3(a4)
                  ld           ra, 193(t6)
                  lbu          a1, 13(a4)
                  lbu          s10, -150(t6)
                  sb           t6, -27(t4)
                  lw           t0, -603(t6)
                  lbu          s7, 2(a4)
                  lh           a0, 61(t4)
                  lbu          a7, -103(t4)
                  sb           a6, -292(t6)
                  sb           s1, -4(a4)
                  sh           a6, 41(t4)
                  lb           tp, 8(a4)
                  sb           a2, -215(t4)
                  lbu          t2, -342(t6)
                  lbu          tp, -1027(t6)
                  lhu          s11, -423(t6) #end load_store_instr_stream_1
                  sh           t2, 13(a4) #end load_store_instr_stream_2
                  lb           s0, -230(t4) #end load_store_instr_stream_0
                  la           a5, region_0+769 #start load_store_instr_stream_1
                  la           a3, region_0+856 #start load_store_instr_stream_0
                  sw           t3, -624(a3)
                  sb           a4, 1041(a5)
                  lb           s1, -557(a3)
                  sb           zero, -223(a3)
                  lbu          s7, 569(a3)
                  lbu          t2, 78(a3)
                  lbu          t4, -174(a5)
                  sb           s6, -6(a5)
                  sb           zero, -516(a5)
                  lbu          s0, 552(a5)
                  lhu          ra, -156(a3)
                  sb           a4, 426(a5)
                  lb           s4, 749(a3)
                  lb           t3, -32(a5)
                  lbu          s4, -324(a5) #end load_store_instr_stream_1
                  sb           s3, 102(a3) #end load_store_instr_stream_0
                  la           a6, region_1+12 #start riscv_load_store_rand_instr_stream_2
                  lbu          s11, -6(a6)
                  lhu          s9, 28(a6)
                  c.sub        a5, a2
                  csrrw        ra, 0x340, zero
                  csrrci       t6, 0x340, 0
                  sb           t1, 57(a6)
                  srl          t4, s9, s2
                  lb           a5, 10(a6)
                  xor          a2, s3, t4
                  lui          a3, 198864
                  sb           s11, 47(a6)
                  sh           a7, 62(a6)
                  sb           s2, -5(a6)
                  csrrsi       t6, 0x340, 25
                  lbu          t4, 62(a6)
                  lbu          a3, 57(a6)
                  c.addw       a3, a2
                  sw           tp, -4(a6)
                  lb           s2, 15(a6)
                  addi         s9, s7, -1049
                  sb           s0, 49(a6)
                  sw           s11, 16(a6)
                  sb           s4, 28(a6)
                  lw           s9, 48(a6)
                  mulhu        s10, a6, s2
                  lb           t1, -1(a6)
                  ld           s5, 36(a6)
                  sltiu        a1, s6, -991
                  lh           a4, -12(a6)
                  srli         t0, s6, 31
                  lb           a3, 9(a6)
                  lw           a3, 8(a6)
                  remuw        s4, s3, gp
                  lbu          a0, -7(a6)
                  sb           t0, 51(a6) #end riscv_load_store_rand_instr_stream_2
                  la           s5, region_0+332 #start riscv_hazard_instr_stream_0
                  sh           a2, -16(s5)
                  lbu          s2, 7(s5)
                  lb           s1, 11(s5)
                  srliw        a1, a6, 6
                  sb           t2, 13(s5)
                  auipc        a1, 725120
                  or           t2, s2, t2
                  sb           s2, -1(s5)
                  lbu          a1, -9(s5)
                  c.ebreak;c.nop;
                  auipc        a6, 685467
                  sh           t2, 14(s5)
                  lbu          a2, -10(s5)
                  sb           a2, 4(s5)
                  div          a1, s2, a2
                  lb           a1, 15(s5)
                  c.sub        s1, a2
                  sb           s1, 0(s5)
                  slli         a6, a1, 20
                  c.srai       a2, 6
                  sb           t2, -15(s5)
                  lb           s2, -11(s5)
                  c.nop
                  lh           a6, 0(s5)
                  fence
                  slliw        a6, a6, 11
                  lb           a6, 3(s5)
                  divu         s1, a1, a2
                  remu         s2, s2, s2
                  lb           t2, 3(s5)
                  lw           a6, 4(s5)
                  slli         s2, s1, 40
                  mulhu        s2, a1, t2
                  lh           s1, -2(s5)
                  srli         s1, a1, 55
                  c.add        a2, s2
                  lbu          t2, 15(s5)
                  lh           t2, 4(s5)
                  mulhsu       s1, t2, t2
                  lb           a2, -7(s5)
                  slti         a2, s2, -1409
                  sh           a2, 4(s5)
                  csrrsi       s2, 0x340, 0
                  lbu          t2, -3(s5)
                  sb           a1, 5(s5)
                  lw           a2, -16(s5)
                  lw           s2, -12(s5)
                  lbu          a1, -7(s5)
                  lb           a2, 3(s5)
                  remu         s1, s2, a6
                  addi         a1, a6, -201
                  remw         a2, a6, a6
                  c.nop
                  ori          s2, t2, 671
                  lbu          t2, -13(s5)
                  lhu          a1, 10(s5) #end riscv_hazard_instr_stream_0
                  la           a7, region_1+741 #start riscv_hazard_instr_stream_1
                  slt          t3, a3, t3
                  and          a2, a3, gp
                  c.add        a4, s1
                  sb           a3, 659(a7)
                  sb           t3, 92(a7)
                  sraw         t3, t3, s1
                  lb           a2, 250(a7)
                  sb           a2, 74(a7)
                  sb           s1, 700(a7)
                  lbu          a2, -404(a7)
                  c.add        a4, gp
                  lb           s1, -49(a7)
                  fence
                  lb           t3, 1164(a7)
                  lbu          s1, 1140(a7)
                  sb           t3, 102(a7)
                  c.andi       a3, 12
                  lbu          a3, 98(a7)
                  slliw        a4, a3, 8
                  lbu          gp, -394(a7)
                  sb           a2, -660(a7)
                  lhu          a2, 377(a7)
                  lh           t3, 605(a7)
                  lbu          s1, 413(a7)
                  sh           a4, 25(a7)
                  lwu          a2, 483(a7)
                  c.add        a4, t3
                  c.subw       s1, a3
                  sb           a2, 559(a7)
                  lb           a3, -647(a7)
                  csrrs        a4, 0x340, a2
                  lb           a4, 152(a7) #end riscv_hazard_instr_stream_1
                  la           s2, region_0+847 #start load_store_instr_stream_1
                  la           t1, region_0+117 #start load_store_instr_stream_3
                  la           t0, region_0+907 #start load_store_instr_stream_2
                  lb           tp, 244(s2)
                  sb           a1, -16(t1)
                  lb           a1, -112(t1)
                  lb           a1, 256(t0)
                  lb           a2, 8(s2)
                  lhu          t4, -123(t0)
                  lb           a5, -104(t1)
                  la           a0, region_0+1197 #start load_store_instr_stream_0
                  lwu          a3, 3(t1)
                  lbu          a2, 210(s2)
                  sw           a6, 175(t1)
                  lb           s5, -250(t0)
                  sw           t6, 31(a0)
                  lbu          sp, 53(a0)
                  sb           s10, 176(s2)
                  lh           t3, 99(s2)
                  lhu          s10, 85(t1)
                  lb           sp, -5(t1)
                  lb           tp, -51(a0)
                  lbu          t6, -105(s2)
                  lb           a5, -64(a0)
                  sb           t1, 18(a0)
                  lbu          s5, -28(t0)
                  sb           s7, -64(a0)
                  lbu          a4, -49(a0)
                  sb           sp, 14(t0)
                  lbu          s7, 233(t1)
                  lhu          ra, 1(a0)
                  sb           s5, -105(t0) #end load_store_instr_stream_2
                  lb           s4, 111(t1)
                  lb           a3, 46(a0)
                  lh           a6, 83(t1) #end load_store_instr_stream_3
                  lbu          a2, -51(s2) #end load_store_instr_stream_1
                  lb           t4, -3(a0) #end load_store_instr_stream_0
                  la           a5, region_1+731 #start load_store_instr_stream_1
                  lb           s10, -12(a5)
                  la           a6, region_0+433 #start load_store_instr_stream_0
                  sb           a6, -8(a5)
                  lbu          gp, -105(a6)
                  sb           a7, 14(a5)
                  sb           t5, 148(a6)
                  lh           t1, 11(a5)
                  sh           s7, -79(a6)
                  sb           t3, 8(a5)
                  sw           a7, -69(a6)
                  lb           t0, 58(a6)
                  lhu          a0, -7(a5)
                  sh           gp, -125(a6)
                  lb           a3, -15(a5) #end load_store_instr_stream_1
                  sh           a4, 145(a6)
                  sb           a1, -108(a6)
                  lb           s7, -181(a6) #end load_store_instr_stream_0
                  la           s5, region_1+458 #start load_store_instr_stream_1
                  lh           ra, -130(s5)
                  la           t4, region_0+174 #start load_store_instr_stream_0
                  lbu          s8, 156(t4)
                  sb           s2, 39(t4)
                  sb           t6, 170(s5)
                  lbu          t2, 41(t4)
                  lbu          a1, -205(s5)
                  sb           s9, -225(s5)
                  lb           s8, -55(s5)
                  sw           s0, 98(t4)
                  lw           zero, -150(s5)
                  sb           s4, 111(s5)
                  lbu          a5, 99(t4)
                  lbu          a0, 175(t4)
                  lb           tp, 67(s5) #end load_store_instr_stream_1
                  sb           s9, -109(t4) #end load_store_instr_stream_0
                  la           sp, region_1+1496 #start riscv_load_store_hazard_instr_stream_1
                  sh           t3, -240(sp)
                  lwu          t1, -240(sp)
                  lb           a4, -223(sp)
                  lbu          s4, -223(sp)
                  sh           zero, -140(sp)
                  c.addi       s9, -1
                  lhu          s5, -140(sp)
                  lbu          a6, 106(sp)
                  lb           s10, -140(sp)
                  lbu          t3, 229(sp)
                  sh           s1, -10(sp)
                  lbu          a0, 79(sp)
                  lbu          a0, 213(sp) #end riscv_load_store_hazard_instr_stream_1
                  addi         s8, zero, 3 #init loop 1 counter
                  lui          s7, 962025
                  remu         t1, t3, zero
                  addi         a7, zero, -20 #init loop 1 limit
sub_4_23_1_t:     mulhu        ra, t6, a1
                  c.lui        s2, 31
                  or           t2, t0, s1
                  mulh         a1, s7, ra
                  addi         s8, s8, -1 #update loop 1 counter
                  addi         s1, zero, 4 #init loop 0 counter
                  c.srai       a2, 15
                  csrrci       s11, 0x340, 0
                  addi         s5, zero, 17 #init loop 0 limit
sub_4_23_0_t:     c.subw       a5, a3
                  lui          sp, 98830
                  addi         s1, s1, 8 #update loop 0 counter
                  auipc        a4, 368325
                  c.and        a0, s1
                  blt          s1, s5, sub_4_23_0_t #branch for loop 0
                  c.xor        a0, s1
                  srliw        gp, s8, 10
                  divw         s0, s11, ra
                  bge          s8, a7, sub_4_23_1_t #branch for loop 1
                  ori          sp, s2, -415
sub_4_6:          jal          s10, 5f
0:                jal          t1, 10f
1:                c.j          9f
2:                c.j          4f
3:                c.j          6f
4:                c.j          0b
5:                jal          ra, 3b
6:                jal          ra, 1b
7:                c.j          2b
8:                c.j          7b
9:                c.j          8b
10:               jal          s7, 11f
11:               nop
                  addi         s10, zero, 10 #init loop 0 counter
                  divw         s5, a6, gp
                  csrrs        s4, 0x340, s0
                  ori          s9, s10, 1459
                  mul          zero, s1, tp
                  mulh         s0, t4, s8
                  c.addw       a4, s1
                  addi         t2, zero, 10 #init loop 0 limit
                  sltu         t4, tp, s4
                  nop
                  sraw         s8, s6, sp
                  fence
                  fence.i
                  remw         t0, sp, a3
                  c.or         a5, a5
                  srai         t4, a0, 23
                  or           a4, t5, ra
                  c.srai       a5, 13
                  c.li         s9, 16
sub_4_22_0_t:     c.sub        a5, s0
                  csrrc        a7, 0x340, a2
                  addi         s10, s10, -8 #update loop 0 counter
                  or           a7, t1, s7
                  fence
                  mulh         sp, s6, s2
                  rem          s4, a0, t5
                  .4byte 0x00100073 # ebreak
                  bgeu         s10, t2, sub_4_22_0_t #branch for loop 0
                  addw         a7, s5, s4
                  la           s0, region_1+450 #start riscv_load_store_rand_instr_stream_0
                  andi         a1, s11, 1103
                  sh           s6, 16(s0)
                  c.or         a1, s0
                  lbu          sp, -1(s0)
                  sra          gp, gp, t0
                  c.addw       a3, s1
                  c.add        s7, s5
                  lb           a5, 12(s0)
                  lb           t2, 2(s0)
                  lbu          gp, -5(s0)
                  lbu          s8, 12(s0)
                  lb           t0, -8(s0)
                  lbu          s4, -8(s0)
                  lw           t4, -10(s0)
                  mul          s9, a7, s11
                  c.and        a1, a5
                  divuw        s4, s10, a3
                  c.li         t2, 2
                  sh           a0, -6(s0)
                  lh           s8, 10(s0)
                  mulhu        a5, zero, a7
                  sb           a6, 0(s0)
                  lb           t0, 8(s0)
                  sw           a6, 6(s0)
                  lbu          t6, 0(s0)
                  lbu          a4, -8(s0)
                  rem          ra, zero, tp
                  lb           t6, 1(s0)
                  c.addw       a2, a3
                  lbu          s10, 14(s0)
                  sw           s7, 14(s0)
                  subw         t4, a2, s9
                  div          sp, s6, t5
                  lbu          zero, -5(s0)
                  addiw        s9, a3, 323
                  lui          zero, 599805
                  lh           a6, -4(s0)
                  mulhu        tp, a6, a0
                  c.nop
                  c.addi4spn   a1, sp, 480
                  sh           t0, 16(s0)
                  lh           s11, -6(s0)
                  lbu          t6, 5(s0)
                  sltu         t0, a6, a4
                  sh           zero, 6(s0)
                  lb           a5, -4(s0)
                  lbu          t3, 6(s0)
                  sh           a5, -12(s0)
                  lbu          a6, -3(s0)
                  lbu          gp, 16(s0) #end riscv_load_store_rand_instr_stream_0
                  la           t4, region_1+789 #start load_store_instr_stream_1
                  la           t6, region_1+920 #start load_store_instr_stream_0
                  lbu          a6, 840(t4)
                  lb           a1, -223(t6)
                  lb           gp, 175(t6)
                  lw           s11, 196(t6)
                  lb           s2, 61(t6)
                  lh           ra, 180(t6)
                  sb           a4, -732(t4)
                  sh           a6, -57(t4)
                  lbu          s9, -169(t6)
                  lbu          a2, 643(t4)
                  lbu          s4, -719(t4)
                  lh           s7, -597(t4)
                  sb           t6, -115(t4)
                  lb           a4, -155(t4) #end load_store_instr_stream_1
                  sb           s8, 146(t6) #end load_store_instr_stream_0
                  sraw         t1, s11, s6
                  or           zero, s0, gp
                  srlw         s4, a0, s9
                  c.ebreak;c.nop;
                  and          a7, s5, a6
                  c.bnez       a4, 23f
                  c.li         a1, -1
                  div          a0, s6, a7
                  bge          t3, t4, 11f
                  la           a1, region_1+781 #start riscv_load_store_rand_instr_stream_4
                  c.addi4spn   a2, sp, 656
                  lbu          s10, -10(a1)
                  sh           t0, 3(a1)
                  sb           s2, 4(a1)
                  slli         s5, zero, 50
                  lbu          a2, -6(a1)
                  lbu          t1, 15(a1)
                  mulhsu       a2, s3, ra
                  sw           ra, -9(a1)
                  lbu          t1, 2(a1)
                  sh           t3, -11(a1)
                  sb           a1, 0(a1)
                  sb           s3, -2(a1)
                  c.xor        a0, a1
                  sh           t4, 1(a1)
                  sh           a1, -5(a1)
                  mulh         s9, s8, s3
                  or           zero, s7, sp
                  xor          a0, t2, s7
                  sh           s8, -7(a1)
                  sub          a5, t1, t6
                  lhu          s4, 11(a1)
                  sltu         t0, s6, a6
                  lbu          ra, 11(a1)
                  c.addi4spn   a4, sp, 80
                  lbu          a4, 1(a1)
                  lb           s11, 12(a1)
                  lbu          t4, 0(a1)
                  lhu          ra, -3(a1)
                  csrrsi       s11, 0x340, 15
                  lh           t3, -11(a1)
                  c.or         s1, s1
                  sb           s11, 10(a1)
                  lb           zero, -16(a1)
                  srliw        a5, s2, 2
                  c.subw       a0, a0
                  srli         a4, a5, 5
                  lbu          s5, 13(a1)
                  lb           s4, -12(a1)
                  lb           t2, 6(a1)
                  lb           s4, -10(a1)
                  lhu          a2, -3(a1)
                  c.mv         t2, s10
                  sltu         a4, gp, s11
                  nop
                  lbu          s0, 4(a1) #end riscv_load_store_rand_instr_stream_4
                  c.andi       s1, 24
                  bgeu         s11, s2, 13f
11:               bltu         s6, s11, 16f
                  csrrw        ra, 0x340, s3
13:               fence.i
                  mulh         s4, t0, s6
                  or           a1, s10, s6
16:               csrrsi       t2, 0x340, 0
                  c.nop
                  c.ebreak;c.nop;
                  lui          s5, 9322
                  c.srli       s0, 2
                  sllw         s10, a1, s7
                  ori          t3, t5, 1412
23:               lui          a2, 642032
                  slli         s10, t6, 11
                  c.li         s8, -1
                  csrrw        t1, 0x340, s4
                  sltu         s8, a4, s6
                  beq          s6, a2, 47f
                  sraiw        s9, gp, 5
                  srli         s11, a6, 19
                  c.addi       t6, -1
                  divu         s4, t3, a3
                  c.slli       a6, 23
                  c.beqz       a2, 53f
                  addi         s4, s0, -189
                  div          s8, s1, a6
                  remuw        s4, a3, a0
                  slt          s10, s10, t3
                  slt          s2, a4, a3
                  remuw        s11, zero, s3
                  sltu         a5, s7, a1
                  slliw        a6, a2, 30
                  remu         s0, s3, t5
                  c.addi       t6, 7
                  c.bnez       a4, 61f
                  c.addw       a0, a1
47:               bne          s4, sp, 62f
                  beq          a7, sp, 54f
                  c.srli       a5, 14
                  lui          s8, 634684
                  c.srli       s0, 19
                  xor          s2, s0, tp
53:               fence
54:               bge          a1, ra, 71f
                  bgeu         t5, sp, 56f
56:               bge          t2, s8, 63f
                  slti         a7, tp, -56
                  c.xor        s1, a2
                  auipc        s5, 1020722
                  remuw        s4, gp, a1
61:               bne          s6, s9, 62f
62:               c.sub        s1, s1
63:               bltu         t0, a3, 74f
                  csrrc        a7, 0x340, a2
                  c.ebreak;c.nop;
                  c.srai       s1, 13
                  csrrwi       a2, 0x340, 11
                  rem          s8, a0, ra
                  or           t3, s6, s7
                  c.and        a4, s0
71:               c.or         a3, a0
                  slli         a7, t3, 51
                  c.sub        s1, a3
74:               beq          s2, s4, 88f
                  c.add        s8, a6
                  csrrs        a6, 0x340, s1
                  c.add        s10, gp
                  c.slli       s2, 25
                  srli         zero, s3, 62
                  sltu         s2, s2, a2
                  srlw         gp, t1, sp
                  or           t3, a0, a7
                  c.and        a2, a2
                  sllw         a0, a5, a5
                  slti         s9, a0, -55
                  add          s8, a4, s4
                  bgeu         a6, s10, 102f
88:               bgeu         s4, s3, 105f
                  fence
                  c.nop
                  sub          a5, a4, t6
                  bne          t2, s9, 100f
                  remu         a3, t1, s1
                  andi         s9, t6, 735
                  c.addiw      t3, -1
                  srl          a2, s4, ra
                  and          a4, a5, a7
                  slliw        s9, zero, 13
                  sllw         a0, s7, a5
100:              c.or         a4, a3
                  c.or         a0, a3
102:              sraiw        a3, a7, 28
                  divw         ra, a6, s9
                  sraw         a1, sp, t4
105:              c.mv         ra, s1
                  remuw        a2, a6, ra
                  add          a0, t5, a6
                  srai         t2, s5, 12
                  sraiw        a0, zero, 6
                  csrrsi       a6, 0x340, 20
                  c.nop
                  c.xor        a0, a0
                  remw         ra, a3, a0
                  c.addw       s0, a2
                  csrrci       t4, 0x340, 16
                  srai         a0, tp, 24
                  sltu         a1, a1, s2
                  slliw        s9, s6, 8
                  sra          s7, s3, zero
                  sub          t0, sp, s10
                  csrrs        s5, 0x340, a4
                  c.srli       a0, 17
                  slti         s11, t0, -413
                  fence.i
                  c.or         a1, s0
                  remuw        a2, t3, s9
                  lui          s5, 196211
                  or           s8, t6, s2
                  c.xor        a1, a2
                  c.nop
                  c.beqz       s1, 138f
                  c.addi       a5, -1
                  c.sub        a2, a4
                  divu         a6, s9, s2
                  slli         a0, s5, 6
                  csrrc        a2, 0x340, a4
                  sltiu        a4, a5, -373
138:              srliw        a1, a7, 4
                  c.andi       a1, -1
                  auipc        t0, 972889
                  c.nop
                  sll          t1, a0, tp
                  c.addi       a4, -1
                  addi         t2, a4, -521
                  c.add        s2, s6
                  c.and        a0, a5
                  andi         a4, s8, 975
                  and          t2, s9, t2
                  slliw        tp, a1, 9
                  remuw        tp, t1, a0
                  mulhsu       a3, t4, s2
                  sraiw        a7, s8, 16
                  bltu         s9, ra, 163f
                  sll          s8, t5, t5
                  sub          s11, a0, t4
                  nop
                  auipc        gp, 324028
                  remw         gp, t4, a1
                  lui          s2, 4654
                  c.sub        a3, a1
                  fence.i
                  c.addi4spn   a5, sp, 336
163:              csrrs        s9, 0x340, a2
                  fence
                  ori          t1, s4, 996
                  mulw         s5, s6, t3
                  ori          t4, a0, -1422
                  c.sub        a5, a2
                  fence.i
                  c.slli       a7, 23
                  c.addi       s1, 14
                  csrrs        t4, 0x340, s9
                  c.lui        s8, 23
                  csrrc        s0, 0x340, s4
                  rem          s1, s1, s4
                  div          s0, a3, s7
                  c.and        a1, a5
                  rem          zero, t5, a4
                  beq          s4, s7, 192f
                  bgeu         s9, s2, 183f
                  xor          gp, ra, s7
                  bltu         t5, t0, 200f
183:              c.srli       s0, 28
                  c.addiw      gp, -1
                  auipc        a0, 520100
                  bltu         t3, t5, 202f
                  csrrs        sp, 0x340, s0
                  c.ebreak;c.nop;
                  beq          t3, s5, 193f
                  and          s4, s2, t0
                  and          a1, s11, t1
192:              c.srli       a5, 17
193:              sltiu        t6, s10, -871
                  bgeu         s8, s9, 198f
                  srai         s2, a0, 9
                  c.srli       a1, 3
                  div          s11, t1, s0
198:              slti         s5, s11, -1741
                  c.addi4spn   a5, sp, 832
200:              srai         t0, s1, 32
                  sra          gp, zero, a1
202:              remu         gp, s0, t5
                  c.xor        s1, a5
                  csrrc        s7, 0x340, s6
                  lui          a6, 641783
                  c.addi4spn   s1, sp, 288
                  c.lui        t6, 26
                  bltu         gp, ra, 222f
                  srli         s0, s3, 28
                  c.addw       a4, s1
                  auipc        s9, 509673
                  divuw        t0, a1, s1
                  c.xor        a3, s0
                  andi         s2, zero, -1066
                  c.xor        s1, a1
                  c.srli       s0, 12
                  c.ebreak;c.nop;
                  rem          t4, gp, a4
                  sraiw        a1, s2, 23
                  andi         s9, t0, -860
                  srli         a7, t2, 4
222:              beq          s8, t6, 235f
                  mulw         t1, t6, zero
                  sltu         s2, s4, t4
                  sltiu        t2, s6, -1489
                  mulh         s4, t4, s10
                  fence
                  mulw         t0, t4, tp
                  c.slli       ra, 10
                  sraiw        ra, s11, 19
                  c.srli       a4, 12
                  add          s1, t1, t6
                  sltiu        a6, zero, 1687
                  ori          s9, s9, -511
235:              div          s4, a3, a2
                  sraw         a3, t2, a0
                  mul          t6, a3, s4
                  remw         a1, s9, s8
                  mul          a7, s2, s3
                  c.nop
                  csrrsi       a2, 0x340, 0
                  remw         a1, a7, s5
                  c.bnez       a5, 246f
                  .4byte 0x00100073 # ebreak
                  bne          t3, t3, 254f
246:              c.nop
                  c.addw       a3, s0
                  addi         sp, zero, 9 #init loop 0 counter
                  slt          gp, t6, a7
                  c.addiw      s5, 24
                  c.subw       a3, a1
                  addi         a2, zero, 1 #init loop 0 limit
                  sraw         gp, a4, s6
                  divuw        t3, s0, a7
                  sub          t1, t6, s10
                  mulhu        t2, ra, t3
                  srl          a5, ra, s9
                  c.lui        a5, 11
                  sltu         a0, a7, ra
                  addi         t0, t2, -1945
sub_4_21_0_t:     mulhu        s2, s4, s4
                  addi         sp, sp, -8 #update loop 0 counter
                  remu         ra, a6, a1
                  bne          sp, a2, sub_4_21_0_t #branch for loop 0
                  srlw         t2, t1, a2
                  nop
                  srli         t1, a0, 55
                  slti         s5, s7, 415
                  sll          t0, t4, s4
                  srliw        t6, s11, 11
                  remu         t2, a6, s11
254:              c.subw       s1, s0
                  remw         a0, gp, t2
                  c.subw       a0, s1
                  srl          t1, s1, t3
                  addiw        s11, s11, -1955
                  bne          s5, s11, 262f
                  csrrwi       a6, 0x340, 15
                  nop
262:              c.andi       a5, -1
                  bgeu         zero, a3, 281f
                  slli         a6, t2, 53
                  c.li         a5, -1
                  ori          a2, s8, -1806
                  slli         s10, t1, 31
                  beq          ra, t5, 283f
                  mulhu        a5, s10, s8
                  addiw        a3, s6, 892
                  sllw         t3, a2, s2
                  c.andi       a4, -1
                  c.xor        a3, s0
                  addi         ra, s2, 586
                  sra          s5, s7, s3
                  c.slli       t1, 13
                  c.srai       s0, 29
                  divuw        s1, tp, s2
                  c.lui        a4, 28
                  .4byte 0x00100073 # ebreak
281:              addiw        s5, s0, 214
                  c.subw       a1, a2
283:              andi         s5, gp, -253
                  c.addi       ra, -1
                  c.li         a6, -1
                  mulh         t2, s2, s5
                  divw         s5, s5, tp
                  .4byte 0x00100073 # ebreak
                  rem          s4, a3, s8
                  xor          s9, t1, sp
                  sraw         t3, s5, zero
                  slt          s1, a5, s3
                  divuw        s0, gp, s1
                  srl          s9, zero, a6
                  or           a7, a2, s2
                  slt          t3, s11, t5
                  c.srai       a5, 12
                  c.nop
                  mulhu        a5, s9, s6
                  addiw        a4, gp, 888
                  srliw        ra, t3, 7
                  slliw        s7, s0, 24
                  c.and        a5, a1
                  c.lui        a5, 17
                  c.beqz       s0, 314f
                  andi         a7, t1, 883
                  beq          s9, ra, 310f
                  c.addiw      s8, -1
                  csrrc        a1, 0x340, s3
310:              c.srai       a2, 4
                  .4byte 0x00100073 # ebreak
                  c.srli       a4, 30
                  c.li         ra, 24
314:              lui          a3, 21820
                  andi         a4, zero, 1758
                  c.addiw      a0, -1
                  bgeu         a7, s3, 324f
                  c.nop
                  csrrc        a7, 0x340, t5
                  mulw         s2, t0, zero
                  div          a4, ra, tp
                  bgeu         s6, a7, 336f
                  ori          s2, t4, 1108
324:              c.subw       a3, s0
                  srai         t3, s6, 58
                  remw         gp, sp, s0
                  .4byte 0x00100073 # ebreak
                  c.srli       a0, 21
                  auipc        a0, 48319
                  srlw         a1, tp, s11
                  csrrsi       t0, 0x340, 4
                  srl          a3, s8, a3
                  bltu         s10, a5, 343f
                  c.nop
                  mul          t3, tp, a6
336:              lui          t6, 930954
                  slli         a0, t5, 54
                  beq          s10, s3, 354f
                  c.slli       a7, 26
                  c.addw       a2, s1
                  csrrc        t4, 0x340, s3
                  c.srli       a0, 30
343:              c.mv         a7, s3
                  xori         a4, gp, -985
                  c.subw       a0, s0
                  srli         a0, t2, 44
                  sltiu        a0, a4, -344
                  mulh         zero, s1, a1
                  rem          s2, t0, a3
                  xor          a5, t1, s10
                  blt          t4, s1, 352f
352:              c.li         tp, 1
                  bne          a2, s6, 360f
354:              beq          t3, t0, 359f
                  srl          a7, s6, a5
                  c.and        a2, a4
                  ori          t4, a4, -1448
                  c.addw       s0, a3
359:              c.srli       a2, 4
360:              c.ebreak;c.nop;
                  c.subw       a0, a2
                  c.and        a3, a3
                  c.slli       s10, 22
                  srliw        s9, a6, 2
                  srl          t0, sp, s2
                  sllw         a5, t2, s0
                  c.and        a5, a0
                  sub          t4, t3, ra
                  c.li         s10, 5
                  sub          a4, s10, tp
                  slli         s2, s7, 58
                  mul          t3, s9, a2
                  sraw         s9, a0, a2
                  c.xor        s1, a5
                  slli         sp, t1, 43
                  bge          ra, t4, 393f
                  divuw        a2, s3, zero
                  csrrs        gp, 0x340, t1
                  csrrsi       t4, 0x340, 0
                  remw         ra, tp, s9
                  mulh         ra, a0, a0
                  fence
                  remuw        s7, s8, t5
                  sllw         t6, s5, a0
                  csrrc        a2, 0x340, s2
                  addw         s11, a4, s10
                  sltiu        a1, a0, -1223
                  csrrs        ra, 0x340, t6
                  fence
                  sraw         a3, a4, sp
                  mulhsu       s9, a7, t1
                  slli         a1, tp, 43
393:              slti         s5, s11, 833
                  sltiu        t6, a5, 1106
                  subw         a0, a7, t5
                  c.addi16sp   sp, 128
                  sll          s8, ra, t2
                  c.addw       s0, a4
                  c.sub        a3, s0
                  bne          a7, a7, 401f
401:              csrrsi       t0, 0x340, 0
                  blt          s6, a5, 415f
                  add          sp, t0, a1
                  csrrci       a1, 0x340, 0
                  c.addi4spn   a5, sp, 336
                  auipc        s0, 1035329
                  nop
                  csrrci       t1, 0x340, 18
                  c.nop
                  srli         a4, sp, 52
                  sub          s1, t6, s8
                  csrrsi       s11, 0x340, 0
                  srliw        s8, a1, 21
                  nop
415:              sltiu        tp, t0, -935
                  sltu         a3, zero, t6
                  slt          t0, s2, t3
                  remuw        t0, a4, s8
                  mulhsu       zero, s7, gp
                  csrrc        s7, 0x340, s1
                  remw         s0, s7, s11
                  srliw        a3, t1, 1
                  c.srli       a1, 19
                  mulw         gp, sp, a4
                  .4byte 0x00100073 # ebreak
                  rem          t6, s1, a0
                  csrrci       zero, 0x340, 5
                  xor          t6, a0, s1
                  csrrwi       s10, 0x340, 21
                  c.subw       a4, a4
                  c.add        s7, s9
                  csrrc        tp, 0x340, t0
                  c.and        a1, s1
                  c.srai       a5, 9
                  csrrc        zero, 0x340, a6
                  c.addi4spn   a4, sp, 896
                  csrrsi       a7, 0x340, 0
                  csrrci       t4, 0x340, 17
                  sltiu        s5, tp, -1537
                  bne          t5, a3, 458f
                  c.beqz       a0, 460f
                  remw         t4, gp, s4
                  c.xor        a0, a5
                  sllw         s1, s6, t1
                  sllw         a1, t6, a3
                  c.addiw      a0, -1
                  slt          s2, t3, tp
                  subw         a3, t5, s4
                  sra          a0, s8, a5
                  sll          t0, a7, t3
                  csrrci       gp, 0x340, 0
                  sra          zero, sp, t4
                  c.addw       s0, a1
sub_4_9:          jal          s10, 2f
0:                jal          ra, 7f
1:                c.j          14f
2:                c.j          6f
3:                jal          t1, 4f
4:                c.j          13f
5:                jal          ra, 19f
6:                c.j          9f
7:                jal          ra, 3b
8:                jal          ra, 15f
9:                jal          s5, 11f
10:               jal          t1, 18f
11:               jal          a7, 1b
12:               jal          ra, 5b
13:               c.j          8b
14:               c.j          17f
15:               c.j          10b
16:               c.j          12b
17:               jal          t1, 16b
18:               jal          t1, 20f
19:               c.j          0b
20:               remuw        s8, t0, s11
                  addiw        s7, sp, -94
                  srliw        s11, t2, 12
                  andi         t6, t0, 937
                  addw         s2, tp, a6
458:              c.addiw      ra, 29
                  c.li         t3, -1
460:              c.subw       a0, s0
                  c.sub        a1, a4
                  xori         t6, t2, 149
                  c.mv         sp, a0
                  auipc        s2, 284055
                  c.beqz       a1, 481f
                  bltu         a6, s10, 479f
                  srliw        s10, s11, 27
                  csrrsi       s0, 0x340, 20
                  subw         t6, t6, a7
                  sltu         ra, s5, s5
                  c.bnez       s1, 474f
                  addi         a1, s10, -1072
                  csrrsi       t2, 0x340, 24
474:              ori          s1, t0, 670
                  bltu         t3, a5, 481f
                  remu         s1, s8, gp
                  c.bnez       a1, 480f
                  mul          s9, t0, s2
479:              add          s10, s9, a3
480:              c.xor        a1, s1
481:              c.mv         s4, s5
                  c.addiw      s10, 1
                  c.xor        a3, a1
                  c.addi16sp   sp, -16
                  srl          s7, a3, t3
                  div          tp, zero, t5
                  sra          s10, t6, s10
                  csrrs        s10, 0x340, t1
                  c.xor        a2, a5
                  srli         a6, t2, 61
                  sllw         a7, t5, zero
                  sltiu        s9, a6, -671
                  slti         t4, sp, -477
                  sltu         a6, t3, a7
                  c.srli       a5, 24
                  beq          a3, t5, 507f
                  sraiw        a2, a7, 11
                  c.srai       s1, 21
                  andi         a3, t3, 1989
                  c.addi       s11, -1
                  auipc        t4, 656676
                  sraw         s9, s9, s5
                  addw         a0, t1, a3
                  c.slli       a1, 21
                  c.addi4spn   a3, sp, 176
                  beq          a0, s9, 510f
507:              mulh         s7, a1, t4
                  c.xor        s1, a3
                  srli         s9, a2, 30
510:              srlw         s2, t1, t3
                  fence
                  add          s7, tp, a7
                  mulhsu       a2, t3, ra
                  c.and        a5, s1
                  mul          sp, t0, s5
                  xori         a3, t3, -84
                  sraiw        s1, ra, 1
                  divuw        s9, a1, s3
                  bltu         a1, s7, 523f
                  subw         s9, s8, a7
                  sraw         s11, t2, a5
                  addiw        s0, t2, -1450
523:              c.li         a7, -1
                  ori          t3, t0, -1394
                  remw         s7, tp, t4
                  srli         s10, ra, 27
                  add          ra, t6, s1
                  sllw         t4, s6, a1
                  c.add        a4, tp
                  or           s8, t4, t6
                  csrrwi       s7, 0x340, 3
                  c.bnez       a0, 546f
                  c.mv         s10, a4
                  mulhsu       tp, zero, s6
                  c.nop
                  bltu         s8, s8, 544f
                  slt          sp, s3, t3
                  remw         s1, t2, s7
                  sltu         ra, s4, t5
                  c.addiw      ra, -1
                  mulhsu       a1, s1, t0
                  csrrsi       sp, 0x340, 24
                  c.li         t3, 31
544:              csrrs        sp, 0x340, a6
                  c.subw       a4, a1
546:              csrrsi       s11, 0x340, 0
                  c.li         t3, -1
                  remw         a4, s3, a5
                  c.or         a4, a2
                  rem          zero, s7, s2
                  sraiw        tp, t6, 15
                  c.addiw      t1, 16
                  srliw        s2, s9, 16
                  bne          s0, s6, 571f
                  mulhsu       t4, a4, t4
                  slli         zero, s5, 28
                  c.lui        t4, 3
                  addi         t0, s11, -1110
                  fence
                  sltu         a4, t0, zero
                  c.or         a2, a4
                  c.addw       a5, a3
                  csrrsi       tp, 0x340, 6
                  sub          tp, s7, t0
                  c.and        a1, s0
                  mulw         ra, s6, t6
                  c.sub        s1, a2
                  remuw        ra, a1, s8
                  c.sub        a2, a4
                  c.addi16sp   sp, -16
571:              nop
                  srl          s7, t0, ra
                  bne          a0, s5, 592f
                  and          t6, a2, s6
                  c.addi4spn   a1, sp, 848
                  slt          a4, t6, a2
                  sltu         s11, t1, a5
                  c.addi16sp   sp, 272
                  auipc        t0, 476035
                  divuw        a3, s5, a6
                  c.addw       a4, a1
                  c.or         a5, a4
                  sraiw        a6, ra, 16
                  csrrwi       s7, 0x340, 31
                  c.srli       s1, 7
                  c.and        a1, s1
                  xor          a6, t4, s7
                  addw         s1, a7, s10
                  sltiu        a2, gp, 1882
                  sub          t4, a1, s8
                  auipc        gp, 385128
592:              slti         t6, s11, 1953
                  addiw        s0, gp, -1343
                  div          ra, s11, a5
                  slti         t3, s6, 1303
                  addi         t2, t4, -63
                  andi         s5, s5, 1063
                  add          t0, ra, s7
                  mul          s7, a6, t1
                  c.sub        a5, a1
                  bne          s9, s8, 616f
                  sra          a5, sp, s2
                  add          s11, a0, s6
                  csrrci       a0, 0x340, 9
                  sraw         t4, s9, s0
                  remw         sp, s2, a7
                  sll          a5, ra, tp
                  fence
                  addiw        t0, a5, -1046
                  slt          t6, t2, tp
                  xor          zero, t1, t5
                  c.bnez       a3, 630f
                  slti         tp, t2, -223
                  srli         t4, t3, 44
                  sub          s8, s7, s5
616:              beq          a1, a6, 624f
                  csrrs        gp, 0x340, t6
                  srai         a6, a0, 31
                  c.addi4spn   s1, sp, 400
                  mul          t0, s3, s5
                  bge          s5, a4, 636f
                  lui          t4, 850379
                  sraw         a6, s3, t5
624:              sll          a5, sp, s10
                  c.xor        s1, a3
                  c.addw       a3, s0
                  add          t4, t2, ra
                  bne          t6, s10, 641f
                  slti         s9, t0, 49
630:              c.sub        s1, a4
                  c.addi16sp   sp, 352
                  or           t1, a4, tp
                  remu         a4, s8, gp
                  sub          a7, t2, t3
                  c.lui        s0, 2
636:              addw         t6, gp, a4
                  divw         ra, a6, a3
                  slti         zero, s9, 389
                  c.srai       a2, 19
                  mulhu        a4, s8, a6
641:              beq          t4, a2, 644f
                  c.addi       t4, -1
                  mul          a2, a4, t0
644:              sra          a7, ra, sp
                  sra          s9, s1, sp
                  c.ebreak;c.nop;
                  c.addi16sp   sp, -16
                  c.srai       a4, 8
                  auipc        a7, 425907
                  sll          gp, a4, s1
                  lui          s0, 94523
                  c.slli       t3, 1
                  lui          tp, 433461
                  c.and        a2, a0
                  sraw         s7, t6, s4
                  csrrw        t3, 0x340, a1
                  sllw         sp, s6, s2
                  add          s9, s2, a1
                  c.bnez       s0, 664f
                  c.li         t2, 12
                  c.lui        t0, 30
                  beq          s0, s11, 681f
                  mulw         tp, s11, zero
664:              csrrc        a1, 0x340, t3
                  c.andi       s0, 2
                  srai         ra, a3, 18
                  beq          gp, t6, 673f
                  c.srai       s1, 1
                  c.xor        a4, a4
                  srl          s0, a7, s1
                  sraw         s4, t1, a2
                  beq          s4, s10, 675f
673:              addw         sp, s9, s2
                  c.slli       s2, 8
675:              sltu         a3, s0, s4
                  ori          s1, a1, 1615
                  c.mv         t2, s8
                  addiw        s11, sp, -337
                  and          t1, t0, s11
                  mul          a5, t1, a6
681:              and          s9, gp, a3
                  lui          t6, 868848
                  c.bnez       a5, 698f
                  c.addi4spn   s0, sp, 128
                  c.srli       a4, 30
                  sub          a4, s0, a0
                  c.nop
                  srli         a4, s7, 56
                  addi         t3, ra, -1917
                  sltiu        a2, s2, 1940
                  c.sub        a4, a5
                  add          t4, s0, s0
                  c.srai       a1, 12
                  c.lui        a4, 30
                  bne          a0, s6, 696f
696:              rem          a6, t2, ra
                  and          a0, t1, a0
698:              c.sub        a5, a1
                  slti         sp, a1, 1121
                  divuw        s7, t0, sp
                  c.mv         a0, s1
                  sraw         s10, s6, t6
                  c.xor        a1, a1
                  mul          a2, a0, a0
                  or           t0, t0, a6
                  c.addiw      t2, -1
                  fence.i
                  andi         s2, s5, -1006
                  c.sub        a1, a1
                  slti         s2, t3, -1353
                  srlw         s1, gp, t2
                  srliw        gp, a2, 13
                  c.andi       a2, -1
                  blt          a2, a4, 724f
                  csrrci       s9, 0x340, 0
                  csrrwi       a4, 0x340, 13
                  c.addi16sp   sp, -16
                  c.li         a7, 13
                  sltiu        s7, t1, -1836
                  c.and        a0, a4
                  csrrs        t4, 0x340, t6
                  andi         a2, a3, -715
                  ori          s2, s3, 1744
724:              divu         s5, t0, a1
                  divu         t6, a1, tp
                  c.andi       s1, -1
                  divw         a4, s10, t4
                  divuw        t3, s7, t5
                  c.addi4spn   a1, sp, 288
                  fence.i
                  sltiu        t1, s5, -1006
                  c.beqz       a2, 736f
                  c.add        t0, s8
                  c.lui        s8, 1
                  sltiu        s11, a6, 834
736:              c.addi16sp   sp, 336
                  csrrwi       ra, 0x340, 26
                  and          s5, sp, a1
                  mulh         s4, t1, a0
                  c.bnez       a4, 754f
                  blt          a2, t6, 755f
                  bge          t2, t6, 746f
                  divw         t2, s8, s11
                  fence.i
                  ori          t4, t2, -262
746:              srliw        s7, s0, 3
                  c.addi       a3, 23
                  addi         tp, sp, 1271
                  remu         a4, t5, s2
                  remw         s5, a7, t3
                  .4byte 0x00100073 # ebreak
                  sub          s4, gp, t1
                  ori          t1, s6, -1962
754:              add          a1, a4, s8
755:              and          a5, a6, a4
                  fence
                  andi         t0, t4, 379
                  mulw         s10, sp, t4
                  c.mv         ra, s0
                  c.li         s1, -1
                  lui          sp, 798452
                  beq          s5, zero, 763f
763:              c.beqz       a3, 780f
                  c.ebreak;c.nop;
                  mul          a7, t5, t5
                  c.subw       s0, a0
                  fence
                  nop
                  srl          gp, a4, s1
                  fence
                  c.li         s7, 31
                  fence.i
                  c.ebreak;c.nop;
                  mul          s8, s7, a5
                  remw         a1, s7, s6
                  remuw        s9, a0, t4
                  c.bnez       s0, 780f
                  slliw        a6, ra, 6
                  bgeu         tp, s6, 786f
780:              bltu         a2, s0, 797f
                  .4byte 0x00100073 # ebreak
                  csrrwi       s4, 0x340, 3
                  mulh         s5, sp, gp
                  slt          a7, a6, tp
                  csrrc        a3, 0x340, sp
786:              srliw        a3, a2, 6
                  ori          a7, s2, 1452
                  addiw        t4, a7, -576
                  srl          a6, gp, ra
                  c.andi       a5, 24
                  addw         s11, sp, s5
                  sraw         s1, t1, a4
                  slti         s7, a4, -1685
                  c.addi16sp   sp, 16
                  c.ebreak;c.nop;
                  srli         a0, sp, 49
797:              c.li         a2, 0
                  sllw         s8, a2, a2
                  c.li         s0, -1
                  c.addi16sp   sp, 320
                  c.xor        s1, a4
                  c.srli       a0, 31
                  c.and        a4, s1
                  c.addiw      s11, -1
                  srl          s9, t6, t1
                  xori         s0, s2, -156
                  slt          s10, s8, s9
                  sub          s11, t3, a0
                  srai         t2, t4, 6
                  sra          t0, s7, a5
                  c.ebreak;c.nop;
                  c.and        a3, s1
                  c.addw       s0, a3
                  bge          t4, a3, 823f
                  c.srli       s0, 29
                  mulh         a4, t4, t1
                  andi         t4, a3, 1222
                  rem          s8, t1, zero
                  c.or         a2, s0
                  srli         gp, zero, 41
                  srli         a5, s11, 8
                  c.li         t6, 14
823:              add          s1, s7, s10
                  bgeu         t2, s10, 843f
                  sllw         s10, s1, a2
                  remw         a1, ra, s9
                  slli         tp, t6, 36
                  fence
                  rem          tp, s1, a6
                  sll          s11, s0, tp
                  slliw        a5, t5, 12
                  slti         gp, s9, 1677
                  la           s4, region_0+1478 #start load_store_instr_stream_1
                  la           a1, region_1+1527 #start load_store_instr_stream_0
                  sb           s7, -49(s4)
                  lbu          sp, 3(s4)
                  lbu          t2, 6(a1)
                  lw           zero, -18(s4)
                  lbu          a6, 8(a1)
                  sb           s2, 63(s4)
                  lbu          ra, -8(a1)
                  lb           gp, -33(s4)
                  sb           s2, -16(s4)
                  lbu          a6, 39(s4)
                  lb           tp, 4(a1)
                  sh           t1, 60(s4)
                  lbu          tp, -50(s4)
                  lbu          t4, 8(a1)
                  lb           s2, 46(s4) #end load_store_instr_stream_1
                  lbu          a4, -13(a1) #end load_store_instr_stream_0
                  c.beqz       a1, 844f
                  auipc        a1, 703714
                  c.addw       a5, s1
                  c.subw       a4, a4
                  blt          s3, t3, 844f
                  c.srli       a3, 29
                  bge          s11, sp, 852f
                  c.ebreak;c.nop;
                  c.xor        a0, a1
                  remu         ra, tp, s3
843:              mulhsu       tp, zero, a4
844:              addw         a6, a4, zero
                  c.bnez       s1, 863f
                  csrrci       a7, 0x340, 13
                  mul          s4, a7, t4
                  add          a7, a6, a4
                  mulhsu       a7, t4, a2
                  c.srli       a1, 20
                  remw         a1, t6, tp
852:              sltu         tp, zero, a2
                  c.addi4spn   a2, sp, 336
                  srlw         t6, zero, t4
                  c.subw       s1, a2
                  lui          s8, 961916
                  c.bnez       s0, 860f
                  c.beqz       s1, 874f
                  c.sub        a2, s1
860:              c.slli       s5, 22
                  srai         a5, s0, 14
                  slt          s8, a3, s9
863:              c.andi       a5, 23
                  divu         t4, s11, s7
                  srliw        ra, s6, 28
                  c.andi       a1, 2
                  mulh         s7, a3, a1
                  rem          s5, sp, t5
                  slt          s0, gp, a3
                  sraiw        t6, a6, 14
                  c.addw       a2, a0
                  mulh         s2, s6, s11
                  mulhu        t4, a2, a3
874:              blt          s8, s4, 890f
                  sltiu        a0, t0, 1675
                  divu         s7, a5, s4
                  c.and        a4, a1
                  mulw         t3, t6, sp
                  c.addi       s4, -1
                  .4byte 0x00100073 # ebreak
                  andi         s9, t2, -617
                  xor          gp, s4, a4
                  c.addi16sp   sp, -16
                  slli         s5, s0, 29
                  c.addiw      gp, 18
                  mul          tp, t3, s5
                  divw         s0, s11, a6
                  divu         s1, s3, tp
                  blt          s4, s7, 895f
890:              slliw        ra, gp, 19
                  c.add        s9, a4
                  blt          a4, a1, 907f
                  lui          s4, 794394
                  addi         ra, s7, -667
895:              sraw         ra, a5, t3
                  mulhsu       a6, a2, s3
                  c.andi       a4, 14
                  and          ra, zero, s1
                  bge          s6, a7, 902f
                  c.mv         a3, s4
                  c.nop
902:              xor          a6, s8, s4
                  sub          s4, s2, t2
                  sraiw        s4, s7, 6
                  xori         a7, a5, -1205
                  c.mv         s1, t6
907:              bgeu         s6, t5, 911f
                  remuw        a6, a4, a0
                  fence.i
                  fence.i
911:              csrrci       t0, 0x340, 0
                  remuw        s9, ra, sp
                  c.add        a2, t4
                  c.srli       a1, 1
                  bne          t2, a7, 919f
                  bne          tp, s4, 917f
917:              addi         a7, a1, 1606
                  c.sub        s1, a0
919:              addi         tp, a0, -1124
                  c.ebreak;c.nop;
                  blt          a3, s0, 931f
                  csrrw        a2, 0x340, s10
                  c.addw       s0, a3
                  addiw        gp, s2, 394
                  add          s4, s4, a5
                  sra          sp, s2, sp
                  and          t2, s10, s6
                  c.addi16sp   sp, 80
                  c.srli       a1, 21
                  blt          a4, a0, 947f
931:              sll          a1, zero, s4
                  sll          s11, s8, a4
                  mul          s2, zero, s9
                  sltiu        s8, gp, 622
                  slliw        sp, a0, 10
                  and          s2, s2, s2
                  add          t6, gp, a0
                  addi         t4, tp, 1988
                  csrrsi       t4, 0x340, 0
                  mulh         sp, s8, t6
                  c.and        a4, a5
                  c.add        t4, s2
                  and          s10, s11, sp
                  remuw        t3, s9, s8
                  ori          t0, s8, 1503
                  sll          a5, s11, a2
947:              c.slli       s5, 29
                  c.subw       a4, a2
                  c.mv         s0, t0
                  bne          a5, tp, 966f
                  remuw        t3, a1, tp
                  divw         t0, a7, s8
                  auipc        t3, 582543
                  slli         s0, s2, 47
                  andi         a6, t2, 1682
                  bne          a4, gp, 971f
                  subw         ra, a6, a4
                  c.and        a5, a4
                  srlw         sp, a1, s10
                  divu         s10, t2, a2
                  fence
                  xor          t0, s3, a0
                  c.lui        a3, 27
                  auipc        s7, 474813
                  .4byte 0x00100073 # ebreak
966:              subw         a3, a5, s10
                  auipc        s0, 36307
                  addw         zero, t1, sp
                  csrrsi       s4, 0x340, 0
                  rem          s1, a4, a4
971:              mulh         ra, s1, s8
                  xor          a5, t5, s8
                  c.srli       a0, 5
                  csrrw        s1, 0x340, s7
                  srliw        ra, s11, 9
                  c.srli       a1, 12
                  csrrsi       s2, 0x340, 0
                  sra          a4, sp, sp
                  csrrw        tp, 0x340, s0
                  c.addi16sp   sp, -16
                  mulhu        t1, a6, sp
                  c.or         a5, a1
                  c.mv         ra, tp
                  divu         s5, s4, t3
                  bltu         s6, a1, 1003f
                  xori         gp, a2, -496
                  c.bnez       a1, 1005f
                  addw         zero, s8, a2
                  mulw         zero, s1, t3
                  fence
                  addw         t1, a7, t0
                  addiw        a4, ra, 1448
                  ori          t4, s3, -1862
                  c.bnez       a1, 1007f
                  srl          t0, t0, a7
                  blt          a4, a0, 1005f
                  sltiu        t3, s8, -1701
                  ori          t3, a3, 1488
                  mul          t1, t5, a2
                  c.lui        t1, 23
                  lui          tp, 703318
                  addi         t1, t6, -1777
1003:             c.bnez       a1, 1022f
                  csrrs        tp, 0x340, gp
1005:             bne          a0, a1, 1021f
                  c.addi16sp   sp, 416
1007:             addiw        s9, gp, 691
                  ori          t3, gp, -57
                  rem          ra, t4, s10
                  c.ebreak;c.nop;
                  sllw         t6, ra, s2
                  csrrw        a6, 0x340, t6
                  mulw         s7, t2, s11
                  srliw        t4, a0, 12
                  bgeu         ra, s2, 1029f
                  c.or         a1, a2
                  remuw        a0, a6, a4
                  fence
                  mulhsu       s11, t4, a3
                  c.addi16sp   sp, 240
1021:             srliw        a4, a3, 10
1022:             c.beqz       a0, 1025f
                  fence.i
                  bne          sp, t3, 1031f
1025:             srl          a6, a4, t6
                  sraiw        a3, t0, 7
                  c.subw       a4, s0
                  c.srli       a5, 13
1029:             csrrwi       t0, 0x340, 8
                  c.srli       a1, 19
1031:             divu         ra, t1, a6
                  bltu         zero, t3, 1039f
                  csrrc        a3, 0x340, s10
                  subw         ra, s6, zero
                  srli         t3, s5, 58
                  remuw        s9, s9, t5
                  c.add        a0, t1
                  c.ebreak;c.nop;
1039:             c.srai       a5, 5
                  c.addi       a4, 18
                  bge          gp, t6, 1049f
                  c.addw       s1, a3
                  addiw        s9, s11, 496
                  slti         s0, sp, 1798
                  csrrsi       tp, 0x340, 19
                  divu         t4, a6, gp
                  mulw         s7, t5, t3
                  c.bnez       a4, 1051f
1049:             remu         ra, s10, s0
                  srliw        t6, t2, 23
1051:             beq          tp, s7, 1070f
                  sraw         s7, a7, s7
                  divw         s4, s11, s4
                  mulhsu       gp, a6, s2
                  c.andi       a2, 14
                  fence
                  divu         a7, t5, t4
                  mul          zero, a1, s4
                  slti         a4, t2, 390
                  xor          s10, s1, t3
                  nop
                  srliw        sp, a5, 9
                  c.addiw      a1, -1
                  slti         t3, a0, -115
                  srl          tp, a4, t0
                  .4byte 0x00100073 # ebreak
                  srl          sp, s11, t3
                  c.and        s1, a4
                  c.or         a0, s0
1070:             c.lui        s1, 18
                  bge          t1, ra, 1072f
1072:             fence.i
                  c.beqz       a4, 1087f
                  c.addi4spn   a1, sp, 32
                  divuw        t1, s2, s10
                  bge          tp, s5, 1089f
                  addw         a3, s11, s9
                  ori          s7, s8, -548
                  csrrwi       s11, 0x340, 16
                  slli         s1, s5, 26
                  divu         s9, t4, tp
                  fence.i
                  addi         t0, zero, 574
                  c.addi       a4, 4
                  c.xor        s1, a5
                  div          a5, t5, sp
1087:             .4byte 0x00100073 # ebreak
                  sra          s10, tp, a1
1089:             xor          t1, a5, a1
                  c.addw       a3, a0
                  srl          s2, s3, s8
                  slt          s4, a1, t3
                  mulh         a1, s7, t6
                  c.bnez       a5, 1111f
                  xor          gp, t6, zero
                  srai         s0, s0, 2
                  mulw         gp, a3, a6
                  c.addw       a2, a1
                  remuw        zero, s2, t4
                  addi         t6, s4, -1079
                  mul          t1, s11, ra
                  xori         t0, t6, 737
                  divu         s11, a0, t6
                  divu         gp, t2, s3
                  fence.i
                  andi         s0, a4, 1278
                  blt          a3, s11, 1110f
                  xor          t3, a4, t5
                  addw         a3, s4, t6
1110:             c.addi       a2, -1
1111:             slliw        s9, s8, 29
                  csrrc        s7, 0x340, t0
                  addi         s9, s1, 1107
                  mulw         sp, t4, a0
                  c.andi       a2, 26
                  c.srli       a3, 23
                  add          s2, s5, t2
                  slli         s1, t3, 62
                  c.beqz       a5, 1130f
                  srliw        t4, t5, 9
                  c.addi16sp   sp, 80
                  c.addiw      s4, 13
                  addiw        zero, t4, 504
                  c.addiw      s7, -1
                  bltu         s3, a6, 1130f
                  slti         s2, s11, 1517
                  c.beqz       a3, 1143f
                  mulh         a0, t3, sp
                  rem          sp, t5, s4
1130:             xori         t6, s11, -269
                  divw         a4, gp, s2
                  srliw        t0, s1, 30
                  sllw         ra, a6, a4
                  csrrs        t3, 0x340, t5
                  sltu         a0, a0, zero
                  c.addiw      a1, -1
                  fence
                  c.beqz       a5, 1146f
                  xori         a2, s7, -186
                  slli         s0, tp, 15
                  c.mv         a7, t4
                  c.slli       a3, 26
1143:             sltu         s0, zero, s1
                  remuw        s4, s0, s6
                  c.addiw      t1, 19
1146:             c.ebreak;c.nop;
                  remuw        a7, a3, a2
                  bne          s0, a7, 1164f
                  remu         sp, s6, s0
                  subw         a5, t0, tp
                  c.sub        a4, s0
                  srai         s9, t5, 27
                  fence.i
                  or           zero, s0, s4
                  c.subw       a1, a4
                  c.add        a6, s4
                  sub          tp, a2, s9
                  sll          a3, s9, s3
                  slli         tp, s7, 17
                  c.beqz       a3, 1169f
                  csrrci       a7, 0x340, 0
                  div          s10, s0, s3
                  remw         s0, a3, ra
1164:             csrrwi       s8, 0x340, 5
                  csrrci       s10, 0x340, 0
                  srli         t0, s7, 38
                  c.li         s9, 20
                  c.bnez       a4, 1187f
1169:             sltu         t6, s6, a3
                  c.nop
                  mul          s0, s10, zero
                  addw         s10, t0, a6
                  remw         ra, s4, s6
                  xori         s4, t4, 917
                  c.sub        a3, a4
                  c.subw       a4, s1
                  divw         s2, a7, s8
                  slli         s10, s3, 1
                  divu         s8, s9, a2
                  c.lui        a6, 15
                  bge          t3, t1, 1196f
                  addi         a2, a4, -1407
                  mulhsu       t6, a1, s0
                  srai         a6, a0, 6
                  divw         s2, s11, tp
                  mulh         t6, a5, s4
1187:             sltu         a4, s3, gp
                  c.addi4spn   a5, sp, 416
                  bne          s9, s11, 1199f
                  srai         t4, a1, 41
                  c.slli       ra, 4
                  sraw         zero, a3, s5
                  srliw        sp, t6, 8
                  c.sub        a4, a5
                  sllw         a3, t1, s8
1196:             slliw        s8, s5, 22
                  c.bnez       s0, 1208f
                  subw         s5, a2, t1
1199:             remuw        gp, zero, s4
                  xori         a7, s4, -1817
                  csrrw        tp, 0x340, s0
                  sll          t2, t1, s10
                  c.addi4spn   a5, sp, 656
                  beq          a3, a6, 1207f
                  srlw         s1, a2, a1
                  c.addw       a1, a3
1207:             sraiw        t2, s4, 19
1208:             xori         t0, s3, 1556
                  bne          a2, zero, 1213f
                  mulw         s4, s7, a0
                  csrrw        a7, 0x340, a6
                  divu         a2, a2, a1
1213:             div          s7, s1, a6
                  mulw         tp, tp, s8
                  bne          t0, s10, 1220f
                  bne          s1, s7, 1217f
1217:             c.and        a5, a1
                  c.nop
                  srli         s4, s7, 61
1220:             mulw         s4, s1, a4
                  blt          s6, s0, 1240f
                  c.li         t0, 17
                  and          ra, sp, a7
                  andi         a3, s11, -1900
                  csrrwi       t0, 0x340, 1
                  divuw        s7, s8, s9
                  beq          s8, s10, 1240f
                  c.or         a1, a3
                  andi         zero, a1, -1038
                  sraiw        t3, a2, 17
                  mulhu        t0, s7, s10
                  c.and        s1, s1
                  csrrsi       gp, 0x340, 11
                  slliw        t3, zero, 10
                  slt          s8, s0, t5
                  c.addiw      a1, -1
                  slli         gp, a0, 39
                  addiw        s4, t0, 4
                  addiw        t2, s7, -466
1240:             slti         s2, t0, 1926
                  mul          a1, a1, s1
                  divw         a5, a0, a7
                  mulh         s4, s6, ra
                  c.li         s8, -1
                  c.add        s7, a6
                  c.addi       s11, 21
                  csrrsi       a2, 0x340, 0
                  divuw        tp, s2, s0
                  c.xor        a4, s0
                  blt          sp, ra, 1254f
                  ori          t6, s8, -1908
                  bge          s3, t0, 1269f
                  div          tp, s7, t4
1254:             bne          s2, t4, 1255f
1255:             blt          a5, s7, 1268f
                  c.beqz       a4, 1270f
                  fence.i
                  andi         s9, a3, 1385
                  add          s5, s1, s7
                  c.sub        s1, a2
                  mulw         t0, t4, s8
                  csrrw        t3, 0x340, gp
                  mulhu        a5, t6, s8
                  .4byte 0x00100073 # ebreak
                  c.srli       a1, 4
                  sltiu        a7, a2, 954
                  remuw        s8, a5, a2
1268:             c.subw       a4, s1
1269:             addw         t6, s1, s9
1270:             c.lui        s8, 21
                  mul          s11, a5, zero
                  nop
                  c.sub        a3, a2
                  sll          s5, t6, t6
                  c.add        s10, gp
                  srlw         s2, ra, tp
                  divw         t3, tp, t4
                  addiw        s10, sp, -15
                  auipc        s7, 312328
                  slti         t1, s3, 551
                  sllw         a0, t5, s7
                  c.sub        a5, a5
                  subw         a3, s11, a4
                  c.sub        a4, a5
                  c.and        a4, s1
                  divu         s1, s9, s7
                  c.srai       a3, 13
                  .4byte 0x00100073 # ebreak
                  sltiu        s5, t1, 407
                  nop
                  divu         t2, s6, s0
                  csrrwi       s10, 0x340, 21
                  ori          a3, a7, -1385
                  c.beqz       a3, 1311f
                  xori         s5, s8, 247
                  divu         a6, t4, a3
                  xori         s1, s4, -897
                  c.beqz       s0, 1304f
                  or           a5, s0, s1
                  c.slli       a2, 15
                  sltiu        a5, a5, 25
                  remuw        a6, a6, s0
                  xor          s7, s11, zero
1304:             andi         a3, t6, 1778
                  divuw        a7, a1, s7
                  divu         a3, gp, s8
                  mulw         s2, t6, s1
                  addiw        t4, t6, 147
                  sllw         ra, gp, a1
                  sra          t6, a5, t6
1311:             slliw        zero, s5, 4
                  c.addi16sp   sp, -16
                  csrrw        ra, 0x340, t4
                  addw         a5, s6, s7
                  slliw        zero, a3, 3
                  sltu         a5, s5, a7
                  sll          t3, s3, s4
                  c.addiw      a1, 4
                  mulw         tp, a7, s11
                  xori         sp, s10, -1304
                  divw         a3, a1, a7
                  c.add        s11, s7
                  bne          gp, a1, 1326f
                  mulhsu       gp, t0, s4
                  c.mv         t6, t0
1326:             c.xor        s1, a2
                  ori          t6, s9, -1077
                  c.and        a0, a0
                  auipc        a2, 1046394
                  c.mv         ra, s5
                  fence.i
                  srlw         a7, a6, a4
                  c.addi4spn   s1, sp, 640
                  c.addi4spn   s1, sp, 608
                  remw         zero, ra, t6
                  c.lui        s10, 15
                  c.or         s0, s0
                  xori         t6, t6, 1419
                  bne          s6, t4, 1344f
                  mul          sp, s7, t5
                  sub          s4, a1, s2
                  csrrsi       s11, 0x340, 12
                  lui          gp, 512509
1344:             and          s5, a7, a7
                  ld           s10, 8(s3)
                  c.addi16sp   sp, -16
                  sllw         sp, s0, s4
                  addi         s3, s3, 32
                  c.srai       a5, 2
                  c.xor        s0, a1
2266:             addi x31, x26, 1
2266:             c.jr x31
sub_3:            sltu         ra, ra, t0
                  addi         s3, s3, -40
                  srai         t2, s11, 1
                  sltu         a2, ra, s6
                  xor          s0, s2, zero
                  fence.i
                  mulhu        s11, t3, s0
                  sd           s10, 8(s3)
                  sraw         t4, gp, gp
                  lui          s0, 350201
                  c.nop
                  la           s1, region_1+1777 #start load_store_instr_stream_3
                  la           s10, region_1+352 #start load_store_instr_stream_4
                  la           ra, region_1+921 #start load_store_instr_stream_2
                  la           s9, region_1+99 #start load_store_instr_stream_0
                  lbu          s5, -166(s10)
                  lbu          s4, -40(s9)
                  sb           ra, 561(ra)
                  lbu          s5, 253(s10)
                  lh           s7, 625(ra)
                  la           t0, region_1+1026 #start load_store_instr_stream_1
                  sb           gp, -107(ra)
                  lb           s0, -19(s10)
                  sb           s10, 3(t0)
                  lw           t4, -341(s1)
                  sd           a0, -1273(s1)
                  lb           s8, -418(ra)
                  sb           a7, -1489(s1)
                  lbu          t3, -198(ra)
                  sb           zero, 53(s10)
                  lb           t6, 33(t0)
                  lb           t1, 10(s9)
                  sb           gp, -41(t0)
                  lb           gp, -404(ra)
                  lb           a3, -109(s10)
                  lbu          a4, -151(s10)
                  lh           a0, -45(s9)
                  lb           a1, 350(ra)
                  lh           s4, -45(s9)
                  sb           t1, -122(ra)
                  lbu          t6, 28(t0)
                  lb           s7, -29(s10)
                  sw           a5, -205(s1)
                  lb           s0, 1073(ra) #end load_store_instr_stream_2
                  lbu          a4, 18(s9)
                  lb           a2, 71(s10)
                  sb           s5, -8(s9)
                  lwu          a3, -8(s10)
                  sb           a0, -1306(s1) #end load_store_instr_stream_3
                  lb           s7, -23(t0) #end load_store_instr_stream_1
                  lbu          a2, 98(s10) #end load_store_instr_stream_4
                  lb           s2, -26(s9) #end load_store_instr_stream_0
                  la           s9, region_0+1079 #start load_store_instr_stream_0
                  sb           s1, 98(s9)
                  sb           t2, -205(s9)
                  la           s2, region_0+522 #start load_store_instr_stream_1
                  lbu          t6, -124(s9)
                  lbu          t3, -23(s2)
                  lh           gp, -24(s2)
                  lb           tp, -189(s9)
                  sb           a2, -174(s9)
                  sb           a6, 22(s9)
                  lb           s4, -104(s2)
                  lbu          a3, 38(s9)
                  lbu          s1, -207(s2)
                  lbu          t3, 108(s9)
                  lb           a0, 24(s9)
                  lw           sp, -6(s2) #end load_store_instr_stream_1
                  lbu          s7, -78(s9) #end load_store_instr_stream_0
                  la           a0, region_1+378 #start riscv_load_store_rand_instr_stream_0
                  sb           s1, 209(a0)
                  lbu          s11, 159(a0)
                  sraiw        ra, s10, 3
                  srlw         t1, s6, a6
                  lb           a6, -221(a0)
                  sh           a1, 252(a0)
                  srl          gp, s5, tp
                  sb           a1, 234(a0)
                  subw         tp, gp, s4
                  c.addi4spn   a1, sp, 160
                  sb           a0, -77(a0)
                  lb           s1, -70(a0)
                  lh           t0, -198(a0)
                  slliw        tp, t4, 21
                  c.subw       a5, s0
                  csrrc        a6, 0x340, t1
                  sb           t3, -247(a0)
                  lw           a3, -158(a0)
                  divu         tp, t3, s10
                  lh           tp, -150(a0)
                  sh           a1, 128(a0)
                  sll          s2, t4, zero
                  lb           a5, 87(a0)
                  sllw         s4, sp, t2
                  lh           a1, -208(a0)
                  lbu          sp, 139(a0)
                  lbu          a1, 63(a0)
                  lh           a1, 184(a0)
                  lbu          t0, 247(a0)
                  lh           t6, -18(a0) #end riscv_load_store_rand_instr_stream_0
                  la           a5, region_0+697 #start riscv_hazard_instr_stream_1
                  lb           a2, 222(a5)
                  sh           a2, -67(a5)
                  divuw        a1, t6, t6
                  srlw         t6, s0, s0
                  lb           s0, 610(a5)
                  lh           a1, 337(a5)
                  lhu          s5, 713(a5)
                  lhu          t6, 257(a5)
                  lb           s0, 41(a5)
                  c.and        a2, a2
                  rem          s1, s5, s1
                  c.sub        a1, s1
                  lbu          a1, 836(a5)
                  c.addi       s1, -1
                  lbu          s5, 1012(a5)
                  rem          s5, a2, s1
                  mulhu        a2, s1, a2
                  c.mv         t6, a2
                  c.li         a2, 4
                  slliw        a1, s5, 7
                  lb           a2, 1034(a5)
                  fence.i
                  sb           a2, 1111(a5)
                  sb           a2, 396(a5)
                  sllw         a1, s5, a2
                  sltu         s5, a1, s1
                  lbu          a1, 111(a5)
                  sb           a1, -150(a5)
                  c.li         s5, 0
                  sb           a1, 601(a5)
                  c.li         s0, -1
                  lb           a2, 876(a5)
                  subw         a2, s1, a1
                  sb           t6, -204(a5)
                  lbu          a2, 617(a5)
                  sw           t6, -193(a5)
                  sb           t6, 1065(a5)
                  lh           a1, 703(a5)
                  lwu          a1, 1079(a5)
                  sb           a2, 442(a5) #end riscv_hazard_instr_stream_1
                  addi         a5, zero, 4 #init loop 1 counter
                  mulhsu       t2, sp, t3
                  sllw         t1, s4, ra
                  addiw        gp, t1, 1544
                  sltu         s7, t3, s5
                  csrrc        t1, 0x340, s3
                  sraw         t6, a0, s4
                  addi         zero, zero, 0 #init loop 1 limit
                  nop
                  sll          t0, t3, t5
                  c.xor        a3, s0
sub_3_9_1_t:      rem          s4, s11, gp
                  addi         a5, a5, -4 #update loop 1 counter
                  c.add        t0, t0
                  addi         s2, zero, -6 #init loop 0 counter
                  c.addw       a1, a4
                  srliw        t2, tp, 16
                  addi         s0, zero, 7 #init loop 0 limit
                  c.or         a1, a0
sub_3_9_0_t:      divuw        t0, s5, s4
                  rem          s7, s9, a5
                  addi         s2, s2, 2 #update loop 0 counter
                  c.mv         gp, t5
                  remuw        s10, a2, tp
                  blt          s2, s0, sub_3_9_0_t #branch for loop 0
                  c.xor        a1, a5
                  c.beqz       a5, sub_3_9_1_t #branch for loop 1
                  c.addi       t3, -1
                  la           sp, region_1+1287 #start riscv_load_store_rand_instr_stream_1
                  csrrs        a7, 0x340, t4
                  lb           t6, 16(sp)
                  divw         a7, t6, s1
                  c.or         a2, a4
                  srli         t2, zero, 43
                  lbu          a6, 52(sp)
                  andi         s5, a3, 1320
                  lui          s10, 952622
                  lbu          a3, 33(sp)
                  add          a2, s9, s8
                  div          s8, a6, s3
                  remw         s1, s11, zero
                  srl          t3, a0, s9
                  sraw         a3, a0, s0
                  sb           s8, -57(sp)
                  sb           s8, 39(sp)
                  lbu          s4, -29(sp)
                  lb           a4, -30(sp)
                  lhu          a0, -41(sp)
                  csrrwi       a6, 0x340, 30
                  c.addiw      t1, -1
                  csrrw        a5, 0x340, s3
                  csrrs        a7, 0x340, s5
                  c.li         t6, 5
                  srlw         zero, s4, s8
                  divuw        s10, a3, zero
                  lbu          a4, 4(sp)
                  lb           s1, 62(sp)
                  lhu          a5, -41(sp) #end riscv_load_store_rand_instr_stream_1
                  la           gp, region_1+165 #start load_store_instr_stream_1
                  sh           s2, 1793(gp)
                  sb           t0, 1117(gp)
                  la           a3, region_0+1904 #start load_store_instr_stream_0
                  lbu          sp, 573(gp)
                  sb           t6, -1165(a3)
                  lb           t1, -957(a3)
                  sw           t3, 1011(gp)
                  lbu          ra, 1574(gp)
                  lb           a2, 1418(gp)
                  lb           s4, 1320(gp)
                  lb           a2, 585(gp)
                  lb           s0, -805(a3)
                  sb           a5, -73(a3)
                  sb           a2, 1420(gp)
                  lw           a7, 583(gp) #end load_store_instr_stream_1
                  lbu          a2, -817(a3)
                  lb           a7, -389(a3) #end load_store_instr_stream_0
                  la           a1, region_0+1948 #start load_store_instr_stream_1
                  la           t4, region_1+1743 #start load_store_instr_stream_0
                  sb           a7, -190(a1)
                  lb           s8, 8(t4)
                  lb           t3, -179(a1)
                  lb           gp, 0(t4)
                  lb           t6, -2(t4)
                  lbu          t6, 21(a1)
                  sb           sp, 20(a1)
                  lbu          sp, -6(t4)
                  sb           t5, -161(a1)
                  lbu          tp, 14(t4)
                  lbu          a5, -65(a1) #end load_store_instr_stream_1
                  lbu          t6, -2(t4) #end load_store_instr_stream_0
sub_3_2:          jal          s10, 6f
0:                jal          ra, 14f
1:                jal          a1, 8f
2:                jal          ra, 9f
3:                jal          t1, 7f
4:                c.j          20f
5:                c.j          2b
6:                jal          t1, 15f
7:                c.j          16f
8:                jal          t6, 19f
9:                jal          ra, 11f
10:               jal          ra, 3b
11:               c.j          12f
12:               c.j          1b
13:               c.j          0b
14:               c.j          18f
15:               c.j          10b
16:               c.j          13b
17:               jal          ra, 5b
18:               jal          tp, 17b
19:               jal          ra, 4b
20:               sub          t0, t0, s8
sub_3_3:          jal          s10, 8f
0:                c.j          6f
1:                c.j          14f
2:                c.j          5f
3:                jal          a3, 16f
4:                c.j          10f
5:                jal          ra, 9f
6:                jal          a5, 1b
7:                jal          ra, 15f
8:                c.j          2b
9:                c.j          7b
10:               c.j          11f
11:               c.j          12f
12:               jal          t0, 13f
13:               c.j          3b
14:               c.j          18f
15:               c.j          17f
16:               jal          t1, 0b
17:               c.j          4b
18:               addw         tp, s11, t6
                  la           a5, region_0+1281 #start riscv_load_store_hazard_instr_stream_1
                  and          a6, t3, a0
                  lh           s7, 161(a5)
                  lh           zero, 161(a5)
                  c.subw       a0, s0
                  srlw         s1, a1, t6
                  lbu          a6, -174(a5)
                  c.srai       a4, 12
                  sb           s5, -237(a5)
                  c.srli       a0, 31
                  lbu          s10, -237(a5)
                  sh           tp, -237(a5)
                  sb           s3, -237(a5)
                  sb           s3, -237(a5)
                  sb           s0, 62(a5)
                  lb           t1, 62(a5)
                  lb           s4, 176(a5)
                  lb           s4, 176(a5)
                  sb           s8, 176(a5)
                  lb           s2, 176(a5)
                  or           s0, s11, sp
                  sb           tp, 176(a5)
                  sb           s11, 176(a5) #end riscv_load_store_hazard_instr_stream_1
                  la           s8, region_1+1585 #start riscv_load_store_hazard_instr_stream_0
                  lb           a2, 46(s8)
                  sb           s1, 46(s8)
                  sb           t5, 46(s8)
                  lb           a7, 46(s8)
                  sub          a1, t6, s5
                  lbu          t3, 46(s8)
                  sb           s1, 25(s8)
                  sb           a3, 25(s8)
                  lh           gp, 25(s8)
                  lhu          zero, 25(s8)
                  sh           s9, 25(s8)
                  sb           s0, 25(s8)
                  lbu          sp, 25(s8)
                  subw         gp, s2, s6
                  lh           t0, 25(s8)
                  sb           t6, 25(s8) #end riscv_load_store_hazard_instr_stream_0
                  mulh         tp, gp, a6
                  csrrci       s11, 0x340, 27
                  divuw        t3, t3, a7
                  sra          ra, t3, t6
                  ori          a5, zero, -2002
                  csrrsi       gp, 0x340, 9
                  beq          ra, t3, 14f
                  addiw        tp, a2, -1845
                  c.add        s8, gp
                  xor          t0, ra, a1
                  bge          zero, s0, 27f
                  srai         t6, t0, 18
                  c.mv         t4, gp
                  mulhu        s5, s0, s0
14:               csrrs        s8, 0x340, t4
                  csrrc        s4, 0x340, a0
                  c.addiw      ra, -1
                  sltiu        s0, a5, 1962
                  c.and        a2, a1
                  sraiw        a6, a5, 20
                  sraw         s8, zero, s9
                  bge          a2, a2, 30f
                  csrrsi       s9, 0x340, 25
                  c.bnez       s1, 28f
                  mulw         s2, ra, a5
                  blt          t0, a0, 29f
                  xor          t1, t1, s3
27:               csrrs        s5, 0x340, s0
28:               fence.i
29:               c.addi16sp   sp, 448
30:               mulw         s5, zero, s5
                  remu         t3, s4, s9
                  c.lui        s0, 31
                  sraiw        a2, s6, 25
                  slti         t1, ra, -2009
                  c.subw       s1, a5
                  and          s2, a4, a7
                  c.srai       a3, 12
                  xori         s1, a0, -386
                  add          a1, a2, s10
                  csrrci       a6, 0x340, 15
                  srli         a4, s3, 7
                  slti         s0, t4, 539
                  auipc        zero, 690971
                  c.srai       a3, 20
                  subw         sp, s0, s6
                  srliw        s5, s2, 0
                  bne          a2, t1, 50f
                  divu         a1, s3, s11
                  c.slli       ra, 27
50:               c.addi16sp   sp, -16
                  sltu         a4, a6, t3
                  fence.i
                  div          s5, s8, sp
                  c.or         s1, a4
                  c.addw       s0, s0
                  srliw        s2, a2, 12
                  c.ebreak;c.nop;
                  c.and        a4, a1
                  c.srli       a5, 25
                  slti         t2, a5, -427
                  c.addw       a3, a0
                  divuw        a0, t0, sp
                  sll          a1, a0, a1
                  bgeu         s5, s6, 66f
                  blt          a0, ra, 79f
66:               divu         a5, s7, a4
                  c.addw       a3, a3
                  csrrs        zero, 0x340, sp
                  c.or         a5, s1
                  fence
                  or           a2, t5, a7
                  xor          s7, s4, s4
                  bne          sp, t0, 80f
                  divw         t1, t0, zero
                  c.subw       a2, a2
                  c.beqz       a0, 81f
                  csrrc        s7, 0x340, gp
                  divuw        a7, s3, s11
79:               c.xor        a1, a4
80:               srliw        a5, t3, 5
81:               c.bnez       s1, 82f
82:               divu         a3, s5, t5
                  c.xor        s1, a1
                  slt          s0, s5, t0
                  c.nop
                  mulh         s0, a0, s4
                  c.addi       s11, 25
                  remw         a0, s8, a3
                  c.lui        a7, 23
                  rem          a0, t5, a2
                  c.slli       t6, 15
                  csrrsi       tp, 0x340, 0
                  divu         tp, s7, s10
                  srlw         a2, t5, t1
                  sll          zero, s11, s1
                  sltu         s10, t3, t1
                  .4byte 0x00100073 # ebreak
                  .4byte 0x00100073 # ebreak
                  csrrw        s9, 0x340, t0
                  beq          zero, a3, 115f
                  addw         a4, s7, tp
                  sltiu        a2, t3, -2004
                  divuw        t6, t1, a2
                  addi         gp, s1, 1646
                  c.srli       a0, 17
                  mulw         ra, s0, s1
                  bgeu         s7, s11, 116f
                  c.xor        s0, a2
                  div          zero, s10, s1
                  add          a2, s8, s1
                  c.andi       a2, -1
                  slli         sp, a7, 48
                  sllw         s5, s11, a2
                  c.addiw      a5, 10
115:              c.slli       s9, 16
116:              subw         a1, s10, a2
                  divuw        a7, sp, s7
                  c.bnez       a5, 121f
                  and          a3, a3, a1
                  c.sub        a3, a4
121:              or           s11, t6, a0
                  blt          t5, t3, 140f
                  c.slli       s0, 21
                  divw         t0, s10, zero
                  c.xor        a4, a2
                  slli         a0, a2, 15
                  c.beqz       a0, 137f
                  srai         s11, a7, 6
                  bne          s4, s10, 146f
                  c.andi       a0, 7
                  remuw        s5, a1, tp
                  mulh         s8, a7, s7
                  c.srli       a0, 24
                  csrrs        a4, 0x340, a4
                  c.slli       a6, 15
                  slt          s2, sp, a1
137:              csrrci       zero, 0x340, 0
                  div          s10, s9, t5
                  c.beqz       s0, 158f
140:              sltiu        zero, zero, 349
                  addi         t4, s3, -337
                  srl          s8, a7, s0
                  sra          s11, a1, sp
                  auipc        a1, 314558
                  c.lui        a5, 23
146:              c.addiw      a5, -1
                  add          zero, a7, a5
                  rem          s2, s11, t2
                  c.xor        s1, a3
                  addi         t4, zero, 2 #init loop 1 counter
                  addi         a7, zero, 19 #init loop 1 limit
sub_3_8_1_t:      c.addi4spn   s1, sp, 144
                  addi         t4, t4, 2 #update loop 1 counter
                  addi         gp, zero, 8 #init loop 0 counter
                  addi         t1, zero, 10 #init loop 0 limit
sub_3_8_0_t:      remuw        s11, zero, a3
                  addi         gp, gp, 10 #update loop 0 counter
                  blt          gp, t1, sub_3_8_0_t #branch for loop 0
                  bltu         t4, a7, sub_3_8_1_t #branch for loop 1
                  addi         t3, tp, 1629
                  sll          s11, tp, a5
                  c.addi16sp   sp, 112
                  srliw        a2, t2, 27
                  c.slli       a4, 4
                  c.xor        a3, a2
                  fence.i
                  beq          t6, a3, 161f
                  divuw        s7, t3, s7
158:              divuw        s5, tp, a2
                  remuw        t2, s0, s2
                  sllw         t0, a3, a1
161:              rem          t0, s1, s9
                  bgeu         gp, tp, 182f
                  srl          a4, s0, tp
                  sllw         gp, t2, a6
                  c.addi4spn   a3, sp, 320
                  c.addiw      ra, -1
                  bltu         a1, s5, 184f
                  remw         a0, gp, a0
                  c.addi       gp, -1
                  div          t0, s5, a6
                  mul          t0, a3, s2
                  mul          a6, zero, s1
                  c.add        s0, ra
                  mulh         s7, sp, a1
                  subw         s7, gp, s6
                  slli         gp, a4, 27
                  c.li         s1, 19
                  bge          a1, t4, 198f
                  csrrc        t6, 0x340, s4
                  divu         s10, s11, t3
                  la           tp, region_1+1015 #start riscv_hazard_instr_stream_0
                  .4byte 0x00100073 # ebreak
                  sb           s4, 2(tp)
                  and          s1, sp, t6
                  div          a6, s1, s1
                  lhu          sp, 19(tp)
                  lhu          s5, 45(tp)
                  lb           t6, 45(tp)
                  and          s1, s4, s1
                  lbu          sp, -58(tp)
                  auipc        s4, 275793
                  srlw         a6, t6, a6
                  sd           a6, -7(tp)
                  lbu          t6, -59(tp)
                  lh           s1, 41(tp)
                  c.srai       s1, 29
                  srlw         a6, s1, s1
                  add          sp, sp, s5
                  slliw        s4, sp, 24
                  c.srai       s1, 31
                  sltiu        s4, s1, 222
                  sb           s5, -14(tp)
                  fence
                  remuw        s5, sp, t6
                  srlw         sp, s5, t6
                  div          a6, sp, s1
                  sll          s1, s4, a6
                  lbu          s4, -44(tp)
                  lbu          a6, 4(tp)
                  sh           a6, -1(tp)
                  sb           s4, 6(tp)
                  lb           a6, -45(tp)
                  sb           t6, 26(tp)
                  sb           s1, -42(tp)
                  lb           sp, -58(tp)
                  c.addiw      t6, 23
                  lb           a6, 34(tp)
                  sb           s5, -56(tp) #end riscv_hazard_instr_stream_0
                  remuw        gp, s8, t2
182:              remw         a1, a1, t5
                  subw         t3, s10, s7
184:              c.li         gp, 9
                  srlw         sp, gp, s2
                  remw         s1, s11, t3
                  and          s9, s7, a5
                  sra          a2, a1, s2
                  auipc        t0, 896021
                  csrrwi       t2, 0x340, 10
                  addi         s9, t0, 1467
                  divw         a3, s10, tp
                  srlw         s1, a0, s4
                  remuw        s9, t4, s11
                  bge          s4, sp, 210f
                  c.addi4spn   a1, sp, 576
                  c.addi       t6, -1
198:              bgeu         t5, s8, 215f
                  c.addw       s1, a0
                  c.addiw      t0, -1
                  bge          s3, a6, 213f
                  subw         t0, gp, t5
                  bltu         s9, a5, 216f
                  c.mv         t1, t4
                  mulhsu       s7, s6, a3
                  mulhu        a5, s0, s1
                  mulhu        ra, t1, s2
                  remuw        t4, a6, a7
                  sllw         a3, a1, a0
210:              c.ebreak;c.nop;
                  remu         a0, a1, t1
                  slti         a6, tp, 450
213:              srli         ra, s8, 34
                  bne          a5, tp, 216f
215:              remw         s2, t4, t2
216:              .4byte 0x00100073 # ebreak
                  divuw        s9, s10, s10
                  and          a6, s10, tp
                  csrrci       a7, 0x340, 0
                  remu         t1, s4, s6
                  sraw         a2, a2, s11
                  srai         a0, a5, 36
                  sub          ra, gp, t6
                  c.addi4spn   s0, sp, 320
                  or           s10, s10, s5
                  add          a6, gp, a0
                  csrrwi       a5, 0x340, 15
                  addi         a6, a1, -873
                  sltiu        s5, t0, -1260
                  xori         t3, t0, 110
                  c.beqz       a1, 251f
                  c.xor        a5, a1
                  c.srai       a5, 28
                  bgeu         a2, s2, 245f
                  div          zero, t2, t1
                  c.mv         s1, t6
                  srliw        a0, s6, 6
                  c.bnez       s0, 251f
                  srli         s2, a0, 11
                  csrrci       s4, 0x340, 0
                  divuw        a1, t6, sp
                  c.srli       a4, 23
                  addw         t4, t4, ra
                  c.or         s0, s1
245:              ori          s8, a0, 542
                  sraiw        gp, t1, 21
                  remuw        sp, s11, s10
                  mulw         s11, t0, s5
                  div          t3, t3, a4
                  mulh         gp, s11, a2
251:              slli         a6, s0, 52
                  c.mv         s11, s1
                  fence.i
                  divw         s4, s4, s2
                  sub          gp, s2, s6
                  c.xor        a0, a0
                  srlw         s1, sp, gp
                  sllw         s10, s7, a1
                  or           s1, a1, sp
                  mul          t1, zero, s2
                  or           a3, s7, sp
                  andi         t3, zero, 1077
                  c.nop
                  c.andi       a2, 31
                  c.beqz       a4, 284f
                  .4byte 0x00100073 # ebreak
                  srli         a6, gp, 10
                  c.addw       s1, a1
                  bne          s4, s5, 272f
                  remuw        t1, zero, a3
                  blt          t5, a6, 272f
272:              mulhsu       t6, s7, s3
                  sub          s9, s0, t6
                  srai         a7, t4, 27
                  sll          s7, a6, t3
                  c.bnez       a5, 294f
                  remu         ra, a1, s2
                  .4byte 0x00100073 # ebreak
                  csrrs        t0, 0x340, a3
                  srai         ra, s4, 62
                  c.and        s1, a4
                  c.srai       s0, 30
                  c.andi       a5, 15
284:              addw         s5, zero, gp
                  sll          s11, a3, s1
                  auipc        s4, 871794
                  sraw         s10, s10, s0
                  srlw         a0, a6, s6
                  remw         t0, a4, zero
                  auipc        a1, 856854
                  srli         s0, t5, 36
                  c.mv         a7, t4
                  slti         a6, s5, 1837
294:              c.xor        s1, a2
                  divw         a1, s9, ra
                  addiw        tp, s6, -1432
                  c.nop
                  and          s1, s11, t0
                  xori         s10, a0, 95
                  c.li         s11, 13
                  bgeu         tp, t0, 321f
                  c.li         t3, -1
                  csrrci       a1, 0x340, 4
                  slli         t3, s0, 15
                  auipc        tp, 635892
                  c.xor        a2, a0
                  srlw         s7, s1, s7
                  bltu         s0, a6, 321f
                  c.addi4spn   s0, sp, 112
                  mulh         tp, t3, s6
                  beq          a1, a6, 326f
                  and          s11, t2, s5
                  srli         s4, a5, 8
                  auipc        a7, 58409
                  srli         t0, a3, 36
                  mulw         s9, s8, t3
                  fence.i
                  bge          s11, s1, 321f
                  xori         s11, a1, 1485
                  slli         a6, t5, 11
321:              srliw        a2, a2, 12
                  remw         a6, a4, t1
                  remw         s1, t0, t3
                  srai         a3, s3, 28
                  sraiw        a7, a7, 13
326:              c.slli       t6, 21
                  c.addi       tp, 30
                  auipc        a7, 591363
                  csrrw        s0, 0x340, tp
                  c.srli       a3, 6
                  slti         s1, s4, -917
                  divw         t2, t5, a6
                  c.or         s0, a2
                  sll          s1, t6, t6
                  c.add        t3, s7
                  c.or         s1, a0
                  and          t3, s5, s1
                  mulw         a2, a6, s10
                  slliw        t1, s0, 8
                  nop
                  slt          s0, a3, a6
                  mulw         t1, t5, t3
                  csrrwi       s5, 0x340, 24
                  c.mv         t2, s7
                  sll          a4, s9, a3
                  c.srli       s0, 9
                  srl          t3, s10, ra
                  c.lui        a6, 27
                  csrrci       t0, 0x340, 0
                  c.and        a2, a1
                  c.addw       a0, a2
                  c.addi16sp   sp, 256
                  c.lui        t4, 16
                  slli         a3, a2, 21
                  sltiu        a3, t6, 806
                  c.li         sp, -1
                  csrrci       t0, 0x340, 0
                  bge          s2, t3, 375f
                  c.add        a0, sp
                  csrrwi       gp, 0x340, 17
                  .4byte 0x00100073 # ebreak
                  mulh         gp, t5, a4
                  andi         s1, sp, -442
                  sltiu        s2, a4, 323
                  remw         s10, s6, s8
                  fence
                  lui          sp, 172929
                  xori         s2, ra, 1412
                  srai         sp, s10, 52
                  andi         a0, s7, 933
                  lui          t2, 115907
                  c.addiw      a7, 18
                  c.sub        a1, a3
                  andi         t3, a7, -2046
375:              divu         s5, gp, t6
                  srl          sp, zero, a6
                  lui          s8, 307645
                  sltu         a2, s0, sp
                  sub          t6, s8, t5
                  c.addi4spn   s1, sp, 448
                  subw         a4, s0, s5
                  div          t2, s1, a2
                  bne          tp, s1, 400f
                  slliw        a1, a7, 16
                  bne          s11, t1, 390f
                  c.nop
                  c.subw       s0, a4
                  sllw         t2, a6, s7
                  c.and        a2, a3
390:              divuw        gp, t3, gp
                  srl          a0, t2, s8
                  c.lui        a4, 15
                  c.or         s0, a3
                  sllw         a7, gp, zero
                  fence
                  c.addi16sp   sp, 112
                  sraiw        s5, s10, 6
                  c.addiw      s10, 22
                  c.lui        s7, 18
400:              bne          a6, s2, 420f
                  c.li         a2, 12
                  remw         s1, s4, t1
                  csrrci       zero, 0x340, 14
                  c.slli       s2, 10
                  bgeu         a4, s8, 419f
                  or           t1, s0, a4
                  blt          s0, t4, 419f
                  xor          a3, t3, t0
                  addi         sp, zero, -343
                  c.addi       s4, -1
                  srai         a3, sp, 12
                  c.srai       a1, 29
                  sll          s11, zero, t3
                  mulw         s9, a6, s0
                  c.sub        s0, a1
                  csrrc        sp, 0x340, t6
                  srai         s7, a6, 4
                  c.xor        a5, a1
419:              div          s11, t0, t1
420:              fence.i
                  c.li         t1, -1
                  divu         s5, t2, s9
                  csrrs        s5, 0x340, t2
                  c.slli       s9, 10
                  c.beqz       a4, 435f
                  slliw        s5, a1, 16
                  csrrsi       a6, 0x340, 7
                  andi         s8, gp, 1522
                  srli         sp, s0, 13
                  xor          t2, t0, t6
                  srli         s11, s3, 46
                  c.addi4spn   a0, sp, 736
                  c.slli       t3, 14
                  srlw         s5, a3, s3
435:              remw         a1, t4, t5
                  c.srai       a4, 8
                  mul          sp, ra, a1
                  csrrw        t6, 0x340, a5
                  csrrc        s9, 0x340, a3
                  or           a6, s11, t1
                  c.bnez       s1, 449f
                  mulw         a2, tp, t5
                  c.bnez       a4, 460f
                  bltu         a5, a5, 455f
                  beq          a4, s2, 462f
                  rem          t3, a0, t4
                  slliw        s0, s11, 10
                  c.bnez       a3, 463f
449:              csrrsi       a4, 0x340, 0
                  c.lui        tp, 9
                  c.sub        s0, a2
                  ori          zero, ra, 323
                  mulw         s9, t1, tp
                  slti         t3, a4, -1807
455:              srliw        a2, s4, 30
                  remu         t3, a2, a4
                  c.bnez       a0, 470f
                  sltiu        s1, a7, -1344
                  add          a2, t0, t2
460:              sltiu        a0, a3, -1492
                  c.srli       a1, 23
462:              c.bnez       s1, 464f
463:              c.ebreak;c.nop;
464:              fence.i
                  sra          a2, t1, s5
                  c.slli       t0, 1
                  divuw        t2, t4, s8
                  slt          sp, s6, a0
                  ori          a0, s5, -1655
470:              c.mv         s1, a1
                  c.andi       s0, 21
                  fence.i
                  csrrci       s9, 0x340, 18
                  c.addi16sp   sp, -16
                  c.srai       a4, 3
                  fence
                  divw         s0, t2, a0
                  slt          t6, t5, s5
                  c.subw       a5, a1
                  c.addi       s4, 9
                  remw         a7, ra, t2
                  divw         s0, s8, t2
                  c.beqz       s1, 492f
                  rem          s9, t2, ra
                  slliw        a6, sp, 29
                  c.nop
                  sraiw        a4, a4, 25
                  fence
                  c.mv         tp, t0
                  slti         a1, s8, -1755
                  ori          t4, s2, -820
492:              c.beqz       a4, 497f
                  slliw        s1, t6, 16
                  c.ebreak;c.nop;
                  srai         a6, a4, 38
                  slli         a3, zero, 15
497:              xori         t2, t3, -1282
                  divuw        s9, zero, a4
                  sltiu        a4, s6, -1484
                  c.sub        s1, a5
                  c.or         s0, a1
                  c.ebreak;c.nop;
                  csrrci       a4, 0x340, 16
                  mulw         t1, t0, s5
                  mulhu        zero, sp, a0
                  c.li         s9, 16
                  c.lui        a3, 26
                  sub          a6, a4, s7
                  slt          a1, a2, t1
                  c.or         a3, a2
                  auipc        s5, 804969
                  bltu         sp, t3, 517f
                  or           a5, sp, gp
                  slli         a4, s11, 43
                  c.nop
                  c.slli       a2, 17
517:              slliw        s0, t0, 19
                  csrrc        gp, 0x340, a6
                  bne          s10, s3, 539f
                  lui          s10, 26967
                  c.add        t4, s4
                  c.sub        a3, s1
                  c.slli       s7, 1
                  c.mv         s5, t1
                  csrrw        t6, 0x340, s6
                  divw         s0, ra, s11
                  bltu         a1, t5, 534f
                  c.addi16sp   sp, 288
                  c.and        a5, a4
                  sltiu        t3, tp, 1435
                  c.sub        a0, a2
                  divuw        t2, a7, a0
                  mulhu        a3, a6, s6
534:              srl          a6, t1, t2
                  xor          s7, ra, tp
                  csrrwi       ra, 0x340, 23
                  fence
                  c.andi       a3, -1
539:              divu         a6, s3, s9
                  fence.i
                  c.srai       a5, 28
                  c.srai       s0, 13
                  srai         s8, a1, 13
                  c.beqz       a1, 546f
                  c.srai       a1, 1
546:              bgeu         s8, a7, 555f
                  slli         a7, s10, 35
                  csrrsi       t1, 0x340, 19
                  fence
                  rem          s2, a0, a3
                  c.lui        ra, 19
                  beq          a5, zero, 556f
                  mulh         gp, s1, s10
                  addi         t1, t3, 697
555:              csrrc        s5, 0x340, zero
556:              c.srli       s1, 25
                  sub          a3, zero, a7
                  xori         s7, s0, -741
                  srliw        a7, s9, 1
                  auipc        t2, 1011821
                  divuw        s8, a2, s6
                  remw         a7, s3, s3
                  sraw         s11, gp, t1
                  sll          t6, s7, t0
                  remuw        s2, t4, a3
                  auipc        sp, 277496
                  bgeu         a1, a2, 582f
                  bgeu         s1, s1, 571f
                  sraw         s8, a2, a6
                  c.slli       t0, 25
571:              addiw        zero, a3, -2034
                  srai         a0, s1, 4
                  c.srai       a1, 11
                  addi         s11, gp, 1378
                  fence
                  c.andi       a3, -1
                  sllw         ra, zero, t6
                  c.addi       a3, 24
                  mulhsu       a0, s0, s7
                  sub          s2, a3, s7
                  nop
582:              mul          s8, gp, s9
                  csrrci       s9, 0x340, 0
                  remw         t1, s11, s0
                  nop
                  slt          t4, a7, a2
                  or           s8, s9, s2
                  slt          s5, s9, a1
                  addw         t0, t0, gp
                  bge          s9, s3, 610f
                  csrrsi       t4, 0x340, 11
                  c.ebreak;c.nop;
                  sraw         a0, a2, s1
                  sra          a6, ra, a7
                  sraw         a3, s4, s0
                  c.and        a2, a2
                  andi         zero, t0, 1241
                  div          s5, s1, t5
                  c.subw       a2, a0
                  mulw         zero, a3, t5
                  blt          t6, s1, 606f
                  c.lui        s4, 26
                  nop
                  divu         t1, a6, s10
                  sltiu        a3, t0, -1058
606:              slli         a0, t3, 40
                  mulhu        t3, t1, s7
                  c.addi16sp   sp, 288
                  divuw        sp, t5, s4
610:              c.nop
                  bge          s7, s1, 624f
                  mulhu        t6, s3, s0
                  csrrci       a0, 0x340, 8
                  c.lui        t3, 4
                  remu         a2, a0, t2
                  and          s9, a4, a6
                  or           s7, sp, s11
                  c.lui        s5, 24
                  csrrc        a3, 0x340, a3
                  divu         s2, s11, t6
                  c.mv         a1, t3
                  auipc        a3, 732614
                  xori         s4, t0, 1799
624:              c.subw       a2, a5
                  fence
                  csrrwi       s9, 0x340, 3
                  c.or         a5, a4
                  blt          a1, s1, 629f
629:              andi         t6, s3, -520
                  sub          t6, a5, s6
                  srl          s7, t2, t2
                  fence
                  mulhu        t6, s10, s2
                  mul          s7, t0, zero
                  sra          a1, sp, t2
                  blt          s7, s7, 643f
                  add          a0, s1, s9
                  csrrc        a3, 0x340, s9
                  and          s0, tp, a1
                  c.addi       s5, 9
                  slti         s9, a6, 1532
                  divw         t1, t5, ra
643:              divuw        zero, t3, s0
                  sltiu        s11, s6, 1721
                  c.addi4spn   a3, sp, 352
                  c.addi16sp   sp, -16
                  c.subw       a1, a0
                  c.nop
                  c.srli       s0, 3
                  srl          tp, s7, s6
                  c.xor        a1, a4
                  c.addi       a2, 26
                  c.xor        a1, s0
                  sltiu        s8, s9, -1522
                  c.addi16sp   sp, 320
                  c.addi4spn   a1, sp, 128
                  csrrw        s4, 0x340, a0
                  c.and        s1, a0
                  c.li         s5, -1
                  srlw         a3, gp, a4
                  c.andi       s0, -1
                  bne          s6, s9, 666f
                  srli         a5, s10, 12
                  csrrci       s10, 0x340, 0
                  beq          t1, ra, 680f
666:              mulh         s9, a1, gp
                  sraiw        t0, s9, 4
                  c.subw       a1, s0
                  sra          s2, s7, s5
                  remuw        t6, t3, a3
                  c.addi       ra, -1
                  csrrw        ra, 0x340, t2
                  csrrs        t3, 0x340, a0
                  c.and        a5, a3
                  subw         zero, a4, zero
                  srli         a1, s5, 21
                  sraw         t6, tp, a5
                  slti         t3, s10, -1305
                  c.or         a1, a5
680:              c.bnez       a5, 691f
                  csrrwi       t6, 0x340, 31
                  c.addi       s0, 31
                  mulhu        a0, s2, tp
                  sll          s9, a0, t4
                  csrrs        tp, 0x340, s11
                  c.addiw      a7, -1
                  c.or         a4, s1
                  c.srai       a4, 29
                  c.nop
                  c.addi16sp   sp, -16
691:              c.subw       s1, a0
                  sltiu        tp, t4, 354
                  addiw        s2, a5, -1112
                  divw         a4, tp, t4
                  c.or         a4, s0
                  c.addi16sp   sp, -16
                  c.slli       t0, 14
                  csrrwi       a5, 0x340, 1
                  subw         s8, t6, t2
                  nop
                  csrrci       s0, 0x340, 19
                  slli         s0, s10, 62
                  bgeu         s7, t2, 720f
                  c.andi       s1, -1
                  c.and        a3, a5
                  c.addi       a3, -1
                  sltu         t4, zero, a3
                  csrrsi       s4, 0x340, 17
                  c.nop
                  mulhu        a6, s2, t2
                  addw         s11, tp, tp
                  csrrs        s9, 0x340, a6
                  and          a7, a5, s6
                  beq          t0, s6, 727f
                  or           zero, s9, s10
                  sra          t0, t4, a2
                  c.mv         t1, a1
                  or           t6, a4, a0
                  bgeu         gp, a5, 732f
720:              csrrc        gp, 0x340, t3
                  bge          a0, s3, 729f
                  beq          s6, t5, 732f
                  add          a0, a2, s2
                  csrrw        gp, 0x340, s9
                  and          t2, s9, t5
                  mulhsu       s0, a3, gp
727:              bltu         ra, s8, 729f
                  xori         a6, s11, 777
729:              addi         t6, a7, 1528
                  div          a2, a2, s2
                  c.slli       a1, 1
732:              c.or         s0, a5
                  sltiu        t6, a2, -637
                  ld           s10, 8(s3)
                  fence
                  addi         s3, s3, 40
                  c.srli       a4, 3
                  c.slli       s1, 31
1101:             addi x17, x26, 0
1101:             c.jalr x17
sub_2:            srli         zero, a6, 6
                  addi         s3, s3, -48
                  sd           s10, 8(s3)
                  srl          gp, t5, a5
                  c.addi4spn   a4, sp, 1008
                  la           s2, region_0+180 #start load_store_instr_stream_1
                  la           t3, region_0+1769 #start load_store_instr_stream_0
                  lb           s9, -117(s2)
                  lbu          s0, 70(t3)
                  la           a0, region_0+256 #start load_store_instr_stream_2
                  lb           t1, 88(t3)
                  sb           s5, 15(s2)
                  sh           t5, -124(s2)
                  lhu          t0, 170(s2)
                  lbu          t6, -44(t3)
                  sw           s3, -645(t3)
                  sb           a7, -656(t3)
                  sh           s0, -242(a0)
                  sb           a7, -113(s2)
                  lw           gp, 240(s2)
                  sh           tp, -1523(t3)
                  sb           s9, -31(s2)
                  lb           s10, -69(a0)
                  lb           s0, -63(s2)
                  lb           s11, 105(s2)
                  sb           t6, 123(a0)
                  lb           sp, -1342(t3)
                  lbu          a4, 145(a0)
                  lb           s7, -158(s2) #end load_store_instr_stream_1
                  lbu          zero, -1491(t3)
                  lhu          zero, 198(a0) #end load_store_instr_stream_2
                  lbu          a2, -1355(t3) #end load_store_instr_stream_0
sub_2_2:          jal          s10, 15f
0:                jal          t1, 7f
1:                jal          ra, 3f
2:                c.j          18f
3:                c.j          2b
4:                jal          ra, 26f
5:                jal          a1, 19f
6:                jal          ra, 0b
7:                c.j          10f
8:                c.j          14f
9:                jal          ra, 20f
10:               jal          ra, 16f
11:               jal          ra, 21f
12:               jal          t6, 6b
13:               c.j          5b
14:               c.j          22f
15:               c.j          11b
16:               c.j          1b
17:               jal          ra, 12b
18:               jal          t0, 25f
19:               jal          ra, 24f
20:               jal          ra, 23f
21:               jal          t3, 13b
22:               c.j          9b
23:               c.j          17b
24:               jal          t1, 8b
25:               c.j          4b
26:               .4byte 0x00100073 # ebreak
                  la           t4, region_1+876 #start riscv_load_store_rand_instr_stream_0
                  c.nop
                  sraw         s4, s2, s11
                  sh           a3, 22(t4)
                  andi         ra, a3, -1067
                  lbu          sp, -185(t4)
                  lbu          tp, -77(t4)
                  divu         s4, sp, t3
                  sh           t4, 184(t4)
                  ori          a1, s4, -154
                  lbu          s10, 106(t4)
                  c.li         t1, 5
                  slli         s5, s5, 7
                  sltiu        t3, tp, 711
                  addiw        a5, a6, -980
                  divuw        gp, a4, s9
                  csrrw        t1, 0x340, a4
                  lbu          a0, -151(t4)
                  lb           a4, -151(t4)
                  divu         a5, a2, s8
                  slti         s4, t6, 1478
                  remw         tp, a7, t1
                  xori         a3, a0, 230
                  ori          ra, s8, -1132
                  andi         a6, t2, 21
                  srli         s0, ra, 15
                  lb           a7, -173(t4)
                  c.nop
                  csrrs        s11, 0x340, ra
                  or           t2, t1, s7
                  ori          s5, t3, 225
                  addiw        s7, sp, 1132
                  and          a6, t3, t5
                  c.sub        a2, a3
                  lb           s8, -17(t4)
                  lb           a4, -225(t4)
                  remu         a4, ra, t2
                  srliw        tp, t6, 10
                  sb           a0, 243(t4)
                  c.add        sp, s4
                  sltu         t3, t4, s7
                  lb           a2, 153(t4)
                  lbu          a4, 193(t4)
                  sb           zero, 47(t4) #end riscv_load_store_rand_instr_stream_0
                  addi         a1, zero, 10 #init loop 0 counter
                  or           s10, s11, gp
                  c.li         t4, 30
                  addi         zero, zero, 0 #init loop 0 limit
                  xor          s10, s3, a7
sub_2_8_0_t:      c.addi       a0, -1
                  c.nop
                  sraw         gp, t1, s5
                  addi         a1, a1, -10 #update loop 0 counter
                  .4byte 0x00100073 # ebreak
                  slliw        s4, t5, 8
                  mul          t0, s8, a5
                  csrrc        gp, 0x340, s8
                  sllw         s9, s9, s6
                  slliw        t1, zero, 28
                  divu         s9, t3, a3
                  mulhsu       t6, t1, a0
                  and          s1, a3, tp
                  sllw         s8, t1, t5
                  srliw        a6, s4, 26
                  addiw        ra, t2, -253
                  rem          t4, ra, s5
                  subw         tp, a2, t5
                  mulh         a3, t6, s5
                  c.addw       a5, s1
                  sll          a2, a5, t4
                  remu         tp, a6, s8
                  c.beqz       a1, sub_2_8_0_t #branch for loop 0
                  slti         s2, a5, 2022
sub_2_3:          jal          s10, 11f
0:                jal          ra, 4f
1:                jal          t1, 2f
2:                jal          s0, 12f
3:                c.j          5f
4:                c.j          8f
5:                jal          sp, 9f
6:                c.j          0b
7:                c.j          10f
8:                jal          t0, 3b
9:                c.j          7b
10:               c.j          1b
11:               jal          t1, 6b
12:               srli         s0, t3, 11
                  la           a1, region_1+1153 #start riscv_hazard_instr_stream_0
                  c.subw       a5, s1
                  remu         t0, a5, s1
                  divu         s1, s1, t2
                  srl          t2, s5, t0
                  c.mv         a0, a5
                  addi         a5, t2, 1455
                  c.nop
                  sb           t0, 223(a1)
                  srlw         a0, t0, a0
                  csrrs        a5, 0x340, t2
                  lw           s1, -37(a1)
                  lbu          a0, -95(a1)
                  sw           s5, -185(a1)
                  auipc        a0, 350228
                  lb           s5, -37(a1)
                  sraw         t0, s5, a5
                  lbu          t2, -185(a1)
                  lui          s1, 968293
                  lbu          s5, 240(a1)
                  xor          s1, t0, t2
                  lb           a5, -102(a1)
                  slliw        t0, s5, 20
                  ori          a0, a0, 1909
                  and          t2, a0, t0
                  csrrsi       s5, 0x340, 8
                  c.srli       a0, 6
                  lb           t0, 108(a1)
                  lbu          a0, 70(a1)
                  lbu          a0, -46(a1) #end riscv_hazard_instr_stream_0
                  la           sp, region_1+644 #start riscv_load_store_hazard_instr_stream_0
                  sb           s1, -35(sp)
                  c.srai       a4, 11
                  lb           t0, -35(sp)
                  add          s0, gp, t2
                  lbu          a7, 31(sp)
                  lbu          s9, 31(sp)
                  lbu          a5, 31(sp)
                  csrrs        tp, 0x340, zero
                  and          t2, a7, s3
                  lui          a0, 581132
                  sb           gp, 7(sp)
                  c.addi       s7, 26
                  sb           s1, -49(sp)
                  lb           t4, -49(sp)
                  lb           s4, -49(sp)
                  mulw         a2, a5, s11
                  lbu          s7, 1(sp)
                  sb           t5, -6(sp) #end riscv_load_store_hazard_instr_stream_0
                  la           s1, region_0+1413 #start riscv_load_store_rand_instr_stream_1
                  lbu          s10, -71(s1)
                  lbu          a5, 158(s1)
                  sb           s7, 6(s1)
                  sb           a7, -212(s1)
                  c.lui        t4, 26
                  lbu          s4, 168(s1)
                  sb           s3, -2(s1)
                  sllw         zero, t4, gp
                  div          gp, s2, a4
                  lbu          ra, -184(s1)
                  sh           s5, 233(s1)
                  lb           t2, 196(s1)
                  c.or         a2, a5
                  lb           t0, 46(s1)
                  sb           a3, 128(s1)
                  c.slli       tp, 26
                  lb           zero, -40(s1)
                  lbu          a7, 199(s1)
                  c.subw       a5, a0
                  sd           sp, -69(s1)
                  slt          s4, s11, t5
                  csrrci       sp, 0x340, 19
                  c.li         t6, -1
                  c.andi       a3, -1
                  csrrwi       s8, 0x340, 19
                  addi         a5, t3, -1688
                  sraw         s7, gp, t5
                  lb           a7, -25(s1)
                  lbu          s5, -10(s1)
                  sb           sp, -252(s1)
                  csrrci       t2, 0x340, 7
                  srlw         s4, zero, t5
                  lh           t2, -63(s1) #end riscv_load_store_rand_instr_stream_1
                  la           a4, region_0+1525 #start load_store_instr_stream_1
                  sb           s11, -16(a4)
                  lbu          zero, -7(a4)
                  la           t6, region_1+38 #start load_store_instr_stream_0
                  lb           ra, -1(t6)
                  lb           sp, -1(t6)
                  sb           s10, -62(a4)
                  sb           ra, -38(a4)
                  lbu          a5, -32(a4)
                  lh           a7, -14(t6)
                  lh           zero, -8(t6)
                  lb           a0, 7(t6)
                  lb           gp, -13(a4)
                  lb           a7, -3(t6)
                  ld           a2, -14(t6)
                  sb           s8, -2(a4) #end load_store_instr_stream_1
                  lbu          s8, -5(t6) #end load_store_instr_stream_0
                  la           sp, region_0+851 #start riscv_load_store_hazard_instr_stream_1
                  lbu          tp, 62(sp)
                  lbu          a1, 62(sp)
                  lbu          ra, 62(sp)
                  lb           s2, 42(sp)
                  lbu          s1, 42(sp)
                  sb           s2, 42(sp)
                  lb           s7, 42(sp)
                  srlw         s5, t1, s2
                  sh           a3, 35(sp)
                  lhu          s11, 35(sp)
                  sh           s3, 35(sp)
                  lhu          ra, 35(sp)
                  lbu          a6, 35(sp)
                  lhu          a5, 35(sp)
                  sh           s9, 35(sp)
                  lhu          s11, 35(sp) #end riscv_load_store_hazard_instr_stream_1
                  la           t4, region_1+1384 #start load_store_instr_stream_0
                  la           t6, region_0+1318 #start load_store_instr_stream_1
                  lbu          a3, -967(t4)
                  lb           t0, -670(t4)
                  sb           gp, -277(t6)
                  sh           t0, 258(t6)
                  lb           a5, -1079(t4)
                  lbu          s5, 25(t4)
                  sb           t0, -1061(t6)
                  sw           a2, -46(t6)
                  lhu          zero, -608(t6)
                  lb           s7, -571(t6)
                  lw           s1, -164(t4)
                  lb           gp, 227(t4)
                  sb           a4, -611(t6)
                  sb           s3, -1118(t6) #end load_store_instr_stream_1
                  ld           a5, 40(t4)
                  lbu          s9, 239(t4) #end load_store_instr_stream_0
                  la           a4, region_1+995 #start load_store_instr_stream_0
                  lh           a1, -5(a4)
                  la           s8, region_1+532 #start load_store_instr_stream_2
                  la           s5, region_1+910 #start load_store_instr_stream_1
                  sb           s10, 14(a4)
                  sb           s8, -533(s5)
                  lbu          s1, 47(s8)
                  lbu          s0, -2(a4)
                  lbu          a5, -214(s8)
                  lw           t1, -190(s5)
                  lbu          zero, -900(s5)
                  sh           a6, -7(a4)
                  sh           s3, 170(s8)
                  lbu          s4, 15(a4)
                  lhu          s9, -13(a4)
                  lbu          s7, -129(s5)
                  lbu          s10, -389(s5) #end load_store_instr_stream_1
                  lbu          a2, -149(s8)
                  sb           t4, -2(a4)
                  sb           a0, 95(s8)
                  sb           gp, 147(s8) #end load_store_instr_stream_2
                  lb           a3, -16(a4)
                  lb           s9, 3(a4)
                  lb           t2, 12(a4) #end load_store_instr_stream_0
                  la           t3, region_1+202 #start riscv_hazard_instr_stream_1
                  div          s9, a3, s9
                  c.srai       a3, 20
                  lhu          t0, 10(t3)
                  lbu          gp, -6(t3)
                  sllw         s4, s9, t4
                  csrrsi       s4, 0x340, 0
                  c.slli       s4, 25
                  lbu          s4, 6(t3)
                  ld           gp, -10(t3)
                  sub          s4, gp, s4
                  sh           t0, -4(t3)
                  subw         t4, s9, s4
                  mulhu        s4, gp, t0
                  lbu          a3, -6(t3)
                  sb           t0, -15(t3)
                  csrrc        t0, 0x340, a3
                  divw         s9, s4, a3
                  lb           s9, -1(t3)
                  subw         s9, t4, t0
                  sw           a3, -14(t3)
                  srli         s9, t4, 13
                  add          s9, a3, s9
                  sb           a3, -7(t3)
                  lbu          t0, -12(t3)
                  nop
                  sb           s4, -7(t3)
                  lw           a3, 10(t3)
                  sb           a3, 11(t3)
                  c.lui        t4, 16
                  lbu          s4, 5(t3)
                  addw         t0, s4, gp
                  slt          t0, t0, s9
                  c.mv         t0, t0
                  xor          s4, t4, s9
                  csrrwi       s9, 0x340, 2
                  lbu          t4, -14(t3) #end riscv_hazard_instr_stream_1
                  srliw        sp, s11, 15
                  bgeu         ra, s8, 16f
                  c.srai       a0, 15
                  mulhu        a1, tp, a4
                  c.addiw      t0, -1
                  mulh         gp, t4, a5
                  addi         s10, s2, 1899
                  blt          s0, a3, 9f
                  slli         t1, s6, 32
9:                rem          a2, t3, s1
                  srlw         a0, zero, a0
                  csrrsi       s7, 0x340, 12
                  c.srai       s1, 7
                  srli         a0, t3, 3
                  bge          s5, s1, 34f
                  sltu         t4, a3, t1
16:               addw         s10, s8, a1
                  nop
                  divw         tp, s2, s3
                  c.li         a4, 17
                  c.li         s9, 5
                  c.bnez       a4, 37f
                  csrrs        zero, 0x340, sp
                  auipc        ra, 839645
                  mulhu        s4, s8, gp
                  mulhsu       s8, t1, a6
                  sra          t0, s8, a6
                  andi         s11, a6, -360
                  c.xor        s0, a0
                  c.ebreak;c.nop;
                  csrrwi       a2, 0x340, 8
                  c.addw       a4, s1
                  fence.i
                  c.subw       a1, s0
34:               mulh         s0, t6, tp
                  fence
                  c.beqz       a2, 41f
37:               c.addi4spn   a3, sp, 656
                  div          zero, s9, t1
                  blt          ra, a2, 44f
                  divuw        tp, a5, t1
41:               c.addiw      t1, 2
                  c.ebreak;c.nop;
                  addw         a7, s0, t5
44:               c.beqz       a3, 59f
                  c.srai       a5, 29
                  divuw        a7, s0, a2
                  mul          a2, zero, s0
                  csrrwi       a6, 0x340, 10
                  csrrci       a2, 0x340, 0
                  nop
                  bltu         a5, a4, 71f
                  slt          s7, sp, t6
                  .4byte 0x00100073 # ebreak
                  ori          a1, a0, 508
                  srlw         a7, s9, s1
                  sltu         t3, s5, a1
                  c.addi16sp   sp, 16
                  mulhsu       a3, gp, t0
59:               mulh         a0, gp, ra
                  csrrci       s4, 0x340, 20
                  sll          s2, t2, t1
                  fence.i
                  divuw        s0, s3, s3
                  c.beqz       a2, 77f
                  .4byte 0x00100073 # ebreak
                  slti         a7, a3, 325
                  slliw        t1, t4, 10
                  c.or         s1, a2
                  srliw        sp, t0, 3
                  mul          a6, sp, t4
71:               c.addi4spn   a1, sp, 880
                  bne          s3, t6, 74f
                  or           a1, t6, s2
74:               c.addi       a1, 18
                  c.ebreak;c.nop;
                  remw         s10, t4, t6
77:               csrrc        a6, 0x340, t6
                  slliw        s7, a0, 9
                  slli         a2, t5, 61
                  sltiu        sp, tp, -1230
                  xor          t0, tp, s6
                  c.addw       a0, s1
                  c.addi       tp, 22
                  c.addi16sp   sp, -16
                  bltu         t5, t0, 105f
                  sub          s5, s1, a7
                  slti         a7, t6, -1719
                  fence.i
                  xori         s0, s11, -1185
                  c.srai       s1, 21
                  srliw        s7, s11, 19
                  fence
                  c.li         a3, -1
                  c.nop
                  sltu         s9, t6, a1
                  c.and        a2, a5
                  c.nop
                  c.slli       a6, 30
                  sllw         ra, ra, t2
                  divu         a0, a1, s4
                  slti         s4, sp, -110
                  c.srai       a0, 10
                  nop
                  c.mv         a7, a7
105:              beq          s0, s4, 113f
                  divuw        s9, s1, s11
                  csrrsi       s7, 0x340, 17
                  c.srli       a4, 30
                  srai         a2, t4, 61
                  addiw        t2, a3, 85
                  c.lui        s5, 23
                  mulw         a1, s6, a0
113:              remw         t4, t3, t6
                  auipc        zero, 674494
                  csrrs        s7, 0x340, s0
                  sllw         a1, s4, s4
                  csrrw        a0, 0x340, a1
                  ori          t4, s10, 1290
                  sra          a3, zero, a3
                  c.li         a2, 31
                  csrrw        s11, 0x340, s4
                  beq          a7, s11, 142f
                  mulhu        s9, a3, s11
                  csrrwi       s8, 0x340, 31
                  ori          zero, t2, 1543
                  c.and        a2, a3
                  c.lui        t1, 31
                  xor          a2, t5, s11
                  sraw         a2, t0, a2
                  c.add        s4, sp
                  fence
                  csrrc        gp, 0x340, a4
                  slli         s11, t5, 22
                  add          s4, s4, s6
                  and          s8, a1, a5
                  divw         a5, t4, a0
                  and          s9, a1, s3
                  c.subw       a0, a1
                  lui          s11, 270695
                  c.andi       a4, 2
                  xor          t0, a3, a2
142:              c.addw       a3, a2
                  sub          t1, sp, zero
                  divuw        s8, zero, s11
                  c.add        a1, t3
                  bltu         a5, a1, 165f
                  sll          a7, gp, a1
                  divuw        a6, t5, zero
                  slli         t4, zero, 27
                  mulhsu       a1, s8, a5
                  c.addi4spn   a1, sp, 128
                  srlw         a4, s6, t1
                  divu         a5, a4, a0
                  srl          s11, s5, ra
                  c.nop
                  bgeu         t4, s5, 157f
157:              ori          s0, a2, -1057
                  sra          a4, a6, a6
                  c.addi16sp   sp, 176
                  c.slli       tp, 4
                  c.xor        a2, s0
                  and          t0, tp, tp
                  and          a3, t4, t5
                  xor          a0, s11, a4
165:              divu         gp, s8, s8
                  csrrw        a0, 0x340, zero
                  mulw         a1, s5, a4
                  remw         zero, a2, a2
                  ori          ra, s11, -1740
                  csrrs        a2, 0x340, s10
                  csrrc        s5, 0x340, s1
                  c.and        a3, a5
                  xor          s2, a4, t1
                  slti         a5, ra, -845
                  beq          t4, a1, 195f
                  c.sub        a2, a4
                  c.sub        s0, a3
                  bne          a7, sp, 182f
                  sra          zero, s7, sp
                  divuw        s2, a3, zero
                  sraiw        s1, a6, 10
182:              fence.i
                  mul          s10, s7, s7
                  c.add        t4, s4
                  csrrs        a3, 0x340, a5
                  srl          gp, t0, a3
                  c.add        s8, a5
                  c.slli       t6, 10
                  fence
                  mulw         t1, a3, t2
                  beq          s9, t1, 198f
                  mulw         t2, s11, s8
                  mulw         s7, a6, a2
                  fence.i
195:              beq          t1, s7, 215f
                  sub          a6, tp, t0
                  mulhsu       t6, t6, t3
198:              slti         gp, t5, 1459
                  remw         s9, t0, s11
                  c.lui        s4, 9
                  divu         a4, gp, a0
                  csrrwi       t6, 0x340, 26
                  .4byte 0x00100073 # ebreak
                  bgeu         a6, a2, 205f
205:              xor          t2, s1, t0
                  or           t3, s9, s4
                  and          a7, t5, a0
                  bne          zero, tp, 224f
                  c.addiw      s4, -1
                  or           s10, s9, t5
                  mulhsu       tp, s3, a5
                  divu         gp, a0, s8
                  mulh         s9, a4, s6
                  remu         a1, t5, s3
215:              c.subw       s0, s0
                  xor          s11, s5, a7
                  c.srli       a4, 13
                  div          a2, s3, t1
                  csrrw        s2, 0x340, a2
                  mulh         a0, s1, a5
                  c.addi4spn   a2, sp, 784
                  addi         a4, tp, 1686
                  fence.i
224:              srai         zero, sp, 39
                  sraiw        zero, a2, 26
                  xori         a2, t6, 371
                  srli         s10, t3, 43
                  slt          s2, a7, a6
                  c.addi16sp   sp, -16
                  bge          sp, s8, 239f
                  sraiw        s10, t5, 2
                  mulw         a5, gp, s2
                  c.subw       a2, a1
                  addi         s1, s7, -296
                  sra          sp, a2, s9
                  mulh         a0, a1, t4
                  c.mv         s8, s11
                  sll          a1, s11, s4
239:              andi         s7, a5, -1634
                  sllw         s2, t0, gp
                  bgeu         s8, a1, 251f
                  slt          t2, s0, t0
                  addi         s4, s2, 824
                  csrrwi       s8, 0x340, 8
                  c.addi16sp   sp, 144
                  bltu         zero, t4, 250f
                  csrrs        s1, 0x340, gp
                  c.and        a0, a0
                  slliw        t3, t0, 8
250:              c.li         a5, -1
251:              c.bnez       a3, 265f
                  divw         s0, s0, s9
                  c.addi4spn   a3, sp, 720
                  c.addi4spn   a0, sp, 736
                  bne          t0, s6, 257f
                  mulhu        t3, a7, t3
257:              nop
                  mulh         s4, a3, a1
                  auipc        a6, 414491
                  slli         a7, t4, 0
                  sraw         s4, s1, s11
                  remw         a2, t5, s10
                  fence.i
                  mulhu        t3, sp, s11
265:              c.subw       a4, s0
                  csrrci       a4, 0x340, 0
                  c.beqz       a5, 272f
                  mul          a4, t4, s8
                  c.ebreak;c.nop;
                  andi         s11, s2, 386
                  csrrw        sp, 0x340, tp
272:              sltiu        a5, t6, -81
                  c.add        s9, s10
                  nop
                  blt          s11, s3, 285f
                  c.xor        s1, s0
                  blt          t5, gp, 293f
                  mulw         a3, sp, a1
                  sra          a3, t5, zero
                  or           a5, s6, zero
                  auipc        s5, 131676
                  csrrw        ra, 0x340, ra
                  srlw         a7, t4, s4
                  c.nop
285:              c.addiw      t1, 1
                  c.xor        a3, a3
                  c.srli       a5, 4
                  addiw        tp, t4, -1891
                  remw         a3, t4, t2
                  srl          s11, s7, a2
                  divu         t0, zero, s0
                  divuw        tp, tp, s6
293:              xori         s9, s4, -62
                  sltu         s1, t0, tp
                  c.addiw      sp, -1
                  mulhsu       ra, a0, t3
                  fence.i
                  c.li         t1, -1
                  slti         a5, s3, 1783
                  remw         s9, a3, zero
                  sll          t0, a4, t0
                  mul          t1, s1, a5
                  csrrsi       t6, 0x340, 14
                  c.lui        a2, 20
                  c.addw       a1, s0
                  c.lui        s2, 8
                  slti         ra, a6, -1329
                  c.and        a5, s0
                  c.addi       s7, 19
                  csrrci       gp, 0x340, 0
                  srai         a0, zero, 55
                  c.addi16sp   sp, 176
                  slli         t0, t5, 55
                  divuw        s7, s0, t6
                  bgeu         s8, a5, 333f
                  csrrwi       a1, 0x340, 27
                  c.or         a1, a0
                  lui          s9, 377173
                  c.andi       a3, 25
                  c.xor        a5, a5
                  sltiu        zero, t3, -1496
                  addw         t6, t6, s5
                  c.slli       s5, 18
                  slli         a7, s7, 60
                  c.addi4spn   s1, sp, 32
                  c.xor        a3, a1
                  xori         a5, a2, 579
                  c.srli       a1, 24
                  remw         tp, sp, s3
                  sll          a3, a6, gp
                  bne          s9, t0, 351f
                  mulhu        s9, a0, a2
333:              c.andi       a5, -1
                  sltiu        t4, s8, 1867
                  div          tp, sp, s10
                  add          s9, s8, s11
                  xor          s10, sp, s2
                  sraiw        t2, s10, 31
                  mul          s1, s8, ra
                  divuw        t4, s6, s10
                  xori         a7, s5, -1989
                  srli         s4, t1, 53
                  c.mv         t2, t4
                  mulhsu       a1, t1, a6
                  addiw        a0, a0, 734
                  addiw        a1, s11, 1096
                  sub          a1, s0, t2
                  c.bnez       a5, 363f
                  addi         s4, sp, 932
                  sltiu        a3, s10, -1642
351:              addw         s1, s1, a0
                  xori         s10, s11, 1287
                  c.andi       s1, -1
                  c.subw       a3, a2
                  div          t0, t1, t5
                  sltiu        s4, s2, -1208
                  srlw         s4, s8, s5
                  slti         gp, s7, -728
                  srli         t0, s6, 27
                  and          a7, t6, a3
                  c.sub        s0, a1
                  c.li         a1, 21
363:              divuw        s0, ra, zero
                  xori         s5, s11, -517
                  c.and        a3, a3
                  srli         s10, s3, 58
                  mulw         t0, sp, tp
                  ori          ra, ra, 1481
                  bgeu         s4, s0, 385f
                  srl          gp, sp, t3
                  c.li         sp, 3
                  c.subw       a4, a0
                  mulh         a7, a5, s1
                  csrrw        s1, 0x340, s9
                  c.srai       a1, 9
                  mul          s7, t3, s8
                  c.andi       a4, 8
                  sraw         gp, a0, a7
                  mulhsu       t1, ra, a7
                  srai         s8, s8, 28
                  c.beqz       a5, 383f
                  mulh         a2, s2, a2
383:              sllw         sp, t3, a2
                  c.addi4spn   a3, sp, 720
385:              csrrs        s8, 0x340, a1
                  slti         a7, a1, -66
                  c.addw       s0, a0
                  remu         zero, t3, zero
                  c.ebreak;c.nop;
                  sub          tp, t3, s10
                  c.add        t4, s3
                  addi         t2, t3, -1420
                  mulh         t1, s4, sp
                  mulhu        t2, s1, s6
                  c.and        s0, s1
                  addi         t4, sp, -159
                  csrrwi       s10, 0x340, 10
                  bltu         t5, a6, 400f
                  div          a5, a2, t1
400:              c.addi4spn   a2, sp, 544
                  c.add        t6, t1
                  c.lui        a1, 9
                  fence.i
                  c.mv         a2, s1
                  srl          s11, a3, t4
                  bgeu         a5, s11, 408f
                  bne          a7, tp, 408f
408:              slliw        s2, a2, 20
                  .4byte 0x00100073 # ebreak
                  c.addw       a1, a0
                  sltiu        tp, a6, 1492
                  remw         t3, a1, a5
                  srl          t0, t2, s5
                  c.ebreak;c.nop;
                  c.or         a5, s1
                  divu         a1, s1, sp
                  sltu         t6, t5, a3
                  bge          ra, gp, 431f
                  bltu         s6, t0, 423f
                  sll          t6, s10, a1
                  c.addi4spn   s0, sp, 128
                  slliw        a5, sp, 1
423:              remw         s1, s3, s5
                  slliw        a2, a2, 10
                  c.nop
                  xori         t4, t4, -1923
                  c.ebreak;c.nop;
                  csrrsi       s9, 0x340, 13
                  c.and        a4, s0
                  c.srli       a1, 2
431:              csrrci       a1, 0x340, 0
                  csrrci       s2, 0x340, 14
                  sllw         tp, tp, gp
                  .4byte 0x00100073 # ebreak
                  ori          a7, a7, 1045
                  c.or         a4, a5
                  auipc        a7, 543764
                  mulhu        t0, t4, a7
                  lui          t6, 625201
                  c.srai       a1, 17
                  bge          s11, t6, 460f
                  divw         a5, a3, s1
                  c.mv         tp, sp
                  c.and        a2, a4
                  lui          s7, 456477
                  sll          a2, tp, t3
                  bltu         s4, a1, 454f
                  csrrsi       a3, 0x340, 0
                  c.nop
                  slt          s10, s4, a0
                  c.add        s2, s3
                  addw         s1, s8, s5
                  c.slli       t1, 5
454:              csrrw        s9, 0x340, t1
                  divw         t2, t1, t6
                  sltu         zero, a2, a6
                  slt          t1, zero, s3
                  mulhsu       a4, s5, s9
                  subw         a5, t1, t3
460:              c.xor        s0, a3
                  remuw        a5, a4, t5
                  csrrc        a6, 0x340, t4
                  c.lui        a7, 24
                  csrrci       a2, 0x340, 0
                  mulhu        s5, s7, sp
                  csrrw        gp, 0x340, s8
                  srl          sp, s6, t0
                  c.add        a5, t3
                  .4byte 0x00100073 # ebreak
                  or           a6, t4, s10
                  c.addi16sp   sp, -16
                  rem          tp, t6, a7
                  csrrc        t6, 0x340, t3
                  mul          t0, s0, s11
                  fence
                  ori          t2, s1, 1905
                  csrrci       s7, 0x340, 0
                  c.addi16sp   sp, -16
                  and          s8, s0, a4
                  csrrci       t3, 0x340, 2
                  srai         s7, a1, 13
                  remuw        t0, s4, a6
                  sub          a6, s0, s2
                  blt          a5, a6, 504f
                  or           a0, s11, a2
                  sub          s5, t4, t4
                  slliw        sp, s9, 4
                  or           t0, s0, s7
                  slt          t4, a2, a7
                  addw         a5, s0, s7
                  sltiu        s5, s2, 54
                  c.addw       s0, a2
                  mulhu        sp, s7, s5
                  c.addi4spn   s0, sp, 656
                  slti         s7, s8, -977
                  csrrs        s8, 0x340, s11
                  divw         t2, s8, s6
                  srli         s10, a7, 45
                  divuw        a6, s7, tp
                  add          gp, a1, t2
                  c.addi       s0, -1
                  sra          s11, s8, a0
                  c.addiw      sp, -1
504:              sub          a5, t1, sp
                  remw         zero, zero, s0
                  mulw         s0, a7, a0
                  srliw        tp, s6, 15
                  auipc        s9, 854611
                  slti         a4, a3, -1976
                  addiw        a0, gp, -1240
                  remw         t4, a1, t4
                  ld           s10, 8(s3)
                  div          s1, s6, gp
                  c.addiw      s0, -1
                  srli         gp, s10, 41
                  addi         s3, s3, 48
                  fence.i
                  c.xor        a2, a4
                  or           a0, s1, a6
                  slli         a3, a7, 53
                  nop
                  csrrc        tp, 0x340, a1
866:              addi x7, x26, 1
866:              c.jr x7
sub_1:            srliw        a1, a3, 29
                  srli         s9, t0, 31
                  remu         s0, a3, s5
                  add          a7, s2, t3
                  csrrc        a4, 0x340, ra
                  mul          a0, a0, a1
                  addi         s3, s3, -128
                  sd           s10, 8(s3)
                  fence
                  la           s0, region_1+385 #start riscv_load_store_rand_instr_stream_17
                  lb           s8, 12(s0)
                  srai         tp, zero, 62
                  lh           s9, -7(s0)
                  c.mv         s8, ra
                  addw         t0, s8, s1
                  lbu          zero, -12(s0)
                  c.li         s4, -1
                  sd           t1, -9(s0)
                  c.and        a1, a0
                  sll          t0, t3, t0
                  sllw         a1, a6, a1
                  c.subw       a0, a0
                  lb           s2, -24(s0)
                  lbu          s4, 37(s0)
                  c.addiw      a4, -1
                  sb           s3, 20(s0)
                  fence.i
                  sb           s10, 18(s0)
                  add          a6, s1, a3
                  lbu          zero, 8(s0)
                  lhu          a0, -59(s0)
                  lbu          s11, -50(s0)
                  c.andi       a4, 25
                  add          t1, ra, t2
                  lb           a6, -28(s0)
                  c.ebreak;c.nop;
                  lbu          gp, -9(s0)
                  sb           s11, 30(s0)
                  lbu          t3, -52(s0)
                  lb           gp, 18(s0)
                  lh           s8, 55(s0)
                  sb           s1, -40(s0)
                  lb           s10, 7(s0)
                  sltiu        zero, a2, -1331
                  slliw        s9, t4, 1
                  lbu          s5, -34(s0)
                  auipc        a5, 51290
                  lb           s11, 40(s0)
                  sh           s10, -5(s0)
                  remu         s9, tp, tp
                  lbu          s4, 8(s0)
                  div          tp, t2, s2
                  lb           t4, -30(s0)
                  lhu          s5, -49(s0)
                  lb           zero, -30(s0)
                  lbu          s8, -35(s0) #end riscv_load_store_rand_instr_stream_17
                  la           sp, region_1+1780 #start riscv_load_store_rand_instr_stream_6
                  divuw        zero, t0, s2
                  lb           gp, -166(sp)
                  c.ebreak;c.nop;
                  sltiu        s7, s2, -1957
                  remw         s2, s5, zero
                  lb           s11, -863(sp)
                  addiw        t0, a7, -707
                  sb           a2, -1103(sp)
                  sb           s2, -1297(sp)
                  c.slli       t0, 3
                  sub          ra, s4, s2
                  c.nop
                  c.slli       ra, 11
                  csrrw        t0, 0x340, s4
                  slt          s2, ra, t3
                  or           t2, sp, s7
                  c.addw       s1, a0
                  sll          a0, t4, gp
                  divuw        tp, gp, t6
                  ori          t1, s6, 1257
                  c.addi       a2, 30
                  sh           a2, -302(sp)
                  sb           a3, -1087(sp)
                  sltu         s2, s3, zero
                  c.lui        a3, 7
                  addi         a4, s4, 1839
                  mulw         s4, a5, a2
                  sh           s6, -1736(sp)
                  lh           s10, -1366(sp)
                  csrrsi       s7, 0x340, 8
                  c.lui        tp, 20
                  auipc        s0, 512179
                  andi         t2, a4, -91
                  sh           zero, -1246(sp)
                  lb           a4, -1322(sp)
                  lbu          s4, -411(sp) #end riscv_load_store_rand_instr_stream_6
                  la           s10, region_0+1372 #start load_store_instr_stream_1
                  la           t3, region_1+862 #start load_store_instr_stream_0
                  sh           ra, -46(t3)
                  lh           s8, 542(s10)
                  lbu          a5, -37(t3)
                  lbu          t4, -63(s10)
                  lh           s11, -42(t3)
                  lbu          t2, -57(s10)
                  lb           a7, 581(s10)
                  sb           zero, -20(t3)
                  sb           s1, 8(t3)
                  sh           tp, -12(t3)
                  sb           s2, -1250(s10)
                  lb           a7, 37(t3)
                  lbu          s0, 348(s10)
                  lw           t2, 34(t3)
                  lb           tp, -717(s10) #end load_store_instr_stream_1
                  lh           t2, 16(t3) #end load_store_instr_stream_0
                  la           t1, region_0+1491 #start load_store_instr_stream_0
                  la           t3, region_0+54 #start load_store_instr_stream_1
                  la           t4, region_0+766 #start load_store_instr_stream_2
                  lb           a6, 9(t3)
                  lbu          a3, -249(t4)
                  la           s9, region_0+806 #start load_store_instr_stream_3
                  lbu          a0, -39(t1)
                  lbu          s1, -16(s9)
                  sh           s4, 140(t4)
                  lbu          a1, 13(s9)
                  lb           a1, -12(t3)
                  sb           s0, 12(t3)
                  sh           s0, -25(t1)
                  la           s0, region_0+1235 #start load_store_instr_stream_4
                  lh           t2, 6(t3)
                  sb           s5, -11(s9)
                  lbu          s7, -171(t4)
                  lb           s2, -26(s0)
                  lbu          ra, -60(t1)
                  sb           s8, -170(t4)
                  sh           t4, 3(s0)
                  ld           s5, 29(t1)
                  lhu          a0, -212(t4)
                  lbu          ra, 0(t3)
                  lh           a0, 13(s0)
                  ld           s4, -6(s9)
                  sb           s3, 32(s0)
                  lh           s5, -59(s0)
                  lhu          sp, 10(s9)
                  lhu          sp, -10(t3)
                  lb           t0, 33(t1)
                  sh           a2, -29(s0) #end load_store_instr_stream_4
                  lbu          zero, 223(t4)
                  sh           sp, -128(t4) #end load_store_instr_stream_2
                  lhu          ra, -63(t1)
                  sb           a3, 1(s9) #end load_store_instr_stream_3
                  lb           t0, -1(t3) #end load_store_instr_stream_1
                  lw           t0, 13(t1) #end load_store_instr_stream_0
                  la           a1, region_0+1535 #start riscv_load_store_hazard_instr_stream_7
                  mul          t0, s10, tp
                  lhu          tp, -657(a1)
                  lb           t0, -990(a1)
                  lbu          sp, -714(a1)
                  sb           t6, -90(a1)
                  lb           a5, -90(a1)
                  c.addi4spn   s0, sp, 176
                  lhu          ra, -401(a1)
                  lh           tp, -401(a1)
                  ori          a5, t5, 1003
                  sb           a2, 426(a1)
                  sh           s2, -1451(a1)
                  sb           a7, -1451(a1)
                  sb           gp, -1451(a1)
                  sh           tp, -135(a1)
                  lbu          t4, -1320(a1)
                  lwu          s2, -1063(a1)
                  lwu          tp, -1063(a1)
                  csrrwi       a4, 0x340, 9
                  lbu          s8, -1185(a1)
                  sb           s7, 234(a1) #end riscv_load_store_hazard_instr_stream_7
                  la           a2, region_0+19 #start load_store_instr_stream_1
                  lh           a0, -9(a2)
                  lbu          s1, 4(a2)
                  la           t3, region_1+118 #start load_store_instr_stream_0
                  lbu          s9, -15(a2)
                  sb           tp, 205(t3)
                  lbu          zero, 10(a2)
                  lbu          s0, 0(a2)
                  sb           s3, -103(t3)
                  lhu          s1, 26(t3)
                  lhu          a0, 248(t3)
                  sb           zero, 14(a2)
                  lh           s11, 32(t3)
                  lw           s11, -7(a2)
                  lbu          t0, 19(t3)
                  lbu          t4, -51(t3)
                  lbu          tp, 187(t3)
                  sw           a7, 222(t3)
                  lbu          s9, 16(a2) #end load_store_instr_stream_1
                  lbu          zero, 22(t3) #end load_store_instr_stream_0
                  addi         sp, zero, -8 #init loop 1 counter
                  mulhu        a6, s11, a6
                  xori         ra, tp, 1862
                  mulw         s7, t1, t2
                  slti         s5, s11, 1863
                  addi         s1, zero, 13 #init loop 1 limit
sub_1_73_1_t:     nop
                  srli         t1, a4, 54
                  mulh         t2, s3, a1
                  addi         sp, sp, 7 #update loop 1 counter
                  mulhu        a5, s10, a4
                  addi         a1, zero, -8 #init loop 0 counter
                  c.mv         tp, a5
                  c.ebreak;c.nop;
                  csrrwi       s9, 0x340, 20
                  auipc        t6, 163931
                  slti         s11, s0, -1684
                  remw         s2, sp, gp
                  addi         zero, zero, 0 #init loop 0 limit
                  csrrs        s5, 0x340, a1
                  nop
                  c.or         a3, a3
                  c.subw       a0, a3
sub_1_73_0_t:     mulw         ra, a0, zero
                  c.and        a0, a5
                  addi         a1, a1, 8 #update loop 0 counter
                  c.xor        a4, s1
                  sltu         a7, a2, a0
                  c.bnez       a1, sub_1_73_0_t #branch for loop 0
                  xori         a0, s7, -259
                  beq          sp, s1, sub_1_73_1_t #branch for loop 1
                  and          a4, a2, t6
                  la           a7, region_1+192 #start riscv_load_store_hazard_instr_stream_5
                  nop
                  lbu          s11, 5(a7)
                  lb           s4, 5(a7)
                  lb           gp, 5(a7)
                  lb           s8, 5(a7)
                  sra          t3, t6, ra
                  lbu          s2, 5(a7)
                  sltiu        s7, s9, 252
                  sb           s7, 5(a7)
                  lb           s0, 5(a7)
                  slti         s4, s2, -863
                  lb           a1, 5(a7)
                  sb           a1, 5(a7)
                  lbu          a0, 5(a7)
                  mulw         s4, t3, zero
                  lbu          t0, 5(a7) #end riscv_load_store_hazard_instr_stream_5
                  la           a7, region_0+1953 #start riscv_load_store_hazard_instr_stream_0
                  lbu          s7, 2(a7)
                  c.addiw      t0, 21
                  sb           s0, 2(a7)
                  sb           t2, 2(a7)
                  lb           s2, 2(a7)
                  addiw        zero, a5, 664
                  sb           a4, 2(a7)
                  sb           s2, 2(a7)
                  csrrc        a2, 0x340, s11
                  lb           s9, 2(a7)
                  sb           s2, 2(a7)
                  lb           sp, 2(a7)
                  lbu          zero, 2(a7)
                  remu         s1, tp, s4
                  lbu          s2, 2(a7)
                  lb           s7, 2(a7) #end riscv_load_store_hazard_instr_stream_0
                  la           a3, region_0+1267 #start load_store_instr_stream_0
                  la           t2, region_1+443 #start load_store_instr_stream_1
                  lb           a1, 7(a3)
                  sb           sp, 347(t2)
                  lb           s0, -238(t2)
                  lb           s11, 6(a3)
                  lb           s7, 2(a3)
                  ld           a2, 805(t2)
                  lbu          s5, -10(a3)
                  sh           s11, 583(t2)
                  lbu          a6, 15(a3)
                  sh           ra, 13(a3)
                  sb           t2, 740(t2) #end load_store_instr_stream_1
                  sh           a7, 9(a3)
                  lbu          s10, -6(a3) #end load_store_instr_stream_0
                  la           s7, region_1+38 #start load_store_instr_stream_0
                  la           sp, region_1+104 #start load_store_instr_stream_1
                  sb           sp, 1503(sp)
                  lbu          a0, 37(s7)
                  ld           a4, 1712(sp)
                  lb           tp, -15(s7)
                  lbu          ra, 1749(sp)
                  lh           a4, -4(s7)
                  lw           a6, 54(s7)
                  lbu          gp, 27(s7)
                  lhu          a2, -36(s7)
                  lh           t2, 1322(sp)
                  lbu          t2, 1693(sp)
                  sb           t0, 39(s7)
                  sh           tp, 818(sp) #end load_store_instr_stream_1
                  lb           s4, 57(s7)
                  sb           t6, 57(s7) #end load_store_instr_stream_0
                  addi         t0, zero, -3 #init loop 1 counter
                  csrrci       a1, 0x340, 0
                  sllw         a1, a4, gp
                  addi         a0, zero, 16 #init loop 1 limit
                  rem          a6, zero, sp
                  slti         t1, s2, -1879
sub_1_83_1_t:     c.li         a2, 22
                  addi         t0, t0, 1 #update loop 1 counter
                  addi         s11, zero, -5 #init loop 0 counter
                  c.nop
                  addi         t4, zero, -15 #init loop 0 limit
                  sra          tp, t6, a3
sub_1_83_0_t:     c.andi       s1, -1
                  c.addi       s1, -1
                  addi         s11, s11, -10 #update loop 0 counter
                  beq          s11, t4, sub_1_83_0_t #branch for loop 0
                  add          a3, s2, t2
                  subw         a2, s5, s0
                  bltu         t0, a0, sub_1_83_1_t #branch for loop 1
                  xori         a1, a6, 1694
                  la           s1, region_1+141 #start riscv_load_store_hazard_instr_stream_9
                  lbu          t3, 56(s1)
                  sb           a5, 20(s1)
                  sb           sp, -22(s1)
                  lbu          t1, -22(s1)
                  lbu          s10, -22(s1)
                  lbu          a2, -22(s1)
                  c.addi       s2, -1
                  sb           s2, -22(s1)
                  lb           s4, -22(s1)
                  .4byte 0x00100073 # ebreak
                  sra          s5, a3, gp
                  lhu          t6, -43(s1)
                  sb           a1, 10(s1)
                  lbu          a2, 10(s1)
                  lb           a3, 10(s1)
                  c.lui        a6, 20
                  remw         t2, s1, sp
                  sb           sp, 10(s1)
                  sb           t6, 42(s1)
                  lbu          tp, -26(s1)
                  sb           ra, -60(s1)
                  lh           t2, -63(s1) #end riscv_load_store_hazard_instr_stream_9
                  la           a7, region_0+970 #start load_store_instr_stream_0
                  la           a3, region_1+665 #start load_store_instr_stream_1
                  lb           zero, -95(a7)
                  lb           s10, -51(a3)
                  lw           t0, 474(a7)
                  lbu          t4, 36(a3)
                  sb           s3, 9(a3)
                  lb           s10, -596(a7)
                  lh           ra, -704(a7)
                  lb           zero, 4(a3)
                  lb           t1, 473(a7)
                  sb           s4, -10(a3)
                  sb           s1, -59(a3)
                  sb           a2, 183(a7)
                  lbu          s10, -33(a3)
                  lbu          tp, -60(a3) #end load_store_instr_stream_1
                  lwu          a4, 382(a7)
                  lb           tp, 559(a7) #end load_store_instr_stream_0
                  addi         t4, zero, -2 #init loop 0 counter
                  c.nop
                  remw         a0, a7, s10
                  remu         a2, a2, a6
                  c.ebreak;c.nop;
                  c.or         a1, a0
                  addi         a0, t1, 579
                  c.ebreak;c.nop;
                  remu         s7, a6, s4
                  divu         s9, s11, t1
                  mulw         sp, s10, ra
                  slt          s0, gp, t2
                  c.addw       a3, s1
                  addi         s1, zero, 19 #init loop 0 limit
                  xori         a0, t0, 287
                  divw         t0, s11, s6
                  subw         t6, tp, s5
sub_1_82_0_t:     addi         s11, a1, 636
                  and          a1, ra, zero
                  addi         t4, t4, 7 #update loop 0 counter
                  c.nop
                  remu         a5, t6, t5
                  addiw        s7, zero, -1632
                  c.addi16sp   sp, -16
                  csrrsi       tp, 0x340, 0
                  csrrsi       s5, 0x340, 0
                  beq          t4, s1, sub_1_82_0_t #branch for loop 0
                  c.slli       t1, 17
                  la           sp, region_1+1933 #start riscv_load_store_hazard_instr_stream_4
                  lw           a0, 15(sp)
                  csrrwi       s10, 0x340, 26
                  lhu          tp, 15(sp)
                  .4byte 0x00100073 # ebreak
                  lbu          s9, 15(sp)
                  and          tp, s3, s6
                  lhu          s0, 15(sp)
                  lw           t4, 15(sp)
                  c.srai       a1, 22
                  subw         s8, s1, t6
                  lb           t2, 15(sp)
                  lh           t6, 15(sp)
                  lb           t6, -24(sp)
                  lbu          gp, -24(sp)
                  and          t1, s8, s7
                  lb           a1, -24(sp)
                  lbu          s9, -24(sp)
                  lbu          tp, -24(sp)
                  sb           tp, -24(sp)
                  sltu         a0, tp, s2
                  lb           a2, -24(sp)
                  sb           ra, -24(sp)
                  lbu          t1, -24(sp)
                  sb           s4, -24(sp)
                  sb           a4, -24(sp)
                  lbu          s0, -24(sp)
                  sb           zero, -24(sp) #end riscv_load_store_hazard_instr_stream_4
                  la           t0, region_1+284 #start load_store_instr_stream_1
                  la           sp, region_0+1612 #start load_store_instr_stream_0
                  lw           s11, 0(t0)
                  lbu          s11, 13(sp)
                  lbu          a0, 15(sp)
                  lh           a2, 10(t0)
                  lb           s9, 11(t0)
                  lb           s10, -49(sp)
                  lbu          t1, 57(sp)
                  sd           gp, -4(sp)
                  sw           t6, -8(t0)
                  lbu          tp, 15(t0)
                  sb           gp, -61(sp)
                  lb           s9, 15(t0) #end load_store_instr_stream_1
                  lhu          t1, 46(sp)
                  sb           tp, 7(sp)
                  c.swsp       t3, 28(sp) #end load_store_instr_stream_0
                  la           s7, region_0+269 #start load_store_instr_stream_0
                  la           t4, region_1+1219 #start load_store_instr_stream_1
                  lbu          a7, -1104(t4)
                  lhu          ra, 737(t4)
                  lw           t0, -65(s7)
                  sh           a1, -349(t4)
                  lhu          s5, 205(t4)
                  sh           a3, 89(s7)
                  lbu          s10, 166(s7)
                  sd           t6, -125(s7)
                  lb           t6, 494(t4)
                  lbu          s8, -130(s7)
                  lhu          a2, -749(t4)
                  lh           s5, -183(s7)
                  sb           t0, 574(t4) #end load_store_instr_stream_1
                  lh           a0, -159(s7) #end load_store_instr_stream_0
                  addi         a5, zero, -3 #init loop 0 counter
                  csrrw        t2, 0x340, a4
                  nop
                  srai         s1, s0, 19
                  c.andi       s1, -1
                  addi         s10, zero, -11 #init loop 0 limit
                  c.ebreak;c.nop;
                  addw         a1, s4, s5
                  divw         s4, s9, a7
                  c.addi4spn   s0, sp, 304
                  c.and        a0, a0
                  fence
sub_1_84_0_t:     mul          s4, a5, s9
                  sra          a7, t6, s9
                  addi         a5, a5, -8 #update loop 0 counter
                  div          a0, s8, sp
                  sra          t0, t1, a6
                  sllw         t6, a7, s1
                  csrrsi       a2, 0x340, 0
                  remuw        s2, t2, a2
                  beq          a5, s10, sub_1_84_0_t #branch for loop 0
                  c.li         sp, 12
                  la           s2, region_0+1692 #start riscv_hazard_instr_stream_11
                  lbu          a4, 57(s2)
                  srliw        a4, a0, 7
                  sllw         a7, t3, a0
                  sb           a4, 208(s2)
                  addiw        a7, a0, -533
                  sraiw        a4, a2, 12
                  lbu          a0, -122(s2)
                  lbu          a4, 101(s2)
                  lbu          a7, 79(s2)
                  divuw        t6, t3, t6
                  sb           a4, 141(s2)
                  lb           a2, 131(s2)
                  lh           a2, -202(s2)
                  lbu          a4, 203(s2)
                  remu         t3, a2, a2
                  c.slli       t6, 27
                  sb           a0, 206(s2)
                  mul          a2, a0, a0
                  lb           a4, 56(s2)
                  and          a7, t3, a4
                  lwu          a4, 180(s2)
                  sltu         a0, t3, a2
                  sb           t3, 133(s2)
                  divuw        t3, a7, t3
                  slti         a4, t3, 109
                  srl          t6, t3, a0
                  lb           a2, 25(s2)
                  xori         t6, a7, 1623
                  lbu          a0, 23(s2)
                  lbu          a0, -59(s2)
                  lb           a4, 73(s2)
                  divw         a4, t6, a4
                  slt          a4, a2, a7
                  lbu          a2, -154(s2)
                  sb           a2, -77(s2)
                  c.ebreak;c.nop;
                  remuw        t6, a2, t6
                  lh           a0, -194(s2)
                  lbu          t6, 234(s2)
                  c.addiw      a0, -1
                  .4byte 0x00100073 # ebreak
                  srliw        a7, t6, 7
                  lbu          t6, 211(s2)
                  csrrci       a7, 0x340, 0
                  lbu          a0, -219(s2)
                  mul          a7, t3, a7
                  c.sub        a0, a4
                  lbu          a2, -3(s2)
                  lhu          a4, -166(s2)
                  lh           t3, 40(s2) #end riscv_hazard_instr_stream_11
                  la           s8, region_1+1987 #start riscv_load_store_hazard_instr_stream_11
                  lb           a2, -2(s8)
                  c.srai       a0, 2
                  lbu          a6, -2(s8)
                  lb           s7, -14(s8)
                  sb           sp, 6(s8)
                  lb           a7, -2(s8)
                  sb           t6, -2(s8)
                  sb           a6, 4(s8)
                  lb           s10, 4(s8)
                  remuw        s4, a5, sp
                  lbu          a4, -13(s8)
                  lb           s1, 11(s8)
                  lb           a1, -8(s8) #end riscv_load_store_hazard_instr_stream_11
                  la           a3, region_0+1828 #start riscv_load_store_rand_instr_stream_10
                  lbu          s9, -198(a3)
                  remu         a4, s9, zero
                  slt          s11, a2, t2
                  sltu         t6, t2, gp
                  lb           t4, -1737(a3)
                  divw         a0, ra, a3
                  lb           a6, -1418(a3)
                  lb           s10, -1731(a3)
                  xor          s1, t4, s11
                  lb           s7, -1665(a3)
                  srlw         a0, a3, s1
                  lb           gp, -649(a3)
                  sb           tp, -519(a3)
                  lbu          a5, -468(a3)
                  mulhsu       a2, t1, s1
                  lb           gp, -1810(a3)
                  sh           s8, -1382(a3)
                  slliw        a6, s2, 5
                  slti         s5, t6, 1778
                  lb           t2, -1806(a3)
                  c.subw       a4, a0
                  lb           ra, -1776(a3)
                  lbu          t6, -1147(a3)
                  sltu         s7, t1, tp
                  lh           s9, -1048(a3)
                  andi         t4, s8, 865
                  remuw        s8, a4, t5
                  c.or         s0, s0
                  c.mv         s11, s8
                  div          s9, ra, s6
                  csrrc        t4, 0x340, t4
                  lbu          s1, -1358(a3)
                  xori         s7, a5, 1062
                  sb           s1, -1569(a3)
                  lbu          s0, -438(a3)
                  sh           s7, -1738(a3) #end riscv_load_store_rand_instr_stream_10
                  addi         a5, zero, -5 #init loop 1 counter
                  c.sub        a4, a5
                  c.lui        s5, 5
                  addi         zero, zero, 0 #init loop 1 limit
                  srl          tp, a1, s5
sub_1_78_1_t:     c.sub        a4, s1
                  c.and        s0, a0
                  addi         a5, a5, 5 #update loop 1 counter
                  c.nop
                  addi         a2, zero, 4 #init loop 0 counter
                  addi         a0, zero, 4 #init loop 0 limit
                  csrrw        s7, 0x340, s5
                  csrrs        a7, 0x340, s9
                  xori         s5, s7, 186
sub_1_78_0_t:     remw         t4, zero, t1
                  remuw        t3, a1, s0
                  csrrw        a3, 0x340, s9
                  addi         a2, a2, -3 #update loop 0 counter
                  bgeu         a2, a0, sub_1_78_0_t #branch for loop 0
                  mulhsu       t6, s7, t6
                  c.bnez       a5, sub_1_78_1_t #branch for loop 1
                  c.ebreak;c.nop;
                  addi         t0, zero, 5 #init loop 0 counter
                  sltiu        s10, t0, 1003
                  slt          a6, ra, s2
                  c.mv         s7, sp
                  addi         t2, zero, 10 #init loop 0 limit
sub_1_76_0_t:     addiw        s2, t2, -1096
                  rem          a2, a2, s5
                  addi         t0, t0, 6 #update loop 0 counter
                  or           a0, zero, s11
                  fence.i
                  csrrci       s5, 0x340, 0
                  sra          a3, a4, t5
                  bltu         t0, t2, sub_1_76_0_t #branch for loop 0
                  .4byte 0x00100073 # ebreak
                  la           s11, region_0+1486 #start riscv_hazard_instr_stream_16
                  lbu          s0, 8(s11)
                  lb           s8, -11(s11)
                  sw           t4, 14(s11)
                  csrrs        a7, 0x340, t4
                  c.lui        s8, 21
                  addw         t2, t2, s8
                  lbu          t2, -7(s11)
                  lbu          s0, -16(s11)
                  c.lui        a7, 12
                  ld           t2, -14(s11)
                  xor          t6, t6, t4
                  subw         s0, s8, s0
                  sb           s0, 6(s11)
                  lbu          t6, -3(s11)
                  lb           s0, 4(s11)
                  lbu          t6, 13(s11)
                  srliw        s0, a7, 21
                  srl          t4, s8, a7
                  remu         a7, a7, s0
                  srliw        s0, a7, 10
                  sb           a7, 5(s11)
                  sll          s0, t6, s0
                  sb           t6, -5(s11)
                  lb           a7, -7(s11)
                  c.or         s0, s0
                  lbu          s0, 7(s11)
                  or           s0, s0, t2
                  lbu          t6, -2(s11)
                  lbu          t4, 13(s11)
                  sb           t4, -6(s11)
                  srlw         t2, t2, t6
                  slliw        s8, t6, 9
                  sh           s0, -12(s11)
                  c.and        s0, s0
                  sraiw        t4, t6, 9
                  lbu          s8, 16(s11)
                  remw         s8, t2, a7
                  lbu          t6, 3(s11)
                  sraw         s8, t2, s8
                  lbu          t4, -8(s11)
                  lbu          a7, 0(s11)
                  c.add        s0, t4
                  xor          t4, a7, s8
                  mulw         t4, s0, t6
                  lb           t2, -2(s11)
                  c.xor        s0, s0
                  lbu          s0, -4(s11)
                  c.addiw      a7, -1
                  c.and        s0, s0
                  mulhu        a7, t4, t4
                  lbu          t2, -12(s11)
                  sb           t2, -1(s11)
                  c.ebreak;c.nop;
                  sb           t6, 15(s11) #end riscv_hazard_instr_stream_16
sub_1_24:         jal          s10, 11f
0:                jal          s1, 13f
1:                jal          ra, 19f
2:                jal          ra, 20f
3:                jal          ra, 16f
4:                c.j          2b
5:                jal          ra, 4b
6:                jal          ra, 18f
7:                jal          ra, 14f
8:                c.j          0b
9:                jal          t6, 3b
10:               jal          ra, 9b
11:               c.j          10b
12:               jal          ra, 8b
13:               jal          t1, 5b
14:               c.j          17f
15:               jal          ra, 1b
16:               c.j          7b
17:               jal          a3, 15b
18:               c.j          12b
19:               jal          ra, 6b
20:               csrrs        s9, 0x340, s2
                  la           sp, region_0+232 #start riscv_hazard_instr_stream_9
                  lbu          s5, 589(sp)
                  sw           s5, 1452(sp)
                  csrrs        s11, 0x340, s2
                  sb           t0, 1709(sp)
                  lbu          t0, 496(sp)
                  sb           s5, 1088(sp)
                  lui          a1, 1045814
                  c.addw       a1, a1
                  srai         s2, t0, 11
                  lbu          a1, -23(sp)
                  sb           s2, 494(sp)
                  nop
                  lbu          a1, -79(sp)
                  lbu          t0, 1339(sp)
                  lb           s2, -97(sp)
                  rem          s2, s10, t0
                  lhu          a1, 1590(sp)
                  c.subw       a1, a1
                  or           s5, s2, s5
                  sltiu        t0, t0, -400
                  lh           s5, 1074(sp)
                  divuw        s2, a1, s10
                  lbu          a1, 975(sp)
                  csrrwi       s10, 0x340, 16
                  c.nop
                  sb           s2, 531(sp)
                  lb           s2, 614(sp)
                  lhu          s10, 1646(sp)
                  lb           t0, 889(sp)
                  lbu          s11, 939(sp)
                  lb           s2, 1180(sp)
                  lh           s2, 1558(sp)
                  sra          t0, s5, a1
                  lb           a1, 1713(sp) #end riscv_hazard_instr_stream_9
                  la           ra, region_1+964 #start riscv_hazard_instr_stream_17
                  lb           t4, -11(ra)
                  sb           s10, -7(ra)
                  lhu          s10, -12(ra)
                  c.or         a0, a0
                  c.mv         t1, a0
                  lb           t4, -1(ra)
                  csrrwi       t4, 0x340, 3
                  csrrci       s8, 0x340, 16
                  fence
                  sw           s8, -16(ra)
                  c.li         s10, 30
                  c.subw       a0, a0
                  lh           t4, -2(ra)
                  sh           t4, 8(ra)
                  or           a0, s2, s8
                  sh           s8, 16(ra)
                  c.li         s10, -1
                  remu         a0, s8, s2
                  sh           s2, -2(ra)
                  c.li         t1, 28
                  csrrw        s2, 0x340, a0
                  divuw        t4, t1, s8
                  lb           s10, -4(ra)
                  divu         s8, s8, s8
                  c.addi       t4, -1
                  lb           t4, 9(ra)
                  lb           s2, 10(ra)
                  sb           t1, 6(ra)
                  lbu          s8, 3(ra)
                  lb           a0, 1(ra)
                  c.sub        a0, a0
                  and          t4, a0, s10
                  sltiu        t4, s2, -1223
                  fence
                  fence
                  add          a0, t4, s2
                  sh           s10, 8(ra)
                  lh           t1, 16(ra)
                  lbu          s2, 1(ra)
                  divuw        a0, a0, t4
                  sh           s2, 16(ra)
                  sh           s2, -10(ra) #end riscv_hazard_instr_stream_17
                  la           sp, region_0+1861 #start riscv_load_store_hazard_instr_stream_8
                  sb           s10, 6(sp)
                  lb           s5, 6(sp)
                  lbu          s9, 6(sp)
                  sb           s9, 6(sp)
                  lbu          a5, 6(sp)
                  lb           s5, 6(sp)
                  sraiw        a4, s2, 12
                  lbu          t0, 6(sp)
                  lb           t0, 6(sp)
                  sb           t2, 6(sp)
                  slliw        s7, s5, 23
                  sb           ra, 6(sp)
                  c.nop
                  subw         tp, s4, gp
                  csrrci       a6, 0x340, 0
                  c.nop
                  lbu          s1, 6(sp)
                  lbu          a7, 6(sp)
                  fence.i
                  lbu          s2, 6(sp)
                  lb           t4, 6(sp)
                  lbu          t0, 6(sp) #end riscv_load_store_hazard_instr_stream_8
                  addi         a7, zero, 9 #init loop 1 counter
                  xor          a5, tp, a5
                  c.add        a3, s10
                  ori          zero, a3, 950
                  slliw        s7, s0, 17
                  div          a1, ra, zero
                  addi         gp, s8, -1152
                  and          tp, s4, zero
                  c.addi16sp   sp, -16
                  addi         a6, zero, 6 #init loop 1 limit
                  c.srli       s1, 16
sub_1_79_1_t:     c.li         sp, -1
                  sub          s7, s4, s1
                  mulhu        s2, tp, s5
                  addi         a7, a7, -5 #update loop 1 counter
                  c.addi       s9, -1
                  addi         s5, zero, 3 #init loop 0 counter
                  slliw        a4, t1, 23
                  addi         t4, zero, -12 #init loop 0 limit
sub_1_79_0_t:     and          s8, s5, tp
                  csrrci       t2, 0x340, 19
                  addi         s5, s5, -5 #update loop 0 counter
                  srai         zero, t3, 62
                  bne          s5, t4, sub_1_79_0_t #branch for loop 0
                  slt          zero, a4, ra
                  c.addiw      s11, -1
                  csrrc        a4, 0x340, a3
                  bgeu         a7, a6, sub_1_79_1_t #branch for loop 1
                  andi         s1, s0, 70
                  la           a6, region_1+778 #start load_store_instr_stream_1
                  la           s0, region_0+80 #start load_store_instr_stream_0
                  lb           t0, -161(a6)
                  lwu          t6, 1608(s0)
                  lbu          ra, -211(a6)
                  lb           t3, 687(s0)
                  lbu          s9, 205(a6)
                  lbu          s2, 1667(s0)
                  sw           s9, -238(a6)
                  sb           s8, -217(a6)
                  sb           sp, 828(s0)
                  sb           a2, 125(a6)
                  lhu          a5, 790(s0)
                  sw           a2, -250(a6)
                  sb           s7, 55(s0)
                  lh           s7, 102(a6)
                  lb           t0, -222(a6)
                  sw           a1, -10(a6) #end load_store_instr_stream_1
                  sb           t6, 281(s0)
                  sb           gp, 5(s0) #end load_store_instr_stream_0
sub_1_21:         jal          s10, 19f
0:                c.j          7f
1:                c.j          13f
2:                c.j          8f
3:                jal          ra, 15f
4:                c.j          25f
5:                c.j          18f
6:                c.j          22f
7:                jal          ra, 6b
8:                c.j          9f
9:                jal          ra, 11f
10:               jal          s10, 0b
11:               jal          t1, 16f
12:               c.j          3b
13:               jal          t1, 26f
14:               jal          t6, 10b
15:               jal          ra, 20f
16:               jal          ra, 24f
17:               c.j          12b
18:               jal          ra, 21f
19:               jal          ra, 2b
20:               c.j          23f
21:               jal          ra, 17b
22:               c.j          1b
23:               c.j          4b
24:               c.j          5b
25:               jal          s5, 14b
26:               c.addw       a0, a4
                  la           tp, region_0+1902 #start load_store_instr_stream_1
                  la           a5, region_1+135 #start load_store_instr_stream_0
                  lbu          s0, -14(a5)
                  lbu          a6, 96(tp)
                  lbu          t1, 86(tp)
                  lbu          s1, 8(a5)
                  lw           a4, 13(a5)
                  lb           s10, 65(tp)
                  lwu          t0, -62(tp)
                  sw           ra, 5(a5)
                  sw           s3, -86(tp)
                  sb           a4, -131(tp)
                  lbu          s5, -2(a5)
                  lhu          s2, 13(a5)
                  lbu          sp, 25(tp) #end load_store_instr_stream_1
                  lbu          a2, 2(a5) #end load_store_instr_stream_0
                  la           s9, region_1+1762 #start load_store_instr_stream_1
                  la           a0, region_1+93 #start load_store_instr_stream_0
                  la           a2, region_1+1736 #start load_store_instr_stream_3
                  la           a6, region_1+392 #start load_store_instr_stream_4
                  lbu          s1, -872(s9)
                  sb           ra, -1155(s9)
                  la           a4, region_1+694 #start load_store_instr_stream_2
                  lb           a7, -45(a4)
                  lhu          tp, 86(s9)
                  lb           a5, 0(a0)
                  lw           a7, 38(a4)
                  lbu          s1, 167(a6)
                  sd           a6, -16(a2)
                  lbu          s2, 189(a6)
                  sb           t0, 30(a0)
                  lbu          s5, 31(a4)
                  sb           a6, -10(a2)
                  lb           a3, 18(a6)
                  lb           t2, -592(s9)
                  lbu          t6, -5(a2)
                  sh           s10, -108(a6)
                  lhu          s0, -25(a0)
                  lb           sp, -1133(s9)
                  lhu          t6, -224(a6)
                  sb           s2, 55(a4)
                  sh           ra, -14(a2)
                  lb           s5, -17(a0)
                  c.ld         s0, 8(a2)
                  lhu          a5, 0(a2)
                  lh           s8, -32(a4)
                  sh           a2, 26(a6)
                  lhu          gp, -18(a4)
                  lb           t0, -47(a0)
                  sh           t0, 166(a6)
                  lbu          a3, -42(a4)
                  lb           zero, 177(a6)
                  lh           t0, -6(a2)
                  lb           a5, 3(a2) #end load_store_instr_stream_3
                  lbu          s7, -67(s9) #end load_store_instr_stream_1
                  lb           s1, -167(a6)
                  lb           a3, 3(a6) #end load_store_instr_stream_4
                  sb           a4, -43(a4) #end load_store_instr_stream_2
                  lh           gp, -55(a0) #end load_store_instr_stream_0
                  la           ra, region_1+1572 #start riscv_load_store_rand_instr_stream_14
                  c.sub        a4, a0
                  c.andi       s0, 23
                  sltiu        s1, gp, 902
                  srl          a1, s1, a7
                  csrrsi       a3, 0x340, 0
                  srlw         a1, sp, t3
                  div          a1, a5, s0
                  mul          s8, ra, s5
                  lb           s4, -3(ra)
                  slli         a7, a5, 17
                  fence
                  sll          s1, gp, gp
                  remuw        a3, s5, t3
                  lb           t2, 26(ra)
                  remu         s9, s2, a1
                  c.subw       s0, a4
                  lbu          s11, -25(ra)
                  or           t2, a0, zero
                  c.srli       s1, 3
                  c.addi4spn   s1, sp, 64
                  sb           tp, -35(ra)
                  xor          a0, s8, s0
                  mulh         a3, a7, s10
                  c.srli       a5, 28
                  lbu          t6, 35(ra)
                  add          a3, s0, s4
                  sb           t5, 38(ra)
                  c.li         a5, -1
                  csrrsi       s1, 0x340, 0
                  remu         t4, s7, zero
                  lb           zero, 50(ra)
                  c.addw       a5, a5
                  c.addi4spn   a3, sp, 752
                  srli         a5, a5, 24
                  c.slli       s7, 25
                  lbu          a4, -4(ra)
                  sllw         s11, a3, t0
                  lb           a5, -35(ra)
                  lhu          zero, 56(ra)
                  lb           s5, 19(ra) #end riscv_load_store_rand_instr_stream_14
                  la           s9, region_1+387 #start load_store_instr_stream_1
                  lbu          s8, -14(s9)
                  la           a4, region_1+1856 #start load_store_instr_stream_0
                  lb           sp, -12(a4)
                  lhu          a0, -6(a4)
                  sh           t3, 12(a4)
                  lbu          sp, 42(s9)
                  lb           gp, -32(s9)
                  sb           a1, 57(s9)
                  sh           t1, -2(a4)
                  ld           a1, -35(s9)
                  sb           t6, -6(s9) #end load_store_instr_stream_1
                  lbu          s10, 11(a4) #end load_store_instr_stream_0
                  la           t6, region_1+491 #start riscv_load_store_rand_instr_stream_2
                  fence
                  c.addiw      t2, 5
                  addiw        s2, a7, -1076
                  mulhu        s2, s1, sp
                  lb           t0, -100(t6)
                  lbu          s8, 28(t6)
                  lb           s2, 46(t6)
                  sh           a0, -115(t6)
                  sb           t5, -128(t6)
                  sb           a7, 28(t6)
                  sb           s0, -68(t6)
                  sb           s0, 240(t6)
                  sraiw        s2, t5, 31
                  lw           ra, 177(t6)
                  lhu          s1, 95(t6)
                  lb           ra, 14(t6)
                  sw           s10, 81(t6)
                  c.and        s0, a2
                  lbu          a0, 177(t6)
                  sb           s8, 28(t6)
                  sb           s9, -249(t6)
                  c.mv         a7, a6
                  sb           t0, 130(t6)
                  c.srli       a2, 30
                  lb           a6, 200(t6)
                  sh           a3, 55(t6)
                  lb           s2, 220(t6)
                  lh           a4, 67(t6)
                  c.sub        a2, a1
                  divuw        t3, ra, a6
                  addiw        ra, s1, -824
                  csrrwi       a6, 0x340, 13
                  lbu          s7, 70(t6)
                  lbu          t3, 231(t6)
                  sd           s10, -123(t6)
                  subw         a5, s11, t2
                  sb           a5, 8(t6) #end riscv_load_store_rand_instr_stream_2
                  la           a6, region_0+374 #start load_store_instr_stream_2
                  la           gp, region_0+719 #start load_store_instr_stream_1
                  la           t0, region_0+375 #start load_store_instr_stream_0
                  lbu          s11, -111(a6)
                  lbu          s11, -71(a6)
                  lb           t3, 51(a6)
                  lh           sp, 235(t0)
                  lb           a5, -209(a6)
                  lb           a5, 121(a6)
                  sb           ra, 42(gp)
                  lbu          a7, -132(a6)
                  sb           a4, 42(gp)
                  sb           s7, 6(t0)
                  sb           a0, 152(a6)
                  sh           t5, 27(gp)
                  lbu          a2, -253(t0)
                  lhu          a1, -57(gp)
                  lb           s5, -106(t0)
                  lhu          t3, -98(a6)
                  sb           gp, 60(gp)
                  sb           t3, 32(t0)
                  sh           s10, 244(a6)
                  lbu          a4, -250(a6) #end load_store_instr_stream_2
                  lbu          sp, 29(gp)
                  lbu          tp, 12(gp) #end load_store_instr_stream_1
                  lhu          s7, -57(t0) #end load_store_instr_stream_0
                  la           t2, region_0+1491 #start riscv_load_store_rand_instr_stream_13
                  c.andi       a4, 31
                  add          s2, s0, tp
                  srliw        t1, a5, 12
                  lb           gp, -29(t2)
                  sltu         a1, s1, zero
                  c.subw       a5, s0
                  csrrc        a7, 0x340, t4
                  sraiw        s5, a6, 3
                  c.slli       t6, 23
                  addi         t6, a4, -312
                  sh           gp, 25(t2)
                  sh           s6, -13(t2)
                  csrrsi       t4, 0x340, 0
                  lbu          t6, 40(t2)
                  c.li         s0, -1
                  lui          a4, 882935
                  c.sub        s1, s1
                  and          a1, t5, a3
                  sra          s9, a4, s10
                  lbu          t0, 43(t2)
                  c.and        s1, a3
                  csrrw        zero, 0x340, t5
                  lb           s1, 43(t2)
                  mulhu        a7, s5, s6
                  xor          s11, t3, s3
                  div          s8, a2, a2
                  remw         s10, a3, a3
                  lh           a5, 55(t2)
                  sll          s7, s6, s2
                  addiw        tp, t6, -1532
                  c.and        a4, a4
                  lhu          t0, -45(t2)
                  xor          a6, t2, s9
                  sd           tp, 45(t2)
                  remuw        t3, s9, s5
                  sra          gp, t5, a0
                  c.addi       ra, -1
                  lbu          s1, -64(t2)
                  sllw         a1, a0, a5
                  c.andi       a2, 29
                  lb           ra, 16(t2) #end riscv_load_store_rand_instr_stream_13
                  la           t4, region_0+1390 #start riscv_hazard_instr_stream_6
                  sb           s0, 11(t4)
                  lbu          a4, 7(t4)
                  slli         s0, s8, 57
                  slt          a2, a2, s0
                  fence.i
                  c.srai       s0, 12
                  sb           t2, -9(t4)
                  c.addiw      gp, 3
                  lbu          t2, -13(t4)
                  c.addw       a2, a2
                  c.ebreak;c.nop;
                  mulhsu       gp, s0, s8
                  c.or         a4, a4
                  sh           a2, 4(t4)
                  sb           a2, 2(t4)
                  srliw        s0, s0, 3
                  csrrc        t2, 0x340, t2
                  sb           t2, -5(t4)
                  lh           a2, 0(t4)
                  sra          t2, s0, t2
                  lbu          a2, 11(t4)
                  lb           s0, 5(t4)
                  mulhsu       a2, gp, s0
                  sb           a2, 8(t4)
                  addw         s0, s8, s8
                  addi         gp, s8, 1707
                  sll          s0, a2, s0
                  sub          gp, s8, gp
                  lh           a4, 6(t4)
                  lbu          s0, 15(t4)
                  lbu          a2, -13(t4)
                  lb           a2, 11(t4)
                  sltiu        gp, a2, 1215
                  c.srai       a4, 3
                  lbu          gp, -15(t4)
                  lb           a4, -8(t4)
                  sb           s8, 7(t4)
                  remu         a4, a2, a4
                  csrrc        a4, 0x340, a4
                  mulw         gp, t2, s0
                  sraw         s8, s0, s8
                  mulhu        s8, s8, s8
                  mulhu        gp, t2, gp
                  lbu          s8, 9(t4)
                  sb           a4, -11(t4)
                  mulh         a2, a2, gp
                  c.subw       a2, s0
                  mulw         t2, s0, s8
                  addi         s0, t2, -770
                  sb           a4, 8(t4)
                  lb           a4, -1(t4)
                  addi         gp, s0, 1300
                  sb           t2, 9(t4)
                  lb           s0, 1(t4)
                  lb           a2, 3(t4)
                  lb           a4, 7(t4)
                  lh           s8, -4(t4) #end riscv_hazard_instr_stream_6
sub_1_26:         jal          s10, 5f
0:                jal          t1, 9f
1:                c.j          0b
2:                c.j          3f
3:                jal          t1, 8f
4:                jal          ra, 10f
5:                jal          ra, 6f
6:                c.j          7f
7:                jal          ra, 1b
8:                c.j          4b
9:                c.j          2b
10:               or           s0, s9, s9
                  la           s5, region_0+591 #start load_store_instr_stream_3
                  la           ra, region_0+400 #start load_store_instr_stream_0
                  la           t3, region_0+1142 #start load_store_instr_stream_4
                  la           s9, region_0+259 #start load_store_instr_stream_2
                  lw           s10, 1289(s9)
                  la           a2, region_0+979 #start load_store_instr_stream_1
                  lh           t6, -579(s5)
                  lhu          a5, 1403(s9)
                  lb           a5, -61(t3)
                  lb           s11, -6(ra)
                  sb           s1, -700(a2)
                  sb           a5, 1142(s5)
                  lbu          s8, 1572(s9)
                  lbu          a1, -450(s5)
                  lbu          s8, -7(t3)
                  lb           s0, -9(ra)
                  sb           a0, 857(a2)
                  sb           s7, 71(s5)
                  ld           a6, 8(ra)
                  lhu          s10, -50(t3)
                  sb           s6, 58(a2)
                  lh           t6, -44(t3)
                  lbu          s0, 781(s5)
                  lb           s8, 13(t3)
                  ld           s1, 1557(s9)
                  lhu          t4, -6(ra)
                  lbu          s0, 11(ra)
                  lhu          a6, 1413(s9)
                  lbu          gp, -210(a2)
                  lhu          s0, -56(t3)
                  sb           zero, 1218(s9)
                  sh           t5, -913(a2)
                  lh           t1, 12(ra)
                  lb           s11, 254(a2)
                  sb           s7, -22(t3)
                  lhu          t2, 549(s5) #end load_store_instr_stream_3
                  sh           s4, 379(s9)
                  lbu          s8, -426(a2)
                  lb           sp, 256(s9)
                  lbu          s10, -18(t3)
                  lb           a4, 73(s9)
                  lbu          s0, -717(a2) #end load_store_instr_stream_1
                  sw           a6, -42(t3) #end load_store_instr_stream_4
                  lbu          a7, -11(ra)
                  lh           a0, 585(s9) #end load_store_instr_stream_2
                  lhu          t0, 14(ra) #end load_store_instr_stream_0
sub_1_30:         jal          s10, 8f
0:                c.j          9f
1:                c.j          4f
2:                jal          ra, 1b
3:                c.j          14f
4:                c.j          5f
5:                jal          tp, 17f
6:                c.j          16f
7:                jal          ra, 13f
8:                jal          s7, 0b
9:                jal          ra, 11f
10:               c.j          2b
11:               c.j          15f
12:               jal          ra, 6b
13:               jal          ra, 10b
14:               c.j          7b
15:               jal          ra, 12b
16:               c.j          3b
17:               jal          ra, 18f
18:               sraiw        t4, s4, 26
                  la           t3, region_0+1601 #start load_store_instr_stream_0
                  la           s4, region_0+32 #start load_store_instr_stream_2
                  lbu          s7, 27(s4)
                  la           s10, region_0+509 #start load_store_instr_stream_1
                  sh           a4, 25(t3)
                  sb           s1, 526(s10)
                  lb           a0, -2(t3)
                  sb           gp, -44(t3)
                  lhu          t2, -22(s4)
                  lb           a5, -11(s4)
                  sw           s2, -41(t3)
                  lbu          t2, -42(t3)
                  lh           a0, 40(s4)
                  lh           a1, 811(s10)
                  lbu          a2, 1343(s10)
                  sb           s5, -28(t3)
                  lhu          a2, -8(s4)
                  lhu          t2, 62(s4)
                  lb           a2, -23(t3)
                  sb           ra, 1(t3)
                  lh           gp, 48(s4) #end load_store_instr_stream_2
                  lbu          tp, 490(s10)
                  lbu          sp, 4(t3)
                  sb           t6, 728(s10) #end load_store_instr_stream_1
                  lb           sp, 56(t3) #end load_store_instr_stream_0
                  addi         a3, zero, -8 #init loop 0 counter
                  addi         zero, zero, 0 #init loop 0 limit
                  divuw        a6, t6, sp
                  divuw        s1, s5, s9
                  lui          sp, 332696
                  c.addi       s10, -1
                  sll          s8, a3, t0
                  csrrw        s10, 0x340, a0
sub_1_80_0_t:     and          ra, t4, t6
                  sltu         s10, a1, zero
                  addi         a3, a3, 4 #update loop 0 counter
                  c.beqz       a3, sub_1_80_0_t #branch for loop 0
                  mul          a0, s0, s4
sub_1_34:         jal          s10, 9f
0:                jal          ra, 10f
1:                c.j          0b
2:                c.j          6f
3:                jal          t6, 7f
4:                jal          s7, 8f
5:                jal          ra, 1b
6:                c.j          5b
7:                jal          ra, 4b
8:                jal          a1, 2b
9:                c.j          3b
10:               divuw        s10, s7, a7
                  la           t0, region_1+926 #start riscv_hazard_instr_stream_13
                  lh           s8, -144(t0)
                  lb           a4, -657(t0)
                  lbu          tp, -441(t0)
                  sh           s0, -12(t0)
                  sh           s0, -2(t0)
                  add          s0, a4, a7
                  sw           s8, -186(t0)
                  lbu          tp, 859(t0)
                  sll          s8, a3, tp
                  lhu          tp, -448(t0)
                  srl          tp, s8, a3
                  lbu          tp, -187(t0)
                  fence
                  sb           a3, -365(t0)
                  csrrw        a4, 0x340, tp
                  sb           a3, -19(t0)
                  addw         a7, a4, a3
                  sb           a4, -55(t0)
                  lb           a4, 891(t0)
                  auipc        a7, 762862
                  sh           tp, 654(t0)
                  lb           tp, -765(t0)
                  sb           s0, -397(t0)
                  c.slli       s0, 12
                  lbu          a7, 305(t0)
                  lbu          a3, 191(t0)
                  sb           s8, 187(t0)
                  lb           s8, 170(t0)
                  add          a3, a3, s0
                  sd           a7, 178(t0)
                  lb           a3, -749(t0)
                  sub          s8, a4, s8
                  sh           a7, -688(t0) #end riscv_hazard_instr_stream_13
                  la           t6, region_1+580 #start load_store_instr_stream_0
                  la           s2, region_1+91 #start load_store_instr_stream_1
                  lbu          tp, -48(s2)
                  lwu          s1, -4(t6)
                  lb           tp, 5(t6)
                  lbu          a2, 1580(s2)
                  la           s8, region_1+914 #start load_store_instr_stream_2
                  sd           tp, -4(t6)
                  lb           a6, 378(s2)
                  lbu          t4, 9(t6)
                  lbu          a5, -5(t6)
                  sb           t5, -5(t6)
                  sb           t6, -255(s8)
                  ld           s7, -12(t6)
                  lb           s11, -91(s8)
                  lb           s0, 1537(s2)
                  lwu          s5, -12(t6)
                  lb           t2, 16(s8)
                  lh           s0, 585(s2)
                  sb           a6, 25(s8)
                  sb           gp, 1088(s2) #end load_store_instr_stream_1
                  sb           s10, 169(s8) #end load_store_instr_stream_2
                  sb           s11, -9(t6)
                  sh           s3, 8(t6) #end load_store_instr_stream_0
                  la           a2, region_0+709 #start load_store_instr_stream_0
                  la           t1, region_1+1259 #start load_store_instr_stream_1
                  sb           s8, 20(a2)
                  lbu          a7, -29(a2)
                  lbu          t2, -6(t1)
                  lbu          sp, 34(a2)
                  lbu          t4, -19(t1)
                  lw           s7, -39(t1)
                  lwu          s8, 45(t1)
                  lh           a0, -19(t1)
                  lb           gp, -21(a2)
                  lbu          s1, 30(a2)
                  lb           t3, 48(a2)
                  lb           t2, -20(a2)
                  sb           s4, 64(t1) #end load_store_instr_stream_1
                  sh           t6, -9(a2) #end load_store_instr_stream_0
                  addi         a6, zero, 6 #init loop 1 counter
                  add          s5, s8, s1
                  csrrwi       t0, 0x340, 23
                  srlw         t3, a7, sp
                  div          zero, t5, a2
                  divu         s11, s3, s4
                  addi         t1, zero, 13 #init loop 1 limit
                  c.or         s0, a4
sub_1_81_1_t:     slt          t0, zero, a1
                  andi         s11, gp, -1195
                  csrrsi       s7, 0x340, 0
                  addi         a6, a6, 9 #update loop 1 counter
                  fence
                  addi         a7, zero, -1 #init loop 0 counter
                  addi         s1, zero, 16 #init loop 0 limit
                  csrrsi       s10, 0x340, 0
                  c.srai       a2, 26
                  remuw        s10, s7, t5
sub_1_81_0_t:     c.subw       a4, a3
                  and          sp, a2, a7
                  srliw        a3, s9, 31
                  andi         s0, t5, -1443
                  addw         a0, a5, s9
                  addi         a7, a7, 1 #update loop 0 counter
                  sra          s0, t2, a7
                  blt          a7, s1, sub_1_81_0_t #branch for loop 0
                  c.nop
                  sraw         t0, s3, a4
                  remw         t0, a2, t1
                  rem          sp, t5, ra
                  sll          s7, s5, s9
                  c.addi16sp   sp, 320
                  sllw         t3, s9, s11
                  bltu         a6, t1, sub_1_81_1_t #branch for loop 1
                  divu         t0, s10, s3
                  la           s2, region_0+695 #start load_store_instr_stream_1
                  lb           t2, 16(s2)
                  la           t6, region_1+1247 #start load_store_instr_stream_0
                  lbu          a3, -397(t6)
                  sb           a0, -1081(t6)
                  lbu          a4, 595(t6)
                  lbu          tp, -12(s2)
                  lbu          a3, 549(t6)
                  sb           gp, -16(s2)
                  lbu          s9, -538(t6)
                  sb           a2, -16(s2)
                  sb           sp, 620(t6)
                  lhu          ra, 11(s2) #end load_store_instr_stream_1
                  lb           zero, 104(t6) #end load_store_instr_stream_0
                  la           t4, region_0+128 #start load_store_instr_stream_1
                  lbu          s10, 105(t4)
                  lb           zero, 77(t4)
                  la           s11, region_1+619 #start load_store_instr_stream_0
                  lhu          s10, 54(t4)
                  sw           s1, 85(s11)
                  lb           s4, -13(t4)
                  sh           t5, 61(s11)
                  sb           a3, 189(t4)
                  sb           s5, 79(s11)
                  lw           s9, -72(t4)
                  lb           t0, 107(s11)
                  lhu          s9, 30(t4)
                  sb           zero, 109(t4)
                  lh           s5, 222(t4) #end load_store_instr_stream_1
                  sh           a7, 215(s11) #end load_store_instr_stream_0
                  la           s2, region_0+1523 #start riscv_load_store_rand_instr_stream_11
                  srli         s11, gp, 21
                  lui          a3, 1010631
                  sb           a6, 44(s2)
                  csrrc        a1, 0x340, t6
                  srli         ra, t4, 47
                  c.and        a3, a5
                  c.addw       s1, a4
                  slt          t6, a1, t6
                  c.or         s0, a0
                  lbu          a4, -15(s2)
                  lhu          s7, -13(s2)
                  csrrs        t1, 0x340, s2
                  remuw        ra, s3, s2
                  sraw         s4, s11, s1
                  c.addi16sp   sp, 304
                  lhu          s5, 49(s2)
                  sll          tp, t4, a4
                  slli         t4, t2, 48
                  andi         t2, s6, 847
                  divu         tp, t2, t4
                  lhu          s0, 27(s2)
                  divuw        s10, t2, tp
                  csrrwi       s4, 0x340, 18
                  sltu         s0, a2, tp
                  subw         sp, a0, s8
                  sb           a5, 55(s2)
                  mulhu        s11, s7, s0
                  c.nop
                  lbu          a0, 33(s2)
                  sb           s5, 8(s2)
                  srai         t2, s11, 39
                  div          s4, s0, s11
                  fence
                  mulhsu       s10, t0, s1
                  sll          s9, tp, s7
                  lbu          s1, -10(s2)
                  sb           t5, -36(s2)
                  sb           a6, -53(s2)
                  sb           s10, 30(s2)
                  lb           a7, -14(s2)
                  lb           a1, 50(s2) #end riscv_load_store_rand_instr_stream_11
                  la           sp, region_0+230 #start riscv_load_store_rand_instr_stream_1
                  mulh         a7, gp, a6
                  slliw        s2, s9, 15
                  c.xor        a1, a0
                  c.srai       a4, 11
                  sb           t4, 17(sp)
                  lbu          s4, -29(sp)
                  sb           ra, 26(sp)
                  lb           t4, -11(sp)
                  lb           s0, 1(sp)
                  lb           t1, -51(sp)
                  slli         s2, s1, 35
                  fence
                  sub          t4, ra, s4
                  fence
                  sb           a6, 13(sp)
                  sb           t1, -8(sp)
                  slli         a3, tp, 28
                  lb           t3, -61(sp)
                  sra          s0, s2, gp
                  sb           a1, -21(sp)
                  sraw         a1, s8, t3
                  sb           ra, -33(sp)
                  csrrwi       s8, 0x340, 1
                  sb           s4, 28(sp)
                  sb           a5, 39(sp)
                  c.xor        a3, a3
                  lh           a5, -60(sp)
                  sw           t1, -50(sp)
                  lb           a2, -29(sp) #end riscv_load_store_rand_instr_stream_1
                  la           a0, region_1+565 #start load_store_instr_stream_1
                  sh           t2, 9(a0)
                  la           a1, region_0+524 #start load_store_instr_stream_0
                  lhu          a7, 14(a1)
                  lbu          a6, -14(a0)
                  lbu          t3, -36(a1)
                  sb           t3, -6(a0)
                  lbu          a6, 48(a1)
                  sh           s9, -11(a0)
                  sb           a6, 4(a0)
                  lbu          a3, -51(a1)
                  lbu          sp, -40(a1)
                  lb           zero, 7(a0)
                  sh           a0, 58(a1)
                  sd           gp, -5(a0) #end load_store_instr_stream_1
                  lb           s9, 58(a1)
                  lbu          a5, 47(a1) #end load_store_instr_stream_0
                  la           sp, region_0+1605 #start riscv_load_store_hazard_instr_stream_17
                  lb           t1, -3(sp)
                  lb           t4, -10(sp)
                  xor          t2, s9, t6
                  lh           t1, 13(sp)
                  lhu          a6, 13(sp)
                  add          tp, a5, s0
                  sw           s7, 7(sp)
                  sb           t3, 7(sp)
                  lh           s0, 3(sp)
                  sb           s8, -6(sp)
                  lb           a0, 16(sp)
                  lb           s8, 16(sp) #end riscv_load_store_hazard_instr_stream_17
sub_1_18:         jal          s10, 23f
0:                jal          ra, 7f
1:                c.j          2f
2:                jal          ra, 19f
3:                jal          gp, 4f
4:                jal          ra, 22f
5:                jal          s2, 16f
6:                jal          t1, 13f
7:                jal          t1, 18f
8:                c.j          0b
9:                jal          ra, 10f
10:               jal          ra, 5b
11:               jal          ra, 15f
12:               jal          ra, 27f
13:               jal          t1, 12b
14:               c.j          8b
15:               jal          a2, 6b
16:               c.j          3b
17:               c.j          24f
18:               jal          t1, 26f
19:               c.j          20f
20:               c.j          9b
21:               jal          ra, 14b
22:               jal          ra, 25f
23:               jal          t1, 1b
24:               jal          tp, 11b
25:               jal          ra, 21b
26:               jal          ra, 17b
27:               c.mv         s0, s6
                  la           a2, region_1+1897 #start riscv_load_store_hazard_instr_stream_15
                  sh           s5, -31(a2)
                  lhu          s2, -31(a2)
                  lb           t2, -31(a2)
                  sb           tp, 40(a2)
                  csrrs        t0, 0x340, a4
                  lb           a1, -256(a2)
                  remw         a4, t5, s10
                  sb           a4, -256(a2)
                  div          s11, zero, gp
                  sb           gp, -256(a2)
                  c.and        s0, s0
                  lbu          t6, -256(a2)
                  divw         a4, sp, s1
                  lb           s7, -148(a2)
                  mulhu        a1, s6, t5
                  lbu          t3, -238(a2) #end riscv_load_store_hazard_instr_stream_15
                  la           sp, region_0+144 #start riscv_load_store_rand_instr_stream_8
                  lbu          a6, 7(sp)
                  lb           s7, -21(sp)
                  sb           zero, -26(sp)
                  sb           gp, 33(sp)
                  lbu          ra, 49(sp)
                  c.add        a3, gp
                  c.subw       a2, a4
                  lb           s9, -27(sp)
                  sb           t0, 41(sp)
                  lb           s9, 27(sp)
                  auipc        t2, 657279
                  lbu          a4, -1(sp)
                  lbu          zero, 9(sp)
                  sll          t1, ra, s11
                  mulw         gp, ra, ra
                  remw         t2, s10, s7
                  addi         t2, a3, 411
                  lbu          a3, -15(sp)
                  sw           a2, -12(sp)
                  mulhsu       gp, t3, a7
                  c.addw       a3, a5
                  lhu          a7, -52(sp)
                  divw         t4, a2, a7
                  and          s1, t6, t5
                  csrrw        a6, 0x340, t4
                  lb           t4, -63(sp)
                  lb           t1, -29(sp) #end riscv_load_store_rand_instr_stream_8
                  la           sp, region_1+1444 #start load_store_instr_stream_4
                  la           s1, region_1+1750 #start load_store_instr_stream_0
                  la           s11, region_1+1170 #start load_store_instr_stream_2
                  lw           s2, -212(sp)
                  la           a7, region_1+159 #start load_store_instr_stream_3
                  lhu          t1, 220(s1)
                  sw           a2, -20(sp)
                  sh           a7, -222(sp)
                  lb           t0, 44(a7)
                  lh           s8, -133(a7)
                  lb           zero, 13(s11)
                  la           a2, region_1+1608 #start load_store_instr_stream_1
                  sb           a4, 65(sp)
                  lbu          s8, -4(a2)
                  sb           t0, -2(s11)
                  lb           s7, -230(sp)
                  lbu          s9, 11(s11)
                  lb           s9, -1465(s1)
                  sh           t4, 134(sp)
                  sb           t0, 149(a7)
                  lb           tp, -441(s1)
                  lbu          t6, -19(sp)
                  lh           s0, -130(sp)
                  sb           s2, 10(a7)
                  lb           ra, 120(a7)
                  lb           s10, 4(s11)
                  lbu          t2, -13(a2)
                  lb           a0, -1701(s1)
                  sh           s7, 85(a7)
                  sb           s6, 5(a2)
                  lb           s5, 69(a7)
                  lb           zero, -12(a2)
                  lw           s10, 240(sp) #end load_store_instr_stream_4
                  lh           t1, 231(a7)
                  sb           tp, -11(s11)
                  sw           s3, -67(a7)
                  lb           s7, -787(s1)
                  sb           s6, -2(s11)
                  lh           t6, 13(a7) #end load_store_instr_stream_3
                  lbu          s9, -15(a2) #end load_store_instr_stream_1
                  lb           s5, 15(s11) #end load_store_instr_stream_2
                  lb           s5, -137(s1) #end load_store_instr_stream_0
                  la           t6, region_1+167 #start load_store_instr_stream_1
                  sb           s5, -12(t6)
                  la           a5, region_1+913 #start load_store_instr_stream_0
                  lb           s10, -209(a5)
                  lh           s10, 7(t6)
                  lbu          s1, 1044(a5)
                  lb           s9, 6(t6)
                  sb           t4, 2(t6)
                  lh           a4, -703(a5)
                  sb           s1, 14(t6)
                  lb           s0, -78(a5)
                  lbu          a7, -5(t6) #end load_store_instr_stream_1
                  sb           t6, 332(a5)
                  sb           gp, -151(a5) #end load_store_instr_stream_0
                  la           sp, region_1+112 #start riscv_load_store_hazard_instr_stream_14
                  lb           zero, 219(sp)
                  lb           s5, 219(sp)
                  lbu          s10, 219(sp)
                  lbu          a1, 219(sp)
                  lb           s7, 219(sp)
                  sub          s2, a2, a5
                  sraiw        t6, ra, 9
                  divw         ra, s11, ra
                  sb           t5, -21(sp)
                  sb           a4, -21(sp)
                  lbu          gp, -21(sp)
                  lb           a7, 219(sp)
                  sb           tp, 221(sp)
                  lb           ra, 221(sp)
                  lb           a3, 221(sp)
                  c.lwsp       s7, 36(sp)
                  c.lwsp       s1, 36(sp)
                  c.lwsp       s8, 36(sp)
                  c.swsp       s9, 36(sp)
                  c.lwsp       ra, 36(sp)
                  c.swsp       t1, 36(sp) #end riscv_load_store_hazard_instr_stream_14
                  la           a4, region_0+537 #start riscv_load_store_hazard_instr_stream_10
                  lw           zero, -505(a4)
                  lh           a5, -505(a4)
                  lhu          gp, 107(a4)
                  lw           t2, 107(a4)
                  lb           gp, 107(a4)
                  lhu          a1, 107(a4)
                  sh           t3, 107(a4)
                  sb           s1, 107(a4)
                  xor          zero, s0, s9
                  lui          t3, 727065
                  sb           gp, 107(a4)
                  sw           t3, 107(a4)
                  c.srai       a2, 22
                  lw           s7, 107(a4)
                  sw           a2, 107(a4)
                  lh           s8, 107(a4)
                  lhu          a0, 107(a4)
                  sw           gp, 107(a4)
                  srliw        ra, a6, 25
                  lw           a1, 839(a4) #end riscv_load_store_hazard_instr_stream_10
sub_1_33:         jal          s10, 16f
0:                jal          ra, 18f
1:                c.j          14f
2:                c.j          11f
3:                c.j          4f
4:                c.j          9f
5:                c.j          15f
6:                c.j          1b
7:                c.j          3b
8:                jal          ra, 12f
9:                jal          ra, 5b
10:               c.j          8b
11:               c.j          19f
12:               c.j          2b
13:               jal          ra, 7b
14:               c.j          17f
15:               jal          ra, 6b
16:               jal          a2, 13b
17:               jal          ra, 0b
18:               c.j          10b
19:               sub          tp, tp, s11
                  la           sp, region_1+55 #start riscv_load_store_rand_instr_stream_9
                  c.sub        a4, a3
                  lb           ra, -3(sp)
                  sb           t6, 78(sp)
                  lbu          s0, -50(sp)
                  c.xor        s1, s1
                  c.li         s0, 21
                  sd           s8, 1(sp)
                  div          s4, t0, s7
                  sh           s3, -21(sp)
                  sb           a7, 4(sp)
                  sh           s10, -53(sp)
                  divu         a7, s1, s7
                  lb           a5, 228(sp)
                  lbu          s5, 153(sp)
                  sb           s10, 216(sp)
                  sll          s10, s0, s2
                  csrrw        s0, 0x340, t3
                  mulh         t0, s5, t6
                  lwu          s11, 153(sp)
                  remuw        s9, s1, s3
                  lhu          s11, 253(sp)
                  srliw        a7, s5, 20
                  csrrw        s5, 0x340, t3
                  c.andi       a3, 2
                  remuw        a2, a2, s9
                  remuw        s7, s1, s0
                  c.nop
                  subw         s4, s0, t2
                  lwu          t3, 113(sp)
                  lw           a6, 145(sp)
                  sra          a1, sp, a6
                  csrrs        a0, 0x340, s8
                  divw         a6, t0, a5
                  sltiu        t6, a1, 301
                  lb           s4, 210(sp)
                  ori          a0, t3, 300
                  and          t4, s2, t2
                  mulhu        t6, a2, s11
                  sb           a1, 206(sp)
                  sh           s1, 191(sp)
                  sb           sp, 232(sp) #end riscv_load_store_rand_instr_stream_9
                  addi         a5, zero, 10 #init loop 1 counter
                  csrrci       t3, 0x340, 0
                  c.and        s0, a5
                  addi         zero, zero, 0 #init loop 1 limit
                  mulhu        t0, s10, s6
sub_1_85_1_t:     remw         a3, a5, t5
                  addi         a5, a5, -10 #update loop 1 counter
                  addi         a6, zero, 10 #init loop 0 counter
                  sltiu        s2, a7, -534
                  addi         t1, zero, 10 #init loop 0 limit
sub_1_85_0_t:     subw         a4, s8, s4
                  addi         a6, a6, -9 #update loop 0 counter
                  csrrwi       a7, 0x340, 22
                  c.or         a2, s0
                  bgeu         a6, t1, sub_1_85_0_t #branch for loop 0
                  xori         s5, a1, 1033
                  c.beqz       a5, sub_1_85_1_t #branch for loop 1
                  csrrwi       tp, 0x340, 4
                  la           t2, region_1+1573 #start load_store_instr_stream_0
                  la           tp, region_0+543 #start load_store_instr_stream_1
                  lbu          a7, -154(t2)
                  sb           t6, -30(t2)
                  sb           a1, 13(tp)
                  sb           sp, 3(tp)
                  sb           a2, -138(t2)
                  lbu          s0, 10(tp)
                  sh           s4, -155(t2)
                  lbu          a0, -14(tp)
                  lb           t6, 86(t2)
                  lb           s11, 1(tp)
                  lb           s2, 73(t2)
                  sh           t5, 9(tp)
                  sb           a1, -152(t2)
                  sb           a1, -11(tp)
                  lhu          t1, 25(t2)
                  lbu          s1, -10(tp)
                  sw           tp, -3(tp)
                  lw           t6, -7(tp) #end load_store_instr_stream_1
                  lb           t0, 238(t2) #end load_store_instr_stream_0
                  la           s1, region_0+511 #start riscv_hazard_instr_stream_14
                  add          sp, a5, a4
                  sh           a5, 13(s1)
                  lbu          a6, 8(s1)
                  c.subw       a5, a5
                  lb           a6, 1(s1)
                  lhu          t1, -13(s1)
                  c.addw       a4, s0
                  csrrc        a5, 0x340, a5
                  c.addi4spn   s0, sp, 144
                  csrrci       a5, 0x340, 0
                  lbu          a5, 14(s1)
                  lbu          a6, -13(s1)
                  .4byte 0x00100073 # ebreak
                  c.addw       a4, s0
                  lbu          s0, 10(s1)
                  c.subw       a4, s0
                  c.slli       a5, 15
                  lbu          sp, 12(s1)
                  csrrci       a5, 0x340, 0
                  lbu          s0, 11(s1)
                  slt          t1, sp, a6
                  c.addi       a6, 28
                  lbu          a4, 16(s1)
                  lbu          a4, 6(s1)
                  lb           sp, 4(s1)
                  sraiw        a5, t1, 7
                  sraw         s0, a5, t1
                  sb           t1, 2(s1)
                  fence.i
                  srli         a6, a6, 63
                  sb           sp, -10(s1)
                  divu         s0, s0, a4
                  remuw        a4, a4, a4
                  lb           sp, -3(s1)
                  lhu          a5, -15(s1)
                  xori         a5, t1, 802
                  lb           sp, -4(s1) #end riscv_hazard_instr_stream_14
sub_1_32:         jal          s10, 6f
0:                jal          a7, 7f
1:                jal          ra, 8f
2:                jal          ra, 1b
3:                c.j          0b
4:                c.j          9f
5:                c.j          4b
6:                c.j          3b
7:                jal          t0, 13f
8:                c.j          11f
9:                jal          ra, 10f
10:               jal          a0, 2b
11:               jal          t1, 14f
12:               jal          ra, 5b
13:               jal          s9, 12b
14:               c.xor        a2, a0
sub_1_27:         jal          s10, 6f
0:                jal          ra, 12f
1:                jal          ra, 3f
2:                jal          t2, 4f
3:                jal          ra, 5f
4:                c.j          10f
5:                c.j          14f
6:                c.j          13f
7:                jal          ra, 9f
8:                c.j          2b
9:                c.j          1b
10:               c.j          0b
11:               jal          t1, 8b
12:               c.j          7b
13:               c.j          11b
14:               srlw         s4, t1, t3
                  addi         t2, zero, 9 #init loop 1 counter
                  c.srai       a2, 21
                  addi         a4, zero, 9 #init loop 1 limit
                  srl          s11, s6, s5
                  csrrsi       a0, 0x340, 0
sub_1_75_1_t:     c.add        t4, a7
                  addi         t2, t2, -7 #update loop 1 counter
                  sltu         a1, a5, t0
                  addi         s10, zero, -6 #init loop 0 counter
                  andi         t6, a6, 528
                  c.addi       t6, -1
                  c.xor        a1, a2
                  addi         s0, zero, -19 #init loop 0 limit
sub_1_75_0_t:     divw         a3, s3, s6
                  addi         s10, s10, -5 #update loop 0 counter
                  sraiw        a6, t1, 24
                  slt          s8, a0, s8
                  bge          s10, s0, sub_1_75_0_t #branch for loop 0
                  bgeu         t2, a4, sub_1_75_1_t #branch for loop 1
                  c.nop
                  la           tp, region_1+174 #start riscv_load_store_hazard_instr_stream_16
                  srai         s0, zero, 5
                  lbu          zero, 173(tp)
                  lb           s7, 67(tp)
                  c.ebreak;c.nop;
                  lb           a3, 67(tp)
                  mulw         t4, a2, t3
                  sb           t3, 117(tp)
                  lhu          t6, 84(tp)
                  lbu          a6, -73(tp)
                  lbu          s8, -73(tp)
                  lbu          t0, -73(tp)
                  sb           s5, 51(tp)
                  lbu          sp, 51(tp)
                  lbu          s8, 36(tp)
                  lhu          t0, 36(tp)
                  lhu          a7, 236(tp)
                  sh           gp, 236(tp)
                  sb           s9, 236(tp)
                  lh           s2, 236(tp)
                  lhu          s11, 236(tp)
                  lh           sp, 236(tp)
                  lbu          s10, 243(tp) #end riscv_load_store_hazard_instr_stream_16
                  la           s9, region_0+104 #start riscv_hazard_instr_stream_7
                  sb           t1, -5(s9)
                  lb           a2, 16(s9)
                  c.nop
                  addi         a0, a2, -2040
                  rem          t2, s1, a2
                  sraiw        s1, s1, 16
                  lbu          s1, 25(s9)
                  sb           a0, 46(s9)
                  sraiw        a0, a2, 18
                  sh           s1, -12(s9)
                  lbu          sp, 0(s9)
                  lh           t1, -26(s9)
                  lb           s1, 57(s9)
                  c.ebreak;c.nop;
                  lb           t1, -32(s9)
                  lbu          t1, -12(s9)
                  sh           a0, 18(s9)
                  lbu          t2, -22(s9)
                  lb           t2, 28(s9)
                  c.addi       s1, -1
                  lb           sp, 59(s9)
                  lb           a2, -39(s9)
                  addi         t2, sp, 505
                  remu         sp, s1, t2
                  lb           a0, 29(s9)
                  lbu          t1, 54(s9)
                  lbu          a2, 31(s9)
                  sb           s1, -61(s9)
                  sb           a0, -52(s9)
                  c.li         a0, 6
                  remuw        t2, s1, sp
                  addiw        s1, t1, 1973
                  lhu          a2, -44(s9)
                  auipc        a0, 1040827
                  c.addi       t1, -1
                  ld           s1, 48(s9)
                  .4byte 0x00100073 # ebreak
                  lbu          s1, -57(s9)
                  sll          a0, t2, a0
                  c.srai       s1, 1
                  sb           a2, -61(s9)
                  srai         a2, a0, 33
                  mulh         t1, sp, t2
                  lbu          s1, -19(s9)
                  fence.i
                  csrrsi       t2, 0x340, 0
                  c.subw       a0, s1
                  csrrwi       sp, 0x340, 29
                  c.addi16sp   sp, -16
                  sw           t1, -44(s9) #end riscv_hazard_instr_stream_7
sub_1_20:         jal          s10, 21f
0:                jal          t1, 9f
1:                c.j          14f
2:                c.j          4f
3:                c.j          15f
4:                jal          ra, 19f
5:                c.j          10f
6:                jal          t4, 1b
7:                jal          ra, 11f
8:                jal          t1, 20f
9:                c.j          16f
10:               c.j          22f
11:               c.j          17f
12:               jal          ra, 23f
13:               jal          s7, 7b
14:               c.j          13b
15:               c.j          18f
16:               jal          ra, 2b
17:               jal          ra, 0b
18:               c.j          6b
19:               jal          ra, 8b
20:               jal          t1, 12b
21:               jal          sp, 5b
22:               c.j          3b
23:               c.li         ra, -1
sub_1_23:         jal          s10, 3f
0:                jal          ra, 5f
1:                jal          s1, 2f
2:                c.j          4f
3:                jal          ra, 10f
4:                jal          a1, 8f
5:                c.j          6f
6:                c.j          1b
7:                jal          t1, 11f
8:                jal          ra, 9f
9:                c.j          7b
10:               jal          s1, 0b
11:               divuw        tp, s1, t5
                  la           tp, region_1+1415 #start riscv_hazard_instr_stream_8
                  sw           a7, -15(tp)
                  c.nop
                  slt          a7, s5, a7
                  lh           t3, 13(tp)
                  lbu          a4, 1(tp)
                  and          a4, a4, s1
                  srliw        a3, a4, 19
                  lb           t3, 8(tp)
                  sb           t3, 8(tp)
                  lw           s1, -11(tp)
                  slt          a7, t3, a7
                  remuw        a3, a3, s5
                  lhu          s5, 15(tp)
                  lbu          a7, 8(tp)
                  lb           s5, 13(tp)
                  sh           s1, 5(tp)
                  mul          t3, a4, a4
                  srliw        a4, s5, 0
                  lbu          a4, -12(tp)
                  slt          t3, a4, t3
                  slti         t3, s1, -1604
                  nop
                  ori          t3, s1, -1145
                  remu         s1, s5, a3
                  fence.i
                  c.addw       a4, s1
                  lbu          s1, -10(tp)
                  csrrwi       a7, 0x340, 24
                  sb           t3, -16(tp)
                  divw         s1, a7, s1
                  sraiw        t3, a7, 19
                  sh           s1, 15(tp)
                  or           s1, t3, a4
                  sra          a4, s5, a3
                  sb           a4, -4(tp)
                  lh           a7, 1(tp)
                  lbu          a7, 14(tp)
                  slti         a7, a7, 549
                  nop
                  sb           a7, 3(tp)
                  add          t3, s1, a7
                  sh           a7, -13(tp)
                  lbu          a4, 0(tp)
                  srlw         s1, s1, a3
                  lbu          t3, -14(tp)
                  sb           s1, -4(tp)
                  sltu         t3, a3, a4
                  lb           s1, 12(tp)
                  lbu          a4, 16(tp)
                  remu         s5, s1, s5
                  subw         t3, a7, a4
                  lb           a3, 2(tp)
                  mulh         a4, t3, a7
                  sb           t3, -13(tp)
                  c.lui        a4, 21
                  lbu          a4, -14(tp) #end riscv_hazard_instr_stream_8
sub_1_19:         jal          s10, 6f
0:                c.j          8f
1:                c.j          2f
2:                jal          ra, 13f
3:                jal          t3, 12f
4:                c.j          5f
5:                c.j          9f
6:                jal          ra, 11f
7:                c.j          10f
8:                c.j          15f
9:                jal          ra, 1b
10:               c.j          3b
11:               jal          t1, 4b
12:               jal          t1, 14f
13:               c.j          7b
14:               jal          t1, 0b
15:               slli         tp, s1, 57
                  la           s10, region_0+231 #start riscv_load_store_rand_instr_stream_4
                  sh           t5, -13(s10)
                  lb           s1, -2(s10)
                  sb           tp, 2(s10)
                  srai         t4, s3, 39
                  ori          a1, sp, -1347
                  sh           a3, -13(s10)
                  lbu          s11, -10(s10)
                  c.srli       a5, 5
                  sb           t3, 13(s10)
                  c.andi       a1, 6
                  lbu          gp, -13(s10)
                  lhu          s8, 5(s10)
                  lhu          ra, -1(s10)
                  lbu          s8, -16(s10)
                  lb           s11, 15(s10)
                  sb           s2, 16(s10)
                  c.addiw      s8, -1
                  sb           a0, 11(s10)
                  lbu          zero, 0(s10)
                  sb           a4, 0(s10)
                  xori         a5, tp, -721
                  lh           ra, -1(s10)
                  lb           t2, -8(s10)
                  mulh         s8, t4, s6
                  c.addiw      t3, 6
                  and          tp, sp, ra
                  c.srli       a4, 13
                  c.and        a0, a5
                  sb           t4, -12(s10)
                  lb           a4, 0(s10)
                  sraw         a0, a6, t3
                  c.addi4spn   a4, sp, 848
                  lbu          t3, 12(s10)
                  lb           gp, -10(s10)
                  sw           a7, 9(s10)
                  lbu          s11, -9(s10) #end riscv_load_store_rand_instr_stream_4
                  la           sp, region_1+921 #start riscv_load_store_rand_instr_stream_16
                  csrrci       a4, 0x340, 4
                  subw         s4, t2, s3
                  srliw        a5, s4, 10
                  csrrsi       s11, 0x340, 26
                  sb           s9, -156(sp)
                  divw         t0, t4, a1
                  remw         tp, a2, a5
                  lhu          s5, 9(sp)
                  lb           s8, -64(sp)
                  c.slli       a6, 19
                  divuw        a2, s0, a4
                  c.or         a4, s0
                  sb           t5, 228(sp)
                  lbu          s2, 246(sp)
                  sllw         a7, t4, s6
                  sw           a6, -145(sp)
                  c.li         a5, 30
                  sh           a1, 151(sp)
                  lhu          a2, -71(sp)
                  sb           s1, 66(sp)
                  sub          t0, a3, s6
                  csrrwi       s5, 0x340, 18
                  lh           s7, 175(sp)
                  srl          s0, a4, ra
                  sraw         s4, gp, s8
                  fence
                  c.li         s2, 21
                  c.mv         s8, s8
                  sw           t6, 139(sp)
                  sltu         s5, s5, a6
                  sw           a7, 127(sp)
                  csrrw        s5, 0x340, gp
                  sh           t3, 51(sp)
                  lui          zero, 892129
                  lbu          t6, -99(sp)
                  sh           tp, -49(sp)
                  lw           a2, 211(sp)
                  lw           s10, -49(sp)
                  lbu          s0, -118(sp)
                  sb           t5, 146(sp)
                  rem          a0, s0, t0
                  remu         s7, t1, a7
                  c.andi       a4, 13
                  slt          t6, a4, t0
                  c.sub        a1, s1
                  lb           s0, 130(sp) #end riscv_load_store_rand_instr_stream_16
                  la           a5, region_1+1584 #start riscv_hazard_instr_stream_10
                  xori         a2, ra, -236
                  csrrci       s7, 0x340, 0
                  sw           ra, -12(a5)
                  remuw        s4, a4, tp
                  lh           s7, -54(a5)
                  sub          s4, ra, s4
                  auipc        s7, 8898
                  csrrc        ra, 0x340, s4
                  lb           a2, 35(a5)
                  sltu         tp, a4, s4
                  lbu          s7, 46(a5)
                  sh           s7, -30(a5)
                  sb           tp, 31(a5)
                  csrrc        a2, 0x340, s4
                  .4byte 0x00100073 # ebreak
                  sraiw        ra, s7, 5
                  c.sub        a2, a2
                  lui          s7, 628024
                  remu         a4, a4, s7
                  c.or         a2, a2
                  subw         ra, ra, s7
                  lbu          s7, -59(a5)
                  mulh         a4, tp, s7
                  xor          tp, tp, tp
                  c.sub        a4, a2
                  lb           tp, 54(a5)
                  sraiw        ra, tp, 4
                  and          tp, a4, s4
                  .4byte 0x00100073 # ebreak
                  sraw         a4, s4, s4
                  lb           s7, -37(a5)
                  c.subw       a2, a2
                  sb           s4, 45(a5)
                  c.lw         a2, 0(a5)
                  lui          ra, 193832
                  lb           tp, -31(a5)
                  or           a2, a2, a2
                  sllw         tp, a4, s4
                  remuw        a2, ra, ra
                  sb           s4, -59(a5)
                  c.sd         a2, 24(a5)
                  xor          a4, ra, a2
                  sb           tp, 23(a5)
                  xori         ra, tp, -1122
                  srai         a2, s4, 22
                  lbu          a2, -57(a5) #end riscv_hazard_instr_stream_10
                  la           s7, region_1+1555 #start riscv_load_store_hazard_instr_stream_13
                  c.andi       a5, -1
                  mulhu        zero, t6, a7
                  c.srai       a1, 23
                  mulhu        gp, t0, t2
                  sb           ra, -64(s7)
                  sb           s6, -64(s7)
                  sd           tp, -59(s7)
                  csrrci       t1, 0x340, 9
                  lb           s4, -59(s7)
                  sb           s6, -10(s7)
                  sw           a1, -15(s7)
                  lb           a7, -41(s7)
                  auipc        s4, 330197
                  lbu          a7, -16(s7)
                  lb           tp, 12(s7)
                  lb           ra, 2(s7)
                  c.subw       a3, s0
                  lb           t4, 2(s7) #end riscv_load_store_hazard_instr_stream_13
                  la           sp, region_1+476 #start riscv_load_store_rand_instr_stream_12
                  c.swsp       t4, 16(sp)
                  sb           s1, -1(sp)
                  lh           a1, -4(sp)
                  c.srli       a2, 22
                  c.sub        a2, a4
                  sh           zero, -2(sp)
                  csrrsi       s11, 0x340, 11
                  lbu          a6, -9(sp)
                  c.swsp       t1, 12(sp)
                  c.nop
                  divu         t3, t1, sp
                  srlw         s1, t6, a6
                  srli         tp, a1, 37
                  sb           a1, 13(sp)
                  mulh         s0, sp, ra
                  sb           gp, -7(sp)
                  c.mv         s2, t5
                  sd           a1, -12(sp)
                  lhu          s2, 14(sp)
                  c.lwsp       a5, 12(sp)
                  csrrwi       gp, 0x340, 27
                  lbu          s10, 15(sp)
                  sb           a7, -3(sp)
                  lb           ra, -1(sp)
                  srlw         ra, s6, sp
                  sb           gp, -10(sp)
                  lb           a6, -2(sp)
                  sb           a3, 6(sp)
                  addi         s2, s1, -807
                  srl          a1, a4, a3
                  sb           t0, -16(sp)
                  sb           t2, 13(sp)
                  lb           t3, 6(sp)
                  c.srai       a3, 1
                  lbu          a6, -7(sp)
                  csrrwi       t2, 0x340, 26
                  fence.i
                  lb           s7, -3(sp)
                  c.mv         gp, s0
                  subw         t2, a2, t3
                  sra          s9, s4, tp
                  sd           s0, 12(sp)
                  sb           t6, 7(sp)
                  lhu          ra, -2(sp) #end riscv_load_store_rand_instr_stream_12
                  addi         a1, zero, -7 #init loop 0 counter
                  sltu         s1, a6, s4
                  addi         zero, zero, 0 #init loop 0 limit
                  c.slli       a5, 14
sub_1_77_0_t:     c.add        a2, s0
                  divuw        a4, s5, s11
                  csrrc        gp, 0x340, t1
                  addi         a1, a1, 7 #update loop 0 counter
                  sraiw        t1, ra, 8
                  divu         a5, a3, a1
                  subw         t6, s6, gp
                  c.mv         s7, s7
                  c.or         a0, s0
                  c.srli       a2, 22
                  c.addw       a3, a1
                  mulhu        t3, t4, sp
                  c.bnez       a1, sub_1_77_0_t #branch for loop 0
                  c.and        a3, a1
                  la           s9, region_0+1008 #start load_store_instr_stream_1
                  la           s4, region_1+1549 #start load_store_instr_stream_0
                  sh           s1, -5(s4)
                  sb           t3, 23(s9)
                  lbu          t0, 26(s4)
                  lb           a6, -63(s9)
                  lb           a6, 28(s4)
                  lbu          a2, -20(s4)
                  lbu          t1, -54(s9)
                  lbu          a5, 7(s9)
                  lb           gp, 62(s4)
                  lh           s1, -12(s9)
                  lb           tp, 43(s9)
                  lbu          a5, -59(s4)
                  sb           a7, 48(s4)
                  lb           t4, 14(s4)
                  lbu          gp, 31(s9) #end load_store_instr_stream_1
                  sb           a1, -56(s4) #end load_store_instr_stream_0
                  la           sp, region_0+1350 #start riscv_hazard_instr_stream_3
                  lb           s7, -1155(sp)
                  sb           a4, 275(sp)
                  lw           a4, -266(sp)
                  remw         s8, t1, a4
                  sb           a5, 515(sp)
                  fence
                  addiw        s2, s7, 487
                  lb           s2, -228(sp)
                  srl          a4, s2, s8
                  lh           a5, -818(sp)
                  lb           s7, 449(sp)
                  lh           s7, 80(sp)
                  div          t1, s7, t1
                  remw         a4, a5, s8
                  lui          t1, 546355
                  lbu          s7, 633(sp)
                  srai         s2, s2, 49
                  sb           a5, -1143(sp)
                  slli         s2, a4, 30
                  csrrw        s2, 0x340, a4
                  c.slli       s2, 9
                  c.subw       a4, a4
                  lbu          a5, 79(sp)
                  sraw         s8, t1, s2
                  slti         a4, s2, 1348
                  lb           t1, -775(sp)
                  remw         s2, s2, a4
                  c.slli       s8, 12
                  lb           t1, -353(sp)
                  ori          s7, s8, -575
                  lh           s7, -806(sp)
                  lhu          s2, 302(sp)
                  srli         a5, s7, 1
                  c.and        a5, a5
                  sb           a5, 314(sp)
                  lhu          a4, 324(sp)
                  sltu         a5, a4, a4
                  lb           s2, -145(sp)
                  lb           s8, -194(sp)
                  lhu          a4, 328(sp)
                  lhu          s7, 0(sp)
                  lbu          s2, 496(sp)
                  c.addiw      t1, 28
                  lb           a4, -813(sp)
                  lbu          a5, -185(sp)
                  sraw         a5, s8, t1
                  lbu          a5, 455(sp) #end riscv_hazard_instr_stream_3
                  la           ra, region_0+229 #start riscv_load_store_rand_instr_stream_0
                  sb           t4, 1409(ra)
                  lb           t3, 178(ra)
                  sh           a5, 1459(ra)
                  .4byte 0x00100073 # ebreak
                  lbu          a6, 1122(ra)
                  or           s2, t1, t1
                  lb           a5, 941(ra)
                  lbu          a5, 661(ra)
                  lb           gp, 1239(ra)
                  srliw        sp, t1, 31
                  lb           sp, 504(ra)
                  xori         s10, s10, -909
                  slli         sp, s9, 2
                  lhu          s2, 141(ra)
                  lhu          s8, 287(ra)
                  or           s1, a1, sp
                  slli         t4, a2, 59
                  csrrci       sp, 0x340, 23
                  or           s5, a4, s8
                  lhu          a0, 1163(ra)
                  sw           t1, 519(ra)
                  c.mv         s10, a5
                  mulhu        t1, s5, a3
                  c.nop
                  lbu          s2, 260(ra)
                  sb           t6, 146(ra)
                  sh           t6, 1735(ra)
                  sb           t5, -88(ra)
                  lbu          s11, 1164(ra)
                  sh           ra, -211(ra)
                  lbu          s9, 741(ra)
                  sb           t0, 605(ra)
                  divu         s5, ra, t0
                  c.slli       a6, 29
                  lbu          a5, 474(ra)
                  lb           tp, 366(ra)
                  lhu          s5, 1749(ra)
                  lb           t4, 262(ra)
                  remw         zero, s6, a4
                  c.sub        a5, a3
                  slti         gp, ra, 1799
                  lbu          sp, 830(ra)
                  c.li         a4, 12
                  c.slli       s7, 10
                  slti         sp, a1, 577
                  lb           s7, 732(ra)
                  lhu          a2, 673(ra) #end riscv_load_store_rand_instr_stream_0
                  la           t3, region_1+1098 #start riscv_load_store_hazard_instr_stream_12
                  sb           s3, -4(t3)
                  lb           ra, -4(t3)
                  lb           t6, -44(t3)
                  lh           s2, -44(t3)
                  lbu          s0, -18(t3)
                  sb           s1, -21(t3)
                  lb           a2, -21(t3)
                  fence.i
                  sb           a4, -21(t3)
                  lbu          a1, 14(t3)
                  sb           gp, 14(t3)
                  c.srli       a1, 22
                  ld           s9, 14(t3)
                  sd           sp, 14(t3)
                  lb           gp, 14(t3)
                  lbu          s5, -57(t3)
                  lbu          t0, 35(t3)
                  remw         s8, s8, s3
                  c.sub        s0, a1
                  subw         s8, tp, s8
                  lh           t0, -52(t3)
                  sh           s4, 28(t3)
                  lbu          tp, -64(t3)
                  sll          a4, t0, s11
                  sltu         a6, a3, s0
                  lbu          a6, 32(t3) #end riscv_load_store_hazard_instr_stream_12
                  addi         a1, zero, 2 #init loop 0 counter
                  csrrsi       a4, 0x340, 17
                  addi         s11, zero, -1024
                  remw         a6, a7, s2
                  mulhu        a7, t3, t2
                  c.srli       a5, 2
                  sllw         gp, t6, a7
                  c.addw       a5, a1
                  addi         t4, zero, 11 #init loop 0 limit
                  srli         t1, t1, 48
sub_1_74_0_t:     remuw        s0, t4, zero
                  sraiw        t2, t2, 13
                  div          a7, s10, a7
                  addi         a1, a1, 7 #update loop 0 counter
                  mul          s8, s3, t4
                  sllw         a4, s4, t3
                  srliw        zero, s0, 31
                  addw         t2, a0, a0
                  divu         s5, t0, s3
                  c.and        a5, a2
                  srli         t0, ra, 20
                  c.ebreak;c.nop;
                  div          t2, s2, s5
                  c.slli       a5, 2
                  bltu         a1, t4, sub_1_74_0_t #branch for loop 0
                  and          s8, a0, zero
sub_1_28:         jal          s10, 4f
0:                c.j          3f
1:                c.j          9f
2:                c.j          0b
3:                c.j          5f
4:                jal          a3, 2b
5:                jal          tp, 10f
6:                c.j          1b
7:                c.j          11f
8:                jal          ra, 6b
9:                jal          t1, 7b
10:               jal          ra, 8b
11:               c.srli       a5, 27
                  la           ra, region_1+649 #start load_store_instr_stream_2
                  la           a6, region_1+869 #start load_store_instr_stream_0
                  la           a0, region_1+1773 #start load_store_instr_stream_1
                  la           s4, region_1+1928 #start load_store_instr_stream_3
                  lb           a3, 79(a6)
                  lwu          a2, 32(s4)
                  lbu          s5, 46(a0)
                  sb           s11, 42(a0)
                  lb           s9, -63(ra)
                  lh           a5, 13(a0)
                  sb           s3, 0(s4)
                  lbu          s1, -306(a6)
                  sh           gp, -29(ra)
                  lbu          s9, 45(s4)
                  sb           a3, -3(a0)
                  lb           s11, 15(s4)
                  lhu          s1, 51(ra)
                  lbu          s10, -57(s4)
                  lb           s11, 38(a0)
                  lhu          gp, -25(a0)
                  lb           t1, -238(a6)
                  lh           t1, 13(ra)
                  lbu          s2, 58(a0) #end load_store_instr_stream_1
                  lb           a7, 30(ra)
                  lb           zero, -319(a6)
                  sb           s5, 61(s4)
                  lh           gp, 1041(a6)
                  sb           a3, 1(s4)
                  sb           a3, 64(ra)
                  sb           a3, -27(s4)
                  sb           s3, -244(a6)
                  sh           sp, 38(s4)
                  lb           tp, 5(s4) #end load_store_instr_stream_3
                  lb           zero, 16(ra) #end load_store_instr_stream_2
                  lb           s8, -624(a6) #end load_store_instr_stream_0
                  la           s4, region_0+860 #start riscv_hazard_instr_stream_2
                  lbu          s0, -18(s4)
                  c.nop
                  xori         s0, t2, -1898
                  sd           a6, -28(s4)
                  divu         t2, a1, s0
                  c.addi       s0, -1
                  srliw        t2, a2, 13
                  sh           a1, -48(s4)
                  lhu          a6, 46(s4)
                  c.add        a1, t2
                  sb           s0, 59(s4)
                  addw         s0, a6, a1
                  lb           a2, -55(s4)
                  lb           s0, -29(s4)
                  addiw        a6, a2, 883
                  c.lui        t6, 19
                  lbu          a6, -63(s4)
                  sltu         a1, a6, a1
                  sw           s0, 36(s4)
                  lbu          a1, -31(s4)
                  csrrsi       t6, 0x340, 17
                  sb           a2, -8(s4)
                  lbu          s0, 21(s4)
                  sd           a6, -28(s4)
                  lbu          s0, 5(s4)
                  sb           s0, -58(s4)
                  div          s0, t6, a6
                  csrrw        s0, 0x340, a1
                  or           a6, a2, a6
                  lbu          a6, -9(s4)
                  lbu          a6, 45(s4)
                  lbu          a6, 9(s4)
                  divu         t6, s0, a6
                  remu         t2, s0, t2
                  mulw         t2, t2, t2
                  div          s0, t6, t6
                  slli         t2, a6, 60
                  c.xor        a2, s0
                  sb           a6, 38(s4) #end riscv_hazard_instr_stream_2
                  la           s5, region_1+1975 #start load_store_instr_stream_0
                  la           s9, region_1+226 #start load_store_instr_stream_1
                  lbu          t1, 12(s5)
                  sb           a7, 5(s9)
                  lb           s1, -6(s5)
                  sb           a7, -4(s5)
                  lbu          t2, -2(s9)
                  lbu          a1, -10(s5)
                  lhu          ra, 10(s9)
                  lbu          t0, 16(s5)
                  lb           ra, -3(s9)
                  lb           t2, 11(s9) #end load_store_instr_stream_1
                  lb           t0, 6(s5) #end load_store_instr_stream_0
                  la           ra, region_0+596 #start riscv_load_store_rand_instr_stream_7
                  divuw        s2, t0, a3
                  divu         s2, s3, s1
                  auipc        a1, 682746
                  c.addiw      t0, 24
                  mulw         s11, a5, s9
                  sltiu        a0, a1, -813
                  lb           s1, 51(ra)
                  xori         s9, s8, 1960
                  slli         a1, t5, 8
                  sra          a6, ra, a3
                  c.lui        s5, 7
                  mulh         s0, s8, t6
                  lui          t2, 790741
                  lb           a4, -53(ra)
                  lw           s5, 44(ra)
                  divuw        a3, a1, s10
                  mulw         s9, s2, t3
                  lwu          s2, 52(ra)
                  mulhsu       t2, t4, gp
                  c.addiw      t3, 12
                  lb           s9, -7(ra)
                  sb           s0, 13(ra)
                  lwu          s8, 28(ra)
                  sh           t3, -56(ra)
                  c.addiw      s11, -1
                  c.addi16sp   sp, 32
                  add          s7, s6, ra
                  csrrs        a7, 0x340, t1
                  sh           s10, 6(ra)
                  lbu          a1, -27(ra)
                  c.srai       a1, 22
                  divuw        s5, a5, s4
                  xori         a7, a3, 2000
                  c.srai       a3, 3
                  lbu          t4, -17(ra) #end riscv_load_store_rand_instr_stream_7
                  la           s10, region_0+847 #start load_store_instr_stream_1
                  la           a0, region_0+1295 #start load_store_instr_stream_2
                  la           t2, region_0+1390 #start load_store_instr_stream_0
                  sw           s6, 110(t2)
                  lbu          a1, -172(s10)
                  lh           s9, -253(s10)
                  ld           zero, -47(a0)
                  lbu          t0, -235(t2)
                  lh           a6, -13(s10)
                  lh           s7, 41(a0)
                  lb           s5, -60(a0)
                  sb           a1, -224(s10)
                  sb           a6, -6(a0)
                  lbu          s8, 62(a0)
                  sb           t2, 202(s10)
                  lbu          t4, 63(a0)
                  lbu          a5, -55(a0)
                  lb           s4, -49(a0)
                  lh           t1, -120(t2)
                  sb           a6, -56(a0)
                  lhu          gp, 9(a0) #end load_store_instr_stream_2
                  lb           s8, -248(s10)
                  lwu          a5, -7(s10)
                  sb           t4, 118(t2)
                  lbu          ra, -108(s10) #end load_store_instr_stream_1
                  lhu          tp, -140(t2) #end load_store_instr_stream_0
sub_1_31:         jal          s10, 14f
0:                jal          t1, 17f
1:                c.j          10f
2:                jal          ra, 3f
3:                c.j          24f
4:                c.j          26f
5:                c.j          21f
6:                c.j          12f
7:                c.j          19f
8:                jal          sp, 20f
9:                jal          ra, 25f
10:               jal          ra, 2b
11:               jal          t4, 27f
12:               jal          t0, 18f
13:               jal          t1, 6b
14:               c.j          16f
15:               jal          t1, 5b
16:               jal          t1, 4b
17:               c.j          1b
18:               jal          s1, 15b
19:               jal          ra, 28f
20:               c.j          7b
21:               jal          ra, 23f
22:               c.j          13b
23:               jal          t1, 0b
24:               jal          ra, 11b
25:               jal          ra, 8b
26:               c.j          22b
27:               jal          ra, 9b
28:               mulw         a0, t0, zero
sub_1_22:         jal          s10, 2f
0:                c.j          12f
1:                c.j          0b
2:                c.j          11f
3:                jal          t2, 10f
4:                jal          ra, 8f
5:                jal          ra, 3b
6:                c.j          4b
7:                c.j          9f
8:                jal          t1, 1b
9:                c.j          13f
10:               c.j          6b
11:               c.j          5b
12:               c.j          7b
13:               csrrw        s7, 0x340, s10
                  la           t1, region_1+462 #start load_store_instr_stream_1
                  la           sp, region_1+1438 #start load_store_instr_stream_2
                  la           t6, region_1+965 #start load_store_instr_stream_3
                  sb           s7, 5(t6)
                  lb           s10, 12(t1)
                  lbu          gp, -1277(sp)
                  la           t4, region_1+305 #start load_store_instr_stream_0
                  lb           ra, -6(t6)
                  lbu          s10, 152(sp)
                  lbu          t3, -3(t1)
                  sb           a4, 0(t6)
                  sb           a1, 128(t4)
                  lb           s8, 6(t6)
                  sb           a0, 9(t1)
                  lb           ra, -497(sp)
                  sh           tp, -922(sp)
                  lhu          s5, 57(t4)
                  lb           s1, -9(t1)
                  sb           a1, -631(sp)
                  sh           s7, -16(t1)
                  lb           s11, 16(t1)
                  lb           a7, -12(t4)
                  lb           a0, -7(t1)
                  sb           zero, -1327(sp) #end load_store_instr_stream_2
                  lh           t0, 1(t6)
                  sh           s9, 4(t1)
                  lbu          a5, 20(t4)
                  sb           s0, -3(t1) #end load_store_instr_stream_1
                  sb           s6, -4(t6) #end load_store_instr_stream_3
                  sb           s11, 92(t4) #end load_store_instr_stream_0
                  la           s10, region_0+1261 #start load_store_instr_stream_2
                  la           s9, region_0+904 #start load_store_instr_stream_1
                  lb           a5, -143(s10)
                  la           s8, region_0+171 #start load_store_instr_stream_0
                  sh           s5, 93(s10)
                  sb           t0, 26(s9)
                  lb           a6, 4(s8)
                  sh           t0, -22(s9)
                  sb           s4, -28(s9)
                  lbu          a4, -224(s10)
                  lb           s7, 2(s8)
                  lb           a6, 92(s10)
                  sb           s5, 27(s9)
                  lb           t0, -13(s8)
                  lhu          t2, -235(s10)
                  lbu          a4, -8(s9)
                  sb           s2, 152(s10)
                  sh           s2, -9(s10) #end load_store_instr_stream_2
                  sb           t0, 1(s8)
                  lb           a6, -13(s9) #end load_store_instr_stream_1
                  lbu          t2, -6(s8) #end load_store_instr_stream_0
                  la           a0, region_1+1173 #start load_store_instr_stream_2
                  la           sp, region_1+1300 #start load_store_instr_stream_0
                  la           a3, region_1+393 #start load_store_instr_stream_1
                  sb           a0, -4(a3)
                  lb           tp, -52(a0)
                  sh           s11, 17(a0)
                  sh           t2, -18(sp)
                  lb           ra, 10(a3)
                  sh           a2, 33(a0)
                  lb           a7, 41(sp)
                  lw           s1, 15(a3)
                  sb           ra, -2(a3)
                  lb           s4, -3(sp)
                  lhu          a7, 3(a3)
                  sb           zero, 51(sp)
                  sh           s3, 13(a3)
                  sw           s11, -37(a0)
                  c.lwsp       a4, 24(sp)
                  sb           s6, -9(a3)
                  lb           t0, -6(a3)
                  sb           s5, 55(a0)
                  sd           t4, -44(sp)
                  lh           gp, -7(a3)
                  lb           gp, 8(a3) #end load_store_instr_stream_1
                  sb           t4, 22(a0) #end load_store_instr_stream_2
                  lbu          zero, -45(sp) #end load_store_instr_stream_0
                  la           s11, region_0+835 #start load_store_instr_stream_2
                  la           s9, region_0+1368 #start load_store_instr_stream_1
                  la           a2, region_0+57 #start load_store_instr_stream_0
                  lb           a7, 77(s9)
                  lb           t0, 32(s11)
                  lbu          s10, 96(a2)
                  lb           t0, 77(a2)
                  lbu          t2, 59(s11)
                  sb           s1, 76(a2)
                  sh           a2, 39(s11)
                  lw           a0, 55(a2)
                  sh           tp, -45(s11)
                  lb           t4, -34(s11)
                  lb           s8, -1(s11)
                  lb           a4, -134(s9)
                  lb           s10, 37(s9)
                  lb           a4, -33(a2)
                  lb           a7, 117(s9)
                  lbu          a3, 236(a2)
                  lhu          s8, -158(s9) #end load_store_instr_stream_1
                  lb           a7, 6(a2)
                  lb           t2, -32(s11) #end load_store_instr_stream_2
                  lbu          t3, 98(a2) #end load_store_instr_stream_0
                  addi         a6, zero, 0 #init loop 0 counter
                  c.addi4spn   s0, sp, 416
                  c.xor        a5, a5
                  mulhsu       ra, s1, s7
                  addi         gp, zero, -14 #init loop 0 limit
                  c.ebreak;c.nop;
                  sra          ra, s7, a7
                  andi         s10, s3, 1727
                  csrrsi       t6, 0x340, 0
                  sltu         a1, gp, a0
                  divuw        t0, s0, a2
                  c.li         s2, -1
                  c.addi16sp   sp, -16
sub_1_72_0_t:     or           a5, zero, s2
                  addi         a6, a6, -5 #update loop 0 counter
                  c.addiw      s5, 18
                  c.addi4spn   a5, sp, 608
                  c.xor        a1, s0
                  remw         a4, t3, tp
                  bge          a6, gp, sub_1_72_0_t #branch for loop 0
                  remw         a5, s4, a1
                  la           sp, region_0+662 #start riscv_load_store_hazard_instr_stream_6
                  .4byte 0x00100073 # ebreak
                  lb           a4, -8(sp)
                  sb           a3, 3(sp)
                  sraiw        a1, s11, 10
                  lw           s1, -2(sp)
                  c.sub        a4, a5
                  subw         a5, t0, t2
                  lb           s10, 1(sp)
                  sb           s3, 0(sp)
                  lbu          s11, -1(sp)
                  c.add        t1, tp
                  lbu          zero, -3(sp)
                  sb           s2, -3(sp)
                  sb           s7, 5(sp)
                  lbu          t3, 15(sp)
                  lbu          a4, -1(sp)
                  lb           s7, -1(sp)
                  lb           gp, -1(sp)
                  lhu          gp, -16(sp)
                  sh           s11, -2(sp)
                  lh           ra, 12(sp) #end riscv_load_store_hazard_instr_stream_6
                  la           a5, region_0+1877 #start riscv_load_store_hazard_instr_stream_1
                  lbu          ra, -179(a5)
                  sh           a1, -179(a5)
                  sb           s0, -298(a5)
                  sb           a0, -418(a5)
                  lbu          t1, -418(a5)
                  lb           t1, -418(a5)
                  lbu          t1, -1733(a5)
                  lb           a7, -1482(a5)
                  lbu          t1, -1482(a5)
                  xori         ra, a2, -1149
                  lbu          a7, -1482(a5)
                  ori          a2, s7, 910
                  lb           sp, -1482(a5)
                  lbu          a4, -1482(a5)
                  sb           a7, -1482(a5)
                  lb           s9, -551(a5)
                  lbu          s9, -1690(a5) #end riscv_load_store_hazard_instr_stream_1
                  la           s5, region_0+630 #start riscv_hazard_instr_stream_15
                  sraw         a4, a0, a0
                  sh           t4, -42(s5)
                  lbu          a4, 51(s5)
                  sb           a0, 68(s5)
                  lw           a0, 182(s5)
                  auipc        a4, 656341
                  sb           ra, -221(s5)
                  sltu         a4, a3, a3
                  sw           a0, 94(s5)
                  lh           t4, 224(s5)
                  lbu          a0, 189(s5)
                  lbu          t4, -225(s5)
                  lw           ra, -210(s5)
                  divu         a5, a0, a5
                  lbu          a0, -103(s5)
                  slli         t4, a0, 7
                  lb           ra, -237(s5)
                  divuw        a3, ra, a4
                  c.add        t4, a4
                  lbu          ra, -123(s5)
                  lbu          a0, 214(s5)
                  remw         a0, a3, t4
                  sb           ra, -159(s5)
                  mulh         t4, a4, ra
                  lh           a3, 244(s5)
                  sraw         a5, a0, a0
                  lb           a4, 195(s5)
                  sra          a4, a4, a5
                  sb           a5, 27(s5)
                  lb           a5, 165(s5)
                  sh           a4, -64(s5)
                  fence
                  c.andi       a0, -1
                  divw         ra, a4, a4
                  andi         a5, a3, -1867
                  andi         t4, t4, -1250
                  lhu          a0, -106(s5)
                  sb           a3, 256(s5)
                  sb           a0, -47(s5) #end riscv_hazard_instr_stream_15
                  la           t2, region_0+1669 #start riscv_load_store_rand_instr_stream_5
                  lb           a4, -148(t2)
                  csrrsi       s4, 0x340, 0
                  fence.i
                  lb           s8, -72(t2)
                  sd           a7, 75(t2)
                  sh           s8, 105(t2)
                  sw           a3, 43(t2)
                  lb           sp, 218(t2)
                  lbu          a7, -16(t2)
                  lb           a3, -18(t2)
                  lbu          tp, 194(t2)
                  c.or         a3, a0
                  lbu          s5, 208(t2)
                  lwu          s9, -189(t2)
                  mul          s4, t3, a6
                  sltu         t4, s3, a5
                  remuw        t4, t3, a7
                  lhu          a4, -69(t2)
                  lb           s2, 90(t2)
                  lbu          t1, 196(t2)
                  lb           sp, 222(t2)
                  c.add        a1, ra
                  sb           t1, -149(t2)
                  sb           t0, -154(t2)
                  or           t4, a7, t6
                  lb           a7, 146(t2)
                  lb           a5, 3(t2)
                  sb           a0, 79(t2)
                  sb           a4, -232(t2)
                  lh           zero, 1(t2)
                  lbu          ra, 32(t2)
                  c.lui        gp, 24
                  lb           a7, -20(t2)
                  sh           t3, 27(t2)
                  lb           t3, 204(t2)
                  lb           s7, -216(t2)
                  lui          a6, 261342
                  sb           s3, 118(t2)
                  xori         a5, s7, -793
                  c.xor        a4, a2
                  csrrs        t1, 0x340, zero
                  c.addi4spn   a0, sp, 128
                  sb           s6, 202(t2)
                  lbu          a4, -29(t2) #end riscv_load_store_rand_instr_stream_5
                  csrrsi       t1, 0x340, 9
                  rem          t4, s5, t0
                  c.nop
                  srl          t0, sp, s7
                  c.andi       s1, -1
                  subw         s2, a3, s7
                  c.and        s1, a0
                  c.addi       s10, 18
                  c.addi4spn   s0, sp, 864
                  c.ebreak;c.nop;
                  c.subw       a3, a1
                  xori         a6, s0, 195
                  c.bnez       a1, 16f
                  blt          t4, tp, 23f
                  subw         zero, s9, s0
                  mulh         s1, t6, gp
16:               csrrwi       a7, 0x340, 29
                  c.add        t3, s7
                  slli         s4, s7, 45
                  c.or         a4, s1
                  div          sp, s8, t4
                  slti         a0, a2, -1453
                  rem          t2, s1, s0
23:               xor          s4, s2, a7
                  c.add        a5, t3
                  beq          s8, ra, 27f
                  c.subw       a4, a4
27:               nop
                  c.addi4spn   a1, sp, 816
                  add          sp, s10, gp
                  divw         s7, s6, t0
                  sraiw        a0, a5, 26
                  mulh         a3, sp, s7
                  mul          s7, s8, s2
                  addw         s0, sp, s4
                  bgeu         zero, s0, 52f
                  csrrsi       zero, 0x340, 0
                  subw         t2, s2, a5
                  mulw         s8, s9, tp
                  auipc        t4, 35821
                  and          a3, a2, s7
                  mulhu        s5, s11, s1
                  c.and        a5, s0
                  srai         s0, s0, 6
                  srli         a7, a7, 10
                  lui          t2, 16447
                  auipc        s5, 686201
                  nop
                  c.slli       t6, 20
                  srlw         s4, a2, s4
                  srliw        t4, s9, 22
                  c.srli       a4, 7
52:               c.beqz       a4, 62f
                  mulw         s4, sp, s10
                  c.add        ra, ra
                  srlw         s5, s1, a2
                  mulhsu       t6, zero, s9
                  c.and        a0, a2
                  blt          s2, gp, 68f
                  c.addw       a4, a3
                  csrrs        gp, 0x340, t1
                  and          a3, t2, a6
62:               c.mv         a6, t6
                  addw         s8, s7, s3
                  nop
                  c.srli       a5, 2
                  slli         s9, s6, 5
                  csrrs        a6, 0x340, a7
68:               bne          s5, t5, 73f
                  sll          a0, s2, a2
                  bgeu         a5, a5, 76f
                  andi         a5, s8, 1084
                  or           a5, s5, tp
73:               c.li         s5, 4
                  addi         s4, s4, -1807
                  c.and        a1, a2
76:               mulw         s8, s3, t3
                  c.mv         s1, t5
                  sub          t4, sp, t2
                  csrrwi       s8, 0x340, 0
                  or           s4, s4, t4
                  fence
                  srli         t6, a6, 44
                  c.addi16sp   sp, -16
                  c.addw       a0, a2
                  remu         s8, zero, gp
                  addw         s1, s11, s5
                  slt          a3, s4, a5
                  c.addi4spn   a1, sp, 544
                  c.li         t2, 6
                  divw         sp, a2, sp
                  or           t2, s10, t0
                  fence.i
                  sll          t4, s6, a1
                  sll          a4, t6, s8
                  c.nop
                  xori         a7, s4, 251
                  remw         a7, s7, s8
                  c.addw       a0, a2
                  bge          t1, a3, 100f
100:              sllw         t4, t2, t2
                  bltu         ra, s8, 103f
                  sraiw        a7, t5, 25
103:              c.addi4spn   a5, sp, 816
                  c.sub        s1, s0
                  slti         a3, a1, 190
                  xor          s0, a1, s5
                  sll          a1, s8, t1
                  addiw        s2, tp, 1098
                  bge          a5, a5, 126f
                  c.ebreak;c.nop;
                  bne          t6, ra, 119f
                  c.srai       a5, 4
                  c.slli       a6, 17
                  beq          a7, a0, 129f
                  c.addw       a1, a4
                  fence
                  remu         t6, t3, s7
                  srlw         a0, s0, gp
119:              bne          s8, a0, 125f
                  c.subw       a3, s1
                  bgeu         a5, s4, 139f
                  remu         a3, sp, a4
                  c.srli       s0, 6
                  c.li         t0, 16
125:              c.lui        t2, 24
126:              divw         s2, s8, s4
                  bne          t3, t3, 130f
                  c.andi       a0, 3
129:              c.lui        s4, 16
130:              sraiw        t0, t4, 18
                  srli         a4, s7, 18
                  c.ebreak;c.nop;
                  c.add        a3, t6
                  mulhsu       s5, zero, a6
                  c.addiw      a1, 24
                  slli         a7, s3, 11
                  c.addi16sp   sp, -16
                  c.addi16sp   sp, 224
139:              c.xor        a2, s0
                  slliw        s7, a5, 15
                  srai         ra, a2, 30
                  addi         s11, a0, -68
                  c.nop
                  c.srli       a5, 1
                  .4byte 0x00100073 # ebreak
                  sra          t0, s0, t2
                  sraw         a0, t2, s1
                  bne          s0, gp, 167f
                  lui          a2, 287182
                  sra          t4, s10, t0
                  xori         s1, s6, -170
                  div          zero, a7, t4
                  sltu         a6, s5, tp
                  fence.i
                  c.addiw      t4, -1
                  csrrwi       gp, 0x340, 26
                  srl          a5, s4, ra
                  c.slli       a4, 18
                  mul          t3, tp, gp
                  csrrs        a5, 0x340, gp
                  c.bnez       a4, 181f
                  srliw        t3, a3, 25
                  c.nop
                  c.xor        a5, a2
                  c.slli       s4, 2
                  sllw         t1, a3, t3
167:              bltu         s3, s8, 176f
                  c.addw       s1, a2
                  fence
                  c.beqz       a2, 179f
                  xor          s9, s10, s7
                  c.sub        a1, s1
                  srlw         a6, s11, a4
                  c.and        a1, a2
                  c.or         s1, a5
176:              csrrsi       s0, 0x340, 0
                  c.addw       a4, s1
                  divu         a3, s9, gp
179:              sub          s1, sp, sp
                  sltiu        t6, a4, -1587
181:              subw         t0, a0, ra
                  c.mv         t4, a5
                  slliw        s4, a6, 11
                  c.srli       a5, 17
                  mulhu        a7, t2, s4
                  remu         t6, s9, s8
                  beq          a2, s9, 199f
                  divu         t0, s11, sp
                  srliw        s11, a7, 20
                  sll          s4, tp, t3
                  c.addi16sp   sp, 368
                  sllw         t6, s11, s1
                  sraiw        t0, s9, 20
                  addiw        s5, s8, -1405
                  csrrci       s8, 0x340, 0
                  mulhsu       t1, s2, s5
                  c.nop
                  divuw        t4, sp, a2
199:              div          zero, s4, s5
                  c.add        s9, a0
                  sraw         t0, a3, a5
                  divuw        s4, t0, t3
                  addw         t1, s9, t2
                  c.add        s1, s4
                  div          t1, gp, a7
                  .4byte 0x00100073 # ebreak
                  sraw         s0, t2, s11
                  sll          s10, t6, tp
                  csrrs        t4, 0x340, a1
                  mulhsu       s4, s0, s1
                  c.li         a1, -1
                  c.addiw      s0, -1
                  c.ebreak;c.nop;
                  or           tp, a0, s0
                  sllw         a0, t4, a3
                  c.slli       t1, 24
                  c.addiw      s0, 9
                  csrrs        a6, 0x340, gp
                  sltu         s8, t3, s11
                  mul          a0, s7, s8
                  c.addi16sp   sp, -16
                  subw         gp, ra, s11
                  mulhsu       a6, t1, s3
                  divu         t1, a6, s2
                  c.slli       s8, 6
                  c.srai       a3, 4
                  csrrs        zero, 0x340, a4
                  or           a2, zero, sp
                  slti         a4, s11, 893
                  sltu         t3, s3, t4
                  c.andi       a0, -1
                  c.addw       s0, a2
                  bltu         s6, s10, 242f
                  sub          t6, t2, s4
                  sll          a1, s1, t4
                  remw         a5, a6, t6
                  mulw         s5, a3, s3
                  divu         a2, s3, s7
                  addi         s10, s6, 1050
                  remuw        t4, a5, a1
                  c.mv         s11, t3
242:              srai         t6, s9, 23
                  srliw        s1, s11, 8
                  c.addiw      s5, -1
                  xori         s1, a3, -959
                  c.beqz       a5, 248f
                  csrrci       a4, 0x340, 29
248:              sll          gp, s4, s8
                  mulh         a6, gp, s0
                  mul          a2, a5, tp
                  csrrwi       a5, 0x340, 25
                  beq          s1, tp, 258f
                  bge          sp, s10, 258f
                  c.slli       s1, 15
                  sub          s9, s6, t2
                  lui          tp, 797947
                  mulh         a7, tp, ra
258:              fence
                  csrrwi       a6, 0x340, 24
                  fence
                  c.srai       a3, 24
                  div          s9, t2, s0
                  c.sub        s0, a2
                  addiw        a5, s6, 239
                  sub          s9, sp, a5
                  add          a2, tp, a4
                  divuw        s8, s11, s0
                  remuw        a7, t5, a4
                  fence
                  c.addi       tp, 24
                  c.nop
                  srli         a6, t3, 10
                  sra          s4, a2, a2
                  c.addi       t2, -1
                  mul          s7, sp, sp
                  sltu         s10, s10, a1
                  c.nop
                  c.xor        a2, a3
                  mul          tp, s7, gp
                  csrrs        a5, 0x340, s9
                  csrrw        a2, 0x340, sp
                  bgeu         s11, s5, 298f
                  divuw        s0, sp, t5
                  c.slli       t2, 6
                  slli         t2, s7, 48
                  c.addiw      s0, 31
                  csrrci       s2, 0x340, 0
                  beq          a6, t0, 290f
                  sll          gp, tp, s11
290:              subw         a7, s1, s0
                  add          sp, a3, a4
                  sra          s1, a4, sp
                  auipc        tp, 527819
                  c.sub        s1, s0
                  c.addi       s7, 11
                  srai         t2, gp, 7
                  sll          a3, t6, a5
298:              c.addi16sp   sp, 144
                  srliw        t2, a4, 22
                  srl          a2, s7, t1
                  csrrsi       gp, 0x340, 0
                  srl          s11, s9, s8
                  csrrs        t1, 0x340, a5
                  mulhsu       a3, zero, s2
                  c.li         gp, -1
                  csrrs        t0, 0x340, s7
                  csrrc        s9, 0x340, s10
                  addi         a6, s7, -1480
                  la           a7, region_0+918 #start riscv_load_store_rand_instr_stream_15
                  sb           s1, 805(a7)
                  lb           t3, 805(a7)
                  lb           t2, -35(a7)
                  sw           s5, -298(a7)
                  sb           zero, 135(a7)
                  lh           s2, -56(a7)
                  lb           s9, 719(a7)
                  sra          sp, s2, s0
                  c.srai       a3, 10
                  divu         a0, tp, s1
                  c.addi16sp   sp, 128
                  sb           s4, -351(a7)
                  c.addi4spn   a2, sp, 848
                  lb           a3, -287(a7)
                  srl          s7, s8, s1
                  c.nop
                  sb           s2, 294(a7)
                  lhu          s1, 708(a7)
                  lbu          s4, 475(a7)
                  lbu          a1, 559(a7)
                  srli         t2, tp, 33
                  lbu          t6, -799(a7)
                  lbu          s2, -265(a7)
                  c.lui        a6, 30
                  sb           sp, 123(a7)
                  lh           s0, 992(a7)
                  lb           a4, -898(a7)
                  remuw        s9, a7, ra
                  csrrwi       s8, 0x340, 27
                  lui          t1, 398999
                  and          t2, s8, s9
                  lbu          t0, 431(a7)
                  c.lui        t4, 21
                  c.xor        s1, s0
                  subw         s0, t1, a1
                  sh           s3, -306(a7)
                  remu         t0, a6, zero
                  c.li         a3, -1
                  c.addi       a4, 15
                  sh           a5, 820(a7)
                  csrrs        s10, 0x340, t2
                  lbu          a6, -903(a7)
                  c.li         s7, 12
                  csrrwi       a4, 0x340, 11
                  mulw         s7, t4, s5
                  sh           t6, -620(a7) #end riscv_load_store_rand_instr_stream_15
                  srliw        a3, a7, 26
                  and          a6, s5, t3
                  ori          t3, t6, -1302
                  c.andi       s0, -1
                  divw         a4, s0, t4
                  c.lui        a1, 1
                  c.addi4spn   a5, sp, 528
                  mulhsu       s0, s7, s9
                  c.or         a1, s0
                  sraiw        t1, gp, 2
                  c.subw       a0, s1
                  sltiu        ra, s0, 1514
                  slt          sp, a2, t6
                  sltiu        a0, a2, -1697
                  c.ebreak;c.nop;
                  addiw        s7, t0, -526
                  mulhu        a5, s1, s5
                  slli         a7, tp, 23
                  add          a0, a6, a2
                  sll          tp, s1, a6
                  c.beqz       s1, 342f
                  c.addw       a0, a0
                  c.bnez       a0, 332f
332:              slli         s0, ra, 40
                  csrrci       s2, 0x340, 0
                  remuw        s10, s3, s8
                  c.ebreak;c.nop;
                  divu         tp, a2, t1
                  c.beqz       s0, 356f
                  sll          a5, s2, t3
                  addiw        s9, a6, 1231
                  sraw         a2, a4, s1
                  slli         s2, t0, 60
342:              bge          t3, t1, 361f
                  slliw        s10, a1, 30
                  srliw        s7, a6, 2
                  csrrs        a3, 0x340, tp
                  c.addi16sp   sp, 144
                  bne          s2, a3, 357f
                  c.add        s11, t3
                  c.ebreak;c.nop;
                  c.li         s4, 6
                  divw         a2, t5, t6
                  or           t3, s0, sp
                  andi         t2, zero, -408
                  c.addi       a1, 31
                  lui          a6, 983915
356:              beq          sp, tp, 361f
357:              c.addw       s1, a1
                  c.subw       a2, a3
                  blt          a5, s10, 365f
                  remuw        s7, t2, s10
361:              c.addi16sp   sp, 496
                  add          a2, a5, s5
                  beq          ra, s5, 383f
                  csrrs        t1, 0x340, ra
365:              srli         a7, gp, 58
                  beq          zero, a1, 376f
                  c.add        a1, a1
                  and          s7, sp, s7
                  .4byte 0x00100073 # ebreak
                  srli         a7, s8, 33
                  c.nop
                  sra          a1, s10, a3
                  c.slli       gp, 18
                  c.addi4spn   a2, sp, 576
                  .4byte 0x00100073 # ebreak
376:              addiw        t4, s11, 74
                  mulhu        tp, t1, t6
                  div          t3, s1, s9
                  csrrsi       t3, 0x340, 0
                  c.and        a3, a4
                  srai         a7, a2, 21
                  mulhsu       a1, gp, t5
383:              c.beqz       a4, 384f
384:              mulhsu       t6, gp, t2
                  addiw        a4, s1, -132
                  bne          s8, t3, 392f
                  beq          s10, s11, 396f
                  ori          t6, s4, -480
                  ori          a0, gp, 20
                  divw         a7, t0, t3
                  srl          a7, ra, t3
392:              sltiu        a1, s9, 539
                  srlw         t4, a2, s5
                  srli         s1, s7, 44
                  sraw         s2, a4, ra
396:              c.lui        s5, 12
                  bgeu         ra, t3, 402f
                  fence
                  slt          a0, t3, s11
                  c.beqz       a3, 415f
                  sraw         a3, ra, ra
402:              rem          s5, s5, s8
                  srliw        a5, s6, 11
                  ori          t2, a2, 1010
                  lui          s11, 868861
                  c.subw       a1, s0
                  c.mv         a3, a5
                  fence
                  c.srai       a4, 20
                  sllw         a2, a7, s2
                  nop
                  csrrwi       s2, 0x340, 20
                  subw         s8, s10, a1
                  csrrci       s1, 0x340, 0
415:              xor          gp, tp, s6
                  c.addi4spn   s0, sp, 320
                  addw         s1, a4, a7
                  csrrci       t1, 0x340, 0
                  c.bnez       a4, 421f
                  c.andi       a2, 22
421:              c.nop
                  c.sub        a3, a2
                  bne          a6, s10, 432f
                  c.add        tp, t2
                  divuw        s5, a7, s11
                  csrrc        s10, 0x340, s6
                  bgeu         t0, t5, 429f
                  addi         a3, s8, 2029
429:              addw         a1, a4, s6
                  srl          s10, a2, a7
                  mulhu        a0, t3, s5
432:              csrrc        s5, 0x340, s1
                  and          a4, s8, s10
                  c.add        s4, s2
                  c.li         s8, 6
                  sub          a7, s1, s2
                  addiw        t0, gp, -730
                  xor          t0, tp, a0
                  c.and        a4, a5
                  sra          s2, s2, a3
                  addw         zero, a6, gp
                  beq          s2, tp, 446f
                  csrrw        a2, 0x340, a2
                  sraiw        s11, ra, 27
                  c.lui        s5, 11
446:              c.nop
                  c.slli       s1, 4
                  csrrsi       s5, 0x340, 0
                  c.beqz       a3, 468f
                  sraiw        s0, s5, 6
                  c.sub        a4, a5
                  srlw         s4, s5, t2
                  addw         t4, a2, t3
                  sub          t0, s8, a4
                  c.andi       a0, -1
                  c.ebreak;c.nop;
                  csrrsi       a5, 0x340, 0
                  csrrs        s1, 0x340, gp
                  c.srli       a0, 3
                  lui          a4, 453447
                  csrrs        t0, 0x340, zero
                  csrrci       t1, 0x340, 31
                  c.bnez       a0, 471f
                  slliw        a4, ra, 10
                  c.srli       a1, 1
                  bge          t5, s5, 467f
467:              c.subw       s1, s1
468:              sllw         s5, s4, t0
                  slt          s5, a3, zero
                  div          a6, s5, t2
471:              c.addw       a0, a3
                  divuw        t6, a5, t4
                  c.beqz       a5, 482f
                  csrrc        sp, 0x340, s8
                  sltu         a2, a2, t5
                  c.and        s0, a4
                  sraiw        s9, zero, 13
                  blt          t5, tp, 491f
                  slliw        s11, tp, 21
                  divu         s1, s8, a5
                  slt          ra, s2, s9
482:              subw         tp, a7, zero
                  srliw        a5, t3, 23
                  or           tp, a2, s6
                  c.addw       a0, a1
                  srl          t6, s10, tp
                  blt          a1, s9, 489f
                  csrrw        t6, 0x340, t0
489:              fence
                  andi         a3, t3, -914
491:              c.subw       a4, s0
                  c.xor        s1, a4
                  divu         a1, s11, s4
                  c.nop
                  sll          s1, sp, sp
                  c.add        a7, a0
                  rem          s8, t4, s11
                  c.addi16sp   sp, 480
                  nop
                  remw         s8, a5, t0
                  slti         a5, a3, -1581
                  c.srai       s1, 25
                  slliw        sp, s0, 26
                  sraiw        a3, t5, 11
                  ori          t2, t6, -1654
                  remuw        tp, a1, a0
                  or           zero, t0, a3
                  auipc        t0, 89001
                  sub          s5, a4, s4
                  div          t6, a0, s1
                  mul          s1, a5, t5
                  sllw         t3, sp, a3
                  srl          s0, s5, gp
                  csrrsi       t3, 0x340, 21
                  bgeu         s0, a6, 532f
                  c.addw       s1, s1
                  c.bnez       a0, 520f
                  fence
                  add          t6, s1, s10
520:              fence
                  xori         zero, s11, -245
                  c.addi4spn   s1, sp, 224
                  sll          a5, s10, sp
                  c.addi16sp   sp, -16
                  xori         a6, t2, 962
                  subw         ra, zero, t3
                  bltu         zero, s8, 529f
                  c.srli       s0, 12
529:              c.lui        a2, 30
                  c.addi       sp, -1
                  c.addi       s8, 2
532:              bge          a4, t6, 548f
                  sltu         a5, s7, s4
                  c.or         a0, a3
                  .4byte 0x00100073 # ebreak
                  mulhsu       s9, t4, t5
                  c.bnez       a0, 554f
                  srai         ra, a3, 51
                  c.and        a4, a3
                  c.addi4spn   s1, sp, 944
                  sraw         a7, a5, zero
                  c.li         a0, -1
                  addiw        a7, s7, -338
                  c.bnez       a4, 556f
                  c.srli       a5, 31
                  csrrci       gp, 0x340, 15
                  csrrwi       a5, 0x340, 31
548:              .4byte 0x00100073 # ebreak
                  rem          sp, t6, s8
                  fence.i
                  addi         sp, s6, 2045
                  slti         t4, t6, 1178
                  fence.i
554:              c.slli       s11, 14
                  bgeu         s1, zero, 573f
556:              csrrw        t0, 0x340, t5
                  c.addiw      s10, 10
                  addiw        s5, gp, -1641
                  sraw         s9, s8, tp
                  bge          s11, s11, 566f
                  sltiu        a5, a3, 1807
                  c.mv         s10, t3
                  c.sub        a2, a5
                  bge          a3, tp, 574f
                  c.beqz       a1, 571f
566:              fence.i
                  bge          s8, a1, 580f
                  auipc        t6, 476171
                  c.addw       s0, a2
                  c.or         s0, a0
571:              remu         a0, s3, s8
                  c.sub        a2, s0
573:              c.bnez       a3, 579f
574:              addw         s9, t3, t4
                  sltiu        s11, s2, 1451
                  mulhsu       s9, zero, t2
                  srliw        ra, t1, 17
                  c.and        a2, s0
579:              c.li         s9, -1
580:              c.sub        a1, a3
                  c.beqz       a4, 591f
                  csrrsi       a4, 0x340, 0
                  bge          t3, s11, 586f
                  srlw         a2, t1, sp
                  addiw        a3, a4, -1723
586:              c.srai       a5, 27
                  sraw         s10, ra, s6
                  srliw        s2, s7, 1
                  add          a3, t2, s6
                  c.bnez       a3, 595f
591:              mulhsu       t0, a4, t1
                  c.srli       a3, 19
                  c.bnez       a2, 610f
                  c.subw       s0, a1
595:              fence.i
                  c.beqz       s1, 600f
                  c.sub        s0, a1
                  c.add        s2, s11
                  mulw         s8, s5, zero
600:              mulhu        a1, t2, t5
                  and          a2, a4, s8
                  c.subw       a5, a5
                  c.addi16sp   sp, 192
                  and          zero, a0, a3
                  c.and        a1, s1
                  mulhu        t1, s7, s3
                  srli         a4, gp, 62
                  add          s0, s6, s2
                  mulh         s5, s5, a7
610:              auipc        t1, 317139
                  and          s2, gp, t2
                  c.srli       a0, 18
                  c.li         t3, -1
                  slliw        gp, t1, 0
                  la           a5, region_1+794 #start riscv_load_store_hazard_instr_stream_3
                  sb           s10, 105(a5)
                  sb           s8, 105(a5)
                  lbu          s8, -155(a5)
                  sh           t3, 74(a5)
                  div          t2, t0, tp
                  div          s9, s11, t6
                  lw           ra, 74(a5)
                  lbu          a1, 74(a5)
                  lhu          a6, 74(a5)
                  c.addi4spn   a1, sp, 480
                  lb           zero, -35(a5)
                  c.addi16sp   sp, 272
                  lbu          a6, -35(a5)
                  lb           gp, -35(a5)
                  sb           t3, -35(a5)
                  c.mv         s0, t5
                  sb           t1, -35(a5)
                  sb           ra, -35(a5)
                  lb           s4, -35(a5)
                  lbu          a7, -35(a5)
                  sb           zero, -35(a5)
                  lb           s0, -35(a5)
                  lb           t0, -35(a5) #end riscv_load_store_hazard_instr_stream_3
                  divuw        gp, s2, a5
                  .4byte 0x00100073 # ebreak
                  slli         s11, a0, 5
                  .4byte 0x00100073 # ebreak
                  c.beqz       a4, 635f
                  c.addw       s0, s0
                  c.andi       a4, -1
                  mulhsu       s0, s9, zero
                  remu         t1, ra, zero
                  div          s10, sp, t5
                  csrrci       s7, 0x340, 0
                  sraw         s1, s7, a1
                  fence
                  slti         t3, s1, 1520
                  c.mv         s8, t3
                  ori          a1, s4, 1968
                  addi         a7, sp, 1464
                  .4byte 0x00100073 # ebreak
                  c.ebreak;c.nop;
                  c.add        s7, t4
635:              add          gp, tp, s5
                  andi         a3, s2, -297
                  c.srli       a4, 11
                  mul          t6, s7, s4
                  .4byte 0x00100073 # ebreak
                  srliw        s5, a7, 16
                  sraw         a3, s1, s11
                  c.beqz       s1, 654f
                  addi         s4, a5, -1067
                  remu         a1, t6, a7
sub_1_29:         jal          s10, 4f
0:                jal          t1, 2f
1:                jal          a5, 11f
2:                c.j          9f
3:                c.j          10f
4:                jal          a2, 5f
5:                jal          ra, 7f
6:                c.j          1b
7:                c.j          3b
8:                c.j          0b
9:                c.j          6b
10:               c.j          8b
11:               c.addi       t6, 12
                  addiw        s10, sp, 1872
                  sllw         s9, a3, s0
                  srai         a1, s0, 12
                  xor          s11, zero, t0
                  slti         s4, t6, -515
                  addw         t6, t0, a6
                  auipc        a4, 815091
                  csrrs        a7, 0x340, s4
                  sltiu        t2, s3, 2005
654:              c.ebreak;c.nop;
                  csrrsi       s1, 0x340, 0
                  auipc        a2, 291543
                  add          tp, s1, a2
                  or           s8, s7, t2
                  c.srai       s0, 11
                  xori         s0, ra, -543
                  csrrci       s11, 0x340, 0
                  c.addi16sp   sp, 64
                  bltu         a5, s0, 665f
                  sraiw        a5, a1, 10
665:              div          t6, s4, ra
                  c.mv         a7, s5
                  xori         s11, t5, -291
                  sltiu        t3, t3, 1913
                  srli         t3, s5, 21
                  sraw         a6, s1, gp
                  bne          sp, s7, 681f
                  slli         a0, a5, 29
                  remw         tp, s11, s11
                  c.or         a5, a4
                  mulhu        t4, t4, s4
                  addiw        s0, s8, -2021
                  srai         a4, s7, 47
                  c.subw       s1, a5
                  c.addw       a3, a5
                  csrrci       a4, 0x340, 30
681:              c.beqz       s1, 683f
                  csrrc        t6, 0x340, t6
683:              mulhsu       a3, s11, a1
                  c.sub        a5, a5
                  csrrw        s10, 0x340, s11
                  sltu         s8, a7, s6
                  c.srli       a5, 17
                  mulh         a2, s2, a4
                  rem          tp, a4, sp
                  csrrc        s0, 0x340, ra
                  remu         a0, s8, a0
                  la           t4, region_1+164 #start load_store_instr_stream_2
                  lb           s0, 44(t4)
                  la           s9, region_1+1476 #start load_store_instr_stream_4
                  lb           t2, -99(s9)
                  la           s10, region_1+1752 #start load_store_instr_stream_1
                  la           a0, region_1+1092 #start load_store_instr_stream_0
                  sb           a0, 240(s9)
                  lh           t1, 146(t4)
                  lhu          tp, -236(s10)
                  la           sp, region_1+525 #start load_store_instr_stream_3
                  sb           a3, -24(a0)
                  lhu          ra, -36(s10)
                  lb           s7, 175(s9)
                  lb           s5, -15(t4)
                  lhu          t6, -158(s10)
                  sb           zero, -3(t4)
                  lbu          s4, -62(s9)
                  lb           s2, 6(a0)
                  lh           a6, -1(sp)
                  sh           a1, 148(t4)
                  lh           gp, 55(sp)
                  lhu          t6, 36(s10)
                  lb           a6, 75(t4)
                  lbu          a3, 97(sp)
                  lb           s7, -27(a0)
                  sb           zero, 30(a0)
                  lbu          a2, 130(sp)
                  lb           s8, 35(sp)
                  lbu          t6, 1(s10) #end load_store_instr_stream_1
                  lb           t0, -210(sp)
                  lb           t2, -13(s9)
                  sh           gp, 222(t4)
                  lb           s0, 199(t4)
                  lbu          a6, 37(a0)
                  sb           t5, 251(sp) #end load_store_instr_stream_3
                  lhu          t1, 148(t4) #end load_store_instr_stream_2
                  sb           a6, -61(a0)
                  lb           s0, -75(s9) #end load_store_instr_stream_4
                  lh           t3, 58(a0) #end load_store_instr_stream_0
                  c.addw       s0, a3
                  remuw        a0, a6, t1
                  c.ebreak;c.nop;
                  c.lui        s10, 2
                  sra          s5, s5, a0
                  c.sub        a3, a2
                  xori         a0, s5, 215
                  c.bnez       a0, 700f
700:              slliw        s1, t6, 7
                  bge          t5, zero, 709f
                  lui          t6, 161789
                  bge          ra, a6, 713f
                  addw         s8, s8, a4
                  nop
                  c.beqz       a4, 711f
                  addiw        a2, s3, -1204
                  srliw        s1, s2, 4
709:              rem          t2, s7, a7
                  c.andi       a3, 24
711:              mulh         a3, ra, a2
                  c.lui        s4, 2
713:              addi         s10, t5, 467
                  lui          t1, 953043
                  and          a2, s9, a2
                  ori          t0, t4, 1329
                  lui          a3, 673195
                  sraiw        s2, t4, 16
                  sraw         t3, s5, s7
                  sraw         a6, s9, a7
                  sra          a6, tp, sp
                  slti         s9, zero, 1814
                  c.ebreak;c.nop;
                  sra          a1, s7, s10
                  c.beqz       a4, 744f
                  c.srai       a4, 15
                  mulh         t4, ra, s0
                  slliw        a4, s11, 17
                  mulhsu       tp, s2, s2
                  subw         t0, gp, t0
                  andi         a0, s1, 984
                  addi         gp, s2, 940
                  xori         t4, a1, 1718
                  c.srai       a1, 20
                  c.addiw      s10, 19
                  c.srai       a4, 9
                  fence
                  addiw        s0, a2, 1980
                  bge          t6, ra, 741f
                  fence
741:              auipc        t1, 495147
                  sub          t6, s2, s6
                  mulw         s9, s11, s4
744:              or           s4, t6, s5
                  csrrwi       a6, 0x340, 21
                  sra          s9, s0, s6
                  mulhu        s7, tp, s4
                  c.nop
                  sra          s9, a1, sp
                  c.beqz       a5, 759f
                  auipc        t3, 629143
                  xor          s4, s1, a4
                  andi         s1, t3, 764
                  ori          a7, t6, 1784
                  sll          a6, s1, gp
                  and          s8, t5, s3
                  fence.i
                  sub          zero, s0, a6
759:              csrrsi       a0, 0x340, 14
                  sllw         s9, s11, s11
                  sllw         a5, s8, t2
                  addi         s2, tp, 674
                  mulw         s0, t4, a1
                  addw         a2, sp, s5
                  remuw        sp, s6, a6
                  or           a1, tp, t4
                  beq          zero, a4, 784f
                  c.and        s0, a5
                  c.mv         t6, s2
                  slt          t6, a2, t0
                  csrrsi       t4, 0x340, 0
                  c.andi       a3, 4
                  or           s0, s6, a3
                  or           a6, a2, s11
                  remw         s7, a0, s5
                  divw         sp, s7, t4
                  add          tp, s11, t5
                  and          zero, s3, t2
                  ori          s5, t1, 929
                  slli         t6, a7, 35
                  subw         a4, zero, t6
                  csrrwi       t6, 0x340, 4
                  c.addi       t3, -1
784:              c.and        a2, a3
                  sraiw        zero, gp, 30
                  addw         zero, a2, t4
                  xor          t0, s3, s5
                  c.lui        s8, 10
                  addiw        a2, a0, -437
                  mulhsu       gp, a2, a5
                  mul          s8, s9, t3
                  srai         a7, s6, 39
                  slti         a4, a4, -64
                  mulw         a7, a4, s10
                  csrrsi       s2, 0x340, 30
                  remw         s7, s6, a1
                  subw         s9, sp, s9
                  srli         s5, gp, 18
                  add          t4, sp, t4
                  fence
                  slli         s1, s2, 48
                  c.or         a0, a1
                  addi         s0, a0, 368
                  remu         tp, s3, s0
                  sllw         t6, gp, gp
                  div          a3, s11, a2
                  c.or         a1, s0
                  c.ebreak;c.nop;
                  divw         s7, tp, s11
                  c.li         t3, 3
                  c.srli       s1, 8
                  mulw         s11, s0, s9
                  csrrs        a3, 0x340, t5
                  c.addiw      s7, 31
                  lui          sp, 472807
                  c.or         a3, a5
                  c.ebreak;c.nop;
                  c.li         tp, -1
                  xor          sp, a5, s9
                  c.beqz       a2, 840f
                  c.xor        a3, a5
                  srl          t6, gp, s2
                  sll          s0, s6, s9
                  c.or         s0, a0
                  remw         a0, s6, a0
                  mulh         a0, a5, a6
                  csrrw        t6, 0x340, zero
                  addiw        s5, a2, -235
                  sraiw        a0, zero, 17
                  slli         t3, t6, 6
                  csrrwi       s0, 0x340, 15
                  divu         a4, gp, ra
                  mul          t1, s8, s9
                  bltu         t1, s11, 853f
                  addiw        s10, t0, -1253
                  csrrci       t1, 0x340, 0
                  csrrci       s7, 0x340, 0
                  c.andi       a4, 13
                  csrrs        gp, 0x340, t3
840:              addw         s11, s9, zero
                  srai         s11, s1, 8
                  c.mv         s2, s10
                  csrrw        gp, 0x340, a4
                  c.addi4spn   a0, sp, 16
                  rem          sp, s11, zero
                  c.addi16sp   sp, -16
                  sraw         s4, a1, a6
                  rem          s2, tp, a0
                  c.addi16sp   sp, -16
                  slli         a6, s2, 30
                  c.or         s0, a4
                  c.slli       sp, 23
853:              bltu         s0, s6, 854f
854:              addw         gp, s2, s5
                  bgeu         a2, s3, 857f
                  c.li         ra, -1
                  la           s7, region_0+570 #start load_store_instr_stream_1
                  la           s11, region_1+1829 #start load_store_instr_stream_0
                  lbu          sp, 113(s7)
                  lb           a7, -69(s7)
                  lb           a6, 187(s7)
                  lbu          s0, -1620(s11)
                  lw           zero, -186(s7)
                  sb           s10, -440(s11)
                  lb           t3, -73(s7)
                  lbu          a0, 186(s7)
                  lbu          t0, 196(s7)
                  lb           t4, -320(s11)
                  sb           sp, -67(s7)
                  lbu          gp, 142(s7) #end load_store_instr_stream_1
                  lbu          s4, -1363(s11)
                  lh           s5, -1735(s11) #end load_store_instr_stream_0
857:              xori         a4, s10, -160
                  bgeu         s3, a2, 864f
                  c.andi       a3, 20
                  nop
                  srlw         s0, a1, s1
                  slt          s9, s6, t5
                  add          a5, a3, s3
864:              blt          t4, s3, 882f
                  addiw        s5, t0, 637
                  bne          s6, ra, 881f
                  and          a7, s5, s10
                  srl          t1, s10, s8
                  nop
                  sllw         sp, s5, a5
                  c.addi       tp, 14
                  sraw         s9, s4, s10
                  and          s11, t2, gp
                  srli         a0, t4, 37
                  c.and        a2, s0
                  c.srai       a4, 20
                  csrrsi       s1, 0x340, 0
                  remuw        a4, a2, tp
                  beq          a4, t0, 888f
                  c.or         a2, s0
881:              mul          s2, s3, t6
882:              c.subw       a5, s0
                  csrrw        a5, 0x340, a7
                  remw         a7, s11, t5
                  sra          s8, a1, s9
                  sltu         t6, s3, s11
                  bne          s9, s7, 896f
888:              csrrci       a6, 0x340, 22
                  .4byte 0x00100073 # ebreak
                  addi         t0, t2, 1911
                  srai         a3, a5, 40
                  and          a6, s6, s4
                  addiw        a4, s1, 1271
                  mulhsu       a7, a5, s0
                  ori          t6, t6, -788
896:              addi         tp, t1, 1187
                  mul          s0, zero, s6
                  lui          a3, 110827
                  sltu         s8, s6, tp
                  c.bnez       a3, 913f
                  csrrw        a5, 0x340, t3
                  sltu         t6, t0, a2
                  csrrc        a6, 0x340, a1
                  fence.i
                  .4byte 0x00100073 # ebreak
                  remu         t0, a4, a0
                  csrrsi       zero, 0x340, 7
                  sltiu        ra, s6, 93
                  c.slli       s11, 2
                  c.nop
                  c.srai       a0, 26
                  remuw        s2, s0, s6
913:              or           a6, s1, gp
                  c.addi       s8, 7
                  c.lui        a7, 1
                  divuw        a4, s7, gp
                  addi         a1, s9, 1984
                  c.lui        t2, 3
                  mulhu        s8, a7, s0
                  rem          a4, s2, s3
                  remw         s9, s3, t5
                  c.addw       a4, s1
                  slliw        a7, s5, 12
                  c.xor        a5, a0
                  c.ebreak;c.nop;
                  bltu         t1, s7, 943f
                  rem          t3, sp, sp
                  srai         a0, s1, 6
                  sltu         t2, t3, a0
                  c.addi       t4, 26
                  c.or         a4, a1
                  csrrc        s11, 0x340, t4
                  c.andi       a3, 0
                  sllw         s2, a6, t5
                  xori         tp, a7, -647
                  divw         s2, s5, a0
                  c.li         a4, -1
                  and          gp, a1, s7
                  csrrsi       t6, 0x340, 4
                  sraiw        t2, s1, 23
                  lui          a5, 892314
                  mul          t0, a1, s8
943:              subw         s7, a0, t6
                  c.or         s1, s1
                  auipc        s0, 216489
                  csrrs        s4, 0x340, a4
                  divw         ra, s5, t2
                  srliw        tp, s6, 30
                  blt          t6, a7, 966f
                  c.addi16sp   sp, -16
                  blt          t0, s6, 953f
                  div          a1, s7, a2
953:              addiw        s10, s9, 681
                  subw         zero, t1, a3
                  c.andi       a0, -1
                  srlw         s10, t1, t2
                  c.li         s9, 16
                  c.andi       s0, -1
                  fence
                  sub          s8, s5, a6
                  c.and        a5, s0
                  c.srai       a2, 6
                  mulhsu       ra, t3, t3
                  c.or         a5, a0
                  div          a5, s9, sp
966:              sltu         a0, a1, t2
                  c.subw       a1, a1
                  c.srai       a4, 3
                  divuw        s11, a3, s3
                  c.beqz       a4, 976f
                  ori          t4, t1, 972
                  csrrci       t2, 0x340, 0
                  c.lui        t3, 8
                  ori          a7, gp, 759
                  sra          s11, s8, s4
976:              c.mv         s1, a0
                  c.addiw      tp, -1
                  c.srli       a3, 11
                  c.srai       a5, 1
                  srl          a3, s7, t1
                  c.or         a3, a1
                  mulhsu       a7, s0, s9
                  srli         t1, s4, 52
                  c.subw       a1, s1
                  rem          a5, sp, s2
                  slli         s4, s4, 19
                  sraw         t2, s6, a0
                  mulh         s0, s6, gp
                  csrrc        t0, 0x340, s1
                  c.andi       a4, -1
                  mulhu        t1, t6, s7
                  c.andi       a1, -1
                  .4byte 0x00100073 # ebreak
                  csrrs        s4, 0x340, t3
                  addi         s4, t3, 546
                  bne          s3, sp, 1008f
                  mulw         s11, a0, t0
                  and          s9, s2, s6
                  c.addi16sp   sp, -16
                  c.and        a4, a2
                  c.nop
                  or           a2, t2, s10
                  csrrs        a4, 0x340, s7
                  addw         s8, s8, a4
                  sll          s0, a2, sp
                  ori          t0, s4, 1740
                  c.addi4spn   a1, sp, 368
1008:             divu         a6, sp, s10
                  c.sub        a0, a0
                  ori          a4, a5, -1484
                  sltu         s4, sp, s7
                  sub          zero, a0, t4
                  c.beqz       s1, 1029f
                  xor          a1, t6, tp
                  sra          a5, a2, a6
                  c.bnez       a1, 1026f
                  c.or         s1, s1
                  sraiw        s0, ra, 9
                  c.addi16sp   sp, 320
                  remu         t1, s1, sp
                  auipc        t4, 656905
                  auipc        a6, 911215
                  csrrci       sp, 0x340, 0
                  andi         t2, a3, -1648
                  div          a0, gp, gp
1026:             c.nop
                  sraw         s9, s9, a7
                  bltu         a1, a6, 1038f
1029:             slt          a3, s2, a4
                  c.mv         s8, s1
                  sllw         s9, s4, s3
                  c.subw       a3, a2
                  divuw        a3, s2, a1
                  mul          zero, t6, a1
                  div          a3, a0, s0
                  auipc        gp, 613354
                  c.and        a2, a3
1038:             slti         a4, s0, -2027
                  subw         s2, s3, a6
                  c.addi4spn   a2, sp, 608
                  csrrsi       a0, 0x340, 0
                  remw         s2, a3, s8
                  csrrwi       a7, 0x340, 29
                  auipc        gp, 599162
                  bgeu         t6, s9, 1053f
                  slti         s10, s0, -181
                  slti         t2, s11, 1638
                  and          a4, s1, s7
                  sltiu        t3, s7, -459
                  srli         s1, zero, 53
                  sll          s8, a4, zero
                  c.and        a3, a5
1053:             lui          zero, 695281
                  addiw        s0, s1, 411
                  sllw         t3, s10, a0
                  sll          a2, a3, t0
                  slli         t3, t6, 11
                  srl          s0, s9, s6
                  sltiu        t3, s11, 624
                  andi         s4, s11, 1094
                  lui          a4, 724903
                  c.or         a1, a1
                  xori         t4, t1, -891
                  bltu         s4, t3, 1084f
                  slli         t0, a2, 24
                  c.srli       a5, 30
                  addiw        s5, t3, 825
                  divuw        s0, a4, s7
                  c.addi16sp   sp, -16
                  srliw        gp, a7, 14
                  csrrwi       a7, 0x340, 1
                  rem          a5, s7, t3
                  mulhsu       a3, s7, a3
                  c.addi       s4, -1
                  bltu         s3, a1, 1076f
1076:             csrrc        a7, 0x340, a5
                  fence
                  bne          s7, s2, 1097f
                  blt          s7, t2, 1083f
                  c.srai       s1, 31
                  ori          sp, tp, -420
                  c.nop
1083:             srai         s5, t4, 7
1084:             bltu         a5, ra, 1089f
                  .4byte 0x00100073 # ebreak
                  c.bnez       a5, 1104f
                  bge          a7, t4, 1093f
                  csrrs        t3, 0x340, a2
1089:             c.addiw      s7, -1
                  .4byte 0x00100073 # ebreak
                  bgeu         s8, a2, 1100f
                  c.ebreak;c.nop;
1093:             fence
                  xor          a6, s2, s6
                  add          s5, s2, s9
                  sra          s8, a6, a1
1097:             c.lui        a7, 12
                  c.xor        s0, a5
                  c.add        a5, t3
1100:             addiw        s11, sp, 286
                  blt          a5, a0, 1110f
                  bltu         a5, s7, 1117f
                  c.addiw      t2, -1
1104:             divw         s1, t4, s1
                  bne          a3, s5, 1115f
                  c.beqz       a3, 1125f
                  csrrc        s2, 0x340, s10
                  c.addi16sp   sp, 416
                  xor          s0, t6, s6
1110:             csrrs        t1, 0x340, s9
                  divw         ra, s8, a1
                  c.beqz       a5, 1113f
1113:             c.or         a3, a1
                  bltu         a6, a0, 1117f
1115:             c.ebreak;c.nop;
                  or           s8, s5, a0
1117:             blt          a6, t4, 1119f
                  c.nop
1119:             slli         t6, a5, 61
                  fence
                  lui          ra, 1024554
                  slti         a1, t4, -848
                  rem          t2, t0, s11
                  .4byte 0x00100073 # ebreak
1125:             csrrsi       t6, 0x340, 25
                  sll          s4, s1, a2
                  andi         tp, s5, 1774
                  sraiw        t1, t5, 15
                  sltu         t3, s9, s10
                  srli         s2, s6, 7
                  csrrw        t1, 0x340, s5
                  divu         t6, t3, t5
                  csrrs        t2, 0x340, s7
                  srai         s8, a3, 29
                  c.andi       a3, 10
                  ori          t3, a5, 1456
                  sraiw        a1, t2, 11
                  blt          gp, s9, 1140f
                  srli         s5, ra, 46
1140:             bne          a4, a5, 1146f
                  c.addi16sp   sp, 96
                  ori          a5, s8, 303
                  csrrwi       zero, 0x340, 11
                  sub          a6, ra, tp
                  subw         t4, a3, s8
1146:             c.mv         a3, ra
                  andi         a6, s0, -1842
                  srl          sp, t4, gp
                  xori         s10, t5, -1328
                  srli         s9, t3, 23
                  remuw        a2, a7, s7
                  c.slli       a3, 28
                  xori         t4, a3, -1810
                  bgeu         s0, a3, 1159f
                  c.bnez       a0, 1157f
                  addiw        zero, a3, 954
1157:             c.li         tp, 31
                  bge          tp, ra, 1167f
1159:             srai         s4, s6, 36
                  rem          a4, tp, t2
                  sra          a6, a5, t1
                  remuw        a3, a5, s10
                  slliw        t0, gp, 31
                  xor          t4, a3, s6
                  lui          s0, 737736
                  sraw         t6, s11, s3
1167:             mulhu        s5, s2, a0
                  c.sub        a4, s1
                  fence.i
                  remu         s8, sp, t5
                  addi         s10, t6, -1448
                  slli         s1, a0, 35
                  remuw        s8, a6, s11
                  remuw        a4, sp, s4
                  divw         t6, t0, s7
                  remuw        t3, a4, a0
                  mulhsu       a5, a5, s6
                  c.mv         t6, s8
                  rem          s2, s7, s0
                  ori          t6, ra, 1926
                  c.addiw      s9, -1
                  srli         a6, a0, 11
                  mulw         a2, s0, s8
                  c.addi4spn   a3, sp, 288
                  mulw         t4, t1, s2
                  csrrw        gp, 0x340, t4
                  mulh         t0, s11, s8
                  or           a4, s2, ra
                  srlw         s4, s11, tp
                  csrrwi       s5, 0x340, 22
                  and          a2, t6, s10
                  c.subw       s1, a2
                  csrrsi       s10, 0x340, 30
                  c.addi4spn   s1, sp, 240
                  slli         s1, t2, 54
                  xori         a1, t2, -868
                  add          a6, tp, s6
                  sraiw        t0, sp, 23
                  csrrsi       gp, 0x340, 7
                  bne          a2, a0, 1201f
1201:             csrrs        s11, 0x340, s5
                  remuw        zero, a0, a5
                  srlw         s7, a5, a6
                  subw         t3, a2, s0
                  mulh         a2, a5, s7
                  mul          sp, zero, a5
                  csrrwi       t3, 0x340, 1
                  addiw        a6, s5, -1933
                  c.add        s9, s9
                  fence.i
                  divw         s1, s10, a2
                  xori         a3, a0, 353
                  c.slli       sp, 21
                  csrrci       s8, 0x340, 0
                  remuw        s8, gp, s7
                  srlw         zero, a6, tp
                  xor          s7, a3, s2
                  and          a6, s9, a1
                  remuw        s9, s10, s10
                  csrrwi       s5, 0x340, 11
                  fence.i
                  addiw        s10, a4, -1024
                  sltu         s9, s10, s5
                  sra          s10, s10, s6
                  fence.i
                  mul          a0, t1, t1
                  c.nop
                  csrrwi       s11, 0x340, 7
                  c.li         s9, -1
                  or           a5, t2, s4
                  bltu         a2, gp, 1243f
                  c.mv         t4, s6
                  slliw        sp, a6, 11
                  add          a6, a0, t1
                  c.subw       a4, a5
                  c.addiw      s8, 13
                  slliw        a7, t3, 16
                  c.addi       tp, -1
                  ori          a2, s1, 1686
                  sra          s8, t1, sp
                  sub          a4, a7, s3
                  auipc        a7, 923021
1243:             blt          s1, t6, 1248f
                  c.addiw      t1, 4
                  c.srai       s0, 7
                  c.ebreak;c.nop;
                  c.beqz       a1, 1265f
1248:             c.or         s0, a1
                  c.li         a2, -1
                  c.addiw      a5, -1
                  c.addiw      s1, 10
                  divu         s1, s9, t1
                  mulhsu       a7, gp, zero
                  c.subw       s0, a2
                  divuw        tp, zero, s7
                  csrrwi       t2, 0x340, 6
                  srai         s1, s6, 38
                  divu         t3, s8, t0
                  bne          t1, zero, 1269f
                  c.slli       a5, 21
                  c.mv         t6, s5
                  slt          t3, sp, a6
                  divu         t3, s9, t1
                  addi         t0, s9, 492
1265:             sraw         s8, a5, a3
                  c.sub        s0, s0
                  xori         s1, a4, -905
                  mulhsu       a6, s3, s3
1269:             c.subw       a1, s0
                  slli         a5, s1, 29
                  mul          t4, t0, a5
                  c.add        s1, s2
                  c.add        a5, a7
                  sraw         t2, a1, t3
                  remu         s0, a5, s0
                  remw         a3, s10, a6
                  csrrw        t6, 0x340, s11
                  csrrwi       a6, 0x340, 28
                  csrrw        s4, 0x340, s4
                  c.srli       a0, 28
                  csrrci       sp, 0x340, 0
                  sltiu        t3, gp, 1560
                  mulhu        a7, t6, a2
                  c.bnez       a1, 1300f
                  fence
                  ori          t4, a0, 867
                  srai         s7, s0, 20
                  c.addi       s8, 4
                  sll          s7, sp, a1
                  sraw         tp, t3, s0
                  c.addi4spn   a0, sp, 912
                  or           t6, gp, s8
                  c.ebreak;c.nop;
                  or           t3, s7, t4
                  fence.i
                  slli         s4, t2, 54
                  csrrci       s10, 0x340, 9
                  c.or         a5, a4
                  c.beqz       a5, 1300f
1300:             c.li         a2, -1
                  srl          s7, t3, s9
                  add          a3, s3, t0
                  c.sub        a3, s1
                  sraw         t4, s8, a1
                  sltu         s10, a3, t4
                  add          gp, s2, a4
                  c.addi16sp   sp, 144
                  srliw        a2, s10, 23
                  c.or         a2, a2
                  ori          a7, t0, 1315
                  csrrc        t4, 0x340, ra
                  c.slli       a6, 2
                  csrrs        s7, 0x340, s3
                  c.and        a2, a1
                  mulhu        t3, t4, t1
                  c.subw       a5, a5
                  slli         s10, t4, 27
                  andi         s1, s3, 438
                  csrrwi       ra, 0x340, 14
                  ori          s7, s2, -1172
                  addw         zero, t6, t3
                  .4byte 0x00100073 # ebreak
                  addiw        s8, a7, 493
                  mul          a0, s4, s8
                  c.add        s2, s7
                  c.add        t0, ra
                  c.ebreak;c.nop;
                  fence.i
                  c.xor        a1, a3
                  nop
                  mulhsu       a3, s5, a1
                  srli         t4, t0, 5
                  or           s2, s7, s8
                  srli         t4, a2, 16
                  srlw         t4, t2, s8
                  divw         s1, s8, s0
                  csrrw        a5, 0x340, s4
                  blt          s4, s8, 1347f
                  divuw        zero, s6, s10
                  nop
                  xori         s8, a1, 1502
                  addi         s9, sp, 803
                  slli         s2, gp, 61
                  c.and        a0, a0
                  c.ebreak;c.nop;
                  fence
1347:             mulhsu       s2, s1, s5
                  srlw         t2, tp, s10
                  nop
                  addi         s5, t0, 1905
                  and          s0, s7, gp
                  srliw        s9, t3, 17
                  slti         a6, s8, 515
                  or           t1, ra, a2
                  c.slli       t1, 19
                  c.srai       a2, 19
                  mulh         a4, a4, t5
                  fence
                  c.mv         t6, gp
                  remuw        t1, tp, ra
                  div          a4, t3, sp
                  or           zero, s8, t6
                  sraw         t1, t5, t5
                  divw         a0, s2, s4
                  c.nop
                  bge          s11, s7, 1385f
                  beq          a6, t1, 1382f
                  c.addw       a1, a5
                  sra          t3, t5, s4
                  addi         t0, s3, -2036
                  bge          gp, t1, 1390f
                  xori         s8, a2, -1319
                  div          a4, s9, s7
                  remu         a5, a2, a1
                  sraw         t4, a3, a1
                  add          a4, s10, t4
                  sltiu        s9, s2, 817
                  c.bnez       a3, 1380f
                  c.andi       a3, 31
1380:             divu         t4, s11, t5
                  xori         s9, s11, 1778
1382:             xori         ra, s11, -1616
                  srliw        a4, s7, 8
                  .4byte 0x00100073 # ebreak
1385:             c.ebreak;c.nop;
                  srliw        gp, s4, 20
                  and          sp, t4, t6
                  c.lui        t6, 13
                  sraiw        a6, a3, 15
1390:             slliw        s5, t0, 9
                  nop
                  sltu         tp, s6, t0
                  divu         s1, gp, a3
                  c.srai       a5, 6
                  csrrs        s9, 0x340, s2
                  c.addi       a1, 6
                  mulhu        gp, s0, a1
                  lui          a0, 503997
                  divuw        ra, tp, s0
                  c.andi       a5, 26
                  csrrs        a2, 0x340, s2
                  xor          s4, s8, a3
                  bltu         t1, a6, 1405f
                  nop
1405:             nop
                  srai         s10, t2, 55
                  fence.i
                  c.li         t6, 23
                  xor          a5, a3, s10
                  remu         s8, tp, gp
                  slt          zero, s5, s2
                  sub          t0, t6, s11
                  addw         t1, t1, ra
                  fence.i
                  mulw         s5, t2, s1
                  c.slli       s0, 19
                  add          s4, t2, a7
                  rem          t3, t5, t5
                  remuw        s9, t3, gp
                  csrrsi       s11, 0x340, 24
                  c.xor        a5, a0
                  c.addi       t3, -1
                  c.addi       s2, -1
                  sll          sp, t6, a6
                  remu         a5, a1, s2
                  c.sub        a4, a0
                  sll          zero, a6, s6
                  c.and        a1, a4
                  add          s4, a7, a6
                  srlw         tp, a5, s10
                  bge          a2, a7, 1434f
                  sraiw        tp, s10, 6
                  sra          s10, a5, s5
1434:             remw         s1, s1, t2
                  c.add        a3, a7
                  fence
                  lui          t0, 885796
                  divw         zero, s2, a4
                  c.addi       s7, 11
                  remu         s5, s7, t5
                  mulhsu       a1, sp, a4
                  divuw        t2, t5, gp
                  srli         a4, s6, 47
                  xor          t2, a3, t1
                  c.andi       a1, 15
                  c.mv         t4, s2
                  bne          s2, t3, 1452f
                  c.add        s8, s4
                  c.mv         s10, t4
                  c.bnez       a2, 1470f
                  c.addiw      ra, -1
1452:             bne          s11, s3, 1458f
                  remu         t6, s7, t5
                  addi         t4, a6, -358
                  mulh         s10, zero, s11
                  addi         a3, a6, 1766
                  srl          ra, s7, t5
1458:             subw         a0, s10, s8
                  c.add        t0, t5
                  csrrc        a5, 0x340, a1
                  c.addw       s1, a2
                  c.add        sp, a0
                  srl          gp, s2, t2
                  c.nop
                  c.sub        a3, a3
                  fence
                  c.mv         s10, a6
                  c.srai       a2, 6
                  remuw        s0, gp, s6
1470:             slti         t6, s5, 1801
                  bgeu         s9, a3, 1479f
                  and          a7, a6, a0
                  srlw         gp, a5, a2
                  bne          a5, t4, 1487f
                  lui          s2, 752018
                  remu         t6, s5, t3
                  sub          zero, s6, s10
                  rem          s5, gp, ra
1479:             c.xor        a2, a0
                  c.mv         a7, s2
                  srai         s8, t5, 54
                  c.xor        s0, a1
                  c.addiw      a1, -1
                  csrrwi       a7, 0x340, 16
                  rem          t2, a0, a3
                  c.andi       a5, 21
1487:             csrrc        a0, 0x340, s5
                  c.subw       a5, a2
                  xor          zero, s1, t0
                  remu         a7, a1, zero
                  subw         s11, a2, s8
                  c.srai       a5, 15
                  c.addiw      a6, -1
                  divw         t3, a7, s4
                  fence
                  remu         s8, a2, t0
                  addw         gp, ra, t0
                  c.bnez       a3, 1502f
                  mulhsu       a0, gp, s8
                  divuw        t3, gp, a3
                  mul          s11, s10, a6
1502:             srli         tp, sp, 62
                  slli         zero, t4, 11
                  csrrs        a6, 0x340, sp
                  slti         zero, s10, -690
                  c.bnez       a1, 1508f
                  c.addi       s10, -1
1508:             sltu         gp, s3, s0
                  c.nop
                  c.addi       s9, 27
                  mulw         s11, t0, s3
                  ori          a5, s4, -778
                  sraw         s0, t4, a7
                  srli         t2, t4, 28
                  addw         a5, a0, s7
                  c.lui        a4, 28
                  c.srai       s1, 15
                  c.lui        s7, 3
                  add          a2, t6, t5
                  c.or         s0, a4
                  lui          a5, 838855
                  mulw         t4, t3, zero
                  nop
                  divu         s1, s1, s6
                  sraw         gp, sp, t6
                  csrrc        a6, 0x340, t4
                  mulhu        t0, a1, t1
                  and          t2, a3, sp
                  c.or         a1, s0
                  add          t0, sp, a1
                  c.and        s1, a5
                  divuw        a3, ra, gp
                  remu         a4, a6, gp
                  .4byte 0x00100073 # ebreak
                  ori          a2, t4, -2011
                  add          s11, a4, t4
                  c.or         a4, a0
                  xor          s5, a4, a4
                  slliw        a1, a7, 0
                  xori         s4, zero, -960
                  c.or         a4, s1
                  remw         sp, t2, s3
                  mulhu        t6, s3, ra
                  srl          a2, a5, s8
                  mulh         s2, gp, t1
                  slt          a2, s8, s1
                  mulhsu       t6, a4, a7
                  and          a1, t3, t1
                  srlw         s10, ra, t0
                  ori          a0, gp, -47
                  c.sub        a3, a1
                  addiw        s8, s5, 311
                  addi         a3, s7, -12
                  slti         a1, s9, 1735
                  c.nop
                  .4byte 0x00100073 # ebreak
                  remu         zero, a4, t2
                  c.add        s10, s2
                  srl          a6, a1, s7
                  srli         zero, s2, 16
                  c.beqz       a0, 1567f
                  bne          s5, s6, 1572f
                  andi         sp, s11, -774
                  csrrc        gp, 0x340, s5
                  c.bnez       s1, 1574f
                  xori         a5, s3, -228
1567:             slli         ra, s2, 33
                  c.srai       a4, 1
                  ori          t1, t4, 1628
                  csrrw        s8, 0x340, a7
                  nop
1572:             c.and        a4, a5
                  divw         tp, gp, a3
1574:             csrrw        gp, 0x340, a3
                  sltiu        a7, s2, 1242
                  c.or         a3, a5
                  sraiw        sp, s5, 13
                  c.li         s4, 26
                  c.srli       a3, 19
                  mulhsu       t1, s3, s0
                  c.or         a2, a0
                  c.li         s9, -1
                  xor          t4, t5, a7
                  slt          a7, t2, ra
                  .4byte 0x00100073 # ebreak
                  c.beqz       a2, 1603f
                  c.xor        a3, a5
                  c.add        t1, t4
                  xor          a2, t2, s6
                  mulhu        s1, s2, a0
                  srl          gp, a0, gp
sub_1_35:         jal          s10, 21f
0:                c.j          12f
1:                jal          s7, 11f
2:                jal          ra, 1b
3:                c.j          26f
4:                c.j          3b
5:                c.j          10f
6:                c.j          20f
7:                c.j          8f
8:                c.j          19f
9:                c.j          25f
10:               c.j          13f
11:               jal          t1, 24f
12:               jal          ra, 14f
13:               c.j          15f
14:               c.j          18f
15:               jal          ra, 7b
16:               jal          ra, 5b
17:               c.j          2b
18:               jal          a6, 16b
19:               jal          t1, 23f
20:               jal          a2, 17b
21:               c.j          22f
22:               c.j          9b
23:               c.j          4b
24:               jal          ra, 0b
25:               c.j          6b
26:               divuw        t6, a4, t4
                  c.sub        a2, s1
                  addiw        ra, gp, -701
                  sltu         t4, a5, a4
                  srai         s8, a0, 30
                  csrrc        s2, 0x340, s6
                  remuw        a3, a3, t0
                  blt          s9, s1, 1607f
                  bge          sp, a0, 1601f
                  ori          a5, s2, 633
1601:             subw         t3, a2, s3
                  c.and        a2, a2
1603:             rem          s2, a7, s10
                  c.srai       s0, 14
                  c.addi16sp   sp, -16
                  div          a1, s5, s4
1607:             csrrc        s0, 0x340, t6
                  csrrs        zero, 0x340, gp
                  c.slli       a4, 26
                  lui          a2, 1001304
                  addiw        a0, a2, -1103
                  remuw        s11, s11, s4
                  csrrs        a5, 0x340, t1
                  csrrs        a0, 0x340, t3
                  slt          a2, t4, a2
                  beq          t1, t2, 1626f
                  mulhu        zero, tp, zero
                  srliw        s10, s11, 13
                  bgeu         s8, a4, 1636f
                  divu         a6, t2, t2
                  c.addi4spn   a0, sp, 144
                  c.lui        s8, 15
                  srai         t0, ra, 42
                  or           tp, a5, t2
                  c.nop
1626:             bgeu         a4, a3, 1632f
                  srai         tp, zero, 17
                  lui          a0, 197090
                  mulh         a0, s9, a5
                  fence
                  c.addi       sp, 7
1632:             srliw        s1, gp, 13
                  c.or         s1, a2
                  c.addi4spn   a3, sp, 752
                  bne          a7, t6, 1655f
1636:             ori          a0, a3, -1630
                  slt          a5, a2, s2
                  c.and        a1, a5
                  blt          a3, s1, 1642f
                  csrrs        s9, 0x340, a6
                  c.mv         a4, s4
1642:             divu         zero, s10, s4
                  mulh         s8, s9, t5
                  csrrwi       t3, 0x340, 4
                  sraw         a4, t3, a3
                  slliw        t1, a0, 30
                  c.subw       a4, s1
                  mulhsu       a0, s3, a3
                  csrrci       a4, 0x340, 0
                  addiw        a5, gp, -1707
                  xori         t6, a2, 503
                  c.sub        a2, s0
                  srlw         s1, t1, zero
                  slliw        t3, gp, 19
1655:             csrrwi       a0, 0x340, 26
                  c.and        a0, a4
                  auipc        a1, 1005510
                  divuw        gp, t0, s5
                  rem          s5, t1, s2
                  slliw        a2, a6, 24
                  remu         s4, s0, s10
                  and          s10, t4, t3
                  blt          sp, s4, 1673f
                  c.bnez       a1, 1668f
                  mul          a1, t5, a5
                  c.addiw      t0, -1
                  c.nop
1668:             bltu         s9, s8, 1669f
1669:             add          t6, s6, s0
                  divu         a6, s3, zero
                  c.xor        a3, a0
                  remuw        a6, s7, s6
1673:             c.subw       a2, a1
                  and          gp, a4, tp
                  sllw         a5, s7, a2
                  add          a2, a0, s3
                  sll          s0, t0, t4
                  ori          a2, ra, 640
                  c.addi16sp   sp, 352
                  mulhu        s10, zero, t6
                  .4byte 0x00100073 # ebreak
                  slliw        a3, s10, 4
                  c.andi       a5, 19
                  mulhsu       t6, t3, zero
                  slti         t6, t0, -1317
                  div          s4, s0, s1
                  bltu         tp, s1, 1692f
                  ori          tp, t2, 110
                  andi         a6, t5, 522
                  remw         a7, a1, gp
                  c.slli       t2, 28
1692:             c.and        s1, a4
                  c.srli       a0, 17
                  addiw        a7, s9, 1774
                  mulh         a0, ra, s8
                  divuw        a0, a0, sp
                  mulhu        a4, t0, sp
                  sltu         s9, a1, t0
                  srl          sp, s8, s1
                  sltu         ra, s4, tp
                  ori          s1, a0, 1867
                  sllw         s4, s9, t1
                  bgeu         s4, a6, 1722f
                  slti         t3, a3, 1210
                  sllw         a4, a2, s3
                  c.ebreak;c.nop;
                  c.srli       s0, 20
                  rem          s10, a3, s8
                  sraw         t1, t2, t5
                  andi         s8, t5, 428
                  c.srli       a1, 11
                  c.add        a4, a7
                  c.bnez       a0, 1715f
                  csrrwi       s8, 0x340, 6
1715:             addiw        sp, ra, -576
                  c.addi       s8, 31
                  srlw         a4, s3, a3
                  c.ebreak;c.nop;
                  srai         a7, s10, 39
                  c.sub        a4, a1
                  divu         a1, t1, s8
1722:             mul          s4, s1, s6
                  remu         gp, t3, t2
                  sraiw        a4, a7, 9
                  sraw         s7, t3, a1
                  c.ebreak;c.nop;
                  csrrc        sp, 0x340, a2
                  andi         s4, a2, -316
                  csrrc        zero, 0x340, s4
                  slt          s2, t0, ra
                  c.beqz       s0, 1740f
                  sraiw        t4, t2, 5
                  sltu         t6, s2, t5
                  c.nop
                  sraiw        sp, a0, 23
                  slti         gp, s9, -1361
                  mulhsu       s9, a4, s7
                  addiw        s11, t1, 1347
                  mul          zero, ra, t6
1740:             srlw         a6, s3, s0
                  div          t6, s3, zero
                  remu         s9, s7, s3
                  or           a4, t3, ra
                  c.slli       a4, 19
                  c.slli       a0, 1
                  auipc        a6, 230862
                  c.addw       a0, a4
                  sub          a5, s2, s9
                  c.addiw      a4, -1
                  srl          a3, a4, t5
                  lui          s0, 543324
                  addiw        a1, a3, -709
                  csrrw        zero, 0x340, s1
                  subw         s9, a4, a3
                  andi         s7, a0, -33
                  add          t2, s0, tp
                  c.and        a0, a1
                  subw         a4, a2, zero
                  c.mv         a7, s11
                  c.addiw      s1, 25
                  c.srli       s0, 8
                  addi         tp, a1, 354
                  c.xor        s1, s1
                  and          gp, t2, s0
                  c.xor        a2, a3
                  fence.i
                  bltu         tp, t6, 1773f
                  rem          sp, s3, a6
                  sraw         a2, s7, ra
                  c.addiw      s10, 7
                  c.sub        s1, s0
                  csrrc        s1, 0x340, t4
1773:             c.beqz       a5, 1783f
                  divu         t6, a1, s0
                  nop
                  subw         a1, a0, s3
                  c.addi16sp   sp, 464
                  slti         t1, gp, -500
                  sltiu        a5, s5, 1610
                  c.xor        a3, a1
                  csrrs        s0, 0x340, a1
                  csrrs        sp, 0x340, t2
1783:             andi         s1, s9, 805
                  mulhu        tp, a3, a3
                  c.addi16sp   sp, 112
                  c.bnez       s0, 1798f
                  or           ra, zero, s10
                  mulhsu       s8, a0, s0
                  sub          s1, a5, s11
                  lui          t3, 367045
                  bgeu         s9, t4, 1801f
                  mul          sp, t1, s11
                  c.bnez       a1, 1806f
                  c.ebreak;c.nop;
                  srliw        s9, a4, 20
                  srlw         a4, t0, s9
                  bltu         s6, a6, 1798f
1798:             c.addiw      s10, -1
                  xor          a2, t0, s7
                  fence.i
1801:             c.addi16sp   sp, -16
                  rem          a5, s10, s0
                  slliw        zero, t3, 16
                  addw         s8, t5, s8
                  c.addiw      gp, -1
1806:             mul          t0, s2, t2
                  and          a1, a2, ra
                  remu         s5, t5, s3
                  mulhsu       t6, s3, s9
                  c.beqz       a5, 1825f
                  c.addi16sp   sp, -16
                  rem          t0, s6, s11
                  bltu         zero, a5, 1822f
                  lui          a5, 630794
                  c.sub        s1, a3
                  c.addiw      s11, 11
                  sllw         t1, s7, a5
                  sraw         t6, s11, s2
                  c.sub        a5, s0
                  mulhsu       s0, a6, s8
                  mulhu        a7, t4, t4
1822:             sltu         a2, s1, s1
                  mulw         a2, t0, a6
                  csrrsi       t1, 0x340, 0
1825:             divw         a6, t0, s8
                  sraiw        t3, s5, 30
                  or           a4, a3, sp
                  csrrci       zero, 0x340, 17
                  sra          s10, s6, t2
                  csrrc        ra, 0x340, zero
                  xori         s10, t6, -820
                  sra          gp, t3, t5
                  srlw         t1, tp, s5
                  sltu         s8, t2, a7
                  csrrs        t3, 0x340, s1
                  c.sub        a0, a1
                  and          a3, s4, a5
                  .4byte 0x00100073 # ebreak
                  c.nop
                  divuw        t1, s1, t1
                  slli         a1, a6, 13
                  addw         s8, a0, sp
                  csrrsi       ra, 0x340, 0
                  c.mv         s9, s2
                  c.slli       s9, 20
                  c.nop
                  c.or         s1, s0
                  addi         t1, a7, -1553
                  addiw        tp, a4, 797
                  sraiw        sp, a2, 9
                  beq          t3, gp, 1868f
                  c.lui        a0, 3
                  nop
                  c.srli       a4, 6
                  sltiu        s0, s3, 525
                  fence
                  nop
                  div          s7, gp, s11
                  bge          s2, s11, 1868f
                  mul          t4, a4, zero
                  remw         a3, s11, a7
                  csrrci       zero, 0x340, 0
                  sra          s5, t3, t5
                  xor          a4, a1, s6
                  c.mv         t1, s2
                  c.slli       a2, 31
                  slt          a0, a4, s1
1868:             srli         s8, t3, 4
                  c.andi       a1, -1
                  remuw        s5, s3, tp
                  c.beqz       s1, 1873f
                  c.addi4spn   a1, sp, 944
1873:             sll          gp, s5, t3
                  remuw        a3, s6, t6
                  c.addw       a4, a4
                  remuw        gp, t6, t3
                  bne          t0, s4, 1893f
                  divw         t6, a0, ra
                  andi         ra, a7, -1823
                  sltiu        s8, a3, -1329
                  sraw         s2, s9, s2
                  auipc        s1, 642677
                  c.beqz       a4, 1885f
                  slli         t1, a5, 14
1885:             c.subw       a1, a2
                  or           ra, t2, s11
                  xori         t4, s8, -13
                  lui          t4, 500759
                  xori         s10, t5, -947
                  xor          s1, t5, s7
                  sltiu        s4, s8, 1163
                  c.addi4spn   a0, sp, 656
1893:             c.addi       t3, -1
                  srlw         a1, ra, a7
                  c.srai       a0, 12
                  c.sub        a1, a4
                  c.addi16sp   sp, -16
                  remu         a5, a0, sp
                  csrrci       t3, 0x340, 0
                  c.mv         gp, a7
                  srai         ra, a2, 0
                  c.andi       a0, -1
                  remuw        t2, s9, a5
                  bge          a3, a4, 1921f
                  sraw         ra, a1, ra
                  subw         a1, a6, s11
                  csrrw        t2, 0x340, a5
                  c.ebreak;c.nop;
                  xor          t0, s0, s3
                  c.subw       a1, a2
                  auipc        gp, 91657
                  c.beqz       s1, 1917f
                  mulw         t2, s7, a0
                  divu         a5, s4, t0
                  csrrs        t6, 0x340, t4
                  slti         t4, ra, 169
1917:             c.nop
                  mulw         s10, t2, t1
                  slt          tp, t6, a5
                  csrrsi       s1, 0x340, 0
1921:             c.add        s9, a4
                  c.srli       s1, 7
                  nop
                  sraw         s0, s10, s2
                  nop
                  bltu         s5, t2, 1932f
                  add          t2, ra, t4
                  c.sub        a2, s0
                  c.and        a3, a3
                  xor          a7, s1, s8
                  remu         a5, s9, t1
1932:             mulhsu       s11, a2, zero
                  csrrs        a6, 0x340, s0
                  sllw         a7, t3, s7
                  mulw         s8, s7, tp
                  csrrwi       s10, 0x340, 4
                  rem          s10, s6, s3
                  or           s2, s11, s10
                  addw         a6, t1, ra
                  addiw        a1, gp, 1290
                  auipc        a6, 63401
                  c.or         a4, s0
                  sraiw        s2, t6, 4
                  andi         t4, a4, 1139
                  c.andi       a0, -1
                  remu         a7, a0, s6
                  ori          a3, gp, -1121
                  c.addw       a0, a5
                  slli         s1, a1, 16
                  srlw         s5, a4, s9
                  bge          s2, t6, 1969f
                  c.slli       t0, 2
                  bltu         s0, sp, 1972f
                  mulhsu       s10, s0, a1
                  c.addi16sp   sp, -16
                  fence.i
                  remw         a7, s9, s0
                  blt          a2, a2, 1960f
                  sll          s11, s8, sp
1960:             bgeu         a7, s5, 1968f
                  addiw        s1, a0, -1379
                  auipc        t0, 702762
                  slt          s4, t4, a4
                  bne          tp, sp, 1970f
                  c.lui        a2, 30
                  c.and        a5, a0
                  c.addw       a5, a3
1968:             c.xor        s1, a2
1969:             sraw         a0, s6, a4
1970:             addw         zero, s9, a0
                  c.addiw      t1, -1
1972:             andi         t0, t0, -1821
                  remw         s5, gp, a2
                  addi         a5, sp, -2021
                  andi         a6, a4, 1766
                  c.beqz       a5, 1979f
                  blt          s7, tp, 1986f
                  csrrwi       t1, 0x340, 2
1979:             lui          s8, 332529
                  mulhu        a5, s5, a4
                  c.addi       gp, -1
                  sraiw        s9, a3, 10
                  srl          s7, t2, s11
                  fence.i
                  srli         t6, s0, 37
1986:             addi         a5, a4, 1056
                  mulhsu       s5, t2, gp
                  c.lui        a4, 29
                  sllw         t3, a5, t5
                  blt          a4, a6, 2000f
                  c.addiw      s11, -1
                  srai         t1, sp, 33
                  slt          t1, s10, a3
                  csrrwi       s10, 0x340, 19
                  divu         s4, a7, t1
                  c.subw       a4, s1
                  sltiu        t6, sp, -1977
                  bge          a4, ra, 2015f
                  mulhu        s5, s3, s6
2000:             sltiu        gp, a7, 345
                  nop
                  bge          s5, tp, 2019f
                  c.srai       a3, 8
                  slt          s1, a0, tp
                  nop
                  sraw         a4, s8, tp
                  c.beqz       a1, 2009f
                  remu         t0, a7, s3
2009:             .4byte 0x00100073 # ebreak
                  sllw         s1, t1, a5
                  sltiu        ra, t4, 137
                  c.sub        a2, a3
                  ori          a5, a4, 400
                  divu         s9, sp, s1
2015:             lui          t1, 277320
                  c.addi       a3, -1
                  c.addw       s1, a2
                  remu         s10, gp, s6
2019:             sltu         a1, s1, a2
                  c.or         s0, a1
                  c.li         s9, 24
                  c.addw       s0, s1
                  divuw        a4, s11, s6
                  c.beqz       a4, 2034f
                  c.addi4spn   a2, sp, 976
                  addiw        tp, a4, 1367
                  c.or         s1, a1
                  blt          ra, a6, 2029f
2029:             sraiw        s0, sp, 11
                  srlw         s8, s1, s4
                  xori         t6, a1, -1359
                  c.xor        a4, s0
                  sra          t1, t4, s8
2034:             c.li         a4, 11
                  mul          s0, t4, a7
                  sub          t6, a5, s10
                  csrrci       a7, 0x340, 2
                  c.addw       a5, a4
                  srai         s5, tp, 39
                  bne          ra, sp, 2056f
                  fence
                  .4byte 0x00100073 # ebreak
                  la           t2, region_0+859 #start load_store_instr_stream_1
                  la           s9, region_1+360 #start load_store_instr_stream_0
                  lbu          s4, -110(s9)
                  sb           sp, 69(s9)
                  sb           a2, -102(t2)
                  sh           s0, -209(t2)
                  lbu          t4, -217(s9)
                  lbu          s8, -226(s9)
                  sh           a6, -76(s9)
                  sb           t6, 230(s9)
                  sb           gp, -176(t2)
                  lb           a5, -169(s9)
                  sb           a6, -14(t2)
                  sh           a2, -252(s9)
                  lb           s10, 164(t2)
                  sh           t3, -177(t2) #end load_store_instr_stream_1
                  sh           a7, -236(s9) #end load_store_instr_stream_0
                  fence.i
                  and          s1, s3, s9
                  sllw         t1, s7, s8
                  c.mv         s11, a2
                  mulhsu       s5, t2, a7
                  c.subw       a0, a2
                  divw         s1, tp, gp
                  addw         zero, s9, t0
                  csrrw        s7, 0x340, a1
                  blt          s11, s4, 2072f
                  subw         ra, a7, tp
                  c.li         a1, -1
                  c.mv         tp, a0
2056:             sra          a4, s9, t1
                  remw         s9, a2, a3
                  mulh         t3, s10, t4
                  c.ebreak;c.nop;
                  srl          t6, t3, s9
                  c.addi4spn   a0, sp, 192
                  and          t2, t1, a5
                  c.ebreak;c.nop;
                  sra          zero, a3, s7
                  ori          gp, s6, -313
                  mul          s7, t6, s7
                  sraiw        a3, a2, 8
                  nop
                  andi         s9, s9, 2018
                  c.xor        a1, a4
                  c.bnez       a1, 2073f
2072:             mulhsu       s1, ra, a5
2073:             and          sp, ra, s1
                  c.lui        s2, 16
                  srli         s2, gp, 62
                  xori         a2, a1, 1166
                  add          t4, a2, s11
                  c.beqz       a5, 2082f
                  sltiu        ra, t6, -126
                  auipc        t2, 800765
                  c.srli       a0, 3
2082:             srliw        s11, t4, 27
                  c.or         s0, a3
                  c.mv         s1, s1
                  csrrw        a5, 0x340, ra
                  and          a5, s10, s4
                  divu         t4, s11, gp
                  sltiu        t6, s0, -638
                  c.slli       s10, 28
                  divuw        a6, s11, a6
                  bge          s7, s9, 2100f
                  c.addw       a3, a0
                  mul          gp, gp, s3
                  c.and        s1, s1
                  srl          s9, sp, a0
                  srl          s5, t1, ra
                  c.addi16sp   sp, -16
                  addw         s7, s6, a4
                  c.addi4spn   a4, sp, 288
2100:             c.slli       ra, 26
                  c.slli       t4, 31
                  rem          gp, s11, s9
                  addiw        t4, s1, 872
                  ori          a0, t1, 1798
                  ori          s4, a3, -1133
                  or           s8, t4, s7
                  mulhsu       s9, a5, s8
                  remw         s4, s4, a0
                  xor          s9, t2, a2
                  andi         s1, t3, 518
                  c.addi16sp   sp, 64
                  add          s4, s3, a7
                  .4byte 0x00100073 # ebreak
                  c.srai       a2, 8
                  rem          s10, a5, t4
                  bgeu         a5, t2, 2135f
                  mulhsu       t1, tp, s4
                  or           s10, t4, t6
                  csrrwi       ra, 0x340, 24
                  c.addi       t4, -1
                  sllw         ra, t0, s2
                  c.bnez       s0, 2134f
                  c.lui        tp, 18
                  sltiu        s4, tp, 1165
                  sraw         s1, s3, s4
                  slliw        t1, s6, 6
                  c.ebreak;c.nop;
                  c.ebreak;c.nop;
                  subw         t6, t1, tp
                  subw         a0, t5, tp
                  remw         a0, tp, a1
                  mul          gp, t6, a7
                  c.nop
2134:             xori         a7, s10, 519
2135:             sraw         a1, s4, a2
                  xor          gp, zero, a6
                  beq          sp, s10, 2152f
                  bgeu         s9, s5, 2147f
                  c.mv         t2, a5
                  csrrs        a2, 0x340, s8
                  c.addi16sp   sp, 464
                  xor          s9, s9, tp
                  slti         ra, s2, -1873
                  fence.i
                  addi         t3, a3, 0
                  subw         t3, gp, a1
2147:             slliw        s0, s2, 1
                  c.ebreak;c.nop;
                  c.lui        tp, 4
                  c.nop
                  c.addw       a0, a2
2152:             c.addw       a0, a2
                  beq          a7, s3, 2171f
                  c.sub        a0, s1
                  c.li         a6, -1
                  c.add        t0, a2
                  sraw         s11, t4, a4
                  csrrwi       s2, 0x340, 19
                  c.beqz       a2, 2165f
                  addw         a7, sp, t5
                  divu         t0, ra, s10
                  divw         sp, s0, t6
                  bne          zero, ra, 2169f
                  slliw        a0, s0, 4
2165:             c.addi16sp   sp, 128
                  mulhu        a2, s7, t3
                  srliw        s8, a4, 4
                  srlw         s0, a3, t5
2169:             srliw        s10, s4, 25
                  andi         tp, s6, 1784
2171:             sra          t0, s5, s9
                  csrrwi       a6, 0x340, 1
                  bne          s4, t6, 2186f
                  mul          t2, tp, a5
                  c.and        s1, a2
                  csrrwi       s5, 0x340, 15
                  fence.i
                  c.mv         t3, s7
                  ori          s1, a0, 412
                  sra          s1, a1, s2
                  mulw         s7, t2, s4
                  csrrw        t1, 0x340, s6
                  lui          zero, 631304
                  remw         a5, t2, t0
                  remuw        s2, a5, s9
2186:             addw         a1, s11, s4
                  c.li         a2, -1
                  csrrwi       t1, 0x340, 12
                  c.addi       gp, 10
                  sltiu        s9, s6, 1848
                  c.and        a3, a4
                  subw         s2, t5, s4
                  c.xor        a2, a2
                  bne          s0, t2, 2196f
                  c.addi4spn   a4, sp, 464
2196:             xor          a6, s1, s7
                  beq          s5, a0, 2216f
                  csrrc        s8, 0x340, t0
                  bne          a6, a4, 2200f
2200:             c.mv         gp, s4
                  c.addw       a2, a0
                  srai         s5, gp, 45
                  srl          s0, ra, a1
                  c.subw       a0, s0
                  la           a2, region_1+970 #start riscv_load_store_hazard_instr_stream_2
                  lbu          a5, -197(a2)
                  lb           a7, 205(a2)
                  lb           t6, 205(a2)
                  remw         t1, t2, gp
                  slt          s9, s11, s2
                  sh           t4, 136(a2)
                  c.subw       a0, a5
                  lh           gp, 120(a2)
                  lwu          s8, 238(a2)
                  sb           zero, 83(a2)
                  lb           s5, 231(a2)
                  sb           t6, -44(a2)
                  divu         a4, a2, a1
                  lb           a5, 155(a2) #end riscv_load_store_hazard_instr_stream_2
                  srliw        a1, s8, 3
                  c.slli       t2, 15
                  mulhu        a0, t6, s1
                  divu         t2, a2, t1
                  c.xor        a1, a4
                  bne          t6, t4, 2212f
                  c.nop
2212:             subw         a0, t4, t5
                  sub          s5, s8, s4
                  csrrs        a1, 0x340, gp
                  c.andi       s0, -1
2216:             div          s5, a0, s9
                  bge          s9, a5, 2227f
                  c.addi16sp   sp, 48
                  blt          t2, sp, 2224f
                  .4byte 0x00100073 # ebreak
                  csrrw        sp, 0x340, s3
                  srli         t4, t2, 57
                  mulhu        a1, t4, a5
2224:             c.beqz       a2, 2232f
                  srl          a3, t0, sp
                  sll          a7, t0, s6
2227:             slt          zero, t4, a0
                  c.subw       a1, a3
                  divu         s9, ra, s2
                  c.addiw      sp, 19
                  c.and        a0, a2
2232:             fence.i
                  mul          a4, a5, a5
                  slliw        s5, s4, 12
                  c.addi4spn   a0, sp, 528
                  csrrc        s7, 0x340, t5
                  divu         sp, s3, s7
                  .4byte 0x00100073 # ebreak
                  c.mv         t2, s9
                  bgeu         s7, s8, 2246f
                  c.addiw      s0, 25
                  c.srli       a3, 19
                  c.mv         a6, t2
                  c.or         s0, a4
                  remu         s8, a1, s11
2246:             csrrci       zero, 0x340, 8
                  rem          s1, t0, t3
                  xor          t0, s4, t4
                  c.mv         s7, a4
                  c.addi4spn   a5, sp, 656
                  c.addw       s0, s1
                  andi         s8, s9, 947
                  blt          s9, tp, 2258f
                  bgeu         a6, s5, 2263f
                  ori          a4, s6, 1733
                  sraiw        a7, ra, 30
                  slt          t2, s6, gp
2258:             xor          a7, a0, t3
                  c.sub        a4, a0
                  lui          a2, 479610
                  bgeu         t0, t4, 2262f
2262:             xori         a7, s2, 1256
2263:             sllw         t4, t1, s1
                  c.ebreak;c.nop;
                  subw         a3, s0, s4
                  c.addi16sp   sp, -16
                  rem          s1, sp, sp
                  sraiw        t6, sp, 10
                  mulw         a6, s0, s6
                  slti         zero, s0, -1587
                  c.addi4spn   a4, sp, 672
                  slti         a4, s8, -1762
                  srl          s7, t0, s8
                  mulh         a6, a3, s7
                  subw         a6, s10, a7
                  csrrci       s10, 0x340, 24
                  c.srai       a0, 14
                  srl          s9, t6, a5
                  srai         s1, gp, 58
                  c.srli       a4, 19
                  c.sub        a2, a2
                  slti         s9, ra, 1802
                  mulw         s11, t0, a3
                  srliw        a0, t1, 17
                  c.xor        a4, a2
                  sll          a1, s0, s11
                  remu         a6, s4, a1
                  c.nop
                  csrrwi       a4, 0x340, 21
                  subw         a3, s6, s6
                  slti         s7, a3, 1264
                  auipc        a3, 744391
                  addi         t1, s6, -1132
                  c.addiw      a7, -1
                  csrrs        a0, 0x340, s1
                  remu         a1, a2, ra
                  c.bnez       a3, 2309f
                  c.srli       a5, 24
                  c.srli       a1, 17
                  mulw         t6, tp, s4
                  sll          s1, t2, sp
                  beq          s4, t1, 2308f
                  rem          a2, t4, t4
                  sltiu        t4, s5, 1878
                  c.addi4spn   a3, sp, 816
                  .4byte 0x00100073 # ebreak
                  blt          sp, a3, 2322f
2308:             sltiu        t4, a1, 2045
2309:             sllw         a5, s5, s11
                  c.addw       s1, a5
                  c.bnez       a0, 2321f
                  srlw         a1, s11, t4
                  divu         s5, s7, s7
                  slliw        a0, t1, 20
                  sllw         a3, t2, a6
                  c.or         s1, a1
                  sra          a1, t2, t0
                  csrrci       a0, 0x340, 0
                  .4byte 0x00100073 # ebreak
                  mul          s11, s3, s10
2321:             csrrwi       a2, 0x340, 25
2322:             bltu         s1, s4, 2341f
                  bgeu         s0, s1, 2340f
                  remu         gp, s5, s2
                  c.li         a1, 17
                  c.nop
                  c.add        t1, tp
                  srai         a5, a1, 8
                  mulhu        a0, a0, s11
                  remw         a0, t3, s8
                  sraiw        gp, gp, 21
                  srl          t4, s0, t6
                  rem          t2, t3, zero
                  lui          s4, 740582
                  c.bnez       a0, 2353f
                  sraw         a4, zero, s9
                  c.addi4spn   a0, sp, 912
                  bltu         t6, s0, 2355f
                  fence.i
2340:             bne          a0, zero, 2349f
2341:             c.slli       a6, 8
                  c.addiw      a4, -1
                  c.sub        s1, a0
                  c.slli       s11, 29
                  c.and        a3, s0
                  .4byte 0x00100073 # ebreak
                  csrrwi       a2, 0x340, 5
                  divu         a0, zero, s8
2349:             sraiw        s8, a4, 21
                  sraiw        s11, s1, 22
                  addi         a3, a3, -1921
                  srli         a7, s6, 27
2353:             xori         s9, s0, 1939
                  slti         t3, a1, -474
2355:             addiw        s11, s0, 713
                  mulh         t0, s0, t1
                  slt          s8, s9, a1
                  mulhsu       ra, s0, t5
                  srlw         a7, s2, a0
                  rem          s5, s6, s10
                  bge          tp, a5, 2367f
                  sllw         gp, t4, s7
                  or           t4, a3, s10
                  srliw        a5, s9, 21
                  slt          a5, a3, s8
                  c.slli       tp, 9
2367:             c.xor        a4, s1
                  srl          tp, t0, zero
                  addw         sp, a2, s6
                  sltiu        a4, a2, -808
                  c.xor        s0, s0
                  c.addiw      t1, 12
                  addw         s9, t6, a4
                  lui          a5, 716270
                  auipc        s8, 958786
                  mul          gp, gp, t6
                  slt          t3, s8, t4
                  sraiw        gp, a1, 23
                  rem          s4, s0, s5
                  ori          a0, a1, 1951
                  srlw         sp, a5, s8
                  srlw         sp, a1, a3
                  sra          zero, s2, s1
                  mulh         s9, sp, t4
                  c.ebreak;c.nop;
                  remuw        a5, s10, s3
                  c.sub        a5, a0
                  bgeu         s6, a4, 2393f
                  c.beqz       a4, 2402f
                  addiw        s0, sp, -730
                  add          s1, s7, s3
                  fence.i
2393:             mul          s4, s11, t1
                  c.mv         a7, t6
                  sltiu        s0, tp, -1633
                  csrrsi       a2, 0x340, 19
                  c.bnez       a4, 2417f
                  remw         a5, t0, a2
                  subw         a3, s6, s8
                  csrrw        zero, 0x340, zero
                  c.addw       s1, a3
2402:             bgeu         a1, gp, 2404f
                  mulh         s8, a5, t2
2404:             bltu         s3, ra, 2406f
                  or           t4, t2, s11
2406:             subw         s5, s3, gp
                  c.addi4spn   s0, sp, 544
                  c.nop
                  c.andi       s1, 9
                  srlw         t6, t6, sp
                  addi         s9, t5, -1419
                  and          a7, a2, sp
                  c.or         s1, s0
                  remu         t4, s0, s10
                  auipc        s1, 1097
                  andi         zero, s9, -1292
2417:             c.sub        a5, s1
                  slli         t3, t1, 23
                  sllw         sp, s3, t0
                  c.xor        s1, a2
                  csrrsi       sp, 0x340, 0
                  divu         a0, a0, a1
                  csrrwi       gp, 0x340, 26
                  c.bnez       a2, 2428f
                  c.bnez       a2, 2427f
                  bltu         s2, zero, 2436f
2427:             remu         a6, s0, s0
2428:             slliw        s1, a5, 8
                  c.slli       a6, 31
                  sraiw        sp, s6, 1
                  srlw         a7, t2, a5
                  c.and        s1, a3
                  beq          s7, t3, 2434f
2434:             or           t0, t2, s6
                  sra          a6, s2, ra
2436:             addiw        t2, a0, 1114
                  bgeu         s4, a6, 2439f
                  c.or         a4, a0
2439:             c.addi16sp   sp, 416
                  sraw         t4, a5, s0
                  divu         t0, a4, s1
                  c.addiw      s0, 6
                  bne          a2, zero, 2451f
                  c.bnez       s1, 2450f
                  c.subw       a0, s1
                  fence
                  bne          zero, t5, 2457f
                  sllw         tp, ra, t3
                  blt          s0, a2, 2454f
2450:             c.ebreak;c.nop;
2451:             divu         s8, sp, s2
                  divw         a2, s1, gp
                  csrrsi       s10, 0x340, 12
2454:             and          t1, a0, s6
                  c.mv         t0, s7
                  bltu         s2, t6, 2465f
2457:             srai         t2, s1, 11
                  c.slli       s0, 11
                  bne          gp, s4, 2462f
                  lui          s8, 362454
                  subw         a4, s7, s7
2462:             remu         s11, t4, a4
                  andi         a0, a0, -1442
                  beq          a1, a1, 2483f
2465:             srl          ra, s8, s0
                  bgeu         a2, a6, 2482f
                  addw         t3, s4, s6
                  fence.i
                  srliw        s9, a1, 23
                  srl          s11, t1, t2
                  csrrsi       s1, 0x340, 0
                  mulh         ra, t6, s2
                  csrrci       s0, 0x340, 30
                  bge          s7, a7, 2476f
                  div          ra, t1, a1
2476:             srai         s1, s1, 40
                  srli         gp, s8, 20
                  c.beqz       a1, 2488f
                  srlw         a1, s11, t3
                  bne          sp, s11, 2499f
                  csrrwi       t3, 0x340, 19
2482:             c.ebreak;c.nop;
2483:             sub          t6, zero, t6
                  c.addw       a2, s0
                  csrrc        s0, 0x340, a2
                  c.addi16sp   sp, -16
                  remuw        a5, sp, s6
2488:             srlw         gp, s3, t2
                  sll          s10, t0, s6
                  c.or         a0, a5
                  c.addi16sp   sp, 272
                  mulh         sp, t3, tp
                  csrrs        ra, 0x340, a1
                  nop
                  sltiu        a0, s7, 791
                  c.addi4spn   a4, sp, 128
                  addw         a1, s8, a4
                  c.slli       a7, 13
2499:             csrrs        t2, 0x340, t5
                  addw         a0, t6, s11
                  fence.i
                  c.addiw      t2, -1
                  srl          s10, a5, s11
                  slli         t4, sp, 38
                  xori         a6, t2, -850
                  sub          s1, tp, s0
                  csrrsi       t4, 0x340, 14
                  nop
                  c.slli       ra, 27
                  c.mv         a3, t4
                  srl          a1, s2, s2
                  ori          a3, s5, 2008
                  csrrwi       s0, 0x340, 14
                  bge          a5, a7, 2517f
                  csrrc        a3, 0x340, sp
                  divuw        s9, a7, s6
2517:             divw         s8, zero, tp
                  c.addw       s0, a0
                  blt          a2, tp, 2536f
                  c.bnez       a1, 2530f
                  srl          s8, a1, s9
                  beq          t1, a6, 2532f
                  mulhsu       a0, a5, s8
                  srli         sp, s5, 56
                  sraw         sp, t2, t0
                  csrrsi       gp, 0x340, 0
                  fence.i
                  c.subw       a0, a0
                  sll          a5, s1, a1
2530:             ori          s2, t6, -433
                  c.mv         s8, a3
2532:             bgeu         sp, s8, 2551f
                  c.xor        a4, s1
                  c.lui        a3, 20
                  ori          s5, a3, -1182
2536:             c.addi       t4, 11
                  slliw        t4, gp, 21
                  mul          s8, a5, t5
                  divw         tp, s0, t1
                  sraiw        s11, a3, 8
                  sraiw        s9, s9, 2
                  csrrsi       a6, 0x340, 0
                  remw         t3, s7, s4
                  beq          t2, tp, 2560f
                  c.xor        a2, a3
                  csrrs        a2, 0x340, sp
                  c.addi4spn   a3, sp, 240
                  sll          gp, a4, t0
                  andi         s4, s2, -951
                  add          s1, s6, s11
2551:             c.beqz       a0, 2553f
                  c.andi       a4, 17
2553:             srl          s7, a4, tp
                  andi         sp, s3, 1368
                  c.xor        a0, a4
                  c.beqz       s1, 2565f
                  remw         gp, t4, tp
                  nop
                  srai         a7, t0, 23
2560:             auipc        gp, 881583
                  c.andi       a2, -1
                  nop
                  div          s2, a5, a1
                  c.srli       a5, 22
2565:             c.beqz       a1, 2578f
                  divuw        t3, t2, t5
                  bltu         tp, s2, 2572f
                  bgeu         a1, t6, 2574f
                  div          s5, a0, sp
                  mulhsu       a4, a6, t3
                  fence.i
2572:             .4byte 0x00100073 # ebreak
                  slt          sp, s8, t2
2574:             mulhu        a0, s0, t0
                  beq          a0, t0, 2592f
                  blt          t2, ra, 2596f
                  c.slli       s7, 10
2578:             xori         a4, s11, 804
                  csrrsi       s4, 0x340, 10
                  sraiw        t1, s1, 6
                  bge          a7, t2, 2582f
2582:             srai         a2, t1, 25
                  csrrci       tp, 0x340, 6
                  c.beqz       s0, 2590f
                  sltiu        s8, s11, 1488
                  remw         a5, s10, s4
                  csrrwi       t1, 0x340, 15
                  srliw        a6, s10, 9
                  c.addiw      a1, 14
2590:             sub          sp, gp, a2
                  sub          s1, t5, s10
2592:             srli         s11, a1, 53
                  lui          s0, 958443
                  sll          a6, t0, s7
                  c.beqz       a4, 2599f
2596:             csrrwi       a5, 0x340, 30
                  addiw        s8, a3, 673
                  c.mv         t4, s3
2599:             and          a3, t0, s2
                  csrrci       s2, 0x340, 15
                  divuw        s8, tp, s5
                  divw         s11, s1, a7
                  c.subw       a3, a2
                  c.mv         t4, s10
                  divu         t1, sp, t6
                  srli         zero, t1, 51
                  c.slli       s4, 14
                  c.andi       a2, 19
sub_1_25:         jal          s10, 7f
0:                c.j          6f
1:                c.j          0b
2:                c.j          5f
3:                c.j          2b
4:                c.j          9f
5:                jal          t1, 1b
6:                c.j          14f
7:                c.j          13f
8:                jal          ra, 12f
9:                c.j          3b
10:               c.j          11f
11:               jal          ra, 4b
12:               jal          t1, 10b
13:               jal          t1, 8b
14:               lui          s2, 68313
                  divu         a7, a3, s1
                  c.xor        s0, a1
                  c.ebreak;c.nop;
                  srlw         s9, s5, a2
                  mulw         a1, s6, tp
                  c.li         s2, 10
                  lui          s7, 375048
                  sub          s1, a5, t5
                  slliw        s1, sp, 5
                  sraw         t2, a7, a6
                  bge          s9, t2, 2621f
                  mulhu        t6, t1, t3
2621:             slliw        a0, a4, 26
                  sub          ra, t6, a1
                  csrrci       s0, 0x340, 0
                  bge          a0, s10, 2630f
                  and          a5, gp, gp
                  remu         s4, t5, s6
                  c.srli       a1, 27
                  divw         s4, zero, a7
                  slliw        s5, s3, 14
2630:             srl          s10, a6, zero
                  xor          t2, gp, a0
                  c.slli       t2, 8
                  mul          t0, s9, s11
                  rem          s5, t3, t0
                  c.beqz       a2, 2647f
                  remw         a7, ra, a4
                  csrrw        zero, 0x340, a4
                  xori         s11, a1, 1727
                  fence
                  fence.i
                  c.li         s5, -1
                  divu         s1, a0, s0
                  c.beqz       a0, 2661f
                  c.and        a3, a1
                  c.lui        s11, 2
                  rem          a2, s9, a5
2647:             bltu         s11, t4, 2662f
                  c.addi       tp, -1
                  c.ebreak;c.nop;
                  sltiu        s10, s2, 2011
                  mul          t6, s7, s2
                  add          t3, t6, zero
                  c.beqz       a0, 2658f
                  addiw        a4, s9, -1820
                  mulhu        a0, t1, a4
                  sraw         zero, s4, ra
                  c.addi16sp   sp, -16
2658:             sltu         tp, sp, gp
                  csrrs        s0, 0x340, gp
                  or           t6, s1, s10
2661:             bne          s7, a2, 2670f
2662:             srliw        a5, a3, 23
                  andi         s1, s5, -1534
                  remw         ra, t2, t2
                  ori          tp, a7, -2006
                  csrrc        t6, 0x340, a0
                  c.xor        a4, a3
                  remuw        tp, s4, sp
                  mulhu        s9, a6, a5
2670:             remw         t0, t6, s0
                  c.srli       a2, 7
                  blt          s8, a3, 2674f
                  c.li         a2, 0
2674:             rem          t2, a2, s4
                  andi         sp, tp, 8
                  csrrc        a7, 0x340, s11
                  rem          zero, s9, s6
                  sraw         s7, a1, s0
                  c.slli       t0, 30
                  xori         sp, s2, 1247
                  fence.i
                  c.bnez       s0, 2691f
                  ori          a5, s11, -507
                  mulhu        a1, t5, s2
                  sra          a4, s7, s9
                  slliw        t2, a4, 27
                  addi         t4, t1, -1182
                  nop
                  sra          gp, tp, s2
                  csrrc        a1, 0x340, t4
2691:             ori          t2, s1, -180
                  sub          t2, t1, t4
                  mulhu        a2, t5, t6
                  srli         s10, a4, 59
                  c.sub        a3, a0
                  mulw         t0, s10, t5
                  c.subw       a4, a0
                  or           s11, s1, a3
                  bne          t0, t6, 2700f
                  la           t3, region_1+1769 #start riscv_hazard_instr_stream_12
                  sraiw        ra, t6, 9
                  sb           s2, -44(t3)
                  sb           t6, -55(t3)
                  sb           ra, 13(t3)
                  sb           s2, 26(t3)
                  sb           a5, 46(t3)
                  csrrc        ra, 0x340, zero
                  c.sub        a5, a5
                  remuw        a5, s2, t6
                  lbu          a6, 22(t3)
                  sh           s2, -47(t3)
                  sb           a6, -49(t3)
                  csrrsi       zero, 0x340, 0
                  sb           t6, -42(t3)
                  lb           zero, 64(t3)
                  lhu          zero, -23(t3)
                  lbu          a6, -51(t3)
                  lbu          t6, -24(t3)
                  c.sub        a5, a5
                  lb           a6, -54(t3)
                  c.slli       ra, 23
                  sw           zero, 27(t3)
                  c.mv         t6, a6
                  sh           t6, -43(t3)
                  lbu          a6, 40(t3)
                  sb           t6, 11(t3)
                  lhu          t6, 15(t3)
                  divuw        a5, zero, zero
                  mulhu        zero, a6, ra
                  sh           t6, -21(t3)
                  sllw         s2, a5, ra
                  sw           ra, -45(t3)
                  mulhsu       s2, t6, a6
                  lh           a6, -1(t3)
                  sb           t6, -56(t3)
                  lb           t6, -56(t3)
                  mulw         a6, ra, s2
                  lb           zero, 50(t3)
                  lh           s2, -3(t3)
                  c.addi       s2, 21
                  lhu          ra, 49(t3)
                  srlw         t6, zero, t6
                  lw           t6, 35(t3)
                  lb           a5, 22(t3)
                  c.srli       a5, 18
                  csrrsi       t6, 0x340, 0
                  subw         zero, ra, zero
                  lb           ra, -32(t3) #end riscv_hazard_instr_stream_12
2700:             fence
                  c.andi       a3, 15
                  ori          a3, a3, 1169
                  bltu         a1, zero, 2711f
                  rem          s9, s1, a4
                  srl          t6, gp, t1
                  srl          s0, t5, tp
                  sra          s8, s9, s0
                  c.or         s1, s0
                  .4byte 0x00100073 # ebreak
                  sraiw        s1, s10, 30
2711:             c.ebreak;c.nop;
                  ori          a4, s10, 1856
                  c.andi       a1, -1
                  sllw         a7, a5, ra
                  fence.i
                  or           a0, s7, a6
                  c.bnez       a2, 2719f
                  c.addi       s4, 8
2719:             nop
                  srliw        a7, t1, 13
                  or           s10, s9, s5
                  c.nop
                  rem          a2, s9, s0
                  divu         a6, a2, a1
                  mulh         s0, t4, t0
                  c.addi       s1, 11
                  csrrc        s8, 0x340, s7
                  fence
                  c.xor        a1, a2
                  sll          t6, s2, zero
                  or           a1, a4, s11
                  lui          s4, 217790
                  add          gp, ra, zero
                  and          a6, a2, a4
                  rem          a7, s8, ra
                  csrrwi       sp, 0x340, 9
                  bge          s3, t5, 2738f
2738:             csrrs        a7, 0x340, a0
                  csrrci       sp, 0x340, 0
                  c.addi       s8, 27
                  mul          t3, a2, a7
                  csrrsi       t1, 0x340, 0
                  slli         sp, s1, 57
                  c.srai       a2, 2
                  div          zero, s2, t6
                  rem          a2, s4, s7
                  srliw        a6, a3, 8
                  slt          zero, s10, a5
                  remuw        tp, s1, a7
                  c.srli       a3, 8
                  c.slli       a1, 17
                  beq          s9, t6, 2754f
                  andi         s10, tp, 1086
2754:             bge          s6, t3, 2766f
                  xori         t2, s1, -672
                  srl          s0, t4, s3
                  c.mv         ra, t1
                  sllw         a5, t0, s8
                  c.and        a0, a0
                  remu         a3, s5, s8
                  c.ebreak;c.nop;
                  srlw         tp, t1, t4
                  xor          a3, t4, a2
                  c.srai       a5, 4
                  subw         s10, s6, gp
2766:             remuw        a6, t2, a3
                  slti         s7, t6, 1899
                  mulhsu       sp, s11, tp
                  xori         sp, t3, 388
                  c.xor        a0, a5
                  csrrwi       s5, 0x340, 21
                  sraw         s5, ra, s3
                  addi         s9, s8, -1012
                  remu         s7, sp, s11
                  c.srai       s1, 16
                  mulh         tp, zero, t2
                  c.mv         a4, s8
                  mulhu        t2, s1, a6
                  c.srai       a4, 1
                  csrrwi       t0, 0x340, 9
                  divu         s5, t2, s5
                  c.addi       ra, -1
                  csrrwi       s7, 0x340, 11
                  bge          t2, t6, 2797f
                  rem          s5, sp, a3
                  c.beqz       s0, 2803f
                  bge          t2, s3, 2793f
                  divuw        t4, s4, t3
                  c.addiw      gp, -1
                  c.or         a0, a3
                  fence.i
                  remuw        a2, a4, t3
2793:             nop
                  c.mv         s7, a6
                  nop
                  bltu         t4, s6, 2806f
2797:             c.sub        a2, a0
                  or           s8, a7, a3
                  csrrsi       t2, 0x340, 2
                  mulw         tp, s1, t6
                  beq          t2, s0, 2805f
                  c.addi4spn   s0, sp, 608
2803:             srai         a1, a4, 48
                  xor          t1, a6, a7
2805:             div          a3, t1, a0
2806:             auipc        a7, 72402
                  c.or         a1, a3
                  mul          a2, t0, s5
                  csrrci       sp, 0x340, 19
                  sltu         a4, tp, ra
                  mulhsu       s1, s9, a2
                  mulhsu       a1, gp, gp
                  mulw         s0, t6, zero
                  rem          a4, s1, ra
                  mulh         s10, a3, t1
                  csrrsi       s0, 0x340, 0
                  c.li         t4, 15
                  fence
                  slt          t1, t0, t5
                  mul          s4, sp, t2
                  andi         s2, gp, -440
                  sltiu        zero, s4, -388
                  srli         s2, zero, 38
                  slliw        a0, a6, 17
                  csrrwi       a2, 0x340, 26
                  subw         t2, t3, a0
                  div          s4, gp, a2
                  c.andi       s0, -1
                  c.srli       a4, 1
                  addiw        s11, s3, -63
                  sraiw        s5, t6, 10
                  remw         a5, zero, a1
                  bne          s1, t0, 2842f
                  csrrsi       t0, 0x340, 0
                  sltiu        a3, sp, -582
                  addw         t1, a7, gp
                  auipc        zero, 179378
                  csrrs        t6, 0x340, s6
                  andi         a4, t1, -194
                  blt          s10, a3, 2842f
                  slti         a4, a1, 315
2842:             xor          ra, a6, s8
                  addw         a5, s5, t6
                  mulw         a4, t4, s5
                  bge          s8, a7, 2853f
                  c.subw       a2, a5
                  c.addi       a3, 8
                  c.or         a2, a1
                  c.srli       s0, 22
                  csrrw        zero, 0x340, t2
                  sltiu        a0, t2, 1153
                  xor          zero, s6, sp
2853:             auipc        t2, 620668
                  c.slli       t1, 22
                  bltu         sp, a5, 2870f
                  c.bnez       a1, 2861f
                  sraiw        t4, s11, 9
                  c.addiw      gp, -1
                  c.sub        a3, a3
                  srli         s7, ra, 14
2861:             slti         zero, t3, 834
                  blt          zero, a7, 2868f
                  blt          s7, a3, 2866f
                  divw         s7, s7, t5
                  sll          zero, tp, t3
2866:             lui          s9, 135495
                  c.subw       a3, a5
2868:             slli         a6, a3, 38
                  c.bnez       a2, 2875f
2870:             bgeu         a4, t3, 2889f
                  mulh         t1, t1, s8
                  sub          t3, t4, s7
                  c.addi16sp   sp, 80
                  sub          a0, a6, s5
2875:             c.bnez       a0, 2893f
                  sltu         gp, a6, s10
                  subw         ra, a3, t3
                  remu         a0, s7, ra
                  c.or         a3, a4
                  xor          a7, s0, a1
                  slti         a5, gp, -50
                  divw         s8, s1, sp
                  srai         s10, sp, 40
                  sllw         t6, t0, tp
                  bgeu         a5, s6, 2890f
                  csrrci       s0, 0x340, 7
                  c.mv         t1, a5
                  slt          tp, s5, a0
2889:             andi         ra, s10, -1640
2890:             sraw         s1, s4, s10
                  slliw        gp, a1, 14
                  c.bnez       a4, 2912f
2893:             csrrw        gp, 0x340, t0
                  bne          s6, a6, 2913f
                  srai         t4, sp, 14
                  c.andi       s0, -1
                  sraw         t2, a0, a3
                  beq          t2, a3, 2900f
                  c.addi4spn   a3, sp, 224
2900:             slli         a4, a7, 14
                  slti         a6, s2, -1578
                  c.sub        a1, s0
                  c.addi16sp   sp, -16
                  c.andi       s1, 20
                  divu         a7, a3, a0
                  c.andi       a5, 3
                  xor          t6, s9, s7
                  remuw        t0, a5, a1
                  csrrsi       s8, 0x340, 14
                  csrrw        s7, 0x340, a3
                  c.beqz       s0, 2927f
2912:             c.add        t0, t1
2913:             c.li         ra, 16
                  remuw        s10, sp, s10
                  or           a3, sp, s3
                  c.addi4spn   a2, sp, 816
                  csrrc        t1, 0x340, s7
                  csrrs        sp, 0x340, a6
                  xor          a6, a4, t3
                  c.subw       s1, s0
                  c.bnez       s1, 2931f
                  slt          s7, s9, t1
                  subw         tp, s0, a1
                  srliw        a5, s4, 3
                  c.and        a5, a4
                  c.mv         s5, a7
2927:             srlw         s8, s5, t5
                  c.li         s9, 24
                  srliw        gp, s9, 26
                  csrrci       a5, 0x340, 0
2931:             or           s11, a3, s1
                  c.mv         s9, ra
                  remw         tp, s11, t0
                  c.subw       a1, s0
                  remuw        tp, s7, a7
                  sltu         a1, a7, s9
                  remu         t1, s8, a1
                  addw         s4, s6, a7
                  c.and        a4, a3
                  srliw        t4, a3, 25
                  mulh         s9, t2, t6
                  c.srli       a3, 14
                  sra          s9, t2, sp
                  c.and        s0, a2
                  xori         t6, t3, 81
                  divw         ra, t4, a7
                  srliw        ra, zero, 23
                  slliw        t4, s5, 28
                  c.beqz       a1, 2966f
                  c.sub        s0, a5
                  div          a5, sp, a7
                  srl          t0, s8, t0
                  blt          s6, t3, 2962f
                  slti         t2, a2, 1012
                  remu         sp, t2, s4
                  subw         s11, t1, a6
                  csrrw        tp, 0x340, t4
                  c.srli       a3, 21
                  c.sub        a2, a4
                  slli         a4, a2, 35
                  addiw        s10, t2, -602
2962:             auipc        s7, 320995
                  csrrci       a5, 0x340, 0
                  slliw        s7, tp, 27
                  bltu         a1, s10, 2974f
2966:             c.lui        s2, 1
                  div          a7, a0, s1
                  c.li         tp, 13
                  nop
                  c.addi16sp   sp, 368
                  c.srai       a1, 22
                  c.and        s0, a1
                  srlw         t0, a5, s8
2974:             divu         s7, s2, s6
                  blt          sp, tp, 2976f
2976:             bltu         t1, t0, 2986f
                  addiw        a1, a1, 143
                  c.sub        a1, a3
                  c.and        a0, a4
                  addw         zero, a0, t4
                  xori         s9, t1, 119
                  bne          s3, s9, 2995f
                  sltu         a6, a5, s8
                  csrrci       zero, 0x340, 9
                  addiw        s11, s6, -1386
2986:             xori         a6, sp, -1291
                  addiw        tp, t1, 1731
                  sraiw        tp, s5, 18
                  divuw        a5, s6, t5
                  nop
                  c.lui        gp, 23
                  c.srai       a5, 4
                  sll          s1, gp, a0
                  remw         s0, ra, t4
2995:             c.li         s0, 18
                  slt          a5, t2, a3
                  slt          a0, t6, gp
                  csrrw        sp, 0x340, a3
                  slt          t1, s1, s0
                  c.lui        a1, 22
                  c.slli       sp, 7
                  rem          s0, s0, s3
                  sraw         a3, t6, zero
                  auipc        t6, 459451
                  subw         a3, s0, s8
                  fence
                  addw         a0, s4, t6
                  fence.i
                  xori         s4, a5, 165
                  remu         s8, t5, a1
                  csrrsi       s10, 0x340, 25
                  bltu         t1, t6, 3021f
                  c.addi16sp   sp, 336
                  remuw        zero, s1, s9
                  c.addw       a0, a0
                  c.ebreak;c.nop;
                  mulh         a3, s5, t6
                  slliw        s2, a5, 16
                  c.xor        s1, a3
                  c.addw       a3, a0
3021:             bge          s4, t5, 3037f
                  c.nop
                  bne          t6, s3, 3024f
3024:             and          s4, s0, s4
                  bne          s11, a4, 3042f
                  mulw         s11, t3, s3
                  subw         a7, t6, a6
                  sltu         ra, a6, s4
                  c.addi16sp   sp, 240
                  srai         sp, sp, 51
                  xor          s8, s2, a2
                  xor          s4, t3, t4
                  c.addi       t3, 25
                  sra          a4, s2, s5
                  xor          s5, a1, a1
                  c.nop
3037:             c.add        t6, a2
                  fence.i
                  addw         t3, s11, a3
                  c.beqz       a3, 3050f
                  lui          a7, 430883
3042:             slti         ra, s1, 304
                  srli         a2, a7, 18
                  slliw        a1, tp, 10
                  .4byte 0x00100073 # ebreak
                  mulhsu       a5, s8, a3
                  srlw         t6, sp, s7
                  addi         a2, a1, -1348
                  mul          t1, t6, s4
3050:             csrrsi       gp, 0x340, 1
                  remuw        s9, s2, t2
                  srli         a0, s10, 52
                  andi         a3, s1, 1116
                  c.addi4spn   a0, sp, 944
                  srai         tp, a4, 0
                  c.addw       a4, a3
                  slti         a5, s6, 306
                  c.slli       a4, 24
                  c.ebreak;c.nop;
                  sll          s0, t4, s11
                  blt          t1, a3, 3071f
                  blt          a7, a7, 3072f
                  divu         a0, t1, s9
                  c.andi       a2, -1
                  ori          a3, s10, -1503
                  lui          t3, 317117
                  addiw        zero, s3, 175
                  xori         t1, t5, -961
                  bne          a0, s0, 3075f
                  csrrwi       s8, 0x340, 14
3071:             remu         a3, gp, a3
3072:             mulh         t2, s10, s7
                  csrrw        a6, 0x340, t1
                  c.addi4spn   s0, sp, 576
3075:             addi         sp, a1, -760
                  auipc        sp, 463652
                  sraw         s9, s6, a4
                  c.slli       t0, 9
                  .4byte 0x00100073 # ebreak
                  c.or         a0, s0
                  bge          s3, s7, 3083f
                  sub          s5, s11, a3
3083:             c.or         a1, a1
                  c.addi16sp   sp, -16
                  xori         tp, s10, -197
                  c.lui        a3, 31
                  c.and        a4, a2
                  mulhu        a7, s5, a0
                  divuw        a4, s9, s7
                  c.li         s2, -1
                  mulw         s9, s0, t3
                  slt          t3, s11, t4
                  sraiw        s8, s10, 4
                  bltu         t6, t0, 3100f
                  c.lui        a3, 9
                  remuw        t2, t0, a0
                  or           s10, a4, t0
                  c.mv         a1, a5
                  remw         s10, t1, t0
3100:             blt          s1, s11, 3115f
                  c.srli       a2, 20
                  .4byte 0x00100073 # ebreak
                  srai         s10, tp, 11
                  srli         a6, s6, 18
                  c.li         tp, 9
                  blt          s7, a2, 3123f
                  divuw        sp, t5, t5
                  andi         s9, tp, -947
                  sraw         ra, s1, s1
                  sraw         s9, zero, a4
                  add          t2, s7, s3
                  ori          s7, s6, 750
                  divu         zero, tp, t0
                  mulh         tp, s11, a5
3115:             and          a3, sp, gp
                  divw         s4, a1, s4
                  sub          a7, tp, s2
                  srli         a2, a5, 61
                  csrrwi       s9, 0x340, 2
                  srlw         a5, a2, s4
                  sraw         sp, a6, sp
                  or           zero, gp, t1
3123:             c.addiw      s2, 29
                  srlw         a2, s1, a0
                  sraiw        t4, a2, 1
                  add          s4, a0, tp
                  c.subw       a5, a2
                  csrrw        a0, 0x340, t6
                  sll          s8, s8, s6
                  auipc        a2, 471338
                  csrrs        a1, 0x340, s11
                  c.xor        a3, a4
                  srliw        s7, s6, 25
                  div          a6, s10, t2
                  csrrwi       a0, 0x340, 5
                  slti         s5, s1, 1196
                  mulhsu       s4, a0, t6
                  slliw        s1, s3, 14
                  mulhsu       t1, gp, ra
                  slli         s1, s2, 2
                  la           s2, region_0+1783 #start riscv_hazard_instr_stream_4
                  lb           a7, -59(s2)
                  ld           tp, 49(s2)
                  mulhu        s1, a7, s7
                  sh           s1, -53(s2)
                  addw         a0, tp, tp
                  sllw         a0, s7, s10
                  sb           tp, -42(s2)
                  ori          s1, s7, 278
                  lh           a0, 25(s2)
                  sb           s10, -36(s2)
                  div          a7, s10, s1
                  lb           a0, 34(s2)
                  sraw         s10, a7, a7
                  slt          s1, a0, a7
                  c.subw       a0, s1
                  c.srai       s1, 2
                  sb           s1, 8(s2)
                  sb           a7, 27(s2)
                  lh           a0, 37(s2)
                  sh           s10, -55(s2)
                  lh           a0, -15(s2)
                  add          tp, a7, s10
                  sh           tp, -49(s2)
                  c.addw       s1, s1
                  lh           a0, -33(s2)
                  sub          s10, a7, a7
                  lb           tp, 38(s2)
                  addw         tp, s7, s10
                  c.addi       a7, 27
                  lbu          a7, -3(s2)
                  sw           tp, 61(s2)
                  lb           a7, -31(s2) #end riscv_hazard_instr_stream_4
                  c.addw       a0, a4
                  sltiu        s9, t2, 524
                  or           gp, t2, s6
                  bne          tp, s0, 3146f
                  divu         a7, s2, zero
3146:             rem          a0, t4, s11
                  lui          a0, 601113
                  c.addw       a4, s0
                  c.addw       a3, a4
                  bne          s2, s2, 3154f
                  c.lui        ra, 30
                  add          s5, zero, a6
                  sraiw        s8, t1, 23
3154:             div          t2, s2, s4
                  mulhu        s2, ra, a3
                  divuw        tp, zero, s5
                  sub          s10, s6, s8
                  andi         s2, s0, -805
                  mulhsu       a7, tp, s0
                  sraw         s11, t5, s5
                  c.nop
                  remuw        s0, t3, tp
                  subw         t1, gp, t6
                  c.or         a2, a5
                  c.beqz       s0, 3167f
                  nop
3167:             sra          s8, zero, t2
                  c.add        a1, s10
                  c.sub        s1, a5
                  srliw        a1, s7, 9
                  csrrs        t3, 0x340, s10
                  remuw        a0, s1, t6
                  c.or         a0, a5
                  subw         t6, a3, a6
                  c.li         gp, 18
                  addi         a3, s9, 742
                  addw         t4, sp, s3
                  c.addiw      s9, 8
                  blt          a2, t6, 3182f
                  ori          tp, t0, 1917
                  xor          s9, t0, t4
3182:             c.addi16sp   sp, -16
                  remu         s11, a4, a2
                  csrrwi       s0, 0x340, 28
                  lui          s2, 651331
                  c.addi16sp   sp, 368
                  sra          a2, t4, a3
                  slt          t2, s11, a5
                  srli         s8, t2, 27
                  divuw        ra, a7, s9
                  csrrwi       s0, 0x340, 30
                  sltiu        s7, a5, -700
                  bgeu         a6, t0, 3198f
                  c.addiw      t6, 8
                  divuw        a5, a3, s10
                  mul          a4, t2, s2
                  sra          a0, t4, zero
3198:             mulw         a3, t3, a2
                  c.slli       t2, 21
                  mul          a6, s7, a3
                  csrrci       a6, 0x340, 22
                  slt          a3, a4, s3
                  xor          t1, a4, a2
                  beq          t5, s6, 3216f
                  subw         s5, t4, gp
                  sraw         a3, a5, a4
                  csrrsi       t6, 0x340, 5
                  beq          s10, s7, 3227f
                  srlw         t6, gp, t3
                  add          t6, s10, t3
                  c.addi4spn   a5, sp, 288
                  csrrw        s7, 0x340, s6
                  c.and        s1, s0
                  bge          ra, s5, 3233f
                  c.xor        a4, a3
3216:             xori         a5, s8, -973
                  addi         t2, a1, 1237
                  xor          s9, gp, t2
                  andi         a2, s5, 986
                  csrrc        s10, 0x340, s0
                  csrrw        t0, 0x340, s6
                  lui          t3, 1022037
                  c.beqz       a3, 3243f
                  blt          t0, a0, 3242f
                  remw         sp, a1, t4
                  beq          t5, a3, 3235f
3227:             xor          a2, a4, a7
                  addiw        s2, s5, 1385
                  nop
                  xor          a6, a0, a1
                  c.srai       a5, 31
                  sllw         zero, s9, s3
3233:             ori          a7, s1, -1365
                  subw         ra, t0, s2
3235:             bgeu         a1, s4, 3240f
                  c.bnez       a4, 3238f
                  c.addi       s5, 9
3238:             ori          a7, s1, 1555
                  c.add        a3, gp
3240:             csrrs        a4, 0x340, s0
                  remuw        s0, s11, t0
                  la           sp, region_1+1592 #start riscv_hazard_instr_stream_1
                  sw           a4, -20(sp)
                  divu         a7, tp, a2
                  c.mv         tp, a4
                  lb           a2, 45(sp)
                  lbu          a2, -59(sp)
                  addiw        s0, a4, -711
                  sb           s11, -39(sp)
                  lb           a4, 7(sp)
                  c.lui        a4, 13
                  sra          tp, a2, a4
                  c.and        a4, s0
                  mulhsu       a2, tp, s0
                  lbu          a7, 34(sp)
                  sb           a7, 61(sp)
                  lhu          a4, 38(sp)
                  sh           s11, -6(sp)
                  sb           tp, 61(sp)
                  lb           tp, 7(sp)
                  div          a4, a4, a4
                  lb           a7, -39(sp)
                  c.addi       a4, -1
                  lbu          tp, 33(sp)
                  sb           s11, -27(sp)
                  lbu          a7, -26(sp)
                  sra          a4, s11, a7
                  c.lwsp       a7, 12(sp)
                  c.andi       a2, -1
                  sraiw        a2, a7, 29
                  sh           a4, 30(sp)
                  lb           a4, -30(sp)
                  lb           tp, 6(sp)
                  sb           s0, 21(sp)
                  sh           a4, -34(sp)
                  csrrsi       s11, 0x340, 0
                  c.swsp       a7, 52(sp)
                  .4byte 0x00100073 # ebreak
                  sb           s0, -52(sp) #end riscv_hazard_instr_stream_1
3242:             csrrwi       s5, 0x340, 24
3243:             slt          a6, sp, tp
                  c.addi4spn   s0, sp, 992
                  subw         s7, a6, t6
                  lui          s0, 894786
                  mulhsu       zero, t5, a2
                  addi         s7, s1, 169
                  subw         s4, t4, a3
                  sllw         a3, a1, gp
                  div          a3, s9, t6
                  c.or         a4, a5
                  xori         s8, a6, -1191
                  nop
                  c.andi       a1, 8
                  slli         s10, a6, 53
                  csrrc        s7, 0x340, t3
                  remw         gp, a7, ra
                  c.addi16sp   sp, -16
                  nop
                  c.and        a4, a1
                  csrrsi       s8, 0x340, 26
                  remu         zero, t3, s1
                  c.addw       a5, a1
                  c.add        s2, s8
                  remu         gp, t6, a6
                  c.add        a0, a3
                  c.ebreak;c.nop;
                  mul          a1, a7, t3
                  c.addi       t3, 30
                  sra          a7, t5, t0
                  csrrci       s9, 0x340, 7
                  c.srli       s1, 22
                  c.subw       a1, a5
                  mulhu        a6, s2, s0
                  sltu         s5, ra, s0
                  remuw        a5, zero, a6
                  slt          ra, t2, ra
                  c.sub        a5, s0
                  mulhsu       a3, a3, gp
                  c.slli       a0, 8
                  c.add        a5, t3
                  addiw        a2, t5, 1125
                  c.addi16sp   sp, -16
                  c.addi       a2, 5
                  c.bnez       a0, 3294f
                  mulhsu       t3, gp, s1
                  c.andi       a5, -1
                  divuw        t1, sp, s7
                  sra          ra, t1, s8
                  nop
                  sra          s5, a5, a0
                  c.lui        s0, 8
3294:             c.addi16sp   sp, 352
                  subw         a1, a2, a3
                  c.nop
                  c.bnez       a3, 3306f
                  c.or         a0, a1
                  mulh         t4, s9, a7
                  sraw         a4, s1, s5
                  addi         s7, tp, 1282
                  blt          t6, gp, 3303f
3303:             divw         s5, tp, tp
                  sraw         s1, s7, s4
                  sllw         s1, a2, s8
3306:             bltu         s1, a2, 3312f
                  c.addw       a1, a2
                  c.addw       a5, a1
                  c.addi       t3, -1
                  c.srli       a2, 9
                  remuw        s7, s2, t0
3312:             c.bnez       a3, 3322f
                  c.andi       a4, 19
                  ori          s2, s4, -660
                  andi         zero, s11, 1592
                  c.add        s7, s4
                  and          t1, s8, a0
                  mul          s7, t1, a2
                  c.addi4spn   a1, sp, 224
                  srliw        t0, t4, 26
                  srlw         t1, s8, s5
3322:             xori         s11, s2, 728
                  auipc        zero, 349251
                  srli         s5, t6, 56
                  fence.i
                  bne          ra, s10, 3342f
                  xor          a4, a6, a4
                  csrrci       s11, 0x340, 0
                  c.addiw      t6, -1
                  xor          s5, ra, a4
                  c.or         a1, a2
                  c.subw       a3, a4
                  c.li         a6, -1
                  bgeu         a3, s11, 3353f
                  srliw        s10, s9, 0
                  lui          a4, 237692
                  andi         tp, s9, -637
                  c.andi       s0, -1
                  c.li         tp, 11
                  c.xor        a3, s1
                  c.slli       a4, 22
3342:             sra          t2, a0, a1
                  c.and        a4, a1
                  c.or         a4, s1
                  bgeu         a5, a2, 3351f
                  fence
                  bne          s3, a1, 3349f
                  csrrsi       tp, 0x340, 0
3349:             csrrsi       s9, 0x340, 0
                  slt          t2, s0, s5
3351:             csrrc        a7, 0x340, s2
                  remu         s5, s11, a3
3353:             mulhsu       sp, a3, s1
                  srai         s4, gp, 37
                  c.ebreak;c.nop;
                  srli         a1, s1, 4
                  srlw         s0, t6, t2
                  mulh         s1, a1, s10
                  csrrc        a3, 0x340, sp
                  csrrsi       tp, 0x340, 10
                  bgeu         a0, s10, 3378f
                  c.addw       a5, a5
                  addiw        a7, a4, 787
                  andi         a7, t0, -1965
                  div          s11, a7, a0
                  div          a5, s2, s9
                  la           s0, region_0+1465 #start load_store_instr_stream_1
                  lb           a7, -1389(s0)
                  lbu          a4, -838(s0)
                  la           s1, region_1+1619 #start load_store_instr_stream_0
                  lb           t0, 5(s1)
                  lb           a1, 371(s0)
                  lb           t6, 8(s1)
                  ld           t6, 167(s0)
                  lbu          t6, 15(s1)
                  lb           a2, -6(s1)
                  lbu          a2, -1332(s0)
                  sb           a2, -9(s1)
                  sb           s6, 9(s1)
                  lbu          a5, 73(s0)
                  lb           s10, -692(s0)
                  lb           a4, 12(s1)
                  lbu          a2, -257(s0)
                  lbu          gp, 0(s1)
                  sb           a1, -800(s0) #end load_store_instr_stream_1
                  lbu          s11, 2(s1)
                  sd           a5, 5(s1) #end load_store_instr_stream_0
                  c.and        a4, a2
                  andi         t2, s4, -1488
                  mul          s9, s8, a4
                  c.addw       a5, a4
                  c.ebreak;c.nop;
                  c.xor        a2, s0
                  csrrwi       sp, 0x340, 7
                  c.sub        a1, a0
                  slliw        t3, gp, 16
                  c.li         s7, -1
                  csrrci       a4, 0x340, 14
3378:             xori         a4, a4, -483
                  c.bnez       a2, 3384f
                  srli         s4, a6, 32
                  fence.i
                  remuw        t0, a5, s1
                  .4byte 0x00100073 # ebreak
3384:             fence
                  c.addi4spn   a3, sp, 960
                  mulhsu       t1, t2, s1
                  c.srli       s0, 4
                  sltiu        s8, zero, 1094
                  bltu         a3, s5, 3398f
                  addw         a7, zero, a4
                  addiw        zero, t4, 1412
                  sll          s4, sp, tp
                  div          a2, t4, s0
                  c.srli       a2, 5
                  fence
                  c.and        a1, a3
                  csrrc        s9, 0x340, a4
3398:             c.or         a2, a1
                  rem          a7, gp, gp
                  sltiu        a5, a5, 1096
                  remu         t1, t5, s11
                  srl          a5, zero, s11
                  addw         s7, s0, a5
                  ori          t6, s8, -130
                  la           a4, region_1+188 #start riscv_hazard_instr_stream_5
                  sb           s10, 1497(a4)
                  ori          ra, ra, -1530
                  c.nop
                  lbu          tp, 261(a4)
                  sb           s10, 1145(a4)
                  csrrc        tp, 0x340, a0
                  remuw        a0, ra, a3
                  sb           ra, 251(a4)
                  lhu          ra, 546(a4)
                  sb           a5, 1373(a4)
                  lbu          a5, 412(a4)
                  srlw         ra, a0, a3
                  csrrw        a0, 0x340, tp
                  remuw        a5, a5, s10
                  lbu          a0, 1235(a4)
                  lb           a0, 1423(a4)
                  lbu          ra, 1681(a4)
                  mulh         s10, a0, a3
                  lb           ra, 1440(a4)
                  srai         a3, tp, 46
                  c.addiw      a0, -1
                  lbu          ra, 1598(a4)
                  sb           a0, 1428(a4)
                  lhu          a5, 1490(a4)
                  slliw        tp, a5, 13
                  andi         ra, tp, -1713
                  lb           ra, 363(a4)
                  lb           a3, 491(a4)
                  c.addw       a3, a3
                  mul          s10, a5, a5
                  csrrci       tp, 0x340, 30
                  c.nop
                  c.add        a3, a0
                  add          tp, ra, tp
                  sra          ra, s10, ra
                  slliw        tp, ra, 31
                  divuw        a5, ra, s10
                  lw           ra, 1736(a4)
                  lhu          s10, 1364(a4)
                  c.ebreak;c.nop;
                  srliw        a0, a0, 5
                  sb           a5, 281(a4) #end riscv_hazard_instr_stream_5
                  c.add        t6, s1
                  srli         a6, s10, 38
                  c.addiw      s11, 12
                  remu         t0, a4, t2
                  remw         a0, t1, a4
                  mulhu        t4, s11, a3
                  c.subw       s0, a3
                  mulh         a0, ra, s0
                  csrrs        sp, 0x340, s9
                  addiw        t2, a3, 489
                  c.addi       a0, 3
                  bgeu         a3, s9, 3419f
                  slti         t0, s9, 345
                  bgeu         s10, t4, 3430f
3419:             csrrc        t3, 0x340, t2
                  c.li         s8, 0
                  bgeu         s8, s11, 3427f
                  bne          s7, s10, 3423f
3423:             mulhu        t3, s2, t0
                  add          s10, tp, t1
                  addi         a1, zero, 1170
                  c.andi       a5, -1
3427:             slti         a6, t6, 480
                  slli         a0, a3, 41
                  slt          a2, a0, s5
3430:             ori          a2, a4, 1672
                  fence.i
                  sub          s4, s0, a2
                  .4byte 0x00100073 # ebreak
                  srli         ra, sp, 8
                  csrrw        a1, 0x340, s11
                  srl          s10, s2, t3
                  c.addi4spn   a4, sp, 864
                  c.addi       a0, -1
                  c.slli       s0, 26
                  c.beqz       a4, 3441f
3441:             bne          a4, a7, 3458f
                  srai         s8, t4, 6
                  sltu         t0, ra, s9
                  c.sub        a2, a5
                  mulw         t1, sp, t6
                  srlw         t2, t4, gp
                  c.subw       a0, a2
                  sltiu        a7, t3, 690
                  addi         t3, t0, 1465
                  c.slli       t4, 2
                  or           t0, s8, s0
                  sltiu        tp, ra, 1945
                  remuw        t1, t5, zero
                  sltu         s11, s6, gp
                  c.beqz       s0, 3473f
                  nop
                  c.addw       a3, s0
3458:             fence.i
                  c.mv         t0, t1
                  xor          sp, t6, t2
                  c.and        a5, a3
                  sra          s0, s9, s5
                  c.bnez       a3, 3473f
                  xori         t0, s1, 69
                  auipc        gp, 72028
                  c.subw       a3, s0
                  mulhu        tp, zero, a4
                  c.subw       a0, a3
                  c.beqz       a4, 3477f
                  slli         s10, t4, 43
                  csrrs        s1, 0x340, ra
                  c.li         s4, 0
3473:             slli         s0, s10, 2
                  c.bnez       s0, 3494f
                  nop
                  c.lui        a6, 8
3477:             c.li         s8, 18
                  mul          s1, t5, a1
                  divuw        a7, a1, t6
                  addiw        gp, a5, 255
                  c.bnez       a2, 3500f
                  c.addi16sp   sp, 448
                  bltu         t4, s7, 3498f
                  addi         t1, a0, 935
                  div          zero, s2, a4
                  remw         t4, s6, a4
                  csrrs        gp, 0x340, a4
                  beq          s5, gp, 3490f
                  sub          s7, s7, a4
3490:             sll          ra, s8, s6
                  blt          s7, a3, 3500f
                  c.addi       a0, 17
                  c.xor        a0, s1
3494:             c.bnez       s1, 3503f
                  mulw         a2, t0, a5
                  c.ebreak;c.nop;
                  blt          t6, gp, 3502f
3498:             c.srai       a5, 28
                  remu         tp, s0, s8
3500:             addi         a0, s11, -1365
                  beq          s10, zero, 3511f
3502:             bltu         s4, a5, 3504f
3503:             c.addi       t4, -1
3504:             c.ebreak;c.nop;
                  c.xor        a2, s1
                  ori          s7, gp, -245
                  c.subw       a0, a3
                  mul          s9, t6, s2
                  sllw         a2, t3, a1
                  .4byte 0x00100073 # ebreak
3511:             c.or         a0, s0
                  srlw         gp, a0, s11
                  srai         t4, a7, 12
                  slli         s4, t3, 15
                  srai         t2, a3, 61
                  mulw         a4, s3, s3
                  c.nop
                  sll          t1, a2, s1
                  c.add        s4, s0
                  c.xor        a0, a2
                  c.mv         s7, t5
                  ori          a7, tp, 1224
                  nop
                  addw         t1, gp, s4
                  addiw        s0, s8, -1010
                  c.or         s0, a4
                  mulh         s8, a5, s5
                  c.beqz       a4, 3532f
                  remw         sp, tp, s6
                  c.andi       a0, -1
                  addw         s8, t4, a2
3532:             sll          gp, s0, a4
                  blt          t1, ra, 3535f
                  srliw        zero, s9, 24
3535:             c.add        s10, t3
                  c.add        s7, a3
                  xori         s5, sp, 1140
                  and          a6, s2, s5
                  c.add        s11, t0
                  c.xor        s0, s0
                  c.li         s5, -1
                  c.lui        t6, 3
                  remu         t2, sp, t4
                  bltu         tp, a6, 3550f
                  andi         s4, s4, 155
                  srlw         s8, s0, a1
                  remw         gp, a4, t5
                  c.bnez       s1, 3561f
                  c.add        s1, s4
3550:             c.addiw      s5, -1
                  csrrc        s1, 0x340, s7
                  c.add        t1, a2
                  xor          s0, s4, s6
                  c.or         a3, a1
                  bne          s4, s10, 3567f
                  mulh         s7, s9, ra
                  srliw        s2, a2, 3
                  ori          tp, s11, 1871
                  addiw        t2, a7, 847
                  c.bnez       a5, 3565f
3561:             srlw         s4, s6, t3
                  srai         tp, a4, 48
                  sltu         s9, s4, a4
                  srlw         sp, t2, t1
3565:             c.nop
                  c.subw       a1, s1
3567:             blt          a6, t1, 3570f
                  c.slli       gp, 3
                  sub          t1, s6, a1
3570:             bne          s11, t1, 3589f
                  c.addi4spn   a2, sp, 688
                  c.beqz       a4, 3574f
                  csrrci       s4, 0x340, 14
3574:             srl          s7, t0, s4
                  srliw        zero, a0, 27
                  ori          s4, zero, 1420
                  sltiu        s1, a3, 1621
                  addw         s10, a4, t0
                  srliw        s1, t5, 30
                  mulh         s10, s7, ra
                  sraiw        a4, t5, 27
                  addi         s10, s7, -1584
                  xori         t2, tp, 1476
                  csrrsi       t3, 0x340, 29
                  slti         a1, t1, -1804
                  c.lui        s8, 5
                  mulw         ra, zero, a7
                  csrrc        tp, 0x340, tp
3589:             srlw         s11, gp, s8
                  la           sp, region_0+61 #start riscv_load_store_rand_instr_stream_3
                  ori          t1, a2, 341
                  srliw        zero, a1, 6
                  lbu          t2, -31(sp)
                  lh           s7, 37(sp)
                  lbu          s4, -52(sp)
                  lw           s5, -17(sp)
                  sb           s5, -48(sp)
                  lb           a4, -6(sp)
                  csrrs        s8, 0x340, zero
                  lbu          t0, -14(sp)
                  csrrc        s7, 0x340, t2
                  xori         a5, a5, -820
                  lh           t6, 39(sp)
                  sllw         s11, a7, s6
                  lbu          a3, -36(sp)
                  lb           t4, 7(sp)
                  lhu          a0, -55(sp)
                  lb           s2, 24(sp)
                  lbu          t0, 19(sp)
                  lb           a1, 25(sp)
                  nop
                  lbu          s0, 62(sp)
                  slt          a7, t3, a4
                  rem          s0, s9, a2
                  lbu          s11, 38(sp)
                  sh           t0, -7(sp)
                  lh           s4, 29(sp)
                  sb           t4, -13(sp)
                  lb           t1, 59(sp)
                  lbu          s1, -16(sp)
                  lbu          a5, -59(sp)
                  lb           tp, -58(sp)
                  c.li         t1, -1
                  lb           t6, 53(sp)
                  mulw         s10, s10, s11
                  lbu          a3, 41(sp)
                  lbu          a2, -48(sp)
                  nop
                  sw           t0, 59(sp)
                  lb           a7, -24(sp) #end riscv_load_store_rand_instr_stream_3
                  c.slli       a3, 25
                  c.add        s7, s3
                  slt          s4, ra, t1
                  c.sub        a1, s1
                  slli         zero, a3, 32
                  sraiw        a3, s10, 11
                  c.add        ra, s8
                  slt          t2, a2, tp
                  divu         a1, tp, s0
                  csrrwi       zero, 0x340, 7
                  sra          t2, a4, s9
                  subw         a7, t3, s1
                  c.add        a3, a6
                  slt          s8, s1, s9
                  csrrc        s0, 0x340, sp
                  or           t2, s1, a4
                  sllw         a4, t2, t2
                  c.beqz       a5, 3613f
                  c.bnez       a2, 3617f
                  srliw        t0, sp, 29
                  lui          t3, 234829
                  csrrc        a5, 0x340, t0
                  slt          s7, t2, s8
3613:             sll          s8, a3, s8
                  c.srai       a1, 27
                  sra          a3, a5, s7
                  slli         t6, sp, 56
3617:             c.ebreak;c.nop;
                  addi         s9, s5, -1496
                  mulh         a0, a1, t2
                  srliw        s10, s4, 31
                  lui          gp, 179616
                  .4byte 0x00100073 # ebreak
                  c.nop
                  slti         a1, s3, 713
                  rem          s4, a3, a5
                  slti         t2, zero, 1892
                  c.add        t3, s5
                  bltu         s4, s4, 3644f
                  csrrw        t2, 0x340, a4
                  add          a6, s4, s10
                  slt          a4, t5, t4
                  c.nop
                  addi         s2, s2, -502
                  rem          t6, a5, a6
                  sub          t3, s11, s9
                  sllw         s5, a4, s0
                  c.and        a2, a4
                  srl          s1, s2, a5
                  sub          s4, s2, s9
                  div          s2, s8, a1
                  csrrwi       s2, 0x340, 18
                  xor          s2, s4, a6
                  la           tp, region_0+1900 #start riscv_hazard_instr_stream_0
                  c.subw       a3, a3
                  slli         s7, a3, 51
                  xor          a1, t4, s9
                  rem          a3, a1, s9
                  ld           s10, 20(tp)
                  divw         s9, a1, s7
                  sb           s10, -6(tp)
                  lb           t4, 51(tp)
                  lbu          a3, -6(tp)
                  .4byte 0x00100073 # ebreak
                  c.andi       a1, 6
                  or           s10, a3, a1
                  sub          t4, s9, a1
                  divuw        s9, t4, s10
                  lbu          a3, 33(tp)
                  add          t4, s9, s9
                  sb           s7, 17(tp)
                  lb           t4, 9(tp)
                  sb           a1, -57(tp)
                  lw           a3, 32(tp)
                  addi         s10, s7, -716
                  lbu          s7, -7(tp)
                  sb           s7, 10(tp)
                  fence.i
                  sw           s10, -36(tp)
                  lw           s7, -32(tp)
                  sll          s10, a3, s9
                  mulhsu       s10, a1, a1
                  sb           s7, 59(tp)
                  lwu          s10, -4(tp)
                  remu         a1, s7, s7
                  sd           t4, -36(tp)
                  addi         a1, s9, -1458
                  lbu          s7, -14(tp)
                  srlw         s7, a1, a3
                  divuw        a1, s10, a3
                  c.ebreak;c.nop;
                  csrrwi       a1, 0x340, 12
                  srl          a3, s7, s9
                  xori         s10, s9, 767
                  lhu          s9, 40(tp)
                  sh           a3, -28(tp) #end riscv_hazard_instr_stream_0
                  sraw         s7, t6, zero
3644:             c.sub        s0, a4
                  c.add        s8, a5
                  srliw        s8, a0, 27
                  bltu         a1, t4, 3649f
                  divw         a1, t5, ra
3649:             sllw         s10, sp, sp
                  sllw         a3, s2, s7
                  csrrs        s4, 0x340, s4
                  sllw         a3, s2, s4
                  sra          s10, sp, sp
                  csrrwi       tp, 0x340, 0
                  bge          a2, a6, 3672f
                  ori          zero, t2, -1887
                  bltu         t1, sp, 3659f
                  addiw        a0, s5, 1254
3659:             bne          s11, s0, 3660f
3660:             c.mv         t0, s6
                  c.andi       s0, -1
                  lui          s2, 34710
                  fence
                  .4byte 0x00100073 # ebreak
                  mul          t1, a6, a3
                  fence.i
                  mulw         t0, t0, a5
                  beq          a6, a3, 3677f
                  andi         a3, s4, 593
                  slti         s8, s1, 1423
                  remw         s4, s2, t5
3672:             srli         t0, a4, 20
                  div          t6, t5, a4
                  mulw         s0, sp, a5
                  sra          a2, t0, s10
                  c.addi       s8, -1
3677:             add          a3, t6, a5
                  remw         a2, s11, a2
                  slti         t6, a6, -1653
                  slti         a7, t5, 1882
                  c.xor        a5, a0
                  sltu         t0, a2, t4
                  sraiw        sp, s11, 8
                  c.srli       a4, 23
                  srlw         s1, gp, t4
                  srliw        a1, s1, 3
                  csrrci       s4, 0x340, 24
                  and          s0, a3, s1
                  div          s4, s5, s8
                  c.li         s2, -1
                  fence
                  srai         s8, sp, 30
                  sraiw        s4, t2, 1
                  c.addiw      a3, -1
                  sllw         a5, t2, a3
                  csrrc        t1, 0x340, s1
                  bgeu         t0, s7, 3710f
                  sraiw        gp, t3, 15
                  csrrw        t6, 0x340, s8
                  bne          t5, t3, 3706f
                  bltu         a5, s0, 3716f
                  sra          s9, s4, s9
                  addw         gp, t1, a6
                  c.andi       a2, 13
                  csrrc        a5, 0x340, s5
3706:             csrrs        tp, 0x340, a1
                  srliw        tp, a1, 9
                  xor          s4, s6, s5
                  slliw        tp, t6, 9
3710:             c.or         a3, a1
                  add          a3, s2, a6
                  and          s9, t6, a1
                  csrrsi       t2, 0x340, 0
                  nop
                  or           t4, s7, t1
3716:             c.mv         t2, a1
                  slliw        s10, sp, 18
                  add          zero, sp, t5
                  srli         s4, t6, 17
                  mulh         s10, tp, s2
                  divw         s7, t0, t1
                  and          t3, s9, s10
                  c.srli       a5, 5
                  bne          t5, s4, 3726f
                  remw         s10, gp, t2
3726:             divw         a0, t0, s6
                  xori         s1, s0, 1069
                  csrrwi       sp, 0x340, 30
                  c.srai       a2, 8
                  sltu         s11, t3, s5
                  c.subw       a2, a2
                  slti         s7, t4, 1782
                  remw         t4, a3, s11
                  c.addi16sp   sp, -16
                  csrrw        t4, 0x340, gp
                  lui          s1, 731941
                  srlw         t3, sp, s4
                  c.sub        s1, a3
                  slli         zero, t1, 39
                  c.or         a2, a1
                  srliw        s8, s4, 24
                  fence
                  sllw         a0, s4, a4
                  bltu         gp, s3, 3749f
                  nop
                  add          a4, s8, t0
                  ori          a2, a1, 303
                  addiw        a7, zero, -473
3749:             addi         s0, s3, 1433
                  bge          sp, a5, 3768f
                  c.lui        a1, 3
                  c.add        s1, s11
                  andi         gp, t3, 1962
                  c.li         a1, -1
                  c.xor        s1, a0
                  bgeu         a5, s7, 3766f
                  slti         s2, s9, -1719
                  mulh         s5, a6, s1
                  c.srai       a1, 19
                  div          s11, tp, tp
                  c.beqz       a4, 3762f
3762:             addiw        t2, s5, 973
                  c.ebreak;c.nop;
                  srli         a3, sp, 54
                  subw         a1, gp, s10
3766:             bge          gp, tp, 3774f
                  fence.i
3768:             csrrwi       t0, 0x340, 25
                  addiw        s7, s5, -469
                  remuw        sp, t0, t1
                  srliw        s8, gp, 4
                  srl          a2, s9, s4
                  mul          s5, a7, s5
3774:             c.andi       s0, -1
                  addi         t0, t2, -156
                  c.andi       a0, -1
                  nop
                  lui          s1, 977707
                  addw         s1, a2, s6
                  c.addw       a1, a2
                  c.sub        a2, s1
                  xori         s2, a2, 1174
                  lui          sp, 654959
                  csrrc        s9, 0x340, gp
                  c.andi       a1, -1
                  bge          t1, a1, 3803f
                  slti         ra, t4, -480
                  blt          s6, tp, 3798f
                  c.xor        a4, s0
                  xor          a6, s5, s10
                  c.li         a0, 23
                  addw         s2, t4, tp
                  csrrc        a1, 0x340, a0
                  c.addi       tp, -1
                  subw         tp, t4, t0
                  srli         t3, sp, 49
                  c.xor        a5, a1
3798:             c.mv         t2, s1
                  sltu         zero, s4, zero
                  div          a3, s0, sp
                  sra          a6, s10, t5
                  slli         a2, zero, 12
3803:             sltiu        t3, zero, 1475
                  csrrs        tp, 0x340, s3
                  c.mv         s9, s1
                  c.xor        a3, s0
                  c.mv         ra, s2
                  addi         s11, t1, -891
                  c.andi       a0, -1
                  remu         a0, tp, s0
                  nop
                  fence
                  c.nop
                  c.bnez       a5, 3820f
                  sltu         t1, s4, t6
                  c.lui        s10, 3
                  sra          a7, ra, s1
                  divw         a2, tp, a7
                  c.subw       a1, a4
3820:             c.li         t1, -1
                  xori         tp, a2, -283
                  remuw        gp, s11, s0
                  c.nop
                  divuw        a1, s5, t1
                  c.srai       a3, 20
                  divw         s8, t4, s10
                  lui          s8, 120432
                  sra          gp, s2, a6
                  c.mv         t1, a2
                  bge          s2, zero, 3849f
                  c.and        a1, a3
                  csrrwi       a2, 0x340, 6
                  ori          s11, a4, -628
                  add          s9, s5, a7
                  c.li         a5, -1
                  bgeu         s2, s1, 3856f
                  remw         a7, t1, t2
                  c.subw       a5, s0
                  srliw        s8, t2, 5
                  srlw         s2, t2, a5
                  fence.i
                  c.ebreak;c.nop;
                  sraiw        s5, s7, 2
                  bge          s10, zero, 3848f
                  sraw         s9, t2, zero
                  or           s0, t0, s8
                  beq          tp, s4, 3857f
3848:             c.or         a3, a0
3849:             nop
                  csrrsi       s1, 0x340, 0
                  srliw        s11, s5, 29
                  auipc        t1, 828505
                  addiw        s11, s7, -1228
                  c.ebreak;c.nop;
                  c.srai       a3, 9
3856:             slt          t2, s10, a4
3857:             addw         s2, t2, a5
                  slliw        s8, s7, 27
                  sra          a1, s11, s5
                  rem          s0, s0, s0
                  csrrs        s1, 0x340, s0
                  sltiu        a7, zero, -395
                  fence.i
                  addw         gp, t1, s8
                  divw         sp, t1, s4
                  remw         a4, s1, t0
                  and          t0, t2, a3
                  c.srli       s1, 26
                  slt          t0, s3, tp
                  xori         sp, t0, 1191
                  c.srli       a0, 5
                  fence
                  bne          t1, zero, 3882f
                  c.and        a4, a2
                  c.andi       a4, 3
                  remw         t4, s2, s9
                  remuw        s5, s8, ra
                  la           a0, region_0+1162 #start load_store_instr_stream_0
                  la           s2, region_1+1902 #start load_store_instr_stream_1
                  lbu          zero, -165(s2)
                  lh           s7, -36(a0)
                  sh           t0, -830(s2)
                  sb           t6, -152(s2)
                  sb           t2, 46(a0)
                  lb           ra, -61(a0)
                  sb           a6, -774(s2)
                  sb           s1, -1660(s2) #end load_store_instr_stream_1
                  sb           ra, -1(a0)
                  lhu          s11, 32(a0)
                  lb           t3, 13(a0) #end load_store_instr_stream_0
                  and          a6, a5, sp
                  c.and        s0, a4
                  c.bnez       a0, 3892f
                  xori         gp, a3, 1084
3882:             c.srli       a1, 9
                  xor          a6, t2, zero
                  c.subw       a2, a2
                  mulh         t0, ra, zero
                  lui          t1, 899342
                  c.sub        a2, s0
                  c.addiw      s5, -1
                  auipc        s0, 206351
                  csrrc        a0, 0x340, a3
                  srai         s10, a0, 42
3892:             c.srai       a2, 25
                  bne          t3, s2, 3903f
                  and          zero, t3, s11
                  sllw         s2, s6, sp
                  c.or         s1, a2
                  fence.i
                  xori         t4, s2, 632
                  srlw         s10, gp, t4
                  rem          a7, s6, gp
                  sub          tp, t0, t6
                  c.bnez       a4, 3921f
3903:             srl          s9, sp, s5
                  c.addiw      t6, 31
                  c.addi16sp   sp, -16
                  c.addw       s0, a1
                  beq          gp, a1, 3909f
                  addi         a3, a5, 151
3909:             ori          ra, t2, 1363
                  slt          s2, t3, t4
                  csrrci       t4, 0x340, 17
                  csrrs        t3, 0x340, a4
                  remw         t2, sp, a3
                  sra          zero, s0, s8
                  sltu         t3, s0, t4
                  csrrsi       t2, 0x340, 5
                  bne          a7, s1, 3923f
                  srl          t6, s10, s0
                  or           t4, s4, s10
                  c.subw       s1, a4
3921:             c.subw       a3, s0
                  rem          s2, t4, a2
3923:             or           s0, t4, s11
                  c.bnez       a0, 3925f
3925:             fence
                  sllw         s0, t2, s3
                  fence.i
                  slli         a4, s10, 21
                  c.addi       t6, -1
                  sltiu        s0, s4, 901
                  lui          t1, 641335
                  mulh         s2, s10, a2
                  bge          s11, s1, 3949f
                  csrrsi       a4, 0x340, 29
                  divuw        t6, a6, s7
                  c.srai       a5, 1
                  c.beqz       a2, 3947f
                  remu         a1, zero, t0
                  c.addw       a4, s1
                  bltu         a0, zero, 3945f
                  addi         a4, zero, -1613
                  slli         s10, a7, 30
                  c.mv         tp, s1
                  rem          a0, s10, a1
3945:             c.add        a3, a2
                  sraw         a3, s6, s7
3947:             mulh         t6, t0, t5
                  divw         sp, s1, t3
3949:             addw         a4, a0, s7
                  c.addi4spn   a3, sp, 480
                  fence
                  c.srli       a4, 26
                  fence
                  add          a0, s9, s6
                  sllw         t6, sp, t2
                  c.beqz       a3, 3957f
3957:             subw         s10, a7, s2
                  csrrs        sp, 0x340, t0
                  add          t2, t2, tp
                  csrrc        zero, 0x340, a7
                  div          s9, a4, a4
                  bltu         s3, t4, 3977f
                  mulh         ra, a5, sp
                  c.addiw      s5, -1
                  c.addi16sp   sp, 192
                  remuw        zero, tp, tp
                  csrrs        s9, 0x340, sp
                  csrrs        s9, 0x340, a3
                  remu         t0, a2, a7
                  mulh         s5, tp, s3
                  c.ebreak;c.nop;
                  c.and        a1, a1
                  c.addi       t1, -1
                  c.or         a3, s0
                  csrrci       s4, 0x340, 0
                  rem          t1, s11, a3
3977:             and          sp, sp, s0
                  xori         t2, s6, 24
                  auipc        a1, 992642
                  c.mv         t4, s2
                  fence.i
                  mulhu        t4, t2, gp
                  c.mv         s9, s1
                  bne          t5, s5, 3988f
                  c.nop
                  c.addi4spn   a2, sp, 464
                  sllw         s11, s0, t2
3988:             c.sub        a1, a1
                  c.slli       s7, 30
                  beq          t2, s3, 4010f
                  c.ebreak;c.nop;
                  c.srli       a3, 18
                  and          s9, tp, t0
                  csrrwi       a4, 0x340, 30
                  xori         t0, tp, 1972
                  mulhu        t0, s6, gp
                  c.or         a2, a0
                  c.nop
                  csrrci       s8, 0x340, 16
                  sll          s2, s2, gp
                  bge          a1, a6, 4020f
                  c.beqz       a3, 4015f
                  srlw         s1, a5, s1
                  csrrwi       gp, 0x340, 14
                  subw         s8, t1, t2
                  csrrw        s4, 0x340, a2
                  bne          a2, s10, 4013f
                  remuw        a0, s3, t0
                  mulw         s5, s10, t1
4010:             c.slli       t0, 26
                  sub          t1, a0, s7
                  c.add        a7, s10
4013:             mulw         a3, s9, t0
                  srliw        s7, s1, 3
4015:             rem          s2, s10, a5
                  bne          a3, s9, 4022f
                  slti         s11, t5, -1268
                  srliw        s10, ra, 4
                  c.lui        ra, 17
4020:             bgeu         tp, s11, 4023f
                  srl          s4, s3, s7
4022:             c.srai       s0, 18
4023:             beq          s5, s2, 4032f
                  remw         tp, t6, s0
                  blt          t6, t3, 4033f
                  c.addi       s2, -1
                  fence.i
                  ori          s8, a6, -1973
                  addw         ra, s1, s1
                  bge          sp, s1, 4032f
                  and          a5, a2, a2
4032:             csrrci       a0, 0x340, 0
4033:             addi         a1, s4, 1533
                  divu         s10, s8, a1
                  c.addi16sp   sp, 320
                  c.addw       a3, a5
                  or           s7, s8, zero
                  div          a3, t2, s11
                  csrrwi       zero, 0x340, 18
                  bltu         s8, s7, 4057f
                  mulh         a2, t0, s2
                  c.beqz       a3, 4044f
                  sllw         s11, s5, t3
4044:             remuw        t2, t6, a2
                  c.nop
                  c.addiw      s11, -1
                  divu         s2, a0, s5
                  c.addi4spn   s0, sp, 128
                  c.beqz       a3, 4054f
                  c.sub        a2, a5
                  remu         s4, t0, ra
                  slliw        s4, a5, 7
                  div          s9, zero, zero
4054:             xor          a7, s3, t4
                  c.addi4spn   a5, sp, 592
                  sltu         s10, zero, t3
4057:             xori         a0, a0, -1061
                  slt          s5, t4, s8
                  c.add        a4, s9
                  slti         s1, t6, -1867
                  .4byte 0x00100073 # ebreak
                  c.add        sp, a7
                  srlw         s8, a3, a6
                  c.addi       s2, -1
                  c.slli       t4, 15
                  addw         s7, t3, s2
                  remw         s1, a7, s2
                  c.li         s10, 9
                  addw         t6, t4, gp
                  fence
                  srlw         s1, zero, s4
                  bltu         t2, s8, 4074f
                  fence.i
4074:             subw         t2, s9, a5
                  remuw        a2, s6, gp
                  sllw         tp, t1, gp
                  c.addiw      a4, -1
                  c.add        t4, t6
                  c.bnez       a0, 4096f
                  c.beqz       s1, 4090f
                  c.addw       a1, s0
                  mulhsu       s2, a2, ra
                  sltu         sp, s6, s6
                  rem          a1, s10, zero
                  fence.i
                  srliw        gp, t3, 0
                  c.li         a6, 2
                  blt          a6, t5, 4097f
                  auipc        zero, 174282
4090:             mul          a3, a1, a2
                  remu         t1, s8, s10
                  sltiu        t1, sp, 842
                  c.nop
                  mulh         t1, s4, s1
                  fence
4096:             bgeu         a7, t3, 4114f
4097:             csrrs        s8, 0x340, s4
                  csrrci       a7, 0x340, 17
                  divuw        a4, zero, ra
                  addi         a3, s9, -909
                  bge          t5, a1, 4110f
                  c.add        a0, s9
                  divw         gp, a0, t2
                  subw         a5, zero, t2
                  c.ebreak;c.nop;
                  c.beqz       s0, 4123f
                  csrrwi       s8, 0x340, 6
                  divuw        s9, s3, a3
                  c.add        s2, s3
4110:             mulw         t2, s1, zero
                  ori          t2, a2, 836
                  beq          s1, t5, 4130f
                  c.mv         a2, t4
4114:             slliw        t3, a3, 6
                  addiw        s5, a3, 1782
                  slt          t0, s3, s6
                  csrrc        s11, 0x340, a5
                  c.lui        s1, 5
                  ori          t4, gp, -943
                  divuw        s2, s2, t0
                  slli         ra, s11, 34
                  c.or         a0, a4
4123:             sltu         s4, t3, s5
                  slt          s8, t5, a4
                  c.beqz       a0, 4131f
                  c.slli       t4, 18
                  slti         a2, tp, 641
                  sra          t1, s4, s3
                  divuw        s5, t1, s11
4130:             c.and        s0, a4
4131:             c.bnez       a2, 4136f
                  srliw        tp, a7, 13
                  c.sub        s1, s0
                  remu         s2, t1, s10
                  xor          a5, t0, a4
4136:             addiw        t6, t6, -876
                  remuw        t6, s8, a1
                  remw         a4, s9, s10
                  divuw        s11, s8, gp
                  remu         tp, s3, s3
                  mulhsu       s4, a3, s1
                  bgeu         zero, s1, 4161f
                  sraw         a2, ra, gp
                  c.lui        tp, 11
                  ori          t4, s9, -1771
                  c.xor        a3, a3
                  subw         s9, s3, s5
                  csrrs        a0, 0x340, sp
                  c.lui        t1, 8
                  c.lui        a3, 5
                  c.sub        a1, a2
                  lui          s0, 469927
                  csrrs        t4, 0x340, a1
                  srai         s9, s9, 52
                  sltiu        ra, s4, 1951
                  addiw        t1, a2, 1206
                  andi         a5, t5, -1062
                  c.slli       t2, 29
                  nop
                  c.sub        a0, a2
4161:             xor          a4, s9, s8
                  csrrwi       t2, 0x340, 2
                  sraw         s5, t4, t1
                  divuw        a5, s6, a6
                  c.andi       a3, -1
                  fence.i
                  srai         s4, zero, 31
                  bgeu         t0, gp, 4178f
                  c.nop
                  srai         sp, t2, 45
                  c.ebreak;c.nop;
                  sub          zero, s5, s9
                  div          t1, t0, t0
                  fence.i
                  slti         a6, t3, 1664
                  bgeu         s3, ra, 4184f
                  sllw         a5, gp, zero
4178:             c.slli       s2, 17
                  bltu         t6, t1, 4192f
                  c.add        s8, t6
                  mulw         a6, t2, s8
                  c.addi4spn   a4, sp, 112
                  fence
4184:             divuw        a5, s5, s3
                  bne          a4, a6, 4204f
                  srli         zero, a2, 54
                  bne          a0, s1, 4189f
                  divu         s0, s3, t6
4189:             c.or         a5, a1
                  addiw        s0, s11, -671
                  add          sp, t6, t2
4192:             c.subw       a0, a0
                  sraiw        tp, s3, 17
                  addw         a2, a2, t6
                  bgeu         sp, s4, 4205f
                  xor          t4, s9, sp
                  and          s11, s6, a0
                  mulh         a1, t6, zero
                  addiw        sp, s11, 1657
                  srai         s11, s3, 36
                  nop
                  csrrwi       s0, 0x340, 21
                  c.nop
4204:             c.xor        a3, a4
4205:             sub          a3, s3, s3
                  c.srai       s1, 19
                  sub          a6, s2, s7
                  auipc        zero, 292430
                  divu         sp, a2, s2
                  mulhu        sp, t4, a0
                  c.addiw      sp, 17
                  c.slli       t6, 9
                  slliw        s7, s6, 14
                  or           a5, t5, a6
                  sll          tp, s7, s5
                  addw         s9, ra, s3
                  c.addiw      s2, -1
                  srai         t3, a7, 56
                  c.nop
                  c.andi       a3, -1
                  c.or         a1, a3
                  mulhsu       ra, t2, t3
                  bge          s11, t6, 4224f
4224:             mulh         gp, sp, s5
                  div          a4, zero, s3
                  addi         a2, s11, -545
                  c.srai       s1, 22
                  mulhsu       s8, s5, s5
                  csrrwi       a4, 0x340, 20
                  c.add        s5, t5
                  beq          s1, t1, 4251f
                  divw         t0, a1, t6
                  mulh         a2, a2, s0
                  nop
                  csrrs        s9, 0x340, t1
                  sltu         s10, a6, s5
                  sltiu        s7, s9, 664
                  and          t6, s9, tp
                  c.addw       a0, a4
                  fence
                  auipc        s4, 263617
                  c.slli       ra, 16
                  remuw        gp, t0, zero
                  c.lui        t3, 27
                  and          t3, t5, t4
                  csrrc        s9, 0x340, a5
                  c.addi16sp   sp, 304
                  c.nop
                  c.and        a4, s0
                  slliw        t1, s8, 16
4251:             andi         s4, s10, 43
                  fence
                  csrrw        t3, 0x340, sp
                  mulhu        a3, s1, s2
                  .4byte 0x00100073 # ebreak
                  bge          s1, s1, 4258f
                  add          ra, a3, s2
4258:             csrrwi       s11, 0x340, 3
                  c.xor        a1, a3
                  addi         s8, gp, -601
                  c.and        a1, a1
                  c.addi       gp, 27
                  c.addi       s4, -1
                  sub          t3, t5, s6
                  csrrsi       a0, 0x340, 0
                  bgeu         s1, a3, 4283f
                  c.beqz       a2, 4276f
                  srl          a6, s0, s9
                  c.bnez       a5, 4284f
                  addi         s8, sp, -1563
                  c.nop
                  sra          s10, ra, s3
                  ori          zero, tp, 166
                  csrrs        t2, 0x340, s7
                  divu         s1, a1, t0
4276:             bltu         a3, t0, 4288f
                  sll          t3, a0, s7
                  bge          s0, t3, 4287f
                  sltu         gp, ra, zero
                  add          s0, s0, t4
                  xori         a5, s6, 765
                  beq          s5, zero, 4288f
4283:             csrrwi       a5, 0x340, 24
4284:             bne          t1, a1, 4287f
                  c.addi4spn   a1, sp, 864
                  csrrw        sp, 0x340, s1
4287:             c.subw       a5, a0
4288:             c.andi       a1, 31
                  sltu         a7, t5, t4
                  c.and        a5, a5
                  c.xor        a1, a0
                  bge          a0, t1, 4293f
4293:             bltu         a3, s6, 4309f
                  c.ebreak;c.nop;
                  divu         s5, s7, gp
                  c.addw       s1, s0
                  remu         t2, s7, t5
                  addw         s10, s6, sp
                  csrrw        a5, 0x340, a6
                  addi         tp, s0, -1218
                  rem          a3, zero, s5
                  addi         t4, tp, -503
                  remw         a6, a5, a2
                  div          a7, sp, s0
                  beq          s10, s4, 4311f
                  slt          t2, a2, t2
                  srai         ra, gp, 59
                  c.addiw      s9, 7
4309:             c.lui        a7, 14
                  mulh         s2, sp, t5
4311:             srl          s7, s11, t5
                  csrrci       t0, 0x340, 27
                  c.beqz       s1, 4322f
                  srai         s5, a5, 6
                  and          t1, t2, gp
                  div          s1, a4, a6
                  sraiw        t1, t2, 13
                  addi         a2, t6, -1505
                  srl          gp, s1, sp
                  srli         t3, a4, 45
                  add          s8, a3, s6
4322:             bltu         s2, a1, 4324f
                  csrrci       ra, 0x340, 9
4324:             auipc        a6, 17598
                  sraw         a7, t6, s9
                  c.addiw      t0, -1
                  andi         t3, gp, -972
                  xor          s9, s5, t5
                  sltiu        a3, a2, -532
                  or           a6, t0, a5
                  sraiw        s11, t2, 31
                  srliw        a4, t6, 26
                  csrrci       a1, 0x340, 0
                  mulh         s4, s7, tp
                  fence.i
                  slti         a7, t4, -1696
                  xor          s10, t3, s5
                  csrrw        s8, 0x340, zero
                  c.srli       s0, 3
                  xor          t0, a3, s2
                  csrrs        a7, 0x340, t6
                  fence
                  xori         t4, gp, -807
                  c.ebreak;c.nop;
                  rem          a7, s7, s3
                  addi         t4, a5, 1361
                  c.nop
                  csrrsi       s11, 0x340, 0
                  c.bnez       a0, 4353f
                  xor          s5, t5, zero
                  c.ebreak;c.nop;
                  c.mv         a1, s1
4353:             csrrs        t2, 0x340, t0
                  c.or         a4, s1
                  c.mv         t2, s10
                  c.addi4spn   a2, sp, 880
                  slt          t6, a6, s9
                  and          s1, s4, a3
                  c.beqz       a4, 4369f
                  nop
                  mul          t0, t1, a5
                  mulw         sp, tp, s4
                  sltu         s4, a7, zero
                  remu         a3, t6, t2
                  sltiu        s9, sp, 1160
                  csrrw        a0, 0x340, t3
                  srliw        a3, s1, 24
                  c.subw       s0, a5
4369:             c.sub        a4, a1
                  addiw        s11, a2, -304
                  sub          a3, s5, t0
                  slli         s8, a4, 37
                  bltu         gp, s4, 4378f
                  bge          t2, s9, 4376f
                  c.add        a6, ra
4376:             c.mv         sp, s5
                  c.addi4spn   a0, sp, 368
4378:             mulhu        s7, t6, s5
                  sltu         a0, t0, s8
                  mul          s11, s1, gp
                  .4byte 0x00100073 # ebreak
                  c.mv         t3, s6
                  csrrs        a2, 0x340, s1
                  c.subw       a4, a4
                  c.xor        a2, a1
                  srlw         a7, a3, t4
                  fence
                  mulw         t4, a1, a0
                  c.bnez       a2, 4405f
                  c.nop
                  slliw        s4, gp, 8
                  c.add        t6, s5
                  csrrw        s10, 0x340, a6
                  csrrc        s2, 0x340, s11
                  sra          t4, tp, t0
                  srai         s0, a1, 35
                  beq          t0, t2, 4402f
                  c.or         a5, a0
                  c.nop
                  remu         zero, a3, a4
                  c.li         tp, -1
4402:             slliw        gp, t0, 9
                  csrrc        s8, 0x340, s10
                  c.addi16sp   sp, 368
4405:             sltiu        s4, a3, 1109
                  c.beqz       a5, 4410f
                  csrrsi       a0, 0x340, 31
                  slliw        a2, t0, 29
                  mulhu        tp, t1, s2
4410:             addi         s2, t0, -1345
                  subw         a2, zero, a1
                  csrrci       s4, 0x340, 31
                  c.andi       a3, 5
                  c.nop
                  divw         t1, s10, s7
                  slt          s8, t3, t5
                  mulhsu       a3, a7, ra
                  c.add        t2, t6
                  subw         t1, a6, ra
                  sll          a6, a4, s4
                  sraiw        a5, a6, 11
                  c.addi16sp   sp, -16
                  srl          s4, sp, s2
                  slt          sp, t4, t2
                  c.and        s0, a5
                  bge          s1, s6, 4435f
                  csrrwi       t1, 0x340, 20
                  sltu         a0, s7, a6
                  blt          s3, t3, 4444f
                  srl          s5, ra, s9
                  c.bnez       a4, 4433f
                  slti         s0, gp, -1862
4433:             c.sub        a2, a1
                  csrrc        sp, 0x340, s2
4435:             c.xor        s0, a5
                  addi         s1, zero, -858
                  fence.i
                  c.srai       s1, 19
                  srai         a7, gp, 29
                  divw         t2, gp, t5
                  div          a7, a6, t4
                  xor          a5, s9, gp
                  remuw        t1, s0, s7
4444:             c.mv         a2, a3
                  mulh         a5, s7, a4
                  sra          a0, s10, t3
                  srli         t1, s11, 26
                  srlw         s11, a7, a2
                  mulw         gp, tp, t6
                  or           t0, s2, s4
                  slt          ra, zero, s3
                  add          gp, tp, s0
                  remu         t2, a3, t4
                  c.srli       a1, 24
                  c.mv         t6, t0
                  csrrsi       a1, 0x340, 0
                  c.beqz       a4, 4458f
4458:             csrrc        s9, 0x340, a0
                  auipc        t0, 497907
                  c.addi16sp   sp, 64
                  add          a0, sp, t3
                  c.li         t0, 31
                  or           s5, s1, s0
                  xor          a5, a0, s2
                  mul          a3, t4, sp
                  subw         s1, s2, a4
                  c.slli       ra, 23
                  divu         t2, a6, s0
                  remw         a0, s3, a6
                  c.addiw      s7, -1
                  divw         a4, s3, sp
                  .4byte 0x00100073 # ebreak
                  c.nop
                  remu         s10, a7, s9
                  or           s4, ra, s3
                  sraiw        a1, t2, 14
                  sltiu        a3, s5, 1016
                  csrrsi       s10, 0x340, 0
                  slti         a7, t0, -1114
                  c.slli       a5, 4
                  remu         a0, s10, a0
                  remu         a6, s4, zero
                  c.mv         s7, a3
                  xori         t2, t4, 669
                  c.srli       a0, 31
                  srliw        s11, t5, 20
                  bltu         s4, ra, 4504f
                  ori          s9, t2, -1813
                  remuw        s1, s11, s7
                  slliw        a4, zero, 4
                  c.addw       s0, a2
                  srai         a6, s5, 2
                  slt          s4, s9, t4
                  c.mv         t6, a6
                  divu         a1, t6, a5
                  c.addi4spn   a4, sp, 976
                  c.addi4spn   a1, sp, 560
                  c.or         a4, s1
                  slt          s7, a7, a7
                  xor          a4, t3, a4
                  mulhu        ra, s11, s8
                  c.nop
                  remuw        t4, t3, a7
4504:             c.slli       a1, 30
                  fence
                  srai         a5, s1, 16
                  andi         s11, s7, 1155
                  c.mv         t6, gp
                  c.addi4spn   a0, sp, 816
                  c.add        t0, a2
                  bltu         sp, a0, 4520f
                  divw         a1, s6, s10
                  srai         s10, t0, 50
                  div          t4, t1, s5
                  c.subw       s1, a4
                  sll          t6, a3, ra
                  c.addi       a6, -1
                  bgeu         a3, t6, 4526f
                  csrrc        s7, 0x340, s7
4520:             sltu         a2, a7, s9
                  sllw         s8, s2, s3
                  c.mv         sp, a5
                  bgeu         a1, sp, 4524f
4524:             xor          s0, s7, ra
                  divw         s9, s10, s5
4526:             c.bnez       s1, 4532f
                  sll          a0, ra, s4
                  subw         a4, a0, s0
                  rem          tp, s0, t3
                  sll          a3, s1, t1
                  srl          s1, s9, s9
4532:             addw         a7, gp, s11
                  c.slli       s1, 16
                  c.subw       a4, a2
                  bne          sp, gp, 4545f
                  c.addi4spn   a4, sp, 624
                  divuw        a1, s10, s8
                  c.beqz       a0, 4540f
                  bne          s1, s10, 4549f
4540:             c.subw       a0, a1
                  mulhsu       s7, s8, t1
                  fence
                  sub          t3, a2, a1
                  c.addi16sp   sp, 32
4545:             addi         tp, s10, 868
                  sraiw        t3, ra, 9
                  beq          s11, zero, 4566f
                  c.mv         a1, t6
4549:             lui          gp, 470908
                  c.li         s10, -1
                  c.nop
                  c.nop
                  sltu         a2, t3, a6
                  auipc        a3, 433265
                  mulhsu       a4, s1, a1
                  c.li         s9, -1
                  csrrwi       s0, 0x340, 5
                  csrrw        t1, 0x340, tp
                  xor          s9, s10, t0
                  sraiw        tp, s4, 13
                  sra          t3, s10, s10
                  csrrwi       a4, 0x340, 16
                  sraiw        s4, gp, 22
                  auipc        a3, 525804
                  andi         s7, a7, 828
4566:             mulhu        a5, s4, t1
                  remu         s2, t0, a2
                  addiw        s4, s2, 1134
                  auipc        t4, 38828
                  c.addiw      a6, -1
                  c.addiw      gp, 18
                  slli         a5, sp, 61
                  addiw        a1, ra, 892
                  csrrsi       t0, 0x340, 0
                  csrrsi       s9, 0x340, 30
                  bltu         a6, a5, 4582f
                  bne          ra, t3, 4594f
                  andi         s11, t3, -671
                  divuw        a6, t6, s7
                  and          t3, s2, zero
                  remu         a4, t0, s9
4582:             div          s1, sp, a0
                  sub          s8, s9, a6
                  .4byte 0x00100073 # ebreak
                  c.add        s9, a5
                  c.nop
                  mulw         s2, t0, s7
                  c.srai       s0, 19
                  remw         t3, tp, s7
                  csrrwi       s7, 0x340, 23
                  bgeu         sp, s3, 4593f
                  lui          s4, 91077
4593:             c.li         s10, -1
4594:             bne          sp, t2, 4596f
                  srliw        s11, s3, 31
4596:             fence
                  slt          s0, a3, s8
                  mulhsu       a4, ra, t3
                  c.andi       a3, 26
                  div          s11, s7, s8
                  c.andi       a5, -1
                  c.addi       s4, 4
                  srlw         t4, s9, s10
                  addiw        s8, t3, -1689
                  sraw         t3, s11, s10
                  c.sub        s0, a1
                  div          t2, a4, zero
                  andi         sp, a4, 978
                  c.lui        s10, 26
                  divw         t0, t3, s0
                  and          ra, a2, a4
                  c.addi4spn   a3, sp, 464
                  sltu         a0, s2, t3
                  c.srai       a3, 4
                  lui          s10, 676372
                  bne          a3, t2, 4636f
                  csrrs        s7, 0x340, s8
                  c.addi       ra, 11
                  xori         t4, s10, 1881
                  mulhu        a7, tp, sp
                  mulhsu       s9, zero, s4
                  nop
                  csrrw        tp, 0x340, sp
                  andi         s0, s8, 1282
                  c.beqz       a4, 4630f
                  c.ebreak;c.nop;
                  c.srai       a0, 2
                  c.beqz       a4, 4640f
                  c.srli       s1, 15
4630:             div          zero, s11, t6
                  sltu         zero, t5, s7
                  nop
                  csrrs        a7, 0x340, a0
                  mulh         t1, gp, gp
                  or           a0, s7, s11
4636:             c.slli       t1, 30
                  and          t0, sp, t5
                  srai         sp, s11, 52
                  mulw         a4, tp, s1
4640:             blt          t2, t1, 4653f
                  xor          s2, ra, gp
                  c.ebreak;c.nop;
                  xori         a7, t2, 356
                  c.or         a4, a2
                  div          s4, t4, s8
                  c.addi       sp, -1
                  c.xor        a4, a0
                  c.bnez       a2, 4651f
                  lui          a2, 1045136
                  c.subw       a1, a4
4651:             sll          t3, a4, t1
                  subw         a2, s3, s0
4653:             addi         t6, t4, 1811
                  fence
                  mulh         s0, a6, s0
                  divu         tp, a3, tp
                  xori         gp, t5, 152
                  add          a0, t5, t5
                  andi         s11, t6, 1651
                  bne          s4, a0, 4679f
                  c.xor        a3, a3
                  srli         t0, s6, 53
                  add          t2, t2, gp
                  beq          s3, a3, 4682f
                  slti         s8, a2, 329
                  c.slli       s0, 26
                  csrrwi       t4, 0x340, 17
                  addi         a3, s3, 1496
                  sltu         s7, a0, s6
                  rem          t6, s5, a7
                  srli         s0, s5, 50
                  srlw         s8, s7, a1
                  add          s9, a5, t6
                  c.add        s10, a7
                  xor          a4, s0, s0
                  xor          a0, s7, gp
                  rem          tp, a1, s9
                  mulw         ra, t1, t5
4679:             mul          t3, a4, t4
                  fence
                  sra          s1, ra, a3
4682:             sub          sp, a3, a6
                  sllw         sp, s7, t4
                  divu         s9, ra, ra
                  fence.i
                  ld           s10, 8(s3)
                  c.slli       s5, 27
                  slli         s11, s9, 55
                  addi         s3, s3, 128
                  c.mv         a5, t6
8072:             addi x17, x26, 0
8072:             c.jr x17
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
mmode_intr_vector_1:
                  addi x22, x22, -4
                  sd  x19, (x22)
                  add x19, x22, zero
                  addi x19, x19, -256
                  sd  x1, 8(x19)
                  sd  x2, 16(x19)
                  sd  x3, 24(x19)
                  sd  x4, 32(x19)
                  sd  x5, 40(x19)
                  sd  x6, 48(x19)
                  sd  x7, 56(x19)
                  sd  x8, 64(x19)
                  sd  x9, 72(x19)
                  sd  x10, 80(x19)
                  sd  x11, 88(x19)
                  sd  x12, 96(x19)
                  sd  x13, 104(x19)
                  sd  x14, 112(x19)
                  sd  x15, 120(x19)
                  sd  x16, 128(x19)
                  sd  x17, 136(x19)
                  sd  x18, 144(x19)
                  sd  x19, 152(x19)
                  sd  x20, 160(x19)
                  sd  x21, 168(x19)
                  sd  x22, 176(x19)
                  sd  x23, 184(x19)
                  sd  x24, 192(x19)
                  sd  x25, 200(x19)
                  sd  x26, 208(x19)
                  sd  x27, 216(x19)
                  sd  x28, 224(x19)
                  sd  x29, 232(x19)
                  sd  x30, 240(x19)
                  sd  x31, 248(x19)
                  add x22, x19, zero
                  csrr x17, 0x342 # MCAUSE
                  srli x17, x17, 0x3f
                  beqz x17, 1f
                  j mmode_intr_handler
                  1: la x30, test_done
                  jalr x0, x30, 0

mmode_intr_vector_2:
                  addi x22, x22, -4
                  sd  x19, (x22)
                  add x19, x22, zero
                  addi x19, x19, -256
                  sd  x1, 8(x19)
                  sd  x2, 16(x19)
                  sd  x3, 24(x19)
                  sd  x4, 32(x19)
                  sd  x5, 40(x19)
                  sd  x6, 48(x19)
                  sd  x7, 56(x19)
                  sd  x8, 64(x19)
                  sd  x9, 72(x19)
                  sd  x10, 80(x19)
                  sd  x11, 88(x19)
                  sd  x12, 96(x19)
                  sd  x13, 104(x19)
                  sd  x14, 112(x19)
                  sd  x15, 120(x19)
                  sd  x16, 128(x19)
                  sd  x17, 136(x19)
                  sd  x18, 144(x19)
                  sd  x19, 152(x19)
                  sd  x20, 160(x19)
                  sd  x21, 168(x19)
                  sd  x22, 176(x19)
                  sd  x23, 184(x19)
                  sd  x24, 192(x19)
                  sd  x25, 200(x19)
                  sd  x26, 208(x19)
                  sd  x27, 216(x19)
                  sd  x28, 224(x19)
                  sd  x29, 232(x19)
                  sd  x30, 240(x19)
                  sd  x31, 248(x19)
                  add x22, x19, zero
                  csrr x17, 0x342 # MCAUSE
                  srli x17, x17, 0x3f
                  beqz x17, 1f
                  j mmode_intr_handler
                  1: la x30, test_done
                  jalr x0, x30, 0

mmode_intr_vector_3:
                  addi x22, x22, -4
                  sd  x19, (x22)
                  add x19, x22, zero
                  addi x19, x19, -256
                  sd  x1, 8(x19)
                  sd  x2, 16(x19)
                  sd  x3, 24(x19)
                  sd  x4, 32(x19)
                  sd  x5, 40(x19)
                  sd  x6, 48(x19)
                  sd  x7, 56(x19)
                  sd  x8, 64(x19)
                  sd  x9, 72(x19)
                  sd  x10, 80(x19)
                  sd  x11, 88(x19)
                  sd  x12, 96(x19)
                  sd  x13, 104(x19)
                  sd  x14, 112(x19)
                  sd  x15, 120(x19)
                  sd  x16, 128(x19)
                  sd  x17, 136(x19)
                  sd  x18, 144(x19)
                  sd  x19, 152(x19)
                  sd  x20, 160(x19)
                  sd  x21, 168(x19)
                  sd  x22, 176(x19)
                  sd  x23, 184(x19)
                  sd  x24, 192(x19)
                  sd  x25, 200(x19)
                  sd  x26, 208(x19)
                  sd  x27, 216(x19)
                  sd  x28, 224(x19)
                  sd  x29, 232(x19)
                  sd  x30, 240(x19)
                  sd  x31, 248(x19)
                  add x22, x19, zero
                  csrr x17, 0x342 # MCAUSE
                  srli x17, x17, 0x3f
                  beqz x17, 1f
                  j mmode_intr_handler
                  1: la x30, test_done
                  jalr x0, x30, 0

mmode_intr_vector_4:
                  addi x22, x22, -4
                  sd  x19, (x22)
                  add x19, x22, zero
                  addi x19, x19, -256
                  sd  x1, 8(x19)
                  sd  x2, 16(x19)
                  sd  x3, 24(x19)
                  sd  x4, 32(x19)
                  sd  x5, 40(x19)
                  sd  x6, 48(x19)
                  sd  x7, 56(x19)
                  sd  x8, 64(x19)
                  sd  x9, 72(x19)
                  sd  x10, 80(x19)
                  sd  x11, 88(x19)
                  sd  x12, 96(x19)
                  sd  x13, 104(x19)
                  sd  x14, 112(x19)
                  sd  x15, 120(x19)
                  sd  x16, 128(x19)
                  sd  x17, 136(x19)
                  sd  x18, 144(x19)
                  sd  x19, 152(x19)
                  sd  x20, 160(x19)
                  sd  x21, 168(x19)
                  sd  x22, 176(x19)
                  sd  x23, 184(x19)
                  sd  x24, 192(x19)
                  sd  x25, 200(x19)
                  sd  x26, 208(x19)
                  sd  x27, 216(x19)
                  sd  x28, 224(x19)
                  sd  x29, 232(x19)
                  sd  x30, 240(x19)
                  sd  x31, 248(x19)
                  add x22, x19, zero
                  csrr x17, 0x342 # MCAUSE
                  srli x17, x17, 0x3f
                  beqz x17, 1f
                  j mmode_intr_handler
                  1: la x30, test_done
                  jalr x0, x30, 0

mmode_intr_vector_5:
                  addi x22, x22, -4
                  sd  x19, (x22)
                  add x19, x22, zero
                  addi x19, x19, -256
                  sd  x1, 8(x19)
                  sd  x2, 16(x19)
                  sd  x3, 24(x19)
                  sd  x4, 32(x19)
                  sd  x5, 40(x19)
                  sd  x6, 48(x19)
                  sd  x7, 56(x19)
                  sd  x8, 64(x19)
                  sd  x9, 72(x19)
                  sd  x10, 80(x19)
                  sd  x11, 88(x19)
                  sd  x12, 96(x19)
                  sd  x13, 104(x19)
                  sd  x14, 112(x19)
                  sd  x15, 120(x19)
                  sd  x16, 128(x19)
                  sd  x17, 136(x19)
                  sd  x18, 144(x19)
                  sd  x19, 152(x19)
                  sd  x20, 160(x19)
                  sd  x21, 168(x19)
                  sd  x22, 176(x19)
                  sd  x23, 184(x19)
                  sd  x24, 192(x19)
                  sd  x25, 200(x19)
                  sd  x26, 208(x19)
                  sd  x27, 216(x19)
                  sd  x28, 224(x19)
                  sd  x29, 232(x19)
                  sd  x30, 240(x19)
                  sd  x31, 248(x19)
                  add x22, x19, zero
                  csrr x17, 0x342 # MCAUSE
                  srli x17, x17, 0x3f
                  beqz x17, 1f
                  j mmode_intr_handler
                  1: la x30, test_done
                  jalr x0, x30, 0

mmode_intr_vector_6:
                  addi x22, x22, -4
                  sd  x19, (x22)
                  add x19, x22, zero
                  addi x19, x19, -256
                  sd  x1, 8(x19)
                  sd  x2, 16(x19)
                  sd  x3, 24(x19)
                  sd  x4, 32(x19)
                  sd  x5, 40(x19)
                  sd  x6, 48(x19)
                  sd  x7, 56(x19)
                  sd  x8, 64(x19)
                  sd  x9, 72(x19)
                  sd  x10, 80(x19)
                  sd  x11, 88(x19)
                  sd  x12, 96(x19)
                  sd  x13, 104(x19)
                  sd  x14, 112(x19)
                  sd  x15, 120(x19)
                  sd  x16, 128(x19)
                  sd  x17, 136(x19)
                  sd  x18, 144(x19)
                  sd  x19, 152(x19)
                  sd  x20, 160(x19)
                  sd  x21, 168(x19)
                  sd  x22, 176(x19)
                  sd  x23, 184(x19)
                  sd  x24, 192(x19)
                  sd  x25, 200(x19)
                  sd  x26, 208(x19)
                  sd  x27, 216(x19)
                  sd  x28, 224(x19)
                  sd  x29, 232(x19)
                  sd  x30, 240(x19)
                  sd  x31, 248(x19)
                  add x22, x19, zero
                  csrr x17, 0x342 # MCAUSE
                  srli x17, x17, 0x3f
                  beqz x17, 1f
                  j mmode_intr_handler
                  1: la x30, test_done
                  jalr x0, x30, 0

mmode_intr_vector_7:
                  addi x22, x22, -4
                  sd  x19, (x22)
                  add x19, x22, zero
                  addi x19, x19, -256
                  sd  x1, 8(x19)
                  sd  x2, 16(x19)
                  sd  x3, 24(x19)
                  sd  x4, 32(x19)
                  sd  x5, 40(x19)
                  sd  x6, 48(x19)
                  sd  x7, 56(x19)
                  sd  x8, 64(x19)
                  sd  x9, 72(x19)
                  sd  x10, 80(x19)
                  sd  x11, 88(x19)
                  sd  x12, 96(x19)
                  sd  x13, 104(x19)
                  sd  x14, 112(x19)
                  sd  x15, 120(x19)
                  sd  x16, 128(x19)
                  sd  x17, 136(x19)
                  sd  x18, 144(x19)
                  sd  x19, 152(x19)
                  sd  x20, 160(x19)
                  sd  x21, 168(x19)
                  sd  x22, 176(x19)
                  sd  x23, 184(x19)
                  sd  x24, 192(x19)
                  sd  x25, 200(x19)
                  sd  x26, 208(x19)
                  sd  x27, 216(x19)
                  sd  x28, 224(x19)
                  sd  x29, 232(x19)
                  sd  x30, 240(x19)
                  sd  x31, 248(x19)
                  add x22, x19, zero
                  csrr x17, 0x342 # MCAUSE
                  srli x17, x17, 0x3f
                  beqz x17, 1f
                  j mmode_intr_handler
                  1: la x30, test_done
                  jalr x0, x30, 0

mmode_intr_vector_8:
                  addi x22, x22, -4
                  sd  x19, (x22)
                  add x19, x22, zero
                  addi x19, x19, -256
                  sd  x1, 8(x19)
                  sd  x2, 16(x19)
                  sd  x3, 24(x19)
                  sd  x4, 32(x19)
                  sd  x5, 40(x19)
                  sd  x6, 48(x19)
                  sd  x7, 56(x19)
                  sd  x8, 64(x19)
                  sd  x9, 72(x19)
                  sd  x10, 80(x19)
                  sd  x11, 88(x19)
                  sd  x12, 96(x19)
                  sd  x13, 104(x19)
                  sd  x14, 112(x19)
                  sd  x15, 120(x19)
                  sd  x16, 128(x19)
                  sd  x17, 136(x19)
                  sd  x18, 144(x19)
                  sd  x19, 152(x19)
                  sd  x20, 160(x19)
                  sd  x21, 168(x19)
                  sd  x22, 176(x19)
                  sd  x23, 184(x19)
                  sd  x24, 192(x19)
                  sd  x25, 200(x19)
                  sd  x26, 208(x19)
                  sd  x27, 216(x19)
                  sd  x28, 224(x19)
                  sd  x29, 232(x19)
                  sd  x30, 240(x19)
                  sd  x31, 248(x19)
                  add x22, x19, zero
                  csrr x17, 0x342 # MCAUSE
                  srli x17, x17, 0x3f
                  beqz x17, 1f
                  j mmode_intr_handler
                  1: la x30, test_done
                  jalr x0, x30, 0

mmode_intr_vector_9:
                  addi x22, x22, -4
                  sd  x19, (x22)
                  add x19, x22, zero
                  addi x19, x19, -256
                  sd  x1, 8(x19)
                  sd  x2, 16(x19)
                  sd  x3, 24(x19)
                  sd  x4, 32(x19)
                  sd  x5, 40(x19)
                  sd  x6, 48(x19)
                  sd  x7, 56(x19)
                  sd  x8, 64(x19)
                  sd  x9, 72(x19)
                  sd  x10, 80(x19)
                  sd  x11, 88(x19)
                  sd  x12, 96(x19)
                  sd  x13, 104(x19)
                  sd  x14, 112(x19)
                  sd  x15, 120(x19)
                  sd  x16, 128(x19)
                  sd  x17, 136(x19)
                  sd  x18, 144(x19)
                  sd  x19, 152(x19)
                  sd  x20, 160(x19)
                  sd  x21, 168(x19)
                  sd  x22, 176(x19)
                  sd  x23, 184(x19)
                  sd  x24, 192(x19)
                  sd  x25, 200(x19)
                  sd  x26, 208(x19)
                  sd  x27, 216(x19)
                  sd  x28, 224(x19)
                  sd  x29, 232(x19)
                  sd  x30, 240(x19)
                  sd  x31, 248(x19)
                  add x22, x19, zero
                  csrr x17, 0x342 # MCAUSE
                  srli x17, x17, 0x3f
                  beqz x17, 1f
                  j mmode_intr_handler
                  1: la x30, test_done
                  jalr x0, x30, 0

mmode_intr_vector_10:
                  addi x22, x22, -4
                  sd  x19, (x22)
                  add x19, x22, zero
                  addi x19, x19, -256
                  sd  x1, 8(x19)
                  sd  x2, 16(x19)
                  sd  x3, 24(x19)
                  sd  x4, 32(x19)
                  sd  x5, 40(x19)
                  sd  x6, 48(x19)
                  sd  x7, 56(x19)
                  sd  x8, 64(x19)
                  sd  x9, 72(x19)
                  sd  x10, 80(x19)
                  sd  x11, 88(x19)
                  sd  x12, 96(x19)
                  sd  x13, 104(x19)
                  sd  x14, 112(x19)
                  sd  x15, 120(x19)
                  sd  x16, 128(x19)
                  sd  x17, 136(x19)
                  sd  x18, 144(x19)
                  sd  x19, 152(x19)
                  sd  x20, 160(x19)
                  sd  x21, 168(x19)
                  sd  x22, 176(x19)
                  sd  x23, 184(x19)
                  sd  x24, 192(x19)
                  sd  x25, 200(x19)
                  sd  x26, 208(x19)
                  sd  x27, 216(x19)
                  sd  x28, 224(x19)
                  sd  x29, 232(x19)
                  sd  x30, 240(x19)
                  sd  x31, 248(x19)
                  add x22, x19, zero
                  csrr x17, 0x342 # MCAUSE
                  srli x17, x17, 0x3f
                  beqz x17, 1f
                  j mmode_intr_handler
                  1: la x30, test_done
                  jalr x0, x30, 0

mmode_intr_vector_11:
                  addi x22, x22, -4
                  sd  x19, (x22)
                  add x19, x22, zero
                  addi x19, x19, -256
                  sd  x1, 8(x19)
                  sd  x2, 16(x19)
                  sd  x3, 24(x19)
                  sd  x4, 32(x19)
                  sd  x5, 40(x19)
                  sd  x6, 48(x19)
                  sd  x7, 56(x19)
                  sd  x8, 64(x19)
                  sd  x9, 72(x19)
                  sd  x10, 80(x19)
                  sd  x11, 88(x19)
                  sd  x12, 96(x19)
                  sd  x13, 104(x19)
                  sd  x14, 112(x19)
                  sd  x15, 120(x19)
                  sd  x16, 128(x19)
                  sd  x17, 136(x19)
                  sd  x18, 144(x19)
                  sd  x19, 152(x19)
                  sd  x20, 160(x19)
                  sd  x21, 168(x19)
                  sd  x22, 176(x19)
                  sd  x23, 184(x19)
                  sd  x24, 192(x19)
                  sd  x25, 200(x19)
                  sd  x26, 208(x19)
                  sd  x27, 216(x19)
                  sd  x28, 224(x19)
                  sd  x29, 232(x19)
                  sd  x30, 240(x19)
                  sd  x31, 248(x19)
                  add x22, x19, zero
                  csrr x17, 0x342 # MCAUSE
                  srli x17, x17, 0x3f
                  beqz x17, 1f
                  j mmode_intr_handler
                  1: la x30, test_done
                  jalr x0, x30, 0

mmode_intr_vector_12:
                  addi x22, x22, -4
                  sd  x19, (x22)
                  add x19, x22, zero
                  addi x19, x19, -256
                  sd  x1, 8(x19)
                  sd  x2, 16(x19)
                  sd  x3, 24(x19)
                  sd  x4, 32(x19)
                  sd  x5, 40(x19)
                  sd  x6, 48(x19)
                  sd  x7, 56(x19)
                  sd  x8, 64(x19)
                  sd  x9, 72(x19)
                  sd  x10, 80(x19)
                  sd  x11, 88(x19)
                  sd  x12, 96(x19)
                  sd  x13, 104(x19)
                  sd  x14, 112(x19)
                  sd  x15, 120(x19)
                  sd  x16, 128(x19)
                  sd  x17, 136(x19)
                  sd  x18, 144(x19)
                  sd  x19, 152(x19)
                  sd  x20, 160(x19)
                  sd  x21, 168(x19)
                  sd  x22, 176(x19)
                  sd  x23, 184(x19)
                  sd  x24, 192(x19)
                  sd  x25, 200(x19)
                  sd  x26, 208(x19)
                  sd  x27, 216(x19)
                  sd  x28, 224(x19)
                  sd  x29, 232(x19)
                  sd  x30, 240(x19)
                  sd  x31, 248(x19)
                  add x22, x19, zero
                  csrr x17, 0x342 # MCAUSE
                  srli x17, x17, 0x3f
                  beqz x17, 1f
                  j mmode_intr_handler
                  1: la x30, test_done
                  jalr x0, x30, 0

mmode_intr_vector_13:
                  addi x22, x22, -4
                  sd  x19, (x22)
                  add x19, x22, zero
                  addi x19, x19, -256
                  sd  x1, 8(x19)
                  sd  x2, 16(x19)
                  sd  x3, 24(x19)
                  sd  x4, 32(x19)
                  sd  x5, 40(x19)
                  sd  x6, 48(x19)
                  sd  x7, 56(x19)
                  sd  x8, 64(x19)
                  sd  x9, 72(x19)
                  sd  x10, 80(x19)
                  sd  x11, 88(x19)
                  sd  x12, 96(x19)
                  sd  x13, 104(x19)
                  sd  x14, 112(x19)
                  sd  x15, 120(x19)
                  sd  x16, 128(x19)
                  sd  x17, 136(x19)
                  sd  x18, 144(x19)
                  sd  x19, 152(x19)
                  sd  x20, 160(x19)
                  sd  x21, 168(x19)
                  sd  x22, 176(x19)
                  sd  x23, 184(x19)
                  sd  x24, 192(x19)
                  sd  x25, 200(x19)
                  sd  x26, 208(x19)
                  sd  x27, 216(x19)
                  sd  x28, 224(x19)
                  sd  x29, 232(x19)
                  sd  x30, 240(x19)
                  sd  x31, 248(x19)
                  add x22, x19, zero
                  csrr x17, 0x342 # MCAUSE
                  srli x17, x17, 0x3f
                  beqz x17, 1f
                  j mmode_intr_handler
                  1: la x30, test_done
                  jalr x0, x30, 0

mmode_intr_vector_14:
                  addi x22, x22, -4
                  sd  x19, (x22)
                  add x19, x22, zero
                  addi x19, x19, -256
                  sd  x1, 8(x19)
                  sd  x2, 16(x19)
                  sd  x3, 24(x19)
                  sd  x4, 32(x19)
                  sd  x5, 40(x19)
                  sd  x6, 48(x19)
                  sd  x7, 56(x19)
                  sd  x8, 64(x19)
                  sd  x9, 72(x19)
                  sd  x10, 80(x19)
                  sd  x11, 88(x19)
                  sd  x12, 96(x19)
                  sd  x13, 104(x19)
                  sd  x14, 112(x19)
                  sd  x15, 120(x19)
                  sd  x16, 128(x19)
                  sd  x17, 136(x19)
                  sd  x18, 144(x19)
                  sd  x19, 152(x19)
                  sd  x20, 160(x19)
                  sd  x21, 168(x19)
                  sd  x22, 176(x19)
                  sd  x23, 184(x19)
                  sd  x24, 192(x19)
                  sd  x25, 200(x19)
                  sd  x26, 208(x19)
                  sd  x27, 216(x19)
                  sd  x28, 224(x19)
                  sd  x29, 232(x19)
                  sd  x30, 240(x19)
                  sd  x31, 248(x19)
                  add x22, x19, zero
                  csrr x17, 0x342 # MCAUSE
                  srli x17, x17, 0x3f
                  beqz x17, 1f
                  j mmode_intr_handler
                  1: la x30, test_done
                  jalr x0, x30, 0

mmode_intr_vector_15:
                  addi x22, x22, -4
                  sd  x19, (x22)
                  add x19, x22, zero
                  addi x19, x19, -256
                  sd  x1, 8(x19)
                  sd  x2, 16(x19)
                  sd  x3, 24(x19)
                  sd  x4, 32(x19)
                  sd  x5, 40(x19)
                  sd  x6, 48(x19)
                  sd  x7, 56(x19)
                  sd  x8, 64(x19)
                  sd  x9, 72(x19)
                  sd  x10, 80(x19)
                  sd  x11, 88(x19)
                  sd  x12, 96(x19)
                  sd  x13, 104(x19)
                  sd  x14, 112(x19)
                  sd  x15, 120(x19)
                  sd  x16, 128(x19)
                  sd  x17, 136(x19)
                  sd  x18, 144(x19)
                  sd  x19, 152(x19)
                  sd  x20, 160(x19)
                  sd  x21, 168(x19)
                  sd  x22, 176(x19)
                  sd  x23, 184(x19)
                  sd  x24, 192(x19)
                  sd  x25, 200(x19)
                  sd  x26, 208(x19)
                  sd  x27, 216(x19)
                  sd  x28, 224(x19)
                  sd  x29, 232(x19)
                  sd  x30, 240(x19)
                  sd  x31, 248(x19)
                  add x22, x19, zero
                  csrr x17, 0x342 # MCAUSE
                  srli x17, x17, 0x3f
                  beqz x17, 1f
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
                  .option rvc;

mmode_exception_handler:
                  addi x22, x22, -4
                  sd  x19, (x22)
                  add x19, x22, zero
                  addi x19, x19, -256
                  sd  x1, 8(x19)
                  sd  x2, 16(x19)
                  sd  x3, 24(x19)
                  sd  x4, 32(x19)
                  sd  x5, 40(x19)
                  sd  x6, 48(x19)
                  sd  x7, 56(x19)
                  sd  x8, 64(x19)
                  sd  x9, 72(x19)
                  sd  x10, 80(x19)
                  sd  x11, 88(x19)
                  sd  x12, 96(x19)
                  sd  x13, 104(x19)
                  sd  x14, 112(x19)
                  sd  x15, 120(x19)
                  sd  x16, 128(x19)
                  sd  x17, 136(x19)
                  sd  x18, 144(x19)
                  sd  x19, 152(x19)
                  sd  x20, 160(x19)
                  sd  x21, 168(x19)
                  sd  x22, 176(x19)
                  sd  x23, 184(x19)
                  sd  x24, 192(x19)
                  sd  x25, 200(x19)
                  sd  x26, 208(x19)
                  sd  x27, 216(x19)
                  sd  x28, 224(x19)
                  sd  x29, 232(x19)
                  sd  x30, 240(x19)
                  sd  x31, 248(x19)
                  add x22, x19, zero
                  csrr x17, 0x341 # MEPC
                  csrr x17, 0x342 # MCAUSE
                  li x21, 0x3 # BREAKPOINT
                  beq x17, x21, ebreak_handler
                  li x21, 0x8 # ECALL_UMODE
                  beq x17, x21, ecall_handler
                  li x21, 0x9 # ECALL_SMODE
                  beq x17, x21, ecall_handler
                  li x21, 0xb # ECALL_MMODE
                  beq x17, x21, ecall_handler
                  li x21, 0x1
                  beq x17, x21, instr_fault_handler
                  li x21, 0x5
                  beq x17, x21, load_fault_handler
                  li x21, 0x7
                  beq x17, x21, store_fault_handler
                  li x21, 0xc
                  beq x17, x21, pt_fault_handler
                  li x21, 0xd
                  beq x17, x21, pt_fault_handler
                  li x21, 0xf
                  beq x17, x21, pt_fault_handler
                  li x21, 0x2 # ILLEGAL_INSTRUCTION
                  beq x17, x21, illegal_instr_handler
                  csrr x21, 0x343 # MTVAL
                  1: la x30, test_done
                  jalr x1, x30, 0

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
                  la x30, write_tohost
                  jalr x0, x30, 0

instr_fault_handler:
                  add x19, x22, zero
                  ld  x1, 8(x19)
                  ld  x2, 16(x19)
                  ld  x3, 24(x19)
                  ld  x4, 32(x19)
                  ld  x5, 40(x19)
                  ld  x6, 48(x19)
                  ld  x7, 56(x19)
                  ld  x8, 64(x19)
                  ld  x9, 72(x19)
                  ld  x10, 80(x19)
                  ld  x11, 88(x19)
                  ld  x12, 96(x19)
                  ld  x13, 104(x19)
                  ld  x14, 112(x19)
                  ld  x15, 120(x19)
                  ld  x16, 128(x19)
                  ld  x17, 136(x19)
                  ld  x18, 144(x19)
                  ld  x19, 152(x19)
                  ld  x20, 160(x19)
                  ld  x21, 168(x19)
                  ld  x22, 176(x19)
                  ld  x23, 184(x19)
                  ld  x24, 192(x19)
                  ld  x25, 200(x19)
                  ld  x26, 208(x19)
                  ld  x27, 216(x19)
                  ld  x28, 224(x19)
                  ld  x29, 232(x19)
                  ld  x30, 240(x19)
                  ld  x31, 248(x19)
                  addi x19, x19, 256
                  add x22, x19, zero
                  ld  x19, (x22)
                  addi x22, x22, 4
                  mret

load_fault_handler:
                  add x19, x22, zero
                  ld  x1, 8(x19)
                  ld  x2, 16(x19)
                  ld  x3, 24(x19)
                  ld  x4, 32(x19)
                  ld  x5, 40(x19)
                  ld  x6, 48(x19)
                  ld  x7, 56(x19)
                  ld  x8, 64(x19)
                  ld  x9, 72(x19)
                  ld  x10, 80(x19)
                  ld  x11, 88(x19)
                  ld  x12, 96(x19)
                  ld  x13, 104(x19)
                  ld  x14, 112(x19)
                  ld  x15, 120(x19)
                  ld  x16, 128(x19)
                  ld  x17, 136(x19)
                  ld  x18, 144(x19)
                  ld  x19, 152(x19)
                  ld  x20, 160(x19)
                  ld  x21, 168(x19)
                  ld  x22, 176(x19)
                  ld  x23, 184(x19)
                  ld  x24, 192(x19)
                  ld  x25, 200(x19)
                  ld  x26, 208(x19)
                  ld  x27, 216(x19)
                  ld  x28, 224(x19)
                  ld  x29, 232(x19)
                  ld  x30, 240(x19)
                  ld  x31, 248(x19)
                  addi x19, x19, 256
                  add x22, x19, zero
                  ld  x19, (x22)
                  addi x22, x22, 4
                  mret

store_fault_handler:
                  add x19, x22, zero
                  ld  x1, 8(x19)
                  ld  x2, 16(x19)
                  ld  x3, 24(x19)
                  ld  x4, 32(x19)
                  ld  x5, 40(x19)
                  ld  x6, 48(x19)
                  ld  x7, 56(x19)
                  ld  x8, 64(x19)
                  ld  x9, 72(x19)
                  ld  x10, 80(x19)
                  ld  x11, 88(x19)
                  ld  x12, 96(x19)
                  ld  x13, 104(x19)
                  ld  x14, 112(x19)
                  ld  x15, 120(x19)
                  ld  x16, 128(x19)
                  ld  x17, 136(x19)
                  ld  x18, 144(x19)
                  ld  x19, 152(x19)
                  ld  x20, 160(x19)
                  ld  x21, 168(x19)
                  ld  x22, 176(x19)
                  ld  x23, 184(x19)
                  ld  x24, 192(x19)
                  ld  x25, 200(x19)
                  ld  x26, 208(x19)
                  ld  x27, 216(x19)
                  ld  x28, 224(x19)
                  ld  x29, 232(x19)
                  ld  x30, 240(x19)
                  ld  x31, 248(x19)
                  addi x19, x19, 256
                  add x22, x19, zero
                  ld  x19, (x22)
                  addi x22, x22, 4
                  mret

ebreak_handler:   
                  csrr  x17, 0x341
                  addi  x17, x17, 4
                  csrw  0x341, x17
                  add x19, x22, zero
                  ld  x1, 8(x19)
                  ld  x2, 16(x19)
                  ld  x3, 24(x19)
                  ld  x4, 32(x19)
                  ld  x5, 40(x19)
                  ld  x6, 48(x19)
                  ld  x7, 56(x19)
                  ld  x8, 64(x19)
                  ld  x9, 72(x19)
                  ld  x10, 80(x19)
                  ld  x11, 88(x19)
                  ld  x12, 96(x19)
                  ld  x13, 104(x19)
                  ld  x14, 112(x19)
                  ld  x15, 120(x19)
                  ld  x16, 128(x19)
                  ld  x17, 136(x19)
                  ld  x18, 144(x19)
                  ld  x19, 152(x19)
                  ld  x20, 160(x19)
                  ld  x21, 168(x19)
                  ld  x22, 176(x19)
                  ld  x23, 184(x19)
                  ld  x24, 192(x19)
                  ld  x25, 200(x19)
                  ld  x26, 208(x19)
                  ld  x27, 216(x19)
                  ld  x28, 224(x19)
                  ld  x29, 232(x19)
                  ld  x30, 240(x19)
                  ld  x31, 248(x19)
                  addi x19, x19, 256
                  add x22, x19, zero
                  ld  x19, (x22)
                  addi x22, x22, 4
                  mret

illegal_instr_handler:
                  csrr  x17, 0x341
                  addi  x17, x17, 4
                  csrw  0x341, x17
                  add x19, x22, zero
                  ld  x1, 8(x19)
                  ld  x2, 16(x19)
                  ld  x3, 24(x19)
                  ld  x4, 32(x19)
                  ld  x5, 40(x19)
                  ld  x6, 48(x19)
                  ld  x7, 56(x19)
                  ld  x8, 64(x19)
                  ld  x9, 72(x19)
                  ld  x10, 80(x19)
                  ld  x11, 88(x19)
                  ld  x12, 96(x19)
                  ld  x13, 104(x19)
                  ld  x14, 112(x19)
                  ld  x15, 120(x19)
                  ld  x16, 128(x19)
                  ld  x17, 136(x19)
                  ld  x18, 144(x19)
                  ld  x19, 152(x19)
                  ld  x20, 160(x19)
                  ld  x21, 168(x19)
                  ld  x22, 176(x19)
                  ld  x23, 184(x19)
                  ld  x24, 192(x19)
                  ld  x25, 200(x19)
                  ld  x26, 208(x19)
                  ld  x27, 216(x19)
                  ld  x28, 224(x19)
                  ld  x29, 232(x19)
                  ld  x30, 240(x19)
                  ld  x31, 248(x19)
                  addi x19, x19, 256
                  add x22, x19, zero
                  ld  x19, (x22)
                  addi x22, x22, 4
                  mret

pt_fault_handler: 
                  nop

.align 2
mmode_intr_handler:
                  csrr  x17, 0x300 # MSTATUS;
                  csrr  x17, 0x304 # MIE;
                  csrr  x17, 0x344 # MIP;
                  csrrc x17, 0x344, x17 # MIP;
                  add x19, x22, zero
                  ld  x1, 8(x19)
                  ld  x2, 16(x19)
                  ld  x3, 24(x19)
                  ld  x4, 32(x19)
                  ld  x5, 40(x19)
                  ld  x6, 48(x19)
                  ld  x7, 56(x19)
                  ld  x8, 64(x19)
                  ld  x9, 72(x19)
                  ld  x10, 80(x19)
                  ld  x11, 88(x19)
                  ld  x12, 96(x19)
                  ld  x13, 104(x19)
                  ld  x14, 112(x19)
                  ld  x15, 120(x19)
                  ld  x16, 128(x19)
                  ld  x17, 136(x19)
                  ld  x18, 144(x19)
                  ld  x19, 152(x19)
                  ld  x20, 160(x19)
                  ld  x21, 168(x19)
                  ld  x22, 176(x19)
                  ld  x23, 184(x19)
                  ld  x24, 192(x19)
                  ld  x25, 200(x19)
                  ld  x26, 208(x19)
                  ld  x27, 216(x19)
                  ld  x28, 224(x19)
                  ld  x29, 232(x19)
                  ld  x30, 240(x19)
                  ld  x31, 248(x19)
                  addi x19, x19, 256
                  add x22, x19, zero
                  ld  x19, (x22)
                  addi x22, x22, 4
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
