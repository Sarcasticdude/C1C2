.include "user_define.h"
.globl _start
.section .text
_start:           
                  .include "user_init.s"
                  csrr x5, 0xf14
                  li x6, 0
                  beq x5, x6, 0f

0: la x1, h0_start
jalr x0, x1, 0
h0_start:
                  li x2, 0x8000000000001105
                  csrw 0x301, x2
kernel_sp:        
                  la x7, kernel_stack_end

trap_vec_init:    
                  la x2, mtvec_handler
                  ori x2, x2, 0
                  csrw 0x305, x2 # MTVEC

mepc_setup:       
                  la x2, init
                  csrw 0x341, x2

custom_csr_setup: 
                  nop

init_machine_mode:
                  li x2, 0x1800
                  csrw 0x300, x2 # MSTATUS
                  li x2, 0x0
                  csrw 0x304, x2 # MIE
                  mret
init:             
                  li x0, 0x0
                  li x1, 0xf330bbaa
                  li x2, 0x0
                  li x3, 0xfe7b492a
                  li x4, 0x2d2d0552
                  li x5, 0xfdc7669b
                  li x8, 0x0
                  li x9, 0xb
                  li x10, 0x0
                  li x11, 0x9
                  li x12, 0x0
                  li x13, 0xf2583d22
                  li x14, 0x0
                  li x15, 0x80000000
                  li x16, 0xd1ea0efc
                  li x17, 0xcdff882d
                  li x18, 0x80000000
                  li x19, 0x80000000
                  li x20, 0x80000000
                  li x21, 0x80000000
                  li x22, 0xf0e5d7b1
                  li x23, 0x80000000
                  li x24, 0x80000000
                  li x25, 0x80000000
                  li x26, 0xa4626c3
                  li x27, 0x5
                  li x28, 0x9
                  li x29, 0x71380e9e
                  li x30, 0xf11f6d8a
                  li x31, 0xf980d0d1
                  la x6, user_stack_end
main:             fence
                  subw         s1, a5, a7
                  la           s2, sub_5
                  div          s5, s11, s10
                  c.srli       a5, 21
                  addi         s2, s2, -91
                  div          gp, sp, s10
                  sllw         t0, s2, s5
                  c.addw       a3, s1
                  bltu         sp, sp, main_j1 #branch to jump instr
                  mulh         s1, zero, ra
main_j1:          jalr         t6, s2, 91 #jump main -> sub_5
                  c.sub        a5, a0
                  sllw         s5, s2, s2
                  la           tp, sub_3
                  nop
                  addi         tp, tp, -324
                  sltiu        t3, sp, 343
                  c.ebreak;c.nop;
                  mulhsu       t6, tp, tp
main_j2:          jalr         t6, tp, 325 #jump main -> sub_3
                  la           a4, sub_2
                  sll          sp, s11, s7
                  c.and        a0, a3
                  mulw         s11, a6, gp
                  addi         a4, a4, -945
                  bltu         s11, sp, main_j3 #branch to jump instr
                  csrrsi       s10, 0x340, 28
                  csrrsi       s9, 0x340, 0
main_j3:          jalr         t6, a4, 945 #jump main -> sub_2
                  la           a7, sub_4
                  c.addi       t0, 28
                  addw         s2, s2, sp
                  slt          s10, t0, ra
                  addi         a7, a7, -301
                  subw         t0, s11, a2
                  blt          s2, s11, main_j4 #branch to jump instr
                  csrrw        s4, 0x340, s6
main_j4:          jalr         t6, a7, 301 #jump main -> sub_4
                  csrrsi       gp, 0x340, 31
                  divuw        s4, a2, sp
                  andi         a6, a4, 1662
                  sub          s4, sp, s5
                  .4byte 0x00100073 # ebreak
                  and          t6, s8, s7
                  c.addi4spn   a3, sp, 672
                  addi         s7, s0, 394
                  div          a6, t6, s4
                  la           s6, sub_1
                  addi         s6, s6, 928
                  c.mv         t4, t1
main_j5:          jalr         t6, s6, -927 #jump main -> sub_1
                  la           sp, region_0+141 #start riscv_load_store_hazard_instr_stream_0
                  lb           t3, 60(sp)
                  sb           t2, 60(sp)
                  lbu          a7, 60(sp)
                  lb           a7, 60(sp)
                  sb           a3, 60(sp)
                  sb           t3, -55(sp)
                  divuw        s5, s4, s8
                  sh           a4, -55(sp)
                  lhu          s8, -49(sp)
                  lhu          s7, -49(sp)
                  sb           t4, -49(sp)
                  lbu          t5, 4(sp)
                  lbu          a7, 4(sp)
                  lb           s7, 11(sp) #end riscv_load_store_hazard_instr_stream_0
                  la           s10, region_1+839 #start riscv_load_store_rand_instr_stream_0
                  divu         s8, a3, t6
                  lb           zero, 286(s10)
                  c.xor        a4, a0
                  c.srli       a0, 2
                  sub          t4, a7, s2
                  sb           ra, -798(s10)
                  srlw         s11, a2, tp
                  c.addi       a4, 2
                  sb           s11, 442(s10)
                  sb           t0, 1032(s10)
                  mulhu        tp, s0, s5
                  lb           sp, 805(s10)
                  lhu          a1, -381(s10)
                  mulhu        s7, s7, a3
                  c.nop
                  c.lui        tp, 22
                  sb           s6, -277(s10)
                  mulw         tp, s5, s9
                  sb           s2, -490(s10)
                  c.addi       s7, -1
                  lb           s6, -836(s10)
                  auipc        a7, 401600
                  remuw        a6, s11, s10
                  sb           t3, 832(s10)
                  sllw         s0, s0, a1
                  srlw         s5, s10, s5
                  csrrs        tp, 0x340, zero
                  .4byte 0x00100073 # ebreak
                  xori         s0, s4, 1222
                  lbu          t3, 310(s10)
                  c.ebreak;c.nop;
                  mulh         a5, s4, s1
                  lbu          s5, -457(s10) #end riscv_load_store_rand_instr_stream_0
                  la           sp, region_0+238 #start load_store_instr_stream_1
                  la           t3, region_0+9 #start load_store_instr_stream_3
                  lh           t6, 16(sp)
                  la           s9, region_0+1815 #start load_store_instr_stream_2
                  sh           a7, 75(t3)
                  la           s5, region_0+1940 #start load_store_instr_stream_0
                  lb           s10, -289(s9)
                  lhu          a5, -94(s5)
                  sb           s2, 168(s9)
                  lbu          a5, -1181(s9)
                  sb           s2, 167(t3)
                  lbu          a7, 14(s9)
                  lh           s3, 241(t3)
                  lbu          a2, 3(s5)
                  lbu          s6, 48(t3)
                  sb           s2, 8(sp)
                  sb           ra, -123(s5)
                  lbu          a0, -68(s9)
                  sb           s4, 12(t3)
                  ld           t6, 7(t3)
                  lbu          s8, 15(sp)
                  lbu          t5, -199(s5)
                  lb           a4, 206(t3)
                  lh           s10, -16(sp)
                  sw           s6, -68(s5)
                  lbu          zero, 214(t3)
                  lb           s3, 76(t3)
                  lb           a3, -764(s9)
                  sb           s11, 11(sp) #end load_store_instr_stream_1
                  lh           s11, 233(t3) #end load_store_instr_stream_3
                  lwu          s11, -391(s9)
                  lbu          a2, -1150(s9) #end load_store_instr_stream_2
                  lbu          t5, -210(s5) #end load_store_instr_stream_0
                  la           s6, region_0+302 #start load_store_instr_stream_1
                  la           t0, region_1+673 #start load_store_instr_stream_0
                  lh           s9, 492(s6)
                  lbu          s9, 229(s6)
                  sw           t6, 11(t0)
                  sh           s6, -260(s6)
                  lhu          s0, 1538(s6)
                  lbu          a2, -117(s6)
                  lbu          s8, 2(t0)
                  lbu          s0, -2(t0)
                  sb           s4, 1304(s6)
                  lb           t5, 1265(s6)
                  lh           gp, -11(t0)
                  lb           s0, 1433(s6)
                  lh           a4, 336(s6)
                  sh           t1, 9(t0)
                  lbu          a6, -105(s6) #end load_store_instr_stream_1
                  lb           s1, -4(t0) #end load_store_instr_stream_0
main_1:           jal          t6, 17f
0:                c.j          10f
1:                c.j          12f
2:                c.j          4f
3:                jal          a1, 16f
4:                jal          t5, 15f
5:                c.j          11f
6:                c.j          18f
7:                c.j          13f
8:                c.j          9f
9:                jal          s0, 0b
10:               jal          sp, 14f
11:               c.j          8b
12:               c.j          3b
13:               jal          s2, 6b
14:               c.j          1b
15:               c.j          7b
16:               c.j          2b
17:               c.j          5b
18:               sltu         t0, t5, a7
                  la           gp, region_0+685 #start riscv_hazard_instr_stream_0
                  lbu          a5, 164(gp)
                  sb           s9, 174(gp)
                  mulh         s4, t5, s4
                  div          a7, a7, tp
                  lbu          a5, 153(gp)
                  c.srli       a5, 18
                  mul          tp, a5, a7
                  lbu          a5, 172(gp)
                  .4byte 0x00100073 # ebreak
                  sra          s9, t5, a5
                  divu         s9, t5, tp
                  lbu          tp, 54(gp)
                  c.slli       a7, 15
                  c.sub        a5, a5
                  sd           tp, 123(gp)
                  mul          a7, tp, a5
                  lbu          a5, 120(gp)
                  sraiw        a7, a7, 5
                  addw         a5, a7, s4
                  csrrs        t5, 0x340, tp
                  add          a7, a7, a7
                  sb           a5, 20(gp)
                  c.li         s4, 1
                  sd           a5, 107(gp)
                  lh           t5, -11(gp)
                  lb           tp, 69(gp)
                  lb           tp, -171(gp)
                  remu         a7, s4, t5
                  sh           a7, 101(gp)
                  sra          a7, t5, a7
                  slti         s9, a7, -30
                  lwu          t5, 243(gp)
                  c.or         a5, a5
                  sra          s9, t5, tp
                  slt          t5, a7, a5
                  lb           s9, -218(gp)
                  lb           t5, 166(gp)
                  srliw        s4, s9, 7
                  c.mv         tp, a7
                  lb           t5, 26(gp)
                  lb           a5, 27(gp)
                  lb           a5, -188(gp)
                  lbu          a7, -135(gp)
                  ld           s4, -181(gp)
                  slti         s4, s9, -817
                  lb           s4, -231(gp) #end riscv_hazard_instr_stream_0
                  addi         t6, zero, 4 #init loop 0 counter
                  csrrw        s10, 0x340, a6
                  csrrw        gp, 0x340, t6
                  addi         tp, zero, 20 #init loop 0 limit
                  c.andi       s0, 23
main_4_0_t:       and          s9, s11, s8
                  c.andi       a5, 30
                  addi         t6, t6, 4 #update loop 0 counter
                  remu         gp, a3, s7
                  beq          t6, tp, main_4_0_t #branch for loop 0
                  xori         s11, t6, 963
                  bne          s9, a2, 12f
                  xor          s7, tp, t3
                  c.addw       s1, a3
                  srli         s3, s3, 63
                  and          t0, t1, s10
                  divw         s8, zero, s4
                  remw         t4, a4, a2
                  bltu         a2, sp, 12f
                  mulhsu       a3, s3, a2
                  addiw        a3, a0, 1774
                  mul          tp, a5, a3
                  c.add        a1, s10
12:               fence.i
                  la x1, test_done
                  jalr x0, x1, 0
test_done:        
                  li gp, 1
                  ecall
sub_2:            sra          a7, t0, a0
                  c.lui        s10, 20
                  addi         t1, t1, -88
                  add          a7, s3, a4
                  c.nop
                  sub          a6, a0, s11
                  c.xor        s1, s0
                  sd           t6, 8(t1)
                  div          a4, t1, s9
                  add          sp, gp, ra
                  c.slli       s2, 5
                  la           sp, region_0+1953 #start riscv_load_store_hazard_instr_stream_0
                  lh           a5, -97(sp)
                  divuw        gp, t5, t6
                  c.addw       a0, a5
                  lh           s0, -97(sp)
                  lhu          a2, -97(sp)
                  lhu          s5, -97(sp)
                  lh           s7, -67(sp)
                  lbu          s10, -67(sp)
                  sb           s11, -203(sp)
                  xori         s8, s2, 779
                  fence.i
                  srli         s3, ra, 25
                  lbu          t3, -203(sp)
                  lb           s11, -58(sp)
                  sw           a5, -17(sp) #end riscv_load_store_hazard_instr_stream_0
                  la           a5, region_0+187 #start load_store_instr_stream_1
                  lb           s2, 224(a5)
                  sb           t3, -90(a5)
                  la           t3, region_1+647 #start load_store_instr_stream_0
                  lh           tp, 197(a5)
                  lb           a4, -42(t3)
                  lbu          t5, 142(a5)
                  lh           s2, -205(t3)
                  sw           s0, 213(t3)
                  sb           a6, -62(a5)
                  lb           a1, 6(a5)
                  sd           a7, -191(t3)
                  sh           a0, 165(a5) #end load_store_instr_stream_1
                  lb           s1, -236(t3) #end load_store_instr_stream_0
                  la           s10, region_0+320 #start load_store_instr_stream_1
                  la           t6, region_0+206 #start load_store_instr_stream_0
                  lbu          s3, 1625(s10)
                  lw           s6, 896(s10)
                  sb           t0, 636(t6)
                  lbu          a5, 1449(s10)
                  sh           s2, 464(t6)
                  sd           a4, -120(s10)
                  lb           s3, 1395(t6)
                  lbu          s2, 353(s10)
                  lh           s9, 1578(t6)
                  lb           s8, 1409(s10)
                  lh           t4, 1666(t6)
                  lhu          t3, 1328(t6)
                  lb           t3, 1617(t6)
                  lbu          s4, 511(s10) #end load_store_instr_stream_1
                  lbu          a1, 1700(t6)
                  lw           s3, 914(t6) #end load_store_instr_stream_0
                  la           s10, region_1+1571 #start load_store_instr_stream_0
                  lhu          t0, 45(s10)
                  lh           tp, -25(s10)
                  la           a0, region_0+1787 #start load_store_instr_stream_1
                  sb           zero, -48(a0)
                  lbu          tp, 28(s10)
                  lh           t4, -51(s10)
                  lbu          s2, -44(s10)
                  lbu          s11, -41(a0)
                  lw           s3, 201(a0)
                  lbu          t6, -29(s10)
                  lbu          gp, 54(s10)
                  lbu          s9, -30(s10)
                  sb           gp, 132(a0)
                  lb           s6, -4(s10)
                  lbu          s9, 140(a0) #end load_store_instr_stream_1
                  lh           s1, 35(s10) #end load_store_instr_stream_0
                  la           sp, region_1+113 #start riscv_hazard_instr_stream_3
                  lh           a5, -9(sp)
                  lbu          s3, 193(sp)
                  sra          s1, s3, s3
                  sltu         s1, s9, s6
                  sb           s9, 22(sp)
                  lb           s11, -110(sp)
                  lb           s9, 62(sp)
                  lbu          a5, -48(sp)
                  csrrs        a5, 0x340, s3
                  sb           s1, 93(sp)
                  sh           a5, 235(sp)
                  lhu          s6, 157(sp)
                  lhu          s3, -47(sp)
                  or           s9, s9, s11
                  lb           s6, 42(sp)
                  c.andi       s1, 9
                  sub          s11, s3, s6
                  andi         s1, a5, -530
                  sraiw        s9, a5, 21
                  lbu          s9, -12(sp)
                  lb           s1, -72(sp)
                  srliw        s6, s6, 21
                  lbu          a5, 155(sp)
                  c.mv         s11, s1
                  c.addiw      s1, -1
                  c.or         s1, s1
                  divu         s9, a5, s11
                  lbu          s1, -50(sp)
                  addi         a5, s3, -1654
                  lbu          s9, 155(sp)
                  c.srai       a5, 21
                  xor          a5, s11, s6
                  c.mv         s6, a5
                  sb           s11, 66(sp)
                  lhu          a5, 91(sp)
                  sb           a5, 241(sp)
                  csrrs        a5, 0x340, a5
                  lbu          a5, 160(sp)
                  lb           s6, 90(sp)
                  sb           a5, -4(sp)
                  sw           s1, 115(sp)
                  csrrci       a5, 0x340, 15
                  srl          s6, s6, s6
                  lb           s3, 20(sp)
                  mulhsu       s3, s9, a5
                  lbu          s3, -60(sp)
                  sub          s9, s6, s11
                  lhu          s6, 147(sp)
                  lb           s6, 52(sp)
                  sh           s11, -23(sp)
                  slt          s6, s1, s11
                  sh           s3, 185(sp)
                  mulhsu       s1, s9, a5
                  lbu          a5, 247(sp) #end riscv_hazard_instr_stream_3
                  la           a4, region_1+1230 #start riscv_load_store_rand_instr_stream_1
                  c.subw       a1, a1
                  lhu          s2, -164(a4)
                  sh           s0, 296(a4)
                  div          t6, s6, s0
                  lbu          t6, -979(a4)
                  sh           a5, -498(a4)
                  sb           a4, 651(a4)
                  lbu          sp, -667(a4)
                  auipc        t4, 561583
                  lb           t4, -823(a4)
                  lbu          s6, 674(a4)
                  addiw        a3, s8, 334
                  lb           s7, -472(a4)
                  mulh         s6, a3, sp
                  ld           s1, -1046(a4)
                  ld           s11, -422(a4)
                  fence.i
                  csrrsi       a6, 0x340, 17
                  fence.i
                  slti         a3, t4, -341
                  sb           s11, -625(a4)
                  sb           s11, -379(a4)
                  lh           t5, -560(a4)
                  addi         t3, s7, 1130
                  sh           s3, 78(a4)
                  lb           s0, 464(a4)
                  ld           s4, -886(a4)
                  c.addi4spn   s1, sp, 960
                  lb           tp, 434(a4)
                  lb           s4, -417(a4)
                  sh           a4, -880(a4)
                  sb           s8, 196(a4)
                  slliw        tp, s11, 20
                  ld           t4, -438(a4) #end riscv_load_store_rand_instr_stream_1
                  la           tp, region_0+731 #start load_store_instr_stream_0
                  la           s0, region_1+399 #start load_store_instr_stream_1
                  lb           s8, 8(tp)
                  lb           t6, -60(s0)
                  sb           a6, -6(tp)
                  lb           s2, 1418(s0)
                  lb           a2, 458(s0)
                  sh           t4, 11(tp)
                  sw           t1, 677(s0)
                  lb           sp, 3(tp)
                  sb           s8, 1052(s0)
                  sb           s5, 0(tp)
                  lbu          a2, -10(tp)
                  lbu          s8, -9(tp)
                  lbu          a1, 4(tp)
                  sb           s2, -15(tp)
                  lb           s5, -148(s0)
                  lh           s9, 109(s0) #end load_store_instr_stream_1
                  sb           a4, -15(tp) #end load_store_instr_stream_0
                  addi         tp, zero, -7 #init loop 1 counter
                  slliw        a3, s4, 24
                  c.add        a2, s7
                  divu         a0, a3, a4
                  c.addw       s1, a5
                  addi         s5, zero, 8 #init loop 1 limit
                  ori          s1, t4, 1467
sub_2_25_1_t:     lui          s2, 321412
                  andi         s7, s7, -1403
                  addi         tp, tp, 9 #update loop 1 counter
                  sraw         a0, zero, t1
                  addi         s10, zero, -1 #init loop 0 counter
                  addi         s0, zero, -11 #init loop 0 limit
                  divuw        t0, a5, t5
sub_2_25_0_t:     rem          s3, t6, s1
                  mul          a0, s11, s8
                  csrrwi       a3, 0x340, 28
                  addi         s10, s10, -1 #update loop 0 counter
                  divu         t4, s9, s9
                  csrrw        s9, 0x340, tp
                  sra          t6, s0, a0
                  beq          s10, s0, sub_2_25_0_t #branch for loop 0
                  srliw        sp, s9, 26
                  subw         s2, t1, t5
                  blt          tp, s5, sub_2_25_1_t #branch for loop 1
                  addi         s1, s5, -1516
                  la           sp, region_1+892 #start riscv_hazard_instr_stream_4
                  c.xor        a2, a0
                  divuw        s9, a0, s4
                  lb           a0, -145(sp)
                  addi         a0, a1, 895
                  c.or         a2, a1
                  lb           a1, 245(sp)
                  mul          s5, s4, a2
                  auipc        s5, 348409
                  mulhsu       a0, s9, s4
                  sh           a2, -56(sp)
                  addw         a0, a1, a0
                  c.slli       a2, 28
                  sb           a2, 164(sp)
                  srli         s4, s4, 53
                  c.sub        a0, a0
                  c.srai       a0, 3
                  sb           a1, -205(sp)
                  xor          a0, s5, a0
                  csrrsi       a2, 0x340, 0
                  csrrc        s9, 0x340, s5
                  lbu          a0, 242(sp)
                  srliw        a0, s5, 16
                  lb           a1, -143(sp)
                  divu         a0, a0, a1
                  csrrwi       s4, 0x340, 14
                  c.xor        a2, a1
                  c.andi       a0, -1
                  lb           s4, -95(sp)
                  fence.i
                  sh           a0, 198(sp)
                  sh           s9, -168(sp)
                  lbu          s5, -198(sp) #end riscv_hazard_instr_stream_4
                  la           s1, region_1+1816 #start riscv_hazard_instr_stream_0
                  lbu          a1, -57(s1)
                  sb           a2, -38(s1)
                  c.lw         a2, 20(s1)
                  sb           t3, 23(s1)
                  slt          a3, tp, a3
                  lb           a3, -14(s1)
                  lb           t3, 15(s1)
                  mul          t5, t3, t3
                  sh           a2, -18(s1)
                  lbu          tp, -26(s1)
                  sh           a1, 58(s1)
                  lh           tp, 50(s1)
                  sb           a2, -1(s1)
                  addw         a3, a2, a2
                  mulhsu       t5, tp, t3
                  lbu          a2, -11(s1)
                  lbu          a2, -47(s1)
                  slt          t3, t3, a1
                  slt          t5, t5, t3
                  fence
                  lbu          t3, 43(s1)
                  csrrs        t3, 0x340, tp
                  sub          t5, t5, t3
                  sb           a3, 5(s1)
                  lbu          t5, 7(s1)
                  lbu          t3, -27(s1)
                  sub          a1, a3, t3
                  csrrs        a2, 0x340, a2
                  sllw         a3, t5, tp
                  lui          t3, 361178
                  divuw        t5, a1, t5
                  sb           a1, -21(s1)
                  sb           tp, 56(s1)
                  mulhsu       a1, a1, tp
                  lb           t5, -20(s1) #end riscv_hazard_instr_stream_0
                  la           s3, region_1+1070 #start load_store_instr_stream_1
                  la           s11, region_1+403 #start load_store_instr_stream_0
                  lb           zero, -16(s3)
                  la           a3, region_1+1813 #start load_store_instr_stream_4
                  sd           s7, -75(s11)
                  lhu          a6, -5(s11)
                  ld           s7, 11(a3)
                  la           s2, region_1+1022 #start load_store_instr_stream_2
                  la           a0, region_1+1463 #start load_store_instr_stream_3
                  lb           a5, 6(a3)
                  lbu          s5, 4(a0)
                  lb           s9, 2(s3)
                  lb           s9, -11(s3)
                  sh           a3, -4(s2)
                  lbu          a2, 4(a3)
                  lb           s7, 10(a3)
                  sb           t4, -21(s2)
                  lbu          a6, 7(s3)
                  sb           s0, 166(s11)
                  lh           s7, -15(a3)
                  lbu          a1, 1292(s11)
                  sh           t6, -10(s3)
                  sb           a7, -192(s2)
                  lb           t3, 14(a0)
                  sb           a5, 14(a3)
                  lb           t4, 5(s3)
                  sd           a2, 3(a3)
                  sb           s8, -24(s11)
                  lbu          gp, 15(s3)
                  sb           ra, -9(s3)
                  sb           ra, 9(s3)
                  lbu          s10, -3(a3)
                  lb           a7, 113(s2)
                  lb           gp, 4(a3)
                  sh           s11, -5(a0)
                  lb           s7, -15(a3) #end load_store_instr_stream_4
                  lb           gp, 721(s11)
                  sb           ra, 107(s2)
                  lbu          s10, -6(s3) #end load_store_instr_stream_1
                  sb           t3, 13(a0)
                  lhu          sp, -196(s2) #end load_store_instr_stream_2
                  lb           a2, 10(a0) #end load_store_instr_stream_3
                  sb           t2, -72(s11) #end load_store_instr_stream_0
                  la           a2, region_1+1855 #start riscv_load_store_hazard_instr_stream_1
                  lwu          t4, 1(a2)
                  srai         s9, s8, 21
                  sb           a1, 12(a2)
                  csrrs        sp, 0x340, a0
                  fence.i
                  sll          a4, s2, t0
                  sb           sp, -12(a2)
                  sb           s3, -1(a2)
                  subw         a7, sp, t2
                  lb           s5, -8(a2)
                  lbu          zero, -12(a2)
                  sb           s7, -12(a2)
                  sb           a6, 11(a2)
                  sb           sp, 11(a2)
                  lhu          s11, 11(a2)
                  lhu          tp, -1(a2)
                  c.addw       a3, a2
                  lbu          s0, 3(a2)
                  sllw         tp, s0, a2
                  sb           a6, 10(a2)
                  lb           gp, -8(a2)
                  sb           t3, -8(a2)
                  lbu          a4, -8(a2)
                  lh           s9, -5(a2) #end riscv_load_store_hazard_instr_stream_1
                  la           sp, region_1+1312 #start riscv_load_store_rand_instr_stream_4
                  csrrwi       a5, 0x340, 7
                  lb           a3, 61(sp)
                  sra          s5, gp, zero
                  sb           t1, 35(sp)
                  sb           t5, -51(sp)
                  lbu          s7, -51(sp)
                  sb           s2, 29(sp)
                  c.addi       s7, 19
                  c.addi       a7, -1
                  sb           ra, -3(sp)
                  sraw         a3, t3, a2
                  fence.i
                  lb           s10, -34(sp)
                  addiw        a0, t5, -783
                  c.lwsp       s10, 28(sp)
                  sra          t3, a2, a3
                  sb           t3, -21(sp)
                  sb           s8, 45(sp)
                  mulhsu       t6, s0, s8
                  c.mv         s11, a7
                  c.lui        gp, 2
                  lbu          zero, 50(sp)
                  c.addiw      s5, -1
                  lwu          s10, -64(sp)
                  lbu          t4, 54(sp)
                  sb           s7, -41(sp)
                  csrrw        zero, 0x340, t1
                  sd           ra, -8(sp)
                  lh           s11, -20(sp)
                  c.lwsp       a5, 12(sp)
                  fence.i
                  lb           a1, 55(sp)
                  c.sub        a2, a3
                  srlw         s5, s7, t6
                  lb           t5, -29(sp)
                  lw           a4, -28(sp) #end riscv_load_store_rand_instr_stream_4
sub_2_6:          jal          t6, 3f
0:                jal          s7, 4f
1:                jal          s8, 2f
2:                jal          a0, 5f
3:                jal          a0, 9f
4:                jal          sp, 10f
5:                c.j          0b
6:                c.j          1b
7:                jal          s7, 8f
8:                jal          s5, 11f
9:                jal          a2, 6b
10:               jal          t5, 7b
11:               sub          s5, a6, s1
                  la           s8, region_1+1837 #start load_store_instr_stream_1
                  la           a6, region_0+362 #start load_store_instr_stream_0
                  lbu          t0, -1816(s8)
                  lb           gp, -272(s8)
                  lb           a7, 140(s8)
                  sb           sp, 677(a6)
                  lbu          tp, -980(s8)
                  lb           s1, 281(a6)
                  lb           s9, -1204(s8)
                  sb           s2, 136(a6)
                  sb           tp, -411(s8)
                  sh           gp, 60(a6)
                  sb           s9, 543(a6)
                  lb           tp, -1472(s8)
                  lb           t0, -1030(s8)
                  lbu          a3, 1231(a6)
                  sh           t0, -1075(s8)
                  sb           s9, 261(a6)
                  lbu          a5, 387(a6)
                  sb           a1, -1744(s8) #end load_store_instr_stream_1
                  lbu          s5, 993(a6) #end load_store_instr_stream_0
                  la           t5, region_0+18 #start load_store_instr_stream_2
                  lhu          s0, 68(t5)
                  la           a2, region_0+791 #start load_store_instr_stream_3
                  sb           a6, 11(a2)
                  la           s7, region_0+331 #start load_store_instr_stream_4
                  la           s3, region_0+1373 #start load_store_instr_stream_0
                  la           t0, region_0+1491 #start load_store_instr_stream_1
                  lb           a0, 224(t5)
                  lh           s4, 24(t5)
                  lbu          s6, 0(s7)
                  lb           s11, -38(s3)
                  lbu          s2, -147(s7)
                  lb           a6, 148(t5)
                  lb           a4, -34(s7)
                  sb           s9, 9(t0)
                  lh           s11, -9(s7)
                  lbu          s1, 16(s3)
                  lbu          a3, 168(t5)
                  lbu          a3, 94(s7)
                  lb           a3, 254(t0)
                  sb           gp, -1(a2)
                  lbu          s6, 12(s7)
                  lw           s2, 122(t5)
                  sh           zero, 211(s7)
                  sb           s4, -10(s3)
                  lhu          s6, -113(s7)
                  lbu          sp, 15(a2)
                  sh           a0, 29(t0)
                  lbu          a6, -14(a2)
                  sb           s11, 6(a2)
                  lb           gp, 59(t5) #end load_store_instr_stream_2
                  sb           s3, 192(t0)
                  sb           a0, -198(s7) #end load_store_instr_stream_4
                  sb           a4, 8(a2)
                  sh           t5, 33(s3)
                  lhu          tp, 31(s3)
                  lb           s9, -99(t0) #end load_store_instr_stream_1
                  sb           t0, -62(s3)
                  sb           a7, 9(a2) #end load_store_instr_stream_3
                  lbu          a1, 34(s3) #end load_store_instr_stream_0
                  la           a0, region_0+1511 #start load_store_instr_stream_1
                  lhu          sp, -17(a0)
                  la           s1, region_1+1556 #start load_store_instr_stream_0
                  lb           t4, -41(s1)
                  lb           t3, 46(s1)
                  lbu          s11, -13(s1)
                  lbu          s7, 4(a0)
                  lbu          sp, -4(a0)
                  sh           ra, -54(s1)
                  sh           s0, 55(a0)
                  sw           s8, 16(s1)
                  lb           a2, 36(a0)
                  lbu          gp, 37(s1)
                  lb           t3, -43(s1)
                  lb           a1, 30(a0)
                  lb           gp, -62(s1)
                  sb           s1, -41(a0)
                  lbu          t0, -60(a0) #end load_store_instr_stream_1
                  sb           t0, -32(s1)
                  lbu          s5, -15(s1) #end load_store_instr_stream_0
                  addi         s1, zero, -2 #init loop 0 counter
                  slt          s0, gp, t6
                  addi         zero, zero, 0 #init loop 0 limit
                  srlw         sp, s10, t5
                  c.andi       a0, 12
sub_2_24_0_t:     c.subw       a1, s1
                  rem          a4, t0, t3
                  mul          gp, s6, s7
                  sraw         t3, a6, a7
                  c.srli       a5, 27
                  addi         s1, s1, 2 #update loop 0 counter
                  c.beqz       s1, sub_2_24_0_t #branch for loop 0
                  mulh         a2, a0, tp
                  la           s11, region_1+1700 #start riscv_load_store_hazard_instr_stream_2
                  lbu          s0, 43(s11)
                  ori          zero, s0, -1468
                  lbu          s7, 43(s11)
                  lbu          gp, 43(s11)
                  lbu          s7, 43(s11)
                  sb           ra, 43(s11)
                  lbu          s2, 43(s11)
                  lb           a1, 43(s11)
                  mulhsu       a4, a6, s8
                  lbu          t5, 43(s11)
                  sb           t5, 43(s11)
                  c.slli       s3, 7
                  sb           a3, 43(s11)
                  divuw        sp, t4, a1
                  lb           s1, 43(s11)
                  lbu          a5, 43(s11)
                  sb           s6, 43(s11)
                  sb           s3, 43(s11)
                  lb           sp, 43(s11) #end riscv_load_store_hazard_instr_stream_2
                  la           s0, region_0+759 #start riscv_hazard_instr_stream_1
                  lbu          a5, -199(s0)
                  lw           t6, -299(s0)
                  mulw         tp, a5, tp
                  sltiu        s8, t6, 704
                  srl          s4, s4, tp
                  lb           s4, 172(s0)
                  remuw        t4, tp, t4
                  sb           t4, 628(s0)
                  sb           a5, 1218(s0)
                  add          tp, s8, t4
                  sw           s8, 321(s0)
                  sltiu        a5, tp, -1880
                  mulhsu       t4, tp, s8
                  csrrs        s4, 0x340, tp
                  mulhu        tp, s8, t4
                  sll          t6, t6, s4
                  sb           a5, 675(s0)
                  lb           a5, -65(s0)
                  and          a5, t4, t6
                  sb           t4, 852(s0)
                  sllw         a5, a5, tp
                  ori          t4, a5, 1630
                  c.andi       a5, 16
                  c.srli       a5, 10
                  c.addi       t6, 24
                  csrrsi       tp, 0x340, 9
                  sb           a5, 472(s0)
                  slt          tp, tp, tp
                  nop
                  ori          s4, t6, 1194
                  xor          s8, s8, a5
                  c.srli       a5, 3
                  .4byte 0x00100073 # ebreak
                  c.addi       t6, 25
                  sb           t6, -288(s0)
                  c.and        a5, a5
                  xor          s4, s8, a5
                  lw           s8, 1029(s0)
                  sb           s4, 543(s0)
                  sb           tp, 78(s0) #end riscv_hazard_instr_stream_1
                  la           sp, region_0+682 #start riscv_hazard_instr_stream_5
                  sh           s11, -2(sp)
                  sb           s3, -11(sp)
                  lbu          t4, 2(sp)
                  srli         a7, s11, 34
                  fence
                  lbu          t4, -1(sp)
                  lbu          a1, -5(sp)
                  sltu         a1, s11, a1
                  lbu          s3, 13(sp)
                  sb           a7, -11(sp)
                  sh           a1, 10(sp)
                  divuw        a1, s4, s11
                  c.ebreak;c.nop;
                  sd           s4, -10(sp)
                  lb           s11, -11(sp)
                  sb           t4, -1(sp)
                  sw           a7, -2(sp)
                  sraw         s4, a7, s3
                  c.srai       a1, 25
                  c.srli       a1, 15
                  lbu          a7, -14(sp)
                  c.srli       a1, 13
                  c.subw       a1, a1
                  sb           s11, 10(sp)
                  xori         a1, a7, -684
                  mulh         s4, a7, s4
                  lh           a1, -2(sp)
                  or           s4, s11, a7
                  sb           s11, 16(sp)
                  sh           a7, 14(sp)
                  xori         s3, s4, 192
                  sllw         a7, s4, a1
                  sb           t4, 15(sp)
                  c.lui        a1, 7
                  divuw        t4, s4, s3
                  srli         s4, s3, 30
                  div          a1, a1, a7
                  sra          s3, s3, s4
                  sb           a1, -16(sp)
                  lw           a1, 2(sp)
                  lbu          s11, 5(sp)
                  c.li         t4, -1
                  lb           s3, -13(sp) #end riscv_hazard_instr_stream_5
sub_2_10:         jal          t6, 24f
0:                jal          s1, 14f
1:                c.j          9f
2:                jal          s1, 23f
3:                c.j          2b
4:                c.j          8f
5:                jal          t0, 13f
6:                jal          t0, 22f
7:                jal          t4, 11f
8:                jal          t5, 27f
9:                jal          tp, 26f
10:               jal          a3, 17f
11:               c.j          18f
12:               jal          a2, 1b
13:               c.j          0b
14:               jal          a4, 25f
15:               c.j          10b
16:               c.j          3b
17:               c.j          12b
18:               c.j          4b
19:               jal          a2, 21f
20:               jal          gp, 5b
21:               jal          sp, 6b
22:               c.j          20b
23:               jal          sp, 15b
24:               jal          s11, 19b
25:               c.j          16b
26:               jal          a2, 7b
27:               remw         s4, t0, t0
                  la           gp, region_1+690 #start riscv_load_store_hazard_instr_stream_5
                  sb           a6, -9(gp)
                  lb           a0, -9(gp)
                  lb           s3, -9(gp)
                  lb           s11, -9(gp)
                  sb           s5, -9(gp)
                  lbu          s11, -9(gp)
                  sb           s9, -16(gp)
                  sb           s5, -13(gp)
                  sb           a4, 8(gp)
                  sraw         a4, t5, t1
                  lh           a7, 6(gp)
                  sltu         s5, t1, a7
                  lh           s3, -6(gp)
                  lh           sp, -6(gp)
                  lhu          a7, -6(gp)
                  lb           s5, -6(gp)
                  sh           ra, -4(gp)
                  lh           s8, -4(gp) #end riscv_load_store_hazard_instr_stream_5
                  la           t6, region_0+53 #start riscv_load_store_rand_instr_stream_2
                  lb           tp, 1274(t6)
                  slli         s0, ra, 6
                  lhu          s10, 909(t6)
                  lb           gp, 294(t6)
                  lb           t4, 124(t6)
                  lbu          s1, 301(t6)
                  lbu          a3, 1294(t6)
                  sll          s8, zero, s0
                  srli         a0, t6, 4
                  ld           s10, 179(t6)
                  ld           zero, 1875(t6)
                  sll          s4, s1, s0
                  lbu          a1, 679(t6)
                  lbu          tp, 506(t6)
                  sllw         a7, a2, s6
                  srl          a3, s9, s7
                  and          s0, t1, s11
                  mulh         a0, t0, a7
                  lbu          s0, 82(t6)
                  remuw        s0, t4, s11
                  lbu          a4, 1786(t6)
                  c.add        s2, gp
                  sh           s9, 1755(t6)
                  lb           tp, 1182(t6)
                  sb           s3, 1838(t6)
                  slliw        s2, s3, 24
                  lhu          a3, 1925(t6)
                  lb           s8, 1560(t6) #end riscv_load_store_rand_instr_stream_2
                  la           sp, region_0+538 #start riscv_load_store_hazard_instr_stream_4
                  lb           s3, 107(sp)
                  lbu          a5, 107(sp)
                  sb           s8, 107(sp)
                  lw           a5, 70(sp)
                  mulhsu       s6, s9, a3
                  sb           ra, -20(sp)
                  lb           t0, 136(sp)
                  lh           tp, 136(sp)
                  sb           ra, -29(sp)
                  sb           a4, -29(sp)
                  lbu          a5, -29(sp)
                  srli         t6, t1, 24
                  lbu          a1, -29(sp)
                  lb           t4, -29(sp)
                  addw         s11, s8, t5
                  lbu          s10, -29(sp)
                  sb           a3, -216(sp)
                  lh           s5, -216(sp)
                  lb           s1, -216(sp)
                  sd           s3, 222(sp)
                  sb           a5, -107(sp)
                  lb           tp, -107(sp)
                  c.slli       s6, 10
                  lb           s9, -107(sp) #end riscv_load_store_hazard_instr_stream_4
                  la           a7, region_1+746 #start riscv_hazard_instr_stream_2
                  sraw         s0, a6, tp
                  slti         a6, s0, -548
                  and          tp, a6, s10
                  srliw        a1, tp, 29
                  sb           tp, -661(a7)
                  remuw        s10, a6, a6
                  sh           s3, 164(a7)
                  lb           tp, -41(a7)
                  srli         a1, s10, 4
                  sh           s0, 396(a7)
                  mul          tp, a6, s0
                  lhu          tp, -340(a7)
                  lbu          s3, -394(a7)
                  xori         a1, a6, 1067
                  divw         s0, a1, a6
                  mulw         s0, a6, a6
                  lb           a6, -652(a7)
                  lb           s10, 899(a7)
                  sb           a1, 337(a7)
                  sltiu        tp, s3, 1691
                  sh           a1, -258(a7)
                  sb           tp, -461(a7)
                  sw           s0, -246(a7)
                  lh           tp, -236(a7)
                  slli         s3, s10, 37
                  sw           s0, 602(a7)
                  c.mv         a1, s0
                  lbu          s0, -526(a7)
                  c.andi       a1, 7
                  lbu          a6, 1017(a7)
                  lbu          s3, -271(a7)
                  c.subw       s0, a1
                  lh           s10, 334(a7)
                  lhu          a6, -76(a7)
                  lwu          tp, 558(a7)
                  sltu         a6, a6, s3
                  sh           a1, 1092(a7)
                  lbu          tp, 365(a7)
                  sh           s10, 1148(a7) #end riscv_hazard_instr_stream_2
                  la           t6, region_0+1913 #start load_store_instr_stream_2
                  la           s10, region_0+1943 #start load_store_instr_stream_3
                  la           a1, region_0+324 #start load_store_instr_stream_0
                  la           tp, region_0+1586 #start load_store_instr_stream_1
                  lb           zero, -25(tp)
                  sb           s0, 38(t6)
                  lbu          a2, -53(tp)
                  lbu          sp, -24(s10)
                  sb           tp, -789(s10)
                  sb           t2, 47(tp)
                  lw           t0, 1208(a1)
                  lbu          t0, 1261(a1)
                  lbu          a4, 53(tp)
                  lb           a6, -1154(t6)
                  lbu          s0, 760(a1)
                  lhu          s4, -28(tp)
                  lb           s3, -275(t6)
                  lb           s7, 216(a1)
                  lw           s2, 240(a1)
                  lw           t3, -1497(t6)
                  lbu          t4, -1215(t6)
                  lbu          sp, -426(s10)
                  lb           t0, -1(tp)
                  lbu          t3, -1672(s10)
                  lbu          t3, 1605(a1)
                  sb           a4, -394(t6) #end load_store_instr_stream_2
                  lb           a5, -1581(s10) #end load_store_instr_stream_3
                  sb           s1, 1545(a1)
                  lb           t3, -64(tp) #end load_store_instr_stream_1
                  lbu          s11, 1497(a1) #end load_store_instr_stream_0
sub_2_9:          jal          t6, 18f
0:                c.j          16f
1:                jal          t3, 4f
2:                jal          s7, 3f
3:                c.j          9f
4:                c.j          19f
5:                c.j          13f
6:                jal          s2, 5b
7:                c.j          1b
8:                c.j          17f
9:                jal          s9, 20f
10:               c.j          6b
11:               jal          a1, 2b
12:               jal          gp, 21f
13:               jal          a3, 8b
14:               c.j          0b
15:               jal          sp, 12b
16:               c.j          7b
17:               c.j          11b
18:               c.j          10b
19:               jal          s2, 15b
20:               jal          a3, 14b
21:               addiw        s2, t1, 87
sub_2_8:          jal          t6, 9f
0:                c.j          12f
1:                jal          t4, 3f
2:                jal          s2, 6f
3:                jal          a5, 2b
4:                jal          s3, 13f
5:                c.j          11f
6:                c.j          8f
7:                jal          a4, 10f
8:                jal          a7, 5b
9:                jal          s9, 0b
10:               c.j          4b
11:               c.j          14f
12:               jal          tp, 7b
13:               jal          gp, 1b
14:               xori         a0, s0, -107
sub_2_7:          jal          t6, 0f
0:                c.j          2f
1:                jal          t0, 17f
2:                jal          t0, 9f
3:                c.j          16f
4:                jal          gp, 3b
5:                c.j          6f
6:                c.j          12f
7:                c.j          14f
8:                jal          sp, 13f
9:                jal          a1, 7b
10:               jal          a3, 4b
11:               jal          a0, 10b
12:               jal          s9, 1b
13:               c.j          15f
14:               jal          s10, 8b
15:               jal          gp, 11b
16:               jal          s0, 5b
17:               c.or         s0, a3
                  la           sp, region_0+1679 #start riscv_load_store_rand_instr_stream_5
                  c.and        a4, s1
                  remu         a5, s9, a2
                  c.addw       a5, s1
                  lb           s7, 7(sp)
                  sb           t2, -4(sp)
                  lhu          a4, -5(sp)
                  lh           a7, 1(sp)
                  lh           s11, 7(sp)
                  lb           a2, -10(sp)
                  sraw         s7, gp, a5
                  sw           a6, -3(sp)
                  fence
                  fence
                  xor          t3, zero, s6
                  mulh         s1, a1, a1
                  lb           a4, -13(sp)
                  lh           s8, -11(sp)
                  mulh         zero, s1, s8
                  and          a5, gp, a3
                  lhu          s2, -13(sp)
                  lb           tp, 3(sp)
                  lb           t6, 12(sp) #end riscv_load_store_rand_instr_stream_5
                  la           s4, region_0+594 #start load_store_instr_stream_1
                  la           t5, region_0+66 #start load_store_instr_stream_0
                  lbu          s9, 41(t5)
                  lb           a1, 192(s4)
                  lbu          s1, -192(s4)
                  lbu          zero, -21(t5)
                  sh           s10, -12(t5)
                  lhu          t3, 36(t5)
                  sb           s11, 240(s4)
                  lbu          a5, 47(t5)
                  sb           t4, 148(s4)
                  sw           tp, 18(t5)
                  sb           a1, 186(s4) #end load_store_instr_stream_1
                  lhu          t6, -28(t5) #end load_store_instr_stream_0
                  la           t4, region_0+1819 #start riscv_load_store_rand_instr_stream_3
                  lbu          t5, -24(t4)
                  mulhu        s11, a3, a2
                  lbu          s4, -33(t4)
                  csrrw        a3, 0x340, t3
                  mulh         a0, a1, s9
                  sd           t2, -19(t4)
                  c.srli       s0, 30
                  remu         s1, ra, tp
                  sub          s6, s9, t2
                  addw         a6, s6, s10
                  sh           a1, 43(t4)
                  lbu          s4, 46(t4)
                  sh           s5, -13(t4)
                  lb           s7, 44(t4)
                  sh           t2, -17(t4)
                  fence.i
                  srli         t0, gp, 29
                  divu         s10, t5, s4
                  sb           s1, -24(t4)
                  ori          tp, t0, -1912
                  sh           a1, -5(t4)
                  divu         a4, t5, a1
                  mulh         a2, a4, s9
                  .4byte 0x00100073 # ebreak
                  srli         t3, t1, 15
                  sh           s3, 23(t4)
                  lb           s4, -56(t4)
                  lb           s11, -29(t4)
                  mulw         t5, a2, s0
                  sllw         s10, a6, s5
                  auipc        a5, 605374
                  c.li         s8, 14
                  add          zero, tp, t4
                  .4byte 0x00100073 # ebreak
                  sb           ra, 64(t4)
                  lbu          tp, -22(t4) #end riscv_load_store_rand_instr_stream_3
                  la           s11, region_0+562 #start load_store_instr_stream_1
                  lw           a4, -14(s11)
                  la           t0, region_1+1355 #start load_store_instr_stream_0
                  lh           a4, 345(t0)
                  lhu          a2, 8(s11)
                  lh           a3, 0(s11)
                  lb           t4, -3(s11)
                  lb           t5, -13(s11)
                  lb           a4, -56(t0)
                  lb           s4, 0(s11)
                  sh           s7, -1045(t0)
                  lbu          gp, -2(s11)
                  lbu          a3, 198(t0)
                  lb           s6, -13(s11)
                  sh           ra, -4(s11) #end load_store_instr_stream_1
                  lbu          zero, -912(t0) #end load_store_instr_stream_0
                  addiw        t0, s7, 100
                  auipc        s2, 233414
                  div          s3, s3, s11
                  csrrwi       a6, 0x340, 28
                  fence.i
                  c.ebreak;c.nop;
                  xori         s5, s1, 851
                  srl          t4, s11, a1
                  div          s7, a3, s6
                  c.sub        a0, a4
                  lui          t5, 124054
                  csrrs        a4, 0x340, s0
                  .4byte 0x00100073 # ebreak
                  csrrc        a1, 0x340, t1
                  sub          a1, s0, a7
                  andi         a6, a6, 1455
                  csrrci       gp, 0x340, 24
                  or           a5, s4, s6
                  c.add        s5, t5
                  srli         s6, a4, 63
                  c.subw       a5, s1
                  c.ebreak;c.nop;
                  andi         t4, t3, 240
                  csrrw        t0, 0x340, gp
                  c.addi4spn   a4, sp, 784
                  c.addi16sp   sp, 336
                  c.andi       s1, -1
                  c.li         s7, 30
                  lui          sp, 901165
                  slliw        t4, s0, 22
                  slt          gp, s7, s7
                  sub          s8, s1, a5
                  addw         sp, t5, s10
                  divuw        a6, sp, t0
                  sraw         s9, t2, s9
                  slli         t6, gp, 5
                  c.li         s1, 25
                  fence.i
                  bge          s6, tp, 52f
                  c.beqz       a2, 56f
                  divu         a3, s0, s11
                  c.sub        a5, a5
                  c.addw       a0, a4
                  c.lui        a0, 24
                  csrrw        t6, 0x340, s6
                  srai         s8, t0, 25
                  auipc        sp, 257150
                  c.mv         s10, t5
                  remuw        gp, t6, s7
                  rem          t0, t3, a1
                  c.andi       a4, -1
                  and          t5, a6, s6
52:               sltiu        s11, s10, -1735
                  c.subw       a5, s0
                  sltu         s10, t4, s3
                  c.andi       a4, 25
56:               beq          t5, s9, 60f
                  c.andi       a4, 11
                  mulhsu       a1, t3, a3
                  c.li         s3, -1
60:               fence.i
                  .4byte 0x00100073 # ebreak
                  fence.i
                  sltu         s5, s7, a7
                  andi         t3, s6, 1824
                  sltu         a3, s9, a0
                  slti         tp, a6, -322
                  sraw         a5, s9, a3
                  srl          t0, s3, s0
                  c.slli       s0, 10
                  rem          s10, s9, a5
                  csrrc        t0, 0x340, gp
                  remuw        s7, t0, s11
                  addi         t4, s0, -890
                  slt          s0, a3, a7
                  srl          a7, a4, tp
                  sltiu        a3, zero, -1866
                  c.srli       a0, 1
                  c.li         s3, -1
                  add          t3, s3, s4
                  csrrwi       s11, 0x340, 21
                  slt          s10, s11, a6
                  csrrwi       s8, 0x340, 22
                  csrrci       a1, 0x340, 0
                  bne          s6, s11, 85f
85:               c.addi16sp   sp, 240
                  csrrsi       a3, 0x340, 21
                  c.addi16sp   sp, 16
                  xori         a4, a7, -1646
                  subw         s7, a1, a4
                  c.addi       s7, -1
                  mulhsu       a0, t5, s4
                  csrrs        a0, 0x340, tp
                  subw         a4, a1, t3
                  .4byte 0x00100073 # ebreak
                  sub          s6, a5, sp
                  sll          a0, t1, s1
                  lui          s2, 324933
                  sub          t4, s2, a5
                  auipc        gp, 482297
                  c.mv         t0, t0
                  fence.i
                  remu         t0, t4, t1
                  fence
                  lui          s7, 382142
                  c.xor        s0, a2
                  addi         s5, a3, 426
                  rem          s10, t4, t5
                  c.ebreak;c.nop;
                  csrrwi       s4, 0x340, 30
                  bgeu         sp, sp, 123f
                  addi         a0, s7, 1539
                  c.addi       s0, 3
                  c.or         a2, a5
                  c.addw       a1, a5
                  slliw        s5, a3, 31
                  csrrwi       s8, 0x340, 24
                  srai         gp, t3, 18
                  c.bnez       a3, 121f
                  add          s1, zero, zero
                  subw         s8, t4, a1
121:              sub          a3, a5, s0
                  bgeu         t5, t6, 136f
123:              sltu         sp, t3, zero
                  c.mv         a1, s9
                  sra          t3, a7, s0
                  mulw         a2, s4, s0
                  la           s7, region_1+58 #start riscv_load_store_rand_instr_stream_0
                  lh           s3, -14(s7)
                  slti         s9, a7, 499
                  lb           s10, 8(s7)
                  c.srli       a0, 15
                  sh           sp, 16(s7)
                  sb           s3, 11(s7)
                  srli         s4, s10, 39
                  lbu          a3, 11(s7)
                  slliw        t0, s6, 10
                  lb           t6, 0(s7)
                  and          tp, a3, a7
                  sw           a0, -14(s7)
                  csrrs        a5, 0x340, s6
                  sb           s3, -1(s7)
                  srl          s5, s9, t6
                  srliw        s0, s6, 13
                  sub          s1, tp, s9
                  lw           zero, -10(s7)
                  and          s2, a4, ra
                  lbu          s9, -9(s7)
                  lb           s3, 1(s7)
                  c.xor        a3, a5
                  lbu          a4, 7(s7)
                  sraw         a2, s0, s1
                  add          gp, s3, tp
                  lbu          s3, -13(s7)
                  lh           t5, 14(s7)
                  lb           t0, 1(s7)
                  lbu          s6, -1(s7)
                  lbu          a1, -8(s7)
                  mulhsu       a0, sp, t5
                  sh           t3, 14(s7)
                  lbu          t6, -4(s7)
                  lbu          t5, 13(s7)
                  c.add        a1, a2
                  sb           sp, 5(s7)
                  auipc        a2, 438486
                  lbu          zero, 9(s7)
                  lb           s6, -11(s7) #end riscv_load_store_rand_instr_stream_0
                  bge          s1, t3, 134f
                  bgeu         a5, a7, 136f
                  srliw        a0, t3, 5
                  subw         s0, t2, zero
                  rem          t0, tp, s4
                  sltu         a2, tp, a2
                  c.mv         a4, t2
134:              blt          t6, tp, 149f
                  c.addw       a2, a5
136:              c.ebreak;c.nop;
                  divuw        a5, s5, t2
                  remu         s3, a7, tp
                  c.srli       a2, 23
                  div          s10, s5, sp
                  c.subw       a1, a0
                  add          sp, s8, a6
                  remu         t4, t4, a1
                  c.and        a3, a5
                  divw         s10, s5, s11
                  c.addw       s1, s1
                  c.srli       a3, 1
                  c.sub        s1, s1
149:              ori          a2, tp, 788
                  c.li         s10, 18
                  c.beqz       a5, 162f
                  c.beqz       a2, 164f
                  div          a4, a0, s4
                  sll          s9, s11, s0
                  .4byte 0x00100073 # ebreak
                  srlw         s8, a3, s2
                  blt          t4, zero, 166f
                  xor          s1, t6, t2
                  mulw         tp, a3, tp
                  blt          s11, s0, 174f
                  slti         t6, s9, 969
162:              div          a2, a0, a7
                  bge          a4, t4, 182f
164:              add          s7, t6, zero
                  sra          s2, a6, t5
166:              addiw        s11, s4, -989
                  beq          tp, a7, 168f
168:              and          s7, t1, t3
                  remw         s10, zero, t1
                  divuw        t6, a3, t4
                  slli         s9, s8, 37
                  srli         gp, t2, 26
                  c.addiw      a6, -1
174:              csrrs        sp, 0x340, a4
                  srl          s11, a2, s10
                  c.mv         gp, gp
                  slli         s0, s8, 11
                  csrrc        s2, 0x340, a3
                  sra          zero, sp, s1
                  lui          t0, 360196
                  div          s0, t6, s2
182:              c.beqz       a5, 198f
                  sraw         s6, t4, t5
                  sraiw        s6, s6, 8
                  add          a6, s9, t5
                  c.and        a5, s0
                  ori          s9, s0, -461
                  mul          zero, a6, a1
                  subw         a2, a6, gp
                  c.slli       s0, 3
                  sll          s0, s2, s2
                  c.andi       a2, -1
                  remw         s0, a0, s6
                  .4byte 0x00100073 # ebreak
                  sll          t3, a0, t1
                  ori          tp, a3, 1547
                  bne          a6, tp, 199f
198:              bne          t0, gp, 201f
199:              c.slli       s0, 25
                  remuw        s11, t5, s8
201:              csrrc        a4, 0x340, a6
                  bne          gp, s5, 217f
                  c.addi16sp   sp, -16
                  mulhu        s6, s2, s3
                  csrrsi       a3, 0x340, 0
                  sraw         zero, tp, s10
                  sra          a6, s11, t1
                  c.addi4spn   a2, sp, 912
                  divu         a2, s5, a7
                  slli         gp, s2, 28
                  slti         s9, s0, -159
                  addw         s5, t1, ra
                  div          a0, s6, a3
                  fence
                  csrrwi       t5, 0x340, 0
                  csrrw        t0, 0x340, gp
217:              sra          a2, t2, t2
                  or           s5, zero, s9
                  bne          s6, a2, 224f
                  slt          a7, t4, t5
                  sraw         a7, s5, a4
                  remw         s7, ra, s8
                  mulh         s10, s7, a1
224:              mulw         sp, t3, s3
                  c.ebreak;c.nop;
                  bltu         s5, a4, 232f
                  mulhu        a2, a1, t5
                  csrrw        s0, 0x340, a5
                  sltiu        tp, t0, -1102
                  remu         a6, a2, t4
                  c.xor        a0, a1
232:              csrrs        s4, 0x340, a1
                  remu         s4, s7, t6
                  c.ebreak;c.nop;
                  csrrsi       s5, 0x340, 10
                  c.addw       a1, a5
                  c.nop
                  ori          a3, sp, 1364
                  c.nop
                  srlw         a0, t3, s0
                  divuw        s4, gp, a7
                  rem          s4, t5, t4
                  csrrc        s9, 0x340, t6
                  .4byte 0x00100073 # ebreak
                  slti         s6, s2, 1258
                  subw         s3, tp, s11
                  divw         t6, s8, s10
                  rem          t0, s7, zero
                  fence.i
                  c.addi16sp   sp, 128
                  csrrsi       s4, 0x340, 0
                  csrrs        s8, 0x340, a2
                  c.slli       s0, 18
                  c.add        s1, tp
                  srliw        s11, t1, 21
                  auipc        t3, 114883
                  slliw        s7, s6, 31
                  srliw        s10, s9, 5
                  c.or         a5, a1
                  addiw        t5, s4, 1511
                  c.or         a4, a4
                  fence.i
                  c.srai       s1, 2
                  beq          s6, t6, 267f
                  csrrci       a3, 0x340, 0
                  c.mv         s1, a0
267:              c.srli       s1, 9
                  xori         a7, tp, 852
                  subw         s2, s3, a4
                  sltiu        zero, t6, 1023
                  c.and        s0, a3
                  c.addi4spn   s1, sp, 416
                  sraw         s7, s11, zero
                  c.lui        s7, 14
                  slti         s7, t0, 1265
                  c.addi16sp   sp, 448
                  bne          s11, s9, 287f
                  mulw         s3, s5, a3
                  c.addw       a0, a0
                  fence.i
                  addiw        s0, t1, 944
                  addiw        a1, a2, -318
                  mul          zero, s3, a0
                  srliw        s1, a6, 7
                  divuw        s3, a4, s5
                  subw         a0, s2, t0
287:              auipc        t6, 244589
                  c.srai       a2, 15
                  c.and        a2, s0
                  c.xor        a5, a2
                  slti         s4, a3, -766
                  c.addi       s8, 15
                  xor          t0, s4, t3
                  and          s5, s7, t2
                  addi         s8, s2, -971
                  xori         s1, t1, -1895
                  c.srli       s0, 30
                  xori         a7, a0, 1060
                  c.addi16sp   sp, -16
                  c.slli       s11, 26
                  c.andi       a0, -1
                  c.addw       a0, a1
                  csrrsi       s10, 0x340, 5
                  c.srai       s0, 6
                  c.srli       a5, 17
                  .4byte 0x00100073 # ebreak
                  div          s2, tp, a5
                  addi         a0, ra, 296
                  c.li         s5, -1
                  c.bnez       a1, 318f
                  auipc        s7, 525885
                  slt          s5, s1, t6
                  c.lui        a6, 5
                  add          t0, tp, ra
                  xori         t3, s7, -1452
                  bge          s10, s2, 334f
                  sltiu        t5, s8, 1628
318:              c.beqz       a3, 324f
                  blt          a1, sp, 337f
                  slliw        a1, a7, 14
                  andi         a1, s5, 2044
                  mulw         t3, ra, s7
                  csrrci       s10, 0x340, 0
324:              slti         a7, a7, 368
                  csrrsi       zero, 0x340, 10
                  c.srai       a0, 22
                  c.add        s1, a3
                  blt          s1, a5, 345f
                  mulh         tp, a7, s3
                  srlw         s8, s9, s6
                  mul          a2, s9, t5
                  slliw        tp, gp, 12
                  c.ebreak;c.nop;
334:              divu         s1, sp, t1
                  sub          s11, t4, a6
                  divuw        a0, tp, s3
337:              addw         s11, s7, a6
                  divuw        t4, a0, s10
                  bne          tp, a7, 349f
                  srai         s3, gp, 1
                  csrrwi       t3, 0x340, 22
                  srl          s5, ra, t2
                  .4byte 0x00100073 # ebreak
                  srai         sp, zero, 50
345:              srlw         t5, s8, t6
                  c.and        a2, a1
                  csrrw        s9, 0x340, a2
                  fence.i
349:              div          t4, a4, a7
                  addi         a7, a1, 1496
                  add          t6, tp, a5
                  mulhu        t5, s4, a2
                  mul          zero, s7, a6
                  lui          tp, 34641
                  slti         a6, ra, -376
                  csrrsi       a1, 0x340, 0
                  csrrs        a7, 0x340, sp
                  c.addi4spn   a1, sp, 224
                  sltiu        zero, s8, 1516
                  and          s1, zero, s9
                  add          gp, s10, sp
                  mulh         t4, s3, s0
                  remu         s8, tp, s5
                  divuw        t6, a1, a4
                  lui          s3, 342161
                  c.addw       a5, s1
                  csrrc        a2, 0x340, t4
                  mul          s5, tp, t1
                  sllw         s3, a2, t3
                  bge          s0, a0, 387f
                  mulw         s3, t2, t6
                  blt          a7, a0, 387f
                  c.beqz       s1, 376f
                  beq          s7, a6, 386f
                  c.li         t5, -1
376:              and          t5, a6, s9
                  bltu         t3, a6, 383f
                  sltu         s0, a4, tp
                  rem          zero, s8, zero
                  addw         a5, t0, t6
                  c.slli       a1, 17
                  sra          s8, t2, s11
383:              csrrw        a5, 0x340, s7
                  .4byte 0x00100073 # ebreak
                  slt          s9, s8, s2
386:              c.mv         s6, a2
387:              bge          t0, gp, 397f
                  c.mv         sp, s4
                  c.lui        t6, 26
                  xor          a0, s5, a3
                  add          a7, s4, a3
                  fence.i
                  sraiw        t3, s0, 10
                  c.or         a5, s1
                  csrrc        s11, 0x340, s10
                  c.beqz       a0, 414f
397:              addi         t4, a1, -280
                  sub          s5, zero, t5
                  rem          a2, t2, t6
                  c.addi       s3, -1
                  c.addiw      tp, 31
                  bne          s7, t0, 406f
                  subw         a3, zero, s3
                  slti         s1, s5, 1371
                  mul          t3, t1, t4
406:              c.andi       s1, -1
                  srli         s8, t0, 34
                  mulhu        s10, s4, gp
                  csrrci       t6, 0x340, 3
                  c.sub        a4, a3
                  mulhu        s5, s9, s1
                  sra          a6, t4, a6
                  c.andi       s1, 3
414:              sraiw        a3, sp, 1
                  addi         t4, a4, -241
                  blt          t0, s10, 427f
                  bge          s5, tp, 426f
                  mulhu        tp, ra, t1
                  c.or         a3, s0
                  remw         a7, s10, a3
                  xor          gp, a1, s1
                  c.lui        a4, 31
                  bne          t3, ra, 442f
                  c.add        s5, t0
                  addw         t4, ra, a7
426:              bltu         ra, t1, 440f
427:              add          a3, a6, s2
                  fence.i
                  c.addw       a4, a5
                  xor          s7, t1, t1
                  srl          sp, gp, t4
                  xori         s7, s5, -562
                  or           t3, t4, zero
                  and          sp, sp, zero
                  addiw        a3, s3, 1794
                  c.slli       a1, 7
                  csrrwi       zero, 0x340, 31
                  sltu         s5, t6, zero
                  sll          s7, t2, s11
440:              c.addw       s0, a5
                  add          s4, t6, a7
442:              slliw        tp, s7, 11
                  remuw        s8, s1, a2
                  add          a5, a6, s2
                  addi         s0, zero, -7 #init loop 0 counter
                  addi         zero, zero, 0 #init loop 0 limit
                  and          s1, s0, s2
sub_2_27_0_t:     slt          a5, a5, s4
                  slli         t6, t3, 42
                  sltiu        s9, t2, 806
                  or           a4, s1, ra
                  addi         s0, s0, 7 #update loop 0 counter
                  divuw        s3, a3, sp
                  srliw        a7, s6, 31
                  c.or         a5, a5
                  c.addiw      t6, 20
                  csrrw        a3, 0x340, t0
                  srliw        sp, a1, 26
                  c.or         a0, s0
                  slli         s8, zero, 19
                  c.addi4spn   a2, sp, 720
                  c.addw       a4, a5
                  xor          s4, s1, a6
                  divu         a3, s0, s2
                  c.beqz       s0, sub_2_27_0_t #branch for loop 0
                  mul          t4, s2, s8
                  bne          ra, t3, 458f
                  c.sub        s0, a2
                  csrrw        tp, 0x340, t0
                  sub          a7, a1, s2
                  c.lui        s8, 5
                  c.mv         s7, t6
                  slti         a3, a2, -889
                  fence
                  slli         a7, s0, 27
                  c.or         a1, a3
                  subw         s9, a2, s7
                  divu         s4, a7, t4
                  csrrwi       s8, 0x340, 6
458:              csrrci       s6, 0x340, 3
                  sraiw        a1, ra, 15
                  xor          s6, sp, s11
                  subw         a2, t6, s9
                  lui          a4, 840813
                  c.ebreak;c.nop;
                  csrrci       s9, 0x340, 5
                  mulw         s6, a3, s10
                  ori          a4, s0, -1384
                  srli         s2, a3, 19
                  remuw        zero, t1, a3
                  c.sub        a5, a4
                  srlw         a7, zero, s10
                  sraiw        s0, s3, 9
                  divw         t5, s8, a3
                  srliw        s5, a6, 0
                  srai         s3, t1, 21
                  divw         sp, a2, s4
                  c.lui        s6, 8
                  remuw        tp, t5, gp
                  mulhsu       s8, sp, ra
                  ori          t0, s2, -1592
                  bltu         a2, gp, 486f
                  sra          a0, a2, a1
                  mul          s11, ra, t2
                  divuw        a7, t3, s8
                  c.mv         s7, s7
                  bgeu         s10, s4, 488f
486:              xor          s3, a7, t6
                  csrrsi       s8, 0x340, 0
488:              srliw        s1, tp, 23
                  c.and        a1, s0
                  remw         t3, t1, a2
                  .4byte 0x00100073 # ebreak
                  sraiw        a6, s0, 29
                  bge          s3, a3, 509f
                  c.addw       s1, a3
                  remw         sp, a7, s8
                  addw         s6, sp, s6
                  rem          t0, t2, a0
                  mulw         s1, t2, a3
                  c.slli       s9, 20
                  c.addi       s3, -1
                  sltiu        s0, t1, 1247
                  divw         s3, t5, a1
                  c.subw       a4, a2
                  mulh         s9, a5, s10
                  divw         s8, s10, s9
                  c.mv         t6, s9
                  srli         tp, a4, 25
                  csrrc        s11, 0x340, t1
509:              divu         s6, a7, s5
                  c.slli       a0, 11
                  c.and        a1, a4
                  c.slli       s5, 26
                  addiw        t3, s6, 1866
                  fence.i
                  sltu         tp, s0, a5
                  addi         a2, t6, 873
                  rem          a0, t1, s0
                  addiw        sp, s6, 90
                  sra          s1, t5, a5
                  remw         a3, a4, t1
                  divuw        s2, a2, s1
                  c.srli       a0, 26
                  fence.i
                  srl          a1, s8, gp
                  sub          t4, t2, a4
                  addiw        s1, s2, -1331
                  srlw         t0, t0, s9
                  c.xor        a1, a2
                  addw         s11, s7, s9
                  c.srai       s1, 17
                  c.or         s1, s0
                  csrrsi       s3, 0x340, 18
                  c.ebreak;c.nop;
                  sltiu        tp, s7, -767
                  subw         a7, a7, sp
                  mulw         a3, s6, s2
                  c.lui        t3, 20
                  srl          s7, s10, a3
                  srai         s7, gp, 26
                  c.li         s2, -1
                  c.srli       s0, 1
                  mul          gp, a3, a5
                  sub          s2, gp, a0
                  c.and        a1, s1
                  csrrwi       a1, 0x340, 27
                  csrrc        s9, 0x340, sp
                  c.subw       a4, a1
                  sltiu        a7, s8, -1639
                  c.xor        s0, a4
                  auipc        t3, 450458
                  mulhsu       s3, a0, tp
                  csrrs        sp, 0x340, tp
                  srl          a4, t5, t6
                  csrrsi       s2, 0x340, 14
                  srlw         s7, s9, s11
                  srli         a7, a1, 15
                  c.nop
                  div          s3, a6, t5
                  sraiw        a7, s11, 10
                  c.andi       a0, -1
                  bge          t3, t3, 569f
                  srliw        s3, t5, 29
                  c.srai       s0, 30
                  c.sub        s0, a4
                  nop
                  csrrci       s5, 0x340, 3
                  c.sub        s1, a4
                  sraiw        tp, s0, 1
569:              c.and        s1, s0
                  div          t3, a5, s6
                  c.addiw      a1, -1
                  remuw        zero, t3, a1
                  csrrci       a4, 0x340, 0
                  sraiw        s2, a4, 6
                  slliw        s5, a0, 17
                  c.addw       s1, a1
                  csrrw        t5, 0x340, a2
                  c.addiw      a5, -1
                  csrrw        a1, 0x340, gp
                  c.srli       s1, 23
                  bltu         t6, s4, 595f
                  c.srli       a5, 27
                  c.addi4spn   a0, sp, 960
                  sltiu        s3, tp, -74
                  bge          sp, a3, 600f
                  mul          a6, a6, s5
                  srl          s2, a3, t2
                  c.xor        s1, a0
                  csrrc        gp, 0x340, sp
                  sll          s3, zero, s5
                  sub          a5, t6, ra
                  addi         gp, t6, -1689
                  div          t5, a3, tp
                  addiw        a6, s11, -1593
595:              andi         t0, a0, -615
                  lui          s7, 152061
                  blt          s3, s9, 615f
                  auipc        a7, 469677
                  c.or         a3, a3
600:              ori          s1, s8, -1529
                  csrrwi       s9, 0x340, 0
                  csrrc        s7, 0x340, a5
                  mulhu        s10, a3, a5
                  c.nop
                  bgeu         s8, t2, 615f
                  remw         t4, s11, s11
                  srai         zero, s4, 62
                  remu         s1, t6, a6
                  sllw         s0, a0, ra
                  c.srai       a2, 7
                  mul          tp, ra, s2
                  ori          sp, s7, 1195
                  and          t4, zero, a0
                  c.sub        s1, a4
615:              xor          a0, a7, a5
                  c.or         a0, a4
                  srliw        s10, s5, 15
                  addiw        s9, a0, -1019
                  c.addi16sp   sp, 96
                  c.lui        a3, 4
                  c.sub        s0, a0
                  c.addiw      s0, 15
                  c.addiw      t4, -1
                  xori         t3, t3, 1666
                  .4byte 0x00100073 # ebreak
                  slliw        s4, s6, 23
                  .4byte 0x00100073 # ebreak
                  csrrs        s11, 0x340, s11
                  sltu         zero, t3, a1
                  div          t4, t6, t3
                  csrrci       s11, 0x340, 0
                  c.bnez       s1, 637f
                  slt          s4, s9, t2
                  or           s10, a6, s10
                  c.subw       a3, s0
                  sllw         s7, s9, s4
637:              csrrc        a4, 0x340, sp
                  c.addi16sp   sp, 224
                  c.addi4spn   s0, sp, 528
                  nop
                  c.or         a3, a4
                  addw         a6, s4, t0
                  c.addi       s3, -1
                  subw         a3, s2, t0
                  slti         tp, zero, -152
                  sltiu        a6, a2, 1054
                  addi         a6, t0, 1868
                  srl          s2, sp, a6
                  la           s10, region_0+1444 #start riscv_load_store_hazard_instr_stream_3
                  lb           a1, -89(s10)
                  lbu          s2, -225(s10)
                  lb           a3, -225(s10)
                  lb           a0, -225(s10)
                  sb           s7, 35(s10)
                  csrrs        s5, 0x340, s6
                  srai         s7, a0, 63
                  sh           s11, 234(s10)
                  sb           s3, 24(s10)
                  sw           a1, -68(s10)
                  lbu          s4, -59(s10)
                  lbu          s0, -151(s10)
                  lb           sp, 111(s10)
                  lbu          tp, 111(s10)
                  lbu          a5, 111(s10)
                  lbu          t6, -125(s10)
                  lbu          a5, 195(s10)
                  csrrwi       a1, 0x340, 19
                  lb           s5, 195(s10)
                  lb           s5, 252(s10) #end riscv_load_store_hazard_instr_stream_3
                  slli         s1, t5, 57
                  divw         a3, a6, s9
                  c.subw       a1, s1
                  mulw         t3, s6, tp
                  csrrw        s4, 0x340, a3
                  sraiw        t5, a5, 5
                  c.addiw      s9, 13
                  .4byte 0x00100073 # ebreak
                  c.addi4spn   s1, sp, 272
                  c.lui        s3, 26
                  csrrsi       zero, 0x340, 0
                  csrrc        s3, 0x340, s10
                  beq          s5, t2, 663f
                  c.add        t0, t1
663:              auipc        t6, 754799
                  remu         zero, t0, s6
                  srli         a6, zero, 43
                  c.addi4spn   a1, sp, 240
                  c.srli       s0, 8
                  bgeu         t4, t6, 676f
                  csrrsi       s1, 0x340, 0
                  srlw         t0, s3, s4
                  c.addi16sp   sp, -16
                  bne          a5, s9, 686f
                  mulw         a1, s3, sp
                  srli         t5, ra, 30
                  c.ebreak;c.nop;
676:              or           s5, a0, a4
                  add          gp, s10, t5
                  mulw         tp, s9, sp
                  sraiw        s8, s7, 17
                  sltu         s8, a0, a3
                  beq          t5, a2, 684f
                  remuw        s4, t0, s1
                  remuw        s6, t6, gp
684:              sltu         t0, s1, t0
                  c.bnez       a3, 692f
686:              divw         s8, a4, s5
                  srli         t3, tp, 22
                  c.add        a4, t4
                  subw         s4, s1, a4
                  divuw        s11, gp, a6
                  c.add        a0, s7
692:              c.or         s1, s1
                  add          s0, t2, tp
                  and          s1, t3, t1
                  sraiw        zero, t5, 19
                  srl          s3, t2, s0
                  c.ebreak;c.nop;
                  csrrw        s6, 0x340, a1
                  csrrci       s9, 0x340, 29
                  c.sub        a5, s0
                  sltiu        s5, s10, 1121
                  xori         s7, t4, 1054
                  csrrsi       a3, 0x340, 21
                  slti         s0, zero, -1366
                  c.subw       a2, a0
                  c.subw       a4, s1
                  mul          t4, ra, gp
                  srai         s0, s9, 19
                  c.xor        a0, a0
                  mulh         tp, s11, t1
                  fence
                  mul          t5, tp, t1
                  sltiu        s9, a5, -1610
                  sltu         a6, s3, tp
                  c.add        s9, a7
                  c.lui        s11, 15
                  divw         t0, s5, a4
                  slliw        gp, s6, 17
                  c.addi4spn   s0, sp, 272
                  c.xor        s1, a3
                  sraiw        s3, sp, 27
                  beq          t3, t6, 723f
723:              c.beqz       s0, 740f
                  c.ebreak;c.nop;
                  c.addi16sp   sp, -16
                  addiw        tp, s3, -769
                  c.add        s4, a2
                  mulh         t6, a5, t4
                  or           s9, s2, t5
                  c.addw       a4, a1
                  c.xor        s1, s1
                  bltu         s9, s10, 733f
733:              csrrs        a1, 0x340, a1
                  mulh         s7, sp, ra
                  fence.i
                  bge          s7, s2, 746f
                  remw         s1, zero, t1
                  srai         s11, a4, 0
                  or           s10, s7, s10
740:              bltu         a5, s8, 746f
                  remu         a6, gp, a7
                  fence.i
                  c.lui        s2, 18
                  div          s7, a6, s0
                  csrrc        a7, 0x340, a1
746:              bltu         a6, gp, 750f
                  divw         s3, a2, a4
                  bge          a5, t0, 764f
                  srl          sp, s9, t4
750:              srl          sp, a3, s1
                  bltu         s8, s10, 764f
                  blt          s1, a5, 764f
                  sraiw        s3, a5, 29
                  c.add        a6, s2
                  xor          s2, s8, a5
                  ori          t3, t2, -24
                  sraw         a3, t1, tp
                  c.srai       a5, 4
                  auipc        t5, 988691
                  csrrwi       s0, 0x340, 25
                  c.mv         t4, a1
                  divu         a5, t5, a2
                  c.mv         a4, s0
764:              sltiu        s8, a6, 506
                  c.bnez       a4, 768f
                  c.addi       t4, -1
                  auipc        s11, 456660
768:              add          s1, t4, sp
                  sltiu        t6, t5, 1998
                  divuw        a2, t6, a5
                  c.sub        a5, a0
                  subw         gp, t0, s3
                  rem          a5, s8, s3
                  srai         tp, s5, 14
                  divw         s11, s7, s5
                  addiw        a6, s8, -425
                  c.addiw      t0, 26
                  c.beqz       a0, 781f
                  srliw        a7, gp, 11
                  c.andi       a2, 4
781:              c.slli       s3, 30
                  c.andi       a2, -1
                  and          zero, a6, s4
                  div          t6, s5, s9
                  c.addiw      a3, -1
                  c.nop
                  sraw         sp, s5, tp
                  csrrc        zero, 0x340, s11
                  addi         zero, tp, -1339
                  c.nop
                  sltiu        a5, t0, 1218
                  c.addi16sp   sp, -16
                  c.nop
                  csrrs        a4, 0x340, t0
                  csrrsi       s9, 0x340, 16
                  sub          sp, t6, tp
                  lui          s0, 988488
                  mulhu        s10, t2, t3
                  c.bnez       s1, 806f
                  auipc        s11, 225071
                  slliw        s5, t4, 11
                  mulw         t0, s3, s1
                  sraw         a7, ra, s4
                  c.addiw      a1, -1
                  divw         s3, s10, a6
806:              csrrs        s4, 0x340, ra
                  csrrci       t3, 0x340, 3
                  lui          s3, 997833
                  srai         t5, s1, 59
                  c.addiw      s10, -1
                  c.srai       a1, 1
                  c.mv         gp, s6
                  c.slli       t0, 14
                  srli         t0, t5, 41
                  addi         t0, t1, 981
                  bltu         a2, a1, 831f
                  c.srli       s1, 6
                  sltiu        s9, a0, 986
                  beq          t0, gp, 834f
                  mul          a6, ra, a6
                  csrrci       a1, 0x340, 8
                  c.mv         s7, s2
                  auipc        s11, 883885
                  c.addi4spn   s1, sp, 704
                  sll          tp, sp, t1
                  remu         s3, t2, tp
                  c.ebreak;c.nop;
                  sltu         s6, t0, s6
                  andi         t4, s11, 861
                  or           t4, t5, t6
831:              srlw         s7, gp, sp
                  or           s3, s10, s9
                  bltu         a3, t6, 842f
834:              c.addiw      sp, 27
                  c.lui        s5, 9
                  c.mv         s11, s3
                  addi         s2, t4, -1006
                  slt          s11, s4, s0
                  fence.i
                  csrrsi       sp, 0x340, 0
                  c.and        a0, a1
842:              sll          tp, s3, s7
                  add          sp, s7, s3
                  rem          t3, zero, a5
                  beq          t3, a7, 846f
846:              rem          gp, s7, a7
                  ori          sp, s9, 1846
                  sraiw        sp, gp, 31
                  c.li         a5, -1
                  c.bnez       a5, 864f
                  addiw        a6, a5, 90
                  c.addi4spn   a0, sp, 640
                  .4byte 0x00100073 # ebreak
                  sltiu        s0, t6, -681
                  sltiu        t6, s6, 1689
                  sraiw        a5, a5, 16
                  c.addi4spn   a4, sp, 416
                  rem          a7, s11, t5
                  sraw         tp, a5, a7
                  slli         a6, t4, 53
                  c.xor        a5, s1
                  csrrc        t6, 0x340, s5
                  c.add        s8, a4
864:              csrrsi       s11, 0x340, 16
                  remw         a6, gp, t5
                  lui          a6, 599301
                  csrrw        s4, 0x340, t3
                  c.li         s5, 31
                  c.bnez       a3, 883f
                  c.addi4spn   a4, sp, 384
                  c.srli       s0, 11
                  remw         s11, t3, s10
                  c.beqz       a0, 887f
                  mulw         s1, s0, t6
                  .4byte 0x00100073 # ebreak
                  addi         sp, sp, 1032
                  c.lui        t0, 19
                  divuw        t4, s0, s9
                  csrrs        s9, 0x340, s9
                  add          t0, s2, s4
                  addw         zero, a0, t3
                  csrrs        a1, 0x340, s3
883:              beq          tp, s2, 900f
                  c.srai       a5, 17
                  c.mv         t0, t6
                  srai         s2, zero, 26
887:              srliw        zero, a7, 28
                  sllw         t4, a2, t4
                  c.beqz       a3, 890f
890:              sltiu        gp, s7, -579
                  mulhu        t0, t2, sp
                  c.or         a0, a5
                  and          s7, a4, a7
                  c.sub        a2, a2
                  xor          a1, t4, t0
                  c.ebreak;c.nop;
                  divw         t5, s0, s3
                  mul          t0, s4, a0
                  sll          sp, s2, a5
900:              mulhu        s3, a5, t1
                  sraiw        sp, a6, 6
                  c.sub        a3, a1
                  add          t3, a0, s4
                  sll          s4, t1, a4
                  remuw        s0, t6, a4
                  c.addi       a2, 19
                  nop
                  bge          s9, s10, 910f
                  c.addi       s2, 20
910:              rem          s11, s2, t4
                  bge          s0, a1, 916f
                  c.li         a1, -1
                  c.addiw      a5, 0
                  c.addiw      a0, -1
                  remu         gp, tp, ra
916:              bne          s10, a7, 934f
                  c.addiw      a2, -1
                  srai         s11, t2, 50
                  div          s3, s8, s5
                  addw         s7, s0, s1
                  sltiu        t0, s3, -1516
                  srai         s11, s2, 35
                  divu         s7, a6, a7
                  sraiw        s7, s7, 25
                  addi         s4, zero, 1264
                  csrrc        a5, 0x340, a1
                  mulhsu       gp, tp, zero
                  c.addiw      a0, 6
                  mul          a2, s10, a7
                  c.add        a6, t3
                  bltu         t6, s8, 934f
                  remuw        s3, a6, tp
                  c.srai       a3, 3
934:              c.bnez       s1, 940f
                  bgeu         s6, s2, 954f
                  fence
                  c.addw       a3, a4
                  c.srai       a1, 13
                  c.srai       a0, 12
940:              csrrc        s7, 0x340, a7
                  ori          a2, a5, -1925
                  c.mv         s4, a4
                  srli         t0, s1, 17
                  auipc        s10, 505249
                  c.srai       a1, 7
                  andi         zero, zero, -1012
                  divuw        a1, a0, t6
                  sltiu        s5, a7, -1843
                  addi         t0, s0, 1238
                  slt          s9, s6, a4
                  remuw        s11, t6, a1
                  or           a3, t1, a1
                  divw         s8, s8, t5
954:              csrrsi       s0, 0x340, 0
                  srai         t4, s5, 12
                  c.xor        a2, a2
                  div          s5, s8, t6
                  c.sub        a4, a2
                  slliw        a5, gp, 31
                  c.addi       t3, 10
                  mulh         tp, a0, sp
                  auipc        gp, 716127
                  c.ebreak;c.nop;
                  beq          s2, gp, 975f
                  divuw        t5, t6, a2
                  xor          s2, a1, a4
                  addw         s4, s3, a5
                  slliw        s6, t4, 31
                  sllw         t4, s0, s4
                  mulhsu       a7, t5, zero
                  c.and        a0, a0
                  csrrci       a5, 0x340, 24
                  or           s1, s11, a7
                  add          s4, s9, tp
975:              sltiu        a5, s7, 1434
                  and          s7, s10, a3
                  csrrs        s3, 0x340, t0
                  c.addw       a3, a2
                  nop
                  c.srai       a0, 26
                  bltu         s11, a5, 998f
                  blt          s10, ra, 990f
                  sraw         a5, s10, a3
                  slt          a4, s2, t1
                  c.addi4spn   a5, sp, 912
                  c.addw       s0, a2
                  bge          s10, s11, 997f
                  blt          s9, t5, 996f
                  divw         a7, s3, sp
990:              srlw         a4, s4, s2
                  c.subw       a3, a3
                  sra          a0, tp, s8
                  csrrc        s8, 0x340, s5
                  srliw        s6, sp, 23
                  csrrsi       s9, 0x340, 0
996:              slli         s6, t1, 23
997:              mulhu        s10, ra, t3
998:              srl          a7, t4, a0
                  lui          a4, 981341
                  slliw        s5, a7, 28
                  or           t0, s9, t2
                  remu         a2, a2, a2
                  sra          s0, s1, s1
                  ori          a7, s11, 963
                  c.srli       a4, 2
                  csrrsi       a0, 0x340, 13
                  c.addiw      a0, 17
                  and          t6, t5, s11
                  c.addiw      t6, 2
                  sra          s6, s5, t2
                  remuw        zero, s8, a1
                  addw         s2, s5, t6
                  c.mv         t5, t0
                  addi         a0, s6, -1247
                  divw         a1, s3, s6
                  c.addi16sp   sp, -16
                  c.mv         t0, t5
                  c.add        s5, s6
                  auipc        s0, 663525
                  c.srli       a5, 2
                  xori         s10, a4, -66
                  c.lui        t6, 31
                  c.xor        a4, s0
                  xor          a5, s9, t4
                  sraiw        a2, s9, 12
                  csrrsi       s5, 0x340, 0
                  andi         gp, a3, 590
                  or           a0, a5, tp
                  c.beqz       a0, 1047f
                  divw         t6, s0, a2
                  c.and        a5, a2
                  remu         a6, t5, s0
                  blt          a1, s2, 1036f
                  beq          sp, t5, 1049f
                  sub          t6, s7, t3
1036:             mulhu        s5, s11, s8
                  beq          t1, s3, 1045f
                  c.add        gp, sp
                  srlw         s8, s7, s6
                  bltu         s5, s1, 1049f
                  c.bnez       s0, 1049f
                  c.andi       a2, 10
                  csrrc        t0, 0x340, s11
                  sraiw        a2, gp, 22
1045:             srliw        a7, a3, 8
                  mul          t5, s8, s0
1047:             mulw         s3, s10, tp
                  c.addw       s0, a3
sub_2_11:         jal          t6, 22f
0:                c.j          3f
1:                c.j          5f
2:                jal          s9, 14f
3:                jal          a0, 10f
4:                c.j          1b
5:                c.j          24f
6:                jal          a1, 2b
7:                jal          sp, 21f
8:                c.j          4b
9:                jal          t3, 11f
10:               jal          s11, 6b
11:               c.j          23f
12:               jal          gp, 9b
13:               jal          gp, 7b
14:               c.j          12b
15:               jal          s0, 25f
16:               c.j          8b
17:               jal          sp, 16b
18:               jal          t4, 0b
19:               c.j          15b
20:               c.j          17b
21:               jal          s1, 20b
22:               jal          a5, 13b
23:               jal          gp, 19b
24:               jal          t6, 18b
25:               c.add        s0, t6
1049:             .4byte 0x00100073 # ebreak
                  csrrsi       a7, 0x340, 0
                  blt          tp, t2, 1052f
1052:             beq          tp, s1, 1069f
                  xor          tp, a6, s8
                  bne          s3, s6, 1057f
                  addw         tp, s8, s1
                  slti         s7, t4, 591
1057:             c.add        s6, a5
                  c.addi16sp   sp, 304
                  add          a1, t6, t0
                  csrrsi       t0, 0x340, 0
                  divuw        s2, s5, t4
                  .4byte 0x00100073 # ebreak
                  c.addiw      s2, 23
                  mulw         a5, t2, a3
                  andi         zero, s7, -1514
                  mulhu        s1, a1, a7
                  or           t4, a4, t1
                  mulhsu       t5, s4, sp
1069:             beq          t4, t0, 1075f
                  add          s11, s10, sp
                  c.addw       a3, a2
                  sraw         s4, a6, s10
                  remuw        s8, a5, s11
                  bltu         a0, s3, 1088f
1075:             sraw         a3, sp, s8
                  remuw        zero, zero, sp
                  c.lui        s1, 20
                  srl          s0, a2, s3
                  c.addi       a4, 6
                  remu         s2, s9, a7
                  mulh         tp, s3, s1
                  c.addi4spn   s0, sp, 16
                  mulhsu       tp, t6, s0
                  c.beqz       a4, 1087f
                  c.mv         a5, tp
                  c.andi       a2, -1
1087:             c.and        a0, s1
1088:             sub          s0, s10, t2
                  csrrsi       s3, 0x340, 24
                  mulhsu       s7, gp, a2
                  c.slli       s6, 29
                  sltiu        a3, t4, -493
                  c.beqz       a1, 1103f
                  sra          s8, s1, a4
                  lui          a0, 145744
                  bltu         a4, a6, 1098f
                  nop
1098:             and          s0, a7, s11
                  c.sub        a2, s1
                  c.xor        a0, a0
                  slti         gp, a2, -1919
                  sllw         a7, s0, s1
1103:             slt          s8, t6, t4
                  .4byte 0x00100073 # ebreak
                  c.srli       a2, 16
                  c.add        a6, s5
                  mulhsu       s0, t6, a1
                  fence
                  csrrc        tp, 0x340, t6
                  mulw         a5, s9, a6
                  andi         t6, s2, 1465
                  mulh         s7, a4, a0
                  xori         sp, s0, 1306
                  c.addw       a0, a3
                  sltu         s4, a0, a4
                  c.xor        a4, a4
                  beq          s4, t1, 1129f
                  divw         s7, t1, a2
                  srliw        t3, t6, 7
                  csrrwi       t6, 0x340, 5
                  xori         t6, s7, 484
                  c.slli       t6, 26
                  rem          t3, ra, a1
                  srl          s6, sp, s11
                  srl          a4, a1, t1
                  srlw         s1, ra, s7
                  sll          t0, a4, s0
                  c.addi4spn   a4, sp, 736
1129:             c.li         t5, -1
                  slt          s4, t5, s9
                  slt          s4, s3, t0
                  mul          s6, a0, t4
                  csrrci       t3, 0x340, 23
                  divu         s5, s2, tp
                  slli         t3, ra, 0
                  addw         a7, t3, s0
                  c.sub        a4, a5
                  div          t5, t3, s8
                  sraw         a7, tp, t6
                  mulh         zero, s4, t2
                  c.slli       a4, 30
                  c.lui        a5, 14
                  mulhu        a3, s6, t3
                  c.addi4spn   a1, sp, 784
                  c.and        a1, a5
                  srlw         gp, s1, t4
                  c.mv         sp, a0
                  and          s10, a1, s5
                  bge          s11, zero, 1163f
                  csrrw        a1, 0x340, t1
                  add          s8, t1, t1
                  and          gp, zero, a2
                  remuw        s6, t6, s2
                  c.mv         sp, s0
                  xor          s8, tp, s3
                  c.add        s11, ra
                  remuw        a3, t3, t2
                  c.andi       a1, -1
                  srliw        s11, s11, 1
                  remuw        a5, a7, a7
                  c.mv         gp, t3
                  srai         s9, a4, 7
1163:             c.xor        a3, a0
                  c.nop
                  beq          t6, a0, 1182f
                  c.li         tp, 31
                  srai         s5, t0, 61
                  fence.i
                  c.nop
                  sltu         s1, gp, s10
                  c.ebreak;c.nop;
                  fence.i
                  sltiu        t4, gp, 1086
                  bge          s2, a3, 1184f
                  c.addi4spn   a1, sp, 832
                  beq          s11, s9, 1195f
                  beq          a3, a0, 1190f
                  c.lui        s6, 30
                  c.addw       a2, a3
                  .4byte 0x00100073 # ebreak
                  mul          a4, s0, a7
1182:             .4byte 0x00100073 # ebreak
                  srlw         s6, s2, a0
1184:             slli         s7, a2, 20
                  rem          s8, a6, t4
                  sltu         a3, sp, s5
                  xori         a7, a7, -721
                  rem          s3, t0, t0
                  srlw         a7, t5, t5
1190:             sll          tp, t3, s5
                  c.sub        a3, a0
                  bne          s3, a2, 1196f
                  sub          t3, a0, s8
                  bge          s3, gp, 1201f
1195:             c.srai       a2, 28
1196:             addw         a6, a4, s4
                  sraiw        a2, gp, 8
                  c.nop
                  srl          s1, sp, ra
                  slti         t6, sp, 911
1201:             csrrsi       s10, 0x340, 22
                  bltu         sp, zero, 1217f
                  csrrs        s10, 0x340, s1
                  c.nop
                  subw         a5, t2, s4
                  addiw        sp, s7, 1833
                  c.li         a2, 28
                  slt          s7, s2, a7
                  c.addi       s5, -1
                  mulhu        a1, s10, s7
                  fence
                  srliw        s6, t3, 21
                  divuw        s11, s9, gp
                  sltiu        a1, tp, 1028
                  srai         s9, s7, 40
                  c.subw       a2, s1
1217:             remuw        a3, s7, gp
                  c.srli       a2, 19
                  csrrwi       gp, 0x340, 11
                  addiw        zero, a4, 1371
                  c.srli       a1, 31
                  slli         s3, s8, 39
                  beq          s11, a0, 1224f
1224:             ori          s6, s2, -1459
                  mulhu        a6, s4, t6
                  srliw        s7, a5, 4
                  mulhu        sp, sp, ra
                  srl          a0, s2, a1
                  mulhu        s2, t0, t4
                  csrrc        zero, 0x340, zero
                  mulh         s11, t4, s6
                  c.srli       s1, 17
                  xor          s4, t6, sp
                  nop
                  c.bnez       a5, 1246f
                  bne          tp, s2, 1252f
                  c.and        a3, a0
                  divu         a6, s6, a2
                  and          s8, ra, s9
                  c.addiw      s1, 3
                  csrrsi       a1, 0x340, 4
                  c.xor        s0, a4
                  slli         a2, t2, 25
                  sllw         s8, tp, s9
                  remu         a6, ra, s10
1246:             remu         s1, s9, a1
                  c.xor        s1, s1
                  c.andi       a2, -1
                  xor          s4, t0, a3
                  andi         s7, a5, -1021
                  sub          s3, t2, t1
1252:             c.lui        s8, 31
                  sll          zero, s5, zero
                  sltu         s3, t3, tp
                  srai         a4, zero, 52
                  mulw         s6, s0, a1
                  slt          a0, s4, t5
                  c.li         s5, 8
                  sll          tp, a3, s4
                  addw         s1, sp, a1
                  mulh         a2, t4, ra
                  c.andi       a3, 1
                  c.andi       a4, -1
                  c.subw       a5, a2
                  divu         t4, s7, a3
                  c.add        s11, a2
                  sub          s10, s3, sp
                  sll          s6, s4, t4
                  addi         t5, t4, 346
                  ori          a6, a4, 1383
                  remu         gp, s8, s3
                  csrrwi       a3, 0x340, 5
                  c.addi4spn   a2, sp, 400
                  slliw        sp, t2, 19
                  blt          a1, a5, 1293f
                  bne          s1, a5, 1290f
                  csrrs        a0, 0x340, sp
                  xori         s8, ra, 417
                  c.slli       a1, 7
                  c.mv         s6, a0
                  ori          a6, a7, 169
                  c.or         a4, a3
                  sll          t4, s0, s5
                  srli         zero, ra, 39
                  c.beqz       a3, 1303f
                  fence.i
                  mulh         a1, tp, zero
                  c.addw       s1, a4
                  c.andi       s1, -1
1290:             auipc        zero, 83181
                  mulhsu       tp, s9, a0
                  mul          s9, s6, a2
1293:             mulhsu       a6, a2, ra
                  c.subw       s1, a3
                  divuw        s7, s8, zero
                  remu         s3, a0, sp
                  divu         s11, gp, a5
                  div          sp, a0, a4
                  csrrsi       zero, 0x340, 0
                  srli         gp, t0, 31
                  csrrw        s3, 0x340, t2
                  mulh         s4, gp, t6
1303:             auipc        t5, 547393
                  c.addi4spn   a2, sp, 432
                  rem          s3, t3, s7
                  mulw         t0, s8, t4
                  divuw        s3, t6, a2
                  lui          a0, 973658
                  andi         t5, zero, -1125
                  mul          t4, s2, t6
                  sllw         tp, a6, s11
                  remu         s0, s11, s6
                  blt          sp, t6, 1318f
                  srli         t4, s9, 33
                  slli         s3, t2, 51
                  remuw        s11, s5, tp
                  remu         s8, t4, s6
1318:             addi         t0, a0, 469
                  bne          a3, t3, 1325f
                  c.sub        a4, a0
                  csrrw        t0, 0x340, s8
                  c.beqz       a4, 1340f
                  csrrsi       s2, 0x340, 14
                  fence
1325:             c.mv         t6, a0
                  slti         t4, s0, 1066
                  srli         t5, ra, 2
                  csrrwi       a2, 0x340, 23
                  divu         a5, s7, s1
                  srl          s11, t5, s0
                  c.slli       s6, 31
                  nop
                  addw         s0, s5, t6
                  remw         s3, s5, t2
                  xor          s2, s7, s2
                  c.lui        a2, 28
                  remuw        a1, gp, a2
                  csrrsi       sp, 0x340, 0
                  c.slli       sp, 21
1340:             csrrc        t4, 0x340, t6
                  sraiw        s1, t2, 4
                  csrrw        a4, 0x340, a6
                  c.addi16sp   sp, 464
                  c.lui        tp, 24
                  lui          s8, 920441
                  xori         a4, t6, -436
                  csrrci       a5, 0x340, 0
                  csrrc        t4, 0x340, sp
                  c.mv         t5, s8
                  remuw        s8, s0, t2
                  srai         s1, a0, 58
                  remw         t6, ra, ra
                  sub          a5, s6, s6
                  c.add        s9, tp
                  c.andi       a3, -1
                  csrrc        a3, 0x340, t0
                  beq          sp, t0, 1359f
                  c.nop
1359:             bltu         a0, t1, 1371f
                  xori         s4, s9, 123
                  beq          s2, t5, 1371f
                  csrrw        t4, 0x340, sp
                  c.beqz       a3, 1371f
                  srli         a1, s8, 59
                  c.nop
                  .4byte 0x00100073 # ebreak
                  slti         t4, t3, -2031
                  sltu         t5, t6, tp
                  slti         a1, a0, 1299
                  c.andi       a1, 22
1371:             addiw        a6, s10, 1852
                  c.lui        a0, 3
                  divuw        a3, a2, s9
                  divu         t0, a4, a5
                  mulhsu       s10, t3, s0
                  mulh         s8, gp, s4
                  csrrs        a2, 0x340, t2
                  slliw        gp, t1, 18
                  lui          s4, 570233
                  andi         a2, a0, 870
                  c.beqz       a2, 1400f
                  c.and        s0, a2
                  c.or         s0, s1
                  slliw        t0, t2, 26
                  subw         s3, a4, s8
                  .4byte 0x00100073 # ebreak
                  div          s10, a7, tp
                  lui          sp, 130274
                  c.addi16sp   sp, -16
                  divw         gp, a6, a7
                  subw         a4, s5, s2
                  sra          t0, a4, s5
                  addiw        a5, s7, -790
                  c.srli       a4, 2
                  xori         s8, t3, -1968
                  bgeu         a0, s5, 1409f
                  c.srai       a2, 29
                  divuw        t3, a7, s7
                  slt          a0, s8, a2
1400:             c.li         t4, -1
                  mulh         t3, a5, s1
                  srai         a6, s7, 32
                  xor          s2, ra, s3
                  c.add        s8, tp
                  remuw        a3, s1, a3
                  csrrwi       s5, 0x340, 18
                  div          a7, a3, a4
                  addw         s7, a4, s3
1409:             addw         a7, t0, gp
                  csrrw        s2, 0x340, t4
                  srai         gp, s10, 42
                  c.or         s1, s0
                  addw         t3, s0, s8
                  and          a6, s3, zero
                  remw         sp, s11, s1
                  c.slli       s1, 3
                  mul          s5, ra, s1
                  sraw         a0, ra, s1
                  c.or         s0, a5
                  .4byte 0x00100073 # ebreak
                  c.subw       a1, a1
                  remuw        t5, s8, t4
                  sub          a1, s9, s0
                  sraiw        a6, s7, 1
                  c.nop
                  rem          t6, gp, a6
                  mulw         s5, a7, s10
                  slti         a1, s3, 573
                  sllw         s5, s11, a5
                  srl          s10, s2, zero
                  csrrs        t3, 0x340, s1
                  xori         sp, sp, 1692
                  slt          a6, s1, t2
                  mulw         t5, a7, s10
                  sltu         s5, s9, s8
                  c.li         t5, 20
                  remuw        s9, s5, s3
                  fence.i
                  csrrs        t5, 0x340, s0
                  c.addw       a4, s1
                  xori         s8, s3, 1641
                  addi         t4, zero, 9 #init loop 1 counter
                  xor          s6, t2, s9
                  slliw        sp, a6, 31
                  addi         s10, zero, 19 #init loop 1 limit
sub_2_26_1_t:     mulhu        a1, ra, s4
                  slli         t6, zero, 33
                  c.addiw      gp, 14
                  addi         t4, t4, 10 #update loop 1 counter
                  lui          s0, 996675
                  c.add        t3, t4
                  addi         a2, zero, -8 #init loop 0 counter
                  addw         a7, s1, t2
                  addi         zero, zero, 0 #init loop 0 limit
sub_2_26_0_t:     c.addi       a6, 6
                  lui          gp, 347462
                  addi         a2, a2, 8 #update loop 0 counter
                  c.beqz       a2, sub_2_26_0_t #branch for loop 0
                  srli         s6, s6, 20
                  ori          s6, ra, -812
                  sraiw        s2, t1, 17
                  bltu         t4, s10, sub_2_26_1_t #branch for loop 1
                  auipc        s11, 472184
                  sltu         zero, sp, a6
                  c.nop
                  rem          s0, s3, zero
                  c.and        a4, a2
                  slli         t0, s6, 3
                  slt          a7, a6, a5
                  c.bnez       s0, 1451f
                  c.sub        s1, a5
                  addiw        tp, s9, 366
1451:             c.lui        s0, 21
                  add          a6, t1, s7
                  sraw         s8, s11, t1
                  srli         t5, t2, 19
                  sll          s3, s3, t4
                  csrrwi       s5, 0x340, 4
                  sllw         s2, s5, s10
                  c.addi4spn   a2, sp, 144
                  sub          gp, a3, a6
                  remu         a6, a7, s6
                  srliw        t0, tp, 4
                  mulhu        s4, t6, a4
                  c.srai       a1, 11
                  c.ebreak;c.nop;
                  srai         s11, a7, 30
                  csrrci       t0, 0x340, 6
                  c.bnez       s0, 1482f
                  slti         sp, zero, 858
                  sltiu        a0, t0, 598
                  srli         s8, t6, 58
                  csrrsi       tp, 0x340, 0
                  sllw         a7, a3, a7
                  div          s5, a1, s8
                  c.mv         sp, gp
                  sraw         s0, s2, t2
                  c.beqz       a0, 1490f
                  mul          s10, s6, s0
                  c.sub        a0, s1
                  sllw         s11, a4, t3
                  sltu         s2, s11, a6
                  csrrs        a2, 0x340, s10
1482:             csrrsi       s7, 0x340, 23
                  c.andi       s1, 5
                  divw         a5, t3, s10
                  bne          t1, s11, 1499f
                  slt          s5, zero, a1
                  slti         zero, s9, -1397
                  div          s0, t0, tp
                  c.slli       a3, 2
1490:             srlw         a3, s9, s2
                  srli         a3, s6, 5
                  c.srli       a1, 10
                  c.andi       a5, 7
                  srliw        t4, s11, 7
                  mulhu        gp, ra, a6
                  slli         gp, s0, 13
                  sltu         s11, a4, s11
                  c.addw       a2, a4
1499:             srlw         a5, zero, a4
                  remuw        s3, zero, a7
                  c.xor        a4, s0
                  csrrwi       s8, 0x340, 17
                  blt          a4, t3, 1509f
                  csrrsi       s3, 0x340, 0
                  xori         t6, s3, -1750
                  sub          a1, s2, s9
                  csrrw        s8, 0x340, s9
                  srl          gp, t4, a1
1509:             ori          s10, ra, -828
                  sll          s0, s8, a3
                  c.beqz       a1, 1525f
                  sraw         s4, s8, ra
                  slliw        s11, zero, 2
                  sra          s0, s7, s8
                  mulh         s5, s11, a3
                  c.xor        a1, a0
                  mulhsu       t0, a5, s6
                  bne          zero, a3, 1523f
                  rem          a1, s4, s10
                  csrrc        a4, 0x340, zero
                  csrrci       sp, 0x340, 24
                  addi         tp, s1, 746
1523:             or           s6, a1, a3
                  and          t0, t4, s8
1525:             c.bnez       a2, 1540f
                  c.bnez       a1, 1543f
                  c.li         a7, 15
                  csrrs        t4, 0x340, s10
                  beq          s0, s11, 1547f
                  .4byte 0x00100073 # ebreak
                  subw         a0, s4, a5
                  c.srli       a1, 10
                  divw         s1, s7, a1
                  c.addi       a6, 25
                  c.sub        a1, a1
                  bgeu         a4, zero, 1537f
1537:             c.lui        s10, 21
                  c.mv         t5, s1
                  mul          s6, gp, t3
1540:             c.addw       s0, a3
                  sltu         t6, zero, s11
                  c.addiw      gp, -1
1543:             nop
                  add          tp, s11, a3
                  c.li         tp, 2
                  addi         zero, tp, -1862
1547:             mulw         sp, s11, ra
                  srl          t3, s4, a4
                  mulh         t5, a1, s8
                  xori         a1, tp, -72
                  c.lui        a2, 27
                  c.addi       gp, 24
                  mulhsu       s11, s2, zero
                  srlw         gp, t5, s9
                  xor          s6, s11, t2
                  sraiw        s5, t6, 7
                  csrrw        t6, 0x340, a6
                  mulhu        s2, t6, s10
                  c.and        s1, a0
                  c.li         s10, 28
                  xor          s0, t1, a3
                  srli         a3, s0, 25
                  c.add        a4, s6
                  sraw         t6, s9, t3
                  mulhsu       s2, a7, tp
                  c.addi4spn   a2, sp, 800
                  c.subw       a5, a0
                  c.srli       a5, 5
                  srliw        t4, t1, 11
                  c.beqz       a3, 1579f
                  slliw        s7, t4, 13
                  srlw         t0, gp, ra
                  c.addi4spn   a5, sp, 640
                  divw         a0, gp, a1
                  c.ebreak;c.nop;
                  sllw         s1, s11, t1
                  c.lui        s10, 15
                  c.li         a1, 6
1579:             c.and        a3, a3
                  remu         a0, a4, t6
                  slli         s7, sp, 31
                  srli         s11, t4, 11
                  remuw        s8, t0, t4
                  add          t4, t4, a7
                  lui          t0, 1045826
                  c.srli       s0, 13
                  c.subw       s0, a3
                  la           t3, region_0+1946 #start load_store_instr_stream_0
                  lb           t6, -53(t3)
                  sb           s6, 20(t3)
                  sb           a5, -168(t3)
                  la           s6, region_0+1648 #start load_store_instr_stream_1
                  lb           t5, 249(s6)
                  lhu          a5, -100(t3)
                  sb           a1, -55(s6)
                  sh           a6, -178(s6)
                  lbu          t6, -61(t3)
                  lb           t6, 166(s6)
                  sh           a0, 130(s6)
                  lbu          t4, -203(s6)
                  sh           s7, 236(s6)
                  lwu          a5, 176(s6)
                  lb           s7, -249(t3)
                  sb           ra, 155(s6)
                  lh           s9, -104(t3)
                  sb           s1, 75(s6) #end load_store_instr_stream_1
                  lb           sp, -147(t3) #end load_store_instr_stream_0
                  c.andi       a1, 12
                  srai         gp, s11, 42
                  add          a2, s5, ra
                  csrrwi       s9, 0x340, 15
                  or           a4, a7, t0
                  sraiw        s5, a1, 31
                  divu         s10, a5, s11
                  srl          a5, t0, gp
                  c.srli       a1, 31
                  c.beqz       a4, 1613f
                  c.addi4spn   a5, sp, 896
                  srai         t3, tp, 19
                  c.subw       s1, a1
                  bne          gp, t5, 1609f
                  mulw         a7, sp, t5
                  c.nop
                  blt          t0, a6, 1615f
                  addw         s7, s7, a7
                  xor          gp, s7, s4
                  addw         s0, ra, zero
                  srl          a4, ra, s0
1609:             c.beqz       a0, 1613f
                  csrrwi       a5, 0x340, 6
                  addi         zero, a4, 725
                  beq          s8, s8, 1622f
1613:             c.addi16sp   sp, 416
                  sra          s7, a7, t1
1615:             addiw        a2, gp, -788
                  bltu         t0, s9, 1619f
                  c.subw       a4, a5
                  slti         t3, ra, 1149
1619:             csrrw        s2, 0x340, s6
                  addiw        a1, t6, -1707
                  slti         t6, a0, -437
1622:             or           t0, sp, s1
                  sll          a7, s9, t6
                  divuw        s11, sp, tp
                  divw         gp, t5, s2
                  c.li         s3, 14
                  c.bnez       a1, 1631f
                  csrrsi       s1, 0x340, 21
                  srl          zero, t3, s0
                  bltu         s0, a7, 1631f
1631:             c.addi4spn   s1, sp, 432
                  ld           t6, 8(t1)
                  c.slli       a4, 4
                  addi         t1, t1, 88
                  sllw         a4, s7, a2
                  srli         s7, t5, 26
                  fence.i
2707:             addi x31, x31, 1
2707:             c.jr x31
sub_1:            c.beqz       a4, sub_1_stack_p
                  fence.i
sub_1_stack_p:    addi         t1, t1, -16
                  c.addiw      s0, 0
                  sd           t6, 8(t1)
                  srl          t3, s5, s7
                  srli         s7, t0, 27
                  blt          sp, s2, 15f
                  mulhsu       a3, t6, t4
                  bge          a2, t5, 18f
                  addiw        t5, s6, 19
                  remu         t5, t1, s10
                  xori         s4, t5, 1759
                  c.andi       a2, 6
                  fence
                  and          tp, s10, a4
                  bltu         s8, s4, 22f
                  csrrs        t5, 0x340, s3
                  slliw        a7, gp, 0
                  addi         gp, t3, 173
                  c.mv         s7, t0
                  c.beqz       a2, 15f
15:               xor          s4, s5, s7
                  srliw        t3, a1, 1
                  addi         s3, s7, -806
18:               divu         t6, s4, s10
                  slti         a7, ra, -1992
                  c.addi16sp   sp, -16
                  c.mv         t4, t5
22:               bltu         t5, tp, 29f
                  c.nop
                  sllw         s11, s2, s10
                  csrrsi       s5, 0x340, 0
                  slliw        s10, t3, 26
                  c.addi16sp   sp, -16
                  .4byte 0x00100073 # ebreak
29:               c.srli       s0, 18
                  ld           t6, 8(t1)
                  fence.i
                  srli         a0, t6, 21
                  addi         t1, t1, 16
                  and          a1, a3, s8
                  divu         s6, s11, t5
                  c.addi16sp   sp, 240
                  mulhu        a7, s9, t4
                  srlw         sp, a5, s0
                  c.srli       a0, 18
47:               addi x19, x31, 1
47:               c.jr x19
sub_4:            csrrwi       sp, 0x340, 3
                  and          s8, s3, s4
                  .4byte 0x00100073 # ebreak
                  addi         t1, t1, -88
                  sd           t6, 8(t1)
                  divuw        s11, sp, s1
                  divw         a3, s6, tp
                  add          s2, s8, t3
sub_4_37:         jal          t6, 5f
0:                c.j          7f
1:                c.j          10f
2:                jal          s6, 6f
3:                jal          t4, 8f
4:                c.j          1b
5:                jal          tp, 9f
6:                c.j          3b
7:                c.j          2b
8:                jal          s4, 4b
9:                c.j          0b
10:               divu         s11, s8, a2
                  la           s1, region_1+573 #start load_store_instr_stream_0
                  la           t0, region_0+18 #start load_store_instr_stream_1
                  sh           s11, 1106(t0)
                  lwu          a6, -5(s1)
                  lhu          s8, -31(s1)
                  lbu          s5, 1859(t0)
                  lwu          gp, 1702(t0)
                  sh           s11, 782(t0)
                  lh           s6, 29(s1)
                  lbu          t4, 62(s1)
                  lhu          a6, 4(t0) #end load_store_instr_stream_1
                  lb           t6, 52(s1) #end load_store_instr_stream_0
                  la           s4, region_1+850 #start load_store_instr_stream_1
                  la           a0, region_1+1831 #start load_store_instr_stream_3
                  lbu          t5, 50(s4)
                  lh           t0, -72(s4)
                  la           s9, region_1+834 #start load_store_instr_stream_0
                  lb           s10, -14(a0)
                  sb           a7, -147(s4)
                  la           s3, region_1+1580 #start load_store_instr_stream_2
                  lbu          a1, -205(s4)
                  lh           t5, 128(s3)
                  lb           s10, -105(s9)
                  lbu          t6, 120(s4)
                  lw           s1, 13(a0)
                  sb           a3, 219(s4)
                  sb           t5, 753(s9)
                  lbu          a6, -219(s3)
                  sb           ra, -196(s4)
                  lbu          a4, -107(s3)
                  lbu          a6, -719(s9)
                  lhu          a6, 188(s3)
                  sb           t2, -250(s3)
                  sb           a1, 871(s9)
                  lh           s1, -556(s9)
                  ld           t5, 44(s3)
                  lbu          sp, -10(s3)
                  lbu          t3, 12(a0)
                  ld           sp, -7(a0)
                  sb           t2, 51(s3)
                  ld           gp, 30(s4) #end load_store_instr_stream_1
                  lbu          s1, -16(a0)
                  lbu          s0, -67(s3) #end load_store_instr_stream_2
                  lbu          a5, -5(a0) #end load_store_instr_stream_3
                  lbu          sp, 783(s9) #end load_store_instr_stream_0
                  addi         s9, zero, -1 #init loop 1 counter
                  srlw         a6, t5, s8
                  addi         sp, zero, 18 #init loop 1 limit
                  csrrwi       s8, 0x340, 4
                  remw         a1, s3, s0
                  remuw        a4, s0, a5
                  mul          a1, s6, t1
sub_4_101_1_t:    nop
                  srli         t4, s3, 47
                  addi         s9, s9, 9 #update loop 1 counter
                  lui          s5, 148278
                  mulhsu       t6, a4, s7
                  addi         a2, zero, 5 #init loop 0 counter
                  c.slli       a0, 8
                  addi         zero, zero, 0 #init loop 0 limit
sub_4_101_0_t:    mulh         t6, t1, a3
                  addi         a2, a2, -5 #update loop 0 counter
                  remu         t3, s0, t4
                  c.beqz       a2, sub_4_101_0_t #branch for loop 0
                  c.xor        a5, a1
                  sltu         tp, a7, t0
                  addw         a1, a2, s11
                  sllw         s6, ra, t1
                  c.li         s4, -1
                  csrrwi       a7, 0x340, 21
                  mulw         a6, s9, a4
                  c.or         a4, a4
                  auipc        a4, 177510
                  c.addi       t4, 28
                  csrrs        s7, 0x340, sp
                  or           t0, t5, sp
                  sraw         a3, s1, t4
                  sraiw        tp, t3, 19
                  bltu         s9, sp, sub_4_101_1_t #branch for loop 1
                  addi         s6, s9, 723
                  la           a7, region_0+1819 #start load_store_instr_stream_2
                  la           gp, region_0+1881 #start load_store_instr_stream_1
                  la           a4, region_0+985 #start load_store_instr_stream_0
                  sb           s2, -1360(gp)
                  sw           t5, -15(a7)
                  sb           a4, 343(a4)
                  lw           s8, -7(a7)
                  sh           a3, -187(gp)
                  lb           s7, -1150(gp)
                  sw           a7, -7(a7)
                  lbu          s7, -1872(gp)
                  lb           s10, -212(gp)
                  la           s0, region_0+1867 #start load_store_instr_stream_3
                  lbu          s8, 8(a7)
                  lw           s6, 9(a7)
                  lh           s2, 23(s0)
                  lbu          s3, -13(a7)
                  sb           s3, -922(a4)
                  lh           a5, 49(s0)
                  lb           a0, 528(a4)
                  lb           s9, 7(a7)
                  lb           s5, 82(s0)
                  lbu          t0, -642(gp)
                  lbu          t0, -13(a7)
                  lhu          a2, -263(a4)
                  lbu          tp, 6(a7)
                  lbu          a5, 1001(a4)
                  lb           zero, 110(s0)
                  sb           t6, -972(gp) #end load_store_instr_stream_1
                  sb           t5, 119(s0) #end load_store_instr_stream_3
                  lb           s3, -376(a4)
                  lwu          s9, 5(a7) #end load_store_instr_stream_2
                  sb           t1, -957(a4) #end load_store_instr_stream_0
                  la           sp, region_1+908 #start riscv_load_store_hazard_instr_stream_13
                  lbu          s1, -587(sp)
                  lh           a3, -682(sp)
                  sltu         a3, s4, s8
                  lb           s3, 787(sp)
                  sb           s11, 787(sp)
                  sb           s8, -885(sp)
                  lb           a5, -318(sp)
                  lbu          gp, 9(sp)
                  lbu          zero, 569(sp)
                  lbu          a4, 312(sp)
                  lb           a1, 455(sp)
                  sb           s1, -251(sp)
                  sb           s11, 598(sp)
                  sb           s6, 598(sp)
                  lh           t4, 598(sp)
                  lb           s1, 598(sp)
                  sb           s7, 47(sp)
                  sh           t5, -670(sp)
                  lb           a7, -670(sp)
                  lhu          s1, 646(sp) #end riscv_load_store_hazard_instr_stream_13
                  la           a6, region_0+182 #start riscv_hazard_instr_stream_6
                  lhu          t0, 808(a6)
                  sb           a0, 35(a6)
                  remw         a2, a3, a3
                  addiw        t0, t0, 982
                  remu         t0, t0, a0
                  lhu          a0, 120(a6)
                  csrrc        a3, 0x340, zero
                  lh           t0, 1558(a6)
                  lwu          s11, 146(a6)
                  sb           a3, 468(a6)
                  c.srai       a0, 14
                  lw           a0, 1794(a6)
                  lbu          t0, 1405(a6)
                  sb           t0, 1587(a6)
                  mulh         zero, t0, s11
                  lwu          s11, 170(a6)
                  divu         a2, s11, zero
                  srli         a2, a2, 19
                  lbu          a2, 479(a6)
                  lh           zero, 1234(a6)
                  c.srai       a2, 20
                  csrrwi       t0, 0x340, 0
                  remuw        a2, a2, a3
                  lbu          a3, 1090(a6)
                  .4byte 0x00100073 # ebreak
                  sb           a0, 1783(a6)
                  slt          t0, a2, t0
                  lhu          a2, 1556(a6)
                  lb           zero, 46(a6)
                  c.li         a3, -1
                  divuw        a0, t0, a3
                  sllw         zero, t0, t0
                  lb           a3, -149(a6)
                  lbu          s11, 1398(a6)
                  sb           a0, 1313(a6)
                  lbu          t0, -167(a6)
                  lb           s11, 594(a6)
                  c.sub        a0, a0
                  add          t0, zero, a3
                  subw         a3, a2, a2
                  lb           a2, 1241(a6)
                  csrrci       zero, 0x340, 2
                  lb           t0, 997(a6)
                  srli         a3, a3, 2
                  lbu          t0, 1529(a6)
                  sltu         a3, t0, a0
                  lbu          s11, 1381(a6)
                  slt          zero, s11, t0
                  sd           s11, 1378(a6)
                  mulhsu       t0, zero, s11
                  lb           zero, 123(a6)
                  lhu          a2, 1230(a6) #end riscv_hazard_instr_stream_6
sub_4_47:         jal          t6, 5f
0:                jal          s0, 4f
1:                jal          t5, 3f
2:                c.j          8f
3:                c.j          7f
4:                c.j          16f
5:                c.j          11f
6:                c.j          13f
7:                c.j          10f
8:                c.j          19f
9:                c.j          6b
10:               c.j          15f
11:               jal          tp, 9b
12:               jal          t0, 0b
13:               jal          tp, 18f
14:               c.j          12b
15:               jal          t0, 17f
16:               jal          tp, 1b
17:               jal          t4, 2b
18:               c.j          14b
19:               jal          gp, 20f
20:               remu         a1, s0, a6
sub_4_28:         jal          t6, 7f
0:                c.j          9f
1:                c.j          6f
2:                c.j          12f
3:                c.j          0b
4:                c.j          10f
5:                jal          s4, 4b
6:                jal          a6, 13f
7:                jal          a0, 5b
8:                jal          gp, 1b
9:                c.j          8b
10:               jal          tp, 2b
11:               jal          t0, 3b
12:               jal          t0, 11b
13:               jal          s6, 14f
14:               xor          t3, s1, t2
                  la           a4, region_0+1567 #start load_store_instr_stream_1
                  la           sp, region_1+627 #start load_store_instr_stream_0
                  sb           a6, -2(sp)
                  sb           a5, -239(a4)
                  sb           t3, 15(sp)
                  lh           gp, 1(sp)
                  sh           t5, 3(sp)
                  sb           s9, 0(sp)
                  lb           s2, 63(a4)
                  sb           t2, 253(a4)
                  lbu          t4, 10(sp)
                  lb           a5, 194(a4)
                  lbu          a1, -138(a4)
                  lhu          gp, 5(sp)
                  lbu          zero, -10(sp)
                  lwu          t5, -11(sp)
                  lhu          a0, 171(a4) #end load_store_instr_stream_1
                  sb           s5, -8(sp) #end load_store_instr_stream_0
                  la           s7, region_1+167 #start riscv_load_store_rand_instr_stream_22
                  divuw        gp, zero, t6
                  ori          a0, zero, 170
                  lw           s4, 297(s7)
                  fence
                  sra          s2, a0, ra
                  slliw        s9, sp, 6
                  addw         s6, a7, t5
                  lbu          t5, -122(s7)
                  slliw        sp, a3, 20
                  lbu          a6, 1100(s7)
                  c.addw       a3, a4
                  csrrw        a0, 0x340, a7
                  sb           ra, 134(s7)
                  sh           a4, 687(s7)
                  slt          s6, s5, s8
                  sb           s11, 336(s7)
                  c.subw       s1, a5
                  slliw        s3, zero, 9
                  lbu          s8, 152(s7)
                  slti         t4, a6, -664
                  andi         s8, s1, -805
                  auipc        s3, 899684
                  c.addi       a6, -1
                  slti         gp, a4, -1831
                  srai         a6, s3, 3
                  fence
                  sb           s11, 208(s7)
                  slti         s0, tp, -1937
                  c.addiw      tp, 3
                  lb           s0, 116(s7)
                  sb           t3, 1462(s7)
                  divuw        tp, s9, t4
                  srliw        s8, sp, 8
                  sb           s11, 347(s7)
                  nop
                  c.and        a4, a1
                  sb           a6, 1546(s7)
                  sb           a4, 133(s7)
                  mulw         a5, sp, t6
                  lw           t6, 1593(s7)
                  lb           s10, 492(s7)
                  lb           s4, 323(s7)
                  sraw         tp, a0, a3
                  lbu          t3, -108(s7) #end riscv_load_store_rand_instr_stream_22
                  la           sp, region_1+51 #start riscv_load_store_rand_instr_stream_21
                  lbu          t0, 194(sp)
                  srli         t4, tp, 61
                  .4byte 0x00100073 # ebreak
                  div          zero, t6, sp
                  lbu          s6, 134(sp)
                  divu         s9, a2, a5
                  sw           a6, 245(sp)
                  subw         a3, t3, s2
                  sb           s0, 190(sp)
                  c.nop
                  lb           a6, 25(sp)
                  lhu          a1, 159(sp)
                  sraiw        t0, s9, 3
                  slt          a0, a1, s6
                  andi         a4, t5, 1151
                  slliw        t3, a0, 4
                  lbu          tp, 150(sp)
                  lbu          s0, 84(sp)
                  sb           s5, -10(sp)
                  sltiu        a0, s10, -1901
                  sd           s2, -43(sp)
                  lb           s9, 165(sp)
                  sb           s6, 111(sp)
                  nop
                  divu         s10, a2, s1
                  sb           s2, 141(sp)
                  lbu          t5, 195(sp)
                  csrrw        a5, 0x340, t2
                  fence.i
                  lbu          a0, -26(sp)
                  sb           a0, -9(sp)
                  csrrs        t6, 0x340, a5
                  sraiw        s3, zero, 22
                  csrrc        s11, 0x340, a2
                  nop
                  lb           s3, 47(sp)
                  sh           s11, 27(sp)
                  remw         s8, s0, a3
                  sw           gp, 173(sp)
                  .4byte 0x00100073 # ebreak
                  csrrw        s6, 0x340, sp
                  sb           s7, 230(sp)
                  srlw         t0, t5, t3
                  lb           a2, -32(sp)
                  lbu          t5, 202(sp)
                  lh           a7, 249(sp)
                  lbu          a4, -12(sp) #end riscv_load_store_rand_instr_stream_21
                  la           s4, region_0+1414 #start load_store_instr_stream_1
                  lbu          s10, -475(s4)
                  la           t4, region_1+1434 #start load_store_instr_stream_0
                  lb           a7, -7(t4)
                  lb           t3, 1(t4)
                  lbu          s10, -1181(s4)
                  ld           t6, -10(t4)
                  lb           s9, -816(s4)
                  sb           t3, -809(s4)
                  lbu          t0, 305(s4)
                  lh           t5, -8(t4)
                  lbu          s6, -850(s4)
                  lhu          a0, -14(t4)
                  lbu          a0, 14(t4)
                  lbu          t3, -289(s4) #end load_store_instr_stream_1
                  sb           s6, -4(t4) #end load_store_instr_stream_0
                  la           t5, region_1+1503 #start load_store_instr_stream_0
                  lb           sp, 154(t5)
                  la           s2, region_1+1036 #start load_store_instr_stream_2
                  la           a4, region_1+897 #start load_store_instr_stream_1
                  sh           t3, 498(s2)
                  sb           a0, 162(t5)
                  sh           s10, 916(s2)
                  sb           s11, -6(t5)
                  sw           sp, -1(a4)
                  ld           a5, 7(a4)
                  lb           a3, -189(t5)
                  lbu          s4, -988(s2)
                  lwu          zero, -1(a4)
                  sb           a6, 94(s2)
                  sb           a0, 250(t5)
                  lb           zero, 8(a4)
                  lb           sp, -354(s2) #end load_store_instr_stream_2
                  lbu          a0, 6(a4) #end load_store_instr_stream_1
                  sb           a3, 102(t5) #end load_store_instr_stream_0
sub_4_35:         jal          t6, 16f
0:                jal          s4, 7f
1:                c.j          8f
2:                c.j          10f
3:                c.j          4f
4:                jal          s11, 14f
5:                jal          tp, 2b
6:                c.j          15f
7:                c.j          5b
8:                c.j          20f
9:                jal          a3, 13f
10:               c.j          23f
11:               c.j          6b
12:               c.j          11b
13:               jal          a3, 3b
14:               jal          s4, 0b
15:               c.j          18f
16:               c.j          19f
17:               c.j          12b
18:               jal          a3, 21f
19:               c.j          22f
20:               jal          s0, 17b
21:               jal          s3, 24f
22:               jal          tp, 1b
23:               c.j          25f
24:               jal          gp, 9b
25:               csrrsi       a6, 0x340, 0
                  la           sp, region_1+743 #start riscv_load_store_hazard_instr_stream_8
                  sd           s1, 1(sp)
                  srl          s6, gp, a6
                  sb           a5, 0(sp)
                  sb           s6, 0(sp)
                  lbu          s4, 0(sp)
                  lbu          s8, 0(sp)
                  c.addi       a1, -1
                  .4byte 0x00100073 # ebreak
                  and          s10, s3, t1
                  lbu          a5, 0(sp)
                  sb           sp, 0(sp)
                  csrrc        a0, 0x340, a1
                  sb           s7, 0(sp)
                  lb           s10, 6(sp)
                  csrrci       a7, 0x340, 2
                  lb           a6, 6(sp)
                  lb           zero, 6(sp)
                  lb           zero, 6(sp)
                  lbu          s6, 6(sp) #end riscv_load_store_hazard_instr_stream_8
                  la           t3, region_0+13 #start load_store_instr_stream_0
                  la           s7, region_0+1863 #start load_store_instr_stream_2
                  la           a3, region_0+793 #start load_store_instr_stream_1
                  lb           t4, -944(s7)
                  lb           s6, 14(t3)
                  lb           sp, -8(s7)
                  lb           s11, -542(s7)
                  lhu          a1, -427(a3)
                  sh           s8, -1233(s7)
                  lbu          zero, 4(t3)
                  lb           s11, 98(a3)
                  sh           t0, -79(a3)
                  lb           t6, -158(a3)
                  sb           a3, -3(t3)
                  lbu          s2, 254(a3)
                  lb           s9, 16(t3)
                  lw           s0, -55(s7)
                  sb           a0, -493(a3)
                  lhu          s8, 5(t3)
                  lwu          t5, -13(t3)
                  lh           s3, 45(s7)
                  lh           s2, 921(a3)
                  lbu          a5, -484(s7)
                  lhu          s11, -1709(s7)
                  lb           t5, -360(s7) #end load_store_instr_stream_2
                  lb           tp, 982(a3) #end load_store_instr_stream_1
                  sb           t6, -6(t3)
                  lhu          a0, -3(t3) #end load_store_instr_stream_0
                  la           sp, region_1+721 #start riscv_load_store_hazard_instr_stream_20
                  sd           a4, -225(sp)
                  lb           t4, -225(sp)
                  div          s7, a7, t0
                  lbu          s7, 68(sp)
                  sb           ra, 77(sp)
                  lbu          a5, -32(sp)
                  sltiu        s11, t6, 1019
                  lhu          t4, -105(sp)
                  lb           t3, -142(sp)
                  lb           a5, -192(sp)
                  mul          t3, t6, s9
                  sb           s5, -192(sp)
                  lb           s4, -192(sp)
                  slt          t0, tp, a0
                  lbu          s4, -147(sp)
                  sh           t1, -147(sp)
                  lb           t3, -147(sp)
                  lb           a7, 146(sp) #end riscv_load_store_hazard_instr_stream_20
                  la           a7, region_0+59 #start riscv_hazard_instr_stream_17
                  c.addw       a0, a1
                  slti         a0, zero, 121
                  sb           a1, 327(a7)
                  xori         t5, a1, 186
                  addw         s9, s2, zero
                  sub          s2, a0, s2
                  nop
                  add          zero, a0, t5
                  sraiw        s2, t5, 14
                  sw           zero, 1485(a7)
                  lbu          s2, 300(a7)
                  lb           s9, 360(a7)
                  addi         a0, t5, 812
                  srl          s2, s9, zero
                  lh           s9, 1179(a7)
                  c.srli       a0, 14
                  slti         zero, zero, -1433
                  c.srli       a0, 2
                  lb           t5, 1073(a7)
                  slt          t5, s2, s2
                  addw         a1, s9, s2
                  sw           zero, 777(a7)
                  srl          s2, a1, zero
                  lbu          zero, 1592(a7)
                  slliw        s2, zero, 17
                  div          s9, s9, a1
                  c.and        a1, a1
                  and          zero, a1, t5
                  addw         s9, zero, s2
                  add          a1, a1, s2
                  sb           zero, 1332(a7)
                  lb           a0, 218(a7)
                  mul          s2, s2, s9
                  lbu          s9, 1313(a7) #end riscv_hazard_instr_stream_17
                  la           t5, region_1+1932 #start riscv_load_store_hazard_instr_stream_21
                  lb           s9, -1603(t5)
                  lbu          a3, -1603(t5)
                  c.or         a2, a2
                  lb           s1, -1436(t5)
                  lb           a0, -1436(t5)
                  sb           s2, -1765(t5)
                  mulhsu       s8, s1, tp
                  c.addiw      s7, 21
                  lbu          s1, -1765(t5)
                  lb           s9, -1765(t5)
                  lb           s2, -1765(t5)
                  lb           s0, -1765(t5)
                  slt          s3, sp, s5
                  lbu          s1, -1765(t5)
                  c.srli       s0, 26
                  lb           a2, -1765(t5)
                  lbu          s9, -1765(t5)
                  lbu          s2, -1353(t5)
                  lb           s4, -1353(t5)
                  lbu          zero, -1237(t5) #end riscv_load_store_hazard_instr_stream_21
                  la           a5, region_0+1354 #start load_store_instr_stream_1
                  sb           t4, 252(a5)
                  la           t3, region_0+1400 #start load_store_instr_stream_2
                  lbu          a0, -17(t3)
                  lb           s9, -124(a5)
                  la           s4, region_0+1958 #start load_store_instr_stream_0
                  lb           t0, -1752(s4)
                  lb           s2, 113(a5)
                  sb           a3, -141(a5)
                  sb           s5, -105(a5)
                  sw           s10, -4(t3)
                  lbu          zero, -26(t3)
                  lb           s10, -1233(s4)
                  sb           s6, -36(t3)
                  lbu          t6, -1277(s4)
                  lh           s11, -146(a5)
                  sh           t3, -260(s4)
                  lb           s8, 33(t3)
                  lb           gp, 60(t3)
                  lb           a7, -804(s4)
                  sb           s10, -36(t3)
                  lhu          s6, -30(t3)
                  sb           s5, 37(t3)
                  sh           a6, 34(a5)
                  lb           a2, 117(a5)
                  lb           s6, 46(t3) #end load_store_instr_stream_2
                  lbu          zero, -589(s4)
                  sb           s8, -1351(s4)
                  sb           s5, 29(a5) #end load_store_instr_stream_1
                  lbu          a0, -104(s4) #end load_store_instr_stream_0
                  la           t4, region_0+1063 #start load_store_instr_stream_1
                  lb           a3, 37(t4)
                  lwu          a2, 9(t4)
                  la           s10, region_1+450 #start load_store_instr_stream_0
                  sw           ra, -6(s10)
                  lb           s0, 14(s10)
                  lbu          a4, 5(t4)
                  lbu          s4, -6(s10)
                  lbu          s9, 32(t4)
                  lb           a0, -25(t4)
                  sb           s1, -30(t4)
                  sb           t6, -5(s10)
                  sh           a4, 16(s10)
                  sb           a6, -62(t4)
                  lbu          s3, 56(t4) #end load_store_instr_stream_1
                  lb           s5, 7(s10)
                  lb           sp, 9(s10)
                  lb           tp, 5(s10) #end load_store_instr_stream_0
                  la           s7, region_1+102 #start riscv_load_store_rand_instr_stream_4
                  lui          t6, 648244
                  sub          s8, s6, s10
                  sraw         sp, a7, s1
                  or           sp, t5, t5
                  lh           s3, 4(s7)
                  addiw        t5, s11, 1510
                  srlw         sp, a1, s7
                  divuw        t4, s1, t3
                  xor          s9, t0, s6
                  fence.i
                  remuw        zero, s1, t6
                  sb           t0, -12(s7)
                  c.addiw      s1, -1
                  csrrci       zero, 0x340, 0
                  sh           s4, 8(s7)
                  c.addi16sp   sp, -16
                  mulw         s0, a4, s8
                  addi         s6, s0, 1532
                  c.or         a1, s1
                  lb           s1, 7(s7)
                  sh           gp, 14(s7)
                  c.mv         a0, a7
                  lbu          a7, -13(s7)
                  slt          s2, s8, t5
                  or           s4, a2, a6
                  lb           a5, 5(s7)
                  csrrw        s5, 0x340, s9
                  c.ebreak;c.nop;
                  lhu          t0, -12(s7)
                  lb           a5, 3(s7)
                  c.andi       a4, 18
                  addi         s6, t6, -687
                  srlw         s3, t2, a4
                  sb           a5, -4(s7)
                  sb           sp, 11(s7)
                  sb           t1, -9(s7)
                  ori          t6, a6, -954
                  lui          s1, 152855
                  sb           gp, -14(s7)
                  lbu          s1, -3(s7)
                  mulhu        a0, t0, t6
                  c.or         s0, a5
                  fence.i
                  sb           t5, 3(s7)
                  sh           t3, 16(s7) #end riscv_load_store_rand_instr_stream_4
                  addi         a7, zero, 7 #init loop 0 counter
                  sltiu        zero, s8, -28
                  csrrs        s0, 0x340, t5
                  addi         t4, zero, -7 #init loop 0 limit
sub_4_109_0_t:    mulhu        t5, t0, a0
                  sllw         a6, s0, t1
                  addi         a7, a7, -2 #update loop 0 counter
                  andi         gp, zero, 878
                  beq          a7, t4, sub_4_109_0_t #branch for loop 0
                  sll          tp, a0, s8
sub_4_25:         jal          t6, 3f
0:                jal          t0, 5f
1:                jal          s11, 6f
2:                c.j          4f
3:                c.j          9f
4:                c.j          0b
5:                jal          gp, 8f
6:                c.j          10f
7:                jal          a2, 2b
8:                c.j          1b
9:                c.j          7b
10:               sltu         s3, ra, a4
                  la           t6, region_0+702 #start load_store_instr_stream_2
                  sb           s6, -57(t6)
                  la           s6, region_0+355 #start load_store_instr_stream_1
                  lb           t3, -26(t6)
                  lbu          gp, 14(s6)
                  lbu          s10, -26(t6)
                  la           s11, region_0+160 #start load_store_instr_stream_0
                  lh           t3, 11(s6)
                  lbu          s0, -2(s6)
                  lw           s5, 12(s11)
                  sb           s2, 0(s6)
                  lb           s7, -13(s11)
                  lbu          t3, 1(s6)
                  lbu          gp, -9(s11)
                  sb           t6, -51(t6)
                  sb           s11, -13(s11)
                  sh           s0, -1(s6)
                  lb           t4, 13(s11)
                  sw           ra, -22(t6)
                  lbu          s4, 13(s11)
                  sb           s7, -37(t6)
                  sb           t4, -14(s6)
                  sh           s1, 14(s11)
                  lb           t5, -12(s11)
                  lb           t4, 21(t6) #end load_store_instr_stream_2
                  sb           a4, 5(s6) #end load_store_instr_stream_1
                  lb           s8, -14(s11) #end load_store_instr_stream_0
                  la           s2, region_0+1050 #start riscv_load_store_rand_instr_stream_5
                  c.lui        a5, 15
                  lb           a5, -233(s2)
                  sh           s9, 28(s2)
                  sb           t0, -56(s2)
                  c.lui        a6, 28
                  slt          t4, t4, a3
                  slliw        a1, t6, 0
                  lh           a0, -244(s2)
                  addw         s4, t4, s9
                  lbu          a4, 233(s2)
                  mulhsu       s3, a3, s1
                  or           s10, a2, a4
                  lbu          a5, -168(s2)
                  remu         a7, a1, a0
                  div          s10, t6, t4
                  div          s11, sp, s9
                  c.slli       a1, 25
                  andi         s11, s6, 1693
                  slti         a3, a6, -955
                  srliw        s1, a5, 19
                  srl          a1, tp, s1
                  lb           s1, 94(s2)
                  sll          t0, a4, a5
                  lbu          a4, -78(s2)
                  lb           a2, 229(s2)
                  lb           s11, 225(s2)
                  c.addi       s10, 13
                  c.mv         tp, a2
                  subw         t5, a7, a7
                  slli         a5, zero, 24
                  mulw         s1, s3, t4
                  sllw         s0, a3, s8
                  sb           a6, -164(s2)
                  lbu          s4, -123(s2) #end riscv_load_store_rand_instr_stream_5
                  la           s1, region_1+1074 #start riscv_hazard_instr_stream_1
                  lbu          a7, -13(s1)
                  sb           s9, 58(s1)
                  lh           t6, 38(s1)
                  c.mv         t6, s2
                  mul          a7, a7, t6
                  remu         s9, t5, t6
                  c.sub        a5, a5
                  lbu          t5, -48(s1)
                  divu         t5, a5, s2
                  subw         s9, s2, a7
                  addw         s2, a5, a5
                  srli         t6, t5, 20
                  slt          s9, t6, a5
                  sb           t5, 47(s1)
                  lb           t5, 62(s1)
                  sb           t5, -39(s1)
                  lh           t6, -16(s1)
                  sb           t5, 13(s1)
                  addiw        a5, a5, -1723
                  sraiw        t6, a5, 30
                  mulhsu       t6, a7, t5
                  and          s2, t6, t6
                  c.sub        a5, a5
                  auipc        a7, 623571
                  lb           t6, 53(s1)
                  lbu          a7, 55(s1)
                  lb           t5, 51(s1)
                  lbu          s2, -56(s1)
                  sh           a5, -64(s1)
                  slliw        t5, a5, 15
                  lb           t6, 32(s1)
                  sb           s2, 61(s1)
                  lb           a7, -13(s1)
                  lbu          a7, 28(s1)
                  sb           a5, -48(s1)
                  sllw         a7, t5, t6
                  csrrci       s9, 0x340, 6
                  c.addw       a5, a5
                  srliw        a7, s9, 12
                  sh           a7, -32(s1)
                  mulw         t6, t6, a7
                  lhu          s2, -60(s1)
                  sw           s2, -22(s1)
                  sh           t6, 52(s1)
                  lw           t5, -14(s1)
                  lw           s9, 26(s1)
                  lhu          a7, 60(s1)
                  xori         s9, t5, 363
                  srai         t5, a7, 25
                  lbu          s2, -7(s1)
                  sb           a5, 23(s1)
                  lb           s9, -23(s1) #end riscv_hazard_instr_stream_1
                  la           gp, region_1+369 #start load_store_instr_stream_2
                  la           a7, region_1+750 #start load_store_instr_stream_4
                  la           sp, region_1+693 #start load_store_instr_stream_0
                  la           t0, region_1+1070 #start load_store_instr_stream_3
                  la           a4, region_1+1968 #start load_store_instr_stream_1
                  sb           s9, -59(a4)
                  lb           a6, 8(t0)
                  lbu          t5, -492(sp)
                  lbu          a0, -49(a4)
                  lb           s5, -183(a7)
                  sh           t0, 421(gp)
                  lbu          s5, -456(sp)
                  lb           s7, 1509(gp)
                  lhu          s7, 26(a4)
                  lbu          s0, -45(a4)
                  lbu          a1, 8(t0)
                  lw           t6, -641(sp)
                  lb           t3, -17(a4)
                  ld           a0, -38(t0)
                  lh           a5, -4(t0)
                  lhu          a3, -46(a4)
                  lb           t4, -27(t0)
                  sb           a1, -245(a7)
                  lbu          t4, 718(sp)
                  lbu          a6, 7(t0)
                  lh           s1, 527(sp)
                  sb           s9, -98(a7)
                  lbu          a5, 501(gp)
                  sb           s11, 1138(gp)
                  lhu          s11, -16(a7)
                  sh           tp, -60(a4)
                  lbu          a2, 1489(gp)
                  sh           zero, -351(sp)
                  sb           a6, 519(sp)
                  sb           s5, 16(t0)
                  lb           s1, 422(gp)
                  sb           tp, 1080(gp)
                  lw           t6, 931(sp)
                  sb           a1, -173(a7) #end load_store_instr_stream_4
                  lbu          a6, -62(a4)
                  lb           s7, -368(sp)
                  sb           sp, -51(a4)
                  lhu          zero, -52(a4) #end load_store_instr_stream_1
                  lbu          s3, -158(gp) #end load_store_instr_stream_2
                  lbu          s10, 53(t0) #end load_store_instr_stream_3
                  lb           a5, 442(sp) #end load_store_instr_stream_0
                  la           s10, region_0+1559 #start riscv_hazard_instr_stream_0
                  lb           a0, -222(s10)
                  lbu          s7, -110(s10)
                  ld           s8, -87(s10)
                  sb           a0, 88(s10)
                  lbu          a0, 47(s10)
                  lh           s7, 171(s10)
                  csrrs        s7, 0x340, a0
                  csrrci       s11, 0x340, 28
                  c.andi       a0, 12
                  sb           s11, 91(s10)
                  sra          s5, s11, s11
                  slti         s11, s11, -103
                  lb           a0, 3(s10)
                  c.addw       s0, s0
                  csrrs        s0, 0x340, s5
                  sw           s5, 117(s10)
                  rem          s5, s0, a0
                  c.subw       a0, a0
                  c.xor        s0, s0
                  lbu          s5, 130(s10)
                  lb           s0, 67(s10)
                  lb           s0, 98(s10)
                  sub          s7, s0, a0
                  c.addiw      a0, -1
                  sw           s8, -227(s10)
                  sb           a0, -124(s10)
                  lw           s8, -191(s10)
                  addi         a0, s7, 1185
                  c.subw       a0, a0
                  c.sub        s0, a0
                  lbu          s5, 134(s10)
                  lhu          s0, -25(s10)
                  sb           s7, 160(s10)
                  fence
                  remu         a0, s0, s5
                  lb           s8, 245(s10)
                  lbu          s11, 147(s10)
                  lb           s0, -9(s10)
                  mulhsu       s8, a0, s0
                  sh           a0, 127(s10)
                  sb           a0, -208(s10)
                  sllw         s0, a0, s7
                  sb           s0, 182(s10)
                  lh           s8, 25(s10)
                  slliw        s8, a0, 19
                  lhu          s11, 221(s10) #end riscv_hazard_instr_stream_0
                  la           a2, region_0+1948 #start load_store_instr_stream_1
                  la           s10, region_1+1325 #start load_store_instr_stream_0
                  lb           s3, -29(a2)
                  lb           a4, -59(a2)
                  lbu          t4, 504(s10)
                  sd           s1, -877(s10)
                  lh           s0, -48(a2)
                  lhu          s6, -1177(s10)
                  sh           s7, -14(a2)
                  sb           s1, 520(s10)
                  lhu          a5, 365(s10)
                  sh           t1, 22(a2)
                  sw           s8, 47(s10)
                  lbu          a6, 0(a2)
                  lb           a1, 6(a2)
                  sb           a4, 15(a2)
                  lb           s6, -406(s10)
                  sb           s6, 30(a2)
                  sh           t1, -467(s10)
                  sb           s10, 4(a2) #end load_store_instr_stream_1
                  lbu          s8, -541(s10) #end load_store_instr_stream_0
                  la           t0, region_1+309 #start riscv_hazard_instr_stream_2
                  srai         s0, a4, 42
                  lb           a3, 4(t0)
                  lbu          s0, -16(t0)
                  auipc        s1, 859022
                  sh           zero, 9(t0)
                  lhu          a3, 5(t0)
                  fence.i
                  sh           zero, -3(t0)
                  csrrw        s0, 0x340, a3
                  subw         s0, gp, zero
                  addiw        a4, s1, 37
                  lhu          gp, 7(t0)
                  xor          s0, a4, a4
                  sb           a3, -4(t0)
                  lbu          gp, 5(t0)
                  lb           a3, -8(t0)
                  sb           a4, -7(t0)
                  lbu          a3, -16(t0)
                  lhu          gp, -11(t0)
                  sll          s0, a3, s0
                  srlw         a3, s0, s1
                  sb           a3, 11(t0)
                  lbu          s1, 9(t0)
                  nop
                  lbu          gp, 15(t0)
                  sltiu        a3, a3, -1673
                  srai         s0, s1, 60
                  c.or         a4, a4
                  lb           s1, -3(t0)
                  lbu          s0, 16(t0)
                  lb           gp, -12(t0)
                  lh           a4, -1(t0)
                  sd           s0, -5(t0)
                  lb           s0, -15(t0)
                  lbu          s1, -4(t0)
                  lbu          gp, 8(t0)
                  sraw         a4, s0, a3
                  sb           a3, 11(t0)
                  remw         a4, s1, a3
                  lb           s0, 2(t0)
                  srliw        s1, s0, 15
                  sll          s0, a4, a3
                  sb           s0, -12(t0)
                  sb           s1, 3(t0) #end riscv_hazard_instr_stream_2
                  addi         s1, zero, 4 #init loop 1 counter
                  sraiw        s4, s9, 17
                  addi         zero, zero, 0 #init loop 1 limit
                  sltu         s10, a5, s9
sub_4_107_1_t:    remu         a3, s1, s4
                  c.nop
                  addi         s1, s1, -4 #update loop 1 counter
                  c.srli       a3, 7
                  addi         s11, zero, -9 #init loop 0 counter
                  addi         sp, zero, 6 #init loop 0 limit
                  mul          t0, a7, t0
sub_4_107_0_t:    c.subw       a3, s1
                  addi         s11, s11, 1 #update loop 0 counter
                  beq          s11, sp, sub_4_107_0_t #branch for loop 0
                  c.nop
                  subw         s0, s9, t3
                  c.beqz       s1, sub_4_107_1_t #branch for loop 1
                  addw         a5, sp, s4
                  la           sp, region_1+1796 #start riscv_load_store_hazard_instr_stream_14
                  sh           s3, -34(sp)
                  lhu          t5, -34(sp)
                  lb           t0, -34(sp)
                  or           s11, a1, sp
                  sb           a4, -34(sp)
                  sh           s5, -34(sp)
                  c.nop
                  c.lui        t6, 2
                  lh           t5, -34(sp)
                  sb           t1, -34(sp)
                  srai         s1, s3, 25
                  c.addw       a2, s1
                  lwu          t5, 116(sp)
                  sd           s10, 116(sp)
                  lwu          a7, 116(sp)
                  lwu          a4, 116(sp)
                  lb           s11, -55(sp)
                  lb           s8, -55(sp)
                  sltu         a2, s1, s6
                  lb           s11, -55(sp)
                  c.addw       a4, a4
                  c.lwsp       a5, 72(sp)
                  sb           a4, 146(sp)
                  sh           s11, 146(sp) #end riscv_load_store_hazard_instr_stream_14
                  la           a3, region_0+391 #start riscv_load_store_rand_instr_stream_16
                  sltiu        a2, t5, 1215
                  lb           t4, 138(a3)
                  lb           s6, -89(a3)
                  sub          s0, a4, ra
                  c.addiw      s6, 30
                  lh           s10, -123(a3)
                  sh           a1, -93(a3)
                  sb           s7, 204(a3)
                  or           s3, t0, s11
                  rem          a2, a0, s8
                  mulh         a5, s6, a7
                  lb           s2, 128(a3)
                  c.mv         a6, s5
                  fence.i
                  lbu          a0, -100(a3)
                  sb           t4, -121(a3)
                  add          s5, t3, a2
                  addw         s4, ra, ra
                  sb           t4, -67(a3)
                  c.mv         s11, s7
                  sd           s6, 193(a3)
                  remu         s3, t5, t3
                  auipc        gp, 524124
                  sb           ra, 107(a3)
                  sll          t3, t4, s7
                  lh           s10, -127(a3)
                  sd           t0, -111(a3)
                  lb           s11, -54(a3)
                  lw           s5, 61(a3)
                  ori          a4, gp, -599
                  csrrs        a2, 0x340, s8
                  nop
                  nop
                  srl          s9, s11, a7
                  lbu          sp, -67(a3)
                  sb           s8, 16(a3)
                  remuw        a0, t5, zero
                  sllw         sp, a6, s0
                  sra          t3, a5, t3
                  sh           zero, 147(a3)
                  slt          t4, s5, s5
                  lbu          gp, -184(a3) #end riscv_load_store_rand_instr_stream_16
sub_4_38:         jal          t6, 3f
0:                jal          sp, 9f
1:                jal          tp, 2f
2:                c.j          8f
3:                c.j          1b
4:                jal          t3, 7f
5:                jal          a0, 6f
6:                jal          s6, 14f
7:                c.j          5b
8:                c.j          0b
9:                c.j          13f
10:               c.j          12f
11:               c.j          4b
12:               c.j          11b
13:               jal          t0, 10b
14:               c.addi16sp   sp, 448
                  la           a2, region_0+1465 #start riscv_load_store_rand_instr_stream_7
                  sb           s1, -990(a2)
                  lbu          a5, -1336(a2)
                  auipc        sp, 807389
                  nop
                  fence.i
                  sb           a4, -1054(a2)
                  lh           s0, -1189(a2)
                  c.xor        a4, a4
                  slliw        s6, s5, 18
                  lbu          a3, -706(a2)
                  ld           s3, -409(a2)
                  c.ebreak;c.nop;
                  lb           t0, -543(a2)
                  lhu          a4, -129(a2)
                  sd           sp, -713(a2)
                  add          a3, a2, s8
                  lbu          s10, -744(a2)
                  lbu          s7, -782(a2)
                  csrrc        s0, 0x340, gp
                  lbu          a4, 404(a2)
                  c.slli       sp, 9
                  srai         s10, t4, 1
                  lbu          a0, 391(a2)
                  lhu          s6, 61(a2)
                  lbu          a6, 100(a2)
                  ori          a6, sp, -825
                  lh           s1, -655(a2)
                  mulw         s3, a3, s7
                  srlw         t6, t6, t2
                  fence
                  c.andi       a5, -1
                  c.and        s1, a0
                  sll          s3, s5, a2
                  sh           t1, -1129(a2)
                  .4byte 0x00100073 # ebreak
                  sh           s11, 245(a2)
                  c.xor        s1, a2
                  c.srli       s1, 1
                  lb           a5, 134(a2)
                  andi         s9, t1, -781
                  lb           s2, -124(a2)
                  sb           t3, -552(a2)
                  lb           s3, -395(a2) #end riscv_load_store_rand_instr_stream_7
                  la           sp, region_0+538 #start riscv_hazard_instr_stream_5
                  c.srai       a0, 31
                  lb           s7, 51(sp)
                  sh           a0, 28(sp)
                  lb           s7, 13(sp)
                  c.srai       s1, 24
                  sra          s7, a0, a0
                  c.lui        s9, 5
                  c.add        s1, s7
                  sh           s7, -6(sp)
                  csrrc        a0, 0x340, a0
                  lw           a6, -26(sp)
                  mulh         a6, s6, s1
                  srliw        s7, a0, 3
                  sw           a0, -18(sp)
                  sb           a6, -5(sp)
                  lb           a6, -43(sp)
                  sb           s1, -21(sp)
                  sw           a0, 26(sp)
                  sb           s1, -35(sp)
                  c.xor        a0, s1
                  lbu          s9, 37(sp)
                  lh           a0, 22(sp)
                  sb           s1, -12(sp)
                  sb           a0, 53(sp)
                  lh           s9, -58(sp)
                  lb           a0, -53(sp)
                  lui          a6, 881865
                  lbu          s7, -56(sp)
                  sh           a6, 34(sp)
                  add          s6, s1, s9
                  lui          s6, 242649
                  lbu          s6, -21(sp)
                  lbu          s7, -9(sp)
                  slt          a0, s1, a6
                  sb           s9, 35(sp)
                  sh           s7, -58(sp)
                  c.li         s7, -1
                  lbu          s9, 29(sp)
                  lh           s7, -38(sp)
                  divu         a6, s9, a6
                  lb           s7, 3(sp) #end riscv_hazard_instr_stream_5
                  la           s1, region_1+220 #start riscv_hazard_instr_stream_9
                  lbu          s0, -15(s1)
                  mulw         s0, t0, t0
                  c.sub        a4, s0
                  srliw        t0, s0, 22
                  mul          a1, a5, t0
                  sb           a1, 13(s1)
                  srl          s0, a0, a4
                  lb           a4, 6(s1)
                  c.srai       a1, 2
                  lb           a0, 7(s1)
                  sw           a5, 4(s1)
                  srai         a1, a4, 36
                  slti         s0, a0, 831
                  lb           s0, 9(s1)
                  c.addi       a1, 9
                  sh           s0, 12(s1)
                  subw         a4, s0, a5
                  sb           s0, 16(s1)
                  sltiu        a0, a5, 1411
                  lb           a4, -9(s1)
                  sb           a4, -8(s1)
                  lbu          a0, 3(s1)
                  sh           a4, 16(s1)
                  divuw        a0, a0, t0
                  lbu          a1, -14(s1)
                  csrrwi       a0, 0x340, 28
                  sb           a4, -10(s1)
                  c.ebreak;c.nop;
                  c.xor        a5, a4
                  lb           a1, 3(s1) #end riscv_hazard_instr_stream_9
                  la           a6, region_0+1413 #start load_store_instr_stream_0
                  la           gp, region_1+1855 #start load_store_instr_stream_1
                  lbu          s9, 4(a6)
                  lbu          s3, 8(a6)
                  sb           t5, 16(a6)
                  lb           s7, -242(gp)
                  lbu          s5, -2(a6)
                  lhu          t6, 47(gp)
                  lbu          a3, -235(gp)
                  sb           ra, -14(a6)
                  lbu          t5, 5(a6)
                  sh           a2, -37(gp)
                  lbu          t3, -140(gp)
                  sb           s7, -102(gp)
                  sd           a6, 3(a6)
                  lh           t3, 1(a6)
                  lb           s5, 84(gp)
                  sb           s0, 1(a6)
                  sb           t6, -184(gp) #end load_store_instr_stream_1
                  lbu          a2, 1(a6) #end load_store_instr_stream_0
                  la           a7, region_1+830 #start riscv_load_store_rand_instr_stream_15
                  fence.i
                  srai         t6, s2, 19
                  lb           s3, 563(a7)
                  sh           s10, 40(a7)
                  c.addi       s5, 4
                  sllw         s6, a1, a5
                  lbu          a3, 470(a7)
                  lbu          a4, 247(a7)
                  sb           a6, -471(a7)
                  lhu          s7, 670(a7)
                  c.addi       t0, 18
                  c.ebreak;c.nop;
                  sb           s6, 960(a7)
                  lhu          s8, 328(a7)
                  addiw        s11, s11, -1747
                  slti         a0, a0, 1845
                  sb           s6, 604(a7)
                  lb           a5, -419(a7)
                  c.addw       a3, a0
                  sltiu        s3, t2, -1301
                  subw         gp, zero, t1
                  mul          s6, s0, t4
                  csrrsi       t3, 0x340, 0
                  c.srli       a2, 10
                  lb           s7, 23(a7)
                  sltu         sp, s2, t4
                  fence
                  lb           tp, 880(a7)
                  lw           s3, -226(a7)
                  mulw         t4, a7, t2
                  and          s6, a1, t4
                  remu         t3, s2, a4
                  rem          tp, s0, zero
                  sb           t4, -787(a7)
                  sw           t2, 1030(a7)
                  c.li         s10, 9
                  ori          s3, ra, 1078
                  lhu          s1, -582(a7)
                  remw         s9, s5, t1
                  sb           zero, 40(a7)
                  lw           a4, 850(a7)
                  sll          s2, t4, sp
                  lb           s3, -219(a7)
                  lb           s1, -607(a7)
                  sh           s11, -122(a7)
                  slt          a5, a0, a5
                  mulh         a0, a6, tp
                  sb           a2, 497(a7)
                  .4byte 0x00100073 # ebreak
                  remuw        s5, tp, a2
                  csrrw        zero, 0x340, a7
                  sb           t2, 781(a7)
                  c.add        s10, s4
                  lh           s6, 936(a7)
                  sb           s4, -700(a7) #end riscv_load_store_rand_instr_stream_15
                  la           a3, region_0+79 #start load_store_instr_stream_2
                  la           s3, region_0+429 #start load_store_instr_stream_3
                  la           t4, region_0+1362 #start load_store_instr_stream_1
                  sd           zero, -15(a3)
                  la           s8, region_0+688 #start load_store_instr_stream_0
                  sb           s10, 36(t4)
                  sb           t2, 9(a3)
                  sb           s2, -56(s3)
                  la           t5, region_0+385 #start load_store_instr_stream_4
                  lb           s10, 16(a3)
                  lw           t3, -104(s8)
                  lb           s4, -32(s3)
                  lbu          a1, 1(s3)
                  lbu          s11, -8(a3)
                  lbu          s6, -677(t4)
                  lw           a0, -61(s3)
                  sb           s9, 5(a3)
                  lb           s7, 40(t5)
                  lb           t6, -503(t4)
                  lbu          s9, -55(s3)
                  lb           a2, 7(a3)
                  sh           t5, 244(s8)
                  lb           a4, -52(t5)
                  lbu          a1, 2(s3)
                  lbu          t6, 631(t4)
                  lbu          t6, -34(t5)
                  lb           s10, -12(s3)
                  lbu          s7, 285(t4)
                  sb           t6, 173(s8)
                  lbu          s10, -128(t4)
                  lhu          s11, 49(t5)
                  lb           s1, -12(a3)
                  lbu          a5, 101(s8)
                  lw           a5, -586(t4)
                  lbu          sp, 13(a3)
                  sh           t2, -27(s3)
                  sb           t2, -56(s3) #end load_store_instr_stream_3
                  sb           zero, 0(a3) #end load_store_instr_stream_2
                  lhu          s0, -90(t4)
                  lbu          s0, -49(s8)
                  lbu          sp, 198(t4)
                  lb           s4, -1343(t4) #end load_store_instr_stream_1
                  sb           gp, 50(t5) #end load_store_instr_stream_4
                  sb           t3, -155(s8) #end load_store_instr_stream_0
                  la           t5, region_0+1982 #start riscv_hazard_instr_stream_16
                  c.add        gp, a3
                  c.lui        s8, 5
                  lh           s9, 16(t5)
                  lbu          s8, -11(t5)
                  sb           s8, 2(t5)
                  sb           s8, 12(t5)
                  srlw         a3, tp, tp
                  xori         a1, tp, 253
                  sw           a3, 10(t5)
                  lb           tp, -3(t5)
                  xori         s8, a1, 1912
                  and          a3, s9, s9
                  srlw         a3, a1, a1
                  slli         s9, tp, 4
                  sb           a3, 9(t5)
                  c.and        a1, a1
                  lbu          a1, 3(t5)
                  xor          s9, tp, s9
                  lb           tp, 14(t5)
                  xori         a1, gp, 434
                  add          s9, a3, s9
                  csrrwi       gp, 0x340, 8
                  sh           s9, 6(t5)
                  slliw        s8, a3, 25
                  mulhsu       tp, a1, s8
                  lbu          a1, -7(t5)
                  csrrc        s8, 0x340, s8
                  lh           a1, 14(t5)
                  c.addiw      a3, -1
                  c.ebreak;c.nop;
                  andi         s8, s8, -1025
                  slli         tp, gp, 12
                  lbu          s9, -8(t5)
                  sb           gp, -15(t5)
                  slliw        a1, tp, 3
                  lh           tp, 14(t5)
                  lbu          tp, -9(t5)
                  remw         s9, s9, gp
                  c.lui        gp, 18
                  auipc        s9, 471039
                  lb           a1, -3(t5)
                  sb           s9, 13(t5) #end riscv_hazard_instr_stream_16
                  la           a4, region_0+1864 #start riscv_hazard_instr_stream_22
                  c.nop
                  or           a5, t0, a6
                  csrrwi       a5, 0x340, 28
                  c.subw       a1, a5
                  lbu          a1, 31(a4)
                  auipc        t5, 39339
                  slti         a1, a5, -22
                  sltu         s1, a5, t0
                  c.addw       a5, a5
                  ori          t5, s1, -1590
                  lb           a5, 11(a4)
                  lb           t0, 15(a4)
                  lb           t0, -44(a4)
                  mul          a6, a1, t0
                  c.mv         t0, a1
                  div          a5, a6, t0
                  sraw         t0, a1, a5
                  sraw         t5, a6, s1
                  srlw         a5, a6, t0
                  mulhsu       s1, a5, a1
                  sb           a5, 9(a4)
                  lb           a1, -61(a4)
                  slliw        a6, t0, 25
                  sh           s1, 24(a4)
                  xori         s1, s1, -504
                  c.or         a1, a5
                  c.slli       a1, 8
                  sllw         a5, s1, a1
                  lh           t5, 36(a4)
                  csrrw        a6, 0x340, a6
                  lb           t5, 41(a4)
                  sltu         s1, a5, t5
                  addiw        t5, t0, -836
                  sb           t5, 11(a4)
                  mul          t0, t5, a5
                  c.subw       s1, a5
                  rem          s1, a6, a1
                  .4byte 0x00100073 # ebreak
                  c.sd         s1, 0(a4) #end riscv_hazard_instr_stream_22
                  addi         s4, zero, -8 #init loop 1 counter
                  c.addi       s5, -1
                  c.li         a0, -1
                  addi         t0, zero, -3 #init loop 1 limit
                  mulh         s9, s9, t4
sub_4_103_1_t:    remuw        gp, s2, s9
                  addw         gp, s9, s5
                  c.addi       s8, -1
                  addi         s4, s4, 10 #update loop 1 counter
                  addi         s6, zero, -3 #init loop 0 counter
                  sll          s8, a3, t3
                  c.addi4spn   a3, sp, 464
                  csrrw        a4, 0x340, sp
                  addi         a2, zero, -14 #init loop 0 limit
                  sltiu        t4, a2, 254
sub_4_103_0_t:    c.or         a1, a2
                  addi         s6, s6, -1 #update loop 0 counter
                  sll          a4, t1, s8
                  sub          t6, a3, a0
                  divu         t4, s2, a0
                  slt          a3, a3, t3
                  beq          s6, a2, sub_4_103_0_t #branch for loop 0
                  rem          s11, s7, ra
                  remuw        s8, s7, a2
                  slti         a3, a4, 246
                  blt          s4, t0, sub_4_103_1_t #branch for loop 1
                  mulw         s0, s10, zero
                  la           t0, region_1+1485 #start riscv_load_store_rand_instr_stream_18
                  lbu          a3, 40(t0)
                  c.addi       s7, 9
                  lbu          a7, 14(t0)
                  lb           t5, 22(t0)
                  sb           t1, 6(t0)
                  c.xor        a3, a1
                  slt          s7, a1, a2
                  c.andi       a4, -1
                  lbu          a7, 40(t0)
                  sb           s1, -55(t0)
                  lbu          a7, 32(t0)
                  c.or         a1, a4
                  srlw         s1, t3, a1
                  c.addi4spn   a4, sp, 448
                  csrrci       s9, 0x340, 0
                  csrrci       s5, 0x340, 5
                  mulhu        t5, s7, a0
                  lb           a3, -50(t0)
                  mulh         s3, s11, gp
                  lb           s5, -42(t0)
                  csrrs        t5, 0x340, sp
                  sb           a4, -60(t0)
                  lbu          sp, 14(t0)
                  ori          sp, s8, 1802
                  sb           s3, -18(t0)
                  c.srai       a4, 17
                  lbu          a1, 58(t0)
                  lui          a7, 257672
                  sb           s8, 61(t0)
                  lbu          a5, 31(t0)
                  mulhsu       a4, a6, t5
                  lui          s10, 104948
                  lh           s9, 57(t0)
                  csrrs        a0, 0x340, gp
                  srlw         s4, t6, sp
                  sb           a3, -38(t0)
                  c.andi       s0, 1
                  c.or         a2, a5
                  c.srai       a1, 15
                  csrrwi       s9, 0x340, 26
                  sb           a6, 24(t0)
                  lb           t5, 16(t0)
                  ld           t5, -29(t0)
                  fence
                  lbu          a5, 63(t0)
                  lbu          s5, 34(t0)
                  sllw         a7, s5, s1
                  xor          a5, s6, a3
                  srlw         t5, zero, gp
                  csrrw        s7, 0x340, a5
                  sb           s7, 52(t0) #end riscv_load_store_rand_instr_stream_18
                  la           a7, region_1+1062 #start load_store_instr_stream_1
                  lbu          a5, 35(a7)
                  la           s0, region_0+638 #start load_store_instr_stream_0
                  lb           s8, -19(a7)
                  lbu          a1, 17(a7)
                  lbu          s1, 750(s0)
                  lh           tp, -46(a7)
                  lwu          zero, 106(s0)
                  lbu          s10, -117(s0)
                  lw           s6, 42(a7)
                  sb           s3, 19(a7) #end load_store_instr_stream_1
                  lbu          a5, 1311(s0)
                  sb           zero, 113(s0) #end load_store_instr_stream_0
                  la           sp, region_0+358 #start riscv_load_store_hazard_instr_stream_4
                  lhu          s6, 20(sp)
                  sb           a0, 20(sp)
                  lbu          s11, 20(sp)
                  divu         t3, s1, s4
                  sb           a1, -28(sp)
                  lhu          s10, -28(sp)
                  sb           s2, 56(sp)
                  lhu          t4, 56(sp)
                  addw         a6, sp, a5
                  lh           s11, 56(sp)
                  csrrsi       s7, 0x340, 0
                  lhu          a1, 12(sp)
                  lh           t4, 12(sp)
                  lbu          s3, 36(sp)
                  sb           s11, 56(sp)
                  lh           s0, 56(sp) #end riscv_load_store_hazard_instr_stream_4
                  la           s11, region_1+1697 #start load_store_instr_stream_3
                  lhu          s3, 57(s11)
                  la           a3, region_1+89 #start load_store_instr_stream_0
                  la           s7, region_1+1334 #start load_store_instr_stream_2
                  sh           t5, -5(s11)
                  la           a6, region_1+1403 #start load_store_instr_stream_1
                  lb           s0, 116(s7)
                  lb           s3, 239(s7)
                  lwu          s10, 55(s11)
                  lb           s5, -39(a3)
                  sb           s10, -8(a6)
                  lbu          t6, -17(s11)
                  lw           a7, 23(s11)
                  lh           t3, -8(s7)
                  sb           zero, -55(s11)
                  lb           a1, -236(s7)
                  lh           a1, 19(s11)
                  lb           s6, 4(a6)
                  sh           t3, -216(s7)
                  sw           t6, 47(a3)
                  lh           gp, -13(s11)
                  lb           s1, -12(a6)
                  sb           s8, 39(s7)
                  sh           a5, 1(a3)
                  lhu          s6, -59(a3)
                  lb           gp, 76(s7)
                  lbu          s4, 12(a6)
                  lbu          tp, -25(s7)
                  sw           a6, -162(s7)
                  lb           s10, -8(a6) #end load_store_instr_stream_1
                  lh           s4, 248(s7) #end load_store_instr_stream_2
                  lbu          s0, 21(a3)
                  lb           t4, -57(a3)
                  lbu          s6, 3(a3)
                  lb           t0, 18(s11) #end load_store_instr_stream_3
                  lhu          t3, -5(a3) #end load_store_instr_stream_0
                  la           sp, region_0+182 #start riscv_load_store_hazard_instr_stream_17
                  sb           t4, -1(sp)
                  lb           s7, -1(sp)
                  lbu          a7, -7(sp)
                  lbu          s6, -7(sp)
                  lbu          t5, -7(sp)
                  sb           a5, -7(sp)
                  lbu          s4, -7(sp)
                  sb           s3, -7(sp)
                  sb           a6, -7(sp)
                  sb           t2, -7(sp)
                  sb           s1, -7(sp)
                  lb           s4, -7(sp)
                  lb           a6, -7(sp)
                  mulh         a7, t2, t1
                  lb           s10, -7(sp)
                  sb           gp, -7(sp)
                  sb           s9, -7(sp)
                  sb           t0, -7(sp)
                  sb           zero, -9(sp)
                  sb           s0, -9(sp) #end riscv_load_store_hazard_instr_stream_17
sub_4_45:         jal          t6, 0f
0:                jal          s7, 1f
1:                c.j          2f
2:                c.j          7f
3:                c.j          5f
4:                c.j          12f
5:                c.j          8f
6:                jal          t5, 11f
7:                c.j          6b
8:                jal          tp, 10f
9:                c.j          3b
10:               jal          s2, 4b
11:               jal          s8, 9b
12:               remuw        t3, a7, sp
sub_4_39:         jal          t6, 10f
0:                jal          t0, 21f
1:                jal          s4, 24f
2:                c.j          17f
3:                c.j          7f
4:                jal          s10, 12f
5:                c.j          9f
6:                c.j          15f
7:                jal          s0, 19f
8:                jal          sp, 18f
9:                jal          gp, 8b
10:               c.j          13f
11:               c.j          20f
12:               c.j          25f
13:               jal          a2, 3b
14:               c.j          26f
15:               jal          s0, 2b
16:               c.j          4b
17:               c.j          5b
18:               c.j          22f
19:               c.j          23f
20:               jal          tp, 16b
21:               c.j          14b
22:               c.j          0b
23:               jal          a2, 1b
24:               c.j          11b
25:               c.j          6b
26:               c.addi4spn   s0, sp, 416
                  addi         s1, zero, 10 #init loop 1 counter
                  csrrw        a3, 0x340, t3
                  addi         t5, zero, 4 #init loop 1 limit
sub_4_100_1_t:    andi         a1, a0, -682
                  addi         s1, s1, -3 #update loop 1 counter
                  addi         s10, zero, -8 #init loop 0 counter
                  c.li         s2, -1
                  addi         tp, zero, 2 #init loop 0 limit
sub_4_100_0_t:    addi         sp, t5, -790
                  addi         s10, s10, 5 #update loop 0 counter
                  blt          s10, tp, sub_4_100_0_t #branch for loop 0
                  bgeu         s1, t5, sub_4_100_1_t #branch for loop 1
                  c.lui        s11, 31
                  la           sp, region_1+1173 #start load_store_instr_stream_0
                  sh           s5, 43(sp)
                  la           t0, region_0+1750 #start load_store_instr_stream_1
                  lb           tp, 64(sp)
                  ld           s11, -5(sp)
                  lb           t6, -1122(t0)
                  sb           a4, 5(sp)
                  lb           s9, -1485(t0)
                  sb           a7, -604(t0)
                  sb           s6, 33(sp)
                  lhu          zero, -932(t0)
                  lbu          s10, -29(sp)
                  lbu          a6, -195(t0)
                  sb           a2, 33(sp)
                  sb           s3, -9(sp)
                  lhu          t3, -340(t0) #end load_store_instr_stream_1
                  sb           s4, -10(sp) #end load_store_instr_stream_0
                  la           s10, region_0+690 #start riscv_hazard_instr_stream_12
                  c.srli       a2, 22
                  lb           a2, -11(s10)
                  divuw        s9, a6, a6
                  csrrc        a6, 0x340, a2
                  c.li         s3, 14
                  lb           a5, -15(s10)
                  sb           s3, 1(s10)
                  sb           a6, -10(s10)
                  sb           s9, 0(s10)
                  sw           a5, -2(s10)
                  sraw         a6, t6, a2
                  sb           s3, 3(s10)
                  lb           a2, 0(s10)
                  sh           s9, 12(s10)
                  fence
                  sb           a6, -8(s10)
                  sd           t6, -10(s10)
                  c.srli       a2, 27
                  lbu          t6, -3(s10)
                  nop
                  c.slli       a2, 15
                  mulw         a5, t6, a6
                  lbu          t6, -7(s10)
                  sh           s9, -4(s10)
                  lbu          a5, -15(s10)
                  sh           a5, -16(s10)
                  addiw        a5, s3, -1601
                  lb           t6, 4(s10)
                  sh           a6, 16(s10)
                  lbu          s9, -7(s10)
                  lbu          s9, -4(s10)
                  sb           a5, 2(s10)
                  lbu          s9, -5(s10)
                  sb           s9, -4(s10) #end riscv_hazard_instr_stream_12
                  la           s10, region_1+1378 #start load_store_instr_stream_1
                  la           s0, region_0+1245 #start load_store_instr_stream_0
                  sb           a3, 27(s10)
                  lb           t3, 38(s0)
                  lbu          s1, -53(s10)
                  lhu          a4, -47(s0)
                  lhu          s1, -60(s10)
                  lbu          a1, -46(s0)
                  lb           s11, -34(s0)
                  sb           s10, -23(s0)
                  sb           s10, 53(s10)
                  sh           a4, 28(s10)
                  lbu          a2, 0(s10)
                  lb           s6, 44(s0)
                  lbu          t4, 3(s0)
                  sb           s9, 13(s0)
                  lbu          s7, -25(s10)
                  sb           s0, 56(s10)
                  lwu          t6, 43(s0)
                  lbu          zero, 55(s10)
                  sh           s5, 52(s10) #end load_store_instr_stream_1
                  lwu          a1, 19(s0) #end load_store_instr_stream_0
sub_4_41:         jal          t6, 3f
0:                jal          s5, 13f
1:                jal          s5, 7f
2:                c.j          11f
3:                c.j          5f
4:                jal          t0, 2b
5:                c.j          1b
6:                jal          t0, 10f
7:                jal          s3, 9f
8:                jal          s5, 4b
9:                c.j          8b
10:               c.j          12f
11:               c.j          0b
12:               jal          sp, 14f
13:               jal          s5, 6b
14:               divw         a2, a0, t4
                  addi         a2, zero, 7 #init loop 0 counter
                  sll          t6, t5, t1
                  sll          a5, s6, a1
                  slli         a7, tp, 16
                  sraw         s7, tp, zero
                  sraiw        a0, a4, 17
                  addi         a1, zero, 15 #init loop 0 limit
                  lui          a7, 586613
                  c.and        s1, a2
                  c.and        s1, a2
                  divu         a6, ra, s11
                  c.srli       a0, 21
sub_4_102_0_t:    c.subw       a4, a3
                  mulh         gp, a2, sp
                  xor          s3, s5, zero
                  ori          a0, a5, 341
                  mulhsu       a6, s10, t6
                  c.addi4spn   a5, sp, 16
                  addw         t5, s9, sp
                  addi         a2, a2, 4 #update loop 0 counter
                  xor          s8, t1, a7
                  sllw         s0, a6, a4
                  csrrwi       t5, 0x340, 29
                  c.srli       a5, 16
                  c.addi16sp   sp, 272
                  sraiw        zero, tp, 15
                  c.slli       sp, 11
                  beq          a2, a1, sub_4_102_0_t #branch for loop 0
                  srli         s7, s7, 58
                  la           t6, region_0+277 #start riscv_hazard_instr_stream_18
                  xor          s5, t4, a4
                  lbu          a4, -14(t6)
                  sw           a4, -9(t6)
                  lhu          s6, -3(t6)
                  c.xor        a1, a4
                  divu         sp, t4, sp
                  c.addi       sp, 11
                  .4byte 0x00100073 # ebreak
                  xori         a4, a1, -348
                  sb           s5, -12(t6)
                  sll          a1, s5, a4
                  sb           t4, -3(t6)
                  lbu          a1, -6(t6)
                  lbu          t4, -12(t6)
                  csrrs        sp, 0x340, sp
                  lbu          t4, 6(t6)
                  sb           sp, -4(t6)
                  sb           a1, 4(t6)
                  lbu          a4, -2(t6)
                  sh           s5, 5(t6)
                  lb           a1, 14(t6)
                  sh           a4, 5(t6)
                  lwu          s5, 11(t6)
                  addw         sp, s5, a1
                  c.li         a1, -1
                  c.addi4spn   a1, sp, 96
                  lwu          s5, 11(t6)
                  lbu          a4, 16(t6)
                  sw           t4, 7(t6)
                  lb           s5, -10(t6)
                  c.or         a4, a4
                  sltiu        sp, s5, 409
                  lb           sp, -1(t6) #end riscv_hazard_instr_stream_18
                  la           a0, region_0+125 #start riscv_load_store_hazard_instr_stream_18
                  lhu          t0, 61(a0)
                  c.nop
                  lbu          t0, -6(a0)
                  lbu          a4, -24(a0)
                  lb           s7, -8(a0)
                  sh           a3, -47(a0)
                  sh           a4, -47(a0)
                  lh           t0, -47(a0)
                  sb           s6, -55(a0)
                  sb           t4, -55(a0)
                  sw           s3, 19(a0)
                  lhu          t6, -53(a0)
                  lb           sp, 51(a0)
                  lhu          zero, 51(a0)
                  lbu          t5, 18(a0)
                  lb           s9, -30(a0)
                  lbu          t0, 50(a0)
                  sh           zero, -43(a0)
                  lbu          zero, -26(a0)
                  sb           t3, -26(a0)
                  sb           t6, -26(a0) #end riscv_load_store_hazard_instr_stream_18
                  la           a1, region_1+318 #start riscv_hazard_instr_stream_3
                  sb           a7, 10(a1)
                  sb           a4, -29(a1)
                  lb           s3, 36(a1)
                  sltu         a7, t4, t6
                  lb           a4, 56(a1)
                  lw           t4, 42(a1)
                  lhu          s3, 48(a1)
                  or           s3, t6, a7
                  sh           gp, -14(a1)
                  slt          t6, gp, s3
                  lb           a7, -16(a1)
                  sb           gp, 51(a1)
                  lbu          gp, -63(a1)
                  lbu          a7, 12(a1)
                  sb           a4, -13(a1)
                  c.slli       t6, 10
                  c.add        gp, t6
                  csrrsi       gp, 0x340, 3
                  mulhsu       s3, a4, gp
                  c.addi       s3, -1
                  remw         s3, t6, t4
                  lb           gp, -29(a1)
                  lbu          t6, 16(a1)
                  sh           a7, 54(a1)
                  sb           gp, -62(a1)
                  lh           gp, 40(a1)
                  sll          a7, a7, t6
                  sb           t6, 52(a1)
                  lhu          a7, 52(a1)
                  lbu          t6, 9(a1)
                  sb           a7, -15(a1)
                  c.nop
                  lb           a7, -5(a1)
                  lb           t4, -59(a1)
                  divuw        gp, a4, a7
                  lhu          t6, 18(a1)
                  lbu          t4, 11(a1) #end riscv_hazard_instr_stream_3
                  la           t0, region_0+457 #start riscv_load_store_rand_instr_stream_2
                  remu         a3, t4, a0
                  xor          t5, s11, a4
                  lhu          a6, 95(t0)
                  lb           s9, 52(t0)
                  sb           a6, 104(t0)
                  lbu          s5, 112(t0)
                  sltiu        t6, s1, -739
                  lbu          a5, 33(t0)
                  sb           ra, 170(t0)
                  lbu          a3, 108(t0)
                  .4byte 0x00100073 # ebreak
                  lbu          s2, -122(t0)
                  sltiu        s2, s8, -1607
                  ori          s3, s6, -1358
                  mulhsu       s8, a7, t4
                  fence.i
                  sh           sp, -109(t0)
                  mulw         a2, a3, t0
                  lhu          s7, 171(t0)
                  c.and        a2, a5
                  lb           s5, 65(t0)
                  lbu          t4, 134(t0)
                  c.li         s7, 8
                  lb           tp, -194(t0)
                  sb           a6, 85(t0)
                  c.subw       s0, s0
                  sb           a1, 36(t0)
                  lhu          a5, 43(t0)
                  lbu          a0, -160(t0)
                  c.srai       a4, 7
                  auipc        a6, 46049
                  add          s11, t2, t4
                  sd           a0, 191(t0)
                  lbu          s3, -93(t0)
                  lb           tp, 73(t0)
                  lb           s11, 78(t0)
                  c.li         t3, 15
                  lb           tp, -182(t0)
                  lwu          s7, -161(t0)
                  sw           t1, 235(t0)
                  c.and        s1, a4
                  sltu         s7, sp, a2
                  lbu          s8, 138(t0)
                  c.xor        s0, a3
                  lhu          s9, -235(t0)
                  addw         s2, t4, ra
                  slt          a6, zero, s6
                  sw           sp, 59(t0)
                  c.srli       a2, 16
                  remu         tp, t2, a6
                  lb           s8, -198(t0)
                  c.addi4spn   a3, sp, 848
                  c.nop
                  sb           a1, -109(t0) #end riscv_load_store_rand_instr_stream_2
                  la           s10, region_0+656 #start load_store_instr_stream_3
                  sb           s1, 90(s10)
                  la           t0, region_0+780 #start load_store_instr_stream_1
                  la           a0, region_0+1256 #start load_store_instr_stream_2
                  la           tp, region_0+1827 #start load_store_instr_stream_0
                  lb           a7, -212(t0)
                  lb           a3, 541(s10)
                  lb           s5, 12(tp)
                  sh           s6, -56(a0)
                  ld           a7, 1096(s10)
                  lbu          s4, 42(tp)
                  lb           s7, -52(tp)
                  lb           a3, -255(t0)
                  sh           s2, -1186(a0)
                  lbu          s4, 12(tp)
                  lbu          s4, -65(s10)
                  lbu          s6, -48(tp)
                  lhu          s11, 232(s10)
                  lb           t6, 451(a0)
                  lw           sp, -140(t0)
                  lb           a5, -30(tp)
                  lbu          s0, -1126(a0)
                  sb           t4, -556(a0)
                  sb           s7, 1229(s10) #end load_store_instr_stream_3
                  lbu          s0, 441(a0)
                  sb           t4, 215(t0)
                  sb           a0, 683(a0) #end load_store_instr_stream_2
                  sb           a5, 41(t0) #end load_store_instr_stream_1
                  lbu          gp, 29(tp) #end load_store_instr_stream_0
                  la           sp, region_1+1512 #start riscv_load_store_rand_instr_stream_11
                  c.srai       a2, 3
                  lbu          s8, 138(sp)
                  add          a7, t4, t1
                  srl          t4, a7, t5
                  srl          a4, s5, sp
                  xori         s10, ra, -1801
                  srlw         s3, s3, s5
                  addw         s4, a1, zero
                  csrrsi       t5, 0x340, 10
                  divuw        s0, s8, t3
                  ori          s0, t4, 815
                  divu         a3, t2, s4
                  lhu          a6, -86(sp)
                  sllw         gp, tp, s3
                  mul          t0, s2, s7
                  slti         s4, gp, -432
                  xori         s8, s5, 1669
                  c.nop
                  remw         a3, s4, s3
                  c.li         t3, 26
                  c.mv         t3, t2
                  lbu          s9, 27(sp)
                  sb           a2, 11(sp)
                  srlw         s1, a6, gp
                  lb           s3, -61(sp)
                  c.addw       s1, a5
                  divw         t5, s4, a7
                  lb           t0, -89(sp)
                  lb           s2, 51(sp)
                  c.nop
                  lb           a2, -49(sp)
                  subw         a4, s3, s9
                  srl          a5, t4, s3
                  lb           t5, -133(sp)
                  lb           t5, -228(sp)
                  addi         gp, s10, 213
                  csrrci       s9, 0x340, 0
                  lhu          s10, -236(sp)
                  sb           s7, 209(sp) #end riscv_load_store_rand_instr_stream_11
                  la           t3, region_1+322 #start riscv_hazard_instr_stream_15
                  lbu          s0, -27(t3)
                  divw         s2, a5, s2
                  slt          a5, t4, t4
                  lb           a5, -3(t3)
                  sb           a7, -5(t3)
                  lb           a7, 59(t3)
                  sraw         s2, a0, a5
                  lb           s2, -56(t3)
                  remu         s2, s2, a5
                  .4byte 0x00100073 # ebreak
                  add          a0, s0, s0
                  sra          a5, a0, a7
                  slt          a7, s0, t4
                  lb           a7, -21(t3)
                  c.andi       a0, 13
                  sb           s2, -6(t3)
                  sra          a0, a5, s2
                  srl          a0, a0, t4
                  divu         t4, s2, a5
                  srliw        s2, s2, 23
                  csrrw        a5, 0x340, a7
                  srlw         a0, a0, a5
                  lw           a7, -6(t3)
                  lbu          s0, 11(t3)
                  sb           s2, -48(t3)
                  mulhsu       a5, a5, a7
                  remw         s2, a0, t4
                  csrrwi       a5, 0x340, 20
                  xor          a5, t4, t4
                  remu         s0, s2, s2
                  auipc        t4, 563039
                  lbu          a7, 63(t3)
                  sb           a0, -45(t3)
                  lbu          a7, -61(t3)
                  c.srai       s0, 30
                  lb           s0, -22(t3)
                  sw           a7, -14(t3)
                  mulw         s0, a7, t4
                  c.xor        a5, s0
                  c.nop
                  c.add        a5, s0
                  addiw        s2, t4, 1241
                  lbu          s0, -62(t3)
                  lb           a7, -37(t3)
                  divuw        a5, a5, s0
                  c.sub        s0, a0
                  lh           s2, 64(t3)
                  sw           a5, 14(t3) #end riscv_hazard_instr_stream_15
                  la           t5, region_0+1407 #start riscv_load_store_hazard_instr_stream_22
                  lb           a5, 11(t5)
                  sh           t3, 11(t5)
                  lbu          a4, -54(t5)
                  ld           s9, -31(t5)
                  c.andi       s1, -1
                  sb           a1, -31(t5)
                  sw           tp, 53(t5)
                  csrrs        s7, 0x340, a6
                  sw           s5, 53(t5)
                  lb           a4, 53(t5)
                  lbu          t0, -28(t5)
                  sh           s8, -7(t5)
                  lh           s1, -7(t5)
                  lwu          a3, -7(t5)
                  lb           a4, -33(t5)
                  lhu          s6, -33(t5)
                  lb           s6, -33(t5)
                  lbu          tp, -33(t5)
                  lb           zero, -10(t5) #end riscv_load_store_hazard_instr_stream_22
                  la           a3, region_1+1622 #start riscv_load_store_rand_instr_stream_20
                  lbu          s7, -38(a3)
                  slliw        t5, a6, 14
                  lbu          t4, 223(a3)
                  remu         s5, a7, a1
                  c.slli       s2, 23
                  rem          a1, a1, s6
                  lb           a1, -179(a3)
                  sb           t1, -208(a3)
                  csrrs        s6, 0x340, tp
                  c.xor        s1, s1
                  sltiu        s8, s0, 1855
                  csrrs        a2, 0x340, ra
                  srli         a0, t6, 4
                  sraiw        s6, s0, 5
                  lb           gp, 113(a3)
                  slli         t3, a7, 3
                  lhu          a2, 84(a3)
                  ld           a1, 226(a3)
                  sb           s9, -171(a3)
                  sw           a5, 6(a3)
                  lbu          a4, -217(a3)
                  lhu          t4, -188(a3)
                  lh           s1, 140(a3) #end riscv_load_store_rand_instr_stream_20
                  la           t6, region_0+1769 #start riscv_load_store_rand_instr_stream_13
                  lw           s7, -1(t6)
                  lb           a6, 16(t6)
                  srli         s8, t3, 20
                  add          t3, a4, s1
                  sb           s5, 8(t6)
                  lh           a4, -5(t6)
                  lbu          a6, 0(t6)
                  lb           t0, -10(t6)
                  lhu          gp, -15(t6)
                  lbu          t4, -4(t6)
                  c.mv         s0, a4
                  mulw         gp, t2, s1
                  nop
                  sb           sp, 10(t6)
                  sraw         zero, t4, t0
                  srliw        s11, s8, 11
                  lwu          s1, 7(t6)
                  lbu          zero, 13(t6)
                  sh           s9, -11(t6)
                  lh           a5, -9(t6)
                  sub          s0, t0, t3
                  sltu         t5, s7, a4
                  sb           ra, -6(t6)
                  sb           s6, 3(t6)
                  srlw         t5, zero, s6
                  and          s0, a6, a2
                  lbu          s9, 0(t6)
                  .4byte 0x00100073 # ebreak
                  lbu          s6, -7(t6)
                  lhu          t3, 15(t6)
                  srli         s2, s9, 11
                  remw         gp, sp, zero
                  srai         gp, s10, 48
                  nop
                  lbu          zero, 5(t6)
                  sh           s11, -11(t6)
                  lbu          t0, 2(t6) #end riscv_load_store_rand_instr_stream_13
                  la           a6, region_1+454 #start load_store_instr_stream_0
                  la           s0, region_0+1823 #start load_store_instr_stream_1
                  lw           a0, 37(s0)
                  lb           s3, -87(a6)
                  lb           s2, 133(s0)
                  lbu          s7, 108(s0)
                  lbu          zero, -55(a6)
                  sb           s2, 172(a6)
                  sb           t6, -236(s0)
                  lbu          a3, 151(a6)
                  lb           a5, 183(a6)
                  sb           s7, -250(s0) #end load_store_instr_stream_1
                  lbu          s8, 174(a6)
                  lbu          s6, 241(a6)
                  sh           s1, 202(a6) #end load_store_instr_stream_0
sub_4_36:         jal          t6, 5f
0:                jal          s9, 4f
1:                c.j          12f
2:                jal          tp, 11f
3:                jal          t6, 1b
4:                c.j          2b
5:                c.j          14f
6:                c.j          10f
7:                c.j          13f
8:                jal          a2, 15f
9:                c.j          7b
10:               c.j          3b
11:               jal          tp, 9b
12:               c.j          8b
13:               jal          s11, 6b
14:               jal          tp, 0b
15:               add          sp, a7, a1
sub_4_31:         jal          t6, 3f
0:                c.j          13f
1:                jal          a4, 4f
2:                c.j          5f
3:                jal          sp, 8f
4:                c.j          12f
5:                c.j          0b
6:                c.j          11f
7:                jal          s7, 2b
8:                c.j          10f
9:                c.j          1b
10:               c.j          9b
11:               c.j          7b
12:               c.j          6b
13:               sllw         a7, s2, s2
                  addi         t0, zero, 4 #init loop 1 counter
                  addi         s10, zero, -10 #init loop 1 limit
sub_4_111_1_t:    c.and        s1, a3
                  addi         t0, t0, -7 #update loop 1 counter
                  addi         tp, zero, 0 #init loop 0 counter
                  addi         a6, zero, 18 #init loop 0 limit
sub_4_111_0_t:    c.addi       a3, 29
                  addi         tp, tp, 3 #update loop 0 counter
                  blt          tp, a6, sub_4_111_0_t #branch for loop 0
                  bne          t0, s10, sub_4_111_1_t #branch for loop 1
                  nop
                  la           sp, region_1+451 #start riscv_load_store_rand_instr_stream_23
                  lbu          s0, 635(sp)
                  c.addi       a1, 7
                  divuw        tp, a4, zero
                  remu         s9, s11, t5
                  sb           sp, 316(sp)
                  lb           s5, 1362(sp)
                  c.nop
                  c.lui        a5, 3
                  lbu          s1, 1232(sp)
                  sb           s0, 562(sp)
                  lb           s6, 67(sp)
                  mul          a0, s6, s8
                  csrrs        a2, 0x340, t4
                  lb           s10, 1403(sp)
                  lb           s5, 576(sp)
                  sh           zero, 487(sp)
                  c.slli       a3, 11
                  and          t5, s8, s0
                  csrrwi       t0, 0x340, 30
                  c.addi       s8, -1
                  or           s8, s7, s2
                  lbu          tp, 1498(sp)
                  srliw        s7, s11, 24
                  lh           s8, 1305(sp) #end riscv_load_store_rand_instr_stream_23
                  addi         a5, zero, 9 #init loop 0 counter
                  sltiu        a3, sp, 1703
                  addi         s3, zero, -16 #init loop 0 limit
sub_4_113_0_t:    c.addi       t5, 8
                  slliw        a2, s1, 2
                  addi         a5, a5, -5 #update loop 0 counter
                  srli         s9, zero, 42
                  c.sub        a0, a1
                  bne          a5, s3, sub_4_113_0_t #branch for loop 0
                  slt          a1, s4, t1
                  la           s11, region_0+197 #start load_store_instr_stream_0
                  lb           a1, -23(s11)
                  la           s7, region_1+1950 #start load_store_instr_stream_1
                  sb           a3, -42(s11)
                  lb           s2, 11(s7)
                  sb           zero, -5(s7)
                  sb           gp, -50(s11)
                  lb           s4, -7(s7)
                  lh           a2, 8(s7)
                  sb           t1, -46(s11)
                  lb           a1, 0(s7)
                  lb           sp, -33(s11)
                  lh           gp, -37(s11)
                  sb           sp, 4(s7) #end load_store_instr_stream_1
                  sb           tp, 10(s11) #end load_store_instr_stream_0
sub_4_27:         jal          t6, 3f
0:                c.j          8f
1:                c.j          11f
2:                c.j          5f
3:                jal          s8, 9f
4:                c.j          6f
5:                jal          t0, 12f
6:                c.j          0b
7:                jal          s6, 4b
8:                c.j          10f
9:                jal          t0, 1b
10:               c.j          2b
11:               jal          s6, 7b
12:               mulhu        s8, t2, s1
                  la           sp, region_0+1577 #start riscv_load_store_rand_instr_stream_14
                  lui          a5, 541633
                  lh           a6, -37(sp)
                  c.nop
                  lbu          s0, 53(sp)
                  divu         t0, s2, a5
                  slti         s11, t5, 454
                  mulw         s11, s10, t6
                  lbu          s2, 10(sp)
                  ori          gp, t3, 1938
                  c.li         s11, 16
                  c.nop
                  lbu          a5, -39(sp)
                  csrrci       s3, 0x340, 0
                  div          s2, gp, t3
                  lhu          a2, -47(sp)
                  sh           s0, -63(sp)
                  csrrwi       s8, 0x340, 31
                  sb           ra, -46(sp)
                  slliw        t6, a5, 27
                  lhu          s3, 41(sp)
                  sltu         a5, s5, a2
                  sb           s3, -29(sp)
                  lhu          s8, 3(sp)
                  csrrw        s8, 0x340, t6
                  c.lui        t4, 20
                  c.and        s0, a0
                  c.addi       s10, 30
                  addi         t6, a5, -1695
                  sb           tp, -56(sp)
                  srli         s8, a5, 6
                  c.or         a2, a5
                  c.slli       s0, 27
                  sra          s6, sp, a6
                  csrrwi       s0, 0x340, 28
                  sraw         s7, a4, s0
                  lhu          s7, 43(sp) #end riscv_load_store_rand_instr_stream_14
                  la           sp, region_0+932 #start riscv_load_store_hazard_instr_stream_11
                  sra          a0, t2, gp
                  lb           s6, 198(sp)
                  lh           t3, 198(sp)
                  lbu          a5, 198(sp)
                  lb           s2, 198(sp)
                  lh           a1, 198(sp)
                  auipc        a2, 71970
                  sb           t1, 198(sp)
                  sb           s5, 198(sp)
                  lh           zero, 198(sp)
                  divuw        t0, s3, t3
                  lhu          s5, 198(sp)
                  lb           s3, 198(sp)
                  mulh         s1, zero, s8
                  lhu          s11, 198(sp)
                  c.add        t6, a0
                  lhu          t6, 198(sp)
                  andi         s6, a0, -728
                  sb           a7, 198(sp)
                  lhu          a6, 198(sp)
                  lb           a4, 198(sp)
                  sb           t2, -60(sp) #end riscv_load_store_hazard_instr_stream_11
                  la           s3, region_0+889 #start load_store_instr_stream_1
                  sb           a7, 966(s3)
                  lbu          s2, 39(s3)
                  la           a4, region_1+1712 #start load_store_instr_stream_0
                  lbu          s6, -40(a4)
                  sd           s8, -1168(a4)
                  lb           s9, -440(s3)
                  lbu          s9, -1367(a4)
                  lbu          s9, 616(s3)
                  sw           s4, -36(a4)
                  sb           t5, -300(s3)
                  lb           s6, -970(a4)
                  lbu          t4, -355(a4)
                  lhu          s0, 224(a4)
                  sb           s9, -251(s3)
                  lhu          gp, 286(a4)
                  lbu          a2, -1286(a4)
                  sb           s10, -214(s3) #end load_store_instr_stream_1
                  lhu          s8, -1582(a4) #end load_store_instr_stream_0
                  la           s11, region_1+648 #start riscv_hazard_instr_stream_10
                  lbu          s10, 205(s11)
                  fence
                  sub          a4, s10, a4
                  add          s10, a4, a4
                  lb           a4, -249(s11)
                  lbu          s2, -221(s11)
                  c.add        s10, a4
                  sh           s10, 186(s11)
                  lb           s2, 69(s11)
                  lh           s10, -54(s11)
                  sb           s5, -185(s11)
                  csrrc        zero, 0x340, a6
                  sb           a4, 245(s11)
                  csrrci       zero, 0x340, 30
                  c.srli       a4, 7
                  and          zero, s2, s10
                  lhu          s2, 212(s11)
                  remw         a4, s2, a4
                  sb           s2, 82(s11)
                  csrrs        s10, 0x340, s10
                  fence.i
                  lbu          s2, -177(s11)
                  sh           a4, 206(s11)
                  lhu          s2, 22(s11)
                  lw           s10, -128(s11)
                  c.nop
                  csrrwi       s10, 0x340, 15
                  lb           s5, 147(s11)
                  remu         a4, s5, s10
                  lhu          zero, 62(s11)
                  lbu          a4, -11(s11)
                  c.lui        s10, 23
                  lbu          zero, 199(s11)
                  c.addi       s5, -1
                  sltu         s10, a4, zero
                  auipc        a4, 915885
                  lhu          zero, 210(s11)
                  sw           s10, 56(s11)
                  srlw         s10, a6, s5
                  lbu          a6, -122(s11)
                  lbu          a6, 17(s11)
                  lb           a4, 215(s11)
                  sw           s2, 116(s11)
                  mul          s5, s5, s5
                  csrrsi       s2, 0x340, 30
                  sh           s10, 244(s11) #end riscv_hazard_instr_stream_10
sub_4_46:         jal          t6, 12f
0:                c.j          17f
1:                c.j          18f
2:                c.j          15f
3:                jal          s5, 1b
4:                c.j          6f
5:                jal          tp, 11f
6:                jal          sp, 10f
7:                jal          s8, 21f
8:                c.j          7b
9:                jal          s4, 14f
10:               jal          a7, 22f
11:               jal          a0, 16f
12:               jal          s3, 0b
13:               c.j          19f
14:               c.j          23f
15:               c.j          3b
16:               jal          a5, 8b
17:               jal          s3, 2b
18:               jal          a6, 5b
19:               c.j          4b
20:               jal          t5, 13b
21:               jal          t5, 20b
22:               c.j          9b
23:               lui          t3, 578624
                  la           a2, region_1+616 #start load_store_instr_stream_1
                  la           a3, region_0+1399 #start load_store_instr_stream_0
                  lbu          a7, -505(a3)
                  lb           a0, -846(a3)
                  lbu          s11, -139(a2)
                  lbu          a7, -1180(a3)
                  sb           s10, -106(a2)
                  sb           s2, -236(a2)
                  sd           t4, -64(a2)
                  lb           a6, -183(a2)
                  lhu          zero, -561(a3)
                  lhu          a7, -126(a2)
                  lb           s0, 152(a2)
                  lw           s4, -112(a2)
                  sh           a0, -653(a3)
                  lhu          a1, 30(a2)
                  lb           t3, 175(a3)
                  lbu          gp, -825(a3)
                  lh           s2, 256(a2) #end load_store_instr_stream_1
                  sb           t5, -877(a3) #end load_store_instr_stream_0
                  la           a7, region_0+1592 #start load_store_instr_stream_3
                  la           t3, region_0+1527 #start load_store_instr_stream_4
                  la           t6, region_0+183 #start load_store_instr_stream_2
                  lb           tp, 5(a7)
                  la           t4, region_0+1860 #start load_store_instr_stream_1
                  lb           tp, -5(a7)
                  sw           s6, 145(t6)
                  lb           a3, 11(a7)
                  lb           tp, 48(t3)
                  la           s4, region_0+1918 #start load_store_instr_stream_0
                  lb           sp, -10(t3)
                  sb           t2, -1854(s4)
                  lh           s6, 16(t4)
                  sb           t1, -1233(s4)
                  lh           a6, -1476(s4)
                  sh           sp, 49(t3)
                  sb           tp, -415(s4)
                  lb           a0, -16(a7)
                  sb           s1, 44(t3)
                  sb           t1, -51(t4)
                  sb           t4, -1469(s4)
                  sw           t1, 16(a7)
                  lb           a1, -5(t4)
                  sb           a3, 19(t4)
                  sb           t2, 45(t6)
                  lh           a0, -566(s4)
                  lbu          s0, 184(t6)
                  lhu          zero, -167(t6)
                  lhu          tp, -64(t4)
                  lbu          a1, 44(t3) #end load_store_instr_stream_4
                  lb           t5, -47(t4)
                  lbu          zero, -5(a7)
                  lbu          a6, 254(t6) #end load_store_instr_stream_2
                  lbu          s6, -66(s4)
                  lbu          s7, -1495(s4)
                  sb           t1, -9(a7) #end load_store_instr_stream_3
                  sh           t4, 36(t4) #end load_store_instr_stream_1
                  lhu          a3, -686(s4) #end load_store_instr_stream_0
                  la           s2, region_1+1319 #start riscv_load_store_hazard_instr_stream_23
                  lbu          t3, 178(s2)
                  sb           t6, 178(s2)
                  lb           a6, 178(s2)
                  c.addiw      s1, 31
                  lbu          s0, 178(s2)
                  lb           t4, 178(s2)
                  sb           a5, 178(s2)
                  sb           s3, 178(s2)
                  c.xor        a4, a3
                  sb           a5, 178(s2)
                  sb           t1, 178(s2)
                  or           s1, t0, s1
                  subw         s5, a0, s5
                  xor          gp, a1, t3
                  lbu          s3, 178(s2)
                  divuw        s3, tp, s5
                  lbu          a4, 178(s2)
                  lb           s0, 178(s2) #end riscv_load_store_hazard_instr_stream_23
sub_4_40:         jal          t6, 16f
0:                c.j          2f
1:                c.j          17f
2:                jal          s3, 9f
3:                jal          s10, 5f
4:                c.j          19f
5:                jal          gp, 13f
6:                jal          t0, 14f
7:                jal          gp, 15f
8:                jal          tp, 10f
9:                c.j          8b
10:               c.j          18f
11:               c.j          3b
12:               c.j          1b
13:               c.j          4b
14:               c.j          12b
15:               jal          a3, 0b
16:               jal          a1, 7b
17:               c.j          11b
18:               jal          t0, 6b
19:               srlw         s2, s4, ra
                  la           sp, region_0+1995 #start riscv_hazard_instr_stream_21
                  lbu          s2, -30(sp)
                  sraw         s0, a2, s5
                  lb           s9, -12(sp)
                  divuw        a2, s9, a2
                  sh           t6, -57(sp)
                  divu         s5, t6, a2
                  lbu          s5, -6(sp)
                  mul          s5, s5, t6
                  c.addiw      t6, 11
                  lb           s5, -44(sp)
                  lwu          s5, -19(sp)
                  lh           s5, -21(sp)
                  sb           s9, -64(sp)
                  lb           s5, -13(sp)
                  lb           s0, -56(sp)
                  divuw        s5, s0, a2
                  c.srli       s0, 6
                  div          a2, s2, a2
                  sb           a2, 2(sp)
                  remw         s5, a2, s2
                  addiw        s5, t6, -23
                  sb           t6, -12(sp)
                  c.slli       s0, 31
                  lbu          a2, -23(sp)
                  sb           s5, -50(sp)
                  mulhsu       t6, t6, a2
                  lb           s5, -8(sp)
                  sll          t6, s2, t6
                  lbu          s2, 2(sp)
                  c.ebreak;c.nop;
                  c.lui        s2, 20
                  sll          s5, a2, s5
                  c.ebreak;c.nop;
                  lhu          s5, -1(sp)
                  sb           s2, -22(sp)
                  srli         s2, a2, 25
                  lbu          s5, -28(sp)
                  sra          a2, t6, s9
                  lb           s0, -8(sp)
                  sb           s9, -24(sp)
                  sw           t6, -51(sp) #end riscv_hazard_instr_stream_21
                  la           s8, region_1+1757 #start load_store_instr_stream_1
                  la           a7, region_1+531 #start load_store_instr_stream_0
                  la           a2, region_1+828 #start load_store_instr_stream_2
                  lbu          a0, 246(a7)
                  sh           a5, -117(a7)
                  lb           s3, -16(s8)
                  lb           t4, 239(a7)
                  lhu          s5, -8(a2)
                  lbu          a4, 9(s8)
                  lhu          a6, 9(s8)
                  lb           tp, 7(a2)
                  lbu          zero, 15(a2)
                  lbu          a4, 7(a2)
                  lb           tp, 186(a7)
                  sb           s5, 8(s8)
                  lbu          t4, -12(a2)
                  lbu          a1, -81(a7)
                  lb           a4, 3(a2)
                  lbu          s11, -54(a7)
                  sh           a1, -115(a7)
                  lhu          s5, -16(a2) #end load_store_instr_stream_2
                  sb           t1, -16(a7)
                  lbu          tp, -11(s8) #end load_store_instr_stream_1
                  lbu          s1, -116(a7) #end load_store_instr_stream_0
                  la           sp, region_0+625 #start riscv_load_store_hazard_instr_stream_10
                  csrrwi       s9, 0x340, 3
                  lb           a3, -12(sp)
                  lb           a2, -12(sp)
                  lb           s0, -12(sp)
                  csrrc        s1, 0x340, s11
                  sb           tp, -12(sp)
                  sb           a0, 16(sp)
                  lbu          tp, 16(sp)
                  sb           s8, 16(sp)
                  sb           a7, 45(sp)
                  sb           a0, 45(sp)
                  lb           tp, 45(sp)
                  lhu          a0, 45(sp)
                  lhu          tp, 45(sp)
                  slti         a6, s11, -464
                  c.slli       t3, 19
                  lb           t3, 45(sp)
                  slti         a3, a7, -1758
                  lb           s2, -46(sp)
                  divuw        s7, sp, t6
                  lb           tp, -46(sp)
                  lb           a3, -46(sp)
                  lb           a5, -46(sp)
                  sb           zero, -46(sp) #end riscv_load_store_hazard_instr_stream_10
                  la           a6, region_0+1549 #start riscv_load_store_hazard_instr_stream_16
                  lbu          s8, 47(a6)
                  c.addiw      gp, 19
                  lui          s5, 910212
                  lh           t3, -19(a6)
                  lhu          s11, 31(a6)
                  lw           s4, 31(a6)
                  xor          s0, t6, s11
                  mulhu        gp, t2, s8
                  sw           s11, 31(a6)
                  lw           a1, 31(a6)
                  sb           t3, 20(a6)
                  sra          a5, a3, t5
                  lbu          s9, -60(a6)
                  remu         s0, a2, t2
                  lbu          t6, 26(a6)
                  lb           s10, 26(a6)
                  c.add        s2, a0
                  sb           s4, 26(a6)
                  lb           s3, -11(a6)
                  lbu          s7, 40(a6)
                  sb           a3, 40(a6) #end riscv_load_store_hazard_instr_stream_16
                  la           sp, region_0+1704 #start riscv_load_store_hazard_instr_stream_2
                  c.swsp       t2, 28(sp)
                  csrrci       s6, 0x340, 9
                  c.lwsp       t0, 28(sp)
                  c.lwsp       s8, 28(sp)
                  fence
                  c.swsp       s5, 28(sp)
                  c.lwsp       t0, 28(sp)
                  xor          s10, t2, s2
                  c.xor        s0, a2
                  lbu          gp, 9(sp)
                  lb           t5, 9(sp)
                  andi         a5, s1, -257
                  sb           zero, 9(sp)
                  and          s5, s2, s5
                  sb           s7, 9(sp)
                  sra          t3, s1, a2
                  lbu          zero, 9(sp) #end riscv_load_store_hazard_instr_stream_2
sub_4_42:         jal          t6, 13f
0:                c.j          8f
1:                c.j          7f
2:                jal          gp, 14f
3:                c.j          10f
4:                c.j          15f
5:                c.j          1b
6:                c.j          9f
7:                jal          gp, 16f
8:                jal          s5, 5b
9:                c.j          17f
10:               jal          t5, 2b
11:               jal          t5, 0b
12:               jal          a0, 4b
13:               c.j          3b
14:               c.j          11b
15:               jal          a5, 6b
16:               jal          sp, 12b
17:               slti         t6, a2, 931
                  la           a3, region_0+1977 #start load_store_instr_stream_1
                  sb           a6, -13(a3)
                  la           t5, region_1+437 #start load_store_instr_stream_0
                  lb           s0, 6(a3)
                  sw           t1, 7(a3)
                  lbu          a1, 16(a3)
                  lw           s8, 759(t5)
                  lh           t3, 1521(t5)
                  sb           sp, 2(a3)
                  lhu          a6, -83(t5)
                  sb           zero, 6(a3)
                  lbu          a5, 12(a3) #end load_store_instr_stream_1
                  lhu          s4, -191(t5)
                  sh           s0, -39(t5) #end load_store_instr_stream_0
                  la           sp, region_0+1875 #start riscv_load_store_hazard_instr_stream_12
                  sh           s2, -13(sp)
                  lb           s9, -13(sp)
                  lhu          s11, -13(sp)
                  sb           t0, -13(sp)
                  lbu          a6, -13(sp)
                  lhu          s10, 39(sp)
                  lbu          s11, 39(sp)
                  lhu          s8, 39(sp)
                  sub          t3, t1, t1
                  lbu          t3, 39(sp)
                  lbu          s5, 39(sp)
                  lbu          s5, 39(sp)
                  sb           s0, -60(sp)
                  lb           s1, 46(sp)
                  lb           t5, 46(sp)
                  lb           s11, 46(sp)
                  sb           s5, 46(sp)
                  sb           a7, 2(sp)
                  lb           s11, 2(sp)
                  lb           s11, 2(sp) #end riscv_load_store_hazard_instr_stream_12
                  la           s6, region_0+350 #start load_store_instr_stream_2
                  la           s7, region_0+313 #start load_store_instr_stream_0
                  sw           a7, 14(s6)
                  la           s9, region_0+211 #start load_store_instr_stream_1
                  lhu          t3, 16(s6)
                  sb           a0, 189(s7)
                  lbu          a4, 82(s7)
                  lbu          s11, -1(s9)
                  lbu          s5, 11(s6)
                  lbu          s10, -16(s9)
                  sb           t5, -11(s6)
                  sh           a0, -181(s7)
                  lbu          sp, 1(s6)
                  sb           s0, 40(s9)
                  lbu          s8, -11(s6)
                  lhu          t6, 13(s9)
                  sb           t3, 0(s9)
                  lb           s1, 20(s9)
                  sw           t3, -49(s7)
                  lbu          tp, 9(s6) #end load_store_instr_stream_2
                  lbu          sp, 35(s9)
                  sb           s8, -143(s7)
                  lb           s8, -44(s9) #end load_store_instr_stream_1
                  ld           a7, -217(s7)
                  lbu          s0, -200(s7) #end load_store_instr_stream_0
                  la           s10, region_1+1364 #start load_store_instr_stream_1
                  la           s6, region_1+1570 #start load_store_instr_stream_0
                  lw           s3, 16(s10)
                  sb           gp, -40(s6)
                  lbu          t6, -49(s6)
                  sb           t1, 3(s10)
                  lh           a1, 36(s6)
                  sh           t2, -2(s10)
                  lb           a3, 40(s6)
                  lb           t3, -15(s10)
                  lb           sp, 33(s6)
                  sb           a3, 7(s10) #end load_store_instr_stream_1
                  lbu          s1, 10(s6) #end load_store_instr_stream_0
sub_4_43:         jal          t6, 22f
0:                c.j          21f
1:                c.j          23f
2:                jal          tp, 5f
3:                jal          a5, 19f
4:                jal          tp, 13f
5:                c.j          24f
6:                jal          t6, 12f
7:                c.j          1b
8:                c.j          6b
9:                c.j          0b
10:               c.j          7b
11:               c.j          4b
12:               jal          a5, 28f
13:               c.j          8b
14:               jal          a3, 26f
15:               jal          s7, 17f
16:               c.j          2b
17:               jal          s1, 9b
18:               c.j          11b
19:               c.j          14b
20:               c.j          16b
21:               jal          s9, 25f
22:               jal          a7, 3b
23:               jal          a0, 27f
24:               jal          sp, 10b
25:               jal          t5, 20b
26:               jal          s8, 15b
27:               c.j          18b
28:               slti         a1, s8, -1745
                  la           t4, region_0+1282 #start load_store_instr_stream_1
                  la           t0, region_0+974 #start load_store_instr_stream_0
                  lh           s4, -10(t0)
                  sb           s0, 185(t4)
                  lbu          t6, -12(t0)
                  lb           t6, 2(t0)
                  lh           a4, -84(t4)
                  sb           s4, 9(t0)
                  lb           t6, -83(t4)
                  lw           a2, -10(t0)
                  lhu          a1, 46(t4)
                  lhu          t5, 10(t0)
                  sb           t0, -14(t4)
                  lbu          a6, -14(t0)
                  sb           a1, 0(t0)
                  sb           s5, 155(t4)
                  lb           s9, 19(t4) #end load_store_instr_stream_1
                  lbu          s5, -10(t0) #end load_store_instr_stream_0
                  la           s7, region_1+1676 #start riscv_hazard_instr_stream_23
                  c.nop
                  csrrw        t0, 0x340, s1
                  lb           t0, -90(s7)
                  lbu          a2, -124(s7)
                  sraw         a2, s1, t0
                  lb           s3, 161(s7)
                  sb           s1, 19(s7)
                  lbu          s3, -71(s7)
                  c.srai       a2, 31
                  srli         s8, t0, 38
                  lui          s8, 755637
                  lb           a2, -135(s7)
                  csrrwi       t3, 0x340, 15
                  lb           a2, -173(s7)
                  c.andi       a2, 10
                  c.or         a2, a2
                  c.sub        a2, a2
                  lbu          a2, -215(s7)
                  lw           s3, 228(s7)
                  sh           t0, -162(s7)
                  srliw        s3, s1, 16
                  lbu          t3, -57(s7)
                  sb           s3, 246(s7)
                  lbu          s1, 114(s7)
                  ld           s1, 212(s7)
                  sraiw        a2, s1, 6
                  lbu          t3, 131(s7)
                  srliw        t3, t0, 16
                  or           t0, s8, a2
                  rem          s8, t3, s3
                  sb           a2, 150(s7)
                  lb           s1, -144(s7)
                  c.addw       s1, s1
                  lh           t0, 136(s7) #end riscv_hazard_instr_stream_23
                  la           s5, region_0+1183 #start riscv_load_store_hazard_instr_stream_6
                  c.addiw      s2, -1
                  lbu          a0, -958(s5)
                  lbu          a2, -958(s5)
                  lbu          a0, -774(s5)
                  lbu          t0, -774(s5)
                  sb           ra, 284(s5)
                  sb           s9, 614(s5)
                  lb           s10, 614(s5)
                  csrrsi       t0, 0x340, 0
                  lb           s6, 614(s5)
                  lb           a7, 614(s5)
                  sllw         gp, t2, t5
                  sb           s7, -1170(s5)
                  c.andi       a0, -1
                  lbu          zero, -280(s5)
                  ld           s0, -1143(s5)
                  sb           a7, -704(s5)
                  lb           a2, -549(s5)
                  lbu          s2, 170(s5)
                  lbu          t3, 170(s5)
                  sb           t6, -47(s5)
                  lb           s0, -596(s5)
                  lbu          a6, 794(s5) #end riscv_load_store_hazard_instr_stream_6
                  la           tp, region_1+69 #start load_store_instr_stream_1
                  la           a2, region_0+1630 #start load_store_instr_stream_0
                  lbu          s6, 197(a2)
                  sb           s8, -609(a2)
                  sb           t5, 572(tp)
                  sh           a4, -914(a2)
                  sb           s0, 1376(tp)
                  lb           t4, 1338(tp)
                  sb           a2, -267(a2)
                  lb           gp, -1361(a2)
                  lb           s9, 1228(tp)
                  lb           s0, -1188(a2)
                  lbu          s9, 1588(tp)
                  sb           s10, 1885(tp) #end load_store_instr_stream_1
                  sb           s9, -1327(a2)
                  sb           s11, -1369(a2) #end load_store_instr_stream_0
                  la           s11, region_1+1593 #start riscv_load_store_hazard_instr_stream_15
                  fence.i
                  c.srli       s1, 22
                  and          a6, a3, t1
                  lb           s5, 24(s11)
                  sb           a7, -58(s11)
                  lb           s3, -22(s11)
                  lb           a6, -30(s11)
                  lwu          zero, 7(s11)
                  lh           a3, 7(s11)
                  lbu          s2, -11(s11)
                  sb           a0, 26(s11)
                  lb           t6, 26(s11)
                  c.slli       t6, 6
                  lbu          s4, 64(s11)
                  lbu          a3, 56(s11)
                  lbu          s8, -36(s11)
                  lhu          a1, 29(s11)
                  sb           a5, 2(s11)
                  lbu          t3, 2(s11) #end riscv_load_store_hazard_instr_stream_15
                  la           a4, region_0+266 #start riscv_load_store_rand_instr_stream_3
                  lh           a6, -28(a4)
                  addi         s11, a1, 1726
                  lb           t4, -11(a4)
                  lhu          s10, 42(a4)
                  sh           gp, -20(a4)
                  lbu          t4, 60(a4)
                  c.addi       s7, 14
                  csrrsi       tp, 0x340, 0
                  lh           t4, -24(a4)
                  nop
                  lh           s4, -38(a4)
                  sb           t6, -40(a4)
                  sra          a1, zero, zero
                  lh           s3, -18(a4)
                  lb           s0, 57(a4)
                  lb           a3, -14(a4)
                  srl          sp, gp, tp
                  sb           t3, 11(a4)
                  c.mv         s9, t6
                  divw         s1, s7, a6
                  addiw        a6, zero, -922
                  divuw        sp, s3, a3
                  lw           s9, -62(a4)
                  lh           s8, 30(a4)
                  sb           s1, -8(a4)
                  lb           a1, 9(a4)
                  c.or         a3, a4
                  and          s10, t1, s5
                  lb           t5, -14(a4)
                  lb           s5, -32(a4)
                  lb           tp, 27(a4)
                  c.subw       a5, a1
                  sub          gp, zero, a6
                  sw           t4, 2(a4)
                  csrrwi       zero, 0x340, 19
                  sllw         t3, a6, a6
                  lwu          t3, -26(a4)
                  c.addw       s0, a0
                  lb           s9, -53(a4)
                  lb           gp, -33(a4)
                  c.or         a5, s0
                  sh           t5, -56(a4)
                  c.subw       a1, a0
                  sra          a0, a3, tp
                  lbu          s10, -31(a4)
                  lb           sp, -7(a4) #end riscv_load_store_rand_instr_stream_3
                  la           s3, region_1+167 #start load_store_instr_stream_1
                  la           s7, region_0+411 #start load_store_instr_stream_0
                  sw           ra, 81(s3)
                  lh           s0, 97(s3)
                  sb           a4, -184(s7)
                  sb           a7, 166(s3)
                  lhu          gp, 449(s7)
                  sb           s1, 1006(s7)
                  lhu          gp, -47(s3)
                  lbu          a3, 802(s7)
                  sh           ra, -5(s3)
                  lbu          s0, 684(s7)
                  lh           s5, 87(s3)
                  lh           s9, 179(s3)
                  lbu          t4, -340(s7)
                  sh           a3, 879(s7)
                  sh           s7, 75(s3)
                  lbu          a0, 246(s3) #end load_store_instr_stream_1
                  sb           t4, -64(s7) #end load_store_instr_stream_0
sub_4_30:         jal          t6, 15f
0:                c.j          23f
1:                jal          a0, 11f
2:                jal          s5, 19f
3:                jal          t3, 5f
4:                jal          t0, 10f
5:                jal          s4, 2b
6:                c.j          12f
7:                jal          sp, 17f
8:                jal          tp, 7b
9:                c.j          0b
10:               c.j          13f
11:               c.j          4b
12:               jal          s9, 14f
13:               jal          s10, 6b
14:               c.j          9b
15:               jal          s10, 22f
16:               c.j          1b
17:               jal          a7, 24f
18:               c.j          8b
19:               jal          a4, 20f
20:               c.j          16b
21:               c.j          3b
22:               jal          gp, 21b
23:               c.j          18b
24:               divu         tp, s2, s0
                  addi         a3, zero, -8 #init loop 0 counter
                  remuw        s10, sp, a1
                  andi         a5, t5, -1104
                  addi         zero, zero, 0 #init loop 0 limit
sub_4_99_0_t:     sltu         s8, s8, a2
                  sllw         s11, ra, s11
                  mul          s4, s8, s7
                  addi         a3, a3, 4 #update loop 0 counter
                  srl          s7, a0, t2
                  c.beqz       a3, sub_4_99_0_t #branch for loop 0
                  csrrci       a7, 0x340, 22
                  la           s4, region_1+929 #start load_store_instr_stream_1
                  lh           a2, 53(s4)
                  la           t0, region_0+1988 #start load_store_instr_stream_0
                  lbu          t4, 9(t0)
                  lbu          s6, -10(s4)
                  lh           zero, -57(s4)
                  lb           a7, -36(s4)
                  lhu          sp, 10(t0)
                  sd           a6, 7(s4)
                  lbu          s11, -11(s4)
                  lbu          a5, -39(t0)
                  lb           s10, 12(s4)
                  lbu          zero, -39(t0)
                  sb           s4, 39(s4)
                  lbu          s8, 12(s4)
                  lb           t3, 7(t0)
                  sb           a7, 43(s4) #end load_store_instr_stream_1
                  lb           s1, 2(t0)
                  sb           s10, -62(t0) #end load_store_instr_stream_0
                  la           a6, region_1+479 #start load_store_instr_stream_1
                  la           gp, region_1+1548 #start load_store_instr_stream_0
                  lhu          a3, -197(a6)
                  lbu          a7, 58(a6)
                  lbu          t3, -203(gp)
                  lbu          s4, -42(a6)
                  lbu          t6, -246(gp)
                  la           s0, region_1+1805 #start load_store_instr_stream_2
                  sb           t3, -65(a6)
                  lbu          s3, 105(a6)
                  lbu          a3, 14(s0)
                  sb           s4, -84(a6)
                  lb           a3, 42(s0)
                  lbu          tp, -56(s0)
                  lbu          sp, -116(gp)
                  lb           s10, 133(gp)
                  sb           s0, -42(s0)
                  lh           a3, -53(a6)
                  sh           t2, 21(s0)
                  lbu          tp, -217(gp)
                  lh           s11, -57(s0)
                  lhu          s11, 136(gp)
                  lb           sp, 117(gp)
                  lh           s7, 39(s0) #end load_store_instr_stream_2
                  sb           s5, -250(a6) #end load_store_instr_stream_1
                  lbu          s10, -93(gp) #end load_store_instr_stream_0
                  addi         s2, zero, -10 #init loop 0 counter
                  addw         t3, a3, zero
                  c.nop
                  or           a6, t6, t1
                  xor          s7, s5, a1
                  c.addiw      s11, 17
                  c.xor        a3, a3
                  csrrsi       zero, 0x340, 1
                  c.addi4spn   a2, sp, 80
                  slt          gp, t4, t0
                  remw         s1, t4, s1
                  remw         s6, a1, sp
                  srlw         s6, t1, sp
                  .4byte 0x00100073 # ebreak
                  srl          a0, a2, s3
                  addi         s4, zero, 15 #init loop 0 limit
                  mul          sp, t6, s6
                  csrrc        s11, 0x340, s4
sub_4_106_0_t:    subw         s1, a0, t1
                  slli         zero, tp, 16
                  csrrc        a1, 0x340, a6
                  remw         t4, a4, gp
                  addi         s2, s2, 6 #update loop 0 counter
                  mulhsu       s11, gp, a5
                  bltu         s2, s4, sub_4_106_0_t #branch for loop 0
                  divuw        s10, s5, gp
                  addi         s5, zero, 1 #init loop 0 counter
                  srlw         a0, tp, s9
                  div          t5, s7, a1
                  slti         a5, s9, 666
                  addi         a2, zero, 15 #init loop 0 limit
                  c.addiw      s7, -1
sub_4_104_0_t:    c.andi       a3, -1
                  addi         s5, s5, 7 #update loop 0 counter
                  lui          a3, 247200
                  beq          s5, a2, sub_4_104_0_t #branch for loop 0
                  remu         s2, a6, s11
                  la           a5, region_0+566 #start riscv_load_store_rand_instr_stream_1
                  srl          s0, s1, s3
                  mulh         a2, s5, s11
                  c.andi       a0, -1
                  lbu          s8, 3(a5)
                  nop
                  c.mv         s4, s9
                  lh           a4, -2(a5)
                  sb           s11, 11(a5)
                  lbu          a1, -5(a5)
                  nop
                  sb           s10, 9(a5)
                  c.sub        a4, s0
                  lbu          a3, -4(a5)
                  sra          t6, a4, a0
                  andi         a6, t3, -37
                  lb           a1, -8(a5)
                  divw         s7, zero, a0
                  lbu          a0, 4(a5)
                  sh           t5, -6(a5)
                  remw         s3, t4, a6
                  lbu          s1, 13(a5)
                  lhu          s5, -16(a5)
                  lbu          s11, -11(a5)
                  sh           s0, 14(a5)
                  lbu          t4, -7(a5)
                  c.mv         s0, a1
                  .4byte 0x00100073 # ebreak
                  srlw         s3, a1, t5
                  sh           tp, -8(a5)
                  xori         s11, s10, -1201
                  sw           gp, -10(a5)
                  csrrci       a6, 0x340, 0
                  lbu          a6, -15(a5)
                  lh           s3, 4(a5)
                  lbu          t5, -1(a5)
                  slli         t5, t5, 45
                  sh           tp, -4(a5)
                  div          s3, t0, s11
                  sh           t6, 8(a5)
                  c.addw       a0, a2
                  lb           zero, 7(a5)
                  lb           sp, 5(a5)
                  divu         s6, s3, s2
                  c.lui        t4, 23
                  c.addw       a2, a0
                  divw         a6, gp, s0
                  lbu          s0, 3(a5) #end riscv_load_store_rand_instr_stream_1
sub_4_26:         jal          t6, 22f
0:                jal          t6, 8f
1:                c.j          16f
2:                jal          gp, 0b
3:                c.j          7f
4:                c.j          20f
5:                jal          tp, 6f
6:                jal          a7, 2b
7:                c.j          21f
8:                c.j          13f
9:                jal          t4, 24f
10:               c.j          11f
11:               c.j          3b
12:               c.j          18f
13:               c.j          25f
14:               c.j          1b
15:               jal          s7, 10b
16:               c.j          5b
17:               c.j          23f
18:               c.j          17b
19:               c.j          14b
20:               jal          t0, 12b
21:               jal          a5, 19b
22:               jal          t3, 9b
23:               c.j          15b
24:               c.j          4b
25:               remuw        sp, zero, a1
                  la           a5, region_0+125 #start riscv_load_store_rand_instr_stream_8
                  lb           t3, 48(a5)
                  sb           a7, -6(a5)
                  sb           tp, -24(a5)
                  lb           s10, -14(a5)
                  sw           s4, 11(a5)
                  lbu          s0, 8(a5)
                  lw           t3, 59(a5)
                  lb           a1, 47(a5)
                  sll          t3, a0, t1
                  lw           t5, -53(a5)
                  srl          s11, a0, s0
                  lhu          s6, -47(a5)
                  mul          zero, s8, t1
                  lbu          a4, 40(a5)
                  sb           a3, 46(a5)
                  lwu          s8, -61(a5)
                  c.addi16sp   sp, 416
                  csrrw        t5, 0x340, a5
                  lb           s11, -54(a5)
                  lb           s3, -58(a5)
                  lb           t4, -27(a5)
                  sraw         s4, s2, a7
                  sw           s4, -41(a5)
                  srlw         a7, tp, s2
                  c.li         a0, 8
                  lbu          t0, 32(a5)
                  sll          t4, s4, t5
                  sh           tp, 59(a5)
                  lb           s9, 36(a5)
                  csrrc        s1, 0x340, s4
                  lbu          a4, 18(a5)
                  sltu         t6, a6, s5
                  lb           s2, -27(a5)
                  sw           s11, -33(a5) #end riscv_load_store_rand_instr_stream_8
                  la           t5, region_1+1258 #start riscv_hazard_instr_stream_7
                  c.mv         s4, s4
                  lhu          gp, 188(t5)
                  ori          a1, gp, -672
                  c.addiw      s1, 14
                  lbu          a5, 96(t5)
                  sh           gp, -138(t5)
                  lb           s1, -39(t5)
                  divu         gp, a5, gp
                  sb           a5, 53(t5)
                  sra          a1, gp, s4
                  sh           a5, 60(t5)
                  lb           a1, 55(t5)
                  c.addw       s1, a5
                  lbu          a1, -155(t5)
                  csrrc        s4, 0x340, a5
                  sb           gp, -151(t5)
                  lb           s4, -169(t5)
                  sb           a1, -215(t5)
                  lhu          a5, 130(t5)
                  srlw         s1, a1, s4
                  lhu          gp, -60(t5)
                  sh           gp, -252(t5)
                  lh           s0, 196(t5)
                  lbu          a1, 13(t5)
                  lb           s0, 208(t5)
                  lhu          a5, -120(t5)
                  lwu          s1, 14(t5)
                  xori         s4, gp, -832
                  lbu          s1, 53(t5)
                  divw         s1, s1, s4
                  lb           s0, 53(t5)
                  sb           a5, -130(t5)
                  lw           a1, -254(t5)
                  c.li         s1, -1
                  divw         s1, gp, a5
                  sb           s0, -63(t5)
                  c.xor        a1, a1
                  sb           a5, -209(t5) #end riscv_hazard_instr_stream_7
                  la           a2, region_1+1225 #start load_store_instr_stream_3
                  la           a3, region_1+762 #start load_store_instr_stream_1
                  la           s0, region_1+522 #start load_store_instr_stream_2
                  lbu          t6, -11(s0)
                  sb           t6, 238(a2)
                  lb           s2, -10(s0)
                  lbu          s9, 16(s0)
                  la           s5, region_1+470 #start load_store_instr_stream_0
                  sw           t2, 6(s5)
                  la           a0, region_1+107 #start load_store_instr_stream_4
                  ld           s2, -2(s0)
                  sb           t4, 3(a3)
                  sb           a7, -15(s0)
                  lhu          zero, 57(a0)
                  sb           s6, -5(s5)
                  lhu          s10, -6(s0)
                  sb           t0, 1(s0)
                  sb           s6, 93(a2)
                  lb           zero, 60(a0)
                  sb           a0, -11(s5)
                  lbu          s8, -7(s0)
                  sh           ra, 27(a0)
                  lbu          s10, -11(s0)
                  sh           a0, 27(a0)
                  sb           s1, -90(a2)
                  lb           s9, 16(a3)
                  sb           s5, 2(a0)
                  lbu          s8, 5(a3)
                  lh           t4, -4(s5)
                  lw           s4, 107(a2)
                  lb           gp, 5(a3)
                  sb           zero, -11(a3)
                  lbu          tp, 32(a0)
                  lbu          s3, 34(a0)
                  sb           tp, 3(a3) #end load_store_instr_stream_1
                  sb           s0, 84(a2) #end load_store_instr_stream_3
                  lbu          s11, 4(s5)
                  lbu          a4, 31(a0) #end load_store_instr_stream_4
                  lbu          t6, 16(s0) #end load_store_instr_stream_2
                  lbu          a6, 14(s5) #end load_store_instr_stream_0
                  la           t0, region_0+1096 #start riscv_hazard_instr_stream_13
                  sb           s1, 42(t0)
                  sb           s6, 59(t0)
                  lbu          s1, -57(t0)
                  srai         s0, s6, 1
                  add          s6, s0, s0
                  lbu          s6, -51(t0)
                  lh           s6, 32(t0)
                  ori          s6, s11, -1429
                  c.ebreak;c.nop;
                  slli         s9, s11, 52
                  remw         s11, s11, s6
                  and          s9, s11, s9
                  lh           s10, 16(t0)
                  lhu          s10, 20(t0)
                  remu         s10, s11, s11
                  lb           s9, 29(t0)
                  subw         s0, s0, s11
                  lbu          s1, -41(t0)
                  sltu         s6, s1, s0
                  lbu          s9, 57(t0)
                  lbu          s11, -31(t0)
                  ori          s11, s11, -276
                  slliw        s6, s11, 24
                  divuw        s6, s6, s10
                  lbu          s1, -1(t0)
                  sh           s0, 54(t0)
                  lb           s6, 61(t0)
                  or           s1, s6, s6
                  sltu         s10, s9, s11
                  lbu          s11, -31(t0)
                  sltiu        s10, s11, 905
                  lui          s1, 990459
                  lw           s1, -8(t0)
                  srl          s9, s6, s0
                  sh           s10, 22(t0)
                  lb           s1, 63(t0)
                  sub          s1, s1, s9
                  c.ebreak;c.nop;
                  lhu          s1, 36(t0) #end riscv_hazard_instr_stream_13
                  la           a1, region_1+1247 #start load_store_instr_stream_3
                  la           a5, region_1+1434 #start load_store_instr_stream_1
                  la           t5, region_1+531 #start load_store_instr_stream_2
                  lbu          zero, 12(t5)
                  sb           s8, 4(a1)
                  lb           s8, 16(t5)
                  sw           s7, -254(a5)
                  sb           a4, 4(t5)
                  lbu          zero, 0(t5)
                  sb           sp, 16(a1)
                  la           a7, region_1+1710 #start load_store_instr_stream_4
                  lb           a0, -247(a5)
                  lw           s9, 130(a5)
                  lb           s1, 1(a1)
                  lb           t0, 85(a5)
                  lhu          t4, -196(a5)
                  lh           t0, 98(a7)
                  lhu          a3, 7(t5)
                  la           s4, region_1+259 #start load_store_instr_stream_0
                  lb           s11, 2(t5)
                  sw           s10, -230(a7)
                  sb           a4, -5(a1)
                  sd           s4, 9(a1)
                  lw           s10, 1(a1)
                  sb           t3, 251(a5)
                  sb           a2, 13(a1)
                  sh           t5, -170(a7)
                  lb           t3, 20(a7)
                  sb           a2, -16(s4)
                  lw           s1, 6(a7)
                  lh           s2, -166(a5)
                  lh           sp, 13(t5) #end load_store_instr_stream_2
                  lbu          a4, -11(a1)
                  lh           gp, 13(s4)
                  lhu          a4, 15(s4)
                  lh           s1, 108(a5)
                  lb           s9, -14(s4)
                  sb           a5, -51(a5) #end load_store_instr_stream_1
                  lb           gp, 10(a1)
                  lbu          s11, -6(s4)
                  lb           s3, -14(a1) #end load_store_instr_stream_3
                  lb           tp, -23(a7) #end load_store_instr_stream_4
                  sh           s5, 9(s4) #end load_store_instr_stream_0
                  addi         s7, zero, -2 #init loop 1 counter
                  mulhu        s2, tp, a6
                  add          s10, sp, s10
                  c.addi16sp   sp, -16
                  fence.i
                  sraw         s11, gp, s0
                  c.and        a3, s0
                  fence.i
                  sltu         a2, a3, sp
                  c.nop
                  srli         a1, s4, 4
                  nop
                  subw         a4, t5, a1
                  addi         s6, zero, 14 #init loop 1 limit
                  xori         tp, a4, -1790
                  c.addi16sp   sp, -16
sub_4_105_1_t:    subw         s4, t3, t4
                  c.xor        a1, a5
                  addi         s7, s7, 9 #update loop 1 counter
                  remw         s2, s6, s6
                  auipc        a2, 603901
                  addi         s1, zero, 6 #init loop 0 counter
                  addi         gp, zero, 15 #init loop 0 limit
                  addi         s10, a2, 1632
sub_4_105_0_t:    ori          s3, s5, 466
                  slli         a1, s0, 10
                  c.or         a5, a2
                  remuw        s2, t0, a1
                  add          s2, s3, s6
                  addi         s1, s1, 8 #update loop 0 counter
                  c.sub        a5, a5
                  blt          s1, gp, sub_4_105_0_t #branch for loop 0
                  bltu         s7, s6, sub_4_105_1_t #branch for loop 1
                  xori         s0, t0, 1079
                  la           sp, region_1+643 #start riscv_hazard_instr_stream_14
                  srliw        t0, a3, 6
                  lhu          a2, -247(sp)
                  csrrs        s0, 0x340, s5
                  lbu          s5, 210(sp)
                  c.andi       a3, 14
                  csrrci       t0, 0x340, 0
                  lbu          a2, 36(sp)
                  srli         t0, s5, 43
                  addiw        s0, t0, 1521
                  mulw         a2, s5, s4
                  sh           s5, 231(sp)
                  sb           s5, -45(sp)
                  lbu          a2, 192(sp)
                  lb           s5, 50(sp)
                  c.ebreak;c.nop;
                  srai         s0, s0, 46
                  csrrci       a3, 0x340, 8
                  srlw         s0, a3, s5
                  lbu          s5, 22(sp)
                  addiw        s0, s0, 375
                  sb           s4, -49(sp)
                  slli         a2, s0, 20
                  csrrci       t0, 0x340, 22
                  lbu          s4, -82(sp)
                  lui          t0, 940956
                  csrrwi       s0, 0x340, 21
                  and          s5, a2, s0
                  remw         a3, a3, s4
                  sh           t0, -49(sp)
                  sb           s0, 203(sp)
                  sra          a2, a3, a3
                  c.addw       a2, s0
                  lbu          a2, -202(sp)
                  and          a3, t0, a2
                  lbu          s5, -116(sp)
                  slt          t0, s5, s4
                  lbu          s4, -144(sp)
                  lw           s0, -27(sp)
                  or           s0, s4, a2
                  lbu          s5, -199(sp)
                  lbu          a2, -148(sp)
                  sw           t0, -231(sp)
                  lhu          s5, 121(sp)
                  lh           s4, 1(sp)
                  xor          a2, a2, s4
                  sltu         t0, s5, a2
                  srai         a2, s0, 49
                  ld           a2, 45(sp)
                  remu         s4, s0, t0
                  csrrw        s5, 0x340, t0
                  remw         s0, s5, s0
                  srl          t0, s0, s5
                  lbu          a3, -1(sp) #end riscv_hazard_instr_stream_14
                  la           sp, region_0+1537 #start load_store_instr_stream_0
                  la           t4, region_1+1156 #start load_store_instr_stream_1
                  sh           s8, 57(sp)
                  lbu          a0, 13(t4)
                  sb           t0, -56(sp)
                  sh           s7, -17(sp)
                  lbu          gp, 9(t4)
                  lbu          tp, -16(t4)
                  lbu          s7, -48(sp)
                  sb           t3, -3(t4)
                  sb           s0, 10(sp)
                  lhu          a0, 16(t4) #end load_store_instr_stream_1
                  sw           a3, 35(sp)
                  lb           t0, -48(sp) #end load_store_instr_stream_0
                  la           sp, region_1+1081 #start riscv_load_store_rand_instr_stream_12
                  c.slli       s7, 11
                  mulhu        t0, a3, s0
                  c.or         a4, a5
                  lbu          gp, -4(sp)
                  sh           s4, 15(sp)
                  subw         zero, s7, tp
                  lbu          a3, -12(sp)
                  sb           s3, -16(sp)
                  addiw        a4, s1, 1322
                  lbu          zero, -12(sp)
                  lui          zero, 875941
                  lb           s9, 16(sp)
                  lbu          t4, -16(sp)
                  add          a7, t0, t5
                  mulw         t4, tp, t0
                  sb           s11, 8(sp)
                  c.subw       a4, s0
                  lbu          tp, 7(sp)
                  lbu          gp, 6(sp)
                  lh           tp, 15(sp)
                  sb           a0, -8(sp)
                  .4byte 0x00100073 # ebreak
                  lbu          t4, 6(sp)
                  lb           s9, 8(sp)
                  csrrw        t4, 0x340, s6
                  csrrsi       a7, 0x340, 0
                  srli         a1, s9, 18
                  lb           a7, 10(sp)
                  sb           s2, 0(sp)
                  remw         a0, t0, s9
                  mulh         a1, t0, a6
                  lb           s6, -14(sp)
                  mulw         s11, a3, a7
                  lb           a0, -3(sp)
                  csrrw        t6, 0x340, t3
                  srliw        a7, s7, 12
                  sb           s0, 12(sp)
                  lb           t5, 10(sp)
                  sltiu        s2, t5, 1374
                  lbu          t6, 14(sp)
                  csrrw        s4, 0x340, a5
                  sb           a1, 12(sp) #end riscv_load_store_rand_instr_stream_12
                  la           sp, region_1+1870 #start riscv_load_store_hazard_instr_stream_3
                  lb           t6, 75(sp)
                  lb           t6, 6(sp)
                  lw           a3, 6(sp)
                  csrrwi       a6, 0x340, 20
                  lhu          a0, 6(sp)
                  sw           tp, 6(sp)
                  lbu          s2, -15(sp)
                  sb           s9, -15(sp)
                  lh           t0, 114(sp)
                  lh           s2, 114(sp)
                  c.srli       a1, 19
                  sd           t3, 114(sp)
                  sb           a0, 114(sp)
                  sb           t2, 114(sp)
                  lbu          zero, 52(sp)
                  lhu          s8, 52(sp) #end riscv_load_store_hazard_instr_stream_3
                  la           sp, region_1+492 #start riscv_hazard_instr_stream_4
                  srli         zero, zero, 31
                  c.swsp       a0, 8(sp)
                  lbu          zero, 5(sp)
                  c.lwsp       t6, 0(sp)
                  lbu          s3, 6(sp)
                  c.slli       a0, 12
                  fence
                  lb           t6, -7(sp)
                  csrrc        zero, 0x340, s3
                  divu         s9, s3, s9
                  c.add        t6, s3
                  c.swsp       zero, 16(sp)
                  sb           t6, -10(sp)
                  lbu          a0, 15(sp)
                  sb           a0, 9(sp)
                  csrrwi       a0, 0x340, 16
                  lb           s9, -7(sp)
                  mulh         zero, a0, zero
                  sb           a0, 3(sp)
                  c.srli       a0, 7
                  c.xor        a0, a0
                  sb           zero, -2(sp)
                  c.subw       a0, a0
                  sh           t6, -14(sp)
                  lb           s3, 9(sp)
                  nop
                  lb           t6, 15(sp)
                  slliw        s9, zero, 17
                  lbu          s10, 10(sp)
                  c.swsp       zero, 0(sp)
                  sraiw        s10, s10, 7
                  c.sub        a0, a0
                  sraiw        s3, zero, 4
                  c.lwsp       t6, 16(sp)
                  lbu          zero, -15(sp)
                  lb           s3, 14(sp)
                  sb           s9, -13(sp)
                  sll          a0, s10, a0
                  srli         s10, s9, 16
                  lui          s10, 651457
                  sra          s9, t6, a0
                  lb           s3, 14(sp)
                  csrrw        t6, 0x340, s3
                  csrrwi       zero, 0x340, 11
                  sb           s3, 9(sp)
                  mulhu        s9, s9, t6
                  lb           s9, 3(sp)
                  divw         zero, s9, s10
                  csrrci       a0, 0x340, 18
                  sub          s10, s9, s9
                  csrrs        zero, 0x340, zero
                  lbu          zero, -2(sp)
                  lw           s3, -4(sp)
                  ori          zero, s9, 1199
                  c.subw       a0, a0
                  c.lwsp       s9, 4(sp) #end riscv_hazard_instr_stream_4
sub_4_24:         jal          t6, 19f
0:                c.j          20f
1:                c.j          10f
2:                jal          a6, 21f
3:                jal          a6, 13f
4:                c.j          18f
5:                jal          gp, 4b
6:                jal          sp, 7f
7:                c.j          5b
8:                jal          t4, 12f
9:                c.j          17f
10:               jal          s6, 22f
11:               c.j          1b
12:               c.j          14f
13:               c.j          16f
14:               c.j          15f
15:               c.j          2b
16:               c.j          8b
17:               jal          s4, 6b
18:               c.j          3b
19:               jal          tp, 9b
20:               jal          t0, 11b
21:               c.j          0b
22:               sraiw        gp, a6, 29
                  la           s6, region_0+1474 #start load_store_instr_stream_3
                  lbu          a7, 107(s6)
                  la           s10, region_0+666 #start load_store_instr_stream_0
                  lh           gp, 184(s6)
                  sb           t6, 213(s6)
                  la           s11, region_0+74 #start load_store_instr_stream_2
                  lb           a4, -123(s6)
                  lb           t4, -29(s10)
                  lbu          s2, 64(s11)
                  la           s9, region_0+295 #start load_store_instr_stream_1
                  lb           tp, 286(s9)
                  sb           a0, 43(s6)
                  lb           a7, -2(s11)
                  lb           s8, -5(s10)
                  sb           s3, 1220(s9)
                  lh           s8, -34(s11)
                  sb           s2, -165(s6)
                  lb           a1, 1433(s9)
                  lbu          sp, -28(s9)
                  sh           s10, 18(s11)
                  lb           a1, 83(s6)
                  lhu          sp, 1691(s9)
                  sh           s11, -8(s10)
                  sb           s11, 74(s6)
                  lb           t4, -1(s11)
                  sb           ra, 142(s6)
                  lbu          t5, -32(s10)
                  lb           a6, 1024(s9)
                  ld           sp, -2(s11)
                  lb           a0, 1008(s9)
                  lhu          tp, 178(s6) #end load_store_instr_stream_3
                  sh           s4, 50(s11) #end load_store_instr_stream_2
                  sb           s9, 795(s9) #end load_store_instr_stream_1
                  sb           t2, 58(s10) #end load_store_instr_stream_0
                  la           a6, region_1+1176 #start riscv_load_store_hazard_instr_stream_5
                  sd           a4, 56(a6)
                  lbu          s5, -45(a6)
                  sb           s2, -45(a6)
                  sb           s2, -45(a6)
                  lb           a4, -45(a6)
                  sb           t1, -45(a6)
                  sb           t0, -45(a6)
                  lb           a2, -45(a6)
                  sb           a7, -45(a6)
                  lbu          s5, -45(a6)
                  lbu          s9, -45(a6)
                  lb           s0, -45(a6)
                  lb           t3, -45(a6)
                  lbu          t0, -31(a6)
                  srliw        a4, a2, 28
                  ld           a0, 40(a6) #end riscv_load_store_hazard_instr_stream_5
                  la           sp, region_1+139 #start riscv_load_store_hazard_instr_stream_1
                  lb           s10, 223(sp)
                  srl          a5, s1, a6
                  slli         gp, a0, 8
                  sh           s11, 1833(sp)
                  sb           t1, 188(sp)
                  lb           a7, 188(sp)
                  c.srai       s1, 16
                  sb           a5, 557(sp)
                  ld           t4, 557(sp)
                  lbu          a4, 1194(sp)
                  sb           s8, 884(sp)
                  lb           a1, 1514(sp)
                  lb           a3, 1514(sp)
                  lbu          t0, 559(sp)
                  lb           a2, 559(sp)
                  lh           t3, 981(sp)
                  lb           s11, 21(sp)
                  lw           t4, 129(sp)
                  lhu          a3, 129(sp)
                  csrrwi       a4, 0x340, 1
                  c.srai       a5, 30
                  srai         s11, s9, 53
                  lbu          s3, 311(sp)
                  divuw        a1, s10, s9
                  sh           s7, 311(sp)
                  lbu          t3, 444(sp)
                  lb           a4, 1502(sp) #end riscv_load_store_hazard_instr_stream_1
sub_4_29:         jal          t6, 3f
0:                jal          t5, 7f
1:                c.j          4f
2:                jal          a1, 11f
3:                c.j          5f
4:                jal          tp, 8f
5:                jal          s9, 10f
6:                c.j          1b
7:                jal          s6, 6b
8:                c.j          9f
9:                jal          t3, 2b
10:               jal          s9, 0b
11:               c.addi       gp, -1
                  la           sp, region_0+1973 #start riscv_load_store_rand_instr_stream_9
                  sb           a6, -58(sp)
                  sb           a5, -56(sp)
                  lbu          s5, 0(sp)
                  mulhu        s3, s7, s6
                  fence
                  sb           t0, -50(sp)
                  sb           s9, -60(sp)
                  c.andi       a4, 4
                  srl          a3, a3, s10
                  lhu          a3, -47(sp)
                  lbu          tp, -18(sp)
                  sraw         zero, ra, s11
                  lb           a2, -56(sp)
                  and          t6, s5, a0
                  sb           t1, -8(sp)
                  c.ebreak;c.nop;
                  sh           s2, -47(sp)
                  c.subw       a4, a3
                  sraiw        a4, a1, 11
                  c.addw       a1, a5
                  lh           t5, -33(sp)
                  remw         s8, s7, a0
                  divu         s3, s0, s9
                  sh           gp, -3(sp)
                  sb           t6, -32(sp)
                  lb           t4, -40(sp)
                  sb           s10, -8(sp)
                  lb           a0, -12(sp)
                  ld           s11, -53(sp)
                  c.slli       s11, 30
                  sb           a3, 22(sp)
                  lh           a3, -15(sp)
                  sh           tp, -39(sp)
                  remu         zero, t2, s8
                  sh           s4, -19(sp)
                  sll          t3, a5, zero
                  sb           t2, -46(sp)
                  xori         s4, a6, -862
                  slti         s9, s5, -70
                  mulhu        s10, a4, t1
                  sh           a2, -1(sp)
                  sw           t5, -53(sp)
                  lbu          tp, -52(sp)
                  .4byte 0x00100073 # ebreak
                  sh           a3, -27(sp)
                  lb           s8, -42(sp)
                  sra          a6, t5, s6
                  remw         s4, a4, zero
                  lui          a5, 674909
                  c.subw       a3, s0
                  .4byte 0x00100073 # ebreak
                  c.xor        a1, a4
                  divu         t3, t4, s5
                  lb           a3, 8(sp)
                  lbu          a3, 4(sp)
                  csrrwi       gp, 0x340, 14
                  lhu          a5, -63(sp) #end riscv_load_store_rand_instr_stream_9
                  la           a2, region_0+1718 #start load_store_instr_stream_1
                  la           s2, region_0+1667 #start load_store_instr_stream_3
                  lhu          t4, 257(s2)
                  lhu          gp, -64(a2)
                  sh           a5, -357(s2)
                  la           s8, region_0+1468 #start load_store_instr_stream_0
                  la           s6, region_0+1829 #start load_store_instr_stream_2
                  lbu          t4, 14(s8)
                  lh           a0, -190(a2)
                  lb           s1, -12(s8)
                  lb           a4, 10(s6)
                  lb           s9, 28(s2)
                  lbu          t3, 39(s6)
                  lb           t6, 25(s6)
                  sb           zero, 167(a2)
                  lhu          a4, -1511(s2)
                  sb           zero, -105(a2)
                  sh           ra, 57(s6)
                  lbu          s4, -219(a2)
                  lb           a3, -194(s2)
                  sb           a7, -588(s2)
                  lb           t4, -14(s8)
                  lbu          t3, 9(a2)
                  sh           s3, 2(s8)
                  lbu          tp, -474(s2)
                  lbu          zero, -1068(s2)
                  lb           s7, -10(s6)
                  sb           s1, -253(a2)
                  lbu          a0, -34(s6)
                  lw           s7, -142(a2) #end load_store_instr_stream_1
                  sb           s1, -1657(s2) #end load_store_instr_stream_3
                  sb           gp, 54(s6) #end load_store_instr_stream_2
                  sw           t6, 8(s8) #end load_store_instr_stream_0
                  la           s10, region_0+444 #start load_store_instr_stream_1
                  la           s7, region_1+1896 #start load_store_instr_stream_0
                  lbu          sp, 73(s10)
                  lbu          s2, -1481(s7)
                  lw           a3, -988(s7)
                  lb           a2, -1699(s7)
                  lbu          s8, -245(s10)
                  sb           a0, -397(s7)
                  lb           s8, 175(s10)
                  lb           s5, -263(s7)
                  lb           t3, -1786(s7)
                  lh           zero, -1502(s7)
                  lhu          t6, -44(s10)
                  sb           s3, 248(s10)
                  sb           t0, 23(s10) #end load_store_instr_stream_1
                  sb           s8, -180(s7)
                  lbu          s8, -1447(s7) #end load_store_instr_stream_0
sub_4_34:         jal          t6, 9f
0:                jal          gp, 18f
1:                c.j          2f
2:                jal          s6, 5f
3:                c.j          13f
4:                jal          s0, 19f
5:                jal          tp, 6f
6:                jal          a1, 17f
7:                jal          s5, 12f
8:                jal          s7, 7b
9:                jal          sp, 16f
10:               jal          sp, 3b
11:               jal          a1, 8b
12:               jal          s6, 15f
13:               c.j          14f
14:               c.j          0b
15:               c.j          4b
16:               jal          t3, 10b
17:               jal          a1, 11b
18:               jal          s6, 1b
19:               c.addi16sp   sp, -16
                  la           s2, region_1+1149 #start load_store_instr_stream_0
                  lh           s9, -1(s2)
                  sh           s8, -7(s2)
                  lb           sp, -9(s2)
                  la           t4, region_0+837 #start load_store_instr_stream_1
                  lb           a7, -16(s2)
                  lb           t5, -300(t4)
                  lhu          s6, 9(s2)
                  lhu          a2, 13(s2)
                  sw           s4, -473(t4)
                  lbu          a0, 14(s2)
                  lhu          a6, -213(t4)
                  sh           t6, 13(s2)
                  sb           s4, -386(t4)
                  ld           a4, -813(t4) #end load_store_instr_stream_1
                  lbu          s5, 9(s2) #end load_store_instr_stream_0
sub_4_32:         jal          t6, 11f
0:                jal          t6, 3f
1:                c.j          2f
2:                c.j          13f
3:                jal          tp, 9f
4:                jal          t5, 7f
5:                c.j          6f
6:                c.j          10f
7:                c.j          12f
8:                c.j          4b
9:                jal          a3, 8b
10:               jal          sp, 1b
11:               c.j          0b
12:               c.j          5b
13:               divw         sp, sp, a0
                  addi         a5, zero, 2 #init loop 0 counter
                  addi         zero, zero, 0 #init loop 0 limit
sub_4_97_0_t:     lui          s5, 305122
                  addi         a5, a5, -2 #update loop 0 counter
                  c.bnez       a5, sub_4_97_0_t #branch for loop 0
                  lui          t6, 585025
sub_4_44:         jal          t6, 15f
0:                jal          t4, 21f
1:                jal          a6, 26f
2:                jal          a0, 24f
3:                c.j          17f
4:                c.j          12f
5:                jal          t0, 18f
6:                jal          gp, 16f
7:                c.j          6b
8:                c.j          11f
9:                jal          s0, 0b
10:               jal          s9, 2b
11:               jal          s7, 22f
12:               c.j          8b
13:               c.j          10b
14:               c.j          25f
15:               c.j          13b
16:               jal          t0, 23f
17:               jal          s0, 9b
18:               jal          s7, 3b
19:               c.j          7b
20:               c.j          19b
21:               c.j          1b
22:               jal          s0, 14b
23:               jal          t3, 4b
24:               c.j          20b
25:               c.j          5b
26:               slliw        s5, s0, 27
                  la           sp, region_1+907 #start riscv_load_store_hazard_instr_stream_9
                  sb           s7, -53(sp)
                  lh           t3, -53(sp)
                  lb           a1, -53(sp)
                  lb           s10, 236(sp)
                  c.addi       a2, -1
                  lb           gp, 236(sp)
                  lbu          gp, -242(sp)
                  lb           s3, -242(sp)
                  lbu          s9, -242(sp)
                  lwu          s3, 37(sp)
                  lh           t0, -91(sp)
                  c.addiw      s4, 0
                  lbu          a4, -91(sp)
                  divuw        s2, a6, tp
                  lh           a6, -91(sp)
                  sb           zero, 204(sp)
                  lbu          a5, 204(sp)
                  c.srli       a1, 27
                  sb           s8, -78(sp)
                  lbu          s1, -78(sp)
                  lw           s11, -147(sp)
                  sb           s11, -147(sp) #end riscv_load_store_hazard_instr_stream_9
                  la           s11, region_1+561 #start riscv_load_store_rand_instr_stream_6
                  lbu          gp, 42(s11)
                  add          sp, tp, gp
                  c.nop
                  sub          a2, t3, a3
                  lbu          s6, -52(s11)
                  sh           a2, 45(s11)
                  c.ebreak;c.nop;
                  sw           t0, -21(s11)
                  lbu          s9, 2(s11)
                  sb           a4, 25(s11)
                  sd           s11, -33(s11)
                  sb           gp, -42(s11)
                  sb           s0, -50(s11)
                  sb           s8, -36(s11)
                  c.lui        s3, 3
                  sb           s8, -51(s11)
                  sb           a0, 10(s11)
                  lbu          s2, 42(s11)
                  addiw        s5, t1, 561
                  .4byte 0x00100073 # ebreak
                  lb           sp, 28(s11)
                  sub          t4, a5, a6
                  c.addiw      gp, 31
                  remuw        s0, s4, t5
                  sllw         s5, s1, t2
                  lw           s0, -13(s11)
                  lb           t6, -42(s11)
                  lbu          t6, 55(s11)
                  lhu          a2, 17(s11)
                  srai         t4, a2, 21
                  srl          a3, s10, a1
                  lbu          a3, 34(s11)
                  lhu          a7, -35(s11)
                  lhu          s10, 15(s11)
                  lbu          a3, -43(s11)
                  c.addi4spn   a3, sp, 736
                  lb           s7, -41(s11)
                  andi         a1, t2, -758
                  lbu          a7, 37(s11)
                  sw           a0, -45(s11)
                  lbu          s3, 46(s11)
                  lb           s2, -4(s11)
                  sh           t0, -61(s11)
                  c.nop
                  lb           s4, -38(s11)
                  sh           zero, 13(s11) #end riscv_load_store_rand_instr_stream_6
                  c.nop
                  bgeu         sp, s11, 4f
                  c.subw       s1, s0
                  sll          a5, s11, t0
4:                add          t5, s2, gp
                  sraiw        s1, sp, 26
                  fence.i
                  subw         s8, gp, s3
                  bge          a3, sp, 28f
                  c.addw       a0, a0
                  slti         gp, s9, 1988
                  andi         a2, tp, 975
                  c.addi       gp, -1
                  ori          a6, s6, -1178
                  srai         s0, s10, 43
                  addiw        s9, zero, 2045
                  srli         tp, t4, 29
                  or           t6, a3, s3
                  c.srai       s0, 30
                  c.addi       s0, 30
                  sraw         t4, s3, a2
                  xor          t0, a2, tp
                  c.srli       s0, 30
                  c.bnez       a1, 39f
                  mul          a1, ra, t3
                  or           s4, s6, t4
                  .4byte 0x00100073 # ebreak
                  c.nop
28:               c.andi       a0, 30
                  c.xor        s1, a2
                  sltu         s0, a0, a1
                  sltiu        s3, a0, 1484
                  csrrci       s10, 0x340, 28
                  c.andi       a3, 17
                  or           s0, a7, a5
                  csrrs        a2, 0x340, s2
                  fence
                  blt          a1, t3, 50f
                  remu         a4, a1, zero
39:               c.or         a3, a4
                  beq          a1, t6, 60f
                  or           t0, a3, a4
                  c.addi       t4, -1
                  c.mv         tp, t4
                  c.or         s1, s0
                  srai         a3, t2, 44
                  c.addi       s0, 1
                  rem          t3, s4, a1
                  srliw        s2, tp, 16
                  srl          t4, t5, t3
50:               c.slli       gp, 19
                  c.addi       s11, 1
                  csrrsi       s10, 0x340, 0
                  addiw        t4, t6, -467
                  remw         t0, s1, t3
                  csrrwi       s9, 0x340, 27
                  sraiw        t3, s5, 22
                  srl          a0, s10, s9
                  csrrw        s9, 0x340, s10
                  slli         s9, s3, 22
60:               sra          a0, zero, gp
                  srliw        tp, a5, 0
                  slti         a3, a4, 148
                  blt          sp, a7, 65f
                  divuw        a0, zero, tp
65:               addw         s5, s6, s3
                  divuw        s9, gp, gp
                  srl          s6, t0, t5
                  remw         gp, a2, t1
                  auipc        a6, 462405
                  ori          a7, s6, 535
                  xor          s0, a5, t0
                  csrrw        t3, 0x340, s8
                  mul          t0, s1, t6
                  c.addi4spn   a0, sp, 576
                  sra          s11, s7, s5
                  divu         zero, tp, t3
                  or           s10, s0, ra
                  sltu         zero, a7, ra
                  div          s1, s7, t5
                  c.andi       s1, -1
                  bltu         s0, a2, 94f
                  subw         gp, a0, s4
                  c.addw       a0, a3
                  c.subw       s0, a3
                  divuw        s11, a3, tp
                  addiw        s6, s1, 425
                  c.nop
                  ori          t5, tp, -1961
                  c.subw       a3, a3
                  mulhsu       a1, a2, s5
                  ori          t4, gp, -105
                  srliw        s8, zero, 11
                  c.addi       t5, -1
94:               slli         t0, s7, 41
                  rem          s5, a6, s9
                  mulhsu       t6, a2, s9
                  nop
                  sub          t0, a1, s0
                  srai         zero, a7, 2
                  divw         a3, a0, a0
                  sra          tp, s0, t2
                  divw         a2, t0, s2
                  nop
                  slt          s7, s2, a5
                  csrrw        zero, 0x340, s3
                  sltiu        s6, s9, -415
                  srl          a0, t6, t5
                  addiw        a2, t3, 448
                  c.srli       a3, 23
                  addw         a1, a7, a1
                  c.sub        s0, a3
                  c.srai       a2, 7
                  sll          s8, a4, gp
                  sltu         s2, s7, s7
                  c.and        a3, a3
                  sra          gp, a5, ra
                  csrrs        s4, 0x340, s3
                  csrrw        s6, 0x340, s1
                  c.li         a0, -1
                  nop
                  addi         t5, zero, 10 #init loop 0 counter
                  fence
                  mulh         s10, s2, s1
                  addi         t6, zero, 9 #init loop 0 limit
                  add          t3, a0, s5
                  addi         a1, tp, -1083
sub_4_98_0_t:     c.xor        a0, a0
                  slli         s1, s2, 2
                  csrrci       s2, 0x340, 0
                  c.mv         a7, t2
                  csrrs        t0, 0x340, s6
                  c.addi       s4, 6
                  addi         t5, t5, -8 #update loop 0 counter
                  c.addi4spn   a2, sp, 32
                  .4byte 0x00100073 # ebreak
                  c.mv         a2, a2
                  mulw         s11, a1, s9
                  .4byte 0x00100073 # ebreak
                  slt          s9, s4, a6
                  bgeu         t5, t6, sub_4_98_0_t #branch for loop 0
                  or           t0, t3, gp
                  subw         s10, s8, a7
                  andi         s4, s7, 119
                  srai         t0, t0, 54
                  csrrc        s11, 0x340, s4
                  fence
                  add          a5, s8, s10
                  sraw         s4, s9, t3
                  fence.i
                  remw         a4, s1, a7
                  mulw         s11, a3, t6
                  c.beqz       a5, 143f
                  sra          a2, s2, a7
                  beq          a2, t6, 151f
                  slt          s0, zero, s6
                  csrrs        a4, 0x340, t3
                  csrrci       a4, 0x340, 0
                  bltu         t2, zero, 144f
                  c.and        a0, a2
                  csrrc        a5, 0x340, a7
                  xor          s1, s10, a3
                  blt          a3, t2, 158f
                  c.li         s5, 29
143:              c.addw       a5, a1
144:              bge          a3, sp, 160f
                  c.ebreak;c.nop;
                  mulh         a4, a1, s5
                  csrrwi       s9, 0x340, 28
                  sraw         t3, s10, a0
                  fence
                  c.addiw      s10, -1
151:              c.xor        a0, a3
                  fence.i
                  lui          s10, 622484
                  c.sub        a3, a0
                  c.and        a1, a0
                  bgeu         zero, gp, 163f
                  c.beqz       s1, 171f
158:              sraw         s0, t2, t3
                  blt          a1, a2, 165f
160:              fence
                  divu         s3, t4, tp
                  slliw        gp, tp, 3
163:              bne          a4, t4, 172f
                  addw         s1, t3, a5
165:              c.beqz       a2, 181f
                  addi         tp, s0, -236
                  srliw        s0, s9, 7
                  sub          a5, t5, zero
                  addiw        s4, s11, 277
                  c.nop
171:              sraiw        t5, s6, 8
172:              c.and        a1, s0
                  mulh         s7, a4, a5
                  sltu         s11, t0, a4
                  csrrs        a1, 0x340, s4
                  remu         sp, s10, t2
                  c.ebreak;c.nop;
                  andi         t0, s8, -1149
                  add          tp, a6, zero
                  sub          s10, s9, a1
181:              divw         a4, a3, s7
                  la           sp, region_1+569 #start riscv_hazard_instr_stream_20
                  slt          tp, a0, a3
                  sb           a2, -6(sp)
                  lhu          a3, -3(sp)
                  sw           tp, -5(sp)
                  sw           s0, -9(sp)
                  lb           s0, 16(sp)
                  lbu          a2, -8(sp)
                  mulhsu       s0, a0, a0
                  lh           a3, 11(sp)
                  sh           a2, 13(sp)
                  mul          t0, tp, a0
                  c.addiw      s0, -1
                  lb           tp, 6(sp)
                  lb           a2, 8(sp)
                  remuw        tp, a0, a3
                  lhu          t0, -7(sp)
                  sb           a0, -14(sp)
                  sb           a0, 10(sp)
                  c.slli       tp, 3
                  lb           a3, -3(sp)
                  lh           a0, -3(sp)
                  sb           tp, 3(sp)
                  lb           a3, 2(sp)
                  fence.i
                  lbu          a3, -9(sp)
                  sh           a3, 11(sp)
                  c.addi       a2, 12
                  lh           a2, 3(sp)
                  sb           s0, -1(sp)
                  divuw        t0, tp, s0
                  srl          t0, s0, s0
                  sb           a3, -14(sp)
                  sb           tp, 6(sp)
                  lh           t0, 15(sp)
                  sw           s0, -1(sp) #end riscv_hazard_instr_stream_20
                  bgeu         a3, gp, 200f
                  remuw        t6, s10, ra
                  xori         s2, s3, 1804
                  c.nop
                  slliw        a0, s7, 28
                  ori          a4, a3, -64
                  auipc        s6, 627297
                  lui          t6, 16961
                  c.addi16sp   sp, 416
                  fence
                  c.sub        a3, s0
                  rem          zero, a6, s6
                  sltu         a1, t0, s7
                  remu         t4, t3, a7
                  sltiu        a6, s11, 623
                  xori         s10, s7, -53
                  subw         t0, s9, tp
                  andi         s6, a4, -300
200:              c.subw       a5, a0
                  add          s11, s8, t3
                  divuw        s11, ra, s0
                  csrrwi       a2, 0x340, 5
                  srliw        gp, a5, 24
                  c.or         a4, a5
                  slt          a4, a1, s1
                  beq          s0, s5, 218f
                  c.mv         s3, t4
                  divu         s3, zero, gp
                  slli         t3, s11, 39
                  mulw         s5, s10, a0
                  sub          s2, s5, s1
                  remw         a0, t1, s4
                  divw         sp, s6, a3
                  csrrs        t4, 0x340, a3
                  c.bnez       s0, 227f
                  fence.i
218:              slli         gp, t4, 17
                  mulhsu       s8, s3, s9
                  sraw         a2, s1, a2
                  remu         a5, t2, t5
                  andi         t4, s3, -1365
                  c.lui        s4, 3
                  slt          s6, s7, t1
                  xori         a0, a3, -1392
                  slt          t6, a5, s11
227:              mulw         a3, gp, s0
                  c.srli       a4, 2
                  addiw        gp, ra, -1276
                  xor          s3, a3, t6
                  c.xor        a1, a1
                  mulhsu       a3, t3, a0
                  c.addiw      t3, 3
                  sra          s9, s9, t0
                  addiw        zero, ra, -988
                  sltu         s6, a2, a1
                  csrrwi       s9, 0x340, 10
                  sltu         t5, t0, s8
                  c.ebreak;c.nop;
                  c.add        s1, s11
                  remu         s4, zero, s5
                  addi         a7, s3, 995
                  srl          a6, t2, ra
                  c.li         tp, -1
                  fence.i
                  sltiu        a4, a7, -1779
                  c.li         t6, 8
                  remu         t0, a4, a2
                  c.addi16sp   sp, 448
                  bgeu         a0, s7, 270f
                  divuw        t3, s3, a0
                  bge          s2, s8, 261f
                  bltu         s3, s6, 257f
                  mulh         t4, s7, t6
                  sraw         s2, gp, t5
                  c.add        s8, s5
257:              c.addi       t0, -1
                  srlw         zero, t6, s3
                  c.addi       a3, 9
                  xor          s5, s2, a0
261:              xor          t3, a1, t0
                  bne          t6, t5, 263f
263:              c.slli       gp, 30
                  bgeu         s8, ra, 268f
                  csrrwi       s5, 0x340, 16
                  c.mv         a5, tp
                  xor          t4, s10, sp
268:              add          t4, gp, s6
                  c.mv         a4, a3
270:              srl          a0, a3, s9
                  subw         s7, a2, s5
                  sraiw        s5, s1, 27
                  sll          s10, a6, t2
                  srlw         s10, s6, t4
                  sll          tp, a2, t2
                  c.or         a4, a5
                  addi         zero, ra, -1635
                  sltiu        t6, a1, 1586
                  subw         s6, s7, t6
                  blt          t4, s3, 293f
                  c.bnez       a1, 293f
                  csrrwi       s5, 0x340, 3
                  ori          s2, s9, -1874
                  mulw         t0, s11, t2
                  slt          a3, t4, t3
                  c.nop
                  addw         s5, gp, a4
                  ori          s3, s0, -1561
                  .4byte 0x00100073 # ebreak
                  mulhsu       s9, s11, s9
                  divw         s8, tp, a4
                  c.addw       s0, a3
293:              rem          a5, s4, t3
                  slti         s3, t6, -1754
                  sll          s5, s4, s0
                  mul          t5, a6, s4
                  srli         sp, s1, 4
                  slti         tp, tp, -1296
                  nop
                  c.andi       s0, 12
                  rem          a4, s10, a5
                  fence
                  c.lui        a3, 10
                  c.slli       s7, 14
                  remw         tp, t0, s10
                  bltu         s4, a4, 311f
                  c.srli       a2, 17
                  bltu         t6, s3, 314f
                  c.sub        a1, s0
                  c.bnez       a0, 313f
311:              addi         a1, a3, 1230
                  sub          s4, s0, a0
313:              c.li         tp, 28
314:              mulhsu       s7, ra, sp
                  c.addi16sp   sp, -16
                  c.addi       a3, 22
                  c.beqz       a3, 326f
                  bne          t6, s1, 334f
                  remw         gp, s11, tp
                  div          gp, a7, t2
                  addiw        t6, s0, -196
                  sllw         a4, s3, s9
                  remuw        t6, s5, s1
                  c.lui        s1, 27
                  addw         a6, t1, a0
326:              mulw         sp, tp, s10
                  bgeu         s9, s3, 336f
                  divuw        a4, s3, t0
                  and          sp, a0, t4
                  srai         t0, a5, 51
                  ori          s0, s11, 137
                  lui          a1, 516001
                  c.addi16sp   sp, -16
334:              c.sub        a0, a1
                  sltiu        a4, s7, 808
336:              c.addi4spn   a4, sp, 800
                  csrrw        a0, 0x340, s1
                  blt          s2, s8, 355f
                  sra          a5, t3, s5
                  sub          zero, zero, s10
                  srliw        sp, a4, 6
                  sraiw        s1, s4, 10
                  c.li         s8, 30
                  c.li         s2, -1
                  srli         a6, t2, 39
                  rem          t5, s10, s6
                  sll          s11, s2, a7
                  csrrsi       tp, 0x340, 0
                  add          t0, a4, a5
                  sraw         t3, t3, a5
                  sra          gp, s7, a0
                  csrrc        tp, 0x340, s1
                  c.ebreak;c.nop;
                  c.xor        a2, a4
355:              sllw         zero, ra, s7
                  fence
                  c.subw       a3, a4
                  addi         s9, zero, 3 #init loop 1 counter
                  addi         s11, t1, -1774
                  srai         s4, tp, 24
                  addi         a3, zero, -6 #init loop 1 limit
sub_4_110_1_t:    mulw         s11, a7, s3
                  addi         s9, s9, -10 #update loop 1 counter
                  srai         t5, a4, 54
                  addi         a4, zero, -10 #init loop 0 counter
                  lui          s4, 443378
                  addi         a2, zero, 7 #init loop 0 limit
                  subw         t5, t6, s8
sub_4_110_0_t:    c.addi4spn   s0, sp, 672
                  rem          s11, a7, t1
                  addi         a4, a4, 10 #update loop 0 counter
                  c.ebreak;c.nop;
                  bltu         a4, a2, sub_4_110_0_t #branch for loop 0
                  c.addiw      a7, -1
                  c.srai       s1, 14
                  sltiu        zero, s2, -876
                  srlw         a1, s10, t4
                  bge          s9, a3, sub_4_110_1_t #branch for loop 1
                  div          s2, s4, s11
                  c.xor        a1, a3
                  sllw         s9, s0, s0
                  csrrw        a4, 0x340, tp
                  c.addiw      s2, 21
                  mul          t6, t5, a4
                  sraiw        gp, t2, 18
                  andi         s8, s0, 466
                  or           s0, t5, a3
                  divuw        a1, s0, s8
                  slt          t4, s10, s7
                  csrrs        sp, 0x340, s3
                  csrrsi       a1, 0x340, 27
                  .4byte 0x00100073 # ebreak
                  srli         s1, a0, 29
                  add          t5, s0, s5
                  beq          a6, t3, 374f
374:              rem          tp, s9, s0
                  c.lui        s8, 1
                  remu         s11, tp, t5
                  mulhu        a1, s5, t2
                  nop
                  c.and        a2, a5
                  nop
                  c.xor        a5, a1
                  c.srai       s1, 31
                  c.beqz       a1, 403f
                  c.nop
                  addi         tp, s4, -1747
                  remuw        a0, s2, s2
                  slli         s1, a7, 40
                  c.sub        a1, a1
                  addw         sp, t0, t0
                  divw         s10, sp, gp
                  bne          a5, s6, 403f
                  c.lui        s10, 26
                  subw         a6, s11, s5
                  csrrc        a0, 0x340, a7
                  bge          a4, s8, 402f
                  c.bnez       a0, 402f
                  c.add        s5, s6
                  divu         s1, a1, s10
                  c.lui        gp, 2
                  c.addw       a5, a0
                  mulw         t5, s3, t3
402:              srl          s9, s0, a1
403:              c.srai       s1, 21
                  ori          s6, a3, 163
                  or           s1, s8, s8
                  srliw        a3, t4, 6
                  divu         t3, a5, s3
                  divu         t5, s9, s6
                  divw         s11, t0, t3
                  c.subw       a3, a5
                  and          a2, a2, t0
                  c.xor        s1, a3
                  .4byte 0x00100073 # ebreak
                  xor          t0, s5, s10
                  slli         a6, s7, 54
                  csrrci       a7, 0x340, 28
                  remw         s1, a7, s0
                  subw         t4, t0, a0
                  andi         t0, s10, -221
                  fence.i
                  srai         s4, ra, 40
                  c.ebreak;c.nop;
                  c.xor        a4, s0
                  andi         a0, t4, -573
                  bgeu         a4, t0, 437f
                  c.bnez       a0, 440f
                  srl          s0, s3, t1
                  or           s5, tp, gp
                  slli         s6, a3, 44
                  slti         a4, a5, -864
                  csrrwi       t0, 0x340, 4
                  srai         t6, s3, 6
                  c.beqz       a0, 437f
                  slli         s3, t4, 19
                  bne          a1, a1, 455f
                  srai         s3, sp, 57
437:              remw         zero, zero, a6
                  c.or         a5, a4
                  addiw        a0, s7, -1696
440:              ori          t0, a7, -1053
                  subw         a6, s5, s8
                  c.srli       s0, 7
                  c.add        s5, s11
                  remu         s5, s8, ra
                  remu         s6, zero, a0
                  bne          zero, t0, 452f
                  srlw         s2, tp, s1
                  rem          s8, s5, s6
                  bgeu         sp, sp, 462f
                  c.bnez       a2, 466f
                  fence
452:              c.ebreak;c.nop;
                  c.li         a1, -1
                  divuw        s2, ra, a7
455:              c.srai       a3, 25
                  addw         a6, s4, t4
                  sltiu        a6, t4, 147
                  divu         tp, t1, s6
                  andi         s1, t3, 149
                  auipc        s1, 968039
                  c.li         s7, 1
462:              add          s0, a5, t0
                  sra          a3, t1, sp
                  c.lui        a6, 1
                  c.mv         s4, ra
466:              blt          s5, t4, 484f
                  auipc        s2, 998826
                  remu         a6, t6, a7
                  c.slli       t6, 26
                  lui          s2, 891782
                  remuw        a1, t2, t4
                  c.sub        s0, a4
                  c.addw       a0, s0
                  c.srai       s1, 4
                  nop
                  auipc        s10, 701798
                  bge          a1, s3, 495f
                  remuw        s5, s8, s0
                  rem          s3, t0, a2
                  slt          t5, s10, a6
                  c.xor        a0, s0
                  c.addi4spn   a2, sp, 704
                  ori          a1, a6, -1946
484:              sra          t6, a4, t4
                  slti         t5, a3, 2000
                  c.bnez       a3, 490f
                  slt          a0, a0, a1
                  csrrc        a0, 0x340, tp
                  rem          a0, s6, s1
490:              add          t0, gp, t5
                  remu         t6, s2, a5
                  sltiu        t4, s4, -1608
                  slli         a5, s0, 53
                  c.addi4spn   a5, sp, 304
495:              mul          sp, a6, s0
                  c.and        a2, a5
                  remuw        sp, t5, s7
                  c.addw       a2, a2
                  nop
                  csrrs        gp, 0x340, ra
                  sll          a6, ra, t6
                  ori          t5, t1, -833
                  c.addi4spn   a0, sp, 176
                  .4byte 0x00100073 # ebreak
                  ori          s11, t4, -1949
                  c.add        t4, s4
                  srli         t0, s11, 58
                  srli         tp, sp, 46
                  remuw        sp, ra, t2
                  divu         sp, s11, s10
                  xori         a5, s7, -1444
                  bne          gp, a2, 514f
                  srl          a2, s8, s9
514:              mulw         a4, t3, s2
                  sub          s5, t4, gp
                  c.lui        a3, 13
                  nop
                  c.lui        tp, 7
                  c.and        s1, a5
                  mulhu        s8, t3, s8
                  srai         s11, a2, 47
                  and          s0, s4, a7
                  divuw        s8, t3, t4
                  addiw        a1, s6, 1687
                  divu         t5, a3, s1
                  addi         s7, s2, -1052
                  sraw         s2, a2, s2
                  c.addi4spn   a1, sp, 928
                  beq          s11, a5, 542f
                  divuw        sp, s0, t4
                  srlw         sp, t4, tp
                  sra          gp, a0, zero
                  bgeu         a0, s2, 544f
                  rem          sp, s8, zero
                  addiw        a2, s1, 530
                  sllw         s7, s5, t4
                  c.add        a3, t4
                  div          a6, t3, t4
                  ori          a1, a5, 1530
                  divuw        t4, s7, a7
                  c.lui        gp, 18
542:              subw         a0, s3, s0
                  c.beqz       s1, 546f
544:              c.or         a3, a4
                  c.addi4spn   a2, sp, 560
546:              bne          s10, t3, 559f
                  subw         a3, a0, a5
                  divu         s5, ra, a3
                  c.addw       s1, a2
                  mulhsu       s7, ra, a6
                  rem          t4, s3, t3
                  mulhsu       t5, a5, a6
                  fence.i
                  sltu         t6, a4, s3
                  slti         a5, zero, 1090
                  slt          a4, gp, s11
                  addiw        t3, t2, -435
                  csrrwi       t3, 0x340, 16
559:              xor          s7, gp, s6
                  c.srli       a0, 15
                  c.slli       t6, 20
                  slti         a6, a1, 769
                  sub          a3, a0, a1
                  csrrc        t6, 0x340, s0
                  c.srli       s1, 1
                  csrrci       t5, 0x340, 11
                  c.slli       a1, 14
                  remw         s10, s3, s11
                  bgeu         a4, zero, 572f
                  lui          t5, 933850
                  divuw        t6, a5, t4
572:              bltu         a5, a0, 583f
                  blt          s6, t0, 578f
                  slti         t6, t0, 193
                  sraiw        a5, s7, 8
                  nop
                  c.bnez       a2, 597f
578:              mulhsu       t3, t0, t5
                  sraiw        s5, t6, 28
                  rem          gp, a3, s1
                  mulhu        a5, a1, s0
                  srli         t3, a1, 44
583:              csrrwi       s10, 0x340, 3
                  remuw        t3, a2, ra
                  c.add        s5, s4
                  remuw        t3, sp, tp
                  .4byte 0x00100073 # ebreak
                  c.li         s10, 3
                  sra          a0, s5, t5
                  c.sub        a2, a0
                  mulh         a2, a4, a0
                  slli         t4, a6, 46
                  ori          s0, a2, -1909
                  c.subw       a2, a0
                  bgeu         a0, t3, 602f
                  c.andi       a0, 22
597:              divuw        t3, s7, s10
                  remuw        s7, s7, ra
                  bge          zero, a3, 615f
                  sltu         s2, zero, s4
                  srlw         a7, t4, t5
602:              c.add        t5, a7
                  blt          s10, tp, 615f
                  csrrc        a0, 0x340, t6
                  c.addi16sp   sp, -16
                  sraw         t3, a1, sp
                  c.slli       a1, 16
                  csrrwi       a7, 0x340, 14
                  c.subw       s0, a4
                  slti         s8, gp, 879
                  sraw         s9, s0, a4
                  mulh         a2, sp, t0
                  c.addiw      s1, 18
                  slliw        s8, a5, 20
615:              c.addi4spn   s0, sp, 960
                  csrrw        gp, 0x340, s7
                  srliw        tp, s2, 26
                  remuw        a7, s8, a7
                  subw         s10, s3, s10
                  csrrci       t4, 0x340, 30
                  andi         s1, a7, 1702
                  mulhu        t0, t5, ra
                  mulhsu       a7, s0, s11
                  c.beqz       a0, 625f
625:              mulhsu       t6, t4, s3
                  srliw        tp, t3, 25
                  c.sub        a2, a5
                  c.ebreak;c.nop;
                  c.srai       a3, 6
                  ori          a1, a4, 884
                  c.mv         a7, ra
                  c.bnez       a2, 652f
                  remuw        s5, s8, s1
                  c.add        s10, t5
                  remuw        t4, s0, a4
                  bne          sp, ra, 641f
                  srl          a3, s2, tp
                  sltu         a4, a0, t5
                  divuw        t4, t3, a5
                  sltiu        s6, s6, -82
641:              mulh         s3, a3, s8
                  nop
                  addiw        a0, s10, -1029
                  c.addi16sp   sp, 320
                  csrrsi       t0, 0x340, 24
                  blt          s9, s11, 666f
                  sltu         s2, a6, zero
                  slliw        a0, sp, 5
                  c.lui        t0, 8
                  add          s7, t5, s1
                  sllw         s4, s11, s7
652:              nop
                  mulhsu       a4, gp, s5
                  csrrs        s11, 0x340, a4
                  remw         a2, s7, t5
                  or           s5, t1, t1
                  sltu         t6, t6, t1
                  c.andi       a3, -1
                  beq          s8, t0, 675f
                  andi         sp, gp, 709
                  addw         t5, t3, a7
                  c.srli       s0, 27
                  c.bnez       a5, 683f
                  csrrci       s10, 0x340, 5
                  c.sub        s1, a4
666:              divuw        tp, s7, t1
                  fence
                  divuw        a6, gp, s9
                  and          s6, gp, t0
                  add          t6, a5, zero
                  sll          t0, a7, t5
                  add          t4, s4, sp
                  beq          tp, s9, 682f
                  c.addi       a2, -1
675:              mul          t3, t3, a4
                  c.beqz       a2, 689f
                  c.sub        a4, a0
                  slliw        s1, a2, 18
                  remuw        s1, s2, s2
                  csrrc        a3, 0x340, a1
                  beq          t6, s6, 685f
682:              and          sp, t3, s7
683:              c.ebreak;c.nop;
                  c.subw       s1, a3
685:              c.mv         gp, a7
                  la           s1, region_1+1701 #start load_store_instr_stream_1
                  la           a5, region_0+117 #start load_store_instr_stream_0
                  lb           t6, -6(s1)
                  lb           a2, 1485(a5)
                  lb           a6, -2(s1)
                  lbu          a2, 1320(a5)
                  lb           a6, 9(s1)
                  sb           gp, 2(s1)
                  lh           s3, -11(s1)
                  lbu          a6, 1521(a5)
                  lhu          s8, -3(s1)
                  sd           s7, 699(a5)
                  sh           a0, -7(s1)
                  lbu          a0, 12(s1)
                  lbu          t4, 773(a5)
                  sd           t1, 11(s1)
                  lb           s3, -12(s1) #end load_store_instr_stream_1
                  lb           s10, 1010(a5) #end load_store_instr_stream_0
                  bge          s1, s0, 702f
                  slliw        a0, tp, 26
                  csrrs        s3, 0x340, t3
689:              srlw         s2, t3, s4
                  addw         s6, a2, a0
                  remw         t6, sp, s5
                  bgeu         s8, s11, 698f
                  c.addi16sp   sp, 240
                  c.mv         t6, s6
                  csrrw        s4, 0x340, t3
                  sltu         s10, s2, a3
                  remu         gp, t6, tp
698:              ori          s4, zero, 973
                  divu         a7, a7, s2
                  c.andi       a3, -1
                  slti         t5, s11, 1780
702:              c.addiw      s5, -1
                  lui          s10, 617044
                  c.nop
                  sraiw        a7, zero, 6
                  srl          s2, a0, tp
                  c.addw       s1, a0
                  c.beqz       s1, 726f
                  c.addw       a5, a5
                  sltu         s10, s1, t1
                  srl          tp, s8, a6
                  addi         s0, s4, -1997
                  c.ebreak;c.nop;
                  and          s10, a4, a6
                  c.li         a1, 11
                  c.addi4spn   a1, sp, 928
                  lui          s9, 367517
                  sub          a5, s2, s11
                  addi         t3, a4, 676
                  srli         a1, s10, 14
                  csrrwi       t3, 0x340, 10
                  c.addi       a1, -1
                  mul          t6, s1, s4
                  divuw        a7, t1, a1
                  c.andi       a1, 16
726:              mulhsu       gp, a0, t3
                  c.lui        s3, 4
                  mulhu        s6, a4, a1
                  lui          s1, 847558
                  csrrwi       a3, 0x340, 8
                  c.slli       a0, 29
                  srl          s2, a4, tp
                  fence
                  bgeu         s6, t6, 740f
                  add          s0, s3, gp
                  csrrci       zero, 0x340, 0
                  c.addiw      a3, -1
                  c.subw       a3, a0
                  nop
740:              c.li         t4, 17
                  blt          a1, s3, 744f
                  csrrc        t6, 0x340, t0
                  c.srai       a0, 27
744:              sll          s9, s5, s8
                  andi         s4, t0, 1213
                  srliw        t5, s10, 24
                  mulhsu       a4, a6, sp
                  .4byte 0x00100073 # ebreak
                  sll          a2, s5, t5
                  c.srli       a5, 19
                  xori         s9, s8, -525
                  fence
                  c.srai       a3, 15
                  c.addi16sp   sp, 176
                  beq          s1, a5, 757f
                  slli         s0, zero, 63
757:              beq          a6, a0, 761f
                  c.addw       a5, a5
                  and          t4, a2, s2
                  c.or         a3, s1
761:              xor          t6, t5, tp
                  csrrs        a1, 0x340, s1
                  sraw         s4, gp, t3
                  csrrci       s4, 0x340, 0
                  csrrci       a3, 0x340, 6
                  mulw         s9, s0, s11
                  csrrc        t4, 0x340, a4
                  c.bnez       a3, 775f
                  mul          s8, gp, a0
                  c.addi16sp   sp, -16
                  csrrsi       s7, 0x340, 0
                  bgeu         t4, a2, 789f
                  remw         s0, t5, t3
                  c.nop
775:              slt          a6, s1, s11
                  csrrci       s2, 0x340, 2
                  srl          s9, s9, s11
                  c.andi       a1, -1
                  bne          t1, t3, 788f
                  mulhsu       zero, s1, zero
                  c.addi       s6, -1
                  c.addi16sp   sp, -16
                  remuw        a1, zero, s7
                  slti         t4, t4, -1885
                  sltiu        zero, t2, 558
                  c.srai       s0, 13
                  div          s8, s10, a7
788:              csrrwi       s3, 0x340, 15
789:              remw         a4, t3, ra
                  srlw         s9, t3, s11
                  beq          t5, s2, 794f
                  c.xor        a2, a0
                  addiw        a6, s7, -1936
794:              c.add        a4, a6
                  sllw         s4, a1, zero
                  sub          zero, s0, sp
                  c.li         a3, 31
                  c.slli       s6, 4
                  addw         a7, gp, a0
                  sltiu        tp, a7, 325
                  bgeu         s8, zero, 813f
                  bgeu         s2, a2, 813f
                  c.bnez       s0, 816f
                  srliw        a5, t4, 18
                  add          s4, a6, t6
                  sltu         s11, t0, s0
                  c.addi4spn   s1, sp, 336
                  bltu         a5, a5, 819f
                  divw         s5, a3, s10
                  bltu         s11, t2, 823f
                  c.addi4spn   a0, sp, 944
                  csrrsi       s2, 0x340, 0
813:              fence.i
                  c.andi       a0, -1
                  c.subw       a2, a5
816:              slt          tp, a5, a2
                  csrrw        t3, 0x340, a1
                  fence.i
819:              csrrsi       s2, 0x340, 0
                  srliw        t0, a1, 10
                  srliw        t4, a4, 24
                  sub          a4, t5, t1
823:              rem          a0, t6, a6
                  div          s7, s4, s4
                  srl          t3, s10, s8
                  rem          s4, ra, a4
                  add          tp, a0, s8
                  xor          s11, s10, a3
                  div          a6, s0, s6
                  srli         t5, t4, 2
                  sllw         sp, a0, s6
                  sll          s9, t2, t0
                  mulhsu       tp, t3, t1
                  mulhsu       s10, tp, s4
                  divu         a6, s0, t4
                  mulh         t5, s4, s4
                  div          t5, t0, gp
                  .4byte 0x00100073 # ebreak
                  c.addi4spn   a4, sp, 816
                  la           s7, region_1+234 #start load_store_instr_stream_2
                  la           s2, region_1+346 #start load_store_instr_stream_1
                  la           s5, region_1+921 #start load_store_instr_stream_0
                  lw           a5, 798(s7)
                  lb           s4, -14(s5)
                  sb           s1, 1324(s7)
                  sb           s10, 1042(s2)
                  lb           zero, 507(s7)
                  sh           s8, 221(s5)
                  lbu          a2, 1048(s7)
                  sb           s1, 819(s2)
                  lbu          s8, 1744(s7)
                  lb           gp, -68(s5)
                  sb           s0, 941(s7)
                  sw           t6, 806(s2)
                  lb           tp, 1211(s2)
                  lbu          a5, 20(s5)
                  sd           ra, 222(s7) #end load_store_instr_stream_2
                  lh           sp, -75(s5)
                  lh           zero, 300(s2) #end load_store_instr_stream_1
                  lbu          t0, 216(s5) #end load_store_instr_stream_0
                  sllw         t5, s10, t5
                  mulw         s2, a5, s5
                  sraiw        zero, s11, 29
                  srl          s6, a7, a5
                  divw         s9, s5, t3
                  srli         s4, tp, 33
                  sra          t0, t6, a4
                  and          s8, sp, tp
                  sll          s6, a4, s4
                  c.li         gp, 1
                  c.xor        s0, a2
                  mulhsu       a7, a1, t0
                  c.or         a4, a4
                  bge          s4, tp, 869f
                  divw         s11, a6, t4
                  addiw        a1, s7, -706
                  c.addi16sp   sp, 320
                  c.beqz       s1, 864f
                  c.sub        s1, a1
                  c.addi16sp   sp, -16
                  c.li         t3, 15
                  divw         a6, a0, a2
                  c.addi4spn   a5, sp, 368
                  blt          s11, a7, 877f
864:              mulw         s5, t6, s3
                  srl          tp, a1, a4
                  sltiu        s5, s0, -621
                  c.addi16sp   sp, -16
                  c.andi       a5, 16
869:              slli         s11, s9, 3
                  remw         a3, s10, s7
                  divuw        s1, t4, t2
                  divw         sp, ra, t4
                  c.addi       sp, 21
                  c.sub        a5, s0
                  bne          gp, a6, 893f
                  c.lui        a0, 1
877:              slli         a5, a0, 58
                  ori          a3, s7, 895
                  remuw        s8, gp, t1
                  csrrwi       s3, 0x340, 11
                  divuw        s0, s6, sp
                  bge          s9, s1, 889f
                  slt          t5, tp, gp
                  mul          s0, a2, a4
                  srai         s10, t2, 10
                  c.add        a5, a4
                  bge          a1, s8, 907f
                  c.addi       t6, -1
889:              fence.i
                  rem          a6, s1, s5
                  bne          t4, a3, 897f
                  slli         t0, t1, 39
893:              fence.i
                  addi         a6, s0, -949
                  nop
                  sllw         a5, s1, a4
897:              c.addiw      s2, 7
                  sraw         t5, s8, t6
                  bgeu         s0, t4, 906f
                  c.bnez       a2, 904f
                  sraiw        s10, ra, 4
                  csrrw        s5, 0x340, a2
                  remuw        a4, a4, zero
904:              beq          a4, s2, 909f
                  c.xor        a1, a3
906:              c.lui        gp, 11
907:              divw         s0, t6, a6
                  div          s3, s3, s7
909:              sllw         s1, t4, a0
                  c.or         a4, a2
                  slliw        s9, s1, 19
                  c.nop
                  xori         a1, sp, -1641
                  csrrc        s3, 0x340, s5
                  csrrw        a4, 0x340, s4
                  beq          s0, t1, 927f
                  c.beqz       a3, 937f
                  ori          s3, t2, 53
                  srli         t3, t5, 14
                  lui          a3, 130066
                  divu         gp, a4, s0
                  sllw         s6, tp, s7
                  c.and        s0, a2
                  fence.i
                  fence
                  c.or         s1, a1
927:              divu         a2, t3, s9
                  c.bnez       a0, 946f
                  sll          a0, a5, s4
                  c.addiw      s5, 20
                  bge          a3, s9, 940f
                  sltu         s9, a6, s9
                  mul          a3, a4, a2
                  sltu         s11, s10, gp
                  c.nop
                  slliw        zero, t6, 5
937:              srl          a5, t5, s0
                  xor          t0, t0, s6
                  blt          sp, t6, 951f
940:              c.addi16sp   sp, -16
                  sll          s4, s3, s9
                  csrrc        t0, 0x340, a4
                  remw         a1, a7, zero
                  c.addiw      s4, -1
                  mul          a2, zero, s9
946:              c.andi       a0, 2
                  c.slli       s1, 20
                  c.xor        s0, s1
                  c.nop
                  c.and        s0, s0
951:              c.addi4spn   a4, sp, 32
                  remw         t4, t5, t5
                  c.bnez       a0, 973f
                  subw         tp, s8, s5
                  xor          s6, t4, zero
                  divu         zero, zero, s1
                  lui          t4, 959479
                  slt          t4, s9, s7
                  addi         a1, gp, -1949
                  sra          s6, a7, t5
                  srlw         s1, a6, a6
                  div          zero, t4, a1
                  csrrs        s10, 0x340, ra
                  div          a2, a3, t5
                  remu         a3, t6, s1
                  slt          t5, t5, sp
                  fence.i
                  c.slli       t0, 14
                  add          s1, tp, s10
                  sltiu        s3, ra, 506
                  sraiw        a6, s8, 15
                  c.addi16sp   sp, 272
973:              c.addiw      t6, 21
                  addiw        a5, t0, 565
                  slliw        s1, s2, 17
                  div          s11, t2, t1
                  csrrci       a7, 0x340, 4
                  c.and        s1, a3
                  fence
                  mulh         s11, s0, s8
                  blt          s11, sp, 997f
                  mulh         s11, s2, a7
                  .4byte 0x00100073 # ebreak
                  sub          a7, t3, s5
                  c.beqz       a0, 994f
                  c.subw       a3, a1
                  fence.i
                  sltiu        tp, s4, 1453
                  divuw        a3, t5, s11
                  c.bnez       a1, 993f
                  srlw         zero, s2, tp
                  srliw        s0, a0, 31
993:              sraiw        a6, a3, 21
994:              addw         gp, s2, s0
                  srlw         zero, s5, a6
                  c.li         s10, 26
997:              csrrw        a6, 0x340, ra
                  mulw         s3, gp, t6
                  addi         s11, a5, -558
                  lui          gp, 228126
                  addi         s6, s6, 1083
                  bltu         a1, s3, 1013f
                  addw         s9, s7, s4
                  la           a3, region_0+1622 #start load_store_instr_stream_4
                  lbu          tp, 114(a3)
                  la           s6, region_0+150 #start load_store_instr_stream_1
                  lbu          tp, -897(a3)
                  la           gp, region_0+1536 #start load_store_instr_stream_2
                  sh           s1, 186(a3)
                  la           a6, region_0+260 #start load_store_instr_stream_3
                  lb           s10, -8(gp)
                  lb           s11, 0(a6)
                  la           s5, region_0+1064 #start load_store_instr_stream_0
                  lbu          a4, -9(s6)
                  lb           a2, 9(gp)
                  sb           s9, -15(s6)
                  lh           s4, -64(a6)
                  lh           s9, 50(a6)
                  lhu          s2, -52(s5)
                  lh           s8, 28(s6)
                  lb           s10, 15(s6)
                  lhu          a4, -16(gp)
                  lh           t3, -1162(a3)
                  lb           s9, 57(s5)
                  sb           a7, -1554(a3)
                  lbu          a5, -11(s6)
                  lb           a5, -36(s6)
                  lbu          s3, -15(gp)
                  sb           s2, 51(s6)
                  sb           t2, 29(s5)
                  lh           a1, -524(a3)
                  lb           s4, -45(s6)
                  sb           gp, 57(s5)
                  lbu          tp, -56(s6)
                  sb           t6, -13(gp)
                  lw           s2, 16(gp) #end load_store_instr_stream_2
                  lbu          a5, -277(a3)
                  lhu          t3, -812(a3)
                  sw           t4, -16(a6)
                  lbu          s10, -51(s5)
                  lbu          t5, -7(a6)
                  lh           t5, -662(a3)
                  lw           t6, 10(s6) #end load_store_instr_stream_1
                  lbu          a5, 137(a3) #end load_store_instr_stream_4
                  lb           s11, 8(a6) #end load_store_instr_stream_3
                  lbu          tp, 61(s5) #end load_store_instr_stream_0
                  csrrci       a7, 0x340, 13
                  mulhu        tp, a6, a5
                  c.bnez       s0, 1018f
                  lui          a3, 229132
                  slti         s11, t5, 1545
                  c.mv         a3, s7
                  c.addw       a3, s1
                  divuw        s1, s11, s1
                  fence
1013:             slli         t3, a0, 43
                  remw         s1, t1, t6
                  sraiw        a4, s3, 16
                  c.addi16sp   sp, -16
                  sra          a6, t4, s10
1018:             sub          s3, a2, a0
                  .4byte 0x00100073 # ebreak
                  csrrwi       gp, 0x340, 21
                  c.mv         s10, s2
                  srai         a6, t2, 43
                  fence
                  mulhu        t4, t0, s8
                  slt          a6, s0, s8
                  slti         t5, t3, -731
                  c.andi       a3, 23
                  slt          s10, s10, t1
                  mulhsu       t0, s5, a6
                  csrrc        s5, 0x340, a4
                  remuw        a3, s2, sp
                  sltiu        a1, a1, 1818
                  c.xor        a2, a0
                  auipc        t3, 896516
                  addiw        s10, t1, 1318
                  divu         a5, a0, a2
                  auipc        t3, 399866
                  c.srli       a0, 22
                  sraw         s4, s2, sp
                  remuw        t3, zero, t6
                  slti         s0, s3, -726
                  srlw         sp, a3, s0
                  c.addw       s1, a3
                  csrrwi       s10, 0x340, 5
                  c.lui        a6, 14
                  c.srli       s1, 18
                  beq          t5, s4, 1063f
                  xor          s11, ra, s6
                  sraiw        s3, s3, 16
                  sllw         a3, a5, s8
                  ori          a1, s5, 1402
                  c.add        t5, a2
                  auipc        s1, 486358
                  srlw         s11, t2, s2
                  c.ebreak;c.nop;
                  .4byte 0x00100073 # ebreak
                  c.slli       t3, 29
                  beq          a7, a1, 1059f
1059:             c.li         gp, 3
                  rem          a7, a5, t5
                  c.or         a0, a4
                  c.subw       s0, a1
1063:             xori         zero, tp, 1531
                  c.addi4spn   a1, sp, 608
                  csrrsi       s7, 0x340, 4
                  divw         a1, a0, a2
                  slt          s3, s6, zero
                  divuw        s2, a5, a2
                  fence.i
                  lui          a7, 818261
                  nop
                  c.addw       a0, a3
                  csrrci       gp, 0x340, 0
                  mul          s8, a1, a1
                  sllw         s11, s9, a3
                  c.andi       a3, -1
                  divu         t5, a1, t5
                  csrrwi       s3, 0x340, 21
                  addw         a0, s0, a4
                  sraiw        s0, a6, 13
                  c.subw       a2, s1
                  sllw         a5, t0, a4
                  c.ebreak;c.nop;
                  sra          a2, a4, gp
                  bne          s2, s4, 1101f
                  subw         a2, s1, s9
                  divw         s11, sp, s1
                  divw         s1, s8, s0
                  mul          s6, s3, s7
                  c.beqz       a3, 1103f
                  sraiw        s9, t2, 0
                  c.addw       a2, a4
                  srliw        t3, a7, 30
                  csrrwi       s6, 0x340, 24
                  ori          a6, t5, 520
                  sraiw        s11, a6, 2
                  subw         t3, a5, s7
                  sub          s0, a4, t2
                  mulhsu       sp, tp, t5
                  xori         a0, a7, 1682
1101:             fence.i
                  auipc        t6, 260782
1103:             c.li         s4, 0
                  c.addi       s1, 23
                  lui          s8, 34676
                  c.addi16sp   sp, 208
                  c.addi4spn   a5, sp, 64
                  c.sub        s1, s1
                  rem          s4, a4, tp
                  mul          t3, a7, zero
                  and          zero, s6, sp
                  c.and        s1, a2
                  xori         a7, s8, -561
                  xor          a4, s4, s6
                  beq          t0, a4, 1118f
                  srl          t0, a3, a1
                  divuw        sp, ra, s0
1118:             c.lui        a4, 23
                  mulhu        t3, ra, s0
                  c.andi       s0, 7
                  lui          zero, 287969
                  c.ebreak;c.nop;
                  ori          s1, s1, -924
                  c.li         t6, -1
                  csrrwi       t0, 0x340, 28
                  bge          t5, s2, 1140f
                  c.xor        a5, s1
                  sllw         s2, s4, gp
                  c.sub        a4, a5
                  srli         zero, a5, 5
                  srlw         a0, a3, s11
                  c.beqz       a5, 1138f
                  and          gp, t3, t4
                  sub          t6, s0, a7
                  bge          t0, a5, 1148f
                  c.subw       s0, a2
                  addi         t0, t4, -1321
1138:             sllw         a3, t2, t1
                  c.sub        s1, a0
1140:             addw         s10, s11, a3
                  c.bnez       a0, 1158f
                  addi         s10, t1, 157
                  sltu         s4, t6, s11
                  c.and        a1, a3
                  c.subw       a4, a3
                  sll          a1, s7, a4
                  c.srai       a4, 11
1148:             c.and        a5, s1
                  sra          a0, t1, s5
                  srlw         s4, t3, gp
                  .4byte 0x00100073 # ebreak
                  fence.i
                  xori         a6, ra, 1600
                  slliw        s5, s4, 0
                  srlw         s4, s10, t1
                  divuw        s0, a2, a2
                  xor          t6, s9, t5
1158:             srliw        s3, tp, 23
                  c.andi       s0, -1
                  srliw        zero, s9, 29
                  slt          t3, gp, s8
                  sub          a0, zero, a2
                  c.beqz       a0, 1181f
                  c.add        a5, sp
                  c.xor        a4, a5
                  xor          sp, t0, t6
                  sra          t5, s8, a6
                  bgeu         s0, s11, 1172f
                  auipc        s4, 758181
                  remu         t0, s8, s5
                  divuw        a5, s10, s5
1172:             bne          t3, s11, 1185f
                  .4byte 0x00100073 # ebreak
                  c.subw       a3, a5
                  xori         s3, s10, -1074
                  sltu         a0, ra, gp
                  xor          sp, a4, a3
                  slliw        t3, gp, 15
                  .4byte 0x00100073 # ebreak
                  bge          s5, s7, 1182f
1181:             c.andi       a5, -1
1182:             remu         s7, t5, a4
                  csrrw        a2, 0x340, t5
                  c.add        a0, s0
1185:             sraiw        zero, s6, 8
                  divu         tp, tp, s11
                  ori          s0, sp, -509
                  srai         s3, s8, 53
                  remuw        t3, s8, s10
                  addiw        s7, t1, -335
                  c.addi16sp   sp, 256
                  csrrci       s2, 0x340, 0
                  srl          t6, a7, a5
                  srliw        a6, t5, 27
                  c.addi4spn   a1, sp, 800
                  slliw        s4, t5, 9
                  csrrs        sp, 0x340, a0
                  or           tp, s4, s0
                  c.addiw      t0, -1
                  divu         sp, t1, a0
                  slt          t6, t5, s1
                  srlw         t0, t4, s1
                  bltu         a2, a6, 1212f
                  slliw        t4, a6, 19
                  c.sub        a2, a4
                  slliw        a2, s8, 2
                  srli         a2, s3, 30
                  bge          t1, s11, 1225f
                  c.addi4spn   a3, sp, 928
                  c.beqz       s0, 1223f
                  sllw         s1, s6, ra
1212:             .4byte 0x00100073 # ebreak
                  nop
                  c.or         a5, a5
                  c.beqz       s1, 1218f
                  nop
                  srai         s6, sp, 41
1218:             mulh         s10, t5, s5
                  bgeu         t0, s2, 1228f
                  remw         tp, sp, a2
                  slli         zero, s3, 21
                  c.add        s8, t2
1223:             csrrw        a6, 0x340, t1
                  c.bnez       a3, 1231f
1225:             lui          a1, 289986
                  slliw        s1, sp, 12
                  xor          a6, s8, s4
1228:             c.nop
                  slt          s10, s2, s0
                  bge          a5, s3, 1236f
1231:             csrrs        t4, 0x340, s8
                  divuw        s7, s3, s7
                  c.addw       a1, s0
                  slti         s8, a5, 1586
                  c.addi16sp   sp, 144
1236:             c.add        t5, s6
                  c.subw       a2, s0
                  remw         sp, s10, s10
                  andi         t3, t1, 310
                  xori         a7, a5, -1930
                  remu         zero, t5, sp
                  csrrc        s6, 0x340, a7
                  c.sub        a1, s1
                  bltu         s5, a5, 1260f
                  csrrwi       zero, 0x340, 12
                  blt          s9, t6, 1266f
                  c.addw       a3, s0
                  or           s0, a3, s6
                  c.or         a2, a2
                  srai         gp, ra, 44
                  csrrwi       a5, 0x340, 7
                  srai         s6, a1, 42
                  slti         a7, sp, 705
                  xor          s4, s8, a7
                  c.xor        a2, a2
                  sub          s1, t5, s9
                  sraiw        s6, a1, 11
                  srl          s6, t5, a7
                  c.and        s0, a1
1260:             beq          s0, a0, 1280f
                  add          a4, ra, s9
                  c.srli       s1, 15
                  sraw         s7, t0, s10
                  fence.i
                  csrrsi       s4, 0x340, 12
1266:             bge          a7, a2, 1282f
                  subw         s1, a1, a4
                  andi         s11, sp, -1482
                  srlw         s9, a1, s10
                  c.subw       a2, s0
                  srli         t4, a5, 19
                  c.addi       t4, 18
                  c.slli       a3, 14
                  srai         tp, s9, 15
                  bltu         a4, gp, 1278f
                  c.srai       a1, 24
                  bgeu         t6, t0, 1283f
1278:             c.and        a2, a4
                  sra          a1, a6, s10
1280:             divw         t3, s3, t1
                  sll          s9, s4, t6
1282:             divw         a4, s0, tp
1283:             c.ebreak;c.nop;
                  div          s10, s1, zero
                  c.addi       a7, 26
                  remw         t3, sp, a1
                  c.andi       a5, -1
                  c.xor        a3, a5
                  c.addi16sp   sp, -16
                  mulh         s3, s5, ra
                  bne          a0, s7, 1296f
                  slt          s5, t0, t0
                  srli         s0, a1, 60
                  blt          sp, s10, 1306f
                  c.or         s0, a2
1296:             c.or         s1, a1
                  fence.i
                  or           t4, a7, s9
                  bge          s4, s10, 1310f
                  div          a3, t6, s10
                  divw         zero, s0, a2
                  slliw        a6, s6, 28
                  c.xor        a3, s1
                  auipc        a0, 640468
                  bne          s1, s4, 1312f
1306:             c.lui        t6, 5
                  c.bnez       a3, 1323f
                  c.li         a3, -1
                  addiw        s0, a7, -249
1310:             c.srai       a5, 22
                  or           s8, a6, t2
1312:             add          a0, s8, t4
                  c.andi       a3, -1
                  c.bnez       a0, 1328f
                  and          s7, s10, a3
                  c.li         s1, -1
                  slliw        t0, s3, 16
                  bgeu         a0, ra, 1330f
                  csrrci       zero, 0x340, 30
                  c.beqz       a2, 1322f
                  sraw         a5, sp, a7
1322:             divu         t3, s2, s9
1323:             csrrci       s9, 0x340, 28
                  c.addi4spn   a3, sp, 528
                  bltu         s9, sp, 1329f
                  remuw        a6, s11, a4
                  sraw         a0, s6, t3
1328:             c.mv         a5, t0
1329:             div          a3, s7, a0
1330:             csrrwi       a5, 0x340, 21
                  blt          s6, a2, 1335f
                  c.xor        a5, a0
                  bgeu         gp, a0, 1344f
                  csrrsi       s9, 0x340, 12
1335:             slt          a1, sp, t4
                  div          a4, ra, a3
                  c.sub        a2, s1
                  fence.i
                  slti         s2, s7, -1352
                  bgeu         t2, a3, 1353f
                  fence
                  xori         s1, a4, 1653
                  andi         a4, t5, 293
1344:             c.addi       s11, 21
                  c.sub        a2, a0
                  mulhu        s0, a2, a3
                  slli         s6, zero, 28
                  slli         t5, a6, 1
                  rem          a5, s11, zero
                  c.xor        a5, a2
                  bne          a3, a1, 1369f
                  c.li         s0, -1
1353:             csrrw        s0, 0x340, t2
                  remuw        s2, t4, t6
                  ori          t5, a0, 680
                  xor          s3, t3, t1
                  csrrci       s5, 0x340, 20
                  c.xor        a0, s0
                  c.srli       a0, 7
                  ori          t0, t6, 252
                  addw         tp, gp, t3
                  c.sub        a3, a5
                  sraiw        t3, t6, 13
                  c.li         s4, 2
                  divw         a3, t5, a4
                  c.addi4spn   s0, sp, 112
                  csrrs        tp, 0x340, a6
                  mulw         a5, t4, a7
1369:             c.xor        a4, a1
                  bne          s9, s10, 1390f
                  csrrci       t6, 0x340, 0
                  c.li         s3, 0
                  remu         t6, s9, a0
                  div          t4, zero, t5
                  csrrsi       s5, 0x340, 13
                  csrrsi       t3, 0x340, 0
                  add          a7, s0, s9
                  bgeu         s3, s4, 1396f
                  c.srai       a5, 6
                  c.ebreak;c.nop;
                  fence.i
                  mulw         a5, zero, s9
                  sub          a7, t0, s1
                  .4byte 0x00100073 # ebreak
                  c.xor        s1, s0
                  srliw        a5, s4, 26
                  c.srai       a5, 24
                  rem          s6, s10, s9
                  blt          sp, t0, 1402f
1390:             sraw         s1, a2, s11
                  slt          a5, t4, a6
                  la           t6, region_0+1337 #start load_store_instr_stream_1
                  la           a5, region_0+1038 #start load_store_instr_stream_3
                  la           s2, region_0+98 #start load_store_instr_stream_0
                  la           s4, region_0+142 #start load_store_instr_stream_4
                  lhu          zero, 32(s4)
                  la           a0, region_0+1928 #start load_store_instr_stream_2
                  sh           s2, -658(a5)
                  lh           s3, -3(t6)
                  sh           t1, 60(a0)
                  lbu          tp, 516(a5)
                  lbu          sp, -55(a0)
                  sh           a1, 0(s2)
                  sw           t2, -2(s2)
                  sh           t0, -22(a0)
                  sh           t4, 1(t6)
                  lhu          t0, 256(s4)
                  lbu          gp, 717(a5)
                  sb           s0, 1(a0)
                  lbu          t5, -4(t6)
                  lb           t0, -15(t6)
                  sb           tp, 145(s4)
                  sb           s9, 10(s2)
                  sh           s2, 0(s4)
                  lbu          s1, 47(a0)
                  sb           t6, 793(a5)
                  lbu          zero, -9(s2)
                  sb           s4, -2(t6)
                  lhu          a3, -13(t6)
                  sb           a3, -9(a0)
                  sh           t6, -12(s2)
                  lb           s9, 10(s2)
                  lbu          a4, -59(a0)
                  sb           s0, 10(t6)
                  lbu          a6, 30(a0)
                  lbu          a1, -53(a0)
                  lb           s5, 12(s2)
                  lb           a6, 729(a5)
                  sh           s9, -3(t6)
                  lb           zero, -134(s4)
                  lbu          a2, 149(a5) #end load_store_instr_stream_3
                  lb           tp, -1(s2)
                  lbu          s6, 2(a0) #end load_store_instr_stream_2
                  lb           a6, 5(t6) #end load_store_instr_stream_1
                  sw           t2, -66(s4) #end load_store_instr_stream_4
                  lb           zero, 9(s2) #end load_store_instr_stream_0
                  slliw        zero, t3, 19
                  csrrw        s8, 0x340, zero
                  add          s7, gp, s8
                  slli         s0, a0, 37
1396:             c.addi16sp   sp, 304
                  slliw        a3, a3, 31
                  subw         a6, s3, a5
                  fence
                  mul          s2, s1, s11
                  sllw         t3, sp, t1
1402:             c.and        a0, a4
                  sraiw        s2, a7, 21
                  sra          zero, ra, s3
                  c.lui        tp, 11
                  srl          a2, a3, a3
                  bne          t3, s2, 1408f
1408:             add          a1, t1, t0
                  slti         s2, s9, -1063
                  mulh         t4, s1, gp
                  or           t5, a5, tp
                  mulh         tp, tp, s8
                  div          s3, t3, s10
                  sltu         a5, t2, t4
                  sra          a6, t1, s5
                  mulw         s6, a5, s2
                  srlw         a6, s3, gp
                  c.slli       a1, 8
                  andi         gp, t4, 54
                  c.beqz       a1, 1436f
                  c.addi4spn   a5, sp, 48
                  c.srai       a2, 24
                  slti         a6, s1, 76
                  c.srli       a4, 30
                  subw         zero, t4, a3
                  csrrci       s6, 0x340, 26
                  mulw         s2, s1, a5
                  bgeu         a2, t3, 1448f
                  c.slli       a6, 15
                  srliw        a2, a3, 29
                  bge          t2, tp, 1447f
                  xori         a0, s9, -1606
                  sra          sp, s9, t6
                  c.slli       t6, 13
                  xori         t6, sp, -730
1436:             c.addw       a2, a3
                  mul          s8, t3, t6
                  rem          t3, ra, s3
                  divw         tp, a2, a6
                  xor          sp, a1, zero
                  beq          sp, s8, 1450f
                  c.srli       a0, 30
                  c.mv         s11, a0
                  c.addi4spn   s1, sp, 240
                  sraiw        t5, t3, 0
                  c.srai       a2, 4
1447:             c.ebreak;c.nop;
1448:             c.addi4spn   a1, sp, 192
                  csrrci       s10, 0x340, 13
1450:             c.bnez       a4, 1462f
                  c.bnez       s0, 1465f
                  divu         s3, s9, gp
                  addw         s2, tp, s0
                  c.srli       s0, 27
                  divuw        t5, s2, s2
                  c.addw       s0, a5
                  sll          s0, a5, t0
                  sra          s0, zero, t4
                  c.ebreak;c.nop;
                  c.ebreak;c.nop;
                  mul          s8, s5, t4
1462:             c.beqz       a1, 1468f
                  bge          s3, t0, 1466f
                  xor          s7, t1, s5
1465:             c.addiw      s9, 12
1466:             fence
                  addw         s7, ra, a7
1468:             mul          s1, s6, s11
                  sll          a3, a0, a7
                  c.nop
                  .4byte 0x00100073 # ebreak
                  c.nop
                  beq          s8, s6, 1489f
                  c.sub        s0, a5
                  csrrci       s6, 0x340, 0
                  slliw        a3, gp, 13
                  addi         s10, t4, 1979
                  addi         a4, s4, 1548
                  bge          tp, a1, 1496f
                  c.beqz       a5, 1491f
                  c.addi16sp   sp, 272
                  c.xor        a2, s0
                  addi         gp, s11, -1266
                  bne          a6, t3, 1504f
                  c.slli       s9, 18
                  slti         a5, s1, -404
                  blt          s6, s2, 1493f
                  c.addi16sp   sp, 416
1489:             c.xor        a4, a4
                  bge          a5, gp, 1497f
1491:             csrrwi       zero, 0x340, 25
                  slli         a1, s4, 14
1493:             div          a4, ra, a3
                  slt          zero, t0, s11
                  addi         s7, s5, -1585
1496:             ori          s9, t1, 934
1497:             c.mv         s2, s5
                  c.lui        s3, 15
                  bltu         a3, t6, 1500f
1500:             addiw        a7, s10, 1293
                  beq          s0, t2, 1505f
                  bgeu         zero, a1, 1520f
                  c.addiw      t3, 28
1504:             .4byte 0x00100073 # ebreak
1505:             c.or         s0, a0
                  lui          t5, 917242
                  sltu         s11, s2, s4
                  bne          t5, t6, 1515f
                  ori          t5, s10, -105
                  bge          s2, t0, 1519f
                  sll          s6, a3, a3
                  c.addiw      a5, -1
                  c.li         t4, 10
                  auipc        t0, 805646
1515:             div          t5, t3, s2
                  ori          t3, gp, 1480
                  srlw         a1, gp, zero
                  c.srli       s0, 13
1519:             sll          a0, gp, s3
1520:             c.sub        a3, s1
                  csrrs        s5, 0x340, t4
                  csrrs        t0, 0x340, a0
                  srliw        zero, a4, 7
                  andi         s10, s9, -1001
                  blt          sp, s2, 1538f
                  addiw        sp, s2, -838
                  csrrw        s7, 0x340, zero
                  csrrci       s1, 0x340, 3
                  rem          s8, s0, t6
                  csrrs        s11, 0x340, a5
                  c.slli       s8, 1
                  c.beqz       s0, 1536f
                  rem          s5, s4, a5
                  srli         s0, s4, 49
                  divw         s10, s0, a7
1536:             c.andi       a0, 12
                  subw         s7, a4, a3
1538:             sub          s7, s0, s4
                  remw         zero, a2, t3
                  and          a5, sp, t1
                  xor          a7, zero, a6
                  csrrc        a2, 0x340, sp
                  srlw         t4, s10, s7
                  c.srai       s0, 4
                  sltu         a7, a3, s10
                  mulhu        zero, t6, s1
                  addw         t6, t5, t5
                  andi         s10, s7, -326
                  fence
                  c.xor        a2, s0
                  c.addi16sp   sp, -16
                  c.andi       a3, 20
                  slli         s5, t6, 9
                  mulhsu       s5, s1, sp
                  c.slli       s3, 26
                  csrrci       s0, 0x340, 0
                  c.bnez       a3, 1575f
                  or           s9, a2, s10
                  c.bnez       a5, 1564f
                  c.li         t5, -1
                  nop
                  xor          s7, t2, gp
                  srai         a4, s6, 17
1564:             c.li         s7, -1
                  c.subw       a2, a0
                  mulh         s11, s6, s6
                  div          a5, t4, s7
                  c.addw       a3, a1
                  c.mv         t6, s0
                  csrrci       t0, 0x340, 0
                  srliw        s10, s4, 14
                  c.xor        a4, a2
                  mulhsu       a5, sp, s8
                  divu         s2, ra, s8
1575:             csrrsi       a2, 0x340, 0
                  c.xor        s1, a5
                  srl          a6, t5, t5
                  sub          a4, t1, s8
                  bne          s3, ra, 1599f
                  remuw        zero, s11, ra
                  c.subw       s0, a4
                  or           t6, tp, s7
                  beq          t4, s10, 1594f
                  c.andi       a1, 2
                  c.lui        tp, 31
                  lui          gp, 654679
                  srli         sp, tp, 7
                  and          a5, t1, s8
                  and          s1, a5, s3
                  c.bnez       s1, 1603f
                  sltiu        s10, s4, -1446
                  c.sub        a4, s1
                  c.addi16sp   sp, -16
1594:             andi         t0, t3, 741
                  sllw         a2, a0, gp
                  sllw         a7, s0, s2
                  remw         s7, s5, t0
                  xori         t5, gp, 679
1599:             c.addi       a5, -1
                  c.mv         s10, t4
                  c.sub        a1, a3
                  c.addw       a5, s0
1603:             csrrci       s4, 0x340, 3
                  c.srai       a3, 10
                  divu         s10, s8, zero
                  c.addi       a6, -1
                  srlw         zero, sp, a3
                  c.addi       s0, -1
                  c.addw       a0, s1
                  sra          tp, t1, t1
                  blt          sp, t1, 1623f
                  c.nop
                  c.xor        s1, a4
                  sraiw        s1, s7, 17
                  slliw        s6, sp, 27
                  sra          a0, ra, s9
                  slti         s7, s3, 122
                  c.addi16sp   sp, 48
                  .4byte 0x00100073 # ebreak
                  addi         a3, t1, -56
                  c.subw       a0, a1
                  mul          t0, s0, a3
1623:             c.ebreak;c.nop;
                  subw         s9, s1, s8
                  c.lui        s10, 23
                  auipc        a5, 1022495
                  ori          a5, gp, 1847
                  srl          s9, zero, a4
                  bne          s10, a1, 1631f
                  csrrs        tp, 0x340, t3
1631:             c.andi       a4, 10
                  c.ebreak;c.nop;
                  srlw         s4, a2, t4
                  c.and        a5, a2
                  srl          a1, sp, t2
                  xori         s7, a6, -378
                  mulhu        t3, a5, t4
                  fence
                  c.addi4spn   a3, sp, 64
                  fence
                  div          a0, t0, s10
                  divw         a5, t1, gp
                  or           s1, s10, tp
                  andi         s8, a6, 1824
                  .4byte 0x00100073 # ebreak
                  srliw        sp, t3, 2
                  blt          t0, t6, 1650f
                  .4byte 0x00100073 # ebreak
                  div          s2, s2, s10
1650:             csrrwi       a6, 0x340, 1
                  c.subw       a5, a5
                  csrrc        s7, 0x340, s5
                  csrrsi       s10, 0x340, 0
                  add          t6, ra, ra
                  c.addw       s0, s0
                  c.and        s1, a2
                  slti         t5, s3, -74
                  sll          s0, s4, s1
                  sltu         s8, s6, t3
                  c.srai       a1, 1
                  sra          t3, s6, a7
                  srai         s9, s2, 22
                  mulhu        s3, t3, a7
                  addw         s10, a1, t0
                  c.slli       a7, 17
                  csrrc        t0, 0x340, a7
                  srlw         tp, s11, t0
                  lui          t5, 267402
                  csrrw        a7, 0x340, s2
                  sraw         gp, a5, tp
                  csrrci       a7, 0x340, 0
                  nop
                  xor          t3, s8, s9
                  mulw         a0, sp, a4
                  remw         sp, t0, t3
                  slli         s11, s9, 23
                  bgeu         s3, t0, 1690f
                  mul          s4, s8, s1
                  sra          sp, s6, a4
                  remw         a5, s1, s9
                  csrrw        a5, 0x340, s3
                  csrrw        t0, 0x340, a6
                  c.lui        a3, 23
                  addw         t4, s8, s1
                  or           s0, a3, gp
                  addi         t6, t3, -934
                  slliw        a0, zero, 25
                  srl          a0, s3, s5
                  sltu         gp, t5, s9
1690:             remuw        a5, a4, t3
                  bne          t4, s7, 1708f
                  c.sub        s0, a3
                  addi         s7, zero, -232
                  .4byte 0x00100073 # ebreak
                  c.addi       s9, 27
                  csrrsi       s1, 0x340, 9
                  c.addw       a5, s0
                  divw         a6, s5, t6
                  sll          s4, s10, a0
                  blt          a7, s8, 1709f
                  slti         s10, s4, -1837
                  csrrwi       t5, 0x340, 1
                  slt          s2, t1, a3
                  .4byte 0x00100073 # ebreak
                  c.srli       s0, 1
                  sltiu        a4, a3, -303
                  add          s10, zero, a6
1708:             addiw        s4, t6, -1061
1709:             srliw        t3, zero, 6
                  csrrci       a2, 0x340, 0
                  mul          s8, s11, s6
                  remu         a3, s0, a1
                  mulhsu       a4, gp, s7
                  blt          a7, t0, 1720f
                  sraw         t3, a0, a4
                  .4byte 0x00100073 # ebreak
                  and          a0, s3, s11
                  c.srli       a5, 24
                  bgeu         s10, s11, 1723f
1720:             xori         s9, zero, 1133
                  sllw         t4, s4, s7
                  csrrci       s2, 0x340, 0
1723:             sltu         a6, t6, a3
                  c.li         s5, 6
                  sllw         t3, a7, a4
                  c.or         a2, a0
                  srli         s3, a2, 1
                  sraiw        s8, sp, 26
                  mulh         s0, s2, t3
                  mulh         a4, tp, t6
                  bne          s10, sp, 1733f
                  c.add        s5, t4
1733:             c.or         a5, a3
                  c.nop
                  nop
                  and          a1, s9, sp
                  mulh         t6, a7, s1
                  remuw        t0, a0, t1
                  sll          s1, ra, s8
                  subw         a3, s10, t5
                  mul          tp, s2, s4
                  c.li         s1, -1
                  sra          a3, zero, s9
                  c.srli       s1, 27
                  srlw         s2, s8, t3
                  add          a2, gp, s5
                  c.andi       a3, -1
                  c.srli       s0, 31
                  slti         s1, sp, -1343
                  c.beqz       a4, 1762f
                  c.slli       a4, 18
                  csrrsi       a3, 0x340, 0
                  auipc        t0, 6390
                  remw         t3, s2, t2
                  addiw        s1, s3, -74
                  c.xor        a0, s0
                  sllw         sp, s9, s2
                  c.li         s1, 19
                  c.andi       a4, 29
                  c.add        s5, gp
                  srliw        zero, a3, 1
1762:             c.bnez       a1, 1776f
                  c.xor        a0, a0
                  addiw        sp, sp, 1871
                  c.addw       a1, s0
                  c.lui        s10, 12
                  csrrci       s4, 0x340, 25
                  srli         s3, s8, 60
                  csrrc        s11, 0x340, s5
                  csrrsi       s3, 0x340, 21
                  divw         s6, a7, s1
                  csrrci       s7, 0x340, 0
                  csrrwi       t4, 0x340, 23
                  beq          a3, tp, 1778f
                  c.beqz       a1, 1795f
1776:             csrrw        s0, 0x340, a3
                  bgeu         t0, s9, 1788f
1778:             c.ebreak;c.nop;
                  sllw         s5, a1, t5
                  c.li         s6, -1
                  addw         s1, a0, a1
                  blt          t4, s7, 1800f
                  srli         a2, s7, 43
                  bltu         t3, s9, 1791f
                  la           sp, region_1+1173 #start riscv_hazard_instr_stream_8
                  c.subw       a2, a2
                  c.subw       a2, a3
                  lbu          s11, -178(sp)
                  c.nop
                  sltiu        a7, a2, 1936
                  lhu          s11, -15(sp)
                  sh           s10, -43(sp)
                  lh           s10, 7(sp)
                  lbu          a3, -128(sp)
                  c.mv         a3, s9
                  c.nop
                  sb           s11, 231(sp)
                  remw         a3, s10, s9
                  csrrsi       a3, 0x340, 17
                  divuw        a7, s11, a7
                  rem          s11, a3, s10
                  lb           s9, 234(sp)
                  sb           s10, 233(sp)
                  .4byte 0x00100073 # ebreak
                  c.nop
                  sllw         s10, s9, s10
                  c.addi       s11, -1
                  lbu          a3, 237(sp)
                  csrrci       s9, 0x340, 17
                  csrrsi       a3, 0x340, 0
                  divu         s10, s10, s11
                  nop
                  sll          a7, a7, s10
                  div          a3, s11, a7
                  slli         s10, s10, 58
                  remuw        a3, a3, s11
                  c.addw       a2, a2
                  srai         a3, a3, 37
                  sw           s11, -61(sp) #end riscv_hazard_instr_stream_8
                  sub          s1, t4, a1
                  bge          a4, a7, 1798f
                  slliw        sp, s2, 4
1788:             nop
                  remw         a5, t5, t3
                  .4byte 0x00100073 # ebreak
1791:             sraiw        a0, s9, 11
                  fence.i
                  andi         t5, t4, 564
                  c.add        s3, a1
1795:             mul          t5, t2, sp
                  addiw        a7, ra, -2001
                  c.li         s11, 24
1798:             divu         s5, s1, t4
                  slliw        zero, s11, 4
1800:             c.andi       s1, -1
                  divw         tp, a4, a6
                  c.mv         a7, ra
                  mulh         t4, t5, t2
                  c.or         a3, s1
                  c.addiw      s0, 22
                  c.addi16sp   sp, 288
                  andi         t6, gp, 1369
                  divuw        t6, s5, a1
                  srl          zero, t2, zero
                  c.srai       a2, 26
                  c.addi4spn   a4, sp, 704
                  mulh         s6, t0, a7
                  addw         s11, a6, t2
                  xori         a2, s4, -356
                  c.li         t0, 27
                  c.sub        a2, a1
                  divw         s4, s7, s1
                  rem          tp, t6, s4
                  c.slli       t5, 26
                  andi         a3, sp, -1505
                  sub          t5, s4, ra
                  slli         s0, s4, 8
                  sltu         a3, t2, a1
                  bltu         t5, ra, 1840f
                  slti         a0, t6, -269
                  addiw        a0, gp, 877
                  fence
                  lui          t4, 107822
                  c.bnez       a5, 1847f
                  addi         a6, s0, -540
                  srliw        s11, a7, 13
                  sltu         s5, s7, sp
                  sllw         t0, s2, sp
                  c.slli       s6, 10
                  remuw        s4, t4, s6
                  c.ebreak;c.nop;
                  mulhsu       sp, s2, s2
                  subw         gp, s3, s1
                  c.sub        a0, a5
1840:             blt          t2, s7, 1843f
                  sraw         a0, s10, t0
                  c.srai       s0, 13
1843:             c.addi4spn   a3, sp, 352
                  c.nop
                  csrrs        t4, 0x340, s5
                  remuw        s3, zero, gp
1847:             srai         tp, t3, 46
                  xor          s0, t5, s1
                  lui          t5, 536647
                  mul          s8, s9, a6
                  c.andi       s1, 20
                  mul          s0, s5, s7
                  c.and        a3, a4
                  slt          s6, s10, sp
                  andi         a6, sp, 1791
                  bge          gp, s8, 1869f
                  slliw        s4, t4, 27
                  csrrc        s1, 0x340, a5
                  fence
                  slti         s10, a7, 1333
                  la           a1, region_1+1669 #start riscv_load_store_hazard_instr_stream_0
                  sd           a7, -821(a1)
                  rem          s8, t0, sp
                  rem          s7, a2, t5
                  sll          s1, a0, a3
                  lh           a2, -821(a1)
                  srli         tp, s11, 39
                  lb           a2, -821(a1)
                  lhu          tp, -821(a1)
                  lb           t5, -821(a1)
                  sw           a1, -821(a1)
                  lwu          a2, -821(a1)
                  rem          t4, a2, s0
                  c.addiw      s7, -1
                  lw           t6, -821(a1)
                  lh           a5, -821(a1)
                  ld           s5, -821(a1) #end riscv_load_store_hazard_instr_stream_0
                  sllw         a1, t6, a7
                  srai         t5, s8, 6
                  fence
                  sra          s8, s1, a7
                  c.addi4spn   s1, sp, 96
                  bge          s11, tp, 1886f
                  c.addiw      a0, -1
                  mulw         a6, a2, s8
1869:             c.addiw      s7, -1
                  mulw         a6, a2, s0
                  sra          t6, s0, s6
                  sra          a3, a2, s4
                  remuw        s9, a6, s0
                  csrrwi       sp, 0x340, 6
                  c.addiw      s5, -1
                  csrrci       a0, 0x340, 0
                  subw         s8, s5, a2
                  csrrs        a3, 0x340, s0
                  csrrc        s4, 0x340, a3
                  c.add        s4, t0
                  sra          s11, s6, sp
                  srliw        t4, sp, 0
                  sraw         s10, a3, a4
                  mul          s4, t2, s2
                  nop
1886:             c.addiw      s1, 29
                  remw         t6, s3, t6
                  bgeu         a0, s2, 1893f
                  sub          a2, s10, s11
                  fence
                  mulw         a3, s5, a6
                  mulhsu       a3, s4, t1
1893:             remu         s1, a6, s4
                  xori         a6, s8, -1759
                  c.nop
                  mulw         zero, s4, a2
                  c.nop
                  addi         a5, s10, -112
                  c.li         s10, 10
                  bltu         s10, t2, 1913f
                  sltiu        s7, t0, -1931
                  csrrsi       s11, 0x340, 0
                  bge          a2, gp, 1923f
                  sub          s4, a3, s3
                  csrrw        s9, 0x340, gp
                  c.li         t3, -1
                  csrrwi       t4, 0x340, 10
                  c.lui        s9, 1
                  csrrwi       s11, 0x340, 1
                  auipc        t4, 70415
                  nop
                  csrrs        s9, 0x340, s10
1913:             csrrwi       tp, 0x340, 8
                  addw         s2, s10, a6
                  c.subw       a2, a3
                  bge          a2, t4, 1917f
1917:             rem          s0, a5, s5
                  and          a6, s0, t0
                  csrrsi       s2, 0x340, 6
                  remw         zero, s3, s4
                  c.lui        a2, 23
                  bltu         s9, ra, 1929f
1923:             sub          s1, s9, t4
                  c.subw       a2, a1
                  c.slli       a4, 21
                  csrrsi       tp, 0x340, 0
                  sraw         s9, a2, a5
                  c.andi       a4, -1
1929:             c.addi4spn   a0, sp, 112
                  c.slli       a0, 22
                  beq          a4, s4, 1934f
                  rem          s7, tp, s10
                  slt          tp, s3, a2
1934:             slt          a0, gp, zero
                  addw         a7, ra, t1
                  c.slli       s8, 8
                  mul          s3, t1, t4
                  mul          a7, t5, t4
                  bltu         sp, a4, 1955f
                  slliw        s0, t2, 30
                  c.li         s7, 18
                  divu         sp, t4, s2
                  c.mv         t5, gp
                  sltu         a1, ra, s11
                  srliw        zero, s3, 13
                  sra          a6, tp, sp
                  divw         a2, s2, a5
                  sub          t4, a7, s1
                  c.sub        a3, a0
                  sll          t3, a1, t6
                  c.andi       a0, 12
                  bgeu         t0, t2, 1963f
                  slt          s11, s1, a4
                  lui          t5, 198960
1955:             c.andi       a3, 28
                  remw         a7, a1, s10
                  csrrsi       sp, 0x340, 0
                  andi         a5, a1, -495
                  srl          t5, s9, zero
                  c.add        a5, s8
                  slli         t3, a4, 28
                  csrrwi       s6, 0x340, 6
1963:             c.mv         s4, s0
                  sraw         t3, a4, a7
                  c.srli       s0, 28
                  and          sp, a6, t4
                  fence.i
                  sraw         s0, tp, t4
                  c.sub        a3, a1
                  slliw        s6, gp, 0
                  c.ebreak;c.nop;
                  csrrc        zero, 0x340, s3
                  sraw         s6, a4, s10
                  c.addi       tp, -1
                  slti         a3, t5, 1385
                  or           sp, a7, s6
                  csrrc        t0, 0x340, s0
                  addi         s4, t5, -768
                  addw         t0, s8, s6
                  c.li         t0, 23
                  csrrci       a6, 0x340, 0
                  slti         s8, s3, -1199
                  ori          s6, a7, 11
                  c.andi       a5, 17
                  csrrci       s2, 0x340, 0
                  sltiu        s11, s10, -1463
                  div          t4, s6, a6
                  c.beqz       a5, 1994f
                  mulhu        a6, t5, t0
                  div          a3, tp, a7
                  sll          t3, t1, ra
                  c.lui        s4, 9
                  mulhsu       s5, a5, sp
1994:             c.add        s10, a2
                  remw         a7, t1, t5
                  ori          s1, sp, -829
                  mul          s1, s9, a2
                  srai         a5, t3, 17
                  srli         a4, t0, 54
                  remw         gp, a4, s11
                  c.beqz       a5, 2017f
                  c.addi       s8, -1
                  bne          s3, s4, 2012f
                  add          s9, a7, tp
                  c.andi       s1, 16
                  sub          s2, tp, a4
                  divu         a5, gp, gp
                  add          s8, s6, zero
                  remu         a1, zero, s5
                  fence
                  div          t6, t2, sp
2012:             and          s4, a4, s6
                  c.sub        s1, a3
                  c.mv         s0, ra
                  sraw         s3, s10, a0
                  .4byte 0x00100073 # ebreak
2017:             srai         s2, zero, 22
                  c.nop
                  c.lui        a2, 22
                  c.ebreak;c.nop;
                  bne          t6, ra, 2034f
                  blt          s5, a2, 2031f
                  c.srai       a2, 30
                  c.addi       a5, -1
                  srai         t5, a2, 7
                  csrrw        s10, 0x340, t6
                  mul          s6, gp, t6
                  addiw        s11, s10, -1580
                  bne          t1, a2, 2038f
                  addiw        s4, s8, -1422
2031:             add          t3, a6, a7
                  sltiu        s1, a7, 1627
                  nop
2034:             xor          a6, s9, s5
                  beq          a6, s0, 2039f
                  c.srli       a0, 14
                  sllw         a4, t5, s1
2038:             bge          a1, a2, 2056f
2039:             sll          s1, s9, gp
                  slli         a4, ra, 14
                  mulhsu       s3, s4, s3
                  c.lui        s6, 27
                  mulhsu       s5, t2, t3
                  remu         t4, t2, a3
                  c.addi16sp   sp, 80
                  bge          a7, s0, 2062f
                  c.sub        s1, a0
                  c.addi4spn   a4, sp, 576
                  csrrw        s1, 0x340, t2
                  xori         sp, a5, 1199
                  rem          s6, s4, t3
                  bne          s1, zero, 2065f
                  c.nop
                  csrrwi       s6, 0x340, 24
                  csrrw        s5, 0x340, s10
2056:             c.beqz       s1, 2068f
                  lui          gp, 175877
                  sub          t4, s11, a1
                  mulhu        s5, s4, a5
                  c.srai       a5, 3
                  slt          a0, s0, s6
2062:             c.addw       a0, a2
                  slliw        t5, t5, 29
                  c.slli       s6, 19
2065:             xori         t0, t2, -503
                  srliw        s1, s5, 24
                  slti         a7, s10, -735
2068:             bltu         a5, sp, 2074f
                  bgeu         a3, a5, 2087f
                  .4byte 0x00100073 # ebreak
                  sub          a4, a0, a3
                  c.andi       s0, 31
                  srli         zero, s2, 16
2074:             srli         t4, gp, 27
                  addiw        a5, s1, 812
                  div          s10, ra, a3
                  bltu         a6, s6, 2078f
2078:             sraiw        s3, gp, 7
                  c.subw       a4, a0
                  bne          s3, a7, 2082f
                  c.and        a2, a1
2082:             remuw        s7, s10, zero
                  fence
                  c.sub        a5, a0
                  csrrwi       a3, 0x340, 10
                  c.mv         t3, t6
2087:             mulw         t0, s0, a7
                  bltu         s5, s4, 2095f
                  subw         t3, t3, t0
                  srlw         a1, t0, a4
                  c.addi16sp   sp, 176
                  c.addi       s9, -1
                  .4byte 0x00100073 # ebreak
                  mulw         s0, t6, gp
2095:             remu         s4, t2, s4
                  andi         s4, t6, -1229
                  c.add        s9, s2
                  mulw         s2, a2, s9
                  sltiu        gp, s10, 1886
                  c.add        t3, t2
                  c.addi16sp   sp, -16
                  divuw        t3, s11, a1
                  c.lui        a1, 15
                  c.addi       a4, -1
                  c.slli       t6, 26
                  csrrc        a0, 0x340, s11
                  beq          a1, t5, 2119f
                  c.or         a5, a2
                  c.addi       t3, -1
                  c.ebreak;c.nop;
                  fence.i
                  or           a2, s0, a5
                  nop
                  sltu         t3, gp, tp
                  divu         t5, a0, gp
                  csrrw        s0, 0x340, s11
                  srl          s4, t0, s10
                  andi         tp, t5, 1822
2119:             mulh         s1, a7, s3
                  sltu         s4, s11, s11
                  divw         s1, s9, a6
                  c.mv         a0, a7
                  c.add        a7, s8
                  remw         a6, a2, s7
                  addiw        a3, s10, -1487
                  sltiu        a1, ra, -338
                  csrrci       a7, 0x340, 21
                  csrrci       s11, 0x340, 8
                  addi         s6, a3, 85
                  c.xor        s0, a2
                  div          a0, a4, s9
                  c.li         s9, 15
                  mul          s4, a6, t6
                  fence
                  sll          s6, a2, t6
                  c.addi4spn   a3, sp, 592
                  c.and        a1, a0
                  andi         a4, t5, -1261
                  mul          s5, a2, s9
                  nop
                  or           s2, a4, t0
                  c.li         s6, -1
                  sltiu        t4, s0, -1818
                  .4byte 0x00100073 # ebreak
                  remuw        s5, s8, t5
                  csrrwi       t4, 0x340, 7
                  srl          a2, ra, s9
                  subw         zero, s9, a2
                  c.addi4spn   s0, sp, 784
                  c.addw       a1, a2
                  c.subw       a1, s1
                  nop
                  srl          t4, gp, t1
                  ori          a4, t5, 1805
                  mulw         a3, a6, s2
                  csrrwi       a7, 0x340, 5
                  c.srai       s1, 22
                  addw         t5, a4, t4
                  slt          t4, s9, ra
                  c.sub        a4, a0
                  csrrc        s7, 0x340, a6
                  sltu         t6, gp, t5
                  remuw        s5, ra, t1
                  c.lui        t4, 11
                  addiw        t0, a6, -116
                  fence
                  andi         s10, t3, -1176
                  c.srai       a3, 18
                  c.xor        a3, a0
                  srli         tp, a6, 18
                  subw         s8, a4, s4
                  bne          a0, gp, 2175f
                  bge          s3, a7, 2179f
                  c.ebreak;c.nop;
2175:             addw         s10, a7, zero
                  srliw        t0, a2, 20
                  divuw        s2, s0, t3
                  c.srai       s1, 25
2179:             sra          a5, t2, t6
                  c.and        s0, a5
                  mulhu        s2, t2, t4
                  bne          t4, s9, 2193f
                  rem          s1, s2, t2
                  slli         sp, s6, 4
                  c.sub        a1, a0
                  csrrs        a3, 0x340, t6
                  slliw        a2, s2, 28
                  csrrc        zero, 0x340, s3
                  csrrwi       s10, 0x340, 11
                  nop
                  ori          s7, s8, -1727
                  c.add        a3, a5
2193:             mulh         s2, s2, a1
                  c.and        s1, a3
                  bgeu         a0, s8, 2212f
                  mulw         t5, s6, t2
                  slliw        a7, t0, 30
                  mulhu        s4, tp, s5
                  csrrsi       a2, 0x340, 0
                  csrrs        s7, 0x340, t2
                  c.addiw      t6, -1
                  sra          s10, s9, gp
                  c.bnez       a2, 2223f
                  c.xor        a3, s0
                  sraw         sp, a3, a4
                  c.srli       s1, 29
                  c.ebreak;c.nop;
                  sltu         sp, s5, a6
                  c.addiw      t4, 16
                  c.bnez       a5, 2221f
                  c.addw       a0, a3
2212:             c.ebreak;c.nop;
                  csrrw        t5, 0x340, gp
                  c.xor        a3, s0
                  sltu         s0, t3, s0
                  sub          s9, a6, s5
                  c.or         a4, a4
                  remw         s9, a1, a2
                  div          t0, s0, s5
                  beq          s0, t0, 2224f
2221:             subw         s0, s3, s0
                  addi         s5, s7, -1664
2223:             mulh         s4, zero, t0
2224:             c.mv         s10, s10
                  divuw        a6, tp, s6
                  srlw         a3, a0, t1
                  sraiw        a1, s3, 21
                  mul          s0, a4, s7
                  mulw         zero, a3, s8
                  csrrw        t5, 0x340, s8
                  auipc        s11, 988124
                  c.add        s6, a3
                  sltiu        gp, a2, 336
                  ori          s2, s0, -716
                  c.addi4spn   s1, sp, 880
                  rem          s8, a1, a2
                  sll          gp, s3, tp
                  lui          a4, 300101
                  srlw         s3, s8, a2
                  slli         s10, sp, 62
                  csrrci       t0, 0x340, 13
                  c.addi16sp   sp, -16
                  c.addiw      a2, 7
                  beq          gp, a0, 2260f
                  divu         s7, a1, s2
                  csrrw        sp, 0x340, t1
                  csrrs        a4, 0x340, s11
                  srai         s8, s11, 3
                  c.beqz       s1, 2254f
                  mulhu        s11, tp, t5
                  sra          t3, s4, s2
                  csrrci       s8, 0x340, 0
                  addi         a1, zero, 1218
2254:             c.mv         a3, a1
                  divu         sp, t1, s7
                  sra          s4, sp, a4
                  sraw         s3, s8, a0
                  c.lui        s0, 12
                  slti         s4, s11, 1932
2260:             beq          s9, a7, 2263f
                  sll          a5, a7, t6
                  lui          a6, 301750
2263:             div          s3, s0, s10
                  c.addw       a5, s1
                  c.and        a3, s0
                  c.mv         gp, s1
                  remw         s2, s2, a0
                  bgeu         ra, s2, 2281f
                  .4byte 0x00100073 # ebreak
                  c.andi       s0, -1
                  mul          a0, s2, s10
                  csrrw        a0, 0x340, a0
                  sraw         s10, s3, ra
                  fence.i
                  rem          a3, a5, a7
                  subw         s11, a1, t3
                  c.bnez       s1, 2290f
                  div          s1, a1, s6
                  sltu         zero, s2, zero
                  sraw         s2, s4, a3
2281:             subw         s1, t5, ra
                  auipc        t3, 25870
                  xor          s7, s4, s3
                  ori          gp, s10, -140
                  fence.i
                  sraw         s10, a7, s7
                  srlw         s6, s2, a0
                  beq          t6, gp, 2295f
                  slti         s5, s4, -1116
2290:             sraw         s2, s0, s4
                  sraw         a2, a0, a6
                  fence.i
                  c.sub        a2, a2
                  fence.i
2295:             mulhsu       s6, tp, a6
                  nop
                  sltu         s10, sp, t6
                  sraiw        a2, t2, 20
                  sub          a1, a2, t3
                  csrrsi       s4, 0x340, 0
                  c.nop
                  divuw        a7, a1, a3
                  c.slli       t3, 31
                  remw         s11, a5, s2
                  mulhsu       s5, s9, a5
                  lui          s4, 717232
                  c.slli       s2, 7
                  csrrci       a1, 0x340, 15
                  ori          a7, s5, -551
                  mulw         tp, s8, t6
                  remuw        a2, s11, a2
                  csrrc        s9, 0x340, a6
                  slli         a2, t5, 13
                  mul          s7, tp, t2
                  csrrwi       s8, 0x340, 13
                  addiw        t0, s7, -1665
                  slt          s9, a4, s11
                  csrrwi       s5, 0x340, 13
                  sraiw        s11, a2, 31
                  slt          s6, s7, s0
                  sll          s3, a4, t6
                  csrrci       s11, 0x340, 11
                  .4byte 0x00100073 # ebreak
                  c.addi4spn   a0, sp, 336
                  srlw         s0, s7, t3
                  sltiu        s11, a3, -1691
                  andi         t0, a1, 121
                  subw         s5, zero, s7
                  csrrwi       a0, 0x340, 24
                  srliw        t6, t2, 4
                  sub          s4, a1, t5
                  slt          a4, a0, t5
                  fence.i
                  sraw         s9, t3, t2
                  sub          a0, a5, s8
                  divuw        s2, s0, a2
                  remu         t0, s11, t2
                  csrrc        s1, 0x340, s6
                  c.srli       a4, 1
                  c.bnez       a5, 2356f
                  csrrci       a5, 0x340, 20
                  c.subw       a1, s0
                  bltu         s4, a4, 2357f
                  fence.i
                  divu         s1, t5, s1
                  csrrw        s3, 0x340, a0
                  c.ebreak;c.nop;
                  sltu         t5, gp, t0
                  andi         a2, s3, -441
                  c.bnez       a2, 2370f
                  rem          zero, gp, s2
                  srai         s5, a0, 30
                  nop
                  c.beqz       a3, 2374f
                  addi         s3, t0, 310
2356:             remuw        s10, s10, ra
2357:             c.add        t6, t2
                  or           s2, s6, s5
                  ori          s7, t2, -1301
                  divu         a2, s11, s0
                  ori          s5, s4, -870
                  slt          a7, a1, t5
                  subw         a0, a7, a0
                  c.addw       a3, a1
                  sltiu        a6, s1, 1028
                  slti         s8, t4, 774
                  mulw         s7, a3, s3
                  mulw         a0, s8, a7
                  remu         t3, s5, a3
2370:             c.and        a4, a1
                  auipc        s10, 656098
                  sraw         s0, sp, t1
                  div          a2, gp, t0
2374:             blt          s10, t5, 2375f
2375:             slli         gp, a4, 51
                  c.sub        a5, s1
                  sub          s11, a4, zero
                  c.li         t6, -1
                  slti         s8, t5, 1497
                  divuw        s2, t2, t5
                  divw         s4, ra, s1
                  fence.i
                  sraw         s8, a5, sp
                  fence.i
                  srli         s10, s4, 54
                  c.addiw      sp, -1
                  or           a5, t0, gp
                  div          s0, t5, tp
                  c.ebreak;c.nop;
                  c.subw       a3, a4
                  mulhu        t4, s2, s4
                  csrrci       t6, 0x340, 0
                  lui          sp, 984506
                  c.mv         s5, s10
                  mulh         t4, s0, s5
                  divu         t4, t3, s3
                  sll          t3, s9, a1
                  c.srli       a1, 20
                  remuw        t5, s5, s7
                  c.subw       a5, a2
                  mulhsu       s1, a5, s3
                  c.li         s0, 21
                  bgeu         a5, a7, 2417f
                  addi         a2, a5, -245
                  c.sub        s0, a1
                  bge          s3, t6, 2422f
                  c.srli       a2, 29
                  csrrsi       sp, 0x340, 5
                  lui          t0, 427792
                  bne          t1, s5, 2428f
                  c.andi       a3, 21
                  csrrw        a1, 0x340, a3
                  sra          a0, s9, s1
                  remu         s4, a0, tp
                  addi         a3, a5, 1385
                  c.beqz       a4, 2423f
2417:             srl          a4, zero, a1
                  div          s11, s11, t0
                  sraw         a6, a4, gp
                  c.addi16sp   sp, -16
                  addw         sp, a0, t1
2422:             c.slli       a2, 18
2423:             c.addiw      t4, -1
                  rem          t0, s4, t6
                  slt          a7, a6, s3
                  fence.i
                  slliw        s1, a2, 14
2428:             mulh         s3, a3, s11
                  c.li         s8, 28
                  c.li         gp, -1
                  divu         a2, a1, a0
                  sllw         a2, a1, t0
                  mulw         s11, s3, t3
                  csrrs        s5, 0x340, s11
                  addi         s9, s2, -1933
                  c.ebreak;c.nop;
                  c.lui        tp, 20
                  c.srai       a5, 8
                  c.srli       a5, 9
                  mul          s2, a5, a0
                  c.addi4spn   a5, sp, 224
                  c.mv         s3, a2
                  c.addi16sp   sp, -16
                  c.addi16sp   sp, -16
                  srlw         s9, a3, s1
                  bne          t4, s1, 2448f
                  slli         s6, zero, 20
2448:             c.slli       s7, 17
                  c.subw       a4, a3
                  srl          s5, s10, s6
                  c.addiw      t4, -1
                  andi         gp, s7, 1102
                  auipc        s7, 68700
                  bne          s7, t2, 2460f
                  beq          sp, s3, 2464f
                  mulhsu       a2, t0, t5
                  c.addw       a0, a1
                  .4byte 0x00100073 # ebreak
                  addw         s1, s7, t4
2460:             c.or         s1, s0
                  fence.i
                  ori          s8, s5, -1173
                  sraw         t4, a2, zero
2464:             slliw        gp, s10, 21
                  mulhsu       sp, tp, a4
                  mulhsu       s6, s6, s5
                  c.lui        t3, 8
                  mulw         a1, s1, t0
                  csrrw        s6, 0x340, s8
                  c.xor        s0, s0
                  ori          s4, sp, 1206
                  addiw        t5, s8, 1514
                  fence.i
                  c.addi4spn   a1, sp, 816
                  slliw        s2, t4, 12
                  remu         a5, t2, s7
                  div          a2, a4, t0
                  mul          t0, a0, sp
                  add          zero, tp, a2
                  mul          a5, s11, s10
                  sltiu        a7, a0, -234
                  mulhu        t4, t0, s4
                  c.sub        a5, a1
                  srlw         t6, s9, a0
                  ori          a0, a6, -1770
                  divuw        s11, t0, a6
                  c.and        a2, a4
                  xor          a0, t6, s4
                  sraw         t5, t1, t1
                  c.addw       a0, a2
                  c.srli       a0, 19
                  csrrs        s7, 0x340, s3
                  slli         s3, t5, 38
                  sub          t3, s6, t2
                  c.nop
                  csrrc        s2, 0x340, s7
                  c.lui        s1, 24
                  .4byte 0x00100073 # ebreak
                  fence
                  c.lui        a7, 22
                  c.beqz       s0, 2505f
                  divu         s2, s6, a2
                  slti         a5, t6, 1615
                  c.addi4spn   a1, sp, 832
2505:             srlw         tp, s4, tp
                  c.addi       s9, 23
                  c.bnez       a5, 2513f
                  blt          ra, s6, 2528f
                  xori         tp, a0, 450
                  mul          a1, zero, a7
                  auipc        s8, 979312
                  and          s9, s1, a0
2513:             or           s2, s11, s3
                  c.nop
                  auipc        sp, 983924
                  c.and        a3, s0
                  c.xor        a0, a2
                  srliw        t6, a0, 17
                  c.addi16sp   sp, -16
                  srlw         s8, s7, s3
                  xori         a6, t2, -1556
                  remw         s4, s6, tp
                  slt          t5, t6, sp
                  sra          sp, gp, ra
                  bltu         sp, s7, 2538f
                  divu         s2, s7, a1
                  xor          s4, s11, a4
2528:             fence
                  sltiu        t6, s0, 1419
                  addw         a3, a5, a3
                  c.slli       gp, 15
                  c.slli       gp, 16
                  auipc        s6, 610174
                  slli         s10, a1, 63
                  srli         t4, t2, 23
                  lui          s2, 336933
                  nop
2538:             c.add        s9, t3
                  subw         t3, t6, a6
                  or           a5, a1, a2
                  c.addiw      s5, -1
                  slliw        a5, t4, 12
                  remw         s10, a7, s6
                  c.andi       a5, 21
                  slt          a0, s7, s1
                  c.addw       a4, a2
                  slt          sp, t0, a5
                  add          a6, zero, t2
                  c.srli       a0, 6
                  sra          t4, a7, t5
                  sra          gp, zero, s11
                  c.add        a1, s1
                  c.xor        a0, a1
                  mul          zero, s9, a7
                  beq          t5, a5, 2558f
                  subw         s10, tp, t2
                  c.and        a4, a0
2558:             ori          sp, t6, 1021
                  slliw        s2, t5, 19
                  srli         s11, a7, 48
                  andi         s9, t3, -1388
                  mulw         s4, s4, sp
                  sra          s10, s2, a2
                  auipc        a5, 435272
                  sub          a3, ra, sp
                  slt          sp, s9, a4
                  divu         t5, t1, t4
                  c.add        s1, s5
                  .4byte 0x00100073 # ebreak
                  csrrsi       a7, 0x340, 22
                  sltu         a4, t4, ra
                  nop
                  csrrwi       s4, 0x340, 10
                  csrrsi       s0, 0x340, 0
                  blt          tp, s5, 2595f
                  xori         tp, a6, 560
                  sraw         a3, s6, ra
                  sltu         a6, a5, s7
                  sltiu        t3, tp, -368
                  c.addi16sp   sp, 288
                  bltu         t4, t4, 2594f
                  xori         a5, t4, -1855
                  bge          a1, sp, 2587f
                  c.addw       a4, a0
                  c.addiw      gp, -1
                  bltu         s5, s0, 2598f
2587:             sll          a2, gp, s2
                  c.add        t6, t0
                  addiw        s10, t6, 686
                  sra          s0, s8, ra
                  c.and        a3, s0
                  add          s0, a4, t0
                  c.add        s4, a5
2594:             csrrs        a0, 0x340, s9
2595:             ori          a0, a4, -1177
                  c.addiw      s7, 28
                  andi         tp, t6, -957
2598:             slli         s0, zero, 51
                  divu         s8, s11, a4
                  lui          t0, 336970
                  slt          a4, t1, tp
                  slt          zero, s3, t2
                  c.bnez       a0, 2614f
                  c.lui        s7, 16
                  divw         a3, zero, sp
                  csrrci       t3, 0x340, 0
                  slliw        a1, a4, 30
                  srli         zero, t2, 48
                  rem          s5, a6, a7
                  c.srai       s1, 2
                  sub          a1, s2, a7
                  subw         t0, t2, a7
                  srliw        t6, s2, 15
2614:             remu         tp, t0, a0
                  srliw        t5, gp, 21
                  sllw         sp, a4, a4
                  srl          sp, a1, s9
                  slti         s10, t4, 684
                  c.li         a4, 1
                  rem          gp, t5, a3
                  xor          t6, s6, t4
                  slt          s1, t3, a5
                  c.or         s0, a1
                  csrrc        s0, 0x340, t1
                  sraiw        t5, t1, 0
                  c.add        s9, s3
                  c.addw       a4, a5
                  c.beqz       a3, 2639f
                  rem          s7, a1, a3
                  c.subw       s0, a3
                  c.addi       t4, 5
                  c.lui        a0, 5
                  csrrc        s5, 0x340, s4
                  c.srli       a4, 17
                  c.nop
                  c.srai       s1, 7
                  andi         s11, s8, -1213
                  srliw        s8, a4, 17
2639:             and          a7, a6, tp
                  c.addw       a5, a4
                  c.and        a0, s0
                  c.bnez       a4, 2659f
                  ori          t5, tp, -624
                  csrrwi       a3, 0x340, 5
                  .4byte 0x00100073 # ebreak
                  c.nop
                  bltu         s11, s10, 2660f
                  add          a7, t4, s1
                  add          t0, t5, s5
                  c.li         t0, -1
                  sltiu        t3, a7, -1629
                  beq          t5, s6, 2664f
                  mulw         t4, t1, s1
                  bge          s1, t2, 2672f
                  c.beqz       a4, 2664f
                  sra          s7, t6, t5
                  mulhu        t6, t6, a5
                  srl          s3, t1, t0
2659:             lui          s9, 589762
2660:             srai         s2, gp, 56
                  mulhsu       a4, s1, s10
                  c.slli       a4, 4
                  sra          a3, a2, a4
2664:             sraw         gp, s1, t1
                  auipc        s10, 66377
                  slt          a2, s1, s1
                  c.add        gp, a6
                  csrrs        gp, 0x340, t4
                  auipc        s1, 895580
                  c.lui        t6, 4
                  xor          a7, s9, a2
2672:             subw         s8, a5, t6
                  blt          s5, a4, 2680f
                  slliw        s7, a6, 9
                  csrrw        a5, 0x340, s5
                  bge          ra, a7, 2696f
                  and          s7, s5, a7
                  or           s7, t6, t2
                  c.srai       s1, 28
2680:             sltiu        s3, s9, -1329
                  c.mv         s0, a6
                  andi         a2, a3, 448
                  csrrc        a7, 0x340, s10
                  subw         s10, s6, s4
                  div          s7, a3, t4
                  csrrs        a3, 0x340, t3
                  beq          s1, s9, 2703f
                  xor          s8, a7, s9
                  c.add        a4, s7
                  c.and        a0, a1
                  mulhsu       sp, s4, a0
                  sltiu        t4, s2, -468
                  slli         a7, a0, 40
                  lui          s6, 171868
                  sltiu        s3, a7, 1929
2696:             c.and        a5, s1
                  srai         s9, s0, 11
                  divuw        gp, t5, gp
                  divu         t6, a6, zero
                  xori         a3, t6, 632
                  srl          a7, gp, s7
                  mul          t0, s0, s11
2703:             c.addi       a6, -1
                  srliw        a4, a2, 30
                  .4byte 0x00100073 # ebreak
                  .4byte 0x00100073 # ebreak
                  c.beqz       a0, 2723f
                  auipc        t4, 995093
                  c.beqz       a3, 2714f
                  c.subw       s0, a1
                  c.ebreak;c.nop;
                  addw         t5, sp, s10
                  and          s3, t4, t2
2714:             mulw         s5, s5, s2
                  c.lui        t5, 27
                  rem          sp, s1, a1
                  c.addiw      s4, -1
                  c.xor        a2, a3
                  divu         s7, s1, s0
                  srlw         s5, t5, t4
                  beq          s4, s5, 2724f
                  c.subw       a4, a1
2723:             c.and        a2, a1
2724:             xor          t3, t3, s4
                  srlw         zero, a5, s5
                  addi         a7, a6, 1995
                  divw         s5, s9, a3
                  mulhsu       t6, gp, s7
                  c.or         a3, a5
                  c.addw       a2, a1
                  csrrci       s1, 0x340, 0
                  addi         a0, s11, -52
                  fence.i
                  bltu         s8, a0, 2736f
                  c.slli       a7, 3
2736:             addw         s11, t3, s6
                  c.addi16sp   sp, 304
                  mulw         t4, s10, a1
                  sraw         a6, t1, gp
                  c.mv         s2, gp
                  or           s10, s11, t5
                  nop
                  mul          s11, a0, s7
                  divu         tp, a4, s10
                  mul          s2, s4, s9
                  csrrci       zero, 0x340, 0
                  beq          s3, s6, 2754f
                  divw         s5, s8, a6
                  divw         gp, zero, t1
                  add          a2, s0, s10
                  remuw        s0, zero, t4
                  addi         s8, t1, 287
                  srai         s8, s11, 49
2754:             sraiw        gp, tp, 1
                  bltu         t3, s4, 2773f
                  beq          s2, s9, 2760f
                  c.nop
                  slliw        t4, a3, 20
                  ori          s9, s0, 1950
2760:             and          t6, a6, tp
                  or           s11, zero, s9
                  slt          a5, gp, s11
                  sra          s5, t3, s2
                  bne          ra, a1, 2771f
                  fence
                  nop
                  remw         s9, gp, t0
                  c.or         s1, a0
                  c.and        s1, a1
                  srli         a0, s11, 42
2771:             nop
                  sllw         a7, s4, a0
2773:             sraw         s7, s1, s11
                  auipc        s3, 487037
                  c.beqz       a2, 2787f
                  c.xor        a2, a2
                  xori         s9, s9, 375
                  ori          zero, t4, 1440
                  srli         a2, a5, 23
                  divuw        s1, a4, a4
                  srli         a2, t5, 22
                  c.addi16sp   sp, -16
                  slt          t6, s3, s9
                  remuw        a5, t3, t4
                  lui          s10, 641674
                  c.addi       sp, -1
2787:             mul          t3, a0, s11
                  mulhu        sp, s5, zero
                  c.beqz       a4, 2809f
                  nop
                  mulhsu       t5, a2, s4
                  c.srli       a3, 22
                  c.ebreak;c.nop;
                  divuw        a5, t2, s7
                  srai         t4, t0, 18
                  divuw        t6, a1, s8
                  sraw         a7, gp, s1
                  fence
                  srai         s8, s10, 44
                  sltiu        s1, s0, 1152
                  c.lui        s8, 22
                  mulhu        s3, t0, s1
                  auipc        t0, 821486
                  nop
                  div          t0, s2, a0
                  divw         s6, s5, t5
                  fence
                  c.srli       a1, 30
2809:             c.and        s0, s0
                  addi         s2, s4, 1171
                  srli         s10, s4, 45
                  c.beqz       a1, 2816f
                  csrrci       a5, 0x340, 26
                  slti         s1, t4, 754
                  andi         a2, t4, -789
2816:             sltu         t0, s6, s6
                  c.beqz       s0, 2823f
                  slliw        s2, s11, 2
                  c.or         a2, a4
                  c.and        a3, a2
                  slt          s7, a6, t2
                  c.addi       a1, -1
2823:             addi         s5, s1, -1870
                  c.lui        s4, 7
                  remu         a0, t3, a7
                  divuw        a6, ra, t2
                  sraiw        tp, sp, 5
                  sllw         s9, a7, a4
                  srl          a7, s0, a7
                  bne          s2, s2, 2833f
                  c.nop
                  c.addiw      gp, -1
2833:             beq          ra, s1, 2836f
                  sll          a1, t4, t1
                  srlw         s5, s10, sp
2836:             addw         s8, a0, s1
                  c.addi       s7, 7
                  c.xor        s0, s0
                  csrrci       a5, 0x340, 13
                  c.bnez       a2, 2854f
                  and          a3, s9, s4
                  remw         tp, a4, t5
                  sraiw        a6, s7, 4
                  or           s6, s1, t2
                  and          t3, s2, s5
                  c.li         s5, 28
                  divw         s2, t0, t2
                  c.srai       s0, 24
                  srli         a7, s7, 43
                  c.ebreak;c.nop;
                  c.subw       s1, a4
                  mul          t5, zero, zero
                  blt          zero, s9, 2866f
2854:             and          s0, t1, a4
                  divuw        t4, t1, a3
                  slli         t0, s11, 17
                  c.srai       a1, 27
                  nop
                  slti         s1, t6, -1227
                  bltu         a1, s9, 2876f
                  csrrc        zero, 0x340, ra
                  srl          s11, a5, t1
                  nop
                  c.addw       a1, s1
                  c.add        s0, a7
2866:             blt          s11, t5, 2879f
                  c.addiw      a1, -1
                  srliw        s7, gp, 16
                  sll          s9, t5, t4
                  sraw         s6, s10, a7
                  sllw         s8, t3, s6
                  bge          s0, a5, 2873f
2873:             srai         a4, s6, 63
                  mul          tp, s2, s9
                  mul          a7, s6, s0
2876:             mul          gp, a3, s8
                  bge          s9, s2, 2886f
                  csrrw        a4, 0x340, s11
2879:             remu         s8, t6, a0
                  sltu         tp, a1, ra
                  or           s1, t1, s3
                  srlw         a7, a5, s5
                  sltu         t4, a4, s3
                  remuw        a2, s0, a5
                  fence
2886:             csrrsi       gp, 0x340, 0
                  csrrci       s1, 0x340, 6
                  csrrci       a6, 0x340, 0
                  c.or         a5, a4
                  c.or         a2, a0
                  c.andi       a3, -1
                  c.and        s0, a3
                  add          t5, s9, s8
                  c.xor        s0, s0
                  fence
                  c.and        a2, a2
                  remw         a3, a0, t2
                  csrrci       s10, 0x340, 0
                  c.slli       s7, 24
                  andi         s5, zero, 1696
                  subw         s7, a4, a5
                  or           t3, t2, a7
                  c.srai       a0, 4
                  addw         s1, t0, s11
                  c.mv         s4, ra
                  srliw        t0, sp, 23
                  c.subw       s1, a1
                  addi         a0, a2, -1787
                  csrrci       sp, 0x340, 0
                  sltu         a4, a6, zero
                  sltu         s8, a3, t1
                  c.andi       a1, -1
                  slti         a6, t2, -639
                  c.li         s6, 21
                  c.mv         t0, a3
                  c.addiw      s4, -1
                  c.addi       gp, 11
                  c.srai       a5, 8
                  addw         t5, s0, t1
                  add          t4, a7, sp
                  c.addi       s9, 26
                  slli         a5, t4, 13
                  sra          s1, s8, ra
                  .4byte 0x00100073 # ebreak
                  slli         zero, s6, 39
                  srli         a2, a5, 14
                  mulw         s7, s1, s1
                  .4byte 0x00100073 # ebreak
                  c.srli       a2, 9
                  remw         zero, s7, s2
                  c.addi       t3, -1
                  srliw        s4, s0, 17
                  c.add        s9, sp
                  srli         s11, tp, 56
                  slt          s1, t3, s7
                  csrrc        a3, 0x340, t6
                  csrrsi       a7, 0x340, 24
                  c.ebreak;c.nop;
                  mulw         t0, t6, s7
                  beq          t0, tp, 2960f
                  c.subw       a2, a2
                  srli         a3, sp, 40
                  srlw         s9, s7, s4
                  divw         zero, t1, gp
                  c.li         t3, 4
                  srli         s7, s0, 55
                  addiw        a1, s7, -1757
                  divu         tp, t2, t0
                  auipc        s11, 942114
                  c.sub        a4, s0
                  c.ebreak;c.nop;
                  and          a5, a1, s4
                  sllw         s1, t1, zero
                  srai         t4, ra, 41
                  c.subw       a4, a5
                  .4byte 0x00100073 # ebreak
                  remw         zero, s9, t4
                  ori          s6, s6, 351
                  blt          s3, gp, 2976f
2960:             nop
                  la           t5, region_0+1573 #start riscv_load_store_rand_instr_stream_17
                  c.addw       s1, a0
                  sb           a6, -217(t5)
                  c.xor        a5, a0
                  remuw        s3, t4, t6
                  c.addiw      s8, 2
                  lbu          s4, -13(t5)
                  addw         t6, a4, sp
                  sb           sp, 214(t5)
                  subw         t0, a5, s0
                  c.andi       a1, -1
                  lbu          t0, 117(t5)
                  lhu          zero, 29(t5)
                  lb           a1, 182(t5)
                  xori         tp, a2, 1175
                  slliw        a5, s0, 0
                  sb           t6, 27(t5)
                  lh           gp, -229(t5)
                  lb           a0, -148(t5)
                  sb           s8, -145(t5)
                  lbu          s3, -54(t5)
                  andi         a5, tp, -1382
                  lb           s6, -111(t5)
                  csrrs        s0, 0x340, t3
                  c.addi4spn   s0, sp, 304
                  lbu          s8, 168(t5)
                  lb           s1, 160(t5)
                  slliw        s9, t1, 28
                  sllw         zero, s4, s7
                  sb           t3, -78(t5)
                  xor          a0, s3, tp
                  lwu          s0, 11(t5)
                  sh           s10, -185(t5)
                  mulw         a0, a6, a2
                  add          s0, t4, t5
                  slli         t6, a3, 38
                  fence
                  divu         s8, s4, t5
                  mulhu        s5, a0, s4
                  sh           a5, -175(t5) #end riscv_load_store_rand_instr_stream_17
                  sltu         s10, t2, s7
                  and          t5, s4, s4
                  add          s6, a6, s3
                  csrrsi       s8, 0x340, 0
                  sll          s7, a6, t2
                  mulh         sp, t2, a7
                  c.srai       a1, 13
                  remw         s7, s6, s6
                  mulhsu       s6, ra, zero
                  nop
                  c.ebreak;c.nop;
                  srai         s6, ra, 38
                  mulh         s5, t0, s1
                  mulh         t6, a7, s6
                  beq          s6, a6, 2986f
2976:             sraw         a3, a7, s2
                  mul          s9, a2, s9
                  remu         a4, t6, sp
                  srlw         t4, sp, a0
                  add          a5, zero, s5
                  mulhu        zero, tp, t3
                  remw         a5, a0, zero
                  or           tp, s11, s3
                  c.subw       a0, a2
                  slt          s3, s11, s7
2986:             remu         s1, s3, t1
                  c.li         s2, 5
                  auipc        a1, 531801
                  c.nop
                  c.addiw      s3, -1
                  slti         a4, ra, -306
                  c.subw       a3, a0
                  c.subw       s1, a3
                  mulh         a6, s4, a4
                  remw         s0, s8, a2
                  c.li         t4, -1
                  sltu         zero, tp, s6
                  c.subw       a2, s0
                  csrrsi       a1, 0x340, 0
                  divu         s6, t2, s9
                  blt          gp, a7, 3014f
                  csrrw        a0, 0x340, a0
                  srl          a6, s2, s1
                  and          s10, t4, s5
                  c.or         a2, a0
                  .4byte 0x00100073 # ebreak
                  slt          a5, a6, a3
                  sll          t3, t2, s9
                  remw         t4, s9, s4
                  c.addiw      a2, -1
                  sraiw        s6, sp, 5
                  sllw         a2, s1, s7
                  c.bnez       a5, 3019f
3014:             mulhsu       s5, zero, t1
                  c.addi       s6, -1
                  sll          a4, t4, a5
                  or           t0, sp, s11
                  remuw        a3, s1, zero
3019:             xori         t6, s0, 1559
                  rem          s8, s8, s10
                  c.beqz       a2, 3030f
                  divu         s6, s0, t2
                  mulh         s3, s1, ra
                  c.nop
                  c.addiw      s1, -1
                  bne          a1, s8, 3042f
                  xori         s0, s11, -333
                  csrrwi       s1, 0x340, 27
                  subw         a4, s0, t4
3030:             sub          s10, t4, a2
                  c.slli       a7, 28
                  srli         s6, a0, 40
                  csrrci       a7, 0x340, 31
                  c.mv         a1, s5
                  srliw        a0, a6, 21
                  c.sub        a2, a3
                  c.mv         a7, s1
                  .4byte 0x00100073 # ebreak
                  c.subw       a0, s0
                  divuw        s5, a6, s11
                  csrrc        s2, 0x340, s5
3042:             mulw         s3, s10, s4
                  c.srli       a1, 6
                  c.sub        a3, a0
                  addw         t5, t1, a1
                  add          t6, ra, tp
                  ori          s9, t4, 1240
                  srai         s9, a5, 57
                  sltiu        s7, sp, -837
                  sll          a5, a2, gp
                  addi         t0, s8, -717
                  sraw         a6, s8, s3
                  c.srai       a3, 15
                  srl          tp, a7, s6
                  mulhu        t5, gp, sp
                  sllw         s2, t0, a1
                  remw         tp, a4, s6
                  c.srli       a1, 18
                  remu         s0, t0, t6
                  fence
                  csrrw        s1, 0x340, a4
                  c.addiw      a0, 30
                  remw         s6, a1, a7
                  addw         a1, t1, t6
                  mulh         s5, a0, t1
                  divuw        a6, s5, a0
                  auipc        a7, 959254
                  remuw        a5, a4, s5
                  csrrci       t4, 0x340, 0
                  c.addw       s1, a0
                  c.addw       s0, a5
                  c.or         s0, a4
                  addi         a4, s1, 133
                  ori          tp, s9, 1482
                  c.addi16sp   sp, -16
                  c.slli       s6, 24
                  mul          t3, t6, sp
                  bltu         t4, t1, 3094f
                  bltu         s4, t6, 3091f
                  bne          a4, s8, 3085f
                  remu         s11, a4, sp
                  c.ebreak;c.nop;
                  c.andi       a2, 14
                  c.andi       a2, 31
3085:             c.addi16sp   sp, 16
                  c.xor        a3, a3
                  nop
                  divuw        s0, zero, a0
                  srl          s6, a4, a4
                  c.mv         a5, a3
3091:             xor          s1, t1, ra
                  add          tp, s8, t2
                  c.slli       s1, 13
3094:             c.bnez       a2, 3105f
                  c.lui        s10, 3
                  sltiu        a2, t2, 118
                  sllw         a4, s10, t6
                  slliw        s3, gp, 17
                  mulhsu       s6, t6, t0
                  fence.i
                  slt          a3, t2, a7
                  c.addi4spn   a5, sp, 336
                  c.addi16sp   sp, 336
                  sll          zero, ra, s1
3105:             srl          t5, t0, s5
                  sub          tp, t6, t0
                  ori          a7, t6, -1437
                  add          s6, zero, a1
                  .4byte 0x00100073 # ebreak
                  addiw        a0, s6, 1692
                  c.srai       a1, 7
                  c.addiw      tp, 0
                  addi         t6, s5, 1060
                  add          t4, sp, a3
                  divw         a6, gp, a5
                  slt          a4, s0, s4
                  sra          s8, s8, s9
                  c.srai       a4, 20
                  c.lui        s3, 9
                  ori          zero, t3, 2020
                  c.and        a5, a2
                  c.xor        a1, a5
                  remw         s1, tp, s4
                  srli         a3, s7, 58
                  sltu         a1, s9, a2
                  c.li         s10, 3
                  xor          s3, s5, s7
                  remu         s6, a3, t4
                  mulhu        s3, t6, a4
                  csrrc        s5, 0x340, tp
                  divuw        s10, t1, a2
                  c.and        a0, s0
                  divuw        s4, t3, a7
                  .4byte 0x00100073 # ebreak
                  srliw        t0, s2, 13
                  addiw        t6, a1, -1315
                  sraiw        t5, a5, 14
                  srliw        zero, s3, 2
                  la           sp, region_1+608 #start riscv_hazard_instr_stream_11
                  lbu          a5, 55(sp)
                  divw         a5, s10, t5
                  lbu          a1, -6(sp)
                  sh           a6, -44(sp)
                  lbu          a6, 1(sp)
                  sub          s10, s3, a1
                  srai         s3, a5, 7
                  lbu          a1, 13(sp)
                  lb           s3, -45(sp)
                  lbu          a1, -27(sp)
                  c.sub        a1, a5
                  sraiw        a6, a6, 26
                  sb           s10, -36(sp)
                  sb           s10, -40(sp)
                  sb           s10, 15(sp)
                  lbu          s10, -21(sp)
                  lb           a1, 25(sp)
                  sb           t5, 6(sp)
                  csrrc        a6, 0x340, s10
                  lb           a5, -36(sp)
                  or           a6, a1, s10
                  c.subw       a1, a5
                  c.addi       a6, 2
                  sb           a6, -60(sp)
                  csrrs        a1, 0x340, a5
                  or           a5, a1, a5
                  c.ebreak;c.nop;
                  csrrsi       a1, 0x340, 0
                  mul          t5, s3, a5
                  sb           a5, -56(sp)
                  sb           a6, -11(sp)
                  c.srai       a5, 12
                  c.srai       a5, 17
                  c.sub        a5, a1
                  sb           s3, 47(sp)
                  c.swsp       s3, 36(sp)
                  c.swsp       s10, 4(sp)
                  lbu          s3, 1(sp)
                  mulhsu       s3, a6, t5
                  lbu          a6, 14(sp)
                  sraw         s3, a5, a5
                  addi         a6, s3, -394
                  lb           s10, 33(sp)
                  lb           t5, -18(sp)
                  srliw        a5, s3, 31
                  srli         s3, t5, 52
                  lbu          a5, 62(sp)
                  c.or         a5, a5
                  lbu          s3, -44(sp)
                  c.ebreak;c.nop;
                  lhu          s3, 6(sp) #end riscv_hazard_instr_stream_11
                  csrrw        sp, 0x340, a5
                  ori          a5, tp, -942
                  c.or         a4, s1
                  c.beqz       a4, 3162f
                  addw         s11, gp, s4
                  slti         s6, a7, 914
                  slt          s1, t0, a1
                  csrrsi       tp, 0x340, 30
                  slt          s11, s8, a5
                  c.srai       a2, 5
                  and          a7, s1, t5
                  c.or         s1, a1
                  bge          ra, s7, 3169f
                  csrrc        a7, 0x340, a1
                  c.sub        a3, s1
                  c.nop
                  c.andi       a5, 1
                  slti         sp, tp, -254
                  remw         a5, s9, s2
                  c.srli       a0, 1
                  sraiw        s5, tp, 14
                  sraw         s9, s2, s10
                  c.srli       a1, 25
3162:             nop
                  addi         s2, a2, 462
                  mul          a3, a7, s9
                  srliw        s7, a4, 29
                  and          a3, s0, gp
                  c.li         a0, 13
                  divuw        s7, a0, s0
3169:             .4byte 0x00100073 # ebreak
                  slliw        s0, a5, 2
                  bgeu         a4, s11, 3187f
                  addi         tp, t5, 973
                  andi         a6, s9, 1066
                  mulw         a1, gp, zero
                  srli         s4, t4, 45
                  csrrwi       sp, 0x340, 5
                  mulw         t5, s1, t4
                  c.srli       a5, 15
                  lui          a5, 997587
                  srl          a7, s5, s4
                  mulhsu       s3, s7, t2
                  c.addiw      s0, -1
                  sub          s0, a2, s4
                  divw         s1, s9, s2
                  c.mv         t0, s0
                  bltu         t6, t6, 3206f
3187:             bltu         s4, s10, 3205f
                  beq          s7, s3, 3201f
                  sraiw        t4, s3, 7
                  c.ebreak;c.nop;
                  sub          gp, s7, tp
                  xor          a5, a6, tp
                  csrrw        t5, 0x340, s9
                  divuw        t6, a6, gp
                  sltiu        sp, ra, -877
                  bltu         s10, a1, 3202f
                  srliw        t3, tp, 31
                  c.addi4spn   s0, sp, 688
                  sll          a4, t4, sp
                  c.lui        s2, 30
3201:             c.nop
3202:             remw         s9, t0, a7
                  csrrsi       t3, 0x340, 0
                  ori          a2, s4, 226
3205:             c.andi       a2, -1
3206:             csrrsi       a7, 0x340, 0
                  c.addi4spn   a2, sp, 736
                  or           s9, s5, t6
                  ori          a6, a3, -1757
                  srliw        s8, t5, 23
                  divu         a2, s0, tp
                  c.mv         tp, a3
                  lui          gp, 900144
                  slt          a4, a0, t2
                  sllw         s5, s8, s4
                  c.and        a0, a4
                  csrrw        t6, 0x340, a7
                  divuw        s3, a3, tp
                  srl          sp, s8, s4
                  lui          zero, 1007497
                  c.subw       a0, a1
                  remw         t5, s4, a7
                  srlw         s11, t0, t1
                  c.li         a1, 25
                  beq          t3, t6, 3238f
                  lui          s9, 1047280
                  mulh         s9, t3, a5
                  addiw        gp, t2, 1569
                  sllw         a4, s11, ra
                  remuw        s0, s1, s11
                  c.xor        s0, a3
                  csrrc        t5, 0x340, s8
                  c.xor        s1, a0
                  c.addi       a1, 31
                  c.ebreak;c.nop;
                  slli         sp, a7, 15
                  andi         a2, t1, 391
3238:             csrrc        a7, 0x340, a1
                  csrrs        s0, 0x340, s1
                  c.lui        tp, 1
                  c.bnez       a0, 3257f
                  sltiu        s3, s9, -1501
                  c.addiw      t0, -1
                  c.or         a0, a0
                  srliw        s3, a6, 19
                  c.mv         s10, t5
                  mulh         s11, t0, t0
                  bgeu         s9, s7, 3266f
                  beq          s11, ra, 3253f
                  divw         t6, s1, s2
                  sll          tp, s9, s3
                  c.addw       a3, a5
3253:             c.sub        a4, s0
                  bltu         s0, s3, 3265f
                  c.addi4spn   s1, sp, 656
                  c.addi       s0, 12
3257:             or           a2, s7, a5
                  addw         s3, t6, a5
                  fence.i
                  andi         s11, s5, 1079
                  div          s10, s11, s6
                  c.and        a1, a2
                  c.subw       a0, a4
                  bge          s5, s7, 3266f
3265:             beq          tp, s5, 3268f
3266:             c.addi       a4, -1
                  subw         tp, t4, s7
3268:             slti         a1, s0, -1703
                  slti         s6, a6, -1586
                  sub          zero, tp, a7
                  xori         t4, zero, 1525
                  c.slli       t5, 24
                  ori          a2, a4, 1997
                  csrrs        t3, 0x340, s4
                  c.srli       a2, 28
                  c.or         a0, s1
                  c.add        t3, s0
                  mulhu        t3, t2, a3
                  divu         s3, tp, t3
                  c.addiw      a3, -1
                  c.srli       a5, 4
                  sraiw        gp, t3, 22
                  beq          s7, a6, 3292f
                  srl          sp, s3, s6
                  c.lui        a3, 28
                  sub          t5, t2, s10
                  sllw         s8, zero, s4
                  fence
                  c.slli       a2, 16
                  addi         a0, a4, 1101
                  addi         t6, s10, 1604
3292:             c.or         a2, s0
                  div          s3, t1, a1
                  beq          zero, a2, 3297f
                  csrrc        s6, 0x340, t3
                  mulw         t0, tp, s0
3297:             bge          gp, s11, 3304f
                  nop
                  addw         s5, s2, s5
                  .4byte 0x00100073 # ebreak
                  c.sub        a5, s0
                  c.andi       a1, 6
                  bge          s6, a3, 3323f
3304:             addi         s8, tp, -2022
                  c.xor        s1, a5
                  xor          a2, t5, a6
                  blt          s4, s10, 3313f
                  slt          t4, t6, s6
                  mulhsu       s5, s8, s8
                  bge          t5, a0, 3319f
                  mulhu        t4, a7, s8
                  c.mv         s10, s0
3313:             lui          a4, 214882
                  blt          tp, zero, 3330f
                  remw         a0, a3, s4
                  sub          s0, a0, t4
                  c.subw       a3, s0
                  csrrw        s6, 0x340, s5
3319:             divu         a6, t3, s7
                  addw         a6, a6, s9
                  c.slli       s11, 21
                  c.andi       s0, 4
3323:             sltiu        a0, a0, -216
                  c.addw       s1, a0
                  la           gp, region_0+1167 #start riscv_hazard_instr_stream_19
                  slt          s9, s11, a4
                  c.andi       a4, 23
                  c.srai       a4, 23
                  sub          s9, s9, a4
                  sb           a4, -26(gp)
                  rem          a7, a4, s9
                  sltu         s9, a7, a4
                  sraiw        s11, a4, 28
                  lb           s9, -40(gp)
                  csrrs        a4, 0x340, t0
                  csrrs        a7, 0x340, t0
                  lb           a4, -27(gp)
                  sb           t0, 43(gp)
                  xori         a4, t5, -430
                  addw         a7, s9, a7
                  lb           t0, -24(gp)
                  rem          a4, t0, s9
                  lb           t5, 56(gp)
                  mulhu        t5, a7, t5
                  divw         s11, t5, t5
                  sb           s11, 29(gp)
                  div          a7, a4, t5
                  sb           t0, 3(gp)
                  mulhsu       t5, s9, t5
                  lbu          s11, -64(gp)
                  sltu         t5, a7, a4
                  xor          s9, s9, a4
                  addi         a4, s11, -205
                  lb           t5, 16(gp)
                  c.mv         t5, t0
                  c.addi       a7, 19
                  fence.i
                  remuw        t0, s9, s9
                  lbu          s9, -19(gp)
                  xor          a7, a7, t0
                  lbu          s11, -29(gp)
                  and          a4, s9, a4
                  nop
                  srl          t0, t5, s11
                  lh           s11, -55(gp) #end riscv_hazard_instr_stream_19
                  slt          s5, t6, a1
                  bltu         s9, tp, 3346f
                  c.beqz       s1, 3341f
                  remuw        s6, a4, t0
                  sraw         a6, t2, t1
3330:             mulh         a0, a7, s0
                  c.addi       s10, 29
                  c.slli       a5, 18
                  nop
                  rem          zero, s5, s10
                  bgeu         t4, sp, 3342f
                  andi         a7, s10, 1405
                  csrrsi       a1, 0x340, 0
                  c.add        t0, s3
                  sll          s4, s9, sp
                  remw         a5, s1, ra
3341:             c.mv         s3, a2
3342:             srai         zero, t2, 45
                  sll          a0, t3, sp
                  sraiw        t0, s3, 19
                  sraw         zero, s1, s3
3346:             c.beqz       a5, 3358f
                  divu         t4, sp, s3
                  rem          s2, a0, a1
                  blt          s10, s4, 3354f
                  c.addi4spn   a0, sp, 480
                  c.nop
                  bge          ra, t2, 3356f
                  add          t0, t5, a3
3354:             addw         gp, ra, s8
                  c.or         a1, a1
3356:             c.addi       a0, 29
                  sltiu        s4, t0, -69
3358:             c.srli       a1, 24
                  c.ebreak;c.nop;
                  c.add        a4, s6
                  srli         t0, a6, 24
                  lui          t0, 864481
                  srli         a4, t1, 35
                  c.andi       a0, 23
                  slt          s2, s3, tp
                  remu         a5, t4, t2
                  c.slli       t4, 28
                  ori          tp, t3, 321
                  fence
                  beq          a6, s3, 3371f
3371:             c.mv         t6, ra
                  sltiu        gp, a5, -39
                  c.li         s4, -1
                  bge          s11, t4, 3391f
                  c.srli       a5, 10
                  nop
                  bge          zero, s2, 3390f
                  csrrsi       t6, 0x340, 18
                  divw         a1, s7, s4
                  ori          a0, s8, -48
                  divuw        s7, zero, t2
                  and          s10, t3, t3
                  xor          s6, s0, a7
                  xor          s7, t6, t4
                  sraiw        s4, t5, 4
                  csrrw        s4, 0x340, s6
                  c.addi4spn   s1, sp, 240
                  addi         a2, a4, 956
                  remw         s0, t3, t3
3390:             c.subw       a0, s0
3391:             csrrwi       s10, 0x340, 30
                  sllw         s11, t5, t3
                  remw         t5, a5, tp
                  sra          a4, t5, s9
                  c.beqz       a0, 3406f
                  c.addw       a1, a0
                  slliw        s8, a6, 17
                  c.li         a1, -1
                  remw         a1, s10, s8
                  csrrsi       s0, 0x340, 11
                  rem          s0, a0, t3
                  sub          t3, s6, a0
                  c.or         a0, a2
                  c.addiw      s5, -1
                  blt          t2, tp, 3417f
3406:             mulhu        zero, gp, s1
                  srlw         a4, s8, a4
                  nop
                  remuw        gp, a1, t3
                  c.subw       a4, s0
                  c.slli       s8, 4
                  rem          tp, t1, a1
                  mulhu        a2, s1, t3
                  bltu         a3, s0, 3432f
                  c.bnez       a1, 3422f
                  c.srli       a0, 23
3417:             mulw         s2, s3, s9
                  beq          s3, a7, 3423f
                  blt          t4, tp, 3428f
                  c.mv         gp, s1
                  c.beqz       a2, 3430f
3422:             .4byte 0x00100073 # ebreak
3423:             divw         s11, s10, s10
                  sra          s11, sp, ra
                  csrrwi       t3, 0x340, 11
                  srl          s10, s5, s4
                  c.or         s1, s0
3428:             and          a4, t1, s2
                  mulhsu       t4, s2, s9
3430:             c.xor        a2, a4
                  bne          a0, t4, 3448f
3432:             sltiu        t3, tp, 377
                  remuw        s6, s0, t5
                  divw         s10, sp, s2
                  srl          zero, t4, s0
                  c.lui        tp, 7
                  c.slli       a7, 4
                  c.addi4spn   a2, sp, 640
                  sltu         s11, t4, t2
                  c.slli       s7, 15
                  mulw         s0, tp, t5
                  c.addi16sp   sp, 400
                  c.mv         t3, s7
                  c.lui        s2, 31
                  sll          tp, a0, t4
                  add          s4, s5, t5
                  .4byte 0x00100073 # ebreak
3448:             sltiu        a2, sp, -170
                  c.or         a0, s1
                  divuw        sp, a7, s7
                  c.bnez       a2, 3471f
                  xor          s1, s2, s6
                  la           sp, region_1+1277 #start riscv_load_store_rand_instr_stream_0
                  remw         a0, ra, t5
                  lui          s7, 18664
                  sh           a7, -175(sp)
                  sh           s0, -3(sp)
                  addiw        s8, s1, -212
                  sb           s10, -228(sp)
                  sub          s2, zero, s7
                  c.srli       a0, 13
                  sb           s2, 116(sp)
                  sraw         a4, t0, t3
                  csrrw        t6, 0x340, a1
                  c.slli       s10, 28
                  lhu          t4, 19(sp)
                  lbu          t4, 228(sp)
                  lb           s7, -248(sp)
                  sb           s9, -106(sp)
                  slt          s3, s10, t2
                  sb           sp, -142(sp)
                  or           s9, t0, a7
                  lhu          a0, 1(sp)
                  c.slli       s7, 23
                  lbu          a2, 126(sp)
                  srl          s5, s6, s8
                  auipc        s11, 840458
                  div          zero, a3, t0
                  slti         s7, t0, 109
                  c.srai       a3, 3
                  srl          tp, a4, s11
                  sh           s0, 81(sp)
                  sh           t1, 241(sp)
                  .4byte 0x00100073 # ebreak
                  lb           t4, 55(sp)
                  c.ebreak;c.nop;
                  sllw         s8, s3, ra
                  csrrsi       t3, 0x340, 0
                  lbu          s5, 88(sp)
                  lhu          t6, 9(sp)
                  c.or         a5, s0
                  sltiu        s9, s11, -1433
                  sb           s5, 238(sp)
                  lbu          a5, -84(sp) #end riscv_load_store_rand_instr_stream_0
                  csrrw        t6, 0x340, t0
                  c.lui        gp, 16
                  c.or         s1, a2
                  fence
                  bge          s3, s3, 3460f
                  c.addi16sp   sp, -16
                  c.li         t6, -1
3460:             div          s6, a6, a4
                  srlw         s6, s9, tp
                  sltiu        s3, a2, 1524
                  divw         a0, tp, ra
                  mulh         a4, s7, s4
                  sraiw        s7, s6, 14
                  sra          s5, s3, s11
                  addiw        a6, a1, 474
                  c.and        a4, a0
                  mulh         t5, s8, zero
                  remu         tp, tp, a7
3471:             c.nop
                  c.sub        a5, a1
                  bge          gp, a3, 3485f
                  mulhu        a4, t5, a5
                  remw         s5, a2, s8
                  srlw         t5, a1, a2
                  csrrwi       t3, 0x340, 4
                  c.srli       a1, 4
                  slti         s4, s9, 1627
                  slli         s9, t6, 0
                  rem          a6, a1, tp
                  slliw        tp, t1, 5
                  sraiw        a1, a1, 1
                  c.addw       s0, a3
3485:             .4byte 0x00100073 # ebreak
                  csrrsi       a3, 0x340, 0
                  blt          s8, tp, 3499f
                  csrrc        s5, 0x340, t1
                  blt          s2, t5, 3502f
                  bge          s9, s7, 3501f
                  sub          t6, a1, t1
                  mul          s9, t3, s1
                  sltu         a5, tp, ra
                  c.xor        a4, a5
                  sraw         a1, a4, s0
                  srl          sp, s8, a1
                  slt          zero, t0, s3
                  srai         a5, zero, 57
3499:             sub          s8, a5, a2
                  remw         s2, a6, s0
3501:             csrrwi       s4, 0x340, 24
3502:             mul          a5, a3, s10
                  c.addw       s0, a5
                  mulhu        s3, t0, s3
                  bne          t3, a3, 3508f
                  ori          s8, a1, 579
                  srl          a3, a2, a6
3508:             remw         sp, a5, t4
                  mulh         s1, a1, zero
                  c.xor        a5, a5
                  add          t3, a2, s9
                  sraw         s0, sp, a3
                  c.bnez       s0, 3517f
                  c.andi       a0, 14
                  srliw        s11, tp, 2
                  c.srli       s1, 18
3517:             c.addi4spn   a2, sp, 112
                  c.srai       a5, 13
                  sltiu        a0, s9, 2046
                  c.ebreak;c.nop;
                  and          a3, t2, a4
                  c.srai       a1, 19
                  c.nop
                  bne          s7, t6, 3542f
                  slliw        s4, t3, 16
                  mulw         zero, s11, t3
                  c.subw       a1, a1
                  remw         s11, s9, a0
                  sltu         t6, s4, t1
                  bltu         t0, t0, 3536f
                  addw         a0, s2, a0
                  c.subw       s0, a2
                  .4byte 0x00100073 # ebreak
                  mulh         zero, s3, s6
                  divu         s7, sp, s10
3536:             remu         a6, a1, s10
                  srl          a6, s6, s6
                  divuw        a4, a7, a4
                  csrrsi       s6, 0x340, 0
                  srai         a4, t1, 16
                  sraw         s8, s0, s11
3542:             div          s2, a5, s6
                  c.addi16sp   sp, 368
                  sltu         s2, gp, s9
                  and          s1, s7, s10
                  csrrwi       s10, 0x340, 25
                  c.addw       a4, a2
                  divu         a6, s10, t0
                  c.addi4spn   a0, sp, 160
                  csrrci       a6, 0x340, 0
                  csrrwi       s0, 0x340, 31
                  c.ebreak;c.nop;
                  c.addw       a0, s0
                  add          sp, a7, a5
                  csrrs        s11, 0x340, gp
                  sraiw        t0, zero, 9
                  sll          s6, s0, s11
                  divu         s3, s6, a0
                  srlw         s5, t1, a4
                  c.lui        a1, 8
                  mulh         s8, t1, s10
                  csrrci       t0, 0x340, 1
                  xor          s2, tp, a5
                  sll          a1, tp, s10
                  c.li         t0, 29
                  c.addi4spn   s0, sp, 608
                  mulhsu       s10, t0, zero
                  add          s6, s10, s9
                  c.li         a7, 13
                  div          sp, gp, s7
                  csrrc        s11, 0x340, gp
                  csrrs        s5, 0x340, s5
                  xor          s10, t1, s6
                  sraw         s5, t5, a7
                  slli         a4, a1, 5
                  srl          a6, t1, t2
                  nop
                  srli         a6, a7, 34
                  sra          t0, a6, tp
                  auipc        a4, 972886
                  mulw         s8, a2, t2
                  srliw        a1, s1, 13
                  remw         s6, s10, a3
                  fence.i
                  lui          t4, 359854
                  c.addiw      a1, 15
                  fence
                  mul          a3, s0, s4
                  ori          zero, a0, 719
                  remw         tp, s7, gp
                  c.slli       s1, 6
                  sub          a1, ra, t6
                  srliw        s5, s7, 17
                  sra          t6, s7, a7
                  c.addiw      s11, 15
                  c.sub        s0, a2
                  c.subw       a1, a3
                  c.or         a3, s0
                  sll          t6, t1, t0
                  csrrsi       a6, 0x340, 0
                  c.and        a5, s0
                  ori          s11, s6, -517
                  c.addiw      s1, 22
                  c.addi       s1, 20
                  c.beqz       s0, 3611f
                  addi         a5, s0, 168
                  xori         a2, a4, 637
                  xor          t6, t5, a3
                  c.addiw      sp, 15
                  addw         a2, s8, s9
3611:             c.addi       s5, -1
                  csrrc        s2, 0x340, a1
                  remu         s5, s8, s2
                  bltu         t2, a4, 3630f
                  nop
                  slti         s2, sp, 1069
                  csrrwi       a6, 0x340, 11
                  c.srai       a3, 5
                  slt          s1, t2, gp
                  bgeu         t5, a4, 3640f
                  blt          sp, t3, 3632f
                  slti         a2, s6, 1048
                  remuw        s1, a7, s4
                  sltu         a2, a4, zero
                  csrrs        a4, 0x340, s2
                  remu         s7, s3, a0
                  c.andi       a4, -1
                  bne          t3, sp, 3644f
                  bgeu         gp, a7, 3630f
3630:             mulw         a7, a0, t4
                  c.sub        s0, a4
3632:             remw         s8, a2, s0
                  c.addi16sp   sp, 144
                  mulw         s11, a3, a0
                  c.sub        a4, s1
                  mulhu        a5, s6, s8
                  remw         s5, gp, a4
                  csrrsi       a3, 0x340, 0
                  beq          t5, s7, 3652f
3640:             srliw        s7, s2, 24
                  mulw         zero, a4, gp
                  c.sub        a4, a1
                  sra          a6, t2, a5
3644:             beq          s3, t0, 3658f
                  and          t6, s6, s6
                  lui          a2, 735006
                  and          t0, t6, a5
                  divuw        s11, s5, s5
                  sllw         s7, zero, s0
                  slti         a5, s10, -769
                  c.xor        a1, a3
3652:             addi         t0, a2, 1093
                  c.bnez       a5, 3669f
                  csrrs        a0, 0x340, t1
                  slti         a3, t2, 257
                  and          s3, sp, a2
                  c.bnez       a3, 3670f
3658:             csrrwi       a0, 0x340, 13
                  xori         t4, s4, -450
                  bge          t5, s0, 3662f
                  c.lui        s6, 15
3662:             .4byte 0x00100073 # ebreak
                  and          s11, a0, s2
                  c.srli       s0, 17
                  csrrci       a3, 0x340, 0
                  nop
                  c.li         s11, 14
                  nop
3669:             c.add        t3, a4
3670:             c.slli       a3, 16
                  bgeu         zero, s3, 3691f
                  c.addi16sp   sp, 192
                  or           a3, t4, s9
                  c.ebreak;c.nop;
                  bge          s0, s5, 3679f
                  sltiu        s5, s3, -1683
                  rem          s4, s7, s8
                  c.addi16sp   sp, -16
3679:             srl          s5, a2, t2
                  c.srli       a5, 31
                  c.addw       s1, a4
                  csrrsi       s6, 0x340, 0
                  addiw        s2, sp, -1489
                  bgeu         s4, s9, 3691f
                  sltiu        a4, a2, 289
                  sra          s3, gp, a5
                  c.srli       a4, 3
                  c.mv         s2, s3
                  c.subw       a5, a2
                  mulhu        tp, s2, t3
3691:             slliw        s10, s8, 15
                  ori          t6, t2, -1904
                  xori         s6, s3, -104
                  fence
                  csrrc        a7, 0x340, s10
                  c.and        a1, s1
                  c.slli       a5, 27
                  c.andi       a0, -1
                  remuw        s5, sp, gp
                  srl          a3, s1, s6
                  slti         tp, a0, -1762
                  csrrsi       a1, 0x340, 3
                  mulw         s2, s2, s2
                  srli         s6, a7, 35
                  add          s9, s2, s5
                  and          s5, t1, t2
                  sll          t0, a5, tp
                  addw         a2, zero, a4
                  c.and        a2, a1
                  sraw         sp, a0, s6
                  mulhsu       a0, s11, s6
                  auipc        a4, 106980
                  sllw         a7, t5, t6
                  c.subw       a5, s1
                  srli         s6, s2, 27
                  c.sub        a0, a3
                  sra          a5, gp, s11
                  csrrw        a0, 0x340, t5
                  c.addi16sp   sp, -16
                  sltu         sp, t6, a6
                  and          tp, a3, s5
                  mulhu        s10, s7, s1
                  csrrci       sp, 0x340, 0
                  mulw         gp, s5, tp
                  srli         a4, s1, 39
                  c.addiw      t5, 25
                  sra          a6, tp, s9
                  bne          s6, s5, 3741f
                  mulh         a1, s0, t2
                  mulw         s11, s4, s3
                  divuw        s7, s0, a6
                  mul          tp, a4, s4
                  div          s1, s11, s1
                  fence.i
                  remu         a2, s5, s6
                  srliw        s11, sp, 12
                  csrrci       s5, 0x340, 0
                  addiw        s10, t5, 1259
                  fence.i
                  .4byte 0x00100073 # ebreak
3741:             srl          s4, a7, s9
                  auipc        s10, 502431
                  bge          t6, s5, 3750f
                  sltiu        t4, s7, -225
                  c.xor        a1, a3
                  csrrsi       s1, 0x340, 0
                  fence.i
                  c.or         a4, a2
                  slt          s9, gp, s0
3750:             c.mv         s2, a2
                  .4byte 0x00100073 # ebreak
                  fence
                  sltu         a5, s5, s11
                  remuw        s8, gp, s6
                  c.xor        a4, a3
                  c.subw       a4, s1
                  csrrs        s2, 0x340, zero
                  sraiw        s11, a1, 23
                  fence.i
                  sltiu        a4, t6, 603
                  bge          t1, a1, 3781f
                  blt          t3, s10, 3771f
                  c.sub        a0, s1
                  csrrsi       a4, 0x340, 31
                  xori         s11, s9, -661
                  srliw        s5, t0, 20
                  srai         a6, s4, 9
                  sll          s9, s4, s7
                  csrrc        s3, 0x340, ra
                  srai         s1, sp, 21
3771:             divuw        a6, a4, tp
                  sraiw        s1, t5, 31
                  remw         s6, a6, a0
                  c.lui        a4, 12
                  bne          a5, t5, 3776f
3776:             slliw        s5, a5, 18
                  slliw        s2, tp, 12
                  mulhu        a1, t4, s3
                  slliw        s4, a0, 7
                  c.ebreak;c.nop;
3781:             fence
                  c.addi       s5, 13
                  c.or         a3, a0
                  divu         a7, a0, t2
                  ori          t0, s11, 1464
                  srli         a3, t2, 25
                  c.and        s1, a3
                  div          s5, s10, t2
                  sllw         t0, ra, t1
                  csrrsi       gp, 0x340, 17
                  c.mv         s0, t0
                  c.srai       a2, 3
                  mulhsu       zero, s10, s1
                  sltiu        sp, s3, -1293
                  c.bnez       a4, 3808f
                  c.sub        a2, a0
                  remu         gp, a7, s2
                  slliw        t3, a3, 12
                  c.beqz       s0, 3804f
                  mulh         a6, ra, t4
                  remw         a7, a4, s6
                  mulh         s6, s3, a4
                  csrrwi       s11, 0x340, 31
3804:             sltiu        s8, s11, 20
                  blt          s6, tp, 3822f
                  ori          s4, t2, 96
                  c.sub        a3, s1
3808:             addi         s11, t5, -1219
                  csrrc        a2, 0x340, zero
                  c.addi4spn   a2, sp, 864
                  addiw        a7, gp, 1576
                  c.bnez       a3, 3816f
                  andi         s3, a6, -893
                  csrrci       a3, 0x340, 0
                  c.addi       s9, -1
3816:             c.li         s10, -1
                  or           s8, t2, t5
                  sraiw        s7, s1, 6
                  blt          a2, ra, 3822f
                  bne          t0, t3, 3836f
                  c.beqz       a5, 3832f
3822:             c.beqz       a2, 3840f
                  xori         a2, s11, 911
                  csrrw        tp, 0x340, s1
                  srliw        s9, zero, 4
                  c.addi       s5, -1
                  bne          s1, s8, 3829f
                  sltiu        s1, a5, -568
3829:             slliw        a5, s1, 20
                  csrrsi       t3, 0x340, 0
                  divu         tp, s0, t5
3832:             c.and        a2, s0
                  divuw        s7, s7, a4
                  divu         a6, t1, gp
                  lui          a6, 564872
3836:             mulh         s1, a0, s3
                  c.ebreak;c.nop;
                  addi         a5, s8, 1292
                  div          s1, s6, a5
3840:             and          s4, s8, t5
                  remu         t4, gp, t3
                  xori         a0, a1, 1639
                  slt          s11, a3, s10
                  csrrwi       s2, 0x340, 17
                  sll          s2, a7, s1
                  slliw        gp, t5, 2
                  slt          a2, s5, s2
                  ori          a2, tp, -962
                  .4byte 0x00100073 # ebreak
                  andi         tp, s4, -1008
                  sraw         a2, s3, zero
                  slti         s7, t1, -1000
                  nop
                  sra          a1, t5, a6
                  mulhu        s11, sp, s7
                  remw         zero, a6, a0
                  mul          a4, gp, t6
                  sltiu        s0, t6, 1148
                  c.or         s0, a0
                  add          a3, t0, ra
                  mulh         s7, s0, a6
                  slt          s1, s4, a2
                  c.mv         s6, s5
                  c.addi16sp   sp, 320
                  divu         a3, s6, s5
                  slt          t4, a3, zero
                  addiw        zero, a3, 1144
                  srliw        a1, a2, 18
                  c.or         a1, a0
                  c.andi       s1, -1
                  rem          a3, a1, s3
                  c.addiw      a0, 28
                  c.or         a5, a4
                  sll          s10, t5, s10
                  bge          s3, a7, 3887f
                  c.nop
                  c.ebreak;c.nop;
                  lui          zero, 654356
                  csrrs        t6, 0x340, sp
                  divuw        t6, a6, a5
                  sltu         s1, a1, t0
                  and          s10, s5, s3
                  c.addi       gp, 19
                  sllw         sp, s3, tp
                  c.addi4spn   s0, sp, 560
                  remu         t4, sp, a0
3887:             mulh         a0, s8, t5
                  addiw        s2, s5, 989
                  c.addiw      s9, 16
                  srl          a3, s1, s5
                  add          a7, s1, s11
                  csrrci       s4, 0x340, 11
                  remu         s2, a7, s5
                  addw         s8, t2, a0
                  sltu         t0, a0, s3
                  c.addiw      a6, -1
                  blt          s11, t5, 3911f
                  slli         a4, t1, 14
                  csrrs        a3, 0x340, a0
                  mul          t5, a1, ra
                  c.addi4spn   a5, sp, 64
                  mulhu        t4, a5, a5
                  c.bnez       a1, 3923f
                  sraiw        t5, t3, 17
                  mulhsu       a1, a3, a4
                  mulh         a5, s8, s10
                  remu         t0, a3, a3
                  lui          a7, 589982
                  srli         s11, s5, 43
                  c.addw       a1, a5
3911:             csrrwi       zero, 0x340, 30
                  xor          s11, a5, a5
                  c.li         t3, -1
                  xori         gp, s6, 1749
                  rem          s10, s4, tp
                  c.beqz       s0, 3925f
                  c.addiw      a0, -1
                  blt          t3, s7, 3922f
                  sltiu        a2, zero, -396
                  addw         a1, a5, t3
                  slli         s6, sp, 61
3922:             c.li         a5, -1
3923:             srl          a6, t6, a0
                  c.nop
3925:             csrrci       t4, 0x340, 0
                  xor          s6, s3, s4
                  srli         s8, s5, 63
                  c.addw       a0, a0
                  srlw         t6, s4, t6
                  c.srai       a0, 18
                  csrrc        t3, 0x340, a6
                  c.addw       s0, a4
                  c.addw       s0, a3
                  la           s2, region_1+1094 #start riscv_load_store_hazard_instr_stream_7
                  lh           sp, -12(s2)
                  sh           s9, 0(s2)
                  lhu          s1, 0(s2)
                  sb           a3, 0(s2)
                  csrrwi       s6, 0x340, 8
                  sh           a3, 0(s2)
                  lh           s4, 0(s2)
                  srliw        sp, a2, 2
                  lbu          t6, 0(s2)
                  c.addi       s3, -1
                  sh           s2, 0(s2)
                  subw         s0, t3, s10
                  sb           t1, 0(s2)
                  sh           a4, 0(s2)
                  c.addw       a1, s1
                  add          s5, gp, a5
                  lb           tp, 0(s2) #end riscv_load_store_hazard_instr_stream_7
                  c.andi       a3, -1
                  srlw         a3, t6, t3
                  blt          sp, a5, 3956f
                  or           a4, s5, t4
                  rem          s4, sp, a7
                  or           s8, s1, a6
                  sra          zero, s2, s2
                  add          s0, gp, a4
                  remuw        a2, a6, t1
                  sraw         zero, s5, gp
                  mulhsu       a1, s3, zero
                  sll          s7, s9, sp
                  blt          tp, zero, 3964f
                  fence
                  remw         t3, s2, a0
                  c.srli       a0, 10
                  c.subw       a5, s1
                  and          s10, t5, ra
                  sllw         a7, zero, s0
                  .4byte 0x00100073 # ebreak
                  bne          s0, s6, 3961f
                  c.beqz       a1, 3971f
3956:             divuw        s5, gp, zero
                  c.addw       a3, a3
                  mulw         sp, s7, s8
                  remuw        t3, s0, t5
                  sll          t5, gp, a1
3961:             c.mv         sp, sp
                  remu         sp, zero, sp
                  sltiu        a4, a7, 20
3964:             c.ebreak;c.nop;
                  bge          s11, s8, 3977f
                  bgeu         s6, s7, 3969f
                  mulw         s1, s4, a6
                  c.bnez       a2, 3979f
3969:             slliw        s8, t4, 4
                  bge          s10, s10, 3976f
3971:             c.and        a2, a5
                  fence
                  sra          a4, s9, a1
                  divuw        a2, a7, s7
                  mul          t5, a2, s10
3976:             csrrci       a1, 0x340, 0
3977:             and          t6, s1, s7
                  subw         t6, a2, ra
3979:             sraw         a6, t3, t0
                  bltu         s4, s0, 3986f
                  subw         tp, t3, t5
                  c.sub        a3, s0
                  divuw        t0, a1, s7
                  c.srai       a1, 20
                  add          gp, a2, s0
3986:             srlw         s7, tp, s7
                  c.xor        a2, s0
                  sra          a0, gp, s0
                  divu         zero, a0, a0
                  nop
                  mul          zero, t5, s6
                  remw         t4, a1, gp
                  c.or         a2, a3
                  addiw        s4, t6, -686
                  c.beqz       a5, 4008f
                  remu         a1, s5, ra
                  sraw         s7, t3, s8
                  c.ebreak;c.nop;
                  sllw         t5, a2, s3
                  c.addi16sp   sp, -16
                  slli         s1, sp, 22
                  sll          t5, a6, s5
                  addi         s5, zero, -732
                  srli         t3, s9, 39
                  fence
                  c.add        gp, t5
                  divw         s6, s5, s1
4008:             slliw        t5, a5, 30
                  xor          tp, t4, s2
                  c.addi4spn   s0, sp, 288
                  xor          t0, s7, t1
                  xor          s9, t1, a6
                  bgeu         a7, t1, 4029f
                  c.bnez       a1, 4025f
                  beq          s5, t1, 4033f
                  srai         t3, a0, 28
                  blt          tp, tp, 4023f
                  c.slli       s1, 12
                  fence
                  slti         s1, a3, -1263
                  srliw        s3, t5, 8
                  c.sub        s0, a0
4023:             sltu         s10, a0, s9
                  mul          a4, s10, t5
4025:             csrrsi       t5, 0x340, 0
                  c.addi4spn   s0, sp, 944
                  c.srai       a2, 27
                  bne          t3, sp, 4041f
4029:             srai         t0, s10, 13
                  xor          a6, t0, sp
                  sllw         a3, t3, tp
                  addi         gp, a6, -2035
4033:             c.addi16sp   sp, 416
                  csrrw        sp, 0x340, a6
                  c.srli       a0, 15
                  nop
                  addi         s2, zero, -9 #init loop 1 counter
                  and          t5, s9, t1
                  addiw        s9, a0, 1592
                  sraiw        a5, s6, 30
                  remuw        a6, a3, a3
                  addi         s11, zero, 12 #init loop 1 limit
sub_4_96_1_t:     mulw         a7, s6, zero
                  xori         sp, s3, -804
                  addi         s2, s2, 1 #update loop 1 counter
                  addw         t3, s3, ra
                  addi         s1, zero, -3 #init loop 0 counter
                  csrrwi       a0, 0x340, 15
                  addi         zero, zero, 0 #init loop 0 limit
sub_4_96_0_t:     addiw        a6, s9, 281
                  srliw        s5, s5, 13
                  c.sub        s0, s1
                  add          tp, s5, s8
                  addi         s1, s1, 3 #update loop 0 counter
                  fence.i
                  div          s0, s10, t1
                  xor          a3, a0, s1
                  auipc        s9, 310502
                  c.bnez       s1, sub_4_96_0_t #branch for loop 0
                  fence
                  sra          t6, a1, t3
                  bne          s2, s11, sub_4_96_1_t #branch for loop 1
                  c.ebreak;c.nop;
                  c.add        s4, ra
                  mulh         t3, t4, t1
                  sllw         t0, s8, s1
                  c.mv         s10, t4
4041:             and          t4, s0, a0
                  sllw         gp, s8, sp
                  srai         t4, s3, 60
                  sra          a2, a5, a4
                  c.sub        a0, a5
                  or           t0, t4, s11
                  sltiu        s4, a6, 1475
                  sra          s8, s10, zero
                  .4byte 0x00100073 # ebreak
                  bltu         s2, t2, 4070f
                  srliw        a7, s7, 6
                  addiw        t6, s3, 1934
                  csrrsi       a4, 0x340, 23
                  c.addw       a0, s1
                  sll          sp, s0, a2
                  c.beqz       s0, 4058f
                  csrrs        zero, 0x340, a5
4058:             c.srli       s0, 6
                  addiw        t3, t6, 1155
                  and          s0, a0, s8
                  csrrs        zero, 0x340, s10
                  remuw        sp, t6, t5
                  c.or         a4, s1
                  andi         s5, t5, 628
                  c.beqz       a0, 4074f
                  .4byte 0x00100073 # ebreak
                  sllw         s9, t0, gp
                  mul          s4, s7, s0
                  mul          s7, a1, sp
4070:             sraw         s1, a6, zero
                  c.ebreak;c.nop;
                  slti         zero, s4, 1984
                  c.subw       a0, a3
4074:             c.addi16sp   sp, -16
                  c.add        a5, s11
                  c.slli       s11, 23
                  auipc        s7, 457263
                  c.bnez       a5, 4092f
                  sll          s5, s10, a7
                  srli         s11, s4, 46
                  c.beqz       s0, 4097f
                  divu         s10, s0, s8
                  xor          s2, a0, t5
                  addiw        s8, a1, 1456
                  add          gp, a2, a0
                  c.andi       a4, 2
                  c.beqz       a5, 4099f
                  c.and        s0, a0
                  srliw        s7, a6, 4
                  csrrc        a2, 0x340, s4
                  xori         a7, t2, -1386
4092:             and          a7, t4, s1
                  slli         a5, s5, 57
                  remuw        a0, s6, s11
                  c.addi16sp   sp, -16
                  c.subw       a1, a0
4097:             bne          s10, t5, 4103f
                  sraiw        a6, s2, 1
4099:             bne          t5, a2, 4100f
4100:             remw         s6, zero, t6
                  fence.i
                  and          s2, tp, t2
4103:             sub          a7, sp, t5
                  c.addi       s1, 20
                  remw         s9, s5, s1
                  bne          t2, s8, 4110f
                  c.srai       a0, 16
                  sraw         a6, t5, s0
                  c.srli       a4, 24
4110:             remu         s10, ra, ra
                  c.subw       s1, s1
                  c.srai       a3, 10
                  remw         a5, a6, sp
                  srl          s10, t4, a4
                  auipc        s8, 638263
                  lui          s2, 768316
                  beq          t4, a7, 4128f
                  auipc        t4, 655886
                  addi         a5, zero, 6 #init loop 1 counter
                  andi         s1, s10, -1051
                  xori         a4, t6, 1476
                  c.or         a2, s0
                  mulhu        a7, a6, a2
                  addi         s4, zero, 6 #init loop 1 limit
sub_4_108_1_t:    c.li         a0, -1
                  .4byte 0x00100073 # ebreak
                  addi         a5, a5, -3 #update loop 1 counter
                  slti         s6, s5, -1813
                  remw         sp, a0, s0
                  addi         s7, zero, -2 #init loop 0 counter
                  slli         s10, t2, 34
                  addi         tp, zero, 18 #init loop 0 limit
                  slt          a1, tp, s1
                  div          s5, gp, a4
                  divw         t3, a6, zero
                  remw         s1, s4, t3
                  addi         a0, s2, -1769
sub_4_108_0_t:    and          t6, s2, a2
                  addi         s7, s7, 1 #update loop 0 counter
                  or           a7, t5, a3
                  add          s2, a7, a1
                  .4byte 0x00100073 # ebreak
                  bltu         s7, tp, sub_4_108_0_t #branch for loop 0
                  c.li         s8, -1
                  bge          a5, s4, sub_4_108_1_t #branch for loop 1
                  fence
                  c.add        gp, gp
                  div          t4, s2, a1
                  blt          s10, t0, 4137f
                  srliw        a7, t5, 19
                  rem          s2, tp, s3
                  c.add        a5, a6
                  sub          s7, s5, a3
                  slt          s1, s6, s9
                  csrrci       s5, 0x340, 9
4128:             sll          sp, a1, a2
                  or           s9, t6, s6
                  andi         t4, a4, -1814
                  c.and        a2, a3
                  fence.i
                  rem          t5, s10, s9
                  lui          a2, 703422
                  c.slli       s10, 19
                  sll          s7, t1, s10
4137:             remw         t0, a6, s1
                  remuw        t5, a0, s4
                  mulw         s2, a1, t2
                  mulhsu       s6, s3, s1
                  sraw         s7, tp, s9
                  mulhsu       s5, s1, s10
                  .4byte 0x00100073 # ebreak
                  c.sub        a4, a3
                  beq          s8, zero, 4158f
                  mulhsu       gp, s7, a2
                  add          sp, a1, s11
                  srliw        a0, s4, 30
                  c.addw       a4, a0
                  sraw         s1, a1, t2
                  div          s4, s0, zero
                  c.addi       s6, -1
                  sltu         t6, t5, a6
                  c.addi       a5, -1
                  csrrw        a6, 0x340, t0
                  remuw        s1, s3, zero
                  .4byte 0x00100073 # ebreak
4158:             .4byte 0x00100073 # ebreak
                  mulhsu       s6, a5, a7
                  sra          s0, sp, sp
                  c.subw       a4, a5
                  c.beqz       a3, 4182f
                  c.nop
                  c.addi16sp   sp, -16
                  c.beqz       a2, 4181f
                  c.addw       s0, a3
                  c.beqz       s0, 4184f
                  csrrs        s11, 0x340, t4
                  sltiu        t5, a7, 496
                  add          sp, s1, t2
                  c.srai       a2, 5
                  ori          s1, s9, -33
                  sraw         s11, s5, zero
                  c.addiw      a3, -1
                  slti         a6, t3, 76
                  remu         a3, s7, s2
                  c.add        t0, s11
                  csrrci       a0, 0x340, 8
                  mul          a0, s7, sp
                  slt          a6, s3, tp
4181:             c.srai       s1, 1
4182:             c.addw       a3, a2
                  c.li         s9, 0
4184:             fence.i
                  addw         a2, gp, s9
                  c.andi       a3, -1
                  c.ebreak;c.nop;
                  srlw         s2, a1, t0
                  sllw         tp, t3, ra
                  bge          s9, gp, 4195f
                  lui          s2, 440538
                  lui          s0, 612026
                  fence
                  auipc        a1, 107346
4195:             mulhsu       t4, t6, t3
                  c.xor        s0, s1
                  csrrwi       s8, 0x340, 9
                  c.addiw      s5, 26
                  andi         a6, s11, -234
                  mulw         s11, s3, a4
                  addw         a4, a0, s6
                  c.and        s0, s0
                  c.nop
                  mulhsu       zero, t0, t6
                  sltiu        s9, a4, -692
                  c.subw       a0, a5
                  sltu         s9, tp, a6
                  c.lui        s7, 24
                  ori          a2, t2, 827
                  c.bnez       s1, 4223f
                  c.li         s10, 16
                  c.srai       a3, 5
                  sltu         s0, sp, zero
                  csrrw        s0, 0x340, s5
                  nop
                  csrrci       t5, 0x340, 0
                  remuw        s1, s8, a6
                  andi         zero, zero, -755
                  mul          sp, tp, s1
                  fence.i
                  bge          s5, a2, 4224f
                  c.slli       s2, 29
4223:             c.beqz       a1, 4227f
4224:             sllw         s3, tp, s6
                  slli         t3, a1, 58
                  sra          a3, s5, s4
4227:             ori          s3, t2, -1799
                  fence.i
                  srlw         a0, gp, a0
                  sraw         s7, a1, s6
                  c.addiw      t3, -1
                  c.addiw      s7, 31
                  c.srli       a2, 16
                  srl          s11, t1, s3
                  rem          s9, a3, a3
                  c.addiw      s2, 29
                  c.addi4spn   a0, sp, 80
                  c.sub        a2, a3
                  addiw        a2, zero, 1954
                  c.addiw      s3, -1
                  sllw         a0, t2, a4
                  c.xor        s0, a1
                  div          a4, t6, s6
                  srl          s11, a2, ra
                  c.sub        a2, a4
                  mulhu        sp, a0, a2
                  c.or         a0, a3
                  c.addi       a2, 22
                  andi         a4, t3, -1363
                  c.bnez       a2, 4253f
                  beq          t3, a1, 4263f
                  c.addi       a4, 23
4253:             divw         t4, zero, t2
                  lui          tp, 1157
                  slt          a2, s2, t0
                  csrrs        t6, 0x340, t4
                  slli         tp, t5, 61
                  andi         t0, t1, -704
                  csrrsi       s2, 0x340, 3
                  lui          s4, 135907
                  add          s11, sp, s4
                  c.or         a4, a1
4263:             mulhsu       s2, s8, a1
                  bge          a4, sp, 4273f
                  divu         a7, s2, s11
                  mulhsu       tp, a4, tp
                  divuw        s1, tp, s11
                  slli         a4, a7, 10
                  csrrci       s11, 0x340, 0
                  div          s4, s5, s4
                  c.bnez       a5, 4278f
                  remu         t3, s7, t5
4273:             .4byte 0x00100073 # ebreak
                  fence
                  sra          s2, t2, s5
                  add          s8, s6, a1
                  sra          gp, a0, a4
4278:             csrrwi       a3, 0x340, 2
                  subw         a2, a1, s0
                  nop
                  nop
                  c.sub        s0, a3
                  c.and        a2, s0
                  srai         s6, a3, 41
                  mulh         zero, s2, t4
                  mulhu        s5, s9, t4
                  mulhu        a0, s7, a5
                  slliw        s2, s11, 4
                  c.sub        a0, a3
                  auipc        s11, 40717
                  srli         t0, s0, 41
                  remu         a4, a2, s1
                  mulh         t6, a2, a6
                  c.slli       s5, 2
                  mulh         a0, a2, t1
                  c.xor        s1, a1
                  remw         a5, s10, s5
                  csrrc        t0, 0x340, a3
                  mul          zero, s1, a7
                  mulh         s4, tp, t6
                  csrrw        t5, 0x340, s5
                  divw         t6, s11, zero
                  sub          s10, ra, a1
                  and          s3, a0, s11
                  c.add        t5, s5
                  srai         s3, s4, 63
                  c.bnez       a4, 4327f
                  c.nop
                  bne          a4, s4, 4316f
                  mulw         t6, a5, a3
                  c.add        s11, a0
                  c.mv         a7, s5
                  auipc        t3, 319140
                  bne          tp, sp, 4332f
                  c.addi16sp   sp, -16
4316:             remw         t6, s4, a2
                  slti         a1, a1, 613
                  csrrwi       s0, 0x340, 4
                  c.subw       a4, a4
                  c.lui        s5, 2
                  c.srai       s1, 18
                  c.nop
                  c.and        a0, a5
                  lui          a4, 967912
                  sub          a4, s7, a3
                  addw         sp, a3, s9
4327:             srai         s6, s3, 40
                  srai         s10, tp, 1
                  c.addi16sp   sp, 16
                  srliw        a4, a6, 30
                  sra          a4, t3, t5
4332:             auipc        s4, 120533
                  csrrs        a4, 0x340, a3
                  slliw        s1, t5, 15
                  sltu         s3, a7, a4
                  c.mv         s6, tp
                  sll          s5, s0, t0
                  c.subw       s1, a5
                  csrrci       t6, 0x340, 16
                  mulh         a4, t4, s9
                  c.srai       a2, 12
                  mulw         a6, s5, s5
                  c.or         a2, s1
                  sraw         tp, t0, t2
                  bltu         s6, a6, 4363f
                  slt          s1, t0, s11
                  rem          sp, s8, s8
                  slli         s0, gp, 47
                  c.addi       s5, -1
                  c.xor        a0, a4
                  csrrw        a6, 0x340, s0
                  and          gp, sp, tp
                  xor          a5, s11, a0
                  auipc        s10, 357342
                  c.srai       a1, 3
                  srli         s5, a1, 39
                  divu         a2, a6, t3
                  c.bnez       a1, 4362f
                  divu         s3, t0, a1
                  c.srai       a5, 6
                  divu         a0, t6, t2
4362:             c.andi       s0, 4
4363:             sltu         s0, s6, s6
                  srli         s5, s0, 49
                  andi         a1, s4, -1367
                  c.ebreak;c.nop;
                  c.sub        s1, a2
                  xor          a2, a6, s9
                  csrrwi       s3, 0x340, 25
                  csrrsi       s3, 0x340, 8
                  auipc        s4, 165433
                  c.nop
                  sraw         s6, t5, s2
                  c.srli       a4, 23
                  c.beqz       a5, 4382f
                  c.or         a4, s1
                  c.srli       s0, 18
                  c.addi4spn   a2, sp, 960
                  csrrwi       t6, 0x340, 26
                  c.subw       s1, a1
                  sra          t6, a3, s1
4382:             c.mv         s11, s9
                  addi         s10, s10, 1676
                  subw         sp, s6, t6
                  c.addi       s0, -1
                  sllw         s5, a7, s8
                  lui          s2, 443540
                  auipc        a1, 116934
                  divw         s0, a6, a1
                  c.nop
                  c.mv         t6, a2
                  csrrs        s5, 0x340, tp
                  addw         s2, a1, t0
                  c.slli       s0, 28
                  c.sub        a4, a0
                  or           a5, zero, s6
                  fence
                  sraw         s9, a4, s11
                  csrrw        t5, 0x340, a0
                  srl          a1, sp, a2
                  beq          t0, s4, 4421f
                  csrrsi       s0, 0x340, 0
                  slli         s11, a0, 27
                  sub          a2, gp, a7
                  srlw         s6, s0, a7
                  divuw        s8, a3, t0
                  sll          s2, s2, s8
                  c.srai       a3, 13
                  c.lui        s1, 29
                  auipc        s11, 142772
                  bne          tp, ra, 4422f
                  c.xor        a4, a4
                  bge          a3, s0, 4429f
                  slt          s1, s4, ra
                  c.addi16sp   sp, 288
                  csrrw        t3, 0x340, t5
                  fence
                  sllw         a1, a5, a3
                  remu         a1, zero, s2
                  slli         a0, ra, 31
4421:             c.addi       a5, -1
4422:             rem          s8, s10, s11
                  mulhsu       a7, s5, a7
                  sltiu        a1, t0, 1084
                  addw         a6, s9, s7
                  xori         t3, s0, 1264
                  c.sub        a5, a2
                  bne          s7, s8, 4437f
4429:             c.beqz       a5, 4431f
                  bgeu         a3, ra, 4442f
4431:             auipc        a1, 1044972
                  c.subw       a1, a5
                  add          t3, s11, ra
                  divw         s7, s2, s1
                  ori          s3, s11, -44
                  slliw        a6, a0, 14
4437:             srai         s2, t4, 14
                  blt          a0, ra, 4450f
                  xori         a2, s3, 273
                  xori         t6, a6, 323
                  xor          s4, zero, ra
4442:             c.addi       s3, 4
                  mulhsu       t0, a2, t3
                  fence
                  addw         t3, s5, zero
                  mulhsu       a1, s7, a7
                  rem          t4, a6, s4
                  csrrs        t5, 0x340, s2
                  c.addi16sp   sp, 144
4450:             c.srai       a2, 27
                  mul          gp, a6, a3
                  remuw        s1, t4, a6
                  bne          a4, s3, 4470f
                  sub          a5, zero, s7
                  and          sp, s9, s0
                  sll          a2, a5, a1
                  remw         a2, s1, a2
                  sltiu        s0, t5, 615
                  slliw        s3, s4, 17
                  c.ebreak;c.nop;
                  add          a7, s1, sp
                  .4byte 0x00100073 # ebreak
                  sraw         a7, t5, a5
                  c.slli       t6, 10
                  c.bnez       a2, 4478f
                  c.lui        s2, 25
                  c.bnez       a4, 4473f
                  c.xor        a5, a3
                  sllw         s8, sp, s8
4470:             slli         sp, t2, 8
                  divuw        a5, gp, sp
                  nop
4473:             c.andi       a5, 29
                  srl          s1, t2, s11
                  andi         s2, s0, 1013
                  c.lui        s9, 7
                  c.addiw      s4, 19
4478:             nop
                  add          s6, sp, a4
                  xor          a4, tp, t1
                  c.xor        s1, a4
                  fence.i
                  fence
                  csrrwi       s10, 0x340, 4
                  c.subw       s0, a3
                  bltu         a5, s10, 4506f
                  andi         a6, t1, 601
                  divuw        s3, t6, t1
                  sllw         t6, tp, a1
                  csrrc        a3, 0x340, t5
                  c.bnez       a0, 4500f
                  csrrs        s0, 0x340, a7
                  add          t6, s7, s3
                  csrrw        gp, 0x340, a3
                  divuw        zero, zero, a1
                  c.xor        a5, a0
                  remu         a7, t4, a7
                  c.addw       a4, a0
                  .4byte 0x00100073 # ebreak
4500:             c.sub        a1, a5
                  csrrci       s8, 0x340, 10
                  c.addi16sp   sp, -16
                  bne          a6, tp, 4507f
                  c.slli       a6, 11
                  srl          a1, a0, tp
4506:             srai         a4, t1, 63
4507:             sltiu        gp, a3, -1089
                  div          s7, s5, a1
                  csrrc        zero, 0x340, tp
                  csrrw        s1, 0x340, a3
                  c.lui        a1, 4
                  bge          tp, a5, 4528f
                  srliw        t4, t5, 13
                  lui          tp, 717994
                  rem          s8, a3, a7
                  remw         a3, t1, t6
                  ori          t0, s4, 19
                  or           a5, a5, s10
                  csrrs        s9, 0x340, s2
                  slt          s10, s2, a0
                  remw         t5, sp, zero
                  c.addi16sp   sp, 112
                  csrrs        s0, 0x340, t5
                  mulh         t6, s9, s0
                  c.addi16sp   sp, -16
                  andi         a6, t1, -1879
                  srai         t4, s3, 52
4528:             csrrwi       gp, 0x340, 15
                  c.addi16sp   sp, -16
                  csrrw        s0, 0x340, t3
                  addw         a7, s9, sp
                  divw         zero, t6, zero
                  c.andi       a5, 19
                  fence.i
                  sraw         a0, t4, t1
                  c.sub        a0, a0
                  div          s11, a1, t2
                  remu         t3, a7, t5
                  c.sub        a1, s0
                  mul          s3, s11, s1
                  bne          tp, zero, 4544f
                  remu         zero, ra, s10
                  bgeu         t1, t6, 4548f
4544:             blt          t2, a1, 4545f
4545:             xor          s1, a4, s6
                  .4byte 0x00100073 # ebreak
                  addi         s9, a7, 1481
4548:             c.srli       a3, 23
                  c.addi16sp   sp, 64
                  or           a7, tp, t3
                  .4byte 0x00100073 # ebreak
                  lui          s7, 199171
                  nop
                  bgeu         s4, s0, 4560f
                  bge          a7, s3, 4573f
                  c.addi4spn   a5, sp, 576
                  csrrs        a5, 0x340, a5
                  c.srai       s0, 1
                  bgeu         s7, gp, 4566f
4560:             mulhsu       a7, ra, a3
                  c.andi       a5, -1
                  csrrci       a7, 0x340, 0
                  remuw        a3, s0, t0
                  bgeu         a5, s7, 4575f
                  c.mv         a1, s0
4566:             auipc        s1, 160781
                  mul          a4, ra, gp
                  slli         t5, s3, 47
                  remu         a4, t0, zero
                  div          a5, s0, gp
                  srai         s3, gp, 14
                  csrrwi       t6, 0x340, 24
4573:             sltu         s6, t1, a5
                  or           a2, sp, a0
4575:             bne          t4, s11, 4588f
                  andi         s10, zero, -1349
                  blt          s1, t5, 4580f
                  c.bnez       a1, 4591f
                  csrrci       s3, 0x340, 0
4580:             srai         s2, a2, 2
                  c.or         a1, a3
                  srl          s6, s8, a0
                  add          gp, s8, a4
                  c.addi       t4, -1
                  c.mv         gp, s5
                  sltiu        tp, s7, 1581
                  add          t0, a6, a1
4588:             divw         s8, t2, s0
                  c.subw       a1, s1
                  c.ebreak;c.nop;
4591:             .4byte 0x00100073 # ebreak
                  c.lui        a3, 25
                  add          a5, s5, a6
                  c.addi4spn   s0, sp, 848
                  c.subw       a0, a3
                  c.add        t5, t0
                  beq          t4, zero, 4611f
                  c.ebreak;c.nop;
                  sra          s10, s10, s1
                  bltu         s11, zero, 4616f
                  slt          a2, t4, t5
                  c.sub        a0, a2
                  mulw         a3, s6, t0
                  srli         a5, ra, 22
                  .4byte 0x00100073 # ebreak
                  c.sub        a0, a0
                  sraiw        tp, t3, 26
                  remw         t6, t3, s1
                  fence.i
                  sraiw        t0, s6, 18
4611:             sltiu        a0, s11, 494
                  and          a5, a2, s3
                  bne          a6, s5, 4633f
                  fence.i
                  c.beqz       a5, 4633f
4616:             csrrsi       sp, 0x340, 0
                  csrrsi       s3, 0x340, 0
                  c.bnez       a5, 4624f
                  srai         s1, s5, 18
                  div          s6, gp, a7
                  bne          s11, s9, 4624f
                  bgeu         a0, a6, 4642f
                  remuw        a4, sp, a6
4624:             csrrci       s1, 0x340, 0
                  csrrc        s11, 0x340, s1
                  fence
                  divuw        s3, a1, a4
                  csrrsi       a1, 0x340, 0
                  slti         a2, s11, -1718
                  ori          a0, t5, -532
                  divuw        t6, sp, s2
                  divu         s4, a3, a0
4633:             srai         s10, t2, 27
                  remuw        t6, a4, s9
                  sll          s6, s4, s4
                  addw         a7, a2, a7
                  c.slli       t4, 7
                  mul          s3, s4, ra
                  sll          tp, s7, s0
                  and          t3, s4, t0
                  c.addw       s1, a1
4642:             remuw        s5, zero, s3
                  csrrw        sp, 0x340, s2
                  mulhu        s5, zero, s11
                  fence
                  sub          a5, a2, t1
                  addw         t4, a3, s9
                  sltu         s5, a5, t3
                  addw         a3, a7, s2
                  auipc        a2, 196861
                  xori         tp, t5, 389
                  la           t6, region_0+501 #start load_store_instr_stream_0
                  sb           s10, -200(t6)
                  la           a0, region_1+497 #start load_store_instr_stream_1
                  lhu          t5, -5(a0)
                  sh           a4, -219(t6)
                  lb           a2, -38(a0)
                  lb           a1, -237(t6)
                  lbu          s6, 34(a0)
                  lh           t0, -33(a0)
                  lbu          t3, -28(a0)
                  sb           s7, -44(a0)
                  lh           sp, 81(t6)
                  lbu          a5, 58(a0)
                  sb           s11, 39(a0)
                  lb           a5, 172(t6)
                  lbu          t4, -6(a0) #end load_store_instr_stream_1
                  lb           s5, 20(t6) #end load_store_instr_stream_0
                  slliw        s10, s11, 27
                  and          s9, a7, a1
                  auipc        a4, 95386
                  c.andi       a5, 31
                  c.sub        a0, a3
                  c.slli       t0, 25
                  subw         zero, a4, sp
                  c.addi       s2, 11
                  c.slli       s1, 17
                  divu         a4, s3, sp
                  c.bnez       a4, 4682f
                  sraw         sp, t0, a7
                  csrrw        s6, 0x340, tp
                  c.addi4spn   a2, sp, 848
                  c.xor        a2, a2
                  c.beqz       a5, 4680f
                  c.addi       a6, -1
                  slti         s11, gp, -1287
                  c.addw       a0, a3
                  c.mv         t0, a7
                  sllw         s5, a6, a2
                  or           s4, zero, s10
                  c.addiw      s4, -1
                  mul          a6, ra, a7
                  c.slli       a4, 26
                  c.ebreak;c.nop;
                  c.sub        a4, a4
                  remuw        a2, s3, sp
4680:             csrrw        s4, 0x340, t3
                  addiw        s7, gp, -1228
4682:             srlw         a3, s7, s3
                  mulhu        s11, s3, t6
                  div          tp, s2, t0
                  xor          a5, tp, s2
                  c.bnez       a2, 4697f
                  nop
                  c.or         s0, a5
                  c.bnez       a1, 4696f
                  c.addi4spn   a5, sp, 48
                  c.addw       s1, a3
                  remuw        s7, gp, t2
                  srlw         s8, s11, t0
                  c.mv         t0, t2
                  srl          t6, s7, t1
4696:             c.or         a0, a1
4697:             sltiu        s2, t5, -543
                  c.addw       a4, a2
                  c.addiw      s10, 8
                  xor          s2, t1, a3
                  csrrci       t0, 0x340, 0
                  fence.i
                  mulhsu       a6, t2, t5
                  rem          a6, s11, s9
                  fence.i
                  csrrw        s5, 0x340, t3
                  c.srli       a5, 3
                  divu         t6, t5, a3
                  sllw         s8, t2, s10
                  add          s6, sp, t0
                  c.bnez       a3, 4724f
                  andi         s8, s4, -1545
                  c.beqz       a0, 4725f
                  addi         a4, s11, 1761
                  srai         s2, s1, 26
                  sllw         gp, a1, s1
                  andi         t5, s5, -712
                  c.bnez       a2, 4722f
                  addi         s2, s5, -1683
                  addi         t3, s4, -1563
                  sllw         a7, a7, s2
4722:             c.li         s3, -1
                  divw         t0, s2, s0
4724:             sraiw        s3, a6, 3
4725:             csrrw        a3, 0x340, a2
                  slti         a2, zero, 1789
                  addi         gp, t3, 1106
                  csrrw        gp, 0x340, a4
                  sub          s6, s2, s10
                  sllw         a3, a2, a7
                  c.addw       a1, a1
                  csrrwi       a0, 0x340, 0
                  sraiw        t0, s1, 31
                  sllw         a7, a6, t0
                  lui          a6, 436168
                  c.addi4spn   a0, sp, 832
                  blt          s6, t5, 4753f
                  sltu         s11, tp, a3
                  sub          s11, s6, t0
                  mul          s4, t0, s4
                  la           s3, region_1+1400 #start load_store_instr_stream_0
                  la           a6, region_0+425 #start load_store_instr_stream_1
                  sb           s1, -14(a6)
                  sb           a1, 59(s3)
                  lb           s9, -43(s3)
                  lh           s8, 15(a6)
                  lh           a1, -254(s3)
                  lbu          s11, 16(a6)
                  sb           s4, -237(s3)
                  sw           a4, -13(a6)
                  sh           t5, 40(s3)
                  sb           a6, -4(a6)
                  lbu          s11, -164(s3)
                  lbu          t6, 27(s3)
                  lb           t4, 14(a6)
                  sb           a3, -7(a6) #end load_store_instr_stream_1
                  ld           s2, 160(s3)
                  lh           t4, -244(s3) #end load_store_instr_stream_0
                  c.addiw      a5, 0
                  fence.i
                  csrrw        s8, 0x340, s3
                  c.lui        t3, 4
                  divuw        tp, a0, s6
                  c.xor        a4, a1
                  csrrs        a4, 0x340, ra
                  bne          tp, s3, 4757f
                  slti         s4, a7, 613
                  slliw        a6, a6, 22
                  sraiw        s6, t0, 4
                  nop
4753:             lui          s1, 6358
                  c.lui        s11, 1
                  srliw        s11, t1, 8
                  mul          tp, s6, a7
4757:             subw         a2, s11, s7
                  c.xor        s0, a5
                  mulw         s0, s2, a3
                  remuw        t6, s5, s1
                  sltu         gp, a6, t1
                  c.srli       a0, 8
                  slliw        t5, t1, 12
                  c.add        a1, t0
                  c.nop
                  c.srli       a3, 25
                  c.srli       s1, 13
                  sltiu        a6, a4, -1418
                  srli         a1, s3, 28
                  c.andi       a5, -1
                  and          s8, s8, s4
                  subw         t0, t4, s4
                  c.srai       a3, 23
                  sraw         s1, s5, a5
                  mulh         a4, a2, t3
                  c.nop
                  xor          s6, gp, s2
                  c.andi       a0, 5
                  nop
                  c.addi4spn   a4, sp, 368
                  c.addiw      s7, 16
                  div          a2, s1, t5
                  andi         a1, a6, 704
                  slli         s11, s10, 9
                  c.and        a0, a1
                  divw         a4, s5, a0
                  sraw         a2, s11, a6
                  c.add        t5, t2
                  sltu         t0, t0, a4
                  xor          s0, s4, s10
                  csrrsi       s10, 0x340, 19
                  slli         s10, a0, 8
                  div          s3, a4, t4
                  mulhu        s0, t4, s0
                  sub          s5, a6, t1
                  mulhu        s5, s7, tp
                  andi         s0, s9, 1738
                  xor          a3, gp, s7
                  slti         s10, s5, 202
                  csrrci       a3, 0x340, 12
                  slliw        s8, s7, 4
                  srlw         s1, a4, s5
                  srli         t4, s0, 0
                  c.addi4spn   a2, sp, 800
                  csrrci       t0, 0x340, 0
                  xor          a5, a3, a0
                  csrrwi       a3, 0x340, 10
                  c.addiw      a1, 21
                  remu         gp, a1, a4
                  c.andi       s1, 21
                  srlw         t6, a7, sp
                  ori          t3, s1, -183
                  sub          a7, a2, sp
                  csrrw        a2, 0x340, t6
                  c.lui        s4, 30
                  csrrsi       s7, 0x340, 23
                  divuw        t4, zero, s3
                  auipc        a1, 765468
                  c.lui        a5, 28
                  divu         s7, t6, tp
                  slt          sp, a4, t4
                  c.slli       a3, 6
                  c.srli       a3, 13
                  c.srai       a5, 13
                  mulhsu       a7, t3, t6
                  slliw        s1, s2, 12
                  c.addi       a5, 30
                  c.xor        s1, a1
                  xor          s11, t3, s5
                  fence.i
                  and          s4, gp, s11
                  lui          a0, 18834
                  csrrs        gp, 0x340, s10
                  and          s8, a2, s9
                  xori         t3, t5, 1950
                  mulw         a0, t1, ra
                  c.li         t6, 1
                  srl          a7, t5, s8
                  mulw         a3, t3, t3
                  div          a0, s1, s7
                  csrrs        zero, 0x340, zero
                  c.srli       a4, 5
                  c.or         a0, s0
                  fence
                  remw         t3, s11, a7
                  c.nop
                  c.and        a2, a5
                  srl          s0, a0, sp
                  auipc        a4, 245347
                  mulh         s2, ra, s7
                  c.beqz       a2, 4852f
4852:             xor          s8, t0, sp
                  addw         a3, t5, s6
                  fence.i
                  mulhsu       sp, t2, s4
                  sraw         s2, a2, a6
                  addw         s8, gp, s10
                  c.addi       s11, -1
                  csrrw        a1, 0x340, t2
                  mulhu        a4, a0, t3
                  div          s9, a4, s7
                  sraiw        s4, t6, 1
                  sllw         s4, a5, t0
                  c.srai       a2, 26
                  c.and        a5, a3
                  remw         s11, s3, s2
                  subw         t0, a7, a1
                  c.slli       s11, 3
                  srliw        t0, a4, 18
                  add          s0, s11, a3
                  fence
                  c.xor        a3, a0
                  lui          t0, 92413
                  c.srli       a4, 12
                  sll          a4, a3, s5
                  c.and        a4, a2
                  auipc        s5, 601333
                  rem          a5, a6, zero
                  csrrs        t3, 0x340, a3
                  addi         s7, tp, -1286
                  and          gp, s8, s2
                  csrrs        t6, 0x340, s7
                  csrrwi       s4, 0x340, 20
                  add          zero, s1, s8
                  sraw         a6, s4, s2
                  nop
                  .4byte 0x00100073 # ebreak
                  mul          t3, t6, s7
                  srl          tp, a6, ra
                  c.li         s0, 16
                  slliw        s3, s6, 4
                  c.addw       a1, a0
                  sltu         a6, a3, zero
                  csrrs        s8, 0x340, s3
                  c.mv         t5, t2
                  subw         s2, gp, sp
                  .4byte 0x00100073 # ebreak
                  srai         s2, a3, 61
                  csrrsi       t3, 0x340, 0
                  lui          t4, 805100
                  c.xor        a0, a2
                  addiw        gp, gp, -1746
                  remu         t3, zero, a4
                  add          a3, tp, t5
                  div          t6, s3, s5
                  divu         t5, s11, t5
                  csrrwi       tp, 0x340, 27
                  c.srli       s0, 6
                  csrrsi       s9, 0x340, 6
                  c.subw       a2, s1
                  remu         a2, zero, sp
                  .4byte 0x00100073 # ebreak
                  csrrci       s4, 0x340, 0
                  c.sub        s1, a3
                  c.sub        a2, a1
                  slt          a6, s8, a2
                  slt          s8, a6, s0
                  c.bnez       s0, 4930f
                  csrrs        s6, 0x340, s3
                  divu         s11, ra, a4
                  .4byte 0x00100073 # ebreak
                  srliw        s1, s6, 27
                  lui          a5, 637192
                  c.li         a0, 9
                  c.bnez       s0, 4929f
                  c.addi16sp   sp, -16
                  blt          s3, s6, 4943f
                  slli         s0, a7, 14
4929:             bltu         gp, sp, 4946f
4930:             mulw         t6, zero, a3
                  srliw        t5, a7, 21
                  c.add        t3, a6
                  c.addi       s0, -1
                  c.addw       a2, a4
                  csrrs        a4, 0x340, tp
                  addiw        a0, s11, 1735
                  c.or         a3, a2
                  c.addiw      s8, 2
                  divuw        t6, s0, s9
                  c.mv         s10, a6
                  c.addi16sp   sp, -16
                  csrrci       zero, 0x340, 0
4943:             remuw        a0, gp, tp
                  c.subw       a0, a1
                  divuw        a3, t5, a7
4946:             srli         a6, s5, 63
                  c.and        a3, s1
                  bltu         s4, s4, 4962f
                  bge          s4, s7, 4965f
                  c.andi       s0, 9
                  subw         zero, s7, zero
                  csrrs        zero, 0x340, a1
                  remu         tp, s1, a5
                  csrrwi       s11, 0x340, 30
                  csrrc        a4, 0x340, a2
                  c.addiw      a4, -1
                  srliw        zero, s1, 13
                  c.andi       s1, 5
                  bltu         s9, t2, 4970f
                  bgeu         zero, s3, 4973f
                  ori          s9, tp, -36
4962:             beq          a7, a4, 4964f
                  add          s0, s4, s8
4964:             addi         zero, gp, -418
4965:             blt          a1, s0, 4983f
                  c.mv         gp, ra
                  fence.i
                  xori         t5, a1, 668
                  mulhu        a3, a7, t1
4970:             c.andi       a0, -1
                  fence
                  srl          s2, s7, s2
4973:             mulw         s10, t3, t6
                  c.or         a0, a1
                  c.subw       a4, s1
                  fence.i
                  or           a1, a5, a2
                  c.srli       s0, 3
                  srliw        t3, t1, 26
                  c.subw       a5, s1
                  c.add        s10, sp
                  and          s7, t5, a5
4983:             fence
                  addiw        s10, ra, 1934
                  mul          s10, s4, a4
                  c.ebreak;c.nop;
                  and          t5, t5, t3
                  addiw        a7, s11, 1226
                  addi         s9, s0, 887
                  subw         t3, s9, a5
                  srli         s3, t4, 32
                  csrrw        a5, 0x340, s9
                  sllw         s8, a2, s1
                  srl          a2, s10, t3
                  divw         s1, a0, a4
                  csrrw        t5, 0x340, s8
                  srai         t4, a7, 22
                  c.srli       s0, 28
                  slli         a0, a7, 33
                  beq          t4, s11, 5003f
                  andi         s5, t5, 994
                  slli         s0, a7, 58
5003:             c.addiw      s4, 29
                  bge          a7, t3, 5010f
                  sll          a7, s6, a7
                  c.addi4spn   a0, sp, 304
                  sltu         t5, sp, s10
                  or           s11, zero, a2
                  sltu         s8, a4, a5
5010:             srlw         a2, t6, s10
                  srai         t3, s1, 36
                  csrrw        s7, 0x340, zero
                  rem          tp, a7, s6
                  c.li         a5, 3
                  srai         s1, s9, 30
                  csrrc        a6, 0x340, t0
                  c.addiw      a0, -1
                  mulh         s6, s1, s7
                  sllw         sp, s3, s5
                  c.subw       a3, s1
                  c.srli       a3, 12
                  divuw        s11, t3, s4
                  mulw         s9, s10, t4
                  sllw         s10, s11, ra
                  fence
                  .4byte 0x00100073 # ebreak
                  c.addi4spn   s1, sp, 128
                  c.mv         a6, s8
                  sllw         s7, gp, tp
                  c.sub        s0, a0
                  c.srai       a5, 19
                  sltu         tp, s8, s10
                  auipc        a6, 634419
                  sltu         s5, s2, ra
                  csrrci       s1, 0x340, 0
                  csrrci       s9, 0x340, 0
                  addw         a1, zero, t6
                  mul          s11, s4, s1
                  slli         s5, a5, 45
                  c.addi       s2, -1
                  bgeu         s10, tp, 5050f
                  and          s3, a1, s11
                  c.mv         s6, t0
                  remuw        a0, t2, s5
                  divu         s7, a1, t4
                  c.mv         t0, a1
                  c.or         s0, a1
                  sltu         t6, t1, gp
                  auipc        s3, 976551
5050:             c.srai       a3, 24
                  fence
                  .4byte 0x00100073 # ebreak
                  ori          s5, gp, -173
                  xor          t6, a5, s2
                  sltu         s10, t0, a7
                  sllw         a4, s8, a0
                  mul          tp, t5, s8
                  c.li         s7, 26
                  c.and        a0, s1
                  csrrci       a4, 0x340, 0
                  csrrwi       gp, 0x340, 31
                  mulh         s3, a5, zero
                  c.add        s11, t0
                  blt          a7, ra, 5071f
                  slti         s4, t5, -1861
                  sraw         s8, a4, s7
                  c.xor        s0, a1
                  c.nop
                  c.or         a5, a4
                  csrrwi       s0, 0x340, 26
5071:             divuw        s10, t2, a7
                  .4byte 0x00100073 # ebreak
                  c.mv         s10, tp
                  c.mv         s1, t3
                  mulhu        a5, t4, zero
                  c.addiw      t4, 4
                  auipc        a1, 336648
                  c.subw       a4, a2
                  sllw         a1, s3, a1
                  divu         a4, s4, t0
                  srlw         t0, t3, a6
                  slti         a3, a4, 942
                  bne          a1, t6, 5088f
                  ori          tp, t2, 1811
                  divuw        s5, a7, a7
                  csrrsi       a5, 0x340, 5
                  c.or         a5, a3
5088:             beq          t6, t4, 5108f
                  c.slli       a7, 18
                  divuw        s6, s7, s10
                  srai         s2, s2, 43
                  remw         s10, a2, a6
                  sraw         t3, a5, a3
                  srl          t6, s7, t6
                  mulw         s1, a0, gp
                  csrrc        s8, 0x340, s2
                  bge          t6, s0, 5113f
                  c.addiw      s1, 10
                  srliw        gp, t4, 23
                  c.li         a2, 15
                  mulw         a0, a6, s8
                  c.addw       a3, a2
                  fence.i
                  srai         gp, t0, 20
                  c.add        t4, sp
                  c.li         s5, 26
                  nop
5108:             mulhu        t0, s4, a5
                  c.sub        s1, a3
                  csrrw        a6, 0x340, s9
                  fence.i
                  mulw         a1, tp, a1
5113:             mulhsu       a0, gp, gp
                  addiw        s1, tp, 122
                  addiw        t5, s6, -361
                  and          s6, s2, a2
                  addw         t6, t2, t5
                  c.li         s1, -1
                  mul          s7, s6, sp
                  sll          gp, s11, s7
                  mulw         s9, s5, t3
                  sraw         tp, a3, a3
                  c.beqz       s0, 5135f
                  divu         s6, t0, t1
                  mulhu        s7, sp, a2
                  csrrsi       s10, 0x340, 0
                  c.and        s1, a3
                  mul          a1, a1, s11
                  c.srai       a4, 12
                  c.nop
                  addw         tp, a5, a7
                  bgeu         a2, a2, 5138f
                  slliw        t5, s3, 19
                  c.and        a2, s1
5135:             csrrwi       s3, 0x340, 13
                  mulh         s6, t0, a0
                  divw         s0, s0, t4
5138:             divu         s3, s3, a2
                  sll          s5, s3, sp
                  blt          s7, a3, 5149f
                  mulh         s4, s4, s3
                  c.mv         s8, s3
                  c.mv         s8, t0
                  andi         s7, t3, -1263
                  remu         a5, a1, t0
                  divu         s6, s4, sp
                  addi         t0, a3, 1610
                  sraiw        gp, t4, 23
5149:             sltiu        t6, t4, -1850
                  ori          a7, a0, 316
                  fence.i
                  lui          t5, 242597
                  c.addiw      s8, 0
                  c.bnez       s1, 5167f
                  rem          a0, a6, t5
                  mulhu        a6, s0, tp
                  nop
                  c.lui        s6, 26
                  .4byte 0x00100073 # ebreak
                  bne          a1, a2, 5180f
                  sraiw        t0, t2, 31
                  subw         t4, s0, a0
                  c.srli       a1, 9
                  addi         t6, s9, -786
                  bltu         t1, t1, 5169f
                  fence
5167:             bne          s4, a1, 5185f
                  c.addi4spn   a5, sp, 592
5169:             divw         s6, s6, a6
                  slli         a5, gp, 42
                  c.ebreak;c.nop;
                  ori          s4, t5, 1199
                  .4byte 0x00100073 # ebreak
                  sra          sp, a7, s2
                  remw         s7, s10, s4
                  addiw        s9, t3, 1261
                  sraw         s9, ra, s1
                  c.xor        a4, a1
                  slti         sp, t5, 818
5180:             c.xor        s0, a4
                  xor          a0, t1, a1
                  c.or         s1, a5
                  c.andi       a0, 14
                  add          t0, t3, a6
5185:             c.or         a1, a1
                  srli         a3, ra, 35
                  sra          s0, s7, s6
                  ori          t3, s3, 264
                  sub          s1, s8, a1
                  c.andi       s1, -1
                  addiw        s3, s6, -502
                  c.srai       a2, 9
                  c.or         a4, s0
                  xor          gp, zero, s10
                  c.srli       a0, 21
                  c.srai       a1, 9
                  addi         zero, s10, 273
                  div          a4, s4, s6
                  c.andi       a2, 10
                  sub          s5, ra, ra
                  c.srli       a1, 19
                  csrrsi       s6, 0x340, 14
                  c.mv         sp, s10
                  c.ebreak;c.nop;
                  c.mv         a3, s1
                  rem          s6, a0, t5
                  csrrs        s3, 0x340, t4
                  auipc        s3, 536744
                  c.srli       a5, 4
                  c.mv         t3, t5
                  mulhsu       tp, a4, ra
                  sraiw        zero, s7, 31
                  andi         t0, s2, -284
                  c.addw       a3, a2
                  sltiu        a5, zero, 1834
                  sltu         s10, a4, s2
                  csrrci       s11, 0x340, 0
                  slli         s7, s5, 48
                  c.subw       s0, a1
                  sll          s3, a4, s8
                  sllw         a3, tp, s10
                  divw         t0, a3, s11
                  xor          s0, t5, t3
                  csrrsi       s8, 0x340, 0
                  slti         s6, a4, -1837
                  sll          t3, s10, s0
                  div          a1, zero, s3
                  c.and        a4, a0
                  addi         s7, t5, 306
                  srl          s4, s3, s10
                  and          a5, a0, s2
                  srli         a7, t6, 6
                  c.addw       a0, s0
                  slliw        s8, t2, 14
                  slliw        s8, t4, 21
                  bltu         a0, a2, 5256f
                  sll          s1, a3, s3
                  mul          s1, a1, zero
                  blt          t4, a7, 5256f
                  bltu         s6, s7, 5249f
                  andi         a4, a1, 1212
                  c.andi       a3, 9
                  sra          s11, a0, t0
                  c.andi       s1, -1
                  bne          s11, t6, 5261f
                  csrrw        a4, 0x340, a3
                  div          t3, s5, a0
                  csrrs        tp, 0x340, s8
5249:             sub          a4, t3, s4
                  c.li         s11, -1
                  c.andi       s1, -1
                  c.addi4spn   a1, sp, 224
                  srai         s7, a3, 38
                  csrrc        s9, 0x340, s3
                  mulhu        s2, t6, s10
5256:             c.sub        a4, s0
                  csrrci       a7, 0x340, 0
                  sub          s9, a2, t4
                  c.mv         t0, t6
                  addw         t5, s6, t3
5261:             mulw         zero, s1, t3
                  sltiu        s6, ra, -1198
                  bltu         a3, ra, 5275f
                  xor          a4, s2, a0
                  c.addi4spn   a3, sp, 336
                  c.li         s8, 8
                  c.addi4spn   a0, sp, 176
                  csrrw        a7, 0x340, tp
                  mulh         s9, gp, a6
                  ori          s7, t4, -1659
                  nop
                  c.lui        s7, 6
                  c.slli       s6, 16
                  nop
5275:             lui          tp, 78871
                  slt          gp, gp, t5
                  mul          s5, s10, gp
                  c.sub        s1, s0
                  c.ebreak;c.nop;
                  c.lui        a3, 20
                  sra          t5, a0, s10
                  c.addw       a1, a3
                  remw         s1, t2, zero
                  srliw        t0, s11, 17
                  csrrw        a0, 0x340, a1
                  fence
                  bltu         s10, s11, 5288f
5288:             add          s9, t3, a3
                  c.or         s0, a0
                  bltu         s2, sp, 5303f
                  c.xor        a2, s0
                  and          a3, s7, s7
                  c.addiw      a4, -1
                  fence
                  srli         s0, t6, 46
                  c.srli       s1, 26
                  addw         s0, t3, a6
                  bne          s0, a5, 5309f
                  add          s7, s11, a1
                  slt          a3, a5, a1
                  subw         tp, a6, gp
                  c.subw       a3, s0
5303:             subw         a1, s9, tp
                  bne          s3, a2, 5315f
                  sraw         a0, s7, a4
                  c.and        s0, a5
                  c.li         s6, 22
                  slti         t3, a4, 215
5309:             remw         s1, gp, sp
                  sraw         t6, s0, gp
                  srlw         t6, a2, s8
                  beq          a0, sp, 5319f
                  c.nop
                  addw         t5, t0, s1
5315:             sll          t3, sp, tp
                  csrrs        t5, 0x340, a3
                  bgeu         a2, s3, 5337f
                  divu         s11, s11, s11
5319:             csrrs        s8, 0x340, a0
                  csrrsi       s2, 0x340, 0
                  fence
                  c.beqz       s1, 5327f
                  sltiu        a6, s8, 1011
                  slliw        a4, a2, 24
                  c.addiw      gp, -1
                  c.and        a2, a3
5327:             xori         a2, t2, -1583
                  remu         s11, s6, t5
                  c.ebreak;c.nop;
                  c.slli       s4, 7
                  c.lui        s7, 21
                  fence.i
                  c.lui        tp, 31
                  bgeu         ra, tp, 5352f
                  sllw         tp, a1, s1
                  add          a2, s3, t3
5337:             csrrci       gp, 0x340, 0
                  mulh         a2, tp, a7
                  mulh         a3, s6, a0
                  divw         t4, a0, t0
                  c.addw       a2, a0
                  rem          a6, s4, tp
                  div          t4, ra, s8
                  csrrw        s6, 0x340, s6
                  c.nop
                  c.lui        a4, 13
                  remu         gp, t0, s1
                  sll          t6, t4, a3
                  c.lui        s8, 18
                  c.sub        a5, a2
                  div          s3, a3, a1
5352:             csrrc        s10, 0x340, a5
                  addiw        t4, t0, 535
                  srai         a1, s8, 56
                  c.addi       s2, -1
                  srliw        t6, a2, 8
                  fence.i
                  csrrsi       tp, 0x340, 0
                  mul          a1, s8, t4
                  .4byte 0x00100073 # ebreak
                  csrrsi       a1, 0x340, 0
                  .4byte 0x00100073 # ebreak
                  csrrwi       gp, 0x340, 22
                  csrrwi       s8, 0x340, 14
                  c.sub        a2, s1
                  c.or         a2, a4
                  xori         s1, t5, -1583
                  srli         a1, a1, 61
                  csrrwi       sp, 0x340, 7
                  mulhsu       a5, s7, t0
                  fence
                  c.addiw      s3, -1
                  c.or         a2, a2
                  bge          a5, s3, 5381f
                  slli         t6, t4, 16
                  divw         s4, t4, gp
                  beq          s6, s6, 5390f
                  mulhsu       gp, gp, t1
                  c.addw       a0, a4
                  c.and        a3, a3
5381:             srlw         sp, gp, s11
                  c.andi       a1, -1
                  c.sub        a0, a4
                  c.add        s3, s8
                  c.and        a5, s0
                  blt          a6, a5, 5388f
                  mulhu        s6, a0, t1
5388:             andi         s5, t6, 1250
                  div          a4, ra, t0
5390:             c.srli       s0, 12
                  div          a1, a7, a7
                  mulw         s3, s4, t3
                  sll          s8, s1, tp
                  auipc        t5, 810803
                  div          a2, a5, ra
                  andi         t5, t6, -301
                  bne          t0, gp, 5413f
                  c.sub        s1, s1
                  addw         s10, s0, a5
                  srli         s1, a1, 29
                  remu         a3, tp, a5
                  sllw         sp, sp, sp
                  divu         zero, a4, t4
                  sub          tp, s1, a5
                  c.slli       sp, 4
                  andi         t0, s9, -205
                  c.add        t5, s8
                  c.bnez       a2, 5412f
                  c.srai       a0, 2
                  csrrci       s5, 0x340, 4
                  fence.i
5412:             csrrc        s0, 0x340, sp
5413:             lui          s10, 731691
                  csrrs        tp, 0x340, t1
                  div          s2, t6, s9
                  remw         a5, t0, s9
                  mul          a3, a3, a7
                  srl          s9, t3, t1
                  slli         s3, a1, 62
                  c.srli       a4, 25
                  sll          s1, s9, s2
                  c.add        s0, a7
                  srlw         s2, a5, a3
                  andi         tp, a2, -1467
                  subw         s8, a3, a1
                  divuw        t4, sp, ra
                  csrrw        t6, 0x340, s7
                  sllw         s7, s1, zero
                  c.addi16sp   sp, 208
                  srl          s1, a3, s4
                  srlw         t4, s10, s6
                  mul          gp, a0, ra
                  ori          s6, gp, 1
                  and          s1, s5, tp
                  mulh         t0, a1, s9
                  csrrc        s4, 0x340, s4
                  mulh         a7, s11, t2
                  mulhu        a0, a0, t0
                  remw         a1, a7, t1
                  c.addi4spn   a0, sp, 288
                  fence.i
                  sraw         tp, s10, s1
                  csrrwi       s3, 0x340, 15
                  c.addi16sp   sp, -16
                  .4byte 0x00100073 # ebreak
                  ori          a0, zero, 1018
                  c.lui        s4, 12
                  c.bnez       a3, 5451f
                  addiw        a3, a2, 413
                  srlw         t0, a6, s10
5451:             auipc        a2, 204496
                  subw         s10, t0, ra
                  addi         a5, a7, 598
                  slliw        a6, s9, 5
                  c.addi       a3, 27
                  srl          t4, a1, a7
                  c.addi16sp   sp, -16
                  c.add        a0, s8
                  xor          a0, zero, a5
                  lui          s10, 273747
                  csrrw        s3, 0x340, zero
                  remuw        s2, s8, s9
                  beq          t1, s8, 5469f
                  slti         a4, zero, -1049
                  and          a4, zero, s10
                  divw         a7, s7, t5
                  c.slli       s10, 17
                  bltu         t2, t4, 5471f
5469:             c.li         s1, 25
                  srai         gp, t6, 18
5471:             .4byte 0x00100073 # ebreak
                  .4byte 0x00100073 # ebreak
                  rem          a0, s11, t4
                  c.lui        gp, 12
                  c.mv         gp, s6
                  div          a6, t2, a2
                  auipc        s9, 214085
                  slli         a6, a3, 52
                  rem          s7, t1, s9
                  c.ebreak;c.nop;
                  slli         tp, t4, 61
                  c.bnez       a0, 5496f
                  c.li         t5, 24
                  c.xor        a5, a1
                  c.addi4spn   a1, sp, 912
                  remw         sp, t4, tp
                  sraiw        a5, t2, 28
                  c.nop
                  ori          s10, s3, -1526
                  c.beqz       a1, 5497f
                  c.li         sp, 13
                  divw         gp, s9, a6
                  divuw        s2, s10, t5
                  csrrwi       a1, 0x340, 10
                  sub          s6, t0, t3
5496:             mulhsu       s9, t6, t3
5497:             auipc        tp, 744463
                  div          s5, s1, t2
                  mulhu        a5, s8, a3
                  c.addi       t6, 2
                  or           t6, a6, t4
                  slli         s3, s9, 30
                  rem          t0, s5, s8
                  csrrc        s2, 0x340, zero
                  lui          a7, 756470
                  slliw        s8, s6, 17
                  and          s3, s6, t6
                  remw         a2, s5, a2
                  csrrsi       s2, 0x340, 20
                  sll          s5, t0, s3
                  csrrwi       s5, 0x340, 9
                  slliw        s5, t6, 23
                  divuw        t5, a3, t6
                  c.addw       s0, a3
                  remuw        t3, s8, s3
                  mulhsu       zero, t6, s4
                  c.beqz       a5, 5529f
                  fence
                  xor          t3, sp, t3
                  c.bnez       a5, 5529f
                  addiw        zero, s4, -319
                  and          gp, a5, a4
                  csrrsi       s1, 0x340, 7
                  lui          s0, 143134
                  remu         a5, s2, s11
                  div          sp, s1, a7
                  csrrci       s10, 0x340, 0
                  csrrw        s1, 0x340, a5
5529:             c.nop
                  mul          t4, s2, s2
                  mul          s2, zero, s7
                  fence.i
                  mulh         t4, s9, s1
                  c.mv         a5, s4
                  mulh         tp, a1, s10
                  c.andi       a5, 28
                  c.lui        s2, 28
                  divuw        gp, t3, s1
                  addiw        s11, a7, -2015
                  c.and        a1, a3
                  addi         gp, s8, -1621
                  slt          a5, a7, sp
                  csrrsi       a1, 0x340, 10
                  nop
                  sraiw        s4, s9, 26
                  c.li         a5, -1
                  srli         sp, sp, 25
                  bltu         s8, s3, 5564f
                  lui          a0, 798456
                  srlw         t3, t2, tp
                  srl          t5, s6, s4
                  c.ebreak;c.nop;
                  c.li         s3, -1
                  csrrsi       s10, 0x340, 0
                  and          zero, zero, zero
                  bge          a5, a1, 5560f
                  bgeu         gp, tp, 5571f
                  csrrsi       s4, 0x340, 0
                  remu         s11, s1, t1
5560:             and          gp, t3, sp
sub_4_33:         jal          t6, 0f
0:                c.j          7f
1:                c.j          3f
2:                jal          t0, 20f
3:                c.j          9f
4:                c.j          10f
5:                c.j          1b
6:                c.j          12f
7:                jal          a3, 25f
8:                jal          tp, 14f
9:                c.j          4b
10:               c.j          21f
11:               c.j          29f
12:               jal          a5, 28f
13:               c.j          11b
14:               jal          t6, 2b
15:               c.j          6b
16:               c.j          17f
17:               jal          s4, 23f
18:               jal          tp, 27f
19:               jal          a4, 18b
20:               c.j          15b
21:               jal          gp, 13b
22:               c.j          24f
23:               c.j          8b
24:               c.j          19b
25:               c.j          26f
26:               jal          gp, 22b
27:               jal          tp, 16b
28:               jal          a3, 5b
29:               fence
                  sra          a7, t2, zero
                  divw         a0, s9, s2
                  mul          s6, s1, s11
5564:             bne          s2, s1, 5568f
                  c.add        a4, t5
                  c.and        s0, a3
                  mul          a5, t5, a4
5568:             csrrwi       t6, 0x340, 25
                  slti         tp, s9, 170
                  c.beqz       a0, 5576f
5571:             add          tp, a6, gp
                  blt          s3, a6, 5575f
                  csrrci       a6, 0x340, 22
                  blt          s11, t1, 5592f
5575:             beq          s5, a4, 5584f
5576:             slliw        s9, s2, 18
                  csrrwi       s3, 0x340, 30
                  auipc        a4, 398795
                  srlw         s3, gp, ra
                  srl          s3, s8, a4
                  fence
                  srl          tp, a1, s8
                  addiw        s2, s9, 704
5584:             c.li         s10, -1
                  c.xor        a4, a2
                  bltu         zero, s9, 5599f
                  slli         a3, zero, 3
                  or           t0, a0, t5
                  srai         tp, sp, 10
                  divw         s0, s7, tp
                  or           gp, s7, s0
5592:             slt          a7, s8, s10
                  c.beqz       a5, 5605f
                  bne          s5, a3, 5612f
                  addw         tp, a2, a1
                  c.andi       s1, -1
                  divw         a5, t5, s3
                  fence.i
5599:             slliw        t6, sp, 6
                  sub          s9, a5, s1
                  mulhu        s11, a1, ra
                  mulhu        s4, a5, s2
                  or           a5, a0, s8
                  addi         t5, sp, -1528
5605:             bgeu         gp, t6, 5618f
                  xori         a6, tp, 1810
                  xori         a4, s0, -985
                  remuw        s11, s1, sp
                  xori         t0, s8, 696
                  addiw        t6, sp, 1593
                  csrrc        s11, 0x340, s6
5612:             div          a3, s0, a2
                  srliw        s3, t3, 5
                  .4byte 0x00100073 # ebreak
                  ori          a6, s3, -356
                  mulhu        a1, s2, gp
                  c.mv         sp, s1
5618:             c.addi       a0, -1
                  sltu         a6, s1, t6
                  or           s10, a5, t0
                  sltiu        s10, a1, -86
                  mulhsu       a7, a3, s0
                  c.subw       a4, s1
                  auipc        t4, 532468
                  and          s3, s0, s1
                  lui          zero, 29582
                  sub          a5, ra, a4
                  sltiu        a3, s5, 169
                  .4byte 0x00100073 # ebreak
                  blt          t6, t0, 5635f
                  c.and        a5, a1
                  c.ebreak;c.nop;
                  blt          a5, ra, 5650f
                  ori          tp, a4, 1871
5635:             remuw        gp, tp, zero
                  addi         s5, t1, -429
                  .4byte 0x00100073 # ebreak
                  c.bnez       a3, 5649f
                  sraw         s11, t5, t2
                  c.beqz       a3, 5647f
                  slliw        s1, a3, 27
                  c.sub        a4, a5
                  c.srai       a0, 2
                  bne          tp, a5, 5655f
                  divu         s11, s5, gp
                  beq          a2, a0, 5649f
5647:             addiw        s11, t2, -1947
                  sra          s10, t3, t2
5649:             .4byte 0x00100073 # ebreak
5650:             xori         s9, s2, -1692
                  srai         a3, t1, 61
                  ori          tp, s0, 691
                  rem          t4, s5, t4
                  fence.i
5655:             csrrw        s11, 0x340, t5
                  slt          s2, a1, s2
                  auipc        sp, 631253
                  subw         s9, s2, s3
                  c.addi16sp   sp, 480
                  addi         s4, zero, 0 #init loop 1 counter
                  mulh         t4, a4, a6
                  addi         a1, zero, -8 #init loop 1 limit
sub_4_112_1_t:    c.li         a6, 1
                  addi         s4, s4, -8 #update loop 1 counter
                  addi         a4, zero, -10 #init loop 0 counter
                  divu         tp, a6, s1
                  addi         a3, zero, 16 #init loop 0 limit
sub_4_112_0_t:    add          zero, a2, tp
                  addi         a4, a4, 2 #update loop 0 counter
                  bne          a4, a3, sub_4_112_0_t #branch for loop 0
                  sraiw        s1, t2, 26
                  bge          s4, a1, sub_4_112_1_t #branch for loop 1
                  c.addi16sp   sp, -16
                  csrrwi       tp, 0x340, 14
                  csrrc        gp, 0x340, t2
                  c.ebreak;c.nop;
                  bge          a1, s10, 5676f
                  c.li         s0, 31
                  c.addw       a2, a3
                  c.srai       a2, 27
                  mulh         a4, a1, t6
                  remu         a0, a5, t4
                  div          s11, zero, tp
                  srliw        a2, s10, 10
                  addi         a7, s7, 1636
                  addw         sp, sp, a2
                  srliw        s7, zero, 21
                  csrrs        t5, 0x340, a3
                  mulhsu       a3, t3, a5
5676:             c.addw       a0, s1
                  nop
                  or           s4, s2, gp
                  c.addi4spn   s0, sp, 336
                  slti         sp, t4, 635
                  and          a4, s7, s11
                  csrrsi       t4, 0x340, 0
                  sra          s10, gp, s3
                  nop
                  c.add        s6, t0
                  c.addi4spn   s1, sp, 16
                  c.srli       a0, 1
                  beq          s1, t2, 5708f
                  c.mv         t3, t0
                  c.ebreak;c.nop;
                  c.mv         s4, s0
                  sub          a2, s4, a5
                  csrrwi       a7, 0x340, 18
                  beq          s5, s9, 5714f
                  c.nop
                  ori          zero, a7, 1567
                  c.srli       a1, 6
                  sub          a1, a6, sp
                  c.add        s0, s9
                  srai         s0, t2, 57
                  ori          t4, t5, -717
                  divw         gp, s0, s6
                  bgeu         s3, s0, 5704f
5704:             mulhu        a6, s3, a2
                  mulh         s7, s2, s4
                  fence.i
                  c.addi4spn   a4, sp, 336
5708:             divuw        a4, t3, a3
                  srai         a5, s4, 1
                  mul          t3, a5, s0
                  slt          s9, t1, gp
                  c.slli       s6, 3
                  srl          s8, t4, sp
5714:             c.subw       s1, a3
                  c.srli       a0, 18
                  c.mv         a3, a1
                  .4byte 0x00100073 # ebreak
                  mul          s11, t1, t5
                  and          a6, s2, s8
                  or           a2, zero, a6
                  la           sp, region_0+1259 #start riscv_load_store_rand_instr_stream_19
                  lhu          t6, 97(sp)
                  subw         tp, a1, s11
                  c.or         a1, s0
                  c.addiw      s11, -1
                  addw         gp, a3, a0
                  lbu          s9, -227(sp)
                  c.lui        a4, 20
                  lb           tp, -230(sp)
                  lbu          s6, 228(sp)
                  lbu          s9, -247(sp)
                  lb           t5, 88(sp)
                  sltiu        s0, s5, -1717
                  slliw        s6, t5, 29
                  srai         a6, ra, 9
                  remu         tp, a0, t0
                  sh           s2, 191(sp)
                  srl          a2, s5, sp
                  sh           a5, 105(sp)
                  lb           s9, 184(sp)
                  slli         s4, s6, 34
                  sraiw        a6, a7, 10
                  srai         s6, sp, 49
                  srliw        s11, sp, 8
                  remuw        a2, tp, s9
                  sb           a1, -124(sp)
                  fence.i
                  lbu          a1, 236(sp)
                  sb           s9, 94(sp)
                  csrrc        s4, 0x340, a7
                  c.andi       a3, 5
                  csrrc        s8, 0x340, t3
                  lb           s10, -6(sp)
                  lw           s8, 197(sp)
                  remw         a7, a1, s1
                  c.and        s1, a1
                  c.ebreak;c.nop;
                  sraw         t5, s7, t6
                  andi         a7, s9, 31
                  sb           a4, 175(sp)
                  lbu          a3, -121(sp)
                  lb           t3, 192(sp) #end riscv_load_store_rand_instr_stream_19
                  c.lui        s6, 12
                  csrrwi       s8, 0x340, 26
                  c.and        a5, a2
                  slli         gp, t3, 23
                  sraiw        a3, s3, 9
                  c.or         a3, a4
                  c.subw       a2, a2
                  xor          a1, sp, a1
                  blt          a0, s3, 5735f
                  srliw        s9, a1, 8
                  c.addi4spn   a4, sp, 368
                  remuw        t4, zero, t0
                  srai         a6, t4, 11
                  c.slli       s7, 13
5735:             lui          t3, 879
                  sub          t3, t1, zero
                  csrrw        t3, 0x340, t3
                  add          s4, a3, s8
                  remw         s8, s9, s6
                  beq          s5, s5, 5742f
                  mulhsu       s0, ra, s3
5742:             sll          a5, s11, s5
                  mulw         a5, s2, s8
                  beq          a1, t3, 5760f
                  sll          s3, tp, s0
                  csrrw        s7, 0x340, a0
                  sllw         t5, s0, s7
                  c.add        s1, s2
                  div          gp, s9, tp
                  and          a7, gp, a6
                  c.addi16sp   sp, 48
                  ori          s5, a6, 1627
                  c.beqz       s0, 5769f
                  divuw        s4, s10, a3
                  rem          s4, a6, t1
                  la           s6, region_1+1723 #start riscv_load_store_rand_instr_stream_10
                  lb           gp, -7(s6)
                  sb           s4, -7(s6)
                  mulhu        s7, a4, t5
                  sraw         a1, s2, s2
                  sd           a4, -11(s6)
                  div          s5, s8, s2
                  lbu          s9, -6(s6)
                  lbu          a6, 4(s6)
                  lbu          s0, -14(s6)
                  lh           sp, -5(s6)
                  c.addi       s3, 14
                  subw         t6, a3, a2
                  sb           s7, 4(s6)
                  sw           t2, 9(s6)
                  sb           ra, -6(s6)
                  addw         a2, s0, gp
                  lbu          t3, -10(s6)
                  lwu          a2, 13(s6)
                  lwu          gp, -3(s6)
                  csrrci       t5, 0x340, 0
                  lb           a6, -2(s6)
                  lbu          s8, -14(s6)
                  lbu          t6, -12(s6)
                  lbu          a7, -6(s6)
                  lbu          t0, 8(s6)
                  csrrw        s5, 0x340, t4
                  mulh         gp, s9, t5
                  sb           s9, 5(s6)
                  sb           gp, -2(s6)
                  lbu          t6, 8(s6)
                  c.sub        s0, a1
                  sb           gp, -1(s6)
                  lbu          a4, -10(s6)
                  lbu          a7, 16(s6)
                  andi         a2, t2, -1232
                  lwu          s0, -11(s6) #end riscv_load_store_rand_instr_stream_10
                  divw         s4, s10, s9
                  xori         t5, t6, 1137
                  sltiu        a4, ra, 237
                  add          s1, t5, a6
5760:             div          s4, s8, a4
                  xor          a4, s1, s7
                  srai         s9, a3, 30
                  auipc        a7, 537772
                  c.mv         t0, s2
                  andi         s4, s7, 855
                  lui          a0, 720051
                  blt          s9, sp, 5787f
                  c.andi       a4, -1
5769:             divw         t0, t3, a4
                  c.addw       s0, a5
                  rem          a0, s3, a6
                  c.nop
                  slliw        a4, s9, 25
                  c.add        s8, s11
                  remu         s9, s11, t3
                  slli         s5, tp, 26
                  mulhsu       s6, ra, s10
                  addi         a3, a2, -1539
                  c.slli       a0, 3
                  beq          t0, sp, 5787f
                  srliw        t5, gp, 22
                  c.subw       s0, a1
                  sraw         t4, s6, s1
                  srliw        a4, zero, 15
                  sraw         s4, s1, s4
                  auipc        s5, 805912
                  la           s4, region_1+1341 #start load_store_instr_stream_0
                  la           tp, region_0+611 #start load_store_instr_stream_1
                  lbu          zero, -22(tp)
                  lbu          s10, -46(s4)
                  sh           tp, -381(s4)
                  sb           t3, 62(tp)
                  lb           s10, -342(s4)
                  lbu          s10, -50(tp)
                  sh           s3, 45(tp)
                  lh           a7, -227(s4)
                  sh           zero, 17(tp) #end load_store_instr_stream_1
                  lh           s0, 635(s4) #end load_store_instr_stream_0
5787:             csrrs        a7, 0x340, s10
                  divuw        s11, s5, s5
                  blt          a5, t4, 5792f
                  csrrwi       s3, 0x340, 13
                  lui          a4, 307211
5792:             .4byte 0x00100073 # ebreak
                  subw         a0, sp, s7
                  ori          s1, a4, 629
                  divu         sp, ra, t2
                  remw         s0, s5, a3
                  remuw        t0, tp, t5
                  sub          s5, a5, t1
                  slti         t3, t3, -1438
                  sra          s2, t0, a2
                  mulhsu       t6, s6, s9
                  bgeu         s11, s1, 5822f
                  csrrs        gp, 0x340, s2
                  mulh         sp, s1, a3
                  csrrs        a0, 0x340, t2
                  sraiw        t5, a0, 29
                  remw         s10, t5, a6
                  blt          s7, t4, 5812f
                  remw         s1, s7, t3
                  and          t4, a4, t0
                  ori          s9, ra, 1473
5812:             srai         s0, t0, 61
                  c.addi16sp   sp, 208
                  c.nop
                  csrrwi       s1, 0x340, 7
                  srli         sp, a4, 57
                  mulw         s8, t1, a1
                  srliw        t4, t2, 17
                  bgeu         a0, t5, 5828f
                  div          a4, s7, s2
                  csrrsi       tp, 0x340, 0
5822:             sra          s5, s3, s3
                  c.sub        a0, a0
                  srai         s10, a3, 17
                  csrrc        s0, 0x340, s8
                  c.add        tp, a0
                  bltu         zero, s8, 5838f
5828:             c.srai       a1, 18
                  c.xor        s0, a5
                  fence.i
                  c.addi       gp, -1
                  c.srai       a4, 12
                  csrrc        a4, 0x340, ra
                  mul          t6, t5, a5
                  c.srai       a3, 1
                  mulh         s1, s4, a0
                  sltu         a7, ra, s10
5838:             bltu         s1, t0, 5845f
                  c.srli       a5, 28
                  csrrw        zero, 0x340, tp
                  slti         t4, zero, 1407
                  slti         zero, s8, 440
                  beq          a2, t2, 5859f
                  c.srai       a2, 14
5845:             c.and        a1, a3
                  c.and        a3, a1
                  slt          s10, s8, s0
                  sraiw        zero, t5, 21
                  remuw        s8, s4, t1
                  blt          s1, gp, 5870f
                  divw         s0, t6, t6
                  mulh         s1, s11, t0
                  c.and        a1, s1
                  mulhu        s11, a6, a2
                  csrrc        a5, 0x340, s7
                  c.li         s7, -1
                  bge          a2, tp, 5874f
                  csrrc        a5, 0x340, a5
5859:             bltu         t1, s6, 5879f
                  c.add        s5, a1
                  divuw        s4, s2, t2
                  fence
                  remu         t0, gp, s1
                  csrrs        s7, 0x340, s10
                  c.addi16sp   sp, 80
                  srli         a3, t6, 42
                  srli         s1, s3, 24
                  .4byte 0x00100073 # ebreak
                  csrrwi       a6, 0x340, 15
5870:             xori         s10, s9, 1
                  c.srli       a2, 24
                  xor          s5, t5, s8
                  .4byte 0x00100073 # ebreak
5874:             srliw        t0, t2, 9
                  bge          a2, sp, 5879f
                  remw         t3, ra, s0
                  c.beqz       s1, 5889f
                  sraiw        s3, a4, 13
5879:             remu         sp, a5, s1
                  slli         zero, a1, 25
                  c.slli       s2, 15
                  c.or         s1, a2
                  csrrwi       a1, 0x340, 21
                  xori         tp, t3, -1292
                  fence
                  csrrw        s0, 0x340, s3
                  bltu         a1, a4, 5898f
                  c.nop
5889:             or           t3, t4, s7
                  c.subw       a0, s0
                  or           s4, s8, t0
                  addiw        t6, a7, 26
                  fence
                  bgeu         s2, s7, 5903f
                  srl          a2, ra, a1
                  srl          a1, t5, s6
                  blt          s8, a3, 5913f
5898:             subw         gp, t0, s10
                  beq          s6, a4, 5912f
                  c.add        gp, s2
                  srlw         t6, t0, a1
                  c.addiw      s9, 2
5903:             addi         s8, s5, -1945
                  c.lui        a0, 19
                  divu         t6, zero, gp
                  c.nop
                  srl          tp, s11, s9
                  addiw        s9, zero, 1733
                  c.lui        t3, 12
                  nop
                  csrrs        s9, 0x340, s3
5912:             slli         a7, ra, 34
5913:             csrrc        t6, 0x340, s2
                  c.lui        a0, 14
                  .4byte 0x00100073 # ebreak
                  .4byte 0x00100073 # ebreak
                  sltiu        s11, s9, 124
                  csrrwi       s7, 0x340, 15
                  mulh         t3, a4, tp
                  c.add        a5, t1
                  csrrci       s8, 0x340, 3
                  divu         a7, tp, s9
                  srli         gp, sp, 38
                  c.subw       a1, a5
                  slti         zero, s6, 109
                  nop
                  addi         t0, t6, 1657
                  slli         s10, t6, 16
                  c.addiw      t4, -1
                  c.xor        a3, a3
                  c.lui        a7, 15
                  fence
                  c.add        t0, t4
                  nop
                  c.li         a2, 21
                  fence.i
                  bltu         tp, a0, 5950f
                  subw         t3, t3, a7
                  divw         a5, s5, s3
                  c.addi16sp   sp, -16
                  csrrci       s0, 0x340, 0
                  sraiw        a4, s11, 17
                  addw         sp, s9, t4
                  c.sub        a4, a1
                  la           s4, region_1+1330 #start load_store_instr_stream_2
                  la           a5, region_1+1483 #start load_store_instr_stream_1
                  lb           tp, 25(s4)
                  la           s5, region_1+1438 #start load_store_instr_stream_0
                  lhu          s3, 228(s4)
                  sb           a7, -22(a5)
                  sb           t3, -201(s4)
                  sw           s1, 42(s5)
                  lb           t5, -611(s4)
                  sb           t0, 143(a5)
                  lbu          a2, 87(a5)
                  sw           s10, -1206(s4)
                  lbu          s8, 156(s4)
                  lbu          s10, 21(s5)
                  lb           s3, -219(s4)
                  lb           s2, -204(a5)
                  sb           s8, -25(s5)
                  sh           s5, -147(a5) #end load_store_instr_stream_1
                  lb           a7, -9(s5)
                  sb           tp, -1113(s4) #end load_store_instr_stream_2
                  lb           zero, -57(s5) #end load_store_instr_stream_0
                  remuw        gp, a2, s4
                  beq          a4, a6, 5947f
5947:             bge          s2, s4, 5965f
                  c.srai       a2, 19
                  slti         t6, s10, 1158
5950:             srai         t3, s4, 21
                  andi         s3, s9, -913
                  slt          s11, t2, sp
                  c.mv         s9, tp
                  bge          s4, s9, 5970f
                  c.or         s1, s1
                  addi         a3, s3, -1164
                  bltu         t2, s10, 5971f
                  mulw         a5, s6, t4
                  lui          s10, 825719
                  c.slli       a4, 3
                  xor          s1, ra, t1
                  c.srli       a2, 21
                  srai         s8, s2, 44
                  xori         s5, sp, -579
5965:             divw         s0, s2, t0
                  c.sub        s0, s1
                  sraw         a2, t1, a6
                  and          t6, sp, a3
                  addiw        s6, a0, -947
5970:             bge          s5, gp, 5982f
5971:             c.sub        a0, a5
                  mulh         s9, s8, s3
                  csrrc        gp, 0x340, a4
                  or           s4, t0, a7
                  c.add        t0, a6
                  .4byte 0x00100073 # ebreak
                  slli         s1, s5, 22
                  c.addi4spn   a4, sp, 320
                  sraiw        s2, sp, 24
                  .4byte 0x00100073 # ebreak
                  c.addiw      s9, 11
5982:             c.li         a3, 26
                  and          a2, a3, a7
                  srli         s6, sp, 8
                  sub          a4, s6, sp
                  bne          t2, s11, 5992f
                  rem          a6, a7, s4
                  addi         s2, tp, -1837
                  c.beqz       s0, 5992f
                  c.xor        a2, a3
                  c.srai       a1, 25
5992:             remuw        a5, a6, s11
                  xori         s7, t5, -1927
                  c.lui        a4, 27
                  csrrc        s5, 0x340, a6
                  mul          s8, t5, a6
                  slliw        tp, t2, 16
                  andi         tp, s5, -570
                  bgeu         s0, t5, 6005f
                  c.beqz       a4, 6002f
                  c.and        a4, a5
6002:             c.mv         s1, s2
                  sraiw        s1, s6, 22
                  csrrci       a2, 0x340, 0
6005:             csrrwi       s2, 0x340, 20
                  sll          t0, ra, s7
                  srl          t6, t6, tp
                  auipc        t4, 702602
                  bgeu         s8, a0, 6014f
                  c.mv         a3, a0
                  slliw        a6, s5, 10
                  c.sub        a1, a4
                  sll          a6, t5, a4
6014:             and          s2, s6, a5
                  c.lui        a4, 24
                  ori          t4, s10, -1474
                  c.srli       s1, 27
                  sra          s9, s2, zero
                  addiw        t4, t1, 1110
                  c.and        s0, a4
                  c.addi4spn   a5, sp, 480
                  c.sub        s1, a4
                  sll          a6, a2, gp
                  addi         s10, t6, 1232
                  c.subw       a3, a5
                  sraiw        a6, t6, 3
                  c.xor        s1, a4
                  addi         a6, t1, 1016
                  c.srli       a3, 10
                  la           sp, region_1+51 #start riscv_load_store_hazard_instr_stream_19
                  lh           s9, 53(sp)
                  lh           zero, 3(sp)
                  sb           s6, 3(sp)
                  sh           s3, -15(sp)
                  sb           s3, 63(sp)
                  srl          a1, t4, a5
                  c.andi       a1, 17
                  fence.i
                  sh           s5, 63(sp)
                  sb           s2, 63(sp)
                  lb           s6, 31(sp)
                  divu         s8, t6, s10
                  remuw        a1, s3, a0
                  lbu          t4, -41(sp)
                  sb           zero, -22(sp)
                  lh           s1, -27(sp)
                  sb           a1, -32(sp)
                  lb           s11, -32(sp) #end riscv_load_store_hazard_instr_stream_19
                  or           t3, a1, s1
                  srlw         t3, t2, a4
                  divuw        a7, ra, s11
                  addi         a0, s7, 1881
                  c.addi       s9, 29
                  slliw        s8, s0, 11
                  c.add        s4, s4
                  remuw        a2, t2, gp
                  c.add        t3, a4
                  rem          sp, a2, t5
                  beq          t0, a3, 6053f
                  c.srai       a2, 18
                  c.sub        s1, s1
                  remw         t4, a5, s8
                  csrrsi       s3, 0x340, 0
                  c.ebreak;c.nop;
                  addi         a0, sp, 200
                  sllw         s3, t0, a0
                  c.srli       a3, 9
                  c.mv         t4, a2
                  c.add        s9, s7
                  sub          t6, a4, s11
                  c.lui        a5, 22
6053:             sltu         t5, a7, ra
                  c.addi4spn   s1, sp, 368
                  divu         t3, s5, s11
                  xori         a0, t5, -223
                  csrrc        s8, 0x340, tp
                  c.li         tp, -1
                  c.addi4spn   a2, sp, 976
                  c.xor        s0, s0
                  slti         gp, a3, 451
                  mulw         zero, a1, a1
                  c.addi16sp   sp, 368
                  subw         a0, sp, s2
                  sltu         a4, s9, a6
                  bltu         s9, t3, 6084f
                  srlw         s4, s9, s4
                  csrrc        a5, 0x340, s6
                  sllw         a6, t2, t4
                  slliw        a7, s11, 18
                  xori         s6, t6, -1392
                  sll          a0, t3, s7
                  blt          a3, a2, 6087f
                  c.beqz       a2, 6080f
                  xori         a0, s6, -39
                  mul          s5, t6, gp
                  c.addw       s1, s0
                  xor          s8, sp, s9
                  c.mv         a7, s8
6080:             c.mv         a3, s6
                  or           gp, a6, s11
                  divw         t0, a4, t1
                  bltu         gp, a4, 6095f
6084:             c.subw       a5, a2
                  divu         a7, t2, a6
                  srai         a5, a2, 41
6087:             mulh         a4, s4, s3
                  c.addiw      t5, 15
                  sraw         zero, a5, s11
                  fence
                  and          a1, ra, a6
                  or           a2, s3, a5
                  fence
                  csrrw        a3, 0x340, s2
6095:             mul          s7, t5, a2
                  remw         a1, s6, a1
                  c.addw       a2, a2
                  mulhu        a1, s2, t4
                  c.addi       s8, -1
                  addiw        s5, t6, -656
                  bge          a1, a0, 6110f
                  sltiu        gp, s7, 1732
                  c.addw       a2, s1
                  csrrsi       s0, 0x340, 3
                  c.srai       a4, 16
                  c.addw       s0, a5
                  fence
                  rem          s1, a4, s3
                  sub          s6, a6, s10
6110:             c.andi       s1, -1
                  lui          sp, 737061
                  fence
                  or           t3, s1, s4
                  slli         s0, s7, 60
                  divw         t0, a5, s1
                  rem          a3, zero, t3
                  c.andi       a0, -1
                  c.or         s1, a3
                  c.subw       s0, s1
                  csrrci       s7, 0x340, 0
                  sraw         s11, sp, ra
                  blt          s9, a5, 6140f
                  c.add        s9, tp
                  sllw         s9, a2, t2
                  c.andi       a4, -1
                  add          s3, ra, zero
                  c.andi       a2, -1
                  and          t5, s8, tp
                  .4byte 0x00100073 # ebreak
                  sraiw        a2, s9, 25
                  subw         a1, sp, a7
                  mulhu        a4, s3, t2
                  srlw         a2, s1, a3
                  c.add        gp, a5
                  remw         a2, gp, a7
                  remu         s9, t1, zero
                  auipc        a1, 30882
                  c.nop
                  sraiw        s10, t0, 20
6140:             sub          t3, a2, t3
                  addi         a3, t2, -387
                  sltu         a3, t5, t6
                  beq          t1, s11, 6148f
                  sll          t3, a4, t2
                  beq          s5, s7, 6151f
                  divuw        s4, s10, s2
                  c.xor        a1, s1
6148:             and          s9, t5, tp
                  mulhsu       a1, tp, s7
                  xor          t5, s0, t2
6151:             c.srai       s1, 15
                  csrrci       a3, 0x340, 0
                  sllw         t3, t3, a3
                  srliw        t3, t1, 30
                  remuw        tp, a3, t6
                  beq          t5, a0, 6160f
                  remu         t0, s8, a0
                  sll          a2, s1, s6
                  bgeu         a5, a5, 6163f
6160:             c.lui        s0, 23
                  beq          s11, a0, 6162f
6162:             divu         s1, zero, s5
6163:             divu         t6, s5, a6
                  c.li         a3, 19
                  divuw        a1, sp, a2
                  c.addw       a0, a3
                  sltu         t4, s8, zero
                  subw         s6, s5, a0
                  auipc        s2, 927007
                  blt          tp, s3, 6173f
                  blt          s1, t2, 6182f
                  srai         a2, t5, 3
6173:             xori         s0, s4, 698
                  or           zero, s11, s0
                  c.beqz       s0, 6187f
                  addi         s1, t0, -1248
                  andi         zero, t1, 245
                  slliw        a1, zero, 12
                  mulh         s8, a2, sp
                  remw         a6, s11, ra
                  remuw        t0, t3, t3
6182:             csrrs        a5, 0x340, t6
                  srliw        tp, t6, 12
                  or           s6, t5, s6
                  c.subw       a2, a4
                  c.sub        s0, a2
6187:             bge          a4, t6, 6204f
                  csrrc        s1, 0x340, t0
                  c.nop
                  csrrc        t0, 0x340, s6
                  addi         t6, a1, 571
                  c.subw       s0, a3
                  sllw         s9, t4, sp
                  c.srai       s1, 17
                  lui          s6, 1043549
                  c.addi16sp   sp, -16
                  sll          a2, tp, s5
                  xor          s7, t5, a4
                  c.sub        a5, a1
                  divw         a2, t4, a4
                  subw         t6, sp, a3
                  bge          ra, a5, 6220f
                  addi         zero, s11, -1432
6204:             nop
                  slti         a6, t0, 137
                  addw         a1, gp, s9
                  remu         gp, a2, a7
                  sub          a4, a5, t1
                  bltu         s11, ra, 6216f
                  remw         s7, a2, t5
                  bge          ra, s5, 6214f
                  mulhsu       a3, t3, s4
                  csrrw        s8, 0x340, t4
6214:             slli         a2, s4, 33
                  sll          tp, tp, a3
6216:             c.addi16sp   sp, -16
                  c.andi       a3, 1
                  blt          s8, t3, 6223f
                  sll          t5, s6, t2
6220:             bgeu         s3, a1, 6223f
                  c.srli       s0, 23
                  c.mv         a3, a2
6223:             csrrc        a1, 0x340, t1
                  ld           t6, 8(t1)
                  slli         s3, t1, 15
                  srli         gp, s2, 26
                  mulh         s9, s2, a7
                  remuw        a2, t2, a6
                  c.andi       a3, 9
                  add          a7, s8, a5
                  csrrs        gp, 0x340, s6
                  addi         t1, t1, 88
                  sltiu        s5, a1, 1823
10786:            addi x16, x31, 1
10786:            c.jr x16
sub_3:            bge          a7, s11, sub_3_stack_p
                  sll          s2, tp, sp
                  c.mv         a4, s3
                  c.andi       a1, 31
sub_3_stack_p:    addi         t1, t1, -40
                  sd           t6, 8(t1)
                  slt          s7, a0, gp
sub_3_8:          jal          t6, 15f
0:                c.j          2f
1:                jal          s2, 26f
2:                jal          t6, 5f
3:                jal          s9, 0b
4:                c.j          7f
5:                jal          s10, 28f
6:                jal          a6, 23f
7:                c.j          16f
8:                jal          s4, 13f
9:                c.j          17f
10:               jal          sp, 20f
11:               c.j          8b
12:               c.j          24f
13:               jal          s1, 3b
14:               jal          s0, 11b
15:               jal          s2, 22f
16:               c.j          6b
17:               jal          a4, 4b
18:               jal          t3, 21f
19:               jal          t4, 9b
20:               jal          t6, 12b
21:               jal          s5, 10b
22:               c.j          1b
23:               jal          t5, 27f
24:               jal          s11, 19b
25:               jal          gp, 30f
26:               c.j          29f
27:               jal          s3, 14b
28:               jal          a1, 25b
29:               jal          sp, 18b
30:               addiw        t6, a6, -570
                  la           s2, region_1+745 #start load_store_instr_stream_2
                  la           s7, region_1+695 #start load_store_instr_stream_1
                  la           s6, region_1+1497 #start load_store_instr_stream_0
                  sb           a1, 46(s2)
                  sb           s3, 4(s6)
                  sb           s7, -52(s7)
                  lb           s1, -32(s7)
                  sb           a2, -41(s2)
                  lbu          t5, 18(s6)
                  lh           s4, 15(s7)
                  lbu          s5, 46(s6)
                  sb           gp, -2(s2)
                  lb           a0, -2(s7)
                  lbu          a1, 2(s2)
                  lb           s1, -28(s7)
                  lh           t4, 37(s7)
                  lh           s9, -5(s7) #end load_store_instr_stream_1
                  lbu          s4, 62(s2) #end load_store_instr_stream_2
                  lbu          tp, -56(s6)
                  sb           s7, -2(s6) #end load_store_instr_stream_0
                  la           t4, region_0+647 #start riscv_load_store_rand_instr_stream_1
                  lbu          a7, 50(t4)
                  lui          s3, 855257
                  lb           s7, -48(t4)
                  c.srli       a4, 20
                  fence
                  sh           gp, -49(t4)
                  subw         sp, s11, s8
                  c.and        s0, a3
                  lb           a0, -20(t4)
                  mulw         a6, a2, a0
                  lbu          s0, 20(t4)
                  mulhsu       gp, t3, a2
                  c.addi16sp   sp, 320
                  sb           ra, -60(t4)
                  sb           t3, -36(t4)
                  c.xor        s1, a3
                  divw         t0, s1, t2
                  csrrwi       s4, 0x340, 5
                  c.andi       a1, 24
                  srliw        s6, a0, 6
                  sb           t1, 7(t4)
                  sh           s3, 45(t4)
                  divw         a0, t6, a1
                  add          gp, sp, s3
                  c.addiw      s10, 12
                  lb           s9, 6(t4)
                  sb           s3, 28(t4)
                  ori          s11, ra, 1424
                  sb           t0, -58(t4)
                  sb           s8, 46(t4)
                  c.ebreak;c.nop;
                  nop
                  srlw         s9, a6, s2
                  divu         a0, s1, a0
                  c.nop
                  c.andi       a0, 9
                  slliw        tp, zero, 29
                  lb           a2, 24(t4)
                  lb           t3, -36(t4)
                  lb           a0, 56(t4) #end riscv_load_store_rand_instr_stream_1
                  la           a6, region_0+1725 #start load_store_instr_stream_1
                  la           t3, region_1+21 #start load_store_instr_stream_0
                  lb           s5, 0(a6)
                  sh           t4, 161(t3)
                  sb           t5, -504(a6)
                  lbu          a3, -4(t3)
                  lh           zero, -229(a6)
                  sb           gp, -1350(a6)
                  lb           s2, -794(a6)
                  sb           tp, 157(t3)
                  sb           a1, -893(a6)
                  sb           t6, 257(a6)
                  lb           s10, -6(t3)
                  lb           a4, 252(t3)
                  lbu          a7, 78(t3)
                  lb           a3, 249(a6)
                  sb           s0, 124(a6)
                  sb           a1, -4(t3)
                  lbu          t0, -135(a6) #end load_store_instr_stream_1
                  sb           a1, 239(t3) #end load_store_instr_stream_0
                  la           s10, region_1+1077 #start load_store_instr_stream_0
                  lb           a3, -130(s10)
                  lb           a1, 137(s10)
                  lbu          t6, 221(s10)
                  la           a6, region_0+1101 #start load_store_instr_stream_1
                  lh           a3, -881(a6)
                  lb           gp, -96(s10)
                  lbu          s1, 152(a6)
                  sb           s2, -134(s10)
                  lb           s8, 694(a6)
                  lb           t3, 478(a6)
                  lbu          t4, -161(s10)
                  lb           s7, -108(s10)
                  lbu          t4, 178(a6) #end load_store_instr_stream_1
                  lwu          s2, 163(s10)
                  sb           gp, -31(s10) #end load_store_instr_stream_0
                  la           sp, region_0+1573 #start riscv_load_store_rand_instr_stream_3
                  lb           a0, 210(sp)
                  lh           a7, 139(sp)
                  lb           s2, -683(sp)
                  xor          t6, a0, t0
                  lb           tp, 80(sp)
                  csrrwi       s1, 0x340, 0
                  sb           a5, -88(sp)
                  sb           t2, -300(sp)
                  c.sub        a4, a1
                  sh           a7, 421(sp)
                  lb           t6, -710(sp)
                  lbu          t5, -1536(sp)
                  mulhsu       s2, s0, a2
                  mul          t6, tp, gp
                  lbu          a7, 317(sp)
                  csrrsi       a2, 0x340, 0
                  fence.i
                  sb           s7, -94(sp)
                  lh           s4, -1397(sp)
                  nop
                  mulhsu       s11, a1, s0
                  lbu          s8, -58(sp)
                  lw           t5, -173(sp)
                  lbu          t4, -838(sp)
                  divw         s6, a4, t5
                  sb           sp, 280(sp)
                  lb           s8, -718(sp)
                  fence.i
                  lbu          s9, -39(sp)
                  lb           t4, -442(sp)
                  ld           gp, -157(sp)
                  add          a4, a4, s9
                  lb           tp, -261(sp)
                  c.slli       t3, 9
                  sh           a3, -1301(sp)
                  addw         a3, t6, s10
                  sw           a1, -857(sp)
                  divu         s7, s1, s2
                  c.add        t5, s2
                  addi         tp, s8, 59
                  lbu          s5, -570(sp)
                  addw         t5, t2, s7
                  rem          t3, t0, s0
                  lbu          t3, -1517(sp)
                  c.lui        s2, 27
                  slt          s11, ra, s0
                  sb           a5, 58(sp)
                  sb           gp, -1410(sp)
                  mulhu        t3, s9, t5
                  sb           t3, 284(sp)
                  lb           s6, -268(sp) #end riscv_load_store_rand_instr_stream_3
                  la           a7, region_1+1874 #start riscv_hazard_instr_stream_7
                  or           t0, s3, t0
                  lb           s8, 9(a7)
                  sb           s10, -7(a7)
                  c.nop
                  sb           s0, -3(a7)
                  mulw         s8, s0, a2
                  lb           s3, -16(a7)
                  sb           a2, 16(a7)
                  lb           s10, 11(a7)
                  addi         s10, t0, 1959
                  mulh         s10, t0, t0
                  srai         t0, s0, 10
                  c.mv         a2, s10
                  lbu          s3, -11(a7)
                  c.addw       s0, s0
                  lbu          t0, -13(a7)
                  lb           s0, -9(a7)
                  lb           s8, -7(a7)
                  slti         a2, s8, 851
                  sb           a2, -16(a7)
                  sb           s10, -7(a7)
                  c.lui        s8, 23
                  add          s0, s0, s0
                  mulhu        s0, s8, a2
                  csrrsi       t0, 0x340, 17
                  c.andi       s0, 24
                  lbu          s0, 4(a7)
                  c.addw       s0, s0
                  slliw        s8, s3, 29
                  csrrsi       a2, 0x340, 10
                  c.addi       s10, 2
                  lbu          s10, 5(a7)
                  .4byte 0x00100073 # ebreak
                  lw           s0, -14(a7)
                  sb           a2, 13(a7)
                  sd           s0, 6(a7)
                  andi         s8, a2, -742
                  lh           s0, -12(a7)
                  remu         s3, a2, s8
                  or           a2, s3, s8
                  auipc        s10, 564254
                  ld           s0, -2(a7)
                  lbu          s10, -1(a7)
                  mulw         s3, s8, s10
                  srlw         t0, s8, s3
                  lb           t0, -14(a7)
                  and          s8, s3, s10
                  lbu          s8, -7(a7)
                  lwu          t0, 14(a7)
                  sh           s0, 2(a7)
                  mulw         a2, t0, s3
                  mulh         s0, s0, s3
                  nop
                  lh           s10, -6(a7) #end riscv_hazard_instr_stream_7
                  addi         sp, zero, 8 #init loop 1 counter
                  addi         s0, zero, 19 #init loop 1 limit
                  srlw         t3, a0, zero
sub_3_37_1_t:     c.or         a0, a2
                  mulh         gp, t6, a0
                  slti         t0, t2, -413
                  addi         s1, gp, -73
                  sll          s3, s9, sp
                  addi         sp, sp, 10 #update loop 1 counter
                  fence
                  div          zero, t6, ra
                  c.xor        a2, a2
                  c.li         a6, 28
                  srliw        t3, a3, 26
                  addi         a7, zero, 7 #init loop 0 counter
                  .4byte 0x00100073 # ebreak
                  addi         a3, zero, 20 #init loop 0 limit
                  auipc        s4, 359338
                  c.or         a5, s1
sub_3_37_0_t:     c.li         t0, -1
                  csrrci       s5, 0x340, 0
                  c.lui        a6, 6
                  c.addiw      a1, 18
                  addi         a7, a7, 10 #update loop 0 counter
                  c.addiw      tp, 16
                  sraiw        t6, sp, 24
                  sltu         t4, zero, t6
                  auipc        a2, 324182
                  c.srai       a4, 3
                  blt          a7, a3, sub_3_37_0_t #branch for loop 0
                  srli         s5, tp, 51
                  csrrci       s7, 0x340, 0
                  subw         t6, tp, s9
                  bltu         sp, s0, sub_3_37_1_t #branch for loop 1
                  slt          t5, s6, a5
                  la           a0, region_1+1246 #start riscv_load_store_rand_instr_stream_5
                  remw         a7, t4, t0
                  csrrc        s0, 0x340, s7
                  lb           t3, 11(a0)
                  lb           t3, 60(a0)
                  addiw        s1, a6, -297
                  sb           t2, -9(a0)
                  div          a4, t5, a2
                  sub          s2, s2, t5
                  lb           zero, -31(a0)
                  c.subw       a3, a5
                  subw         s5, t0, t4
                  sb           s6, -27(a0)
                  addi         s2, s5, 1369
                  sh           t1, -46(a0)
                  lh           a7, 62(a0)
                  lb           s11, 44(a0)
                  remw         zero, t3, tp
                  lhu          s1, 16(a0)
                  sb           a4, 61(a0)
                  sltu         a5, s4, a5
                  subw         s11, t2, t1
                  lbu          a3, -59(a0)
                  lb           s0, 59(a0)
                  sb           ra, -29(a0)
                  sltiu        s11, t2, -50
                  sllw         s5, s7, t0
                  divw         s10, s4, t5
                  auipc        s9, 989903
                  lb           s3, 59(a0)
                  sb           t4, 13(a0)
                  lbu          sp, 61(a0)
                  c.addi       s3, -1
                  c.and        a4, s0
                  sw           a6, 14(a0)
                  lbu          t5, -39(a0) #end riscv_load_store_rand_instr_stream_5
                  la           s10, region_1+1271 #start riscv_load_store_rand_instr_stream_2
                  sb           a3, 0(s10)
                  fence.i
                  lhu          t3, -9(s10)
                  sb           t2, -16(s10)
                  sb           s6, 8(s10)
                  and          s3, s2, t5
                  lb           s2, 2(s10)
                  c.or         a2, a2
                  lbu          a1, -4(s10)
                  lhu          a7, 11(s10)
                  ori          t4, s9, -612
                  lbu          a1, -4(s10)
                  sra          s8, t5, s4
                  lb           a2, 9(s10)
                  c.srli       a0, 30
                  lhu          t3, 13(s10)
                  sll          s3, s5, sp
                  lwu          s2, 9(s10)
                  mulw         s1, ra, s10
                  lb           s8, -8(s10)
                  lb           zero, 6(s10)
                  sb           s4, -16(s10)
                  lbu          t6, -2(s10)
                  sh           s9, -3(s10)
                  lb           s3, 0(s10)
                  c.addi       s3, 13
                  c.nop
                  sb           gp, 9(s10)
                  lbu          a2, -4(s10)
                  lbu          t0, 6(s10)
                  lbu          s0, -15(s10)
                  lbu          s8, 14(s10)
                  lbu          a2, 2(s10)
                  lbu          s0, 2(s10) #end riscv_load_store_rand_instr_stream_2
                  la           sp, region_0+1530 #start riscv_hazard_instr_stream_6
                  srliw        s6, a2, 7
                  slti         t3, a2, -1795
                  divw         a3, zero, a2
                  fence.i
                  c.mv         t0, t0
                  c.lui        a2, 7
                  addi         a3, t3, -1084
                  lb           s6, -608(sp)
                  divuw        s6, t3, a3
                  sub          t0, a3, a3
                  sub          a3, s6, a3
                  .4byte 0x00100073 # ebreak
                  lui          a2, 131028
                  lb           a2, -1036(sp)
                  c.lui        t3, 31
                  c.add        a3, a3
                  sb           t0, -84(sp)
                  mulhu        t3, zero, s6
                  lhu          s6, -1528(sp)
                  lb           zero, -851(sp)
                  lb           t3, -1428(sp)
                  c.srai       a3, 12
                  c.addiw      t0, 25
                  lb           a3, -1375(sp)
                  c.nop
                  add          s6, a3, a3
                  lhu          s6, -1474(sp)
                  subw         a2, t3, a3
                  lbu          zero, -623(sp)
                  or           a3, zero, s6
                  c.ebreak;c.nop;
                  csrrci       s6, 0x340, 0
                  lh           t0, -276(sp) #end riscv_hazard_instr_stream_6
                  addi         a7, zero, 4 #init loop 1 counter
                  sltu         a2, t4, a1
                  c.addw       s1, a0
                  srliw        s3, a4, 20
                  srai         a3, a6, 25
                  addi         s10, zero, -6 #init loop 1 limit
                  xor          t3, sp, t2
                  divu         a1, tp, gp
                  slti         t4, gp, -509
sub_3_34_1_t:     add          t5, zero, s6
                  addi         a7, a7, -10 #update loop 1 counter
                  addi         t0, zero, 1 #init loop 0 counter
                  c.nop
                  divuw        s3, t6, s10
                  csrrs        a5, 0x340, t2
                  slti         gp, s7, 850
                  c.addi4spn   s0, sp, 400
                  divuw        s7, s0, s1
                  csrrw        t4, 0x340, t6
                  addi         s11, zero, 12 #init loop 0 limit
                  csrrs        a6, 0x340, t0
sub_3_34_0_t:     mulhu        s5, a1, s2
                  addi         t0, t0, 1 #update loop 0 counter
                  srliw        s6, a5, 11
                  xor          a4, a7, s11
                  c.addi16sp   sp, -16
                  bne          t0, s11, sub_3_34_0_t #branch for loop 0
                  sll          a1, s3, s5
                  .4byte 0x00100073 # ebreak
                  beq          a7, s10, sub_3_34_1_t #branch for loop 1
                  c.and        s0, s0
                  la           s9, region_1+215 #start riscv_load_store_rand_instr_stream_7
                  slti         s5, s5, -1593
                  lb           a5, -187(s9)
                  c.addi16sp   sp, 272
                  csrrsi       a1, 0x340, 19
                  fence.i
                  lb           s4, 646(s9)
                  c.li         s7, 12
                  mulh         a0, s4, s2
                  lbu          s0, 1548(s9)
                  lui          tp, 525080
                  slliw        a1, a7, 22
                  sraiw        s3, tp, 21
                  csrrwi       t6, 0x340, 4
                  nop
                  nop
                  rem          a5, a1, a2
                  nop
                  sb           s3, 980(s9)
                  lb           a6, 586(s9)
                  sllw         t0, t1, tp
                  lw           s5, 1025(s9)
                  sb           s9, 1760(s9)
                  ori          t3, a2, -472
                  xor          s6, a1, s2
                  addi         a4, sp, -458
                  lwu          a4, 809(s9)
                  lbu          s11, 1010(s9)
                  lb           t5, 1116(s9)
                  c.nop
                  lh           t0, 1259(s9)
                  lhu          a1, 905(s9)
                  srai         a6, tp, 22
                  csrrci       t0, 0x340, 0
                  lb           a5, 291(s9)
                  lbu          gp, 1387(s9)
                  csrrwi       s1, 0x340, 24
                  csrrs        s8, 0x340, gp
                  xori         s8, tp, 1734
                  divu         t6, s0, a0
                  add          tp, a4, ra
                  sb           s2, 284(s9)
                  lb           t3, 1294(s9)
                  divw         s2, s7, t3
                  c.or         s1, a1
                  lb           s11, 1146(s9)
                  sw           a5, -35(s9)
                  lb           a7, 32(s9) #end riscv_load_store_rand_instr_stream_7
                  la           a2, region_1+1703 #start riscv_hazard_instr_stream_2
                  lb           s3, 23(a2)
                  c.xor        a4, s1
                  lbu          t3, -66(a2)
                  remw         s1, s3, a1
                  sb           t3, -1494(a2)
                  c.srai       a1, 13
                  sltu         a4, s1, s9
                  srliw        a1, s1, 29
                  remu         t3, s3, a4
                  sb           a1, -1046(a2)
                  c.ebreak;c.nop;
                  sltu         a1, s9, t3
                  or           s9, s3, s3
                  c.srai       a4, 31
                  lbu          a1, -678(a2)
                  c.xor        a1, a4
                  csrrw        s3, 0x340, s9
                  sb           t3, -1649(a2)
                  c.slli       a1, 23
                  c.nop
                  csrrci       s1, 0x340, 11
                  c.addi       s9, -1
                  c.subw       a4, a1
                  slti         s3, t3, -53
                  sb           t3, -200(a2)
                  csrrsi       s1, 0x340, 0
                  c.xor        a1, s1
                  lwu          a4, 161(a2)
                  sltu         s1, s9, s3
                  srai         s9, s3, 25
                  c.nop
                  or           a4, a1, a4
                  lb           s1, -280(a2)
                  addw         a1, a1, t3
                  fence
                  remu         s3, a1, s9
                  ld           t3, -999(a2)
                  fence
                  lb           a1, -1385(a2) #end riscv_hazard_instr_stream_2
                  addi         s4, zero, 0 #init loop 0 counter
                  or           a7, a7, tp
                  addi         a3, zero, 15 #init loop 0 limit
sub_3_32_0_t:     c.addi4spn   a4, sp, 656
                  slli         s3, a1, 32
                  addi         s4, s4, 8 #update loop 0 counter
                  c.sub        s1, a1
                  remw         sp, s1, s8
                  c.srli       s0, 10
                  srl          s8, s6, gp
                  remuw        t4, a7, a2
                  c.lui        s0, 10
                  rem          zero, s2, s5
                  c.li         s2, 5
                  mulw         t0, zero, ra
                  c.add        t6, s4
                  .4byte 0x00100073 # ebreak
                  srai         s2, a2, 15
                  mul          a7, s8, s1
                  bltu         s4, a3, sub_3_32_0_t #branch for loop 0
                  remw         tp, ra, s1
                  la           a4, region_1+1755 #start riscv_load_store_hazard_instr_stream_3
                  sb           t5, -1486(a4)
                  lb           t6, -1486(a4)
                  sb           a4, -1456(a4)
                  lbu          sp, -1431(a4)
                  sb           t4, -1399(a4)
                  lhu          a6, 189(a4)
                  lbu          a1, 189(a4)
                  c.and        a2, s0
                  sb           t0, -1242(a4)
                  lb           s5, -445(a4)
                  lbu          a1, -445(a4)
                  lb           gp, -445(a4)
                  sb           t5, -1049(a4)
                  sh           s9, -1233(a4)
                  lb           zero, -1233(a4)
                  lbu          t0, -1233(a4) #end riscv_load_store_hazard_instr_stream_3
sub_3_10:         jal          t6, 4f
0:                jal          a1, 1f
1:                c.j          12f
2:                c.j          5f
3:                jal          a5, 14f
4:                c.j          8f
5:                jal          gp, 13f
6:                jal          sp, 3b
7:                jal          t0, 0b
8:                jal          a0, 11f
9:                c.j          10f
10:               jal          s2, 6b
11:               c.j          7b
12:               c.j          2b
13:               c.j          9b
14:               sraw         tp, a2, t3
sub_3_13:         jal          t6, 8f
0:                c.j          6f
1:                c.j          5f
2:                jal          t0, 9f
3:                c.j          10f
4:                c.j          11f
5:                jal          a3, 7f
6:                c.j          3b
7:                jal          tp, 4b
8:                jal          s7, 2b
9:                jal          sp, 1b
10:               c.j          12f
11:               jal          s9, 0b
12:               srl          tp, s3, s5
sub_3_11:         jal          t6, 1f
0:                jal          s11, 12f
1:                jal          sp, 0b
2:                jal          t4, 13f
3:                c.j          11f
4:                jal          t4, 19f
5:                c.j          9f
6:                jal          s8, 14f
7:                c.j          5b
8:                jal          a4, 6b
9:                jal          a2, 3b
10:               c.j          20f
11:               c.j          4b
12:               jal          sp, 18f
13:               jal          tp, 7b
14:               jal          t6, 10b
15:               jal          s4, 2b
16:               c.j          21f
17:               c.j          8b
18:               jal          s5, 17b
19:               jal          a2, 16b
20:               c.j          15b
21:               c.sub        s1, a1
                  la           s7, region_0+1481 #start riscv_load_store_hazard_instr_stream_5
                  sh           sp, 451(s7)
                  lb           zero, 451(s7)
                  lhu          gp, 451(s7)
                  sllw         a1, a3, sp
                  lb           s9, 451(s7)
                  sb           s2, 451(s7)
                  sb           s10, 451(s7)
                  lhu          t6, 451(s7)
                  div          s9, zero, s11
                  sb           a7, 451(s7)
                  lhu          a5, 451(s7)
                  div          t5, a7, ra
                  sb           t6, 451(s7)
                  mul          t5, t2, sp
                  lw           a0, 451(s7)
                  lh           a5, -971(s7) #end riscv_load_store_hazard_instr_stream_5
                  la           sp, region_0+942 #start riscv_load_store_hazard_instr_stream_1
                  lbu          s4, 13(sp)
                  lbu          s0, -4(sp)
                  sb           a7, -4(sp)
                  lhu          t6, -4(sp)
                  sb           gp, 9(sp)
                  sb           t2, 9(sp)
                  sb           s1, 9(sp)
                  divu         a0, s5, s8
                  c.srai       s1, 9
                  lbu          t6, 5(sp)
                  sb           tp, 5(sp)
                  lb           t3, 5(sp)
                  lb           a3, 5(sp)
                  csrrci       a0, 0x340, 0
                  c.srli       a4, 8
                  lb           a4, 5(sp)
                  fence.i
                  sh           s3, 14(sp)
                  c.andi       a2, 9
                  lh           s0, 14(sp) #end riscv_load_store_hazard_instr_stream_1
                  la           s10, region_0+91 #start riscv_load_store_rand_instr_stream_0
                  sb           a7, 112(s10)
                  lb           a6, 60(s10)
                  lb           a6, 116(s10)
                  lb           t3, 138(s10)
                  lbu          s7, 227(s10)
                  lh           a7, -41(s10)
                  srl          a1, a7, s7
                  divuw        a6, s9, sp
                  sra          t0, s0, t1
                  ori          s9, t1, 904
                  c.srli       a1, 29
                  lb           a3, 168(s10)
                  lh           s3, 153(s10)
                  sb           a2, 68(s10)
                  remuw        s11, s5, s6
                  lb           t3, 116(s10)
                  lbu          a3, -49(s10)
                  sb           s1, 202(s10)
                  lb           sp, 10(s10)
                  sb           s7, 182(s10)
                  lui          s3, 659719
                  sraw         s1, s8, s11
                  divw         s6, t4, a2
                  lb           a3, -87(s10)
                  sh           s1, 167(s10)
                  lhu          s4, -65(s10)
                  lh           s5, 181(s10)
                  c.or         a5, a5
                  c.subw       a4, a2
                  lhu          s7, 251(s10)
                  lb           t4, -49(s10)
                  c.mv         s4, s3
                  csrrs        a2, 0x340, s7
                  c.li         a5, -1
                  sb           s11, 16(s10)
                  lb           s8, -55(s10)
                  sb           t0, -36(s10)
                  remu         a6, t5, gp
                  subw         t3, s4, s5
                  c.li         a0, -1
                  fence
                  lbu          s1, 43(s10)
                  sllw         a6, zero, s3
                  lhu          a2, 53(s10)
                  lbu          a6, 252(s10)
                  sb           a7, 114(s10)
                  lb           s6, 250(s10) #end riscv_load_store_rand_instr_stream_0
                  la           sp, region_0+432 #start riscv_hazard_instr_stream_3
                  sb           s9, 9(sp)
                  remu         s0, a5, s7
                  sb           a5, 211(sp)
                  c.srai       s0, 25
                  sra          a5, s7, t0
                  divuw        a5, t3, a5
                  csrrwi       s7, 0x340, 15
                  lhu          t0, -86(sp)
                  lb           t0, -189(sp)
                  lbu          a5, 17(sp)
                  sb           t0, -236(sp)
                  lb           s9, 215(sp)
                  sraw         a5, s7, t3
                  sb           s9, 1(sp)
                  srliw        a5, t0, 2
                  lw           t0, 164(sp)
                  fence
                  c.li         s0, -1
                  csrrsi       t0, 0x340, 0
                  srliw        t3, t3, 28
                  lhu          s7, 220(sp)
                  lb           s9, -245(sp)
                  remu         s7, s0, t0
                  sb           s7, 214(sp)
                  sh           a5, -2(sp)
                  c.mv         t0, t3
                  c.ldsp       s9, 64(sp)
                  lbu          s7, 109(sp)
                  slt          s7, t0, s0
                  lbu          s7, 121(sp)
                  sb           s7, -125(sp)
                  sb           t3, 145(sp)
                  srli         s0, a5, 28
                  c.and        s0, a5
                  sh           t0, -88(sp) #end riscv_hazard_instr_stream_3
                  la           t0, region_1+729 #start riscv_hazard_instr_stream_1
                  lb           s5, 64(t0)
                  xori         s1, tp, 557
                  lb           s5, 22(t0)
                  lb           s1, 12(t0)
                  lbu          zero, 43(t0)
                  lh           s5, -59(t0)
                  lb           s0, 45(t0)
                  nop
                  sw           a5, 23(t0)
                  lbu          s1, 1(t0)
                  c.addiw      tp, -1
                  csrrci       s0, 0x340, 5
                  c.nop
                  sb           s5, -45(t0)
                  sb           s5, -34(t0)
                  sb           s5, -30(t0)
                  c.ebreak;c.nop;
                  sb           s0, 13(t0)
                  srlw         zero, s1, zero
                  addi         zero, s5, -1706
                  srli         tp, s1, 20
                  c.lui        s0, 16
                  lbu          s5, -35(t0)
                  c.li         s5, -1
                  lbu          s1, 46(t0)
                  c.subw       s1, a5
                  c.or         s1, a5
                  auipc        zero, 185779
                  mulw         tp, s1, tp
                  lb           s0, -4(t0) #end riscv_hazard_instr_stream_1
                  la           s10, region_0+1546 #start load_store_instr_stream_0
                  la           a3, region_0+753 #start load_store_instr_stream_2
                  lbu          s8, 47(s10)
                  lb           zero, -1(a3)
                  lb           t4, 41(s10)
                  la           a4, region_0+1020 #start load_store_instr_stream_1
                  sb           ra, 9(a4)
                  sh           t1, -7(a3)
                  lh           s1, -15(a3)
                  lh           t6, 6(a4)
                  lbu          a6, 9(a4)
                  lbu          s4, 10(a3)
                  lb           a6, 4(a3)
                  sb           gp, -7(a3)
                  lbu          s3, 53(s10)
                  lwu          t3, -9(a3)
                  sb           zero, 13(a4)
                  lb           zero, -6(a4)
                  lbu          t0, 15(a3)
                  lb           s6, -32(s10)
                  sb           s6, -8(s10)
                  lb           sp, -8(a3) #end load_store_instr_stream_2
                  sb           zero, -3(a4)
                  lhu          a0, -8(a4) #end load_store_instr_stream_1
                  lbu          t4, -56(s10)
                  lb           a7, -1(s10) #end load_store_instr_stream_0
                  la           sp, region_0+381 #start riscv_load_store_rand_instr_stream_4
                  divw         a0, s4, tp
                  csrrw        t5, 0x340, s0
                  lbu          a0, 1(sp)
                  lb           gp, 32(sp)
                  lb           s3, -42(sp)
                  lbu          a1, -62(sp)
                  remuw        s4, t6, s5
                  sraiw        a1, s2, 21
                  sb           s2, -62(sp)
                  lbu          t5, 20(sp)
                  lbu          t0, -44(sp)
                  lbu          s7, -7(sp)
                  sb           t3, -58(sp)
                  c.sub        a1, a3
                  lb           t0, 46(sp)
                  c.addw       a3, s0
                  lbu          s11, 57(sp)
                  lw           a5, -33(sp)
                  addiw        s2, s6, -1180
                  sraiw        t4, s6, 8
                  csrrci       a0, 0x340, 2
                  slt          a6, s6, s2
                  sw           s4, -1(sp)
                  fence
                  c.slli       s5, 8
                  c.li         s6, -1
                  addiw        t6, zero, 1412
                  csrrs        s6, 0x340, t6
                  lb           s5, 22(sp)
                  lbu          a7, 56(sp)
                  auipc        a1, 510249
                  lw           a1, -9(sp)
                  lbu          s2, -14(sp)
                  lb           a5, 21(sp)
                  remuw        zero, s0, s10
                  lbu          gp, 30(sp)
                  lhu          t6, 29(sp)
                  divu         t5, t5, s0
                  div          a2, s11, ra
                  lbu          s0, 24(sp) #end riscv_load_store_rand_instr_stream_4
                  la           a4, region_0+1163 #start load_store_instr_stream_2
                  la           t0, region_0+1921 #start load_store_instr_stream_1
                  sb           s6, 8(a4)
                  la           s2, region_0+1528 #start load_store_instr_stream_3
                  lbu          t5, 34(s2)
                  lbu          t6, 16(t0)
                  la           s11, region_0+1017 #start load_store_instr_stream_0
                  lb           a5, -3(s11)
                  lb           zero, -8(s11)
                  lb           s4, 7(a4)
                  lb           a7, 2(s2)
                  sw           s8, 9(a4)
                  sh           s9, 38(s2)
                  lwu          a7, 47(t0)
                  sb           a2, -14(s11)
                  sb           a1, -4(t0)
                  lbu          s3, -34(t0)
                  sb           zero, 10(s11)
                  lhu          s10, 30(s2)
                  lbu          tp, 14(a4)
                  lbu          a3, 15(a4)
                  lb           s6, -23(s2)
                  sb           s6, -49(t0)
                  sb           s5, -40(t0)
                  lbu          s6, 4(s11)
                  lbu          s1, -54(t0)
                  lb           s3, 50(s2)
                  lb           t5, 39(s2)
                  lb           t6, 52(t0)
                  lb           a5, 15(s2)
                  ld           a6, 23(t0)
                  sb           t3, 10(t0) #end load_store_instr_stream_1
                  lb           s10, 27(s2)
                  lh           t5, -6(s2) #end load_store_instr_stream_3
                  lhu          t6, -13(s11)
                  lhu          s1, -9(a4)
                  lbu          a2, -6(s11)
                  lh           tp, 11(a4) #end load_store_instr_stream_2
                  lbu          a1, 14(s11) #end load_store_instr_stream_0
                  la           s4, region_0+1396 #start riscv_hazard_instr_stream_0
                  sub          a3, s5, a3
                  lhu          a3, 254(s4)
                  c.addi       s11, -1
                  sh           a1, 150(s4)
                  c.ebreak;c.nop;
                  lbu          s7, -117(s4)
                  lbu          s5, 13(s4)
                  lb           a3, -66(s4)
                  srl          a3, a4, a4
                  lbu          s7, 5(s4)
                  andi         a3, a1, 1469
                  csrrsi       s5, 0x340, 0
                  rem          s11, s11, s11
                  lbu          a4, -101(s4)
                  c.addi       a3, 1
                  lb           a3, -89(s4)
                  slt          s5, a1, s7
                  csrrci       a1, 0x340, 0
                  lb           s7, -98(s4)
                  lwu          s11, -164(s4)
                  addiw        a1, a1, 1510
                  and          s5, s7, a1
                  lbu          a4, 112(s4)
                  sra          s7, a1, a1
                  xori         s5, s11, 1953
                  lbu          a3, 69(s4)
                  csrrsi       a4, 0x340, 13
                  div          a3, s11, s5
                  andi         a1, a1, 819
                  divuw        s7, s5, a3
                  divu         a1, a1, a4
                  slt          a3, s7, s7
                  subw         a3, s7, s7
                  sh           a3, -246(s4)
                  c.mv         a4, a3
                  mulh         a4, s7, s7
                  remu         s5, s11, s11
                  csrrsi       s5, 0x340, 12
                  rem          s5, s11, s11
                  addiw        s11, s5, 1356
                  sh           s11, 118(s4) #end riscv_hazard_instr_stream_0
                  la           s1, region_0+718 #start load_store_instr_stream_1
                  la           s10, region_1+767 #start load_store_instr_stream_0
                  lbu          a2, -23(s1)
                  lb           a7, 8(s10)
                  sb           a2, -15(s10)
                  lbu          zero, 25(s1)
                  sw           s8, 5(s10)
                  lh           t3, -62(s1)
                  lhu          t6, -13(s10)
                  lhu          s8, -12(s1)
                  lh           a5, 12(s1)
                  sb           a5, -12(s10)
                  lb           s6, -12(s1)
                  lbu          t0, 0(s10)
                  lb           t5, -7(s1)
                  lb           s11, -9(s10)
                  sb           s9, 41(s1) #end load_store_instr_stream_1
                  lbu          a4, -13(s10)
                  lb           a3, 12(s10) #end load_store_instr_stream_0
sub_3_14:         jal          t6, 11f
0:                jal          s9, 14f
1:                c.j          20f
2:                jal          s6, 18f
3:                c.j          15f
4:                c.j          16f
5:                jal          a3, 13f
6:                c.j          19f
7:                c.j          17f
8:                c.j          23f
9:                jal          t4, 5b
10:               c.j          0b
11:               jal          s6, 7b
12:               c.j          1b
13:               jal          a4, 2b
14:               c.j          21f
15:               c.j          9b
16:               c.j          6b
17:               c.j          4b
18:               c.j          10b
19:               c.j          22f
20:               c.j          3b
21:               c.j          8b
22:               c.j          12b
23:               c.add        t4, a3
                  la           s1, region_1+726 #start load_store_instr_stream_1
                  lh           zero, -2(s1)
                  lbu          s4, 9(s1)
                  la           a5, region_0+1589 #start load_store_instr_stream_0
                  lb           s4, -1(s1)
                  sb           a5, -12(a5)
                  lbu          a6, -11(a5)
                  sw           a4, 6(s1)
                  lhu          s4, 8(s1)
                  sb           s9, -2(a5)
                  lb           s3, 4(s1)
                  sb           t2, -9(s1)
                  sh           s8, -10(s1) #end load_store_instr_stream_1
                  lb           a3, -7(a5)
                  lb           gp, -6(a5) #end load_store_instr_stream_0
                  la           a5, region_1+1434 #start load_store_instr_stream_3
                  la           s3, region_1+1726 #start load_store_instr_stream_1
                  la           t3, region_1+295 #start load_store_instr_stream_0
                  lhu          tp, -2(a5)
                  ld           a4, 26(s3)
                  sd           s3, -7(t3)
                  lwu          s7, -10(a5)
                  la           a2, region_1+937 #start load_store_instr_stream_2
                  lb           a4, 21(a2)
                  lh           a7, -16(a5)
                  lbu          s11, 16(a5)
                  lbu          t0, -53(s3)
                  lbu          s11, -4(s3)
                  lbu          a6, -24(s3)
                  lhu          t6, 6(s3)
                  lb           s1, -16(a5)
                  sb           s5, -14(t3)
                  sh           s8, 60(s3)
                  lbu          s8, 12(s3)
                  sh           sp, 3(a2)
                  sb           a2, 63(s3)
                  lb           a6, -225(a2)
                  lb           sp, 796(a2)
                  lbu          a7, -14(s3)
                  lbu          s6, 592(a2)
                  lbu          s6, 13(a5)
                  sh           t2, -5(t3)
                  sb           s10, 10(t3)
                  lbu          s5, 37(s3) #end load_store_instr_stream_1
                  lbu          s6, 5(a5)
                  lb           t6, -14(a5)
                  lbu          a6, -188(a2) #end load_store_instr_stream_2
                  lb           s2, -7(a5)
                  lb           s11, -10(a5) #end load_store_instr_stream_3
                  lbu          a4, -15(t3) #end load_store_instr_stream_0
                  la           t4, region_0+1784 #start load_store_instr_stream_1
                  lbu          t6, 2(t4)
                  la           a1, region_1+1026 #start load_store_instr_stream_0
                  lbu          s9, 249(a1)
                  lhu          tp, -4(t4)
                  sh           t2, -84(a1)
                  lbu          t0, 4(t4)
                  lb           a6, -36(a1)
                  sh           tp, -236(a1)
                  lhu          a2, 196(a1)
                  lw           s1, 4(t4)
                  lb           s11, 4(a1)
                  lb           a4, -15(t4)
                  lb           s6, 6(t4)
                  sb           a6, 125(a1)
                  lbu          s9, 9(t4)
                  lhu          s10, -182(a1)
                  lh           s4, -12(t4)
                  ld           t3, -16(t4) #end load_store_instr_stream_1
                  sb           a0, -252(a1)
                  lbu          gp, 79(a1) #end load_store_instr_stream_0
                  la           s11, region_0+961 #start load_store_instr_stream_1
                  la           a4, region_0+1655 #start load_store_instr_stream_0
                  lbu          s3, -2(a4)
                  sw           t6, 59(s11)
                  lbu          s5, 10(a4)
                  sb           t0, 30(s11)
                  sb           s5, 11(a4)
                  lbu          s1, -39(s11)
                  sb           zero, 8(a4)
                  sb           sp, -30(s11)
                  sh           tp, 23(s11)
                  lhu          t4, 13(s11)
                  ld           s1, 1(a4)
                  lbu          a2, -26(s11)
                  lb           t3, 22(s11)
                  lbu          zero, -30(s11) #end load_store_instr_stream_1
                  sb           s3, -13(a4)
                  lb           t6, -2(a4) #end load_store_instr_stream_0
                  la           a6, region_1+1923 #start load_store_instr_stream_1
                  sb           t3, -10(a6)
                  lb           zero, -2(a6)
                  la           a0, region_0+1739 #start load_store_instr_stream_0
                  sb           t1, 0(a6)
                  lb           t6, -7(a6)
                  sb           s5, 8(a0)
                  lbu          s5, 60(a0)
                  sb           s8, 6(a6)
                  lbu          tp, -16(a6)
                  lh           a4, 5(a6) #end load_store_instr_stream_1
                  lb           gp, -14(a0)
                  sb           s10, -12(a0)
                  sb           a6, 56(a0) #end load_store_instr_stream_0
                  la           a7, region_0+543 #start load_store_instr_stream_1
                  lhu          s8, 247(a7)
                  sb           a2, 179(a7)
                  la           s1, region_1+1675 #start load_store_instr_stream_0
                  lb           a5, 31(s1)
                  sb           a1, 162(a7)
                  lbu          s8, -220(a7)
                  sb           t5, 254(s1)
                  lbu          s3, -182(a7)
                  lb           s10, 151(a7)
                  lbu          zero, -28(a7)
                  lw           s0, -215(s1)
                  lbu          a5, -48(a7)
                  sh           s0, 219(a7)
                  sh           t2, 121(s1)
                  lb           sp, -43(a7) #end load_store_instr_stream_1
                  lb           t4, 30(s1) #end load_store_instr_stream_0
                  la           t6, region_0+401 #start load_store_instr_stream_2
                  la           s9, region_0+721 #start load_store_instr_stream_4
                  lbu          s2, -250(t6)
                  la           s11, region_0+1410 #start load_store_instr_stream_0
                  lb           s3, -40(s11)
                  sh           tp, -351(s9)
                  la           a2, region_0+135 #start load_store_instr_stream_3
                  la           t0, region_0+755 #start load_store_instr_stream_1
                  lb           s2, -112(s9)
                  sb           a2, -186(t6)
                  lh           s8, 0(s11)
                  sw           s2, 9(t0)
                  lbu          gp, 17(s11)
                  lb           s3, 64(a2)
                  lbu          s2, -236(s9)
                  lbu          t5, 33(s11)
                  lw           a4, -15(t0)
                  lh           tp, 95(t6)
                  sb           a0, 37(s11)
                  lhu          s8, 1085(s9)
                  lhu          s3, 75(t6)
                  sh           s8, 843(s9)
                  lbu          t3, 1140(s9)
                  lbu          t3, 15(t0)
                  lbu          a7, -57(s11)
                  lbu          s1, -6(t0)
                  lb           s4, -3(s11)
                  sb           zero, 7(t0)
                  lb           a5, -26(a2)
                  lb           s6, -45(a2)
                  lbu          t5, 228(t6)
                  lb           a4, 52(a2)
                  lb           a0, -11(t0)
                  lb           s0, 33(s11)
                  lh           s10, 863(s9) #end load_store_instr_stream_4
                  sb           a0, 204(t6)
                  lb           tp, 42(a2)
                  lb           a0, -87(t6)
                  lh           zero, 57(a2)
                  lhu          gp, 3(t0)
                  lb           s2, -13(t0)
                  lb           gp, -36(t6)
                  lb           s0, 16(t0) #end load_store_instr_stream_1
                  lb           a6, -38(a2)
                  lb           a7, 56(a2) #end load_store_instr_stream_3
                  lw           a6, -34(s11)
                  lbu          a5, -64(t6) #end load_store_instr_stream_2
                  lbu          a6, -27(s11) #end load_store_instr_stream_0
sub_3_9:          jal          t6, 0f
0:                jal          s5, 1f
1:                c.j          9f
2:                c.j          5f
3:                jal          a6, 4f
4:                c.j          7f
5:                jal          a5, 10f
6:                jal          s5, 8f
7:                jal          s11, 6b
8:                c.j          2b
9:                jal          s7, 3b
10:               .4byte 0x00100073 # ebreak
sub_3_15:         jal          t6, 2f
0:                c.j          21f
1:                jal          s4, 6f
2:                c.j          17f
3:                c.j          9f
4:                c.j          7f
5:                c.j          8f
6:                jal          s9, 18f
7:                c.j          19f
8:                c.j          1b
9:                jal          a3, 12f
10:               c.j          5b
11:               jal          s10, 16f
12:               c.j          4b
13:               c.j          20f
14:               jal          t4, 15f
15:               jal          s0, 13b
16:               jal          a1, 14b
17:               c.j          3b
18:               c.j          11b
19:               jal          s3, 10b
20:               jal          t0, 0b
21:               c.and        a3, s0
                  la           gp, region_1+1722 #start riscv_load_store_hazard_instr_stream_0
                  lb           a7, 99(gp)
                  sb           zero, 99(gp)
                  lbu          s6, -126(gp)
                  lw           zero, -126(gp)
                  lb           s9, -121(gp)
                  lbu          t5, -121(gp)
                  lb           s0, -121(gp)
                  c.srli       a2, 23
                  lb           a6, -121(gp)
                  lb           t3, -121(gp)
                  lbu          s7, -121(gp)
                  lb           tp, -121(gp)
                  lb           a4, -121(gp)
                  subw         a6, a5, t3
                  lb           sp, -121(gp)
                  sb           a6, -121(gp)
                  lbu          a2, 196(gp)
                  sb           s2, 196(gp)
                  lb           t0, 196(gp)
                  lw           a0, -102(gp) #end riscv_load_store_hazard_instr_stream_0
                  la           sp, region_0+136 #start riscv_load_store_hazard_instr_stream_7
                  sb           t1, 937(sp)
                  sb           t0, 937(sp)
                  sltu         s8, gp, s8
                  c.lwsp       s11, 108(sp)
                  remu         s8, s4, a4
                  c.swsp       gp, 108(sp)
                  mul          a1, s5, a3
                  c.lwsp       s9, 108(sp)
                  c.swsp       t4, 108(sp)
                  c.lwsp       t3, 108(sp)
                  c.swsp       s6, 108(sp)
                  lw           s2, -20(sp)
                  csrrsi       s9, 0x340, 0
                  sh           a7, -20(sp)
                  sw           t0, -20(sp)
                  sb           t1, -20(sp)
                  csrrci       s2, 0x340, 26
                  fence
                  lhu          s2, -20(sp)
                  lw           gp, -20(sp) #end riscv_load_store_hazard_instr_stream_7
                  la           t4, region_0+1369 #start load_store_instr_stream_1
                  lb           s1, 210(t4)
                  sb           t4, 122(t4)
                  la           s10, region_1+1884 #start load_store_instr_stream_0
                  lb           s8, -237(t4)
                  lbu          tp, 12(t4)
                  lbu          a7, -48(s10)
                  lbu          s5, 30(s10)
                  sb           s8, -56(t4)
                  lwu          s7, -44(s10)
                  lh           a7, 143(t4)
                  lbu          t5, 202(t4)
                  lb           a4, 3(s10)
                  lh           gp, -127(t4)
                  sd           s8, 239(t4) #end load_store_instr_stream_1
                  sb           s5, 35(s10) #end load_store_instr_stream_0
sub_3_12:         jal          t6, 5f
0:                jal          s9, 2f
1:                c.j          11f
2:                c.j          1b
3:                c.j          8f
4:                c.j          7f
5:                c.j          6f
6:                jal          s11, 3b
7:                c.j          9f
8:                jal          a7, 4b
9:                jal          a7, 10f
10:               jal          s5, 0b
11:               andi         a2, ra, -254
                  la           tp, region_0+1269 #start riscv_load_store_rand_instr_stream_6
                  sub          sp, s1, s4
                  divuw        sp, s1, s3
                  lb           sp, -63(tp)
                  c.slli       a2, 20
                  auipc        s1, 755279
                  remu         a1, a0, s0
                  mul          s5, s8, gp
                  lhu          s0, 25(tp)
                  ld           s4, 27(tp)
                  sb           s1, -31(tp)
                  addw         a5, s2, s7
                  sh           t1, -3(tp)
                  csrrwi       sp, 0x340, 21
                  c.srai       a5, 20
                  sb           zero, -31(tp)
                  lbu          a4, -55(tp)
                  fence.i
                  srli         gp, a3, 58
                  c.xor        s1, a4
                  c.srai       s1, 3
                  divu         t3, t4, s6
                  mulhu        s9, sp, s7
                  nop
                  lb           zero, -8(tp)
                  xori         s5, s8, -623
                  c.addw       a5, s1
                  remw         s0, t5, s10
                  csrrwi       gp, 0x340, 13
                  sb           ra, -2(tp)
                  ld           a3, 19(tp)
                  c.srai       s1, 1
                  remu         t4, a0, a5
                  c.add        t5, t3
                  slti         sp, a6, -683
                  rem          a0, a3, s5
                  and          s2, a0, s7
                  subw         s1, s9, a7
                  srai         s11, t6, 21
                  lb           gp, -49(tp)
                  mulh         a2, t3, t1
                  lb           s10, 13(tp) #end riscv_load_store_rand_instr_stream_6
                  la           gp, region_0+265 #start riscv_hazard_instr_stream_4
                  div          s9, tp, tp
                  sh           s9, 45(gp)
                  c.xor        a3, a4
                  lb           s9, 32(gp)
                  csrrci       s2, 0x340, 23
                  rem          tp, zero, tp
                  .4byte 0x00100073 # ebreak
                  slti         zero, s2, -488
                  lhu          s2, 55(gp)
                  lb           s9, 32(gp)
                  sb           a3, 50(gp)
                  c.add        s2, a3
                  lbu          s2, -64(gp)
                  sb           s9, 1(gp)
                  lbu          s9, 4(gp)
                  lw           zero, -33(gp)
                  csrrw        zero, 0x340, a3
                  lbu          a4, -59(gp)
                  .4byte 0x00100073 # ebreak
                  sb           a3, 46(gp)
                  sb           a4, -44(gp)
                  lbu          tp, -57(gp)
                  slliw        tp, a3, 17
                  lhu          s2, -5(gp)
                  lb           a4, -22(gp)
                  slli         a3, tp, 47
                  lb           s2, -52(gp)
                  c.addw       a3, a4
                  sb           zero, 59(gp)
                  sw           s2, -45(gp)
                  mulw         tp, a3, tp
                  c.mv         s2, tp
                  lhu          tp, -13(gp)
                  addi         a3, s2, -1942
                  mulhu        s9, tp, a3
                  lbu          s2, 4(gp)
                  lbu          a4, -50(gp)
                  csrrc        a4, 0x340, s2
                  csrrci       tp, 0x340, 14
                  auipc        zero, 180514
                  c.li         a3, 3
                  lhu          s2, 23(gp) #end riscv_hazard_instr_stream_4
                  la           a6, region_1+545 #start riscv_load_store_hazard_instr_stream_4
                  lb           a1, -274(a6)
                  lb           s3, -50(a6)
                  sh           t1, 563(a6)
                  lw           s7, 1291(a6)
                  lb           s0, 1291(a6)
                  sb           t4, 1052(a6)
                  lbu          a0, 1052(a6)
                  csrrci       t4, 0x340, 0
                  lwu          a5, 519(a6)
                  lbu          a2, 793(a6)
                  lbu          s9, 793(a6)
                  slti         a4, s10, -718
                  c.xor        s0, s1
                  lhu          t4, 793(a6)
                  c.slli       s9, 8
                  sh           a2, 793(a6)
                  lh           s0, 793(a6)
                  div          a1, zero, s3
                  lb           s8, -236(a6)
                  lb           s7, -236(a6)
                  addiw        sp, t3, 1315
                  lbu          a2, -236(a6)
                  lb           s6, -236(a6) #end riscv_load_store_hazard_instr_stream_4
                  la           sp, region_1+1859 #start riscv_load_store_hazard_instr_stream_6
                  sb           s2, -14(sp)
                  csrrw        t3, 0x340, s10
                  lb           s11, -14(sp)
                  sb           s10, -14(sp)
                  sb           s8, -14(sp)
                  lb           a2, -14(sp)
                  lhu          s9, 7(sp)
                  lb           a3, 7(sp)
                  srli         a7, a7, 54
                  sh           ra, 7(sp)
                  lh           s4, 7(sp)
                  lbu          t0, 7(sp)
                  c.srai       a4, 14
                  c.slli       s8, 2
                  sb           t5, -16(sp)
                  lbu          a7, -16(sp)
                  lui          gp, 450814
                  sb           s7, -16(sp)
                  sd           a5, 13(sp)
                  sh           ra, 13(sp)
                  sb           t2, 0(sp)
                  sb           sp, -5(sp)
                  lb           s4, -5(sp)
                  sb           sp, -10(sp) #end riscv_load_store_hazard_instr_stream_6
                  la           tp, region_1+987 #start load_store_instr_stream_0
                  la           s7, region_1+1112 #start load_store_instr_stream_2
                  la           a7, region_1+99 #start load_store_instr_stream_1
                  sh           s6, -38(s7)
                  lb           s8, 23(s7)
                  sb           s11, -36(tp)
                  lb           s5, 16(a7)
                  lbu          t3, -3(s7)
                  lb           s0, -14(tp)
                  lbu          t3, 1(a7)
                  sb           t0, -49(s7)
                  lh           t5, -24(s7)
                  lb           a4, -12(a7)
                  lb           s6, -53(s7)
                  sb           s5, -2(a7)
                  sb           s3, -31(tp)
                  sb           gp, 7(s7)
                  lhu          a6, 15(tp)
                  lh           t3, 18(s7)
                  sw           s2, -24(s7)
                  lb           a2, -5(a7)
                  sb           s1, 16(a7) #end load_store_instr_stream_1
                  lb           a6, -32(tp)
                  lhu          t0, 20(s7) #end load_store_instr_stream_2
                  lb           gp, 60(tp) #end load_store_instr_stream_0
                  addi         s8, zero, 0 #init loop 0 counter
                  sltu         s6, gp, s0
                  sraw         s5, t4, s10
                  c.add        a0, s2
                  addi         s0, zero, 18 #init loop 0 limit
                  fence
                  srai         a4, a3, 27
                  divu         a0, a2, t6
sub_3_36_0_t:     divu         s3, s0, gp
                  mul          tp, t0, t5
                  c.addi16sp   sp, 128
                  mulhsu       t5, t6, t4
                  addi         s8, s8, 9 #update loop 0 counter
                  mul          t3, a3, a3
                  c.li         a2, -1
                  div          s4, t0, t4
                  srl          s11, s6, t3
                  divuw        t3, t3, a0
                  xori         s4, t1, -1257
                  xori         a3, t1, -179
                  andi         t6, t4, -1962
                  fence
                  addiw        s7, a1, -816
                  beq          s8, s0, sub_3_36_0_t #branch for loop 0
                  csrrc        s10, 0x340, s4
                  xor          s2, t1, a3
                  ori          a3, t2, -1238
                  c.bnez       a0, 16f
                  c.beqz       a1, 13f
                  sll          s9, t3, s11
                  c.addi4spn   a2, sp, 64
                  c.bnez       a5, 12f
                  c.addiw      t3, 12
                  addw         a6, s5, a1
                  c.beqz       a5, 26f
                  mul          tp, s3, s11
                  csrrw        s3, 0x340, s3
12:               slti         a3, a3, -858
13:               c.sub        a2, a3
                  divu         t6, a6, s5
                  lui          s7, 1000002
16:               remuw        s6, ra, a2
                  and          a3, sp, a7
                  c.nop
                  c.addi       a2, 23
                  remu         a5, s5, a3
                  subw         a0, sp, s0
                  sll          s1, s7, s5
                  c.andi       a2, -1
                  c.srli       s1, 1
                  remu         a4, a6, a5
26:               mulhsu       a0, sp, gp
                  div          s3, tp, s5
                  c.and        a1, s1
                  c.and        a2, a0
                  lui          s6, 373191
                  c.sub        s0, a2
                  bgeu         s5, t2, 45f
                  sraiw        s7, a6, 28
                  c.lui        t3, 30
                  c.slli       s7, 11
                  mulh         gp, s10, a0
                  c.addi       a6, 9
                  fence
                  csrrc        s2, 0x340, a5
                  bgeu         a6, a6, 43f
                  c.add        a0, a5
                  mul          s6, a5, s6
43:               rem          a7, a6, t3
                  bltu         t1, zero, 59f
45:               .4byte 0x00100073 # ebreak
                  xor          s6, s6, a0
                  csrrs        gp, 0x340, a2
                  slliw        s3, a3, 8
                  div          gp, t0, s6
                  subw         a4, t1, s7
                  c.sub        a4, s0
                  xor          zero, tp, a3
                  or           t3, s5, t3
                  bltu         gp, sp, 70f
                  andi         s9, s0, 517
                  andi         a2, ra, -575
                  c.srai       s1, 20
                  csrrc        tp, 0x340, s11
59:               srli         zero, s4, 3
                  nop
                  mulhsu       zero, t0, s11
                  slti         a7, s8, 735
                  c.nop
                  and          s6, s4, s3
                  srlw         s11, ra, s9
                  mulh         t6, gp, t4
                  slli         s6, s0, 8
                  c.bnez       a2, 73f
                  csrrwi       t4, 0x340, 6
70:               mulh         a6, s9, t3
                  rem          s3, t5, t5
                  or           a7, t4, s1
73:               xor          a3, t0, tp
                  mulh         a2, a1, s7
                  srli         s7, a7, 29
                  c.sub        a3, s1
                  andi         t3, s4, 1374
                  and          s4, a4, s10
                  addw         s1, s7, zero
                  c.beqz       a4, 86f
                  c.xor        a0, a2
                  subw         gp, a5, s7
                  remw         s2, t0, s3
                  srai         s8, t4, 15
                  divu         a6, t4, t0
86:               csrrsi       s7, 0x340, 16
                  c.xor        a4, s1
                  c.slli       s6, 5
                  auipc        zero, 57809
                  bge          a4, s5, 93f
                  c.slli       t4, 13
                  c.or         a1, a0
93:               c.and        a3, a5
                  remu         a3, sp, s9
                  beq          t4, t2, 108f
                  sll          t3, sp, s6
                  blt          a2, tp, 107f
                  c.and        a2, a4
                  add          t6, s11, s9
                  sltiu        a2, s8, 1508
                  lui          s11, 486344
                  sraiw        a6, s2, 0
                  srl          s2, ra, a2
                  c.and        a0, a2
                  mulh         a5, a0, t1
                  c.addi16sp   sp, 32
107:              c.add        s0, a0
108:              c.addi4spn   a2, sp, 32
                  sll          s1, s4, gp
                  c.addi       s10, 8
                  c.bnez       s0, 128f
                  .4byte 0x00100073 # ebreak
                  divw         s11, s11, s1
                  bne          t6, s4, 126f
                  andi         s10, s5, -159
                  c.or         a2, a3
                  slli         s0, tp, 37
                  c.addi4spn   a4, sp, 496
                  slli         t3, a4, 34
                  auipc        t4, 207668
                  c.mv         s7, tp
                  c.addiw      t4, 10
                  c.lui        tp, 3
                  c.addi4spn   a1, sp, 704
                  srliw        s0, t4, 12
126:              fence.i
                  c.addw       a5, a2
128:              subw         s3, tp, s5
                  remuw        t6, t3, t0
                  remuw        a2, t4, s3
                  remu         t3, t2, s6
                  sraw         s0, a0, t0
                  xori         sp, s10, 490
                  c.and        s1, a1
                  srai         tp, s6, 33
                  c.beqz       s1, 144f
                  addw         s11, s5, s2
                  remw         a5, t2, a4
                  bltu         a6, tp, 148f
                  fence
                  divu         gp, a6, a3
                  xori         s7, a1, 1287
                  mulhsu       t4, t6, t6
144:              csrrs        tp, 0x340, a2
                  slliw        s4, t2, 28
                  c.addi16sp   sp, 128
                  beq          s9, a0, 167f
148:              csrrci       s5, 0x340, 0
                  fence
                  c.andi       a2, -1
                  srlw         t3, s5, a3
                  c.nop
                  c.andi       a1, 19
                  csrrs        a1, 0x340, a5
                  sraiw        t4, a4, 26
                  .4byte 0x00100073 # ebreak
                  bgeu         s11, a7, 168f
                  c.slli       a6, 14
                  slt          s4, a2, s7
                  mulhsu       a4, s10, gp
                  mulhsu       t3, zero, ra
                  c.add        sp, t3
                  c.andi       s0, 1
                  andi         a5, a1, -912
                  auipc        s1, 4815
                  c.lui        t4, 31
167:              nop
168:              c.addi16sp   sp, -16
                  sub          a7, t3, t4
                  mul          a0, s7, a7
                  c.addi4spn   a1, sp, 288
                  sllw         t4, ra, t0
                  auipc        a1, 51215
                  csrrw        s7, 0x340, a1
                  mulhsu       s8, gp, a5
                  c.bnez       s1, 195f
                  blt          s11, a1, 189f
                  csrrci       t6, 0x340, 0
                  sltu         s8, t1, s11
                  ori          s9, t6, 1461
                  sltu         s3, a6, s3
                  bne          a4, t3, 194f
                  mulhsu       s9, gp, s6
                  divu         t5, s10, a3
                  c.addiw      t6, 15
                  addi         gp, t2, 989
                  blt          s1, a1, 192f
                  mulhsu       t6, ra, t5
189:              nop
                  slli         a1, s10, 29
                  c.addiw      s10, 14
192:              c.and        s0, a3
                  c.add        gp, a6
194:              c.addi       a6, -1
195:              xor          a4, s10, a4
                  .4byte 0x00100073 # ebreak
                  remuw        a4, t1, s3
                  srliw        t5, zero, 19
                  c.mv         a2, a3
                  c.li         t0, -1
                  slliw        a7, t6, 19
                  .4byte 0x00100073 # ebreak
                  csrrc        a1, 0x340, s10
                  csrrci       gp, 0x340, 0
                  mulhu        s3, a6, t4
                  c.add        a0, t2
                  c.srai       a1, 4
                  div          s7, s6, s7
                  mulhu        a0, a6, a6
                  blt          a3, t0, 218f
                  divw         a6, a2, a7
                  add          t4, s8, a3
                  c.nop
                  or           a2, t1, ra
                  sra          s7, t5, s0
                  la           a1, region_1+829 #start load_store_instr_stream_0
                  sb           a7, 349(a1)
                  la           a0, region_1+969 #start load_store_instr_stream_1
                  lb           s3, 22(a0)
                  sh           t6, 1159(a1)
                  lw           s11, 43(a0)
                  sh           s5, -33(a0)
                  sw           tp, 7(a0)
                  sb           t6, 253(a1)
                  lbu          a3, 7(a0)
                  lhu          s3, 985(a1)
                  lb           t3, -11(a0)
                  sb           s9, 752(a1)
                  sb           ra, 40(a0)
                  lbu          t5, -215(a1)
                  sw           t4, 599(a1)
                  sb           s11, -59(a0)
                  sb           s8, 10(a0)
                  lh           s9, 533(a1)
                  lb           s4, 112(a1)
                  lb           s3, -12(a0) #end load_store_instr_stream_1
                  sb           s10, 606(a1) #end load_store_instr_stream_0
                  c.beqz       a4, 233f
                  bge          t1, t4, 219f
218:              c.srai       a2, 14
219:              bge          s7, a3, 232f
                  sraw         s9, s10, a2
                  mulw         a2, gp, s4
                  remuw        a7, s6, t6
                  mul          t0, t3, a3
                  ori          s11, t5, -826
                  sub          a1, zero, a1
                  csrrsi       s5, 0x340, 13
                  c.or         s0, s0
                  c.andi       a2, -1
                  srliw        s7, s5, 24
                  lui          s0, 339731
                  c.and        a1, a0
232:              sraiw        a3, s5, 31
233:              sra          s2, t1, gp
                  srli         s3, t3, 7
                  sra          a5, s8, s4
                  sltiu        t4, sp, 95
                  srliw        s8, ra, 7
                  c.lui        t6, 23
                  ori          t3, s8, -189
                  subw         t6, s3, s10
                  srl          s2, t5, zero
                  divw         s8, s7, t2
                  sraiw        t0, t2, 14
                  sub          s10, t5, s1
                  mulhu        a4, a1, s3
                  and          a4, s1, a4
                  c.addi16sp   sp, -16
                  ori          sp, s10, 839
                  ori          s4, tp, 883
                  .4byte 0x00100073 # ebreak
                  auipc        a6, 1203
                  bne          t5, t6, 262f
                  sra          s7, t6, a7
                  bge          t5, a0, 259f
                  remuw        s10, ra, s11
                  auipc        tp, 370147
                  c.subw       a4, s0
                  andi         a7, gp, 2015
259:              sltiu        s9, s3, 812
                  sraw         t3, a2, t1
                  c.addw       a3, a5
262:              rem          a2, s6, a4
                  sra          s9, ra, tp
                  xor          t3, a4, s5
                  div          a5, a5, s3
                  c.xor        a1, s1
                  addiw        s6, a2, 526
                  remw         t5, s10, s1
                  auipc        s3, 843242
                  c.addi16sp   sp, 144
                  mulh         s6, t2, s1
                  fence
                  c.or         a0, a2
                  sll          t0, a5, gp
                  divu         s8, t5, a5
                  c.addi4spn   a5, sp, 192
                  and          a2, s0, t2
                  fence.i
                  c.addi4spn   s1, sp, 880
                  auipc        a6, 11845
                  c.srli       a0, 18
                  sraiw        a0, sp, 30
                  mulhsu       zero, s5, t5
                  div          s3, gp, s1
                  c.lui        s2, 30
                  srli         s0, s3, 12
                  csrrwi       t4, 0x340, 4
                  sll          s6, s3, s3
                  bgeu         s8, s7, 291f
                  divuw        a2, s8, s7
291:              mul          a2, t5, t5
                  c.xor        a3, a2
                  c.or         a3, a5
                  .4byte 0x00100073 # ebreak
                  rem          s6, s1, a5
                  remuw        s3, t6, zero
                  slli         a4, t6, 12
                  slti         a4, s9, -1240
                  nop
                  c.add        t4, a3
                  srli         s0, s10, 32
                  xori         t0, a1, -636
                  or           a0, a2, tp
                  c.xor        s1, a5
                  addiw        a5, a6, 194
                  c.addi16sp   sp, -16
                  add          t4, s4, zero
                  mulh         s4, s7, s4
                  c.addi4spn   s1, sp, 864
                  or           s1, t3, a4
                  c.li         s0, 0
                  c.li         s3, 1
                  c.srli       s0, 28
                  sra          a5, t5, sp
                  csrrwi       a0, 0x340, 19
                  csrrc        t3, 0x340, t1
                  bltu         a5, t1, 329f
                  mulhu        gp, a2, s3
                  rem          s7, t6, a7
                  srl          s3, s8, gp
                  c.nop
                  csrrwi       t4, 0x340, 25
                  c.li         a0, -1
                  csrrs        s4, 0x340, s8
                  or           s4, a0, a5
                  sraw         a5, t4, gp
                  srliw        t3, s2, 17
                  fence
329:              mulhsu       t4, t3, a4
                  c.beqz       a5, 341f
                  c.addw       a4, a3
                  srlw         s8, tp, t1
                  bne          a3, a0, 335f
                  csrrw        t5, 0x340, s9
335:              fence.i
                  c.bnez       a2, 351f
                  csrrwi       tp, 0x340, 0
                  remuw        t3, s11, a4
                  srl          gp, a4, s10
                  slt          a0, t2, t5
341:              csrrc        a4, 0x340, s5
                  sll          a4, s8, s8
                  addw         t6, t5, zero
                  bltu         gp, s0, 353f
                  c.addi4spn   a3, sp, 976
                  c.srli       a5, 6
                  auipc        gp, 1016061
                  blt          a6, s1, 361f
                  sltu         gp, gp, sp
                  c.add        a0, s7
351:              mul          s2, t2, a3
                  add          s0, a2, s11
353:              mulw         t0, a0, sp
                  remuw        t5, t0, s6
                  c.or         a0, a5
                  c.addi       t6, -1
                  c.nop
                  bge          gp, sp, 364f
                  lui          a2, 245521
                  mul          s6, t0, s6
361:              mulhu        s4, s5, a7
                  c.lui        s9, 11
                  c.subw       a1, a1
364:              c.sub        a4, a3
                  beq          s9, t5, 371f
                  c.mv         a2, a7
                  csrrw        a4, 0x340, s9
                  csrrc        gp, 0x340, a6
                  c.and        s1, a3
                  slt          t0, zero, a1
371:              addiw        s0, t1, 363
                  csrrwi       s8, 0x340, 30
                  csrrwi       s0, 0x340, 12
                  c.addi16sp   sp, 400
                  c.addi16sp   sp, -16
                  ori          a5, zero, 39
                  c.addi4spn   a5, sp, 144
                  slliw        s4, sp, 22
                  xori         zero, s7, -1447
                  sltu         a2, a2, t4
                  addi         a1, t4, 1903
                  c.mv         s0, t1
                  ori          t5, s9, -1074
                  csrrc        s0, 0x340, sp
                  srlw         s4, a4, gp
                  sraw         s1, a2, a2
                  blt          s7, ra, 395f
                  nop
                  sub          s2, gp, s7
                  c.bnez       a3, 392f
                  and          s7, s8, t5
392:              bltu         tp, t6, 409f
                  add          t0, t2, s7
                  div          s4, s6, s10
395:              c.xor        s0, a4
                  c.xor        s0, s0
                  sll          s8, t5, t5
                  or           zero, gp, t4
                  or           s1, t2, a3
                  mulhsu       s8, s8, s6
                  csrrsi       a7, 0x340, 10
                  csrrs        a6, 0x340, s5
                  xor          a0, t1, s0
                  divu         a3, zero, s1
                  c.sub        s0, a5
                  divu         s4, s2, a7
                  slt          zero, a3, t3
                  srlw         s3, a1, t3
409:              c.addi16sp   sp, -16
                  sra          s9, s9, a4
                  csrrc        zero, 0x340, t6
                  c.or         a0, a4
                  c.xor        a3, a5
                  csrrc        zero, 0x340, s8
                  csrrwi       s2, 0x340, 19
                  c.srli       a5, 5
                  slt          a1, zero, s4
                  divw         s8, zero, a0
                  sub          tp, a5, t5
                  and          s9, s4, ra
                  slli         s1, s0, 36
                  fence.i
                  c.slli       s8, 23
                  sllw         a6, s9, t3
                  sllw         s5, t4, a4
                  rem          sp, a2, a7
                  bltu         a6, a6, 440f
                  c.addi16sp   sp, 144
                  srl          s0, s4, t4
                  remw         s4, s10, s8
                  mulh         t4, s6, a5
                  sub          t5, sp, ra
                  bgeu         t3, a5, 443f
                  c.sub        s0, a0
                  rem          s8, s4, a4
                  ori          sp, s10, -1926
                  srli         s7, s7, 29
                  c.li         s5, -1
                  c.ebreak;c.nop;
440:              xori         a1, t4, 381
                  mul          s10, t6, s10
                  blt          t2, a0, 445f
443:              divuw        s3, a3, s8
                  divu         s9, a0, sp
445:              fence.i
                  c.beqz       a2, 456f
                  divuw        s10, s6, sp
                  srlw         s4, a2, s8
                  xor          t5, a4, a4
                  xor          s4, s1, a1
                  fence.i
                  mulw         s3, a0, t5
                  bltu         t2, t6, 465f
                  c.nop
                  slti         a4, s1, 1976
456:              c.li         s7, 12
                  slli         a2, t5, 50
                  div          a4, a2, a6
                  sll          s6, s11, t0
                  c.slli       a4, 6
                  c.subw       a4, a4
                  beq          a4, gp, 478f
                  c.subw       a4, s0
                  c.and        s1, a5
465:              c.add        s2, s8
                  c.and        a4, s0
                  remw         zero, gp, tp
                  bne          a6, s9, 476f
                  sraw         s5, sp, a7
                  remu         s11, t0, a2
                  blt          s1, t0, 481f
                  addiw        a0, s6, 1074
                  mulhsu       a4, a7, s1
                  c.li         s9, -1
                  srlw         sp, ra, tp
476:              mulhu        s6, s4, t5
                  bne          s5, a7, 482f
478:              c.addw       a2, s0
                  xori         t4, s0, 675
                  and          a2, s1, a5
481:              addi         t3, s4, 1027
482:              auipc        s7, 1003253
                  c.add        a6, t1
                  srl          zero, tp, s1
                  addw         a1, s5, ra
                  c.addi4spn   a2, sp, 464
                  c.andi       a2, 24
                  slliw        s10, t0, 0
                  c.srai       a1, 19
                  addiw        s3, t5, 224
                  blt          sp, t5, 504f
                  divuw        a7, t2, ra
                  ori          a6, s9, 1856
                  csrrc        s3, 0x340, s6
                  remu         a6, a6, a0
                  c.addiw      t5, -1
                  c.and        s1, s1
                  csrrs        a0, 0x340, a4
                  mulh         a1, t1, t2
                  c.srai       a0, 9
                  mulhsu       s5, s7, t3
                  slli         t3, tp, 7
                  srlw         a6, zero, tp
504:              c.beqz       a1, 507f
                  csrrc        t5, 0x340, s7
                  csrrc        s4, 0x340, tp
507:              sll          t3, s2, gp
                  srl          s5, sp, t0
                  srlw         s1, t2, a5
                  fence.i
                  rem          t3, s9, ra
                  div          s6, a7, s6
                  csrrwi       t4, 0x340, 29
                  add          sp, tp, t2
                  .4byte 0x00100073 # ebreak
                  addw         s10, s5, t0
                  sll          s1, a3, s4
                  lui          s9, 357816
                  csrrci       s8, 0x340, 7
                  remw         s2, a6, s9
                  c.addi16sp   sp, -16
                  .4byte 0x00100073 # ebreak
                  divw         t0, t1, sp
                  c.li         t6, -1
                  xori         a7, t6, 946
                  c.xor        a2, a5
                  srai         a3, s8, 62
                  sub          s9, t3, s0
                  c.mv         s0, s11
                  sltu         t0, a1, t1
                  sra          t6, s4, t0
                  c.bnez       a2, 549f
                  sllw         a5, sp, s3
                  csrrci       t0, 0x340, 0
                  addiw        s9, t4, 702
                  beq          sp, s11, 541f
                  c.lui        t0, 9
                  bge          s6, s8, 552f
                  srliw        t0, s1, 14
                  slli         t6, t6, 51
541:              csrrwi       sp, 0x340, 26
                  addi         a3, s4, -1588
                  sll          t6, s11, s9
                  csrrw        s5, 0x340, a3
                  slt          a4, a1, s11
                  c.beqz       a2, 565f
                  or           a4, sp, a3
                  sltu         s11, sp, t5
549:              c.ebreak;c.nop;
                  c.srli       a4, 12
                  nop
552:              .4byte 0x00100073 # ebreak
                  auipc        a3, 422897
                  c.slli       a6, 9
                  csrrci       s0, 0x340, 0
                  div          s3, s2, sp
                  nop
                  csrrw        t6, 0x340, a6
                  c.beqz       a0, 564f
                  bgeu         a7, t5, 577f
                  add          s2, a6, gp
                  csrrci       zero, 0x340, 3
                  div          a7, t2, t3
564:              beq          t5, zero, 576f
565:              srl          t6, t5, t2
                  srliw        s3, zero, 16
                  srli         s9, gp, 58
                  srlw         sp, t6, s8
                  c.nop
                  c.addi4spn   a0, sp, 592
                  c.li         a2, -1
                  mulw         sp, a4, ra
                  c.srli       a4, 21
                  .4byte 0x00100073 # ebreak
                  ori          t3, a5, -1284
576:              slt          s8, s11, a5
577:              remw         t5, a1, t6
                  bgeu         a0, zero, 598f
                  divu         s1, s7, a4
                  mulhu        s0, s6, s7
                  auipc        s1, 46127
                  mulhu        s3, s0, s8
                  c.subw       a3, a5
                  csrrsi       s3, 0x340, 0
                  bne          s10, a7, 604f
                  c.add        tp, s9
                  fence
                  bgeu         a5, t5, 601f
                  bge          t1, t3, 599f
                  c.and        a4, s0
                  c.and        a2, a4
                  c.ebreak;c.nop;
                  slliw        t6, s2, 15
                  c.nop
                  sltu         a1, s1, zero
                  slli         s7, sp, 5
                  c.add        s5, s4
598:              srli         s11, s6, 11
599:              and          a6, s3, s8
                  c.srli       s0, 6
601:              c.andi       s1, 21
                  c.xor        a4, a3
                  mulh         s0, s6, s2
604:              c.addiw      t3, -1
                  lui          sp, 933503
                  mulhsu       s10, s10, a1
                  sltu         s5, s2, s1
                  remw         s11, s9, a4
                  sra          s6, gp, s8
                  add          a0, tp, s11
                  sltu         t6, a3, s10
                  csrrs        gp, 0x340, s4
                  .4byte 0x00100073 # ebreak
                  c.srai       a3, 28
                  sll          s0, t0, ra
                  slt          t6, s0, t0
                  srli         a0, a7, 18
                  c.add        a1, s2
                  auipc        t3, 529765
                  c.ebreak;c.nop;
                  slli         s1, t2, 1
                  c.addi16sp   sp, 320
                  add          a6, a4, t0
                  slliw        s0, a3, 16
                  slt          t5, s2, a0
                  c.addi4spn   a5, sp, 16
                  c.bnez       s1, 644f
                  c.addi16sp   sp, -16
                  c.add        a7, tp
                  csrrc        zero, 0x340, tp
                  csrrs        t3, 0x340, a0
                  bne          t2, gp, 642f
                  mulhu        s11, s6, s9
                  beq          s6, s1, 647f
                  csrrsi       a3, 0x340, 9
                  c.addw       a5, a3
                  c.addw       a5, s1
                  sltiu        s7, a4, 230
                  csrrwi       t6, 0x340, 26
                  csrrsi       t6, 0x340, 0
                  sraw         s5, a5, a0
642:              add          s0, zero, s7
                  c.xor        a5, s0
644:              sltu         t3, sp, s5
                  c.addiw      s10, 21
                  slli         tp, tp, 52
647:              remuw        a0, s11, s10
                  sraiw        a3, a1, 31
                  rem          s2, t5, t6
                  bge          s8, s8, 659f
                  csrrci       s4, 0x340, 17
                  fence
                  andi         s0, a2, 634
                  subw         a1, t0, a0
                  c.and        a1, a4
                  div          a6, s6, s1
                  and          a0, a4, zero
                  fence.i
659:              mul          a2, t1, a7
                  slti         gp, gp, 1856
                  sllw         s7, t3, s1
                  c.andi       s1, 31
                  sraiw        t0, tp, 2
                  mulhsu       zero, a4, s0
                  c.nop
                  csrrsi       a1, 0x340, 0
                  c.or         a4, a3
                  c.ebreak;c.nop;
                  bgeu         sp, s9, 689f
                  sll          tp, s2, t6
                  slt          a0, t0, a7
                  mulw         t5, t2, t3
                  c.addiw      a6, 13
                  sllw         t4, a6, t6
                  csrrwi       t5, 0x340, 13
                  bltu         s8, s10, 679f
                  csrrwi       t5, 0x340, 9
                  sra          s0, t5, zero
679:              c.lui        gp, 17
                  mulhsu       s7, s0, t0
                  slti         t3, a2, 1016
                  c.addi4spn   s1, sp, 80
                  rem          s1, s3, s7
                  and          sp, s1, s9
                  remw         s9, t1, sp
                  c.li         s6, -1
                  sraiw        s4, s1, 25
                  c.subw       a1, a3
689:              blt          s9, ra, 701f
                  srli         sp, s7, 55
                  and          a6, zero, a7
                  c.slli       a7, 12
                  csrrwi       t0, 0x340, 30
                  remw         t3, s4, t5
                  slliw        a0, s0, 26
                  c.nop
                  bne          ra, s9, 707f
                  sllw         s2, s3, s11
                  xori         a1, s11, -1846
                  or           a0, s2, t2
701:              divw         t0, s4, t2
                  c.ebreak;c.nop;
                  sltiu        t6, s6, 700
                  and          s0, t0, a1
                  csrrci       a4, 0x340, 22
                  sllw         s3, s10, a0
707:              c.addi4spn   a0, sp, 976
                  mulhu        s5, a7, s7
                  sltu         s7, zero, a7
                  mulhu        a6, s5, s2
                  mulhsu       t4, s0, a0
                  subw         a6, a2, s5
                  rem          a6, a1, a3
                  srli         s7, gp, 11
                  c.nop
                  div          s3, a3, t6
                  csrrc        a1, 0x340, s5
                  subw         s3, s7, s7
                  c.xor        a1, s1
                  c.addi16sp   sp, 304
                  sll          t5, t4, s10
                  slliw        s4, t5, 28
                  slliw        s7, s10, 1
                  srl          a1, t4, s4
                  c.subw       s1, s1
                  slt          a2, t4, a2
                  bge          gp, s9, 744f
                  mulh         a0, s6, tp
                  mul          s11, t5, sp
                  c.nop
                  bge          s3, t3, 737f
                  sllw         a4, s7, t4
                  c.addi16sp   sp, 256
                  c.bnez       s0, 737f
                  c.addw       a4, a2
                  c.and        a1, a5
737:              c.nop
                  bltu         s5, t1, 750f
                  .4byte 0x00100073 # ebreak
                  c.addi       t0, 19
                  c.slli       s2, 3
                  c.add        a0, t1
                  c.mv         s8, s4
744:              nop
                  mulh         s3, gp, a7
                  sll          s6, s2, gp
                  la           s6, region_0+1477 #start riscv_hazard_instr_stream_5
                  lb           t4, -374(s6)
                  divuw        a0, s1, t4
                  divuw        a2, s3, s1
                  lb           t4, -279(s6)
                  lh           s1, 1(s6)
                  c.sub        a2, s1
                  lbu          a2, -800(s6)
                  lbu          a0, -854(s6)
                  csrrci       t3, 0x340, 7
                  lb           a2, -853(s6)
                  sh           a0, 125(s6)
                  lbu          t4, -410(s6)
                  lb           s3, -342(s6)
                  sb           t4, -546(s6)
                  subw         s3, a0, t3
                  sltiu        s1, t3, -913
                  sllw         s3, a2, t4
                  sllw         a2, a0, a2
                  sb           s1, -212(s6)
                  lb           a2, -234(s6)
                  lhu          a0, -1393(s6)
                  sll          t3, s1, s1
                  sllw         s3, a2, t3
                  mul          a0, s1, s1
                  c.add        a2, t3
                  sb           s3, -1294(s6)
                  lhu          t4, -1185(s6)
                  c.ebreak;c.nop;
                  fence.i
                  csrrs        t4, 0x340, s3
                  sb           t3, -1022(s6)
                  subw         t3, s1, s1
                  c.andi       a0, 24
                  or           s3, s1, a2
                  sb           a0, -412(s6)
                  c.srli       s1, 8
                  sb           s3, -1006(s6)
                  sb           a0, 503(s6)
                  lhu          t3, -257(s6)
                  lhu          s1, -1475(s6)
                  sh           t3, 115(s6)
                  csrrs        s3, 0x340, t3
                  sb           t3, -1347(s6)
                  lh           t3, -689(s6) #end riscv_hazard_instr_stream_5
                  csrrsi       t3, 0x340, 4
                  csrrc        sp, 0x340, a6
                  xor          s1, sp, t4
750:              subw         s4, s6, a6
                  ori          t3, t6, 892
                  lui          a1, 71371
                  csrrs        zero, 0x340, a4
                  c.beqz       a3, 759f
                  c.mv         a2, a3
                  csrrs        s10, 0x340, a4
                  c.srai       s0, 16
                  xor          s9, t6, s6
759:              slli         t5, s9, 30
                  remw         t6, t2, tp
                  c.ebreak;c.nop;
                  remuw        s7, s10, t4
                  c.and        a4, a0
                  sub          s0, t3, t4
                  c.bnez       a0, 777f
                  c.ebreak;c.nop;
                  srliw        s8, a2, 21
                  c.addi4spn   a4, sp, 288
                  sra          gp, a5, t3
                  fence.i
                  srai         s0, s6, 24
                  sraw         t4, gp, a6
                  c.lui        t0, 11
                  mulhu        s1, s6, t2
                  c.andi       a3, 15
                  sllw         a3, sp, t3
777:              sllw         s4, a6, s6
                  bgeu         tp, s11, 783f
                  mulh         gp, s2, gp
                  c.xor        a3, a1
                  srai         t6, t0, 42
                  c.and        a1, a4
783:              srli         sp, t4, 2
                  c.mv         s1, t3
                  rem          s10, a2, a3
                  and          s6, t3, zero
                  c.mv         a7, t2
                  ori          a3, a1, -240
                  sltiu        sp, t1, 1697
                  lui          s9, 500795
                  or           s9, s5, s8
                  .4byte 0x00100073 # ebreak
                  c.addi16sp   sp, -16
                  c.li         a7, 27
                  c.bnez       a1, 812f
                  c.ebreak;c.nop;
                  sraw         a3, a6, a6
                  addi         t4, a3, -23
                  csrrwi       a2, 0x340, 17
                  c.addi       s9, 18
                  csrrs        a3, 0x340, a0
                  c.slli       a2, 9
                  auipc        a6, 351537
                  remuw        a1, s0, s1
                  and          t0, t4, a5
                  srl          s2, a1, t6
                  c.sub        a2, s0
                  divw         a1, s7, s3
                  srliw        s4, s1, 7
                  csrrs        a2, 0x340, ra
                  c.nop
812:              mul          a7, s9, s8
                  srlw         gp, t5, s4
                  add          s8, a3, s6
                  c.ebreak;c.nop;
                  mulh         a6, zero, s10
                  lui          s9, 549017
                  c.xor        a3, a5
                  remuw        t6, t0, s7
                  c.addi4spn   s1, sp, 464
                  c.addw       a0, a1
                  srai         s6, tp, 51
                  sll          s8, t3, s1
                  rem          a0, a1, t5
                  c.xor        a5, a4
                  nop
                  c.addi16sp   sp, 288
                  addw         s10, s11, s3
                  xor          s8, sp, t2
                  mulhsu       t0, t3, s8
                  c.slli       s1, 18
                  addw         a5, a0, t6
                  fence.i
                  divu         s9, s5, zero
                  mulw         t4, sp, a5
                  slliw        s3, s1, 0
                  sraw         t4, t6, s0
                  c.mv         s9, t1
                  bltu         s7, s11, 852f
                  c.and        a4, a2
                  slt          tp, s7, s11
                  c.add        s6, s5
                  csrrsi       t5, 0x340, 19
                  c.srai       a5, 10
                  c.mv         t6, s6
                  bge          tp, s3, 861f
                  c.addw       a1, a2
                  csrrsi       s10, 0x340, 27
                  slti         a3, sp, -1760
                  slt          t4, s9, a7
                  .4byte 0x00100073 # ebreak
852:              mulhsu       t3, t4, a1
                  c.addiw      s5, 22
                  divu         a0, a6, s5
                  or           a3, t6, a2
                  andi         gp, a6, 869
                  csrrwi       t4, 0x340, 17
                  sraiw        s3, a5, 4
                  sllw         s11, a2, sp
                  xori         s7, s0, -303
861:              c.and        a4, a2
                  bge          s9, s11, 876f
                  c.addi4spn   a5, sp, 368
                  mulhsu       a0, t4, a3
                  c.ebreak;c.nop;
                  c.beqz       s0, 874f
                  mul          s3, s3, a6
                  .4byte 0x00100073 # ebreak
                  xor          s10, a5, a5
                  csrrsi       t5, 0x340, 0
                  fence.i
                  c.and        a3, a4
                  c.ebreak;c.nop;
874:              addiw        s10, s2, 1428
                  div          s10, a1, tp
876:              c.ebreak;c.nop;
                  andi         a5, s8, 508
                  c.add        a0, t3
                  ori          a2, s7, 1195
                  nop
                  sll          t0, s6, a1
                  mulw         s1, s1, t3
                  srlw         sp, zero, a7
                  slt          s0, s2, s5
                  remw         sp, s3, s2
                  addiw        tp, a4, 1826
                  sraw         zero, s10, t3
                  divuw        gp, a5, s7
                  c.add        t5, s6
                  sltiu        s6, s11, -505
                  c.subw       a3, s0
                  csrrci       a3, 0x340, 5
                  sra          t0, a0, sp
                  srliw        a1, zero, 8
                  bltu         t1, a3, 906f
                  c.xor        a3, a5
                  c.beqz       a0, 913f
                  sub          t0, s2, tp
                  fence.i
                  blt          t3, s0, 906f
                  sra          s8, s2, t6
                  mulw         t3, a6, s6
                  auipc        t0, 218026
                  and          s8, t3, gp
                  csrrwi       tp, 0x340, 1
906:              mulw         t5, a6, s4
                  c.andi       a5, 27
                  sllw         s5, s10, a6
                  subw         a3, tp, t5
                  divw         a2, t3, ra
                  slti         tp, zero, 89
                  csrrs        s0, 0x340, a6
913:              beq          s2, t2, 921f
                  xori         a6, s2, -1725
                  divu         s7, ra, a3
                  slti         zero, s6, -270
                  c.and        s0, a3
                  andi         s2, s9, -1733
                  addiw        t6, sp, -481
                  sraw         a5, zero, a6
921:              andi         gp, s4, 1355
                  bltu         s1, ra, 924f
                  srliw        gp, s4, 26
924:              blt          t1, sp, 929f
                  c.addw       a4, a3
                  lui          tp, 268569
                  bltu         zero, s1, 929f
                  slliw        t3, s5, 31
929:              c.srai       a5, 1
                  divu         s11, a4, t0
                  srlw         sp, s3, s3
                  xori         s10, t4, -1859
                  remu         s5, s9, a3
                  c.xor        a4, a4
                  c.li         a0, 12
                  slti         s2, t2, -472
                  c.subw       s1, a1
                  fence.i
                  c.add        s5, s0
                  csrrsi       t6, 0x340, 26
                  add          s10, zero, s5
                  mulw         s8, ra, zero
                  csrrsi       a3, 0x340, 4
                  beq          s11, s4, 957f
                  addiw        s9, a1, 54
                  addi         s10, zero, 10 #init loop 0 counter
                  sltiu        t6, s7, -598
                  rem          a5, a6, s10
                  fence
                  xori         tp, s11, -793
                  slliw        s8, t3, 31
                  sraiw        s7, a2, 21
                  csrrwi       a2, 0x340, 18
                  addi         s11, zero, 9 #init loop 0 limit
                  c.mv         a4, ra
                  c.li         a0, -1
                  c.addiw      a3, 20
sub_3_35_0_t:     addiw        a2, ra, 1122
                  sraw         a1, a4, s9
                  addi         s10, s10, -1 #update loop 0 counter
                  xor          a1, t2, t3
                  c.add        a2, s11
                  sub          s9, s4, s3
                  bgeu         s10, s11, sub_3_35_0_t #branch for loop 0
                  srli         s9, t2, 20
                  rem          a7, t3, s2
                  rem          s9, t2, gp
                  sllw         t5, tp, sp
                  slli         a4, a3, 0
                  bge          s2, t4, 967f
                  c.srai       a1, 9
                  and          zero, s8, s1
                  c.ebreak;c.nop;
                  .4byte 0x00100073 # ebreak
                  blt          a7, s10, 963f
                  srlw         a2, t3, ra
957:              bge          t4, s3, 966f
                  divw         s5, t0, t4
                  rem          s7, s7, a3
                  csrrs        a1, 0x340, s6
                  c.subw       s0, a1
                  add          t5, s0, t6
963:              xori         t6, s3, 1465
                  bltu         t2, s9, 976f
                  mulhsu       a1, t0, s7
966:              csrrs        a0, 0x340, t3
967:              c.mv         t6, a5
                  c.addiw      s10, 9
                  and          s9, s11, a4
                  sra          s3, a4, s1
                  c.xor        a4, a0
                  remu         a4, a4, a6
                  sltiu        s0, a0, 1024
                  sltu         s10, sp, t0
                  c.addi16sp   sp, -16
976:              remu         s0, a0, s2
                  bge          s10, s3, 991f
                  csrrs        t3, 0x340, sp
                  c.li         t6, 12
                  sra          s5, t3, sp
                  c.andi       a2, 17
                  remuw        t0, a0, gp
                  c.addi4spn   a1, sp, 240
                  subw         s0, s7, t0
                  csrrs        t4, 0x340, s1
                  blt          s7, ra, 1003f
                  or           s7, s0, s6
                  div          s4, t4, t1
                  addw         t3, tp, s2
                  srl          s1, a5, a5
991:              srai         zero, a5, 1
                  mulhu        s1, t6, zero
                  xori         s1, a7, 1247
                  addi         a5, t1, -2002
                  or           s5, a4, a7
                  or           s10, t4, s9
                  sraiw        s4, ra, 6
                  sltu         s2, s6, sp
                  rem          zero, s2, a4
                  c.addw       s0, a1
                  sll          tp, t6, t6
                  c.subw       a1, s1
1003:             sraw         a2, s9, s1
                  sub          a3, ra, s2
                  or           a3, ra, t2
                  c.bnez       s1, 1023f
                  srai         a4, s0, 10
                  slliw        t6, s5, 26
                  c.ebreak;c.nop;
                  divw         a0, t1, a5
                  and          s10, t6, t1
                  sra          s1, s6, t5
                  divuw        a2, a2, s8
                  remw         s6, s10, t2
                  mulhu        gp, s3, t0
                  addi         s8, t5, 230
                  ori          t4, zero, 32
                  fence
                  bltu         s2, tp, 1024f
                  c.srai       a3, 13
                  addi         t5, s4, -1912
                  fence.i
1023:             c.addw       a5, s0
1024:             c.addi16sp   sp, 128
                  csrrs        s4, 0x340, sp
                  c.nop
                  c.andi       s0, 24
                  mulw         s1, t5, zero
                  c.nop
                  addi         s2, s3, 1560
                  c.nop
                  mulhsu       s8, t4, ra
                  c.ebreak;c.nop;
                  mulhu        zero, sp, s4
                  subw         a5, t3, s2
                  c.sub        a1, a3
                  c.lui        t4, 26
                  srlw         t5, s5, a5
                  ori          t5, s11, 1564
                  srliw        s5, a6, 13
                  sraiw        t0, t2, 0
                  or           t0, s5, s9
                  sra          gp, a5, a6
                  bne          t5, s10, 1047f
                  sll          s6, s1, s6
                  remu         s1, gp, s7
1047:             xori         sp, s7, -820
                  sraiw        a4, s2, 10
                  bge          a1, t4, 1059f
                  c.beqz       a4, 1060f
                  and          t3, zero, a4
                  mulhsu       t0, s8, s11
                  rem          t5, sp, t5
                  srliw        a7, a5, 22
                  c.subw       s0, s0
                  sraiw        t0, sp, 19
                  slt          t3, a0, s5
                  mulw         s0, s11, s7
1059:             c.mv         s3, s5
1060:             c.lui        a7, 1
                  divw         a3, t6, t0
                  divuw        s11, s4, a2
                  blt          a3, a2, 1073f
                  divuw        s8, tp, zero
                  sub          a2, t0, t3
                  csrrci       s5, 0x340, 0
                  xor          a2, s1, a7
                  bge          ra, a6, 1073f
                  bgeu         t6, s4, 1071f
                  divw         s2, s0, a5
1071:             c.addiw      s9, 2
                  srli         s5, a2, 47
1073:             sraiw        s8, s7, 7
                  c.slli       a7, 2
                  or           s5, s4, t2
                  rem          s11, t4, a4
                  nop
                  sraw         a0, s2, t4
                  blt          a6, ra, 1082f
                  mulh         s9, a1, s4
                  srliw        t6, s2, 10
1082:             c.and        s0, a1
                  c.srai       a5, 27
                  c.srai       a3, 6
                  c.and        s1, a3
                  srliw        a2, s3, 21
                  divw         zero, t4, a1
                  c.beqz       a1, 1101f
                  csrrsi       a1, 0x340, 22
                  c.addi4spn   s1, sp, 880
                  remu         s1, s0, t0
                  c.bnez       a4, 1094f
                  c.ebreak;c.nop;
1094:             sraiw        s7, s3, 25
                  sllw         zero, ra, s2
                  andi         t0, zero, -1671
                  c.ebreak;c.nop;
                  rem          a1, t1, a0
                  mulhu        tp, ra, s0
                  sra          s9, a2, s0
1101:             slt          s4, a2, t6
                  csrrw        t3, 0x340, ra
                  sltiu        s8, s11, -2002
                  remu         a4, t2, a1
                  bltu         s6, s4, 1111f
                  or           t5, a4, s11
                  mul          s9, gp, s8
                  xori         zero, s0, -1509
                  csrrw        a0, 0x340, t4
                  c.addiw      s9, -1
1111:             c.li         s4, 18
                  addiw        s8, t0, -1628
                  slli         a7, t1, 59
                  srli         t3, s0, 14
                  bgeu         t6, s11, 1128f
                  slti         tp, zero, 1161
                  slti         a6, t5, -1898
                  andi         gp, zero, 1103
                  srai         gp, a0, 37
                  div          s9, ra, t5
                  c.and        a4, a2
                  mulhsu       a3, tp, s2
                  add          s4, s10, s7
                  bgeu         a7, t3, 1135f
                  srli         t6, s7, 49
                  c.add        t4, s3
                  sub          s8, a0, t2
1128:             srai         a6, s11, 1
                  sltiu        s8, tp, -2006
                  andi         t3, sp, -1559
                  divu         a7, t5, sp
                  sraw         s4, t2, a4
                  csrrsi       tp, 0x340, 0
                  srl          t4, s4, ra
1135:             auipc        s4, 853799
                  bge          s2, zero, 1151f
                  remu         s2, t3, s8
                  divu         s0, t4, s10
                  rem          a1, s4, s8
                  sltiu        s11, a5, 1583
                  subw         a7, a0, s2
                  srai         s2, a4, 51
                  csrrs        t5, 0x340, s1
                  csrrci       a6, 0x340, 30
                  c.srai       s1, 18
                  c.xor        a1, a1
                  c.srli       a3, 2
                  slli         s1, a6, 14
                  fence
                  c.slli       s8, 9
1151:             c.xor        a3, s1
                  sraiw        t5, t4, 31
                  sltiu        a5, s0, 1831
                  slti         t0, s11, 1514
                  c.or         a5, a0
                  mulhsu       s11, t3, sp
                  mulh         s1, s1, t3
                  srlw         s7, t0, t1
                  sraiw        s0, s11, 9
                  and          tp, t5, a2
                  addiw        a6, a6, 861
                  mulhsu       t6, gp, a3
                  srli         a1, a3, 58
                  mul          s0, s4, t5
                  nop
                  bge          s1, t2, 1174f
                  .4byte 0x00100073 # ebreak
                  slt          a4, a6, s9
                  slli         s5, t5, 48
                  mulhu        a3, t4, a0
                  nop
                  sltu         s5, t1, zero
                  bgeu         a7, gp, 1185f
1174:             srlw         gp, t3, s4
                  fence.i
                  c.add        a3, t4
                  slli         a5, tp, 39
                  csrrci       a6, 0x340, 0
                  c.xor        a0, a4
                  xori         a2, s7, 1190
                  c.or         a1, a3
                  c.srli       a2, 24
                  lui          t6, 234553
                  c.beqz       s0, 1190f
1185:             addw         gp, a1, ra
                  c.or         a5, a2
                  or           s9, ra, sp
                  c.addi       a1, -1
                  c.addiw      s1, -1
1190:             c.bnez       a4, 1209f
                  csrrc        t5, 0x340, ra
                  csrrc        a7, 0x340, sp
                  c.ebreak;c.nop;
                  srlw         a5, t2, a6
                  srliw        s7, a6, 31
                  c.or         s0, a0
                  blt          s9, a2, 1209f
                  csrrs        s4, 0x340, tp
                  slti         s0, s9, -1705
                  c.lui        s11, 4
                  xori         a0, a0, 157
                  bne          t4, s11, 1218f
                  srai         a1, a4, 25
                  sraiw        a0, s1, 26
                  c.or         a0, a5
                  srli         s5, a3, 29
                  sraw         s1, a4, zero
                  bge          a1, zero, 1213f
1209:             sltiu        s9, a6, 1935
                  ori          s1, t6, 1612
                  remuw        a4, a5, s3
                  csrrwi       a7, 0x340, 18
1213:             c.lui        t5, 13
                  csrrwi       s2, 0x340, 12
                  remuw        t4, t2, a6
                  sra          s9, s7, a4
                  c.addw       a4, s1
1218:             auipc        a6, 788611
                  andi         sp, s6, -968
                  remw         sp, s4, t0
                  srai         t5, s10, 21
                  addw         a7, t2, tp
                  divuw        s7, t0, zero
                  srliw        gp, a1, 21
                  and          s3, t0, s9
                  mulw         s8, t4, a1
                  remu         s0, s9, a3
                  c.beqz       a0, 1248f
                  c.subw       s1, a1
                  remuw        sp, a1, a1
                  c.nop
                  sltu         s2, s10, a5
                  srai         a1, a5, 47
                  sltu         tp, s10, a5
                  c.bnez       s1, 1249f
                  sllw         s0, a1, s3
                  div          t5, s10, s5
                  divuw        gp, ra, a3
                  mulhu        s7, a3, s8
                  div          s2, s1, t0
                  c.li         s1, 31
                  c.srai       a0, 7
                  c.addi16sp   sp, 128
                  xor          t4, s2, a1
                  remuw        s1, t6, a3
                  srlw         sp, t6, a6
                  divu         s7, s4, s7
1248:             bne          t2, s11, 1265f
1249:             srai         s9, t1, 48
                  and          a6, a4, s9
                  slt          s2, s0, s11
                  nop
                  addiw        a0, zero, -120
                  c.addiw      s9, -1
                  c.addi16sp   sp, -16
                  c.or         a3, a5
                  slli         s1, t2, 2
                  c.addw       a5, a5
                  sraiw        tp, zero, 0
                  remw         s9, s11, t6
                  and          s3, tp, s4
                  srl          a6, s2, ra
                  srliw        s8, gp, 3
                  srli         t3, s0, 63
1265:             c.li         t3, -1
                  csrrc        s3, 0x340, a6
                  bge          t5, s7, 1275f
                  srli         a2, ra, 43
                  c.nop
                  slliw        s2, t2, 18
                  sll          a3, s10, a1
                  fence.i
                  csrrc        a6, 0x340, a0
                  srai         zero, a7, 29
1275:             sub          a5, s11, a0
                  c.addi16sp   sp, -16
                  mulh         t6, s10, t4
                  sltiu        s9, s11, -837
                  mulw         s5, s9, a5
                  sub          t5, t3, a1
                  addw         sp, s0, t1
                  ori          a3, a3, -158
                  c.andi       a2, -1
                  c.lui        gp, 22
                  c.li         tp, 19
                  bgeu         gp, zero, 1292f
                  lui          gp, 179069
                  sllw         a3, t6, t6
                  c.nop
                  csrrs        t3, 0x340, s10
                  c.srli       s1, 13
1292:             sllw         a3, s0, s7
                  fence
                  srl          a7, t2, t6
                  csrrsi       a5, 0x340, 15
                  c.nop
                  srl          t5, a0, s6
                  csrrwi       tp, 0x340, 21
                  mul          s10, t6, tp
                  slti         gp, s2, -647
                  c.or         a1, s0
                  bltu         s5, s0, 1304f
                  c.addi4spn   a3, sp, 800
1304:             .4byte 0x00100073 # ebreak
                  c.li         s9, 2
                  csrrci       s4, 0x340, 24
                  c.addiw      s0, -1
                  addi         a5, zero, 10 #init loop 1 counter
                  addi         zero, zero, 0 #init loop 1 limit
sub_3_33_1_t:     slti         tp, a7, -1083
                  addi         a5, a5, -5 #update loop 1 counter
                  addi         s1, zero, -6 #init loop 0 counter
                  addi         t5, zero, -13 #init loop 0 limit
sub_3_33_0_t:     c.addi4spn   a0, sp, 560
                  addi         s1, s1, -1 #update loop 0 counter
                  bge          s1, t5, sub_3_33_0_t #branch for loop 0
                  c.bnez       a5, sub_3_33_1_t #branch for loop 1
                  c.lui        s11, 28
                  add          s3, a1, tp
                  sllw         tp, s10, t4
                  srli         s0, t6, 45
                  addiw        s0, t2, -1434
                  c.addiw      t3, -1
                  c.or         a4, a3
                  add          a6, a3, a6
                  slt          gp, zero, s6
                  sltu         s10, t5, s1
                  c.srai       a4, 28
                  c.and        a4, s1
                  sll          a4, ra, t6
                  c.lui        a2, 3
                  bltu         a0, s2, 1333f
                  xori         t4, t5, 1838
                  c.beqz       a1, 1336f
                  c.bnez       a0, 1341f
                  xori         a4, t4, -2038
                  csrrsi       a4, 0x340, 0
                  ori          a7, s10, 28
                  c.srli       a4, 23
                  srai         t0, a5, 52
                  c.xor        a3, a2
                  fence
                  mulhsu       t5, tp, s9
1333:             sraw         s10, gp, a0
                  nop
                  addiw        t3, a0, -1452
1336:             c.addi16sp   sp, -16
                  fence
                  c.subw       a4, a2
                  bltu         a0, s1, 1350f
                  c.andi       a2, -1
1341:             addi         t3, a5, 39
                  c.andi       a5, 23
                  srliw        a3, t5, 17
                  sltu         s9, a6, t5
                  srai         t0, t3, 32
                  c.lui        a2, 1
                  c.srai       a5, 22
                  c.ebreak;c.nop;
                  csrrwi       a3, 0x340, 6
1350:             mulhsu       s3, s2, a7
                  csrrc        s5, 0x340, t4
                  c.addi       s5, -1
                  csrrc        s4, 0x340, tp
                  blt          s1, a4, 1364f
                  slliw        t0, a3, 2
                  c.addi       sp, -1
                  c.addi4spn   s0, sp, 288
                  sraw         a2, sp, gp
                  c.xor        a3, s0
                  divu         a6, t3, t6
                  csrrci       s4, 0x340, 0
                  sltiu        a2, ra, -2017
                  divw         a0, t6, a1
1364:             c.lui        s4, 3
                  csrrw        sp, 0x340, s6
                  csrrwi       t4, 0x340, 20
                  bge          a2, a7, 1384f
                  srl          s3, a7, s9
                  mulw         t6, s3, a1
                  nop
                  lui          gp, 726173
                  sra          t6, a3, s9
                  beq          t3, a2, 1385f
                  bge          t3, s2, 1377f
                  sltiu        a4, gp, -100
                  sltu         zero, t6, s1
1377:             bne          zero, s6, 1390f
                  mulw         s1, s6, t5
                  c.li         a6, 11
                  andi         s2, s1, -2027
                  add          t4, t5, t3
                  bge          s10, a7, 1387f
                  c.srai       a0, 24
1384:             c.lui        s10, 1
1385:             lui          s5, 116314
                  fence.i
1387:             xori         t0, a3, -768
                  c.sub        s1, a5
                  addiw        s8, a7, 2041
1390:             .4byte 0x00100073 # ebreak
                  c.nop
                  c.slli       a6, 31
                  c.bnez       a2, 1401f
                  c.addw       a2, a3
                  sub          t0, t3, a0
                  csrrw        a0, 0x340, a4
                  c.slli       t3, 30
                  sraiw        a7, s9, 16
                  sltiu        t4, zero, -1831
                  slt          s3, a4, sp
1401:             c.addi       s1, -1
                  c.nop
                  csrrci       gp, 0x340, 0
                  sll          s3, gp, t4
                  slli         t6, ra, 24
                  sll          sp, s4, s8
                  fence.i
                  c.and        a0, s1
                  srlw         s1, sp, s2
                  c.ebreak;c.nop;
                  csrrw        s11, 0x340, s11
                  srlw         s5, gp, a1
                  remw         t0, t4, t0
                  subw         tp, a7, s11
                  srlw         a0, t4, t4
                  bge          s10, s9, 1436f
                  mulh         s9, s0, a3
                  auipc        t5, 595375
                  c.ebreak;c.nop;
                  subw         s10, s1, s10
                  srai         s7, s7, 29
                  remuw        a0, s6, a3
                  c.addiw      s6, 7
                  slti         gp, t2, -873
                  srl          a2, a1, s4
                  csrrc        a6, 0x340, t3
                  xor          s8, t3, t0
                  xori         t3, a0, 1728
                  nop
                  c.sub        a5, s0
                  blt          a4, a5, 1436f
                  mulhu        t6, a4, s7
                  c.addi16sp   sp, 80
                  nop
                  add          zero, t5, tp
1436:             mul          sp, sp, t1
                  sltiu        a5, t4, -1469
                  sllw         s1, a2, ra
                  c.add        gp, t2
                  sra          s9, s2, a6
                  csrrw        a2, 0x340, s3
                  fence
                  slt          s3, a3, s5
                  srliw        s9, gp, 2
                  slti         sp, a3, 615
                  c.addi4spn   a0, sp, 400
                  srlw         a6, gp, s2
                  c.addiw      t3, -1
                  c.subw       s1, a2
                  andi         s0, s6, -221
                  c.xor        a2, a3
                  sltu         t0, zero, a6
                  mulhu        s11, sp, sp
                  sll          a5, s8, a1
                  c.ebreak;c.nop;
                  mulhu        zero, gp, a6
                  addi         s0, zero, -1937
                  fence.i
                  c.slli       s6, 2
                  addiw        a7, t6, 879
                  sub          t4, a6, s6
                  mulhu        a5, s11, a7
                  c.addi16sp   sp, 96
                  srai         a0, s10, 28
                  divuw        a0, a6, s2
                  nop
                  slli         a6, a0, 41
                  addw         t3, t5, tp
                  csrrc        s0, 0x340, s5
                  and          s0, s6, s9
                  csrrsi       s3, 0x340, 0
                  xor          s4, t3, t1
                  csrrwi       a6, 0x340, 18
                  c.ebreak;c.nop;
                  slti         a4, t2, 49
                  nop
                  blt          zero, t5, 1479f
                  sra          a3, t3, s11
1479:             srl          a0, t3, a4
                  c.addw       a2, a5
                  c.bnez       a3, 1484f
                  sll          gp, ra, s2
                  c.xor        s1, a0
1484:             mulw         a2, a3, tp
                  csrrwi       s1, 0x340, 18
                  csrrsi       t3, 0x340, 0
                  c.lui        s1, 15
                  srliw        a5, t0, 5
                  xori         t0, a7, 676
                  c.bnez       a2, 1505f
                  c.srai       a0, 8
                  addiw        a2, t4, -1840
                  sll          a4, s10, t6
                  fence
                  addi         s0, a3, -1155
                  csrrsi       tp, 0x340, 0
                  andi         a6, t4, 1234
                  subw         a5, a5, t2
                  divuw        s6, a2, s10
                  srliw        s2, sp, 28
                  addi         s9, s8, -72
                  divuw        tp, a1, a4
                  csrrs        t0, 0x340, a1
                  mulw         s0, s5, s10
1505:             csrrc        a6, 0x340, t1
                  divu         t0, s4, s7
                  srl          s8, a7, tp
                  xori         t5, tp, -1940
                  ori          s0, s11, -1137
                  divuw        a0, t2, s3
                  csrrw        s3, 0x340, s10
                  divu         s11, s8, s4
                  sraw         zero, s8, zero
                  and          s9, s10, s9
                  remu         a2, s3, s8
                  slliw        s1, s4, 12
                  c.xor        s1, s0
                  csrrsi       t3, 0x340, 27
                  .4byte 0x00100073 # ebreak
                  sraw         s0, a2, s5
                  csrrs        tp, 0x340, s4
                  slt          a4, s1, s11
                  c.bnez       a3, 1542f
                  subw         t5, a7, a0
                  remw         s2, tp, s3
                  bltu         tp, a3, 1536f
                  andi         s1, t0, 1520
                  divuw        s7, s8, a7
                  slliw        s2, t0, 18
                  slli         s4, s6, 19
                  c.andi       s1, 19
                  mulw         s8, ra, t3
                  slti         s0, s9, -1482
                  csrrs        s11, 0x340, a5
                  c.xor        a2, a1
1536:             c.xor        a5, s0
                  c.add        a6, a4
                  c.nop
                  c.and        a0, s0
                  beq          a3, s7, 1550f
                  c.addi       s6, 28
1542:             bgeu         t6, s4, 1548f
                  divw         a2, s5, t4
                  sltu         zero, s3, t0
                  addi         a3, t2, 1788
                  c.andi       a2, -1
                  addiw        s9, s0, 1776
1548:             csrrc        tp, 0x340, s2
                  bge          t4, zero, 1561f
1550:             sltiu        s4, tp, -1070
                  xor          s5, s3, s6
                  addiw        a2, a4, -456
                  divu         s3, a2, t3
                  c.addiw      s1, 12
                  c.addi16sp   sp, 32
                  csrrc        tp, 0x340, a3
                  c.bnez       a1, 1570f
                  srlw         a2, a4, t5
                  nop
                  mulhsu       s11, a1, ra
1561:             sltu         a6, a7, t1
                  sraiw        s1, s0, 14
                  beq          t5, tp, 1572f
                  srai         a0, s11, 62
                  bge          a7, s9, 1581f
                  c.andi       s0, 14
                  rem          s4, s8, a2
                  slli         t4, s2, 0
                  csrrs        a5, 0x340, s3
1570:             andi         s10, t0, 663
                  slliw        s5, a2, 31
1572:             c.lui        a1, 31
                  slli         t5, s3, 15
                  csrrc        s1, 0x340, t6
                  sllw         s8, a1, s6
                  c.or         s0, s1
                  csrrsi       t0, 0x340, 9
                  addw         s9, gp, a3
                  c.srli       a2, 1
                  c.mv         s7, a5
1581:             mulh         a4, s11, t1
                  c.slli       sp, 3
                  auipc        s1, 185909
                  c.sub        a3, a4
                  srli         a6, s2, 14
                  remw         a2, t2, a0
                  blt          s6, s11, 1592f
                  remuw        s6, a6, a7
                  mulh         t3, s11, ra
                  c.li         s4, 14
                  c.li         t4, 5
1592:             c.addi16sp   sp, 192
                  c.srli       a0, 28
                  c.andi       a1, -1
                  .4byte 0x00100073 # ebreak
                  ori          sp, gp, 1711
                  c.addw       a3, a1
                  divw         t3, s8, t0
                  divuw        s7, a7, a3
                  c.addi16sp   sp, -16
                  c.lui        tp, 18
                  .4byte 0x00100073 # ebreak
                  ori          a5, t5, 67
                  bltu         s5, s8, 1610f
                  sltu         t0, s2, a4
                  subw         t3, s4, a6
                  mulh         t4, t6, s9
                  remw         t6, t2, s7
                  c.srai       a0, 22
1610:             c.or         s0, a3
                  c.andi       a5, 25
                  slliw        a6, t4, 24
                  csrrc        s11, 0x340, t5
                  mulhu        sp, s7, s5
                  fence
                  ori          s7, s8, -1832
                  slti         a2, s8, -1912
                  srliw        a1, a0, 14
                  divw         tp, t2, zero
                  slt          s1, a1, a3
                  c.bnez       a5, 1623f
                  c.addiw      a0, -1
1623:             xori         sp, t0, -1939
                  c.bnez       a0, 1634f
                  xor          s9, s0, s0
                  c.bnez       a5, 1642f
                  bgeu         gp, s3, 1639f
                  c.srai       a1, 28
                  divuw        s4, zero, tp
                  c.li         s9, 15
                  srli         s4, a6, 20
                  slt          a7, t5, s2
                  srli         s5, a6, 16
1634:             c.xor        a1, a4
                  subw         a4, s6, gp
                  addiw        t5, a7, 1998
                  c.addi4spn   a4, sp, 224
                  srli         s4, s11, 27
1639:             auipc        a6, 1038049
                  .4byte 0x00100073 # ebreak
                  andi         t3, a6, 829
1642:             auipc        s9, 935863
                  remw         s10, a3, s7
                  fence.i
                  srlw         s6, t0, t1
                  sllw         s11, a0, s11
                  remu         gp, t6, t4
                  srlw         a2, a6, ra
                  xori         s6, a1, 1063
                  bne          a3, a3, 1661f
                  slliw        a6, s10, 12
                  c.addiw      a1, -1
                  c.subw       a5, a2
                  mulh         s9, t3, zero
                  c.bnez       a4, 1661f
                  mulh         s11, a0, s4
                  c.addi16sp   sp, 176
                  addw         s5, t3, gp
                  bge          t6, sp, 1664f
                  c.addi16sp   sp, -16
1661:             and          a1, a6, s8
                  sltu         a7, a5, a4
                  sll          a6, t2, s9
1664:             xori         a2, s0, -875
                  slt          s2, a7, t4
                  csrrs        a3, 0x340, a3
                  fence
                  rem          t6, s3, a6
                  sub          a5, a6, s10
                  xori         a7, a1, -1714
                  divuw        a1, t4, a2
                  sltu         a0, t3, gp
                  sll          a1, s5, t3
                  fence.i
                  slliw        a3, a2, 0
                  beq          s3, s0, 1688f
                  beq          zero, a0, 1694f
                  .4byte 0x00100073 # ebreak
                  srli         a4, t5, 28
                  addi         a1, gp, -1568
                  lui          a6, 637078
                  subw         zero, s7, a0
                  addw         s5, s8, tp
                  c.bnez       s0, 1698f
                  slli         gp, a7, 1
                  divu         s3, tp, s8
                  c.li         t0, 20
1688:             c.bnez       s1, 1705f
                  rem          s10, s1, sp
                  or           t6, s2, t5
                  subw         gp, t3, s10
                  nop
                  c.addi16sp   sp, -16
1694:             nop
                  csrrs        a6, 0x340, t4
                  divu         zero, gp, a6
                  blt          a6, t5, 1714f
1698:             lui          a2, 751282
                  sraw         s0, a7, t1
                  c.lui        gp, 7
                  srlw         s7, a7, ra
                  divu         s9, sp, sp
                  c.ebreak;c.nop;
                  beq          t6, gp, 1713f
1705:             sllw         a3, t5, t5
                  remw         t4, s3, s3
                  nop
                  c.xor        a4, s0
                  slti         s2, a6, -73
                  c.or         s0, a3
                  slli         t5, a5, 27
                  c.addiw      gp, 17
1713:             mulw         a7, s11, s3
1714:             remw         s11, a0, a0
                  sub          t4, s6, sp
                  c.subw       a5, a1
                  remw         a4, s3, s0
                  andi         t4, s5, 1145
                  nop
                  csrrc        gp, 0x340, s5
                  csrrs        t0, 0x340, s6
                  mulh         a0, ra, t4
                  xori         t0, t6, -1165
                  srli         s4, a0, 46
                  sll          t0, a5, ra
                  sltu         sp, s9, s8
                  divu         t4, s8, a3
                  blt          a4, t1, 1738f
                  divu         s1, a3, a7
                  c.beqz       a0, 1733f
                  c.addi       gp, -1
                  sub          a2, t4, t5
1733:             c.xor        s0, a2
                  bgeu         s0, a5, 1753f
                  and          a1, t3, s2
                  bgeu         a1, a0, 1744f
                  and          s3, gp, a7
1738:             c.lui        s5, 31
                  xori         a3, zero, -1612
                  mulhu        s4, s7, t1
                  sll          s6, a4, a5
                  divw         s1, s2, t3
                  csrrw        s9, 0x340, s6
1744:             rem          s3, zero, a2
                  csrrci       s2, 0x340, 2
                  srlw         s4, t4, s7
                  xori         t5, s1, 1682
                  slti         a2, t6, 944
                  c.srli       s0, 13
                  c.beqz       a1, 1760f
                  c.li         s0, -1
                  remw         a6, a7, t5
1753:             csrrci       t6, 0x340, 0
                  srli         tp, zero, 59
                  csrrwi       gp, 0x340, 28
                  rem          t3, s4, s7
                  addi         sp, s3, -1879
                  c.mv         a1, a3
                  mulhu        s6, t5, tp
1760:             c.nop
                  c.addi4spn   a0, sp, 816
                  addi         gp, s0, -197
                  c.srli       s1, 8
                  c.andi       a2, -1
                  sub          a5, s4, a4
                  c.addi       s2, 23
                  c.add        sp, s1
                  csrrw        a0, 0x340, t6
                  c.li         s1, 18
                  nop
                  mulh         t5, t3, s4
                  mul          s9, a5, s3
                  divu         s8, a2, t3
                  lui          sp, 184351
                  srlw         s1, a3, a0
                  sra          a5, t1, ra
                  c.addi16sp   sp, -16
                  mulw         t3, t5, s2
                  bge          s0, tp, 1799f
                  bne          s0, gp, 1785f
                  subw         t4, t0, t3
                  and          a6, tp, s6
                  divw         a2, t0, t1
                  divuw        s0, a5, s3
1785:             divw         s5, tp, gp
                  c.lui        s1, 25
                  srlw         a0, s4, t4
                  slt          s2, a3, sp
                  remuw        t6, s11, a7
                  subw         a1, s5, gp
                  c.beqz       a4, 1804f
                  addi         s7, s5, 330
                  c.slli       s8, 11
                  div          s11, a2, t0
                  srlw         a2, s0, t4
                  c.addi4spn   a1, sp, 48
                  div          zero, a5, t4
                  sub          a1, s8, s3
1799:             csrrci       s0, 0x340, 19
                  mulw         a1, sp, s10
                  auipc        a5, 435691
                  addi         a2, t3, 209
                  c.add        s5, t2
1804:             sraw         s1, a2, t2
                  sraiw        s7, t4, 24
                  srli         s9, ra, 6
                  c.ebreak;c.nop;
                  c.srai       a4, 9
                  blt          a2, gp, 1811f
                  sllw         s11, a4, zero
1811:             .4byte 0x00100073 # ebreak
                  c.nop
                  c.beqz       s1, 1826f
                  and          sp, s10, s4
                  c.xor        a3, a2
                  blt          a3, a3, 1829f
                  c.lui        a0, 2
                  subw         s6, t3, s6
                  slli         a0, s5, 5
                  c.nop
                  csrrci       t5, 0x340, 13
                  remu         t4, t1, zero
                  divu         sp, a1, a5
                  srliw        gp, a6, 0
                  bge          a7, s0, 1837f
1826:             lui          a2, 789447
                  c.nop
                  andi         a0, s3, 1303
1829:             mulw         tp, s3, s6
                  srlw         a1, s11, a4
                  csrrs        s8, 0x340, sp
                  c.or         a0, a3
                  c.sub        a1, a3
                  slli         s3, s6, 45
                  fence
                  lui          a5, 1037499
1837:             sltiu        t3, s2, 301
                  c.subw       a3, a2
                  sra          t0, a4, t4
                  remu         t3, t0, s6
                  c.addiw      s9, 27
                  srliw        s4, t0, 13
                  .4byte 0x00100073 # ebreak
                  c.or         a2, a2
                  fence
                  nop
                  c.slli       s5, 11
                  rem          t0, a1, a2
                  sllw         s11, ra, a6
                  ori          s6, a2, 1956
                  add          s9, s3, t1
                  c.mv         t5, sp
                  csrrw        s11, 0x340, sp
                  c.addiw      a2, 6
                  c.beqz       a2, 1860f
                  c.subw       s1, s0
                  mulh         t0, s1, a4
                  mulhsu       s10, s10, s1
                  remu         tp, a5, t1
1860:             mulw         a3, s9, gp
                  c.addiw      s2, 31
                  divuw        t6, s3, tp
                  fence
                  bltu         s9, a0, 1872f
                  csrrwi       t6, 0x340, 24
                  sraiw        s8, a1, 19
                  fence.i
                  csrrw        s9, 0x340, a5
                  remuw        a7, t4, ra
                  mulh         s11, s4, a5
                  c.addiw      s4, 17
1872:             subw         s0, s6, t5
                  srli         a6, a1, 52
                  csrrc        a1, 0x340, t0
                  c.addw       a5, a4
                  c.li         s0, 2
                  sltu         s3, a7, t3
                  .4byte 0x00100073 # ebreak
                  csrrsi       tp, 0x340, 0
                  c.addi       s5, -1
                  divw         gp, s6, zero
                  fence
                  slli         s10, s8, 45
                  mulhu        s11, a0, a5
                  subw         s8, t3, t3
                  or           s9, s3, s2
                  xori         s3, t5, 1574
                  c.srli       a0, 2
                  blt          s5, s3, 1904f
                  csrrci       a6, 0x340, 17
                  beq          s6, a1, 1894f
                  c.bnez       a2, 1902f
                  .4byte 0x00100073 # ebreak
1894:             nop
                  auipc        tp, 575474
                  mulh         s6, s6, s3
                  c.mv         a6, sp
                  subw         t0, a2, t5
                  c.addi4spn   a3, sp, 80
                  slliw        a5, s10, 17
                  c.addiw      s6, -1
1902:             slti         s11, s3, -1906
                  subw         a2, a5, s7
1904:             xori         a6, t6, 1144
                  sltu         gp, s4, tp
                  remu         zero, s4, s8
                  sraiw        s5, a6, 0
                  bge          a2, a7, 1925f
                  xori         s3, sp, -615
                  c.and        a5, a3
                  divu         s0, a2, a2
                  c.mv         s7, t5
                  sra          a2, t2, s4
                  c.sub        s0, a2
                  bge          a0, a2, 1925f
                  csrrs        a7, 0x340, s0
                  sub          s9, s4, s8
                  fence.i
                  andi         a6, t0, 384
                  blt          a7, ra, 1925f
                  subw         s4, a7, s6
                  c.ebreak;c.nop;
                  c.addi4spn   a4, sp, 752
                  xor          t0, s6, t4
1925:             and          s8, a1, s10
                  fence.i
                  srliw        zero, t5, 27
                  sllw         a1, zero, a1
                  srli         t0, s3, 62
                  blt          a6, t5, 1935f
                  csrrsi       a4, 0x340, 2
                  csrrs        s7, 0x340, s0
                  csrrs        a2, 0x340, a5
                  la           tp, region_0+1498 #start riscv_load_store_hazard_instr_stream_2
                  sb           zero, 45(tp)
                  lb           s7, 59(tp)
                  sb           s4, 59(tp)
                  sltiu        a2, t5, -1967
                  sll          s7, s6, t1
                  srai         a5, a5, 48
                  lb           s10, 59(tp)
                  sb           t6, 59(tp)
                  lb           s9, 59(tp)
                  sb           s4, 59(tp)
                  lb           s11, 59(tp)
                  srliw        sp, s10, 11
                  lb           s3, -41(tp)
                  lb           a1, 49(tp)
                  c.addiw      s0, 23
                  sh           s10, 56(tp) #end riscv_load_store_hazard_instr_stream_2
                  c.mv         s7, s4
1935:             bge          s2, s0, 1941f
                  slt          s9, zero, a1
                  c.srai       a3, 2
                  sra          s3, a1, s10
                  ori          s5, s11, -4
                  c.addw       a0, a5
1941:             rem          s10, a4, a5
                  mulhu        tp, a7, tp
                  csrrsi       s4, 0x340, 0
                  bgeu         s7, a3, 1952f
                  sltu         s0, sp, a2
                  divw         s9, zero, s8
                  divuw        a6, s9, a2
                  csrrwi       s3, 0x340, 14
                  c.subw       a5, s0
                  c.addi16sp   sp, 160
                  mulh         a4, s11, t3
1952:             mulhsu       t0, tp, s11
                  addw         s2, s3, a2
                  csrrw        s6, 0x340, t1
                  xor          t6, a4, a1
                  c.srai       s0, 3
                  bne          s1, s4, 1966f
                  srl          s5, a2, a7
                  rem          s3, t1, t5
                  fence
                  sraiw        s0, s4, 7
                  srai         s11, zero, 6
                  c.sub        a4, a3
                  c.srai       s0, 6
                  c.srai       a1, 25
1966:             srlw         a3, t5, a6
                  csrrsi       a0, 0x340, 0
                  .4byte 0x00100073 # ebreak
                  c.lui        a3, 28
                  xori         a7, s4, 1185
                  csrrci       t5, 0x340, 4
                  c.srai       a3, 23
                  xor          s8, sp, a5
                  mulhsu       a2, s7, t3
                  lui          a4, 233396
                  c.srli       s0, 8
                  addiw        sp, t5, 210
                  xori         a2, a1, -1430
                  srli         a3, a5, 57
                  slliw        s4, sp, 15
                  mulhsu       s4, s8, s0
                  addw         s2, a2, s2
                  mulhsu       a5, a3, a4
                  sllw         zero, s0, s0
                  fence
                  div          a2, a1, gp
                  srl          t4, a7, s11
                  mulw         t5, t4, s2
                  c.xor        a0, s0
                  addi         t3, s2, 425
                  c.nop
                  div          a7, a6, gp
                  srai         t5, t2, 20
                  slliw        s10, zero, 30
                  srlw         sp, a1, s8
                  c.ebreak;c.nop;
                  divuw        s5, s1, a6
                  c.addi4spn   s0, sp, 592
                  .4byte 0x00100073 # ebreak
                  c.addi16sp   sp, 336
                  sllw         zero, s5, t4
                  c.or         a4, s1
                  mulhu        a5, t0, t1
                  mulw         t4, t6, s7
                  c.andi       a0, 19
                  c.add        s6, gp
                  srliw        a2, s6, 29
                  and          a4, s11, t1
                  c.addi16sp   sp, 448
                  c.addi4spn   a0, sp, 240
                  c.add        gp, t2
                  c.addiw      s0, -1
                  addi         a2, s8, 859
                  and          t0, tp, tp
                  auipc        s6, 580119
                  slti         s5, a1, -310
                  bltu         a2, s5, 2029f
                  fence
                  addiw        s5, zero, 416
                  c.addi4spn   s1, sp, 416
                  c.lui        a6, 31
                  mulh         s4, s1, t5
                  bge          sp, s8, 2036f
                  fence
                  csrrw        a5, 0x340, s1
                  remuw        sp, t2, s7
                  div          gp, t0, a0
                  c.bnez       a2, 2045f
2029:             beq          s11, s1, 2044f
                  divu         t3, sp, t1
                  csrrs        s1, 0x340, t0
                  beq          t6, t0, 2038f
                  srl          a2, sp, t5
                  addiw        a2, s9, -971
                  lui          s9, 724316
2036:             subw         s10, t0, a6
                  mul          zero, t5, a7
2038:             mulhsu       s11, a3, t2
                  c.sub        a3, a1
                  c.slli       a6, 12
                  c.beqz       s1, 2052f
                  srliw        t0, s0, 16
                  c.addi16sp   sp, -16
2044:             srl          a1, s8, a4
2045:             csrrw        a0, 0x340, a2
                  c.or         s0, a3
                  c.addi4spn   a2, sp, 144
                  remuw        s6, s9, t0
                  bgeu         a7, a0, 2066f
                  sltiu        s10, t1, -461
                  slliw        s0, s2, 18
2052:             c.subw       s0, s0
                  ori          s6, t5, 1396
                  c.srai       s1, 8
                  c.nop
                  c.nop
                  fence.i
                  csrrwi       a6, 0x340, 17
                  slli         s8, t0, 53
                  lui          a1, 176678
                  srli         s5, tp, 16
                  c.li         s10, 14
                  c.addw       s0, a3
                  sltiu        s10, s11, 262
                  and          a4, a6, a3
2066:             addw         a3, zero, ra
                  c.bnez       a3, 2073f
                  mulhu        sp, a1, t3
                  c.li         s0, 3
                  sraw         a5, s1, a6
                  auipc        s9, 855940
                  addw         s5, s3, s4
2073:             rem          t5, s11, s0
                  ld           t6, 8(t1)
                  add          s6, gp, t2
                  and          s4, a0, t4
                  slli         sp, a1, 52
                  rem          t5, s0, s5
                  c.srai       a3, 30
                  addi         t1, t1, 40
                  csrrwi       t5, 0x340, 1
                  or           s1, zero, s0
3594:             addi x4, x31, 1
3594:             c.jr x4
sub_5:            c.bnez       s1, sub_5_stack_p
                  divuw        sp, s3, t6
sub_5_stack_p:    addi         t1, t1, -96
                  sd           t6, 8(t1)
                  c.addiw      a6, 20
                  sraiw        a1, s2, 2
                  mulh         s5, t2, s4
                  csrrsi       s6, 0x340, 0
                  remuw        sp, a4, s5
                  divu         s9, zero, a5
                  c.addi16sp   sp, 48
                  beq          s10, s11, 15f
                  c.ebreak;c.nop;
                  slti         s11, a7, 1942
                  c.addi       a4, 26
                  nop
                  mulh         a7, sp, t0
                  mulhsu       a0, t2, s3
                  auipc        s5, 146482
                  xori         s11, a0, -696
                  mulhu        t4, s3, a4
15:               sraw         s4, a5, ra
                  csrrci       s11, 0x340, 0
                  add          a0, s5, s7
                  srli         zero, a0, 42
                  nop
                  addi         s10, t1, 274
                  c.add        s3, s4
                  c.and        a1, a5
                  csrrsi       s2, 0x340, 16
                  c.bnez       a5, 26f
                  fence
26:               sub          a4, a4, t1
                  divw         s11, ra, s4
                  ld           t6, 8(t1)
                  c.srai       a3, 5
                  sra          a1, t2, t5
                  addi         t1, t1, 96
                  mulw         s6, s9, s0
                  remu         s1, s9, a7
                  csrrs        a5, 0x340, a5
41:               addi x30, x31, 1
41:               c.jr x30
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
                  addi x7, x7, -4
                  sd  x6, (x7)
                  add x6, x7, zero
                  addi x6, x6, -256
                  sd  x1, 8(x6)
                  sd  x2, 16(x6)
                  sd  x3, 24(x6)
                  sd  x4, 32(x6)
                  sd  x5, 40(x6)
                  sd  x6, 48(x6)
                  sd  x7, 56(x6)
                  sd  x8, 64(x6)
                  sd  x9, 72(x6)
                  sd  x10, 80(x6)
                  sd  x11, 88(x6)
                  sd  x12, 96(x6)
                  sd  x13, 104(x6)
                  sd  x14, 112(x6)
                  sd  x15, 120(x6)
                  sd  x16, 128(x6)
                  sd  x17, 136(x6)
                  sd  x18, 144(x6)
                  sd  x19, 152(x6)
                  sd  x20, 160(x6)
                  sd  x21, 168(x6)
                  sd  x22, 176(x6)
                  sd  x23, 184(x6)
                  sd  x24, 192(x6)
                  sd  x25, 200(x6)
                  sd  x26, 208(x6)
                  sd  x27, 216(x6)
                  sd  x28, 224(x6)
                  sd  x29, 232(x6)
                  sd  x30, 240(x6)
                  sd  x31, 248(x6)
                  add x7, x6, zero
                  csrr x2, 0x300 # MSTATUS
                  csrr x2, 0x342 # MCAUSE
                  srli x2, x2, 63
                  bne x2, x0, mmode_intr_handler

mmode_exception_handler:
                  csrr x2, 0x341 # MEPC
                  csrr x2, 0x342 # MCAUSE
                  li x10, 0x3 # BREAKPOINT
                  beq x2, x10, ebreak_handler
                  li x10, 0x8 # ECALL_UMODE
                  beq x2, x10, ecall_handler
                  li x10, 0x9 # ECALL_SMODE
                  beq x2, x10, ecall_handler
                  li x10, 0xb # ECALL_MMODE
                  beq x2, x10, ecall_handler
                  li x10, 0x1
                  beq x2, x10, instr_fault_handler
                  li x10, 0x5
                  beq x2, x10, load_fault_handler
                  li x10, 0x7
                  beq x2, x10, store_fault_handler
                  li x10, 0xc
                  beq x2, x10, pt_fault_handler
                  li x10, 0xd
                  beq x2, x10, pt_fault_handler
                  li x10, 0xf
                  beq x2, x10, pt_fault_handler
                  li x10, 0x2 # ILLEGAL_INSTRUCTION
                  beq x2, x10, illegal_instr_handler
                  csrr x10, 0x343 # MTVAL
                  1: la x1, test_done
                  jalr x1, x1, 0

ecall_handler:    
                  la x2, _start
                  sd x0, 0(x2)
                  sd x1, 8(x2)
                  sd x2, 16(x2)
                  sd x3, 24(x2)
                  sd x4, 32(x2)
                  sd x5, 40(x2)
                  sd x6, 48(x2)
                  sd x7, 56(x2)
                  sd x8, 64(x2)
                  sd x9, 72(x2)
                  sd x10, 80(x2)
                  sd x11, 88(x2)
                  sd x12, 96(x2)
                  sd x13, 104(x2)
                  sd x14, 112(x2)
                  sd x15, 120(x2)
                  sd x16, 128(x2)
                  sd x17, 136(x2)
                  sd x18, 144(x2)
                  sd x19, 152(x2)
                  sd x20, 160(x2)
                  sd x21, 168(x2)
                  sd x22, 176(x2)
                  sd x23, 184(x2)
                  sd x24, 192(x2)
                  sd x25, 200(x2)
                  sd x26, 208(x2)
                  sd x27, 216(x2)
                  sd x28, 224(x2)
                  sd x29, 232(x2)
                  sd x30, 240(x2)
                  sd x31, 248(x2)
                  la x1, write_tohost
                  jalr x0, x1, 0

instr_fault_handler:
                  add x6, x7, zero
                  ld  x1, 8(x6)
                  ld  x2, 16(x6)
                  ld  x3, 24(x6)
                  ld  x4, 32(x6)
                  ld  x5, 40(x6)
                  ld  x6, 48(x6)
                  ld  x7, 56(x6)
                  ld  x8, 64(x6)
                  ld  x9, 72(x6)
                  ld  x10, 80(x6)
                  ld  x11, 88(x6)
                  ld  x12, 96(x6)
                  ld  x13, 104(x6)
                  ld  x14, 112(x6)
                  ld  x15, 120(x6)
                  ld  x16, 128(x6)
                  ld  x17, 136(x6)
                  ld  x18, 144(x6)
                  ld  x19, 152(x6)
                  ld  x20, 160(x6)
                  ld  x21, 168(x6)
                  ld  x22, 176(x6)
                  ld  x23, 184(x6)
                  ld  x24, 192(x6)
                  ld  x25, 200(x6)
                  ld  x26, 208(x6)
                  ld  x27, 216(x6)
                  ld  x28, 224(x6)
                  ld  x29, 232(x6)
                  ld  x30, 240(x6)
                  ld  x31, 248(x6)
                  addi x6, x6, 256
                  add x7, x6, zero
                  ld  x6, (x7)
                  addi x7, x7, 4
                  mret

load_fault_handler:
                  add x6, x7, zero
                  ld  x1, 8(x6)
                  ld  x2, 16(x6)
                  ld  x3, 24(x6)
                  ld  x4, 32(x6)
                  ld  x5, 40(x6)
                  ld  x6, 48(x6)
                  ld  x7, 56(x6)
                  ld  x8, 64(x6)
                  ld  x9, 72(x6)
                  ld  x10, 80(x6)
                  ld  x11, 88(x6)
                  ld  x12, 96(x6)
                  ld  x13, 104(x6)
                  ld  x14, 112(x6)
                  ld  x15, 120(x6)
                  ld  x16, 128(x6)
                  ld  x17, 136(x6)
                  ld  x18, 144(x6)
                  ld  x19, 152(x6)
                  ld  x20, 160(x6)
                  ld  x21, 168(x6)
                  ld  x22, 176(x6)
                  ld  x23, 184(x6)
                  ld  x24, 192(x6)
                  ld  x25, 200(x6)
                  ld  x26, 208(x6)
                  ld  x27, 216(x6)
                  ld  x28, 224(x6)
                  ld  x29, 232(x6)
                  ld  x30, 240(x6)
                  ld  x31, 248(x6)
                  addi x6, x6, 256
                  add x7, x6, zero
                  ld  x6, (x7)
                  addi x7, x7, 4
                  mret

store_fault_handler:
                  add x6, x7, zero
                  ld  x1, 8(x6)
                  ld  x2, 16(x6)
                  ld  x3, 24(x6)
                  ld  x4, 32(x6)
                  ld  x5, 40(x6)
                  ld  x6, 48(x6)
                  ld  x7, 56(x6)
                  ld  x8, 64(x6)
                  ld  x9, 72(x6)
                  ld  x10, 80(x6)
                  ld  x11, 88(x6)
                  ld  x12, 96(x6)
                  ld  x13, 104(x6)
                  ld  x14, 112(x6)
                  ld  x15, 120(x6)
                  ld  x16, 128(x6)
                  ld  x17, 136(x6)
                  ld  x18, 144(x6)
                  ld  x19, 152(x6)
                  ld  x20, 160(x6)
                  ld  x21, 168(x6)
                  ld  x22, 176(x6)
                  ld  x23, 184(x6)
                  ld  x24, 192(x6)
                  ld  x25, 200(x6)
                  ld  x26, 208(x6)
                  ld  x27, 216(x6)
                  ld  x28, 224(x6)
                  ld  x29, 232(x6)
                  ld  x30, 240(x6)
                  ld  x31, 248(x6)
                  addi x6, x6, 256
                  add x7, x6, zero
                  ld  x6, (x7)
                  addi x7, x7, 4
                  mret

ebreak_handler:   
                  csrr  x2, 0x341
                  addi  x2, x2, 4
                  csrw  0x341, x2
                  add x6, x7, zero
                  ld  x1, 8(x6)
                  ld  x2, 16(x6)
                  ld  x3, 24(x6)
                  ld  x4, 32(x6)
                  ld  x5, 40(x6)
                  ld  x6, 48(x6)
                  ld  x7, 56(x6)
                  ld  x8, 64(x6)
                  ld  x9, 72(x6)
                  ld  x10, 80(x6)
                  ld  x11, 88(x6)
                  ld  x12, 96(x6)
                  ld  x13, 104(x6)
                  ld  x14, 112(x6)
                  ld  x15, 120(x6)
                  ld  x16, 128(x6)
                  ld  x17, 136(x6)
                  ld  x18, 144(x6)
                  ld  x19, 152(x6)
                  ld  x20, 160(x6)
                  ld  x21, 168(x6)
                  ld  x22, 176(x6)
                  ld  x23, 184(x6)
                  ld  x24, 192(x6)
                  ld  x25, 200(x6)
                  ld  x26, 208(x6)
                  ld  x27, 216(x6)
                  ld  x28, 224(x6)
                  ld  x29, 232(x6)
                  ld  x30, 240(x6)
                  ld  x31, 248(x6)
                  addi x6, x6, 256
                  add x7, x6, zero
                  ld  x6, (x7)
                  addi x7, x7, 4
                  mret

illegal_instr_handler:
                  csrr  x2, 0x341
                  addi  x2, x2, 4
                  csrw  0x341, x2
                  add x6, x7, zero
                  ld  x1, 8(x6)
                  ld  x2, 16(x6)
                  ld  x3, 24(x6)
                  ld  x4, 32(x6)
                  ld  x5, 40(x6)
                  ld  x6, 48(x6)
                  ld  x7, 56(x6)
                  ld  x8, 64(x6)
                  ld  x9, 72(x6)
                  ld  x10, 80(x6)
                  ld  x11, 88(x6)
                  ld  x12, 96(x6)
                  ld  x13, 104(x6)
                  ld  x14, 112(x6)
                  ld  x15, 120(x6)
                  ld  x16, 128(x6)
                  ld  x17, 136(x6)
                  ld  x18, 144(x6)
                  ld  x19, 152(x6)
                  ld  x20, 160(x6)
                  ld  x21, 168(x6)
                  ld  x22, 176(x6)
                  ld  x23, 184(x6)
                  ld  x24, 192(x6)
                  ld  x25, 200(x6)
                  ld  x26, 208(x6)
                  ld  x27, 216(x6)
                  ld  x28, 224(x6)
                  ld  x29, 232(x6)
                  ld  x30, 240(x6)
                  ld  x31, 248(x6)
                  addi x6, x6, 256
                  add x7, x6, zero
                  ld  x6, (x7)
                  addi x7, x7, 4
                  mret

pt_fault_handler: 
                  nop

.align 2
mmode_intr_handler:
                  csrr  x2, 0x300 # MSTATUS;
                  csrr  x2, 0x304 # MIE;
                  csrr  x2, 0x344 # MIP;
                  csrrc x2, 0x344, x2 # MIP;
                  add x6, x7, zero
                  ld  x1, 8(x6)
                  ld  x2, 16(x6)
                  ld  x3, 24(x6)
                  ld  x4, 32(x6)
                  ld  x5, 40(x6)
                  ld  x6, 48(x6)
                  ld  x7, 56(x6)
                  ld  x8, 64(x6)
                  ld  x9, 72(x6)
                  ld  x10, 80(x6)
                  ld  x11, 88(x6)
                  ld  x12, 96(x6)
                  ld  x13, 104(x6)
                  ld  x14, 112(x6)
                  ld  x15, 120(x6)
                  ld  x16, 128(x6)
                  ld  x17, 136(x6)
                  ld  x18, 144(x6)
                  ld  x19, 152(x6)
                  ld  x20, 160(x6)
                  ld  x21, 168(x6)
                  ld  x22, 176(x6)
                  ld  x23, 184(x6)
                  ld  x24, 192(x6)
                  ld  x25, 200(x6)
                  ld  x26, 208(x6)
                  ld  x27, 216(x6)
                  ld  x28, 224(x6)
                  ld  x29, 232(x6)
                  ld  x30, 240(x6)
                  ld  x31, 248(x6)
                  addi x6, x6, 256
                  add x7, x6, zero
                  ld  x6, (x7)
                  addi x7, x7, 4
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
