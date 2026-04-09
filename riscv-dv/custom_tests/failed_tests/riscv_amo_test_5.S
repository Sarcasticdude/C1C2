.include "user_define.h"
.globl _start
.section .text
_start:           
                  .include "user_init.s"
                  csrr x5, 0xf14
                  li x6, 0
                  beq x5, x6, 0f

0: la x28, h0_start
jalr x0, x28, 0
h0_start:
                  li x10, 0x8000000000001105
                  csrw 0x301, x10
kernel_sp:        
                  la x15, kernel_stack_end

trap_vec_init:    
                  la x10, mtvec_handler
                  ori x10, x10, 1
                  csrw 0x305, x10 # MTVEC

mepc_setup:       
                  la x10, init
                  csrw 0x341, x10

custom_csr_setup: 
                  nop

init_machine_mode:
                  li x10, 0x1800
                  csrw 0x300, x10 # MSTATUS
                  li x10, 0x0
                  csrw 0x304, x10 # MIE
                  mret
init:             
                  li x0, 0xf9d9e425
                  li x1, 0x80000000
                  li x2, 0xf9a4f324
                  li x3, 0x80000000
                  li x4, 0x0
                  li x5, 0x80000000
                  li x6, 0xf71d9e88
                  li x7, 0x80000000
                  li x8, 0x0
                  li x9, 0xf5207807
                  li x10, 0xfe011475
                  li x11, 0x0
                  li x12, 0xfd5420cf
                  li x13, 0x80000000
                  li x14, 0x0
                  li x16, 0x819b671
                  li x17, 0xf5a3cda2
                  li x18, 0x0
                  li x19, 0x3
                  li x20, 0x80000000
                  li x21, 0xf367baca
                  li x22, 0x76c97666
                  li x23, 0x5
                  li x24, 0x0
                  li x26, 0xf5eeab29
                  li x27, 0x8
                  li x28, 0x80000000
                  li x29, 0xb78cb63f
                  li x30, 0x9eb4bc60
                  li x31, 0xa
                  la x25, user_stack_end
main:             la           s11, region_1+914 #start riscv_hazard_instr_stream_0
                  lh           s5, 2(s11)
                  slti         s0, a3, 890
                  lbu          s0, 15(s11)
                  lw           sp, 2(s11)
                  c.xor        a4, a4
                  sraiw        s5, sp, 27
                  slt          s0, a3, sp
                  lbu          s0, -16(s11)
                  lb           a1, -11(s11)
                  lbu          a1, 11(s11)
                  lhu          a1, -10(s11)
                  subw         a4, a1, s5
                  sb           a3, 3(s11)
                  lbu          a4, -12(s11)
                  or           s0, sp, a1
                  c.srli       a1, 13
                  lb           s0, -13(s11)
                  sub          a4, a4, a4
                  lh           a1, -10(s11)
                  sraiw        s0, a4, 3
                  c.subw       a3, a3
                  sb           sp, -13(s11)
                  c.or         s0, a3
                  lb           a4, 6(s11)
                  srl          sp, a3, s5
                  lbu          sp, -6(s11)
                  addi         s0, a4, 240
                  lbu          sp, 11(s11)
                  c.li         s5, 5
                  sd           a4, 6(s11)
                  lbu          a3, -9(s11)
                  ori          s5, sp, -1887
                  sb           a1, -4(s11)
                  lb           a4, 3(s11)
                  sb           sp, -10(s11)
                  lb           a1, 11(s11)
                  lb           s5, -9(s11)
                  c.addw       a3, a3
                  c.addi16sp   sp, -16
                  sb           a4, -13(s11)
                  srlw         a4, a3, s0
                  slliw        a1, a1, 30
                  lh           s5, 16(s11)
                  c.slli       s0, 9
                  lh           a3, -10(s11)
                  lbu          sp, 7(s11) #end riscv_hazard_instr_stream_0
main_31:          jal          s8, 17f
0:                c.j          24f
1:                jal          ra, 6f
2:                c.j          1b
3:                c.j          21f
4:                c.j          25f
5:                jal          t1, 18f
6:                jal          ra, 4b
7:                jal          t1, 2b
8:                c.j          5b
9:                c.j          23f
10:               jal          ra, 12f
11:               jal          tp, 7b
12:               c.j          0b
13:               c.j          14f
14:               c.j          3b
15:               jal          ra, 16f
16:               jal          ra, 19f
17:               jal          ra, 20f
18:               c.j          11b
19:               jal          t1, 10b
20:               jal          ra, 9b
21:               jal          ra, 15b
22:               c.j          8b
23:               c.j          13b
24:               c.j          22b
25:               ori          s11, a3, -1887
                  la           s7, region_1+1906 #start load_store_instr_stream_1
                  lbu          t5, 76(s7)
                  la           a7, region_0+1210 #start load_store_instr_stream_0
                  lh           s4, -228(s7)
                  lh           t4, 12(a7)
                  lh           a1, -4(a7)
                  lb           s10, -15(s7)
                  lb           s8, -7(a7)
                  lhu          t2, -192(s7)
                  sb           a4, 7(a7)
                  lhu          gp, 10(a7)
                  sb           s0, -256(s7)
                  lh           a6, 0(a7)
                  lb           t5, -124(s7) #end load_store_instr_stream_1
                  lhu          zero, -8(a7) #end load_store_instr_stream_0
                  la           s1, amo_0+24 #start riscv_lr_sc_instr_stream_6
                  addw         s0, t1, a3
                  mulw         s6, t5, gp
                  c.sub        s0, s1
                  divu         ra, s2, sp
                  ori          t4, t5, -550
                  lr.d.rl       t0, (s1)
                  remw         s6, a1, s5
                  sc.w          t2, s2, (s1) #end riscv_lr_sc_instr_stream_6
                  addi         a4, zero, 9 #init loop 0 counter
                  slliw        s2, s3, 2
                  sraiw        s1, s1, 3
                  slli         gp, sp, 13
                  c.slli       s1, 3
                  srlw         a1, s5, s8
                  subw         t1, s8, s9
                  addi         zero, zero, 0 #init loop 0 limit
main_86_0_t:      div          a2, t5, a1
                  andi         a7, a5, 475
                  or           gp, s6, a6
                  andi         a7, gp, 907
                  subw         sp, s9, a5
                  andi         t1, s0, -619
                  addi         a4, a4, -3 #update loop 0 counter
                  nop
                  addiw        s5, tp, -759
                  c.addi16sp   sp, -16
                  c.srli       a3, 29
                  c.addiw      a0, -1
                  srliw        ra, s3, 19
                  addw         tp, t5, a5
                  sltu         gp, s3, a3
                  c.or         a1, a2
                  c.beqz       a4, main_86_0_t #branch for loop 0
                  c.addi4spn   a2, sp, 592
                  la           sp, region_1+1313 #start riscv_load_store_hazard_instr_stream_5
                  lb           t0, -732(sp)
                  div          gp, s0, s11
                  lhu          s11, -173(sp)
                  sb           t4, -173(sp)
                  sb           ra, -2(sp)
                  lbu          ra, -2(sp)
                  lb           tp, -332(sp)
                  lbu          s7, -1288(sp)
                  lb           s10, 194(sp)
                  lh           ra, -291(sp)
                  sh           s7, 333(sp)
                  srliw        t2, s10, 11
                  lbu          s1, 333(sp)
                  lbu          t2, 333(sp)
                  xori         s7, s11, -1785
                  lbu          a2, 333(sp)
                  sh           s4, 333(sp)
                  lb           ra, 333(sp)
                  sb           a2, 333(sp) #end riscv_load_store_hazard_instr_stream_5
main_33:          jal          s8, 7f
0:                jal          ra, 24f
1:                c.j          5f
2:                jal          ra, 21f
3:                jal          a6, 19f
4:                c.j          13f
5:                jal          ra, 16f
6:                c.j          25f
7:                jal          ra, 3b
8:                c.j          4b
9:                c.j          18f
10:               c.j          17f
11:               jal          t1, 23f
12:               jal          ra, 11b
13:               jal          tp, 10b
14:               jal          ra, 22f
15:               jal          t0, 0b
16:               c.j          14b
17:               jal          ra, 20f
18:               c.j          1b
19:               jal          a2, 12b
20:               c.j          2b
21:               jal          ra, 6b
22:               c.j          26f
23:               jal          tp, 15b
24:               c.j          8b
25:               c.j          9b
26:               mulh         s8, a4, a4
                  la           a6, region_1+1759 #start load_store_instr_stream_0
                  la           t6, region_0+1325 #start load_store_instr_stream_1
                  lh           s0, 673(t6)
                  sb           s11, -692(t6)
                  lbu          a7, -500(t6)
                  lb           s2, 43(a6)
                  sb           s3, 205(t6)
                  sb           s3, -448(t6)
                  lbu          s2, -210(a6)
                  sb           a2, 186(a6)
                  lbu          t0, -320(t6)
                  sb           s5, -1111(t6)
                  lbu          tp, 49(a6)
                  lh           a4, 253(t6)
                  lbu          a1, 182(a6)
                  lhu          s6, -1267(t6)
                  sw           a5, -145(t6) #end load_store_instr_stream_1
                  sb           t6, -227(a6) #end load_store_instr_stream_0
                  addi         s1, zero, 0 #init loop 0 counter
                  c.li         gp, -1
                  addi         a4, zero, -13 #init loop 0 limit
                  nop
main_84_0_t:      c.mv         s10, a6
                  addi         s1, s1, -2 #update loop 0 counter
                  bge          s1, a4, main_84_0_t #branch for loop 0
                  sltu         t5, a2, a4
                  la           s4, amo_0+32 #start riscv_lr_sc_instr_stream_0
                  c.addiw      tp, -1
                  sll          a6, a4, a2
                  sraiw        s8, s1, 14
                  lr.d.aq       gp, (s4)
                  c.addw       s0, a2
                  c.lui        gp, 6
                  sltiu        zero, t1, -53
                  c.addi       tp, 31
                  c.subw       a0, a3
                  srlw         t2, a5, a1
                  xor          s6, a0, s7
                  sc.w.rl       s8, t0, (s4) #end riscv_lr_sc_instr_stream_0
                  la           s0, amo_0+0 #start riscv_lr_sc_instr_stream_10
                  c.addi4spn   a4, sp, 16
                  add          t0, s3, a3
                  ori          s10, a2, 621
                  srai         t6, s1, 17
                  lr.d.aq       s5, (s0)
                  c.mv         s10, s9
                  mul          a4, t0, a2
                  slli         tp, t4, 62
                  remu         s3, tp, sp
                  add          t5, s2, s11
                  and          t0, a4, t0
                  sc.d          s7, s8, (s0) #end riscv_lr_sc_instr_stream_10
                  la           sp, amo_0+24 #start riscv_amo_instr_stream_5
                  la           s11, amo_0+40
                  la           ra, amo_0+40
                  divuw        t4, t4, t0
                  amoand.d.aq   gp, s7, (ra)
                  divu         a1, t4, s0
                  amoswap.d.rl  s3, s0, (sp)
                  mulhsu       a4, t4, a4
                  c.nop
                  amomin.w      s1, t0, (sp)
                  amominu.d.aq  s6, gp, (sp)
                  ori          gp, t1, 742
                  amomin.w.aq   a1, a4, (s11)
                  amominu.w.aq  a4, t0, (s11)
                  mulh         t0, t3, s1
                  amoadd.d.aq   t5, a5, (s11) #end riscv_amo_instr_stream_5
                  la           s4, region_0+964 #start load_store_instr_stream_0
                  la           t2, region_1+256 #start load_store_instr_stream_1
                  lb           a2, 39(s4)
                  sb           t4, -113(t2)
                  lb           s8, 147(s4)
                  lb           s7, 246(s4)
                  lhu          s7, -46(t2)
                  lbu          s6, 123(s4)
                  lb           s0, -234(t2)
                  lbu          s1, -177(t2)
                  lh           a0, 140(t2)
                  sh           s5, 218(t2)
                  sw           a3, 172(s4)
                  sd           ra, -52(s4)
                  lbu          t6, 66(t2)
                  lb           s2, 115(s4)
                  lb           a1, -224(t2)
                  lb           t6, 113(s4)
                  sb           s5, 157(s4)
                  sd           t2, 112(t2) #end load_store_instr_stream_1
                  lb           s3, -73(s4) #end load_store_instr_stream_0
                  la           s10, amo_0+32 #start riscv_lr_sc_instr_stream_2
                  srli         a0, zero, 27
                  lr.w.aq       gp, (s10)
                  slti         zero, s0, 339
                  divw         ra, tp, a5
                  sc.d          a3, a2, (s10) #end riscv_lr_sc_instr_stream_2
                  la           sp, region_0+1760 #start riscv_load_store_hazard_instr_stream_9
                  remuw        t5, s3, t1
                  lhu          t6, -58(sp)
                  lb           t6, -58(sp)
                  lb           t6, -58(sp)
                  lh           a4, -58(sp)
                  sb           s1, -58(sp)
                  sh           t5, -58(sp)
                  lbu          a3, -58(sp)
                  sb           t6, -58(sp)
                  lb           s11, -58(sp)
                  lh           s8, -58(sp)
                  lhu          t0, -58(sp)
                  lbu          t6, -53(sp)
                  sb           s11, -53(sp)
                  sb           t3, -53(sp) #end riscv_load_store_hazard_instr_stream_9
                  la           a1, region_1+715 #start riscv_load_store_hazard_instr_stream_0
                  lb           sp, -6(a1)
                  c.mv         t2, a3
                  lbu          t2, -6(a1)
                  sb           sp, -131(a1)
                  sb           s5, -185(a1)
                  lb           s4, 74(a1)
                  lb           s10, 35(a1)
                  addw         gp, ra, s10
                  lh           t0, -165(a1)
                  lbu          a3, 132(a1)
                  c.srli       s0, 24
                  c.sub        s0, a1
                  xori         a4, gp, -737
                  sb           ra, 111(a1)
                  sw           s0, -3(a1)
                  sh           s2, -95(a1) #end riscv_load_store_hazard_instr_stream_0
                  la           gp, region_1+140 #start riscv_load_store_hazard_instr_stream_7
                  addiw        s1, s10, -1596
                  slt          s4, a2, t3
                  lbu          a6, 7(gp)
                  sb           s1, 2(gp)
                  lw           s11, -44(gp)
                  lb           s10, -31(gp)
                  lb           tp, -31(gp)
                  srl          a2, s5, ra
                  lbu          s0, -31(gp)
                  lbu          s3, -31(gp)
                  ld           s0, 52(gp)
                  lhu          s6, 46(gp)
                  lh           sp, 46(gp)
                  lbu          tp, 41(gp)
                  c.addiw      s6, -1
                  remw         s10, t5, a1
                  lbu          a7, 11(gp)
                  lb           s10, 11(gp)
                  lbu          t2, 11(gp)
                  lui          s6, 1006060
                  sb           t2, 11(gp)
                  sb           t3, -47(gp)
                  c.addi16sp   sp, 192
                  lbu          t0, -47(gp)
                  lbu          s11, 38(gp)
                  sb           gp, 45(gp) #end riscv_load_store_hazard_instr_stream_7
main_30:          jal          s8, 1f
0:                jal          gp, 9f
1:                c.j          11f
2:                c.j          14f
3:                jal          ra, 12f
4:                jal          ra, 3b
5:                jal          ra, 13f
6:                c.j          10f
7:                c.j          5b
8:                jal          t1, 6b
9:                jal          ra, 4b
10:               jal          ra, 2b
11:               c.j          7b
12:               jal          ra, 8b
13:               c.j          0b
14:               divw         s1, a3, s9
                  la           s0, region_0+131 #start riscv_load_store_rand_instr_stream_2
                  xor          t1, s11, a5
                  c.addi4spn   a4, sp, 624
                  sh           s7, 5(s0)
                  lb           s8, -58(s0)
                  lh           s3, -19(s0)
                  lb           tp, -63(s0)
                  subw         s4, a7, a3
                  sh           tp, 9(s0)
                  mulhsu       s11, s6, sp
                  sh           s11, -1(s0)
                  c.sub        s1, a4
                  sw           ra, -11(s0)
                  sw           a1, 41(s0)
                  lb           t5, -37(s0)
                  slt          a6, s1, ra
                  lui          t4, 32473
                  sw           a1, 45(s0)
                  sh           zero, -49(s0)
                  slt          t2, s5, a0
                  lbu          t5, 46(s0)
                  c.nop
                  lbu          s10, 34(s0)
                  srliw        zero, a0, 9
                  lb           a7, 48(s0)
                  slti         s2, t3, 762
                  sllw         s4, s1, s6
                  sb           sp, -46(s0)
                  lb           a4, -24(s0)
                  lbu          a7, 55(s0)
                  sb           s4, -30(s0)
                  divuw        t5, a3, t2
                  lh           sp, -63(s0)
                  lhu          t5, 3(s0)
                  nop
                  slliw        s5, s9, 4
                  lbu          t2, -4(s0)
                  divuw        s4, t5, s7
                  sb           a3, 44(s0)
                  lb           s11, -28(s0)
                  sh           s6, -63(s0)
                  lb           gp, 37(s0)
                  lui          t0, 219100
                  lbu          gp, -23(s0) #end riscv_load_store_rand_instr_stream_2
                  la           ra, region_1+830 #start load_store_instr_stream_1
                  la           s10, region_0+1376 #start load_store_instr_stream_0
                  sb           t2, -46(ra)
                  lbu          s1, -9(s10)
                  lbu          t0, 31(ra)
                  lb           tp, 14(ra)
                  sh           s4, -16(s10)
                  lb           a3, 1(s10)
                  sb           s11, 11(ra)
                  lb           sp, 44(ra)
                  sh           a1, 8(s10)
                  lb           t6, -1(ra) #end load_store_instr_stream_1
                  lb           t1, 8(s10) #end load_store_instr_stream_0
                  la           sp, region_1+1795 #start riscv_hazard_instr_stream_10
                  xori         ra, t4, 1516
                  mulw         s5, a7, a7
                  nop
                  sh           a3, -15(sp)
                  lw           s5, -7(sp)
                  c.addw       a3, a3
                  sra          t0, s5, t4
                  ld           t4, 5(sp)
                  addiw        t4, ra, 1757
                  mul          t0, a7, a7
                  c.mv         ra, t4
                  lb           t4, 16(sp)
                  lb           t0, 8(sp)
                  sb           ra, -4(sp)
                  lb           a3, -6(sp)
                  subw         t0, ra, ra
                  sra          ra, a7, t0
                  sra          a3, ra, ra
                  lb           a3, 8(sp)
                  c.add        a3, s5
                  add          a3, t4, ra
                  sub          t0, s5, a7
                  mulhu        a7, ra, a3
                  c.slli       a7, 2
                  remw         a3, a7, t0
                  remu         t4, t4, s5
                  ld           a7, 13(sp)
                  sw           a7, 13(sp)
                  lbu          t0, -12(sp)
                  divuw        t0, t4, t0
                  lw           a7, -7(sp)
                  lhu          a3, -1(sp)
                  sb           a7, 10(sp)
                  lb           a7, -4(sp)
                  sltu         ra, ra, ra
                  c.slli       a7, 23
                  srli         t4, a3, 25
                  lbu          t4, 11(sp)
                  lb           ra, 14(sp)
                  lb           t4, 0(sp)
                  lui          t0, 165114
                  sb           s5, 15(sp)
                  lb           a3, 3(sp) #end riscv_hazard_instr_stream_10
                  la           a2, amo_0+40 #start riscv_lr_sc_instr_stream_7
                  c.and        a3, a5
                  subw         s3, s5, a2
                  srliw        t6, s6, 17
                  lr.d.aq       a4, (a2)
                  c.xor        a1, s0
                  divw         s4, s2, sp
                  divu         t2, t5, a6
                  sc.w.rl       a6, sp, (a2) #end riscv_lr_sc_instr_stream_7
                  la           s0, region_0+1144 #start load_store_instr_stream_0
                  la           t6, region_1+880 #start load_store_instr_stream_1
                  sh           s4, 80(s0)
                  sb           s10, -1(t6)
                  lbu          a2, -7(t6)
                  ld           a6, -8(t6)
                  lb           s2, -117(s0)
                  lh           a1, 230(s0)
                  lb           a0, 5(t6)
                  sb           s11, -155(s0)
                  lb           t1, 9(t6)
                  sb           s6, 111(s0)
                  sh           s3, 14(t6)
                  sh           zero, -200(s0)
                  lb           a0, -9(s0)
                  sb           t0, 1(t6)
                  sh           s0, -2(t6)
                  sb           a6, -1(t6) #end load_store_instr_stream_1
                  sb           a5, 165(s0) #end load_store_instr_stream_0
                  la           s8, region_0+1621 #start load_store_instr_stream_1
                  la           t0, region_0+1250 #start load_store_instr_stream_2
                  la           s10, region_0+1167 #start load_store_instr_stream_0
                  lw           zero, -787(s10)
                  sh           a7, 7(s8)
                  lw           t1, 7(s8)
                  lbu          s5, 0(t0)
                  lbu          a6, 9(t0)
                  lw           s6, 33(s10)
                  lb           a3, 4(s8)
                  lbu          tp, 1(t0)
                  sb           tp, -7(t0)
                  sb           s7, -173(s10)
                  lb           s2, -6(t0)
                  lhu          s7, -15(s8)
                  sb           t4, 11(t0)
                  lb           gp, -1(s8)
                  lbu          s0, 11(t0)
                  lbu          a4, -219(s10)
                  lb           tp, -1(s8)
                  lb           s11, 2(s8)
                  lb           ra, 1(t0)
                  lbu          a6, -15(s8) #end load_store_instr_stream_1
                  lhu          ra, -16(t0) #end load_store_instr_stream_2
                  lb           a4, 526(s10)
                  sb           a5, -416(s10)
                  lw           a7, -503(s10)
                  lw           a0, -1111(s10)
                  sb           a0, 652(s10)
                  lhu          gp, 143(s10) #end load_store_instr_stream_0
                  la           sp, region_1+1892 #start riscv_load_store_hazard_instr_stream_4
                  c.and        a4, a5
                  c.srli       s0, 11
                  lb           s0, -190(sp)
                  lb           s7, -249(sp)
                  sb           s5, -249(sp)
                  lhu          s10, -58(sp)
                  sh           t5, -112(sp)
                  lh           tp, 2(sp)
                  mul          t0, s5, t2
                  sb           t3, 2(sp)
                  sh           gp, -98(sp)
                  c.add        t2, a4
                  sb           sp, -98(sp)
                  lbu          gp, -96(sp) #end riscv_load_store_hazard_instr_stream_4
                  la           a4, amo_0+40 #start riscv_lr_sc_instr_stream_11
                  c.srai       a2, 18
                  srai         zero, t0, 47
                  c.addi4spn   s1, sp, 288
                  slt          s8, s4, s5
                  lr.d          s2, (a4)
                  addi         s4, t0, 581
                  sc.w.rl       ra, s5, (a4) #end riscv_lr_sc_instr_stream_11
                  addi         s0, zero, 8 #init loop 1 counter
                  addi         zero, zero, 0 #init loop 1 limit
main_90_1_t:      add          s8, t4, gp
                  addi         s0, s0, -8 #update loop 1 counter
                  addi         a6, zero, -9 #init loop 0 counter
                  c.srai       a2, 31
                  addi         a1, zero, 14 #init loop 0 limit
main_90_0_t:      c.xor        a2, a2
                  addi         a6, a6, 10 #update loop 0 counter
                  div          t1, tp, t0
                  bltu         a6, a1, main_90_0_t #branch for loop 0
                  c.and        s1, a3
                  c.bnez       s0, main_90_1_t #branch for loop 1
                  div          ra, ra, s7
                  la           t4, region_1+474 #start load_store_instr_stream_0
                  la           a0, region_1+129 #start load_store_instr_stream_1
                  lb           s3, 34(a0)
                  la           a7, region_1+1997 #start load_store_instr_stream_2
                  lb           gp, 44(a0)
                  sb           a4, -154(a7)
                  lb           s2, -2(a7)
                  lbu          zero, 59(t4)
                  ld           a6, -1293(a7)
                  lbu          a1, -8(a0)
                  sb           ra, 16(t4)
                  lb           t1, -1812(a7)
                  lbu          s2, 41(a0)
                  sh           t1, 4(t4)
                  sh           s2, -14(t4)
                  sb           s5, -50(a0)
                  sb           t0, -7(t4)
                  lh           s3, 10(t4)
                  sb           s11, 54(a0)
                  lb           t5, 26(t4)
                  lb           sp, 8(a0)
                  lb           t5, 12(a0)
                  lh           a6, 14(t4)
                  sw           a7, 27(a0) #end load_store_instr_stream_1
                  sb           t5, -61(t4)
                  sb           s3, -1294(a7) #end load_store_instr_stream_2
                  sb           t6, 41(t4) #end load_store_instr_stream_0
                  la           t4, region_1+1577 #start riscv_load_store_rand_instr_stream_14
                  sb           t6, -230(t4)
                  lb           t6, 157(t4)
                  sltu         a6, s4, zero
                  sltiu        s11, t3, -300
                  c.addi16sp   sp, -16
                  lb           a6, -100(t4)
                  lw           s5, -245(t4)
                  c.addi4spn   a1, sp, 992
                  lui          gp, 659293
                  lhu          s8, 53(t4)
                  c.or         a2, a2
                  sraiw        tp, s0, 17
                  c.addiw      t2, -1
                  c.slli       s1, 20
                  rem          s5, a5, t3
                  srl          s8, t2, gp
                  rem          sp, t4, a2
                  lb           t6, 241(t4)
                  c.addi       s6, -1
                  c.srli       a4, 27
                  lbu          a0, -126(t4)
                  remu         s8, tp, s5
                  sb           a6, -143(t4)
                  srli         a4, zero, 26
                  divuw        a0, s5, t6
                  mulhsu       a3, t0, s0
                  c.srli       a3, 16
                  lh           s10, -43(t4)
                  remuw        sp, a2, s4
                  c.addi4spn   s0, sp, 656
                  sub          t2, zero, t6
                  lb           gp, 28(t4)
                  c.addi       a3, 16
                  lui          t0, 317958
                  remw         a1, s9, t3
                  lb           s3, -206(t4)
                  mulw         s1, s0, a0
                  lbu          s6, -252(t4) #end riscv_load_store_rand_instr_stream_14
main_36:          jal          s8, 6f
0:                c.j          14f
1:                jal          t1, 7f
2:                c.j          1b
3:                c.j          5f
4:                c.j          13f
5:                c.j          9f
6:                c.j          4b
7:                jal          t1, 8f
8:                jal          t1, 12f
9:                c.j          10f
10:               c.j          11f
11:               c.j          0b
12:               jal          t1, 3b
13:               c.j          2b
14:               c.j          15f
15:               remuw        t0, a1, a4
                  la           t5, amo_0+40 #start riscv_amo_instr_stream_9
                  amoswap.d.rl  t0, s4, (t5) #end riscv_amo_instr_stream_9
                  la           sp, region_0+820 #start riscv_load_store_rand_instr_stream_6
                  srli         a0, zero, 8
                  xor          t5, t1, s7
                  c.andi       s1, -1
                  addiw        t6, a7, 713
                  auipc        t2, 371769
                  lb           s10, 13(sp)
                  sb           s4, -37(sp)
                  sb           t6, -21(sp)
                  or           tp, zero, zero
                  mulhu        t2, a6, s4
                  lhu          t1, -2(sp)
                  lh           s7, -64(sp)
                  c.lwsp       a4, 56(sp)
                  lui          t2, 214402
                  sh           s6, -22(sp)
                  xori         s8, a7, -1799
                  lbu          a7, 10(sp)
                  c.lui        t4, 13
                  c.xor        s0, a5
                  mulhu        s4, a0, s11
                  lb           s6, 23(sp)
                  lwu          s3, 36(sp)
                  c.addi       s1, -1
                  sub          a0, a1, a1
                  lb           s5, -17(sp)
                  lbu          a2, 41(sp)
                  addi         t1, s9, -665
                  srl          a4, ra, t0
                  lbu          s10, -15(sp)
                  sw           s6, -24(sp) #end riscv_load_store_rand_instr_stream_6
                  addi         ra, zero, -10 #init loop 1 counter
                  c.or         s1, a5
                  addi         t0, zero, -15 #init loop 1 limit
                  c.lui        s2, 27
                  c.and        s1, s0
                  sraw         a3, t4, s8
                  addiw        s2, t0, -736
main_83_1_t:      divw         a1, a6, s3
                  addi         ra, ra, -1 #update loop 1 counter
                  srl          s11, t5, t0
                  addi         t1, zero, -10 #init loop 0 counter
                  c.subw       a0, a4
                  addiw        a3, t1, 1706
                  sraiw        s0, zero, 28
                  c.addiw      s10, -1
                  addi         t2, zero, 20 #init loop 0 limit
                  remu         a0, a4, t1
                  c.li         t6, 5
                  ori          t5, t4, -2040
                  srliw        s1, sp, 0
                  mulw         s7, gp, a7
main_83_0_t:      or           a6, s4, a2
                  addi         t1, t1, 10 #update loop 0 counter
                  beq          t1, t2, main_83_0_t #branch for loop 0
                  beq          ra, t0, main_83_1_t #branch for loop 1
                  srliw        a1, t6, 6
                  la           sp, region_0+558 #start riscv_hazard_instr_stream_16
                  lb           s11, -39(sp)
                  lbu          zero, 47(sp)
                  lbu          a2, -33(sp)
                  lhu          s4, 26(sp)
                  lbu          t6, -32(sp)
                  sltu         zero, s11, a2
                  lh           a2, -62(sp)
                  xor          t6, s4, a2
                  sw           s11, 54(sp)
                  slliw        zero, a2, 6
                  lbu          t2, -33(sp)
                  subw         s4, t2, s11
                  lbu          s4, -60(sp)
                  lh           t2, -32(sp)
                  sb           a2, -32(sp)
                  sw           zero, 46(sp)
                  remu         s11, a2, zero
                  subw         s11, t6, t6
                  lw           s4, 42(sp)
                  lb           t2, 61(sp)
                  sb           s11, -33(sp)
                  slti         t6, a2, -1800
                  addw         s4, t6, t2
                  mulhsu       zero, zero, a2
                  ld           t6, -6(sp)
                  lbu          s11, -8(sp)
                  lbu          zero, 16(sp)
                  lb           zero, -61(sp)
                  c.li         t2, -1
                  sd           zero, 50(sp)
                  lb           t2, -1(sp)
                  sh           s11, -20(sp)
                  lh           s11, -20(sp)
                  lhu          t6, -4(sp)
                  c.srai       a2, 7
                  sb           a2, 6(sp)
                  sb           zero, 64(sp)
                  lb           s4, 21(sp) #end riscv_hazard_instr_stream_16
                  la           s5, amo_0+0 #start riscv_amo_instr_stream_7
                  amomin.w.rl   a1, t3, (s5) #end riscv_amo_instr_stream_7
                  la           s3, region_1+1284 #start load_store_instr_stream_1
                  la           a0, region_0+268 #start load_store_instr_stream_0
                  sb           s3, -187(a0)
                  sh           a7, -114(a0)
                  lw           s4, -48(a0)
                  sb           s2, 54(a0)
                  lbu          tp, -165(s3)
                  lbu          s1, -233(a0)
                  sb           t6, -182(s3)
                  lbu          t4, -41(s3)
                  lbu          s0, -189(a0)
                  sb           s6, 70(s3)
                  lbu          a7, -67(a0)
                  sh           s8, 78(s3)
                  lbu          t5, 50(s3)
                  sb           t5, -173(a0)
                  lh           t5, 186(a0)
                  lb           ra, 242(s3)
                  lbu          gp, -111(s3) #end load_store_instr_stream_1
                  lh           t0, -76(a0) #end load_store_instr_stream_0
                  addi         s8, zero, 7 #init loop 1 counter
                  mul          gp, t3, a3
                  addi         s1, zero, 5 #init loop 1 limit
main_88_1_t:      addi         t6, t5, -420
                  addi         s8, s8, -4 #update loop 1 counter
                  nop
                  addi         s11, zero, -5 #init loop 0 counter
                  sra          t0, t2, ra
                  addi         t2, zero, 10 #init loop 0 limit
main_88_0_t:      addiw        s2, s9, 1892
                  c.addi16sp   sp, -16
                  addi         s11, s11, 3 #update loop 0 counter
                  bltu         s11, t2, main_88_0_t #branch for loop 0
                  c.add        s10, t3
                  bgeu         s8, s1, main_88_1_t #branch for loop 1
                  srl          s6, s11, s6
                  addi         s7, zero, 9 #init loop 0 counter
                  divu         s5, s0, s8
                  divuw        a6, a1, s10
                  addiw        a6, t1, 1726
                  rem          s11, ra, s4
                  sra          s6, sp, zero
                  addi         t1, zero, 5 #init loop 0 limit
main_87_0_t:      mulh         s2, a2, s2
                  addw         s1, a1, zero
                  slli         a4, a4, 7
                  srli         s0, zero, 49
                  addi         s7, s7, -4 #update loop 0 counter
                  slti         t2, tp, -1757
                  bgeu         s7, t1, main_87_0_t #branch for loop 0
                  remw         s6, a4, sp
                  la           s1, region_1+937 #start riscv_load_store_hazard_instr_stream_8
                  lbu          s11, -210(s1)
                  sb           a0, -242(s1)
                  sb           t2, -242(s1)
                  mulhsu       a2, t1, tp
                  mulhu        s6, a1, s8
                  lbu          s4, -242(s1)
                  lb           t1, -242(s1)
                  sraw         t6, s8, s9
                  lbu          a6, -242(s1)
                  lb           t1, -242(s1)
                  slt          t1, a2, s9
                  lb           zero, -242(s1)
                  sb           s0, -242(s1)
                  lbu          a6, -242(s1)
                  lbu          t4, 74(s1)
                  lb           s0, 74(s1)
                  mulh         t0, a7, a7
                  lb           zero, 74(s1)
                  divu         gp, a2, s3
                  c.sub        a1, a4
                  lhu          s10, -117(s1) #end riscv_load_store_hazard_instr_stream_8
                  addi         s0, zero, 8 #init loop 1 counter
                  addi         zero, zero, 0 #init loop 1 limit
main_82_1_t:      subw         s6, t3, s10
                  addi         s0, s0, -8 #update loop 1 counter
                  or           a2, t2, s6
                  addi         s7, zero, -2 #init loop 0 counter
                  addi         sp, zero, -1 #init loop 0 limit
main_82_0_t:      c.mv         tp, a6
                  addi         s7, s7, 4 #update loop 0 counter
                  blt          s7, sp, main_82_0_t #branch for loop 0
                  c.beqz       s0, main_82_1_t #branch for loop 1
                  remuw        s10, a0, a4
                  addi         gp, zero, 1 #init loop 0 counter
                  c.addi4spn   s0, sp, 496
                  c.xor        s1, a4
                  c.or         a0, a3
                  c.addiw      t2, -1
                  sltiu        a1, s7, -1236
                  c.add        s2, a2
                  addi         s3, zero, 8 #init loop 0 limit
                  sll          a7, ra, a7
main_81_0_t:      subw         a7, a5, s8
                  or           s4, a0, t3
                  sraiw        t0, s3, 20
                  addw         s5, t5, zero
                  lui          zero, 307016
                  addi         gp, gp, 7 #update loop 0 counter
                  addw         t1, s9, a3
                  c.nop
                  mulh         ra, a1, t3
                  remu         s0, s0, s3
                  c.mv         a2, s6
                  addiw        s7, zero, 1138
                  addi         tp, s10, -1480
                  c.slli       s8, 18
                  divw         ra, a0, s0
                  srai         a4, a7, 57
                  mul          s11, t3, s1
                  bne          gp, s3, main_81_0_t #branch for loop 0
                  divu         t1, a7, s8
                  la           a6, region_0+150 #start riscv_load_store_hazard_instr_stream_3
                  lhu          tp, 1220(a6)
                  lb           s4, 1220(a6)
                  sh           a0, 1220(a6)
                  sra          a1, tp, s2
                  c.srai       a2, 31
                  slti         s7, s3, -170
                  lbu          tp, 1220(a6)
                  lh           t2, 1220(a6)
                  sh           s10, 1220(a6)
                  lh           zero, 1220(a6)
                  lb           t2, 1220(a6)
                  c.subw       a0, s1
                  nop
                  lbu          gp, 1220(a6)
                  slli         t4, t1, 42
                  lb           a7, 1220(a6)
                  sb           s8, 1220(a6)
                  lbu          s0, 1751(a6)
                  lhu          sp, 1380(a6)
                  lb           t4, 1380(a6) #end riscv_load_store_hazard_instr_stream_3
                  la           a1, region_0+1205 #start load_store_instr_stream_0
                  la           t2, region_1+1417 #start load_store_instr_stream_1
                  sw           gp, 531(a1)
                  lb           s11, 18(t2)
                  lw           s11, -497(a1)
                  sb           a2, 64(t2)
                  lbu          s4, -31(t2)
                  sh           t0, -25(t2)
                  lb           a3, 58(t2)
                  lbu          s3, 48(a1)
                  lh           s3, -165(a1)
                  lbu          a4, -2(t2)
                  lb           t5, 62(t2)
                  lbu          sp, -28(t2) #end load_store_instr_stream_1
                  lbu          s11, -88(a1) #end load_store_instr_stream_0
                  la           s7, amo_0+56 #start riscv_amo_instr_stream_6
                  amomin.w.rl   t1, s11, (s7)
                  amomax.d.rl   t6, s6, (s7)
                  remw         a1, a2, t0
                  amoswap.w.aq  s8, a3, (s7)
                  amomin.d.aq   s6, a5, (s7)
                  amomax.w      ra, s3, (s7)
                  amomin.d.aq   t1, gp, (s7)
                  c.addw       a4, a0
                  amomax.d.aq   t6, t0, (s7)
                  amoswap.w.rl  t0, t3, (s7)
                  amoadd.d.rl   s4, a0, (s7) #end riscv_amo_instr_stream_6
                  la           sp, region_1+282 #start riscv_load_store_hazard_instr_stream_12
                  lb           s5, 75(sp)
                  c.xor        a1, a1
                  remw         s7, s3, gp
                  lb           a6, 75(sp)
                  sb           a4, 75(sp)
                  lbu          a3, 75(sp)
                  lbu          s1, 75(sp)
                  sb           s3, 75(sp)
                  lb           s6, 75(sp)
                  sb           s4, 75(sp)
                  remu         a4, s11, a4
                  lb           s2, 75(sp)
                  lbu          a7, 75(sp)
                  sb           a4, 75(sp)
                  lb           t1, -167(sp)
                  lbu          t2, -167(sp)
                  sh           a1, -152(sp)
                  lb           zero, -152(sp)
                  or           ra, ra, s1
                  lui          a7, 956271
                  lbu          s7, 139(sp)
                  lbu          t5, 139(sp)
                  lh           s0, -166(sp) #end riscv_load_store_hazard_instr_stream_12
main_32:          jal          s8, 17f
0:                jal          ra, 18f
1:                jal          ra, 9f
2:                c.j          0b
3:                c.j          11f
4:                jal          t1, 1b
5:                c.j          27f
6:                jal          ra, 4b
7:                c.j          30f
8:                jal          ra, 20f
9:                c.j          15f
10:               jal          s11, 29f
11:               c.j          7b
12:               c.j          3b
13:               jal          t1, 12b
14:               jal          s7, 5b
15:               jal          t1, 21f
16:               c.j          8b
17:               jal          ra, 26f
18:               jal          t1, 19f
19:               c.j          13b
20:               jal          t1, 23f
21:               jal          s5, 14b
22:               jal          ra, 6b
23:               c.j          22b
24:               c.j          10b
25:               jal          s8, 2b
26:               c.j          28f
27:               jal          ra, 24b
28:               c.j          16b
29:               jal          t1, 25b
30:               auipc        s11, 694028
main_38:          jal          s8, 12f
0:                jal          ra, 9f
1:                jal          sp, 2f
2:                jal          ra, 0b
3:                jal          s7, 5f
4:                c.j          11f
5:                jal          s5, 1b
6:                c.j          3b
7:                jal          t1, 13f
8:                c.j          6b
9:                c.j          7b
10:               c.j          4b
11:               c.j          8b
12:               c.j          10b
13:               c.j          14f
14:               srl          tp, s10, s1
                  la           t5, amo_0+32 #start riscv_lr_sc_instr_stream_8
                  c.subw       a4, a1
                  c.and        a4, a2
                  addw         t2, ra, a7
                  add          t2, s11, zero
                  sltu         t1, t0, s8
                  c.mv         t1, a7
                  addi         t0, a1, -1765
                  slli         a2, s10, 60
                  ori          a4, a1, -1645
                  slti         s10, sp, -466
                  c.lui        ra, 10
                  lr.w          s6, (t5)
                  c.sub        s1, s1
                  addiw        s1, ra, 615
                  addiw        gp, a2, -213
                  sc.d.aq       s7, t6, (t5) #end riscv_lr_sc_instr_stream_8
                  la           s1, region_0+1585 #start riscv_hazard_instr_stream_11
                  lb           a0, 342(s1)
                  lui          gp, 711818
                  lbu          tp, -1404(s1)
                  lbu          t1, -1002(s1)
                  sb           t1, -1166(s1)
                  lbu          t1, -1331(s1)
                  sb           tp, 268(s1)
                  c.addi       a4, -1
                  lb           gp, -428(s1)
                  sltiu        a4, tp, 1039
                  rem          gp, a2, tp
                  lui          a0, 897538
                  c.andi       a0, -1
                  lb           t1, -1067(s1)
                  divu         tp, t1, a2
                  lbu          a0, -1210(s1)
                  lbu          a4, -324(s1)
                  lhu          t1, -725(s1)
                  sltiu        a0, a2, -382
                  lw           gp, 131(s1)
                  lh           gp, -625(s1)
                  sub          gp, t1, tp
                  sb           gp, -398(s1)
                  lb           t1, -968(s1)
                  lb           t1, 58(s1)
                  lh           a0, -489(s1)
                  div          a2, a4, a0
                  sb           gp, -42(s1)
                  lb           a4, 329(s1)
                  lbu          t1, -326(s1)
                  divuw        a2, t1, a2
                  lb           a0, 55(s1)
                  c.li         a4, -1
                  sh           a2, -663(s1)
                  lb           a4, -1294(s1)
                  mulhsu       a0, tp, a2
                  c.addi       t1, 21
                  lbu          a0, -768(s1)
                  lbu          t1, -1583(s1)
                  lbu          tp, -1269(s1)
                  lbu          gp, -1186(s1)
                  lhu          tp, -31(s1) #end riscv_hazard_instr_stream_11
                  la           s5, amo_0+0 #start riscv_lr_sc_instr_stream_3
                  divuw        t4, s5, a1
                  lr.d.rl       s11, (s5)
                  sc.w          sp, s9, (s5) #end riscv_lr_sc_instr_stream_3
                  la           s11, region_0+1419 #start riscv_load_store_rand_instr_stream_11
                  andi         t4, s3, 1588
                  sb           t1, 268(s11)
                  lui          t4, 997907
                  c.subw       s0, a5
                  srl          s0, s2, a7
                  lb           ra, 492(s11)
                  remw         a4, s4, t6
                  c.mv         s3, a4
                  lh           s0, 181(s11)
                  lbu          s8, -1221(s11)
                  srlw         a2, gp, s1
                  lb           sp, -382(s11)
                  lwu          s7, -755(s11)
                  addi         t4, s8, 1265
                  lbu          s0, -366(s11)
                  c.and        s0, s1
                  slli         a3, s5, 54
                  lb           a2, 258(s11)
                  slliw        zero, a7, 2
                  lbu          s8, -200(s11)
                  c.and        s1, a0
                  lb           t2, -987(s11)
                  c.addi       gp, -1
                  sraiw        s1, a7, 6
                  srai         t5, a6, 10
                  lui          t5, 549264
                  lbu          gp, -114(s11)
                  srli         t4, s5, 5
                  divuw        s10, a0, tp
                  sb           a2, -1208(s11)
                  sh           s7, -993(s11)
                  c.addi4spn   a1, sp, 720
                  lbu          a0, 57(s11)
                  divuw        s8, s9, a0
                  sh           zero, -1131(s11)
                  lb           ra, 217(s11) #end riscv_load_store_rand_instr_stream_11
                  la           ra, amo_0+40 #start riscv_amo_instr_stream_0
                  la           s11, amo_0+8
                  amoand.w      a1, t1, (ra)
                  amomaxu.w.aq  s0, s11, (ra)
                  amominu.w.aq  s1, a1, (ra)
                  slliw        s1, t4, 20
                  amominu.d     t0, t5, (s11)
                  amoswap.w     a4, a2, (s11)
                  amoxor.w.aq   a6, a1, (ra) #end riscv_amo_instr_stream_0
                  addi         s3, zero, 4 #init loop 0 counter
                  mulh         s0, tp, a3
                  addi         a1, zero, 2 #init loop 0 limit
                  c.addw       a4, a2
main_80_0_t:      c.xor        a3, a2
                  sll          t5, s9, a3
                  c.or         a0, s1
                  addiw        tp, tp, 670
                  addi         s3, s3, -1 #update loop 0 counter
                  bgeu         s3, a1, main_80_0_t #branch for loop 0
                  c.addi4spn   s0, sp, 304
                  la           sp, region_0+783 #start riscv_hazard_instr_stream_14
                  ld           a4, -23(sp)
                  c.addw       a4, a4
                  sb           t1, 24(sp)
                  lhu          t6, 1(sp)
                  lhu          gp, 53(sp)
                  sw           t1, -11(sp)
                  lbu          t1, 50(sp)
                  c.andi       a4, -1
                  sb           t6, -42(sp)
                  mulhu        gp, a4, t1
                  srl          tp, a4, gp
                  andi         a7, gp, 657
                  sb           t1, 34(sp)
                  mulhsu       t1, a4, a4
                  add          gp, t1, a7
                  c.srli       a4, 4
                  lb           gp, 34(sp)
                  ori          gp, tp, -757
                  c.lui        t6, 16
                  divu         a7, a7, t6
                  lhu          t1, 25(sp)
                  remw         gp, gp, a7
                  remu         a4, a4, a7
                  lh           gp, 49(sp)
                  rem          gp, a7, t6
                  c.srli       a4, 2
                  sw           a7, 57(sp)
                  srl          a4, t1, a4
                  sraiw        a4, a7, 6
                  lb           t1, -53(sp) #end riscv_hazard_instr_stream_14
                  la           sp, region_1+1756 #start riscv_hazard_instr_stream_8
                  lbu          a7, 2(sp)
                  remw         a3, zero, s2
                  remu         s1, zero, t5
                  andi         a3, s2, 2025
                  srlw         a3, a7, a3
                  addw         s1, a7, t5
                  slti         t5, a3, 124
                  sllw         s1, a7, t5
                  mulhu        s2, s2, a7
                  divw         t5, s1, s1
                  rem          s2, s1, s1
                  lb           s2, 122(sp)
                  lbu          s2, 75(sp)
                  lb           zero, -51(sp)
                  c.srli       s1, 17
                  c.srai       a3, 7
                  sb           zero, -413(sp)
                  c.and        s1, s1
                  lb           s1, 63(sp)
                  addiw        zero, zero, -123
                  addw         a3, s1, s2
                  nop
                  andi         t5, t5, 823
                  lbu          zero, -720(sp)
                  sb           a3, 230(sp)
                  c.and        s1, a3
                  lb           a3, -1751(sp)
                  remw         zero, t5, s2
                  srai         a7, t5, 15
                  remw         t5, t5, a7
                  sb           zero, -501(sp)
                  c.add        t5, s1
                  remu         s1, a3, t5
                  lb           s2, -1618(sp)
                  rem          a7, a3, zero
                  addi         t5, s2, 1906
                  mulhu        a7, t5, zero
                  srl          s2, a7, s1
                  andi         s1, t5, -1118
                  sb           s1, -223(sp) #end riscv_hazard_instr_stream_8
                  la           sp, region_0+1979 #start riscv_load_store_rand_instr_stream_9
                  lb           a3, -45(sp)
                  lb           zero, -165(sp)
                  remu         s0, s11, s3
                  or           a2, t0, s5
                  and          a0, a3, zero
                  andi         s8, sp, 1310
                  mulhsu       tp, s0, s1
                  ld           s7, -3(sp)
                  sub          zero, a1, s10
                  c.xor        s0, a2
                  remu         a2, s8, s2
                  c.lui        s5, 30
                  nop
                  lui          ra, 994126
                  and          s11, a2, s8
                  c.or         s0, s1
                  sraiw        tp, s0, 17
                  lb           a1, -208(sp)
                  div          s1, s3, s9
                  auipc        s2, 359933
                  sd           s1, -147(sp)
                  sb           s7, -199(sp)
                  c.li         a0, 1
                  sb           t4, -228(sp)
                  mulhu        s0, a6, a5
                  and          ra, a0, s7
                  lw           a1, -51(sp)
                  lbu          s7, -191(sp)
                  subw         s8, s4, s7
                  c.slli       t4, 3
                  c.srli       a1, 13
                  c.and        a0, a5
                  remw         s3, t1, ra
                  sllw         t4, a4, t1
                  srliw        a2, s1, 26
                  srliw        t1, s3, 27
                  slliw        s5, t4, 20
                  sb           s7, -124(sp)
                  xori         a1, s0, 1624
                  c.and        a4, a1
                  lhu          tp, -33(sp) #end riscv_load_store_rand_instr_stream_9
                  la           a4, region_0+831 #start riscv_load_store_hazard_instr_stream_14
                  lhu          s11, -19(a4)
                  c.lui        a7, 1
                  slliw        t6, a4, 13
                  lhu          ra, 435(a4)
                  mulw         a7, t5, t6
                  lb           t5, 435(a4)
                  lh           tp, 435(a4)
                  lb           a1, 435(a4)
                  lh           t0, 435(a4)
                  lh           s1, 435(a4)
                  lh           t5, 435(a4)
                  lbu          s0, 435(a4)
                  mulhsu       a1, s6, s7
                  ld           zero, 249(a4)
                  lb           t4, 249(a4)
                  c.addi16sp   sp, -16
                  sltiu        s11, t5, 697
                  lw           gp, 249(a4)
                  sb           gp, 249(a4)
                  lh           s8, 249(a4)
                  sb           t2, 249(a4) #end riscv_load_store_hazard_instr_stream_14
                  la           s4, region_0+11 #start load_store_instr_stream_1
                  la           a4, region_0+1656 #start load_store_instr_stream_0
                  sb           s4, 127(s4)
                  sh           s10, -868(a4)
                  sb           ra, 139(s4)
                  sb           s11, -703(a4)
                  sh           s5, 11(s4)
                  sb           a1, -1423(a4)
                  lbu          t2, -402(a4)
                  lb           zero, 78(s4)
                  lbu          a2, -122(a4)
                  sh           s4, 209(s4) #end load_store_instr_stream_1
                  c.ld         a1, 72(a4)
                  lbu          s0, -1444(a4)
                  sw           a4, -488(a4)
                  sb           t2, -1307(a4)
                  lw           s11, -1520(a4) #end load_store_instr_stream_0
                  la           a3, region_0+761 #start load_store_instr_stream_1
                  lbu          gp, -64(a3)
                  la           s4, region_0+1413 #start load_store_instr_stream_2
                  lh           a6, -35(a3)
                  la           s3, region_0+1067 #start load_store_instr_stream_0
                  sb           s1, -52(a3)
                  sb           s4, 11(s3)
                  lb           s8, 6(s4)
                  sb           t3, 42(a3)
                  lb           t6, -27(a3)
                  lbu          s1, 8(s3)
                  lb           a7, -44(a3)
                  lb           ra, -18(s4)
                  lbu          s10, 21(a3)
                  lb           t4, -2(a3)
                  lb           tp, 0(s3)
                  lh           s7, 41(a3)
                  lb           s5, 29(s4)
                  sd           s0, 5(s3)
                  lw           s7, 7(a3) #end load_store_instr_stream_1
                  lbu          s6, 6(s3)
                  sh           a4, -27(s4)
                  lb           s0, 24(s4) #end load_store_instr_stream_2
                  sb           a1, 7(s3) #end load_store_instr_stream_0
                  la           sp, region_1+399 #start riscv_hazard_instr_stream_13
                  sb           zero, -109(sp)
                  sh           t4, -203(sp)
                  mulw         gp, t2, t2
                  lbu          t4, -244(sp)
                  c.addw       a1, a1
                  srlw         gp, zero, zero
                  lbu          zero, -244(sp)
                  c.and        a1, a1
                  rem          a1, s4, s4
                  xori         a1, s4, -248
                  lbu          zero, 97(sp)
                  sb           t2, 244(sp)
                  lh           a1, 121(sp)
                  or           t4, s4, s4
                  lb           t4, 132(sp)
                  slti         a1, zero, -724
                  c.addi       t4, -1
                  c.addw       a1, a1
                  sb           s4, -28(sp)
                  c.subw       a1, a1
                  lbu          a1, -40(sp)
                  lhu          a1, 175(sp)
                  sh           t4, 209(sp)
                  lbu          a1, 182(sp)
                  lb           zero, 118(sp)
                  lb           s4, 144(sp)
                  c.nop
                  lbu          zero, 104(sp)
                  slt          gp, a1, s4
                  sb           t2, 124(sp)
                  lb           gp, 208(sp)
                  lbu          t2, -10(sp)
                  addi         s4, gp, -142
                  sb           zero, 79(sp)
                  srl          t2, gp, t4
                  mul          a1, zero, a1
                  sh           zero, 151(sp)
                  slt          t2, t4, a1
                  lb           a1, 208(sp)
                  lbu          t2, -254(sp)
                  sltu         zero, t2, a1
                  lbu          t2, 138(sp) #end riscv_hazard_instr_stream_13
                  la           sp, region_0+1093 #start riscv_load_store_rand_instr_stream_3
                  addw         a2, s2, s3
                  nop
                  sw           s9, 31(sp)
                  lbu          t5, 6(sp)
                  lb           s4, 4(sp)
                  sh           s11, 3(sp)
                  divw         a2, t5, t5
                  slliw        s0, s9, 26
                  sb           a5, 21(sp)
                  srl          t6, a0, a5
                  lui          t0, 279767
                  lb           s10, 18(sp)
                  sb           t0, -36(sp)
                  c.addw       a3, a5
                  subw         s2, ra, gp
                  c.addi       a0, -1
                  srl          a0, a4, s2
                  c.li         s6, -1
                  sb           tp, -57(sp)
                  srliw        t4, t6, 8
                  div          a1, a2, a5
                  sh           a4, -51(sp)
                  sll          s7, a5, s11
                  c.add        a0, s3
                  lbu          t0, -16(sp)
                  auipc        t6, 404743
                  lbu          a0, -45(sp)
                  slli         t6, a5, 31
                  sb           s10, 48(sp)
                  remu         a0, s11, a0
                  andi         t6, gp, -1559
                  auipc        a3, 714745
                  lb           s11, 1(sp)
                  lbu          s2, -6(sp)
                  sh           s7, 3(sp)
                  lwu          s1, -45(sp)
                  mulhsu       s6, t1, tp
                  or           ra, t6, tp
                  sll          a6, tp, t1
                  addw         s3, s8, s7
                  mulh         s8, sp, t6
                  xor          s0, a5, a2
                  rem          t4, s3, s2
                  sb           t0, 28(sp)
                  lb           gp, -59(sp) #end riscv_load_store_rand_instr_stream_3
main_29:          jal          s8, 22f
0:                jal          s1, 7f
1:                c.j          12f
2:                c.j          15f
3:                c.j          21f
4:                jal          ra, 10f
5:                jal          ra, 14f
6:                jal          t1, 18f
7:                c.j          6b
8:                jal          ra, 2b
9:                jal          t1, 23f
10:               c.j          25f
11:               c.j          1b
12:               jal          t1, 16f
13:               jal          ra, 4b
14:               jal          a7, 13b
15:               jal          t1, 0b
16:               c.j          19f
17:               jal          ra, 9b
18:               c.j          17b
19:               c.j          8b
20:               c.j          3b
21:               c.j          5b
22:               jal          sp, 11b
23:               c.j          24f
24:               c.j          20b
25:               c.addw       s1, s1
                  la           t4, region_1+1151 #start riscv_hazard_instr_stream_4
                  div          s7, ra, s7
                  c.xor        s1, s1
                  lb           s11, -175(t4)
                  sb           s11, -894(t4)
                  c.xor        s1, s1
                  c.subw       s1, s1
                  div          s1, t2, s7
                  mulh         ra, s1, s1
                  lb           t2, 723(t4)
                  lb           s7, -177(t4)
                  sb           s7, -109(t4)
                  sb           t2, 550(t4)
                  c.addw       s1, s1
                  c.slli       s3, 28
                  lb           s1, -848(t4)
                  c.andi       s1, -1
                  lbu          s11, 548(t4)
                  lb           s11, -56(t4)
                  sb           t2, -828(t4)
                  nop
                  lhu          s1, -865(t4)
                  c.nop
                  lb           s3, -22(t4)
                  lbu          t2, -562(t4)
                  sd           s11, 729(t4)
                  sb           s11, 86(t4)
                  sb           s1, -905(t4) #end riscv_hazard_instr_stream_4
                  la           s5, amo_0+0 #start riscv_amo_instr_stream_1
                  c.lui        a1, 30
                  amoadd.w.aq   t6, t3, (s5)
                  remw         zero, s7, zero
                  amoadd.d      s6, a3, (s5)
                  amominu.d.aq  t6, t1, (s5)
                  slt          s11, t5, ra
                  amoadd.w      t5, t1, (s5)
                  amoand.w      s10, s11, (s5)
                  amoadd.w      ra, a3, (s5)
                  amoand.w      s8, gp, (s5)
                  sub          a7, sp, t6
                  amoxor.d.aq   t2, a6, (s5) #end riscv_amo_instr_stream_1
                  la           s5, region_1+1097 #start load_store_instr_stream_1
                  la           a4, region_1+1182 #start load_store_instr_stream_3
                  la           tp, region_1+1862 #start load_store_instr_stream_2
                  la           a3, region_1+1378 #start load_store_instr_stream_4
                  lb           a0, -10(s5)
                  lb           s3, -11(tp)
                  lb           t5, 33(a3)
                  la           gp, region_1+276 #start load_store_instr_stream_0
                  lbu          s1, 41(gp)
                  lb           t4, 113(gp)
                  lhu          a1, 54(a4)
                  sh           a7, 10(a4)
                  lbu          s6, -3(tp)
                  sb           a2, 16(s5)
                  lhu          s0, -250(gp)
                  lbu          s1, 4(s5)
                  sb           a5, 5(s5)
                  lb           s7, 39(a3)
                  sb           t4, -29(a4)
                  lb           t1, -14(s5)
                  lb           s2, -49(a4)
                  sb           s6, -151(gp)
                  sb           a7, 35(a3)
                  sb           a2, -35(a4)
                  lbu          ra, -34(a3)
                  lb           a6, -16(s5)
                  lb           t6, 23(a3)
                  lb           s10, 1(tp)
                  lb           t0, 56(a3)
                  sb           t0, -53(a4)
                  lwu          a7, 212(gp)
                  lbu          a1, -1(tp)
                  lbu          s2, -41(a3)
                  lbu          s0, -39(a4)
                  lbu          t0, -2(s5)
                  lb           t5, -37(a3)
                  sh           s0, -58(a4) #end load_store_instr_stream_3
                  sb           a5, -7(tp) #end load_store_instr_stream_2
                  lbu          a0, -2(s5) #end load_store_instr_stream_1
                  lhu          s8, -36(a3) #end load_store_instr_stream_4
                  sw           t5, -216(gp) #end load_store_instr_stream_0
main_44:          jal          s8, 9f
0:                jal          a3, 18f
1:                jal          t0, 17f
2:                jal          ra, 23f
3:                c.j          5f
4:                jal          ra, 13f
5:                jal          t1, 4b
6:                c.j          16f
7:                c.j          22f
8:                c.j          25f
9:                jal          ra, 26f
10:               c.j          7b
11:               c.j          19f
12:               c.j          28f
13:               jal          ra, 11b
14:               jal          s0, 2b
15:               jal          ra, 8b
16:               c.j          21f
17:               jal          ra, 24f
18:               jal          ra, 29f
19:               c.j          15b
20:               c.j          12b
21:               c.j          20b
22:               jal          ra, 1b
23:               jal          t1, 6b
24:               jal          ra, 0b
25:               c.j          30f
26:               c.j          27f
27:               c.j          10b
28:               jal          ra, 3b
29:               jal          ra, 14b
30:               mul          t6, t5, a2
                  la           s11, region_1+75 #start load_store_instr_stream_1
                  la           s10, region_0+1785 #start load_store_instr_stream_0
                  ld           a1, 117(s11)
                  sh           s3, 151(s10)
                  sb           s11, 19(s11)
                  lb           s2, -18(s10)
                  lh           t0, -199(s10)
                  lb           gp, 22(s11)
                  lbu          gp, -215(s10)
                  lh           t4, 191(s10)
                  lbu          s7, 204(s10)
                  lbu          a7, 82(s10)
                  lb           a4, 80(s11)
                  sb           a3, 43(s11)
                  sw           s4, 25(s11) #end load_store_instr_stream_1
                  sh           t4, -239(s10) #end load_store_instr_stream_0
main_43:          jal          s8, 15f
0:                jal          sp, 1f
1:                jal          ra, 3f
2:                jal          s0, 12f
3:                jal          t1, 6f
4:                jal          s4, 7f
5:                jal          ra, 10f
6:                jal          ra, 8f
7:                jal          ra, 14f
8:                c.j          11f
9:                c.j          13f
10:               c.j          0b
11:               jal          ra, 18f
12:               jal          t1, 17f
13:               jal          tp, 19f
14:               jal          ra, 9b
15:               jal          ra, 2b
16:               jal          ra, 4b
17:               jal          t1, 5b
18:               c.j          16b
19:               c.and        a2, a1
                  la           a4, amo_0+40 #start riscv_lr_sc_instr_stream_9
                  divuw        gp, a5, s10
                  auipc        s8, 411259
                  xor          sp, tp, a6
                  srl          s4, s0, t2
                  c.addi       s3, -1
                  srliw        s0, t2, 4
                  sraw         s6, s1, s3
                  c.slli       s1, 22
                  c.mv         t4, s8
                  lr.w          s11, (a4)
                  slti         a3, sp, 1065
                  c.add        t6, gp
                  c.addw       s1, a5
                  sc.d          t2, t2, (a4) #end riscv_lr_sc_instr_stream_9
                  la           sp, region_1+995 #start load_store_instr_stream_1
                  la           t6, region_1+1260 #start load_store_instr_stream_2
                  lbu          s2, 307(t6)
                  lhu          a0, 7(sp)
                  lhu          gp, 622(t6)
                  lhu          a0, -7(sp)
                  lb           s0, -593(t6)
                  la           s11, region_1+10 #start load_store_instr_stream_0
                  la           ra, region_1+248 #start load_store_instr_stream_3
                  sb           t0, -216(t6)
                  sb           s9, 449(ra)
                  lhu          s7, -768(t6)
                  sb           s4, 694(t6)
                  lh           s10, -214(t6)
                  sw           s10, 134(s11)
                  sb           s10, 1075(ra)
                  lh           tp, 9(sp)
                  lbu          s10, 695(t6)
                  lh           a2, 778(ra)
                  lh           a4, -822(t6)
                  lb           gp, 6(sp)
                  sh           s1, 1(sp)
                  lbu          s8, 19(ra)
                  lbu          a6, 978(ra)
                  lw           s3, -4(ra)
                  sd           s10, 70(s11)
                  lb           s0, 842(ra)
                  lh           t2, 658(t6) #end load_store_instr_stream_2
                  sb           tp, 14(sp)
                  sw           a1, -11(sp)
                  sb           s4, -4(sp) #end load_store_instr_stream_1
                  lb           t2, 98(s11)
                  lb           zero, 234(s11)
                  sb           t3, 835(ra)
                  lbu          s0, 1399(ra) #end load_store_instr_stream_3
                  sh           t5, 4(s11) #end load_store_instr_stream_0
                  la           a7, amo_0+24 #start riscv_lr_sc_instr_stream_1
                  sraw         gp, s5, ra
                  sll          gp, t3, t3
                  slliw        s3, t0, 0
                  c.mv         a1, ra
                  lui          t5, 264179
                  lr.d.aq       a2, (a7)
                  sc.w.aq       tp, s2, (a7) #end riscv_lr_sc_instr_stream_1
                  la           sp, region_1+262 #start riscv_load_store_hazard_instr_stream_6
                  lb           s5, 5(sp)
                  mulhu        s11, s0, a6
                  sb           sp, 5(sp)
                  srli         zero, s11, 45
                  c.andi       a1, 22
                  lbu          a0, 5(sp)
                  sb           t6, 5(sp)
                  sub          s4, t4, tp
                  lbu          a0, 5(sp)
                  lbu          gp, 5(sp)
                  lbu          s0, 5(sp)
                  lbu          s3, 5(sp)
                  sb           a6, 5(sp)
                  lbu          t4, 5(sp)
                  sb           tp, 5(sp)
                  c.addi       t6, 11
                  lb           s1, 5(sp)
                  lb           a3, 5(sp)
                  sb           t5, 5(sp) #end riscv_load_store_hazard_instr_stream_6
                  la           t5, amo_0+16 #start riscv_lr_sc_instr_stream_4
                  sltu         a7, sp, t0
                  sra          a6, a3, a3
                  c.subw       s1, a1
                  sltu         t2, a7, zero
                  lr.d          a6, (t5)
                  andi         s2, sp, 1127
                  addw         s0, s1, t2
                  xor          s0, s5, a1
                  sc.w.aq       s3, s0, (t5) #end riscv_lr_sc_instr_stream_4
                  la           sp, region_0+741 #start riscv_hazard_instr_stream_9
                  lbu          t2, -2(sp)
                  mul          a0, t0, t0
                  c.srli       s0, 15
                  sltu         s10, t2, s7
                  lh           t2, -7(sp)
                  divu         a0, s7, t0
                  c.xor        s0, a0
                  sll          s0, a0, s10
                  c.addw       s0, s0
                  lbu          s10, -16(sp)
                  sb           s0, -5(sp)
                  ld           a0, 11(sp)
                  sh           a0, 3(sp)
                  c.sub        a0, a0
                  sh           a0, -9(sp)
                  lbu          t0, -8(sp)
                  c.addi       t0, -1
                  and          a0, t0, s0
                  lbu          s7, -2(sp)
                  lhu          s10, -7(sp)
                  lw           t0, 15(sp)
                  or           a0, s10, t0
                  sd           a0, 11(sp)
                  remw         a0, a0, t0
                  xori         s0, t0, -196
                  lhu          s10, 15(sp)
                  sh           s10, 7(sp)
                  sh           s7, 3(sp)
                  lb           a0, -14(sp)
                  lbu          t0, 12(sp)
                  c.srli       s0, 26
                  sb           s0, -8(sp)
                  sb           s7, 0(sp)
                  sd           t2, -13(sp)
                  sb           s0, 15(sp)
                  c.sub        s0, s0
                  mulh         a0, s0, t0
                  sra          s10, s0, s10
                  lb           s7, -9(sp) #end riscv_hazard_instr_stream_9
                  la           ra, region_0+164 #start riscv_load_store_hazard_instr_stream_15
                  lbu          gp, -103(ra)
                  sb           s8, 147(ra)
                  lbu          s2, 120(ra)
                  sb           t2, -89(ra)
                  mul          t5, s6, s8
                  sb           tp, 77(ra)
                  lh           s5, 120(ra)
                  lhu          t0, 16(ra)
                  sub          s3, t1, s5
                  lbu          t4, -75(ra)
                  lbu          a1, 182(ra)
                  sh           t4, 166(ra)
                  lhu          s11, 248(ra)
                  c.lui        a1, 13
                  sw           a1, 132(ra)
                  lb           s1, -41(ra)
                  sb           s8, 242(ra)
                  lb           s4, -12(ra)
                  divu         t0, a3, zero
                  lhu          zero, -34(ra)
                  lh           t1, -138(ra)
                  lb           tp, 186(ra) #end riscv_load_store_hazard_instr_stream_15
                  la           gp, region_0+1806 #start load_store_instr_stream_1
                  la           a2, region_0+166 #start load_store_instr_stream_0
                  lh           s0, -10(a2)
                  lb           s3, -9(gp)
                  sb           a1, -55(gp)
                  sb           s6, -15(a2)
                  lb           a4, 7(gp)
                  sh           s4, 34(gp)
                  lb           s11, 29(gp)
                  sb           a2, 3(a2)
                  lw           sp, -18(gp)
                  lw           t1, -14(gp)
                  sb           t6, -2(a2)
                  lbu          s1, -1(a2)
                  sb           a1, 64(gp) #end load_store_instr_stream_1
                  lh           a4, 14(a2) #end load_store_instr_stream_0
                  la           s8, region_1+1132 #start load_store_instr_stream_1
                  la           s5, region_1+1758 #start load_store_instr_stream_2
                  la           tp, region_1+1937 #start load_store_instr_stream_0
                  lb           s11, 3(s5)
                  lb           zero, -59(s8)
                  lbu          a6, -14(s5)
                  sh           s7, -711(tp)
                  lb           a1, 52(s8)
                  lbu          t4, 9(s5)
                  lb           s4, 2(s8)
                  lb           s1, -1586(tp)
                  sb           gp, -1(s8)
                  sb           zero, 23(s8)
                  lb           s10, -757(tp)
                  sb           s10, 10(s5)
                  sb           ra, -1(s8)
                  lbu          s1, 54(s8)
                  sb           t5, 18(s8)
                  sb           tp, 3(s5)
                  lbu          ra, 9(s5)
                  lbu          t2, -696(tp)
                  sh           s8, 13(tp)
                  sb           sp, 15(s5)
                  sb           s1, -21(s8) #end load_store_instr_stream_1
                  sw           a7, 14(s5)
                  sw           s11, -1845(tp)
                  lh           a2, -1931(tp)
                  lbu          t4, -15(s5) #end load_store_instr_stream_2
                  sw           t1, -1325(tp) #end load_store_instr_stream_0
main_42:          jal          s8, 16f
0:                c.j          3f
1:                jal          ra, 15f
2:                c.j          4f
3:                c.j          14f
4:                c.j          6f
5:                jal          s7, 11f
6:                c.j          10f
7:                jal          s11, 8f
8:                c.j          17f
9:                c.j          0b
10:               c.j          7b
11:               jal          ra, 13f
12:               jal          ra, 1b
13:               jal          a1, 9b
14:               jal          gp, 12b
15:               jal          tp, 2b
16:               jal          t1, 5b
17:               div          gp, zero, s6
                  la           t0, region_0+1364 #start load_store_instr_stream_1
                  la           s3, region_1+1241 #start load_store_instr_stream_0
                  lbu          s1, -24(t0)
                  lh           s7, 26(t0)
                  sh           s11, -563(s3)
                  sw           sp, 8(t0)
                  sb           t2, -740(s3)
                  lbu          t1, -613(s3)
                  sh           s6, -799(s3)
                  lbu          s6, -19(t0)
                  lh           zero, -475(s3)
                  lw           a1, 8(t0)
                  sb           s11, -450(s3)
                  lb           a7, 305(s3)
                  lb           t4, 715(s3)
                  lbu          t5, -52(t0)
                  ld           t1, -41(s3)
                  sb           a3, -15(t0)
                  lh           a1, 46(t0) #end load_store_instr_stream_1
                  lbu          t5, -395(s3) #end load_store_instr_stream_0
                  la           t2, region_1+954 #start load_store_instr_stream_0
                  lb           a1, 7(t2)
                  lbu          s5, -6(t2)
                  la           s8, region_1+1005 #start load_store_instr_stream_1
                  lb           sp, -386(s8)
                  lb           s5, 404(s8)
                  lbu          gp, 8(t2)
                  lh           s3, -511(s8)
                  lbu          sp, -1(t2)
                  lb           s10, 16(t2)
                  sb           s6, 9(t2)
                  lw           t1, -313(s8)
                  lh           sp, 567(s8)
                  sb           s8, -376(s8)
                  lh           s2, -10(t2)
                  lb           t4, 883(s8)
                  lbu          gp, -12(t2)
                  lbu          s10, 450(s8) #end load_store_instr_stream_1
                  lhu          a6, 4(t2) #end load_store_instr_stream_0
                  la           s3, region_0+1857 #start load_store_instr_stream_1
                  sb           s2, -15(s3)
                  lb           a1, -12(s3)
                  la           a6, region_1+319 #start load_store_instr_stream_0
                  lb           a3, 12(s3)
                  lbu          s7, 1634(a6)
                  lbu          a4, 1442(a6)
                  sb           s7, 322(a6)
                  sb           a7, 1294(a6)
                  lbu          s6, 13(s3)
                  sb           a4, -186(a6)
                  lbu          a3, 893(a6)
                  lb           a2, 14(s3)
                  lhu          s8, 13(s3)
                  lb           a7, 290(a6)
                  lbu          t0, 414(a6)
                  lbu          s6, -14(s3) #end load_store_instr_stream_1
                  lb           s4, 1146(a6) #end load_store_instr_stream_0
                  la           sp, region_0+383 #start riscv_load_store_rand_instr_stream_4
                  srai         a1, s6, 2
                  lbu          t4, -42(sp)
                  sltu         a7, s1, t0
                  sb           t5, -114(sp)
                  c.li         tp, -1
                  mulhu        s11, a2, a3
                  sb           s5, 906(sp)
                  lbu          s0, 862(sp)
                  divuw        a0, s3, s9
                  sb           a6, 784(sp)
                  c.subw       s0, a2
                  sb           a3, 1294(sp)
                  lb           t6, 534(sp)
                  lh           ra, -167(sp)
                  and          tp, a3, s0
                  c.lui        t6, 22
                  xor          s2, t3, a5
                  lh           a0, 495(sp)
                  lhu          ra, 795(sp)
                  lw           t5, 1481(sp)
                  lb           gp, 1500(sp)
                  addi         t2, gp, 1064
                  c.add        t4, a1
                  lbu          a0, -126(sp)
                  c.slli       t1, 7
                  c.srli       a2, 19
                  mulhsu       t6, t3, t5
                  rem          a0, ra, t0
                  sh           a6, 1197(sp)
                  add          a3, ra, ra
                  sub          s10, a7, s6
                  mulhu        a4, a6, t4
                  mulw         t0, zero, s5
                  xori         t5, s5, 616
                  lhu          zero, 263(sp)
                  lhu          a4, 1571(sp)
                  div          s5, t2, a5
                  lb           s2, 404(sp)
                  lb           s11, 1284(sp)
                  lbu          ra, 1370(sp)
                  lb           t1, 731(sp)
                  lhu          a3, 1539(sp)
                  sll          s8, a7, a5
                  c.srai       s1, 25
                  lh           a6, -181(sp)
                  lbu          s8, 1589(sp)
                  sh           a0, 1075(sp)
                  lbu          s4, 1398(sp)
                  lb           tp, 1090(sp) #end riscv_load_store_rand_instr_stream_4
                  la           a6, region_0+793 #start load_store_instr_stream_0
                  la           s11, region_1+1908 #start load_store_instr_stream_1
                  lwu          tp, 55(a6)
                  lhu          sp, -386(s11)
                  sw           sp, 11(a6)
                  sb           s9, -321(s11)
                  lh           s2, 57(a6)
                  lhu          a1, -788(s11)
                  lbu          ra, -1601(s11)
                  sh           t3, 25(a6)
                  lhu          s6, -1346(s11)
                  lbu          a7, -43(a6)
                  lb           s5, 6(a6)
                  lw           a1, -1904(s11)
                  lbu          t1, -60(a6)
                  sw           s7, -928(s11) #end load_store_instr_stream_1
                  sb           tp, -1(a6) #end load_store_instr_stream_0
                  la           s10, region_0+1193 #start riscv_load_store_hazard_instr_stream_2
                  lbu          s0, 202(s10)
                  sb           a0, -130(s10)
                  c.li         s5, 22
                  addw         a1, s11, t0
                  auipc        ra, 968698
                  lbu          a2, -130(s10)
                  lhu          s1, -51(s10)
                  mulh         s7, s2, t3
                  lbu          gp, -51(s10)
                  lbu          s3, -51(s10)
                  divu         s0, zero, a5
                  c.addi4spn   a2, sp, 32
                  c.or         s0, a2
                  lbu          s0, -102(s10)
                  lbu          a3, -102(s10)
                  sb           s9, -102(s10)
                  lh           s2, 61(s10)
                  lbu          s5, 61(s10)
                  sb           s4, 61(s10)
                  lhu          t2, 61(s10)
                  sb           s8, 171(s10)
                  sb           t0, 171(s10)
                  lbu          a4, 171(s10) #end riscv_load_store_hazard_instr_stream_2
                  la           t5, amo_0+48 #start riscv_amo_instr_stream_11
                  la           s7, amo_0+32
                  c.li         a0, -1
                  c.srli       a3, 7
                  amoswap.w.rl  s8, s7, (t5)
                  amomaxu.d     a1, s5, (s7)
                  srlw         a1, s11, a5
                  amoxor.w.aq   s3, s1, (s7) #end riscv_amo_instr_stream_11
                  la           s4, region_1+1839 #start riscv_load_store_rand_instr_stream_12
                  lb           t4, -22(s4)
                  lw           zero, 53(s4)
                  sub          s3, a7, s6
                  c.or         a2, s1
                  lw           ra, 13(s4)
                  c.addiw      s8, -1
                  lh           s2, -57(s4)
                  c.add        s10, ra
                  lbu          s10, -46(s4)
                  mulhu        s5, s5, t1
                  c.and        s0, s1
                  lhu          s6, -13(s4)
                  c.add        s10, s2
                  c.add        tp, t6
                  auipc        tp, 1032903
                  c.addi       ra, -1
                  sb           s3, -58(s4)
                  mulw         s6, zero, a0
                  sltiu        tp, s6, -1483
                  lbu          t2, -20(s4)
                  sb           s9, 0(s4)
                  lui          s11, 888637
                  sb           sp, 28(s4)
                  lbu          a0, 36(s4)
                  sraw         t1, sp, a2
                  slli         t6, a3, 33
                  lbu          gp, 28(s4)
                  lbu          t0, -5(s4)
                  lb           s7, 42(s4)
                  c.mv         s10, sp
                  c.sub        a4, a1
                  lbu          ra, 29(s4)
                  lbu          s10, -54(s4)
                  andi         zero, s6, -1339
                  lbu          t2, -18(s4)
                  sb           s10, 46(s4)
                  c.mv         s2, gp
                  lhu          ra, -59(s4) #end riscv_load_store_rand_instr_stream_12
                  la           a2, region_0+13 #start load_store_instr_stream_2
                  la           t5, region_0+605 #start load_store_instr_stream_1
                  lbu          a7, 5(a2)
                  la           a0, region_0+1980 #start load_store_instr_stream_0
                  la           a3, region_0+872 #start load_store_instr_stream_4
                  la           s10, region_0+429 #start load_store_instr_stream_3
                  sb           t1, -11(a0)
                  sb           t6, -104(t5)
                  lb           s1, -238(s10)
                  sw           a1, -4(a0)
                  sb           s6, 24(a2)
                  lhu          a4, 1343(t5)
                  lb           s3, 13(a0)
                  lb           s1, 81(s10)
                  lbu          zero, -71(t5)
                  lh           a7, 743(t5)
                  lb           t0, -13(a0)
                  lbu          t2, -152(s10)
                  sb           a4, 5(a0)
                  lbu          t0, 13(a3)
                  sb           a6, -7(a0)
                  sb           a7, 16(a2)
                  lb           sp, 383(t5)
                  sw           t1, 8(a0)
                  lb           t0, 39(a2)
                  sb           a0, 164(t5)
                  lbu          s7, -200(s10)
                  sb           zero, 9(a3)
                  lwu          a4, -8(a3)
                  lbu          t2, -4(a0)
                  lb           t1, 5(a3)
                  lbu          s1, -204(s10) #end load_store_instr_stream_3
                  sb           a2, 33(a2)
                  sb           ra, -11(a0)
                  lb           gp, -9(a3)
                  lb           t2, 7(a2) #end load_store_instr_stream_2
                  sb           s8, -370(t5) #end load_store_instr_stream_1
                  sb           t5, -15(a3) #end load_store_instr_stream_4
                  lbu          s5, 1(a0) #end load_store_instr_stream_0
main_39:          jal          s8, 25f
0:                jal          ra, 4f
1:                c.j          18f
2:                c.j          5f
3:                jal          t1, 24f
4:                jal          ra, 3b
5:                jal          s6, 9f
6:                c.j          28f
7:                c.j          10f
8:                c.j          26f
9:                c.j          17f
10:               jal          sp, 13f
11:               jal          s0, 21f
12:               c.j          15f
13:               c.j          16f
14:               c.j          11b
15:               c.j          8b
16:               jal          ra, 6b
17:               jal          t2, 19f
18:               jal          ra, 0b
19:               c.j          29f
20:               c.j          12b
21:               c.j          7b
22:               jal          s7, 20b
23:               jal          ra, 30f
24:               c.j          14b
25:               jal          ra, 27f
26:               c.j          23b
27:               c.j          1b
28:               c.j          2b
29:               c.j          22b
30:               sraiw        s6, t4, 30
                  la           s4, region_0+672 #start riscv_load_store_rand_instr_stream_15
                  c.addi       t2, -1
                  or           s8, a1, s0
                  lh           a7, 6(s4)
                  sb           t3, -11(s4)
                  lhu          zero, 14(s4)
                  sh           a4, 2(s4)
                  divu         s2, s4, a0
                  srlw         gp, s1, s7
                  sltu         ra, zero, a4
                  srliw        s5, tp, 14
                  lbu          t1, -5(s4)
                  lb           t4, -3(s4)
                  srlw         a4, t1, a4
                  divw         a3, a0, s5
                  c.addw       s0, s0
                  ori          a0, s7, -396
                  subw         t5, zero, a3
                  sb           s8, -11(s4)
                  lb           s3, 6(s4)
                  sh           t0, 4(s4)
                  slli         t2, t2, 16
                  sw           a5, -8(s4)
                  lbu          zero, -11(s4)
                  lhu          a7, 10(s4)
                  c.addi4spn   s0, sp, 288
                  lbu          zero, 13(s4)
                  lbu          t4, 1(s4)
                  lb           zero, 7(s4)
                  srliw        t5, t6, 28
                  div          t0, s11, tp
                  sb           s8, 10(s4)
                  slt          zero, s8, s6
                  sh           t0, -4(s4)
                  rem          a3, t6, s7
                  remuw        a3, s7, t1
                  auipc        tp, 279664
                  lbu          a2, 3(s4)
                  mulhu        a6, a5, gp
                  c.add        s0, sp
                  c.addiw      a2, 30
                  lhu          a7, 10(s4)
                  divu         a0, a4, a3
                  divu         s2, a7, t5
                  slt          s10, a0, s7
                  lbu          t1, -7(s4)
                  sw           a5, -4(s4)
                  c.xor        s1, a2
                  lh           s10, 14(s4)
                  xor          s2, a2, s9
                  lbu          s5, 15(s4) #end riscv_load_store_rand_instr_stream_15
                  la           s8, region_1+531 #start load_store_instr_stream_1
                  la           t4, region_0+1897 #start load_store_instr_stream_0
                  sb           a7, -54(t4)
                  sb           ra, 12(t4)
                  lbu          a6, 42(s8)
                  ld           ra, 71(t4)
                  lbu          a2, -45(s8)
                  lb           a0, 30(s8)
                  lh           a1, 35(t4)
                  lh           zero, 51(s8)
                  sw           t5, 37(s8)
                  lbu          zero, -20(t4)
                  sb           sp, -33(s8) #end load_store_instr_stream_1
                  lb           s2, 56(t4) #end load_store_instr_stream_0
                  la           a7, region_1+213 #start load_store_instr_stream_0
                  la           t6, region_1+1766 #start load_store_instr_stream_1
                  la           s4, region_1+827 #start load_store_instr_stream_2
                  sb           s2, -31(t6)
                  lbu          s7, 15(s4)
                  lw           t2, 55(a7)
                  sb           ra, 5(s4)
                  lb           t5, -41(t6)
                  sw           zero, 43(a7)
                  sh           zero, -5(s4)
                  lb           s2, -40(t6)
                  lbu          t0, -28(a7)
                  lbu          gp, -23(t6)
                  sb           s2, -8(s4)
                  sb           a5, 2(s4)
                  sh           t1, -1(s4)
                  lbu          a6, 6(t6)
                  lb           a1, 50(a7)
                  lb           a0, 23(a7)
                  lbu          a0, 6(a7)
                  lb           s5, 2(s4)
                  lbu          s7, 21(a7)
                  lb           t0, 14(a7)
                  lbu          a1, -1(s4)
                  lbu          t4, -37(t6) #end load_store_instr_stream_1
                  lbu          a0, 7(s4)
                  lb           a6, -48(a7)
                  sb           t4, 12(s4) #end load_store_instr_stream_2
                  lb           zero, -22(a7) #end load_store_instr_stream_0
                  la           s0, region_0+1817 #start riscv_load_store_hazard_instr_stream_11
                  sb           s9, -38(s0)
                  lb           a3, -38(s0)
                  sb           s1, -38(s0)
                  lb           a0, -38(s0)
                  lb           a3, -38(s0)
                  sb           s7, -38(s0)
                  c.sub        a2, s1
                  div          s8, s5, t4
                  sb           a3, -38(s0)
                  lbu          a4, -38(s0)
                  lb           a0, -38(s0)
                  sltu         a3, t0, s9
                  lbu          a1, -38(s0)
                  sb           t6, -38(s0)
                  sb           s1, -38(s0)
                  c.slli       a3, 1
                  lbu          a4, -38(s0)
                  lbu          a1, -38(s0) #end riscv_load_store_hazard_instr_stream_11
                  la           tp, amo_0+8 #start riscv_amo_instr_stream_3
                  la           s8, amo_0+32
                  la           a7, amo_0+56
                  la           t6, amo_0+16
                  amominu.d     s6, a7, (tp)
                  amomaxu.d     sp, s10, (tp)
                  amomax.w.rl   a2, s11, (t6)
                  amomax.w.rl   gp, sp, (a7)
                  amoswap.w     t2, s11, (s8)
                  amoadd.d      ra, a4, (s8)
                  amoor.w.rl    a3, s9, (a7)
                  amomaxu.d.aq  sp, s4, (a7)
                  addi         t4, s11, 601
                  amoor.w.aq    s10, t5, (tp) #end riscv_amo_instr_stream_3
                  la           a7, region_1+1463 #start load_store_instr_stream_1
                  sb           a4, 10(a7)
                  la           s4, region_1+1407 #start load_store_instr_stream_0
                  sb           tp, 2(s4)
                  lb           t2, -13(a7)
                  lhu          t1, 7(s4)
                  lb           s3, 2(a7)
                  lh           t1, 11(s4)
                  lb           s7, 5(a7)
                  lbu          gp, -11(s4)
                  lbu          t1, -13(s4)
                  sh           a1, 13(s4)
                  sh           s5, 13(a7)
                  lhu          t5, -11(a7) #end load_store_instr_stream_1
                  sb           a2, -10(s4)
                  sb           tp, -10(s4) #end load_store_instr_stream_0
                  la           gp, region_1+289 #start load_store_instr_stream_1
                  la           t1, region_0+1705 #start load_store_instr_stream_0
                  lb           a0, 232(t1)
                  lh           s6, -41(gp)
                  sb           a6, 82(t1)
                  lh           zero, -27(gp)
                  lbu          s8, 50(t1)
                  sh           zero, -55(gp)
                  lbu          t5, 94(t1)
                  lw           t5, 7(gp)
                  lb           tp, 5(gp)
                  lb           t2, -8(gp)
                  lb           s0, 219(t1)
                  sd           a0, -1(gp) #end load_store_instr_stream_1
                  lbu          s6, -110(t1) #end load_store_instr_stream_0
                  la           t5, region_0+1060 #start riscv_load_store_rand_instr_stream_5
                  sb           t4, -39(t5)
                  sllw         s8, s0, ra
                  lbu          a4, -92(t5)
                  lh           tp, 232(t5)
                  c.addiw      s5, 4
                  addw         t0, s5, a1
                  mulh         t0, zero, sp
                  lbu          a0, -227(t5)
                  lbu          zero, -147(t5)
                  c.li         t4, 20
                  sraw         a0, s7, t0
                  sb           sp, 247(t5)
                  addiw        a2, t1, -1793
                  lbu          a3, 209(t5)
                  lb           a2, -10(t5)
                  sb           s0, 219(t5)
                  sltu         t0, s11, s4
                  rem          t6, sp, s5
                  divu         s10, s11, s6
                  auipc        s7, 395015
                  lb           s3, -237(t5)
                  sb           s3, 134(t5) #end riscv_load_store_rand_instr_stream_5
                  la           a1, amo_0+16 #start riscv_amo_instr_stream_2
                  la           s6, amo_0+48
                  la           sp, amo_0+32
                  la           s11, amo_0+56
                  amoor.d       t2, t3, (s6)
                  amomin.w.aq   s8, s2, (s11)
                  amoand.d.aq   a6, t5, (s6)
                  amoxor.d.aq   a2, a3, (s6)
                  amoxor.w.aq   a0, t6, (s6)
                  amoand.d.aq   s8, tp, (a1) #end riscv_amo_instr_stream_2
                  la           s0, region_0+1806 #start riscv_load_store_rand_instr_stream_7
                  lbu          s5, -109(s0)
                  lbu          s11, -228(s0)
                  lw           s2, -182(s0)
                  c.addi4spn   a4, sp, 240
                  div          a3, a2, a3
                  srli         a6, a2, 41
                  lhu          t2, 188(s0)
                  lbu          sp, 25(s0)
                  sb           a6, 64(s0)
                  lb           sp, 141(s0)
                  c.lui        gp, 2
                  c.xor        s1, a3
                  lw           t4, 54(s0)
                  xori         a6, s5, -1619
                  lbu          t0, -245(s0)
                  sub          s5, t2, s2
                  sb           t0, 89(s0)
                  lbu          a7, 126(s0)
                  divu         s8, zero, t3
                  lb           sp, 0(s0)
                  sb           s9, -104(s0)
                  rem          sp, s2, s10
                  sb           zero, -19(s0)
                  lui          t1, 747820
                  nop
                  srliw        t6, a1, 20
                  lb           t1, 190(s0)
                  sra          s10, a5, s11
                  lh           a2, -102(s0) #end riscv_load_store_rand_instr_stream_7
                  la           t2, region_0+836 #start load_store_instr_stream_1
                  lbu          a0, 127(t2)
                  la           s1, region_1+1369 #start load_store_instr_stream_0
                  sb           t1, 10(s1)
                  lb           s8, 59(s1)
                  lb           t4, 65(t2)
                  lwu          t1, 140(t2)
                  lbu          s6, 58(s1)
                  lbu          t5, 64(s1)
                  lb           t5, -22(s1)
                  sh           t5, 3(s1)
                  lbu          s6, -31(t2)
                  sb           a5, 36(s1)
                  lb           s2, 125(t2) #end load_store_instr_stream_1
                  lbu          tp, 37(s1)
                  sw           s3, -29(s1) #end load_store_instr_stream_0
main_45:          jal          s8, 14f
0:                c.j          15f
1:                jal          ra, 6f
2:                c.j          18f
3:                c.j          12f
4:                jal          a6, 10f
5:                c.j          9f
6:                c.j          16f
7:                jal          ra, 17f
8:                c.j          3b
9:                c.j          19f
10:               jal          ra, 13f
11:               jal          a7, 7b
12:               jal          t6, 1b
13:               c.j          8b
14:               c.j          0b
15:               jal          t2, 11b
16:               jal          ra, 2b
17:               jal          t1, 4b
18:               jal          ra, 5b
19:               c.sub        a4, a4
                  la           sp, region_1+496 #start riscv_load_store_hazard_instr_stream_10
                  sb           a5, 59(sp)
                  add          s5, gp, a7
                  lb           a1, 59(sp)
                  sllw         tp, t2, s3
                  lbu          a3, 61(sp)
                  remu         gp, s6, t5
                  lb           a6, -33(sp)
                  sb           s11, -53(sp)
                  sb           t2, -53(sp)
                  sb           t2, -53(sp)
                  lbu          s10, -53(sp)
                  c.li         a7, -1
                  lhu          s8, -44(sp)
                  c.sdsp       zero, 0(sp)
                  lhu          s11, 6(sp)
                  sb           a0, 1(sp)
                  lbu          t6, 1(sp)
                  mulhsu       ra, gp, s4
                  c.add        a4, t1
                  sraw         s2, s5, s7
                  lb           gp, -7(sp) #end riscv_load_store_hazard_instr_stream_10
                  la           sp, region_0+1553 #start riscv_hazard_instr_stream_7
                  mul          a1, a4, a0
                  ori          a4, zero, 1488
                  c.addw       a4, a4
                  sub          zero, s7, a0
                  c.addi       a0, 9
                  lh           a4, -177(sp)
                  sb           a4, 124(sp)
                  sllw         zero, a6, a4
                  sb           a6, -86(sp)
                  subw         zero, a1, a0
                  sw           a4, -49(sp)
                  rem          a1, a6, zero
                  lbu          s7, 52(sp)
                  c.slli       a0, 20
                  c.sub        a0, a0
                  sb           zero, -114(sp)
                  lbu          a6, 242(sp)
                  subw         s7, s7, zero
                  ld           a0, -1(sp)
                  lb           s7, -188(sp)
                  lwu          a0, 95(sp)
                  sb           a4, -253(sp)
                  divw         a6, a0, a1
                  c.addw       a0, a4
                  sh           a4, -153(sp)
                  lb           a4, 130(sp)
                  lhu          s7, -81(sp)
                  sltu         a0, zero, zero
                  c.nop
                  lh           a6, 147(sp)
                  lb           a0, 180(sp)
                  mulhsu       a6, a0, a0
                  lhu          a1, 175(sp)
                  xori         a6, s7, 1413
                  addw         a1, zero, s7
                  sllw         a6, zero, a6
                  lw           a4, -153(sp)
                  lb           a6, -33(sp)
                  sh           a0, -223(sp)
                  lbu          a4, -50(sp)
                  addi         a1, a0, 2045
                  lh           s7, 253(sp)
                  rem          a0, s7, a6
                  lbu          a1, -221(sp)
                  c.lui        a1, 1
                  sh           a4, 219(sp)
                  nop
                  divw         a1, a1, a4
                  sltu         a6, a4, a1
                  and          a6, a1, a4
                  sllw         zero, a4, a0
                  ld           a0, -233(sp)
                  lhu          a6, 215(sp) #end riscv_hazard_instr_stream_7
                  la           a7, region_1+146 #start riscv_load_store_rand_instr_stream_1
                  lbu          a2, 168(a7)
                  lbu          a2, 198(a7)
                  sh           s5, -122(a7)
                  divu         s5, a0, t3
                  auipc        s2, 968924
                  c.or         a1, a3
                  lb           a3, 228(a7)
                  sw           a6, 130(a7)
                  c.li         s11, -1
                  lb           s6, 197(a7)
                  c.addw       s1, a1
                  lb           a6, -55(a7)
                  lbu          t5, 5(a7)
                  sllw         t6, a4, t3
                  sb           s7, -90(a7)
                  lbu          t0, 23(a7)
                  srliw        ra, a7, 7
                  slti         t6, zero, -1298
                  lb           a1, -29(a7)
                  divu         t2, t5, s2
                  lw           t2, 126(a7)
                  sb           a0, 139(a7)
                  lw           s11, -50(a7)
                  lb           zero, 41(a7)
                  lb           zero, 121(a7)
                  lb           gp, 51(a7)
                  lbu          s8, 128(a7)
                  sb           a0, 77(a7)
                  sb           s4, -43(a7)
                  sh           t4, 42(a7)
                  sllw         gp, sp, t0
                  slliw        t4, s11, 22
                  divuw        tp, s1, s5
                  lh           gp, 2(a7)
                  sraw         s10, t1, a4
                  lbu          s5, -57(a7)
                  lbu          s8, 5(a7)
                  sb           a5, -17(a7)
                  lbu          s11, 105(a7)
                  srlw         tp, t2, t3
                  lwu          a3, 14(a7)
                  lb           sp, 24(a7)
                  lbu          t4, 59(a7) #end riscv_load_store_rand_instr_stream_1
                  la           s3, amo_0+56 #start riscv_amo_instr_stream_8
                  la           a4, amo_0+0
                  amomin.w      s0, s0, (a4)
                  rem          s7, sp, s5
                  amominu.w     s8, s5, (a4) #end riscv_amo_instr_stream_8
                  la           sp, region_1+1453 #start riscv_load_store_rand_instr_stream_16
                  srl          a2, s8, a2
                  mulhu        s10, s1, s11
                  lb           a3, -222(sp)
                  c.mv         gp, s9
                  lh           a4, -35(sp)
                  or           t5, a7, t5
                  sb           gp, -35(sp)
                  sraw         s5, a5, t4
                  lb           gp, 242(sp)
                  slti         a1, s4, 1975
                  sb           zero, -201(sp)
                  lui          t4, 692868
                  sb           a1, 94(sp)
                  mulhu        t1, t5, a6
                  srl          tp, s4, a6
                  lbu          s6, 49(sp)
                  lb           ra, -140(sp)
                  lh           t0, -255(sp)
                  lbu          a2, 202(sp)
                  sb           s3, -30(sp)
                  lb           t4, -243(sp)
                  sb           gp, -252(sp)
                  lbu          s1, 98(sp)
                  sw           t5, 55(sp)
                  lbu          t1, 0(sp)
                  c.subw       a2, s1
                  sb           s1, 132(sp)
                  lb           zero, 81(sp)
                  lb           s11, 41(sp)
                  sb           t2, -252(sp)
                  lb           a7, 41(sp)
                  sb           s5, 190(sp)
                  lb           t2, 146(sp)
                  lb           t5, -203(sp) #end riscv_load_store_rand_instr_stream_16
                  la           s6, region_1+1400 #start riscv_load_store_rand_instr_stream_10
                  lbu          s0, -50(s6)
                  c.or         s0, a1
                  mulhsu       s2, gp, t1
                  lhu          s11, -4(s6)
                  sb           a2, 61(s6)
                  lhu          s0, 58(s6)
                  andi         ra, a2, -832
                  sltu         s5, a4, t5
                  lb           t2, -5(s6)
                  lbu          t0, 53(s6)
                  slli         sp, a0, 38
                  lbu          gp, -58(s6)
                  c.andi       a3, 0
                  sb           s4, 39(s6)
                  srai         tp, s10, 4
                  sb           s3, -50(s6)
                  c.add        a1, a0
                  c.xor        a0, a5
                  lb           t1, -56(s6)
                  addi         t2, ra, 1583
                  mulh         a1, s9, a0
                  lbu          sp, -49(s6)
                  mulw         s8, a5, s2
                  lbu          a3, -33(s6)
                  lbu          s3, -21(s6)
                  sraw         s1, s3, t2
                  sb           t1, -57(s6)
                  lhu          t1, 60(s6)
                  c.andi       a1, -1
                  addw         a4, s1, t5
                  or           a3, a0, t0
                  c.addi4spn   a1, sp, 848
                  c.sub        a0, a4
                  ori          s11, s8, -1790
                  lb           a4, -62(s6)
                  sb           s11, -17(s6)
                  auipc        s5, 539744
                  c.nop
                  mulhu        gp, s8, tp
                  c.nop
                  addw         t1, a4, zero
                  lb           s8, 17(s6)
                  sb           s8, 4(s6)
                  lh           s11, -2(s6)
                  sb           a2, 61(s6)
                  sb           a4, 63(s6)
                  remw         s10, s8, s5
                  lh           s5, 56(s6) #end riscv_load_store_rand_instr_stream_10
                  la           sp, region_1+189 #start riscv_hazard_instr_stream_3
                  lbu          a3, 58(sp)
                  sb           t6, 4(sp)
                  sh           a1, -51(sp)
                  sraw         a1, zero, t6
                  lbu          zero, 28(sp)
                  c.add        t6, a1
                  srai         a1, a1, 49
                  c.sub        a1, a3
                  lh           a1, -33(sp)
                  lbu          ra, 48(sp)
                  lw           zero, -61(sp)
                  lb           gp, -53(sp)
                  or           gp, zero, zero
                  remuw        a1, gp, ra
                  sra          ra, ra, a1
                  c.lui        a1, 17
                  lbu          a3, 54(sp)
                  c.addw       a1, a3
                  lhu          a1, 61(sp)
                  sb           ra, -14(sp)
                  lb           ra, -7(sp)
                  sltiu        a1, gp, -1977
                  sh           t6, -47(sp)
                  lbu          gp, 54(sp)
                  lbu          ra, 12(sp) #end riscv_hazard_instr_stream_3
                  la           sp, region_0+558 #start riscv_load_store_rand_instr_stream_8
                  c.slli       a4, 17
                  sb           s6, -89(sp)
                  c.srli       a1, 4
                  lb           s4, -40(sp)
                  sh           t5, 202(sp)
                  lb           s11, -17(sp)
                  sltu         zero, a7, a1
                  sb           tp, 219(sp)
                  lb           a0, -250(sp)
                  lbu          t1, -223(sp)
                  sb           s5, -189(sp)
                  slli         s1, a0, 36
                  addiw        zero, t5, -1247
                  sw           a0, -230(sp)
                  lbu          s4, 156(sp)
                  mulw         s4, t6, a5
                  lbu          gp, 15(sp)
                  xori         a6, s10, -847
                  lb           gp, 65(sp)
                  lwu          a1, 74(sp)
                  sb           s10, -144(sp)
                  remw         s8, t6, gp
                  ld           tp, 74(sp)
                  lb           s8, -221(sp)
                  addiw        a2, a2, 645
                  lbu          a6, -106(sp)
                  xor          s1, a2, a6
                  sraiw        s0, ra, 28
                  lb           t4, -59(sp) #end riscv_load_store_rand_instr_stream_8
                  la           sp, region_0+844 #start load_store_instr_stream_1
                  la           a0, region_0+1245 #start load_store_instr_stream_3
                  la           s4, region_0+1168 #start load_store_instr_stream_2
                  lbu          s1, -213(s4)
                  c.swsp       t4, 24(sp)
                  la           gp, region_0+75 #start load_store_instr_stream_0
                  sb           s9, -55(gp)
                  lbu          s1, 0(a0)
                  lb           a4, 35(sp)
                  lb           s1, 4(a0)
                  lh           a3, 36(s4)
                  lb           tp, -11(s4)
                  lbu          s8, 19(sp)
                  sb           s5, 16(a0)
                  sb           sp, -58(sp)
                  lhu          ra, -1(a0)
                  sb           t6, 95(s4)
                  sb           s0, 120(gp)
                  lbu          s5, 7(s4)
                  lw           s0, 7(a0)
                  lb           s8, -16(a0)
                  sb           a5, -38(s4)
                  lb           s0, -14(sp)
                  sb           tp, 33(s4)
                  lh           zero, -150(s4)
                  lbu          t5, 5(a0)
                  lb           s2, 69(gp)
                  sb           t0, -57(sp)
                  lbu          s2, -113(s4)
                  sb           t1, 147(gp)
                  sw           t4, 15(a0)
                  lb           s2, -10(sp) #end load_store_instr_stream_1
                  lwu          zero, 0(s4) #end load_store_instr_stream_2
                  sb           s11, 10(a0)
                  lb           s8, -10(a0) #end load_store_instr_stream_3
                  sw           s5, -51(gp) #end load_store_instr_stream_0
                  la           gp, region_1+1637 #start load_store_instr_stream_1
                  la           a4, region_0+1699 #start load_store_instr_stream_0
                  sb           s11, -10(a4)
                  lb           s8, 6(gp)
                  sb           a3, -8(a4)
                  lbu          a2, 6(a4)
                  sb           a5, -11(gp)
                  lb           s0, 0(a4)
                  lw           a2, 7(gp)
                  lbu          a6, 2(a4)
                  sb           s3, -16(gp)
                  lb           zero, 11(gp)
                  lb           t5, -15(a4)
                  lbu          a6, 15(gp)
                  lbu          s6, 3(gp) #end load_store_instr_stream_1
                  lh           s3, -13(a4) #end load_store_instr_stream_0
                  la           sp, region_1+913 #start riscv_hazard_instr_stream_2
                  mulhsu       s11, s5, a1
                  c.nop
                  c.srli       a0, 12
                  lbu          s11, -42(sp)
                  lbu          s8, 61(sp)
                  c.add        s11, s11
                  sb           a1, -2(sp)
                  remu         s11, a1, s11
                  c.mv         tp, s11
                  sb           a1, 56(sp)
                  sb           tp, 18(sp)
                  rem          a0, a0, s11
                  lbu          a0, 54(sp)
                  sw           s5, -21(sp)
                  sb           s5, 25(sp)
                  divw         a1, s8, s5
                  sw           s11, 63(sp)
                  lh           a0, -27(sp)
                  c.mv         a1, s5
                  lhu          a0, -57(sp)
                  addiw        a1, a0, 247
                  lbu          s5, 6(sp)
                  sh           a0, 19(sp)
                  c.addw       a0, a0
                  c.or         a1, a0
                  lbu          s5, -49(sp)
                  c.addw       a1, a1
                  lui          s5, 277786
                  c.li         s11, 11
                  lb           a1, -64(sp)
                  lb           s8, 33(sp)
                  ori          tp, a1, 998
                  srai         s8, s8, 25
                  lbu          a1, 14(sp)
                  c.slli       s8, 3
                  sw           s8, 19(sp)
                  lh           s8, -43(sp)
                  lbu          tp, -34(sp)
                  c.andi       a0, -1
                  c.slli       s8, 31
                  lbu          a0, -12(sp)
                  ori          a1, a1, 1038
                  lb           a1, -27(sp) #end riscv_hazard_instr_stream_2
                  la           t6, region_1+1447 #start load_store_instr_stream_1
                  la           s10, region_1+1497 #start load_store_instr_stream_0
                  sb           s0, -15(s10)
                  sb           a3, 320(t6)
                  lb           a1, -1296(t6)
                  lh           a3, -15(s10)
                  lb           t4, -1007(t6)
                  lw           gp, -9(s10)
                  lb           a0, -550(t6)
                  lb           s3, -16(s10)
                  lw           t2, 11(s10)
                  lb           s8, -374(t6)
                  lbu          t2, 4(s10)
                  sb           a6, -526(t6)
                  sw           zero, 15(s10)
                  lh           a7, -11(s10)
                  lh           a2, -1025(t6) #end load_store_instr_stream_1
                  sb           s0, -13(s10) #end load_store_instr_stream_0
main_35:          jal          s8, 8f
0:                c.j          18f
1:                jal          ra, 2f
2:                jal          s7, 4f
3:                jal          s5, 12f
4:                jal          ra, 16f
5:                c.j          19f
6:                jal          t1, 5b
7:                jal          s6, 14f
8:                jal          ra, 0b
9:                c.j          22f
10:               c.j          11f
11:               c.j          13f
12:               jal          t1, 23f
13:               c.j          20f
14:               c.j          6b
15:               c.j          7b
16:               c.j          9b
17:               c.j          25f
18:               jal          t4, 1b
19:               jal          s6, 3b
20:               c.j          21f
21:               c.j          15b
22:               c.j          10b
23:               jal          t1, 24f
24:               jal          t0, 17b
25:               nop
                  la           sp, region_1+1499 #start riscv_hazard_instr_stream_1
                  lbu          a7, 16(sp)
                  lb           a6, -64(sp)
                  lbu          a7, 32(sp)
                  lw           t2, 29(sp)
                  lbu          a7, -28(sp)
                  c.mv         a3, s10
                  sb           a3, -34(sp)
                  lb           s1, -50(sp)
                  lb           a3, 32(sp)
                  lbu          s10, 7(sp)
                  lbu          t2, -60(sp)
                  addw         a6, a3, s10
                  xor          a7, s10, s10
                  sw           a6, 9(sp)
                  c.or         s1, a3
                  lbu          t2, -57(sp)
                  sb           a3, -58(sp)
                  c.and        s1, a3
                  lb           a7, 58(sp)
                  lbu          a6, 31(sp)
                  rem          t2, s1, t2
                  lb           a7, -48(sp)
                  lb           a3, -5(sp)
                  slliw        a6, a6, 11
                  lbu          a7, 27(sp)
                  remw         a6, t2, a7
                  rem          a6, a3, t2
                  divu         s1, a6, s1
                  sh           s10, -63(sp)
                  lbu          s10, 14(sp)
                  sh           a7, 39(sp)
                  c.srai       a3, 13
                  c.mv         s1, t2
                  c.srai       a3, 23
                  sraw         a7, a7, s1
                  sraiw        a7, a7, 29
                  sltiu        t2, a3, -6
                  lbu          a7, -44(sp)
                  lb           t2, 16(sp)
                  srli         a3, t2, 12
                  lhu          s1, -21(sp)
                  xori         a6, t2, -432
                  and          s10, a6, a3
                  rem          t2, s10, s10
                  lb           a3, -35(sp)
                  lbu          a3, 48(sp)
                  lbu          t2, -45(sp) #end riscv_hazard_instr_stream_1
                  la           s4, amo_0+0 #start riscv_amo_instr_stream_10
                  la           s10, amo_0+8
                  la           t6, amo_0+48
                  la           t5, amo_0+0
                  mulw         a2, zero, s9
                  c.addi4spn   a4, sp, 592
                  amoswap.d.rl  s1, a0, (t5)
                  amoand.d.rl   s1, t2, (t6)
                  c.sub        a0, s0
                  remuw        ra, zero, sp
                  amoand.d.rl   tp, a5, (t5)
                  amoswap.d.rl  a3, s6, (t6)
                  amoxor.w.aq   tp, s4, (s10)
                  amomaxu.d     a3, a3, (t5)
                  slliw        s7, s2, 3
                  c.andi       s1, 1
                  amomaxu.d.aq  zero, t2, (s10)
                  mul          s6, a7, t5
                  amomaxu.d.rl  t2, a7, (t5) #end riscv_amo_instr_stream_10
                  la           t1, amo_0+0 #start riscv_lr_sc_instr_stream_5
                  sll          tp, ra, a2
                  lr.w          s1, (t1)
                  andi         t6, a6, 1316
                  sc.w          s1, t4, (t1) #end riscv_lr_sc_instr_stream_5
                  la           s1, region_0+1831 #start riscv_hazard_instr_stream_5
                  sub          s11, zero, tp
                  lbu          tp, 16(s1)
                  sraw         s11, zero, s0
                  mulhsu       s0, a4, a4
                  c.srai       a4, 3
                  sllw         a4, s11, s0
                  c.sub        a4, a4
                  addw         a4, s11, a4
                  xori         tp, s11, 1134
                  srliw        a4, tp, 16
                  sb           s11, -3(s1)
                  or           t5, tp, zero
                  lbu          s11, 10(s1)
                  lui          s11, 615533
                  sb           zero, 5(s1)
                  sb           s11, 7(s1)
                  lwu          s11, -15(s1)
                  add          tp, zero, t5
                  mulw         a4, a4, zero
                  sh           a4, -11(s1)
                  add          zero, a4, s0
                  c.addi       a4, 25
                  sb           tp, -8(s1)
                  addi         zero, zero, -397
                  sb           t5, 8(s1)
                  c.or         a4, a4
                  c.or         a4, s0
                  c.mv         s0, s11
                  lbu          zero, -14(s1)
                  remw         s11, s0, zero
                  c.srli       s0, 16
                  lb           s0, -7(s1) #end riscv_hazard_instr_stream_5
main_41:          jal          s8, 21f
0:                jal          ra, 20f
1:                c.j          5f
2:                jal          t1, 3f
3:                c.j          9f
4:                c.j          12f
5:                jal          ra, 15f
6:                jal          sp, 13f
7:                c.j          6b
8:                c.j          7b
9:                jal          ra, 8b
10:               jal          ra, 1b
11:               jal          t1, 19f
12:               c.j          10b
13:               jal          s7, 4b
14:               c.j          18f
15:               jal          ra, 22f
16:               jal          ra, 0b
17:               c.j          14b
18:               c.j          11b
19:               jal          ra, 2b
20:               c.j          17b
21:               c.j          16b
22:               srlw         zero, s9, a4
                  la           a3, region_1+1278 #start riscv_hazard_instr_stream_15
                  sra          a6, a6, s2
                  sb           a7, 64(a3)
                  remuw        s3, s3, a6
                  lh           tp, -62(a3)
                  sub          a6, a7, s2
                  c.srli       s1, 5
                  lwu          s2, 42(a3)
                  sh           s1, 8(a3)
                  sltu         tp, s2, a6
                  slti         a7, s2, 348
                  sb           s3, 33(a3)
                  c.and        s1, s1
                  lbu          a6, 48(a3)
                  c.sub        s1, s1
                  mulhsu       a7, s2, s2
                  lb           s2, 16(a3)
                  c.srli       s1, 8
                  lb           a7, -40(a3)
                  sh           tp, -28(a3)
                  addiw        a6, s2, -1406
                  lb           s3, 47(a3)
                  andi         s2, tp, 171
                  sub          a7, a6, a7
                  lbu          s1, 3(a3)
                  lbu          a7, 59(a3)
                  lbu          s1, -62(a3)
                  c.addiw      s3, -1
                  lb           a7, -55(a3)
                  lb           s2, 30(a3)
                  remw         s2, a6, s3
                  lb           s1, 29(a3)
                  addi         s3, a7, -603
                  lhu          a7, 52(a3)
                  lbu          a7, 41(a3)
                  sb           a7, 26(a3)
                  auipc        tp, 820655
                  c.lui        s3, 24
                  lb           a6, 25(a3)
                  slti         tp, a7, 860
                  sb           s3, 57(a3)
                  addi         s1, s1, 345
                  sub          s1, a6, a7
                  divw         tp, tp, s3
                  c.sub        s1, s1
                  srliw        a6, a6, 15
                  c.addw       s1, s1
                  lbu          a7, -25(a3)
                  sb           tp, -19(a3)
                  c.add        a6, s1
                  srl          a6, a6, tp
                  lh           a7, 16(a3)
                  lbu          a6, 27(a3)
                  c.addi       a6, 28
                  lb           a6, 18(a3) #end riscv_hazard_instr_stream_15
                  la           t1, region_0+1200 #start load_store_instr_stream_1
                  sh           tp, 14(t1)
                  la           t5, region_0+1080 #start load_store_instr_stream_0
                  lh           tp, 2(t1)
                  la           a1, region_0+1858 #start load_store_instr_stream_2
                  la           s1, region_0+1231 #start load_store_instr_stream_3
                  sb           ra, 63(s1)
                  lbu          t0, -1259(a1)
                  lwu          t4, 16(t1)
                  lh           s7, -980(a1)
                  lhu          s11, 2(t1)
                  lb           gp, 47(t5)
                  lh           sp, -334(a1)
                  sb           a3, -1689(a1)
                  lb           s7, 13(t1)
                  sh           a0, -16(t1)
                  lb           s7, -1165(a1)
                  sb           tp, -37(s1)
                  lb           a3, 47(s1)
                  lb           a7, 56(s1)
                  ld           s10, 0(t1)
                  sb           s10, -59(t5)
                  sb           t0, 2(t1)
                  lbu          s5, -9(s1)
                  lb           s0, 13(a1)
                  lb           s10, 45(t5)
                  lbu          t0, -752(a1)
                  sb           a0, -42(s1)
                  lbu          t6, 35(t5)
                  lh           s8, -1276(a1)
                  sh           a7, -2(t1)
                  lb           s5, -44(s1) #end load_store_instr_stream_3
                  sb           a3, -1603(a1) #end load_store_instr_stream_2
                  lb           a2, 4(t1) #end load_store_instr_stream_1
                  sb           s11, -3(t5) #end load_store_instr_stream_0
                  la           a6, region_0+1747 #start load_store_instr_stream_1
                  la           sp, region_1+1193 #start load_store_instr_stream_0
                  lhu          a3, 231(a6)
                  lbu          s2, -4(sp)
                  lb           s3, 212(a6)
                  sb           s6, 4(sp)
                  lbu          s1, 147(a6)
                  lbu          t4, 15(sp)
                  sb           tp, 12(sp)
                  lhu          a4, 95(a6)
                  lh           a2, 11(sp)
                  sb           a6, 202(a6)
                  lhu          s3, 39(a6)
                  lb           t4, 167(a6)
                  lbu          t2, 5(sp)
                  sb           t4, 44(a6)
                  lb           zero, -154(a6) #end load_store_instr_stream_1
                  sb           s10, -10(sp) #end load_store_instr_stream_0
                  c.addi16sp   sp, -16
                  slt          s0, t6, a2
                  slti         s0, s10, -1944
                  slli         t1, t5, 54
                  c.slli       s1, 22
                  add          s2, s6, s3
                  sub          s3, gp, s9
                  andi         ra, t1, -1929
                  divu         s11, s9, a7
                  sltiu        s0, t2, -881
                  bge          s5, a4, 23f
                  c.and        a3, a2
                  or           s0, s6, a4
                  c.beqz       s1, 22f
                  addi         a7, a7, 1283
                  and          s1, a3, s10
                  bne          s4, a3, 35f
                  c.addi16sp   sp, -16
                  mulw         s7, s10, s10
                  sltu         ra, s8, s2
                  sll          s2, a5, zero
                  mulhu        t0, s3, t5
22:               c.and        a0, a0
23:               srl          s7, s11, a3
                  c.srli       a2, 18
                  sltiu        a3, a5, 2019
                  srli         a2, tp, 57
                  subw         tp, t3, t6
                  mulhu        s10, a6, a7
                  addi         a6, a2, 615
                  slti         a7, sp, 1917
                  srai         t6, a0, 52
                  c.addi16sp   sp, 208
                  divuw        a7, s2, t5
                  ori          a4, gp, -1817
35:               c.xor        a3, a2
                  lui          s0, 809475
                  c.nop
                  divw         t0, s9, a2
                  mulh         t1, a2, a3
                  c.addw       s0, a0
                  c.add        t2, t4
                  sraw         t4, a3, a5
                  srli         t1, a1, 25
                  srli         t4, a3, 9
                  bgeu         a0, t6, 61f
                  sra          a1, s4, sp
                  c.nop
                  c.and        s1, a0
                  c.srli       a4, 3
                  slt          s0, a2, s6
                  c.or         s1, a0
                  divuw        s11, t0, s8
                  c.subw       a2, a5
                  c.bnez       a1, 66f
                  sra          a0, a1, t3
                  c.addi4spn   a4, sp, 480
                  remuw        s4, a5, t4
                  sltu         gp, a2, s11
                  divu         a4, t6, s10
                  remuw        gp, s5, s7
61:               sltu         a0, s9, a5
                  sra          s1, s0, s6
                  bge          a3, sp, 79f
                  c.mv         a1, s2
                  bltu         sp, t2, 85f
66:               or           t2, s7, a1
                  sraw         gp, gp, a2
                  c.bnez       a4, 76f
                  bne          s8, s5, 72f
                  add          a0, sp, t5
                  c.lui        t0, 14
72:               c.addi       s8, -1
                  mul          t2, ra, s3
                  sra          s7, a7, s7
                  bne          s3, s0, 80f
76:               c.mv         t1, s5
                  c.addi       t1, 29
                  sraiw        s1, sp, 29
79:               slt          a2, a1, s3
80:               c.lui        a0, 2
                  blt          t3, zero, 97f
                  sllw         ra, s3, s9
                  lui          s7, 490748
                  c.srai       a4, 8
85:               c.addi16sp   sp, -16
                  c.lui        ra, 29
                  c.xor        s0, a3
                  c.nop
                  sraiw        sp, a1, 6
                  c.add        s4, s3
                  remu         zero, t5, a3
                  c.or         s0, s0
                  srai         sp, s9, 10
                  ori          a1, a2, -19
                  sltiu        s0, t5, -131
                  sltu         t5, a5, sp
97:               c.or         a1, s0
                  subw         s4, s3, a7
                  andi         t0, gp, 2011
                  mulw         t1, a0, ra
                  sltiu        s5, t3, -1739
                  c.or         a3, a0
                  c.srli       a1, 9
                  addw         s3, gp, a6
                  c.addi16sp   sp, -16
                  c.srai       a4, 19
                  divu         a2, s7, s8
                  slli         t1, gp, 33
                  mulh         s5, s5, sp
                  addw         s1, a7, a5
                  mulhsu       s0, s5, tp
                  srai         s7, s5, 19
                  divu         a1, t5, a0
                  srl          s4, t0, s10
                  bltu         s2, a4, 125f
                  sub          a7, a2, t0
                  mulhu        s11, a0, s9
                  bge          a1, s9, 120f
                  addw         s11, s3, t0
120:              xori         s2, s10, 1849
                  and          a7, t5, sp
                  subw         s2, s8, s1
                  c.srli       a1, 10
                  sllw         a4, t4, t3
125:              bne          s2, zero, 132f
                  c.addw       a4, a3
                  addi         t2, a2, 818
                  slliw        s5, a7, 30
                  c.addw       a1, a0
                  sltiu        t4, a1, -406
                  sub          s2, a7, s6
132:              c.beqz       s1, 139f
                  sra          t5, s7, a5
                  sra          s8, t6, tp
                  sub          s4, t0, t1
                  ori          s0, a4, -1259
                  sll          a1, a4, t0
                  c.xor        a3, a0
139:              sraiw        a4, a5, 19
                  c.addi       s6, 21
                  c.and        a1, a5
                  bne          tp, s11, 161f
                  c.sub        s1, a4
                  mulhu        s6, t4, t0
                  andi         t1, a2, -550
                  c.and        a2, s0
                  slli         t1, s4, 61
                  addiw        sp, s2, -875
                  mulh         a0, a0, a0
                  blt          tp, s10, 164f
                  mulhu        s2, gp, t6
                  bltu         a6, a3, 166f
                  addiw        s5, s4, 100
                  sll          a7, sp, s5
                  or           tp, t1, s7
                  c.li         s5, -1
                  subw         s8, t6, s4
                  sltu         t5, t6, a7
                  div          s1, a7, a6
                  c.mv         s5, s5
161:              remu         t1, s4, a6
                  mulw         gp, a6, s6
                  c.subw       a3, a4
164:              c.or         a1, a3
                  divuw        s2, sp, sp
166:              c.mv         t0, a6
                  c.and        s1, s0
                  c.andi       a0, 22
                  rem          s5, t1, t5
                  andi         s5, s4, -1994
                  sllw         a6, s7, s9
                  srl          t5, s0, s0
                  sub          s11, t3, a1
                  sra          s4, a3, s7
                  c.addw       a4, a1
                  c.or         s1, s0
                  c.addw       a2, s1
                  mul          s5, a0, t1
                  c.addw       a1, s0
                  c.addi4spn   a1, sp, 80
                  srliw        a4, t0, 28
                  nop
                  divuw        gp, a5, s0
                  bne          t1, gp, 186f
                  c.or         a1, s0
186:              add          s4, s11, t6
                  bne          t0, a5, 198f
                  addw         s0, a3, s4
                  ori          tp, a2, -14
                  andi         s4, s10, 2002
                  c.andi       a2, -1
                  c.slli       tp, 8
                  beq          t5, a4, 200f
                  subw         s11, a0, t0
                  andi         a4, s4, -1705
                  sraiw        zero, s8, 7
                  andi         s7, t0, 1478
198:              mulhu        s1, s2, t1
                  sraiw        t6, t3, 24
200:              divuw        sp, s11, zero
                  rem          s2, a0, s1
                  c.srli       a3, 8
                  mul          s5, a3, t5
                  sltu         s6, a7, s1
                  srliw        a4, tp, 10
                  c.slli       t4, 4
                  mulw         t0, t4, s5
                  andi         s11, s7, -1352
                  srli         s7, s2, 8
                  c.li         a4, -1
                  c.mv         t4, sp
                  c.or         s0, a2
                  c.add        t5, a6
                  rem          s4, s2, s10
                  remw         t4, s6, s11
                  sub          a7, s10, a6
                  add          a6, sp, s5
                  c.addiw      a3, 25
                  addw         s6, t4, s1
                  beq          a6, a5, 238f
                  remu         s0, s11, a4
                  c.li         t6, 26
                  c.subw       s1, a0
                  addi         t0, tp, -5
                  c.srli       a2, 12
                  sltiu        a1, a3, 326
                  slti         s6, s6, -434
                  c.and        s1, a4
                  remw         a4, s10, s4
                  bne          t1, s5, 239f
                  andi         t6, a6, 110
                  addw         s5, a1, a3
                  c.lui        s8, 13
                  rem          s11, t5, t0
                  c.xor        a4, s1
                  divu         s1, s3, a0
                  c.sub        s1, a4
238:              c.beqz       s0, 239f
239:              sraw         s0, s4, s2
                  mulhsu       a7, a0, t2
                  sltu         zero, a1, zero
                  and          s5, a6, s7
                  c.bnez       a3, 245f
                  c.addi       s4, 31
245:              addw         t0, a1, s7
                  slliw        a4, t0, 0
                  srai         a7, s0, 17
                  c.subw       a4, s1
                  addiw        s3, sp, 1404
                  xori         s0, tp, 350
                  bgeu         t3, a1, 263f
                  addw         s3, a5, t3
                  sub          a1, s7, s6
                  beq          s10, s3, 271f
                  sraiw        a3, gp, 29
                  c.lui        a4, 12
                  c.add        a1, s6
                  xor          a4, s11, t3
                  rem          s11, s7, a1
                  remw         t5, t2, s7
                  sra          a7, s1, t2
                  sraw         t1, zero, t1
263:              bne          a3, s11, 275f
                  c.addw       a1, a2
                  c.beqz       s1, 278f
                  srai         ra, s1, 36
                  c.beqz       a0, 270f
                  remw         a6, a1, s5
                  slli         a7, s2, 54
270:              sllw         t4, s11, zero
271:              c.addiw      s0, 13
                  remw         s10, gp, t4
                  remw         s1, ra, gp
                  sltiu        ra, s8, 1857
275:              mulh         t2, a3, t1
                  c.addi       s3, 13
                  c.subw       a3, a0
278:              srai         zero, s5, 25
                  slli         t1, a1, 60
                  c.addi4spn   s1, sp, 880
                  ori          s4, zero, 931
                  c.and        s1, s0
                  remw         s8, t2, s4
                  lui          s2, 36058
                  sraiw        t0, s11, 2
                  sraiw        ra, s10, 10
                  c.addw       s1, a4
                  c.addw       s1, a2
                  c.or         a1, a3
                  divu         t4, t0, s9
                  blt          tp, s4, 303f
                  c.or         s1, a5
                  c.addi4spn   s0, sp, 416
                  srai         a2, a1, 38
                  addiw        tp, t4, 1980
                  auipc        tp, 752159
                  c.addw       s0, a0
                  c.xor        s0, a4
                  sra          ra, a2, s10
                  bltu         zero, a4, 314f
                  beq          t5, s7, 310f
                  c.lui        s10, 28
303:              sraiw        s6, zero, 0
                  rem          s0, a1, s2
                  sraw         a1, t3, s7
                  sll          s0, s9, a3
                  divu         zero, a7, s1
                  andi         tp, tp, -162
                  c.li         t0, 26
310:              c.li         s8, 16
                  sub          a4, tp, a0
                  remw         s6, tp, s10
                  mulhsu       a7, t1, a7
314:              c.srai       s1, 19
                  c.addiw      a3, 25
                  c.srli       a3, 1
                  remu         t5, a2, s2
                  c.and        a0, s1
                  c.mv         t0, t5
                  c.sub        a0, a4
                  sltu         s2, t1, a5
                  sub          s5, ra, zero
                  srlw         a4, a3, s4
                  divuw        s10, t2, t4
                  lui          a3, 628785
                  xori         s3, sp, -659
                  c.or         a0, s1
                  srai         gp, a1, 35
                  bne          t3, s11, 345f
                  sltu         sp, a1, t2
                  sllw         a1, gp, a6
                  srlw         a2, s8, t4
                  mulw         tp, t3, s1
                  addi         s0, zero, 8 #init loop 1 counter
                  mulhu        s2, s3, t4
                  addi         a6, zero, 14 #init loop 1 limit
                  c.addi       s6, 26
                  divu         t0, a5, a6
                  mulhu        a4, s9, t1
main_91_1_t:      ori          s4, t0, -866
                  addi         s0, s0, 6 #update loop 1 counter
                  andi         a2, s3, -768
                  addi         s10, zero, -1 #init loop 0 counter
                  rem          a0, s1, s10
                  div          t4, ra, s2
                  addi         a1, zero, 9 #init loop 0 limit
                  auipc        a7, 160777
main_91_0_t:      addi         gp, sp, 1455
                  addi         s10, s10, 5 #update loop 0 counter
                  addi         t6, gp, -53
                  bne          s10, a1, main_91_0_t #branch for loop 0
                  blt          s0, a6, main_91_1_t #branch for loop 1
                  mulhu        zero, t6, a0
                  c.lui        ra, 22
                  c.xor        s0, a2
                  c.subw       a0, s1
                  xori         s10, t0, 1532
                  c.andi       a0, 23
                  sub          s6, tp, zero
                  bne          s6, a7, 342f
                  addw         s10, s11, s0
342:              divw         s3, s3, s6
                  bne          t2, s3, 356f
                  c.xor        a4, s0
345:              c.addi       a6, 1
                  c.addi4spn   s0, sp, 576
                  divuw        s10, s9, a7
                  c.add        a2, s3
                  remu         s5, s7, t6
                  c.addi4spn   a4, sp, 816
                  andi         t4, a0, -831
                  c.addi4spn   a1, sp, 832
                  mul          a4, s4, s6
                  slti         t5, t6, -864
                  c.addi16sp   sp, -16
356:              divu         s4, s6, s9
                  add          a6, t5, s8
                  srlw         s7, a7, s11
                  srl          gp, s10, t2
                  c.or         s0, a0
                  div          s8, s11, s4
                  mulhu        s10, t4, s10
                  bltu         s3, sp, 366f
                  c.xor        a1, a0
                  divu         t0, s11, a1
366:              c.addw       s1, s1
                  c.nop
                  div          tp, s0, s0
                  or           gp, s3, s10
                  c.xor        a2, a5
                  c.srai       a4, 27
                  c.subw       a1, s0
                  c.sub        a1, a0
                  c.srli       a4, 2
                  sraw         s2, a7, s11
                  bge          ra, a4, 383f
                  bgeu         a3, s8, 395f
                  c.beqz       s1, 390f
                  andi         ra, s11, -2014
                  c.or         a1, a2
                  sltu         t6, s5, s7
                  bltu         s10, a0, 401f
383:              blt          s2, s11, 385f
                  c.nop
385:              beq          ra, t4, 401f
                  c.or         a3, a2
                  c.bnez       a3, 396f
                  addiw        a6, s7, -1691
                  divu         a4, s5, t1
390:              mul          t2, s3, zero
                  nop
                  c.srai       a2, 16
                  div          s6, s11, t1
                  auipc        a2, 693878
395:              c.addi16sp   sp, -16
396:              sltu         t4, s5, s11
                  addi         s5, s2, -1137
                  rem          gp, t0, t4
                  srai         tp, t4, 62
                  c.nop
401:              srliw        s3, s7, 15
                  c.lui        a3, 25
                  remw         t5, s3, s10
                  subw         a6, t1, ra
                  c.addi       s6, 8
                  c.addw       a3, a4
                  srl          gp, t6, ra
                  bgeu         a4, a6, 419f
                  divuw        t2, tp, s6
                  div          t5, s9, a1
                  c.or         a4, a0
                  c.nop
                  c.addi16sp   sp, -16
                  mulhsu       gp, s2, a2
                  c.add        t6, a5
                  sub          s0, s5, a3
                  srli         t5, s1, 49
                  c.li         t0, 31
419:              div          t4, a2, s5
                  sra          tp, sp, s8
                  c.srli       a0, 12
                  slt          zero, t4, t1
                  sltiu        a3, s6, -1125
                  bltu         s7, a4, 431f
                  sll          s1, s4, s4
                  sllw         s1, s4, ra
                  or           s0, a2, gp
                  srlw         s4, s8, a0
                  sraiw        t4, s0, 3
                  srl          s11, s2, s8
431:              srli         a3, t4, 57
                  remu         a0, s9, sp
                  c.srli       a4, 4
                  andi         gp, tp, -1895
                  blt          gp, s6, 452f
                  c.beqz       a2, 443f
                  xor          s0, t2, a1
                  divw         s11, t0, a3
                  divw         a2, t6, s7
                  divuw        s3, t6, t4
                  mulhsu       t5, s2, ra
                  andi         t0, sp, -1236
443:              srliw        t6, t0, 3
                  c.sub        s0, a5
                  sub          zero, t5, s9
                  remuw        gp, a3, a6
                  xori         a4, s6, 109
                  divu         s10, a3, t1
                  c.addi4spn   a0, sp, 848
                  div          t2, s0, s1
                  addiw        tp, gp, 1455
452:              c.addi       a0, -1
                  nop
                  sllw         t1, t6, a4
                  srai         s10, s8, 44
                  c.beqz       a2, 459f
                  c.bnez       a1, 477f
                  c.slli       s3, 2
459:              sra          s3, gp, s4
                  div          a4, a5, sp
                  sub          gp, t1, ra
                  c.lui        a3, 5
                  srli         s7, s4, 38
                  xor          s1, t4, tp
                  and          ra, a3, a4
                  bltu         s10, a7, 480f
                  blt          s9, t4, 483f
                  slliw        t5, s10, 19
                  or           s2, t4, s10
                  rem          t1, a0, s4
                  divu         s5, t6, s7
                  mulw         ra, s4, s5
                  sraiw        a0, t0, 8
                  c.beqz       s0, 475f
475:              sltu         t4, a2, t2
                  divuw        t1, a6, a1
477:              c.slli       tp, 5
                  srliw        t5, s1, 17
                  div          s2, t4, s3
480:              lui          s2, 563901
                  c.nop
                  addiw        t1, a3, -1081
483:              mulh         s2, s11, t0
                  beq          a5, s4, 496f
                  mulhu        gp, s1, s10
                  bltu         a6, s9, 491f
                  c.bnez       a4, 489f
                  srliw        a7, a3, 26
489:              c.lui        t5, 4
                  c.addiw      a0, 2
491:              mul          a4, s3, s8
                  and          sp, t6, a5
                  c.and        a2, a3
                  ori          s8, a3, 1377
                  c.srai       s1, 11
496:              c.and        a4, a3
                  sra          zero, a3, t1
                  sllw         zero, s0, tp
                  srlw         sp, a4, s3
                  remu         t5, a3, t3
                  c.srai       a4, 21
                  c.mv         t6, s0
                  c.xor        a0, a0
                  srlw         s8, s8, s2
                  mulhu        s2, t3, s10
                  c.subw       a1, a1
                  mulhu        t5, s1, t2
                  c.bnez       a1, 527f
                  c.andi       a0, -1
                  beq          s2, s6, 518f
                  c.addiw      s5, -1
                  mulhsu       s6, t4, s0
                  lui          s8, 323821
                  divw         a0, s11, s9
                  subw         s0, t0, a6
                  mulw         t0, t4, t5
                  c.bnez       a4, 527f
518:              nop
                  mulw         a7, a0, t0
                  sllw         t4, s11, t1
                  srai         t1, a3, 38
                  c.li         s10, -1
                  divuw        s2, zero, s3
                  nop
                  c.and        a1, s1
                  addw         a2, a5, a1
527:              xor          gp, s3, tp
                  subw         s6, t2, s11
                  srli         a2, t3, 34
                  nop
                  sub          ra, a1, ra
                  andi         t6, s9, 2019
                  div          a1, a6, ra
                  c.addi       s4, -1
                  ori          a4, s4, 869
                  c.srli       s0, 23
                  divuw        a0, sp, t6
                  remuw        s2, t5, s11
                  bltu         s2, s0, 552f
                  c.mv         t5, s11
                  c.or         s0, s0
                  c.or         a1, a5
                  c.nop
                  remw         a2, t2, s1
                  c.lui        s6, 23
                  remuw        t2, s5, sp
                  slti         a3, t3, -1894
                  slliw        s7, s10, 1
                  c.addi       tp, 13
                  sub          a0, a1, s5
                  remu         sp, s0, s6
552:              ori          a3, s0, -1525
                  divuw        s4, t0, a1
                  mulhu        s3, t5, t6
                  c.xor        s1, a4
                  remw         s2, s5, t2
                  slliw        s5, s5, 14
                  mulhu        gp, s10, a2
                  c.srli       a1, 16
                  c.srai       a1, 6
                  c.nop
                  sltiu        t4, t3, -848
                  xor          a1, a3, a0
                  rem          a4, s5, s4
                  ori          s5, a6, 1803
                  andi         t2, a2, 470
                  srlw         s3, sp, t6
                  divuw        t4, s2, s6
                  divuw        zero, a7, a7
                  slliw        t2, s6, 16
                  c.bnez       a3, 574f
                  sll          a4, a6, a2
                  c.srli       a2, 28
574:              sllw         tp, s1, s4
                  slliw        t5, a2, 22
                  slti         s3, t1, -859
                  remw         a7, s8, a0
                  sub          t5, a4, s2
                  rem          s5, a2, t0
                  remw         a2, s7, a6
                  c.srli       s0, 26
                  c.beqz       a2, 589f
                  mul          a4, t6, s2
                  divw         s3, gp, s1
                  beq          ra, s10, 595f
                  subw         t2, a4, a2
                  slli         s5, a4, 3
                  slli         a7, s3, 24
589:              divu         s1, a2, t3
                  mulh         s2, a6, s5
                  andi         s2, gp, 1647
                  andi         a0, s6, -902
                  c.nop
                  srai         s6, s4, 16
595:              div          a0, a1, s7
                  beq          s2, s5, 609f
                  bge          s8, tp, 613f
                  mul          a0, s7, a7
                  c.andi       s1, -1
                  addi         t6, zero, 689
                  c.srli       s1, 7
                  auipc        t5, 57115
                  mulh         s11, s7, t5
                  beq          t3, t0, 615f
                  c.nop
                  c.addw       a1, a5
                  c.mv         s10, t4
                  sraiw        a1, t6, 29
609:              c.and        a4, a4
                  c.add        t6, a7
                  c.andi       a2, 12
                  sllw         a0, sp, t2
613:              sra          a4, s4, a5
                  sll          s4, a0, sp
615:              c.andi       a4, 6
                  slti         s6, s2, 1364
                  sra          s11, s10, s5
                  beq          a3, t2, 620f
                  mulw         s2, a4, s7
620:              xori         s3, s9, -581
                  rem          t6, a3, t1
                  divuw        ra, s0, a6
                  mulhu        s11, s10, s6
                  auipc        a1, 1020452
                  c.addiw      a6, -1
                  bge          s0, s10, 633f
                  addiw        a1, s6, -1365
                  c.addi4spn   a1, sp, 816
                  sraw         gp, t5, zero
                  lui          t0, 684241
                  ori          gp, s8, -97
                  bne          a7, s6, 651f
633:              c.mv         s2, s0
                  rem          sp, s8, a5
                  c.addw       a4, a3
                  srliw        s7, s6, 11
                  mulhu        t0, s5, s0
                  addiw        a7, t0, 1137
                  andi         t4, zero, 746
                  sllw         sp, s10, s1
                  c.add        ra, t0
                  c.lui        a3, 23
                  slt          s6, s10, s6
                  sltu         a7, zero, tp
                  slliw        t1, gp, 9
                  divu         s0, s4, tp
                  bgeu         a6, s6, 655f
                  c.addi16sp   sp, -16
                  divuw        a2, t0, a2
                  slti         t2, s9, -1121
651:              div          s11, a7, t5
                  sraiw        a4, s10, 30
                  c.andi       a4, -1
                  addw         t4, t3, s11
655:              c.addiw      a3, 5
                  xor          gp, zero, s10
                  bgeu         a5, tp, 676f
                  c.addiw      a1, -1
                  c.sub        a3, a5
                  c.addi16sp   sp, 288
                  srliw        a7, s10, 1
                  c.addi16sp   sp, 496
                  mulhu        t2, a2, a2
                  c.mv         a1, a6
                  sll          s11, s2, a0
                  c.andi       a3, -1
                  srai         a6, t3, 31
                  c.srai       a0, 8
                  mul          t6, s0, ra
                  srliw        a0, t6, 17
                  mul          s10, s10, sp
                  slti         t4, t1, -849
                  mul          tp, s4, a7
                  and          s11, t3, a6
                  sra          t2, a5, t0
676:              addi         a6, s1, 784
                  c.nop
                  andi         sp, zero, -1453
                  sll          tp, gp, s2
                  xori         s3, s3, 674
                  sra          a1, zero, a0
                  slliw        s2, t3, 10
                  divu         s3, s9, s11
                  srli         a6, ra, 22
                  xori         a0, s3, -1474
                  c.nop
                  remw         t6, ra, t1
                  bge          s3, s7, 695f
                  c.bnez       a2, 705f
                  div          s7, a6, s11
                  srai         s5, s5, 22
                  c.xor        a4, a1
                  mulhu        ra, s5, ra
                  addi         s0, ra, 1138
695:              remuw        s5, s2, s10
                  addw         a6, ra, s3
                  c.xor        a2, a4
                  c.and        a2, a0
                  sllw         t5, a5, s11
                  c.addi       s7, 10
                  blt          a2, a0, 702f
702:              sra          a1, s3, t6
                  srl          s1, a1, s11
                  slti         t4, sp, -1992
705:              srai         a7, t5, 28
                  remuw        t6, s2, sp
                  c.addi4spn   a4, sp, 624
                  c.subw       a1, s1
                  remuw        s8, a0, a2
                  srl          s10, s9, s9
                  c.nop
                  addw         s5, t6, gp
                  c.addiw      t2, 9
                  sltu         s6, s8, t1
                  divu         s6, sp, s3
                  c.lui        s4, 23
                  bltu         a4, s11, 729f
                  c.sub        a0, a0
                  c.beqz       a2, 731f
                  rem          a1, s7, ra
                  c.lui        a4, 27
                  c.add        s11, s9
                  c.beqz       a0, 728f
                  c.add        s1, ra
                  c.sub        s0, a5
                  srl          t2, tp, t4
                  lui          s5, 669706
728:              c.srli       s0, 20
729:              auipc        ra, 29431
                  c.addi       s11, -1
731:              auipc        t2, 182132
                  subw         t6, a7, s0
                  divu         sp, a1, s2
                  add          sp, s6, a7
                  andi         s1, gp, -609
                  c.andi       a3, 10
                  rem          a3, s11, tp
                  mulhsu       a2, gp, gp
                  sub          ra, s5, a1
                  c.addi16sp   sp, -16
                  divu         t1, zero, a2
                  bge          sp, gp, 751f
                  addw         t0, a7, s7
                  c.addi4spn   a4, sp, 960
                  add          t6, t2, s3
                  remuw        s2, zero, s11
                  srli         a4, t4, 36
                  c.addiw      t1, 9
                  c.addi       s6, 26
                  auipc        s0, 172963
751:              sltiu        gp, a6, 661
                  srliw        a3, a1, 12
                  c.srai       a1, 15
                  sub          s6, a5, s9
                  sra          sp, s8, s5
                  add          s11, s2, s9
                  slti         s2, t1, -608
                  beq          zero, s11, 775f
                  sltu         s1, t6, t6
                  srl          a7, a3, a0
                  srliw        s0, a4, 8
                  sltiu        t2, s7, -1680
                  sll          t0, s6, s11
                  slliw        s8, t1, 28
                  slliw        a0, tp, 5
                  remuw        t0, a1, s10
                  c.addi16sp   sp, 96
                  andi         a4, zero, -1867
                  c.nop
                  srai         t5, a4, 59
                  xor          t6, a2, a6
                  xor          t5, s3, t3
                  mulhu        s4, s0, ra
                  lui          a7, 950266
775:              sltu         a6, s9, a6
                  add          s0, t4, zero
                  c.li         a3, -1
                  or           t0, a6, s1
                  add          a1, a1, a7
                  beq          a1, t4, 792f
                  c.add        s6, a2
                  addi         a1, t2, 909
                  beq          s3, a0, 792f
                  c.xor        a4, a3
                  andi         a4, zero, -502
                  andi         t0, t1, 1817
                  subw         t2, zero, s6
                  remw         s8, zero, s10
                  xor          s11, s7, gp
                  addi         s1, tp, 212
                  slti         s3, s6, -549
792:              remu         a4, sp, t2
                  xor          s5, s1, s7
                  add          s2, s5, gp
                  c.xor        s1, a2
                  c.or         a1, a5
                  c.srai       a0, 21
                  c.and        a2, a5
                  c.and        a0, s0
                  subw         t5, t1, s6
                  remw         sp, tp, s11
                  ori          t4, t2, 835
                  bgeu         a7, tp, 817f
                  sltu         s2, s6, a7
                  addw         s3, t5, t5
                  divw         s1, a0, t5
                  beq          s11, a0, 820f
                  bgeu         s8, s11, 810f
                  srliw        s7, t2, 4
810:              rem          t5, t4, t5
                  bgeu         ra, a5, 829f
                  slti         t1, zero, 1293
                  c.addiw      sp, -1
                  srliw        ra, a5, 26
                  bgeu         t6, t5, 831f
                  auipc        t5, 286216
817:              and          s8, a4, t6
                  mul          s3, s10, t5
                  srl          s11, zero, a4
820:              slt          s5, s4, a3
                  c.and        s0, s0
                  sraiw        t5, t2, 12
                  c.lui        s0, 13
                  div          gp, s1, zero
                  c.and        a2, a1
                  add          s7, a5, t3
                  mulhsu       t5, s4, ra
                  c.addiw      s6, -1
829:              sub          t1, a3, t4
                  sltiu        t5, t6, 595
831:              mul          zero, a4, a7
                  srlw         ra, a1, t4
                  c.or         a4, a4
                  sraiw        s7, ra, 31
                  sraw         tp, s1, zero
                  rem          t0, s9, a5
                  remuw        sp, tp, sp
                  c.addi       t2, 23
                  c.srai       a0, 23
                  remuw        a4, s10, t0
                  c.slli       s2, 3
                  c.andi       a2, -1
                  c.or         a1, s0
                  nop
                  c.lui        a7, 29
                  mulh         s7, tp, t1
                  c.andi       a3, -1
                  sllw         a3, t4, a2
                  sll          t1, sp, zero
                  srl          a7, s3, s9
                  c.srai       s0, 31
                  lui          a3, 458225
                  div          a6, s2, s8
                  blt          a3, t1, 856f
                  sltiu        a3, a6, 652
856:              c.bnez       s0, 859f
                  addi         s11, s11, 114
                  addw         t2, t4, tp
859:              andi         s6, a3, 2045
                  c.sub        a2, a1
                  slt          a6, t2, t0
                  c.nop
                  slli         a0, t0, 29
                  sub          s2, tp, s2
                  slti         tp, sp, 1748
                  sraiw        s10, s3, 6
                  lui          s3, 904257
                  c.bnez       a0, 888f
                  c.xor        a0, a1
                  xori         tp, sp, -622
                  add          s7, s7, s10
                  sraiw        t5, a2, 14
                  c.addiw      s4, 7
                  sra          a3, a7, s1
                  c.addi16sp   sp, -16
                  bge          a6, s1, 890f
                  c.sub        a4, s1
                  srl          a1, s8, t1
                  lui          t1, 77495
                  sra          s6, a2, a5
                  beq          t5, s6, 893f
                  subw         s6, sp, s2
                  nop
                  add          a4, s9, a4
                  c.andi       a4, -1
                  lui          tp, 485218
                  rem          zero, a7, t4
888:              slliw        t0, a2, 8
                  c.add        t5, s3
890:              andi         t1, s10, 2015
                  srli         a0, t1, 58
                  bltu         t1, s4, 895f
893:              mulh         s7, s10, a5
                  c.addiw      s7, 16
895:              beq          t1, gp, 905f
                  c.sub        a4, a2
                  sllw         s11, t1, gp
                  slt          t0, tp, s5
                  bltu         a1, a6, 913f
                  slliw        s4, s9, 27
                  c.li         a1, -1
                  c.bnez       a0, 914f
                  blt          t6, a3, 910f
                  auipc        a6, 321307
905:              ori          zero, t2, 0
                  sraiw        a6, s4, 2
                  addw         s3, t6, sp
                  sraiw        sp, s2, 23
                  ori          t4, gp, -1366
910:              sraw         s4, t5, s4
                  divw         s7, t2, t1
                  srli         a7, a2, 48
913:              c.addi       a0, -1
914:              xor          a4, a5, s8
                  c.beqz       a4, 923f
                  divu         t0, s0, s0
                  bge          a6, a6, 920f
                  sub          s0, t4, a6
                  divw         s7, s3, s8
920:              sltiu        a6, a6, 1553
                  subw         s11, a1, s3
                  divw         t2, s1, t6
923:              c.andi       s0, 21
                  sltiu        s4, t1, 1263
                  c.slli       t6, 7
                  add          sp, a5, a6
                  sltu         s10, s7, a7
                  nop
                  slti         t0, s9, -446
                  c.add        s5, s10
                  remuw        zero, t4, s6
                  mulw         s8, a2, a2
                  c.lui        s3, 1
                  remuw        t5, s10, s8
                  c.mv         ra, s5
                  sub          gp, a0, s0
                  sra          t5, s1, t1
                  remuw        a0, t4, tp
                  c.li         a3, 29
                  bgeu         s2, s6, 959f
                  xori         t0, s5, -681
                  addiw        t0, t0, 816
                  sll          s5, s2, a0
                  or           s6, s10, s3
                  or           t6, gp, a6
                  bge          s4, t1, 963f
                  sll          t2, ra, ra
                  c.andi       s1, -1
                  bgeu         a6, gp, 963f
                  c.andi       a4, -1
                  slli         a3, s2, 31
                  or           s8, a5, ra
                  mulw         t0, s7, a4
                  slli         s4, t5, 60
                  and          s2, s0, s2
                  c.addw       a0, s1
                  div          t2, t6, ra
                  mulhu        s10, a3, a4
959:              beq          s8, a4, 960f
960:              c.addi4spn   s1, sp, 992
                  c.addiw      s6, 31
                  c.addi       t2, 22
main_37:          jal          s8, 20f
0:                jal          s2, 6f
1:                jal          s8, 7f
2:                c.j          10f
3:                c.j          22f
4:                c.j          13f
5:                c.j          2b
6:                jal          ra, 8f
7:                jal          ra, 9f
8:                jal          ra, 3b
9:                jal          ra, 17f
10:               jal          ra, 16f
11:               jal          ra, 21f
12:               jal          ra, 4b
13:               jal          ra, 25f
14:               c.j          15f
15:               c.j          1b
16:               c.j          0b
17:               c.j          5b
18:               jal          ra, 19f
19:               jal          ra, 12b
20:               c.j          11b
21:               c.j          14b
22:               c.j          23f
23:               c.j          24f
24:               jal          ra, 18b
25:               c.subw       a1, a0
963:              sra          gp, t5, a4
                  divu         a6, s2, zero
                  c.addw       a0, a4
                  c.lui        t0, 25
                  xor          a4, s1, a4
                  srliw        s0, t2, 2
                  c.and        s1, a4
                  sraiw        s11, gp, 18
                  sraiw        s1, s10, 13
                  ori          tp, s6, 603
                  remu         t2, a4, t3
                  sltiu        s4, t6, -644
                  auipc        s2, 598251
                  slliw        s4, s6, 24
                  c.subw       s1, a4
                  sltu         a2, s3, s9
                  sll          t6, gp, a6
                  rem          t2, t2, tp
                  mul          s8, a2, s2
                  auipc        s8, 21913
                  and          s4, sp, a3
                  srliw        t2, a3, 25
                  mulhsu       t0, a4, a3
                  andi         s3, s6, -1664
                  slliw        sp, ra, 1
                  addiw        zero, s0, 278
                  c.addi4spn   a0, sp, 208
                  c.srli       a1, 3
                  or           s7, s9, a4
                  subw         s5, s8, s10
                  c.addi4spn   s0, sp, 656
                  srl          s8, a1, s7
                  mul          t4, s10, ra
                  sltu         a6, s3, t6
                  slli         s1, s9, 28
                  srlw         a6, t5, t5
                  c.and        a0, a3
                  srl          a7, s7, s7
                  bne          t0, sp, 1010f
                  c.bnez       s0, 1013f
                  remu         a7, s10, gp
                  mulhu        a6, t5, t1
                  c.addw       a3, a5
                  srlw         s1, a3, t2
                  sub          s11, a6, ra
                  auipc        s7, 423952
                  c.addi4spn   a0, sp, 784
1010:             c.and        a0, a4
                  and          a7, tp, ra
                  slli         t2, t1, 22
1013:             ori          a0, a0, 1508
                  ori          t2, s2, 1483
                  mul          s0, s0, a4
                  mulhsu       s7, s1, t0
                  or           s5, a0, t0
                  c.slli       s7, 4
                  bgeu         a5, a6, 1021f
                  addw         tp, a3, a7
1021:             mul          s1, t4, s11
                  c.and        a0, a5
                  sraw         s3, s6, sp
                  mulhsu       a0, s11, s11
                  divw         t2, s5, a2
                  bltu         t1, a3, 1044f
                  srl          gp, s2, s10
                  bltu         t0, a5, 1030f
                  and          a7, t6, t3
1030:             sraw         sp, a6, s8
                  c.sub        a1, s1
                  beq          s0, a1, 1034f
                  ori          s4, s11, -2035
1034:             andi         gp, t4, 1861
                  mulw         s5, a2, s1
                  rem          a3, t6, a2
                  slt          tp, a2, ra
                  or           a2, t6, s6
                  blt          t5, s6, 1058f
                  sraiw        s6, gp, 11
                  c.and        a4, a3
                  c.srai       a0, 16
                  beq          gp, a4, 1056f
1044:             c.nop
                  c.srli       a3, 26
                  auipc        t2, 669750
                  sltiu        s7, a2, 342
                  remuw        s10, t3, s2
                  slliw        tp, s1, 14
                  xori         a2, t5, -1781
                  c.mv         a6, s5
                  and          s7, gp, s8
                  c.bnez       s0, 1073f
                  c.beqz       s0, 1070f
                  c.addw       a2, a5
1056:             remuw        a7, a0, t1
                  c.andi       a4, -1
1058:             beq          t3, a3, 1071f
                  sllw         tp, t4, s7
                  xor          gp, t1, a7
                  divu         zero, a4, t1
                  srliw        s5, t5, 31
                  c.sub        a2, a5
                  mulh         t1, t6, s11
                  c.addi       t5, 30
                  bge          t1, s7, 1078f
                  addi         t5, sp, -1999
                  c.or         a3, a5
                  or           t5, t4, t6
1070:             c.lui        s10, 31
1071:             c.and        a0, a3
                  c.sub        s1, s1
1073:             add          zero, tp, a7
                  c.srai       s1, 25
                  c.addi4spn   s1, sp, 880
                  bge          a5, zero, 1092f
                  c.and        a2, a3
1078:             sllw         s7, s5, tp
                  addi         a7, a6, -1117
                  c.srli       a1, 20
                  c.bnez       a0, 1088f
                  c.addw       a1, a0
                  c.slli       a3, 2
                  slt          a3, s0, a3
                  auipc        s2, 632951
                  divuw        s5, t2, s6
                  c.xor        a4, a1
1088:             slliw        t4, s10, 5
                  bgeu         s5, tp, 1094f
                  la           s1, region_0+767 #start riscv_hazard_instr_stream_6
                  lbu          a2, 196(s1)
                  srl          sp, s4, a2
                  c.or         a2, a2
                  c.sub        a4, a2
                  slli         t1, t1, 48
                  remuw        s4, t1, s7
                  sh           s7, -77(s1)
                  srli         a2, s4, 33
                  sb           a2, -40(s1)
                  lbu          sp, 163(s1)
                  addi         a2, s4, -1727
                  c.addi16sp   sp, -16
                  addiw        s4, t1, 208
                  sra          t1, t1, t1
                  c.and        a2, a2
                  sh           s4, 29(s1)
                  srli         s4, s7, 52
                  sb           t1, -64(s1)
                  andi         a2, sp, 1605
                  c.addi       sp, -1
                  sb           a4, 88(s1)
                  c.mv         sp, s4
                  sllw         s4, a4, a2
                  sh           s7, -237(s1)
                  lw           a2, 145(s1)
                  lb           a2, -182(s1)
                  c.addi16sp   sp, 384
                  lb           t1, 126(s1)
                  remuw        a4, t1, a4
                  ld           s4, 185(s1)
                  sll          sp, t1, s7
                  sb           sp, 27(s1)
                  sw           t1, 241(s1)
                  lbu          t1, 138(s1) #end riscv_hazard_instr_stream_6
                  sll          s1, sp, s10
                  sra          s0, s6, s1
1092:             sraiw        t1, t2, 8
                  bltu         sp, s4, 1109f
1094:             bgeu         s8, a0, 1103f
                  srliw        s6, tp, 23
                  remw         zero, s4, a3
                  mul          t2, zero, s2
                  div          t4, s11, a2
                  bgeu         s0, a6, 1106f
                  blt          a6, t0, 1114f
                  c.subw       s0, a5
                  c.addi4spn   s1, sp, 640
1103:             c.sub        a1, s0
                  mulw         a7, a0, s6
                  auipc        s10, 1015700
1106:             c.addi16sp   sp, 400
                  sllw         tp, s2, s8
                  mulhsu       t0, zero, s2
1109:             c.mv         s0, a6
                  c.srli       a0, 2
                  mul          ra, a0, a0
                  rem          s1, s2, t0
                  beq          ra, a0, 1116f
1114:             xori         a2, a7, -480
                  sllw         s1, a0, a3
1116:             sltu         t6, a6, t1
                  addi         gp, s11, -1656
                  srai         s10, a2, 26
                  beq          s8, a0, 1122f
                  and          s1, s10, s4
                  beq          s8, t4, 1133f
1122:             c.add        s8, a0
                  slliw        zero, a4, 28
                  xor          t1, a3, a1
                  c.bnez       s1, 1127f
                  sraiw        ra, gp, 7
1127:             c.addiw      a4, -1
                  sraiw        s4, s1, 0
                  remw         tp, s11, t6
                  c.nop
                  mul          a3, s9, a0
                  mulhsu       s0, t1, s3
1133:             andi         t5, s6, -1417
                  sraiw        a4, t2, 0
                  srl          a3, a4, s7
                  remw         ra, t4, s4
                  srl          zero, gp, a3
                  rem          s4, ra, a7
                  rem          a4, t6, t0
                  and          tp, ra, t1
                  c.addi16sp   sp, -16
                  bne          a5, s10, 1149f
                  mul          a6, s7, s5
                  remuw        s3, sp, s8
                  nop
                  sltu         a7, s7, s2
                  c.beqz       s0, 1149f
                  sll          a4, t6, s10
1149:             bge          s3, s3, 1151f
                  slti         gp, sp, 1618
1151:             remw         s8, ra, a2
                  slli         a4, s0, 18
                  c.add        t1, a1
                  c.xor        a4, a3
                  andi         t1, s8, 933
                  mulhu        gp, a1, a5
                  slliw        a3, a6, 20
                  andi         s3, t6, -931
                  mulhsu       s6, a7, t1
                  sub          s3, s4, a0
                  c.addi16sp   sp, 224
                  c.addiw      s11, -1
                  c.add        s7, s5
                  c.addw       a4, s1
                  xor          t4, s11, tp
                  beq          gp, s4, 1185f
                  bge          s0, s8, 1175f
                  divu         a0, a4, a7
                  remuw        t1, a4, t4
                  blt          a7, a7, 1182f
                  or           s10, s10, s4
                  c.xor        a0, a1
                  add          t1, s11, s7
                  add          s3, ra, a1
1175:             srl          s10, t2, zero
                  and          sp, t6, s7
                  xor          s10, s6, t4
                  rem          s1, t2, zero
                  add          a7, s3, s1
                  divw         gp, t3, t5
                  srai         ra, a1, 45
1182:             c.sub        a3, a3
                  srl          t4, s11, s5
                  la           a3, region_0+1139 #start load_store_instr_stream_0
                  la           s1, region_0+375 #start load_store_instr_stream_3
                  la           s11, region_0+761 #start load_store_instr_stream_2
                  la           tp, region_0+324 #start load_store_instr_stream_1
                  lbu          s7, -23(tp)
                  lhu          gp, 1292(tp)
                  sb           s0, 2(s11)
                  lbu          a7, 42(s11)
                  lbu          s6, 193(a3)
                  sh           s9, 1436(tp)
                  lb           t4, -193(tp)
                  lbu          a4, 14(s1)
                  sw           sp, -3(s1)
                  sh           s8, -19(a3)
                  sb           a1, 8(s11)
                  lh           a1, -13(s1)
                  sb           t5, -47(s11)
                  lw           s2, 61(a3)
                  lbu          s8, -213(tp)
                  lb           ra, 11(s1)
                  lhu          s5, 168(tp)
                  lb           s0, 839(tp)
                  sd           tp, -7(s1)
                  lbu          ra, -34(s11)
                  sb           t0, -14(s1)
                  sw           a0, 37(a3)
                  lb           zero, 734(tp)
                  lbu          a7, -253(a3)
                  sb           s3, 13(s1) #end load_store_instr_stream_3
                  lb           t0, 62(s11)
                  lb           s2, -62(tp) #end load_store_instr_stream_1
                  sb           s11, 52(s11)
                  sb           s10, 64(s11) #end load_store_instr_stream_2
                  lw           zero, -143(a3) #end load_store_instr_stream_0
                  c.addw       a4, a1
1185:             c.srli       a0, 15
                  c.bnez       s0, 1193f
                  c.subw       a0, s0
                  remuw        s8, t3, a6
                  sltiu        t4, a3, -291
                  c.addi16sp   sp, -16
                  divu         a3, s10, t6
                  srlw         ra, gp, a0
1193:             addw         a0, a4, s5
                  bge          a7, s1, 1203f
                  c.bnez       a3, 1211f
                  bltu         s11, s5, 1214f
                  andi         t1, a4, -256
                  andi         t6, ra, 849
                  remw         t5, a4, a4
                  c.mv         t1, s5
                  slti         s0, t6, -1419
                  slt          t2, zero, s10
1203:             c.nop
                  c.xor        s1, a1
                  c.li         s6, -1
                  srlw         t1, t0, tp
                  c.addiw      s7, 6
                  c.nop
                  c.li         a2, -1
                  sraiw        s2, gp, 31
1211:             c.and        a4, a2
                  c.beqz       a0, 1219f
                  slli         s11, s8, 37
1214:             addiw        a2, s3, 1388
                  and          s4, s9, s0
                  and          s4, a5, a2
                  sra          a3, t6, t1
                  slliw        s3, a4, 22
1219:             sll          zero, ra, ra
                  sraiw        t2, a2, 22
                  c.addi16sp   sp, -16
                  bgeu         t3, s8, 1238f
                  srli         a3, a6, 54
                  sltiu        s8, a3, 526
                  sll          s6, gp, s9
                  c.add        s2, a3
                  slli         t6, t1, 55
                  sllw         t2, s7, zero
                  rem          s2, s3, sp
                  beq          a2, zero, 1249f
                  c.beqz       s0, 1241f
                  beq          s5, t4, 1245f
                  divu         t5, t1, a5
                  slti         t1, t1, 747
                  c.li         t4, -1
                  bgeu         ra, s8, 1241f
                  xori         ra, a2, 435
1238:             nop
                  divuw        a4, t5, a3
                  c.sub        s1, a2
1241:             c.addiw      s10, -1
                  sllw         a7, s5, a6
                  sraiw        s11, s11, 27
                  bne          a0, a2, 1257f
1245:             addi         a4, a6, 383
                  addiw        s0, gp, 272
                  srliw        s4, ra, 28
                  mul          t1, t0, s5
1249:             bgeu         t2, a3, 1263f
                  c.or         a3, a4
                  srlw         s6, a3, ra
                  xor          a1, s9, s0
                  c.or         a2, s0
                  mulw         zero, s3, a5
                  divw         s5, s1, s5
                  divu         a6, t2, a6
1257:             sllw         t6, zero, a3
                  divuw        s0, a1, ra
                  add          t2, t6, t4
                  slliw        gp, t6, 18
                  mul          sp, a0, a5
                  slli         s1, s11, 56
1263:             or           t6, a1, s2
                  add          ra, ra, a7
                  srl          t6, s6, t4
                  bne          s9, tp, 1277f
                  c.or         a3, a4
                  and          s0, a5, t5
                  c.addi4spn   a1, sp, 848
                  c.li         a3, 8
                  sraw         zero, s5, tp
                  c.beqz       a4, 1284f
                  xori         t1, sp, -1819
                  c.srli       a2, 1
                  xor          tp, t3, a4
                  mulw         s10, a3, s3
1277:             c.subw       a1, s1
                  lui          s5, 318675
                  sub          gp, a1, s7
                  xor          t2, s1, zero
                  ori          a3, s5, -428
                  divu         s6, tp, s1
                  bge          a4, a6, 1292f
1284:             mulhu        s0, a2, s9
                  mul          sp, a3, t4
                  remw         ra, a7, zero
                  sraiw        t1, s11, 30
                  addw         s11, s6, t3
                  bgeu         s8, s7, 1290f
1290:             remw         s8, s10, s7
                  remuw        s0, t1, ra
1292:             ori          s7, t1, -553
                  sllw         a6, t5, t6
                  divu         s6, s9, a6
                  rem          s8, s7, a0
                  mul          t6, s0, s6
                  and          s3, s3, s7
                  blt          tp, t6, 1318f
                  c.mv         s11, t1
                  xori         s8, s7, 661
                  mulhsu       a2, a5, a1
                  rem          t6, zero, s9
                  slt          s11, a2, s0
                  bgeu         a0, s5, 1320f
                  c.nop
                  sra          a7, t2, sp
                  bge          s11, sp, 1324f
                  c.addi4spn   s1, sp, 736
                  and          t6, a0, t3
                  sllw         a1, s11, t6
                  sll          s1, s10, a1
                  addiw        s2, ra, 95
                  c.beqz       a0, 1326f
                  c.nop
                  c.xor        a4, a1
                  srli         a2, s5, 22
                  remuw        a1, s5, s4
1318:             ori          s6, a0, 311
                  and          s2, s8, ra
1320:             beq          gp, s10, 1334f
                  bge          a2, zero, 1333f
                  c.addw       s0, s0
                  remw         s6, t2, s1
1324:             blt          t6, sp, 1325f
1325:             xori         s5, s8, -71
1326:             c.subw       a1, a2
                  subw         s0, zero, ra
                  auipc        t0, 644386
                  bge          s2, t3, 1336f
                  c.bnez       a4, 1338f
                  sraw         a1, s7, s11
                  addi         a2, ra, -1555
1333:             lui          a3, 672133
1334:             add          a7, t2, sp
                  addi         s0, s11, -106
1336:             mul          s10, a2, s0
                  c.andi       s0, 16
1338:             bge          t2, sp, 1350f
                  slli         a4, a2, 22
                  c.srli       s1, 9
                  c.subw       s0, a2
                  remuw        a6, t0, s3
                  srliw        a1, tp, 31
                  mulhsu       t6, s2, a5
                  srliw        gp, a1, 28
                  c.mv         s7, t0
                  sra          s4, a1, s2
                  c.bnez       a0, 1350f
                  srlw         t6, t3, a6
1350:             lui          gp, 78102
                  c.beqz       a2, 1365f
                  nop
                  add          s1, a7, t3
                  addiw        t5, s0, -1333
                  mulh         s8, t3, t5
                  c.mv         ra, s11
                  c.addi       s2, 13
                  c.bnez       a0, 1374f
                  sub          s10, tp, s2
                  mulhsu       s5, tp, s8
                  c.add        a0, s2
                  c.srai       a4, 27
                  and          s2, s3, t3
                  c.nop
1365:             sltu         s2, s5, s10
                  srlw         s6, tp, tp
                  srli         s4, t6, 44
                  sra          sp, s7, s4
                  bgeu         a4, a5, 1376f
                  c.addw       s0, a1
                  bge          t4, t4, 1373f
                  srliw        a6, s8, 9
1373:             beq          a0, a3, 1392f
1374:             c.srai       s0, 1
                  srl          s0, a3, a2
1376:             mulhu        a2, a1, a2
                  c.li         a7, 3
                  divu         sp, a4, s8
                  remuw        a3, s4, s5
                  sllw         t4, a6, s0
                  remw         a7, t4, t2
                  subw         s0, t5, s10
                  sltu         s0, a6, gp
                  slt          a3, a0, s11
                  addi         s0, s4, -838
                  addi         zero, t6, 427
                  sraw         sp, t3, ra
                  sraiw        t5, t3, 7
                  srai         sp, t6, 9
                  bltu         a0, a5, 1402f
                  sll          a6, t2, s6
1392:             and          a4, a2, s7
                  remuw        tp, gp, ra
                  beq          a5, s3, 1404f
                  addi         s3, s1, 1688
                  andi         t1, sp, -1468
                  srl          t6, s7, s9
                  divuw        s0, s6, s1
                  bgeu         s10, s11, 1410f
                  addiw        gp, s6, 1066
                  remw         gp, s0, a7
1402:             div          t2, tp, tp
                  c.addi16sp   sp, 160
1404:             addi         t6, t2, -1004
                  sraw         s2, a2, a1
                  beq          s10, a6, 1426f
                  divu         a1, s3, s9
                  slti         zero, s8, -563
                  mulw         s7, a6, t1
1410:             srai         a4, gp, 61
                  c.and        s0, a3
                  sllw         zero, a7, a0
                  sltu         sp, t2, t3
                  blt          s9, gp, 1433f
                  lui          s8, 15039
                  sltiu        a4, s4, 373
                  srli         t5, gp, 32
                  auipc        a1, 138194
                  xori         s11, s11, -42
                  sltu         a6, t3, a5
                  mulhu        s4, a3, gp
                  srli         t2, t0, 1
                  ori          a6, gp, -1425
                  divu         s6, a2, t3
                  sraiw        s0, t0, 22
1426:             c.sub        s1, a0
                  slti         s3, a1, -425
                  c.srli       s0, 15
                  andi         ra, t3, -775
                  nop
                  slliw        s2, gp, 11
                  remuw        s1, t4, a3
1433:             subw         a4, s0, a6
                  sra          s10, t6, a4
                  mulw         t4, a4, gp
                  blt          s2, s6, 1449f
                  srlw         s0, s2, s0
                  c.addi       tp, 29
                  remu         t1, t0, s0
                  sll          s0, a7, a4
                  nop
                  srliw        s8, s3, 13
                  auipc        t5, 378834
                  c.and        a1, s1
                  bge          s0, s8, 1462f
                  c.addi16sp   sp, 128
                  addi         tp, a5, 1500
                  c.lui        s8, 18
1449:             c.lui        t1, 31
                  srli         gp, t3, 11
                  srai         s0, a0, 40
                  remuw        s8, t6, a3
                  and          a2, a4, s11
                  c.subw       a0, a1
                  divuw        s10, gp, tp
                  remuw        s6, s3, t4
                  add          s5, s8, s3
                  slliw        s5, s6, 1
                  xori         s6, t1, 298
                  xor          a1, t2, tp
                  c.beqz       a2, 1470f
1462:             c.addi4spn   a0, sp, 272
                  c.addiw      t5, -1
                  mulh         a0, s11, a3
                  sll          t4, s6, tp
                  andi         s7, a6, -436
                  and          gp, s4, t2
                  bne          t1, s11, 1475f
                  sltu         a6, s0, gp
1470:             mulhu        s8, a3, gp
                  c.mv         s3, a1
                  mulhu        a2, s11, s2
                  mulhsu       t0, t0, t4
                  c.bnez       a3, 1483f
1475:             c.slli       t0, 14
                  srl          a0, sp, sp
                  mulw         a0, tp, t1
                  srliw        a1, t2, 17
                  bltu         a0, a2, 1484f
                  c.bnez       a3, 1498f
                  sub          tp, s0, ra
                  c.srli       s1, 7
1483:             sltiu        s4, a7, -1321
1484:             sll          a4, a2, s5
                  srai         s3, sp, 11
                  sltu         s4, sp, zero
                  c.addiw      a3, 26
                  c.bnez       s1, 1491f
                  c.beqz       a3, 1505f
                  remuw        t6, a1, a7
1491:             remuw        a4, s7, s9
                  c.xor        a3, a2
                  addw         a4, s5, s4
                  addw         t2, a7, s3
                  la           s3, region_1+798 #start riscv_load_store_hazard_instr_stream_13
                  sb           a5, 135(s3)
                  c.andi       a4, -1
                  lb           t5, 135(s3)
                  lbu          s10, 135(s3)
                  lbu          s1, 135(s3)
                  lb           a1, 135(s3)
                  sb           t3, 135(s3)
                  lw           s4, -182(s3)
                  sb           s4, 207(s3)
                  lbu          s0, -173(s3)
                  lbu          s4, -173(s3)
                  srlw         s2, a2, a0
                  c.andi       a3, 14
                  lbu          t5, -173(s3)
                  lbu          t2, -173(s3)
                  lbu          a6, -173(s3)
                  addi         a4, a2, 647
                  lb           s2, -173(s3)
                  lb           t6, -173(s3)
                  sb           a3, -173(s3)
                  lh           t6, 56(s3)
                  lbu          a0, 56(s3)
                  sh           s10, 56(s3)
                  lbu          tp, 127(s3) #end riscv_load_store_hazard_instr_stream_13
                  divuw        s8, s5, s10
                  xori         s0, sp, 919
                  srai         s10, a1, 20
1498:             c.add        s11, s2
                  subw         zero, a0, a3
                  ori          s4, t5, -1573
                  sraiw        s8, t4, 4
                  c.beqz       a0, 1518f
                  c.addiw      gp, -1
                  c.srai       a4, 28
1505:             sra          s1, s4, a0
                  bne          sp, s0, 1508f
                  c.sub        a3, a0
1508:             srli         s6, a7, 53
                  remw         t2, s10, a3
                  mulhu        s3, s9, s2
                  c.lui        t2, 25
                  nop
                  divw         s11, t4, tp
                  addi         s0, ra, -967
                  c.slli       s11, 3
                  xori         s7, s1, -1870
                  addw         t4, t4, a1
1518:             c.slli       s8, 12
                  c.slli       a0, 8
                  c.beqz       a3, 1523f
                  nop
                  c.srli       a4, 18
1523:             c.mv         s7, a5
                  c.subw       s0, a3
                  remuw        s2, t6, s1
                  srl          s2, a0, t4
                  bge          tp, a6, 1536f
                  mulhu        a7, a3, t0
                  sra          t4, s6, a0
                  sll          a4, gp, s7
                  sraw         s7, t4, s2
                  remuw        s6, a2, t4
                  div          s6, s0, s8
                  and          a0, a7, a1
                  blt          tp, t2, 1543f
1536:             sub          t1, s7, sp
                  c.addi4spn   a2, sp, 640
                  mulhu        t4, a7, gp
                  lui          t0, 973299
                  c.mv         s1, t4
                  beq          s11, t0, 1548f
                  c.nop
1543:             bltu         a2, t3, 1555f
                  addw         zero, s9, t5
                  srai         a4, s0, 36
                  c.li         gp, 22
                  c.addi16sp   sp, -16
1548:             auipc        zero, 82648
                  c.beqz       a2, 1565f
                  c.nop
                  addiw        t1, tp, -68
                  c.or         a4, a1
                  sraw         s11, a5, s0
                  rem          ra, ra, gp
1555:             mulhsu       a3, t0, t1
                  bne          s3, s2, 1572f
                  auipc        t4, 582775
                  c.andi       s1, 0
                  sltu         zero, s2, t0
                  blt          s3, s11, 1579f
                  c.nop
                  sub          s2, s11, zero
                  c.subw       s1, s1
                  xori         ra, s7, 359
1565:             c.xor        a0, a1
                  add          s10, t3, s10
                  srlw         s6, t3, s0
                  bne          t6, t5, 1578f
                  sub          t6, s1, s1
                  bge          t2, a1, 1590f
                  xori         a2, s4, -390
1572:             c.li         s1, 6
                  bltu         sp, t1, 1578f
                  slli         s7, s10, 37
                  c.srli       s0, 22
                  c.andi       s0, 7
                  auipc        sp, 169294
1578:             beq          a7, s9, 1587f
1579:             srai         t6, sp, 45
                  mul          ra, sp, t5
                  bge          a5, a2, 1593f
                  mulhsu       s10, s11, a6
                  bltu         s10, a0, 1596f
                  slli         s5, a7, 49
                  c.slli       t6, 9
                  slli         s8, gp, 46
1587:             c.subw       a2, s0
                  slt          a0, s11, s6
                  sub          a0, zero, a3
1590:             mulh         s7, t4, s4
                  sraw         ra, s8, t5
                  c.or         s0, a4
1593:             remw         a1, gp, gp
                  sra          a7, s11, s10
                  la           s4, sub_1
                  nop
                  c.srai       s1, 4
                  sra          t0, s7, t4
                  addi         s4, s4, -370
                  mul          s0, t3, t0
                  andi         a3, s7, -343
                  srl          t5, a7, s0
                  slliw        tp, t2, 23
main_j1:          jalr         s8, s4, 371 #jump main -> sub_1
                  xor          a2, s11, t1
1596:             addi         s5, ra, -72
                  nop
                  c.add        t0, s2
                  and          a0, a3, t0
                  mul          t2, a5, a0
                  sub          zero, s6, s0
                  remu         t6, s10, a2
                  add          s6, a2, s6
                  ori          ra, tp, -289
                  slt          t5, t5, s3
                  sltu         s5, t5, s7
                  slli         zero, a2, 5
                  sraw         a6, a5, s3
                  sllw         s3, a5, t4
                  beq          s10, sp, 1624f
                  c.addiw      t6, 29
                  blt          s5, s4, 1614f
                  c.and        a1, a2
1614:             c.addi       s2, -1
                  sll          a4, t6, gp
                  mulw         s5, a0, s7
                  ori          s11, s3, -1588
                  lui          a7, 476484
                  mul          s3, sp, s4
                  add          s3, s5, a0
                  rem          a6, s1, s4
                  remw         a2, zero, tp
                  mulhsu       a3, s9, a4
1624:             auipc        s7, 694558
                  c.addiw      a1, -1
                  srl          s3, s8, ra
                  c.add        tp, a2
                  c.or         a2, a4
                  mulhsu       a6, a4, ra
                  c.slli       s11, 8
                  c.and        s0, a0
                  beq          t3, t5, 1639f
                  mulh         s5, s5, a3
                  sraw         s4, a1, t2
                  c.bnez       s1, 1646f
                  bge          s7, s0, 1655f
                  srli         zero, t0, 60
                  sraw         a6, s6, s2
1639:             c.subw       s0, s0
                  srliw        t5, s8, 15
                  remuw        tp, a5, ra
                  srai         s7, a1, 12
                  divw         s10, s9, s10
                  c.add        t0, s2
                  c.lui        s5, 18
1646:             mul          s1, t1, a3
                  c.subw       a3, s0
                  c.addi16sp   sp, -16
                  c.nop
                  remuw        a3, s5, a0
                  mulhsu       s10, t3, s9
                  slti         sp, s4, -267
                  c.addi16sp   sp, 432
                  addw         s6, s7, t3
1655:             blt          s5, a1, 1668f
                  div          a2, t2, s0
                  la           s1, region_1+842 #start riscv_hazard_instr_stream_12
                  lh           t6, -780(s1)
                  lb           s8, -214(s1)
                  srliw        s6, gp, 2
                  sb           s6, -39(s1)
                  c.or         a0, a0
                  sraw         s8, gp, gp
                  slliw        gp, a0, 15
                  lhu          s6, -724(s1)
                  sb           t6, -165(s1)
                  nop
                  subw         s4, gp, s6
                  ld           t6, 94(s1)
                  lhu          s8, 734(s1)
                  lwu          s6, 806(s1)
                  srliw        s4, s6, 9
                  addi         s8, s6, -1695
                  lb           gp, 906(s1)
                  sraw         s4, t6, s8
                  lhu          t6, 772(s1)
                  lbu          s8, -262(s1)
                  srlw         gp, s4, s6
                  sb           t6, -295(s1) #end riscv_hazard_instr_stream_12
                  sraw         t6, a0, t6
                  srl          s4, t0, s0
                  c.nop
                  bne          sp, a0, 1677f
                  c.srli       a0, 22
                  rem          a3, a1, a1
                  mul          gp, zero, a1
                  div          s0, s9, t0
                  divw         t2, a4, t6
                  bne          t5, s2, 1668f
                  mul          a6, s11, s1
1668:             addiw        s8, t3, 1994
                  bltu         s1, s8, 1672f
                  c.addi       a6, 7
                  divw         s5, a4, s4
1672:             slti         s4, s6, 1529
                  divw         t5, s4, a2
                  bge          t3, s6, 1690f
                  auipc        t1, 14458
                  c.mv         t1, gp
1677:             c.or         a1, a2
                  divw         s0, s6, t5
                  c.addi16sp   sp, -16
                  addiw        s5, a4, 1352
                  sub          a3, s8, a3
                  la           sp, region_1+455 #start riscv_load_store_hazard_instr_stream_16
                  lb           t0, 11(sp)
                  divw         s2, t1, t2
                  andi         zero, s5, -1729
                  xori         t0, s8, -1518
                  sb           gp, -54(sp)
                  srli         s5, a4, 16
                  sb           s2, -26(sp)
                  sb           s0, -36(sp)
                  xor          t6, s1, a0
                  lbu          s2, -52(sp)
                  sb           a1, -52(sp)
                  sb           s3, -54(sp)
                  lbu          s5, -30(sp)
                  lh           t1, 39(sp)
                  lbu          s11, 42(sp) #end riscv_load_store_hazard_instr_stream_16
                  slli         s5, sp, 33
                  slt          gp, s9, a5
                  sll          s2, t2, t6
                  c.mv         a2, s5
                  sltu         gp, t6, s3
                  divu         a6, a2, t4
                  blt          a0, s5, 1695f
                  xori         t6, a0, -748
1690:             sra          s3, t4, s10
                  divuw        a0, t6, s11
                  div          t5, t0, s4
                  xor          s10, zero, s6
                  divw         s10, s4, t2
1695:             divw         s6, s9, gp
                  sllw         s2, s2, t3
                  c.subw       s0, a0
                  c.xor        a1, a0
                  addi         s6, a0, 1117
                  srl          s2, s6, s9
                  remuw        s10, s6, a7
                  c.sub        a3, a3
                  c.add        a0, gp
                  remu         t1, t1, s7
                  srli         s10, s10, 10
                  c.bnez       a3, 1718f
                  c.addi16sp   sp, -16
                  c.bnez       a1, 1726f
                  xori         s2, s1, -1110
                  slt          gp, a2, s7
                  bne          t4, s8, 1713f
                  and          t0, t5, tp
1713:             andi         s1, gp, -212
                  c.subw       a3, a2
                  addiw        t6, a0, -1404
                  srai         gp, t5, 4
                  xori         a3, t6, -1922
1718:             slt          s2, t1, t6
                  addi         s2, gp, -1685
                  addiw        zero, t0, -1320
                  slt          s1, t6, s1
                  xori         a4, s10, -1824
                  c.nop
                  c.addi4spn   s0, sp, 624
                  sraiw        s11, gp, 23
1726:             slli         a1, s10, 10
                  c.beqz       a1, 1728f
1728:             c.addiw      a1, -1
                  mulhsu       t1, a0, s10
                  c.li         t5, 0
                  slt          a7, t0, s3
                  c.xor        s1, a1
                  c.addiw      s10, 28
                  mul          s7, a0, t0
                  addiw        s7, a0, -473
                  c.sub        s0, a0
                  subw         s11, a1, t1
                  c.sub        a0, a5
                  srli         ra, s1, 2
                  c.and        a4, a0
                  srliw        s4, s4, 31
                  and          t6, a7, t4
                  div          ra, gp, s7
                  mul          a0, a2, s0
                  c.srli       a0, 17
                  subw         s5, s9, s1
                  c.beqz       s1, 1750f
                  bge          t5, t4, 1762f
                  c.srai       s1, 1
1750:             auipc        s4, 715595
                  c.li         a1, 16
                  bge          s7, a5, 1755f
                  sub          a1, t4, a6
                  c.srai       s1, 16
1755:             slli         s0, t2, 15
                  slti         ra, a6, 246
                  c.srai       a0, 25
                  sra          s1, s6, a4
                  divw         t4, ra, t3
                  bge          tp, zero, 1767f
                  c.addi16sp   sp, 256
1762:             nop
                  mulhu        a3, sp, a7
                  mul          t5, t6, t1
                  or           s3, gp, t3
                  c.sub        s0, s0
1767:             slt          s4, zero, s0
                  mulhu        t5, s11, s7
                  remw         s0, s11, tp
                  sraw         a2, t3, sp
                  c.subw       a1, s0
                  xori         a2, s11, -1814
                  c.lui        s8, 30
                  slli         t0, ra, 37
                  c.sub        s1, a3
                  addi         s8, s11, -1406
                  c.addi4spn   s1, sp, 144
                  sub          s6, tp, t6
                  addiw        s10, a3, 494
                  xori         t4, s7, -589
                  c.beqz       a3, 1799f
                  mulh         s3, s6, a0
                  addw         ra, s0, a2
                  sltiu        a7, tp, 918
                  mulh         zero, t5, a6
                  c.and        a0, a0
                  c.addw       s1, a0
                  slliw        t0, t5, 10
                  bltu         a5, s7, 1802f
                  beq          t4, sp, 1806f
                  srai         s11, s11, 4
                  c.addiw      t1, -1
                  sllw         s10, s4, s4
                  c.and        a3, a0
                  addw         zero, a6, s5
                  srlw         s7, s0, s11
                  sraw         a3, s8, s3
                  xor          t6, t1, a1
1799:             ori          s4, t6, 949
                  bgeu         s11, s10, 1814f
                  c.sub        a0, a2
1802:             addw         s3, a6, t2
                  remw         tp, a2, t5
                  srai         t0, a6, 9
                  c.addi4spn   a1, sp, 144
1806:             c.nop
                  divw         s5, t1, s10
                  c.addi16sp   sp, -16
                  bgeu         s8, s8, 1816f
                  bltu         a7, s0, 1822f
                  c.addi4spn   s1, sp, 176
                  sll          a0, gp, t1
                  c.add        s6, a4
1814:             add          zero, s8, a6
                  c.addw       a1, a2
1816:             xori         a3, s6, 1570
                  mulhsu       s0, a5, a4
                  add          a6, tp, a0
                  c.subw       a4, s0
                  c.addi4spn   a0, sp, 336
                  c.or         a1, a0
1822:             sltu         a7, a5, t3
                  addw         gp, s4, a5
                  slliw        t5, s10, 15
                  ori          a0, t3, -1548
                  add          s3, s5, s0
                  mulw         s4, a5, a0
                  addi         ra, a1, -238
                  srlw         sp, s0, s4
                  blt          t3, tp, 1835f
                  c.addi16sp   sp, -16
                  divuw        ra, t0, a6
                  remw         s2, s11, a3
                  c.addi4spn   s1, sp, 192
1835:             divw         s2, t2, s10
                  addi         a3, a0, 34
                  lui          s7, 347801
                  addi         s3, s3, -1402
                  slliw        t4, a5, 2
                  remw         s2, t1, s2
                  c.and        s1, a3
                  c.mv         s8, a6
                  xori         s0, t2, -46
                  and          ra, a0, sp
                  bltu         a4, t3, 1852f
                  sra          t0, t2, t3
                  addiw        t0, s7, -839
                  remw         a6, s0, s1
                  subw         a7, a1, ra
                  sraiw        a7, s7, 31
                  and          sp, s6, zero
1852:             mulw         s3, s1, t2
                  addi         t4, a6, -1001
                  c.srli       a1, 5
                  divuw        s3, s8, a3
                  mul          s7, a0, t6
                  srai         s5, s3, 38
                  c.srli       s1, 9
                  addi         s3, s4, 1169
                  addiw        zero, s11, 1172
                  blt          ra, s4, 1870f
                  or           t5, s9, s7
                  c.beqz       a1, 1877f
                  c.sub        a1, a1
                  auipc        s6, 404506
                  addi         s6, a4, 709
                  mulh         s10, a4, a4
                  bgeu         ra, s6, 1887f
                  addi         a7, s1, 1876
1870:             c.addw       a1, a0
                  bge          t1, gp, 1891f
                  xori         sp, s6, -29
                  divu         gp, t6, t6
                  c.addiw      a3, -1
                  bge          tp, t6, 1888f
                  srlw         a6, t1, t2
1877:             sraiw        a1, a2, 14
                  srlw         s0, zero, a7
                  sllw         a3, a4, t3
                  c.sub        a4, s1
                  beq          s7, a3, 1890f
                  bge          t1, a6, 1894f
                  sraiw        t1, a2, 27
                  sraiw        a7, a5, 1
                  c.bnez       a0, 1904f
                  srlw         a2, a1, tp
1887:             c.addi       s2, 30
1888:             mulhu        s1, t0, sp
                  and          sp, s11, t6
1890:             mulw         s5, a4, sp
1891:             sltiu        tp, a4, 1020
                  slti         s3, ra, -768
                  slt          s3, t5, t3
1894:             c.sub        a1, a5
                  or           t2, s11, s11
                  sra          s11, t6, t3
                  sll          s1, a2, s0
                  sllw         t1, s9, t2
                  lui          a6, 839359
                  div          s0, t3, t2
                  or           s8, s6, t0
                  divu         s4, t3, s8
                  c.slli       s4, 9
1904:             c.or         a3, a4
                  c.srli       a2, 9
                  add          a0, tp, a7
                  c.srli       s0, 6
                  divuw        t5, t3, a1
                  c.bnez       s0, 1920f
                  bgeu         s0, s8, 1918f
                  slli         t0, s7, 51
                  lui          zero, 188730
                  c.lui        t6, 1
                  sra          s4, a0, t4
                  or           t1, t2, t6
                  srai         a1, s3, 42
                  xori         a2, a4, -1542
1918:             srl          s5, s7, s3
                  c.addi16sp   sp, -16
1920:             mulw         t4, s7, s9
                  sub          a3, gp, a6
                  addw         sp, s10, a6
                  srlw         a7, s9, t2
                  addi         a6, gp, -1221
                  andi         s5, a2, -1093
                  slli         sp, s11, 38
                  c.li         s8, -1
                  c.addw       a2, s1
                  lui          tp, 502089
                  slti         a1, t2, -1600
                  divuw        t2, s8, s3
                  bltu         s0, s4, 1942f
                  sraw         t4, s10, t2
                  c.addiw      s5, -1
                  c.bnez       a1, 1937f
                  sltiu        s5, a3, -1537
1937:             slli         zero, a2, 26
                  sllw         a6, a5, t3
                  mul          zero, t5, a3
                  addi         s0, gp, -722
                  bge          gp, t4, 1944f
1942:             srai         t2, s7, 46
                  c.addw       s0, a5
1944:             c.beqz       a2, 1960f
                  c.add        s8, ra
                  mulh         t4, s2, a3
                  lui          s3, 401630
                  divw         t4, a4, a4
                  c.slli       ra, 24
                  c.li         t6, -1
                  c.mv         t1, a0
                  addi         s0, t3, -1589
                  rem          t5, s1, a2
                  slti         s8, s0, -743
                  bge          a2, t5, 1967f
                  subw         s11, s2, a5
                  srliw        a4, s3, 28
                  c.mv         s1, a0
                  mulw         sp, zero, a6
1960:             bge          sp, s3, 1977f
                  xor          a7, a4, t6
                  srlw         a7, a1, t1
                  remuw        s5, s1, a6
                  slt          s7, s2, a5
                  c.or         a0, a2
                  ori          t6, t5, -1770
1967:             sraiw        a1, gp, 17
                  xor          t2, t5, a7
                  divw         a6, s9, a7
                  c.andi       a0, 16
                  c.or         a4, a4
                  mulhu        a7, t6, s2
                  c.and        a4, s1
                  blt          sp, a3, 1990f
                  sltiu        s6, ra, 169
                  c.andi       a3, -1
1977:             c.addi       s4, 18
                  mulhu        s2, gp, s7
                  mulhsu       s8, s4, sp
                  subw         s11, s4, t2
                  or           a1, t4, ra
                  xori         s3, a2, -239
                  subw         a0, t3, s6
                  c.add        a0, a6
                  sll          t5, s6, s0
                  c.lui        a7, 21
                  addw         s6, s7, zero
                  mul          zero, a2, a3
                  sltu         a1, a5, s9
1990:             beq          tp, a5, 1992f
                  and          s8, t0, s8
1992:             divuw        a1, a7, t4
                  c.and        a1, a2
                  remu         a0, s3, a1
                  c.slli       a0, 1
                  c.beqz       a4, 1998f
                  subw         t5, a5, s11
1998:             addiw        s6, t5, -611
                  c.addi16sp   sp, 32
                  slli         s7, ra, 52
                  c.and        a2, a0
                  c.lui        s0, 14
                  bltu         s4, t2, 2004f
2004:             srai         t6, t2, 7
                  addiw        gp, a1, -1346
                  remu         sp, t4, s1
                  auipc        a3, 519942
                  srl          t1, tp, s9
                  divu         s8, t4, s6
                  or           ra, s4, s5
                  c.addi16sp   sp, -16
                  c.srli       a1, 12
                  div          tp, s5, t2
                  bge          a0, s2, 2021f
                  addi         s4, s4, 1173
                  srl          t5, a2, s1
                  srli         a2, a4, 46
                  c.and        s1, s0
                  c.sub        s0, a1
                  c.slli       a1, 27
2021:             addiw        s11, s9, 1327
                  or           a0, s1, t0
                  c.slli       s4, 4
                  addi         s8, t0, 281
                  addi         t5, zero, -273
                  srlw         t4, t5, s0
                  sltiu        a3, a5, 1534
                  c.addi4spn   a2, sp, 32
                  subw         gp, s0, s6
                  slliw        ra, s4, 26
                  sraiw        s7, a1, 4
                  c.subw       a2, a5
                  srli         s2, t2, 62
                  add          s4, t0, a6
                  sll          t0, a2, a2
                  mulh         s0, a2, s3
                  c.xor        a1, a3
                  mulhsu       s7, a7, a1
                  ori          gp, t3, 1812
                  mulhsu       s2, s11, s5
                  ori          t2, a5, 1516
                  c.addi       t6, 2
                  divw         a7, t0, s10
                  remw         zero, s10, s7
                  c.addw       s0, a3
                  andi         zero, s9, -223
                  sub          s6, s0, t2
                  mulhsu       a4, ra, t6
                  xor          sp, t0, t5
                  bge          s8, t5, 2064f
                  nop
                  beq          t2, s11, 2054f
                  srlw         s8, t3, t1
2054:             remuw        s10, zero, s5
                  srli         a2, zero, 31
                  divw         s1, s1, t0
                  c.sub        a4, a5
                  addiw        a4, s5, -2038
                  sra          gp, zero, a4
                  beq          t6, s8, 2068f
                  srai         a4, s5, 35
                  bgeu         sp, zero, 2075f
                  srlw         gp, gp, a0
2064:             divuw        s7, s4, t0
                  bgeu         s0, s9, 2084f
                  xori         s8, a5, -1277
                  srlw         s4, t4, s2
2068:             c.and        a0, a1
                  ori          a4, ra, 700
                  divu         t5, t6, s11
                  remw         gp, s11, s9
                  sltiu        s10, s7, 538
                  and          t1, s11, gp
                  remu         t4, s10, ra
2075:             remu         s6, t3, t2
                  c.srli       a4, 28
                  c.srai       a2, 16
                  srlw         s5, s9, t2
                  divw         zero, a6, s6
                  c.srai       a4, 3
                  mulhu        s8, s1, s3
                  subw         t1, t1, a1
                  slliw        zero, zero, 29
2084:             remuw        a2, s9, sp
                  srli         a1, a4, 16
                  mulhu        s2, t6, s5
                  ori          t2, t2, -30
                  slli         s8, t5, 29
                  c.subw       a0, s0
                  xor          t5, a6, t6
                  add          tp, s1, t1
                  c.bnez       a0, 2110f
                  andi         ra, s3, -1388
                  slti         t5, gp, -1180
                  c.bnez       a0, 2102f
                  slli         a4, a3, 11
                  beq          a2, a0, 2117f
                  c.xor        a3, a1
                  sraw         s4, a7, a4
                  c.and        a4, a2
                  sllw         s11, a6, t4
2102:             or           a2, a5, a3
                  divuw        sp, a7, s6
                  andi         s8, zero, 1893
                  srlw         s10, t5, s5
                  c.srai       a1, 3
                  c.andi       a1, 8
                  remuw        ra, s6, a7
                  c.slli       t4, 25
2110:             bgeu         a4, t0, 2127f
                  blt          s11, s5, 2113f
                  slliw        s3, a2, 22
2113:             div          zero, t2, a0
                  c.li         t5, 12
                  xor          a0, s9, t1
                  c.srai       a0, 21
2117:             mulw         t1, t6, a4
                  c.mv         s7, tp
                  c.xor        a0, s1
                  c.mv         gp, s2
                  blt          s10, s8, 2137f
                  c.add        sp, a3
                  ori          s3, zero, 1940
                  and          a0, zero, ra
                  sub          s5, s11, a3
                  srai         t5, s11, 17
2127:             srli         s5, tp, 63
                  blt          a1, a0, 2137f
                  andi         a3, s0, 927
                  lui          s1, 816444
                  bltu         s4, s4, 2145f
                  c.or         a2, s1
                  c.lui        a3, 7
                  divw         s3, t3, s11
                  c.or         a4, a5
                  remuw        s2, s11, s0
2137:             c.addw       a1, a4
                  c.addw       s1, a1
                  srlw         s6, t2, t1
                  addw         zero, t0, s5
                  srliw        t4, ra, 7
                  c.beqz       s0, 2145f
                  c.or         s0, a5
                  bltu         t1, s3, 2156f
2145:             c.addw       a1, s0
                  c.lui        a6, 2
                  divu         s5, gp, a1
                  c.sub        a0, a1
                  c.xor        a0, a3
                  sraiw        t2, s10, 14
                  bltu         t0, sp, 2163f
                  c.xor        s0, s0
                  c.beqz       a0, 2172f
                  sub          t4, a0, t2
                  c.srai       s0, 12
2156:             c.beqz       a4, 2172f
                  bge          a4, zero, 2164f
                  add          t2, sp, s6
                  mulhsu       s10, a6, s2
                  or           s0, a2, t1
                  addi         ra, a2, 1759
                  auipc        s2, 185207
2163:             c.or         s1, a0
2164:             divw         zero, sp, zero
                  remu         s11, s1, a1
                  addiw        a6, a4, 319
                  lui          a0, 462617
                  slt          s3, a7, s8
                  xor          s8, gp, s0
                  slliw        t6, a6, 9
                  c.bnez       a2, 2187f
2172:             c.or         s0, a2
                  sll          s4, s10, s0
                  or           s11, t6, t6
                  c.addw       a4, a1
                  c.addi4spn   s1, sp, 704
                  srai         s5, a0, 19
                  mul          a2, a1, a7
                  c.or         a4, a4
                  rem          s1, t1, t5
                  c.slli       tp, 4
                  srli         s4, t3, 47
                  c.li         s0, 15
                  mulhu        t2, a3, s10
                  c.add        s10, t1
                  bne          a3, t4, 2195f
2187:             sra          s11, a0, t1
                  c.bnez       s1, 2199f
                  c.or         s1, a1
                  rem          a7, tp, a1
                  c.slli       a4, 29
                  add          s0, a7, t2
                  mulh         t0, tp, s9
                  c.bnez       s1, 2195f
2195:             mulhu        s3, ra, t2
                  lui          s11, 988618
                  lui          s2, 253094
                  sraiw        gp, s1, 28
2199:             bgeu         gp, s11, 2212f
                  bne          s9, a6, 2210f
                  srai         t6, t4, 38
                  bge          a0, a1, 2214f
                  divu         tp, s9, a2
                  andi         zero, t4, 466
                  slliw        t0, t0, 13
                  add          sp, s4, s9
                  addi         s4, zero, 1933
                  bge          a3, s9, 2210f
                  lui          s2, 955745
2210:             subw         s4, s4, t5
                  slliw        t6, s4, 19
2212:             slti         s4, gp, -494
                  mul          tp, s10, t6
2214:             xor          a7, s9, s1
                  addi         t0, a0, -172
                  bne          t3, zero, 2221f
                  beq          s9, ra, 2220f
                  bltu         s6, s9, 2221f
                  c.addiw      s10, 26
2220:             c.li         t2, -1
2221:             xor          s11, sp, a0
                  auipc        a3, 504463
                  divu         t1, ra, t6
                  and          s2, a0, s2
                  lui          s10, 387057
                  addiw        a7, a4, -1102
                  mulw         t4, s4, s11
                  c.li         t4, -1
                  c.xor        a2, a0
                  c.addw       a1, a4
                  xor          a2, a2, a4
                  or           a7, sp, ra
                  sltiu        s4, a0, -1048
                  srai         t5, gp, 43
                  nop
                  bltu         t6, t0, 2239f
                  c.andi       a4, -1
                  sltu         a7, s4, s3
2239:             sra          s3, s3, s8
                  xori         s0, a4, 189
                  c.or         a0, s1
                  c.srli       a4, 27
                  auipc        t6, 395692
                  slti         a6, s7, 1141
                  sub          t5, s6, t5
                  c.li         s7, 10
                  c.li         s0, 7
                  divu         a3, a6, t1
                  auipc        s6, 569254
                  bne          t6, a2, 2262f
                  slti         s6, t4, 605
                  rem          s1, s6, t2
                  slt          t4, sp, a6
                  c.addi4spn   s0, sp, 448
                  bne          t6, a5, 2268f
                  blt          a5, t5, 2258f
                  remu         a4, s3, tp
2258:             c.addi       t0, 31
                  mul          tp, ra, a1
                  mulhsu       a7, s11, sp
                  c.xor        a4, a1
2262:             c.add        s10, s9
                  slliw        a6, s9, 2
                  subw         t2, s6, t1
                  c.beqz       a2, 2267f
                  c.lui        a6, 5
2267:             c.nop
2268:             c.add        a3, s10
                  mulw         a3, s6, a3
                  slli         t2, gp, 16
                  c.srai       a3, 17
                  lui          tp, 620254
                  c.lui        s2, 27
                  ori          sp, s3, 871
                  divu         sp, s4, s1
                  srai         a0, t0, 20
                  addw         a0, s5, t5
                  add          gp, s9, s0
                  slli         t6, t6, 24
                  c.add        s2, s5
                  mulw         s10, a7, t4
                  beq          t2, t0, 2293f
                  lui          s1, 705523
                  rem          a6, a2, a2
                  c.slli       s6, 9
                  rem          t5, s8, s9
                  mulhsu       a4, s3, a2
                  xor          s10, gp, s7
                  slti         zero, t5, 1291
                  addw         sp, a3, s4
                  slliw        t5, t0, 3
                  c.and        a1, a4
2293:             c.mv         t4, a0
                  c.addiw      sp, -1
                  subw         t2, a7, s8
                  andi         a2, s5, 589
                  c.srai       a0, 20
                  slt          t1, s9, t4
                  auipc        s5, 954287
                  sraw         s1, t2, s0
                  sltu         a7, gp, t2
                  mulhu        gp, s9, s10
                  sraw         sp, s11, s7
                  srliw        s2, s10, 16
                  xor          s10, s0, a7
                  c.addiw      a7, 7
                  srliw        t0, s11, 3
                  nop
                  subw         a0, s7, s3
                  c.li         s3, 25
                  slliw        a3, a5, 16
                  c.slli       s8, 25
                  sltiu        a6, s5, -1519
                  c.addw       a4, a2
                  srli         s8, gp, 0
                  addiw        s4, t6, -1424
                  and          gp, s3, s8
                  bge          a2, a1, 2326f
                  c.addi16sp   sp, 96
                  addw         gp, s3, t1
                  sll          s0, t1, zero
                  sraw         t4, t2, ra
                  divw         t0, s3, s6
                  auipc        t1, 391199
                  la           ra, region_0+1318 #start load_store_instr_stream_0
                  la           t6, region_1+312 #start load_store_instr_stream_1
                  sb           s0, 39(ra)
                  lbu          t2, 983(t6)
                  lw           s11, 728(t6)
                  lb           s2, -125(t6)
                  lb           s11, -1239(ra)
                  sh           s9, 898(t6)
                  sb           s10, 644(t6)
                  lb           t0, -1075(ra)
                  lbu          t2, 626(ra)
                  lbu          s3, 677(t6)
                  lw           a4, 1220(t6) #end load_store_instr_stream_1
                  lh           s2, -1202(ra)
                  sb           t2, 677(ra) #end load_store_instr_stream_0
                  c.addi4spn   a3, sp, 304
2326:             c.addi4spn   a4, sp, 832
                  mulh         s8, gp, s1
                  sraw         a4, s10, a4
                  sltiu        a7, t1, -591
                  bne          s0, ra, 2339f
                  srli         t0, a5, 39
                  c.nop
                  mulhsu       t4, t4, s7
                  auipc        a4, 246988
                  div          s8, s2, a2
                  slliw        s7, s10, 30
                  mulhsu       a4, zero, a5
                  and          s1, t2, s6
2339:             c.addw       a3, a2
                  andi         sp, s9, -372
                  divu         s6, s1, t0
                  addiw        s8, t2, -531
                  c.mv         s0, a0
                  c.slli       t2, 8
                  srli         s0, s9, 32
                  bne          s7, s6, 2363f
                  c.srli       s1, 2
                  slt          sp, a6, t0
                  c.lui        s8, 30
                  remuw        a4, tp, s3
                  bge          s9, s3, 2356f
                  srliw        s10, t2, 20
                  c.lui        s11, 3
                  srai         s11, s2, 56
                  slti         a1, t6, -481
2356:             c.subw       s1, a0
                  add          a1, a4, a0
                  srl          t5, s4, t3
                  sltu         a6, s8, t6
                  c.srai       a4, 13
                  divuw        gp, s6, gp
                  c.addi       a2, -1
2363:             c.bnez       a2, 2373f
                  nop
                  c.beqz       a2, 2372f
                  slt          sp, t1, t2
                  slli         s11, a2, 2
                  c.li         s10, -1
                  bne          a7, zero, 2383f
                  add          tp, zero, s1
                  c.bnez       s1, 2383f
2372:             sub          t2, t1, gp
2373:             nop
                  slt          a2, ra, sp
                  c.bnez       s1, 2394f
                  div          t0, t5, gp
                  sllw         a2, t6, gp
                  sltu         t4, s9, s1
                  c.subw       a2, s1
                  nop
                  srli         t6, t6, 33
                  c.nop
2383:             slli         s3, gp, 17
                  c.sub        a4, a0
                  srai         a1, gp, 62
                  divw         gp, a6, t4
                  slli         sp, a7, 7
                  c.xor        s1, a1
                  mul          s11, t6, ra
                  mulh         s10, s5, s2
                  slti         zero, s1, 1996
                  bgeu         zero, gp, 2401f
                  addw         a6, s6, s11
2394:             c.addw       a1, a5
                  c.li         a4, -1
                  bge          s11, t2, 2408f
                  or           a4, zero, t2
                  div          t1, s4, zero
                  c.addi16sp   sp, -16
                  addw         s10, sp, t5
2401:             c.xor        a2, a1
                  sll          a3, s3, a3
                  bltu         s8, s3, 2419f
                  c.andi       a2, -1
                  ori          s2, a5, -852
                  c.addiw      a3, 14
                  sraw         a0, t4, a5
2408:             c.addi4spn   a2, sp, 928
                  bge          a6, tp, 2416f
                  sltiu        s0, t4, 238
                  c.srli       s0, 7
                  c.subw       s0, a2
                  or           t1, s8, a3
                  and          s0, a4, s10
                  sllw         a3, t1, s1
2416:             c.lui        gp, 30
                  mulhsu       s2, s8, a4
                  c.addi16sp   sp, 208
2419:             sub          a4, t3, a2
                  blt          t1, s0, 2440f
                  sltu         t0, a4, s4
                  c.bnez       a4, 2438f
                  div          s3, t6, zero
                  c.srai       s0, 18
                  mulhsu       a3, a6, s11
                  andi         s7, t4, -2044
                  mulw         tp, s1, a0
                  c.beqz       s0, 2430f
                  remu         sp, t5, s5
2430:             c.li         s3, -1
                  sraiw        t1, a4, 23
                  or           a3, gp, ra
                  bne          s5, t5, 2447f
                  divu         a2, t3, s4
                  c.srai       s0, 16
                  c.slli       t1, 7
                  srai         s7, s4, 13
2438:             c.beqz       a0, 2451f
                  lui          tp, 405604
2440:             c.li         t1, 4
                  bltu         a5, s9, 2459f
                  c.addiw      a7, 16
                  xor          t4, s9, a3
                  c.addw       a4, a4
                  slti         s6, s5, 85
                  add          t4, a6, s0
2447:             divw         s11, s4, s2
                  divu         a1, s1, a0
                  srli         s5, a3, 6
                  sraw         t0, a6, s7
2451:             c.addi4spn   a4, sp, 720
                  slli         s6, a4, 53
                  addiw        ra, a4, 908
                  beq          gp, s4, 2455f
2455:             c.slli       a0, 26
                  sraiw        a7, t6, 15
                  c.nop
                  xori         t0, a7, 609
2459:             c.add        s3, a5
                  srlw         ra, a6, gp
                  c.add        t0, s5
                  c.and        s1, a5
                  lui          t5, 382872
                  bgeu         s4, s1, 2483f
                  divw         a1, s8, t2
                  c.slli       t0, 31
                  c.and        a4, a3
                  sllw         a3, sp, t6
                  srli         a0, a5, 22
                  c.add        a2, t0
                  sub          gp, s10, s6
                  c.li         a1, 13
                  bgeu         t4, s0, 2480f
                  blt          a4, a1, 2490f
                  auipc        ra, 341703
                  c.addi       s3, -1
                  rem          s10, s11, zero
                  srai         tp, t0, 8
                  c.addi4spn   s1, sp, 656
2480:             c.addw       a3, a3
                  c.addi       a6, -1
                  c.or         a4, a5
2483:             sll          ra, a3, a5
                  beq          s11, s10, 2501f
                  c.xor        a3, a5
                  srl          s11, t6, a3
                  c.sub        a1, a2
                  c.nop
                  c.mv         s6, a0
2490:             sltiu        s1, s7, -1951
                  srli         gp, tp, 61
                  srliw        s3, ra, 11
                  or           s11, s9, zero
                  c.addw       s0, a2
                  mulhu        s5, t0, ra
                  c.add        s6, sp
                  sraiw        zero, tp, 24
                  or           s11, t5, a7
                  auipc        tp, 354196
                  or           t4, s0, gp
2501:             rem          ra, a0, s10
                  c.addw       s1, a4
                  addi         tp, a1, -1281
                  beq          s3, t6, 2511f
                  la           sp, region_0+889 #start riscv_load_store_rand_instr_stream_13
                  lbu          s5, 1004(sp)
                  remw         s1, a1, s5
                  lb           s4, 534(sp)
                  c.nop
                  lbu          a2, 946(sp)
                  lw           a7, -581(sp)
                  c.sub        a4, a2
                  xori         s5, s6, -238
                  sw           a6, 43(sp)
                  lh           tp, 513(sp)
                  lb           tp, 691(sp)
                  sra          s0, t4, gp
                  sra          s3, gp, t6
                  lbu          s1, 280(sp)
                  lb           s11, 782(sp)
                  c.or         a2, a1
                  c.subw       a2, a3
                  sw           tp, 347(sp)
                  add          gp, s2, a4
                  lh           zero, 381(sp)
                  sub          t4, t3, s4
                  sh           a6, 901(sp) #end riscv_load_store_rand_instr_stream_13
                  c.bnez       s1, 2519f
                  sltu         zero, s1, s3
                  nop
                  divw         s8, t4, t5
                  remw         a7, t2, t0
                  or           t5, a4, s3
2511:             srai         s7, t2, 46
                  c.mv         s10, sp
                  c.bnez       a2, 2522f
                  c.subw       a4, a4
                  c.bnez       s0, 2520f
                  c.beqz       s1, 2529f
                  addi         s10, s8, 381
                  c.slli       s10, 24
2519:             divu         s2, s7, t0
2520:             rem          a3, a2, s8
                  bne          t5, ra, 2537f
2522:             bltu         t3, s2, 2525f
                  c.add        s8, s1
                  slliw        ra, t1, 25
2525:             addi         t2, sp, -1804
                  lui          t4, 657624
                  addiw        t2, a6, 283
                  c.srli       a4, 9
2529:             sraw         a1, s3, a2
                  c.and        s0, s0
                  c.mv         s7, t5
                  bge          t5, a7, 2535f
                  mul          a3, s3, a3
                  divw         t1, s9, s7
2535:             c.srai       a2, 25
                  lui          t5, 660346
2537:             sll          s0, t1, s6
                  c.srli       a3, 20
                  c.or         a4, a3
                  c.addi16sp   sp, -16
                  c.mv         a3, s7
                  c.srli       s1, 12
                  c.and        a0, a2
                  c.and        s0, s1
                  sll          s10, s5, s8
                  andi         a0, s1, -1780
                  c.nop
                  slli         ra, t6, 32
                  remw         t5, s11, t1
                  c.sub        s0, a0
                  c.addi16sp   sp, 464
                  mulw         s10, s6, s10
                  remw         a7, tp, s3
                  mulhsu       s5, s11, t6
                  sraiw        a4, s5, 14
                  c.andi       s1, 7
                  c.or         a3, a1
                  c.addi       a1, 16
                  addw         t0, ra, t5
                  c.lui        s1, 9
                  mul          a7, t1, t1
                  beq          s9, ra, 2572f
                  rem          s8, t1, a0
                  sra          tp, zero, ra
                  auipc        s6, 479572
                  srli         sp, s4, 38
                  lui          tp, 825391
                  sltu         ra, gp, a3
                  remuw        s7, a6, a7
                  ori          a7, s11, -819
                  c.srai       a0, 17
2572:             srli         s5, t6, 48
                  c.li         a0, 31
                  mulh         gp, s10, t2
                  sll          a3, ra, s2
                  c.nop
                  c.mv         tp, s8
                  addi         a7, a0, -1359
                  c.beqz       a1, 2597f
                  sltiu        a3, s7, -876
                  addw         t0, a5, gp
                  addw         s0, s9, sp
                  addiw        s11, t2, 1526
                  addw         ra, s6, s11
                  sll          a1, s3, ra
                  c.addi16sp   sp, -16
                  remu         t6, s5, a2
                  bne          tp, t0, 2604f
                  sraw         ra, s2, t3
                  srlw         t2, tp, tp
                  or           s0, s6, sp
                  c.or         s0, a3
                  nop
                  sraw         s8, a4, s10
                  div          s7, s2, s3
                  slt          t5, s7, s9
2597:             bgeu         s2, s8, 2610f
                  mulhu        a1, sp, t5
                  c.li         s10, -1
                  c.lui        s11, 2
                  c.mv         s3, a4
                  srli         sp, a3, 46
                  nop
2604:             slt          t6, s3, t3
                  beq          a5, ra, 2625f
                  mulhsu       s3, t0, s7
                  rem          zero, t1, t1
                  add          sp, gp, gp
                  or           t5, a7, a2
2610:             mulhu        t0, a6, t1
                  div          s1, a0, ra
                  remuw        s3, t3, t4
                  sltu         s2, a7, a7
                  c.nop
                  beq          s7, t4, 2616f
2616:             slti         s1, t1, -2002
                  mul          a7, ra, t5
                  bltu         s7, a2, 2637f
                  c.li         ra, 31
                  slliw        a4, a3, 31
                  c.mv         s2, tp
                  divu         a4, sp, gp
                  add          a7, t0, a1
                  sra          s0, s0, a5
2625:             addi         s6, a1, -1185
                  divw         s5, tp, ra
                  xori         s10, s2, -824
                  divu         s11, t2, s5
                  c.or         s0, s0
                  c.addi       tp, -1
                  remuw        gp, a2, a5
                  srl          s10, t0, s9
                  c.add        a4, a0
                  c.li         s2, 7
                  c.or         a0, s1
                  andi         t0, a2, -1105
2637:             c.addw       s1, s1
                  and          t1, t2, t3
                  remu         s2, t3, a0
                  c.add        s11, s6
                  or           t2, s0, a1
                  c.subw       a4, s0
                  c.addi16sp   sp, 416
                  c.add        s4, s1
                  srai         s6, a7, 59
                  mulh         a4, a2, s5
                  auipc        zero, 84294
                  bgeu         a7, s6, 2650f
                  and          s4, t4, t1
2650:             sra          s3, t2, s4
                  sraw         t6, a3, s7
                  or           zero, a7, tp
                  srlw         s8, a1, a0
                  sraiw        a4, s1, 4
                  c.sub        s0, a3
                  mul          sp, t6, s4
                  addi         a7, t1, 853
                  or           a1, a0, a4
                  mulhu        a3, a2, s0
                  c.sub        a0, a0
                  sll          tp, t3, s0
                  divuw        a4, ra, t3
                  c.srli       a3, 1
                  remu         gp, t4, s11
                  andi         t2, tp, 160
                  la           a6, amo_0+8 #start riscv_amo_instr_stream_4
                  la           a3, amo_0+16
                  amoxor.w.aq   zero, tp, (a6)
                  amomax.d      s10, tp, (a6)
                  divuw        gp, tp, s11
                  amoswap.d.aq  zero, s5, (a3)
                  amomin.d.rl   a4, a4, (a3)
                  amominu.d.rl  a0, t0, (a3)
                  amomaxu.w.rl  t6, s11, (a6)
                  amoxor.d.aq   t2, t3, (a6)
                  amomax.d.rl   t1, a7, (a6) #end riscv_amo_instr_stream_4
                  c.or         a4, a2
                  slt          t2, t4, t4
                  c.addi       s3, 2
                  divuw        t6, t4, s3
                  andi         a0, t4, 1380
                  c.lui        a2, 1
                  or           s2, a2, s7
                  c.or         s0, s0
                  srli         sp, a3, 34
                  c.srai       a2, 22
                  c.or         a4, a5
                  divw         t5, s8, s8
                  sra          a4, s0, zero
                  auipc        t1, 736765
                  slti         a3, s1, 1958
                  c.li         t5, 5
                  slti         sp, t2, -107
                  sraw         s0, a0, t6
                  c.srli       a1, 9
                  sra          ra, t0, zero
                  mulhsu       a3, s10, sp
                  mulw         s7, s6, t4
                  c.sub        s1, a1
                  bne          t2, s7, 2701f
                  slliw        s7, a5, 24
                  beq          s7, s0, 2699f
                  c.add        t4, a4
                  remuw        t2, s2, s10
                  sraiw        t0, ra, 20
                  srli         t4, t1, 19
                  div          s7, gp, t4
                  slliw        a2, s7, 14
                  mul          a2, s4, s10
2699:             ori          s0, tp, -558
                  xori         s0, s4, 1953
2701:             beq          a7, s4, 2703f
                  srli         t4, s0, 4
2703:             div          s6, s5, zero
                  srl          t1, gp, t3
                  c.addi16sp   sp, -16
                  c.xor        a1, a0
                  sub          t6, t2, t6
                  subw         s2, s1, s7
                  nop
                  sub          s3, a5, a7
                  sltu         sp, s2, s5
                  or           s6, a4, a6
                  divuw        t5, t2, tp
                  srlw         t1, s7, zero
                  sraw         a0, s10, t1
                  blt          a0, a6, 2728f
                  c.sub        a4, a3
                  c.srli       s1, 20
                  remuw        sp, t6, a2
                  c.addiw      a3, 7
                  srl          zero, t5, t4
                  c.addi16sp   sp, -16
                  c.xor        a3, a1
                  c.addi4spn   a0, sp, 240
                  xor          s10, a5, s1
                  divuw        a4, t0, s5
                  slliw        t5, sp, 7
2728:             remw         sp, t3, a3
                  sraiw        sp, s10, 2
                  sraiw        t4, s1, 23
                  c.addi       t0, 8
                  c.xor        a3, a4
                  nop
                  sltiu        s6, tp, 1744
                  c.bnez       a3, 2751f
                  c.mv         s3, t5
                  ori          ra, t3, -23
                  c.mv         a3, s10
                  srliw        t0, s0, 2
                  sllw         s8, s6, s4
                  sraiw        zero, s11, 22
                  divu         t2, ra, s10
                  c.addi4spn   s1, sp, 160
                  sraiw        s1, t6, 6
                  slt          t5, t3, t1
                  sra          s7, gp, a5
                  div          s10, s6, t4
                  srl          t0, t3, t5
                  la           sp, region_0+1965 #start riscv_load_store_hazard_instr_stream_1
                  lb           s4, -167(sp)
                  sh           a3, -167(sp)
                  lbu          s0, -167(sp)
                  lb           t4, -59(sp)
                  lb           a2, -103(sp)
                  lb           a0, -163(sp)
                  lhu          s1, -163(sp)
                  sw           a3, -229(sp)
                  slti         a6, s5, -391
                  lbu          gp, -46(sp)
                  c.addi       s8, -1
                  lbu          s0, -46(sp)
                  lbu          s10, -114(sp)
                  c.add        s1, t6
                  lwu          ra, -253(sp)
                  subw         s3, t2, t1
                  lwu          s7, -253(sp)
                  lw           gp, -253(sp) #end riscv_load_store_hazard_instr_stream_1
                  c.addi16sp   sp, -16
                  c.li         t5, -1
2751:             c.li         s6, -1
                  srliw        t4, t3, 9
                  addw         gp, a5, a0
                  srliw        a1, t4, 10
                  c.and        a3, a3
                  sub          s1, s4, s0
                  c.add        a6, s7
                  c.addi4spn   s0, sp, 592
                  c.nop
                  c.add        tp, s10
                  c.li         a6, 29
                  sra          tp, a5, s3
                  slti         s2, t3, 2037
                  andi         t6, t5, 376
                  c.slli       s4, 10
                  blt          s7, a0, 2780f
                  c.nop
                  c.li         s1, 18
                  c.slli       s6, 10
                  mulw         s8, t0, s10
                  c.or         a1, s1
                  c.xor        a1, a5
                  nop
                  c.xor        s1, a5
                  divuw        s10, a5, s5
                  sraiw        zero, s2, 4
                  addiw        a6, s5, -1009
                  bltu         a6, t4, 2780f
                  c.li         sp, 7
2780:             c.sub        a3, a3
                  srai         a3, s1, 29
                  auipc        a3, 11501
                  srli         ra, s1, 1
                  c.srai       a1, 27
                  c.nop
                  auipc        s0, 561161
                  addw         s2, s3, a1
                  sub          t2, a3, s5
                  andi         s5, s0, -912
                  mulhu        ra, t2, a4
                  c.bnez       a0, 2800f
                  xor          a7, s5, s9
                  auipc        a2, 233313
                  divu         t4, gp, a7
                  remu         a7, a4, s1
                  c.subw       a0, a4
                  c.subw       a1, a2
                  addiw        a2, a2, 684
                  c.mv         a2, s6
2800:             auipc        zero, 863267
                  c.or         a1, a0
                  and          t1, s5, s5
                  slli         s10, s11, 54
                  srl          s6, gp, s1
                  c.add        s11, ra
                  mulh         a6, sp, s11
                  slti         ra, s6, 1243
                  slli         a7, t0, 36
                  c.add        sp, s4
                  c.subw       a2, a0
                  srlw         a1, s1, a5
                  bgeu         gp, t3, 2831f
                  c.addi4spn   a0, sp, 560
                  sraw         s2, t5, a0
                  or           t2, t0, t1
                  c.addi4spn   a3, sp, 112
                  remw         a6, a5, a7
                  divu         tp, tp, zero
                  lui          a0, 280102
                  sraw         s7, ra, gp
                  c.addi       s4, -1
                  sll          t2, ra, t6
                  remuw        s0, a1, zero
                  c.subw       s1, s1
                  auipc        t6, 550902
                  auipc        s0, 915595
                  c.addw       a2, a2
                  c.addi4spn   a3, sp, 960
                  remw         t1, s8, s6
                  and          s6, s6, s10
2831:             remuw        a7, t2, s8
                  slli         a4, a1, 32
                  sltiu        s5, t4, 479
                  c.or         a0, a2
                  c.addi4spn   a0, sp, 976
                  c.beqz       a4, 2847f
                  c.srli       a4, 17
                  sub          t5, s9, zero
                  div          s1, t0, s0
                  c.xor        a0, s1
                  c.addi16sp   sp, 256
                  c.lui        s8, 22
                  ori          tp, s3, 1336
                  divu         s11, s8, a2
                  c.add        t5, s7
                  xor          t5, s10, tp
2847:             c.nop
                  la           s3, region_0+424 #start load_store_instr_stream_0
                  la           a6, region_0+72 #start load_store_instr_stream_2
                  la           t5, region_0+552 #start load_store_instr_stream_1
                  lh           a0, -48(a6)
                  sh           sp, -102(t5)
                  lb           a2, 63(t5)
                  lhu          s10, 18(a6)
                  lbu          s11, 13(s3)
                  sb           s8, -197(t5)
                  sb           s7, -31(a6)
                  sb           gp, 57(s3)
                  lh           s8, -26(a6)
                  lb           t6, -132(t5)
                  lbu          s10, -21(a6)
                  sb           gp, 210(t5)
                  sb           s3, -43(s3)
                  lhu          a2, -22(a6)
                  sb           t4, -21(t5) #end load_store_instr_stream_1
                  lh           a3, 10(s3)
                  sd           ra, 32(a6)
                  sb           s10, 53(a6)
                  sh           s9, 54(a6) #end load_store_instr_stream_2
                  lbu          s6, -28(s3) #end load_store_instr_stream_0
                  bgeu         t6, t6, 2855f
                  remu         s7, s6, s6
                  c.addiw      s2, 15
                  c.sub        s0, a1
                  mulhu        a2, a3, t0
                  remuw        s1, t1, a1
                  c.beqz       a0, 2861f
2855:             c.beqz       s1, 2867f
                  addiw        t0, t5, -1117
                  xor          tp, t2, a1
                  remuw        s11, sp, s10
                  c.slli       a7, 28
                  srliw        a4, t0, 9
2861:             addi         s3, s11, -1731
                  slliw        t5, s0, 9
                  c.slli       gp, 15
                  slti         s4, s4, -375
                  c.beqz       s1, 2884f
                  divw         gp, s6, t4
2867:             div          a0, gp, t5
                  remw         a4, t2, s6
                  sra          s10, gp, a5
                  sraiw        s0, s4, 30
                  c.nop
                  bgeu         a0, s5, 2875f
                  sub          gp, zero, s0
                  c.srli       s1, 11
2875:             sra          s5, a1, s7
                  c.li         a2, -1
                  nop
                  c.addiw      tp, -1
                  c.andi       a3, -1
                  srli         t2, s9, 44
                  sra          a4, s11, tp
                  srli         s2, t0, 26
                  addw         s8, t5, s9
2884:             srlw         a2, tp, gp
                  sra          s1, t1, s8
                  addi         a1, ra, 1071
                  xor          s5, gp, t4
                  c.addiw      t6, -1
                  remuw        a0, a0, t6
                  div          a1, t0, a2
                  sltu         t2, a4, s5
                  mulw         s6, a1, ra
                  addi         s8, a5, -1450
                  and          sp, s7, a2
                  sraw         s6, s1, a7
                  mulw         s6, t3, s4
                  nop
                  bgeu         t5, sp, 2900f
                  sra          s6, t3, a5
2900:             c.addiw      a3, -1
                  bltu         a0, a5, 2913f
                  c.addi4spn   a3, sp, 288
                  c.sub        a2, a0
                  bge          a3, a0, 2914f
                  c.andi       a0, 3
                  divw         s7, s10, t6
                  beq          s8, a0, 2923f
                  addi         s10, t0, 742
                  c.sub        a1, a5
                  srliw        t6, a5, 7
                  c.xor        s1, a0
                  divu         a4, a7, a0
2913:             c.and        a3, a2
2914:             c.addw       a3, a0
                  auipc        s1, 961297
                  c.beqz       a4, 2930f
                  addi         t4, t2, 230
                  mulhsu       sp, gp, gp
                  mulh         ra, ra, s2
                  srliw        a4, zero, 24
                  addw         s11, gp, gp
                  beq          a3, a7, 2936f
2923:             remw         a3, a2, a5
                  sll          s3, s2, a4
                  sraw         s5, a5, t4
                  slliw        t0, a2, 26
                  mul          a0, s1, s5
                  andi         zero, a1, 548
                  andi         a4, sp, -1084
2930:             sraiw        s8, s5, 31
                  bne          s10, s5, 2933f
                  srlw         sp, a6, a4
2933:             c.srli       a3, 12
                  slti         s0, t4, 1907
                  c.addw       s1, a1
2936:             add          s3, s10, s4
                  beq          s11, a5, 2957f
                  c.addi4spn   a0, sp, 880
                  remuw        t4, a4, t4
                  remuw        s1, s4, s6
                  remu         s10, t2, s2
                  c.and        a1, a4
                  c.andi       a0, -1
                  rem          t2, a0, s0
                  c.and        a0, a5
                  bgeu         s6, s9, 2953f
                  auipc        s10, 243672
                  slti         a7, a6, -872
                  c.slli       s6, 8
                  remu         a4, sp, t6
                  c.xor        s1, a1
                  c.lui        s6, 4
2953:             c.and        s1, a1
                  mulhsu       t6, a0, s5
                  c.srai       a1, 3
                  addw         ra, a5, t0
2957:             mulhsu       sp, a7, a3
                  c.nop
                  lui          s8, 682542
                  xor          s6, a7, gp
                  bne          s10, t5, 2970f
                  slt          s0, a3, s5
                  sub          s4, a7, s9
                  sraiw        a7, s2, 13
                  c.andi       a2, 1
                  c.subw       a4, s0
                  srai         s7, s3, 1
                  mulw         t0, a0, s1
                  srli         t4, ra, 0
2970:             srli         t4, s11, 3
                  lui          s2, 687940
                  c.addiw      s0, 5
                  srli         a4, s11, 21
                  slli         s3, a1, 9
                  xori         t5, s9, 363
                  slt          s10, s10, a5
                  slli         t6, sp, 38
                  c.srli       a2, 3
                  add          s3, s8, s7
                  c.addw       a2, a3
                  srl          t4, a1, t5
                  addiw        a6, tp, -1528
                  addiw        s1, s7, 1120
                  srl          a3, s9, a7
                  c.and        a2, a3
                  c.addiw      a3, -1
                  srli         s8, ra, 49
                  bltu         s7, s0, 2993f
                  c.srai       s0, 14
                  or           a3, t4, s3
                  nop
                  slliw        a7, t4, 1
2993:             c.addw       a1, s1
                  c.beqz       s0, 3002f
                  xori         a3, a7, 1566
                  mulh         s6, t6, s11
                  sraiw        s1, a0, 15
                  c.or         a2, s1
                  andi         tp, t1, 1753
                  andi         a4, a5, -1886
                  divu         a2, s10, t0
3002:             andi         a7, a2, -629
                  slti         a7, sp, 985
                  sraw         s2, s1, s5
                  srl          s2, gp, s9
                  slti         s11, a6, -1895
                  sllw         t6, t3, a1
                  c.and        a4, a2
                  c.srai       s1, 17
                  sltiu        t0, a7, 452
                  bltu         t3, t0, 3012f
3012:             c.or         a3, a0
                  slti         s11, s1, -759
                  c.beqz       a1, 3026f
                  sub          t2, s11, s4
                  mul          sp, a0, a2
                  nop
                  addw         t5, a5, s1
                  slli         s7, a5, 29
                  remu         a3, s3, s3
                  c.nop
                  c.nop
                  c.subw       a1, s1
                  c.or         a0, a5
                  c.add        s7, t2
3026:             c.or         a1, a2
                  divu         a1, a1, a0
                  mul          a6, s6, a6
                  srl          t4, a5, a5
                  c.xor        a0, a4
                  or           a4, s11, t6
                  c.and        a4, s0
                  c.addi16sp   sp, -16
                  c.addi       t0, -1
                  srli         a1, t0, 1
                  sltu         t0, s7, a7
                  sra          t5, s6, sp
                  divuw        t2, a1, a0
                  sltiu        t4, s0, -618
                  bge          s2, t2, 3049f
                  sltu         s10, s9, ra
                  c.li         s4, -1
                  divuw        t5, s10, a7
                  srl          s10, a1, a1
                  c.nop
                  addiw        a1, a5, 1357
                  addiw        s4, t2, -482
                  c.add        s8, t5
3049:             c.xor        a0, a4
                  srai         gp, zero, 42
                  remu         gp, t5, s8
                  nop
                  srl          a6, t1, s3
                  bgeu         tp, s11, 3061f
                  bge          s0, t3, 3072f
                  c.srli       a1, 24
                  remuw        t1, t2, s2
                  nop
                  sra          s5, gp, sp
                  c.srai       a3, 5
3061:             auipc        s8, 64228
                  c.andi       a3, -1
                  remw         t2, s6, t2
                  nop
                  slti         s3, s10, -133
                  add          a6, t6, ra
                  sub          a4, a6, s1
                  mulhu        s3, s1, ra
                  c.addiw      t0, 3
                  mulhu        s3, s0, s0
                  sltu         s2, tp, tp
3072:             sraw         s2, gp, s8
main_34:          jal          s8, 12f
0:                c.j          14f
1:                jal          s2, 9f
2:                jal          ra, 24f
3:                c.j          13f
4:                jal          ra, 3b
5:                c.j          20f
6:                c.j          1b
7:                jal          ra, 16f
8:                c.j          17f
9:                jal          t6, 7b
10:               jal          ra, 23f
11:               c.j          4b
12:               jal          a3, 10b
13:               jal          t1, 15f
14:               jal          ra, 21f
15:               jal          ra, 2b
16:               c.j          5b
17:               jal          sp, 25f
18:               c.j          22f
19:               jal          ra, 0b
20:               c.j          8b
21:               c.j          18b
22:               c.j          11b
23:               jal          t1, 19b
24:               jal          ra, 6b
25:               c.addi4spn   a1, sp, 496
                  c.mv         s0, s3
                  c.slli       s0, 3
                  c.subw       a3, a2
                  lui          ra, 394037
                  mulhu        s6, zero, t2
                  mulhu        t4, t4, a5
                  srl          t6, s8, gp
                  c.li         t2, -1
                  srlw         s6, s5, s6
                  srai         ra, t0, 15
                  auipc        tp, 918162
                  remuw        s5, a4, s11
                  mulw         sp, s4, s6
                  c.subw       a2, a4
                  c.add        a0, s8
                  and          a6, t4, ra
                  sltu         a4, s11, a1
                  remuw        a6, s7, gp
                  remu         s8, t5, t1
                  c.lui        s10, 7
                  c.nop
                  addw         t4, s9, zero
                  lui          t2, 430407
                  rem          a2, s0, a6
                  slli         s6, t0, 55
                  mulhsu       t5, t6, sp
                  auipc        tp, 809773
                  mulhu        s0, s8, t6
                  c.xor        s1, a0
                  bltu         sp, s7, 3104f
                  c.addi       tp, -1
3104:             mulw         s10, s6, a6
                  auipc        s1, 380736
                  bge          t1, s1, 3119f
                  slli         t1, s4, 61
                  subw         a6, a1, s0
                  sllw         t1, s0, s11
                  c.slli       a7, 7
                  divuw        t0, a1, a0
                  sub          t2, s7, sp
                  bltu         s10, a5, 3129f
                  remu         zero, gp, a6
                  xori         zero, s6, 612
                  subw         t5, s1, a5
                  c.srli       a1, 30
                  bgeu         zero, s10, 3131f
3119:             slli         s1, s6, 40
                  add          sp, a3, t0
                  auipc        s3, 62862
                  c.addi16sp   sp, 320
                  or           t2, s11, s5
                  sllw         s3, s4, s0
                  c.sub        a4, a0
                  srai         t0, t3, 17
                  c.addi4spn   a3, sp, 240
                  subw         a2, t0, s11
3129:             mulw         zero, s8, s2
                  bge          a1, s2, 3146f
3131:             bgeu         s4, ra, 3149f
                  subw         a3, s8, t6
                  sltu         s3, tp, a0
                  c.srai       a3, 1
                  mulw         s7, gp, a2
                  mulh         t1, s3, s6
                  srli         ra, s1, 2
                  c.subw       a3, a1
                  c.add        a0, a1
                  slliw        s2, a2, 11
                  remu         s6, s8, a0
                  divuw        t1, s5, a0
                  rem          t6, s11, s10
                  add          s10, a5, s3
                  srliw        gp, gp, 24
3146:             c.lui        a3, 23
                  c.addi4spn   a0, sp, 672
                  c.sub        a1, a4
3149:             c.addw       a0, a1
                  addi         t6, s10, 1594
                  c.and        a2, a3
                  slt          s5, a0, a5
                  addi         t0, gp, -916
                  c.addiw      a1, -1
                  c.addi       tp, -1
                  remw         s6, s11, ra
                  bge          s5, a4, 3168f
                  mulhu        s3, sp, ra
                  blt          a6, s7, 3171f
                  rem          s8, t0, t4
                  srlw         t0, a6, s1
                  rem          s0, ra, s9
                  c.addi4spn   a1, sp, 1008
                  slt          t4, a5, zero
                  divw         t1, a1, tp
                  sub          t5, s1, t6
                  c.srli       a1, 16
3168:             c.addi16sp   sp, 48
                  c.lui        a6, 27
                  nop
3171:             c.beqz       a2, 3174f
                  bltu         a7, s11, 3191f
                  divw         t5, s5, s4
3174:             div          s7, t6, t1
                  nop
                  sraiw        s2, s9, 31
                  sltu         s7, s11, a2
                  slliw        t0, a5, 23
                  xori         t6, s0, -70
                  c.sub        a2, a3
                  c.addi4spn   s1, sp, 640
                  c.subw       s0, a5
                  remw         s0, a7, s11
                  mulh         s6, s4, a4
                  subw         gp, tp, t2
                  c.subw       a2, a4
                  auipc        t2, 652707
                  slli         s8, s0, 47
                  c.addiw      a7, -1
                  mulhu        s4, t4, a5
3191:             c.addw       a3, a0
                  slt          t6, sp, s5
                  mulh         s10, a1, s5
                  c.slli       t0, 30
                  srai         s4, a7, 53
                  c.li         s5, -1
                  remuw        a2, t3, s6
                  c.addi16sp   sp, 336
                  c.addw       s0, s1
                  ori          s7, ra, -1853
                  sraw         t1, s11, t1
                  divu         zero, t4, t2
                  nop
                  sll          s1, s5, a5
                  c.nop
                  c.addi4spn   s0, sp, 480
                  c.addi4spn   a3, sp, 64
                  srl          s2, a0, t6
                  c.sub        a0, s0
                  c.srli       a4, 28
                  slliw        a1, t4, 24
                  slt          s8, t1, s2
                  slli         zero, s7, 50
                  addiw        a2, a1, 1155
                  c.nop
                  bne          s9, a2, 3223f
                  sraw         tp, s8, t4
                  c.bnez       s0, 3223f
                  c.and        s0, a4
                  c.srli       s0, 22
                  remw         s0, s2, t2
                  c.addw       s0, a4
3223:             mul          sp, sp, t2
                  slliw        tp, s5, 9
                  nop
                  srai         a6, t5, 56
                  c.addiw      s11, -1
                  add          a0, s4, s0
                  sllw         t4, s5, a3
                  mulw         s3, a3, t1
                  c.srai       a0, 29
                  srl          s5, tp, s8
                  c.srli       a4, 19
                  auipc        t2, 66779
                  c.addw       a0, s1
                  ori          s2, zero, 871
                  c.srai       s1, 21
                  sltiu        gp, gp, 1178
                  c.lui        t5, 31
                  beq          t2, t5, 3252f
                  sraw         a7, s7, t5
                  c.addiw      a6, 24
                  c.mv         a7, ra
                  c.andi       a3, 25
                  or           s10, s10, s2
                  slti         t0, a5, 1499
                  bge          a7, a7, 3249f
                  slliw        t1, a3, 12
3249:             add          s8, a5, zero
                  slti         t0, s8, -1477
                  slti         a6, s3, 1838
3252:             sraiw        a3, t3, 2
                  mulh         a4, s3, t4
                  c.addw       s0, a0
                  c.nop
                  c.srai       a2, 5
                  sraiw        s0, s3, 28
                  add          s4, s0, s0
                  mulh         s11, s7, a3
                  bgeu         t6, a7, 3272f
                  addw         t5, s2, t1
                  sltu         s11, zero, a7
                  subw         a3, a0, s0
                  subw         zero, t2, s11
                  sraiw        a4, a0, 28
                  xor          t1, a2, s2
                  c.mv         a0, s11
                  remuw        t6, a5, t0
                  ori          zero, t3, 1103
                  xori         s4, t5, 388
                  mulh         a3, zero, a0
3272:             xor          s6, a0, t6
                  mulhsu       s7, s10, a5
                  c.or         a1, a2
                  c.addi4spn   a4, sp, 144
                  remuw        s1, a4, a3
                  lui          s1, 478296
                  c.mv         ra, s2
                  sltu         s8, s10, s11
                  mulhu        a6, s0, a0
                  mulhsu       s1, a2, t5
                  ori          gp, s7, 1687
                  rem          sp, t0, s4
                  divw         s0, s1, s5
                  div          zero, a6, s1
                  c.subw       s0, a5
                  c.srli       a3, 19
                  remuw        t0, s1, a1
                  srlw         tp, gp, s9
                  slliw        s0, tp, 28
                  c.srai       a0, 3
                  or           t1, a7, s10
                  nop
                  addw         a4, s11, a2
                  c.sub        a0, a0
                  blt          s8, sp, 3316f
                  sub          t5, s9, t4
                  addiw        zero, t3, 1517
                  divu         s3, a0, gp
                  c.xor        a2, a0
                  sltiu        t5, t3, -519
                  c.mv         a4, a6
                  rem          s1, t1, s2
                  mulw         a1, a2, t2
                  sltu         s5, t1, s10
                  c.addi16sp   sp, -16
                  c.andi       a3, 21
                  div          a2, t5, s0
                  nop
                  bgeu         sp, s9, 3317f
                  divuw        t0, t2, s9
                  sub          t6, ra, a7
                  remw         a4, t0, s4
                  subw         t0, s5, a7
                  sll          s5, t5, t0
3316:             srl          s3, a0, s9
3317:             div          t4, s2, sp
                  c.addi4spn   a3, sp, 368
                  mulhsu       s7, s3, sp
                  sub          s2, a2, s4
                  divu         s2, s8, s9
                  sra          t0, a7, s10
                  srai         t1, t5, 51
                  srli         t2, s9, 49
                  c.li         s8, -1
                  c.srli       s0, 17
                  mulh         s11, a5, gp
                  c.srli       a4, 16
                  or           t6, a4, t0
                  lui          t5, 625577
                  sllw         a4, s8, a2
                  srl          a2, a2, sp
                  bltu         s10, tp, 3335f
                  bge          a2, a5, 3350f
3335:             slti         a4, gp, 1657
                  addi         s1, t0, -164
                  blt          a2, a1, 3344f
                  rem          t0, s2, sp
                  c.subw       a0, a5
                  rem          s11, t3, t4
                  c.nop
                  c.srli       a2, 1
                  c.and        s0, a0
3344:             sraiw        a1, s10, 31
                  c.and        s1, a1
                  addw         s6, t5, t5
                  c.andi       s1, -1
                  bge          t1, t0, 3361f
                  addiw        s4, sp, 1256
3350:             xor          s11, tp, s7
                  sraw         t1, gp, a2
                  sub          t1, a4, a1
                  beq          ra, s11, 3355f
                  c.add        s11, t1
3355:             c.sub        a4, a1
                  c.and        a1, a2
                  slliw        s3, t5, 31
                  divu         s4, t2, t4
                  c.add        t2, tp
                  or           s0, s5, zero
3361:             c.and        s1, a3
                  srlw         gp, t6, s10
                  subw         t4, a4, t4
                  remu         sp, s11, ra
                  srli         a3, a4, 57
                  ori          a1, tp, -1124
                  srli         s10, s3, 60
                  mulh         t2, tp, sp
                  slt          s3, a7, a5
                  slliw        s11, a6, 14
                  c.xor        a4, a5
                  sraiw        ra, a5, 4
                  mulw         tp, t1, a5
                  slti         s10, a2, -1395
                  c.andi       a0, 29
                  addw         sp, s5, t6
                  mulhsu       a2, a7, gp
                  srlw         zero, sp, t6
                  auipc        s11, 789937
                  remw         t0, t0, s6
                  addiw        s6, t1, 1861
                  nop
                  mulh         tp, s1, a4
                  auipc        s11, 771049
                  bne          ra, s1, 3404f
                  c.beqz       a1, 3402f
                  sll          s6, s10, s6
                  srliw        s4, a3, 18
                  c.addw       s1, a3
                  ori          a7, t5, 749
                  auipc        s7, 478531
                  c.addw       a0, a4
                  divu         s8, t0, t5
                  slliw        s0, s1, 4
                  sll          t1, a2, t6
                  sltu         zero, a4, s10
                  c.or         s1, a4
                  c.or         s0, a0
                  sll          s1, s3, a1
                  xor          t2, s0, t1
                  c.lui        t4, 23
3402:             addi         s5, t3, 1431
                  bltu         s2, s2, 3404f
3404:             mulhsu       t5, t0, t4
                  mulhu        s2, s4, tp
                  sra          a7, s0, a2
                  ori          t4, s9, 1185
                  sltiu        a0, a6, -780
                  beq          zero, a2, 3416f
                  sub          t6, a5, zero
                  srai         a7, s10, 43
                  mulw         s2, s9, s4
                  c.li         t4, 12
                  sub          s11, ra, a6
                  addiw        a4, s0, 1393
3416:             bne          ra, a3, 3435f
                  and          sp, s2, s5
                  mulhu        t6, a5, t1
                  c.addiw      t4, -1
                  c.and        a4, a0
                  auipc        s6, 135283
                  slti         zero, a1, -284
                  c.slli       ra, 24
                  c.srai       s0, 19
                  c.addiw      t6, -1
                  sll          gp, s9, a5
                  mulhsu       t4, s10, zero
                  andi         s0, ra, 1372
                  c.add        s5, s5
                  c.addi       s8, -1
                  c.li         a0, -1
                  addi         a6, a3, 811
                  add          s5, a4, gp
                  andi         gp, s1, -986
3435:             slli         s6, s1, 26
                  bne          t2, t0, 3450f
                  divuw        t1, a4, t0
                  srli         a0, t4, 45
                  slliw        a1, s6, 24
                  nop
                  c.beqz       s1, 3444f
                  sltu         a0, s0, a4
                  srli         s10, a6, 63
3444:             c.addiw      a4, 29
                  srli         s0, gp, 4
                  bne          a0, t6, 3459f
                  sltu         ra, a1, gp
                  addi         a4, s6, -1858
                  c.lui        ra, 18
3450:             mulhu        s0, s2, a3
                  add          s7, a7, s7
                  c.add        gp, t1
                  mulw         t2, t3, t4
                  c.xor        a4, a4
                  addiw        a1, a1, -1611
                  c.add        s2, a5
                  add          t1, s11, s8
                  mulhu        a3, t5, s2
3459:             srai         a2, t0, 45
                  mulhu        s4, a7, sp
                  srlw         a3, a3, tp
                  c.or         a1, s1
                  c.addi4spn   s0, sp, 272
                  lui          a4, 290559
                  beq          gp, t6, 3475f
                  sltiu        s8, s11, 317
                  mulhsu       t2, s8, s8
                  mulw         t0, s9, s6
                  addw         a2, a4, tp
                  div          s3, t5, a1
                  sub          s7, a5, a2
                  slliw        s5, t5, 15
                  remuw        tp, a2, s8
                  c.sub        s0, a5
3475:             sllw         s5, t0, a4
                  subw         s10, t5, gp
                  srli         a6, s8, 24
                  slti         gp, s11, -14
                  c.srli       a3, 22
                  sltiu        a4, s3, 448
                  mul          zero, t0, sp
                  c.addiw      a3, 13
                  sllw         gp, a4, s0
                  subw         t1, zero, t4
                  addiw        t0, a2, 621
                  mulhsu       s0, t4, t6
                  c.li         s5, 13
                  divw         s0, sp, zero
                  mul          s11, s3, a3
                  sltiu        tp, gp, -859
                  auipc        a6, 699812
                  c.addi       ra, 26
                  divw         s0, s6, a1
                  c.or         a3, s1
                  xori         a4, s10, 1875
                  remuw        a6, a4, t1
                  beq          a7, tp, 3513f
                  c.subw       s1, s1
                  c.addi16sp   sp, 336
                  slli         a1, s1, 34
                  srli         t1, a3, 0
                  c.xor        a0, s0
                  sraiw        s1, s8, 6
                  slli         t1, t1, 55
                  c.and        s1, a3
                  sll          s5, a4, a2
                  remw         s4, a2, a7
                  srli         s6, s10, 36
                  sraw         t6, a7, s8
                  slli         a6, a2, 59
                  sub          t6, s5, s8
                  sllw         a4, s8, a3
3513:             c.srai       a1, 24
                  c.and        a1, a2
                  remu         ra, a7, t2
                  sltu         gp, ra, t3
                  remu         s2, tp, s8
                  nop
                  auipc        a6, 347911
                  sra          s1, s9, s11
                  bne          zero, a3, 3530f
                  div          s7, a3, s4
                  divw         s8, t6, a3
                  addi         s0, ra, -1511
                  c.li         a0, -1
                  add          s2, s4, a4
                  srai         s6, s9, 60
                  sub          s10, s3, a3
                  sltiu        a4, a0, 462
3530:             c.slli       s11, 2
                  srli         s7, t5, 49
                  addw         a4, a0, t0
                  nop
                  c.nop
                  mulhsu       a4, a6, s11
                  srl          s3, a6, ra
                  c.srai       s0, 15
                  mulhu        a1, t4, gp
                  slti         ra, t4, -114
                  addiw        s11, a3, -552
                  divw         zero, s10, s2
                  ori          s11, tp, 2001
                  and          s6, s8, s9
                  lui          a3, 682471
                  srai         s3, t0, 41
                  andi         ra, s11, 1939
                  srlw         s10, sp, s2
                  c.or         a2, a2
                  c.slli       a0, 27
                  bne          sp, t4, 3558f
                  mulh         s8, a2, s8
                  beq          t3, a5, 3570f
                  bge          a3, t2, 3567f
                  bgeu         s10, a0, 3557f
                  mul          gp, t2, s10
                  srai         s3, a1, 0
3557:             sltiu        s3, s7, -905
3558:             slliw        s6, s2, 24
                  nop
                  bge          s4, s1, 3571f
                  c.li         sp, 15
                  rem          t1, s3, s1
                  c.or         a4, s1
                  bne          s11, s2, 3576f
                  addi         s3, a7, -1491
                  c.subw       a2, a2
3567:             blt          t5, a6, 3576f
                  div          s3, s5, a5
                  mulhsu       a4, s8, zero
3570:             remw         a3, s3, s3
3571:             or           t1, a0, s11
                  c.addi4spn   a0, sp, 240
                  la           sp, region_1+1202 #start riscv_load_store_rand_instr_stream_0
                  sra          t5, s11, gp
                  c.and        a4, a5
                  lb           a4, -98(sp)
                  lbu          zero, 133(sp)
                  srlw         s4, a1, s10
                  lb           s8, 151(sp)
                  lb           gp, 103(sp)
                  sh           ra, -48(sp)
                  addi         s5, tp, 654
                  c.lui        t6, 18
                  addw         t2, a5, s11
                  c.srli       s1, 31
                  c.addw       s1, a0
                  c.nop
                  addiw        a6, gp, 2017
                  sh           sp, -72(sp)
                  c.andi       a2, -1
                  sb           a1, 125(sp)
                  sll          a0, s8, s9
                  sb           t3, 141(sp)
                  mulhu        s2, s10, a0
                  lb           a4, -109(sp)
                  lb           gp, -237(sp)
                  sltiu        s8, s6, -409
                  sub          a7, zero, s0
                  c.and        a1, a0
                  remw         a7, s5, s10
                  lh           a3, -200(sp)
                  lbu          t4, -57(sp)
                  lbu          a2, 21(sp) #end riscv_load_store_rand_instr_stream_0
                  mulhsu       s5, tp, a0
                  c.add        s7, a1
                  c.bnez       a1, 3592f
3576:             c.addw       a0, a4
                  srlw         s2, s1, a5
                  srliw        sp, t5, 0
                  slli         t4, s1, 6
                  add          s10, gp, t5
                  sltiu        t0, tp, 494
                  divw         s10, s9, a6
                  c.addiw      tp, 19
                  remw         a4, s6, t5
                  c.or         a4, s1
                  or           t0, s6, a5
                  rem          a3, s3, ra
                  srlw         t1, a6, a3
                  c.sub        a2, a3
                  addiw        tp, ra, -1420
                  slt          s2, gp, s0
3592:             c.nop
                  blt          tp, t2, 3613f
                  c.lui        gp, 26
                  bne          t0, t2, 3609f
                  c.bnez       s1, 3605f
                  c.nop
                  addw         s4, a0, t5
                  c.sub        a0, a3
                  sub          gp, s3, a0
                  c.bnez       s1, 3617f
                  divu         zero, a2, s0
                  slli         tp, a0, 28
                  slli         tp, a4, 13
3605:             sllw         s4, s11, a2
                  xor          t2, zero, s4
                  bgeu         s4, zero, 3615f
                  xor          a6, s6, a2
3609:             sllw         a3, s8, tp
                  c.li         s4, 3
                  c.bnez       a4, 3629f
                  addi         s2, t6, -1245
3613:             add          t1, t2, gp
                  mulw         s7, t0, a6
3615:             sraiw        a1, t2, 20
                  div          s4, a3, s11
3617:             bltu         s0, s10, 3633f
                  slliw        a4, a5, 23
                  c.slli       s7, 22
                  remu         s3, t0, sp
                  addiw        sp, a3, 677
                  sllw         sp, t4, t1
                  c.slli       t6, 31
                  bltu         t0, s5, 3636f
                  blt          s11, a5, 3641f
                  sllw         s7, t2, t2
                  c.beqz       a1, 3640f
                  mulh         t4, s10, s1
3629:             addiw        s3, s3, -171
                  c.addi16sp   sp, -16
                  mul          t1, s7, s7
                  divu         s11, a6, a1
3633:             slti         s3, t1, 1625
                  div          a7, s10, t5
                  c.li         s5, 6
3636:             bltu         t4, zero, 3638f
                  sraw         s6, t3, gp
3638:             c.sub        a0, s0
                  sra          zero, s4, a7
3640:             srli         zero, a4, 37
                  addi         s0, zero, 9 #init loop 0 counter
                  add          a3, s8, a5
                  remu         gp, tp, gp
                  addi         zero, zero, 0 #init loop 0 limit
main_89_0_t:      lui          s8, 660453
                  mul          s8, a1, gp
                  addi         s0, s0, -9 #update loop 0 counter
                  c.srai       a2, 14
                  c.beqz       s0, main_89_0_t #branch for loop 0
                  c.add        a3, t3
3641:             or           a4, s0, a7
                  sltu         t2, s5, s0
                  blt          t6, s3, 3646f
                  c.xor        a3, s1
                  c.subw       a4, s0
3646:             beq          s10, ra, 3665f
                  srl          ra, s6, s10
                  ori          s1, a7, -1385
                  xori         s5, s4, 1056
                  addw         s6, a3, gp
                  srl          t2, t0, s3
                  add          t1, t3, s7
                  or           s10, zero, a5
                  mulhsu       t1, s4, t3
                  remu         s4, t5, a4
                  sllw         t0, sp, gp
                  div          a2, s8, gp
                  c.or         a0, s1
                  xori         s1, t5, 938
                  c.addiw      t1, -1
                  mulh         a1, s8, t1
                  c.srli       s0, 23
                  sraw         s7, sp, s1
                  c.srai       a3, 7
3665:             c.mv         tp, s3
                  c.beqz       a2, 3680f
                  mul          s10, a0, a6
                  c.bnez       a3, 3675f
                  slli         a3, a6, 43
                  sltu         zero, s7, s11
                  divu         sp, a2, t4
                  c.lui        t2, 27
                  divu         a4, a4, tp
                  sltu         t2, sp, zero
3675:             andi         s0, t5, -1104
                  bltu         t3, s2, 3689f
                  divu         a0, t1, zero
                  c.nop
                  bgeu         s5, s5, 3691f
3680:             c.srai       s0, 22
                  blt          a6, a4, 3684f
                  sltu         t2, t0, gp
                  c.addi16sp   sp, -16
3684:             add          s11, s4, s4
                  mulw         s7, s1, t0
                  c.add        a3, s9
                  slliw        a2, gp, 15
                  andi         ra, s0, 166
3689:             sub          s5, s10, t3
                  c.andi       a1, 13
3691:             subw         a1, s9, t6
                  c.addi4spn   a3, sp, 816
                  xor          a1, gp, s6
                  addw         a7, s2, t3
                  c.li         tp, 9
                  c.srli       a2, 18
                  c.srai       a3, 23
                  andi         s11, s4, -101
                  c.and        s0, a0
                  remw         t0, t5, s2
                  bne          zero, s3, 3708f
                  srai         s2, sp, 53
                  remuw        a4, s5, s5
                  blt          s7, a7, 3723f
                  slli         gp, ra, 22
                  slli         tp, t6, 12
                  subw         s7, s9, tp
3708:             sltiu        a4, a6, -1682
                  c.mv         a7, a1
                  srli         t0, a2, 57
                  add          s7, gp, s10
                  c.and        a1, a1
                  c.slli       sp, 3
                  divw         ra, s5, ra
                  c.addiw      t5, 15
                  c.andi       s0, 12
                  addiw        gp, s11, 345
                  srl          s2, t3, s2
                  mulw         s3, s7, s4
                  bgeu         a1, t1, 3722f
                  beq          a2, s9, 3733f
3722:             divw         t4, s10, a5
3723:             c.andi       a3, 17
                  c.xor        s0, a2
                  mul          t5, s10, s2
                  div          s0, s0, gp
                  srliw        s8, t4, 16
                  c.srai       a3, 2
                  c.addi       a7, 16
                  divu         s4, s9, t1
                  mulhsu       a6, t6, a7
                  sltu         s4, gp, ra
3733:             remuw        s7, s0, s9
                  auipc        t0, 492101
                  bne          s10, a4, 3740f
                  mulhu        s7, a4, s4
                  rem          s5, s2, gp
                  srai         s1, tp, 14
                  c.bnez       s1, 3749f
3740:             auipc        t6, 899082
                  bge          a2, s10, 3758f
                  srliw        s0, a3, 9
                  sra          s6, t3, a0
                  rem          t2, s6, t3
                  subw         t1, t5, s5
                  srli         a1, ra, 31
                  addiw        a1, s4, 1913
                  bltu         tp, zero, 3750f
3749:             slt          s4, ra, t1
3750:             or           a0, s1, a0
                  slliw        t4, s4, 20
                  divu         tp, s8, s3
                  mulw         s11, s4, s3
                  c.addi4spn   a0, sp, 880
                  c.addi4spn   a0, sp, 64
                  c.or         a0, a2
                  c.and        a1, s1
3758:             srliw        t2, s0, 4
                  srlw         ra, t3, a5
                  lui          sp, 784476
                  nop
                  bge          s10, a3, 3769f
                  andi         tp, a1, 1051
                  nop
                  or           a6, t4, a5
                  sub          tp, s10, s2
                  beq          t5, s4, 3776f
                  slli         a0, s2, 57
3769:             bgeu         t6, s2, 3770f
3770:             remuw        t5, a7, s11
                  srai         t0, t6, 35
                  c.li         a3, 31
                  c.bnez       a1, 3784f
                  c.or         s1, a3
                  c.addw       s1, a2
3776:             c.addiw      a0, -1
                  mulh         ra, t4, s8
                  xori         t0, s3, 272
                  addiw        a0, s5, 782
                  mul          s5, s6, s2
                  blt          a6, a6, 3795f
                  remuw        s3, a5, a6
                  slt          a2, tp, t1
3784:             srli         s4, gp, 36
                  divuw        a2, t0, gp
                  bltu         s11, a4, 3793f
                  addiw        t1, s3, 1415
                  div          s6, ra, s7
                  xori         a4, s5, 1501
                  slt          tp, s5, gp
                  sra          zero, a0, a0
                  blt          s7, a3, 3804f
3793:             and          s4, s0, s1
                  slt          s3, t6, a3
3795:             bltu         s0, a2, 3814f
                  divuw        a4, s6, s8
                  sra          s8, t2, zero
                  c.addi       s0, 9
                  rem          a2, gp, ra
                  sub          t1, gp, s10
                  mulh         a1, t2, s11
                  remu         t0, ra, a5
                  blt          gp, t5, 3806f
3804:             c.addi16sp   sp, 336
                  c.or         s0, s0
3806:             sll          s7, a3, ra
                  xori         s2, s9, 324
                  bltu         ra, ra, 3824f
                  sub          a0, a7, s6
                  sraw         s3, a4, s10
                  ori          a4, t1, -1831
                  div          a4, s11, s6
                  addiw        s4, t2, 1656
3814:             mulhsu       s6, zero, a6
                  auipc        zero, 399656
                  rem          s2, s5, t0
                  mulw         a3, s4, a3
                  addw         t2, a0, a2
                  sra          a2, s10, s7
                  bgeu         a7, s11, 3836f
                  c.subw       s0, a2
                  c.mv         s4, sp
                  slt          zero, s8, zero
3824:             c.srli       a3, 1
                  bne          s2, s8, 3833f
                  sub          t5, s9, zero
                  c.sub        a1, a3
                  mul          s7, zero, sp
                  c.bnez       a3, 3843f
                  mulhsu       s5, s4, a0
                  c.mv         t1, a3
                  sraw         t4, a1, s7
3833:             c.xor        a3, a3
                  mulh         gp, sp, zero
                  addw         s1, ra, a7
3836:             auipc        s2, 485469
                  c.xor        a2, a0
                  c.slli       t5, 20
                  srl          a6, t2, a7
                  nop
                  beq          s3, t3, 3848f
                  divuw        s0, s8, a2
3843:             nop
                  c.addi16sp   sp, 176
                  c.addi4spn   a1, sp, 112
                  c.sub        a4, a5
                  nop
3848:             mulhu        a3, t6, s7
                  slli         t4, t2, 63
                  auipc        t2, 462877
                  subw         ra, t5, t4
                  c.slli       a0, 24
                  c.mv         a1, s1
                  c.andi       a4, 9
                  c.srli       a0, 22
                  mul          a0, s8, s9
                  c.addi4spn   a0, sp, 976
                  c.bnez       a3, 3867f
                  remuw        s0, t2, tp
                  srai         ra, a5, 35
                  divw         a4, t3, s7
                  srai         gp, s8, 40
                  addi         t1, sp, 640
                  blt          a1, ra, 3881f
                  slli         a3, s10, 33
                  c.xor        a2, s0
3867:             c.addiw      t4, -1
                  c.mv         s1, t0
                  xori         a7, gp, 497
                  srl          a3, t3, zero
                  srli         s10, t0, 54
                  c.sub        a3, a3
                  addi         a6, zero, 4 #init loop 0 counter
                  addi         a4, zero, 16 #init loop 0 limit
                  slt          s2, s11, a5
                  sltu         a2, a6, a1
                  sllw         s6, a0, zero
                  nop
                  divu         s5, s5, sp
                  srl          a7, s7, t5
                  c.xor        s1, a2
                  sraiw        s4, a5, 29
main_85_0_t:      c.addw       a1, a0
                  addi         a6, a6, 10 #update loop 0 counter
                  mulhsu       zero, a2, s11
                  addi         ra, sp, 252
                  c.li         a3, 2
                  c.and        a1, a0
                  auipc        a0, 1030946
                  blt          a6, a4, main_85_0_t #branch for loop 0
                  addw         t1, t5, gp
                  lui          s8, 363672
                  blt          a7, a5, 3884f
                  divu         t4, s5, s9
                  remu         sp, a6, s4
                  bltu         a2, t0, 3897f
                  slt          t4, s11, sp
                  addi         s11, a1, 424
                  slt          t6, a6, s2
3881:             c.add        s2, s4
                  srl          sp, a6, a4
                  c.andi       a0, 23
3884:             or           a2, t1, gp
                  srliw        t2, s9, 23
                  bge          a6, a1, 3889f
                  sub          t5, s8, s6
                  sraiw        a7, s5, 8
3889:             srli         ra, s1, 56
                  c.xor        a2, a0
                  c.li         gp, 23
                  mulh         zero, t4, s9
                  addi         zero, s1, 13
                  slt          s0, s8, a2
                  slliw        s8, s1, 10
                  c.xor        s1, a2
3897:             divu         s0, t3, t4
                  mulhsu       t4, t6, s10
                  c.beqz       a0, 3911f
                  c.xor        a0, a3
                  blt          t3, s4, 3903f
                  div          t6, a5, s1
3903:             divu         t6, s0, t4
                  sraw         zero, s2, s8
                  c.and        a3, a2
                  c.nop
                  divw         s0, tp, gp
                  c.addw       a1, s0
                  c.xor        s0, a3
                  c.li         a7, -1
3911:             or           s2, s0, a7
                  addw         a2, s2, t0
                  c.xor        a0, a3
                  c.andi       a4, -1
                  divu         tp, s7, ra
                  c.addi16sp   sp, 384
                  c.addw       a4, s0
                  c.xor        a3, a3
                  c.li         a2, 20
                  mul          t6, s3, s5
                  bltu         s7, a4, 3928f
                  c.addi4spn   a2, sp, 64
                  c.srli       a4, 17
                  srliw        s2, a7, 21
                  ori          t4, a5, -1041
                  slliw        a3, s9, 6
                  addw         s8, a6, a7
3928:             nop
                  rem          s3, s6, t1
                  bltu         t3, s5, 3943f
                  mulw         t0, s4, a5
                  c.srai       s0, 8
                  c.andi       a2, 26
                  srliw        s6, a0, 12
                  add          s1, ra, a0
                  mulhu        t1, t5, a5
                  xori         s7, tp, -1226
                  sraiw        t5, t3, 2
                  c.subw       a2, s0
                  sraiw        s0, s7, 17
                  sltiu        s11, a0, -226
                  srl          a0, a3, s2
3943:             xori         a7, zero, 947
                  sra          a7, t4, s1
                  c.lui        s1, 9
                  mul          ra, a4, zero
                  rem          a2, t4, s10
                  xori         s1, s8, 1237
                  mul          t6, s5, s8
                  c.addi4spn   a4, sp, 464
                  divu         s8, t0, zero
                  divuw        t4, a1, t1
                  sllw         a0, ra, a0
                  c.srli       a0, 30
                  bgeu         a1, a6, 3957f
                  c.mv         t2, s1
3957:             srlw         s3, a3, a2
                  bge          a6, ra, 3977f
                  and          s10, a2, s5
                  mulhsu       gp, a4, a4
                  mulhsu       t1, a0, ra
                  slli         t6, t1, 2
                  c.and        a1, a2
                  sltiu        a7, s10, 1424
                  lui          s7, 135664
                  xor          s5, gp, tp
                  c.li         tp, 20
                  divuw        t4, zero, a7
                  slli         a4, sp, 35
                  c.xor        a3, a4
                  c.lui        t2, 1
                  subw         a2, a6, t5
                  srlw         a2, a4, t5
                  c.or         a1, a3
                  sltiu        sp, s10, -1344
                  sra          s8, a2, a7
3977:             c.bnez       a3, 3978f
3978:             c.srai       a2, 26
                  c.sub        s1, a3
                  c.srli       a1, 8
                  or           a2, s3, s2
                  mulhu        a3, gp, s9
                  mulhu        s3, a4, t1
                  c.slli       s3, 22
                  c.addi16sp   sp, -16
                  blt          ra, s9, 3995f
                  c.add        gp, s10
                  remw         zero, sp, ra
                  or           ra, gp, t2
                  c.addi4spn   a2, sp, 96
                  auipc        ra, 96182
                  and          s3, a4, sp
                  divw         zero, s1, t0
                  c.xor        s1, s0
3995:             c.and        a0, a0
                  mulh         s8, s1, t1
                  or           t5, a6, a2
                  c.xor        s1, a1
                  ori          t1, s0, 87
                  bltu         ra, s0, 4013f
                  blt          zero, t2, 4019f
                  divw         s1, s7, s1
                  bne          t1, s10, 4008f
                  divu         a6, a2, s11
                  sltu         tp, s3, a6
                  lui          s3, 764723
                  rem          a4, a4, t2
4008:             c.subw       a3, a0
                  bge          s1, tp, 4021f
                  sltu         a0, a2, t3
                  blt          s10, s6, 4027f
                  or           s5, t3, s3
4013:             c.addiw      tp, -1
                  sltu         a3, sp, a5
                  sraw         a2, t6, a6
                  rem          a2, t1, s0
                  slliw        ra, a1, 30
                  sllw         a3, a5, s3
4019:             srl          t6, s10, t3
                  srli         a1, a7, 25
4021:             div          s5, s11, s5
                  rem          ra, t1, s0
                  xori         a7, a5, -1657
                  andi         s5, tp, 951
                  srl          ra, gp, tp
                  sraiw        a4, a5, 26
4027:             c.subw       s0, a1
                  divw         s8, t0, t1
                  c.beqz       s0, 4040f
                  c.addi4spn   a1, sp, 464
                  c.li         s8, -1
                  slliw        s3, ra, 4
                  sltu         s3, a2, s6
                  auipc        t5, 209985
                  divw         t6, a7, a4
                  c.nop
                  nop
                  c.lui        t2, 14
                  add          s0, t1, s3
4040:             c.subw       s0, a4
                  slti         s7, tp, 1795
                  c.addw       a0, a1
                  c.nop
                  c.addi4spn   s1, sp, 48
                  c.lui        t5, 1
                  rem          sp, t6, s2
                  addiw        s5, t0, 647
                  srli         t4, s11, 2
                  divuw        sp, a3, s3
                  bne          t0, a7, 4052f
                  or           tp, t3, a3
4052:             divuw        a1, s0, s1
                  mulw         s7, ra, zero
                  bge          s2, s1, 4068f
                  sllw         s11, t0, zero
                  or           s10, t2, a5
                  sub          s3, s6, s6
                  c.andi       s0, -1
                  sll          tp, a6, a7
                  div          t0, a3, t5
                  sraiw        s6, t4, 3
                  div          a4, tp, t0
                  divu         s8, a4, a2
                  c.nop
                  addw         a6, t2, t3
                  c.nop
                  mulhsu       s7, t2, s2
4068:             nop
                  sll          gp, t2, s9
                  c.beqz       a3, 4079f
                  subw         s8, s7, zero
                  rem          gp, s7, s3
                  addw         a6, s0, ra
                  addi         a7, s3, 1357
                  xor          s3, a4, t3
                  sra          a0, t4, a6
                  sltu         s2, a0, s2
                  nop
4079:             addiw        s4, s10, 1256
                  remuw        a1, s6, sp
                  addiw        s5, sp, 1891
                  sraw         s2, s9, s4
                  add          tp, a6, s10
                  lui          zero, 101305
                  bge          a5, t4, 4101f
                  xor          s5, a1, s0
                  srli         s0, a2, 33
                  add          a1, t2, a6
                  divw         t4, s3, t5
                  c.xor        a4, a0
                  mulw         sp, s2, t1
                  bgeu         a7, s6, 4108f
                  mulw         s6, a0, s10
                  slt          s11, t2, s11
                  c.addi       s4, 4
                  c.addi       a6, -1
                  c.addiw      s7, -1
                  add          ra, s1, a5
                  xori         t1, s8, 1000
                  c.mv         sp, s10
4101:             sraw         a7, t1, t0
                  sra          s10, s6, t2
                  c.srli       a4, 1
                  srai         t4, a5, 38
                  c.addw       a4, a1
                  c.srli       a4, 20
                  bltu         s0, s5, 4109f
4108:             bge          s4, s11, 4119f
4109:             beq          gp, tp, 4121f
                  blt          a2, s5, 4127f
                  rem          s6, t4, a4
                  c.beqz       a4, 4126f
                  c.xor        s1, a1
                  c.xor        a1, a4
                  c.srai       a3, 28
                  remu         a2, t3, a5
                  addiw        a0, a3, 99
                  mulh         t6, a0, s11
4119:             or           a1, s7, s7
                  srlw         t0, ra, ra
4121:             slli         s10, a6, 2
                  c.andi       s1, 8
                  addi         sp, sp, 528
                  addiw        t1, s2, -1726
                  c.addw       s1, a5
4126:             srliw        a3, t2, 14
4127:             c.beqz       s0, 4129f
                  srli         t2, s8, 36
4129:             c.slli       s1, 23
                  addw         s11, a4, s10
                  and          t4, s5, a2
                  bge          s8, t2, 4144f
                  c.slli       a3, 22
                  sraiw        s2, ra, 20
                  srli         s8, t3, 3
                  auipc        s6, 813574
                  mulhsu       a2, zero, s2
                  divu         s4, a2, t2
                  slt          s5, a3, s8
                  sraiw        s7, a6, 31
                  srai         t1, zero, 19
                  sltiu        a0, ra, 1545
                  mulh         ra, a0, a5
4144:             divw         s8, t4, gp
                  srai         a3, s8, 16
                  add          a1, a7, t2
                  mulw         s11, tp, t5
                  c.addi16sp   sp, 480
main_40:          jal          s8, 9f
0:                c.j          24f
1:                c.j          14f
2:                c.j          11f
3:                jal          ra, 20f
4:                c.j          15f
5:                c.j          0b
6:                jal          ra, 3b
7:                jal          ra, 10f
8:                jal          ra, 7b
9:                jal          ra, 16f
10:               c.j          13f
11:               c.j          6b
12:               c.j          22f
13:               c.j          23f
14:               c.j          8b
15:               c.j          2b
16:               jal          ra, 1b
17:               c.j          5b
18:               jal          t1, 17b
19:               jal          ra, 4b
20:               c.j          21f
21:               c.j          18b
22:               c.j          19b
23:               c.j          12b
24:               sraiw        t0, a2, 8
                  srai         a4, a6, 14
                  srai         s4, zero, 25
                  bltu         t6, t5, 4164f
                  and          a0, s3, gp
                  c.bnez       a4, 4166f
                  c.and        s1, s0
                  or           ra, a5, t1
                  nop
                  srlw         s10, s2, a6
                  c.andi       a3, -1
                  ori          ra, t3, -1457
                  c.or         a4, a1
                  ori          s6, a0, -950
                  c.srai       a3, 19
                  subw         ra, a5, t2
4164:             c.add        a4, s1
                  nop
4166:             c.beqz       s1, 4169f
                  srai         t2, a3, 45
                  sraiw        a4, s11, 13
4169:             c.add        tp, a5
                  slt          gp, t3, t6
                  c.nop
                  c.beqz       a2, 4181f
                  bge          a6, t0, 4178f
                  srliw        t2, a6, 18
                  c.lui        tp, 29
                  xor          s3, t6, s8
                  c.sub        a1, a4
4178:             remu         a2, t1, s4
                  srl          sp, t5, a0
                  sll          a3, a1, s11
4181:             c.mv         s0, a0
                  c.andi       a4, 17
                  c.bnez       a0, 4190f
                  xori         a1, zero, -982
                  sltiu        a4, s5, 393
                  divuw        s3, s9, a0
                  addi         s8, tp, -1269
                  div          a7, s5, tp
                  andi         a6, tp, 995
4190:             div          s5, s5, tp
                  slliw        gp, s7, 28
                  xor          s4, t0, tp
                  bge          s11, gp, 4211f
                  remuw        a6, s9, s10
                  c.or         a4, a2
                  divw         s1, a6, s4
                  c.addiw      a0, -1
                  c.lui        s4, 4
                  beq          t4, s0, 4219f
                  slti         a2, t1, -1082
                  xori         a2, t3, 1620
                  lui          s6, 795853
                  srlw         a0, s2, t6
                  auipc        ra, 429414
                  c.andi       a4, 0
                  c.addw       a3, a4
                  subw         s11, a7, s0
                  xor          s4, s5, a5
                  srai         zero, a3, 48
                  remuw        s11, t2, a2
4211:             c.addi4spn   a3, sp, 48
                  xori         s3, t0, -1407
                  slli         gp, a2, 50
                  c.mv         a7, tp
                  ori          t5, s8, 953
                  c.lui        t5, 27
                  addi         a6, t3, -583
                  srli         s10, s7, 63
4219:             mulh         a4, s9, a0
                  sraiw        s0, a3, 20
                  xori         s3, gp, -1866
                  lui          t6, 451029
                  c.xor        s1, s0
                  mul          t2, t4, t6
                  ori          s4, s0, -422
                  c.or         a3, a5
                  mulw         s0, t5, t2
                  srli         a7, a0, 45
                  c.slli       t1, 17
                  divw         a2, s9, zero
                  sltu         t1, t0, s6
                  bltu         t5, a7, 4242f
                  c.and        a2, a1
                  xor          a3, t2, t6
                  c.andi       s1, 21
                  bge          t6, a1, 4252f
                  subw         s8, a1, s3
                  c.subw       a1, s0
                  c.andi       s1, 26
                  srl          s0, a2, s11
                  bgeu         a2, t4, 4248f
4242:             sltu         sp, s7, a2
                  divu         a3, a5, sp
                  lui          a3, 672755
                  sra          a7, s5, s2
                  c.srai       a1, 4
                  c.or         a1, a0
4248:             addiw        s6, s5, 1943
                  c.addi       a1, 5
                  mulh         a2, t0, a5
                  sra          s5, s2, s9
4252:             c.addi       t2, -1
                  addiw        s0, t1, -543
                  la x28, test_done
                  jalr x0, x28, 0
test_done:        
                  li gp, 1
                  ecall
sub_1:            addw         sp, a0, ra
                  c.slli       s0, 29
                  addi         s9, s9, -32
                  sltu         gp, t1, sp
                  c.addi       gp, -1
                  c.srai       a1, 3
                  or           a6, gp, a0
                  lui          s0, 317536
                  addiw        s2, gp, -910
                  sd           s8, 8(s9)
                  and          ra, a5, a3
                  sra          a0, s7, s4
                  c.and        s0, a3
                  c.addiw      s5, -1
                  sraiw        zero, s7, 31
                  la           s4, sub_2
                  divuw        a6, t6, t3
                  mulh         a6, t3, t4
                  andi         t0, ra, 739
                  mulh         t5, s6, s2
                  slliw        t0, t1, 18
                  addi         s4, s4, 1002
                  subw         t0, sp, s6
sub_1_j4:         jalr         s8, s4, -1002 #jump sub_1 -> sub_2
                  la           a1, amo_0+24 #start riscv_amo_instr_stream_1
                  c.subw       a3, a2
                  amominu.d.rl  a4, t3, (a1)
                  c.xor        s1, a0
                  amoadd.w.aq   a0, s6, (a1)
                  xor          t6, tp, a4
                  amomaxu.d.aq  s11, ra, (a1)
                  amomax.d.aq   t2, s11, (a1)
                  amoswap.d.aq  s0, t1, (a1)
                  amomin.w      gp, gp, (a1) #end riscv_amo_instr_stream_1
                  la           s8, region_1+1311 #start riscv_load_store_rand_instr_stream_1
                  c.srai       s1, 11
                  c.mv         a4, s7
                  c.lui        a7, 13
                  c.nop
                  lbu          s6, -17(s8)
                  addi         a3, s3, -881
                  sh           s7, 29(s8)
                  xori         s3, t3, 710
                  lb           s2, 104(s8)
                  mulhsu       s6, ra, t1
                  c.lui        s4, 8
                  c.lui        s3, 29
                  andi         s7, s8, 1795
                  sllw         s6, gp, s2
                  c.or         a0, a5
                  lhu          s10, -245(s8)
                  rem          t0, s8, t0
                  rem          zero, s11, s0
                  c.addi4spn   a2, sp, 32
                  lbu          gp, 138(s8)
                  lb           a0, -186(s8)
                  lhu          s2, 159(s8)
                  sw           a3, -123(s8)
                  sb           a3, -249(s8)
                  sltu         a3, a1, ra
                  c.nop
                  sh           s2, 67(s8)
                  sltiu        t6, s9, -1095
                  rem          a4, t5, s3
                  sb           t3, -188(s8)
                  lui          s5, 100789
                  addw         s3, gp, a4
                  nop
                  c.add        s7, a4
                  lb           t5, 146(s8)
                  lbu          gp, -62(s8)
                  sh           a6, -151(s8)
                  srli         s4, sp, 37
                  slli         s10, a0, 56
                  sb           s4, 198(s8)
                  sb           zero, 166(s8)
                  sb           gp, -234(s8) #end riscv_load_store_rand_instr_stream_1
sub_1_7:          jal          s8, 12f
0:                c.j          4f
1:                jal          ra, 10f
2:                c.j          1b
3:                c.j          7f
4:                c.j          2b
5:                c.j          6f
6:                c.j          8f
7:                c.j          0b
8:                c.j          14f
9:                jal          ra, 13f
10:               jal          t1, 9b
11:               jal          gp, 5b
12:               jal          t2, 3b
13:               c.j          11b
14:               sltiu        a7, s0, 1435
sub_1_9:          jal          s8, 15f
0:                jal          ra, 2f
1:                c.j          16f
2:                jal          a7, 19f
3:                c.j          8f
4:                jal          ra, 10f
5:                jal          s11, 0b
6:                c.j          1b
7:                jal          ra, 17f
8:                jal          ra, 7b
9:                jal          ra, 6b
10:               c.j          5b
11:               c.j          4b
12:               c.j          14f
13:               jal          a2, 3b
14:               c.j          11b
15:               jal          t1, 18f
16:               jal          a2, 12b
17:               c.j          9b
18:               jal          ra, 13b
19:               c.addi       t5, 22
                  la           sp, region_0+656 #start riscv_hazard_instr_stream_0
                  auipc        s0, 191795
                  lb           a2, 533(sp)
                  sb           s0, -392(sp)
                  sw           s2, -296(sp)
                  lb           s2, -477(sp)
                  sll          ra, s2, s4
                  sb           s2, 581(sp)
                  sra          a1, s0, s2
                  ld           s2, 1312(sp)
                  lhu          a1, 1046(sp)
                  lb           s2, 1305(sp)
                  xor          ra, a1, ra
                  lui          a1, 717831
                  sb           a1, 111(sp)
                  lbu          s2, -263(sp)
                  ori          a2, ra, -545
                  c.swsp       ra, 68(sp)
                  sb           s2, -479(sp)
                  ld           a2, 856(sp)
                  sb           ra, 1100(sp)
                  c.swsp       ra, 116(sp)
                  lbu          ra, 146(sp)
                  sraw         a1, s0, s0
                  c.xor        a2, a1
                  remu         s0, s0, s0
                  sb           s4, -289(sp)
                  c.addiw      s2, -1
                  sraw         s2, a1, a1
                  sb           s2, 147(sp)
                  sllw         s0, a2, ra
                  c.nop
                  sb           s0, 649(sp)
                  slliw        a1, a2, 25
                  sb           a2, 515(sp)
                  lb           a1, 319(sp)
                  divu         s4, a1, ra
                  lbu          s2, -271(sp)
                  c.xor        a1, a1
                  remu         s0, s4, s4
                  divuw        a2, s4, a2
                  addw         a1, s0, a2
                  divuw        s0, a1, a1
                  rem          s0, a2, s4
                  lh           s0, -548(sp)
                  sb           a1, 1272(sp)
                  sb           a1, -307(sp)
                  c.and        s0, a2
                  c.swsp       s2, 124(sp)
                  lui          ra, 143802
                  ld           s2, -336(sp)
                  lh           s2, -182(sp)
                  c.and        s0, a2
                  remw         a1, ra, a1
                  c.lui        a1, 11
                  xor          s0, ra, s2
                  c.xor        a1, a1
                  addw         s0, ra, s2
                  sh           ra, 676(sp)
                  or           a1, s4, s0
                  sb           s4, -86(sp) #end riscv_hazard_instr_stream_0
sub_1_8:          jal          s8, 6f
0:                jal          ra, 13f
1:                jal          gp, 9f
2:                jal          a3, 12f
3:                jal          a4, 19f
4:                c.j          5f
5:                jal          ra, 11f
6:                c.j          3b
7:                jal          ra, 16f
8:                c.j          17f
9:                c.j          14f
10:               jal          ra, 7b
11:               jal          t5, 2b
12:               c.j          1b
13:               jal          ra, 15f
14:               c.j          18f
15:               jal          t1, 8b
16:               jal          s5, 0b
17:               c.j          4b
18:               c.j          20f
19:               c.j          10b
20:               c.srai       a2, 10
                  la           sp, region_0+960 #start riscv_hazard_instr_stream_1
                  mulhsu       t5, t6, s2
                  lb           t6, 49(sp)
                  c.mv         t5, t5
                  lb           s1, 11(sp)
                  lb           t2, -24(sp)
                  c.lwsp       t5, 36(sp)
                  lbu          t2, 14(sp)
                  c.sdsp       t2, 64(sp)
                  c.slli       s2, 11
                  rem          s2, s2, s4
                  lbu          t2, 59(sp)
                  lb           s4, 13(sp)
                  c.sub        s1, s1
                  sltiu        s2, s2, -332
                  c.andi       s1, 17
                  sb           s2, 5(sp)
                  sb           s2, -28(sp)
                  c.addiw      s1, 14
                  lb           s2, -14(sp)
                  sb           t5, 27(sp)
                  sb           s1, 27(sp)
                  c.srai       s1, 22
                  sh           t6, -52(sp)
                  lbu          t2, -27(sp)
                  sllw         t2, s4, s4
                  sb           s1, 55(sp) #end riscv_hazard_instr_stream_1
                  la           t0, region_1+1010 #start riscv_hazard_instr_stream_3
                  c.slli       tp, 7
                  divuw        s6, t4, tp
                  sb           t4, 37(t0)
                  lhu          gp, -48(t0)
                  lui          tp, 455447
                  sh           s7, -64(t0)
                  lb           a4, -45(t0)
                  lb           tp, -29(t0)
                  addi         a4, gp, -742
                  sll          t4, a4, gp
                  sltu         a4, s6, tp
                  subw         t4, s7, s6
                  lh           a4, 32(t0)
                  lbu          t4, -9(t0)
                  c.addiw      tp, -1
                  addi         a4, tp, 893
                  lh           t4, -8(t0)
                  mul          s7, tp, gp
                  lbu          a4, 11(t0)
                  addw         s6, tp, s7
                  and          s6, s6, t4
                  c.lui        t4, 12
                  lbu          gp, 55(t0)
                  lh           s7, 54(t0)
                  lbu          s7, 13(t0)
                  lb           s7, -39(t0)
                  c.or         a4, a4
                  c.addiw      t4, -1
                  add          gp, tp, tp
                  sb           s7, -44(t0)
                  divw         tp, s6, s6
                  lbu          a4, 13(t0)
                  lh           s7, 16(t0) #end riscv_hazard_instr_stream_3
                  la           t6, region_1+523 #start riscv_load_store_hazard_instr_stream_3
                  sw           s4, 805(t6)
                  lw           t5, 805(t6)
                  lh           a4, 805(t6)
                  lbu          s4, 144(t6)
                  c.addw       a3, s0
                  sb           s3, -130(t6)
                  lui          a6, 155678
                  lb           s2, 293(t6)
                  sb           s10, 345(t6)
                  sb           a3, 670(t6)
                  lbu          s8, 1242(t6)
                  mulhu        a6, s11, a0
                  c.xor        a4, a5
                  lbu          a4, 1242(t6)
                  c.or         a1, a2
                  lbu          a0, -184(t6)
                  sd           gp, 205(t6) #end riscv_load_store_hazard_instr_stream_3
                  addi         a1, zero, -8 #init loop 0 counter
                  addw         t6, t5, s9
                  c.mv         t0, s6
                  mulw         a4, t3, s10
                  rem          s5, ra, tp
                  ori          tp, zero, 1978
                  andi         sp, t2, -139
                  addi         s0, zero, -10 #init loop 0 limit
                  c.addi4spn   a3, sp, 528
sub_1_19_0_t:     nop
                  or           s11, s1, a7
                  slt          a6, a7, a0
                  addi         a1, a1, -5 #update loop 0 counter
                  c.xor        s1, s1
                  c.addi16sp   sp, -16
                  lui          t1, 339290
                  slli         sp, gp, 23
                  xori         t2, s8, 1348
                  sraiw        a7, s11, 17
                  c.xor        s1, a3
                  bge          a1, s0, sub_1_19_0_t #branch for loop 0
                  auipc        s5, 775874
                  la           tp, region_1+1860 #start load_store_instr_stream_4
                  lb           a2, -1579(tp)
                  la           s11, region_1+688 #start load_store_instr_stream_0
                  la           a4, region_1+1753 #start load_store_instr_stream_3
                  la           t5, region_1+1976 #start load_store_instr_stream_2
                  lb           t6, -8(a4)
                  lhu          a7, -58(t5)
                  la           s3, region_1+235 #start load_store_instr_stream_1
                  lbu          a3, -13(a4)
                  lbu          a0, -18(t5)
                  sb           a7, 0(a4)
                  lbu          t0, 10(s11)
                  lbu          s4, -16(s3)
                  lb           ra, -54(t5)
                  lh           a7, -28(t5)
                  lbu          s6, -13(a4)
                  sb           t5, -819(tp)
                  sb           a0, -21(t5)
                  lh           s5, -15(a4)
                  lbu          s5, 6(s3)
                  lh           a6, -1674(tp)
                  sb           s0, 1(s11)
                  lh           sp, -6(s11)
                  sb           t0, 178(s3)
                  sb           a0, 2(a4)
                  lh           t6, 2(t5)
                  sh           ra, -81(s3)
                  sb           a1, 3(a4)
                  sb           t1, -27(t5) #end load_store_instr_stream_2
                  sb           tp, -10(a4)
                  sh           a6, 98(tp)
                  lhu          s8, 16(s11)
                  lb           ra, -6(a4)
                  sb           t0, 9(s11)
                  lbu          t2, -1064(tp)
                  lb           zero, 1(s11)
                  lbu          t2, -13(s11)
                  lbu          t6, -165(tp)
                  lbu          t1, 236(s3) #end load_store_instr_stream_1
                  sb           t4, -10(s11)
                  lbu          s4, -14(a4) #end load_store_instr_stream_3
                  lbu          a2, -1147(tp)
                  lbu          t2, -1501(tp) #end load_store_instr_stream_4
                  sb           ra, -11(s11) #end load_store_instr_stream_0
                  la           sp, region_1+1752 #start riscv_load_store_hazard_instr_stream_0
                  lbu          s6, 143(sp)
                  lhu          t1, 54(sp)
                  lbu          a6, 125(sp)
                  c.and        a1, a0
                  lb           s4, 125(sp)
                  lbu          ra, 125(sp)
                  addi         a3, a7, 87
                  sb           a6, -52(sp)
                  c.sdsp       gp, 160(sp)
                  lh           t4, 164(sp)
                  lh           ra, 220(sp)
                  c.addw       s1, a0
                  lw           t2, 220(sp)
                  sw           s4, 220(sp)
                  sb           sp, 220(sp)
                  lb           s11, 220(sp)
                  lb           zero, 220(sp)
                  mul          a2, t4, a1
                  sh           a4, 220(sp)
                  or           t2, ra, s5
                  sub          a0, s1, s8
                  lbu          gp, -83(sp)
                  lb           a6, 143(sp)
                  lbu          s6, 143(sp) #end riscv_load_store_hazard_instr_stream_0
                  la           tp, region_0+1228 #start riscv_load_store_rand_instr_stream_2
                  sw           a3, 232(tp)
                  lh           s3, 682(tp)
                  sb           t6, -553(tp)
                  auipc        s2, 651227
                  sb           a5, -1207(tp)
                  andi         a1, t2, 1699
                  sh           s5, -664(tp)
                  remw         zero, t2, t3
                  mulhu        sp, t5, t2
                  c.sub        s0, a4
                  sb           s11, 237(tp)
                  lb           zero, -523(tp)
                  addiw        sp, a7, 9
                  lbu          s2, -711(tp)
                  c.addi       s8, 10
                  sb           a1, -62(tp)
                  slt          a1, s5, s3
                  slliw        s4, s7, 8
                  lb           s10, -690(tp)
                  remu         s1, s10, t6
                  xor          t5, s9, s3
                  c.addiw      ra, 28
                  c.addiw      t0, -1
                  c.or         a3, s0
                  slliw        a7, s1, 0
                  sraw         s8, s4, t2
                  sh           gp, 120(tp)
                  sb           s0, 169(tp)
                  lb           s1, 653(tp)
                  c.addi16sp   sp, 320
                  c.and        a3, a0
                  c.mv         t1, s6
                  and          a6, s1, s1
                  lbu          zero, -1075(tp)
                  c.addi       t0, -1
                  sb           a7, 335(tp)
                  mulhu        zero, s10, sp
                  c.addiw      ra, 17
                  c.xor        a4, s0
                  lb           t2, -5(tp)
                  sb           s8, 103(tp)
                  slti         s3, s4, -1124
                  mulh         s1, s7, sp
                  c.xor        a0, a3
                  lh           s2, 306(tp)
                  lb           a7, -263(tp)
                  c.slli       t6, 12
                  sw           a0, -724(tp)
                  lb           a0, 761(tp)
                  lb           t2, 355(tp)
                  lbu          s0, -1169(tp)
                  sw           a7, -1192(tp)
                  lbu          t5, -1133(tp)
                  c.and        a0, a5
                  c.addi       a7, -1
                  lbu          t0, 526(tp) #end riscv_load_store_rand_instr_stream_2
                  la           a0, amo_0+48 #start riscv_amo_instr_stream_2
                  lui          a3, 145659
                  sraiw        s10, t5, 19
                  amoswap.d.aq  a3, s7, (a0)
                  and          tp, s4, ra
                  amomax.w.rl   s10, s10, (a0)
                  amominu.w.rl  s7, s9, (a0) #end riscv_amo_instr_stream_2
                  la           a2, amo_0+56 #start riscv_lr_sc_instr_stream_1
                  lr.d.rl       a7, (a2)
                  slliw        a3, a4, 3
                  sc.d          s3, t0, (a2) #end riscv_lr_sc_instr_stream_1
                  la           sp, region_0+984 #start load_store_instr_stream_0
                  lhu          a7, 2(sp)
                  c.ldsp       t1, 24(sp)
                  la           s5, region_1+301 #start load_store_instr_stream_1
                  lh           s4, 1(s5)
                  lh           a7, -48(sp)
                  sh           ra, 38(sp)
                  lb           s2, 0(s5)
                  lbu          t5, 6(sp)
                  lh           s2, -7(s5)
                  lbu          t0, -2(s5)
                  sb           s7, -2(s5) #end load_store_instr_stream_1
                  lhu          a2, -54(sp)
                  lbu          a7, -28(sp) #end load_store_instr_stream_0
                  addi         a6, zero, 8 #init loop 0 counter
                  c.slli       s2, 12
                  sll          a1, s4, a7
                  srl          gp, a5, s0
                  c.or         a1, a1
                  mulhu        tp, s1, a5
                  divuw        a0, s1, a1
                  addiw        s8, t2, 1591
                  addi         t1, zero, 17 #init loop 0 limit
sub_1_21_0_t:     and          t6, t0, a4
                  srli         sp, a0, 0
                  addi         a6, a6, 9 #update loop 0 counter
                  c.slli       a3, 22
                  srai         gp, sp, 41
                  add          s10, s3, s11
                  c.srai       a2, 28
                  and          sp, s10, a4
                  sll          t6, sp, t0
                  sraiw        zero, t4, 16
                  add          a4, s4, s2
                  c.addi4spn   a4, sp, 912
                  bne          a6, t1, sub_1_21_0_t #branch for loop 0
                  or           a2, s8, s7
                  la           s6, region_1+1031 #start load_store_instr_stream_1
                  la           s0, region_0+1903 #start load_store_instr_stream_0
                  sb           a2, -16(s0)
                  lb           s8, -95(s0)
                  lb           a4, -8(s6)
                  sb           t6, 7(s6)
                  lhu          a2, -197(s0)
                  lbu          sp, 36(s0)
                  sb           t3, 8(s6)
                  lbu          s7, -176(s0)
                  lb           a1, -6(s6)
                  lbu          a6, 3(s6)
                  lb           a7, -33(s0)
                  sh           s1, -1(s6)
                  lb           s5, 64(s0)
                  lhu          s3, -31(s0)
                  lb           s5, -6(s6) #end load_store_instr_stream_1
                  lh           ra, -89(s0) #end load_store_instr_stream_0
                  la           a6, region_0+913 #start load_store_instr_stream_4
                  la           s11, region_0+1708 #start load_store_instr_stream_2
                  sb           s1, 8(a6)
                  la           gp, region_0+51 #start load_store_instr_stream_1
                  sh           s6, -24(s11)
                  la           t2, region_0+1946 #start load_store_instr_stream_3
                  lhu          a1, 17(gp)
                  lhu          a4, -158(t2)
                  la           t0, region_0+1917 #start load_store_instr_stream_0
                  lb           a1, -16(t2)
                  sw           t1, -185(t0)
                  lhu          t1, 7(a6)
                  lbu          s10, -189(t2)
                  sb           a1, -38(s11)
                  sb           a0, -253(t2)
                  sb           a5, -79(t0)
                  lbu          a0, -6(a6)
                  sh           t6, -47(gp)
                  sw           a7, -21(t0)
                  lh           a4, -107(t0)
                  lbu          t5, 13(t2)
                  lbu          a2, -15(s11)
                  lb           t6, 58(gp)
                  sb           s6, -47(s11)
                  lb           a7, -33(t2)
                  sb           s4, -31(gp)
                  lb           a0, -233(t2)
                  lh           s1, -17(gp)
                  sd           a2, 37(gp)
                  lbu          ra, -213(t2)
                  sd           s5, -28(s11)
                  lb           ra, -30(t0)
                  lbu          s0, -82(t2)
                  sh           s4, -44(t2) #end load_store_instr_stream_3
                  lbu          a0, -3(s11)
                  lb           t6, -102(t0)
                  sb           gp, 41(s11)
                  lb           a1, -6(a6)
                  lwu          s1, -9(a6)
                  lw           t5, -13(a6) #end load_store_instr_stream_4
                  sh           s0, -95(t0)
                  sb           s3, 8(gp) #end load_store_instr_stream_1
                  sb           sp, 26(t0)
                  lb           t1, -15(s11) #end load_store_instr_stream_2
                  sb           sp, -83(t0) #end load_store_instr_stream_0
                  la           s7, region_0+749 #start riscv_load_store_hazard_instr_stream_1
                  sb           s2, -34(s7)
                  lbu          s4, -34(s7)
                  lbu          s11, -118(s7)
                  lbu          t6, -118(s7)
                  sh           a5, 155(s7)
                  sd           zero, 155(s7)
                  lbu          a6, -173(s7)
                  c.or         s1, a0
                  lb           t2, -173(s7)
                  lb           s11, -170(s7)
                  sb           s10, -170(s7)
                  lb           s4, -58(s7)
                  lbu          t1, -58(s7)
                  lb           tp, -58(s7)
                  sb           a5, -60(s7) #end riscv_load_store_hazard_instr_stream_1
                  la           t1, amo_0+0 #start riscv_lr_sc_instr_stream_2
                  mulhsu       gp, s3, s10
                  remu         s4, t4, t4
                  mulhu        ra, t1, s4
                  addiw        a0, t3, -2017
                  c.sub        a0, s1
                  slliw        s6, s11, 31
                  divuw        t5, a1, a5
                  lr.w          s10, (t1)
                  mulw         s6, a6, s10
                  mulw         s4, s0, ra
                  sltu         sp, s0, tp
                  sc.d          s7, s8, (t1) #end riscv_lr_sc_instr_stream_2
                  addi         s0, zero, 4 #init loop 0 counter
                  sraiw        gp, s0, 30
                  c.li         a2, -1
                  xori         t0, t3, 575
                  sllw         tp, s6, s3
                  srl          a4, a3, t2
                  addi         zero, zero, 0 #init loop 0 limit
                  c.addiw      s4, -1
                  c.or         a2, a5
sub_1_20_0_t:     slti         s3, t2, -363
                  addi         s0, s0, -4 #update loop 0 counter
                  srai         s3, t4, 54
                  remu         s3, s2, s2
                  ori          ra, a1, -1025
                  andi         t5, a7, 65
                  addiw        t6, s4, -482
                  sub          s11, s1, s1
                  and          s4, zero, s6
                  mulw         a3, a5, a7
                  c.bnez       s0, sub_1_20_0_t #branch for loop 0
                  srlw         a4, s2, s3
                  la           t2, amo_0+40 #start riscv_amo_instr_stream_0
                  la           a7, amo_0+48
                  amomaxu.w     a2, t1, (a7)
                  amomaxu.d     gp, s3, (t2)
                  c.addi       s8, 2
                  amoxor.d.aq   s2, zero, (t2)
                  remuw        a2, t2, zero
                  amominu.w     t1, gp, (t2)
                  amomax.d      a6, sp, (a7)
                  amomaxu.d.aq  a4, s4, (a7)
                  amoswap.d.aq  t0, s1, (t2)
                  rem          s2, a1, t6
                  srliw        t4, s6, 20
                  divuw        s2, s8, a0
                  amomax.d.aq   ra, a5, (t2)
                  and          t6, s11, zero
                  amomaxu.w     ra, a7, (t2)
                  c.mv         ra, t0
                  amoxor.d      sp, s9, (a7) #end riscv_amo_instr_stream_0
                  la           sp, region_0+149 #start load_store_instr_stream_1
                  la           s10, region_1+1478 #start load_store_instr_stream_0
                  lh           a3, 48(s10)
                  lbu          a6, 19(sp)
                  lb           s7, -58(sp)
                  sb           sp, -62(sp)
                  sh           zero, -50(s10)
                  sb           s2, 11(s10)
                  lh           a2, 27(sp)
                  lbu          a3, -57(s10)
                  lbu          s8, 31(sp)
                  lb           t5, 63(s10)
                  lb           t0, 62(sp)
                  sb           t3, 33(s10)
                  lw           t5, 35(sp)
                  lbu          s11, 19(s10)
                  sb           zero, -40(sp)
                  lh           s11, 25(sp) #end load_store_instr_stream_1
                  lhu          tp, 60(s10) #end load_store_instr_stream_0
                  la           t0, region_0+441 #start load_store_instr_stream_2
                  la           a1, region_0+179 #start load_store_instr_stream_1
                  lbu          a3, 93(t0)
                  sb           s7, -4(a1)
                  la           t1, region_0+1847 #start load_store_instr_stream_0
                  lb           t6, -792(t1)
                  lbu          s0, 850(t0)
                  lbu          s6, 1026(t0)
                  lbu          s1, 482(t0)
                  lbu          t2, 8(a1)
                  lb           sp, -12(a1)
                  lhu          a2, -381(t1)
                  lb           s11, 4(a1)
                  sh           a5, -1635(t1)
                  lb           a7, -72(t0) #end load_store_instr_stream_2
                  lw           zero, -3(a1)
                  lbu          t5, -1452(t1)
                  lh           sp, 9(a1) #end load_store_instr_stream_1
                  lbu          s8, -363(t1) #end load_store_instr_stream_0
sub_1_10:         jal          s8, 6f
0:                c.j          2f
1:                c.j          7f
2:                jal          ra, 10f
3:                c.j          8f
4:                jal          ra, 5f
5:                c.j          1b
6:                jal          ra, 4b
7:                jal          ra, 9f
8:                c.j          0b
9:                jal          t1, 3b
10:               or           s1, zero, ra
                  la           s6, region_0+1739 #start riscv_load_store_rand_instr_stream_3
                  remu         s3, t4, zero
                  remw         t5, t4, t1
                  c.addw       s0, a2
                  c.nop
                  srli         a7, t1, 39
                  lbu          a1, -30(s6)
                  lbu          t1, 46(s6)
                  lh           a6, -57(s6)
                  nop
                  lb           s10, -61(s6)
                  sb           a2, 3(s6)
                  lb           s4, 42(s6)
                  slliw        t6, s7, 8
                  lhu          t6, -39(s6)
                  c.addiw      a3, 21
                  lbu          a0, 10(s6)
                  sb           s7, 35(s6)
                  subw         a0, zero, zero
                  addiw        s8, a7, 1497
                  mulhu        s1, s0, ra
                  lbu          t0, -44(s6)
                  sb           s1, -39(s6)
                  remuw        s4, s6, s8
                  c.addiw      a6, 15
                  sll          s11, s4, s8
                  sd           t4, 21(s6)
                  mulh         s1, zero, s10
                  sh           s10, -55(s6)
                  sw           a4, -51(s6)
                  lbu          s4, -53(s6)
                  sb           a3, 7(s6)
                  addw         t4, a1, ra
                  xor          s1, s11, a2
                  lbu          a6, -52(s6)
                  c.li         a2, 9
                  lbu          s10, -34(s6)
                  lb           a2, 56(s6)
                  sh           gp, 33(s6)
                  sra          gp, ra, sp
                  lh           s8, -25(s6)
                  xori         s4, a3, -258
                  lb           s3, -34(s6) #end riscv_load_store_rand_instr_stream_3
                  la           s2, region_0+1133 #start load_store_instr_stream_1
                  la           s1, region_1+1902 #start load_store_instr_stream_0
                  lbu          a1, 14(s2)
                  sb           sp, -12(s2)
                  sw           s8, -66(s1)
                  lhu          t5, -11(s2)
                  sh           t0, 54(s1)
                  sb           t4, 6(s2)
                  lbu          s8, -4(s2)
                  sb           gp, 76(s1)
                  lh           a3, 9(s2) #end load_store_instr_stream_1
                  lbu          s8, -7(s1)
                  lb           t0, 65(s1) #end load_store_instr_stream_0
                  la           sp, region_1+1788 #start riscv_load_store_hazard_instr_stream_2
                  c.lwsp       t0, 40(sp)
                  lbu          s4, -433(sp)
                  sb           a0, -433(sp)
                  sub          tp, zero, s7
                  remu         t5, t0, s3
                  lb           t4, -433(sp)
                  sb           t5, -433(sp)
                  sb           t0, -433(sp)
                  sb           t4, -433(sp)
                  lb           s4, -433(sp)
                  sb           tp, -433(sp)
                  lbu          s11, -433(sp)
                  sb           s0, -433(sp)
                  sb           sp, -433(sp)
                  lb           t6, -433(sp)
                  lbu          s7, -433(sp)
                  sb           s3, -433(sp)
                  lb           t0, -433(sp) #end riscv_load_store_hazard_instr_stream_2
                  la           t5, amo_0+56 #start riscv_lr_sc_instr_stream_0
                  xor          a1, t5, a6
                  slli         zero, t4, 16
                  c.srli       a4, 8
                  slti         ra, s8, -610
                  lr.d.aq       s4, (t5)
                  subw         t6, a3, s1
                  mulhu        s11, t0, t6
                  sraw         s1, ra, t1
                  mulhu        t4, s8, s8
                  sc.d          a2, a1, (t5) #end riscv_lr_sc_instr_stream_0
                  la           s3, region_1+88 #start load_store_instr_stream_3
                  la           tp, region_1+939 #start load_store_instr_stream_4
                  la           t5, region_1+1713 #start load_store_instr_stream_2
                  la           s0, region_1+1406 #start load_store_instr_stream_1
                  la           s1, region_1+53 #start load_store_instr_stream_0
                  lbu          gp, 225(s3)
                  ld           s6, 795(s1)
                  lbu          s8, 70(s3)
                  lbu          t2, 4(tp)
                  lbu          ra, 1624(s1)
                  sh           gp, 38(s3)
                  lbu          a4, -177(s0)
                  lbu          s4, 4(t5)
                  lbu          ra, 5(tp)
                  lbu          s4, 1330(s1)
                  sh           t2, 74(s3)
                  lbu          a4, 1568(s1)
                  sw           s10, 222(s0)
                  lbu          s6, 215(s3)
                  lb           s10, -16(tp)
                  lbu          gp, -8(t5)
                  lb           t1, -15(tp)
                  sb           t4, 61(s0)
                  lbu          s2, -2(t5)
                  sb           s1, 929(s1)
                  lbu          s7, 211(s0)
                  lb           s2, -16(t5)
                  sw           a3, -42(s0)
                  lh           t0, 667(s1)
                  lh           a6, 13(t5) #end load_store_instr_stream_2
                  sb           s10, -8(s1)
                  lb           s7, 14(tp)
                  lb           a6, -39(s3)
                  sb           s4, 8(tp)
                  lbu          ra, -117(s0) #end load_store_instr_stream_1
                  lbu          s8, -6(tp)
                  ld           a3, 72(s3) #end load_store_instr_stream_3
                  lw           t2, 9(tp)
                  sb           a0, 1132(s1)
                  sh           a4, 75(s1)
                  sb           t3, -7(tp) #end load_store_instr_stream_4
                  sb           t5, 1538(s1) #end load_store_instr_stream_0
                  remu         s7, s6, a2
                  sltu         s5, a1, gp
                  bne          t0, s3, 3f
3:                c.subw       s1, s0
                  or           s2, sp, s3
                  bgeu         a4, s7, 22f
                  c.nop
                  lui          a2, 535086
                  addi         s8, a2, -969
                  subw         gp, sp, a7
                  lui          a6, 530234
                  divw         s7, tp, s9
                  bltu         a5, s8, 13f
13:               add          s1, zero, a0
                  c.xor        a1, a5
                  div          s2, t4, t4
                  sllw         gp, t3, gp
                  c.bnez       a3, 26f
                  bltu         a2, a1, 27f
                  addiw        a0, ra, 1443
                  andi         a2, s0, -31
                  c.nop
22:               c.and        a3, a1
                  bge          s4, zero, 30f
                  beq          s4, s1, 28f
                  c.beqz       a2, 39f
26:               c.srli       a0, 11
27:               div          sp, t3, zero
28:               slti         s6, gp, -1308
                  div          t2, s3, sp
30:               addiw        gp, s9, 1319
                  c.andi       a0, -1
                  c.lui        s8, 7
                  c.beqz       a1, 35f
                  mulw         t5, t6, s10
35:               mulw         a1, s6, s11
                  c.srai       a1, 1
                  slt          s1, s10, a7
                  blt          a3, tp, 53f
39:               remu         tp, s1, s10
                  c.addi4spn   a2, sp, 64
                  mulhu        t1, ra, s11
                  c.sub        a1, a0
                  c.subw       s1, a2
                  c.slli       t5, 3
                  or           s7, s7, ra
                  c.li         sp, -1
                  blt          t4, a7, 51f
                  auipc        tp, 161085
                  sll          s2, gp, s10
                  bltu         s1, tp, 63f
51:               c.addi16sp   sp, -16
                  mul          zero, a7, a2
53:               c.addi       s4, 2
                  srl          s0, a5, sp
                  sraw         a2, s7, t4
                  sraw         s7, t6, s1
                  slti         a2, t1, 330
                  sltu         s10, a5, s2
                  nop
                  rem          a3, s1, t1
                  blt          a2, s4, 80f
                  addiw        s11, t2, -777
63:               mulh         a6, s10, s3
                  slli         s4, a5, 25
                  bgeu         t2, a6, 75f
                  srl          a6, t4, s1
                  c.nop
                  div          sp, a0, s5
                  mulh         t5, t2, s8
                  srl          zero, a6, a5
                  subw         t0, t3, tp
                  c.or         a1, a2
                  remuw        s1, t3, s8
                  sub          ra, t2, gp
75:               mul          s3, a2, a1
                  sll          a2, s7, zero
                  bltu         a5, tp, 92f
                  add          a3, s7, a4
                  remw         t2, a6, zero
80:               xor          t4, a5, t0
                  bne          a1, t2, 82f
82:               c.beqz       a2, 87f
                  lui          a4, 896715
                  and          gp, t5, s7
                  xor          s0, t4, s8
                  mulw         s11, s4, t1
87:               c.nop
                  rem          t6, gp, s8
                  divu         a2, t6, a4
                  bgeu         s2, s11, 108f
                  add          t6, s2, s0
92:               c.add        t4, s3
                  andi         zero, s0, -1692
                  sll          tp, a4, s3
                  blt          t0, s10, 96f
96:               lui          t2, 334287
                  c.nop
                  bgeu         t6, s10, 117f
                  sltiu        gp, a4, 757
                  sltu         a6, s10, a5
                  xor          s8, s7, a6
                  mulhsu       a3, s4, s1
                  remuw        t6, a7, t0
                  c.andi       a1, 12
                  c.subw       a3, s1
                  c.beqz       a3, 123f
                  sll          s7, t1, s11
108:              and          zero, s0, t4
                  slti         t0, s4, -1009
                  c.li         a1, -1
                  sra          tp, tp, t0
                  mul          a0, tp, t0
                  la           s1, sub_3
                  lui          ra, 189567
                  auipc        s11, 658236
                  addi         s1, s1, -764
                  slti         s0, a7, -1512
                  c.add        s0, s5
                  sll          a1, s10, t3
                  mulw         t2, a4, s9
sub_1_j3:         jalr         s8, s1, 765 #jump sub_1 -> sub_3
                  mulw         s6, s5, s10
                  srl          s10, a1, t2
                  sra          a3, s6, a1
                  mulw         tp, t6, t3
                  remw         s0, t2, s6
                  blt          s5, s6, 117f
                  c.beqz       a4, 117f
                  divu         t4, s5, a1
117:              c.and        s1, a0
                  c.addi4spn   a4, sp, 640
                  slti         a0, s8, 1554
                  add          a1, s10, t0
                  c.or         a4, a2
                  or           a4, s11, t2
123:              c.sub        a0, a0
                  c.xor        s1, a4
                  sll          s6, t2, a6
                  sltu         s6, s11, t5
                  c.lui        s7, 17
                  c.add        a3, a3
                  andi         s8, a6, 58
                  mulh         s5, s1, s11
                  mul          t1, a1, ra
                  beq          a4, a5, 150f
                  slt          gp, zero, t4
                  c.addiw      tp, 12
                  add          sp, s5, s0
                  mulhsu       tp, a0, s1
                  mulhu        s3, a0, a5
                  sll          a4, a3, s6
                  c.lui        s0, 6
                  c.addi4spn   s0, sp, 928
                  c.xor        a0, s1
                  blt          s10, t5, 154f
                  slt          a2, t6, s3
                  c.andi       a3, 18
                  sllw         a1, a0, t1
                  rem          a0, t6, t4
                  srlw         s6, t3, t2
                  bne          t6, t4, 163f
                  srli         a2, sp, 3
150:              c.mv         s4, s2
                  divuw        a3, s7, a2
                  sll          a7, s2, s5
                  and          a7, s1, s0
154:              remuw        t0, s2, t0
                  c.nop
                  sra          s5, a4, s4
                  mulh         a7, t3, s1
                  blt          a6, s1, 177f
                  c.subw       a4, a5
                  ori          s11, s7, 818
                  c.sub        s0, s1
                  sub          tp, t6, t6
163:              srli         a4, a6, 36
                  addiw        sp, a0, -1206
                  xor          a1, s9, s6
                  rem          a4, t3, s0
                  blt          s10, a5, 184f
                  slt          s4, ra, a6
                  c.sub        a0, a3
                  andi         s3, a1, 1011
                  sll          t0, s11, t2
                  xori         s7, sp, 536
                  srai         tp, t1, 0
                  blt          a4, t3, sub_1_j2 #branch to jump instr
                  srl          t5, s6, s1
                  mulhsu       a4, t4, s1
                  divw         s0, s7, tp
                  rem          a6, s1, s10
sub_1_j2:         jal          s8, sub_3 #jump sub_1 -> sub_3
                  xori         s8, t6, -2007
                  c.addiw      s10, -1
                  c.srai       a4, 22
                  c.nop
                  addi         a2, t5, 1711
177:              lui          gp, 33517
                  remw         tp, a7, s9
                  srlw         t2, ra, s8
                  c.addw       a1, a3
                  srli         t5, sp, 12
                  addw         s0, a0, s9
                  xor          t4, ra, s1
184:              bgeu         a7, ra, 191f
                  bgeu         s0, zero, 187f
                  mulh         t5, s11, t5
187:              divw         t2, sp, s0
                  sub          s10, t2, sp
                  subw         t1, ra, t6
                  mul          gp, s0, a7
191:              sltiu        s3, t4, 1261
                  mulhu        s10, s1, s11
                  c.add        a6, t6
                  bltu         s9, sp, 201f
                  bgeu         a0, s9, 210f
                  c.bnez       s0, 197f
197:              xor          a3, t6, s6
                  subw         s1, s0, t5
                  mulhu        a3, s0, s0
                  sraiw        zero, ra, 13
201:              addi         s7, s10, -206
                  sraw         a6, t6, gp
                  ori          s3, a0, 1828
                  bgeu         s4, a4, 218f
                  slt          t1, s6, s1
                  c.beqz       a3, 210f
                  sub          s5, s10, s3
                  c.mv         gp, s0
                  bgeu         tp, s0, 219f
210:              sraw         t6, t0, a0
                  rem          a2, t4, t5
                  ori          ra, t1, -1782
                  addi         s8, a7, 1492
                  c.add        t6, gp
                  beq          a0, s3, 232f
                  c.add        s2, t6
                  remu         t1, ra, t5
218:              c.andi       a1, -1
219:              addi         s1, s0, 592
                  c.addiw      sp, -1
                  c.slli       t6, 3
                  auipc        a3, 528916
                  andi         s8, a6, 1886
                  remw         s8, s3, s5
                  auipc        s7, 750290
                  remu         zero, tp, s6
                  sraiw        s3, t6, 2
                  mulh         s6, s6, t5
                  c.sub        a1, a4
                  c.addw       a3, s0
                  c.addi16sp   sp, 192
232:              divw         zero, a7, zero
                  add          t2, s8, s2
                  remw         t6, s0, s11
                  srli         s7, s5, 38
                  srl          s7, t1, a5
                  lui          s4, 202873
                  andi         t6, a7, 361
                  bgeu         zero, t1, 258f
                  or           a0, a0, t2
                  divw         a0, a0, a3
                  bgeu         s3, a2, 257f
                  srlw         a3, a3, t0
                  blt          a4, s7, 262f
                  andi         s11, s11, 155
                  slli         a4, a0, 52
                  remu         t2, t5, t5
                  c.andi       a3, -1
                  lui          t5, 946637
                  c.addi16sp   sp, 48
                  mulhsu       t6, s0, t3
                  sraiw        gp, s5, 24
                  rem          s1, s5, s4
                  c.beqz       s0, 255f
255:              lui          s3, 288359
                  nop
257:              c.srai       a4, 13
258:              c.lui        s10, 8
                  c.andi       a0, 6
                  c.addw       a0, a0
                  sltiu        zero, s5, -386
262:              mulhu        s2, s5, t2
                  c.subw       a2, s1
                  div          t2, gp, t6
                  lui          t1, 761870
                  bgeu         s4, t0, 268f
                  beq          s4, a0, 285f
268:              div          s4, t6, s1
                  auipc        zero, 177846
                  sllw         s0, a1, a1
                  mulhsu       s11, a4, a3
                  mulw         a7, a4, s11
                  slliw        s1, s2, 9
                  c.addi       s1, 17
                  c.addi       gp, 25
                  slli         a4, s3, 26
                  divu         t2, sp, t2
                  c.xor        s1, a0
                  srlw         s11, a3, ra
                  slliw        t5, gp, 21
                  sltu         t5, t6, a3
                  c.srli       a3, 18
                  or           s4, s6, s11
                  divuw        s0, s8, zero
285:              ori          a2, sp, 107
                  addiw        s6, t5, -1261
                  c.slli       t6, 22
                  sub          a2, zero, s4
                  rem          s8, gp, s4
                  srl          s3, gp, s3
                  remw         gp, a6, s9
                  c.addw       a2, a2
                  srlw         s11, t5, a2
                  srl          s2, tp, t3
                  c.slli       t0, 22
                  xor          t4, a6, s10
                  addi         a0, tp, 1856
                  div          s0, sp, tp
                  srl          s2, s10, a3
                  c.addi16sp   sp, -16
                  c.or         a2, a0
                  c.and        a4, a2
                  andi         s10, t5, 1739
                  srl          zero, t5, t5
                  andi         t1, a4, -1976
                  sltu         t1, t1, s2
                  beq          zero, tp, 324f
                  div          t4, s1, a7
                  ori          ra, s10, -1368
                  c.andi       s1, 28
                  c.and        a0, a1
                  sub          a3, t0, t3
                  slliw        s5, s0, 30
                  remuw        s7, s6, a3
                  srli         s5, a7, 8
                  c.nop
                  ori          s8, t5, -1971
                  c.andi       s0, 1
                  subw         sp, s6, s9
                  bgeu         a2, s10, 327f
                  c.mv         s0, s1
                  xori         ra, ra, 955
                  mulhsu       s10, a4, t2
324:              andi         t4, t4, -1176
                  sltu         t4, s3, t1
                  auipc        a7, 745048
327:              c.slli       a1, 12
                  c.beqz       a0, 332f
                  bge          a0, a4, 338f
                  nop
                  sltiu        a1, t0, 1983
332:              remu         s3, a4, s4
                  c.mv         a7, ra
                  c.addi       s4, 11
                  srai         t6, s6, 47
                  mul          s4, gp, t5
                  c.and        a1, s1
338:              slli         s6, a7, 7
                  c.and        a2, a4
                  c.or         a0, a1
                  beq          a4, tp, 344f
                  andi         a2, ra, 859
                  bltu         s7, t1, 358f
344:              c.srli       s0, 1
                  srliw        t0, zero, 20
                  addi         t6, s2, -687
                  c.srai       a4, 12
                  c.lui        s5, 17
                  xori         zero, gp, 611
                  slliw        t2, t5, 19
                  and          t6, a2, a4
                  and          a3, a4, a2
                  remw         s2, s2, a4
                  mulhu        t4, t6, t5
                  rem          t0, s9, s8
                  divu         s7, s5, s7
                  xor          s0, s11, s3
358:              c.srli       a3, 23
                  or           s8, s8, zero
                  bgeu         s7, s9, 361f
361:              c.addi16sp   sp, 320
                  add          t6, s4, a5
                  slti         t1, a6, -789
                  sltu         t0, a3, t2
                  c.srli       s0, 20
                  c.slli       ra, 14
                  slti         t6, s6, -768
                  slli         s2, a6, 2
                  srlw         s10, t5, zero
                  divuw        a0, a1, a1
                  slti         a1, a4, -1469
                  remu         a6, a7, t1
                  bge          ra, a2, 382f
                  c.and        a3, a0
                  c.li         ra, -1
                  addi         a3, s6, -108
                  c.lui        s4, 31
                  addi         s2, a2, -605
                  srlw         s8, a2, s5
                  remw         s2, s8, s0
                  remuw        sp, t5, zero
382:              remuw        s0, a0, a0
                  c.beqz       a0, 388f
                  c.mv         gp, t5
                  andi         s11, zero, -1785
                  srliw        a1, s10, 29
                  addiw        a6, a4, -686
388:              sltiu        s2, a2, 1862
                  sub          s4, t3, s4
                  c.addi       s7, 17
                  c.nop
                  sraiw        a3, s1, 27
                  blt          tp, s6, 405f
                  bge          sp, s6, 407f
                  subw         a7, s3, s11
                  c.and        s0, a5
                  remw         t1, s4, t4
                  remu         gp, gp, s2
                  ori          zero, a5, 1356
                  srlw         sp, t5, s6
                  remw         s2, s1, s7
                  add          a7, t3, t0
                  c.or         a2, a4
                  sub          ra, s4, a7
405:              nop
                  c.bnez       a2, 407f
407:              srai         t0, a7, 45
                  c.andi       a3, -1
                  divu         s6, s7, t2
                  beq          a6, a1, 412f
                  addi         t2, a1, 1268
412:              c.addi4spn   a2, sp, 592
                  c.or         a3, s1
                  remw         s8, a1, s4
                  sllw         ra, a2, t0
                  ori          s2, t5, -772
                  xori         tp, a0, -1662
                  xor          a0, s7, s0
                  sraiw        t2, zero, 23
                  rem          s3, a7, t4
                  remu         t4, s0, a5
                  mulw         s3, s9, a1
                  c.add        gp, s8
                  andi         s7, gp, 283
                  sltu         s4, a3, tp
                  sllw         s8, s9, s6
                  remuw        s7, a0, s4
                  c.bnez       a4, 445f
                  c.srli       a1, 9
                  c.and        s0, a0
                  srliw        a2, a5, 27
                  lui          s1, 142103
                  c.addi16sp   sp, 384
                  c.add        a6, s5
                  sltiu        tp, s9, -1240
                  slli         s3, t0, 26
                  c.srai       a3, 3
                  auipc        a4, 565282
                  c.bnez       a0, 458f
                  addw         t1, s5, s2
                  sll          zero, t0, a0
                  rem          sp, s10, t5
                  lui          ra, 1016847
                  srlw         sp, t4, s10
445:              c.addiw      gp, 9
                  c.li         s11, 30
                  lui          t4, 839001
                  sra          t0, s7, s9
                  sllw         zero, s11, t3
                  c.srai       s1, 20
                  mul          s11, s10, t1
                  divw         a4, t6, s7
                  c.addi4spn   a3, sp, 816
                  and          gp, ra, s9
                  sub          zero, a1, s11
                  c.slli       a1, 19
                  or           s7, s8, s0
458:              andi         s4, t2, -1857
                  auipc        s11, 374061
                  c.addiw      a2, -1
                  remuw        gp, s1, s7
                  addiw        tp, zero, 1029
                  ori          a2, s7, -822
                  srai         gp, t1, 58
                  auipc        s11, 354856
                  srai         t5, s0, 37
                  srliw        s8, t1, 1
                  addw         a1, s0, a6
                  and          s0, t1, a2
                  sub          s8, s5, t5
                  slt          a0, t2, s2
                  c.addi16sp   sp, 432
                  ori          s6, s9, -346
                  sraw         s10, zero, t6
                  sra          s2, s3, s11
                  srli         s11, a0, 34
                  div          t2, gp, a5
                  sltu         a2, a3, t5
                  xor          s10, t0, s7
                  sltiu        s2, s11, -1772
                  slli         s1, a1, 41
                  addw         t4, a5, s6
                  c.addi16sp   sp, 496
                  nop
                  blt          t2, a1, 504f
                  c.li         s1, 28
                  c.addi4spn   s0, sp, 112
                  rem          s5, s5, t3
                  sraw         t4, a4, a7
                  c.beqz       a4, 492f
                  c.beqz       s0, 506f
492:              addw         s5, s5, a4
                  slt          a3, t4, ra
                  blt          ra, s9, 513f
                  divw         t0, gp, t0
                  and          a7, t5, gp
                  mul          t0, s10, a1
                  c.addi16sp   sp, 112
                  divw         t6, a5, sp
                  c.and        a3, a0
                  or           a2, a2, s5
                  c.addw       a1, a0
                  lui          a2, 433178
504:              addiw        tp, t4, -1718
                  remu         s4, s10, t2
506:              c.mv         a6, a4
                  c.srai       a1, 27
                  c.addw       a1, a4
                  remw         t6, a6, s5
                  mulh         a3, s5, t5
                  c.xor        a1, a3
                  c.beqz       a1, 513f
513:              subw         sp, sp, ra
                  and          a4, t0, sp
                  bne          t1, s7, 516f
516:              c.nop
                  ori          sp, a6, -927
                  c.nop
                  srl          a0, s2, t1
                  srai         a3, a2, 57
                  nop
                  bge          t2, tp, 523f
523:              c.or         a4, s1
                  div          a7, a0, s11
                  remu         s3, zero, t3
                  blt          gp, s11, 528f
                  sraw         s8, zero, a7
528:              srlw         ra, s8, s5
                  remu         zero, t0, t5
                  sraiw        s3, s5, 2
                  sllw         t4, s10, s10
                  sraw         s4, a2, s8
                  c.sub        s1, s0
                  sll          s3, a7, a3
                  mulhsu       s5, a7, t5
                  sraw         s5, sp, s9
                  c.mv         a2, gp
                  slliw        a0, t2, 1
                  c.li         t4, -1
                  sll          s5, s5, t4
                  divu         a4, s5, ra
                  rem          a1, a4, t5
                  div          t0, s6, t4
                  addiw        a0, t0, -188
                  andi         tp, a6, -2042
                  sra          t5, a2, a1
                  slt          sp, s11, sp
                  slliw        s2, zero, 15
                  slti         s0, s8, -1502
                  mulhsu       a2, sp, s7
                  lui          s11, 579947
                  sll          a2, t3, t1
                  c.and        s0, s0
                  srlw         a7, t6, s3
                  ori          a3, t1, 1363
                  xori         a2, t1, -312
                  auipc        a1, 302472
                  sllw         s5, s7, a6
                  remuw        s3, s4, s7
                  c.addi4spn   a3, sp, 416
                  beq          s3, s0, 563f
                  sra          t2, a3, a2
563:              div          sp, a7, s10
                  slliw        a3, zero, 19
                  c.slli       s8, 15
                  bne          s10, t0, 569f
                  beq          a1, a3, 586f
                  xori         s4, s9, 1692
569:              c.addw       s0, a5
                  srai         t2, a3, 31
                  sra          s7, s0, t3
                  srai         s0, s8, 36
                  c.nop
                  c.add        a2, sp
                  bgeu         s3, s6, 584f
                  c.addiw      a0, 10
                  mulh         s5, t3, s3
                  nop
                  mulhsu       s3, t4, s2
                  sra          s4, s8, a5
                  slti         s0, t3, 1490
                  c.addiw      sp, 29
                  addw         s11, s2, tp
584:              xor          s1, a6, a1
                  c.andi       s0, -1
586:              add          t5, t4, t0
                  mulhu        s8, t6, t5
                  mulw         s1, s11, s7
                  remuw        s6, s6, t6
                  c.addi16sp   sp, 48
                  slti         a0, t2, -909
                  slli         s4, a7, 5
                  sltiu        s11, a1, -784
                  sraiw        s11, a5, 18
                  mulhu        gp, t3, s3
                  and          s1, s9, sp
                  c.addiw      t1, 10
                  mulhu        s1, a6, a3
                  c.andi       a1, 2
                  andi         a6, s4, -127
                  addi         ra, a5, -1869
                  lui          s10, 204718
                  beq          t0, s9, 617f
                  c.mv         s0, t3
                  auipc        s10, 75425
                  srl          s0, a3, s6
                  slli         s4, s10, 17
                  srli         t1, t0, 63
                  c.addi16sp   sp, 128
                  srlw         t2, a5, s9
                  c.sub        a1, s1
                  lui          a1, 971223
                  bltu         a7, s0, 631f
                  sra          s1, sp, t1
                  xor          s7, a3, a1
                  c.bnez       a0, 635f
617:              or           ra, t4, s4
                  c.add        gp, s5
                  mulhu        s11, s4, s1
                  mulhsu       s8, tp, a3
                  blt          sp, s1, 638f
                  c.bnez       s0, 626f
                  c.li         s2, 29
                  bgeu         a1, a2, 631f
                  c.lui        s3, 16
626:              andi         tp, s11, 1123
                  addw         t2, t6, t2
                  sltiu        a0, t3, -354
                  c.bnez       s0, 638f
                  mulh         ra, s6, t0
631:              c.add        s5, t4
                  divu         a4, t0, tp
                  subw         a4, s9, a5
                  c.subw       a0, s0
635:              slliw        a3, ra, 21
                  sub          s0, a6, a7
                  remu         a2, t4, a7
638:              c.beqz       a0, 643f
                  subw         t6, s10, t6
                  sltu         a4, a1, s4
                  bgeu         t6, ra, 654f
                  xori         s2, ra, 197
643:              c.srai       a4, 11
                  rem          s2, s6, s9
                  xor          s5, t1, a6
                  xor          s10, tp, t0
                  blt          s4, s8, 649f
                  remuw        s3, t5, ra
649:              c.addiw      a1, 26
                  slt          s2, t6, ra
                  or           sp, s10, t4
                  addi         a6, t4, 1690
                  mul          a4, t1, t5
654:              c.slli       s10, 13
                  slti         t2, s1, 408
                  sra          s1, a0, a5
                  addw         s8, t3, sp
                  remu         a4, s11, s6
                  sraw         sp, s5, a0
                  srliw        s4, s11, 26
                  mulw         s0, t3, t3
                  sltu         s3, s7, a5
                  c.xor        a0, a2
                  bne          gp, gp, 668f
                  auipc        a4, 836683
                  srlw         a7, t5, s2
                  c.or         a3, a0
668:              and          a0, s7, a6
                  nop
                  sltu         tp, s5, a3
                  beq          t0, a0, 678f
                  srai         tp, a2, 54
                  c.addi       a4, 25
                  sra          gp, s8, s9
                  mulhsu       ra, a2, s3
                  c.addiw      a4, 24
                  bne          t0, s4, 694f
678:              c.addw       a0, s1
                  bne          t5, t2, 680f
680:              sub          s8, s9, s3
                  sll          a2, s9, a7
                  mulh         t1, a1, t5
                  sltiu        t2, zero, -1209
                  c.addi       t1, 22
                  auipc        s1, 823202
                  bgeu         t5, t4, 696f
                  div          t2, s10, a7
                  c.srli       a3, 28
                  bne          a5, s6, 706f
                  slliw        s1, t6, 8
                  sraw         t1, s11, s3
                  andi         s2, t0, 1695
                  addw         a3, a0, s7
694:              addiw        a1, t1, -1239
                  ori          s7, s6, -143
696:              c.add        ra, s10
                  beq          a0, t1, 712f
                  srliw        s5, s8, 24
                  xori         gp, tp, 1091
                  rem          s10, a3, a7
                  mul          s10, a4, s8
                  addw         s6, zero, a4
                  andi         s10, s4, 1639
                  mul          a6, a5, ra
                  sll          a1, s9, s4
706:              sltu         s4, a4, s10
                  mulh         t1, a4, a4
                  sllw         a4, t0, a2
                  blt          s6, s4, 721f
                  divuw        a7, t1, a0
                  mulhsu       s1, s9, a5
712:              srai         a1, ra, 6
                  mul          a2, gp, t2
                  mulhsu       tp, t5, zero
                  bge          t4, a1, 730f
                  remw         t0, a3, s11
                  slti         a4, tp, -2043
                  andi         a0, a2, 1957
                  beq          t5, s10, 737f
                  c.addw       s1, a5
721:              c.slli       s5, 15
                  srl          s5, a7, s4
                  c.addi16sp   sp, 208
                  c.bnez       a3, 741f
                  div          a1, s5, t6
                  and          s7, zero, zero
                  slti         t1, a3, 2041
                  sltu         a2, s5, a2
                  bne          a5, ra, 731f
730:              add          s11, t1, s8
731:              bne          s3, a6, 749f
                  c.srai       a2, 12
                  divu         a0, s0, a6
                  slti         s6, a7, -669
                  la           s10, region_1+420 #start riscv_hazard_instr_stream_2
                  lb           t6, 56(s10)
                  lb           a3, -41(s10)
                  c.or         a0, a0
                  sra          sp, a0, a0
                  sb           a3, 50(s10)
                  lhu          a3, 50(s10)
                  lhu          t6, -62(s10)
                  lbu          sp, 59(s10)
                  c.or         a0, a3
                  lh           a3, 32(s10)
                  divuw        sp, tp, t6
                  lb           t6, -24(s10)
                  lb           sp, 35(s10)
                  lbu          t6, -55(s10)
                  c.addi       sp, -1
                  lb           t6, -1(s10)
                  c.lui        a0, 27
                  andi         sp, a3, -1428
                  or           tp, a3, a3
                  lb           s4, 1(s10)
                  c.addi       t6, -1
                  sra          sp, a3, tp
                  lb           t6, 7(s10)
                  sraiw        s4, tp, 4
                  sltu         a3, a3, a0
                  sb           tp, 47(s10)
                  lb           a0, 31(s10)
                  and          a3, t6, sp
                  lhu          t6, 12(s10)
                  sh           a3, -8(s10)
                  divuw        t6, a3, t6
                  c.lui        s4, 13
                  sh           tp, -10(s10)
                  sb           tp, 45(s10)
                  slt          s4, s4, tp
                  sb           a3, 63(s10)
                  sll          s4, a0, a3
                  add          sp, tp, a3
                  sb           tp, 45(s10)
                  sra          a3, a0, sp
                  lbu          t6, 58(s10)
                  sub          tp, tp, a0
                  lbu          a3, 56(s10)
                  sh           a0, 34(s10) #end riscv_hazard_instr_stream_2
                  beq          t4, s3, 737f
                  c.nop
737:              sub          s3, t3, a3
                  divuw        zero, s7, s7
                  slliw        t5, t1, 26
                  mulhsu       s5, a7, t0
741:              mul          ra, tp, t4
                  c.li         s8, -1
                  sra          s5, s11, sp
                  srli         s3, a5, 30
                  xor          s0, t6, a6
                  c.addiw      a0, 28
                  add          t5, s2, a1
                  slti         s6, t1, -939
749:              slliw        a0, gp, 18
                  c.xor        s1, s0
                  sll          a3, s4, a0
                  c.andi       a2, 0
                  or           sp, sp, s10
                  srliw        t4, s9, 25
                  sub          a2, a3, s11
                  c.sub        a0, a5
                  ori          t0, s3, 1409
                  remu         zero, s1, t3
                  beq          s8, a4, 773f
                  c.bnez       a0, 779f
                  slt          a3, t6, s8
                  lui          t1, 682288
                  xori         t6, a4, 351
                  c.addiw      s2, 19
                  c.addi       a2, -1
                  sraw         ra, s3, s2
                  mulh         t6, t6, t2
                  andi         a4, s8, 89
                  sltiu        a7, a3, 711
                  sraiw        a0, a0, 7
                  c.beqz       a4, 780f
                  c.and        a4, a0
773:              lui          t6, 439528
                  blt          s6, zero, 784f
                  addi         a7, s4, 1101
                  remw         a2, s6, a2
                  addw         t5, tp, a1
                  c.lui        s6, 27
779:              mulhsu       s2, t2, s3
780:              beq          s2, t0, 787f
                  srliw        sp, s4, 12
                  bltu         s8, t1, 801f
                  srli         gp, ra, 53
784:              divw         s10, gp, sp
                  divw         a1, s5, gp
                  lui          a7, 267247
787:              c.add        t0, ra
                  sllw         ra, t0, a3
                  bge          t1, a4, 806f
                  sllw         a4, ra, zero
                  c.mv         a1, s2
                  mulhsu       s10, s0, t2
                  mulhu        gp, s9, s9
                  add          s7, s4, s7
                  bgeu         gp, ra, 812f
                  ori          a6, tp, -1813
                  sltiu        s8, s1, -1067
                  sra          a0, t3, t3
                  sraiw        s7, s9, 2
                  srli         s1, t4, 53
801:              c.andi       a0, 19
                  sltu         t6, s4, s7
                  addw         sp, t4, zero
                  sraw         tp, t1, gp
                  divw         sp, t2, t3
806:              c.addi16sp   sp, -16
                  rem          zero, s5, s4
                  sll          t1, s5, a5
                  c.subw       a4, s1
                  lui          t2, 168753
                  c.sub        a4, a0
812:              remu         s2, a5, s3
                  slt          s1, s1, s8
                  xori         a1, a7, 1019
                  bltu         s1, t4, 816f
816:              c.add        t1, s4
                  c.mv         s5, a5
                  bge          a2, s9, 821f
                  c.slli       a0, 15
                  sltu         a7, s3, s0
821:              subw         s2, t2, gp
                  bgeu         t2, s11, 837f
                  c.lui        a2, 18
                  lui          a4, 550214
                  remu         a7, ra, t2
                  c.srai       a1, 9
                  c.beqz       s1, 840f
                  add          s2, t3, t4
                  nop
                  c.mv         a2, a2
                  c.addw       a3, a5
                  nop
                  divuw        a1, a3, gp
                  c.beqz       s0, 849f
                  beq          s5, s2, 854f
                  sll          a3, t5, s5
837:              mul          s8, t2, a5
                  srlw         a4, a1, s3
                  c.or         a4, s0
840:              bgeu         s4, zero, 841f
841:              rem          zero, s9, s10
                  add          s7, t2, t0
                  srliw        a4, s6, 31
                  c.addiw      s7, 28
                  bgeu         s5, sp, 846f
846:              c.li         s11, -1
                  c.bnez       a1, 859f
                  c.addw       s0, a0
849:              div          s2, s3, s9
                  and          s10, s10, s2
                  and          s1, gp, ra
                  slli         t6, s6, 4
                  addw         t1, s9, a6
854:              subw         s8, s0, s4
                  sub          s3, a3, a4
                  addw         a0, a6, s6
                  srl          a7, a0, a4
                  c.addi4spn   a2, sp, 832
859:              slli         t6, s11, 30
                  mulhu        s4, s8, s10
                  c.subw       a0, a5
                  addi         s6, a0, 712
                  addiw        s6, a3, -1650
                  slt          a0, a5, a0
                  sltu         a2, t4, t4
                  c.sub        a3, a1
                  c.slli       s8, 4
                  divw         s0, a5, t4
                  subw         ra, t0, a1
                  c.addi4spn   a2, sp, 432
                  remuw        gp, s11, a6
                  sltiu        a4, s2, 1082
                  la           s10, region_1+280 #start riscv_load_store_rand_instr_stream_0
                  sb           s6, 4(s10)
                  lbu          s11, 7(s10)
                  c.addw       s1, a4
                  c.addw       a1, a0
                  sw           a3, 16(s10)
                  lbu          s11, -13(s10)
                  c.mv         a1, t4
                  c.addw       a0, s1
                  sltiu        s2, t3, -779
                  sd           s7, -16(s10)
                  nop
                  mulhsu       a4, a1, t6
                  and          t2, t0, a2
                  lbu          t6, 9(s10)
                  lbu          a7, 13(s10)
                  lbu          sp, -15(s10)
                  sb           s9, -15(s10)
                  lb           s2, -16(s10)
                  sb           s11, 5(s10)
                  lh           t0, 6(s10)
                  lh           ra, 10(s10)
                  mulhu        ra, ra, s9
                  lbu          s1, 13(s10)
                  lw           a3, 8(s10)
                  c.srai       a0, 12
                  sb           s2, -9(s10)
                  lh           a6, -8(s10)
                  lbu          s11, -15(s10) #end riscv_load_store_rand_instr_stream_0
                  c.sub        s0, a5
                  sllw         a1, tp, s7
                  srai         gp, t6, 27
                  slli         a1, s10, 26
                  sub          s11, t3, a3
                  addiw        s8, s3, 1783
                  lui          a1, 272511
                  bge          s5, s11, 898f
                  addw         a3, s2, s9
                  beq          t3, s1, 883f
883:              ori          a1, t0, 1026
                  mulhsu       s8, a6, s2
                  auipc        a3, 450487
                  divu         s3, tp, t5
                  mulh         t5, t2, t2
                  c.sub        a4, a2
                  mulh         t2, a7, tp
                  div          ra, gp, s0
                  sub          s4, s11, gp
                  sll          a2, a3, s1
                  c.or         a3, a4
                  c.addi4spn   a2, sp, 944
                  ori          sp, t4, 844
                  sub          a6, s7, s9
                  sltiu        s10, s4, 1143
898:              bge          tp, s2, 905f
                  c.addiw      s0, -1
                  add          s4, t4, a7
                  slliw        s4, a6, 3
                  c.srli       a2, 1
                  addw         s6, s6, a2
                  and          s7, gp, a7
905:              slli         t6, s5, 51
                  addi         t0, a5, -1564
                  divuw        s7, t5, s5
                  mulhu        a3, s11, t5
                  c.slli       s5, 5
                  c.addw       s1, a5
                  srli         a2, gp, 51
                  c.addi16sp   sp, -16
                  c.xor        a0, a2
                  c.srli       a0, 2
                  ori          t4, tp, -1170
                  c.mv         a1, s1
                  sltu         a7, t5, a7
                  addi         s5, s10, 1981
                  andi         s0, a2, -236
                  c.andi       a1, 20
                  lui          t0, 271159
                  c.subw       a3, a2
                  mulhsu       s11, s1, a3
                  sltiu        s0, a7, 1998
                  auipc        t1, 783687
                  ori          t4, s1, 1543
                  c.beqz       a2, 936f
                  slliw        t2, a7, 25
                  mulhu        s2, ra, a1
                  c.subw       a0, a4
                  c.sub        s0, a4
                  lui          zero, 181140
                  blt          a3, s5, 948f
                  sllw         a0, t6, t4
                  mul          s2, t6, a5
936:              c.addi16sp   sp, -16
                  c.srai       s0, 9
                  xori         ra, s8, -623
                  add          a1, s1, a6
                  c.andi       s0, 21
                  c.mv         ra, s2
                  c.li         a3, 8
                  remuw        s0, s0, gp
                  bne          s8, s8, 949f
                  c.addi       t0, -1
                  remuw        a0, s8, a1
                  divw         t0, s2, s7
948:              rem          s4, s6, s2
949:              srliw        s4, a2, 0
                  c.srai       a4, 3
                  xor          a3, s1, s8
                  c.bnez       a2, 954f
                  c.srli       s1, 21
954:              c.xor        s0, a3
                  c.slli       s6, 25
                  sltiu        zero, gp, 1953
                  xori         t2, s4, 1108
                  remw         a2, s1, s7
                  mulhsu       a4, t0, s5
                  srai         a6, t0, 36
                  c.subw       s0, a1
                  slliw        zero, s0, 6
                  sll          sp, a7, a4
                  srli         a7, s4, 55
                  xori         s6, s3, 882
                  divw         sp, s11, s11
                  mul          s3, t4, a0
                  xori         ra, ra, -290
                  or           s4, gp, t1
                  bgeu         s8, s5, 974f
                  srai         s11, s6, 27
                  mulw         t6, a3, t5
                  divuw        s11, zero, a3
974:              c.slli       sp, 11
                  slti         a6, tp, 1672
                  c.or         s0, a4
                  sltiu        a7, t0, -495
                  mulhu        a1, s7, s7
                  blt          t4, s5, 983f
                  or           s8, t4, tp
                  addw         a1, t4, a7
                  remw         ra, s7, s10
983:              bltu         t5, a0, 984f
984:              sraiw        sp, s10, 4
                  ori          s0, s0, 651
                  c.bnez       a4, 996f
                  subw         s1, a2, gp
                  c.subw       a0, s0
                  c.addiw      gp, -1
                  sraw         t5, t4, ra
                  c.addi16sp   sp, -16
                  c.srai       a3, 11
                  bgeu         s1, t6, 1012f
                  c.xor        a0, a4
                  divw         tp, t6, a7
996:              beq          t0, a4, 1003f
                  c.mv         a2, s10
                  c.sub        s1, a2
                  subw         s1, a3, tp
                  or           a6, s6, ra
                  slt          s7, a7, s8
                  slti         s4, a0, -366
1003:             sltu         gp, s2, s10
                  divu         a2, a4, a0
                  c.andi       s1, 0
                  slt          t5, s7, a4
                  c.mv         a4, a6
                  sub          t1, a2, t0
                  and          s7, t5, s10
                  sll          s6, gp, t0
                  mulhu        sp, sp, s5
1012:             mulhu        s8, t2, t5
                  xor          s5, a3, s10
                  blt          s5, a5, 1029f
                  rem          a2, s3, tp
                  blt          t1, t5, 1028f
                  c.addw       a0, a5
                  or           s8, a7, s8
                  c.slli       ra, 21
                  andi         s5, a7, 1098
                  xor          tp, t5, a7
                  c.beqz       s0, 1023f
1023:             or           s1, s6, t5
                  xori         gp, a5, 1835
                  bltu         s10, a2, 1042f
                  and          s6, a4, s3
                  sra          s5, a5, a3
1028:             srai         t6, t1, 55
1029:             divuw        a2, s3, zero
                  andi         zero, s8, -1055
                  bne          a4, a3, 1048f
                  c.addw       a3, a5
                  c.xor        a2, a2
                  div          a4, tp, t4
                  srli         s0, tp, 20
                  sub          a0, a2, a5
                  slt          s8, s5, s2
                  srliw        a1, sp, 0
                  remw         t0, a7, s1
                  remuw        t0, s11, a7
                  c.slli       s11, 29
1042:             c.addiw      s0, -1
                  lui          t2, 598034
                  sll          s5, ra, t1
                  mul          a1, zero, t6
                  blt          s3, gp, 1059f
                  bgeu         t5, t3, 1052f
1048:             c.addw       a1, a4
                  srai         s7, tp, 60
                  c.li         a0, -1
                  sll          a3, zero, gp
1052:             or           a2, s9, s6
                  c.andi       a2, 24
                  and          zero, gp, a2
                  addw         a2, a6, a3
                  mulw         s3, a0, t6
                  srai         gp, s11, 52
                  beq          t1, a1, 1076f
1059:             nop
                  bne          t4, t1, 1064f
                  slti         s2, a7, 1748
                  bgeu         t1, s11, 1064f
                  c.sub        a1, a4
1064:             sub          a4, s4, t1
                  sltu         sp, s2, gp
                  mulhsu       s1, s3, s9
                  c.and        a0, a2
                  sub          s10, t0, s7
                  c.addi4spn   s0, sp, 544
                  bltu         a4, s9, 1085f
                  c.addi       t6, 12
                  remuw        zero, s8, s6
                  sraw         gp, t3, s9
                  bgeu         s8, s0, 1091f
                  divu         tp, tp, zero
1076:             srai         s5, t3, 1
                  divw         s7, s11, a2
                  ori          ra, a1, 1020
                  remuw        a7, t1, a7
                  rem          s7, s5, a4
                  bne          s0, ra, 1083f
                  c.beqz       s1, 1091f
1083:             c.addi       s0, -1
                  lui          s0, 214352
1085:             divuw        t4, s1, t2
                  srl          t6, a4, s9
                  remu         t2, zero, s7
                  c.subw       a2, a3
                  mulw         s0, s4, s10
                  sltu         a0, t0, s3
1091:             divw         s4, sp, s5
                  add          s0, t0, s10
                  mul          sp, s1, s1
                  addiw        t4, t6, 443
                  remw         t5, a4, s3
                  div          sp, a5, t4
                  div          s0, s9, s5
                  c.and        a3, a0
                  blt          sp, t3, 1114f
                  c.sub        a0, a0
                  srli         s6, s8, 41
                  bne          tp, gp, 1121f
                  div          s7, s5, a7
                  srliw        a6, ra, 21
                  sllw         ra, s1, t3
                  c.and        a3, a5
                  sltiu        s1, a3, 219
                  divuw        s11, t1, a3
                  divuw        a1, a6, t6
                  remuw        s7, t0, s10
                  blt          a1, s1, 1112f
1112:             srl          gp, s1, a4
                  c.mv         t1, s1
1114:             sll          gp, s8, s4
                  lui          s10, 713265
                  ori          t4, a0, 884
                  sraw         s5, t3, a0
                  srai         ra, s5, 54
                  divuw        a2, a3, s9
                  c.li         gp, 1
1121:             addi         a3, a3, -787
                  addiw        t5, t6, -34
                  c.lui        t2, 6
                  c.li         s3, 21
                  c.mv         s8, s8
                  slti         s4, s1, 113
                  remuw        t0, t1, s2
                  srl          t2, a6, s0
                  auipc        s11, 58045
                  slt          s0, tp, a5
                  auipc        t6, 207118
                  xor          a7, a0, t1
                  c.or         a2, s0
                  c.and        a0, s1
                  subw         a4, a7, t6
                  rem          s11, t5, s6
                  divw         s1, s11, s5
                  c.xor        a3, a2
                  remuw        t0, s6, s0
                  ori          tp, t3, -1182
                  remw         a7, ra, t6
                  mulw         a3, t3, s8
                  bge          a0, a6, 1146f
                  c.subw       a1, a1
                  sra          s7, a3, s9
1146:             addw         s6, s11, s0
                  c.or         a2, a2
                  sllw         sp, a6, s11
                  addw         tp, s8, t0
                  sra          a1, a1, t2
                  ori          s11, s2, 1994
                  divw         s3, zero, s1
                  div          s2, t1, a4
                  andi         s10, t1, 979
                  c.addi4spn   s1, sp, 608
                  ori          t1, t4, -1791
                  c.andi       a4, 14
                  ld           s8, 8(s9)
                  mulw         t1, a1, s2
                  subw         s6, a5, sp
                  add          s6, s9, t5
                  nop
                  addi         s9, s9, 32
                  c.addiw      t1, 11
                  sraiw        a7, a2, 25
                  c.lui        s4, 18
                  andi         s11, t0, -1154
2045:             addi x23, x24, 0
2045:             c.jr x23
sub_4:            c.addw       a1, s1
                  sltiu        s2, s6, -1443
                  addi         s9, s9, -64
                  c.addw       a0, s1
                  c.subw       a2, s1
                  c.srai       s0, 14
                  divu         s3, s5, s5
                  c.add        a2, t2
                  sd           s8, 8(s9)
                  sltu         t5, s9, a1
                  c.sub        a2, a0
                  mulw         a2, s10, a6
                  c.addi       a2, 26
                  c.and        a1, a3
                  slti         zero, a0, 469
                  srli         a4, s8, 8
                  andi         t4, s9, -1482
                  sllw         t2, t6, a1
                  c.srli       a0, 28
                  remuw        s3, s1, s3
                  srai         ra, t5, 44
                  slt          a2, t5, s1
                  srl          a2, a1, t2
                  bge          sp, s7, 14f
                  rem          tp, s1, s7
14:               rem          s1, s5, a5
                  bgeu         s3, a3, 28f
                  add          t4, zero, sp
                  addiw        t1, gp, 823
                  auipc        gp, 66474
                  c.addiw      t4, 20
                  c.slli       a2, 11
                  srl          tp, a2, t1
                  c.lui        a4, 29
                  divw         s4, s10, s5
                  srliw        a2, a2, 14
                  slt          t1, s3, ra
                  mul          ra, t3, gp
                  bge          t0, gp, 34f
28:               mulh         s7, s10, t6
                  slt          s10, a7, gp
                  mul          t6, s5, a3
                  rem          sp, t4, tp
                  srai         a7, a3, 51
                  sltiu        s8, t3, 413
34:               subw         s4, s2, s3
                  sll          s3, ra, tp
                  mulhsu       zero, t0, tp
                  and          t0, t6, s7
                  c.and        a3, a3
                  lui          gp, 331730
                  remuw        t4, a2, sp
                  c.subw       a3, s0
                  xori         s3, t2, -1435
                  c.and        s1, a0
                  and          s3, a6, s10
                  divw         s6, s1, a2
                  c.addi16sp   sp, -16
                  and          s5, a0, s9
                  ori          a4, s7, -245
                  srli         gp, a0, 18
                  c.addiw      a6, -1
                  srli         sp, s2, 58
                  c.slli       s6, 5
                  blt          a3, s3, 66f
                  c.xor        a0, a4
                  c.subw       a2, a1
                  c.mv         t2, a6
                  andi         s4, sp, 1675
                  c.addi16sp   sp, -16
                  slti         a1, a7, -67
                  addw         s6, s0, a4
                  or           t0, s8, zero
                  auipc        t2, 351663
                  c.srai       a3, 27
                  sltiu        a6, a5, 1797
                  addiw        t5, s10, 961
66:               auipc        t4, 122255
                  c.lui        gp, 12
                  nop
                  ld           s8, 8(s9)
                  c.xor        a3, a4
                  addi         s9, s9, 64
                  slliw        t1, s1, 8
                  c.sub        a4, s1
                  c.slli       s0, 28
86:               addi x14, x24, 1
86:               c.jr x14
sub_2:            mulhu        a7, t5, s1
                  subw         s0, s2, t6
                  bltu         zero, s6, sub_2_stack_p
                  divw         s1, s8, t4
                  slliw        a7, a6, 22
sub_2_stack_p:    addi         s9, s9, -56
                  mulhsu       s1, t5, a2
                  sd           s8, 8(s9)
                  slt          a1, zero, s0
                  lui          gp, 657658
                  sltiu        a3, a4, 1959
sub_2_21:         jal          s8, 11f
0:                jal          ra, 18f
1:                jal          ra, 3f
2:                jal          ra, 23f
3:                jal          t2, 10f
4:                jal          t1, 21f
5:                c.j          15f
6:                c.j          16f
7:                c.j          12f
8:                jal          t1, 13f
9:                jal          gp, 1b
10:               jal          ra, 14f
11:               jal          ra, 6b
12:               jal          ra, 4b
13:               c.j          7b
14:               c.j          5b
15:               c.j          17f
16:               c.j          19f
17:               jal          a0, 8b
18:               jal          ra, 22f
19:               jal          ra, 20f
20:               jal          t1, 9b
21:               c.j          0b
22:               c.j          2b
23:               c.slli       a1, 7
                  la           sp, amo_0+32 #start riscv_amo_instr_stream_4
                  c.xor        s1, a1
                  amoadd.d.rl   a1, t5, (sp)
                  amoadd.d      t4, t3, (sp)
                  lui          t0, 585152
                  amomaxu.d.rl  s3, s6, (sp)
                  sltu         s11, a6, s0
                  amoor.d.rl    a2, s1, (sp)
                  amoswap.d.rl  s10, gp, (sp) #end riscv_amo_instr_stream_4
                  la           sp, region_1+576 #start riscv_load_store_hazard_instr_stream_3
                  c.li         a2, 4
                  lb           s2, -523(sp)
                  srlw         t5, a3, a3
                  xori         t0, s9, 1737
                  lbu          a1, -523(sp)
                  lb           a3, 1327(sp)
                  divu         t4, s6, s2
                  sb           t4, -122(sp)
                  c.sdsp       a7, 208(sp)
                  lhu          s10, 1030(sp)
                  ld           t2, 1120(sp)
                  lhu          s6, 1120(sp)
                  lb           s6, 927(sp)
                  addw         a7, t4, a1
                  andi         zero, sp, 1631
                  lb           t2, 927(sp)
                  lb           a0, 1101(sp)
                  mulhsu       gp, a5, s7
                  sb           a0, 277(sp)
                  lb           s10, -280(sp) #end riscv_load_store_hazard_instr_stream_3
sub_2_32:         jal          s8, 2f
0:                jal          ra, 26f
1:                c.j          9f
2:                jal          a3, 15f
3:                jal          ra, 12f
4:                jal          ra, 7f
5:                c.j          18f
6:                jal          t1, 16f
7:                c.j          17f
8:                jal          gp, 25f
9:                c.j          8b
10:               c.j          13f
11:               c.j          14f
12:               jal          t1, 19f
13:               jal          s3, 24f
14:               jal          gp, 27f
15:               c.j          0b
16:               jal          t1, 21f
17:               jal          t1, 10b
18:               c.j          3b
19:               jal          ra, 1b
20:               jal          tp, 11b
21:               jal          ra, 20b
22:               c.j          5b
23:               c.j          4b
24:               jal          ra, 6b
25:               c.j          23b
26:               c.j          22b
27:               lui          zero, 42500
                  la           sp, region_0+1855 #start load_store_instr_stream_0
                  la           t1, region_0+1556 #start load_store_instr_stream_1
                  lbu          tp, 71(sp)
                  lw           a7, -44(t1)
                  lbu          s7, 86(sp)
                  lbu          t5, -53(t1)
                  sh           a2, -18(t1)
                  lb           a6, -180(sp)
                  sb           s9, -45(t1)
                  sb           a7, -93(sp)
                  sh           a6, -22(t1)
                  sw           t6, 8(t1)
                  ld           s1, -135(sp)
                  sb           s0, 23(sp)
                  lhu          gp, -205(sp)
                  lbu          s2, -21(t1)
                  sb           t5, 140(sp)
                  lb           s4, -57(t1)
                  lb           t2, -190(sp)
                  sb           s3, 58(t1) #end load_store_instr_stream_1
                  lbu          a1, 83(sp) #end load_store_instr_stream_0
                  addi         s10, zero, -2 #init loop 1 counter
                  sltu         t0, a2, s1
                  addi         a2, zero, 2 #init loop 1 limit
sub_2_61_1_t:     slti         s3, s1, -1623
                  c.lui        s7, 12
                  c.addi4spn   a0, sp, 576
                  add          s4, t6, tp
                  auipc        t1, 891018
                  addi         gp, s7, -492
                  c.addi16sp   sp, -16
                  or           a0, s5, s9
                  or           a6, s1, a7
                  addi         s10, s10, 2 #update loop 1 counter
                  addi         s5, zero, 10 #init loop 0 counter
                  c.subw       a3, s0
                  sraw         a4, t0, t5
                  remu         zero, a0, t2
                  srl          s2, a3, s4
                  addi         t4, zero, 10 #init loop 0 limit
sub_2_61_0_t:     c.or         s0, s1
                  or           s7, s10, a0
                  addi         s5, s5, -9 #update loop 0 counter
                  andi         s1, gp, -1954
                  and          s11, s0, t0
                  sll          zero, s4, a6
                  bgeu         s5, t4, sub_2_61_0_t #branch for loop 0
                  c.andi       a0, 21
                  subw         t5, s7, s11
                  c.or         s1, a0
                  remuw        a6, a4, s4
                  c.or         a3, a0
                  bne          s10, a2, sub_2_61_1_t #branch for loop 1
                  c.xor        s0, a0
                  la           a3, region_0+1491 #start riscv_hazard_instr_stream_10
                  and          s1, t0, t0
                  sh           s10, -93(a3)
                  c.srai       s1, 13
                  auipc        a7, 546707
                  or           a7, s1, s1
                  lbu          s11, -163(a3)
                  lb           s0, -130(a3)
                  lbu          s0, -34(a3)
                  sb           t0, -205(a3)
                  lb           a7, -125(a3)
                  sb           a7, 0(a3)
                  mulh         a7, s11, s10
                  lb           a7, 35(a3)
                  lbu          s0, -111(a3)
                  slt          s11, a7, s10
                  sb           s0, -156(a3)
                  mulhsu       a7, s0, s1
                  c.slli       s10, 17
                  lhu          s1, -157(a3)
                  lbu          s10, 61(a3)
                  lbu          s10, 48(a3)
                  and          t0, s0, a7
                  c.addiw      t0, 17
                  c.xor        s1, s1
                  lhu          s10, 211(a3)
                  lbu          s1, -239(a3)
                  c.addiw      s10, 18
                  lw           t0, -67(a3)
                  lb           s0, -179(a3)
                  sb           t0, -170(a3)
                  lwu          s0, -83(a3)
                  lbu          s11, -223(a3)
                  lbu          t0, -244(a3)
                  lh           s0, 1(a3)
                  sb           s10, 214(a3)
                  sb           t0, -224(a3) #end riscv_hazard_instr_stream_10
sub_2_22:         jal          s8, 10f
0:                c.j          4f
1:                jal          a6, 6f
2:                c.j          8f
3:                jal          ra, 12f
4:                jal          a6, 11f
5:                c.j          1b
6:                c.j          3b
7:                jal          t1, 5b
8:                jal          t1, 0b
9:                jal          tp, 7b
10:               jal          t6, 2b
11:               jal          ra, 9b
12:               c.j          13f
13:               divw         s4, a3, a6
                  la           s8, amo_0+32 #start riscv_amo_instr_stream_5
                  la           a6, amo_0+16
                  la           a0, amo_0+0
                  amoadd.d      s1, s9, (a6)
                  amoxor.w      s3, s1, (a6)
                  amomaxu.d.rl  s5, ra, (s8)
                  amoand.d.rl   sp, s4, (a6)
                  amoswap.d.rl  t2, t0, (a6)
                  amominu.w.rl  s4, a4, (a6)
                  amoadd.d      t6, t2, (a0) #end riscv_amo_instr_stream_5
                  la           ra, region_0+281 #start load_store_instr_stream_1
                  la           a6, region_1+1320 #start load_store_instr_stream_0
                  sh           a2, -3(ra)
                  sb           s7, -6(ra)
                  lb           s8, -11(ra)
                  lbu          s0, -943(a6)
                  lbu          s2, -5(ra)
                  lbu          tp, -314(a6)
                  lb           s6, -9(ra)
                  lb           s11, -128(a6)
                  lb           t6, -8(ra)
                  sb           t5, -8(ra)
                  lbu          t6, -530(a6)
                  lwu          s2, -1(ra)
                  lbu          s5, 7(ra) #end load_store_instr_stream_1
                  lbu          s5, 236(a6) #end load_store_instr_stream_0
                  la           gp, region_0+416 #start load_store_instr_stream_1
                  la           s11, region_0+40 #start load_store_instr_stream_0
                  lb           s4, -15(s11)
                  sb           s10, -25(s11)
                  lw           s8, 4(s11)
                  lb           a4, -26(gp)
                  lb           t4, 57(gp)
                  sh           s11, 54(gp)
                  lbu          zero, 23(s11)
                  lbu          a7, -22(gp)
                  sb           s9, 50(gp)
                  sb           s9, 56(s11)
                  lb           a6, 51(s11)
                  lb           sp, 31(gp)
                  lbu          s2, -19(gp)
                  lhu          s6, 38(s11)
                  lb           a7, 30(gp)
                  lh           s4, 56(s11)
                  lh           s1, -2(gp)
                  lbu          ra, -18(gp) #end load_store_instr_stream_1
                  lb           s0, 3(s11) #end load_store_instr_stream_0
                  addi         ra, zero, 4 #init loop 0 counter
                  sllw         s8, s8, t1
                  slt          s3, s3, s6
                  c.add        a7, a7
                  sltiu        s1, t0, 1226
                  xori         s6, t6, -1863
                  c.li         t4, 31
                  c.addw       a1, a3
                  sra          t4, s6, s11
                  xor          s1, a4, t3
                  addi         a2, zero, -1 #init loop 0 limit
                  sraw         a7, s0, t0
sub_2_58_0_t:     mul          a7, s11, t2
                  addiw        s1, s6, 763
                  c.addi4spn   a4, sp, 384
                  addw         a6, a0, gp
                  addi         ra, ra, -8 #update loop 0 counter
                  sraiw        t5, s6, 16
                  mulw         tp, s7, t5
                  c.addiw      t1, 2
                  bge          ra, a2, sub_2_58_0_t #branch for loop 0
                  div          s0, t5, s1
                  la           sp, region_0+593 #start riscv_load_store_rand_instr_stream_0
                  sb           t4, -250(sp)
                  sra          t6, a4, zero
                  lbu          t1, -94(sp)
                  add          t0, a4, a2
                  remu         s0, s4, a3
                  lb           a4, -56(sp)
                  lh           zero, 83(sp)
                  rem          tp, gp, a6
                  slt          s11, a4, s7
                  addi         s0, s9, 276
                  c.add        t4, a5
                  sltu         a0, t6, s11
                  lh           s5, 107(sp)
                  addiw        s2, zero, 1646
                  lh           s5, 15(sp)
                  rem          s3, t0, s11
                  c.addiw      t4, 7
                  c.mv         s4, gp
                  ld           s6, -193(sp)
                  lbu          s0, -166(sp)
                  c.sub        s1, a2
                  sub          s7, s6, s3
                  c.or         a1, s0
                  addiw        s11, s2, 2029
                  sraiw        a4, s0, 31
                  divw         t2, a2, s3
                  mulhsu       t0, zero, s1
                  lb           t5, 68(sp)
                  mulh         s2, t5, s6
                  ori          s8, sp, 795
                  c.subw       a2, a5
                  and          a7, gp, t2
                  or           a7, sp, s1
                  lhu          a1, 195(sp) #end riscv_load_store_rand_instr_stream_0
sub_2_31:         jal          s8, 20f
0:                c.j          1f
1:                jal          t0, 8f
2:                c.j          3f
3:                c.j          10f
4:                c.j          21f
5:                c.j          4b
6:                jal          a7, 18f
7:                jal          a7, 9f
8:                c.j          12f
9:                c.j          16f
10:               c.j          13f
11:               jal          ra, 24f
12:               jal          s11, 23f
13:               jal          s10, 25f
14:               jal          s11, 5b
15:               c.j          2b
16:               c.j          14b
17:               jal          ra, 19f
18:               c.j          22f
19:               c.j          0b
20:               jal          ra, 11b
21:               jal          t1, 17b
22:               c.j          15b
23:               jal          s6, 6b
24:               jal          ra, 7b
25:               addw         a3, a5, s2
sub_2_28:         jal          s8, 1f
0:                jal          t1, 6f
1:                c.j          3f
2:                c.j          7f
3:                c.j          5f
4:                c.j          10f
5:                c.j          2b
6:                jal          ra, 8f
7:                jal          ra, 0b
8:                jal          t1, 9f
9:                c.j          4b
10:               mulh         a3, a1, t5
                  la           a3, amo_0+48 #start riscv_lr_sc_instr_stream_5
                  lr.d.rl       t2, (a3)
                  srli         s1, s5, 36
                  c.srai       a0, 14
                  c.addi16sp   sp, -16
                  mulhu        s0, a6, a0
                  slt          t4, s3, s10
                  c.xor        a0, a4
                  c.srli       a4, 14
                  and          s4, a5, a1
                  sc.w.rl       a1, s9, (a3) #end riscv_lr_sc_instr_stream_5
                  la           s3, amo_0+0 #start riscv_lr_sc_instr_stream_1
                  c.addiw      a3, 28
                  lr.w.rl       t2, (s3)
                  c.srai       a4, 16
                  divuw        s1, t6, a4
                  subw         t0, t3, s8
                  c.addi4spn   s1, sp, 848
                  nop
                  c.addi16sp   sp, -16
                  c.li         s7, -1
                  sc.d          s4, a5, (s3) #end riscv_lr_sc_instr_stream_1
                  addi         a2, zero, -8 #init loop 0 counter
                  srli         gp, s10, 55
                  c.addi       s8, 8
                  c.or         s1, a0
                  addi         zero, zero, 0 #init loop 0 limit
                  c.sub        s0, a3
sub_2_65_0_t:     mulh         tp, s4, s3
                  divu         a4, t5, s5
                  sub          a1, s8, s0
                  addi         a2, a2, 8 #update loop 0 counter
                  c.srli       a0, 9
                  mulw         s7, a4, a4
                  c.mv         ra, gp
                  c.subw       a3, a0
                  srli         t2, t4, 35
                  sra          s8, tp, t5
                  c.or         s0, a2
                  c.bnez       a2, sub_2_65_0_t #branch for loop 0
                  xori         a1, s3, 1372
                  la           sp, region_1+1844 #start riscv_load_store_rand_instr_stream_7
                  andi         s3, s0, -498
                  sllw         t5, a4, a3
                  lb           s11, 121(sp)
                  lb           t4, -194(sp)
                  c.xor        s1, a4
                  c.or         a4, a2
                  lb           s6, 83(sp)
                  sb           a1, 123(sp)
                  sh           tp, 136(sp)
                  lb           t2, 121(sp)
                  lbu          gp, -103(sp)
                  sh           a5, -234(sp)
                  lhu          t6, -36(sp)
                  c.add        s1, sp
                  c.lwsp       t5, 16(sp)
                  srlw         s0, t6, a2
                  sb           s2, -51(sp)
                  lbu          s0, -11(sp)
                  sb           a2, 59(sp)
                  sb           tp, -63(sp)
                  ld           a3, -164(sp)
                  lw           s4, -92(sp)
                  sd           a1, -164(sp)
                  c.sub        a2, a2
                  sd           s5, 20(sp)
                  c.subw       a3, a3
                  sll          s6, gp, a6
                  xor          s11, t0, a6
                  c.lwsp       s4, 96(sp)
                  remw         a3, sp, zero
                  lhu          a6, 30(sp)
                  sb           t6, -231(sp)
                  c.swsp       t4, 88(sp)
                  sb           t2, -101(sp)
                  lbu          a6, -85(sp)
                  c.add        gp, t5
                  slliw        a7, a1, 8
                  lw           s0, -152(sp)
                  sltu         t1, s10, t3
                  andi         t1, s3, 1726
                  lbu          t2, -207(sp)
                  sltiu        s1, a7, -1068
                  lb           zero, 50(sp) #end riscv_load_store_rand_instr_stream_7
                  la           a7, amo_0+32 #start riscv_amo_instr_stream_7
                  la           sp, amo_0+56
                  la           t5, amo_0+40
                  la           t2, amo_0+16
                  divuw        t1, s0, s2
                  amomin.d      s5, a0, (a7)
                  amoadd.w.rl   t1, s4, (sp)
                  amoand.d.rl   a0, zero, (sp)
                  lui          t4, 204026
                  lui          t1, 891027
                  c.addw       s1, a5
                  amoxor.d      s10, s11, (t5)
                  amoor.d.aq    a4, t1, (t5)
                  amoand.d.rl   s2, a7, (t5)
                  sraw         s2, s1, t4
                  amoand.d      t1, s5, (t5)
                  amomaxu.d.rl  t4, s3, (t5)
                  slt          s5, gp, a1
                  amoand.d      s2, a2, (sp)
                  amoswap.w     s4, t2, (t5) #end riscv_amo_instr_stream_7
                  la           a1, region_1+1655 #start load_store_instr_stream_1
                  lbu          t5, 34(a1)
                  la           t1, region_1+1155 #start load_store_instr_stream_0
                  sb           s4, -23(a1)
                  sb           s4, -59(t1)
                  lb           a6, 19(t1)
                  lhu          t0, -45(a1)
                  lb           t0, 8(a1)
                  lb           t6, 25(a1)
                  lb           a3, 18(a1)
                  lh           s10, -25(t1)
                  sb           gp, -48(t1)
                  lhu          a0, 23(t1)
                  lb           zero, 12(t1)
                  sw           t0, -23(t1)
                  sb           s11, 2(a1) #end load_store_instr_stream_1
                  lb           s1, -54(t1) #end load_store_instr_stream_0
                  la           s2, region_0+1459 #start riscv_load_store_rand_instr_stream_9
                  lbu          s6, -6(s2)
                  add          gp, t1, a0
                  or           t6, t0, t3
                  xori         t0, tp, -934
                  c.addw       a2, s0
                  lb           zero, 6(s2)
                  c.addw       a0, a5
                  remw         s11, s11, t5
                  addw         a1, s4, zero
                  or           s10, s1, s8
                  lwu          s0, 13(s2)
                  lb           zero, 0(s2)
                  lw           tp, 13(s2)
                  remuw        s1, s1, s10
                  divw         t6, s1, s8
                  and          a1, t6, tp
                  lhu          a0, -1(s2)
                  lbu          s11, -16(s2)
                  rem          zero, a5, sp
                  sb           s4, -8(s2)
                  lbu          tp, 11(s2)
                  divu         t5, zero, a2
                  c.or         a1, a4
                  c.li         a6, -1
                  sh           s11, 15(s2)
                  sb           s6, -8(s2)
                  divuw        s10, s7, a4
                  addi         a3, a3, 1820
                  lh           gp, 7(s2)
                  c.sub        a2, a0
                  lw           t2, 5(s2)
                  addi         s8, s7, 1348
                  c.and        s0, s0
                  sra          a6, a6, a3
                  mulw         a7, sp, gp
                  remuw        s5, s0, s10
                  divu         t4, s11, t5
                  lh           a2, -9(s2)
                  lhu          t5, -15(s2)
                  mul          t6, t5, a1
                  addiw        tp, s3, -1033
                  mulw         a4, t5, s4
                  sltiu        s7, s11, -910
                  sb           t3, -14(s2)
                  lbu          a0, 16(s2) #end riscv_load_store_rand_instr_stream_9
                  la           s0, region_0+24 #start riscv_hazard_instr_stream_5
                  mulhsu       t6, t0, a4
                  c.slli       a0, 31
                  c.subw       a0, a4
                  c.subw       a0, s1
                  c.addi16sp   sp, 224
                  slliw        a0, a0, 11
                  c.add        t0, a0
                  srl          a0, a0, a0
                  lhu          t6, 128(s0)
                  c.andi       a4, -1
                  sb           sp, 1313(s0)
                  lbu          t6, 1562(s0)
                  mulh         s1, t0, sp
                  srl          s1, s1, s1
                  sltiu        t0, a4, 817
                  sll          a4, t6, sp
                  xori         s1, a0, 1155
                  c.slli       a0, 31
                  lbu          sp, 331(s0)
                  c.xor        a4, a4
                  sb           t6, 1434(s0)
                  lb           t0, 1444(s0)
                  c.add        a0, t0
                  mulhu        t6, t0, s1
                  addiw        t6, s1, 177
                  lhu          t6, 1436(s0)
                  srl          a0, t6, t0
                  sb           t0, 827(s0)
                  sw           a0, 900(s0)
                  sb           s1, 77(s0) #end riscv_hazard_instr_stream_5
                  la           ra, region_1+1217 #start load_store_instr_stream_0
                  la           s7, region_0+1233 #start load_store_instr_stream_1
                  sb           s5, -146(ra)
                  lbu          s4, -2(s7)
                  sb           t6, -143(ra)
                  lb           t6, -195(ra)
                  sh           s8, 31(s7)
                  lb           s2, -32(s7)
                  sb           s2, 192(ra)
                  lbu          s5, 100(ra)
                  sb           a0, 204(ra)
                  sb           s3, 32(s7)
                  lbu          s8, -18(s7) #end load_store_instr_stream_1
                  lbu          a0, 156(ra) #end load_store_instr_stream_0
                  la           t6, region_0+1773 #start riscv_load_store_hazard_instr_stream_6
                  sb           s2, -10(t6)
                  lb           a7, -10(t6)
                  sb           s6, -4(t6)
                  lui          ra, 870035
                  lw           zero, 7(t6)
                  lbu          a1, 7(t6)
                  mul          s3, tp, s7
                  lw           t1, 7(t6)
                  sw           s8, 7(t6)
                  lbu          s4, 7(t6)
                  lhu          a3, 7(t6)
                  sh           s5, 7(t6)
                  sh           t0, 7(t6)
                  c.lui        a7, 28
                  sh           t4, 13(t6)
                  lb           a4, 13(t6)
                  mulh         gp, t4, zero
                  lb           s1, 13(t6)
                  sb           zero, 13(t6)
                  sh           a4, 13(t6) #end riscv_load_store_hazard_instr_stream_6
                  la           s10, region_0+662 #start load_store_instr_stream_0
                  la           s8, region_0+1758 #start load_store_instr_stream_1
                  sb           s7, 57(s10)
                  la           s11, region_0+1229 #start load_store_instr_stream_2
                  sb           t1, -53(s8)
                  lb           t1, 24(s10)
                  sd           a4, -29(s11)
                  lhu          ra, 68(s8)
                  lb           gp, -10(s11)
                  lh           ra, -32(s10)
                  lb           zero, 52(s11)
                  lh           a3, -82(s8)
                  lb           a2, -198(s8)
                  lhu          s3, 23(s11)
                  lb           t2, 25(s8)
                  sd           s0, -6(s10)
                  sh           a6, -242(s8)
                  sb           t4, -22(s10)
                  lh           t0, -202(s8)
                  lh           a3, -54(s10)
                  lb           s6, 1(s10)
                  sw           a7, -30(s8)
                  sb           t6, 28(s11)
                  sb           a4, 180(s8)
                  lbu          s3, 0(s11)
                  lh           s4, -174(s8) #end load_store_instr_stream_1
                  lh           t0, 61(s11)
                  lbu          s7, 1(s10)
                  lbu          a4, -49(s11) #end load_store_instr_stream_2
                  lbu          gp, -49(s10)
                  sb           a1, -54(s10) #end load_store_instr_stream_0
                  la           sp, region_0+736 #start riscv_hazard_instr_stream_4
                  sh           s2, 820(sp)
                  auipc        s2, 526473
                  add          s8, t4, t0
                  sb           t4, -57(sp)
                  lw           t0, -448(sp)
                  lb           s1, -480(sp)
                  divw         t0, a0, t4
                  slt          s1, t4, a0
                  sb           t0, -122(sp)
                  sh           s2, 756(sp)
                  lbu          s8, 551(sp)
                  sh           s8, -160(sp)
                  sb           s8, -501(sp)
                  lbu          s1, -165(sp)
                  remuw        t4, t4, t0
                  lh           t4, 618(sp)
                  div          s2, a0, s2
                  c.andi       s1, -1
                  srlw         s1, t0, a0
                  sub          t0, a0, t0
                  mulhsu       s8, a0, s1
                  divu         t0, t0, t4
                  lbu          s1, -262(sp)
                  slt          s2, a0, s1
                  xor          t4, a0, a0
                  lw           s8, -300(sp)
                  c.sdsp       s2, 112(sp)
                  lw           s1, -400(sp)
                  srl          s1, a0, t0
                  c.ldsp       a0, 168(sp)
                  c.addi       t0, 20
                  lhu          s8, 488(sp)
                  subw         s8, a0, t0
                  sub          t0, s8, s1
                  sll          s1, t0, s8
                  c.subw       a0, a0
                  lbu          t4, -398(sp)
                  mulh         t4, a0, t4
                  xori         s2, a0, 459
                  sb           s8, 174(sp)
                  lhu          a0, -286(sp)
                  slliw        a0, s1, 3
                  sb           s1, 1006(sp)
                  lb           t0, 432(sp)
                  sb           s1, 771(sp)
                  lwu          t0, -600(sp)
                  slt          t4, a0, t0
                  lbu          a0, 822(sp)
                  srai         s1, s8, 62
                  sh           s2, -258(sp) #end riscv_hazard_instr_stream_4
                  la           s0, region_0+1589 #start load_store_instr_stream_1
                  sw           t2, 143(s0)
                  la           a3, region_0+1759 #start load_store_instr_stream_2
                  la           t6, region_0+63 #start load_store_instr_stream_0
                  lbu          a7, 3(t6)
                  sh           s1, -13(a3)
                  lbu          a0, -19(s0)
                  lb           s4, -8(t6)
                  lbu          s8, 106(s0)
                  lw           s5, 1(t6)
                  sh           a5, -151(s0)
                  lb           s10, 9(s0)
                  lb           s3, 8(t6)
                  lbu          a4, -16(a3)
                  lbu          s7, -94(s0)
                  lbu          a0, -11(a3)
                  lbu          a2, 6(t6)
                  lb           ra, -8(a3)
                  lh           a6, 59(s0)
                  lb           a4, 154(s0)
                  lbu          t2, 6(a3) #end load_store_instr_stream_2
                  sb           s7, -1(t6)
                  lb           t0, -177(s0)
                  lbu          zero, 54(s0) #end load_store_instr_stream_1
                  lh           t4, 1(t6) #end load_store_instr_stream_0
                  la           tp, region_1+835 #start load_store_instr_stream_2
                  la           s1, region_1+1087 #start load_store_instr_stream_3
                  la           t1, region_1+1933 #start load_store_instr_stream_1
                  sb           t5, 11(tp)
                  lhu          t6, -7(tp)
                  lb           s3, 8(tp)
                  lbu          a4, -143(s1)
                  la           a1, region_1+1099 #start load_store_instr_stream_0
                  sb           t1, -14(tp)
                  sh           s3, 217(s1)
                  lb           ra, -1087(t1)
                  lbu          a6, -1884(t1)
                  lb           a3, -648(a1)
                  lwu          a7, -933(t1)
                  lbu          s7, -8(tp)
                  lh           a4, 7(tp)
                  lb           t5, -134(a1)
                  lbu          t5, -904(t1)
                  lhu          t6, -11(tp)
                  sb           t0, -496(t1)
                  sb           ra, 15(tp)
                  lhu          ra, 421(a1)
                  lhu          s7, 113(s1)
                  lbu          s3, -11(tp)
                  lhu          s10, 3(s1)
                  sh           a7, -277(a1)
                  lb           a7, 68(a1)
                  lbu          sp, 108(s1) #end load_store_instr_stream_3
                  lhu          s3, 7(tp) #end load_store_instr_stream_2
                  sb           s11, -1664(t1) #end load_store_instr_stream_1
                  sd           s7, -691(a1) #end load_store_instr_stream_0
                  la           s3, amo_0+24 #start riscv_lr_sc_instr_stream_8
                  divu         s8, s8, a7
                  mul          a7, t6, s2
                  c.andi       a4, 21
                  c.nop
                  subw         tp, s7, a2
                  c.andi       a0, -1
                  sltiu        s8, a1, 1189
                  lui          sp, 820554
                  srli         s0, t1, 41
                  subw         a7, a0, a5
                  lr.w          a0, (s3)
                  c.subw       a1, a2
                  auipc        s8, 447346
                  sc.w          a6, ra, (s3) #end riscv_lr_sc_instr_stream_8
                  la           sp, region_1+1805 #start riscv_load_store_hazard_instr_stream_10
                  lhu          a7, 1(sp)
                  c.li         s6, -1
                  c.xor        s1, a4
                  and          a1, a4, s6
                  mulhu        t5, t4, s3
                  sh           a3, 1(sp)
                  lh           a6, 1(sp)
                  lb           s2, 1(sp)
                  sb           a0, -2(sp)
                  lbu          s10, -2(sp)
                  lb           s11, -2(sp)
                  lbu          a7, 16(sp)
                  lbu          t2, 16(sp)
                  lbu          s2, 16(sp)
                  lh           ra, -11(sp)
                  c.sub        s0, a0
                  lb           a1, -11(sp)
                  lbu          gp, -11(sp)
                  lb           a0, -2(sp)
                  srai         zero, t6, 28
                  lb           t4, 14(sp) #end riscv_load_store_hazard_instr_stream_10
                  la           s8, region_1+1931 #start riscv_load_store_hazard_instr_stream_7
                  lw           s10, 9(s8)
                  lhu          s6, 9(s8)
                  lb           t4, 3(s8)
                  mul          s4, s8, t1
                  c.slli       t0, 10
                  sh           t2, 3(s8)
                  ld           a6, -3(s8)
                  sw           tp, -3(s8)
                  ld           t0, -3(s8)
                  lw           s6, 5(s8)
                  sb           s7, 2(s8)
                  mulh         t5, a0, gp
                  lb           sp, 2(s8)
                  lbu          t0, -14(s8)
                  lb           a4, 6(s8)
                  lbu          a2, 6(s8)
                  sb           t6, 6(s8)
                  sb           zero, 6(s8)
                  lbu          a3, -11(s8)
                  sb           s11, -11(s8)
                  sub          tp, a6, t3
                  lb           gp, 8(s8) #end riscv_load_store_hazard_instr_stream_7
                  la           sp, region_0+471 #start riscv_load_store_hazard_instr_stream_2
                  srliw        t2, tp, 8
                  sh           a7, 1087(sp)
                  sh           s9, 1087(sp)
                  lbu          a7, 1087(sp)
                  lbu          a6, 410(sp)
                  nop
                  sb           t2, 410(sp)
                  lb           t0, 410(sp)
                  lb           s2, 410(sp)
                  lb           s2, 208(sp)
                  sb           s3, 1413(sp)
                  lbu          zero, -70(sp)
                  lb           s1, -70(sp)
                  lb           t4, -70(sp)
                  sb           tp, -70(sp)
                  lbu          a7, -70(sp)
                  sb           s6, -70(sp)
                  lbu          s11, 823(sp)
                  lb           a3, 823(sp)
                  lbu          ra, 823(sp)
                  sb           s3, 823(sp)
                  lbu          s1, 659(sp) #end riscv_load_store_hazard_instr_stream_2
                  addi         s0, zero, 8 #init loop 1 counter
                  srai         a0, zero, 17
                  c.nop
                  addi         zero, zero, 0 #init loop 1 limit
sub_2_57_1_t:     c.add        s10, s4
                  sra          s5, t3, a7
                  addi         a6, s6, 1800
                  addi         s0, s0, -8 #update loop 1 counter
                  c.mv         a7, a2
                  addi         gp, zero, 10 #init loop 0 counter
                  addi         s11, zero, 6 #init loop 0 limit
                  lui          t1, 820790
sub_2_57_0_t:     c.sub        a2, a4
                  addi         gp, gp, -5 #update loop 0 counter
                  bgeu         gp, s11, sub_2_57_0_t #branch for loop 0
                  c.lui        s3, 6
                  c.bnez       s0, sub_2_57_1_t #branch for loop 1
                  c.subw       a1, s0
                  la           s7, amo_0+24 #start riscv_lr_sc_instr_stream_2
                  lr.w.aq       s2, (s7)
                  sc.d.aq       t6, a3, (s7) #end riscv_lr_sc_instr_stream_2
                  la           t4, region_0+1532 #start load_store_instr_stream_1
                  la           tp, region_0+1929 #start load_store_instr_stream_3
                  la           sp, region_0+1787 #start load_store_instr_stream_0
                  lb           t2, -15(sp)
                  la           a0, region_0+1491 #start load_store_instr_stream_2
                  sh           t1, -8(t4)
                  lhu          t1, -717(a0)
                  sb           a2, 12(sp)
                  la           ra, region_0+1901 #start load_store_instr_stream_4
                  lb           s6, -360(a0)
                  lbu          s6, -621(ra)
                  lbu          t2, -6(t4)
                  lhu          s1, -1139(ra)
                  sb           a4, 4(sp)
                  lbu          s6, -944(tp)
                  sb           t2, -1450(ra)
                  sb           a6, -5(sp)
                  lbu          s0, -1550(tp)
                  sb           s5, -920(ra)
                  lbu          a2, -16(sp)
                  sb           s6, 5(t4)
                  lb           a2, -1307(a0)
                  lh           s2, -299(ra)
                  lbu          s5, -150(ra)
                  lb           t6, -1006(ra)
                  sb           a0, -780(tp)
                  sb           a0, -167(ra)
                  lb           s0, 14(sp)
                  lbu          a1, -234(a0)
                  lbu          s4, 10(t4)
                  lbu          s10, -628(tp)
                  sh           t4, -9(sp)
                  lbu          a7, -1443(tp)
                  lbu          s7, -825(tp)
                  lbu          a6, -144(tp) #end load_store_instr_stream_3
                  lbu          s2, -944(a0) #end load_store_instr_stream_2
                  lh           s5, 14(t4) #end load_store_instr_stream_1
                  lbu          a7, -1616(ra) #end load_store_instr_stream_4
                  lbu          t2, -14(sp) #end load_store_instr_stream_0
                  la           a6, region_1+1804 #start riscv_load_store_rand_instr_stream_2
                  divu         s7, t2, a7
                  lb           t5, 15(a6)
                  ori          a4, s7, -1249
                  lbu          s1, 31(a6)
                  sb           t5, -21(a6)
                  c.add        s4, sp
                  lbu          tp, 7(a6)
                  lb           s5, 30(a6)
                  lb           s11, -55(a6)
                  lbu          zero, 18(a6)
                  lhu          sp, -46(a6)
                  c.and        a2, a3
                  c.addi4spn   s1, sp, 288
                  remu         a7, s9, s10
                  lhu          s10, -46(a6)
                  c.andi       a4, -1
                  lbu          s1, 63(a6)
                  lw           t1, -24(a6)
                  lbu          t6, 21(a6)
                  srliw        t5, s2, 16
                  sub          t4, t3, s0
                  lbu          a4, -44(a6)
                  c.addiw      s11, -1
                  sb           s2, -51(a6)
                  c.srli       a1, 8
                  lhu          gp, -10(a6)
                  lh           a3, 22(a6)
                  srl          tp, s0, zero
                  c.subw       a1, s0
                  lb           s4, 32(a6)
                  lb           s2, 45(a6)
                  lbu          a3, 1(a6)
                  lw           s7, -60(a6)
                  lhu          t0, -34(a6)
                  c.lui        t1, 28
                  slt          t1, s5, t6
                  c.li         s6, 4
                  c.li         a1, 16
                  sb           a2, -15(a6) #end riscv_load_store_rand_instr_stream_2
sub_2_27:         jal          s8, 16f
0:                jal          t1, 22f
1:                jal          ra, 8f
2:                jal          s8, 3f
3:                jal          ra, 10f
4:                c.j          21f
5:                c.j          14f
6:                jal          s10, 20f
7:                c.j          1b
8:                c.j          6b
9:                c.j          5b
10:               c.j          25f
11:               c.j          9b
12:               c.j          7b
13:               jal          ra, 18f
14:               c.j          12b
15:               c.j          11b
16:               jal          ra, 24f
17:               jal          t1, 4b
18:               jal          t0, 26f
19:               jal          s7, 2b
20:               c.j          23f
21:               c.j          15b
22:               c.j          17b
23:               jal          sp, 19b
24:               jal          a2, 0b
25:               c.j          13b
26:               c.nop
                  la           s8, amo_0+32 #start riscv_amo_instr_stream_0
                  la           s5, amo_0+24
                  c.addw       s1, s1
                  amoand.d.aq   s1, gp, (s5)
                  amomin.d.aq   gp, t3, (s5)
                  rem          sp, s2, a4
                  amoand.w.rl   a4, s7, (s8)
                  amoadd.d.rl   t5, t4, (s5)
                  amoand.w      s1, ra, (s5)
                  c.addi4spn   a4, sp, 464
                  remuw        s2, ra, s8
                  amomin.d.aq   s10, a7, (s8)
                  amoxor.w      t6, a5, (s8) #end riscv_amo_instr_stream_0
                  la           sp, region_0+1076 #start riscv_load_store_hazard_instr_stream_9
                  lb           t4, -585(sp)
                  sb           s6, -585(sp)
                  lbu          a4, 800(sp)
                  lw           t1, 800(sp)
                  lb           a2, 800(sp)
                  lw           s0, -224(sp)
                  sw           a1, -224(sp)
                  sb           a2, -224(sp)
                  sb           a4, -224(sp)
                  sw           t2, -224(sp)
                  lb           s7, -224(sp)
                  lh           s7, -1002(sp)
                  lbu          tp, -1002(sp)
                  lh           t0, -1002(sp)
                  lh           s10, -1002(sp)
                  sh           s3, -1002(sp)
                  srliw        s6, s5, 14
                  lh           s2, -1002(sp) #end riscv_load_store_hazard_instr_stream_9
                  la           s5, region_0+794 #start load_store_instr_stream_1
                  la           gp, region_1+1571 #start load_store_instr_stream_0
                  sb           s2, 9(s5)
                  sb           s5, -46(gp)
                  sb           t3, 33(gp)
                  lbu          t4, -9(s5)
                  sw           gp, -95(gp)
                  lbu          a0, -3(s5)
                  sb           s9, 16(s5)
                  lbu          t6, 18(gp)
                  sb           a7, -4(s5)
                  sb           a5, -94(gp)
                  lbu          s4, -5(s5)
                  lbu          a1, -150(gp)
                  sb           a1, 3(s5)
                  lbu          a2, 29(gp)
                  lhu          ra, 16(s5) #end load_store_instr_stream_1
                  lb           a2, -149(gp)
                  lb           a6, 19(gp)
                  lb           ra, -86(gp) #end load_store_instr_stream_0
                  la           s3, region_1+347 #start load_store_instr_stream_1
                  la           s10, region_1+362 #start load_store_instr_stream_4
                  la           a3, region_1+36 #start load_store_instr_stream_0
                  sh           t5, -24(s10)
                  la           a0, region_1+1271 #start load_store_instr_stream_3
                  sb           ra, -35(a3)
                  la           a1, region_1+1418 #start load_store_instr_stream_2
                  ld           tp, 12(a3)
                  lb           a6, 6(s3)
                  sh           a1, 64(a1)
                  sw           t3, 53(a0)
                  sb           tp, 27(a3)
                  sb           a6, 39(a3)
                  lb           s2, 26(a1)
                  lb           t0, 30(a3)
                  sb           a2, 13(s10)
                  lbu          t1, -2(s3)
                  lbu          s4, 63(a0)
                  sw           s6, -31(a0)
                  lhu          a2, -2(a1)
                  sh           s2, -9(a0)
                  sh           a7, -29(a0)
                  lbu          s2, 11(s10)
                  lbu          a7, 56(a3)
                  lhu          zero, -33(a0)
                  sb           s7, 42(s10)
                  lb           s11, 38(a1)
                  lb           a7, -31(a1) #end load_store_instr_stream_2
                  lh           s0, -4(a3)
                  lh           zero, -36(s10) #end load_store_instr_stream_4
                  lbu          t1, -11(s3)
                  lb           s5, 56(a3)
                  sb           s10, 14(a0) #end load_store_instr_stream_3
                  lw           s6, 1(s3)
                  sb           s4, -8(s3) #end load_store_instr_stream_1
                  sb           t0, 7(a3) #end load_store_instr_stream_0
                  la           s5, amo_0+16 #start riscv_amo_instr_stream_2
                  la           t5, amo_0+56
                  amoxor.w.aq   s1, s4, (s5)
                  amoswap.d.rl  s0, s1, (s5)
                  amomin.w      t2, a6, (t5) #end riscv_amo_instr_stream_2
                  la           t4, region_1+1299 #start riscv_load_store_rand_instr_stream_4
                  slt          sp, t3, s4
                  lb           s8, -57(t4)
                  lhu          s4, -37(t4)
                  lbu          a0, 18(t4)
                  lh           s11, 17(t4)
                  lhu          s1, -49(t4)
                  sraiw        s3, t2, 13
                  c.srli       s1, 16
                  sh           a5, -23(t4)
                  lbu          s8, 27(t4)
                  lbu          s3, 16(t4)
                  lbu          s6, 56(t4)
                  sh           zero, -55(t4)
                  sh           s1, -61(t4)
                  lh           s8, 3(t4)
                  sra          a3, s8, ra
                  lbu          t2, 54(t4)
                  sraiw        s1, gp, 24
                  srli         t5, s8, 36
                  lbu          s3, -61(t4)
                  lbu          tp, -48(t4)
                  lb           s2, 30(t4)
                  lbu          zero, -50(t4)
                  addw         s8, ra, s3
                  sb           a3, -56(t4)
                  lbu          a2, -12(t4)
                  lh           s2, 29(t4)
                  srl          s6, a7, s6
                  lb           a1, -26(t4)
                  lb           s10, -41(t4)
                  lhu          a1, -31(t4)
                  c.lui        a0, 12
                  lb           t0, -32(t4)
                  lb           a6, -34(t4)
                  sb           t5, -64(t4)
                  lhu          s8, -25(t4)
                  c.addw       a0, a3
                  lh           s1, -13(t4)
                  sb           a6, 60(t4) #end riscv_load_store_rand_instr_stream_4
                  la           a1, region_0+825 #start riscv_load_store_hazard_instr_stream_1
                  srai         s6, ra, 10
                  lbu          t2, 9(a1)
                  sh           zero, -33(a1)
                  lhu          a3, -33(a1)
                  lbu          t2, 10(a1)
                  lhu          a4, 61(a1)
                  xor          a0, a4, s1
                  and          s5, t2, s2
                  sb           s8, 52(a1)
                  lbu          t2, 52(a1)
                  lbu          a3, 52(a1)
                  lbu          s7, 52(a1)
                  lbu          s4, -34(a1)
                  lbu          a4, -34(a1)
                  sub          a2, s7, s7
                  sb           s8, -34(a1)
                  lb           a7, -18(a1)
                  sh           t2, 63(a1)
                  lbu          s2, -14(a1)
                  c.srli       s1, 5
                  lb           s3, -14(a1)
                  sd           a0, 15(a1)
                  c.li         s2, -1
                  sb           s11, 15(a1) #end riscv_load_store_hazard_instr_stream_1
                  la           tp, region_0+1076 #start load_store_instr_stream_1
                  la           s7, region_1+818 #start load_store_instr_stream_0
                  lbu          t1, -13(tp)
                  lb           t4, 528(s7)
                  lh           s4, 54(tp)
                  lb           s0, 37(tp)
                  sb           s6, 293(s7)
                  lhu          t0, -60(tp)
                  lb           a3, 27(tp)
                  ld           zero, -794(s7)
                  lbu          a6, 50(tp)
                  lh           a2, 506(s7)
                  lbu          t4, 26(tp)
                  sb           s11, 5(tp)
                  sh           s4, 66(s7)
                  sb           s0, -51(tp)
                  lhu          s4, -792(s7)
                  sb           s11, 39(tp) #end load_store_instr_stream_1
                  lb           a0, -323(s7) #end load_store_instr_stream_0
                  la           a2, region_0+335 #start riscv_hazard_instr_stream_9
                  divw         s3, s3, t0
                  lh           t6, -37(a2)
                  mulh         t6, s0, t0
                  or           s0, t6, s3
                  remu         t0, s0, s0
                  c.slli       t6, 18
                  lbu          s8, -11(a2)
                  sh           a4, 1003(a2)
                  lui          a4, 544010
                  lb           s0, -68(a2)
                  sh           a4, -277(a2)
                  c.li         t0, -1
                  c.sub        a4, s0
                  sb           s8, 928(a2)
                  sh           a4, 1509(a2)
                  slli         t6, s3, 49
                  or           t6, t6, t6
                  sb           s8, 1484(a2)
                  lhu          s0, -131(a2)
                  divw         a4, a4, s0
                  divw         s3, s0, s0
                  div          s3, s3, t0
                  sb           t6, 1333(a2)
                  remu         s3, a4, s0
                  c.xor        a4, a4
                  sraiw        t0, a4, 0
                  lb           t0, 1656(a2)
                  lh           t6, 907(a2)
                  lbu          s8, 154(a2)
                  sh           s3, 617(a2)
                  sw           s0, 1025(a2)
                  srli         s3, s8, 52
                  sh           t0, 1309(a2)
                  sh           a4, 1015(a2)
                  c.subw       s0, a4
                  lb           t6, 134(a2) #end riscv_hazard_instr_stream_9
                  la           t2, region_0+292 #start riscv_load_store_hazard_instr_stream_4
                  lb           s3, 56(t2)
                  sb           s0, 56(t2)
                  lhu          a0, 56(t2)
                  rem          a1, s5, s1
                  lwu          s7, 36(t2)
                  sb           s1, 3(t2)
                  sh           t3, -32(t2)
                  lh           tp, -2(t2)
                  lb           s2, -2(t2)
                  lh           s8, -2(t2)
                  lh           t4, -2(t2)
                  sb           a7, -2(t2)
                  lhu          s10, -2(t2)
                  sb           tp, 56(t2)
                  lhu          sp, 18(t2)
                  ld           zero, 52(t2)
                  ld           s10, 52(t2)
                  lbu          s0, 52(t2)
                  sh           gp, 52(t2) #end riscv_load_store_hazard_instr_stream_4
                  la           a2, region_1+1816 #start riscv_hazard_instr_stream_0
                  c.addw       a0, a0
                  lb           t4, -139(a2)
                  c.or         a3, a1
                  c.mv         a1, t6
                  lhu          s5, -28(a2)
                  lw           t4, -352(a2)
                  sb           s5, -1791(a2)
                  sb           a3, -1272(a2)
                  sraiw        t6, a0, 20
                  c.srli       a0, 22
                  srliw        t6, t4, 3
                  sb           s5, -1801(a2)
                  lb           t6, -1435(a2)
                  lb           t6, -1048(a2)
                  sub          s5, t6, s5
                  divuw        a3, a3, a3
                  lb           t6, -1583(a2)
                  lbu          t6, -1594(a2)
                  andi         s5, a0, 1630
                  sltu         t6, t4, a3
                  lb           t6, -1786(a2)
                  c.li         a3, 24
                  c.xor        a1, a3
                  sw           s5, -136(a2) #end riscv_hazard_instr_stream_0
                  la           a1, region_1+362 #start riscv_load_store_rand_instr_stream_6
                  c.slli       t5, 6
                  slti         s0, t6, 1982
                  sub          s6, a3, s0
                  c.slli       s8, 10
                  and          s7, s2, s11
                  lbu          sp, 15(a1)
                  remu         t4, s8, a6
                  srai         s10, s5, 36
                  addw         s4, t6, tp
                  sb           sp, -9(a1)
                  lb           s1, -9(a1)
                  sb           a5, 5(a1)
                  addiw        tp, tp, -552
                  sh           t6, 4(a1)
                  sh           t6, 10(a1)
                  lb           t4, 1(a1)
                  remu         s0, ra, a3
                  lb           t6, 13(a1)
                  xori         zero, s3, 1296
                  sb           ra, 3(a1)
                  c.addi16sp   sp, -16
                  lb           s1, 6(a1)
                  sub          s2, t3, ra
                  lh           tp, 16(a1)
                  sb           s4, 5(a1)
                  c.addi       s10, -1
                  lbu          gp, -11(a1)
                  lui          t5, 802081
                  div          s1, a2, s3
                  sb           a2, 13(a1)
                  remu         s11, s3, t4
                  sb           tp, 16(a1)
                  addi         a4, a4, 781
                  c.srai       a4, 18
                  sb           s4, -16(a1)
                  srli         gp, t3, 0
                  sb           t2, 5(a1)
                  lb           t5, -7(a1)
                  lbu          a6, 2(a1)
                  lbu          t1, -8(a1) #end riscv_load_store_rand_instr_stream_6
                  la           s7, region_1+1550 #start load_store_instr_stream_1
                  lbu          s10, 41(s7)
                  la           gp, region_0+1528 #start load_store_instr_stream_0
                  sb           t1, 57(s7)
                  sb           t4, -1139(gp)
                  sw           t2, -26(s7)
                  sh           zero, -918(gp)
                  sb           a2, -332(gp)
                  lb           a6, 47(s7)
                  lb           t4, -1050(gp)
                  sb           a6, 13(s7)
                  sh           a6, -966(gp)
                  sb           zero, -63(s7)
                  lb           s10, -742(gp)
                  lbu          ra, 246(gp)
                  lb           s4, -13(s7)
                  sb           s8, 8(s7)
                  lb           a7, 40(s7) #end load_store_instr_stream_1
                  lb           s3, 102(gp)
                  lbu          t2, 204(gp)
                  sh           s3, -1266(gp) #end load_store_instr_stream_0
                  addi         tp, zero, -8 #init loop 1 counter
                  addi         a6, zero, -19 #init loop 1 limit
                  c.srli       a3, 12
                  mulh         ra, s10, s6
                  divuw        t0, s5, tp
sub_2_63_1_t:     mulhu        a0, s1, a5
                  slliw        s5, a4, 19
                  c.srli       a2, 21
                  c.xor        a4, a5
                  addi         tp, tp, -1 #update loop 1 counter
                  add          ra, a6, s5
                  c.andi       s1, 3
                  mulh         t5, s10, t5
                  mulhu        t2, a6, t0
                  divw         a1, t3, t1
                  mulw         t5, s0, s2
                  srai         a7, tp, 55
                  remuw        s5, s4, s3
                  remu         s5, a1, s10
                  c.addi4spn   a0, sp, 880
                  addi         s0, zero, 7 #init loop 0 counter
                  c.mv         a0, s4
                  addw         t4, a0, s5
                  addi         zero, zero, 0 #init loop 0 limit
sub_2_63_0_t:     sltu         s5, s7, a7
                  c.addw       a1, s0
                  addi         s0, s0, -7 #update loop 0 counter
                  divu         a4, s9, a1
                  sraiw        t5, t4, 11
                  c.bnez       s0, sub_2_63_0_t #branch for loop 0
                  andi         t2, ra, 1661
                  bne          tp, a6, sub_2_63_1_t #branch for loop 1
                  sraw         a1, s2, a2
                  la           s5, region_0+1821 #start load_store_instr_stream_1
                  la           s11, region_1+1128 #start load_store_instr_stream_0
                  lb           s1, 253(s11)
                  sw           s10, -9(s5)
                  sh           s6, 174(s11)
                  lbu          a6, 175(s11)
                  ld           s6, -13(s5)
                  lb           a7, 115(s11)
                  lhu          s7, -220(s11)
                  lbu          s8, 5(s5)
                  lbu          ra, 237(s11)
                  sb           s4, -14(s11)
                  lb           t6, 13(s5)
                  sb           zero, -46(s11)
                  lbu          t5, -12(s5) #end load_store_instr_stream_1
                  sh           s4, -76(s11)
                  sh           t2, 146(s11) #end load_store_instr_stream_0
                  la           s8, amo_0+0 #start riscv_lr_sc_instr_stream_4
                  add          ra, s3, t3
                  mulw         a7, t0, s5
                  remuw        tp, a7, t3
                  and          t4, t1, a6
                  lr.d          s10, (s8)
                  sraw         s6, s7, t3
                  c.add        t4, t4
                  c.or         a0, a0
                  sub          a6, t4, t0
                  divuw        s5, ra, s9
                  c.slli       tp, 20
                  c.sub        a2, s1
                  c.xor        s0, s0
                  sub          s2, s3, t3
                  sc.w          t5, zero, (s8) #end riscv_lr_sc_instr_stream_4
                  la           s8, region_1+1501 #start riscv_load_store_hazard_instr_stream_0
                  slti         s0, a2, 1271
                  lbu          ra, -47(s8)
                  lhu          s10, -47(s8)
                  divuw        s2, s0, s5
                  lh           a3, -47(s8)
                  lb           s0, 54(s8)
                  sb           t4, 54(s8)
                  lb           a3, 18(s8)
                  lb           s11, 18(s8)
                  lbu          t6, 18(s8)
                  sb           t1, 18(s8)
                  xor          ra, s4, s5
                  xori         t4, s5, 276
                  sb           a7, 18(s8)
                  lbu          a0, 18(s8)
                  sb           s9, 18(s8)
                  sb           sp, 18(s8)
                  lb           s3, 18(s8)
                  mulh         s2, a3, a0
                  lb           a1, 9(s8)
                  lb           s6, 9(s8)
                  lbu          t6, 9(s8)
                  sb           s6, 3(s8)
                  divw         a4, t3, s11
                  sd           a0, 3(s8) #end riscv_load_store_hazard_instr_stream_0
sub_2_23:         jal          s8, 19f
0:                c.j          17f
1:                jal          ra, 14f
2:                c.j          5f
3:                c.j          8f
4:                c.j          11f
5:                jal          s0, 0b
6:                c.j          12f
7:                jal          ra, 18f
8:                jal          ra, 13f
9:                jal          ra, 3b
10:               c.j          15f
11:               c.j          1b
12:               c.j          4b
13:               jal          ra, 7b
14:               c.j          16f
15:               jal          ra, 21f
16:               c.j          9b
17:               jal          t2, 22f
18:               c.j          20f
19:               jal          ra, 6b
20:               jal          ra, 10b
21:               jal          ra, 2b
22:               c.xor        a0, s0
                  la           tp, region_0+179 #start riscv_load_store_rand_instr_stream_11
                  lbu          a1, 6(tp)
                  lb           sp, 206(tp)
                  lb           sp, 1168(tp)
                  c.xor        s1, a0
                  ld           s2, 901(tp)
                  lwu          a3, 733(tp)
                  lbu          a1, 178(tp)
                  divuw        s11, s6, s10
                  sb           s4, 1708(tp)
                  sb           a7, -41(tp)
                  lbu          s4, 70(tp)
                  c.srai       a0, 23
                  lb           s1, 808(tp)
                  add          s8, t1, a4
                  sb           a4, 247(tp)
                  ori          t1, t6, -942
                  sub          s6, s6, t4
                  c.xor        a2, a4
                  lb           zero, 71(tp)
                  slti         a1, t4, -839
                  lbu          zero, 984(tp)
                  sb           a5, 548(tp)
                  sub          a0, sp, s7
                  lbu          a2, 254(tp)
                  sraiw        a7, t0, 7
                  c.add        s0, s4
                  c.or         a0, a0
                  lh           t1, 1311(tp)
                  lb           a1, 838(tp)
                  sb           s1, 634(tp)
                  c.lui        s1, 1
                  subw         s4, t4, t1
                  srli         t6, t2, 23
                  lbu          a3, 1396(tp)
                  sb           a3, 171(tp)
                  lb           t1, 1444(tp)
                  sb           a5, 436(tp) #end riscv_load_store_rand_instr_stream_11
                  la           a7, region_0+99 #start load_store_instr_stream_1
                  la           t2, region_1+225 #start load_store_instr_stream_0
                  sb           s2, 997(a7)
                  lb           s0, 663(a7)
                  lb           a1, 117(t2)
                  sb           t1, 74(t2)
                  lwu          ra, 47(t2)
                  lh           gp, -123(t2)
                  lh           sp, 1455(a7)
                  lw           s2, -1(t2)
                  sb           s0, 77(t2)
                  lbu          a4, -143(t2)
                  lwu          sp, 1693(a7)
                  lbu          t5, 756(a7)
                  lbu          t4, 163(t2)
                  lhu          a4, 1607(a7)
                  sb           s1, 68(t2)
                  lbu          s2, 603(a7) #end load_store_instr_stream_1
                  lhu          a6, -143(t2) #end load_store_instr_stream_0
                  la           t6, region_1+1990 #start riscv_hazard_instr_stream_2
                  lui          a0, 995837
                  srli         tp, tp, 57
                  sltiu        ra, tp, -1883
                  add          tp, a1, s11
                  remw         a0, t0, a0
                  lb           a1, -4(t6)
                  sh           t0, 4(t6)
                  lh           s11, -4(t6)
                  lhu          tp, -8(t6)
                  sb           a1, -7(t6)
                  sub          tp, a0, a1
                  div          tp, ra, ra
                  sub          t0, t0, s11
                  slliw        tp, a0, 12
                  sb           a0, 6(t6)
                  slli         t0, t0, 8
                  sb           a0, 1(t6)
                  c.addiw      a0, 6
                  rem          tp, ra, ra
                  lhu          a0, -16(t6)
                  rem          tp, ra, a1
                  lhu          ra, -10(t6)
                  c.nop
                  sb           tp, 7(t6)
                  c.srai       a0, 25
                  div          a0, t0, ra
                  c.addiw      a0, 12
                  lbu          t0, -4(t6)
                  lbu          a1, 1(t6) #end riscv_hazard_instr_stream_2
                  la           ra, amo_0+32 #start riscv_lr_sc_instr_stream_6
                  c.lui        s1, 15
                  slti         t4, t5, 953
                  andi         s10, s9, -1131
                  lr.w.aq       a7, (ra)
                  srliw        s8, s3, 25
                  sltiu        t0, s9, -1183
                  srl          t1, a7, a4
                  srlw         a1, a5, s10
                  c.srai       a0, 3
                  sc.d          a1, a5, (ra) #end riscv_lr_sc_instr_stream_6
                  la           s6, region_1+98 #start riscv_load_store_hazard_instr_stream_11
                  lh           t1, 1542(s6)
                  sb           t1, 1542(s6)
                  lbu          t6, 1607(s6)
                  slli         a3, a1, 21
                  lbu          s1, 275(s6)
                  lbu          s2, 1533(s6)
                  lb           ra, 1533(s6)
                  lb           t5, 1533(s6)
                  mul          t0, gp, t2
                  lbu          a4, 514(s6)
                  sb           t4, 1211(s6)
                  divu         a2, tp, t5
                  lb           s0, 1131(s6)
                  lb           s10, 1131(s6)
                  lbu          t4, 1131(s6)
                  mul          a1, gp, a7
                  lbu          a0, 1131(s6)
                  sb           sp, 391(s6)
                  sb           t3, 548(s6) #end riscv_load_store_hazard_instr_stream_11
                  la           t5, region_0+1672 #start load_store_instr_stream_0
                  la           t4, region_1+1139 #start load_store_instr_stream_1
                  lbu          a0, -914(t4)
                  lb           a7, 39(t5)
                  lbu          s8, 58(t4)
                  sb           s8, 826(t4)
                  lbu          s10, 860(t4)
                  lh           sp, -14(t5)
                  lb           a0, 736(t4)
                  lbu          s3, -272(t4)
                  lb           s3, -48(t5)
                  lb           t1, 328(t4)
                  lb           a7, -10(t5)
                  lbu          t0, -990(t4)
                  lb           zero, -170(t4) #end load_store_instr_stream_1
                  lbu          s7, -29(t5) #end load_store_instr_stream_0
                  la           s10, region_0+1374 #start load_store_instr_stream_1
                  la           s0, region_1+1234 #start load_store_instr_stream_0
                  sb           s9, -449(s10)
                  lb           a7, 81(s0)
                  lb           t0, -641(s10)
                  sw           zero, 146(s0)
                  lh           sp, 426(s10)
                  lhu          s7, 140(s0)
                  lbu          s4, 100(s0)
                  sb           s8, -197(s0)
                  sb           a4, -168(s0)
                  lhu          zero, 80(s0)
                  sh           t2, -12(s0)
                  lbu          ra, 227(s10)
                  lh           t6, 210(s0)
                  lw           s11, -1170(s10) #end load_store_instr_stream_1
                  lb           s3, -59(s0) #end load_store_instr_stream_0
                  la           s0, region_1+887 #start riscv_hazard_instr_stream_3
                  mulh         s6, s10, s10
                  addw         s6, a6, s10
                  c.or         a3, a3
                  srli         s10, a4, 39
                  rem          a4, t0, a4
                  c.srai       a4, 18
                  mulhsu       a6, s10, a3
                  c.or         a4, a3
                  sll          a4, a4, a4
                  c.addi       a4, 24
                  lbu          t0, 23(s0)
                  lbu          a6, 42(s0)
                  c.and        a3, a4
                  lbu          a3, -30(s0)
                  sb           a4, -62(s0)
                  lb           a6, 36(s0)
                  sra          a6, s6, a6
                  lb           t0, -42(s0)
                  lbu          a4, -28(s0)
                  ld           s6, -47(s0)
                  c.xor        a3, a4
                  c.srli       a4, 11
                  sra          s6, a4, a6
                  addi         s6, s6, 1
                  srlw         a3, t0, a3
                  ori          a6, s6, 1163
                  xor          s10, a3, s10
                  mulhu        a6, a3, t0
                  xori         t0, a4, -232
                  addi         a6, a4, -907
                  lbu          s10, 24(s0)
                  slliw        t0, s10, 1
                  lb           a3, -38(s0)
                  c.add        a3, a6
                  sltiu        a3, s6, -668
                  lb           s10, 4(s0)
                  c.subw       a3, a4
                  c.and        a3, a3
                  sw           s6, 49(s0) #end riscv_hazard_instr_stream_3
                  la           t2, amo_0+32 #start riscv_amo_instr_stream_6
                  amoadd.w.aq   a6, gp, (t2)
                  mulh         t4, t2, t5
                  amomax.d.aq   s7, s2, (t2)
                  c.li         t6, 9
                  amoswap.d.aq  t1, s6, (t2)
                  amoand.d.aq   t6, s9, (t2)
                  remw         tp, s11, sp
                  amomin.w.rl   t4, s2, (t2)
                  remuw        ra, s3, s6
                  amoor.d       a2, zero, (t2) #end riscv_amo_instr_stream_6
                  la           a4, region_1+1144 #start load_store_instr_stream_1
                  sb           s6, -46(a4)
                  la           s11, region_1+782 #start load_store_instr_stream_0
                  lb           s0, -12(s11)
                  lbu          a0, 11(s11)
                  lbu          a3, -63(a4)
                  sb           sp, -109(a4)
                  sh           s7, -218(a4)
                  lbu          s7, 10(s11)
                  sb           a3, 55(a4)
                  lb           a2, 42(a4)
                  lhu          a7, 12(s11)
                  sb           zero, -12(s11)
                  lbu          a3, -46(a4)
                  lbu          t5, 15(s11)
                  lb           a0, 89(a4)
                  lh           s3, 0(s11)
                  lb           t0, 192(a4) #end load_store_instr_stream_1
                  sw           a5, -2(s11)
                  lb           s8, 3(s11) #end load_store_instr_stream_0
                  la           t5, amo_0+0 #start riscv_amo_instr_stream_1
                  la           ra, amo_0+48
                  la           s4, amo_0+32
                  c.add        a3, t2
                  amoadd.w      tp, a5, (t5)
                  c.srai       a3, 17
                  c.addi16sp   sp, 176
                  amomaxu.w     sp, t6, (t5)
                  amomin.w.rl   a6, t6, (t5)
                  amomax.d.aq   s10, a0, (s4)
                  c.andi       a1, 1
                  divw         a1, a5, a7
                  amoxor.w      t2, tp, (t5)
                  amoand.d      a6, s11, (t5)
                  c.nop
                  div          t1, s0, s2
                  amoand.d      zero, a1, (t5)
                  amomin.w.aq   s1, zero, (s4)
                  auipc        sp, 275969
                  addw         s3, s10, s9
                  amoswap.w.aq  a3, s0, (t5) #end riscv_amo_instr_stream_1
                  la           t5, region_1+312 #start riscv_load_store_rand_instr_stream_1
                  sb           a6, 145(t5)
                  lb           s5, 157(t5)
                  lbu          ra, 37(t5)
                  divw         zero, a5, ra
                  sb           s6, 175(t5)
                  c.andi       a4, -1
                  lh           a0, 250(t5)
                  c.addiw      s11, 9
                  andi         a2, t2, -1388
                  sb           s2, 37(t5)
                  lb           gp, -75(t5)
                  lw           s2, 224(t5)
                  lhu          s4, -68(t5)
                  remw         s1, s8, zero
                  mul          t1, a0, a6
                  c.xor        a1, a3
                  slli         s7, a6, 3
                  lbu          s8, -193(t5)
                  sb           s5, 157(t5)
                  mulh         a4, s10, a3
                  sh           ra, 10(t5)
                  sb           s3, -224(t5)
                  divu         s7, t0, a0
                  sll          s1, s8, t5
                  remuw        a2, s6, s11
                  lbu          t4, 99(t5)
                  c.add        a7, s2
                  sb           s9, -28(t5)
                  sh           s1, -112(t5)
                  xor          a3, s5, t6
                  c.or         s1, a0
                  lbu          a6, 45(t5)
                  lbu          gp, 113(t5)
                  lbu          s2, 174(t5)
                  sra          a2, a1, s3
                  lbu          s2, 165(t5)
                  c.addi16sp   sp, -16
                  divu         a0, a2, t3
                  srliw        t4, a0, 3
                  remw         ra, a3, t0
                  sb           s10, 233(t5)
                  ld           a1, -176(t5)
                  lw           zero, 64(t5)
                  sltiu        gp, a1, 726
                  lh           s4, 118(t5)
                  lb           s0, 97(t5)
                  c.andi       a0, 14
                  or           t1, a6, a5
                  slli         s10, a6, 60
                  lb           s11, -12(t5) #end riscv_load_store_rand_instr_stream_1
                  la           t2, region_1+1631 #start load_store_instr_stream_1
                  la           a7, region_1+1652 #start load_store_instr_stream_0
                  lb           s2, 39(t2)
                  sh           a5, -201(t2)
                  lbu          t0, 42(t2)
                  lb           gp, -236(t2)
                  lbu          t4, 62(a7)
                  lbu          s8, 46(a7)
                  lb           t6, 212(t2)
                  lh           a3, -71(t2)
                  sb           s3, 30(a7)
                  lb           a3, 234(t2) #end load_store_instr_stream_1
                  lhu          s8, -18(a7)
                  lbu          a2, -42(a7) #end load_store_instr_stream_0
sub_2_24:         jal          s8, 8f
0:                c.j          2f
1:                jal          t1, 5f
2:                c.j          9f
3:                c.j          4f
4:                c.j          6f
5:                c.j          7f
6:                c.j          11f
7:                c.j          3b
8:                c.j          10f
9:                jal          ra, 1b
10:               c.j          0b
11:               divu         s8, a5, t6
                  la           a7, region_1+1179 #start riscv_hazard_instr_stream_6
                  lb           a1, -32(a7)
                  sh           t6, -13(a7)
                  lhu          a1, -63(a7)
                  andi         t6, s8, -1220
                  c.addiw      ra, -1
                  sb           s8, -36(a7)
                  add          s8, a1, s11
                  c.mv         ra, t1
                  lbu          s11, 6(a7)
                  sb           ra, 20(a7)
                  sltu         t6, s8, s8
                  auipc        s8, 856181
                  slliw        t6, ra, 31
                  sb           ra, -8(a7)
                  mulhu        s11, a1, s11
                  c.sub        a1, a1
                  sb           t6, -14(a7)
                  sw           t1, -47(a7)
                  rem          s8, s11, t6
                  nop
                  srl          t1, t1, s8
                  sb           s11, -60(a7)
                  lbu          s11, -41(a7)
                  lbu          s8, -18(a7)
                  srl          s8, ra, t6
                  sltu         s8, t1, ra
                  div          ra, s8, ra
                  lb           t6, 21(a7)
                  c.addiw      s11, -1
                  sb           t6, -10(a7)
                  or           ra, s8, s8
                  sra          ra, t6, s11
                  add          s11, t6, t1
                  auipc        ra, 192331
                  lb           s8, -4(a7) #end riscv_hazard_instr_stream_6
                  la           s10, amo_0+24 #start riscv_lr_sc_instr_stream_0
                  slli         a4, sp, 15
                  lr.d.aq       s3, (s10)
                  and          gp, zero, s1
                  c.mv         s2, a7
                  addi         s0, s2, -972
                  srai         t2, t3, 59
                  sc.w.rl       s0, t0, (s10) #end riscv_lr_sc_instr_stream_0
                  addi         t6, zero, 1 #init loop 0 counter
                  addi         s11, zero, -14 #init loop 0 limit
sub_2_64_0_t:     addiw        t5, s0, 386
                  addi         t6, t6, -5 #update loop 0 counter
                  beq          t6, s11, sub_2_64_0_t #branch for loop 0
                  slti         ra, t2, 1589
                  la           sp, region_1+1953 #start riscv_load_store_hazard_instr_stream_8
                  lb           gp, -1656(sp)
                  lb           zero, -1078(sp)
                  sb           a6, -1143(sp)
                  sh           s1, -1235(sp)
                  lbu          a2, -274(sp)
                  lwu          a0, -1001(sp)
                  sh           a3, -1001(sp)
                  sh           s0, -1001(sp)
                  sb           a7, -1001(sp)
                  sb           s5, -1085(sp)
                  lbu          t1, -1742(sp)
                  lb           s10, -1742(sp)
                  lwu          t5, -393(sp)
                  c.or         a1, a0
                  lhu          t4, -1211(sp)
                  addiw        t0, zero, -163
                  lbu          s0, -230(sp)
                  lbu          a0, -574(sp)
                  sb           t0, -120(sp)
                  xor          s11, s7, t0
                  lb           s5, -230(sp)
                  sb           a5, -230(sp)
                  sb           s4, -230(sp) #end riscv_load_store_hazard_instr_stream_8
                  la           gp, region_0+41 #start load_store_instr_stream_0
                  la           s7, region_1+1014 #start load_store_instr_stream_1
                  lbu          s0, 227(gp)
                  lbu          s2, 60(s7)
                  lb           s0, 37(gp)
                  lb           t2, 19(s7)
                  lbu          a2, 0(gp)
                  lh           ra, 976(s7)
                  sb           a4, -488(s7)
                  lbu          a4, 40(gp)
                  lwu          s11, 239(gp)
                  lb           t5, 188(gp)
                  lbu          a2, 109(gp)
                  lbu          t2, -107(s7)
                  lbu          t0, 211(gp)
                  sb           a4, -156(s7) #end load_store_instr_stream_1
                  sb           s0, 95(gp) #end load_store_instr_stream_0
                  la           tp, region_1+1122 #start riscv_hazard_instr_stream_1
                  slli         t5, t2, 16
                  lhu          a1, -222(tp)
                  lb           ra, 41(tp)
                  lbu          sp, -131(tp)
                  or           zero, a1, t2
                  slt          a1, a1, sp
                  lbu          t2, 168(tp)
                  lui          t2, 542681
                  addiw        t5, a1, -1389
                  lbu          a1, 113(tp)
                  c.mv         a1, t2
                  sb           t2, 184(tp)
                  mulhu        t5, ra, t5
                  addi         sp, a1, -1495
                  remw         zero, sp, a1
                  sb           ra, -17(tp)
                  sltiu        zero, t5, -383
                  sb           sp, 201(tp)
                  sltiu        zero, ra, 1775
                  lb           a1, -93(tp)
                  divuw        t2, zero, zero
                  andi         ra, t2, -1467
                  lui          sp, 169998
                  c.srai       a1, 3
                  lbu          t2, 121(tp)
                  divuw        a1, a1, a1
                  lbu          sp, 255(tp)
                  lb           t5, 218(tp)
                  div          t5, ra, a1
                  sb           a1, -197(tp)
                  c.xor        a1, a1
                  lw           t5, -86(tp)
                  c.subw       a1, a1
                  lbu          ra, -111(tp)
                  lw           zero, -78(tp)
                  rem          t5, t2, zero
                  mulhsu       t2, t2, sp
                  lbu          zero, -27(tp) #end riscv_hazard_instr_stream_1
                  la           t1, region_1+1371 #start riscv_load_store_rand_instr_stream_10
                  c.lui        t2, 30
                  mul          s3, tp, s11
                  c.li         s3, 4
                  lb           zero, -49(t1)
                  sb           t6, 50(t1)
                  lhu          gp, -43(t1)
                  lbu          a1, -25(t1)
                  xor          s2, t3, s6
                  c.addi16sp   sp, 416
                  divuw        s4, t5, a4
                  mulw         a0, s7, s3
                  lbu          a1, 10(t1)
                  c.addiw      s3, -1
                  sltu         s8, a6, s6
                  sb           a4, 59(t1)
                  lh           s2, 63(t1)
                  lh           a4, -37(t1)
                  lbu          s8, 8(t1)
                  lb           tp, 20(t1)
                  auipc        t6, 221460
                  lbu          s3, -2(t1)
                  sb           s6, -46(t1)
                  lbu          s1, 19(t1)
                  c.and        a1, a3
                  srlw         a1, t2, s9
                  div          a3, s10, s9
                  sb           t6, -48(t1)
                  sb           ra, -42(t1)
                  lhu          a0, -17(t1)
                  divu         t6, ra, s1
                  divuw        t0, sp, zero
                  sw           ra, -39(t1)
                  div          t5, sp, s5
                  lb           s5, -18(t1)
                  lwu          sp, -43(t1)
                  ld           s10, -3(t1) #end riscv_load_store_rand_instr_stream_10
                  addi         s10, zero, 2 #init loop 1 counter
                  div          s3, t1, t2
                  c.andi       a1, 0
                  addi         t5, zero, 11 #init loop 1 limit
                  mul          a1, s0, s9
                  sub          zero, gp, s1
                  addi         s3, s2, -1016
sub_2_59_1_t:     remuw        sp, s10, sp
                  lui          t6, 729510
                  addi         s10, s10, 4 #update loop 1 counter
                  addi         s2, zero, -10 #init loop 0 counter
                  nop
                  addi         a7, zero, -2 #init loop 0 limit
                  addi         t4, a7, -1765
sub_2_59_0_t:     divw         t4, a7, t1
                  c.li         s6, -1
                  sraiw        s0, s7, 24
                  addi         s2, s2, 4 #update loop 0 counter
                  sll          ra, s3, s3
                  mulw         a4, a1, a2
                  bne          s2, a7, sub_2_59_0_t #branch for loop 0
                  div          s0, a0, a7
                  mulw         t4, t3, t2
                  nop
                  andi         s7, sp, 351
                  bltu         s10, t5, sub_2_59_1_t #branch for loop 1
                  mulhsu       a6, s9, s3
sub_2_30:         jal          s8, 11f
0:                c.j          1f
1:                c.j          12f
2:                jal          ra, 13f
3:                c.j          7f
4:                jal          ra, 19f
5:                c.j          14f
6:                jal          ra, 8f
7:                jal          ra, 17f
8:                c.j          20f
9:                c.j          5b
10:               jal          ra, 3b
11:               jal          ra, 0b
12:               jal          a3, 16f
13:               jal          ra, 9b
14:               jal          ra, 18f
15:               jal          ra, 10b
16:               jal          s10, 2b
17:               jal          ra, 4b
18:               c.j          15b
19:               c.j          6b
20:               srl          a0, a5, s11
sub_2_25:         jal          s8, 17f
0:                jal          ra, 19f
1:                jal          t1, 26f
2:                jal          ra, 21f
3:                jal          t1, 25f
4:                jal          a6, 15f
5:                c.j          8f
6:                c.j          2b
7:                jal          sp, 14f
8:                c.j          12f
9:                c.j          6b
10:               jal          ra, 18f
11:               c.j          9b
12:               c.j          23f
13:               c.j          20f
14:               c.j          11b
15:               c.j          28f
16:               jal          ra, 24f
17:               jal          t1, 10b
18:               c.j          13b
19:               c.j          4b
20:               c.j          5b
21:               c.j          16b
22:               jal          ra, 1b
23:               c.j          0b
24:               c.j          3b
25:               c.j          27f
26:               c.j          29f
27:               c.j          22b
28:               c.j          7b
29:               remu         sp, a7, s2
sub_2_26:         jal          s8, 25f
0:                c.j          19f
1:                c.j          6f
2:                jal          t1, 15f
3:                jal          ra, 0b
4:                jal          ra, 21f
5:                jal          t6, 7f
6:                c.j          18f
7:                jal          tp, 11f
8:                jal          ra, 17f
9:                c.j          10f
10:               c.j          27f
11:               c.j          16f
12:               c.j          28f
13:               jal          t1, 24f
14:               c.j          29f
15:               jal          gp, 5b
16:               jal          t1, 12b
17:               jal          ra, 22f
18:               jal          ra, 4b
19:               jal          ra, 9b
20:               c.j          26f
21:               jal          t1, 13b
22:               c.j          1b
23:               jal          t1, 3b
24:               c.j          20b
25:               c.j          2b
26:               c.j          14b
27:               jal          ra, 30f
28:               jal          ra, 8b
29:               c.j          23b
30:               c.nop
                  la           s6, amo_0+40 #start riscv_amo_instr_stream_8
                  la           s2, amo_0+8
                  la           s4, amo_0+32
                  amoand.d.rl   gp, s5, (s2)
                  or           ra, t1, s3
                  amomin.w      t5, ra, (s4)
                  amoswap.w.rl  s11, t6, (s2) #end riscv_amo_instr_stream_8
                  la           s6, region_0+508 #start riscv_load_store_rand_instr_stream_5
                  sraw         t6, gp, t3
                  sb           s0, -39(s6)
                  c.addi       s7, 3
                  sb           a5, 46(s6)
                  srlw         a4, a1, gp
                  sll          t5, s10, t1
                  add          a0, s0, tp
                  sb           s8, 13(s6)
                  lb           s1, 43(s6)
                  c.andi       s0, -1
                  c.subw       s0, a3
                  c.srai       a4, 2
                  slt          zero, t1, sp
                  slli         s1, s9, 49
                  div          tp, t0, t6
                  sb           a5, 53(s6)
                  lbu          t6, -58(s6)
                  mulhsu       s11, a5, t5
                  divw         s1, ra, s11
                  lbu          t1, -51(s6)
                  c.slli       a1, 25
                  lbu          ra, 57(s6)
                  remuw        a2, s3, zero
                  lh           s3, 34(s6)
                  c.xor        s1, a2
                  sb           zero, -3(s6) #end riscv_load_store_rand_instr_stream_5
                  la           t2, region_0+1002 #start riscv_hazard_instr_stream_8
                  slli         tp, a2, 26
                  lbu          s1, -159(t2)
                  lb           tp, 141(t2)
                  ori          a3, a3, 1065
                  lhu          a0, 162(t2)
                  slt          a0, s4, s4
                  c.srli       a3, 24
                  lb           s1, 205(t2)
                  slliw        a0, s1, 27
                  lb           s1, -166(t2)
                  lb           a3, 211(t2)
                  divw         a0, s4, a2
                  sh           s1, -8(t2)
                  sh           a0, -150(t2)
                  sb           s4, 197(t2)
                  sw           a2, -174(t2)
                  andi         tp, a0, 1276
                  sub          s4, tp, tp
                  c.li         a2, 12
                  sh           a3, 218(t2)
                  lb           a2, 103(t2)
                  srlw         a0, tp, s1
                  c.mv         s4, a0
                  c.addiw      s1, -1
                  c.sub        a2, a3
                  lbu          s4, -126(t2)
                  lbu          tp, -121(t2)
                  divu         a2, s1, a0
                  lb           a3, 219(t2)
                  sltiu        s1, s4, -950
                  lb           a2, -3(t2)
                  srli         s4, tp, 6
                  or           tp, tp, a2
                  sb           tp, -221(t2)
                  nop
                  lhu          a3, 154(t2) #end riscv_hazard_instr_stream_8
                  la           a0, amo_0+40 #start riscv_lr_sc_instr_stream_3
                  lr.d.aq       a4, (a0)
                  sc.w          t0, a0, (a0) #end riscv_lr_sc_instr_stream_3
                  c.addi16sp   sp, -16
                  sltu         a3, a0, s4
                  c.sub        s1, s0
                  sra          tp, t2, s7
                  slliw        a0, t5, 25
                  sraw         t5, s2, s10
                  sll          sp, a4, ra
                  lui          t5, 786837
                  remw         a6, t2, s1
                  srl          a1, a0, a4
                  c.sub        a0, a2
                  c.slli       t1, 6
                  sllw         s5, s6, gp
                  c.xor        a2, s0
                  c.nop
                  c.xor        s1, a3
                  xori         a4, s1, 1547
                  addw         t2, t4, s6
                  sra          s3, t2, a1
                  subw         s0, a5, t2
                  mulh         t1, ra, s3
                  divw         a2, gp, t1
                  or           gp, a2, sp
                  slt          s6, s9, s2
                  addiw        ra, a4, 1968
                  and          t0, s10, s8
                  c.beqz       a3, 29f
                  nop
                  slli         a6, tp, 19
29:               bltu         t0, ra, 38f
                  c.andi       s0, 13
                  srl          a7, a6, t4
                  sllw         s3, s3, a5
                  c.xor        s0, s1
                  lui          s5, 451524
                  beq          zero, s9, 51f
                  subw         sp, s7, s6
                  remw         gp, tp, s11
38:               sltiu        s5, s6, -1832
                  addiw        a1, a0, 874
                  mul          a0, ra, s6
                  mulhu        a1, s4, s9
                  sltu         s6, s0, s0
                  sraw         s5, a5, a1
                  c.addi       gp, 20
                  div          s1, a0, zero
                  sllw         s3, s2, zero
                  div          a6, a7, s9
                  c.mv         s7, t2
                  c.subw       s0, a4
                  c.slli       s4, 3
51:               rem          zero, gp, s7
                  slliw        s2, a5, 8
                  slti         ra, t4, 964
                  lui          s5, 922904
                  addw         zero, t2, t0
                  remw         ra, s6, a4
                  slliw        a1, tp, 0
                  and          a7, sp, t1
                  c.beqz       a1, 71f
                  andi         a6, t2, 1066
                  bne          s9, t6, 74f
                  srliw        sp, a6, 25
                  c.mv         s0, s7
                  c.srai       a1, 2
                  c.srli       s1, 29
                  lui          t0, 664730
                  mulh         s5, s7, s3
                  srli         t4, a2, 46
                  sltiu        s6, t3, 1785
                  beq          s4, s2, 74f
71:               divuw        s7, s7, s1
                  addiw        a7, a1, -60
                  remu         a4, a7, s5
74:               c.andi       s1, -1
                  c.mv         s4, t3
                  c.and        a1, a0
                  sra          s1, s10, t0
                  c.li         sp, 15
                  c.slli       s5, 28
                  sub          s2, s10, t5
                  mulw         a2, t4, a1
                  xor          s11, a6, t6
                  addi         t6, a6, -459
                  bge          zero, a7, 103f
                  remu         a3, t5, t3
                  slli         a3, s1, 34
                  remw         s7, a4, a2
                  slliw        gp, s7, 9
                  c.addw       a1, a4
                  c.xor        s1, a0
                  srlw         ra, t1, a0
                  c.add        s8, t5
                  c.addw       s0, s0
                  sllw         s4, a5, s0
                  and          s10, s11, a3
                  sllw         s2, s4, sp
                  addi         a2, gp, 1919
                  xor          s0, t4, sp
                  c.subw       s0, a1
                  c.subw       a2, a1
                  c.sub        a1, a1
                  srlw         sp, ra, t4
103:              c.and        s0, s1
                  sltiu        t4, s3, 1664
                  c.subw       a1, a5
                  auipc        s2, 222453
                  sltu         t1, gp, s5
                  srai         t4, t3, 23
                  slti         t4, s2, 729
                  sub          a7, s6, s10
                  c.srai       a0, 22
                  divu         a1, s2, t4
                  c.subw       a0, a5
                  remuw        s5, tp, t4
                  slli         zero, a2, 38
                  c.xor        a3, s0
                  c.sub        s0, a3
                  mulhu        a1, t5, t1
                  remu         s7, zero, s9
                  ori          t6, s0, 1935
                  addiw        tp, s9, -1194
                  sllw         t5, sp, t5
                  divuw        tp, s5, s11
                  divw         s3, s5, s3
                  c.add        a7, ra
                  c.li         a3, 0
                  xor          s8, t0, s8
                  divu         gp, s7, s4
                  auipc        a1, 131717
                  c.or         a2, a4
                  slt          sp, s6, a6
                  mulhsu       ra, a1, a3
                  c.subw       a0, a4
                  bgeu         s3, t0, 145f
                  sltiu        sp, a6, 1408
                  sltu         s11, a5, s6
                  la           t0, region_0+515 #start load_store_instr_stream_0
                  la           t6, region_0+1403 #start load_store_instr_stream_2
                  la           t5, region_0+1391 #start load_store_instr_stream_3
                  lh           t2, 1267(t0)
                  lb           s0, -626(t6)
                  la           s2, region_0+1261 #start load_store_instr_stream_1
                  lhu          a7, 45(s2)
                  lb           gp, -28(t5)
                  lb           s6, -284(t0)
                  sb           t2, 1436(t0)
                  sb           a0, 484(t6)
                  lbu          s11, 6(s2)
                  lb           ra, 860(t0)
                  sb           s9, 77(t5)
                  lb           sp, 134(t5)
                  lbu          a6, -432(t0)
                  lbu          s7, 543(t0)
                  lb           tp, 32(t5)
                  lbu          a1, 124(t5)
                  lbu          s0, 6(s2)
                  lw           a3, 337(t0)
                  sb           s11, 31(s2)
                  sb           s10, 235(t0)
                  sb           s9, -306(t0)
                  lbu          gp, -162(t5)
                  lbu          a0, 96(t6)
                  sb           a5, -46(s2) #end load_store_instr_stream_1
                  sb           zero, -576(t6)
                  lb           sp, -82(t5)
                  lh           a3, -193(t5)
                  lb           s5, 71(t6) #end load_store_instr_stream_2
                  sb           ra, 178(t5) #end load_store_instr_stream_3
                  lhu          gp, 259(t0) #end load_store_instr_stream_0
                  xori         a2, t3, -1674
                  bge          gp, s11, 153f
                  c.and        a0, a2
                  c.mv         a6, gp
                  c.li         s11, -1
                  c.andi       s0, 7
                  c.lui        s3, 30
                  slli         a2, s6, 1
145:              divu         s7, a5, s9
                  addiw        s0, a6, -243
                  sra          s0, s5, s5
                  mulh         zero, sp, t1
                  bne          a3, sp, 167f
                  sltu         ra, t3, a2
                  c.beqz       a2, 167f
                  sllw         gp, s8, zero
153:              xori         tp, a2, -1704
                  srli         t4, a7, 39
                  andi         s2, t2, 1498
                  bge          t0, t3, 169f
                  sltu         s3, t4, a6
                  srl          t6, s7, zero
                  bltu         ra, s10, 175f
                  sllw         sp, t6, t0
                  bge          s3, t3, 177f
                  c.addw       a0, a4
                  c.add        s3, s9
                  bne          zero, a1, 177f
                  add          ra, s8, a7
                  subw         sp, a0, s11
167:              c.subw       s0, a4
                  c.srai       a2, 3
169:              xori         a3, s6, 340
                  c.xor        a2, a0
                  bge          a1, zero, 188f
                  c.mv         s10, t0
                  auipc        s2, 929778
                  srai         a3, s6, 3
175:              c.addw       a0, a4
                  c.and        a1, a2
177:              slti         a2, t2, 2032
                  remu         a3, t1, a1
                  c.srai       a3, 9
                  rem          s10, t1, t5
                  c.srai       a3, 7
                  remuw        t1, s0, zero
                  addi         t6, t1, -1824
                  sllw         a3, s8, t0
                  la           t1, amo_0+48 #start riscv_amo_instr_stream_3
                  la           tp, amo_0+16
                  la           a1, amo_0+56
                  la           t6, amo_0+32
                  amoxor.w.rl   s2, gp, (a1)
                  sltu         a3, tp, ra
                  sra          s10, a5, a4
                  slli         s3, zero, 17
                  amoxor.w.aq   s6, s5, (t1)
                  amomax.d.rl   a7, s5, (tp)
                  c.li         a7, 30
                  amomaxu.w     t5, t6, (tp)
                  amoand.d.rl   a7, s9, (tp) #end riscv_amo_instr_stream_3
                  srai         s8, s8, 22
                  xor          a2, a0, gp
                  c.subw       s0, a0
188:              bge          ra, s11, 189f
189:              xor          ra, a5, ra
                  srliw        s4, s2, 15
                  c.addw       a0, a5
                  divuw        s10, a3, zero
                  c.subw       a4, a1
                  mulhu        t6, s7, a2
                  c.li         a0, -1
                  remuw        a1, s6, t2
                  slti         t5, a7, -986
                  c.and        a2, a0
                  auipc        a2, 658555
                  ori          s1, tp, 497
                  sll          t4, t0, t1
                  sraw         s0, s5, s9
                  beq          t5, sp, 222f
                  c.add        s5, s0
                  c.addi16sp   sp, -16
                  c.andi       a2, -1
                  c.or         s0, a4
                  mulw         a2, s2, s0
                  addi         t6, tp, 633
                  c.addw       a0, s0
                  div          s6, t6, s8
                  ori          a7, ra, -2037
                  srli         s0, a4, 12
                  c.bnez       a3, 218f
                  srli         s7, t5, 39
                  c.srai       a1, 31
                  bne          a5, t3, 234f
218:              c.slli       s4, 7
                  c.mv         t1, s5
                  addi         gp, a4, 1982
                  sltiu        s5, ra, 436
222:              sraw         s8, s7, s10
                  bltu         s5, gp, 243f
                  srai         a3, zero, 0
                  c.and        s0, a3
                  c.slli       t1, 8
                  sllw         s2, a0, a6
                  div          s7, s7, s2
                  bltu         a1, a1, 242f
                  c.addi16sp   sp, 32
                  remu         a0, a7, s3
                  divw         s10, s1, s0
                  sltu         a2, a2, s6
234:              slliw        a3, a2, 14
                  lui          t5, 773067
                  sra          t0, s4, t2
                  bge          s8, t6, 239f
                  subw         a4, a2, a3
239:              slti         s8, a6, -647
                  sllw         ra, a6, ra
                  sllw         a0, tp, t2
242:              sll          ra, t4, a7
243:              subw         s3, s3, s7
                  blt          s0, s7, 247f
                  divu         zero, a5, tp
                  blt          s11, t1, 251f
247:              c.addiw      sp, 1
                  slli         a1, a4, 0
                  bltu         a4, zero, 254f
                  bltu         t4, s9, 261f
251:              srl          t1, s3, s11
                  c.xor        a4, a1
                  bgeu         s2, s9, 260f
254:              bgeu         s2, s9, 266f
                  c.xor        a1, a0
                  bne          a4, t4, 275f
                  bgeu         s4, s4, 262f
                  add          s0, ra, t5
                  slti         s7, s11, -1668
260:              sraiw        s2, s4, 28
261:              c.srli       a1, 3
262:              beq          s3, s7, 278f
                  sraiw        t0, ra, 12
                  mulw         gp, s9, a4
                  sraw         a0, gp, zero
266:              c.li         a7, 26
                  remuw        s4, s7, a7
                  c.li         s3, 12
                  srai         s10, s9, 37
                  c.srai       a1, 5
                  divw         t4, t0, a0
                  c.subw       a0, a5
                  c.or         s1, s0
                  sraw         ra, t3, s3
275:              c.addw       a1, a3
                  xori         a2, ra, -425
                  sltiu        s5, s9, 1175
278:              c.xor        s0, a1
                  mulhsu       t2, a2, s3
                  sll          t6, a0, s3
                  remuw        t1, s7, t6
                  divuw        s0, t6, a4
                  srliw        ra, s10, 21
                  mulh         s8, s1, a0
                  c.addw       a4, a1
                  sll          a7, s10, a1
                  c.addi16sp   sp, -16
                  slti         t2, s8, 54
                  c.andi       s1, -1
                  c.addi16sp   sp, -16
                  mulhu        s0, s5, a2
                  c.addi16sp   sp, -16
                  xori         t6, t2, -761
                  slt          t1, s1, t0
                  c.addi4spn   a3, sp, 400
                  srliw        s1, s3, 18
                  bltu         s5, s1, 308f
                  slli         a6, s9, 43
                  bgeu         t5, t6, 310f
                  c.li         s4, 7
                  c.or         a3, a4
                  beq          a3, a0, 314f
                  addi         t0, s10, 1937
                  xor          a7, a1, sp
                  slliw        ra, s9, 3
                  c.subw       a1, a4
                  mulhsu       zero, a3, a2
308:              c.li         s0, -1
                  c.addi4spn   a1, sp, 576
310:              rem          s2, s2, t6
                  c.addiw      sp, -1
                  sub          gp, t3, s3
                  auipc        s0, 843352
314:              c.subw       s1, a3
                  c.addw       a0, s0
                  or           a2, t0, t1
                  c.and        a3, a1
                  c.srai       s1, 19
                  c.addi4spn   a1, sp, 448
                  and          ra, a5, s8
                  bgeu         gp, t3, 339f
                  mulh         a2, s6, s9
                  sll          zero, s4, s6
                  c.nop
                  srai         s7, ra, 4
                  remw         s7, a4, a6
                  mulhu        a3, a4, t3
                  c.nop
                  c.addi       t2, 25
                  rem          s8, t1, s8
                  remw         a0, zero, s2
                  bge          t5, s2, 348f
                  auipc        a6, 1037356
                  rem          ra, s9, t6
                  addi         zero, s11, 924
                  xori         sp, a2, -1959
                  subw         s11, s5, t5
                  sltiu        sp, t4, -599
339:              sra          sp, zero, s2
                  subw         t2, sp, s3
                  slli         s0, zero, 32
                  srli         t4, tp, 35
                  rem          t2, a1, gp
                  divu         ra, a3, s1
                  lui          t6, 981083
                  and          t5, tp, a4
                  c.addiw      ra, -1
348:              c.li         t1, 13
                  mulh         s3, t1, t0
                  srlw         a6, s10, s9
                  mul          t6, zero, gp
                  srl          t2, a1, s3
                  sub          t4, t6, s4
                  srai         a7, a1, 37
                  and          a1, a6, s10
                  sraiw        a6, a2, 29
                  c.subw       a3, a3
                  srl          s7, s3, a4
                  c.mv         t1, s4
                  c.slli       s0, 13
                  c.sub        a4, a5
                  c.xor        a0, s0
                  addw         a0, s6, t4
                  add          t2, zero, a5
                  c.andi       a0, -1
                  remu         a4, s6, a5
                  div          a7, a3, t0
                  remu         sp, tp, t0
                  c.lui        t2, 21
                  mulh         a3, s3, a6
                  bltu         s0, a0, 387f
                  c.or         a0, a0
                  c.bnez       s0, 386f
                  rem          gp, s9, s6
                  c.bnez       a0, 387f
                  sllw         s1, t2, s1
                  sltu         s11, s7, zero
                  lui          s5, 336856
                  srlw         sp, t4, s10
                  c.srai       a3, 6
                  mulw         t0, s2, a5
                  divuw        a4, t3, t5
                  xori         s3, t4, -129
                  bge          ra, t6, 403f
                  c.addi16sp   sp, -16
386:              sraiw        s0, a5, 9
387:              beq          a4, gp, 400f
                  c.andi       s1, -1
                  srl          s4, s4, s9
                  mulhu        t6, s2, s1
                  c.nop
                  sraiw        a1, a7, 19
                  slti         gp, s1, 1867
                  sub          a2, s7, gp
                  sraiw        a7, zero, 19
                  remw         a2, s1, a5
                  c.andi       a1, 31
                  addiw        s8, a1, 525
                  c.subw       a3, a0
400:              add          t4, s4, tp
                  sraiw        gp, a5, 13
                  div          a4, a1, s2
403:              srliw        sp, t4, 20
                  c.addi       sp, 10
                  c.addw       a3, a3
                  c.mv         s10, t1
                  slti         a3, s11, -1583
                  lui          t0, 1036496
                  c.addi4spn   a1, sp, 656
                  slti         s6, a3, 945
                  sraw         t0, ra, a5
                  rem          s7, t6, s11
                  sltiu        s6, s5, -1727
                  slliw        t1, s4, 1
                  bltu         a3, a4, 428f
                  srai         s1, s0, 35
                  sraw         t1, a7, t1
                  or           s1, a7, s3
                  xori         s3, t1, -1517
                  slli         s3, t6, 55
                  c.addi16sp   sp, -16
                  sraiw        s6, a0, 13
                  bge          s7, t6, 428f
                  sraiw        t5, t3, 12
                  subw         a3, zero, ra
                  and          a0, s8, s6
                  mulh         gp, ra, s3
428:              slliw        s6, a3, 19
                  bgeu         s1, a0, 438f
                  slt          tp, s2, ra
                  auipc        a3, 411010
                  and          s3, a1, a7
                  sub          a1, s2, s7
                  slti         a7, s6, -1290
                  sltu         t5, t2, a0
                  auipc        a6, 798354
                  or           zero, a7, tp
438:              mul          s3, s1, a0
                  sll          a6, s0, t2
                  c.xor        a1, a2
                  srliw        s3, a3, 7
                  and          s5, s5, a1
                  c.srai       a2, 11
                  sltiu        gp, a1, 1907
                  auipc        tp, 237286
                  sub          a3, sp, s0
                  c.addi       a3, -1
                  mul          s0, ra, s6
                  addi         s1, s7, -1802
                  c.srai       a1, 11
                  blt          s7, s3, 468f
                  c.srai       s1, 3
                  sltiu        s5, a5, -839
                  addi         a6, s3, -696
                  ori          a6, s2, -103
                  mulhu        s8, s9, t5
                  sraiw        gp, sp, 7
                  c.and        a3, s1
                  srlw         s3, t4, s1
                  beq          t0, s6, 479f
                  c.addi       s10, -1
                  xor          gp, tp, t0
                  bltu         t3, t0, 467f
                  bge          s11, s11, 480f
                  remuw        t5, s4, a1
                  c.sub        a1, s1
467:              c.bnez       a0, 474f
468:              srl          s4, a1, zero
                  c.slli       sp, 26
                  sub          s2, t2, a7
                  bltu         s8, t4, 473f
                  addw         a2, ra, s8
473:              c.addi       s11, -1
474:              remuw        s4, t2, gp
                  slti         t2, gp, 25
                  sltu         t0, t0, a5
                  remuw        a7, a7, s9
                  bgeu         s6, s0, 495f
479:              rem          s7, t0, a1
480:              slliw        gp, s11, 20
                  andi         a3, s11, 1540
                  slli         a1, s10, 23
                  mulh         a1, gp, a1
                  rem          s8, a5, a7
                  slli         t4, s6, 9
                  c.addi16sp   sp, 32
                  slti         s8, s2, -743
                  divw         sp, zero, a7
                  c.srli       a1, 10
                  and          zero, s9, t6
                  auipc        a2, 708763
                  bgeu         s11, t6, 495f
                  remuw        s11, s8, t4
                  c.beqz       s0, 498f
495:              xor          gp, a1, a7
                  sraiw        gp, t2, 22
                  c.srli       a3, 6
498:              subw         t6, s10, s10
                  c.subw       a0, a1
                  addiw        s8, s7, -1458
                  ori          s1, a0, 1970
                  remuw        gp, s2, t4
                  remu         s8, t5, s6
                  add          gp, tp, s9
                  c.addi4spn   a4, sp, 400
                  and          s4, ra, s0
                  sraiw        s5, t1, 16
                  lui          s6, 433661
                  bne          s0, t0, 529f
                  c.li         s1, 1
                  andi         a3, t3, 1686
                  c.srli       s1, 3
                  xor          t4, a6, t3
                  c.addiw      a1, 14
                  c.add        a7, t5
                  andi         s10, a0, 545
                  mulw         s4, tp, tp
                  slti         s10, a6, 1266
                  divw         t2, a7, a6
                  xor          zero, a1, t1
                  lui          t5, 721517
                  c.mv         t0, a6
                  bgeu         t0, s2, 524f
524:              c.mv         gp, t4
                  subw         a7, ra, s4
                  c.beqz       a3, 545f
                  c.sub        a2, s1
                  addw         a7, s7, a6
529:              divuw        sp, s9, t5
                  rem          a4, a5, s6
                  c.addi4spn   s1, sp, 880
                  divu         sp, a6, t6
                  c.subw       a3, a4
                  c.xor        a1, a1
                  bgeu         s0, s10, 548f
                  c.srli       a4, 21
                  remu         s10, sp, gp
                  c.addi16sp   sp, 368
                  c.slli       s0, 19
                  xor          a0, tp, zero
                  c.addw       a4, a0
                  add          a4, t4, s5
                  c.li         s11, 31
                  xor          s0, s8, a7
545:              slt          ra, t5, t2
                  blt          tp, s7, 561f
                  slli         a4, t5, 53
548:              sll          sp, ra, a7
                  c.li         s11, -1
                  c.add        s10, a3
                  bge          s11, a2, 554f
                  mulw         t5, s3, s10
                  mulw         a3, t3, a2
554:              c.li         a7, 8
                  srliw        s6, s11, 20
                  slli         t6, s7, 2
                  bge          t6, s3, 573f
                  remw         a6, s11, a5
                  mulw         s10, t5, a3
                  sraw         a3, s7, s1
561:              c.srli       a2, 9
                  c.srli       s0, 11
                  divu         t4, t1, s9
                  c.addiw      s11, -1
                  bne          t0, s6, 576f
                  bgeu         a3, ra, 584f
                  srlw         s7, s4, a0
                  c.srai       a1, 28
                  c.addiw      a6, 9
                  c.sub        a4, a4
                  mulw         a0, tp, a2
                  sraiw        a7, t4, 12
573:              c.lui        t6, 26
                  c.addi4spn   a0, sp, 816
                  c.beqz       a3, 587f
576:              c.srli       a0, 4
                  slliw        zero, t1, 22
                  mulhsu       a7, a3, s1
                  c.xor        a4, s0
                  c.lui        t4, 6
                  sltiu        s5, a6, 1142
                  sraiw        s1, t2, 29
                  sltiu        s10, s9, -1406
584:              sllw         a2, a6, a7
                  div          s8, t2, zero
                  sra          sp, a3, a3
587:              ori          a2, s1, 342
                  c.add        s2, a0
                  remw         t0, t2, s7
                  c.and        a2, a2
                  c.sub        a1, a4
                  slt          a2, a6, t3
                  remuw        s7, zero, s2
                  c.addi4spn   a3, sp, 288
                  c.subw       a1, a1
                  addiw        s2, t0, -1349
                  sltiu        a1, a5, 974
                  sub          a4, a4, a5
                  or           ra, a0, ra
                  sraiw        ra, t6, 24
                  and          s11, s9, s1
                  add          s1, s4, a2
                  c.mv         tp, s4
                  addiw        a4, s11, 148
                  ori          a7, tp, 193
                  rem          s6, s6, a1
                  mulw         zero, t2, t2
                  sub          s7, s4, s7
                  addw         a2, t6, s10
                  slliw        a0, s4, 8
                  remw         a2, a2, a4
                  c.bnez       s1, 628f
                  beq          s10, s10, 632f
                  xori         t0, a3, 203
                  c.slli       t5, 28
                  remuw        a0, s11, s3
                  addiw        a6, zero, -1624
                  c.beqz       a1, 634f
                  c.bnez       s1, 631f
                  remuw        sp, s5, a4
                  blt          s8, t3, 641f
                  c.lui        a6, 21
                  c.addw       a0, s0
                  sll          s7, s9, a6
                  divuw        a1, a2, a0
                  or           a6, a4, s2
                  slliw        a6, a2, 2
628:              remw         a4, s2, t2
                  slt          t0, t1, s0
                  srlw         s3, ra, sp
631:              and          t2, s6, a7
632:              divw         gp, s0, a3
                  srli         s7, s1, 47
634:              bge          s3, tp, 647f
                  c.addi4spn   a1, sp, 912
                  mulh         s11, a7, gp
                  divw         s11, a1, s7
                  slti         a3, t1, 1842
                  bge          s9, s5, 656f
                  c.andi       a0, 18
641:              bne          s11, s8, 654f
                  addiw        s11, sp, -660
                  bge          sp, s6, 652f
                  c.mv         s10, s4
                  srai         s10, tp, 62
                  bgeu         s0, tp, 648f
647:              sll          a4, sp, a4
648:              srl          s8, s3, gp
                  c.nop
                  or           s3, s7, t1
                  rem          s1, s5, s1
652:              c.add        s0, s6
                  lui          gp, 197075
654:              c.srli       a0, 4
                  div          t4, s6, a5
656:              remuw        zero, t6, s6
                  c.and        a3, s1
                  divuw        s2, s7, s0
                  remuw        a2, a3, t1
                  sub          s0, t6, t6
                  c.slli       t2, 23
                  bge          s6, s7, 667f
                  c.lui        t5, 28
                  c.addw       a1, s1
                  sraw         ra, t2, s0
                  mulw         t4, s7, t3
667:              c.addw       a4, a3
                  c.mv         t4, t1
                  rem          s4, s6, t4
                  xor          a6, s8, s3
                  c.andi       a0, 20
                  mulhu        t1, t5, s1
                  c.mv         a4, tp
                  addi         s2, t5, -182
                  srl          sp, s8, s8
                  c.mv         a0, s0
                  mul          t6, t1, s1
                  bne          s5, zero, 691f
                  c.addiw      s4, -1
                  remu         a4, zero, sp
                  remuw        s10, t0, s7
                  addi         s6, s3, 243
                  lui          s0, 183737
                  slliw        a0, s4, 15
                  c.bnez       a4, 696f
                  remw         a7, t3, ra
                  c.bnez       a4, 688f
688:              slli         sp, a1, 59
                  la           s0, sub_4
                  mul          t6, a4, s9
                  ori          gp, s5, -1724
                  sll          t2, s6, ra
                  addi         s0, s0, -644
                  slt          s5, t1, s1
                  c.srai       a3, 17
sub_2_j6:         jalr         s8, s0, 644 #jump sub_2 -> sub_4
                  divw         s2, a0, a5
                  c.and        a3, a4
691:              c.addi4spn   a1, sp, 848
                  sltiu        s0, s0, 1037
                  bne          s6, s4, 697f
                  srai         ra, zero, 17
                  c.srai       s1, 15
696:              and          a0, a2, t4
697:              srl          sp, s1, t3
                  remuw        a0, t2, sp
                  sra          s6, t3, s10
                  srl          sp, t1, gp
                  c.and        s1, s1
                  srli         s1, s10, 29
                  xori         a0, t5, 839
                  addi         a7, s8, -1484
                  auipc        s5, 360965
                  c.subw       a1, s1
                  c.addw       a4, a3
                  bne          s2, s4, 725f
                  remu         s0, t5, s6
                  la           tp, region_0+6 #start riscv_hazard_instr_stream_11
                  sraw         s1, a2, s0
                  or           s7, s7, a2
                  ori          t1, t6, -1552
                  sb           s0, 1132(tp)
                  lwu          s0, 1674(tp)
                  divw         t1, t6, s7
                  sraw         t1, s1, s0
                  lb           s1, 1669(tp)
                  or           a2, a2, t1
                  c.slli       a2, 23
                  or           s7, t6, s0
                  lbu          a2, 1029(tp)
                  sb           s7, 1738(tp)
                  sltu         s0, t6, s0
                  auipc        t1, 412464
                  mulh         s7, a2, t1
                  xori         s1, s0, -1800
                  c.addw       a2, s0
                  c.srai       s1, 24
                  slli         s0, t6, 31
                  sub          s7, s7, s7
                  sb           a2, 849(tp)
                  sll          a2, s1, s1
                  lhu          a2, 1160(tp)
                  add          s0, a2, t1
                  xori         t6, s1, 1743
                  c.srli       s1, 22
                  lbu          t1, 563(tp)
                  c.and        s1, s0
                  div          s1, t6, s0
                  lbu          s7, 1760(tp)
                  divw         a2, a2, s7
                  lui          t6, 618043
                  lb           s7, 356(tp)
                  lb           t6, 1985(tp) #end riscv_hazard_instr_stream_11
                  sraiw        s3, t4, 9
                  sraw         a2, gp, a5
                  c.xor        a3, a3
                  mulw         s4, a7, s1
                  auipc        t2, 949261
                  sra          a7, a5, t5
                  remu         zero, a4, ra
                  addiw        tp, ra, -1323
                  sraw         s1, s5, s7
                  mul          t4, s9, ra
                  remu         ra, gp, t2
                  c.nop
                  div          a6, a7, s9
                  c.li         a7, -1
                  c.subw       a4, a1
725:              c.sub        a1, a4
                  mulw         ra, ra, a3
                  srli         s8, t0, 12
                  mulhsu       tp, s11, a3
                  nop
                  srl          t4, t0, gp
                  c.addi       s11, 27
                  andi         a7, a2, -1109
                  c.addw       a0, a0
                  remw         a6, a6, a0
                  c.bnez       a4, 751f
                  sra          t1, a0, t4
                  or           s4, a7, t2
                  c.and        a0, a0
                  remw         t6, a6, a6
                  subw         s3, t0, t2
                  sllw         tp, s7, s3
                  sraiw        a4, t6, 23
                  auipc        a0, 642075
                  subw         a0, a3, t3
                  rem          s6, a4, t1
                  bgeu         zero, a2, 759f
                  addi         s1, a4, -1216
                  subw         a7, sp, t4
                  slli         a0, tp, 15
                  beq          ra, t6, 755f
751:              divu         gp, t5, s11
                  sub          s0, t1, s7
                  c.add        s6, sp
                  bne          t5, t3, 757f
755:              and          t4, zero, t4
                  slli         t0, s8, 4
757:              sraw         s3, s7, s8
                  and          t5, a7, s3
759:              c.addi4spn   a4, sp, 1008
                  c.srli       a3, 25
                  rem          s3, s11, t1
                  slliw        s10, sp, 15
                  c.mv         a6, a7
                  sub          a0, a6, a1
                  remw         a0, s6, s7
                  c.andi       s1, -1
                  xor          t4, t2, gp
                  c.slli       t6, 13
                  c.addiw      t0, -1
                  c.beqz       a3, 777f
                  auipc        tp, 705719
                  srlw         s1, a0, t2
                  c.xor        a3, a0
                  lui          t4, 1032084
                  c.srli       a2, 18
                  xor          gp, zero, t1
777:              c.addw       s0, a5
                  sraiw        s8, a4, 13
                  srli         a3, s2, 4
                  sltu         t4, sp, a3
                  slt          s3, s5, s4
                  bne          s6, tp, 785f
                  c.li         a7, 7
                  c.srai       s1, 30
785:              mulh         a3, a2, t2
                  c.addi       s3, 1
                  srlw         s5, t4, a1
                  sub          s2, t5, t5
                  srli         t0, a4, 43
                  auipc        a0, 1006437
                  slliw        tp, t5, 0
                  srl          s4, t0, t3
                  div          t0, s4, a6
                  sra          t2, t6, zero
                  srai         a6, s6, 9
                  c.or         a3, a0
                  sltiu        t6, t1, -1227
                  remw         a1, s1, a3
                  srliw        s5, s10, 17
                  srliw        a3, a2, 2
                  sraiw        t4, s10, 29
                  divuw        a3, a4, s8
                  add          a3, t2, s8
                  divu         s7, gp, s6
                  c.or         s0, a1
                  c.and        a0, a1
                  remuw        s3, s9, a2
                  bne          ra, s4, 812f
                  sraw         zero, s11, s10
                  nop
                  mul          s2, s6, s3
812:              c.subw       a2, a1
                  sltiu        s8, s6, 1822
                  xor          a4, s0, a6
                  c.nop
                  addiw        sp, t0, -1096
                  divu         s2, s1, tp
                  c.addw       a1, s1
                  c.xor        a3, a5
                  sllw         s11, a0, a4
                  sllw         a2, a5, t2
                  addw         a2, a2, t6
                  slti         tp, a2, -409
                  sra          t0, a4, tp
                  remuw        a0, zero, s10
                  remuw        s11, s2, a0
                  c.or         a3, a5
                  sltiu        a3, a7, -1408
                  c.add        t4, s7
                  bne          t0, t5, 849f
                  rem          t0, s4, zero
                  slli         tp, gp, 63
                  remu         s7, t5, s0
                  c.slli       s7, 28
                  slliw        s11, s7, 2
                  c.addi4spn   s1, sp, 560
                  c.mv         a4, a2
                  c.andi       a3, 23
                  sltiu        a4, a3, 1030
                  srl          a1, s2, s10
                  sraw         zero, s3, ra
                  addiw        s0, s10, 672
                  slliw        a6, s11, 25
                  mul          a6, gp, s9
                  remuw        a7, t5, gp
                  divuw        a0, t0, s9
                  c.addiw      s10, -1
                  c.addi       s0, -1
849:              andi         a2, s2, 1597
                  srli         s3, sp, 26
                  c.beqz       a3, 866f
                  srai         t2, a3, 30
                  slli         s1, s4, 59
                  nop
                  sraw         s10, sp, s1
                  or           a6, s1, s1
                  bltu         t6, s4, 876f
                  bge          t3, s0, 859f
859:              auipc        a4, 886671
                  or           s3, a6, s3
                  slli         s8, t4, 8
                  sll          s10, t4, t6
                  slliw        a3, a0, 17
                  addw         s8, tp, s4
                  c.and        a0, a2
866:              c.addi4spn   a1, sp, 320
                  addw         a6, t2, s7
                  c.beqz       s0, 884f
                  srlw         s8, a5, s0
                  c.slli       t1, 15
                  c.addi16sp   sp, -16
                  addiw        s6, s3, 1317
                  or           s0, sp, gp
                  c.addw       a2, a5
                  c.slli       s0, 11
876:              sra          a7, t4, s5
                  c.sub        s0, s0
                  c.and        s0, a3
                  c.bnez       s1, 881f
                  slliw        a7, s0, 15
881:              div          t0, s11, t6
                  srli         ra, s10, 58
                  c.addi       s2, -1
884:              or           a7, a6, s7
                  mulhsu       t0, sp, ra
                  divuw        a6, a0, tp
                  c.slli       t0, 28
                  c.addi16sp   sp, -16
                  c.addi4spn   a0, sp, 288
                  c.andi       a4, -1
                  slliw        s1, s3, 24
                  addiw        ra, gp, -239
                  and          zero, t5, s4
                  mulhu        tp, s10, a1
                  sraiw        sp, s6, 12
                  slli         sp, s11, 41
                  srl          zero, s3, t0
                  subw         t6, s11, a3
                  blt          s6, sp, 912f
                  sra          s3, ra, s1
                  c.li         t1, 6
                  slliw        zero, s11, 17
                  c.addiw      s10, 9
                  mulhsu       s0, sp, a5
                  srli         s11, a5, 16
                  c.add        s11, a1
                  c.subw       a2, s1
                  c.addw       s0, a0
                  c.addi       t4, 13
                  sltu         a0, zero, s0
                  xori         a2, a4, 1715
912:              c.bnez       a1, 923f
                  c.and        s0, s0
                  c.addi16sp   sp, 384
                  slti         s4, t6, 845
                  sltu         a3, t2, a3
                  c.addi4spn   s0, sp, 592
                  c.addi       s10, 21
                  mul          s6, gp, a5
                  c.xor        a1, a1
                  sub          s7, s7, t5
                  rem          a1, a2, s11
923:              andi         t1, t3, 1361
                  addw         t4, t0, t3
                  c.mv         s11, s3
                  srlw         s8, tp, t5
                  sltiu        s4, a4, 764
                  mulh         a7, gp, s0
                  sraw         a1, s5, s8
                  div          t0, t5, t2
                  subw         t1, ra, a2
                  mulhu        a0, a7, a4
                  div          s1, s0, t0
                  or           a4, s2, s7
                  c.or         s0, a3
                  c.srai       a3, 21
                  c.addi16sp   sp, -16
                  sltu         s1, t1, s1
sub_2_29:         jal          s8, 8f
0:                c.j          13f
1:                c.j          15f
2:                jal          ra, 6f
3:                jal          ra, 5f
4:                jal          ra, 10f
5:                c.j          7f
6:                jal          t1, 12f
7:                jal          ra, 19f
8:                c.j          4b
9:                jal          t1, 0b
10:               c.j          3b
11:               jal          a0, 9b
12:               c.j          14f
13:               jal          t1, 18f
14:               c.j          16f
15:               c.j          21f
16:               c.j          11b
17:               jal          t0, 2b
18:               jal          ra, 20f
19:               c.j          17b
20:               jal          ra, 1b
21:               addiw        a2, a1, -39
                  c.nop
                  c.nop
                  c.slli       a1, 6
                  srli         s5, s5, 16
                  bne          zero, a6, 950f
                  c.addw       a1, a1
                  c.srai       a2, 17
                  xori         ra, s11, -677
                  rem          a2, t1, sp
                  srliw        a4, zero, 26
                  sltu         t2, t3, s2
950:              c.addiw      t6, -1
                  remw         s10, sp, sp
                  xor          tp, s9, t3
                  sll          s1, s6, a1
                  slt          a3, s11, s6
                  sltiu        t4, t1, 1203
                  blt          t1, t2, 969f
                  c.addiw      gp, -1
                  xor          t4, a6, gp
                  c.subw       a3, a5
                  lui          s3, 1045823
                  divuw        t2, a7, t2
                  c.andi       a0, -1
                  srai         s2, s6, 8
                  c.srai       a0, 22
                  c.bnez       a2, 978f
                  srliw        s8, t0, 17
                  blt          t2, ra, 976f
                  c.srli       s1, 13
969:              addw         s0, t1, ra
                  c.subw       a3, a0
                  c.addi       a2, -1
                  c.nop
                  c.srli       a4, 6
                  c.li         t4, 11
                  slliw        a2, s7, 5
976:              mulhsu       s3, a0, s11
                  c.or         s1, a3
978:              slt          a1, t4, zero
                  sllw         s10, a0, s2
                  bge          a4, a7, 985f
                  mulhsu       sp, s6, s8
                  sra          t4, t5, a0
                  bgeu         t3, s5, 1000f
                  bltu         zero, a4, 997f
985:              slt          s11, s2, s2
                  sra          a3, ra, t1
                  slti         sp, a6, -1836
                  c.bnez       a0, 1004f
                  srl          s5, s10, a5
                  c.subw       a2, a4
                  bgeu         gp, s1, 995f
                  c.subw       s1, a2
                  srai         s3, a5, 51
                  divuw        t1, a5, a1
995:              mulh         t2, tp, s7
                  remuw        a0, s2, a6
997:              addi         zero, a3, 1332
                  slliw        s4, t5, 0
                  divw         t4, s7, t3
1000:             sll          t4, s3, t4
                  slli         a6, a1, 9
                  sll          t0, zero, a2
                  addw         t1, s10, a5
1004:             bne          s4, a2, 1007f
                  c.addi4spn   a1, sp, 848
                  blt          s11, t1, 1025f
1007:             c.sub        s0, a0
                  xori         s1, s11, 1361
                  c.subw       a3, s1
                  beq          s1, sp, 1028f
                  sllw         s10, s8, a6
                  c.addw       a4, s0
                  slliw        s3, t1, 24
                  or           s6, a0, t2
                  srliw        a1, sp, 17
                  sraw         a7, a4, s1
                  divuw        s3, ra, t1
                  sra          t0, a4, t6
                  srai         tp, ra, 62
                  addiw        s4, s5, 133
                  and          s11, t4, s10
                  addi         s3, a7, 11
                  c.srli       a4, 30
                  srl          a2, sp, a2
1025:             bge          a1, sp, 1041f
                  slti         s11, sp, -937
                  sra          a7, s0, ra
1028:             c.andi       s1, 6
                  addw         s6, s3, a0
                  sra          a2, s2, s5
                  c.addiw      a1, -1
                  div          a7, a7, t1
                  c.srli       s0, 4
                  c.xor        a4, s1
                  lui          tp, 733411
                  bne          a7, a3, 1052f
                  mulhu        s0, ra, s5
                  addiw        a4, gp, -1970
                  c.lui        s2, 10
                  add          tp, s6, s8
1041:             srl          s6, s10, s5
                  divuw        t5, s5, t6
                  slli         tp, s3, 10
                  srlw         t2, s5, gp
                  and          a0, a1, a3
                  sub          s8, t6, s8
                  xor          ra, t5, a4
                  add          s10, t3, s6
                  c.and        a1, a2
                  remuw        a3, t6, gp
                  mulw         t2, s5, sp
1052:             c.addiw      t5, -1
                  c.add        s10, a3
                  c.sub        a0, a5
                  mul          tp, t5, s11
                  rem          s1, sp, zero
                  c.beqz       a0, 1077f
                  ori          s4, tp, -638
                  c.srli       a4, 1
                  beq          t3, s4, 1079f
                  sllw         tp, s2, zero
                  c.beqz       a0, 1079f
                  and          s4, s5, a3
                  slti         s10, a4, -1210
                  mulhsu       t0, gp, s2
                  c.andi       s0, -1
                  add          a7, a4, a7
                  srliw        s8, s11, 29
                  bne          s8, t5, 1074f
                  srai         zero, t3, 38
                  xor          s3, t5, a7
                  and          s2, s11, sp
                  mulh         a7, sp, gp
1074:             slt          tp, a4, a4
                  c.beqz       a1, 1086f
                  c.and        a3, a4
1077:             sra          t6, gp, s4
                  and          s5, a2, s0
1079:             c.addw       a1, s1
                  divu         s4, t5, s0
                  c.beqz       a1, 1093f
                  c.or         s0, a5
                  c.bnez       s0, 1102f
                  slli         t2, t1, 28
                  addw         a4, a4, s5
1086:             divw         gp, a4, s11
                  c.srai       a2, 2
                  mulw         t1, s8, s2
                  srai         s10, t4, 18
                  auipc        s1, 264041
                  c.andi       s0, 26
                  addw         s6, s10, t4
1093:             c.beqz       a3, 1096f
                  sltu         a6, t5, zero
                  lui          s1, 610907
1096:             remuw        s0, s2, a4
                  c.addi4spn   a0, sp, 816
                  c.lui        s7, 22
                  c.and        a4, a1
                  slt          s3, a6, s11
                  srli         t0, s4, 43
1102:             c.sub        a3, a1
                  srlw         tp, s1, t4
                  sll          s6, a3, t0
                  slti         a1, ra, -1728
                  div          zero, a5, s11
                  c.srai       s1, 18
                  c.sub        a1, a3
                  mulw         t2, ra, a7
                  c.mv         s5, t5
                  beq          t5, s8, 1123f
                  bne          a5, s0, 1127f
                  c.addiw      t6, -1
                  srlw         s2, s4, s2
                  subw         t4, ra, t2
                  c.nop
                  addw         s5, s11, s4
                  add          tp, t4, t2
                  c.slli       a7, 9
                  mul          a0, t2, t0
                  addiw        s10, a7, -1784
                  divw         a7, s11, s4
1123:             c.or         a0, a1
                  remuw        s7, s2, a7
                  mulw         a4, s8, s7
                  lui          t4, 498199
1127:             remu         ra, a3, t5
                  srai         s11, a1, 35
                  c.li         s0, -1
                  sltu         a1, s0, sp
                  remw         s0, s9, s9
                  bgeu         s2, ra, 1136f
                  blt          s10, sp, 1136f
                  addiw        gp, ra, 1196
                  add          s1, a0, t6
1136:             ori          s0, s3, -576
                  c.addw       a4, a0
                  c.xor        a2, a2
                  c.addw       a2, a4
                  rem          s3, a1, a1
                  beq          a3, a5, 1157f
                  srai         s3, s8, 36
                  srli         s3, t1, 19
                  and          s1, zero, s7
                  divw         s5, t4, s3
                  mul          a6, a0, a6
                  mulhu        ra, t4, s5
                  c.slli       a7, 23
                  c.and        a2, a5
                  c.sub        a3, s1
                  addi         s8, s7, -1771
                  divu         s1, t3, s6
                  c.addi16sp   sp, -16
                  c.or         a2, a2
                  div          s2, t1, t5
                  c.mv         tp, t5
1157:             remu         zero, s7, gp
                  xor          s6, sp, t6
                  nop
                  mulhu        t1, s4, s6
                  remw         sp, t1, s6
                  c.lui        s11, 9
                  c.slli       gp, 5
                  c.slli       a1, 3
                  xori         a4, t1, 310
                  addiw        tp, s5, 883
                  c.srai       s0, 15
                  slti         s10, t5, -1078
                  c.bnez       a2, 1173f
                  srliw        gp, tp, 27
                  ori          gp, s3, -1766
                  slti         s3, s10, 897
1173:             auipc        s11, 1036778
                  xor          s10, s9, s2
                  c.or         a0, s0
                  xor          s8, t0, t4
                  sll          t0, s7, t0
                  remu         a0, gp, tp
                  c.addw       s1, s0
                  c.slli       a2, 13
                  div          t5, t3, ra
                  srlw         gp, zero, s6
                  srli         a6, s8, 25
                  c.addw       s0, a4
                  slliw        t1, s9, 7
                  c.addw       a4, a3
                  c.and        a3, s0
                  c.srai       s1, 31
                  add          a0, tp, a3
                  c.bnez       s0, 1203f
                  c.addi       a0, 6
                  c.lui        s3, 23
                  blt          a4, ra, 1209f
                  c.addw       a2, a0
                  and          a6, a7, s6
                  c.addw       s1, a1
                  mulhu        s10, a5, a3
                  div          s3, a0, a0
                  sra          t1, s0, t6
                  subw         s8, ra, zero
                  beq          s6, a4, 1218f
                  c.addi4spn   s1, sp, 912
1203:             srl          a2, a0, s4
                  c.bnez       s1, 1209f
                  blt          a5, zero, 1212f
                  sraiw        sp, a2, 6
                  c.andi       a4, 5
                  remw         a6, sp, t2
1209:             remu         sp, t3, sp
                  mulw         t2, a7, gp
                  c.addw       s0, s1
1212:             divw         t6, zero, a7
                  c.addi4spn   a3, sp, 992
                  slt          s1, a7, s4
                  c.srai       a0, 16
                  c.slli       a1, 9
                  mulh         zero, s0, t5
1218:             sll          a1, s7, a3
                  c.addw       a3, a1
                  slt          sp, s3, s4
                  bge          t3, a5, 1241f
                  c.nop
                  addw         s7, s8, t6
                  slt          t5, tp, a7
                  addi         zero, a6, -1486
                  andi         a0, sp, -397
                  bgeu         s8, a4, 1243f
                  rem          t4, s7, s11
                  lui          s6, 936379
                  nop
                  xori         s4, a4, 567
                  mulh         t5, a3, t5
                  c.sub        a4, s1
                  subw         a3, t4, s1
                  rem          a7, s6, s8
                  c.slli       s8, 10
                  mulw         s8, t5, s11
                  srli         t2, a3, 29
                  slt          s2, a4, t6
                  c.sub        a3, a5
1241:             c.srai       a1, 16
                  sra          a0, t0, a6
1243:             divu         a1, zero, tp
                  divw         s5, a2, s6
                  c.addi16sp   sp, 496
                  bltu         gp, t3, 1261f
                  sllw         a1, s5, t1
                  and          a4, t4, t4
                  c.nop
                  remuw        s11, t3, t6
                  mulh         t4, a0, s8
                  c.srai       a4, 25
                  and          s8, s4, ra
                  c.slli       gp, 14
                  c.add        t2, s4
                  c.xor        a2, a3
                  c.mv         a6, t3
                  c.addi       s2, -1
                  c.or         s1, s0
                  c.mv         a4, s3
1261:             c.srai       a0, 5
                  xori         s7, s1, -443
                  sltiu        t1, sp, -119
                  sra          s6, t4, s9
                  c.addiw      t6, 6
                  c.andi       a4, 25
                  divw         s1, a6, ra
                  and          a0, s7, s2
                  add          t0, sp, s11
                  divu         tp, tp, s11
                  bne          t0, s0, 1273f
                  c.slli       s11, 20
1273:             sll          s11, t3, s1
                  c.sub        a0, s0
                  mulhsu       sp, s9, s1
                  rem          a6, zero, ra
                  c.lui        t2, 5
                  c.srli       a0, 19
                  sll          a6, s10, s7
                  c.srai       a4, 1
                  remuw        s6, s11, a2
                  addi         t0, s8, -424
                  slli         s5, s2, 62
                  addw         s10, t0, s9
                  c.bnez       s0, 1294f
                  srliw        gp, ra, 10
                  nop
                  nop
                  c.addiw      s1, 24
                  mulhu        t5, ra, s3
                  sll          s7, tp, s0
                  c.mv         t2, t2
                  slli         s11, a5, 18
1294:             bge          s3, a4, 1310f
                  addw         gp, tp, t6
                  remuw        gp, a1, gp
                  srli         a0, t0, 38
                  srli         s7, s0, 53
                  divw         ra, sp, s3
                  srliw        t4, t3, 4
                  c.slli       s7, 20
                  srai         tp, t4, 45
                  sraiw        zero, sp, 4
                  c.srai       a2, 10
                  add          ra, a4, a0
                  srlw         s8, a1, a1
                  bge          s5, s4, 1308f
1308:             slti         t0, s7, -1964
                  srl          tp, s3, s4
1310:             sllw         tp, t1, t5
                  bgeu         s3, t4, 1324f
                  c.mv         sp, s4
                  srai         t4, t2, 2
                  c.addi16sp   sp, -16
                  sub          t0, s0, s10
                  srlw         s10, s2, t1
                  slliw        t0, t1, 4
                  c.subw       s0, a0
                  c.sub        s1, a4
                  remuw        s6, s2, a0
                  blt          a1, a2, 1339f
                  auipc        s2, 604210
                  slt          s11, s7, s1
1324:             c.slli       sp, 30
                  divw         t0, t5, t3
                  c.srai       a3, 27
                  sltu         s10, s8, a7
                  srl          a2, s7, s7
                  c.and        s0, s1
                  bgeu         s11, t4, 1342f
                  c.slli       a4, 1
                  div          a3, s7, sp
                  lui          gp, 958121
                  mulhu        t6, a5, a0
                  c.beqz       a4, 1338f
                  slti         t1, t2, 1666
                  nop
1338:             and          a0, a3, s10
1339:             sll          t4, s0, a3
                  bgeu         a3, a6, 1359f
                  srlw         s1, a4, gp
1342:             xori         s5, t1, -127
                  subw         a1, a0, a6
                  remw         a7, a0, s10
                  remw         t1, t1, s2
                  c.andi       a3, -1
                  sraiw        a2, a1, 10
                  divuw        s2, a2, t6
                  bgeu         s8, a3, 1368f
                  c.bnez       a3, 1363f
                  lui          s4, 900984
                  nop
                  c.andi       a2, -1
                  c.addw       s1, a0
                  sraiw        tp, a1, 30
                  divuw        a0, t4, s9
                  addiw        s8, t6, -1904
                  c.addiw      s0, 10
1359:             c.bnez       a0, 1370f
                  andi         sp, a1, -322
                  bge          a6, t5, 1366f
                  xor          s8, t3, a3
1363:             subw         tp, ra, t2
                  sra          s6, s1, s5
                  c.sub        a0, a2
1366:             or           gp, s5, t5
                  subw         a0, a0, a2
1368:             c.and        a2, a2
                  beq          t6, s6, 1382f
1370:             slliw        t2, a7, 31
                  sraiw        t0, t3, 17
                  srl          a3, t0, t5
                  xori         s6, s2, -1957
                  sraw         a0, t4, a3
                  c.and        a1, a3
                  remuw        s11, tp, a1
                  c.add        sp, s11
                  c.add        a1, a5
                  c.srli       a0, 5
                  bge          t4, t4, 1384f
                  auipc        zero, 316453
1382:             mulh         s2, s3, tp
                  xori         t2, s0, -463
1384:             slli         s5, t3, 1
                  andi         s5, s2, -602
                  remw         sp, s6, a4
                  c.andi       a0, -1
                  slli         s6, t3, 50
                  slli         tp, t2, 24
                  c.and        a3, a3
                  rem          s11, ra, a4
                  remu         s4, gp, a7
                  c.lui        ra, 2
                  slti         t1, s9, -808
                  sllw         tp, t3, t0
                  c.slli       s7, 8
                  sra          a4, s10, a7
                  c.mv         a4, a1
                  div          s0, a7, a1
                  c.sub        s0, a4
                  srai         a7, a7, 23
                  c.srai       a2, 18
                  xor          t2, s9, s0
                  c.andi       a0, 1
                  mulhu        s1, t2, zero
                  sraiw        a0, a0, 11
                  div          s6, t5, t1
                  nop
                  addiw        sp, zero, -403
                  c.li         s5, -1
                  srliw        s3, s7, 28
                  c.bnez       a0, 1429f
                  divu         t1, t5, zero
                  sltu         zero, a4, s1
                  remw         s6, s2, s6
                  c.bnez       a4, 1435f
                  nop
                  mulh         s10, t2, ra
                  mulhu        s11, s1, s2
                  xori         ra, t3, 139
                  bge          s7, s11, 1433f
                  andi         t0, s6, -1372
                  la           sp, region_0+253 #start riscv_load_store_rand_instr_stream_8
                  mulhsu       s8, t3, s0
                  lbu          t4, 61(sp)
                  lhu          s10, -23(sp)
                  lbu          s7, 2(sp)
                  sb           s10, 0(sp)
                  rem          a2, s8, s7
                  addi         s8, a2, 962
                  sb           s4, 64(sp)
                  xor          a0, s7, s0
                  sh           a0, -7(sp)
                  addi         ra, s8, 688
                  srli         a7, s11, 37
                  slliw        s1, s5, 21
                  lb           s6, -31(sp)
                  lb           ra, -22(sp)
                  lb           a1, 4(sp)
                  c.addiw      t2, -1
                  c.and        a2, a4
                  mul          s7, s4, ra
                  and          a0, t0, tp
                  sb           s4, 26(sp) #end riscv_load_store_rand_instr_stream_8
                  addiw        t2, s0, 1415
                  or           t1, a0, a5
                  or           a3, s1, a4
                  slli         t0, a5, 39
                  rem          t1, sp, t2
                  c.add        s5, sp
1429:             rem          s7, s11, a6
                  c.xor        a2, a4
                  c.mv         s3, s3
                  mulhu        s0, a2, t4
1433:             addiw        s7, a4, -846
                  mulhsu       a3, s9, s8
1435:             beq          s11, a1, 1446f
                  c.bnez       a0, 1455f
                  remuw        s10, s5, s7
                  c.sub        a1, a0
                  c.or         a0, a2
                  xori         t6, s10, 657
                  c.nop
                  rem          t5, a7, t3
                  xor          sp, s9, s6
                  blt          s2, s10, 1446f
                  srai         s8, t6, 10
1446:             sraiw        s1, s0, 25
                  xori         s2, t2, 702
                  addi         t1, a2, -207
                  c.add        ra, a4
                  srliw        s3, s0, 28
                  c.andi       a0, 26
                  slt          t1, a0, a1
                  c.mv         t1, sp
                  c.or         a1, a5
1455:             slliw        s0, s11, 14
                  or           a0, s0, ra
                  c.lui        ra, 12
                  sltiu        t4, s11, 211
                  bne          s4, a1, 1462f
                  c.addiw      ra, 11
                  addiw        ra, s6, 569
1462:             subw         sp, t0, a4
                  subw         a3, a6, a0
                  blt          a1, s10, 1480f
                  c.andi       a4, -1
                  c.addi16sp   sp, 336
                  mulhsu       a2, s11, s6
                  srl          s7, s7, t2
                  sllw         gp, t0, s6
                  c.sub        a0, s1
                  blt          s3, s2, 1475f
                  blt          t0, s2, 1484f
                  addw         t5, s5, t1
                  addw         s6, s4, t0
1475:             bne          s2, t5, 1476f
                  la           tp, amo_0+48 #start riscv_lr_sc_instr_stream_7
                  slli         s11, zero, 59
                  sraw         a6, s6, a4
                  rem          s3, a5, s4
                  c.li         a6, 10
                  lr.d          gp, (tp)
                  lui          t5, 100695
                  c.add        t2, s5
                  div          s6, a5, a7
                  c.addiw      s11, -1
                  xori         a6, tp, 857
                  c.slli       s6, 24
                  c.addi       gp, 24
                  c.srai       a2, 25
                  sc.d.aq       s1, s0, (tp) #end riscv_lr_sc_instr_stream_7
1476:             addi         ra, s6, 91
                  c.and        a2, a2
                  slli         s3, s2, 47
                  mulhsu       a3, sp, t1
1480:             bltu         a3, a5, 1487f
                  lui          ra, 35713
                  sub          a4, a4, a2
                  slti         s11, t2, -862
1484:             divu         s2, a4, a6
                  nop
                  c.and        a1, a0
1487:             c.bnez       a0, 1498f
                  slt          a7, a3, s7
                  c.andi       a2, 15
                  slt          s5, s7, s3
                  beq          s8, s2, 1506f
                  sltu         t2, a6, t1
                  sll          s8, t2, s0
                  bge          s3, t1, 1503f
                  sltu         s2, t5, a2
                  mulw         s11, t5, s1
                  remuw        a3, t6, tp
1498:             sll          s5, a3, t3
                  srli         s0, s5, 53
                  rem          ra, t0, a6
                  c.andi       a4, 7
                  nop
1503:             c.addi16sp   sp, 16
                  c.mv         a4, a6
                  subw         tp, a5, a0
1506:             c.lui        t2, 11
                  div          a4, a6, a2
                  subw         s5, a5, s5
                  c.addi4spn   s1, sp, 624
                  sltiu        s4, t3, -1970
                  c.mv         s1, s3
                  c.xor        s1, a5
                  mul          s2, a6, a0
                  c.addi4spn   a1, sp, 496
                  slliw        zero, a2, 17
                  c.sub        a1, a0
                  c.addi       ra, -1
                  ori          t0, t5, 529
                  sltu         s6, t5, a7
                  divu         s3, t1, sp
                  c.sub        a3, a3
                  c.srli       a4, 23
                  sll          a4, s4, s3
                  slt          t4, t0, s3
                  slli         a4, t3, 31
                  divu         t0, tp, a4
                  and          s1, s9, s7
                  nop
                  c.srli       s1, 4
                  srliw        gp, tp, 18
                  c.bnez       a3, 1548f
                  sub          s0, s9, t0
                  bne          s1, t4, 1551f
                  lui          a1, 591657
                  srlw         s0, s2, t0
                  bne          s11, ra, 1553f
                  c.subw       a2, a1
                  bge          zero, t1, 1554f
                  bne          a3, t2, 1555f
                  divuw        s4, t4, s0
                  addi         a1, a4, -707
                  sra          zero, t2, s3
                  remuw        s6, a7, a7
                  blt          a7, a2, sub_2_j5 #branch to jump instr
                  auipc        tp, 710515
                  divu         s3, a6, a4
                  addi         t6, zero, 1128
                  c.srli       s0, 10
                  addi         a6, s3, 1922
                  c.nop
sub_2_j5:         jal          s8, sub_5 #jump sub_2 -> sub_5
                  remu         ra, sp, s2
                  c.nop
                  c.addi16sp   sp, 448
                  c.srai       s0, 4
1548:             divuw        zero, t1, t1
                  bgeu         a2, a4, 1568f
                  beq          s10, tp, 1566f
1551:             c.srli       a4, 7
                  addiw        a4, s1, -197
1553:             c.and        a1, a5
1554:             addiw        s3, s7, -80
1555:             c.add        gp, s1
                  beq          s7, t4, 1568f
                  mulh         s7, tp, s3
                  mulh         s0, a6, a0
                  c.addi4spn   a3, sp, 736
                  sllw         t4, s2, s1
                  and          s6, s3, a0
                  bltu         a2, ra, 1573f
                  subw         t4, tp, t5
                  c.bnez       a0, 1584f
                  and          a0, t5, t1
1566:             c.srli       a0, 11
                  nop
1568:             sllw         a0, sp, t3
                  mulw         s10, a0, s6
                  rem          t1, t3, t0
                  slt          gp, s0, t4
                  c.and        a0, a3
1573:             ori          s10, s5, 729
                  slli         s4, a2, 45
                  divuw        t2, t5, a0
                  divw         tp, s11, s8
                  addiw        t6, a4, 163
                  lui          s6, 1048095
                  remuw        a3, tp, s4
                  sraw         s2, t4, s4
                  c.addi4spn   a3, sp, 336
                  sraw         ra, t0, s2
                  bgeu         a3, t3, 1596f
1584:             auipc        t0, 820731
                  and          t5, ra, s8
                  rem          s1, a1, a1
                  c.lui        s5, 4
                  srliw        s5, gp, 13
                  c.and        s1, a0
                  sltu         s0, zero, ra
                  c.add        sp, t6
                  slli         a2, tp, 1
                  c.li         s0, -1
                  mulw         a4, zero, s0
                  slti         a6, s2, -1967
1596:             sllw         s2, s7, a4
                  bne          s3, t4, 1602f
                  c.beqz       a1, 1617f
                  remuw        s2, a6, t2
                  sraw         zero, s10, t1
                  c.and        s0, s0
1602:             mul          t6, s7, a3
                  c.subw       s0, s1
                  sraiw        a6, a2, 17
                  addi         s10, s5, 106
                  mul          t6, gp, a0
                  c.sub        a0, a1
                  add          t5, s1, t6
                  slli         s5, t3, 43
                  c.lui        s8, 9
                  or           s8, t2, t3
                  c.bnez       a3, 1617f
                  sll          t6, a3, t0
                  slliw        a1, t3, 28
                  c.beqz       a3, 1619f
                  c.addi16sp   sp, 80
1617:             sraw         a7, s9, s8
                  c.addi16sp   sp, -16
1619:             c.lui        s1, 6
                  srli         t1, t2, 22
                  slli         t2, a7, 14
                  lui          s5, 495759
                  rem          t1, s0, ra
                  c.add        t2, a4
                  srl          a0, t1, t0
                  addi         s6, t1, -884
                  sra          s5, gp, ra
                  sllw         s6, s5, t0
                  mulh         s2, a6, a6
                  divuw        a1, a2, a0
                  sll          sp, a6, s5
                  mulw         s1, s9, a1
                  bltu         a6, ra, 1646f
                  srli         s6, t4, 61
                  and          t1, a1, s9
                  bltu         a6, a3, 1639f
                  div          a1, t4, s6
                  nop
1639:             beq          t2, ra, 1652f
                  c.beqz       a2, 1653f
                  bne          s3, t4, 1660f
                  c.nop
                  c.slli       s3, 12
                  c.and        a1, s0
                  c.subw       s0, s1
1646:             xor          s10, s0, a0
                  c.addi4spn   s0, sp, 816
                  c.srai       a3, 24
                  and          sp, sp, zero
                  sltiu        t5, t2, 377
                  c.beqz       s0, 1667f
1652:             c.addi4spn   a1, sp, 64
1653:             c.andi       s0, -1
                  c.addi16sp   sp, -16
                  remu         a3, s10, s3
                  mul          zero, s11, s6
                  c.add        gp, gp
                  remuw        s11, ra, s5
                  mulh         s10, s9, s6
1660:             rem          zero, a6, s8
                  auipc        s7, 128045
                  c.addw       s0, a3
                  sra          zero, zero, sp
                  addi         s0, s9, -1511
                  lui          s1, 791298
                  srlw         s2, t4, a0
1667:             mul          t1, s6, s0
                  and          t1, t0, t0
                  mulh         ra, a7, t5
                  srl          sp, s9, t0
                  sltu         a6, tp, s6
                  add          a1, s6, a1
                  subw         tp, zero, s8
                  c.beqz       a3, 1692f
                  slli         t5, a3, 57
                  c.srai       a0, 26
                  bltu         sp, sp, 1693f
                  c.bnez       a2, 1690f
                  c.sub        a2, s0
                  addiw        sp, t5, -1362
                  slli         a1, s7, 31
                  srlw         s5, a7, s0
                  xor          s6, t4, a0
                  or           t1, t3, t0
                  c.addi       t5, -1
                  c.lui        t0, 8
                  c.addi       a6, 29
                  nop
                  divuw        sp, s7, a7
1690:             and          t1, t6, a0
                  bge          a0, s4, 1698f
1692:             divuw        s0, tp, s8
1693:             c.xor        a3, a0
                  c.srai       a0, 9
                  mul          sp, s3, s10
                  auipc        t4, 527823
                  c.nop
1698:             div          sp, a4, a6
                  divu         s8, s4, s3
                  c.li         s1, -1
                  addw         a0, t4, s6
                  c.add        t0, a4
                  c.mv         t6, s2
                  sra          t5, t5, s4
                  slliw        tp, a7, 20
                  c.beqz       s0, 1718f
                  slti         s4, s8, 786
                  mulw         ra, tp, ra
                  mul          s0, sp, s5
                  slt          t4, s11, a7
                  bgeu         ra, s4, 1730f
                  c.li         a6, -1
                  bgeu         a4, t0, 1732f
                  c.andi       a3, 2
                  c.srli       a1, 16
                  remuw        t6, sp, a1
                  srliw        s2, s9, 22
1718:             nop
                  div          s10, a0, a7
                  c.and        s0, a1
                  sraiw        a4, zero, 14
                  c.bnez       a1, 1735f
                  slliw        t1, s7, 25
                  slti         gp, s2, -1463
                  mulhu        s2, s7, tp
                  remu         s4, zero, tp
                  sub          s6, t4, gp
                  or           a7, t2, a6
                  remw         zero, s6, s6
1730:             add          s3, s6, a7
                  la           a0, region_1+735 #start load_store_instr_stream_0
                  la           s11, region_0+483 #start load_store_instr_stream_1
                  sw           t3, 353(a0)
                  lb           a7, 1172(a0)
                  lb           gp, 1323(s11)
                  lb           s10, 1459(s11)
                  sb           t6, -730(a0)
                  lb           s7, 255(a0)
                  sb           a7, 456(s11)
                  lh           a4, 967(s11)
                  lwu          s5, 57(a0)
                  lb           a7, 666(s11)
                  lbu          t6, 1354(s11)
                  sb           s10, 764(a0)
                  lhu          s6, 59(s11) #end load_store_instr_stream_1
                  lbu          t4, 942(a0) #end load_store_instr_stream_0
                  mulh         ra, s4, a4
1732:             nop
                  andi         s6, t5, -1605
                  c.addi16sp   sp, 48
1735:             subw         t6, s2, s1
                  sltu         a4, t4, s10
                  bne          a3, s6, 1752f
                  c.addi16sp   sp, 48
                  c.addi4spn   a0, sp, 592
                  xori         t6, t0, 81
                  sltiu        tp, a3, 994
                  c.addi       s0, 23
                  srliw        zero, t4, 29
                  slt          tp, ra, a1
                  slliw        a7, ra, 4
                  remuw        s2, t1, s4
                  sllw         zero, t3, a5
                  srlw         s11, s11, ra
                  slt          s7, t5, t5
                  srlw         s2, s9, s1
                  and          a0, a4, s10
1752:             bne          a3, s8, 1765f
                  rem          s7, a1, s10
                  sllw         s11, t2, s5
                  c.mv         gp, s9
                  ori          t6, sp, -840
                  divw         s1, a3, s3
                  c.bnez       a3, 1774f
                  sraiw        a7, s6, 4
                  bltu         sp, s8, 1762f
                  mulh         t4, s1, a1
1762:             srl          s5, a5, s8
                  sltu         s7, s4, t0
                  mulw         a7, zero, s3
1765:             c.nop
                  c.lui        a2, 31
                  auipc        s3, 826518
                  sraiw        a1, a2, 25
                  bltu         a7, a5, 1774f
                  srli         s10, t4, 61
                  sraw         a1, s9, t1
                  srlw         a0, sp, t5
                  addw         s4, s9, gp
1774:             srlw         t0, a0, t3
                  bge          t2, t3, 1786f
                  c.slli       s0, 27
                  bne          s6, t0, 1782f
                  addi         t0, s10, -216
                  c.addw       a1, a4
                  c.lui        t5, 8
                  c.mv         a0, ra
1782:             divuw        a0, t5, s11
                  slti         s2, a0, -493
                  mulhsu       gp, s3, s7
                  div          t6, s0, a0
1786:             addw         a0, s0, s8
                  or           s1, a0, t3
                  remuw        s5, a7, a7
                  xor          t0, zero, t4
                  lui          a6, 588513
                  c.nop
                  xor          tp, t0, s4
                  addw         s2, s0, s5
                  sltiu        s4, sp, -298
                  srl          t0, t1, a2
                  mulhu        s2, a1, t6
                  c.or         a4, a2
                  srl          zero, t0, ra
                  c.lui        a0, 7
                  sra          s1, gp, t5
                  auipc        tp, 544091
                  ori          t6, t0, 1428
                  or           a3, a4, a2
                  c.li         a3, 21
                  sra          s3, s10, t2
                  or           s5, a6, t6
                  c.nop
                  bne          tp, t2, 1825f
                  rem          s3, a3, a7
                  bge          s0, a7, 1814f
                  and          a6, a4, a0
                  la           s11, region_1+1769 #start riscv_load_store_hazard_instr_stream_5
                  lb           a3, 198(s11)
                  srlw         a1, s1, gp
                  auipc        s8, 151998
                  subw         ra, t3, a1
                  sb           ra, -589(s11)
                  sw           a2, -589(s11)
                  lbu          a3, -589(s11)
                  sw           sp, -589(s11)
                  lhu          t1, -589(s11)
                  sw           s6, -589(s11)
                  sh           tp, -589(s11)
                  lh           s6, -589(s11)
                  sw           a4, -589(s11)
                  lb           t5, -589(s11)
                  lw           a4, -589(s11)
                  lbu          ra, -589(s11)
                  lb           s2, -589(s11)
                  sraiw        ra, t5, 20
                  sh           t6, -589(s11)
                  sb           a3, -589(s11) #end riscv_load_store_hazard_instr_stream_5
                  blt          a7, s0, 1823f
                  srlw         gp, s7, s4
1814:             c.sub        s1, a5
                  rem          s5, s4, a5
                  sra          a1, gp, tp
                  sraw         ra, tp, sp
                  srliw        s5, s3, 23
                  c.and        a3, a3
                  nop
                  la           s0, region_1+1038 #start load_store_instr_stream_1
                  la           t2, region_0+925 #start load_store_instr_stream_0
                  lbu          tp, -15(s0)
                  lw           a0, 47(t2)
                  lbu          a7, -57(s0)
                  lbu          a3, 61(t2)
                  sb           s11, -60(t2)
                  lbu          s4, 56(s0)
                  lb           gp, -38(t2)
                  lb           sp, 9(t2)
                  lbu          a7, -32(t2)
                  sb           s5, -3(s0)
                  sw           t2, -9(t2)
                  sb           t3, -11(s0)
                  lb           s11, 7(s0) #end load_store_instr_stream_1
                  sd           ra, -5(t2) #end load_store_instr_stream_0
                  xori         t6, a5, -1426
                  slt          gp, t6, a6
1823:             divu         t1, a0, gp
                  remuw        a2, t5, a3
1825:             lui          a1, 679897
                  remw         a3, t3, gp
                  slli         s5, s7, 6
                  andi         s11, t2, 2041
                  auipc        s4, 73481
                  c.bnez       a1, 1834f
                  bltu         s3, s2, 1847f
                  blt          s4, a3, 1845f
                  bltu         t6, a4, 1836f
1834:             mulw         t2, a1, s3
                  beq          s0, s9, 1838f
1836:             mulhsu       s3, t2, gp
                  c.beqz       a3, 1850f
1838:             c.add        a7, s11
                  mulhu        t1, s9, a0
                  c.add        s8, s9
                  slli         t0, t4, 3
                  auipc        t0, 427669
                  c.srli       s1, 19
                  divw         s11, s8, a3
1845:             divu         ra, gp, t2
                  c.addi       t1, 14
1847:             divw         s6, s8, a5
                  c.bnez       s1, 1849f
1849:             slliw        a2, a7, 16
1850:             remw         t2, zero, sp
                  xor          t6, a7, s11
                  bgeu         a5, a4, 1872f
                  divu         s2, s0, a7
                  mulhsu       sp, a5, t1
                  c.subw       a0, a4
                  remu         zero, gp, tp
                  bgeu         tp, s7, 1866f
                  c.srli       a1, 16
                  mulh         s3, t0, s3
                  c.addw       a1, a0
                  ori          s7, tp, 384
                  c.xor        a4, a2
                  srli         sp, s11, 62
                  ori          a3, s4, -440
                  div          t5, ra, s0
1866:             mulhsu       a3, s1, s1
                  sll          t1, a0, s3
                  c.srai       a3, 23
                  srai         s3, a2, 13
                  lui          s4, 323763
                  sraw         t2, ra, s7
1872:             addw         s6, ra, a5
                  mulhsu       s4, s2, a6
                  addi         tp, t2, 422
                  srlw         sp, s9, sp
                  c.addi16sp   sp, 128
                  sraw         t0, sp, zero
                  and          s1, s4, s4
                  sraw         gp, s5, a2
                  auipc        s11, 686493
                  bne          a1, t6, 1898f
                  c.srli       a3, 25
                  mul          s11, tp, a4
                  c.xor        a3, s1
                  xori         t4, a0, -1173
                  addiw        a0, s1, 1193
                  ori          t6, t0, -1297
                  sltiu        s4, a0, -1281
                  slt          a2, s1, gp
                  c.subw       s0, s1
                  divw         s2, s7, gp
                  sltiu        s3, s8, -1460
                  c.nop
                  divw         s10, t5, s2
                  sraw         s0, a6, s11
                  sraiw        tp, t4, 30
                  srai         s5, s5, 15
1898:             lui          s1, 196496
                  c.addi16sp   sp, 288
                  bge          t2, s5, 1915f
                  bge          s2, t2, 1918f
                  srlw         t1, t1, t3
                  bne          s9, t2, 1922f
                  c.li         s6, -1
                  nop
                  remw         s10, s8, s10
                  addw         a7, s5, t5
                  c.and        a0, s1
                  and          s4, s6, a0
                  or           s5, t5, t6
                  sltiu        gp, a1, 1145
                  c.li         sp, 15
                  divu         a1, s8, tp
                  c.addi4spn   a2, sp, 784
1915:             sraw         s10, s7, tp
                  c.mv         a6, t0
                  addw         s7, gp, s10
1918:             subw         s8, s0, s7
                  c.andi       a4, 26
                  add          s10, s4, zero
                  div          t4, s0, s4
1922:             bne          gp, a6, 1941f
                  addiw        ra, t2, 245
                  c.subw       a1, a3
                  slliw        a0, a6, 17
                  c.srli       s0, 15
                  srliw        t2, s4, 6
                  c.subw       a4, s0
                  srai         a3, tp, 46
                  bne          a2, s10, 1947f
                  xor          zero, t2, t6
                  andi         s0, s5, -1867
                  c.xor        s1, a0
                  xor          t0, s7, a3
                  andi         zero, t0, -2048
                  remu         gp, s9, s11
                  mulw         s3, gp, s6
                  sll          a6, a3, tp
                  c.srli       a4, 15
                  beq          gp, a6, 1956f
1941:             remu         s8, s4, s3
                  bgeu         tp, s4, 1962f
                  c.or         a3, a1
                  mulhsu       s2, gp, tp
                  addw         t6, gp, a3
                  xor          a3, s5, s7
1947:             c.xor        a2, s1
                  andi         s2, s4, -797
                  c.srai       s0, 15
                  andi         tp, s9, -1364
                  slli         s0, a0, 18
                  c.addi       s8, -1
                  c.andi       a3, -1
                  slt          a4, gp, sp
                  slliw        s10, t6, 4
1956:             c.add        t0, s7
                  c.add        s3, gp
                  divuw        t0, a3, a3
                  c.andi       a1, 24
                  c.addi4spn   a3, sp, 592
                  c.bnez       s1, 1973f
1962:             srai         t2, a4, 12
                  auipc        a2, 932566
                  slti         s5, a1, 1750
                  c.mv         ra, s6
                  sra          zero, s4, s10
                  c.addiw      tp, 20
                  c.xor        a1, a4
                  div          a4, a0, s6
                  slti         t6, s0, -1597
                  remu         a6, a6, s11
                  divw         s11, s8, a4
1973:             addi         t1, gp, 1330
                  slli         s0, s9, 28
                  slti         s8, gp, 1739
                  sllw         s8, t3, sp
                  addw         sp, a7, a7
                  nop
                  c.addi4spn   a1, sp, 64
                  c.slli       t6, 16
                  div          a4, tp, s0
                  divu         s3, s1, t6
                  sltiu        s6, t3, -831
                  mulhu        s11, s9, t5
                  srl          s3, s3, tp
                  xor          t2, a6, s6
                  srliw        sp, s8, 9
                  c.xor        a3, a2
                  bltu         s9, a4, 2002f
                  divuw        s10, a4, s0
                  c.addiw      t6, -1
                  nop
                  addw         s7, a4, a3
                  sra          tp, gp, zero
                  c.addiw      s7, 24
                  srlw         a6, zero, a0
                  bltu         zero, ra, 2004f
                  bgeu         s11, a5, 2001f
                  sltu         s0, zero, s2
                  c.addw       a1, s1
2001:             blt          t5, s0, 2003f
2002:             sraw         s3, zero, a3
2003:             sraiw        a2, sp, 7
2004:             c.li         s6, 0
                  srai         sp, a1, 47
                  c.or         a3, a0
                  mulw         s11, a5, t0
                  lui          a6, 959040
                  xori         t2, ra, 1455
                  slti         t6, sp, 1263
                  add          s3, tp, t3
                  or           a3, s11, s11
                  andi         s0, sp, -1003
                  srai         a7, s6, 54
                  sra          t0, s7, t4
                  divw         s4, t2, s6
                  remu         zero, a2, tp
                  sltu         zero, s6, s6
                  mul          s8, s4, s0
                  c.srli       a1, 11
                  srliw        s4, s0, 15
                  c.mv         s1, ra
                  c.bnez       s1, 2024f
2024:             c.andi       a4, 24
                  blt          s5, a1, 2043f
                  blt          t2, a6, 2029f
                  c.srai       s0, 13
                  beq          s9, t3, 2037f
2029:             c.bnez       s0, 2045f
                  c.addw       a0, a3
                  c.xor        a1, s0
                  addiw        a6, s2, 1348
                  or           s1, s3, s10
                  bgeu         s3, t1, 2047f
                  srai         t5, sp, 19
                  mulhu        t2, t0, s5
2037:             c.sub        a3, s1
                  remw         t5, t6, sp
                  addi         s11, a4, -30
                  sltiu        s6, a0, 1493
                  c.addi4spn   a3, sp, 80
                  xor          s3, s1, s9
2043:             srlw         a6, t0, a3
                  ori          t6, t6, -783
2045:             c.nop
                  slti         zero, t0, 1772
2047:             nop
                  slt          t0, ra, s9
                  divw         s10, a3, s8
                  c.srai       a0, 6
                  addiw        t1, t5, -1397
                  c.lui        s7, 23
                  addiw        t1, zero, 1965
                  c.bnez       a3, 2065f
                  c.nop
                  c.andi       a2, 30
                  c.srli       a1, 6
                  slliw        ra, a0, 7
                  remu         s6, s9, ra
                  c.slli       t1, 3
                  bgeu         gp, s3, 2073f
                  sraiw        a6, t5, 23
                  andi         s8, t1, -781
                  beq          s10, t3, 2068f
2065:             rem          s3, a3, t0
                  mul          a6, zero, t5
                  sraiw        a2, s6, 29
2068:             sraiw        s10, ra, 28
                  sllw         s11, a3, s10
                  beq          s5, s0, 2075f
                  c.addi16sp   sp, -16
                  beq          a3, t2, 2076f
2073:             sllw         a4, t0, a4
                  beq          a6, t4, 2085f
2075:             c.beqz       s0, 2088f
2076:             c.addi16sp   sp, -16
                  blt          gp, t2, 2096f
                  srliw        zero, ra, 3
                  bltu         s7, t1, 2092f
                  addi         a7, t6, 1572
                  addw         s11, s11, gp
                  c.beqz       a2, 2087f
                  c.andi       a0, 14
                  slt          s1, t3, s11
2085:             c.addi4spn   a3, sp, 672
                  subw         a4, tp, s7
2087:             beq          s9, s2, 2103f
2088:             mulhu        a0, t4, s5
                  c.addi16sp   sp, 288
                  c.srai       s1, 29
                  srlw         t2, t4, t3
2092:             slti         s8, s0, -1815
                  bgeu         zero, gp, 2109f
                  remu         t2, a4, s9
                  slti         ra, sp, 827
2096:             blt          a2, t1, 2111f
                  srlw         t4, t6, a2
                  rem          s2, t3, s3
                  sllw         a3, a7, t3
                  c.xor        a2, a0
                  slt          a1, t3, s4
                  blt          a6, zero, 2121f
2103:             c.srli       a1, 24
                  blt          tp, sp, 2121f
                  srli         t2, tp, 1
                  remuw        s0, t3, s10
                  srai         t6, ra, 19
                  or           a0, t4, ra
2109:             slti         s6, s0, -7
                  c.mv         s11, t2
2111:             add          a7, t4, a7
                  or           s10, a7, ra
                  sllw         s5, a5, sp
                  slti         t2, s6, 1966
                  c.or         a2, a4
                  c.bnez       a4, 2132f
                  addiw        t6, zero, -971
                  sltiu        s8, s11, 1120
                  slt          s1, a2, s11
                  c.slli       t4, 8
2121:             remuw        tp, ra, t2
                  xor          s3, t6, tp
                  c.beqz       a0, 2141f
                  sll          a3, s5, t5
                  mulhu        t2, a7, a0
                  c.and        a4, s1
                  bge          a7, t6, 2132f
                  sltu         t4, a6, a5
                  c.addi16sp   sp, 160
                  mulh         s10, a3, t3
                  srai         t2, s3, 34
2132:             c.add        s2, t4
                  slt          a1, t3, t2
                  c.srai       s1, 29
                  c.sub        s1, a2
                  addw         s8, s2, s4
                  sltu         t6, s2, a0
                  c.slli       s5, 17
                  c.mv         s5, t2
                  sra          s2, a4, tp
2141:             c.li         t1, -1
                  mulh         s4, a0, t4
                  c.addiw      t5, 31
                  c.srli       a2, 27
                  addw         sp, t4, t6
                  c.li         s8, -1
                  slliw        s1, s10, 28
                  bgeu         t2, a0, 2164f
                  addiw        s4, gp, 481
                  beq          t4, a7, 2154f
                  addw         t4, t1, s4
                  c.srai       a2, 8
                  srai         tp, a4, 41
2154:             sll          s4, s11, t0
                  slli         tp, sp, 14
                  srli         s7, t1, 6
                  c.addw       a0, s0
                  srl          a2, a5, s3
                  sub          ra, s3, a3
                  xori         gp, s6, -2017
                  srli         s1, a1, 41
                  c.beqz       a4, 2174f
                  divw         a7, sp, gp
2164:             sub          gp, a6, s11
                  c.sub        s0, s0
                  nop
                  nop
                  c.addi16sp   sp, -16
                  beq          t3, s7, 2182f
                  subw         s1, s10, s10
                  c.srai       a2, 3
                  addw         s8, tp, tp
                  divu         s1, zero, zero
2174:             sllw         t5, s10, zero
                  srlw         ra, t2, sp
                  mulhsu       t1, s3, a1
                  c.add        s1, sp
                  bltu         a6, s8, 2194f
                  mulhsu       t6, s2, t1
                  divw         s4, t2, t4
                  c.addw       a3, a4
2182:             c.xor        s1, a4
                  c.addw       a4, a2
                  blt          t0, s5, 2197f
                  slliw        s3, s10, 17
                  c.or         a0, a4
                  c.srai       a3, 8
                  or           gp, s11, a5
                  slli         a2, ra, 24
                  srliw        tp, a1, 7
                  ori          t2, s6, -1641
                  c.beqz       a1, 2197f
                  c.bnez       a2, 2197f
2194:             slli         sp, t4, 55
                  addw         t5, t2, a2
                  srl          s6, s10, ra
2197:             c.addi       a1, 3
                  bge          tp, t5, 2215f
                  addw         s5, s5, s11
                  bge          s10, a0, 2219f
                  sra          a4, tp, t2
                  lui          t4, 315239
                  mulhu        t4, a2, s3
                  slliw        s10, a0, 26
                  sraiw        s1, t2, 0
                  c.addi16sp   sp, 272
                  bne          a1, t0, 2220f
                  c.beqz       a2, 2221f
                  bltu         a4, s3, 2228f
                  divuw        s1, s3, s8
                  c.mv         a2, s11
                  andi         s0, s7, 116
                  c.addi4spn   a0, sp, 320
                  c.add        t4, a5
2215:             c.andi       s0, 9
                  divuw        ra, t3, a1
                  c.beqz       s1, 2228f
                  c.srli       a4, 25
2219:             c.addw       s1, a4
2220:             divw         s6, s7, t6
2221:             subw         a2, t5, t0
                  c.bnez       a2, 2225f
                  slliw        t4, s5, 15
                  remuw        tp, t0, a1
2225:             slt          s10, zero, s7
                  c.xor        a3, a1
                  xor          a7, a2, tp
2228:             slliw        gp, t6, 9
                  andi         t0, t3, 1515
                  slt          s8, ra, s0
                  rem          t1, s9, t3
                  nop
                  sllw         s5, a0, gp
                  mulw         s5, s5, t1
                  c.addw       s0, s1
                  addi         s11, t2, -808
                  sub          s10, s9, s11
                  c.or         a4, a3
                  c.addiw      s7, 19
                  c.addw       a3, a5
                  srlw         gp, a3, s3
                  c.sub        a2, a4
                  lui          t6, 416662
                  beq          t6, s8, 2255f
                  c.lui        s2, 17
                  addiw        s7, t3, 9
                  slti         sp, s8, -575
                  bge          t2, ra, 2249f
2249:             div          s3, s1, t2
                  auipc        zero, 922776
                  auipc        a2, 515432
                  c.sub        a4, s1
                  beq          a5, t1, 2260f
                  c.lui        tp, 31
2255:             c.beqz       a2, 2258f
                  divw         a2, s3, s1
                  mulh         a0, s3, s9
2258:             blt          a4, ra, 2270f
                  sra          s2, s2, s8
2260:             slli         t1, s5, 46
                  xori         s5, s7, 291
                  subw         ra, s10, s1
                  slt          s11, t4, t5
                  sra          s5, zero, a1
                  slli         t0, s1, 59
                  c.mv         s3, s1
                  ori          s8, t5, -1285
                  divu         t5, tp, a4
                  div          s6, a3, a6
2270:             srai         zero, s5, 63
                  c.andi       a4, 4
                  divw         sp, t1, t2
                  mulh         s10, t3, a1
                  sraiw        s0, s1, 8
                  c.sub        a3, a1
                  srlw         tp, s3, s3
                  mulw         a7, s10, a1
                  or           t2, t2, a5
                  ori          gp, s0, -1720
                  slti         t6, s10, -813
                  srli         t2, t0, 27
                  slt          t6, a4, s6
                  remu         gp, s7, s7
                  andi         a6, s6, -102
                  slliw        s2, tp, 9
                  mulhsu       s6, s2, s5
                  remuw        s1, s7, s11
                  c.beqz       a4, 2290f
                  sltiu        sp, t6, -485
2290:             blt          tp, s11, 2299f
                  c.slli       sp, 17
                  c.subw       a2, s1
                  c.beqz       a4, 2313f
                  c.andi       s1, -1
                  slliw        t2, t5, 1
                  c.srai       a3, 25
                  c.addw       a2, s0
                  c.addiw      t5, -1
2299:             ori          t1, t4, -1482
                  c.slli       s4, 28
                  c.srli       a2, 15
                  divu         zero, s5, a3
                  or           s2, s1, t4
                  bne          a4, tp, 2320f
                  xori         s0, s11, -346
                  srai         t6, t6, 5
                  beq          a3, a3, 2312f
                  and          a1, a3, a3
                  c.sub        a2, a5
                  c.lui        gp, 30
                  rem          s11, a5, a0
2312:             bgeu         s11, t3, 2328f
2313:             srl          t4, t6, a7
                  lui          s7, 94454
                  and          a0, s8, s1
                  c.add        a4, a3
                  slli         tp, a5, 7
                  srliw        tp, a2, 18
                  c.xor        a2, s0
2320:             remu         a3, t4, s0
                  bge          s8, gp, 2340f
                  mul          a2, s5, s8
                  sra          tp, a4, s3
                  c.srli       a1, 6
                  sll          ra, a5, ra
                  divuw        tp, s1, s10
                  subw         a0, ra, s10
2328:             sltiu        ra, a5, 1205
                  mulhsu       a3, s3, a5
                  srli         t0, s10, 63
                  srliw        t5, a4, 26
                  add          t1, t0, a1
                  mulhsu       tp, s1, t6
                  c.beqz       a1, 2341f
                  c.addiw      t0, 3
                  lui          t6, 226116
                  remuw        t0, s9, s11
                  sraiw        a7, tp, 17
                  slt          a6, s1, t3
2340:             c.addi16sp   sp, 96
2341:             slti         t2, a7, 484
                  addi         s5, zero, -1579
                  srli         s5, s2, 1
                  sltu         s4, t4, t0
                  addw         a6, s2, zero
                  c.addw       a4, a1
                  subw         a3, tp, a1
                  slti         gp, s4, -1923
                  ori          s8, a1, -1249
                  c.nop
                  and          s3, s3, t1
                  c.lui        s3, 16
                  srai         s11, s5, 49
                  remu         t6, tp, a3
                  or           t2, a2, a2
                  c.addi       s1, 12
                  c.lui        s6, 23
                  xori         s7, zero, 2018
                  c.and        s0, s0
                  c.subw       s0, s1
                  xor          s11, t5, t3
                  c.srai       a2, 1
                  remw         zero, s6, sp
                  c.and        a1, a5
                  ori          s0, s0, 1956
                  sraw         t6, sp, s2
                  sub          t5, s2, t2
                  c.add        t2, s5
                  srlw         s11, s11, ra
                  c.andi       a2, 30
                  rem          s8, t0, a7
                  slt          t2, s0, s10
                  srlw         t6, t1, a2
                  c.srli       a1, 11
                  mulh         t4, a5, a0
                  divuw        t4, a7, s9
                  nop
                  bgeu         s0, a4, 2382f
                  c.add        a0, a7
                  c.slli       s1, 14
                  mulh         t4, s4, s0
2382:             or           a7, a5, t5
                  c.subw       s0, s1
                  c.srli       s0, 3
                  srliw        a1, a4, 17
                  c.bnez       a2, 2389f
                  c.bnez       a4, 2398f
                  mul          t1, a2, t2
2389:             blt          a2, t4, 2400f
                  c.addw       a4, a2
                  srlw         s4, a3, a0
                  xor          t5, s5, t4
                  blt          s3, t6, 2412f
                  sra          t0, t0, s0
                  rem          s4, t3, a1
                  c.andi       a1, 7
                  blt          ra, a0, 2406f
2398:             srliw        zero, s1, 4
                  c.addi       a2, 28
2400:             c.bnez       a3, 2403f
                  slti         a6, gp, 580
                  c.addiw      a6, -1
2403:             mulw         zero, s9, s11
                  or           a0, t6, a4
                  blt          a4, t0, 2406f
2406:             c.mv         s0, s6
                  c.addw       s1, a0
                  mulhu        tp, tp, t0
                  remw         t1, s3, a1
                  addiw        s7, t5, -1572
                  slli         s8, s0, 25
2412:             c.addi4spn   a3, sp, 368
                  sltu         a0, a3, a1
                  addiw        t0, s11, -798
                  mulh         s3, s1, s5
                  addi         s4, a0, -340
                  mulhsu       a2, t3, ra
                  addiw        s2, sp, -942
                  mul          s0, a0, s1
                  srliw        a7, a6, 27
                  sltiu        a3, s11, 358
                  addw         a7, a1, a5
                  rem          gp, s8, s3
                  beq          s11, t3, 2441f
                  add          a6, s11, s8
                  c.and        a4, a4
                  sllw         s1, s11, s7
                  c.bnez       a3, 2447f
                  addi         a2, t6, -750
                  c.addi       t5, -1
                  divu         a1, zero, s10
                  sraw         a4, s5, s1
                  sraw         tp, s1, a2
                  srli         t6, zero, 26
                  c.nop
                  c.mv         s1, t2
                  div          s11, s4, s3
                  divuw        a0, gp, a3
                  xori         a7, a5, -1435
                  bne          s2, sp, 2442f
2441:             addi         s1, s6, -1572
2442:             c.subw       a4, a3
                  remw         sp, s11, t3
                  auipc        s3, 6961
                  c.nop
                  c.lui        a2, 3
2447:             c.xor        a0, a1
                  c.slli       s2, 27
                  sra          a4, t0, tp
                  c.addi       s7, 28
                  c.sub        s0, s1
                  c.sub        a4, a5
                  divuw        s0, s9, s11
                  addiw        a3, t2, 36
                  remw         sp, a1, a5
                  auipc        s7, 704156
                  c.srli       a2, 18
                  c.nop
                  c.nop
                  slliw        s11, s1, 3
                  xor          a6, a7, t2
                  rem          s0, t5, t4
                  c.andi       a4, -1
                  ori          s0, s1, -1795
                  srliw        s7, a0, 27
                  bne          ra, zero, 2482f
                  remu         a3, a5, s2
                  c.add        s6, s5
                  ori          a1, zero, 1969
                  rem          s7, s2, a3
                  beq          t0, a5, 2476f
                  sllw         ra, s0, s1
                  c.subw       a4, a3
                  srlw         gp, s10, s8
                  c.addiw      tp, 19
2476:             slt          s6, a7, sp
                  slliw        t1, s3, 25
                  c.subw       s0, s0
                  sltiu        tp, t4, -614
                  andi         t0, t1, -155
                  c.subw       a1, a0
2482:             ori          s8, s7, 714
                  beq          ra, s8, 2501f
                  sra          ra, a0, s6
                  c.slli       s7, 17
                  c.addw       a2, a3
                  c.addi       s8, -1
                  beq          tp, sp, 2501f
                  sltu         t6, s4, gp
                  c.addiw      sp, -1
                  auipc        t6, 275110
                  slt          a0, s2, t0
                  c.addw       a2, a5
                  divu         s1, t2, a5
                  xor          a4, ra, a4
                  c.li         t1, 16
                  srl          a0, a2, t6
                  srlw         s10, s8, t5
                  slliw        t0, a5, 24
                  c.lui        t0, 10
2501:             add          a0, a7, ra
                  subw         a4, s0, s3
                  remu         t0, t2, a7
                  c.nop
                  c.addi16sp   sp, -16
                  slliw        a6, s4, 7
                  divu         s1, a5, s6
                  c.addiw      s8, 18
                  c.addi       sp, 29
                  c.beqz       a4, 2526f
                  c.addi16sp   sp, 192
                  c.or         a4, s1
                  subw         s11, t1, s10
                  sltiu        s10, s3, 500
                  slliw        a4, sp, 16
                  sllw         a2, ra, a1
                  srl          a3, s8, a6
                  c.subw       s1, a0
                  c.srli       a3, 28
                  srai         t5, t1, 24
                  sllw         s10, a1, s2
                  sltu         t0, gp, a0
                  c.beqz       s0, 2539f
                  divu         s4, a6, s8
                  c.and        a0, s1
2526:             add          a3, t5, s10
                  c.srai       a1, 4
                  srlw         s8, a7, t6
                  bgeu         t1, ra, 2542f
                  xori         t1, t1, -1561
                  mulhsu       t2, gp, a3
                  sra          a0, t5, t4
                  slt          s11, ra, s5
                  c.sub        a3, a4
                  srlw         s7, s6, t5
                  slti         t5, s3, -1596
                  c.sub        a2, a4
                  c.addi       sp, 13
2539:             mulh         gp, t4, s6
                  c.addw       s1, a0
                  sllw         a4, t3, s1
2542:             c.slli       sp, 30
                  sraiw        s8, a4, 15
                  slliw        t5, s11, 16
                  sltu         ra, gp, s6
                  addiw        s2, t1, 912
                  remuw        s0, t2, s1
                  remuw        t5, t1, s3
                  c.addiw      a7, -1
                  sraiw        zero, t4, 28
                  andi         tp, s4, 760
                  c.srai       a0, 3
                  sltu         a2, t6, s2
                  srl          s5, t4, s7
                  divu         s4, s3, t0
                  c.addw       s0, a2
                  andi         s3, a2, 669
                  c.addi16sp   sp, 496
                  sltiu        s4, a4, -1445
                  addiw        a0, a4, -1372
                  slliw        s6, t3, 6
                  lui          a2, 648719
                  c.add        ra, t0
                  bne          t1, a1, 2581f
                  sllw         zero, ra, tp
                  bltu         a6, s7, 2570f
                  c.and        a0, s1
                  c.subw       s0, a3
                  and          s3, s4, zero
2570:             c.mv         s7, s5
                  beq          s11, ra, 2586f
                  bge          a2, a5, 2585f
                  c.lui        a1, 2
                  mul          ra, gp, ra
                  c.addi       t4, -1
                  c.srli       a3, 7
                  c.andi       s1, -1
                  divw         a2, ra, t6
                  bltu         t1, a0, 2592f
                  div          zero, s1, s2
2581:             srl          a7, t5, ra
                  slli         s8, s7, 44
                  sraiw        ra, a2, 23
                  remu         a7, a3, t0
2585:             lui          a1, 859348
2586:             c.li         ra, -1
                  xor          t2, t6, a0
                  c.subw       a4, a3
                  bltu         a2, a1, 2601f
                  c.add        t4, s1
                  c.sub        s0, a0
2592:             c.add        t5, s1
                  sltu         a6, s7, s7
                  c.slli       a7, 28
                  sra          ra, zero, s9
                  c.sub        a1, a5
                  srli         a6, a7, 63
                  mulw         s11, t6, a0
                  and          t0, t4, ra
                  addi         a3, zero, 6 #init loop 0 counter
                  slti         s2, s5, -321
                  addi         zero, zero, 0 #init loop 0 limit
                  c.or         a2, a4
sub_2_60_0_t:     remu         s6, zero, a4
                  addi         a3, a3, -6 #update loop 0 counter
                  c.addiw      a0, 11
                  subw         s10, t0, s7
                  subw         s7, tp, s1
                  sllw         t6, s11, t4
                  c.beqz       a3, sub_2_60_0_t #branch for loop 0
                  c.li         s2, -1
                  div          s2, a4, sp
2601:             div          t0, t3, s10
                  c.and        a1, a2
                  c.li         s2, 16
                  c.addiw      t1, 26
                  c.slli       t1, 21
                  mulw         s1, s3, a4
                  bgeu         s6, t2, 2619f
                  or           zero, s3, a3
                  bne          a2, s4, 2629f
                  c.srai       a1, 12
                  c.xor        a0, a3
                  slli         s3, a6, 26
                  bltu         tp, s4, 2617f
                  or           s6, ra, t6
                  sub          a4, s9, t3
                  srlw         t5, t2, t1
2617:             beq          gp, s7, 2622f
                  c.beqz       s1, 2636f
2619:             mulhsu       s6, s0, tp
                  addi         s5, a7, -454
                  c.li         a3, 1
                  la           s3, region_1+371 #start load_store_instr_stream_3
                  la           t6, region_1+278 #start load_store_instr_stream_2
                  sw           s1, -242(t6)
                  la           s6, region_1+1068 #start load_store_instr_stream_1
                  lh           a4, 383(s3)
                  la           s4, region_1+1069 #start load_store_instr_stream_0
                  lb           t5, -33(s6)
                  lbu          s11, 18(s4)
                  lb           zero, 1471(s3)
                  lbu          gp, 112(t6)
                  lbu          a6, 221(t6)
                  sb           ra, -4(s4)
                  lhu          a7, -191(s3)
                  lbu          a6, 192(t6)
                  lb           a6, 54(s4)
                  lh           s7, 661(s3)
                  sb           t0, 60(s4)
                  lbu          sp, 144(s6)
                  lb           s7, -6(s4)
                  lb           t5, 255(t6)
                  lb           s11, 1411(s3)
                  sw           ra, 228(s6)
                  sb           s2, 93(t6)
                  sb           s3, -6(s4)
                  lbu          s0, 57(s4)
                  lb           s10, 23(t6)
                  lb           s1, -94(s6)
                  lbu          a4, 181(t6)
                  sh           a1, 208(t6)
                  sb           t2, 223(s6)
                  lb           s0, 8(s4)
                  lb           s0, 85(s6)
                  lb           s5, -38(t6) #end load_store_instr_stream_2
                  lh           a4, 1539(s3)
                  sb           s11, 288(s3) #end load_store_instr_stream_3
                  sb           a0, -40(s4)
                  lbu          a2, 137(s6) #end load_store_instr_stream_1
                  lw           a6, -45(s4) #end load_store_instr_stream_0
2622:             c.slli       s1, 12
                  xor          a3, t2, gp
                  addiw        t5, s7, 1446
                  bne          t1, t5, 2641f
                  c.nop
                  c.xor        a2, a3
                  divu         a2, t2, t5
2629:             c.addi4spn   s1, sp, 192
                  sltu         t4, a4, s6
                  srl          ra, zero, ra
                  srai         zero, s10, 59
                  c.bnez       a0, 2652f
                  remu         zero, tp, a7
                  c.lui        a3, 5
2636:             addi         t1, a7, 1025
                  bgeu         s4, t2, 2652f
                  c.addi16sp   sp, -16
                  c.bnez       s0, 2658f
                  srliw        s8, a4, 13
2641:             c.addi16sp   sp, 112
                  addi         tp, s11, 550
                  srli         s7, a1, 11
                  bge          tp, sp, 2655f
                  srli         s8, a4, 47
                  beq          a6, t4, 2659f
                  lui          a2, 1040657
                  c.andi       a1, 12
                  c.subw       s0, s1
                  c.srai       a4, 14
                  addw         a7, a6, a4
2652:             srliw        a6, zero, 7
                  mulh         sp, a7, a2
                  c.srai       a0, 30
2655:             sraw         s3, tp, t5
                  srl          a0, s0, t6
                  mulhsu       t2, sp, s8
2658:             ori          a2, a6, 1611
2659:             bltu         t6, tp, 2672f
                  sraiw        s5, s1, 22
                  div          a6, a6, s4
                  srlw         ra, s5, s1
                  srlw         t4, s8, a7
                  div          a7, t4, t5
                  divuw        t1, a7, a6
                  c.li         t6, 27
                  remw         t4, a4, t3
                  c.nop
                  mulh         s4, t2, a4
                  c.or         a3, a1
                  sltiu        s2, a3, -793
2672:             c.nop
                  srai         a4, ra, 37
                  blt          s7, t4, 2676f
                  and          t5, t3, s4
2676:             divuw        t0, s6, a7
                  andi         s7, t6, 607
                  lui          a0, 632455
                  sra          a0, t6, gp
                  c.andi       a0, -1
                  srlw         s5, s5, s6
                  slt          s5, t4, t3
                  c.li         gp, -1
                  div          t1, s0, t5
                  srl          a1, tp, s7
                  slt          t1, t0, s4
                  remu         s8, s10, t4
                  srai         s11, t5, 4
                  slti         t5, a2, 1724
                  or           sp, s0, s1
                  bltu         t2, s3, 2692f
2692:             addi         s2, t6, 1995
                  bgeu         a2, ra, 2709f
                  c.addi4spn   s0, sp, 160
                  c.slli       s4, 26
                  slli         zero, s5, 45
                  remu         s8, zero, s3
                  addiw        s1, s11, 908
                  mulhu        ra, a5, t6
                  c.beqz       s1, 2711f
                  or           tp, a2, a6
                  mulh         s4, t3, s9
                  auipc        t6, 191818
                  srlw         t0, t0, t1
                  c.add        t4, t3
                  c.addw       a3, a1
                  srai         ra, t4, 58
                  c.or         a3, a5
2709:             srli         t0, a4, 50
                  sra          s5, s7, t4
2711:             c.srai       a1, 24
                  andi         a0, gp, -289
                  auipc        s4, 879952
                  addw         a0, s2, tp
                  mulhsu       s6, s2, s2
                  ori          t2, t6, -1378
                  c.lui        s11, 16
                  addw         t0, t6, a5
                  bgeu         ra, s11, 2732f
                  divuw        a6, s10, t1
                  mulh         tp, s5, t0
                  sra          a7, s0, s2
                  srliw        a3, s6, 9
                  sltiu        a7, a1, 625
                  la           t1, region_1+1128 #start riscv_hazard_instr_stream_7
                  c.addw       a4, a4
                  sw           s2, 12(t1)
                  lb           tp, -9(t1)
                  c.srli       a4, 20
                  divu         t5, tp, a6
                  c.srai       a4, 14
                  lb           t5, -1(t1)
                  divw         a4, tp, s2
                  mulh         t5, s4, a4
                  lb           tp, -1(t1)
                  c.sub        a4, a4
                  addiw        a6, tp, 810
                  lw           tp, -8(t1)
                  lbu          a6, -15(t1)
                  lh           t5, 8(t1)
                  c.mv         a4, s2
                  lb           s2, -9(t1)
                  c.andi       a4, -1
                  lb           a4, 1(t1)
                  sw           a6, -16(t1)
                  lh           s2, -10(t1)
                  slliw        t5, a6, 12
                  sll          s2, t5, t5
                  c.addw       a4, a4
                  ld           t5, -16(t1)
                  sh           a6, -6(t1)
                  sh           tp, 6(t1)
                  lhu          s4, 12(t1)
                  c.subw       a4, a4
                  sltu         s4, t5, a6
                  nop
                  lb           s2, 16(t1)
                  sb           a6, 14(t1)
                  or           t5, t5, tp
                  sltiu        s2, s4, -1411
                  sraw         a6, s4, a4
                  c.andi       a4, 13
                  divw         s4, t5, tp
                  srliw        a6, a4, 14
                  lwu          t5, -16(t1)
                  lb           s4, 7(t1)
                  lw           tp, 0(t1)
                  lb           s2, -16(t1)
                  lb           t5, 1(t1)
                  c.sub        a4, a4
                  lhu          s2, 2(t1)
                  rem          a6, a6, tp
                  sb           a6, 3(t1) #end riscv_hazard_instr_stream_7
                  add          s3, s2, t6
                  sltiu        s7, s3, -1918
                  slt          a6, s4, a4
                  c.li         gp, -1
                  slli         zero, s10, 1
                  c.mv         s0, sp
                  sra          s4, zero, s4
2732:             and          zero, a4, s3
                  or           s2, s3, s0
                  divw         t1, t1, tp
                  c.or         a1, a0
                  and          t6, a5, s8
                  mul          s0, gp, t4
                  c.slli       s5, 7
                  sltu         a0, t2, a1
                  lui          t2, 50425
                  or           s7, s0, s0
                  rem          gp, s0, a2
                  remw         t2, s2, a4
                  c.addi4spn   a1, sp, 992
                  c.lui        a6, 14
                  c.addi4spn   a2, sp, 160
                  addiw        a3, s5, -1581
                  c.subw       s1, a2
                  bne          s3, tp, 2768f
                  xor          a1, sp, t2
                  sra          t4, s10, t1
                  rem          s6, a0, tp
                  c.add        a1, ra
                  c.addw       a4, s1
                  slli         s8, a2, 23
                  c.or         s1, a4
                  beq          t2, s8, 2773f
                  subw         s3, s2, sp
                  beq          s1, t0, 2771f
                  c.srli       a0, 29
                  c.andi       a2, -1
                  slliw        ra, s6, 0
                  c.addi       gp, 3
                  sllw         a7, s10, a3
                  c.slli       t1, 13
                  c.addi       a1, -1
                  slli         a3, s6, 58
2768:             subw         s10, t2, tp
                  srlw         a1, s3, t3
                  c.bnez       a2, 2782f
2771:             bgeu         s10, s10, 2778f
                  c.add        s8, a5
2773:             lui          a2, 455937
                  c.li         gp, -1
                  srli         s3, t5, 27
                  c.bnez       a3, 2779f
                  addi         a1, a5, 662
2778:             c.xor        s0, a3
2779:             bne          a3, gp, 2799f
                  remuw        zero, t0, gp
                  slt          ra, a5, a1
2782:             srl          a3, a3, s0
                  slt          ra, a7, a7
                  mulhu        a6, a5, t1
                  srl          ra, a0, t6
                  sltiu        s8, t1, 196
                  c.sub        a2, s0
                  sllw         a3, s9, s0
                  subw         a6, s0, s1
                  sllw         a7, t0, s11
                  c.bnez       a1, 2796f
                  slliw        ra, s6, 9
                  srlw         a6, s6, s8
                  bne          a6, a4, 2811f
                  xori         a4, a1, 386
2796:             srli         tp, a6, 0
                  mulhu        a0, s0, a2
                  slti         t6, s8, 375
2799:             subw         s0, s9, a7
                  bge          a0, t5, 2809f
                  c.and        a0, a5
                  c.beqz       a2, 2819f
                  sll          sp, a0, s0
                  c.slli       ra, 25
                  nop
                  c.addiw      t5, -1
                  and          t6, a0, s0
                  bltu         s10, t3, 2824f
2809:             remu         t0, s7, a2
                  remw         s1, a4, s4
2811:             c.lui        t6, 17
                  subw         tp, t4, a5
                  srl          a7, t3, t5
                  mulhsu       a2, a1, s10
                  sllw         a7, t2, s1
                  c.addi       sp, -1
                  bltu         s4, s11, 2820f
                  auipc        s2, 960625
2819:             addiw        s5, t4, 1403
2820:             sll          tp, t3, a4
                  c.srai       a0, 13
                  slt          t4, t5, a4
                  c.or         a3, a4
2824:             ori          s11, a3, 537
                  remu         ra, ra, t0
                  c.bnez       s1, 2839f
                  c.addiw      t1, -1
                  xor          a7, s10, s2
                  ori          t5, t5, 1388
                  bltu         s10, t1, 2834f
                  divu         s10, tp, s3
                  divu         s11, zero, s1
                  addw         a6, t3, s3
2834:             slli         sp, t6, 47
                  slliw        s2, s8, 4
                  c.mv         t1, t2
                  c.srai       a3, 4
                  addi         s10, t3, 264
2839:             c.mv         a7, s6
                  div          a3, s3, tp
                  bge          t4, s6, 2845f
                  c.srli       a4, 25
                  c.srai       a3, 2
                  mulh         gp, a1, t0
2845:             srlw         a2, s0, s9
                  srlw         zero, s2, s9
                  and          s1, a4, a0
                  divw         s11, s9, t2
                  srl          a3, a7, s1
                  c.or         a1, a4
                  bge          s5, s7, 2855f
                  c.addi       s11, -1
                  remw         t5, a7, s8
                  c.nop
2855:             c.beqz       a1, 2874f
                  c.srai       a1, 31
                  beq          sp, a3, 2864f
                  mulh         s1, ra, gp
                  c.slli       t5, 8
                  mulhsu       t5, ra, a2
                  slli         sp, gp, 22
                  c.li         s11, -1
                  sltu         a0, t5, a3
2864:             sub          t4, a0, a0
                  c.subw       a4, a5
                  subw         t4, s6, s7
                  slt          t0, s7, t2
                  c.or         a1, a3
                  sllw         a6, t1, t5
                  bgeu         s10, s1, 2883f
                  remu         s5, tp, t3
                  ori          t2, t1, 995
                  mulhu        s11, a5, a7
2874:             mulhsu       t2, t4, tp
                  c.nop
                  sll          a0, s1, zero
                  rem          s4, s4, a0
                  add          s1, a6, t4
                  addiw        t1, a0, -462
                  mulhsu       s8, t6, s5
                  lui          a0, 619216
                  c.mv         t0, s0
2883:             slti         s3, s6, 1812
                  sltu         a2, t4, t5
                  addi         a3, a0, 328
                  c.add        t4, t3
                  c.sub        s0, a5
                  c.addw       s1, a5
                  slliw        a0, s11, 5
                  bge          s8, a4, 2895f
                  divuw        a4, a3, sp
                  slli         s3, s8, 41
                  sra          t6, s2, a0
                  lui          sp, 100671
2895:             bltu         s6, tp, 2914f
                  addw         t2, tp, a5
                  slliw        s6, t6, 3
                  addi         s2, a5, -284
                  c.addi       s1, 3
                  bge          a1, zero, 2916f
                  divw         s10, t2, a2
                  srlw         t2, s6, s7
                  c.add        sp, t6
                  srl          s7, t3, s4
                  slli         s7, s5, 37
                  rem          ra, s0, s3
                  sraw         s2, s10, a5
                  c.lui        s3, 7
                  divw         ra, s9, a4
                  addiw        tp, a2, 1131
                  c.slli       a6, 15
                  remuw        s7, s1, s3
                  c.addi       a0, -1
2914:             sraw         s4, t1, t6
                  nop
2916:             c.addi4spn   a0, sp, 32
                  c.xor        s0, s0
                  slt          sp, ra, s6
                  c.beqz       a3, 2931f
                  slliw        s6, s7, 11
                  ori          s10, s9, -191
                  xori         a6, s1, -5
                  c.andi       s1, -1
                  addi         t4, a3, 1268
                  sll          t2, t1, t4
                  c.add        s2, s3
                  mulhsu       sp, t1, s0
                  c.addi16sp   sp, 32
                  xor          t1, t4, t6
                  c.sub        s1, a5
2931:             sra          s11, a6, a7
                  lui          a6, 862777
                  mulh         zero, a3, s2
                  sraw         ra, s5, a3
                  lui          a4, 954413
                  mulw         t6, s10, s4
                  sltiu        s1, a3, 812
                  sraw         a6, t4, zero
                  bgeu         a1, s8, 2950f
                  c.addi16sp   sp, -16
                  c.sub        a1, s0
                  srliw        s8, s6, 16
                  c.srai       a4, 27
                  c.or         a3, a5
                  addi         s0, zero, -1233
                  c.addi       a1, -1
                  srlw         t4, a4, s7
                  blt          s7, s4, 2959f
                  sub          s1, a4, t5
2950:             sub          s4, tp, s3
                  xor          s8, a6, a3
                  remuw        s3, s1, t0
                  mul          t0, s3, a1
                  and          t1, s5, s10
                  add          s0, tp, s6
                  c.or         a4, a1
                  mulhsu       a6, s4, s2
                  addw         sp, t6, a0
2959:             bne          t0, s1, 2960f
2960:             mulhu        s2, s4, a5
                  ori          s5, s8, 669
                  c.add        a0, s7
                  nop
                  slt          s2, a2, t0
                  remuw        ra, a7, a2
                  c.mv         gp, s1
                  nop
                  c.srli       a0, 4
                  slli         s2, sp, 61
                  srl          t0, t3, gp
                  c.addw       a4, a4
                  c.bnez       a4, 2988f
                  sllw         s1, t6, t4
                  c.li         s7, -1
                  c.slli       a2, 30
                  xori         t1, s2, -388
                  c.andi       s0, 24
                  bne          s0, t5, 2981f
                  c.andi       a3, -1
                  bge          s9, s5, 2983f
2981:             c.add        t6, t6
                  addw         a0, zero, t3
2983:             remw         s8, a4, a3
                  c.bnez       a3, 3001f
                  c.addi       a7, 18
                  c.or         a2, a3
                  c.subw       a2, a0
2988:             mulh         t6, t5, a4
                  c.nop
                  c.nop
                  sub          s4, s1, s7
                  bgeu         t0, t0, 3011f
                  c.mv         s2, s8
                  sraw         t0, s0, s0
                  blt          s10, s9, 3013f
                  bge          a0, t1, 3011f
                  sub          s7, a5, s5
                  c.addw       s1, a2
                  addiw        t0, ra, 429
                  sraw         tp, a4, s11
3001:             bltu         a5, t1, 3013f
                  c.srli       s0, 29
                  addw         s11, s5, a6
                  divw         a4, gp, s2
                  add          ra, t5, tp
                  c.add        ra, tp
                  sraw         a0, a3, s0
                  c.mv         s6, t2
                  sllw         t0, t5, sp
                  srliw        t4, s5, 2
3011:             c.lui        ra, 24
                  c.sub        s1, s0
3013:             divuw        a1, s11, s4
                  beq          s2, s11, 3027f
                  divu         s10, t4, a4
                  mulhu        ra, gp, a4
                  xori         a1, s5, 518
                  c.slli       t0, 10
                  and          zero, t4, s6
                  xor          s1, a6, t0
                  slti         sp, s1, -203
                  c.li         sp, -1
                  xori         s1, t4, -548
                  mul          zero, ra, t5
                  c.and        a2, a1
                  mulh         s10, t2, s8
3027:             c.mv         a2, t4
                  lui          a2, 912941
                  and          t2, a0, t0
                  srl          a2, zero, a7
                  slti         a7, t6, 1874
                  auipc        a3, 269530
                  c.xor        s0, a2
                  auipc        s10, 21626
                  c.mv         a0, s11
                  sll          sp, t6, gp
                  c.addiw      s7, -1
                  bne          s0, a0, 3058f
                  xor          a0, s1, t1
                  c.or         s1, a4
                  sltiu        t0, a3, 1395
                  srli         zero, s5, 6
                  remuw        a6, gp, t4
                  bne          t3, t3, 3046f
                  mulh         tp, a4, t2
3046:             slti         a6, t2, 721
                  blt          s6, s9, 3060f
                  sll          gp, t5, t6
                  c.nop
                  add          gp, s7, a0
                  remu         t1, s9, s11
                  ori          a6, tp, 1760
                  c.srli       a4, 17
                  mulh         s6, ra, s2
                  subw         a4, t4, s0
                  divuw        s8, s4, zero
                  mul          a2, s3, t0
3058:             mulw         s6, t2, s1
                  bgeu         a4, t6, 3076f
3060:             rem          gp, a5, a7
                  mul          s1, ra, s10
                  xor          zero, s7, t5
                  c.addi       a0, -1
                  c.nop
                  c.and        s0, a3
                  sra          a1, s3, s0
                  c.subw       a4, s0
                  addi         a0, zero, 3 #init loop 0 counter
                  div          s5, t6, t6
                  addi         a1, zero, 7 #init loop 0 limit
sub_2_62_0_t:     and          a4, s10, s2
                  addi         a0, a0, 3 #update loop 0 counter
                  c.slli       s11, 29
                  addi         s5, s11, -479
                  sllw         a4, t3, a7
                  blt          a0, a1, sub_2_62_0_t #branch for loop 0
                  sltu         s8, s7, a1
                  and          t1, s3, t1
                  andi         a3, t4, 1981
                  blt          s6, a5, 3075f
                  mulhu        s1, t1, s5
                  c.addw       a1, a4
                  srlw         s0, t1, a2
                  c.and        a2, a5
3075:             c.addi       s4, -1
3076:             c.and        a1, a0
                  slli         s4, s2, 37
                  slliw        sp, s10, 28
                  bge          zero, s10, 3088f
                  c.beqz       a3, 3096f
                  and          s10, s2, gp
                  sraw         t1, t0, a2
                  rem          s1, t6, zero
                  blt          t2, s9, 3097f
                  div          gp, t1, s7
                  c.addi       tp, -1
                  nop
3088:             c.srli       s0, 10
                  slti         s0, t2, 795
                  c.beqz       a2, 3106f
                  nop
                  mulw         sp, a6, s11
                  remu         a2, t5, s2
                  subw         t2, s6, ra
                  c.srai       a0, 27
3096:             srlw         s4, s7, s4
                  la           sp, region_1+529 #start riscv_load_store_rand_instr_stream_3
                  sraw         t0, t1, a3
                  lbu          s6, 68(sp)
                  lui          zero, 806312
                  mul          s5, zero, a4
                  lbu          tp, 198(sp)
                  c.srai       a2, 4
                  lhu          s5, 113(sp)
                  c.add        t5, s10
                  remw         a1, s11, s8
                  sltiu        s1, s9, -1150
                  c.nop
                  c.slli       s4, 2
                  lb           zero, 12(sp)
                  sd           s6, 255(sp)
                  sub          a4, s8, s0
                  lb           ra, 54(sp)
                  ori          s8, a7, 500
                  rem          t1, s1, a1
                  divw         a2, zero, gp
                  mulh         tp, s3, a6
                  addi         s7, s8, 1081
                  mulhu        t5, t1, a1
                  c.and        a1, a0
                  sb           tp, 148(sp)
                  lb           s7, -58(sp)
                  sw           a7, -189(sp)
                  lw           a7, -9(sp) #end riscv_load_store_rand_instr_stream_3
3097:             c.addi16sp   sp, -16
                  subw         tp, t5, a5
                  c.srli       a3, 17
                  lui          sp, 343791
                  sraiw        t1, t2, 1
                  divu         t0, zero, ra
                  c.or         a0, a0
                  auipc        t4, 290502
                  c.lui        t6, 18
3106:             divw         s2, s10, t0
                  srlw         ra, tp, a0
                  c.add        s10, a7
                  c.beqz       a3, 3114f
                  c.bnez       a2, 3126f
                  mul          s4, sp, a1
                  mulh         s0, a0, a1
                  remuw        sp, t5, t2
3114:             c.mv         t2, s10
                  c.nop
                  sltiu        t2, zero, -647
                  c.bnez       a4, 3127f
                  andi         t5, s9, 1028
                  c.xor        a4, a1
                  c.sub        a1, s0
                  sll          s5, t0, t4
                  c.addi4spn   a3, sp, 32
                  c.subw       a4, a4
                  ori          s3, a6, 95
                  srli         tp, zero, 58
3126:             andi         s8, s1, -760
3127:             xori         s8, ra, -1559
                  srli         s11, a4, 13
                  auipc        s7, 620100
                  c.addi16sp   sp, 160
                  c.addw       a1, a0
                  ld           s8, 8(s9)
                  addw         t4, sp, t5
                  srl          t0, s2, s4
                  addi         s9, s9, 56
                  c.subw       a1, a1
5523:             addi x12, x24, 0
5523:             jalr x12, x12, 0
sub_3:            c.addiw      tp, -1
                  addi         s9, s9, -104
                  sd           s8, 8(s9)
                  sraiw        s5, a5, 4
                  and          a2, s5, a4
                  la           s4, region_1+679 #start riscv_load_store_hazard_instr_stream_2
                  lh           s0, -5(s4)
                  sb           t0, -5(s4)
                  lb           s3, 11(s4)
                  c.srai       s1, 2
                  sh           t5, 11(s4)
                  lbu          s7, 11(s4)
                  sb           a4, 11(s4)
                  srai         t5, a5, 7
                  lhu          s3, 11(s4)
                  c.andi       s1, -1
                  xori         a2, ra, -855
                  sh           zero, 11(s4)
                  lbu          s3, 11(s4)
                  sub          a2, a7, a3
                  sb           a5, -14(s4)
                  lbu          s0, -14(s4)
                  sb           a0, 10(s4)
                  lb           s3, 10(s4)
                  lbu          a2, -9(s4)
                  sh           a3, -9(s4) #end riscv_load_store_hazard_instr_stream_2
                  la           a0, region_1+1258 #start riscv_load_store_rand_instr_stream_2
                  lbu          a3, 5(a0)
                  sb           s5, -14(a0)
                  sb           s4, 15(a0)
                  rem          s7, t0, ra
                  lbu          s1, 9(a0)
                  lbu          gp, -2(a0)
                  lb           t0, -7(a0)
                  nop
                  subw         a4, gp, a2
                  c.subw       s0, s1
                  lb           s8, -5(a0)
                  addw         t2, a0, s8
                  subw         t6, t4, s3
                  sw           s9, 10(a0)
                  lb           s0, 6(a0)
                  lbu          a6, 11(a0)
                  sb           a1, 5(a0)
                  mulh         t6, a1, a7
                  slliw        gp, zero, 20
                  lbu          a7, -2(a0)
                  lhu          s0, 0(a0)
                  c.xor        a3, s1
                  lbu          t0, -14(a0)
                  sw           s3, 6(a0)
                  lbu          sp, 0(a0)
                  and          a1, t3, s6
                  c.srai       s1, 22
                  lbu          a6, -13(a0) #end riscv_load_store_rand_instr_stream_2
sub_3_9:          jal          s8, 9f
0:                jal          ra, 21f
1:                jal          ra, 13f
2:                c.j          3f
3:                jal          ra, 1b
4:                jal          ra, 14f
5:                jal          ra, 17f
6:                c.j          22f
7:                jal          ra, 5b
8:                c.j          10f
9:                c.j          8b
10:               c.j          15f
11:               c.j          2b
12:               jal          t1, 6b
13:               c.j          23f
14:               c.j          0b
15:               jal          ra, 16f
16:               jal          t1, 18f
17:               c.j          4b
18:               c.j          20f
19:               jal          t1, 12b
20:               c.j          7b
21:               c.j          19b
22:               jal          ra, 11b
23:               mulhu        a7, a6, s1
                  la           s4, region_1+713 #start load_store_instr_stream_0
                  la           s2, region_1+4 #start load_store_instr_stream_1
                  lh           t1, -161(s4)
                  la           s0, region_1+959 #start load_store_instr_stream_2
                  lbu          gp, 1(s2)
                  lb           zero, -38(s0)
                  sb           t6, -2(s2)
                  sb           t1, -1(s2)
                  lh           a1, 87(s4)
                  lh           s7, 31(s0)
                  lhu          s7, 16(s2)
                  sb           s0, 12(s0)
                  sb           zero, 9(s2)
                  lbu          zero, -64(s4)
                  lb           s5, 1(s2)
                  lbu          a6, -47(s0)
                  lbu          s11, -58(s0) #end load_store_instr_stream_2
                  lbu          t2, -12(s4)
                  lh           a4, 10(s2) #end load_store_instr_stream_1
                  sh           zero, 65(s4) #end load_store_instr_stream_0
                  la           a3, amo_0+32 #start riscv_amo_instr_stream_2
                  la           a0, amo_0+48
                  la           t5, amo_0+24
                  la           gp, amo_0+8
                  amominu.d     s5, a0, (a3)
                  slliw        t1, a5, 27
                  amomin.d      a1, t0, (gp)
                  sra          s6, ra, t1
                  or           s4, s7, zero
                  amoand.w.aq   zero, t2, (a3)
                  amominu.w     tp, s6, (a3) #end riscv_amo_instr_stream_2
sub_3_10:         jal          s8, 16f
0:                c.j          17f
1:                c.j          22f
2:                jal          ra, 19f
3:                c.j          18f
4:                c.j          0b
5:                c.j          10f
6:                jal          ra, 11f
7:                c.j          23f
8:                jal          ra, 1b
9:                jal          ra, 14f
10:               c.j          9b
11:               c.j          3b
12:               jal          ra, 15f
13:               jal          a2, 12b
14:               c.j          8b
15:               jal          t4, 6b
16:               c.j          21f
17:               c.j          13b
18:               c.j          20f
19:               c.j          7b
20:               c.j          5b
21:               c.j          4b
22:               jal          t4, 2b
23:               addi         t4, t3, 1696
                  la           sp, region_0+956 #start riscv_hazard_instr_stream_0
                  lbu          s3, -24(sp)
                  c.lwsp       s1, 12(sp)
                  lui          a4, 301465
                  lb           a6, -54(sp)
                  sb           s1, -6(sp)
                  sh           s3, -18(sp)
                  andi         a6, s3, -1975
                  lui          s10, 802574
                  c.andi       a4, 31
                  sh           s10, 14(sp)
                  lbu          s3, 6(sp)
                  lbu          s1, 61(sp)
                  sb           s1, -1(sp)
                  mulhsu       a6, s1, s10
                  remw         s10, s3, a4
                  ori          s3, s1, -1872
                  lbu          a4, -37(sp)
                  c.srai       s1, 31
                  sll          s1, s1, s1
                  subw         s3, s10, a4
                  auipc        a6, 572958
                  sb           s2, 47(sp)
                  c.srai       s1, 23
                  lb           a4, -23(sp)
                  add          s2, s3, s10
                  lb           s3, -18(sp)
                  sub          s3, s1, a4
                  sra          a6, a4, s10
                  sb           s3, -21(sp)
                  srai         a6, a6, 57
                  divw         s10, s10, s2
                  lb           s10, -19(sp)
                  c.addw       s1, s1
                  srli         a4, s1, 38
                  addi         s1, s2, -1736
                  c.lwsp       a6, 8(sp)
                  sltu         s1, s2, s2
                  lbu          a4, 38(sp) #end riscv_hazard_instr_stream_0
                  addi         a1, zero, 0 #init loop 0 counter
                  add          t0, a5, s5
                  mul          s10, a2, a3
                  c.addi4spn   s1, sp, 432
                  and          a4, s5, t6
                  c.subw       a2, a4
                  addi         a6, zero, 8 #init loop 0 limit
                  addiw        s2, t5, 175
                  c.nop
sub_3_19_0_t:     divu         s5, tp, t6
                  auipc        s7, 711639
                  addi         a1, a1, 4 #update loop 0 counter
                  rem          s5, a3, zero
                  remw         ra, t1, s8
                  bne          a1, a6, sub_3_19_0_t #branch for loop 0
                  srl          t2, t5, s3
                  la           s2, amo_0+56 #start riscv_lr_sc_instr_stream_2
                  andi         s10, t0, 862
                  lr.d          s4, (s2)
                  sraiw        s4, s1, 22
                  andi         t0, a7, -1420
                  sc.d.rl       t6, s1, (s2) #end riscv_lr_sc_instr_stream_2
                  la           a7, region_1+104 #start riscv_load_store_rand_instr_stream_3
                  mul          s11, t0, t1
                  sb           t2, 132(a7)
                  sb           gp, -70(a7)
                  c.addi16sp   sp, -16
                  lbu          s10, 163(a7)
                  sra          a1, s10, s4
                  c.li         s2, -1
                  c.or         a0, a3
                  lhu          a3, 82(a7)
                  lbu          s2, 105(a7)
                  srliw        t2, a4, 8
                  mulh         s1, s8, s8
                  lb           s11, 229(a7)
                  sb           ra, 165(a7)
                  lb           s3, -38(a7)
                  lb           s7, 141(a7)
                  remu         t1, t3, t1
                  lbu          s11, 210(a7)
                  srai         zero, zero, 57
                  c.or         a0, a3
                  divuw        s6, s0, s3
                  and          s1, tp, s10
                  lbu          s3, 71(a7)
                  lbu          t5, 243(a7)
                  sltu         sp, a0, s1
                  mulhu        s1, s3, s9
                  lbu          s5, 209(a7)
                  mulhu        s4, sp, s8
                  lhu          s2, 38(a7)
                  mulh         t1, t2, ra
                  c.addi       s4, -1
                  sb           s0, 187(a7)
                  auipc        t4, 5583
                  srli         s10, t0, 14
                  lh           a0, 102(a7)
                  nop
                  mulhu        s1, sp, s10
                  srai         s1, t3, 52
                  andi         s1, s7, 877
                  lh           s7, 30(a7)
                  c.srli       s1, 27
                  lbu          tp, -11(a7)
                  ld           t1, 16(a7) #end riscv_load_store_rand_instr_stream_3
                  la           a0, region_1+466 #start riscv_hazard_instr_stream_1
                  srli         zero, s10, 59
                  lbu          zero, -395(a0)
                  lb           a1, 1267(a0)
                  sb           s10, 1064(a0)
                  srai         a1, s0, 61
                  lb           t1, 1437(a0)
                  lh           s0, 598(a0)
                  sb           s0, 898(a0)
                  lhu          t1, 458(a0)
                  lw           s10, 438(a0)
                  slt          t1, s0, s10
                  sh           zero, 424(a0)
                  sw           t1, 806(a0)
                  sw           s10, 978(a0)
                  c.add        t1, s0
                  remw         s10, zero, zero
                  slti         s10, s2, 508
                  lb           t1, 757(a0)
                  sb           zero, 117(a0)
                  sraiw        t1, s2, 25
                  sra          s10, a1, zero
                  c.and        s0, s0
                  c.add        s0, a1
                  c.li         t1, -1
                  divuw        t1, s10, s0
                  lbu          s0, 799(a0)
                  addw         a1, t1, s2
                  andi         t1, s0, 1274
                  c.subw       a1, s0
                  c.nop
                  lb           zero, 1001(a0)
                  srai         s2, t1, 13
                  sb           s0, 517(a0)
                  lbu          s10, 681(a0)
                  lh           s10, 542(a0) #end riscv_hazard_instr_stream_1
sub_3_8:          jal          s8, 1f
0:                jal          ra, 2f
1:                jal          ra, 11f
2:                c.j          10f
3:                jal          s3, 0b
4:                c.j          16f
5:                c.j          4b
6:                jal          gp, 5b
7:                jal          a6, 15f
8:                c.j          9f
9:                c.j          6b
10:               c.j          8b
11:               jal          s7, 14f
12:               c.j          13f
13:               c.j          7b
14:               c.j          12b
15:               c.j          3b
16:               sltiu        a7, a5, -1574
                  addi         a3, zero, -5 #init loop 0 counter
                  sraw         a6, s9, s4
                  addi         s0, zero, -19 #init loop 0 limit
                  nop
sub_3_20_0_t:     rem          a7, t3, a1
                  c.srli       a2, 25
                  and          t2, s7, gp
                  addi         a3, a3, -7 #update loop 0 counter
                  c.addi16sp   sp, -16
                  divw         s5, s5, a6
                  c.addiw      a1, -1
                  subw         sp, t1, gp
                  slli         s1, a3, 10
                  c.or         a4, a5
                  xori         gp, t3, -150
                  or           s6, a4, zero
                  c.srai       a1, 31
                  slliw        s11, s5, 28
                  bne          a3, s0, sub_3_20_0_t #branch for loop 0
                  sllw         ra, zero, a5
                  la           a3, amo_0+16 #start riscv_amo_instr_stream_0
                  la           s7, amo_0+40
                  la           t4, amo_0+40
                  la           s3, amo_0+56
                  amominu.d     s10, s7, (t4)
                  amomin.d.rl   sp, gp, (t4)
                  amominu.d.rl  gp, a2, (t4)
                  amoxor.w.rl   s4, zero, (a3)
                  amoand.d.aq   tp, a1, (s3)
                  amoswap.d.rl  s2, zero, (s3)
                  amominu.w.aq  t2, a4, (a3)
                  amomax.w.aq   ra, s3, (a3) #end riscv_amo_instr_stream_0
                  la           t0, region_1+1567 #start load_store_instr_stream_1
                  la           s5, region_0+181 #start load_store_instr_stream_0
                  lb           a0, 60(t0)
                  sw           a5, -15(t0)
                  lb           t6, 744(s5)
                  lb           a4, 38(t0)
                  sh           a7, 383(s5)
                  sb           s2, 98(s5)
                  sb           a3, 30(t0)
                  lw           gp, -25(s5)
                  lb           a3, 664(s5)
                  sb           s2, -58(t0) #end load_store_instr_stream_1
                  lbu          s4, -142(s5) #end load_store_instr_stream_0
                  la           sp, region_0+1270 #start riscv_hazard_instr_stream_2
                  addi         s2, s7, -1521
                  sb           s7, 245(sp)
                  lbu          t1, -37(sp)
                  lb           a6, -44(sp)
                  remuw        t1, s7, s7
                  lbu          s2, -65(sp)
                  lb           t1, -87(sp)
                  c.andi       a3, -1
                  lbu          t1, 65(sp)
                  sh           a3, 114(sp)
                  sh           t1, -186(sp)
                  srl          a3, s2, s7
                  lb           s7, 255(sp)
                  andi         a3, a6, 456
                  remuw        s7, t1, t1
                  sh           s2, -168(sp)
                  lbu          s2, 163(sp)
                  lbu          a3, -27(sp)
                  xori         a0, a3, -1337
                  mul          t1, a6, a0
                  div          a6, s2, a6
                  c.li         a3, 7
                  or           a3, a3, s7
                  sb           s2, 60(sp)
                  lui          s7, 874473
                  c.andi       a3, -1
                  srliw        s7, t1, 3
                  c.srai       a0, 27
                  c.addw       a3, a3
                  sub          s7, a0, a6
                  lb           a6, 73(sp) #end riscv_hazard_instr_stream_2
                  la           t6, amo_0+0 #start riscv_amo_instr_stream_1
                  nop
                  amomin.d      s10, s5, (t6)
                  amomax.w      a7, gp, (t6)
                  slli         s3, s6, 40
                  c.addiw      s8, -1
                  amoxor.d.aq   s2, s1, (t6)
                  amomaxu.w.rl  t5, t6, (t6)
                  slliw        ra, a3, 31
                  addi         a6, a4, 1324
                  amominu.d     tp, tp, (t6)
                  amoxor.d.aq   s0, a3, (t6) #end riscv_amo_instr_stream_1
                  la           s7, region_0+1684 #start riscv_load_store_hazard_instr_stream_1
                  lw           gp, -408(s7)
                  lb           s4, -408(s7)
                  lh           s1, -850(s7)
                  lhu          sp, -794(s7)
                  lhu          s8, -794(s7)
                  and          t6, s1, s0
                  lbu          a2, -1624(s7)
                  lb           s0, -1624(s7)
                  lbu          s0, -1045(s7)
                  sb           s6, -1045(s7)
                  lbu          s6, -1045(s7)
                  c.li         s10, -1
                  lbu          t6, 25(s7)
                  lbu          a3, 25(s7)
                  lbu          sp, 25(s7)
                  sltiu        s5, t2, 1924
                  lbu          t6, -979(s7)
                  sb           a3, -979(s7)
                  lbu          a1, -979(s7)
                  sb           a2, -979(s7)
                  addiw        a2, a1, 32
                  lb           zero, -979(s7)
                  slti         t2, t4, -1941
                  lb           s6, -165(s7) #end riscv_load_store_hazard_instr_stream_1
                  addi         gp, zero, 9 #init loop 1 counter
                  srl          a4, gp, ra
                  ori          a1, ra, 138
                  addi         t5, zero, 9 #init loop 1 limit
                  c.lui        a0, 20
sub_3_21_1_t:     and          t2, a5, t4
                  c.li         s10, -1
                  addi         gp, gp, -5 #update loop 1 counter
                  addi         a3, zero, 2 #init loop 0 counter
                  mulhsu       s5, a6, s10
                  addi         zero, zero, 0 #init loop 0 limit
                  remuw        a0, t5, t4
sub_3_21_0_t:     remw         t6, t3, a5
                  addi         a3, a3, -2 #update loop 0 counter
                  srai         s5, s5, 59
                  c.add        t1, s9
                  c.bnez       a3, sub_3_21_0_t #branch for loop 0
                  c.and        a1, s0
                  c.and        s0, a4
                  c.lui        s7, 24
                  srli         sp, a5, 47
                  bgeu         gp, t5, sub_3_21_1_t #branch for loop 1
                  slliw        a1, a6, 29
                  la           sp, region_0+1966 #start riscv_hazard_instr_stream_3
                  xori         a2, t1, 1761
                  lh           t6, 16(sp)
                  sh           t1, 14(sp)
                  c.and        a1, a2
                  srli         a2, t0, 24
                  lhu          t1, -4(sp)
                  lui          t0, 802193
                  c.sub        a1, a2
                  lb           t1, -3(sp)
                  c.li         t1, -1
                  slt          a7, a7, a7
                  c.or         a1, a2
                  slli         a2, t6, 59
                  c.and        a1, a2
                  lh           a2, -10(sp)
                  add          t1, a1, t1
                  lbu          a2, -1(sp)
                  lbu          t1, 11(sp)
                  sraiw        t0, t6, 17
                  lbu          t1, 12(sp)
                  lb           a7, 13(sp)
                  lb           a7, 1(sp)
                  lbu          a7, 1(sp)
                  lbu          t1, -3(sp)
                  mul          a7, a7, a7
                  c.add        a7, t0
                  andi         a1, a2, -1744
                  nop
                  slli         a7, t1, 42
                  lhu          t1, 10(sp)
                  slliw        t0, a2, 31
                  c.addi       t0, 5
                  sb           a1, -8(sp)
                  lbu          t6, -13(sp)
                  c.srli       a1, 14
                  lhu          a2, -2(sp)
                  sb           t0, -3(sp)
                  sb           a7, -11(sp)
                  xor          a7, t6, a7
                  addi         a2, a2, 1676
                  lbu          t6, 15(sp)
                  mulh         t0, a7, t1
                  addiw        t1, a2, 1700
                  sraiw        t6, a1, 11
                  lb           a1, -15(sp)
                  c.srli       a2, 3
                  lhu          t0, -14(sp)
                  addi         t1, a1, 1081
                  c.sub        a1, a1
                  lw           a1, 10(sp)
                  lhu          a1, -4(sp)
                  c.subw       a2, a2
                  lhu          a1, -2(sp)
                  lhu          a7, -4(sp) #end riscv_hazard_instr_stream_3
                  la           t4, region_0+984 #start riscv_load_store_rand_instr_stream_0
                  slt          a2, zero, t2
                  lhu          s0, 34(t4)
                  addiw        t0, zero, 75
                  lbu          s1, 19(t4)
                  lb           gp, 12(t4)
                  and          a4, a7, s6
                  sh           t0, 78(t4)
                  rem          ra, a6, s7
                  c.add        s5, s10
                  sra          t1, t6, sp
                  c.sub        s0, s0
                  slti         a1, a0, -202
                  c.addw       s0, a5
                  sb           s5, -5(t4)
                  c.addi16sp   sp, 208
                  sb           t6, 174(t4)
                  mul          t0, a4, s4
                  c.addi16sp   sp, 112
                  auipc        s3, 345272
                  lh           s8, 176(t4)
                  c.subw       a4, a0
                  c.addi4spn   a0, sp, 992
                  xor          a2, s2, zero
                  lb           s10, 87(t4)
                  addw         a0, a3, s2
                  lb           s8, 26(t4)
                  srli         s8, s4, 48
                  lbu          t5, -145(t4) #end riscv_load_store_rand_instr_stream_0
                  la           s5, region_0+1204 #start load_store_instr_stream_1
                  sh           a4, -240(s5)
                  la           t5, region_1+1602 #start load_store_instr_stream_0
                  sd           s3, -52(s5)
                  lwu          a1, 6(t5)
                  lbu          a3, 1(t5)
                  lbu          t6, -70(s5)
                  lh           s3, 184(s5)
                  lbu          s8, 74(s5)
                  sb           s6, -71(s5)
                  lbu          t6, -14(t5)
                  lbu          s10, -133(s5)
                  lb           s8, 11(t5)
                  lb           t6, 5(t5)
                  lhu          zero, -64(s5) #end load_store_instr_stream_1
                  lbu          s2, -9(t5)
                  lw           tp, 2(t5) #end load_store_instr_stream_0
                  la           a4, region_1+733 #start load_store_instr_stream_1
                  lh           t0, -17(a4)
                  ld           t5, -29(a4)
                  la           a0, region_1+1033 #start load_store_instr_stream_2
                  lhu          s10, 143(a0)
                  lbu          a2, 220(a0)
                  lbu          a1, -30(a4)
                  sb           a0, -17(a4)
                  sh           a5, 29(a0)
                  la           s5, region_1+1369 #start load_store_instr_stream_0
                  lb           tp, 61(a0)
                  sb           t1, -40(a4)
                  lbu          zero, 132(a0)
                  sb           a6, -271(s5)
                  lb           tp, -879(s5)
                  lbu          s1, -215(a0)
                  lb           s1, 2(a4)
                  sh           s4, 145(a0)
                  sb           t1, 64(a0)
                  lb           a3, -11(a4)
                  sh           t1, -935(s5)
                  lbu          t5, -1260(s5)
                  sb           zero, -24(a4)
                  lbu          a2, 6(a4) #end load_store_instr_stream_1
                  lb           s4, 232(a0) #end load_store_instr_stream_2
                  sb           a3, -347(s5) #end load_store_instr_stream_0
                  la           sp, region_0+1962 #start load_store_instr_stream_3
                  la           t1, region_0+913 #start load_store_instr_stream_2
                  la           a7, region_0+941 #start load_store_instr_stream_1
                  lbu          t4, 409(a7)
                  sh           sp, -5(t1)
                  lb           s7, 4(t1)
                  sw           a3, -942(sp)
                  lbu          t0, -8(t1)
                  lbu          gp, 369(a7)
                  sh           s6, -5(t1)
                  la           t2, region_0+1555 #start load_store_instr_stream_0
                  lb           s11, 9(t1)
                  lbu          a0, 238(a7)
                  lhu          s5, -13(t1)
                  lbu          a0, -755(a7)
                  sh           t3, -1328(sp)
                  lb           t6, 777(a7)
                  lb           tp, -64(t2)
                  sw           s9, -1182(sp)
                  sb           a7, -134(t2)
                  lhu          s11, -1928(sp)
                  lh           s4, 1(t1)
                  sh           s4, -333(a7)
                  sd           sp, 15(t1)
                  sb           a6, -356(sp)
                  lbu          t4, 218(t2)
                  sh           s7, 37(t2)
                  lbu          s11, -838(a7) #end load_store_instr_stream_1
                  lhu          s4, -772(sp)
                  lbu          a4, -1105(sp)
                  lhu          a0, -7(t1) #end load_store_instr_stream_2
                  lw           s4, -1026(sp) #end load_store_instr_stream_3
                  lbu          s6, -20(t2) #end load_store_instr_stream_0
                  la           ra, region_1+1766 #start load_store_instr_stream_1
                  la           s5, region_0+1377 #start load_store_instr_stream_0
                  lbu          a7, -136(s5)
                  lh           s6, -16(ra)
                  lb           s0, -215(ra)
                  sh           a1, 196(ra)
                  lb           a6, 217(s5)
                  sb           zero, 45(s5)
                  sb           t0, 10(ra)
                  lhu          t2, -53(s5)
                  lbu          s8, -26(ra)
                  lb           a7, 115(ra) #end load_store_instr_stream_1
                  sh           t6, 201(s5) #end load_store_instr_stream_0
                  la           s6, region_1+1845 #start load_store_instr_stream_1
                  la           s3, region_0+211 #start load_store_instr_stream_0
                  lhu          t2, 927(s3)
                  lb           a1, -269(s6)
                  lb           t6, -118(s6)
                  lbu          s8, -920(s6)
                  sw           s5, -585(s6)
                  sb           zero, -32(s3)
                  lbu          ra, 654(s3)
                  lbu          t0, -754(s6)
                  lb           s5, -102(s6)
                  lb           a0, -1816(s6)
                  lb           s11, 977(s3)
                  lb           a3, -1554(s6)
                  lbu          t5, -1148(s6) #end load_store_instr_stream_1
                  lb           a4, 1480(s3) #end load_store_instr_stream_0
                  la           tp, amo_0+48 #start riscv_lr_sc_instr_stream_0
                  rem          a7, s6, t4
                  slti         t1, t2, -949
                  c.add        s6, t1
                  sub          s7, t6, t6
                  srlw         ra, t1, s1
                  c.and        a1, a0
                  c.addi4spn   s1, sp, 528
                  rem          t0, s0, s6
                  c.li         s2, -1
                  srlw         s0, s8, s4
                  c.srli       a3, 11
                  lr.d.aq       t6, (tp)
                  div          s2, t3, ra
                  sc.d.aq       t5, tp, (tp) #end riscv_lr_sc_instr_stream_0
                  la           a6, region_1+1537 #start riscv_load_store_hazard_instr_stream_0
                  lui          t0, 460610
                  c.and        a0, a3
                  lh           t6, -1(a6)
                  lw           a2, -1(a6)
                  lw           ra, -1(a6)
                  sh           s0, -11(a6)
                  lb           t4, -14(a6)
                  sb           s4, -14(a6)
                  sb           tp, -14(a6)
                  sb           a3, -14(a6)
                  lbu          t6, -14(a6)
                  sb           t3, -14(a6) #end riscv_load_store_hazard_instr_stream_0
                  la           s0, region_1+682 #start load_store_instr_stream_2
                  la           a2, region_1+1378 #start load_store_instr_stream_1
                  la           a4, region_1+70 #start load_store_instr_stream_3
                  sb           sp, -203(s0)
                  lb           t2, -41(a4)
                  sb           s6, 7(a2)
                  la           t1, region_1+981 #start load_store_instr_stream_0
                  sb           s5, -107(s0)
                  lb           t0, -20(a4)
                  lhu          a0, 4(a2)
                  lb           s11, -27(a4)
                  lbu          t4, 108(s0)
                  lb           a6, -11(a2)
                  lhu          s3, -166(s0)
                  lb           a7, 9(a2)
                  lb           a6, -56(s0)
                  lb           a0, -13(a4)
                  sb           sp, -8(t1)
                  lbu          t0, 12(t1)
                  lbu          tp, -7(a2)
                  sh           s9, 13(t1)
                  lb           a0, -17(s0)
                  sb           a1, 53(a4)
                  lbu          s8, 3(a2)
                  sb           a2, -9(a2) #end load_store_instr_stream_1
                  sb           s3, -42(s0) #end load_store_instr_stream_2
                  sb           gp, 1(t1)
                  lw           ra, 62(a4) #end load_store_instr_stream_3
                  lbu          s1, -9(t1) #end load_store_instr_stream_0
sub_3_7:          jal          s8, 14f
0:                c.j          19f
1:                c.j          7f
2:                c.j          22f
3:                jal          s8, 12f
4:                jal          ra, 9f
5:                jal          ra, 13f
6:                c.j          2b
7:                jal          s8, 6b
8:                c.j          10f
9:                jal          ra, 20f
10:               jal          gp, 3b
11:               c.j          18f
12:               c.j          15f
13:               jal          t1, 1b
14:               jal          ra, 23f
15:               jal          ra, 4b
16:               jal          t1, 24f
17:               jal          ra, 25f
18:               jal          ra, 0b
19:               c.j          8b
20:               c.j          16b
21:               c.j          11b
22:               c.j          17b
23:               jal          ra, 21b
24:               c.j          5b
25:               c.addw       a0, a3
                  c.sub        a2, s0
                  add          a3, a3, s0
                  blt          t2, sp, 8f
                  slti         s0, a0, 156
                  c.addi16sp   sp, 448
                  mulw         t1, t0, tp
                  sll          tp, t3, t5
                  c.beqz       s0, 11f
8:                add          s10, t0, sp
                  slli         s7, s5, 55
                  bge          a6, a0, 17f
11:               slt          sp, t6, tp
                  mulh         t4, t5, a0
                  beq          s8, s8, 30f
                  nop
                  lui          s2, 828770
                  remu         gp, s0, s5
17:               sra          t6, a7, t6
                  c.add        t0, a1
                  c.beqz       a1, 38f
                  c.lui        s2, 5
                  c.mv         s2, t4
                  beq          a5, a4, 30f
                  c.addi4spn   a1, sp, 896
                  mulhu        s2, s2, t4
                  ori          s5, t3, -813
                  srliw        s6, gp, 23
                  addiw        s7, s1, 2005
                  remw         s8, a0, s1
                  slt          a0, a2, s9
30:               sub          s7, t3, t4
                  mulhu        s1, s7, s5
                  sll          tp, s0, s0
                  addw         s3, s7, s10
                  c.addi4spn   s0, sp, 944
                  auipc        a6, 426971
                  c.add        s5, ra
                  divw         t6, t4, s7
38:               sra          s5, tp, s2
                  bge          s9, s6, 59f
                  c.li         sp, 27
                  c.lui        s5, 9
                  remu         zero, a7, s0
                  divu         s5, s9, s1
                  bge          t0, t2, 59f
                  sllw         s11, s8, a3
                  c.slli       a3, 24
                  c.li         a3, 24
                  subw         s4, s3, a1
                  divuw        s3, t6, a0
                  slliw        s11, t6, 11
                  add          s11, s4, s11
                  remu         a6, t4, s7
                  divu         a1, gp, sp
                  remuw        a0, t3, ra
                  sltiu        zero, s0, -855
                  ori          a4, t1, -1538
                  bgeu         s1, sp, 58f
58:               bltu         s0, s0, 74f
59:               slli         a7, t6, 28
                  mulhsu       s5, s0, s10
                  srl          sp, s4, s7
                  c.mv         a4, sp
                  c.and        a4, s0
                  slliw        s8, a1, 12
                  divu         s7, gp, s4
                  mulh         s1, a3, t6
                  sub          s0, s10, s9
                  c.addi16sp   sp, -16
                  c.or         a3, a1
                  nop
                  bgeu         s2, s6, 79f
                  slli         gp, a2, 39
                  c.and        a3, a2
74:               c.nop
                  srl          ra, s10, zero
                  slti         t0, a7, 38
                  mulh         s0, t1, a3
                  bne          a5, s6, 89f
79:               mulhsu       s3, s4, s9
                  c.xor        a2, a0
                  c.addi       s11, 18
                  xori         tp, s1, 2016
                  mulh         gp, s1, sp
                  c.lui        t4, 1
                  ori          t5, s4, 1094
                  rem          gp, s6, s3
                  addw         a7, s1, t3
                  c.and        a0, a4
89:               or           a4, t1, sp
                  sraiw        a2, s1, 3
                  addiw        t4, t1, -1770
                  slt          a0, a1, s1
                  bne          s11, t2, 113f
                  beq          s0, sp, 97f
                  div          sp, t3, s5
                  andi         sp, a5, 683
97:               bltu         s8, s3, 115f
                  mul          s3, s5, a1
                  c.addi4spn   a1, sp, 688
                  mulh         s3, a5, s5
                  slli         s6, t5, 29
                  lui          a6, 323173
                  addw         a6, a0, a0
                  mul          s5, s4, t3
                  divu         gp, a2, t5
                  or           s3, tp, a0
                  rem          tp, t1, t4
                  c.nop
                  c.srli       a4, 5
                  c.lui        s1, 15
                  or           t0, t1, s2
                  remu         a2, s9, s2
113:              divw         t5, tp, s0
                  c.srli       a0, 22
115:              remw         a2, s8, tp
                  c.srai       a4, 6
                  c.and        s1, s1
                  slti         a4, zero, -1095
                  blt          s3, s0, 133f
                  sraiw        s5, s5, 11
                  xor          s7, s1, s2
                  rem          ra, t0, gp
                  sraiw        s8, s4, 2
                  c.xor        a2, a5
                  mulh         s4, sp, a3
                  c.xor        a3, s1
                  addw         s6, t6, s6
                  or           t1, a6, a1
                  c.or         s1, a0
                  sra          s10, t0, s6
                  c.subw       a2, a1
                  slti         a4, a1, -1168
133:              remuw        gp, ra, a5
                  nop
                  nop
                  srai         zero, tp, 26
                  c.li         a2, -1
                  c.srli       s0, 22
                  c.nop
                  ori          a1, s1, -695
                  c.subw       a0, a0
                  c.srai       s1, 3
                  bltu         s4, s3, 148f
                  bltu         s11, a4, 161f
                  bge          s2, t3, 154f
                  sll          s2, a5, t1
                  c.srai       a4, 13
148:              c.mv         t6, ra
                  c.srli       a4, 5
                  c.srli       a0, 17
                  c.subw       a4, a3
                  c.xor        s1, a2
                  sllw         t5, t6, s3
154:              remw         s8, s3, s3
                  mulw         a3, a3, t4
                  c.lui        a6, 24
                  sraw         zero, t1, a6
                  beq          tp, t5, 168f
                  c.subw       a3, a1
                  remuw        t6, t5, s10
161:              addi         t0, s6, 996
                  mulh         a6, s0, s8
                  bne          s6, t6, 170f
                  c.lui        a4, 21
                  sra          a6, s9, a6
                  srl          t5, a2, a7
                  lui          a3, 204108
168:              srliw        t2, s7, 16
                  bne          a1, s9, 175f
170:              c.and        a1, a2
                  c.li         s10, 4
                  c.li         a1, -1
                  c.or         a1, a5
                  bge          s11, zero, 182f
175:              c.addi16sp   sp, -16
                  xori         s10, a7, -688
                  srai         zero, s4, 46
                  c.and        a0, a0
                  addi         s11, a6, 978
                  c.sub        s1, a5
                  lui          s4, 626231
182:              mulh         t1, tp, s1
                  addi         gp, s5, 1255
                  c.srli       a0, 21
                  mulw         a2, a0, ra
                  bgeu         s2, t1, 204f
                  c.andi       s1, 21
                  xori         s3, s9, -1132
                  andi         s5, t5, -1611
                  c.addiw      t6, 3
                  sltiu        s1, t3, -1025
                  srlw         s8, s0, ra
                  divuw        a7, s4, a0
                  and          tp, t2, s11
                  div          tp, a7, s8
                  sub          sp, a5, a4
                  c.andi       a3, -1
                  sraw         a4, t5, s4
                  sltu         a4, s5, s0
                  sra          sp, s11, s10
                  sll          a0, a1, t2
                  and          a6, s1, gp
                  mulw         ra, a7, a5
204:              addiw        s8, s5, 1288
                  sll          s6, a3, tp
                  remu         t0, s6, a1
                  slt          t4, t5, a4
                  sra          sp, a5, s5
                  or           tp, a3, a0
                  rem          t5, a0, s5
                  c.srli       s1, 26
                  c.addi       tp, -1
                  c.bnez       a0, 222f
                  srlw         a3, tp, t3
                  ori          s11, tp, -658
                  xori         s1, a1, -1684
                  xor          a1, s3, t0
                  sltiu        t4, t5, -109
                  mulhsu       a1, s7, tp
                  c.andi       s0, 21
                  nop
222:              mulhu        s8, s8, s4
                  mulhsu       ra, a3, a2
                  divw         s6, s0, a6
                  c.addi16sp   sp, 272
                  sub          s4, s2, s10
                  sra          t2, t0, zero
                  sltu         a4, s3, a5
                  c.li         s7, 7
                  c.add        s10, a1
                  srl          s10, tp, a7
                  c.srli       a1, 17
                  rem          tp, s2, s2
                  mulhu        ra, t3, zero
                  xor          a1, zero, t1
                  bne          s1, s6, 249f
                  addi         s1, t4, 1947
                  bne          ra, t3, 250f
                  c.li         s5, 5
                  sllw         s4, a5, s7
                  sltu         a4, s10, tp
                  c.beqz       s0, 251f
                  bltu         s0, a2, 260f
                  bge          s6, s5, 247f
                  c.sub        a0, a3
                  c.nop
247:              slliw        s1, t3, 14
                  or           t2, a3, s7
249:              c.lui        s4, 8
250:              beq          a6, s5, 267f
251:              c.andi       a0, -1
                  slt          a7, t1, t4
                  sltu         t2, t1, a3
                  c.add        t2, a7
                  srl          s2, ra, t5
                  sraw         zero, s0, t3
                  mulh         s0, ra, s8
                  sll          gp, t1, t1
                  c.beqz       a0, 277f
260:              c.addi4spn   s1, sp, 304
                  and          s3, s6, t4
                  slli         s1, t2, 29
                  c.add        s5, a2
                  ori          s0, a7, 1593
                  addiw        s10, a4, 2006
                  c.and        a2, a1
267:              remuw        s2, s3, t0
                  sra          s1, t0, tp
                  c.srai       a1, 24
                  nop
                  blt          tp, s3, 274f
                  c.addi       a0, 15
                  addiw        s3, s2, -130
274:              lui          s1, 111704
                  bne          a5, sp, 281f
                  c.lui        a4, 17
277:              auipc        a2, 248457
                  slli         t1, a4, 32
                  slli         s6, ra, 32
                  c.subw       s0, a3
281:              c.li         s10, -1
                  addi         a6, s2, -2045
                  c.srai       s0, 24
                  mulw         zero, s6, a2
                  c.lui        tp, 4
                  sltiu        s6, a7, 1327
                  bltu         a3, a3, 288f
288:              c.beqz       a1, 302f
                  c.addi4spn   s0, sp, 752
                  c.srai       a3, 28
                  addiw        a1, a5, 267
                  slti         s0, ra, -944
                  mul          s7, tp, t3
                  c.li         s6, -1
                  auipc        a6, 107593
                  c.addiw      a6, -1
                  mulh         zero, s5, sp
                  sraw         a4, s9, a5
                  blt          a3, s9, 302f
                  c.sub        a2, a4
                  c.addw       a2, a3
302:              bge          s7, a2, 313f
                  sll          a0, a4, zero
                  sltiu        t6, a2, -580
                  bgeu         a4, a5, 321f
                  addw         s1, s3, t6
                  addw         s5, s10, a3
                  c.addw       a1, a3
                  mulhu        a3, a6, a4
                  bgeu         a3, s10, 318f
                  sraw         a1, zero, s8
                  auipc        a7, 333218
313:              divuw        a3, s9, t1
                  remu         s8, a5, s8
                  sltiu        a3, gp, -716
                  remu         s0, s4, s11
                  bltu         s11, s9, 334f
318:              xor          s3, s7, t5
                  xor          s5, s3, t0
                  lui          ra, 1004559
321:              sub          s5, t0, s5
                  bltu         a6, s0, 339f
                  srlw         gp, a3, a4
                  sra          a3, s2, s0
                  sllw         a1, a5, t0
                  c.beqz       s1, 338f
                  c.srli       a3, 6
                  mulh         sp, a6, s8
                  bge          a2, s11, 334f
                  c.subw       a4, a2
                  blt          a5, a1, 338f
                  c.lui        s5, 20
                  remuw        t1, t2, a3
334:              c.bnez       a3, 342f
                  remuw        t1, a5, gp
                  sllw         a1, ra, s3
                  beq          zero, s5, 344f
338:              sraiw        a7, a0, 8
339:              beq          a0, s1, 354f
                  c.addi16sp   sp, 32
                  slli         s7, s3, 4
342:              slti         s2, a7, -826
                  nop
344:              div          s2, s10, t4
                  c.lui        gp, 1
                  remu         s0, s1, s8
                  c.mv         s5, a4
                  c.addw       a1, a3
                  c.xor        s0, a3
                  c.nop
                  sraiw        s6, a4, 21
                  div          s0, s2, tp
                  mulhsu       a7, s0, a1
354:              remu         tp, zero, t4
                  srliw        s3, a2, 18
                  c.add        a2, s3
                  lui          a1, 26060
                  sraw         s1, t0, s9
                  slliw        a7, s9, 3
                  slt          a1, t3, a3
                  srli         a7, a1, 33
                  bne          s1, s4, 371f
                  mulw         a7, t1, s4
                  auipc        a6, 223504
                  srliw        t4, s6, 23
                  mulw         t0, a4, s3
                  sllw         s2, s0, a4
                  subw         t2, a0, s3
                  sltiu        s8, t3, 308
                  addw         s4, s2, t3
371:              mul          sp, t6, a4
                  c.addi4spn   a0, sp, 848
                  c.mv         t1, gp
                  xor          s3, a0, a0
                  c.addi4spn   s1, sp, 608
                  auipc        a0, 533378
                  la           t6, region_0+1391 #start riscv_load_store_hazard_instr_stream_3
                  sh           s4, -13(t6)
                  lbu          sp, -13(t6)
                  ori          gp, s7, -771
                  lhu          s2, -13(t6)
                  slt          t4, s5, s11
                  sb           t6, -13(t6)
                  sb           s11, -13(t6)
                  sb           t0, -8(t6)
                  sraw         s11, a5, t3
                  lbu          zero, -8(t6)
                  lb           s10, -8(t6)
                  srl          gp, t1, t4
                  lbu          t1, -8(t6)
                  lb           s4, -8(t6)
                  sb           s4, -8(t6)
                  divuw        a3, t4, a7
                  lbu          s5, -8(t6) #end riscv_load_store_hazard_instr_stream_3
                  c.mv         s3, t6
                  xori         ra, s1, -150
                  mul          t4, s10, s2
                  bltu         s1, t2, 393f
                  mulw         a1, t6, a3
                  c.slli       s7, 16
                  addi         a2, a4, -709
                  remw         t0, t6, s1
                  sltu         ra, a5, s6
                  addi         s3, s9, 2016
                  c.addi       s5, 24
                  addi         t0, s11, 831
                  mul          a1, a2, t1
                  c.slli       s3, 21
                  c.xor        s0, a1
                  mulhu        a4, zero, t5
393:              mulw         s2, s8, a7
                  mulw         zero, t4, s0
                  slt          gp, s10, a6
                  sraiw        s3, zero, 26
                  sra          a6, a0, a7
                  mulhu        a7, s3, gp
                  ori          tp, a5, 835
                  srl          sp, tp, t2
                  c.and        s0, a2
                  andi         a7, s8, 33
                  c.li         a3, 26
                  srai         t6, s7, 9
                  sltiu        a1, a1, -1043
                  sub          t4, a7, a0
                  xori         ra, a0, -912
                  slti         sp, sp, -1277
                  c.addi16sp   sp, -16
                  or           t5, t0, s5
                  bgeu         s1, t2, 420f
                  xori         s1, s1, -1009
                  subw         a0, s11, zero
                  c.srai       a0, 16
                  c.nop
                  slli         s10, sp, 13
                  c.slli       s0, 19
                  sra          tp, s11, s2
                  c.mv         s8, s1
420:              c.li         s5, 10
                  mulw         zero, s5, t3
                  mulw         t2, s11, t6
                  slti         gp, s2, 605
                  remu         tp, s1, s11
                  subw         a4, sp, s4
                  c.subw       a4, a1
                  subw         a2, gp, a6
                  subw         s6, s6, a3
                  xori         a1, s10, -255
                  sll          sp, t2, s1
                  mulh         t2, t6, s6
                  c.sub        a1, s0
                  slli         t2, s4, 52
                  rem          s0, s6, t4
                  sub          s1, s8, s10
                  c.slli       t1, 31
                  lui          sp, 780475
                  c.beqz       s0, 446f
                  srl          t4, s6, a6
                  c.srai       a3, 18
                  mulhsu       t2, a1, t1
                  slti         t1, zero, 287
                  bltu         a4, t0, 463f
                  addiw        t0, t2, 1233
                  mulh         a7, a0, a6
446:              addw         gp, s9, t6
                  blt          s5, a2, 451f
                  sllw         t2, s3, s10
                  or           ra, sp, a3
                  divu         s6, s3, a3
451:              slt          t6, s4, sp
                  lui          a1, 117486
                  c.addi16sp   sp, -16
                  c.nop
                  c.li         a4, -1
                  or           s2, a1, gp
                  beq          s10, t5, 467f
                  c.addi16sp   sp, 176
                  beq          t2, a1, 479f
                  addi         a4, s10, -1979
                  xori         a7, s1, 660
                  c.srli       a1, 19
463:              srliw        zero, a2, 11
                  srai         t1, s1, 62
                  xor          s3, t0, s3
                  ori          t0, sp, -1634
467:              sub          s2, t0, s7
                  c.addw       a1, a0
                  xori         gp, a4, 862
                  div          s10, s11, s11
                  srl          s4, s8, a1
                  bltu         s10, s6, 490f
                  sltu         s0, s4, s6
                  c.addw       a3, a0
                  srlw         ra, a2, s4
                  c.srli       s0, 25
                  mul          a2, gp, s3
                  srai         s8, a3, 10
479:              subw         t4, a2, t0
                  rem          s1, a3, s2
                  c.addi4spn   a3, sp, 112
                  sltiu        gp, tp, -856
                  c.sub        s1, s0
                  sltu         s3, t1, a5
                  mulh         s0, zero, s4
                  srliw        t6, t1, 1
                  sraw         s3, tp, s1
                  bltu         a4, a2, 494f
                  andi         ra, s3, -1649
490:              srli         tp, s3, 31
                  bge          ra, gp, 510f
                  divw         s2, t5, zero
                  c.srai       s1, 18
494:              divw         t2, t2, s11
                  div          sp, t5, t5
                  c.add        s4, s10
                  srai         a6, s4, 60
                  srlw         s4, a7, t0
                  c.addiw      s3, -1
                  bgeu         a6, t3, 509f
                  nop
                  slli         s4, a4, 20
                  c.add        s0, sp
                  remu         t5, s3, s8
                  sltiu        a7, s1, -873
                  remu         s5, a0, s8
                  bgeu         s8, t5, 525f
                  divu         s3, t4, s3
509:              c.andi       a1, -1
510:              c.xor        a1, s1
                  divuw        a4, t5, t5
                  c.subw       a0, s1
                  sra          gp, a7, ra
                  c.or         s0, a3
                  sraw         t0, s6, zero
                  divu         s11, t3, a0
                  divw         s10, t6, zero
                  xor          t0, s6, t2
                  and          a0, a3, t3
                  beq          a7, a2, 529f
                  c.slli       t6, 9
                  c.bnez       a4, 530f
                  and          s11, s6, s5
                  sltiu        s1, s0, -767
525:              c.bnez       a2, 540f
                  c.or         a3, s1
                  bgeu         t4, ra, 530f
                  mul          s7, t3, s1
529:              blt          s5, s1, 536f
530:              c.subw       a3, a4
                  sll          s2, t1, t4
                  beq          t1, s8, 551f
                  remw         zero, s0, t3
                  remw         s4, t2, s7
                  remw         s2, gp, s5
536:              c.srai       s1, 26
                  c.beqz       s0, 543f
                  xori         a0, s10, -1751
                  c.addw       s0, a4
540:              c.xor        a2, a0
                  and          a4, a2, t6
                  slti         a1, t4, 1402
543:              sraiw        a0, a0, 5
                  sllw         a1, a4, gp
                  sub          s11, s2, a6
                  mulhsu       s10, t5, ra
                  addiw        zero, s8, 558
                  divuw        t6, a0, sp
                  c.subw       a3, a2
                  sltiu        gp, s9, 210
551:              c.xor        a1, s1
                  srai         s3, t2, 31
                  mul          a2, a2, a1
                  mul          s10, a1, t3
                  bne          a5, s8, 571f
                  bgeu         a2, s7, 561f
                  srli         a0, s2, 21
                  remu         a7, s0, gp
                  auipc        a7, 363918
                  addiw        a1, a4, -1364
561:              c.andi       a4, -1
                  mulhsu       s6, t4, s9
                  c.add        t4, s3
                  or           s10, t5, s7
                  sraiw        t5, t1, 0
                  c.slli       ra, 21
                  c.and        a2, s0
                  lui          zero, 645111
                  c.xor        a4, a0
                  c.sub        a3, s1
571:              divw         ra, s10, a4
                  sll          t0, s3, t2
                  remw         a6, tp, s2
                  c.li         sp, 13
                  slliw        t1, t6, 27
                  c.srai       s1, 19
                  addw         t1, a7, t2
                  slli         t6, a0, 32
                  c.or         s0, a3
                  addw         s8, sp, t6
                  c.addw       a3, s0
                  c.sub        a2, a2
                  sub          t6, sp, a6
                  slli         s3, a0, 0
                  srlw         tp, s4, s1
                  c.li         a4, -1
                  c.srai       a2, 6
                  c.mv         a7, s9
                  mulh         t4, t2, s10
                  mulh         t5, a6, a1
                  blt          zero, a6, 594f
                  c.addiw      s3, -1
                  ori          a0, s0, -239
594:              div          t2, s10, a5
                  and          zero, t3, a2
                  subw         a1, s5, a6
                  c.beqz       a4, 608f
                  c.addiw      s0, -1
                  or           t1, s2, ra
                  c.sub        a0, a4
                  sraiw        a6, s11, 14
                  sltu         s8, a6, t0
                  sra          gp, a7, t1
                  remu         tp, zero, s2
                  slti         zero, a1, 1203
                  mul          a6, s5, t0
                  sltiu        zero, sp, -453
608:              c.addi4spn   s0, sp, 416
                  addw         a1, zero, ra
                  c.subw       a0, a4
                  c.addi4spn   s1, sp, 208
                  mulhu        gp, t0, t4
                  c.li         a1, 16
                  c.bnez       a1, 624f
                  c.addi16sp   sp, -16
                  bge          s11, a4, 633f
                  c.mv         a2, t5
                  bltu         s8, s9, 638f
                  c.bnez       s1, 631f
                  remu         tp, s4, s7
                  div          s2, s1, s5
                  lui          s1, 691606
                  slli         s6, a5, 59
624:              mulw         s10, ra, ra
                  c.slli       s1, 2
                  c.lui        t0, 12
                  c.srai       a3, 11
                  and          a0, s6, a0
                  bne          tp, t2, 646f
                  c.addi4spn   s0, sp, 592
631:              c.srai       s0, 8
                  andi         s0, a4, -383
633:              srai         a4, s2, 22
                  sraiw        ra, t1, 22
                  c.and        a4, s0
                  c.andi       s0, 7
                  c.bnez       a0, 646f
638:              c.or         a2, a0
                  divuw        s10, a0, s4
                  remu         t0, t0, a3
                  sllw         a3, s11, t1
                  auipc        s0, 161961
                  andi         s8, a7, -1135
                  c.sub        a2, a0
                  c.and        a2, a0
646:              divw         s6, gp, s11
                  c.addi4spn   a4, sp, 560
                  c.li         a3, -1
                  blt          t6, gp, 656f
                  sra          t4, t2, s6
                  c.addw       s0, a3
                  c.andi       a2, 6
                  subw         s8, a2, s11
                  mulw         t4, s7, ra
                  srli         s0, s1, 24
656:              addw         ra, a2, t2
                  c.addi16sp   sp, 144
                  la           tp, region_0+11 #start riscv_load_store_rand_instr_stream_1
                  lb           t0, -1(tp)
                  lbu          s6, -4(tp)
                  lb           s8, 11(tp)
                  sb           sp, 10(tp)
                  andi         s6, t5, 1015
                  div          t2, s2, t6
                  lw           a4, -3(tp)
                  c.srli       a4, 12
                  lb           s5, -6(tp)
                  c.sub        s0, s0
                  nop
                  sb           t5, 7(tp)
                  lbu          t1, -6(tp)
                  c.srai       a1, 1
                  sb           t3, -4(tp)
                  c.slli       gp, 30
                  c.lui        s7, 4
                  lb           s2, 5(tp)
                  slliw        s3, s6, 21
                  sllw         s10, a1, t6
                  div          s8, t4, s5
                  xor          s4, s1, ra
                  sb           s5, 4(tp)
                  slt          ra, t1, s11
                  sb           s0, 14(tp)
                  and          a1, s2, a0
                  c.addiw      a4, -1
                  lb           a0, 3(tp)
                  sb           a0, -2(tp)
                  lb           ra, 14(tp)
                  c.addi4spn   s0, sp, 288
                  addw         s2, a7, t0
                  rem          a6, s3, s3
                  lb           t2, 0(tp)
                  divu         a4, a2, t2
                  lb           a1, 14(tp)
                  sraw         t6, s1, ra
                  lbu          t6, 15(tp)
                  div          t0, a7, s3
                  sb           a4, 11(tp)
                  lbu          t6, -3(tp)
                  lb           t0, 5(tp)
                  mul          a3, t2, tp
                  lb           s0, -2(tp)
                  lbu          t2, 1(tp) #end riscv_load_store_rand_instr_stream_1
                  addw         sp, s3, t4
                  sra          gp, s10, s5
                  addw         zero, s1, s11
                  slt          s1, t5, s11
                  srl          s0, sp, a7
                  slli         t0, t0, 11
                  c.and        a3, a5
                  divw         s7, a1, tp
                  c.bnez       s1, 670f
                  beq          t1, tp, 675f
                  sub          t4, s9, s3
                  bgeu         t2, s0, 670f
670:              srl          t6, a2, t4
                  mul          t0, t6, t4
                  sra          ra, s9, t3
                  sll          s11, s3, ra
                  c.li         t1, -1
675:              c.addw       s0, a4
                  c.addiw      t6, 28
                  c.lui        t0, 25
                  bne          s5, s6, 692f
                  beq          s9, t2, 696f
                  c.sub        a2, a2
                  subw         tp, s11, ra
                  sraw         zero, s1, t5
                  c.srli       a2, 1
                  addw         zero, s6, a4
                  c.sub        a4, a2
                  c.mv         a6, gp
                  srliw        t6, t3, 11
                  mulw         t6, s5, a7
                  mulhu        t1, tp, sp
                  srli         a2, s10, 26
                  bge          a2, s6, 709f
692:              bgeu         t6, a6, 712f
                  c.slli       s8, 26
                  sraiw        t5, s11, 7
                  sub          t4, t4, a3
696:              and          tp, t6, ra
                  add          s11, s8, t4
                  c.nop
                  sub          a2, s2, s3
                  sub          a2, zero, t0
                  srli         a0, t2, 4
                  sllw         sp, a3, a5
                  c.addi4spn   a0, sp, 1008
                  remw         s6, gp, tp
                  rem          a3, t1, t6
                  c.slli       t1, 2
                  sll          zero, a7, tp
                  c.nop
709:              slli         a7, s9, 22
                  sra          t1, s3, s4
                  mulw         t6, s6, a5
712:              divu         t6, a0, t0
                  c.bnez       s1, 722f
                  c.nop
                  addi         s4, s4, 1928
                  auipc        ra, 119921
                  xor          zero, sp, s1
                  remu         a7, gp, t2
                  and          s5, a2, s8
                  subw         s6, t2, t1
                  remu         s3, gp, s2
722:              addi         a1, s7, 1881
                  mulw         s5, s4, s2
                  c.addi16sp   sp, -16
                  c.lui        a2, 6
                  c.srli       a1, 6
                  rem          t0, a3, t5
                  c.addi       t6, -1
                  c.and        a0, a4
                  c.addiw      s0, -1
                  c.mv         s10, a5
                  addiw        s3, a5, -225
                  bltu         a6, t6, 746f
                  remu         s10, a6, a5
                  lui          s3, 431883
                  remuw        a3, t3, s6
                  bge          zero, s3, 745f
                  srli         s0, t2, 7
                  sltiu        s5, a6, 197
                  c.srai       s1, 22
                  mulhu        s0, a1, tp
                  divuw        t4, tp, ra
                  c.and        a0, a4
                  ori          t6, t1, -437
745:              add          t6, gp, s4
746:              and          s5, t6, s2
                  c.srai       a2, 19
                  add          zero, s6, t4
                  srai         t4, t3, 48
                  and          t5, sp, zero
                  sll          s0, t3, t4
                  addw         a3, s1, a3
                  c.add        s6, s10
                  srlw         t5, t1, s2
                  or           t4, s3, s0
                  c.srli       a0, 31
                  srai         t4, s5, 25
                  srlw         s4, t3, a4
                  mulw         t4, a1, t0
                  auipc        s2, 582694
                  mulhsu       s5, t6, s4
                  mul          s7, s7, s9
                  xor          s0, t1, a2
                  slti         s11, s8, -735
                  sllw         s6, s5, s0
                  xor          s11, a1, a6
                  beq          t4, s3, 773f
                  andi         gp, ra, 1049
                  divw         a7, s0, t0
                  divuw        s11, tp, s0
                  srai         a3, t3, 7
                  nop
773:              srlw         s10, t2, a6
                  c.srai       a1, 14
                  c.li         a2, -1
                  sll          a7, s3, s9
                  xori         a7, t6, -1954
                  c.srai       a1, 15
                  c.slli       a4, 9
                  sraw         gp, s0, a0
                  and          s11, t6, s0
                  bne          ra, s8, 790f
                  remu         s0, a3, a7
                  lui          a2, 134850
                  rem          a2, t0, a2
                  remw         t5, zero, s4
                  sub          a2, a0, zero
                  c.andi       a4, -1
                  add          s6, s4, s8
790:              beq          a2, a2, 805f
                  c.nop
                  mulw         a0, a0, s10
                  srai         s7, zero, 34
                  sltiu        t1, a2, -583
                  srliw        a0, s5, 2
                  srai         tp, s5, 50
                  slt          t4, t2, a7
                  add          a7, zero, s6
                  lui          s3, 936337
                  mulw         s3, t6, s8
                  sub          a6, a6, a1
                  mul          s11, a0, a7
                  c.addi16sp   sp, 320
                  c.mv         s8, a3
805:              sltu         s5, s8, a5
                  addiw        s2, a6, -521
                  c.li         s8, 5
                  sltu         gp, t0, s1
                  c.nop
                  subw         a2, zero, t0
                  srliw        s5, t5, 27
                  sltu         t0, s7, a1
                  srai         t1, s9, 46
                  addw         a0, s3, t0
                  sll          s0, s7, s9
                  c.addi16sp   sp, 128
                  mulw         s1, a5, s3
                  srli         s5, sp, 19
                  c.or         s0, a2
                  c.slli       gp, 29
                  mulw         t0, s3, a6
                  lui          s4, 1005258
                  addiw        s8, s2, -1862
                  c.addi4spn   a3, sp, 496
                  c.addiw      s3, 17
                  divuw        a2, s10, s8
                  addiw        s0, s9, 1666
                  c.nop
                  addiw        gp, t3, 1728
                  c.subw       a3, a2
                  add          tp, sp, t6
                  srl          t0, sp, a6
                  c.nop
                  addw         s11, a1, s6
                  c.xor        a2, s1
                  slliw        a7, s11, 18
                  c.or         a3, a5
                  bge          s4, sp, 841f
                  c.srai       a1, 27
                  c.addi       t4, -1
841:              srli         a2, ra, 51
                  c.bnez       a1, 862f
                  c.srli       s1, 14
                  remw         sp, s8, t4
                  c.addi4spn   a0, sp, 384
                  c.addi16sp   sp, -16
                  c.subw       a2, s1
                  c.srai       a4, 12
                  c.addw       a4, a5
                  add          s2, s3, s5
                  sltiu        t0, s5, 419
                  srlw         sp, t5, s2
                  addw         s11, s0, sp
                  c.add        s10, s2
                  addw         a1, a0, t2
                  sra          s6, a3, a5
                  andi         t5, zero, -226
                  srli         a7, t5, 59
                  addiw        t2, tp, 954
                  c.addw       s1, s0
                  sltiu        sp, a0, 1314
862:              bgeu         s5, t4, 881f
                  bge          sp, a0, 871f
                  div          s6, s5, gp
                  c.srli       a0, 5
                  c.xor        a2, s1
                  slli         gp, a2, 21
                  sra          s1, s8, s6
                  slliw        s10, t2, 12
                  srli         t5, t6, 24
871:              c.slli       a4, 16
                  auipc        s5, 917605
                  sub          a7, s3, a6
                  c.addi16sp   sp, 144
                  add          zero, a2, a1
                  sll          s8, gp, s2
                  sltiu        t4, gp, 1228
                  sll          s2, s11, a1
                  sraw         s2, t1, t1
                  c.xor        a0, a0
881:              slliw        a4, s6, 9
                  c.addi16sp   sp, 256
                  mulw         s7, s6, t5
                  c.and        a4, s1
                  ori          t1, t5, -1324
                  slt          s6, a3, a7
                  lui          s11, 947970
                  srli         ra, gp, 51
                  c.or         s0, a0
                  addi         a1, s7, -663
                  c.and        a0, a0
                  c.and        a4, a2
                  c.mv         a0, a6
                  divw         tp, s10, t1
                  c.addw       a3, a4
                  mulhsu       s11, gp, a3
                  srli         a6, s4, 53
                  lui          s5, 1037108
                  c.addi16sp   sp, 64
                  c.sub        a3, a3
                  c.add        t6, t6
                  and          a3, s5, t1
                  c.sub        s0, a2
                  divu         t6, t5, s2
                  divw         s6, s3, s3
                  slliw        s7, a3, 6
                  nop
                  c.andi       a1, 16
                  srliw        a0, t6, 24
                  c.addw       s0, a2
                  sub          a2, zero, s2
                  lui          a3, 868317
                  ori          a1, zero, -544
                  nop
                  c.bnez       a0, 922f
                  srli         s11, t6, 28
                  xori         s11, s2, 122
                  div          a0, s6, sp
                  remuw        s5, a0, s10
                  addw         tp, a2, s4
                  add          s6, a5, a1
922:              slli         s2, a5, 1
                  nop
                  c.mv         s11, s3
                  c.addi4spn   a2, sp, 32
                  sraw         s11, t3, s0
                  slliw        t6, a0, 4
                  beq          s5, s10, 941f
                  blt          gp, t2, 936f
                  bltu         t4, t3, 941f
                  add          s7, s8, t2
                  srl          a3, s11, s4
                  add          s5, gp, s5
                  c.slli       ra, 8
                  remw         a6, s0, t2
936:              c.nop
                  c.beqz       a3, 943f
                  slt          a0, zero, tp
                  nop
                  mulhsu       a1, a0, a4
941:              mul          a3, t5, t0
                  addw         s1, a7, tp
943:              div          s2, t5, a0
                  remu         t2, t0, t2
                  bltu         t3, s7, 959f
                  srli         s5, t0, 56
                  xori         a1, t4, 907
                  mulh         a4, a0, t6
                  c.addw       a0, a2
                  divu         zero, s1, s5
                  sub          s6, a3, a5
                  c.andi       s0, 25
                  c.addi16sp   sp, -16
                  srl          a3, t4, zero
                  c.li         a2, -1
                  sltiu        t4, a3, 59
                  c.srai       a3, 14
                  remuw        gp, s9, a4
959:              c.slli       a1, 15
                  remu         s7, s2, t4
                  beq          a1, s2, 979f
                  add          tp, s0, s6
                  rem          a2, t5, ra
                  divw         s11, gp, a4
                  c.nop
                  mulh         t5, a3, t3
                  srlw         a7, sp, s8
                  mulhsu       s5, a3, t1
                  bge          s10, a1, 972f
                  remuw        sp, sp, a4
                  xori         a0, zero, -1367
972:              c.nop
                  c.lui        a3, 2
                  sll          a2, zero, ra
                  srai         ra, s0, 13
                  srai         s5, t5, 47
                  c.lui        s8, 6
                  srai         t6, a7, 36
979:              slliw        s8, s6, 23
                  remu         s4, gp, s2
                  c.sub        a2, a3
                  sub          t1, s11, s7
                  c.addiw      a0, 11
                  sra          sp, s3, zero
                  srlw         zero, a5, s6
                  bgeu         a5, t5, 995f
                  mulhsu       a0, t4, a7
                  srli         s2, t2, 30
                  divu         a2, ra, a3
                  sub          a7, s8, t6
                  divu         s3, s4, t0
                  c.subw       s0, s1
                  c.bnez       a1, 994f
994:              slti         t5, a0, -494
995:              sub          s1, t0, tp
                  bgeu         t0, s5, 1008f
                  srlw         s3, a1, s9
                  mulhu        s8, s4, a2
                  bltu         s6, t3, 1005f
                  subw         t5, sp, a5
                  c.nop
                  c.andi       a3, 4
                  c.xor        a2, a4
                  c.bnez       s0, 1024f
1005:             slti         gp, a3, 769
                  c.addw       s0, s0
                  c.xor        a3, s0
1008:             sltu         t0, a0, sp
                  divuw        s4, a1, a5
                  sra          s3, t4, t3
                  sll          tp, s5, a4
                  mulhsu       t0, sp, t2
                  xor          a1, gp, t3
                  slli         tp, s6, 37
                  c.addi       t5, -1
                  bne          s3, s1, 1020f
                  c.or         a2, s1
                  mulw         a7, tp, s6
                  sraw         s3, s11, s4
1020:             mul          a7, s9, t6
                  c.bnez       s1, 1031f
                  addi         a0, a2, -767
                  add          tp, a0, s5
1024:             c.srai       s1, 14
                  slti         s8, t4, -1487
                  la           t2, amo_0+48 #start riscv_lr_sc_instr_stream_1
                  mulw         s11, a1, t5
                  div          s8, s2, t6
                  c.add        a1, a2
                  addw         ra, t4, s1
                  c.addw       a2, a3
                  srl          sp, s10, s9
                  remu         a4, a3, s0
                  addw         sp, s6, a1
                  srai         a2, tp, 8
                  lr.w.aq       s0, (t2)
                  mulw         s2, t1, s2
                  sc.w.aq       s3, s4, (t2) #end riscv_lr_sc_instr_stream_1
                  or           sp, s4, a5
                  bgeu         s9, s11, 1044f
                  and          s4, a3, s2
                  c.xor        a2, a4
                  blt          sp, s7, 1038f
1031:             auipc        gp, 800306
                  srliw        ra, t5, 27
                  c.and        s1, a4
                  ori          s8, zero, -241
                  sraw         a3, a4, t4
                  mulhsu       s10, s4, t1
                  div          s11, ra, a6
1038:             c.li         a1, -1
                  div          s5, s10, s6
                  xor          s2, a4, a3
                  andi         t4, t0, -372
                  bne          a5, s7, 1059f
                  mulw         ra, a2, tp
1044:             c.addi       s4, 4
                  c.xor        a0, s0
                  bltu         t6, t2, 1064f
                  divuw        a6, s1, s9
                  subw         s6, a0, tp
                  mul          zero, t0, ra
                  mulhu        a1, s3, a2
                  slliw        s6, s7, 2
                  divw         s5, t5, a6
                  c.and        a0, s0
                  c.addiw      s10, -1
                  divw         a3, t5, s8
                  mulh         s4, a5, sp
                  slliw        s7, a2, 31
                  slt          gp, zero, s6
1059:             xori         t0, t1, -1759
                  divw         s4, t0, t4
                  slti         a2, t3, 1446
                  mulhsu       a0, s8, sp
                  subw         s3, a4, t4
1064:             ori          a4, s11, 177
                  mulhu        gp, gp, a1
                  mulhsu       s0, zero, s6
                  andi         s1, s5, 1385
                  addw         t6, tp, s9
                  xori         s11, sp, -1581
                  ori          t6, s0, 51
                  addi         ra, s6, 604
                  mulw         a3, s8, t3
                  c.addi16sp   sp, -16
                  slti         zero, s6, 464
                  xori         s2, s5, 1876
                  c.mv         s6, a3
                  remw         s11, a1, s2
                  divw         sp, s9, t5
                  c.nop
                  c.srli       a3, 2
                  add          s1, sp, zero
                  c.addi4spn   a3, sp, 816
                  c.srai       s1, 30
                  andi         a4, a7, -1953
                  addw         t6, a7, s9
                  c.andi       a0, 10
                  srli         t2, ra, 29
                  srliw        a3, s5, 3
                  slt          s5, sp, t2
                  nop
                  c.or         a1, s0
                  addiw        s11, a4, -152
                  mulh         a7, t4, gp
                  slli         a7, t1, 58
                  srliw        t1, t0, 13
                  or           gp, sp, a6
                  ld           s8, 8(s9)
                  auipc        a3, 357837
                  c.nop
                  sltiu        s4, s9, -150
                  addi         s9, s9, 104
                  lui          s1, 522219
                  c.subw       a0, a1
                  c.and        a3, a4
                  srlw         s4, a0, t0
1888:             addi x22, x24, 0
1888:             c.jalr x22
sub_5:            divw         a6, s2, t2
                  c.li         s1, -1
                  mulh         t1, gp, s1
                  c.lui        s4, 18
                  srli         a0, a4, 26
                  addi         s9, s9, -120
                  remuw        ra, a7, zero
                  remw         t4, t6, sp
                  sd           s8, 8(s9)
                  c.or         a4, a3
                  c.srli       a0, 31
sub_5_1:          jal          s8, 8f
0:                c.j          9f
1:                c.j          11f
2:                jal          t1, 16f
3:                jal          t1, 10f
4:                jal          t1, 14f
5:                jal          sp, 3b
6:                jal          t1, 7f
7:                jal          t5, 5b
8:                c.j          13f
9:                jal          s5, 12f
10:               c.j          15f
11:               c.j          4b
12:               jal          a6, 1b
13:               c.j          6b
14:               jal          ra, 2b
15:               jal          t1, 0b
16:               c.addi       s8, -1
                  la           s2, region_1+1009 #start riscv_load_store_rand_instr_stream_0
                  c.addi16sp   sp, -16
                  mulhsu       t1, a2, a4
                  sb           s2, -68(s2)
                  sb           sp, -10(s2)
                  divw         s3, s9, t5
                  lbu          a1, -59(s2)
                  lb           sp, -209(s2)
                  lb           a0, 218(s2)
                  lhu          a0, 249(s2)
                  sw           tp, 147(s2)
                  mul          zero, a2, sp
                  lb           a6, 29(s2)
                  sllw         s10, s8, t0
                  sb           a1, 236(s2)
                  sh           s1, 119(s2)
                  lb           a1, -34(s2)
                  sh           t3, -191(s2)
                  lb           a2, -40(s2)
                  mulw         a4, a0, s7
                  sb           t5, 20(s2)
                  srliw        gp, s6, 26
                  lbu          a1, -51(s2)
                  and          s5, sp, s2
                  sraiw        t2, s3, 23
                  sb           sp, 180(s2)
                  lb           ra, 250(s2)
                  srlw         a4, a3, tp
                  c.add        s3, s8
                  sb           s2, -186(s2)
                  srlw         s7, a5, t3
                  xor          s1, t0, t5
                  lhu          a0, 205(s2) #end riscv_load_store_rand_instr_stream_0
                  la           t1, region_1+1418 #start riscv_load_store_hazard_instr_stream_0
                  lb           s8, 13(t1)
                  lbu          a3, 13(t1)
                  lb           s6, 13(t1)
                  sb           t3, 13(t1)
                  lbu          t0, 13(t1)
                  lbu          s3, 13(t1)
                  lbu          t6, -8(t1)
                  sh           s2, -8(t1)
                  lhu          a0, -46(t1)
                  lh           s0, -46(t1)
                  sb           t0, -21(t1)
                  sb           s5, -21(t1)
                  sh           sp, 0(t1)
                  c.srai       a1, 16
                  lhu          s8, 0(t1)
                  xor          s6, sp, s11
                  sb           tp, 0(t1)
                  nop
                  lbu          s10, 0(t1) #end riscv_load_store_hazard_instr_stream_0
                  la           a1, region_1+995 #start load_store_instr_stream_3
                  la           gp, region_1+223 #start load_store_instr_stream_1
                  la           sp, region_1+1412 #start load_store_instr_stream_0
                  la           t2, region_1+1594 #start load_store_instr_stream_2
                  lb           a7, 195(gp)
                  sb           t6, -16(a1)
                  lb           s0, -33(t2)
                  sh           t4, -101(gp)
                  lh           s5, -4(t2)
                  lb           s10, -4(a1)
                  sh           a1, 10(sp)
                  lbu          t4, -10(a1)
                  lbu          s7, -53(t2)
                  sb           sp, 2(a1)
                  sb           t2, 151(sp)
                  sb           a6, -16(a1)
                  lhu          ra, 147(gp)
                  lbu          s11, 123(gp)
                  lb           a4, 54(gp)
                  sb           t1, 57(sp)
                  lb           zero, -53(t2)
                  lh           s6, 64(t2)
                  lh           s10, -5(a1)
                  sb           s8, 238(gp)
                  lb           a6, 4(a1)
                  lb           s8, 216(gp)
                  lbu          s1, -15(a1)
                  lb           s8, -251(sp)
                  lhu          s3, 155(gp)
                  lw           tp, 50(t2)
                  sw           s2, 156(sp)
                  lb           s5, -1(a1) #end load_store_instr_stream_3
                  lbu          t0, -100(gp)
                  sb           t5, 190(gp) #end load_store_instr_stream_1
                  lb           a7, 31(sp)
                  sb           s3, -43(t2) #end load_store_instr_stream_2
                  lb           s7, 236(sp) #end load_store_instr_stream_0
                  la           s5, region_1+1155 #start load_store_instr_stream_0
                  lbu          gp, -25(s5)
                  la           a2, region_0+1886 #start load_store_instr_stream_1
                  lbu          t6, -17(a2)
                  lb           a6, -29(s5)
                  lhu          tp, 57(s5)
                  lhu          t0, 6(a2)
                  lb           t5, -16(s5)
                  lb           s6, -35(a2)
                  lw           t6, 53(s5)
                  lbu          t2, -104(a2)
                  lwu          sp, -46(a2) #end load_store_instr_stream_1
                  lw           s4, 17(s5) #end load_store_instr_stream_0
                  c.srli       a1, 11
                  lui          s4, 39404
                  c.mv         t2, a4
                  lui          t2, 526876
                  slti         ra, s5, -1401
                  c.and        a0, a2
                  c.addw       s1, a5
                  c.nop
                  remu         a1, t0, s10
                  bltu         t6, a3, 12f
                  auipc        a2, 387113
                  srliw        s2, sp, 9
12:               c.subw       s0, a0
                  sraiw        sp, t0, 31
                  srl          a2, s7, s10
                  slti         t4, s1, 1090
                  subw         a6, sp, a7
                  srl          a7, t2, t6
                  c.addi       a3, -1
                  remw         t1, s5, a6
                  la           tp, region_0+1697 #start riscv_hazard_instr_stream_0
                  andi         s0, s2, 811
                  sraiw        t5, s1, 9
                  sb           t0, -59(tp)
                  xor          t0, t0, t5
                  c.srli       s1, 1
                  lw           s0, -37(tp)
                  srliw        s2, s1, 19
                  addi         t5, t0, -502
                  xor          s2, t5, t0
                  c.addw       s0, s0
                  mulw         t2, t2, s0
                  c.addi       t0, 3
                  sb           s2, 18(tp)
                  remu         s1, s1, s2
                  lb           t5, -46(tp)
                  slti         s0, s0, 17
                  lh           t0, 13(tp)
                  c.and        s0, s1
                  c.subw       s1, s0
                  slti         t5, t0, -1606
                  xor          t5, s0, s0
                  lbu          t5, -8(tp)
                  mul          t0, t0, t5
                  mul          s1, s0, t5
                  slli         s0, t5, 2
                  c.mv         s2, t2
                  lhu          s0, -59(tp)
                  sb           t2, -27(tp)
                  lb           s2, -22(tp)
                  c.lui        t0, 14
                  addiw        t0, t2, -1768
                  lhu          t0, -59(tp) #end riscv_hazard_instr_stream_0
                  addiw        t4, a0, 920
                  c.addi16sp   sp, 416
                  lui          t0, 752963
                  lui          s8, 896926
                  nop
                  c.srai       a4, 20
                  sra          s11, s0, s3
                  c.sub        a3, s1
                  c.li         s4, -1
                  c.slli       a0, 9
                  rem          s11, s4, gp
                  srli         s5, s9, 19
                  slliw        t4, t4, 31
                  c.bnez       a0, 52f
                  and          tp, t0, ra
                  c.addi4spn   a0, sp, 784
                  sllw         a0, a5, s4
                  c.mv         sp, t3
                  divu         t6, a5, t2
                  addiw        a6, gp, -947
                  remuw        s1, t3, t1
                  divw         s4, s3, t2
                  c.sub        a3, a0
                  c.beqz       a0, 56f
                  rem          s10, s4, t1
                  mulhu        t1, s4, s9
                  c.addiw      s7, 18
                  divu         s1, gp, a3
                  bgeu         s10, t4, 65f
                  or           s2, t3, s10
                  mulhsu       s5, t6, a0
                  c.mv         a7, sp
52:               nop
                  div          zero, s10, a0
                  c.add        s2, s11
                  divw         s3, ra, s2
56:               mulhu        s6, s7, zero
                  bgeu         a4, s6, 68f
                  subw         a4, t1, a6
                  c.srli       s1, 19
                  add          gp, s8, a4
                  sraw         a0, s10, a6
                  c.srai       a2, 11
                  srli         t6, a6, 55
                  c.lui        tp, 27
65:               mulhu        s2, s10, a6
                  c.li         t1, -1
                  sra          a6, s5, t3
68:               sltu         s8, a5, a7
                  sllw         a2, a4, a7
                  c.subw       a3, a2
                  sltu         a0, gp, s5
                  div          s4, s11, a1
                  remuw        a4, t0, s0
                  subw         s7, zero, tp
                  remu         s11, ra, s3
                  div          t1, a5, s8
                  xori         s6, s0, 539
                  mulhu        a6, s8, gp
                  c.srai       a2, 30
                  c.nop
                  bne          s5, s7, 95f
                  bgeu         a6, a7, 95f
                  sraw         a4, s7, t0
                  slli         t5, tp, 15
                  blt          a4, s8, 101f
                  or           s5, a0, a3
                  srl          s4, sp, t3
                  c.sub        s1, a4
                  c.nop
                  srlw         s8, a1, s4
                  c.or         s1, s0
                  or           s5, ra, t6
                  c.nop
                  c.addiw      gp, -1
95:               lui          s6, 180244
                  c.xor        s1, a5
                  mulw         s2, a1, t2
                  c.sub        a0, s0
                  lui          s10, 557226
                  c.mv         a1, s6
101:              c.slli       sp, 29
                  sltu         ra, s4, a7
                  bgeu         ra, a5, 105f
                  blt          s7, s11, 106f
105:              xori         s6, a4, 1986
106:              c.addw       s0, s0
                  mulhsu       t1, a7, s4
                  c.nop
                  c.li         s0, -1
                  sraw         s3, t1, t6
                  remu         a4, a3, s5
                  sltu         s6, s8, s8
                  lui          sp, 667647
                  ori          a7, t5, 1893
                  divw         a4, s1, s0
                  divw         s5, s8, s4
                  addw         zero, a3, s11
                  c.sub        a0, s0
                  srli         s5, s1, 44
                  c.andi       a4, 5
                  ori          a4, s8, 1410
                  div          t2, t5, a7
                  andi         sp, s5, -979
                  srli         s3, a2, 1
                  bgeu         s10, s10, 129f
                  lui          t1, 630351
                  c.andi       a1, 27
                  c.addi16sp   sp, 208
129:              c.beqz       s1, 140f
                  or           zero, t5, t3
                  c.srai       a0, 22
                  addiw        s6, s6, 1293
                  rem          s4, s8, t1
                  srlw         a1, sp, s4
                  c.addi       sp, -1
                  sraw         a2, a4, a1
                  c.addi       a4, -1
                  beq          a2, s0, 152f
                  sllw         s11, ra, t1
140:              c.or         a1, a5
                  remu         t0, s0, a6
                  srliw        t5, t2, 5
                  divu         t4, s6, a4
                  bge          t4, s7, 161f
                  c.or         a3, a3
                  sltiu        s6, gp, 624
                  sub          s11, gp, ra
                  c.and        a0, a2
                  divu         s11, a0, s3
                  divuw        s1, t3, t1
                  sra          t0, a3, s8
152:              add          s1, t2, t6
                  c.beqz       s1, 163f
                  rem          a7, t0, gp
                  c.andi       s1, -1
                  sraiw        s2, s11, 11
                  c.slli       a6, 17
                  auipc        a3, 327259
                  c.sub        a1, a3
                  divw         t6, sp, t4
161:              remw         s3, a0, t4
                  c.srai       s1, 7
163:              srli         t4, s2, 59
                  srliw        s1, sp, 15
                  sra          s4, s2, t3
                  slti         s5, s0, 1101
                  sltiu        t0, a6, -998
                  remuw        t5, t6, a0
                  c.li         s3, -1
                  c.nop
                  c.addi16sp   sp, 288
                  c.xor        a1, a2
                  c.lui        t5, 1
                  xor          t2, t4, s0
                  srai         t0, s11, 56
                  addiw        tp, s9, -33
                  sllw         t5, s5, a5
                  c.slli       s8, 28
                  sraw         a6, s8, s9
                  c.or         a4, a5
                  sltu         t4, s2, ra
                  or           sp, gp, a4
                  divw         t4, a6, t4
                  c.add        t5, s8
                  slti         t5, ra, 1196
                  c.sub        a2, a3
                  c.srai       s0, 4
                  c.addiw      t2, 10
                  c.addi       s5, -1
                  sll          tp, a4, t1
                  srai         t5, s6, 27
                  auipc        t2, 1032173
                  srlw         a4, t5, a5
                  sra          a7, a1, a3
                  srlw         t2, gp, s3
                  mulhu        t2, s5, a1
                  c.li         s3, 6
                  div          s10, s1, a5
                  divw         a2, t4, a4
                  rem          s5, t2, s7
                  c.lui        s0, 23
                  mul          gp, a4, a2
                  bge          s2, s0, 216f
                  mulhu        a7, s8, t6
                  rem          a4, t2, t2
                  mul          tp, gp, t2
                  subw         a2, a3, s8
                  c.xor        s0, a1
                  c.li         t5, -1
                  bltu         a6, t6, 226f
                  mulh         t2, t4, s2
                  mulhu        s11, zero, s4
                  c.mv         gp, s11
                  sraw         a3, s9, a2
                  xor          s8, s6, ra
216:              bltu         s3, gp, 222f
                  sltiu        a3, s10, -36
                  c.andi       s1, 0
                  c.add        t1, t2
                  divw         s4, zero, sp
                  remu         a7, gp, a0
222:              remu         tp, sp, s11
                  divw         s3, s3, s5
                  c.addi       t6, -1
                  nop
226:              bltu         s6, s2, 245f
                  mulh         s1, gp, s5
                  c.addi       s3, -1
                  bge          a4, s7, 241f
                  blt          gp, a6, 233f
                  c.addi4spn   a2, sp, 432
                  subw         a4, a0, a3
233:              c.add        s2, t5
                  mulhu        t6, a1, t3
                  c.bnez       a2, 246f
                  add          t5, t6, a7
                  c.and        a2, a2
                  bge          sp, gp, 246f
                  c.mv         t6, tp
                  c.beqz       s1, 259f
241:              addi         a0, s5, -153
                  remu         s8, a6, s7
                  mulhu        s7, s11, t5
                  c.and        s0, a2
245:              c.and        a3, s0
246:              andi         tp, a0, -1657
                  c.srli       a3, 22
                  mulw         s11, a2, a5
                  mulw         tp, a0, t0
                  beq          a7, s7, 261f
                  mulw         a4, s9, t5
                  bgeu         a7, s5, 261f
                  c.add        s11, a0
                  sll          s0, zero, t0
                  subw         a3, a3, zero
                  remu         s4, s8, a3
                  c.bnez       a3, 276f
                  divw         gp, gp, a6
259:              c.nop
                  sraw         zero, s8, zero
261:              mul          s4, t3, a0
                  c.srli       a0, 2
                  divuw        s5, s6, s5
                  c.slli       s4, 13
                  sltu         s1, a1, s0
                  c.mv         s2, s8
                  sra          tp, s3, a2
                  c.addi       s4, 14
                  srai         sp, a0, 2
                  sll          s3, s8, s1
                  sltiu        sp, t0, 954
                  add          s2, a2, t4
                  srai         tp, s9, 23
                  divu         s6, t4, zero
                  c.li         s8, 22
276:              c.addi4spn   a1, sp, 800
                  c.addi       a0, -1
                  c.li         s5, -1
                  slt          s8, t0, gp
                  nop
                  addi         t0, s1, 1119
                  divu         a6, ra, a0
                  c.mv         gp, a0
                  sll          ra, a6, s5
                  c.addw       a0, s1
                  c.add        sp, t5
                  mulhsu       tp, s4, s9
                  c.slli       a4, 23
                  remuw        t0, s2, t4
                  c.addiw      gp, 7
                  divw         t0, s0, a3
                  srai         t0, s8, 41
                  ld           s8, 8(s9)
                  c.addiw      s10, -1
                  sraiw        t0, s4, 14
                  sraiw        a2, a3, 2
                  addi         s9, s9, 120
                  sllw         a4, a5, s4
                  remw         gp, s8, s11
                  srai         s4, tp, 55
466:              addi x10, x24, 0
466:              jalr x10, x10, 0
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
.word 0xe957ddcc, 0x50dcf85c, 0xfa8e5a1f, 0xa27b15ad, 0xe8a103dc, 0x9ef9aa6b, 0x2eb426c8, 0xd5d33268
.word 0x04bfff12, 0x5c07dbb5, 0x88f6864c, 0xaef099f4, 0xc78bc0ea, 0xb08d3197, 0xc2bb8d59, 0x531278f6
.word 0xf5278dc2, 0x799120fa, 0x51a85e66, 0xaa2b32b5, 0xa5a0f149, 0x8e303aa1, 0x8be657f9, 0x3a18ee59
.word 0xa205d8cc, 0xefc5e901, 0x1296893a, 0xf2207e82, 0xea7d8307, 0x419877c0, 0xc172693a, 0x132bb498
.word 0xd91fdc27, 0xb1068ce0, 0x25f8770d, 0x3c89fd68, 0x43744447, 0xc36e1eeb, 0x51687350, 0x1da2dd3c
.word 0x6d67d60b, 0xe1458e38, 0x9b8ca787, 0x32c543be, 0xe9bc76df, 0x6de50df9, 0xcaa96d7a, 0xfaa737a3
.word 0xcc6ad6bf, 0x7eba7221, 0xb998f36c, 0x42f8eb1a, 0xce56a461, 0x8dba3784, 0x1868e1b8, 0xca2cde5c
.word 0x48640828, 0x4697d4e2, 0x6d610eea, 0xae7a4ed4, 0x5bc950e3, 0x2e7be5eb, 0x79121902, 0xd48b7f6a
.word 0x594d5678, 0x949e714e, 0x0d582fe2, 0x08b997a3, 0xe0c202f7, 0xf601ff43, 0x706b9c22, 0xf6a92790
.word 0x50bb8581, 0x22fc0df1, 0x67aa6637, 0x08115586, 0x5255ed04, 0x6448c6bc, 0xba8a232e, 0xbceefafe
.word 0x4715bf67, 0xf6146e21, 0x69844ae5, 0x7a669c5f, 0x62e1ad51, 0xa0e3393a, 0x6c32ef5c, 0xd36ad622
.word 0xec7e91ea, 0x4dabcd8f, 0xb8a933af, 0x3113a4e0, 0x717e89f6, 0x007df186, 0x7f1aa4c1, 0x7e2cfc50
.word 0x4718454f, 0xf21ca89c, 0xfa2669ea, 0x208ce668, 0x99d55713, 0x96616902, 0x62be7c13, 0x7a80a7bb
.word 0x509aedde, 0x3501824c, 0xd8fdb945, 0x435ab082, 0xb4af21d8, 0x339eecef, 0x8dc10f53, 0x80e5b832
.word 0x3ade53ed, 0x90696ffa, 0x55adb860, 0x04f19ee9, 0xc04c0f96, 0xcd8f10d4, 0xe193d8b3, 0x6cb5a731
.word 0xfb24279c, 0x6c7d1eef, 0xf0715344, 0xf813fe23, 0xbaec1a4e, 0x2c394a11, 0x2374a4c3, 0xf9b69c27
.word 0x9bf1a86a, 0x41eaf322, 0x4b0a2abb, 0x2147cdeb, 0xa21c86f1, 0x81ef214e, 0x46eab9c4, 0xf6c2cbd3
.word 0x06780ed7, 0x0fa95f34, 0xb6701172, 0x677f3c70, 0x22a9c7e0, 0xf58ff551, 0x1f0a4838, 0xb1c7e826
.word 0xbfc5f63c, 0x549ee285, 0xfc15f3c2, 0x5985722f, 0x6d379a07, 0x7db9a8df, 0xce261a34, 0x7e1253be
.word 0x785b0135, 0x75ec4b60, 0xa0f2ee80, 0x4495149d, 0xb5e3cfb7, 0xea2254c8, 0xd89d9975, 0x5b8783b3
.word 0xb6348787, 0xe65968e4, 0xfa6a789e, 0xb9ad4c2d, 0x3b8a7845, 0x4b73d54e, 0xa8df2bb4, 0xa248b154
.word 0xb6121b55, 0x5dec9f92, 0x9281f403, 0xb1db54fd, 0x58508b39, 0x28926881, 0x22c8ed78, 0x00eb775d
.word 0x3b97b19c, 0x76b975cc, 0xd3f19d59, 0xfcd32cfd, 0x8250a08a, 0x9d959594, 0x6697385f, 0xc50329ae
.word 0x6f7f1429, 0x58598ff6, 0x584e2b9c, 0xea3ac9f2, 0xd42a2bb2, 0xcf93ed0e, 0xba6638c2, 0xb9460098
.word 0x3fdf0859, 0x1256246a, 0x63d85159, 0xd573ab8f, 0xe69fba09, 0x8cc9c0e2, 0x054a545b, 0xb5bdf58c
.word 0xddcdd7a8, 0xe215865a, 0x5710e2a7, 0x5ea61b5f, 0x081e4572, 0xc5f6e9d6, 0x7cf4a915, 0x2bb90a62
.word 0x1410130d, 0x286382c4, 0x3dccc143, 0xa3facef9, 0x26b38121, 0x5a3f0175, 0xbf46624a, 0x80a4bc48
.word 0x637f534c, 0x401d8351, 0x6ebdec04, 0x8e2b9d4d, 0x4dbc521e, 0x3ae64949, 0x6d10af60, 0xd2544ebc
.word 0xbc2a7200, 0xc476635f, 0xdd28e701, 0x210fd1e2, 0x057a3030, 0x4ff0e0a0, 0xd9ec3052, 0x9907f587
.word 0xcba0176e, 0x4e14a549, 0xfdd193cf, 0x480da061, 0x8dba1083, 0xd9566e78, 0xa7cd86f0, 0x18a6eccb
.word 0x48884337, 0xcccebef8, 0x8874008c, 0x1b5ccb69, 0xa8556a03, 0xddf87de3, 0xb738680a, 0x32d1ddda
.word 0xbddf32d8, 0x2ce64b48, 0xaf4d65bb, 0xbb7a0ace, 0x54cb248c, 0x7ef80209, 0x63d2fd9f, 0xe56024a2
.word 0x04951f15, 0x62d0b71d, 0x776a63a1, 0x7bbc2950, 0x31ce22fe, 0xedaaa86c, 0x5843f98c, 0xdc445e0f
.word 0xad72a374, 0x21e61de7, 0x5d9af031, 0xb5dd79b8, 0x1d158790, 0xe9354523, 0x6f07d7c7, 0x685e8a8e
.word 0xa64e00ad, 0x8b6002e9, 0x1b33d9a6, 0xeea12d5d, 0x74d8bbd8, 0x715e7264, 0x23fa4f3a, 0xafe31c28
.word 0x46b876e9, 0x5470ef35, 0x169eb1cc, 0x4d71aca1, 0x925a8ca8, 0x9e45f13f, 0xde53bda4, 0xf685e6b9
.word 0x9194b9d8, 0xf2fde696, 0x798e41ec, 0x80426d6e, 0xd3e6b554, 0xa206dc7e, 0x8c612ba5, 0x1a4edbdd
.word 0x94aa6a58, 0x1c37cb6f, 0x8785ac79, 0xfd291889, 0x99925049, 0xf12321a1, 0x8fb73a09, 0xb13c761d
.word 0x2e7d2f6c, 0x6f1ab888, 0xd7248212, 0x821f4f7e, 0x26521559, 0x43aed084, 0x83ccbd4c, 0xcd96138b
.word 0x763b2343, 0xf59a4cee, 0x5a7560fe, 0x26a24d70, 0xebcb6496, 0xfa89d045, 0x45d56ae7, 0x92a0d491
.word 0x43bbd534, 0x8f79c299, 0xddb75db5, 0x4d709c85, 0x5b287060, 0x0a10bbe7, 0x6b5aec5b, 0x413973c7
.word 0x3c56ff37, 0x3a67362e, 0xd3d08c4e, 0xdd820a90, 0x79bb8ed3, 0xc93546de, 0x46894375, 0x78a8d561
.word 0x8764b0bb, 0x19c10e87, 0x285629ae, 0x8ba86b73, 0x80018b28, 0x4f324a65, 0x539e6d34, 0xaa547954
.word 0x79423a2b, 0x0b7141e0, 0x8069cea9, 0x23a31bc7, 0x30e66eea, 0x5fb02521, 0x51363599, 0x12c04b42
.word 0x66f7c44f, 0xbc9dc079, 0xb1a96f5d, 0x338aebc4, 0x0f2b9796, 0xf4c9db84, 0x8cb270a3, 0xdac5faa0
.word 0x590ce293, 0xc118dca2, 0x640954e9, 0x74019960, 0xf1eb7382, 0xe5a0a5ec, 0xe9cb4feb, 0x946527cc
.word 0x887373e3, 0x83cc1eaa, 0x5c46d2ce, 0xce3325e0, 0x08b2ed1c, 0xdd61b79b, 0x782fcba4, 0xb8c8f4d3
.word 0x9ff9795e, 0x2ae979d7, 0xeca50bf2, 0x266d8009, 0x3f4ded4a, 0xdf7d831c, 0x5c8e900e, 0xa14f94cc
.word 0xc1b197bb, 0x53fd48af, 0x3000bcb9, 0x3fcf14b2, 0xb4f52e28, 0x258e5ebd, 0x0d8795c1, 0xcf306840
.word 0xa8f7f807, 0x7cae0add, 0x86d0c0d9, 0x838dccc6, 0x2a140aae, 0xa4c41a4c, 0x73c266e3, 0xa17a6bce
.word 0x86b82c4f, 0x13cc3ff5, 0x2e3f298b, 0xe98b4a4a, 0xea583712, 0xe364768f, 0xf08f20bd, 0x09e0ef42
.word 0xc5ba70fd, 0xe71a39bc, 0x8eeb1f45, 0x59df08f7, 0xc5981f81, 0x91a90023, 0xfae61b8e, 0x6f1eaedb
.word 0x3a56734b, 0x23561678, 0x7828ef68, 0x0cb5571f, 0x7c232fb4, 0xc08cdc8e, 0x0d7f8839, 0x283152a0
.word 0xa7bc9ef2, 0x8379ec06, 0xff7e7654, 0xda6c67fc, 0xe71b570c, 0x7b92fa67, 0xe8e8fdc9, 0xab125448
.word 0x967f7d39, 0x493f657e, 0xb22af0ff, 0x60b8ea36, 0xa2d3b552, 0x7e5fb6e4, 0x7a8457c6, 0x5d8598d0
.word 0x809470fc, 0x0f960a1d, 0x1c656cde, 0x97214ef5, 0x54608d0f, 0x5379dd05, 0xac243559, 0x3e4a392f
.word 0x2b36ede7, 0xae65f662, 0x4d6be482, 0x6f563181, 0x96d5fc53, 0x0a84effa, 0xfad71b38, 0x931042a6
.word 0x073629cf, 0x0f946781, 0xa0d2fc61, 0x61ac4a50, 0x56f8f0ec, 0x6d5155fa, 0x775cbfd8, 0x17fd2dee
.word 0x547f0e64, 0x68f2fcdd, 0x91725d15, 0xd9856056, 0x8c920daf, 0x7951f97d, 0xc7187b4f, 0xc0adf347
.word 0xb648639c, 0xe6a54b11, 0x3b6f7c37, 0x053f0100, 0xbb7008a8, 0xd5850dfe, 0xa98e2045, 0x269d3e0c
.word 0xd780e69d, 0xd01b20e2, 0x6602b1f7, 0xa6428357, 0xe0eb0048, 0xd962142f, 0x0c2961b9, 0x6b9b2e1c
.word 0xb26fbde2, 0x4f9f6aec, 0x94957904, 0xc483767d, 0xc3c1a77a, 0x930a1139, 0xf138e539, 0xd6063f6e
.word 0x414bc0b7, 0x5e838fbd, 0x3139accb, 0xceb72419
.section .region_1,"aw",@progbits;
region_1:
.word 0x70899074, 0xccf373be, 0xc5b60c7d, 0x9af80434, 0x000b0744, 0x29349dc9, 0x840255f7, 0xb320c751
.word 0xae88d1a3, 0xcd208081, 0x156d9c04, 0x3503679a, 0xa186ebff, 0x295bd8a8, 0x23a2f0ec, 0x8d3ed4bd
.word 0x5a1aab41, 0xceb65527, 0xa0a0d20c, 0xa7459c33, 0x46fd1a98, 0x964404c7, 0x7b952e3e, 0x2caf0f9c
.word 0xaa1badb4, 0x79ec6346, 0x6232d956, 0x82bb6b21, 0x9e5f4803, 0x0b682b14, 0x0a4b297d, 0xfd27a3e6
.word 0x82dede0d, 0x88ab7083, 0xb6037c96, 0x0952ea9e, 0x2d0acd04, 0xd8c8acae, 0xacb13a6e, 0x8b08e0c0
.word 0x413f600c, 0x89954b6e, 0x0622a3a2, 0xc5e253b9, 0xeb039c5a, 0x237b0849, 0x8ad6b429, 0x8383768b
.word 0x0f9050f6, 0x0bd2341d, 0x96b1ef2d, 0xd043ffac, 0x0e96ee2a, 0x2d55193e, 0x1ceda9d2, 0xbb4b019a
.word 0xae83be12, 0xc738ffd8, 0x4d479f79, 0x015fbcd7, 0x34452e38, 0x643c3125, 0xe31d64e0, 0xff3ef509
.word 0x00633e82, 0xe6082d95, 0x3ef530bc, 0x4b1e16b8, 0xac6247e6, 0x3a23902b, 0x054d3612, 0x23fba5c0
.word 0x89660537, 0x6de36f9a, 0x3a5bbf82, 0x7ff91676, 0xe5fd31fb, 0x1d9d3f24, 0xd5325b6c, 0xd7ff74cd
.word 0x78d0fad6, 0xe967c619, 0x82039fdd, 0x0224c7af, 0x641cc878, 0x5c5b9119, 0xff9e0860, 0xf2f03bba
.word 0x6a18c0e8, 0xbc1a34dd, 0x1095539b, 0x1702f6e1, 0xa3ee0b7c, 0x3bd585c3, 0x5b73fa69, 0xe3425cf7
.word 0x38520bca, 0x424f6c47, 0x95e7a7ae, 0xb85e5177, 0x6626eda0, 0xa03faeab, 0xaa5bfda6, 0x9ca6a5de
.word 0xd9bf4dd3, 0x0aeed815, 0x971590a7, 0xea9e742c, 0x74162de8, 0xa17763d1, 0x8908edf3, 0xbe203040
.word 0x3892e1d6, 0x740aaa12, 0xb8f9ab29, 0x03fb50a3, 0x83d67ae7, 0x6b205ce0, 0x8d2f9743, 0x7b79a9cb
.word 0x113a61d7, 0x6f81c82e, 0x4165aed5, 0xb2c15974, 0x7689887f, 0xc84c9d75, 0xf801b269, 0x46975075
.word 0xef8de600, 0x67e9d7a2, 0x5da4ef4b, 0x5d6f187c, 0x5cf64051, 0x909f1c7b, 0x4d9bf784, 0xae239db5
.word 0x64bfd01c, 0x52f6ed65, 0xdbe90317, 0x8053ca61, 0xe16ffcde, 0x867c8185, 0xa8fa876d, 0xe351d55d
.word 0x32478c5d, 0xcec71c91, 0x8eb19419, 0xb874a5a5, 0xcf6095ff, 0x612d6a5d, 0x152b79a5, 0xafd92dc5
.word 0x1492a5e3, 0x39c8aedc, 0x80c7ad1c, 0x428c4c52, 0xfe5d6921, 0xbaa9b228, 0x8c32e359, 0x8976ff3d
.word 0x33dec2f5, 0x4a479e4c, 0x98a1cf1a, 0x870cba38, 0x43e826e2, 0x26f9abb2, 0x6cdabcb1, 0xef2f9ec8
.word 0x981581ba, 0x52e8711d, 0x1bdddf80, 0xa5fbd59a, 0x31c2dcc0, 0x30fe38b6, 0xaa69e133, 0x377faa60
.word 0x586277f1, 0x6d0c653a, 0xeaba9d6c, 0x1e708754, 0x6cede25f, 0xb2dc4d1f, 0x9962f1b6, 0xd5132c97
.word 0x99d1e433, 0x06216c3f, 0xa45a9755, 0xd591fec9, 0x3c38da7a, 0xd9cfa0fd, 0xfed530a2, 0x1cc41737
.word 0x9d99622e, 0x47181bf1, 0xc7cdbdb4, 0xa4b79caa, 0x16d91659, 0x15692a49, 0x7849ca3d, 0x67b201bd
.word 0x96459dca, 0x1289eb9d, 0xd9b332dc, 0xf6c0051c, 0x5a444b2e, 0x9ad730c0, 0xcd924b50, 0xa8902b2d
.word 0x1e462ad4, 0x093b1b7c, 0xa22b65bd, 0xcb57a2ae, 0x7bfbe345, 0x2a611cab, 0xf9bd48a2, 0x8e14e90d
.word 0xa69b8741, 0x13df5529, 0x650d3ecd, 0xc9389f6c, 0x4aa802ba, 0xeed902fe, 0xdd3260d2, 0x5bc981a9
.word 0xc51b78ae, 0x1f4e185c, 0x7fac6f38, 0x1f0f48db, 0x09466443, 0xec267b46, 0x3320c02d, 0x446efa2a
.word 0xc80b8ae9, 0xf9572549, 0xa75bda83, 0x1337af4f, 0xf78e5b73, 0xd51467cc, 0x5238c9f8, 0xdb812eae
.word 0xcf76a843, 0xe3753a45, 0xf6fdd381, 0xd125a560, 0x5c6688c8, 0x923c028d, 0x0ad11372, 0x0a803cd5
.word 0x988c47a4, 0xcf9e9ec3, 0xfd13a7f8, 0x2f23c3f6, 0x8a48a4d5, 0xbf3b0cc4, 0x2736ecbd, 0xe171cb31
.word 0xa310e0ca, 0x69ffa696, 0x7e2a998d, 0xe2bb2487, 0x8b4cb399, 0x5e4f2a51, 0x40757cd1, 0x6ee4b6e5
.word 0x4a12c67e, 0xdae94efc, 0xf8a7dfc9, 0xfa2d08ba, 0x1db40e23, 0x94b80ec8, 0xa25d823c, 0xad948aef
.word 0xa76451ee, 0x84365f2d, 0x99db8a37, 0x33cfd90c, 0x4f00d95b, 0xb35c08bc, 0x2dbebd6e, 0x073e6540
.word 0xb298a571, 0xda84cad9, 0x36707fb6, 0x78f501c8, 0x6e7c4074, 0xf900884c, 0x8d10fd39, 0x5f75ab0e
.word 0xde723d85, 0x22bacbfc, 0x38c4bb91, 0xa66048e6, 0x49c71bf6, 0x66b3cb5d, 0x8f5e1782, 0x50d0ceb8
.word 0xc0702be5, 0xbc746272, 0xc6cea764, 0x9e2b2ca7, 0x04135f02, 0x444bb9d7, 0xec770949, 0xfdcb60e9
.word 0x6667ef49, 0x20ab36fa, 0xc4dfae19, 0x0b5ffa51, 0x02aeaf31, 0xfb0c64b7, 0xbb494701, 0x0679d2dd
.word 0xa49601dd, 0xbb1d4843, 0xc0f17fa6, 0xf4ced6e2, 0x1be55afc, 0x72af0c4e, 0xb16374e6, 0xeb50d117
.word 0xfe8cf922, 0xb2dc7e85, 0x2cc69075, 0xe09292a9, 0x044f2533, 0xa1b62afc, 0x9c80851e, 0x966a7777
.word 0x8f7cf2b7, 0x536b82d7, 0x3b81a48f, 0xb27ff0e0, 0x91332421, 0x1c1222cd, 0x9d352704, 0x8c3b6fad
.word 0x8c135a19, 0xb0fb38ae, 0x01fc2f60, 0x39c367fa, 0x46dc0274, 0x0589b8d9, 0x97bb112b, 0x0516f207
.word 0x78a2af63, 0x8153a5b2, 0xa6e59269, 0xa632471b, 0xc9c3323a, 0xfc0ab181, 0xc193d806, 0x24e97c4c
.word 0x38408655, 0xf9a8642d, 0x468ddb62, 0x80546f43, 0xfde004b8, 0xb1340dac, 0xe812d496, 0xa6a360da
.word 0xe477435d, 0xfccaa2bf, 0x55725245, 0x4db9c04b, 0xb1e2ec3e, 0x862dba85, 0x01285e3a, 0xe1980f6d
.word 0x9ef8638b, 0x634c591f, 0x5b5af018, 0xb229f6d8, 0xa932cde3, 0x003d2171, 0xde3596ed, 0xa0ab86d7
.word 0x63fdda72, 0x04e708b6, 0xf549d204, 0xd8205d02, 0x0f67068a, 0x9a060e2b, 0x2e4db836, 0x6b30bc4b
.word 0x22e55641, 0x70a68a80, 0xaa3ceee3, 0x397a401c, 0x4f8d38a1, 0x6a42d004, 0xd998b1ab, 0x69b28ea2
.word 0x9bc93b92, 0x086b7854, 0x079157d5, 0x18cf173b, 0x4887c1ea, 0x4a5065d3, 0x126fc486, 0xa80e279c
.word 0x5c941509, 0xfc1307c2, 0x9ad16a0a, 0x8d39907a, 0x1d1f541d, 0x2b20075b, 0x646112e7, 0x8f3abf80
.word 0x3deb5a86, 0x6ddc59f4, 0x84aa8ec9, 0x0a5e89ca, 0xa23526c8, 0x1d78dec7, 0xdd34d1c9, 0xa1048016
.word 0xf3f82dad, 0xb8d18fc0, 0x9d2f859d, 0x4a01a3c2, 0x5e14df96, 0x0db51dd5, 0x32fd5698, 0x725f0b52
.word 0xd2a1f6c4, 0x5f18bf69, 0x2e4b215b, 0xcb271c3b, 0xc42ceed6, 0xf2366ea5, 0xddce8e88, 0x674337c9
.word 0x4949c36b, 0x1189b50e, 0x989e2357, 0xb2fea67b, 0xc68d922e, 0xcc3bd128, 0x96440914, 0x887dbb60
.word 0x4a63cea1, 0x02916d46, 0x7fcc0974, 0xde9bdb22, 0x623c92f4, 0xe8e1d63a, 0xa4079ec2, 0x3fd5b0ef
.word 0x381e313c, 0x0e484d90, 0x7f768100, 0x888ee9de, 0x56a558a2, 0x0f19788b, 0x8b169f5f, 0x7749fe4b
.word 0x095406f7, 0x3e9ac045, 0x7338ca41, 0x42ee1ac0, 0xc2f42039, 0x77412bea, 0xf12803b1, 0xa4033481
.word 0xfcca4b40, 0xa3b0b826, 0xb156fbfe, 0x529fd74b, 0x18b09457, 0x93d7e014, 0xc9e56b58, 0xaa5eb4a1
.word 0x6ddf803d, 0xb820e565, 0xc3512ec1, 0x6bbbce50, 0x702d9c14, 0xb0118a51, 0x3f4a17af, 0x26049ae7
.word 0x9cd83db0, 0x69651f94, 0x12b30303, 0x399b223b, 0x4d3ba8a7, 0x99d51b8c, 0x34467952, 0x35da8129
.word 0xfea05613, 0x2de8d85f, 0x67d0b437, 0xfe93823b, 0x2149bf02, 0x0a0a6de6, 0x71745dc8, 0xc6a35c03
.word 0xa55a2ef8, 0x639237e5, 0x7bb11676, 0x0f7f8adc
.section .amo_0,"aw",@progbits;
amo_0:
.word 0x2edb033e, 0x089e877c, 0xb1c52bd4, 0xdbeace62, 0x0dfa2b50, 0x002b1b5a, 0x3a135eb8, 0xc927e660
.word 0x8b2aab56, 0xedbdecb3, 0x5582def4, 0xe21ad26b, 0x3ce48a7e, 0x92f5fd56, 0xc026f326, 0x51a5bbda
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
                  sd  x25, (x15)
                  add x25, x15, zero
                  addi x25, x25, -256
                  sd  x1, 8(x25)
                  sd  x2, 16(x25)
                  sd  x3, 24(x25)
                  sd  x4, 32(x25)
                  sd  x5, 40(x25)
                  sd  x6, 48(x25)
                  sd  x7, 56(x25)
                  sd  x8, 64(x25)
                  sd  x9, 72(x25)
                  sd  x10, 80(x25)
                  sd  x11, 88(x25)
                  sd  x12, 96(x25)
                  sd  x13, 104(x25)
                  sd  x14, 112(x25)
                  sd  x15, 120(x25)
                  sd  x16, 128(x25)
                  sd  x17, 136(x25)
                  sd  x18, 144(x25)
                  sd  x19, 152(x25)
                  sd  x20, 160(x25)
                  sd  x21, 168(x25)
                  sd  x22, 176(x25)
                  sd  x23, 184(x25)
                  sd  x24, 192(x25)
                  sd  x25, 200(x25)
                  sd  x26, 208(x25)
                  sd  x27, 216(x25)
                  sd  x28, 224(x25)
                  sd  x29, 232(x25)
                  sd  x30, 240(x25)
                  sd  x31, 248(x25)
                  add x15, x25, zero
                  csrr x10, 0x342 # MCAUSE
                  srli x10, x10, 0x3f
                  beqz x10, 1f
                  j mmode_intr_handler
                  1: la x28, test_done
                  jalr x0, x28, 0

mmode_intr_vector_2:
                  addi x15, x15, -4
                  sd  x25, (x15)
                  add x25, x15, zero
                  addi x25, x25, -256
                  sd  x1, 8(x25)
                  sd  x2, 16(x25)
                  sd  x3, 24(x25)
                  sd  x4, 32(x25)
                  sd  x5, 40(x25)
                  sd  x6, 48(x25)
                  sd  x7, 56(x25)
                  sd  x8, 64(x25)
                  sd  x9, 72(x25)
                  sd  x10, 80(x25)
                  sd  x11, 88(x25)
                  sd  x12, 96(x25)
                  sd  x13, 104(x25)
                  sd  x14, 112(x25)
                  sd  x15, 120(x25)
                  sd  x16, 128(x25)
                  sd  x17, 136(x25)
                  sd  x18, 144(x25)
                  sd  x19, 152(x25)
                  sd  x20, 160(x25)
                  sd  x21, 168(x25)
                  sd  x22, 176(x25)
                  sd  x23, 184(x25)
                  sd  x24, 192(x25)
                  sd  x25, 200(x25)
                  sd  x26, 208(x25)
                  sd  x27, 216(x25)
                  sd  x28, 224(x25)
                  sd  x29, 232(x25)
                  sd  x30, 240(x25)
                  sd  x31, 248(x25)
                  add x15, x25, zero
                  csrr x10, 0x342 # MCAUSE
                  srli x10, x10, 0x3f
                  beqz x10, 1f
                  j mmode_intr_handler
                  1: la x28, test_done
                  jalr x0, x28, 0

mmode_intr_vector_3:
                  addi x15, x15, -4
                  sd  x25, (x15)
                  add x25, x15, zero
                  addi x25, x25, -256
                  sd  x1, 8(x25)
                  sd  x2, 16(x25)
                  sd  x3, 24(x25)
                  sd  x4, 32(x25)
                  sd  x5, 40(x25)
                  sd  x6, 48(x25)
                  sd  x7, 56(x25)
                  sd  x8, 64(x25)
                  sd  x9, 72(x25)
                  sd  x10, 80(x25)
                  sd  x11, 88(x25)
                  sd  x12, 96(x25)
                  sd  x13, 104(x25)
                  sd  x14, 112(x25)
                  sd  x15, 120(x25)
                  sd  x16, 128(x25)
                  sd  x17, 136(x25)
                  sd  x18, 144(x25)
                  sd  x19, 152(x25)
                  sd  x20, 160(x25)
                  sd  x21, 168(x25)
                  sd  x22, 176(x25)
                  sd  x23, 184(x25)
                  sd  x24, 192(x25)
                  sd  x25, 200(x25)
                  sd  x26, 208(x25)
                  sd  x27, 216(x25)
                  sd  x28, 224(x25)
                  sd  x29, 232(x25)
                  sd  x30, 240(x25)
                  sd  x31, 248(x25)
                  add x15, x25, zero
                  csrr x10, 0x342 # MCAUSE
                  srli x10, x10, 0x3f
                  beqz x10, 1f
                  j mmode_intr_handler
                  1: la x28, test_done
                  jalr x0, x28, 0

mmode_intr_vector_4:
                  addi x15, x15, -4
                  sd  x25, (x15)
                  add x25, x15, zero
                  addi x25, x25, -256
                  sd  x1, 8(x25)
                  sd  x2, 16(x25)
                  sd  x3, 24(x25)
                  sd  x4, 32(x25)
                  sd  x5, 40(x25)
                  sd  x6, 48(x25)
                  sd  x7, 56(x25)
                  sd  x8, 64(x25)
                  sd  x9, 72(x25)
                  sd  x10, 80(x25)
                  sd  x11, 88(x25)
                  sd  x12, 96(x25)
                  sd  x13, 104(x25)
                  sd  x14, 112(x25)
                  sd  x15, 120(x25)
                  sd  x16, 128(x25)
                  sd  x17, 136(x25)
                  sd  x18, 144(x25)
                  sd  x19, 152(x25)
                  sd  x20, 160(x25)
                  sd  x21, 168(x25)
                  sd  x22, 176(x25)
                  sd  x23, 184(x25)
                  sd  x24, 192(x25)
                  sd  x25, 200(x25)
                  sd  x26, 208(x25)
                  sd  x27, 216(x25)
                  sd  x28, 224(x25)
                  sd  x29, 232(x25)
                  sd  x30, 240(x25)
                  sd  x31, 248(x25)
                  add x15, x25, zero
                  csrr x10, 0x342 # MCAUSE
                  srli x10, x10, 0x3f
                  beqz x10, 1f
                  j mmode_intr_handler
                  1: la x28, test_done
                  jalr x0, x28, 0

mmode_intr_vector_5:
                  addi x15, x15, -4
                  sd  x25, (x15)
                  add x25, x15, zero
                  addi x25, x25, -256
                  sd  x1, 8(x25)
                  sd  x2, 16(x25)
                  sd  x3, 24(x25)
                  sd  x4, 32(x25)
                  sd  x5, 40(x25)
                  sd  x6, 48(x25)
                  sd  x7, 56(x25)
                  sd  x8, 64(x25)
                  sd  x9, 72(x25)
                  sd  x10, 80(x25)
                  sd  x11, 88(x25)
                  sd  x12, 96(x25)
                  sd  x13, 104(x25)
                  sd  x14, 112(x25)
                  sd  x15, 120(x25)
                  sd  x16, 128(x25)
                  sd  x17, 136(x25)
                  sd  x18, 144(x25)
                  sd  x19, 152(x25)
                  sd  x20, 160(x25)
                  sd  x21, 168(x25)
                  sd  x22, 176(x25)
                  sd  x23, 184(x25)
                  sd  x24, 192(x25)
                  sd  x25, 200(x25)
                  sd  x26, 208(x25)
                  sd  x27, 216(x25)
                  sd  x28, 224(x25)
                  sd  x29, 232(x25)
                  sd  x30, 240(x25)
                  sd  x31, 248(x25)
                  add x15, x25, zero
                  csrr x10, 0x342 # MCAUSE
                  srli x10, x10, 0x3f
                  beqz x10, 1f
                  j mmode_intr_handler
                  1: la x28, test_done
                  jalr x0, x28, 0

mmode_intr_vector_6:
                  addi x15, x15, -4
                  sd  x25, (x15)
                  add x25, x15, zero
                  addi x25, x25, -256
                  sd  x1, 8(x25)
                  sd  x2, 16(x25)
                  sd  x3, 24(x25)
                  sd  x4, 32(x25)
                  sd  x5, 40(x25)
                  sd  x6, 48(x25)
                  sd  x7, 56(x25)
                  sd  x8, 64(x25)
                  sd  x9, 72(x25)
                  sd  x10, 80(x25)
                  sd  x11, 88(x25)
                  sd  x12, 96(x25)
                  sd  x13, 104(x25)
                  sd  x14, 112(x25)
                  sd  x15, 120(x25)
                  sd  x16, 128(x25)
                  sd  x17, 136(x25)
                  sd  x18, 144(x25)
                  sd  x19, 152(x25)
                  sd  x20, 160(x25)
                  sd  x21, 168(x25)
                  sd  x22, 176(x25)
                  sd  x23, 184(x25)
                  sd  x24, 192(x25)
                  sd  x25, 200(x25)
                  sd  x26, 208(x25)
                  sd  x27, 216(x25)
                  sd  x28, 224(x25)
                  sd  x29, 232(x25)
                  sd  x30, 240(x25)
                  sd  x31, 248(x25)
                  add x15, x25, zero
                  csrr x10, 0x342 # MCAUSE
                  srli x10, x10, 0x3f
                  beqz x10, 1f
                  j mmode_intr_handler
                  1: la x28, test_done
                  jalr x0, x28, 0

mmode_intr_vector_7:
                  addi x15, x15, -4
                  sd  x25, (x15)
                  add x25, x15, zero
                  addi x25, x25, -256
                  sd  x1, 8(x25)
                  sd  x2, 16(x25)
                  sd  x3, 24(x25)
                  sd  x4, 32(x25)
                  sd  x5, 40(x25)
                  sd  x6, 48(x25)
                  sd  x7, 56(x25)
                  sd  x8, 64(x25)
                  sd  x9, 72(x25)
                  sd  x10, 80(x25)
                  sd  x11, 88(x25)
                  sd  x12, 96(x25)
                  sd  x13, 104(x25)
                  sd  x14, 112(x25)
                  sd  x15, 120(x25)
                  sd  x16, 128(x25)
                  sd  x17, 136(x25)
                  sd  x18, 144(x25)
                  sd  x19, 152(x25)
                  sd  x20, 160(x25)
                  sd  x21, 168(x25)
                  sd  x22, 176(x25)
                  sd  x23, 184(x25)
                  sd  x24, 192(x25)
                  sd  x25, 200(x25)
                  sd  x26, 208(x25)
                  sd  x27, 216(x25)
                  sd  x28, 224(x25)
                  sd  x29, 232(x25)
                  sd  x30, 240(x25)
                  sd  x31, 248(x25)
                  add x15, x25, zero
                  csrr x10, 0x342 # MCAUSE
                  srli x10, x10, 0x3f
                  beqz x10, 1f
                  j mmode_intr_handler
                  1: la x28, test_done
                  jalr x0, x28, 0

mmode_intr_vector_8:
                  addi x15, x15, -4
                  sd  x25, (x15)
                  add x25, x15, zero
                  addi x25, x25, -256
                  sd  x1, 8(x25)
                  sd  x2, 16(x25)
                  sd  x3, 24(x25)
                  sd  x4, 32(x25)
                  sd  x5, 40(x25)
                  sd  x6, 48(x25)
                  sd  x7, 56(x25)
                  sd  x8, 64(x25)
                  sd  x9, 72(x25)
                  sd  x10, 80(x25)
                  sd  x11, 88(x25)
                  sd  x12, 96(x25)
                  sd  x13, 104(x25)
                  sd  x14, 112(x25)
                  sd  x15, 120(x25)
                  sd  x16, 128(x25)
                  sd  x17, 136(x25)
                  sd  x18, 144(x25)
                  sd  x19, 152(x25)
                  sd  x20, 160(x25)
                  sd  x21, 168(x25)
                  sd  x22, 176(x25)
                  sd  x23, 184(x25)
                  sd  x24, 192(x25)
                  sd  x25, 200(x25)
                  sd  x26, 208(x25)
                  sd  x27, 216(x25)
                  sd  x28, 224(x25)
                  sd  x29, 232(x25)
                  sd  x30, 240(x25)
                  sd  x31, 248(x25)
                  add x15, x25, zero
                  csrr x10, 0x342 # MCAUSE
                  srli x10, x10, 0x3f
                  beqz x10, 1f
                  j mmode_intr_handler
                  1: la x28, test_done
                  jalr x0, x28, 0

mmode_intr_vector_9:
                  addi x15, x15, -4
                  sd  x25, (x15)
                  add x25, x15, zero
                  addi x25, x25, -256
                  sd  x1, 8(x25)
                  sd  x2, 16(x25)
                  sd  x3, 24(x25)
                  sd  x4, 32(x25)
                  sd  x5, 40(x25)
                  sd  x6, 48(x25)
                  sd  x7, 56(x25)
                  sd  x8, 64(x25)
                  sd  x9, 72(x25)
                  sd  x10, 80(x25)
                  sd  x11, 88(x25)
                  sd  x12, 96(x25)
                  sd  x13, 104(x25)
                  sd  x14, 112(x25)
                  sd  x15, 120(x25)
                  sd  x16, 128(x25)
                  sd  x17, 136(x25)
                  sd  x18, 144(x25)
                  sd  x19, 152(x25)
                  sd  x20, 160(x25)
                  sd  x21, 168(x25)
                  sd  x22, 176(x25)
                  sd  x23, 184(x25)
                  sd  x24, 192(x25)
                  sd  x25, 200(x25)
                  sd  x26, 208(x25)
                  sd  x27, 216(x25)
                  sd  x28, 224(x25)
                  sd  x29, 232(x25)
                  sd  x30, 240(x25)
                  sd  x31, 248(x25)
                  add x15, x25, zero
                  csrr x10, 0x342 # MCAUSE
                  srli x10, x10, 0x3f
                  beqz x10, 1f
                  j mmode_intr_handler
                  1: la x28, test_done
                  jalr x0, x28, 0

mmode_intr_vector_10:
                  addi x15, x15, -4
                  sd  x25, (x15)
                  add x25, x15, zero
                  addi x25, x25, -256
                  sd  x1, 8(x25)
                  sd  x2, 16(x25)
                  sd  x3, 24(x25)
                  sd  x4, 32(x25)
                  sd  x5, 40(x25)
                  sd  x6, 48(x25)
                  sd  x7, 56(x25)
                  sd  x8, 64(x25)
                  sd  x9, 72(x25)
                  sd  x10, 80(x25)
                  sd  x11, 88(x25)
                  sd  x12, 96(x25)
                  sd  x13, 104(x25)
                  sd  x14, 112(x25)
                  sd  x15, 120(x25)
                  sd  x16, 128(x25)
                  sd  x17, 136(x25)
                  sd  x18, 144(x25)
                  sd  x19, 152(x25)
                  sd  x20, 160(x25)
                  sd  x21, 168(x25)
                  sd  x22, 176(x25)
                  sd  x23, 184(x25)
                  sd  x24, 192(x25)
                  sd  x25, 200(x25)
                  sd  x26, 208(x25)
                  sd  x27, 216(x25)
                  sd  x28, 224(x25)
                  sd  x29, 232(x25)
                  sd  x30, 240(x25)
                  sd  x31, 248(x25)
                  add x15, x25, zero
                  csrr x10, 0x342 # MCAUSE
                  srli x10, x10, 0x3f
                  beqz x10, 1f
                  j mmode_intr_handler
                  1: la x28, test_done
                  jalr x0, x28, 0

mmode_intr_vector_11:
                  addi x15, x15, -4
                  sd  x25, (x15)
                  add x25, x15, zero
                  addi x25, x25, -256
                  sd  x1, 8(x25)
                  sd  x2, 16(x25)
                  sd  x3, 24(x25)
                  sd  x4, 32(x25)
                  sd  x5, 40(x25)
                  sd  x6, 48(x25)
                  sd  x7, 56(x25)
                  sd  x8, 64(x25)
                  sd  x9, 72(x25)
                  sd  x10, 80(x25)
                  sd  x11, 88(x25)
                  sd  x12, 96(x25)
                  sd  x13, 104(x25)
                  sd  x14, 112(x25)
                  sd  x15, 120(x25)
                  sd  x16, 128(x25)
                  sd  x17, 136(x25)
                  sd  x18, 144(x25)
                  sd  x19, 152(x25)
                  sd  x20, 160(x25)
                  sd  x21, 168(x25)
                  sd  x22, 176(x25)
                  sd  x23, 184(x25)
                  sd  x24, 192(x25)
                  sd  x25, 200(x25)
                  sd  x26, 208(x25)
                  sd  x27, 216(x25)
                  sd  x28, 224(x25)
                  sd  x29, 232(x25)
                  sd  x30, 240(x25)
                  sd  x31, 248(x25)
                  add x15, x25, zero
                  csrr x10, 0x342 # MCAUSE
                  srli x10, x10, 0x3f
                  beqz x10, 1f
                  j mmode_intr_handler
                  1: la x28, test_done
                  jalr x0, x28, 0

mmode_intr_vector_12:
                  addi x15, x15, -4
                  sd  x25, (x15)
                  add x25, x15, zero
                  addi x25, x25, -256
                  sd  x1, 8(x25)
                  sd  x2, 16(x25)
                  sd  x3, 24(x25)
                  sd  x4, 32(x25)
                  sd  x5, 40(x25)
                  sd  x6, 48(x25)
                  sd  x7, 56(x25)
                  sd  x8, 64(x25)
                  sd  x9, 72(x25)
                  sd  x10, 80(x25)
                  sd  x11, 88(x25)
                  sd  x12, 96(x25)
                  sd  x13, 104(x25)
                  sd  x14, 112(x25)
                  sd  x15, 120(x25)
                  sd  x16, 128(x25)
                  sd  x17, 136(x25)
                  sd  x18, 144(x25)
                  sd  x19, 152(x25)
                  sd  x20, 160(x25)
                  sd  x21, 168(x25)
                  sd  x22, 176(x25)
                  sd  x23, 184(x25)
                  sd  x24, 192(x25)
                  sd  x25, 200(x25)
                  sd  x26, 208(x25)
                  sd  x27, 216(x25)
                  sd  x28, 224(x25)
                  sd  x29, 232(x25)
                  sd  x30, 240(x25)
                  sd  x31, 248(x25)
                  add x15, x25, zero
                  csrr x10, 0x342 # MCAUSE
                  srli x10, x10, 0x3f
                  beqz x10, 1f
                  j mmode_intr_handler
                  1: la x28, test_done
                  jalr x0, x28, 0

mmode_intr_vector_13:
                  addi x15, x15, -4
                  sd  x25, (x15)
                  add x25, x15, zero
                  addi x25, x25, -256
                  sd  x1, 8(x25)
                  sd  x2, 16(x25)
                  sd  x3, 24(x25)
                  sd  x4, 32(x25)
                  sd  x5, 40(x25)
                  sd  x6, 48(x25)
                  sd  x7, 56(x25)
                  sd  x8, 64(x25)
                  sd  x9, 72(x25)
                  sd  x10, 80(x25)
                  sd  x11, 88(x25)
                  sd  x12, 96(x25)
                  sd  x13, 104(x25)
                  sd  x14, 112(x25)
                  sd  x15, 120(x25)
                  sd  x16, 128(x25)
                  sd  x17, 136(x25)
                  sd  x18, 144(x25)
                  sd  x19, 152(x25)
                  sd  x20, 160(x25)
                  sd  x21, 168(x25)
                  sd  x22, 176(x25)
                  sd  x23, 184(x25)
                  sd  x24, 192(x25)
                  sd  x25, 200(x25)
                  sd  x26, 208(x25)
                  sd  x27, 216(x25)
                  sd  x28, 224(x25)
                  sd  x29, 232(x25)
                  sd  x30, 240(x25)
                  sd  x31, 248(x25)
                  add x15, x25, zero
                  csrr x10, 0x342 # MCAUSE
                  srli x10, x10, 0x3f
                  beqz x10, 1f
                  j mmode_intr_handler
                  1: la x28, test_done
                  jalr x0, x28, 0

mmode_intr_vector_14:
                  addi x15, x15, -4
                  sd  x25, (x15)
                  add x25, x15, zero
                  addi x25, x25, -256
                  sd  x1, 8(x25)
                  sd  x2, 16(x25)
                  sd  x3, 24(x25)
                  sd  x4, 32(x25)
                  sd  x5, 40(x25)
                  sd  x6, 48(x25)
                  sd  x7, 56(x25)
                  sd  x8, 64(x25)
                  sd  x9, 72(x25)
                  sd  x10, 80(x25)
                  sd  x11, 88(x25)
                  sd  x12, 96(x25)
                  sd  x13, 104(x25)
                  sd  x14, 112(x25)
                  sd  x15, 120(x25)
                  sd  x16, 128(x25)
                  sd  x17, 136(x25)
                  sd  x18, 144(x25)
                  sd  x19, 152(x25)
                  sd  x20, 160(x25)
                  sd  x21, 168(x25)
                  sd  x22, 176(x25)
                  sd  x23, 184(x25)
                  sd  x24, 192(x25)
                  sd  x25, 200(x25)
                  sd  x26, 208(x25)
                  sd  x27, 216(x25)
                  sd  x28, 224(x25)
                  sd  x29, 232(x25)
                  sd  x30, 240(x25)
                  sd  x31, 248(x25)
                  add x15, x25, zero
                  csrr x10, 0x342 # MCAUSE
                  srli x10, x10, 0x3f
                  beqz x10, 1f
                  j mmode_intr_handler
                  1: la x28, test_done
                  jalr x0, x28, 0

mmode_intr_vector_15:
                  addi x15, x15, -4
                  sd  x25, (x15)
                  add x25, x15, zero
                  addi x25, x25, -256
                  sd  x1, 8(x25)
                  sd  x2, 16(x25)
                  sd  x3, 24(x25)
                  sd  x4, 32(x25)
                  sd  x5, 40(x25)
                  sd  x6, 48(x25)
                  sd  x7, 56(x25)
                  sd  x8, 64(x25)
                  sd  x9, 72(x25)
                  sd  x10, 80(x25)
                  sd  x11, 88(x25)
                  sd  x12, 96(x25)
                  sd  x13, 104(x25)
                  sd  x14, 112(x25)
                  sd  x15, 120(x25)
                  sd  x16, 128(x25)
                  sd  x17, 136(x25)
                  sd  x18, 144(x25)
                  sd  x19, 152(x25)
                  sd  x20, 160(x25)
                  sd  x21, 168(x25)
                  sd  x22, 176(x25)
                  sd  x23, 184(x25)
                  sd  x24, 192(x25)
                  sd  x25, 200(x25)
                  sd  x26, 208(x25)
                  sd  x27, 216(x25)
                  sd  x28, 224(x25)
                  sd  x29, 232(x25)
                  sd  x30, 240(x25)
                  sd  x31, 248(x25)
                  add x15, x25, zero
                  csrr x10, 0x342 # MCAUSE
                  srli x10, x10, 0x3f
                  beqz x10, 1f
                  j mmode_intr_handler
                  1: la x28, test_done
                  jalr x0, x28, 0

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
                  addi x15, x15, -4
                  sd  x25, (x15)
                  add x25, x15, zero
                  addi x25, x25, -256
                  sd  x1, 8(x25)
                  sd  x2, 16(x25)
                  sd  x3, 24(x25)
                  sd  x4, 32(x25)
                  sd  x5, 40(x25)
                  sd  x6, 48(x25)
                  sd  x7, 56(x25)
                  sd  x8, 64(x25)
                  sd  x9, 72(x25)
                  sd  x10, 80(x25)
                  sd  x11, 88(x25)
                  sd  x12, 96(x25)
                  sd  x13, 104(x25)
                  sd  x14, 112(x25)
                  sd  x15, 120(x25)
                  sd  x16, 128(x25)
                  sd  x17, 136(x25)
                  sd  x18, 144(x25)
                  sd  x19, 152(x25)
                  sd  x20, 160(x25)
                  sd  x21, 168(x25)
                  sd  x22, 176(x25)
                  sd  x23, 184(x25)
                  sd  x24, 192(x25)
                  sd  x25, 200(x25)
                  sd  x26, 208(x25)
                  sd  x27, 216(x25)
                  sd  x28, 224(x25)
                  sd  x29, 232(x25)
                  sd  x30, 240(x25)
                  sd  x31, 248(x25)
                  add x15, x25, zero
                  csrr x10, 0x341 # MEPC
                  csrr x10, 0x342 # MCAUSE
                  li x26, 0x3 # BREAKPOINT
                  beq x10, x26, ebreak_handler
                  li x26, 0x8 # ECALL_UMODE
                  beq x10, x26, ecall_handler
                  li x26, 0x9 # ECALL_SMODE
                  beq x10, x26, ecall_handler
                  li x26, 0xb # ECALL_MMODE
                  beq x10, x26, ecall_handler
                  li x26, 0x1
                  beq x10, x26, instr_fault_handler
                  li x26, 0x5
                  beq x10, x26, load_fault_handler
                  li x26, 0x7
                  beq x10, x26, store_fault_handler
                  li x26, 0xc
                  beq x10, x26, pt_fault_handler
                  li x26, 0xd
                  beq x10, x26, pt_fault_handler
                  li x26, 0xf
                  beq x10, x26, pt_fault_handler
                  li x26, 0x2 # ILLEGAL_INSTRUCTION
                  beq x10, x26, illegal_instr_handler
                  csrr x26, 0x343 # MTVAL
                  1: la x28, test_done
                  jalr x1, x28, 0

ecall_handler:    
                  la x10, _start
                  sd x0, 0(x10)
                  sd x1, 8(x10)
                  sd x2, 16(x10)
                  sd x3, 24(x10)
                  sd x4, 32(x10)
                  sd x5, 40(x10)
                  sd x6, 48(x10)
                  sd x7, 56(x10)
                  sd x8, 64(x10)
                  sd x9, 72(x10)
                  sd x10, 80(x10)
                  sd x11, 88(x10)
                  sd x12, 96(x10)
                  sd x13, 104(x10)
                  sd x14, 112(x10)
                  sd x15, 120(x10)
                  sd x16, 128(x10)
                  sd x17, 136(x10)
                  sd x18, 144(x10)
                  sd x19, 152(x10)
                  sd x20, 160(x10)
                  sd x21, 168(x10)
                  sd x22, 176(x10)
                  sd x23, 184(x10)
                  sd x24, 192(x10)
                  sd x25, 200(x10)
                  sd x26, 208(x10)
                  sd x27, 216(x10)
                  sd x28, 224(x10)
                  sd x29, 232(x10)
                  sd x30, 240(x10)
                  sd x31, 248(x10)
                  la x28, write_tohost
                  jalr x0, x28, 0

instr_fault_handler:
                  add x25, x15, zero
                  ld  x1, 8(x25)
                  ld  x2, 16(x25)
                  ld  x3, 24(x25)
                  ld  x4, 32(x25)
                  ld  x5, 40(x25)
                  ld  x6, 48(x25)
                  ld  x7, 56(x25)
                  ld  x8, 64(x25)
                  ld  x9, 72(x25)
                  ld  x10, 80(x25)
                  ld  x11, 88(x25)
                  ld  x12, 96(x25)
                  ld  x13, 104(x25)
                  ld  x14, 112(x25)
                  ld  x15, 120(x25)
                  ld  x16, 128(x25)
                  ld  x17, 136(x25)
                  ld  x18, 144(x25)
                  ld  x19, 152(x25)
                  ld  x20, 160(x25)
                  ld  x21, 168(x25)
                  ld  x22, 176(x25)
                  ld  x23, 184(x25)
                  ld  x24, 192(x25)
                  ld  x25, 200(x25)
                  ld  x26, 208(x25)
                  ld  x27, 216(x25)
                  ld  x28, 224(x25)
                  ld  x29, 232(x25)
                  ld  x30, 240(x25)
                  ld  x31, 248(x25)
                  addi x25, x25, 256
                  add x15, x25, zero
                  ld  x25, (x15)
                  addi x15, x15, 4
                  mret

load_fault_handler:
                  add x25, x15, zero
                  ld  x1, 8(x25)
                  ld  x2, 16(x25)
                  ld  x3, 24(x25)
                  ld  x4, 32(x25)
                  ld  x5, 40(x25)
                  ld  x6, 48(x25)
                  ld  x7, 56(x25)
                  ld  x8, 64(x25)
                  ld  x9, 72(x25)
                  ld  x10, 80(x25)
                  ld  x11, 88(x25)
                  ld  x12, 96(x25)
                  ld  x13, 104(x25)
                  ld  x14, 112(x25)
                  ld  x15, 120(x25)
                  ld  x16, 128(x25)
                  ld  x17, 136(x25)
                  ld  x18, 144(x25)
                  ld  x19, 152(x25)
                  ld  x20, 160(x25)
                  ld  x21, 168(x25)
                  ld  x22, 176(x25)
                  ld  x23, 184(x25)
                  ld  x24, 192(x25)
                  ld  x25, 200(x25)
                  ld  x26, 208(x25)
                  ld  x27, 216(x25)
                  ld  x28, 224(x25)
                  ld  x29, 232(x25)
                  ld  x30, 240(x25)
                  ld  x31, 248(x25)
                  addi x25, x25, 256
                  add x15, x25, zero
                  ld  x25, (x15)
                  addi x15, x15, 4
                  mret

store_fault_handler:
                  add x25, x15, zero
                  ld  x1, 8(x25)
                  ld  x2, 16(x25)
                  ld  x3, 24(x25)
                  ld  x4, 32(x25)
                  ld  x5, 40(x25)
                  ld  x6, 48(x25)
                  ld  x7, 56(x25)
                  ld  x8, 64(x25)
                  ld  x9, 72(x25)
                  ld  x10, 80(x25)
                  ld  x11, 88(x25)
                  ld  x12, 96(x25)
                  ld  x13, 104(x25)
                  ld  x14, 112(x25)
                  ld  x15, 120(x25)
                  ld  x16, 128(x25)
                  ld  x17, 136(x25)
                  ld  x18, 144(x25)
                  ld  x19, 152(x25)
                  ld  x20, 160(x25)
                  ld  x21, 168(x25)
                  ld  x22, 176(x25)
                  ld  x23, 184(x25)
                  ld  x24, 192(x25)
                  ld  x25, 200(x25)
                  ld  x26, 208(x25)
                  ld  x27, 216(x25)
                  ld  x28, 224(x25)
                  ld  x29, 232(x25)
                  ld  x30, 240(x25)
                  ld  x31, 248(x25)
                  addi x25, x25, 256
                  add x15, x25, zero
                  ld  x25, (x15)
                  addi x15, x15, 4
                  mret

ebreak_handler:   
                  csrr  x10, 0x341
                  addi  x10, x10, 4
                  csrw  0x341, x10
                  add x25, x15, zero
                  ld  x1, 8(x25)
                  ld  x2, 16(x25)
                  ld  x3, 24(x25)
                  ld  x4, 32(x25)
                  ld  x5, 40(x25)
                  ld  x6, 48(x25)
                  ld  x7, 56(x25)
                  ld  x8, 64(x25)
                  ld  x9, 72(x25)
                  ld  x10, 80(x25)
                  ld  x11, 88(x25)
                  ld  x12, 96(x25)
                  ld  x13, 104(x25)
                  ld  x14, 112(x25)
                  ld  x15, 120(x25)
                  ld  x16, 128(x25)
                  ld  x17, 136(x25)
                  ld  x18, 144(x25)
                  ld  x19, 152(x25)
                  ld  x20, 160(x25)
                  ld  x21, 168(x25)
                  ld  x22, 176(x25)
                  ld  x23, 184(x25)
                  ld  x24, 192(x25)
                  ld  x25, 200(x25)
                  ld  x26, 208(x25)
                  ld  x27, 216(x25)
                  ld  x28, 224(x25)
                  ld  x29, 232(x25)
                  ld  x30, 240(x25)
                  ld  x31, 248(x25)
                  addi x25, x25, 256
                  add x15, x25, zero
                  ld  x25, (x15)
                  addi x15, x15, 4
                  mret

illegal_instr_handler:
                  csrr  x10, 0x341
                  addi  x10, x10, 4
                  csrw  0x341, x10
                  add x25, x15, zero
                  ld  x1, 8(x25)
                  ld  x2, 16(x25)
                  ld  x3, 24(x25)
                  ld  x4, 32(x25)
                  ld  x5, 40(x25)
                  ld  x6, 48(x25)
                  ld  x7, 56(x25)
                  ld  x8, 64(x25)
                  ld  x9, 72(x25)
                  ld  x10, 80(x25)
                  ld  x11, 88(x25)
                  ld  x12, 96(x25)
                  ld  x13, 104(x25)
                  ld  x14, 112(x25)
                  ld  x15, 120(x25)
                  ld  x16, 128(x25)
                  ld  x17, 136(x25)
                  ld  x18, 144(x25)
                  ld  x19, 152(x25)
                  ld  x20, 160(x25)
                  ld  x21, 168(x25)
                  ld  x22, 176(x25)
                  ld  x23, 184(x25)
                  ld  x24, 192(x25)
                  ld  x25, 200(x25)
                  ld  x26, 208(x25)
                  ld  x27, 216(x25)
                  ld  x28, 224(x25)
                  ld  x29, 232(x25)
                  ld  x30, 240(x25)
                  ld  x31, 248(x25)
                  addi x25, x25, 256
                  add x15, x25, zero
                  ld  x25, (x15)
                  addi x15, x15, 4
                  mret

pt_fault_handler: 
                  nop

.align 2
mmode_intr_handler:
                  csrr  x10, 0x300 # MSTATUS;
                  csrr  x10, 0x304 # MIE;
                  csrr  x10, 0x344 # MIP;
                  csrrc x10, 0x344, x10 # MIP;
                  add x25, x15, zero
                  ld  x1, 8(x25)
                  ld  x2, 16(x25)
                  ld  x3, 24(x25)
                  ld  x4, 32(x25)
                  ld  x5, 40(x25)
                  ld  x6, 48(x25)
                  ld  x7, 56(x25)
                  ld  x8, 64(x25)
                  ld  x9, 72(x25)
                  ld  x10, 80(x25)
                  ld  x11, 88(x25)
                  ld  x12, 96(x25)
                  ld  x13, 104(x25)
                  ld  x14, 112(x25)
                  ld  x15, 120(x25)
                  ld  x16, 128(x25)
                  ld  x17, 136(x25)
                  ld  x18, 144(x25)
                  ld  x19, 152(x25)
                  ld  x20, 160(x25)
                  ld  x21, 168(x25)
                  ld  x22, 176(x25)
                  ld  x23, 184(x25)
                  ld  x24, 192(x25)
                  ld  x25, 200(x25)
                  ld  x26, 208(x25)
                  ld  x27, 216(x25)
                  ld  x28, 224(x25)
                  ld  x29, 232(x25)
                  ld  x30, 240(x25)
                  ld  x31, 248(x25)
                  addi x25, x25, 256
                  add x15, x25, zero
                  ld  x25, (x15)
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
