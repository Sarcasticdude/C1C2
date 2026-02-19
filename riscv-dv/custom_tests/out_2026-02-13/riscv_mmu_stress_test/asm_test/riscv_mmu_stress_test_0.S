.include "user_define.h"
.globl _start
.section .text
.option norvc;
_start:           
                  .include "user_init.s"
                  csrr x5, 0xf14
                  li x6, 0
                  beq x5, x6, 0f

0: la x25, h0_start
jalr x0, x25, 0
h0_start:
                  li x16, 0x8000000000001100
                  csrw 0x301, x16
kernel_sp:        
                  la x28, kernel_stack_end

trap_vec_init:    
                  la x16, mtvec_handler
                  ori x16, x16, 1
                  csrw 0x305, x16 # MTVEC

mepc_setup:       
                  la x16, init
                  csrw 0x341, x16

custom_csr_setup: 
                  nop

init_machine_mode:
                  li x16, 0x1800
                  csrw 0x300, x16 # MSTATUS
                  li x16, 0x0
                  csrw 0x304, x16 # MIE
                  mret
init:             
                  li x0, 0x80000000
                  li x1, 0x7
                  li x2, 0xa3d41976
                  li x3, 0x287b9983
                  li x4, 0xf79547c1
                  li x5, 0x5c53120e
                  li x6, 0xec2d5d45
                  li x7, 0xb
                  li x8, 0xf38dfed7
                  li x9, 0xf8551537
                  li x10, 0x80000000
                  li x11, 0x80000000
                  li x12, 0x2
                  li x14, 0xfddfdcf1
                  li x15, 0xd
                  li x16, 0x5
                  li x17, 0xfea02133
                  li x18, 0x80000000
                  li x19, 0xd1199f7b
                  li x20, 0xe
                  li x21, 0x80000000
                  li x22, 0x6
                  li x23, 0x0
                  li x24, 0xd
                  li x25, 0x80000000
                  li x26, 0xe
                  li x27, 0x1c31e806
                  li x29, 0xf2f068f8
                  li x30, 0x80000000
                  li x31, 0xe
                  la x13, user_stack_end
main:             sra          s4, s1, tp
                  la           s5, sub_2
                  ori          s4, s0, -1762
                  sltiu        ra, tp, -1571
                  and          ra, t0, tp
                  addi         s5, s5, -505
                  sraw         t5, t6, a5
                  addw         s4, a6, gp
                  mul          a1, a5, t0
                  beq          s11, s5, main_j2 #branch to jump instr
                  xor          t1, s2, s2
main_j2:          jalr         s2, s5, 505 #jump main -> sub_2
                  rem          ra, ra, t4
                  divuw        t6, ra, a7
                  sraw         s6, a1, a2
                  la           t1, sub_1
                  sra          a1, a0, s11
                  addi         t1, t1, 634
                  bltu         s4, a7, main_j3 #branch to jump instr
                  xori         s10, s0, -1729
                  rem          s1, ra, s3
main_j3:          jalr         s2, t1, -634 #jump main -> sub_1
                  la           t0, region_1+1410 #start load_store_instr_stream_1
                  la           t4, region_1+1719 #start load_store_instr_stream_2
                  la           t1, region_1+1551 #start load_store_instr_stream_3
                  la           ra, region_1+692 #start load_store_instr_stream_0
                  lhu          s7, 5(t1)
                  lbu          t6, 13(t0)
                  sb           t3, 33(ra)
                  lb           a5, 7(t4)
                  lb           a0, 21(ra)
                  lb           s5, 5(t0)
                  lbu          a6, -14(t1)
                  lbu          a4, 5(ra)
                  sh           t5, 22(ra)
                  lb           s3, 6(t4)
                  lbu          a1, 17(ra)
                  lhu          a0, -4(t0)
                  sb           a2, 4(t4)
                  sb           t0, -12(t1)
                  lh           t6, -26(ra)
                  lb           a4, -6(t1)
                  lb           a0, 0(t4)
                  sb           a5, 10(t4) #end load_store_instr_stream_2
                  sb           gp, -51(ra)
                  lb           s7, -4(t0)
                  lbu          sp, 5(t1) #end load_store_instr_stream_3
                  lh           a6, -6(t0) #end load_store_instr_stream_1
                  lb           sp, -53(ra)
                  lbu          sp, 51(ra) #end load_store_instr_stream_0
                  la           s0, region_0+281 #start riscv_load_store_hazard_instr_stream_0
                  lbu          t4, 12(s0)
                  sd           t3, -25(s0)
                  lbu          t2, -25(s0)
                  add          ra, s10, s7
                  lw           s8, -25(s0)
                  subw         zero, ra, s1
                  lh           s8, -25(s0)
                  lb           a2, -25(s0)
                  lb           a5, -25(s0)
                  sh           a3, -25(s0)
                  lh           ra, -25(s0)
                  lwu          s8, -25(s0)
                  sw           s11, -25(s0) #end riscv_load_store_hazard_instr_stream_0
                  la           sp, region_0+699 #start riscv_load_store_hazard_instr_stream_1
                  subw         s1, s6, t5
                  lb           ra, 2(sp)
                  sb           s9, -20(sp)
                  sb           s9, -20(sp)
                  lbu          a6, -20(sp)
                  sh           t4, 47(sp)
                  lbu          s10, 47(sp)
                  lhu          a0, 47(sp)
                  slt          t6, a6, s5
                  lbu          a4, 47(sp)
                  srliw        s2, sp, 9
                  sll          s8, s8, s4
                  divu         s3, s3, t4
                  lhu          s6, 47(sp)
                  lb           a0, 47(sp)
                  lb           s10, 47(sp)
                  sb           a2, 47(sp)
                  lh           s5, 47(sp)
                  lbu          a2, 32(sp)
                  lb           tp, 32(sp)
                  lb           s0, 32(sp)
                  lbu          s10, 32(sp)
                  lb           a4, 32(sp) #end riscv_load_store_hazard_instr_stream_1
                  la           a1, region_1+844 #start riscv_load_store_rand_instr_stream_1
                  lbu          a5, 138(a1)
                  srli         s5, t2, 1
                  remu         s1, a7, s11
                  sraiw        zero, a6, 11
                  ld           gp, 4(a1)
                  lb           s2, -177(a1)
                  mulhu        sp, t1, s2
                  sb           s11, -108(a1)
                  mulh         t0, s11, s4
                  add          t6, a6, s4
                  addi         a0, gp, -1873
                  srlw         s2, t5, t3
                  mulh         ra, a1, s6
                  remw         a2, t5, t5
                  lbu          s5, -81(a1)
                  lbu          gp, -75(a1)
                  sh           s6, -64(a1)
                  lbu          s4, -165(a1)
                  slti         s4, a4, -2003
                  xor          s0, t0, s2
                  lhu          s11, -58(a1)
                  xor          s10, s7, s10
                  lb           a4, -86(a1)
                  lhu          zero, -250(a1)
                  mulhu        tp, s1, s6
                  lbu          a5, 194(a1) #end riscv_load_store_rand_instr_stream_1
                  la           sp, region_1+513 #start riscv_load_store_rand_instr_stream_0
                  lbu          t5, -228(sp)
                  lb           s10, 316(sp)
                  ori          a0, s0, -1205
                  srl          s6, gp, a3
                  sltiu        a7, s2, -995
                  remw         t1, s9, t4
                  lb           s3, -33(sp)
                  lb           s5, 803(sp)
                  lbu          s11, 494(sp)
                  lb           a6, 354(sp)
                  mulhsu       s1, s8, a7
                  sb           s11, 553(sp)
                  sw           t1, 811(sp)
                  mulh         zero, t1, a7
                  slt          tp, s6, t4
                  addi         ra, s2, 1243
                  lb           s5, -506(sp)
                  rem          a4, s9, s9
                  mulw         gp, zero, s5
                  sll          ra, s6, t1
                  lbu          s7, 6(sp)
                  lb           s3, 753(sp) #end riscv_load_store_rand_instr_stream_0
                  mul          s1, s3, t6
                  and          s6, a2, s2
                  bltu         s10, sp, 9f
                  bne          t6, a3, 4f
4:                sll          s6, a4, s6
                  slliw        a1, a0, 4
                  or           a4, s11, t0
                  divuw        a4, a6, ra
                  sraiw        s6, a7, 1
9:                auipc        t6, 389254
                  slliw        s7, a0, 5
                  sraw         s1, a2, a3
                  slliw        t5, s10, 17
                  rem          s3, t0, t6
                  and          a0, zero, t5
                  slt          tp, sp, t1
                  addiw        s6, s6, 1261
                  srai         s7, tp, 16
                  mulhsu       tp, s4, t1
                  or           s3, s0, a1
                  sraw         s1, zero, s6
                  sltu         s6, s7, a6
                  andi         s5, s5, 147
                  sltiu        s4, sp, -536
                  srliw        t5, t4, 12
                  la           sp, sub_2
                  addi         sp, sp, 163
                  bge          a6, s7, main_j1 #branch to jump instr
                  and          s6, a4, a5
                  remw         t2, s0, s0
                  sll          gp, s1, tp
main_j1:          jalr         s2, sp, -162 #jump main -> sub_2
                  srlw         a2, s7, t0
                  xori         a5, tp, -853
                  slti         zero, s1, 955
                  and          a6, s11, a2
                  add          a5, ra, a3
                  sltu         s5, ra, t2
                  addiw        t0, a4, -1071
                  slt          t4, s7, s0
                  mulhsu       a2, a7, a6
                  subw         a2, tp, t6
                  or           s6, zero, a7
                  srli         tp, s1, 62
                  sraiw        s1, a3, 31
                  sra          t1, s1, s2
                  slt          s6, t3, t1
                  divuw        s7, s2, s6
                  subw         t2, s4, s3
                  mulhsu       a1, zero, a3
                  blt          s10, s5, 50f
                  divu         s1, s4, a3
                  bne          sp, a3, 62f
                  slt          s6, t1, s9
                  sllw         s11, s1, t3
                  srlw         s10, s9, a3
                  slli         t0, sp, 0
                  slli         t4, t6, 59
                  mulhsu       a0, s3, s4
50:               divuw        s10, s8, ra
                  mulh         s1, a2, s3
                  blt          t1, s6, 64f
                  sra          s11, s1, s6
                  srlw         zero, ra, s6
                  beq          tp, s3, 61f
                  srliw        a6, ra, 22
                  remu         a6, t1, ra
                  lui          gp, 1038678
                  divuw        a7, s7, t4
                  div          sp, a1, a0
61:               divu         gp, s4, t2
62:               bne          a2, t5, 82f
                  mulh         s3, s10, zero
64:               mulw         s11, gp, a1
                  slliw        t0, a0, 26
                  bge          s11, s5, 82f
                  divu         s8, a0, t0
                  srli         s0, s1, 28
                  rem          t5, gp, s11
                  ori          gp, t3, -1896
                  sllw         s8, t2, a0
                  slliw        s1, s10, 9
                  srli         sp, t3, 27
                  mulw         t0, gp, t0
                  sltu         ra, a5, t5
                  sll          s10, a0, a0
                  sllw         zero, s1, t4
                  blt          a1, s9, 85f
                  sll          a7, s2, s1
                  nop
                  mul          t6, s9, s10
82:               ori          s4, a3, -67
                  subw         s2, s0, t4
                  slti         s1, s7, -1803
85:               slti         s5, a3, 707
                  bltu         s2, ra, 89f
                  sub          zero, t0, a2
                  mulhu        sp, a2, s10
89:               remuw        zero, a4, s0
                  div          a4, gp, s9
                  add          s4, s2, a4
                  sltu         a1, a4, tp
                  sllw         a7, s7, s9
                  lui          ra, 448943
                  srai         s5, tp, 52
                  sraiw        t5, s11, 5
                  srlw         tp, a4, gp
                  sll          tp, s7, tp
                  blt          a3, s8, 103f
                  div          a5, ra, s0
                  xor          s10, a7, a3
                  nop
103:              xor          t6, t2, s11
                  sltiu        tp, a4, 794
                  srliw        s8, a5, 31
                  sra          s1, a1, t5
                  nop
                  remu         s5, a1, s11
                  beq          a2, a0, 115f
                  srlw         a4, t2, ra
                  sub          tp, t2, a1
                  sra          t4, t2, s2
                  bgeu         a2, a3, 120f
                  or           a0, t4, t3
115:              lui          sp, 512580
                  sub          s7, t2, t1
                  rem          s4, a5, t3
                  nop
                  bltu         s3, t1, 120f
120:              srai         t6, t5, 21
                  la x25, test_done
                  jalr x0, x25, 0
test_done:        
                  li gp, 1
                  ecall
sub_3:            bgeu         s8, a7, sub_3_stack_p
                  add          t4, s10, a1
                  nop
sub_3_stack_p:    addi         a3, a3, -24
                  sd           s2, 8(a3)
                  slti         s0, s8, 2009
                  remu         t0, s9, a4
                  la           sp, region_1+1203 #start riscv_load_store_rand_instr_stream_0
                  lb           t4, -40(sp)
                  lh           s4, 227(sp)
                  divu         s6, s2, t6
                  lbu          zero, 234(sp)
                  addi         a2, s3, -207
                  remuw        s0, s7, t2
                  sraw         s6, s10, a1
                  slliw        s1, tp, 11
                  sb           s10, -221(sp)
                  lb           a5, -184(sp)
                  sb           a6, -100(sp)
                  addw         t1, s6, a5
                  sw           a0, 125(sp)
                  sraw         t0, ra, t4
                  sd           ra, -19(sp)
                  xor          tp, s7, a4
                  sb           s11, -168(sp)
                  auipc        a7, 977765
                  srl          s3, s10, t0
                  addi         a1, a2, -1617
                  divu         t5, t3, t6
                  nop
                  mul          t1, a5, s8
                  sh           s6, 219(sp)
                  lbu          s6, 124(sp)
                  divw         s5, t1, a4
                  lb           ra, 100(sp)
                  sb           sp, 222(sp)
                  srliw        s6, a5, 13
                  rem          s6, s9, ra
                  lbu          t1, 71(sp)
                  srliw        a0, s0, 30
                  slliw        t6, s11, 20
                  lbu          t1, 68(sp)
                  srliw        s0, zero, 17
                  lh           a6, -159(sp) #end riscv_load_store_rand_instr_stream_0
                  la           t5, region_1+430 #start riscv_load_store_rand_instr_stream_1
                  mulhu        a4, t5, a5
                  mulh         s6, t5, s10
                  mulh         s6, a5, s6
                  sltiu        t0, s7, -516
                  slt          a5, s1, t0
                  lw           a0, 214(t5)
                  divw         zero, t5, t5
                  mulw         s0, ra, a1
                  andi         a0, t5, 969
                  slli         a5, s0, 2
                  slliw        s10, t2, 24
                  divu         t0, s5, a7
                  lhu          t1, -186(t5)
                  sb           s3, 28(t5)
                  lb           a6, 197(t5)
                  slliw        t6, a2, 17
                  sllw         s7, t3, s0
                  subw         sp, sp, a7
                  sll          t6, a4, s4
                  lh           s1, 174(t5)
                  srli         sp, s0, 43
                  lb           a5, -231(t5)
                  lb           sp, -251(t5)
                  sltiu        gp, a6, -931
                  ori          a0, ra, 278
                  lb           s3, -101(t5)
                  sltu         t4, t6, ra
                  sw           s7, 26(t5)
                  xor          s4, gp, t5
                  mulhsu       s3, tp, a0
                  sb           t4, 192(t5)
                  lhu          zero, 192(t5)
                  add          gp, s10, t3
                  ori          a1, zero, 119
                  lbu          a6, 120(t5) #end riscv_load_store_rand_instr_stream_1
                  la           gp, region_1+962 #start load_store_instr_stream_3
                  la           a1, region_1+592 #start load_store_instr_stream_0
                  sb           t1, 241(gp)
                  sw           s5, 130(gp)
                  la           s7, region_1+366 #start load_store_instr_stream_1
                  lb           t1, 391(a1)
                  la           s5, region_1+1985 #start load_store_instr_stream_2
                  lbu          t1, 90(gp)
                  sw           a4, 234(s7)
                  lb           s4, 10(s5)
                  sb           s7, -99(s7)
                  lbu          a7, -12(s5)
                  lbu          a6, 365(a1)
                  sb           s9, 6(s5)
                  lhu          a5, 66(s7)
                  sb           zero, -37(gp)
                  sh           t1, 1322(a1)
                  lb           a7, -2(s5)
                  lb           t0, 217(s7)
                  lbu          a2, -194(gp)
                  lh           s4, -11(s5)
                  lbu          a5, -171(s7)
                  lbu          tp, 8(s5)
                  lb           s6, 995(a1)
                  lb           s8, -569(a1)
                  lb           s4, 147(s7)
                  sb           s2, -177(gp)
                  lbu          t6, -3(s5)
                  lh           t4, 126(gp)
                  lbu          t4, -10(s5)
                  lb           s8, 246(s7) #end load_store_instr_stream_1
                  lbu          a2, 234(gp)
                  lb           a6, 27(gp) #end load_store_instr_stream_3
                  lbu          t1, 6(s5) #end load_store_instr_stream_2
                  sh           s3, 1304(a1) #end load_store_instr_stream_0
                  la           sp, region_0+811 #start riscv_load_store_rand_instr_stream_3
                  remu         t2, a6, s0
                  nop
                  sraiw        t1, s8, 22
                  nop
                  auipc        s5, 330617
                  mulhsu       a2, a6, a6
                  addiw        s11, s11, 1020
                  lb           a4, 9(sp)
                  sb           s4, -16(sp)
                  lbu          s0, 15(sp)
                  and          tp, a0, t0
                  lb           s10, 11(sp)
                  sll          t0, s6, s2
                  lh           s11, 9(sp)
                  lh           s4, 1(sp)
                  rem          t6, t0, s0
                  sb           a7, -5(sp)
                  lui          s8, 1044804
                  sraw         t0, gp, a6
                  mulhu        tp, t2, a5
                  auipc        a6, 866505
                  addw         tp, a7, t4
                  and          t5, a2, s10
                  slt          a5, s0, a1
                  andi         zero, s2, 916
                  sllw         gp, a4, s9
                  sltiu        s10, t3, -1501
                  lb           a7, 0(sp)
                  srl          s3, t2, s8
                  lh           t5, 11(sp)
                  divw         gp, ra, zero
                  mulh         t5, s3, tp
                  nop
                  div          t5, ra, s5
                  ori          s0, a5, 638
                  sb           a5, 16(sp)
                  sh           s6, -11(sp)
                  add          a5, s3, t2
                  lw           a2, -7(sp)
                  srai         s3, a5, 5
                  sb           s0, 6(sp) #end riscv_load_store_rand_instr_stream_3
                  la           sp, region_1+282 #start riscv_load_store_hazard_instr_stream_7
                  sb           s4, -11(sp)
                  lbu          ra, -11(sp)
                  slliw        zero, a2, 25
                  lbu          s1, 0(sp)
                  lb           a5, 0(sp)
                  sraw         s8, t5, s6
                  sw           a1, -6(sp)
                  srliw        s4, s4, 29
                  slti         s4, s4, -1386
                  lhu          s5, -6(sp)
                  slt          s7, sp, t5
                  sb           a4, -15(sp)
                  sh           s10, 6(sp)
                  srliw        a4, a0, 6
                  lbu          s10, 13(sp)
                  sb           s9, 9(sp) #end riscv_load_store_hazard_instr_stream_7
                  la           a1, region_0+1875 #start riscv_load_store_rand_instr_stream_11
                  lbu          sp, -122(a1)
                  lbu          sp, -90(a1)
                  lb           t4, 56(a1)
                  mulh         s5, t1, s6
                  lbu          sp, -76(a1)
                  sb           s3, 65(a1)
                  addw         a0, a6, sp
                  sll          s2, s11, s4
                  srlw         t6, s5, s4
                  mul          tp, s11, s11
                  lb           a6, 81(a1)
                  mulhu        tp, t3, s6
                  srli         sp, a7, 47
                  lh           t0, 39(a1)
                  divu         t0, sp, s9
                  sll          a7, tp, sp
                  sb           gp, -122(a1)
                  srl          a2, t4, t3
                  sw           s3, 37(a1)
                  sraiw        s5, a0, 21
                  sh           zero, -83(a1)
                  sb           t2, -14(a1)
                  sltu         s2, s5, a3
                  lbu          a0, -62(a1)
                  lbu          tp, 68(a1)
                  sb           a2, -123(a1)
                  and          gp, s4, a4
                  sb           s1, -14(a1)
                  sllw         s7, s2, a4
                  slliw        s3, s3, 16
                  lb           s10, -90(a1) #end riscv_load_store_rand_instr_stream_11
                  la           sp, region_1+402 #start riscv_load_store_hazard_instr_stream_11
                  lbu          a7, 600(sp)
                  sb           a3, -319(sp)
                  lb           s10, -319(sp)
                  sb           a7, -319(sp)
                  subw         t2, a4, s0
                  sb           a5, -319(sp)
                  lb           s11, -319(sp)
                  sb           s8, -319(sp)
                  sb           s1, -319(sp)
                  lb           a1, -319(sp)
                  lbu          a7, 597(sp)
                  sb           a2, 597(sp)
                  lb           t1, 597(sp)
                  lbu          s11, 597(sp)
                  lbu          t5, 597(sp)
                  lb           a1, 597(sp)
                  lbu          zero, 597(sp)
                  lbu          s10, 838(sp) #end riscv_load_store_hazard_instr_stream_11
                  la           tp, region_0+185 #start riscv_load_store_hazard_instr_stream_2
                  lb           a5, 25(tp)
                  srliw        s0, t0, 8
                  sb           tp, 25(tp)
                  remuw        s2, t4, a6
                  lbu          t5, 25(tp)
                  sh           s11, 25(tp)
                  lb           gp, 25(tp)
                  andi         t5, s7, 877
                  lbu          a0, 25(tp)
                  sh           a5, 25(tp)
                  sb           s4, -39(tp)
                  lhu          sp, -39(tp)
                  andi         s8, s2, 811
                  sb           a0, -39(tp)
                  srliw        ra, a2, 12
                  sh           a6, -39(tp)
                  lh           s0, -39(tp)
                  lhu          sp, -39(tp)
                  add          s4, tp, a5
                  sh           s0, -39(tp)
                  lh           t6, -39(tp)
                  lh           zero, -39(tp)
                  sb           tp, -39(tp)
                  divuw        s11, gp, zero
                  sb           sp, -39(tp)
                  lh           t5, -39(tp) #end riscv_load_store_hazard_instr_stream_2
                  la           a2, region_0+1591 #start riscv_load_store_rand_instr_stream_7
                  sub          a4, s7, s8
                  sh           a0, 9(a2)
                  slli         s5, tp, 50
                  lbu          tp, 10(a2)
                  lb           a1, 13(a2)
                  and          s6, a5, a7
                  sb           s10, -8(a2)
                  lh           a4, -5(a2)
                  lh           gp, -3(a2)
                  or           s1, s2, s10
                  lhu          ra, -9(a2)
                  lb           s2, -13(a2)
                  sraw         s1, a0, s4
                  sltu         zero, t1, s2
                  sltiu        s2, a7, 1213
                  sllw         s7, a2, s0
                  sb           s7, 1(a2)
                  addw         t0, a2, s8
                  addiw        s4, s6, 496
                  lui          a6, 745153
                  sll          t6, t3, s4
                  addi         sp, s10, 1191
                  mulhsu       a6, s0, gp
                  slli         s3, t6, 12
                  sw           s9, -3(a2)
                  lb           s0, -5(a2)
                  addw         a4, s7, s1
                  remuw        a5, t5, s11
                  sll          s8, a7, a7
                  lb           s6, -16(a2)
                  lbu          s3, -12(a2)
                  lh           t6, -5(a2)
                  sb           ra, 8(a2)
                  subw         gp, a5, ra
                  sraw         s1, t6, a3
                  sd           s8, -7(a2)
                  lb           t4, 3(a2)
                  sll          s8, s10, sp
                  mulhu        zero, s0, t5
                  lbu          zero, 2(a2)
                  lb           tp, -4(a2)
                  mul          a6, a0, s2
                  sltiu        t0, s1, 1634
                  nop
                  slli         t2, t0, 45
                  sllw         t0, gp, s10
                  divu         s8, t1, a6
                  lwu          s4, -15(a2)
                  lwu          t0, 1(a2)
                  sb           s11, 6(a2)
                  mulw         gp, t2, a2
                  sb           a5, 4(a2) #end riscv_load_store_rand_instr_stream_7
                  la           t4, region_0+1157 #start load_store_instr_stream_2
                  lw           a1, 143(t4)
                  la           t0, region_0+154 #start load_store_instr_stream_1
                  la           a4, region_0+1390 #start load_store_instr_stream_3
                  la           s11, region_0+1256 #start load_store_instr_stream_0
                  sb           s3, 209(t0)
                  lbu          s3, 720(t4)
                  lhu          ra, -537(t4)
                  sb           ra, 21(a4)
                  lhu          tp, 134(a4)
                  sh           s4, 128(a4)
                  lwu          s5, -232(s11)
                  lw           sp, -48(s11)
                  lhu          zero, 152(a4)
                  lbu          t2, -78(s11)
                  lb           t5, -196(t4)
                  lb           s7, 211(t0)
                  lhu          s0, -791(t4)
                  lhu          a7, -78(s11)
                  lbu          t5, 243(t0)
                  lbu          t1, 1(t0)
                  sb           t0, 41(t0)
                  sh           t0, -218(s11)
                  sb           a7, -151(a4)
                  lb           s10, 3(t0)
                  lbu          gp, -207(s11)
                  ld           t6, 32(s11)
                  lb           ra, -143(s11)
                  sd           t0, 26(a4) #end load_store_instr_stream_3
                  lb           t5, -388(t4) #end load_store_instr_stream_2
                  sb           a5, -10(t0) #end load_store_instr_stream_1
                  sh           s7, 202(s11) #end load_store_instr_stream_0
                  la           s8, region_1+627 #start riscv_load_store_hazard_instr_stream_4
                  lbu          s0, 54(s8)
                  lb           t1, 54(s8)
                  lui          t1, 125741
                  lb           s4, 54(s8)
                  sb           s1, 54(s8)
                  sb           s6, 54(s8)
                  rem          a4, a4, a4
                  subw         a1, s3, s5
                  lb           a6, 54(s8)
                  sb           s3, 54(s8)
                  lbu          t4, 54(s8)
                  lb           s11, 54(s8)
                  lbu          t6, 54(s8)
                  lb           a6, 54(s8)
                  lbu          s7, 54(s8)
                  sb           zero, 54(s8)
                  lb           s6, 54(s8)
                  and          t6, s5, a4
                  lb           s4, 54(s8)
                  andi         a7, a1, -796
                  lb           t5, 54(s8)
                  sb           s4, 54(s8) #end riscv_load_store_hazard_instr_stream_4
                  la           sp, region_0+676 #start riscv_load_store_hazard_instr_stream_1
                  lb           s2, -11(sp)
                  lbu          s1, -11(sp)
                  lbu          s10, 3(sp)
                  addi         a1, sp, 407
                  sb           t0, 3(sp)
                  sb           s4, 3(sp)
                  sb           s8, 3(sp)
                  lb           t0, 3(sp)
                  lbu          a1, 3(sp)
                  lbu          a4, 3(sp)
                  lbu          a1, 3(sp)
                  lb           s8, 3(sp)
                  lbu          a4, 3(sp)
                  lb           ra, 3(sp)
                  sb           a3, 3(sp)
                  lb           s5, 3(sp)
                  addw         t0, tp, s10
                  xor          a7, s3, s6
                  sb           s11, 3(sp)
                  lb           a4, 3(sp)
                  slti         t4, t6, -1227
                  remu         a0, a1, t6
                  sb           t0, 3(sp) #end riscv_load_store_hazard_instr_stream_1
                  la           s8, region_1+1249 #start riscv_load_store_hazard_instr_stream_9
                  lb           s4, -42(s8)
                  sb           s4, -42(s8)
                  lbu          a5, -42(s8)
                  lb           t0, -59(s8)
                  lbu          t2, -59(s8)
                  lb           a4, -59(s8)
                  lw           s1, 15(s8)
                  lb           t6, 8(s8)
                  lbu          t0, -33(s8)
                  mul          t1, zero, s4
                  ld           a4, -33(s8)
                  addi         ra, a2, -273
                  sb           t1, 20(s8)
                  lwu          s6, 23(s8)
                  lbu          gp, 12(s8)
                  lbu          s4, 12(s8) #end riscv_load_store_hazard_instr_stream_9
                  la           sp, region_0+1048 #start riscv_load_store_rand_instr_stream_2
                  lhu          t4, 26(sp)
                  or           a0, a3, a7
                  divu         t4, a0, gp
                  lbu          a6, -37(sp)
                  sub          a6, s6, t2
                  sb           a4, -43(sp)
                  xor          a6, s5, s4
                  srliw        s6, t5, 18
                  sh           s0, -18(sp)
                  subw         tp, s0, t2
                  sb           s8, 56(sp)
                  mulh         zero, a5, t3
                  sb           t1, 4(sp)
                  sh           a4, -2(sp)
                  ori          a7, s1, -1844
                  lb           s8, 21(sp)
                  ld           t6, 0(sp)
                  and          gp, a1, s10
                  lhu          a7, 14(sp)
                  divuw        s2, s8, s4
                  lhu          a1, -30(sp)
                  lh           a7, -26(sp)
                  lb           s6, 51(sp) #end riscv_load_store_rand_instr_stream_2
                  la           sp, region_1+1140 #start riscv_load_store_rand_instr_stream_8
                  lb           a6, 245(sp)
                  sraw         t5, t4, s8
                  remu         t0, t4, s7
                  srlw         s11, a5, a5
                  lb           t4, 507(sp)
                  lbu          t6, -907(sp)
                  sll          s4, a1, t0
                  lb           a4, -770(sp)
                  lui          a7, 1007817
                  lw           s8, 452(sp)
                  srlw         s0, tp, tp
                  lb           a2, -1088(sp)
                  divuw        s0, t3, t2
                  divuw        tp, s5, s4
                  sllw         a1, t5, t2
                  srlw         s4, s0, t1
                  subw         a5, a2, t1
                  sraiw        s1, s6, 15
                  lb           s8, -843(sp)
                  div          s10, a3, t3
                  andi         a1, s10, -1534
                  lb           s6, 463(sp)
                  addi         t0, s7, -209
                  sraw         t2, sp, s8
                  lbu          s5, 486(sp)
                  lbu          a7, -1053(sp)
                  mulh         a4, a3, a3
                  lhu          t4, 190(sp)
                  lhu          s1, -428(sp)
                  srai         s10, a0, 22
                  srliw        zero, t0, 23
                  mulh         t2, s8, ra
                  srl          s6, a1, s2
                  slt          s8, a5, a3
                  divuw        a6, tp, t3
                  lw           s8, 480(sp)
                  sb           t6, 749(sp) #end riscv_load_store_rand_instr_stream_8
                  la           a0, region_0+1506 #start riscv_load_store_rand_instr_stream_10
                  sb           s5, 123(a0)
                  mulhsu       s6, t0, s1
                  lh           t0, 68(a0)
                  lb           s5, -9(a0)
                  lh           s10, -156(a0)
                  lb           s3, -44(a0)
                  lbu          a1, -11(a0)
                  and          tp, a4, zero
                  remuw        s11, t4, ra
                  divu         a1, s6, s5
                  sb           t3, 41(a0)
                  lb           s8, -49(a0)
                  divuw        ra, t2, t5
                  srlw         s11, s2, tp
                  lb           a4, -87(a0)
                  sw           s6, 6(a0)
                  lhu          s10, -36(a0)
                  lb           tp, 60(a0)
                  sltu         s2, a0, s11
                  lb           tp, -187(a0)
                  subw         zero, a1, t3
                  lbu          t1, -233(a0)
                  srli         t1, s3, 61
                  srai         tp, ra, 23
                  divu         s4, s5, t2
                  lb           s2, 220(a0)
                  lbu          s2, 9(a0)
                  lbu          t6, 35(a0)
                  addiw        s10, s5, -1641
                  lhu          s0, 144(a0)
                  sub          s6, a0, a2
                  lb           s5, 36(a0) #end riscv_load_store_rand_instr_stream_10
                  la           sp, region_0+323 #start riscv_load_store_rand_instr_stream_4
                  slliw        zero, s7, 26
                  sd           s6, 125(sp)
                  divw         tp, s5, t3
                  lhu          t2, 135(sp)
                  lb           t0, -228(sp)
                  lhu          zero, 231(sp)
                  mulhu        s3, a6, t1
                  sw           s0, 201(sp)
                  addw         gp, s8, s0
                  sb           s10, 194(sp)
                  remu         ra, a0, t3
                  sub          s2, t5, s4
                  sb           s2, -41(sp)
                  mul          a0, a1, s6
                  lh           a6, -225(sp)
                  sh           a3, -201(sp)
                  sb           s5, -186(sp)
                  sw           s10, -7(sp)
                  lbu          s7, -121(sp)
                  sltu         s11, a0, s3
                  lb           s3, 109(sp)
                  lbu          s5, -250(sp)
                  srl          s5, t6, a5
                  lbu          ra, -53(sp)
                  lbu          gp, 42(sp)
                  mulhsu       s1, ra, s11
                  sb           s9, 110(sp)
                  lh           s4, -55(sp)
                  lh           s2, 255(sp)
                  sb           t6, -176(sp)
                  addw         s5, a5, s1
                  mulw         s0, tp, s3
                  lb           s1, -199(sp)
                  sb           a2, -223(sp)
                  lbu          ra, -79(sp)
                  lbu          t1, 132(sp)
                  lbu          s7, -223(sp)
                  xor          s0, a2, sp
                  lbu          s11, 174(sp)
                  sh           a3, -97(sp) #end riscv_load_store_rand_instr_stream_4
                  la           sp, region_1+1861 #start riscv_load_store_hazard_instr_stream_0
                  lb           zero, -872(sp)
                  lb           s8, -872(sp)
                  sb           s5, -872(sp)
                  lh           s5, -1271(sp)
                  sb           s6, 36(sp)
                  divuw        t1, a1, s8
                  lbu          t6, 36(sp)
                  sb           t0, -1244(sp)
                  div          s5, s5, s9
                  lh           a5, -469(sp)
                  lb           a6, -1729(sp)
                  lb           s8, -1729(sp)
                  sraw         s7, s8, s1
                  lbu          s7, -1729(sp)
                  sltiu        tp, sp, -1018
                  lb           tp, -1729(sp)
                  sw           t3, -1729(sp)
                  sh           s10, -1729(sp) #end riscv_load_store_hazard_instr_stream_0
                  la           a1, region_1+1273 #start riscv_load_store_rand_instr_stream_13
                  lb           a7, 12(a1)
                  lwu          t2, 7(a1)
                  sb           s6, 10(a1)
                  srli         s7, s8, 57
                  srai         s8, t1, 6
                  sh           s11, 15(a1)
                  lbu          a6, -15(a1)
                  slt          a0, t0, t5
                  addi         a5, s7, -1489
                  auipc        s8, 882023
                  sub          s5, a5, a1
                  ori          s1, t0, 267
                  sraiw        zero, a2, 7
                  lh           a6, -1(a1)
                  remw         s7, t5, a3
                  sb           t2, -15(a1)
                  lb           s7, -4(a1)
                  sb           s6, -16(a1)
                  sll          s10, t1, a3
                  and          s5, a3, tp
                  sb           t0, -16(a1)
                  div          a0, t5, a4
                  sltu         a5, zero, s11
                  subw         s4, a6, a4
                  lui          s3, 1016609
                  lbu          a7, 4(a1)
                  lh           t5, 11(a1)
                  slti         t6, s3, -882
                  lbu          s10, -11(a1)
                  andi         t5, s9, -1519
                  lbu          t6, -13(a1)
                  or           a5, t3, s0
                  lhu          s10, 11(a1)
                  mulh         s1, s5, t0
                  mulhu        s8, s10, a0
                  srliw        a7, a0, 11
                  lui          s6, 1045182
                  lhu          gp, 7(a1)
                  mulh         s2, s10, zero
                  sraiw        sp, s4, 10
                  sb           a7, 3(a1)
                  addi         gp, a6, -950
                  sw           s0, 11(a1)
                  lbu          s1, 14(a1)
                  sltu         s0, s5, s10
                  lbu          t5, 4(a1)
                  lb           t4, 6(a1) #end riscv_load_store_rand_instr_stream_13
                  la           t1, region_1+1091 #start riscv_load_store_hazard_instr_stream_6
                  sb           s0, -986(t1)
                  lbu          t0, -986(t1)
                  lb           sp, -342(t1)
                  sb           a7, -541(t1)
                  lh           a2, -595(t1)
                  sd           t5, -723(t1)
                  or           t5, tp, s2
                  lw           s1, -723(t1)
                  sll          s4, a4, a7
                  sb           a6, -136(t1)
                  mulh         s2, s10, s2
                  lbu          s8, 250(t1)
                  lb           s0, 250(t1)
                  remuw        s2, zero, ra
                  sb           a5, 272(t1)
                  lw           a2, 677(t1)
                  lbu          a4, -422(t1)
                  sb           a7, -749(t1)
                  sh           s10, 903(t1)
                  lb           s6, 903(t1) #end riscv_load_store_hazard_instr_stream_6
                  la           sp, region_1+541 #start riscv_load_store_rand_instr_stream_9
                  lbu          s11, 8(sp)
                  slt          a6, ra, t5
                  slt          a4, t4, t0
                  andi         a2, s9, -989
                  sb           t1, 16(sp)
                  lw           s0, 15(sp)
                  mulh         s1, s11, t0
                  sb           a2, -8(sp)
                  lbu          a4, 8(sp)
                  lbu          t2, -5(sp)
                  remu         t4, a0, a0
                  lbu          a6, 9(sp)
                  divuw        zero, zero, t5
                  lb           a7, -7(sp)
                  ori          gp, t6, 1316
                  lui          s1, 1031270
                  lb           zero, 8(sp)
                  addw         s6, s6, s9
                  auipc        s10, 1043499
                  lhu          s4, 1(sp)
                  lhu          a1, 9(sp)
                  lbu          s11, -11(sp)
                  sub          a0, t0, a3
                  lb           a0, -3(sp)
                  sub          s6, t0, s11
                  lbu          s3, -2(sp)
                  addw         t6, s10, s0
                  mul          s6, a6, s4
                  mulw         s10, s9, ra
                  lhu          t0, -13(sp)
                  lb           t4, 0(sp)
                  remuw        s11, sp, a2
                  lbu          ra, 9(sp)
                  divu         a7, sp, t1
                  mul          t0, tp, a5
                  slti         s6, t6, -1798
                  lhu          ra, -9(sp)
                  lbu          s5, -11(sp)
                  lh           t4, -11(sp)
                  remw         zero, a6, s6
                  lbu          a0, -2(sp)
                  slti         s2, a5, 131
                  lw           s10, 7(sp) #end riscv_load_store_rand_instr_stream_9
                  la           a4, region_1+996 #start load_store_instr_stream_2
                  la           s4, region_1+412 #start load_store_instr_stream_1
                  sb           ra, -5(a4)
                  lhu          a2, -60(s4)
                  lbu          s3, 632(a4)
                  sd           s8, -12(s4)
                  lb           s3, -893(a4)
                  la           t6, region_1+1487 #start load_store_instr_stream_0
                  sb           s10, -621(a4)
                  lbu          s8, -54(s4)
                  lh           s3, -213(t6)
                  lbu          s11, -57(s4)
                  lb           tp, -137(t6)
                  sb           a3, -162(t6)
                  lbu          t4, -573(a4)
                  sb           sp, -3(s4) #end load_store_instr_stream_1
                  sw           t1, 1(t6)
                  lb           sp, 55(a4) #end load_store_instr_stream_2
                  lbu          s11, 80(t6)
                  sb           s0, 170(t6) #end load_store_instr_stream_0
                  la           gp, region_1+1348 #start load_store_instr_stream_0
                  la           t5, region_1+771 #start load_store_instr_stream_1
                  la           t6, region_1+1599 #start load_store_instr_stream_3
                  sb           s8, 0(t5)
                  la           a2, region_1+479 #start load_store_instr_stream_2
                  sb           a7, 51(gp)
                  lb           t2, 41(gp)
                  sb           s11, -10(t5)
                  sb           s3, 4(t5)
                  lb           a7, 7(t5)
                  lb           zero, -216(a2)
                  lb           a5, -56(gp)
                  lb           t0, -355(t6)
                  sb           a5, -2(t5)
                  lb           t4, -201(a2)
                  sh           s4, 42(gp)
                  lb           a0, 14(t5)
                  lbu          sp, 84(a2)
                  lw           s3, 1(t5)
                  sb           a2, -1554(t6)
                  sh           ra, 83(t6)
                  lb           ra, 160(a2)
                  lbu          s2, -826(t6)
                  lbu          t1, -50(a2)
                  lh           t4, -577(t6) #end load_store_instr_stream_3
                  lb           s1, -39(gp)
                  sb           s2, 86(a2)
                  lw           s11, -167(a2)
                  lb           s7, 0(t5)
                  lb           a5, 125(a2) #end load_store_instr_stream_2
                  sw           s0, 9(t5) #end load_store_instr_stream_1
                  lwu          sp, -52(gp) #end load_store_instr_stream_0
                  la           t4, region_0+1248 #start riscv_load_store_rand_instr_stream_5
                  lbu          s4, -565(t4)
                  srlw         s10, s3, ra
                  mulhsu       tp, t0, a1
                  lb           a7, -125(t4)
                  mulh         a4, a0, s5
                  xori         t6, a2, -1987
                  and          s10, a3, sp
                  subw         s6, t5, s4
                  sltu         s4, s0, s0
                  rem          a5, s9, t6
                  sub          s3, t3, t6
                  auipc        t5, 507791
                  lh           t1, -826(t4)
                  sh           a5, -252(t4)
                  srai         s2, t6, 0
                  remw         t1, a0, t2
                  lh           ra, -354(t4)
                  sltu         s2, t3, a3
                  xor          s3, s0, s2
                  slti         ra, s2, -520
                  sltiu        s2, s0, 983
                  mulw         s8, s7, t1
                  sllw         sp, a5, tp
                  lb           s5, -523(t4)
                  sw           t4, -1088(t4)
                  andi         ra, t3, -298
                  srliw        a1, gp, 10
                  div          t1, s9, s3
                  lhu          a5, 64(t4)
                  mulw         a6, t1, ra
                  mul          t6, s10, t3
                  lh           s6, -742(t4)
                  sraiw        tp, a4, 22
                  sb           sp, -748(t4)
                  sllw         s11, a5, s9
                  auipc        t0, 1011955
                  lh           s10, -1246(t4) #end riscv_load_store_rand_instr_stream_5
                  la           a5, region_1+811 #start riscv_load_store_hazard_instr_stream_5
                  sw           zero, 793(a5)
                  lbu          s7, 793(a5)
                  sw           gp, 793(a5)
                  lbu          t1, 793(a5)
                  addw         s7, s6, a1
                  lhu          s7, 793(a5)
                  sb           s9, 793(a5)
                  andi         a0, t1, 505
                  lb           tp, 1116(a5)
                  lbu          s8, 1116(a5)
                  lb           t6, 1116(a5)
                  rem          a0, ra, a5
                  slliw        s6, a2, 31
                  add          s4, a0, a0
                  lbu          a0, 1116(a5)
                  lbu          s11, -100(a5)
                  lbu          t4, -100(a5)
                  sub          s0, t6, a6
                  lb           a2, -100(a5)
                  ori          a4, s6, -1720
                  sb           s8, -100(a5)
                  lb           a7, 568(a5) #end riscv_load_store_hazard_instr_stream_5
                  la           t2, region_1+1140 #start load_store_instr_stream_1
                  lbu          s0, -9(t2)
                  la           a0, region_1+1962 #start load_store_instr_stream_0
                  sb           a1, -25(t2)
                  lhu          t4, -46(t2)
                  sb           s2, -57(a0)
                  lb           s8, -57(t2)
                  lhu          t4, -54(t2)
                  lbu          ra, -35(a0)
                  lb           t1, -50(t2)
                  sw           s2, -50(a0)
                  lbu          a1, 43(t2)
                  lb           gp, 21(a0)
                  lb           a2, -29(a0)
                  sh           s6, -56(t2)
                  lbu          t1, -55(a0)
                  sb           s2, 15(a0)
                  sb           ra, 49(t2)
                  sh           zero, 0(a0)
                  lbu          s5, -41(a0)
                  lb           tp, 37(t2) #end load_store_instr_stream_1
                  lhu          a6, -48(a0) #end load_store_instr_stream_0
                  la           s10, region_0+539 #start load_store_instr_stream_0
                  la           t6, region_0+1612 #start load_store_instr_stream_1
                  sw           t4, 5(s10)
                  la           a6, region_0+1781 #start load_store_instr_stream_2
                  ld           s3, 75(a6)
                  sb           zero, 20(a6)
                  lbu          a7, 212(t6)
                  lhu          gp, -99(a6)
                  lh           s4, 108(t6)
                  lb           s2, 29(a6)
                  lb           a2, -12(s10)
                  lbu          t4, 218(t6)
                  lbu          s0, 0(s10)
                  lbu          t4, 61(t6)
                  lbu          a2, -24(a6)
                  lh           zero, -56(t6)
                  lh           a5, -97(a6)
                  sw           s8, 116(t6)
                  lbu          a7, -17(t6)
                  lb           ra, -219(t6)
                  lh           s5, -79(a6)
                  lb           zero, 148(a6)
                  sb           s5, 3(s10)
                  sb           ra, 188(a6)
                  lbu          t1, -255(a6) #end load_store_instr_stream_2
                  lh           s11, 248(t6)
                  lb           t1, -167(t6) #end load_store_instr_stream_1
                  lhu          t0, 7(s10) #end load_store_instr_stream_0
                  la           s6, region_1+563 #start load_store_instr_stream_1
                  lh           tp, -19(s6)
                  la           ra, region_1+1707 #start load_store_instr_stream_0
                  sb           gp, 12(s6)
                  lb           a4, -34(s6)
                  lbu          s3, 43(ra)
                  sb           gp, -27(s6)
                  lbu          tp, -48(s6)
                  sb           s6, 146(ra)
                  lbu          zero, -31(s6)
                  lbu          s7, -48(s6)
                  lhu          sp, 3(s6)
                  sh           s9, 193(ra)
                  lb           s8, -151(ra)
                  lb           t4, -196(ra)
                  lb           s7, -36(s6)
                  lb           a1, -16(ra)
                  lbu          zero, -42(s6) #end load_store_instr_stream_1
                  sb           a1, 112(ra)
                  lw           a1, -219(ra) #end load_store_instr_stream_0
                  la           a7, region_1+1171 #start riscv_load_store_rand_instr_stream_6
                  divw         t5, t5, a2
                  lw           a6, 9(a7)
                  lbu          a2, -6(a7)
                  sb           a5, -13(a7)
                  lbu          s7, 14(a7)
                  sb           tp, -5(a7)
                  lb           s11, 8(a7)
                  sraiw        tp, a5, 23
                  sllw         s10, a5, gp
                  lb           s5, -7(a7)
                  lb           a6, 10(a7)
                  subw         s0, t5, a2
                  xor          t6, t4, s0
                  sb           sp, -16(a7)
                  auipc        t6, 520480
                  sb           t3, 10(a7)
                  sra          gp, ra, ra
                  lb           t6, -4(a7)
                  srliw        t1, s4, 31
                  ori          s0, s2, 1490
                  addi         s5, s2, 651
                  lbu          zero, 16(a7)
                  sb           sp, -6(a7)
                  lwu          s4, -11(a7)
                  div          tp, s1, tp
                  lb           s1, -11(a7)
                  mulhsu       a2, a1, t6
                  sb           t3, 0(a7)
                  mulhu        s8, a5, a7
                  add          sp, s10, s8
                  sb           s0, 15(a7)
                  lhu          a5, 1(a7)
                  lbu          sp, 6(a7) #end riscv_load_store_rand_instr_stream_6
                  la           ra, region_0+1442 #start riscv_load_store_hazard_instr_stream_13
                  rem          a6, a7, a2
                  lb           a7, -36(ra)
                  srliw        t0, s0, 7
                  sllw         a5, s2, s3
                  lb           tp, -36(ra)
                  sb           s11, 14(ra)
                  sb           s9, 14(ra)
                  lh           s8, 14(ra)
                  lhu          s1, 14(ra)
                  remuw        s7, ra, gp
                  lb           t2, 14(ra)
                  lb           s11, 30(ra)
                  mul          a0, s10, a6
                  ld           s8, 30(ra)
                  sd           a0, 30(ra)
                  lwu          zero, 30(ra) #end riscv_load_store_hazard_instr_stream_13
                  la           sp, region_0+775 #start riscv_load_store_hazard_instr_stream_8
                  sb           s5, -14(sp)
                  lb           gp, -14(sp)
                  lbu          s4, -14(sp)
                  lbu          a5, 78(sp)
                  lbu          zero, 78(sp)
                  mulh         a1, s11, s8
                  divuw        s5, s6, a5
                  lbu          t6, 78(sp)
                  addiw        s11, t0, 387
                  lb           a6, 78(sp)
                  lhu          tp, 99(sp)
                  lhu          a6, -139(sp)
                  lb           tp, -139(sp)
                  lb           s8, -159(sp)
                  remuw        a4, s7, t2
                  lhu          t5, -159(sp)
                  lhu          s8, -159(sp)
                  lhu          t2, -159(sp)
                  sw           t3, -159(sp)
                  sd           zero, -159(sp)
                  sd           t5, -159(sp) #end riscv_load_store_hazard_instr_stream_8
                  bgeu         t2, t1, 19f
                  srlw         gp, zero, s6
                  mul          s0, ra, tp
                  and          a5, a3, s0
                  or           ra, tp, s10
                  rem          t0, s3, t2
                  sraw         s10, tp, t0
                  blt          a7, s10, 19f
                  bge          s10, a6, 16f
                  and          a0, t1, t2
                  sraiw        s0, a4, 31
                  mulhsu       t6, t6, gp
                  bne          s7, s7, 31f
                  srlw         s2, s1, sp
                  rem          a5, s11, a2
                  and          s10, a6, tp
16:               mulh         s5, t0, sp
                  blt          s5, t2, 34f
                  mulhsu       a7, a3, s10
19:               remuw        a7, t0, t0
                  remuw        a0, t3, ra
                  remuw        gp, s9, a1
                  rem          s1, sp, s10
                  sltu         s5, t2, t6
                  mulh         a4, s6, s11
                  nop
                  sra          t6, s10, t3
                  sraiw        t5, gp, 3
                  nop
                  srl          s0, a5, s7
                  mulhu        zero, sp, a4
31:               lui          a7, 769833
                  xor          ra, s9, a4
                  and          s3, a5, t3
34:               addw         a7, sp, zero
                  sllw         ra, t2, s5
                  xor          a6, s7, s9
                  bge          a6, zero, 50f
                  xori         t6, a3, 379
                  auipc        a2, 781548
                  rem          a4, sp, a0
                  srli         s7, gp, 45
                  nop
                  blt          s0, s11, 49f
                  div          a2, t4, s7
                  addw         s7, t4, a4
                  slli         a2, s7, 20
                  slli         sp, a1, 46
                  rem          s2, s9, s3
49:               srlw         s3, a7, s10
50:               mulhu        s2, t0, s9
                  divw         a4, tp, s6
                  mul          t1, s1, s2
                  mulh         zero, s1, t5
                  slliw        a1, s1, 9
                  sll          a5, a5, s10
                  srl          sp, s3, s2
                  sraiw        t6, t2, 17
                  nop
                  sltu         a6, s6, a0
                  srl          t0, s8, a7
                  mul          s11, a4, gp
                  sub          zero, t1, s11
                  addi         t5, a4, 586
                  add          a1, zero, s3
                  sllw         ra, a7, s7
                  xori         t6, a0, 954
                  add          s4, a1, a5
                  add          s5, t3, ra
                  divu         zero, a4, s5
                  mul          s5, gp, zero
                  xor          gp, gp, s0
                  sltu         s2, s4, tp
                  mulh         t0, s5, s9
                  srliw        a4, t2, 1
                  srai         s3, s7, 23
                  xori         s6, t3, 1664
                  blt          a6, s4, 87f
                  or           s10, a0, s11
                  lui          a5, 892463
                  slti         s3, a2, -1184
                  auipc        t6, 1046760
                  nop
                  bltu         a6, s4, 89f
                  sub          a0, s9, t1
                  divu         t1, a6, a4
                  or           s8, t2, s4
87:               mulhu        t0, s4, t4
                  nop
89:               auipc        s8, 934110
                  subw         s3, s10, a2
                  sraw         s1, s6, s7
                  sra          s4, s10, t3
                  bge          t3, s3, 111f
                  slti         s2, a5, -1577
                  divw         a4, t6, t6
                  bge          zero, a1, 100f
                  divu         a2, a3, s4
                  sub          s1, a3, ra
                  bne          sp, s3, 103f
100:              rem          s3, t1, tp
                  bgeu         s3, a0, 117f
                  sraiw        a5, t1, 14
103:              sllw         a6, zero, a2
                  auipc        a0, 388259
                  lui          s10, 512204
                  sub          s4, ra, t3
                  sub          t6, sp, a0
                  beq          t3, a4, 121f
                  xori         t1, t0, 743
                  sltu         t0, s2, a5
111:              sra          s1, t4, t2
                  beq          s10, t5, 120f
                  add          s6, s2, s1
                  bltu         t3, t4, 117f
                  divu         t1, s4, t1
                  nop
117:              subw         sp, gp, a3
                  mul          t6, s9, t3
                  add          a5, s3, s11
120:              divu         a4, t3, a4
121:              ori          s1, s4, -1117
                  xori         s5, s1, -324
                  mulh         t6, t1, s0
                  srlw         a1, s0, s0
                  addiw        ra, t1, -814
                  divu         sp, a3, a4
                  slt          sp, t0, s0
                  srlw         s7, t3, s8
                  and          t4, a7, a6
                  xor          s0, a7, s9
                  mulh         gp, s2, a2
                  beq          t1, a3, 151f
                  bge          t4, t4, 140f
                  sra          s8, gp, s2
                  andi         s10, sp, -1053
                  and          ra, s8, gp
                  sub          t4, s2, a0
                  addiw        t2, s11, 476
                  andi         ra, a7, 932
140:              slli         s1, a4, 57
                  remu         a7, a1, t3
                  sltu         a6, t4, s8
                  slli         t5, t6, 39
                  divuw        s8, sp, a3
                  remuw        ra, gp, s7
                  or           zero, a6, s7
                  addw         ra, s1, s6
                  bgeu         a0, s10, 166f
                  mul          s10, s9, s7
                  slli         gp, a3, 61
151:              srl          t5, s2, a4
                  mul          a1, t4, t2
                  mulh         s2, tp, zero
                  ori          t2, t0, -1368
                  addw         t2, s9, t5
                  addi         sp, t5, -1655
                  lui          s10, 638027
                  xori         a4, t0, 1923
                  divuw        a4, a4, a1
                  rem          s1, zero, tp
                  srlw         gp, tp, sp
                  sraw         a1, t4, t0
                  nop
                  srlw         s11, zero, a5
                  sra          a5, t0, tp
166:              mulhsu       s7, a2, s10
                  sllw         gp, s11, s10
                  mulh         s5, s5, a2
                  beq          a1, s6, 185f
                  or           a0, t3, a6
                  addw         s6, s10, s7
                  mul          s7, t3, a1
                  mulh         t1, a5, a7
                  srlw         s0, t0, t5
                  remw         a0, s2, a1
                  sra          s11, s4, zero
                  bge          sp, zero, 178f
178:              srliw        a6, s0, 0
                  divu         s11, t1, gp
                  xor          s7, s7, s10
                  srl          s7, s0, t5
                  mulhsu       t6, s3, t0
                  divw         s6, s11, gp
                  divw         s2, a1, s9
185:              remuw        t0, a1, a7
                  sraw         a1, s5, a7
                  or           s0, s2, t5
                  xor          s3, s1, a3
                  beq          s0, s1, 203f
                  srl          a7, s0, s4
                  ori          s11, a4, -645
                  srai         sp, ra, 27
                  addiw        a5, t2, -1033
                  addiw        s2, t1, -1226
                  addiw        s6, zero, 1968
                  and          s5, s6, s4
                  srliw        s6, sp, 7
                  sltiu        a6, t5, 1412
                  srl          t4, s4, a2
                  remu         a6, tp, s8
                  sraw         a1, a2, a5
                  andi         t0, s2, 1212
203:              addiw        a2, tp, -1970
                  sraiw        a2, a7, 24
                  xor          t4, a7, zero
                  divu         s1, t6, s0
                  div          s4, t5, s9
                  srl          gp, s9, zero
                  divuw        a6, s11, t4
                  mulh         s0, s0, sp
                  srlw         t5, s8, a4
                  bge          ra, t0, 221f
                  mulhu        s10, t0, zero
                  divu         a6, s8, a7
                  sltu         s1, a3, s3
                  srai         s1, s1, 34
                  sltiu        t2, s8, 1613
                  sll          a4, s8, a7
                  bgeu         s2, t1, 228f
                  srai         tp, s3, 36
221:              divuw        ra, s0, a0
                  auipc        s3, 916367
                  srai         a6, a4, 55
                  srliw        s4, a6, 13
                  ori          s2, a0, 1417
                  divuw        s1, s5, a5
                  sra          ra, t5, s7
228:              divuw        a4, a1, gp
                  sub          t4, a1, t0
                  addiw        t2, s6, -389
                  andi         zero, s1, -1274
                  slti         t6, gp, -454
                  slli         t1, a2, 57
                  xori         a7, t4, 508
                  beq          s8, s1, 255f
                  sltiu        t6, s9, -233
                  bne          s0, a2, 240f
                  sraiw        s2, a5, 13
                  beq          t3, t1, 255f
240:              remu         a2, s5, s6
                  sub          s7, a1, a2
                  sub          s7, t5, s4
                  sra          a7, t1, a3
                  add          a2, a7, s4
                  sraiw        sp, s9, 14
                  sll          a4, s5, s9
                  addiw        s1, t2, 1278
                  addiw        s6, t4, 1345
                  mulw         s11, t2, t2
                  blt          s6, ra, 269f
                  mulhu        s11, s5, sp
                  blt          sp, s5, 270f
                  bgeu         s9, s2, 260f
                  bge          a7, t1, 272f
255:              and          s6, a1, ra
                  sltu         a6, s4, t0
                  or           gp, sp, s1
                  divw         s2, a3, t1
                  and          s2, a5, tp
260:              remu         s1, t4, s3
                  slti         a7, ra, 877
                  slt          t2, s0, a0
                  or           a6, a3, a0
                  addi         s5, t3, 1407
                  mulhsu       t5, a7, s8
                  sraw         a1, zero, a2
                  subw         s3, s6, tp
                  auipc        s8, 1046729
269:              or           s6, s4, s8
270:              mulhu        s1, a3, ra
                  mul          t4, a7, sp
272:              blt          s6, s0, 292f
                  slliw        s0, a0, 0
                  addi         s2, tp, 25
                  srai         a4, t2, 51
                  beq          gp, ra, 293f
                  xor          s3, tp, s2
                  subw         s10, tp, zero
                  bne          a2, s1, 285f
                  rem          s8, s6, a5
                  sraiw        s11, zero, 23
                  mul          gp, a2, s5
                  nop
                  slti         a6, s2, 563
285:              div          t1, s2, t3
                  srai         s4, a0, 37
                  mulhu        ra, a3, a4
                  srliw        a7, s8, 7
                  bltu         a5, a6, 302f
                  bne          s4, s9, 309f
                  mulw         t1, s6, a6
292:              andi         a5, t6, -1705
293:              mulhu        zero, a2, ra
                  remw         t2, ra, a0
                  mulw         gp, a5, a1
                  sltiu        a6, ra, 754
                  sll          a6, a7, gp
                  slli         t0, s4, 11
                  sraiw        a7, t3, 1
                  slti         t1, zero, -910
                  remu         t4, s7, s7
302:              add          t4, t5, s4
                  bne          t0, t0, 321f
                  bgeu         t4, t6, 323f
                  sllw         s11, a6, s9
                  srli         t6, s1, 25
                  xor          s10, a0, t3
                  sltiu        s0, a6, 892
309:              nop
                  andi         tp, t6, -1008
                  sllw         t6, t5, a1
                  bgeu         a0, s10, 328f
                  srli         gp, ra, 61
                  nop
                  mulh         a2, a1, t2
                  mulh         t1, t4, s10
                  slliw        s7, t4, 28
                  srl          s5, sp, ra
                  remu         t1, a5, s9
                  bgeu         t4, s1, 329f
321:              bne          s5, s9, 327f
                  slti         s2, t6, 976
323:              mulh         t2, gp, t3
                  sltiu        s7, t5, -586
                  mul          a6, s10, a7
                  div          t4, s6, a3
327:              mulh         a1, t5, s11
328:              slt          t4, s8, s8
329:              addi         a6, s1, 1831
                  srli         t1, t3, 56
                  mulw         ra, t6, zero
                  mul          s7, a4, s11
                  mulhu        t5, s7, s8
                  nop
                  ori          a4, t6, -13
                  add          t4, ra, s1
                  bltu         t3, t2, 345f
                  sllw         s7, a3, t6
                  lui          t2, 980250
                  srli         a7, s1, 18
                  divu         t4, t1, a4
                  divuw        s5, gp, t3
                  andi         t4, s0, -1451
                  addw         a6, s4, s10
345:              sltiu        t5, a7, 643
                  sra          s5, a0, t3
                  sub          sp, s11, sp
                  srlw         s10, t1, a6
                  bge          zero, s5, 359f
                  mul          a0, a4, a7
                  sub          s1, a3, t2
                  add          a2, s9, s1
                  srai         a7, s3, 20
                  srliw        s8, a4, 20
                  sraiw        zero, t0, 27
                  remw         tp, a3, t6
                  remuw        zero, t3, s9
                  mul          a0, s8, a5
359:              sllw         s5, s9, s4
                  blt          a7, t4, 369f
                  divu         s10, s11, t2
                  andi         s11, t4, 486
                  div          t4, gp, a1
                  slti         s6, s4, 1342
                  sltiu        t5, s3, -1426
                  andi         t6, tp, -1176
                  ori          s2, a0, -517
                  slt          s5, t6, a2
369:              divu         a5, a3, s9
                  slli         s2, s7, 23
                  blt          s8, a0, 374f
                  nop
                  sub          s8, a2, a4
374:              bltu         ra, a4, 387f
                  divuw        t5, t0, gp
                  mulhsu       t6, s6, s6
                  slti         a0, s8, 217
                  lui          t2, 982320
                  sltiu        t2, a0, 1474
                  or           s1, t3, tp
                  remu         tp, s0, a7
                  mulhu        s0, a5, tp
                  remuw        t4, tp, s4
                  addw         zero, s8, s1
                  mulhsu       a7, s7, s7
                  or           s8, a3, t2
387:              add          a5, t3, s11
                  addw         tp, gp, s7
                  srl          gp, t6, sp
                  beq          t4, zero, 393f
                  remuw        a2, s10, s8
                  mulhu        t5, s0, a1
393:              srai         s5, sp, 44
                  addi         t4, a0, 2045
                  divuw        s3, t2, a2
                  sra          s10, a5, t1
                  srliw        a1, s0, 10
                  auipc        t5, 521861
                  sll          a2, t0, a4
                  remuw        t2, t1, s9
                  divw         t2, s10, t4
                  bltu         a4, a0, 403f
403:              mul          a1, t0, a4
                  bne          tp, s3, 412f
                  sraw         ra, a0, a5
                  addiw        a5, sp, -1939
                  sraw         s5, a0, sp
                  sllw         s5, t2, t1
                  and          t1, tp, t6
                  mul          t6, a7, t4
                  addiw        s8, a3, 1161
412:              bge          t6, a3, 431f
                  srai         sp, a1, 48
                  mulhsu       s2, t3, s6
                  auipc        t1, 766866
                  or           s4, a4, s7
                  slliw        s2, ra, 14
                  remw         ra, s2, a0
                  addiw        s0, t2, -1633
                  or           s4, a2, t5
                  sllw         t5, t5, a2
                  srl          t1, t5, t6
                  beq          tp, a6, 439f
                  xori         a2, s11, -573
                  bltu         zero, t2, 437f
                  blt          s7, t1, 433f
                  sraiw        zero, a3, 2
                  srl          zero, t3, t6
                  bge          ra, s9, 448f
                  slliw        s2, s0, 5
431:              sll          s3, a0, s0
                  srlw         sp, sp, t3
433:              add          a7, s9, t4
                  xori         zero, s5, -1448
                  bne          a2, s8, 453f
                  mul          s5, t0, a4
437:              and          t5, t2, s8
                  blt          s4, s8, 445f
439:              addiw        t1, a0, -73
                  add          zero, s4, s6
                  and          s11, tp, a5
                  slt          gp, t1, t6
                  slti         a6, a1, 1582
                  rem          s2, a0, a3
445:              xor          s7, sp, a5
                  slt          t4, s2, s8
                  sub          zero, s2, s10
448:              srlw         sp, t5, zero
                  sra          s11, a3, s2
                  or           a0, s7, s7
                  mul          a4, s2, tp
                  xori         t5, a4, -1385
453:              sraiw        a4, s1, 23
                  sltiu        s7, t1, -1313
                  addiw        s8, s7, -1311
                  add          s1, s9, s7
                  add          s10, t5, a3
                  sraiw        s2, a4, 18
                  la           s4, region_0+1675 #start riscv_load_store_hazard_instr_stream_3
                  sb           s2, -32(s4)
                  mulh         s11, s4, ra
                  lb           s10, -32(s4)
                  sb           a4, -32(s4)
                  lb           s7, -32(s4)
                  lbu          a4, -32(s4)
                  lbu          s10, -32(s4)
                  lh           s6, 207(s4)
                  sb           s3, 207(s4)
                  lbu          t1, 207(s4)
                  sb           a0, -64(s4)
                  lb           a4, 84(s4)
                  lb           s10, 84(s4)
                  lbu          s10, 84(s4)
                  lbu          s1, 84(s4)
                  lb           a6, 84(s4)
                  lbu          gp, -62(s4)
                  sb           s7, -62(s4)
                  sb           tp, -62(s4)
                  lb           sp, -62(s4) #end riscv_load_store_hazard_instr_stream_3
                  slliw        ra, s2, 12
                  srlw         s7, a7, s10
                  div          a5, s5, a3
                  sub          a1, t2, a6
                  la           sp, region_1+1140 #start riscv_load_store_rand_instr_stream_12
                  lwu          s10, -180(sp)
                  sllw         t2, a3, a6
                  divw         a6, a5, a0
                  andi         a2, t0, -266
                  rem          tp, s11, s11
                  lh           t4, 164(sp)
                  sll          tp, t4, t6
                  add          a0, a2, t0
                  lwu          s6, -1044(sp)
                  lb           s7, -841(sp)
                  div          gp, s3, ra
                  mulw         t6, s8, a4
                  lb           a1, 461(sp)
                  xori         a5, t6, 279
                  sb           s1, -729(sp)
                  lh           s6, 100(sp)
                  sb           zero, -575(sp)
                  divuw        s11, s11, a3
                  sh           s8, -56(sp)
                  lbu          t5, -1122(sp)
                  lb           s11, -243(sp)
                  rem          s11, t0, t4
                  lui          t5, 781281
                  div          t4, ra, s0
                  mulh         ra, t6, s8
                  mulh         s1, s11, t0
                  xori         s4, a1, -1778
                  sraw         s8, s0, s4
                  lb           zero, 625(sp)
                  lb           ra, 603(sp)
                  or           a7, t0, s8
                  lh           s0, -658(sp)
                  remu         t6, s11, s3
                  ori          a1, t6, 833
                  mulw         gp, tp, t3
                  lb           t5, -181(sp)
                  sllw         t1, t5, a7
                  lbu          s6, 603(sp)
                  sb           gp, 742(sp) #end riscv_load_store_rand_instr_stream_12
                  addi         t1, s11, -343
                  rem          s0, tp, s6
                  add          a2, zero, a1
                  lui          a5, 1032719
                  subw         t1, t5, t4
                  divw         t0, a7, s3
                  divw         a4, s6, tp
                  sra          s2, a2, s6
                  blt          a4, a1, 485f
                  andi         s6, sp, -1116
                  srl          s5, a0, s5
                  srlw         ra, a0, s4
                  sub          t2, a3, t1
                  mulw         a7, a0, a1
                  mulw         s5, a6, sp
                  and          a0, ra, s10
                  beq          s9, t0, 483f
                  addi         s11, s2, 656
                  lui          a2, 229201
                  sltu         s10, a3, a5
483:              sub          s2, t0, t3
                  nop
485:              srlw         t5, s5, s0
                  xori         ra, s3, -1867
                  sll          t6, t1, t4
                  xor          s6, tp, s6
                  addi         s8, s7, 595
                  remuw        s7, s9, t3
                  rem          t4, ra, t4
                  remuw        t2, a2, gp
                  sltu         a0, s4, s5
                  and          sp, a2, zero
                  srliw        s0, a2, 16
                  or           t2, t6, s0
                  andi         s8, a4, 30
                  sllw         t0, s6, a1
                  divu         s1, s10, s10
                  lui          t5, 978760
                  mul          s7, s6, t5
                  divu         a4, t5, zero
                  srl          a1, s11, s2
                  blt          s3, t0, 520f
                  rem          sp, gp, s8
                  slli         t6, t2, 9
                  rem          s2, s6, a6
                  srli         a1, zero, 39
                  srli         a7, s11, 57
                  bgeu         a7, t4, 514f
                  addw         a1, a7, sp
                  addiw        s3, t2, -1752
                  srl          s3, tp, t4
514:              mulh         a4, t2, sp
                  rem          a1, a5, s3
                  or           tp, s2, ra
                  subw         s8, a2, t6
                  mulw         ra, t0, s9
                  sll          s7, sp, s6
520:              remw         a0, t0, a5
                  slt          s5, s2, t4
                  sub          a2, s11, t2
                  remw         a7, s10, a5
                  srliw        s11, s9, 20
                  or           t6, s11, gp
                  addw         tp, a2, t2
                  rem          t6, a3, a5
                  mulh         s4, a2, s5
                  blt          s11, s1, 537f
                  blt          s3, a0, 539f
                  andi         s11, sp, 202
                  sllw         gp, t0, a3
                  bltu         t4, ra, 542f
                  slt          t1, t2, gp
                  lui          t0, 1031553
                  addw         s8, s6, s4
537:              slti         ra, ra, -895
                  bgeu         t0, s4, 542f
539:              beq          a6, a4, 540f
540:              sltu         a6, a4, s4
                  mulhu        t1, t3, s9
542:              remw         s7, ra, s9
                  and          sp, ra, s3
                  bge          sp, tp, 547f
                  remu         gp, tp, s5
                  auipc        zero, 1026429
547:              srli         sp, a5, 11
                  andi         s2, s8, -1757
                  remu         t5, s6, t3
                  sraiw        t4, s7, 17
                  lui          gp, 958252
                  mulhu        zero, a5, a1
                  srli         a5, s7, 33
                  ori          s10, s2, -620
                  remw         sp, s9, s4
                  sub          s11, t0, t1
                  sllw         s5, s9, a4
                  lui          sp, 372894
                  srliw        s6, a5, 19
                  add          t4, a0, a7
                  slliw        a1, s1, 12
                  sltu         s4, s7, a3
                  srli         s7, t4, 63
                  slti         s10, t2, -525
                  srl          tp, a2, a0
                  sraw         a4, t3, a7
                  bgeu         t2, s3, 583f
                  sraw         s0, s0, zero
                  lui          t5, 507373
                  bltu         s3, tp, 588f
                  lui          t4, 720137
                  sraw         tp, s7, s9
                  sra          s10, tp, s3
                  remu         gp, a4, t6
                  beq          t2, sp, 594f
                  lui          zero, 1035504
                  mulh         a0, t4, s1
                  bgeu         a6, s5, 592f
                  addi         t1, t6, -2039
                  divu         s3, t2, s3
                  mulhu        t1, t2, t5
                  srai         s2, a0, 44
583:              slt          s7, zero, a2
                  mul          ra, sp, zero
                  slli         s5, a4, 27
                  bltu         s0, t0, 599f
                  divw         tp, s10, a7
588:              andi         t2, sp, -1130
                  sll          s1, a4, t5
                  mulhsu       a6, tp, a0
                  slli         s1, s1, 12
592:              or           s10, sp, s3
                  sra          s3, s4, s7
594:              sltu         a0, a6, a5
                  remu         gp, a7, a0
                  srliw        t5, a7, 22
                  sraiw        gp, a7, 20
                  sllw         sp, gp, tp
599:              bgeu         gp, s10, 616f
                  sraiw        t4, s10, 5
                  or           s4, s6, s1
                  bltu         a4, t3, 621f
                  sltu         t6, t4, t3
                  remuw        t0, s1, s4
                  remuw        a1, t2, t0
                  sltu         a6, t0, t5
                  beq          s3, s1, 614f
                  slliw        t6, s11, 13
                  bgeu         ra, a6, 619f
                  addw         s0, t6, s2
                  remuw        t0, s3, ra
                  rem          a6, a4, s11
                  slti         ra, t0, -1510
614:              sraiw        t0, s7, 25
                  sraiw        t2, s9, 24
616:              bltu         a0, a5, 622f
                  auipc        a7, 873437
                  la           t1, region_1+1998 #start riscv_load_store_hazard_instr_stream_10
                  sraiw        s4, s4, 11
                  auipc        s2, 1046154
                  sb           s11, -14(t1)
                  sra          t5, s0, t4
                  lwu          s2, -14(t1)
                  ld           zero, -14(t1)
                  lbu          s10, -3(t1)
                  lbu          s8, -3(t1)
                  lbu          sp, -3(t1)
                  lb           t4, -3(t1)
                  sb           a6, -3(t1)
                  sltu         a0, a0, t3
                  sb           a0, -7(t1)
                  lbu          t4, -7(t1)
                  sb           s10, -7(t1)
                  sb           s10, -6(t1)
                  lb           a6, -16(t1)
                  lbu          a5, -7(t1)
                  lbu          a2, -7(t1) #end riscv_load_store_hazard_instr_stream_10
                  beq          s3, sp, 626f
619:              and          s4, gp, a5
                  or           t1, a6, t1
621:              bltu         a0, tp, 633f
622:              srli         gp, a1, 38
                  beq          a6, a0, 642f
                  or           s3, s8, ra
                  addw         tp, s10, t5
626:              bne          t3, s0, 644f
                  sraw         s11, s5, a4
                  rem          t2, a7, ra
                  divw         t2, a6, s5
                  add          a6, ra, s2
                  addi         t4, t2, -480
                  addi         a7, ra, -2000
633:              mul          a0, a3, t6
                  sub          a1, s6, s0
                  sub          a4, s10, a4
                  divu         s3, s7, a6
                  bgeu         t4, a3, 653f
                  xori         ra, s5, 776
                  sllw         s0, tp, t5
                  xor          a7, s0, a4
                  srlw         t6, a5, a3
642:              mulh         a1, t5, s10
                  srlw         s7, ra, s11
644:              and          a4, tp, s2
                  addw         a6, s4, sp
                  addw         s8, s7, t1
                  sub          t0, t1, s2
                  remw         ra, s7, sp
                  mulhsu       a5, s8, ra
                  sub          t5, s4, a4
                  lui          t1, 522308
                  addiw        s10, gp, -1204
653:              srlw         s3, a2, ra
                  la           sp, region_0+1141 #start riscv_load_store_hazard_instr_stream_12
                  lb           t5, -134(sp)
                  lbu          s5, -134(sp)
                  lhu          s7, 15(sp)
                  sh           t4, 15(sp)
                  lh           t4, 15(sp)
                  lbu          t0, -222(sp)
                  lb           a5, 40(sp)
                  lb           gp, -100(sp)
                  lbu          t1, 148(sp)
                  lbu          a4, -36(sp)
                  sll          a5, a6, tp
                  lb           gp, -36(sp)
                  sw           t2, 131(sp)
                  sb           t4, -59(sp)
                  lbu          t0, -59(sp)
                  addiw        tp, s5, 1650
                  sb           s9, -134(sp)
                  sb           tp, 251(sp)
                  sh           s5, 185(sp)
                  lbu          s6, -34(sp) #end riscv_load_store_hazard_instr_stream_12
                  mul          a7, t4, t4
                  remu         tp, a1, t5
                  remuw        s5, s4, s9
                  sltiu        a5, s2, -2042
                  sll          t5, s0, s7
                  slti         t5, a0, 1903
                  slliw        s0, s7, 11
                  bltu         s5, s6, 681f
                  bltu         s9, s11, 681f
                  lui          s7, 982042
                  mulh         a6, a5, a6
                  bne          s8, s6, 678f
                  remu         s1, s5, a6
                  srl          t6, a3, gp
                  sraw         t4, a5, s6
                  srliw        t2, s7, 20
                  bltu         s10, a6, 676f
                  srai         a5, tp, 63
                  sraiw        t0, s2, 1
                  addi         t6, tp, -1976
                  mulh         s7, tp, t5
                  bgeu         t3, tp, 691f
676:              rem          a0, s5, s2
                  addi         tp, t0, 1841
678:              mulhsu       a2, t3, a6
                  auipc        s6, 1040434
                  divu         t0, s0, t4
681:              mulh         ra, s6, t1
                  mulw         a0, s3, s9
                  add          s7, t5, zero
                  auipc        t2, 651719
                  slliw        s3, s2, 26
                  srli         s11, t1, 22
                  srlw         a0, t6, s4
                  addi         sp, s7, -1799
                  divu         t0, t2, s4
                  bne          s1, s0, 702f
691:              div          s11, tp, s4
                  blt          s11, a1, 696f
                  bge          a7, s1, 696f
                  slliw        a0, s7, 29
                  bgeu         a4, s1, 702f
696:              xori         s10, s8, -1993
                  xor          s8, t5, zero
                  sraw         s10, zero, t5
                  bge          s2, t3, 702f
                  remw         tp, a3, t6
                  srliw        a6, t5, 8
702:              and          s8, ra, s4
                  sub          a5, t5, sp
                  ori          s3, zero, -881
                  sra          t2, ra, s2
                  divu         a0, a5, zero
                  ld           s2, 8(a3)
                  subw         a0, a5, t5
                  sub          tp, s10, t6
                  addi         a3, a3, 24
                  nop
                  addw         s1, a6, s11
1740:             addi x4, x18, 1
1740:             jalr x4, x4, 0
sub_1:            sraw         a1, t5, s11
                  sraiw        a1, a1, 12
                  addi         a3, a3, -96
                  sd           s2, 8(a3)
                  mulw         t2, s11, t2
                  slt          a7, a4, s3
                  slliw        s5, zero, 7
                  nop
                  andi         t2, s3, 914
                  slli         a0, s2, 36
                  srl          s11, t1, a6
                  la           ra, region_1+363 #start riscv_load_store_hazard_instr_stream_0
                  sb           s10, 693(ra)
                  sb           tp, 1048(ra)
                  lb           t0, 1048(ra)
                  sb           s6, 158(ra)
                  sllw         a1, s6, s1
                  sb           s3, 1582(ra)
                  sb           zero, 1582(ra)
                  lbu          t2, 1582(ra)
                  lb           t0, -194(ra)
                  sb           a2, -194(ra)
                  lbu          tp, -194(ra)
                  sb           s2, -194(ra)
                  lb           sp, -194(ra)
                  lb           t0, -194(ra)
                  mulh         a0, gp, s8
                  sb           t3, -194(ra)
                  lbu          s5, -194(ra)
                  sb           t1, -194(ra) #end riscv_load_store_hazard_instr_stream_0
                  la           sp, region_1+137 #start riscv_load_store_rand_instr_stream_2
                  divu         a4, s9, ra
                  slt          a6, tp, t3
                  lbu          s6, 12(sp)
                  srl          a6, a7, t1
                  sllw         t5, s9, t3
                  remu         s3, t4, a6
                  lb           t4, -6(sp)
                  sraw         s4, gp, gp
                  addi         a2, t3, -1808
                  and          s1, s4, s2
                  srl          a5, s11, zero
                  xori         s7, ra, 1655
                  sb           a6, 12(sp)
                  xor          s3, t4, zero
                  sraw         gp, t3, t4
                  sltu         a6, s1, t6
                  lui          gp, 258617
                  srai         a1, a5, 22
                  lb           t2, -7(sp)
                  sb           s1, -10(sp)
                  subw         gp, t2, tp
                  lbu          gp, -16(sp)
                  lbu          t0, 6(sp)
                  srai         s6, s10, 43
                  srlw         t4, a4, gp
                  div          s7, t3, gp
                  srli         s11, a7, 15
                  divuw        a6, a1, s9
                  mulhu        s0, t5, sp
                  sb           s8, 0(sp)
                  sb           s6, 13(sp)
                  lh           s8, 11(sp)
                  lb           a5, 10(sp)
                  lhu          tp, -13(sp)
                  andi         s1, s2, -1664
                  lbu          a7, 3(sp)
                  sd           t5, 7(sp)
                  lhu          s5, 3(sp)
                  lb           a2, 6(sp)
                  slli         ra, s0, 29
                  sh           t2, 1(sp)
                  sb           t5, -16(sp)
                  slti         s2, a1, 1431
                  addi         a1, t2, -1939
                  add          a0, a7, a3
                  lbu          s2, 3(sp)
                  auipc        a5, 1003762
                  lb           a7, -6(sp)
                  sw           t0, -9(sp)
                  lwu          t0, 7(sp) #end riscv_load_store_rand_instr_stream_2
                  la           a1, region_1+442 #start riscv_load_store_rand_instr_stream_1
                  lb           s6, 923(a1)
                  srlw         zero, s2, s6
                  remu         t0, t3, s8
                  lbu          t6, 559(a1)
                  sb           s6, 418(a1)
                  slli         a4, t5, 23
                  sh           s2, 1248(a1)
                  mulhsu       a0, a4, s4
                  lbu          gp, 603(a1)
                  and          t6, s8, s9
                  lw           a5, 722(a1)
                  lhu          s1, 280(a1)
                  lhu          t1, 1368(a1)
                  lb           t6, 975(a1)
                  lbu          a6, 1347(a1)
                  lbu          tp, 369(a1)
                  divu         ra, t0, s5
                  lbu          a2, 61(a1)
                  slti         sp, s9, -1928
                  lbu          s11, 186(a1)
                  lb           ra, 1365(a1)
                  sh           s7, -32(a1)
                  srl          a6, s3, t3
                  lbu          s7, 1207(a1)
                  lh           s6, 828(a1)
                  lb           s3, -131(a1)
                  srlw         a5, s10, s9
                  lbu          ra, 595(a1)
                  lbu          t4, 1370(a1)
                  lhu          t4, 540(a1)
                  sraw         zero, t0, s4
                  sltu         t2, s4, zero
                  lbu          t5, 1211(a1)
                  xor          t1, t2, s3
                  sb           a6, 76(a1)
                  srl          s0, a1, t4
                  xor          t4, s1, a2
                  lbu          t4, -421(a1)
                  lhu          s2, 154(a1)
                  lbu          a5, 1336(a1)
                  auipc        s7, 915604
                  sub          ra, tp, s1
                  divuw        s5, s11, s4
                  lb           zero, -365(a1)
                  sraiw        gp, s7, 31
                  lbu          s1, 575(a1) #end riscv_load_store_rand_instr_stream_1
                  la           sp, region_0+1288 #start riscv_load_store_hazard_instr_stream_2
                  lbu          s3, 125(sp)
                  remw         s10, t0, s6
                  sb           a7, 19(sp)
                  sb           s6, 89(sp)
                  sb           ra, 181(sp)
                  lb           a1, -71(sp)
                  lb           a4, -71(sp)
                  lbu          a4, -71(sp)
                  divuw        t5, a1, t5
                  sb           s2, -71(sp)
                  mulw         s2, a0, sp
                  lh           a6, 156(sp)
                  sb           s6, -97(sp)
                  lb           tp, -97(sp)
                  slti         s7, s4, 240
                  lhu          s5, 86(sp) #end riscv_load_store_hazard_instr_stream_2
                  la           sp, region_1+641 #start riscv_load_store_rand_instr_stream_0
                  rem          t4, s5, ra
                  sraiw        s8, a2, 4
                  slli         s5, a6, 54
                  sw           zero, 223(sp)
                  lhu          s7, 211(sp)
                  sh           tp, -111(sp)
                  addi         s10, gp, -270
                  slli         s6, s2, 56
                  lhu          s6, -45(sp)
                  addiw        t4, s1, 1264
                  lbu          s6, 19(sp)
                  lbu          t2, 105(sp)
                  lbu          ra, -72(sp)
                  remw         t2, a1, t2
                  sll          a4, s9, s2
                  mulw         s10, s11, s7
                  remuw        t6, s0, tp
                  mulh         s2, s3, ra
                  mul          a1, zero, t5
                  sltiu        s10, t2, -1738
                  lw           a2, -245(sp)
                  lbu          t0, 198(sp)
                  slti         s10, a1, -1659
                  sb           s2, -70(sp)
                  sltiu        t5, tp, -1977
                  sb           s0, -86(sp) #end riscv_load_store_rand_instr_stream_0
                  la           s5, region_1+1998 #start riscv_load_store_hazard_instr_stream_1
                  remuw        a0, sp, a0
                  slti         t1, t0, 1426
                  lbu          s8, -72(s5)
                  lhu          a1, -1448(s5)
                  lbu          t5, -1448(s5)
                  lb           a4, -1607(s5)
                  lh           s10, -1118(s5)
                  sb           a3, -1117(s5)
                  lbu          s10, -541(s5)
                  lb           a4, -813(s5)
                  lb           s7, -1699(s5)
                  lhu          s6, -408(s5)
                  sub          s0, tp, a4
                  ori          tp, a5, -671
                  lb           t5, -1355(s5)
                  divu         s4, t2, t1
                  sb           s2, -651(s5)
                  lbu          s1, -651(s5)
                  andi         s10, s8, 1738
                  lbu          s8, -651(s5)
                  sb           a6, -651(s5)
                  lb           a5, -73(s5) #end riscv_load_store_hazard_instr_stream_1
                  la           a7, region_1+584 #start load_store_instr_stream_2
                  la           t6, region_1+1700 #start load_store_instr_stream_1
                  lh           t4, -20(a7)
                  sd           t2, -8(a7)
                  la           s8, region_1+1720 #start load_store_instr_stream_0
                  lb           s11, -918(t6)
                  lhu          s4, -1440(t6)
                  lbu          zero, 50(s8)
                  sb           zero, -1079(t6)
                  sb           a5, -10(a7)
                  lhu          s11, -32(s8)
                  lb           a6, -1615(t6)
                  sh           t4, -1620(t6)
                  lbu          t5, -57(a7)
                  lbu          t4, -186(t6)
                  sb           t3, -476(t6)
                  lb           s1, -15(s8)
                  lw           a5, 204(t6)
                  sb           s8, -11(a7)
                  lbu          sp, -16(s8)
                  lb           s3, -1031(t6)
                  sb           t6, 12(s8)
                  sb           s8, 9(a7)
                  sb           a1, -51(s8)
                  lb           s11, -1(a7)
                  lbu          s2, -29(s8)
                  lh           t5, -398(t6) #end load_store_instr_stream_1
                  sb           a7, 46(a7) #end load_store_instr_stream_2
                  lb           a1, 62(s8)
                  lbu          tp, 3(s8) #end load_store_instr_stream_0
                  lui          s1, 964873
                  mulhsu       sp, s3, ra
                  bne          s2, s5, 16f
                  add          s1, s5, ra
                  bge          s2, s3, 18f
                  rem          sp, a2, s8
                  add          sp, s2, a1
                  and          tp, a6, t3
                  sub          s10, s0, a0
                  sraw         s7, a4, a4
                  bne          s3, t1, 25f
                  sra          tp, t1, t0
                  slli         s0, t0, 15
                  divu         s1, s5, t3
                  srlw         t2, s6, tp
                  addi         s2, s9, 583
16:               divuw        t0, s1, sp
                  andi         s8, a0, -1587
18:               bgeu         t4, s0, 36f
                  remu         t1, gp, s6
                  div          a0, s8, s4
                  sraw         s3, s6, s8
                  divuw        s11, t1, a3
                  ori          a1, s4, 283
                  addi         s1, s0, -884
25:               xori         s6, a0, 1116
                  remu         s2, s5, s2
                  sltiu        gp, a7, 1132
                  divuw        s3, t3, gp
                  mulw         s1, s3, t1
                  add          s3, gp, t0
                  addw         a7, s9, a1
                  divu         t0, a1, s9
                  xor          t4, gp, s3
                  andi         a5, s1, -1277
                  mul          ra, s8, a6
36:               div          s4, s0, t2
                  nop
                  bge          t6, a3, 50f
                  mulw         a7, s0, s6
                  subw         s5, s6, s1
                  srlw         sp, a6, s3
                  mul          ra, s6, a5
                  mulhsu       t2, s4, s10
                  bgeu         s4, s2, 61f
                  divw         a2, gp, sp
                  div          a0, s4, s5
                  lui          gp, 955410
                  srli         s10, s6, 27
                  and          s8, t0, s8
50:               sra          s2, t5, s1
                  xori         s1, a5, -1985
                  nop
                  xori         a7, zero, -1333
                  addw         a2, s11, s11
                  lui          tp, 698846
                  slliw        ra, s2, 27
                  remuw        s3, a5, s2
                  bge          s10, s3, 63f
                  or           s2, s10, t1
                  ori          sp, s10, -1095
61:               srl          gp, s5, a6
                  sub          zero, a6, s7
63:               xor          s8, a6, t4
                  addw         t5, gp, t2
                  addiw        a6, a4, -1582
                  mulhsu       t0, s10, t3
                  addw         t4, s7, a6
                  mulhsu       zero, t1, t2
                  srli         gp, s9, 52
                  mulh         s0, s7, a2
                  blt          t3, t0, 91f
                  mulh         s3, ra, tp
                  and          s10, gp, t2
                  slliw        sp, t5, 11
                  remw         s11, a3, t0
                  srlw         a7, t4, t6
                  srl          sp, tp, sp
                  mulhsu       a4, gp, s1
                  bne          s2, s10, 80f
80:               divuw        a4, zero, ra
                  slli         a6, s2, 47
                  remw         s6, s6, zero
                  srl          a6, t1, s7
                  sltiu        s5, s6, 987
                  bltu         a6, a3, 90f
                  div          s10, s5, a0
                  bge          t4, tp, 93f
                  remuw        a1, t4, s3
                  remuw        a6, s7, s11
90:               divw         s2, s8, s5
91:               sltu         a5, t2, s0
                  bgeu         tp, t6, 98f
93:               sltiu        ra, a2, 467
                  addiw        s5, s9, 30
                  srli         ra, s2, 48
                  bltu         s9, a3, 97f
97:               srliw        a5, ra, 14
98:               srliw        s10, t1, 7
                  bne          s11, gp, 108f
                  srlw         t6, a5, t2
                  remu         s1, s0, a3
                  mulhu        ra, a6, t1
                  xori         zero, a5, 399
                  rem          t1, ra, a2
                  ori          s2, zero, -1466
                  srlw         a1, t1, zero
                  blt          a4, a1, 122f
108:              addw         a4, s9, s5
                  nop
                  xori         a0, t2, 1868
                  sraw         s4, s11, sp
                  div          t2, gp, t6
                  divw         t0, a4, t5
                  sltiu        sp, a2, -1370
                  sraw         s2, t3, sp
                  srai         s3, a7, 44
                  bgeu         s9, s5, 135f
                  slli         s6, ra, 40
                  divu         s3, s3, s2
                  srl          s2, s9, t1
                  mulhsu       a2, s4, a1
122:              sllw         sp, ra, a2
                  add          s10, a2, s10
                  bge          a6, a2, 139f
                  remuw        s6, gp, t4
                  rem          a4, s5, s3
                  mulhu        s7, t3, t0
                  xor          t2, gp, s3
                  andi         s1, s11, -1489
                  srlw         sp, s10, s10
                  andi         gp, a4, 2035
                  bne          s2, s9, 135f
                  sraiw        t5, s0, 20
                  sllw         ra, t2, tp
135:              sltu         s1, s3, t5
                  bgeu         a3, zero, 154f
                  sra          t6, s0, s1
                  srlw         t4, s5, a6
139:              sltiu        s6, a2, -893
                  slli         t1, t6, 15
                  auipc        s3, 1040171
                  sra          s5, a4, zero
                  mulh         t4, s1, s7
                  divu         a1, t5, a5
                  slli         sp, s3, 3
                  subw         t1, a4, a0
                  mul          zero, s10, s8
                  divw         t2, s3, s3
                  slliw        gp, ra, 26
                  sltiu        s6, sp, 1521
                  lui          t5, 228937
                  divuw        s8, s3, gp
                  rem          s11, a2, a4
154:              add          s2, s8, s1
                  sltu         s0, a4, gp
                  slti         s1, t5, -535
                  ld           s2, 8(a3)
                  andi         ra, gp, -660
                  addi         a2, a7, -999
                  addi         a3, a3, 96
                  xori         t6, ra, -1589
                  and          s10, s2, t6
388:              addi x5, x18, 1
388:              jalr x5, x5, 0
sub_2:            srlw         sp, a0, s4
                  blt          s6, a7, sub_2_stack_p
                  slliw        ra, a1, 18
sub_2_stack_p:    addi         a3, a3, -88
                  sd           s2, 8(a3)
                  xor          s8, a0, a5
                  divw         s3, s9, a3
                  la           s2, sub_3
                  andi         s8, sp, -1521
                  div          a1, t1, s9
                  sub          a0, a1, s8
                  mulhsu       t2, a1, s7
                  mulw         sp, a3, t2
                  div          zero, t3, sp
                  slti         s1, s2, -1539
                  addi         s2, s2, 689
                  lui          zero, 260685
                  addw         s7, s3, t0
sub_2_j4:         jalr         s2, s2, -688 #jump sub_2 -> sub_3
                  slliw        s8, a0, 0
                  divuw        s8, s10, t6
                  mul          t5, s5, s7
                  sra          s11, s9, a5
                  xori         a6, a4, -811
                  add          s2, a4, zero
                  mulh         a2, t3, a7
                  divu         sp, a6, tp
                  ori          s5, t0, -935
                  blt          zero, t1, 19f
                  addi         a6, s6, 734
                  remu         a5, s6, a4
                  slti         s8, a6, 1624
                  subw         t5, zero, a0
                  bltu         s1, a1, 19f
                  and          s4, tp, t1
                  slliw        a4, s6, 21
                  and          gp, s11, s3
                  srai         a4, gp, 10
19:               mulhsu       ra, s7, s1
                  divu         t2, s7, tp
                  slli         ra, s2, 12
                  ld           s2, 8(a3)
                  and          s4, a3, t1
                  xori         a0, s10, 588
                  nop
                  addi         a3, a3, 88
                  auipc        a4, 980017
47:               addi x24, x18, 1
47:               jalr x24, x24, 0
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
                  addi x28, x28, -4
                  sd  x13, (x28)
                  add x13, x28, zero
                  addi x13, x13, -256
                  sd  x1, 8(x13)
                  sd  x2, 16(x13)
                  sd  x3, 24(x13)
                  sd  x4, 32(x13)
                  sd  x5, 40(x13)
                  sd  x6, 48(x13)
                  sd  x7, 56(x13)
                  sd  x8, 64(x13)
                  sd  x9, 72(x13)
                  sd  x10, 80(x13)
                  sd  x11, 88(x13)
                  sd  x12, 96(x13)
                  sd  x13, 104(x13)
                  sd  x14, 112(x13)
                  sd  x15, 120(x13)
                  sd  x16, 128(x13)
                  sd  x17, 136(x13)
                  sd  x18, 144(x13)
                  sd  x19, 152(x13)
                  sd  x20, 160(x13)
                  sd  x21, 168(x13)
                  sd  x22, 176(x13)
                  sd  x23, 184(x13)
                  sd  x24, 192(x13)
                  sd  x25, 200(x13)
                  sd  x26, 208(x13)
                  sd  x27, 216(x13)
                  sd  x28, 224(x13)
                  sd  x29, 232(x13)
                  sd  x30, 240(x13)
                  sd  x31, 248(x13)
                  add x28, x13, zero
                  csrr x16, 0x342 # MCAUSE
                  srli x16, x16, 0x3f
                  beqz x16, 1f
                  j mmode_intr_handler
                  1: la x25, test_done
                  jalr x0, x25, 0

mmode_intr_vector_2:
                  addi x28, x28, -4
                  sd  x13, (x28)
                  add x13, x28, zero
                  addi x13, x13, -256
                  sd  x1, 8(x13)
                  sd  x2, 16(x13)
                  sd  x3, 24(x13)
                  sd  x4, 32(x13)
                  sd  x5, 40(x13)
                  sd  x6, 48(x13)
                  sd  x7, 56(x13)
                  sd  x8, 64(x13)
                  sd  x9, 72(x13)
                  sd  x10, 80(x13)
                  sd  x11, 88(x13)
                  sd  x12, 96(x13)
                  sd  x13, 104(x13)
                  sd  x14, 112(x13)
                  sd  x15, 120(x13)
                  sd  x16, 128(x13)
                  sd  x17, 136(x13)
                  sd  x18, 144(x13)
                  sd  x19, 152(x13)
                  sd  x20, 160(x13)
                  sd  x21, 168(x13)
                  sd  x22, 176(x13)
                  sd  x23, 184(x13)
                  sd  x24, 192(x13)
                  sd  x25, 200(x13)
                  sd  x26, 208(x13)
                  sd  x27, 216(x13)
                  sd  x28, 224(x13)
                  sd  x29, 232(x13)
                  sd  x30, 240(x13)
                  sd  x31, 248(x13)
                  add x28, x13, zero
                  csrr x16, 0x342 # MCAUSE
                  srli x16, x16, 0x3f
                  beqz x16, 1f
                  j mmode_intr_handler
                  1: la x25, test_done
                  jalr x0, x25, 0

mmode_intr_vector_3:
                  addi x28, x28, -4
                  sd  x13, (x28)
                  add x13, x28, zero
                  addi x13, x13, -256
                  sd  x1, 8(x13)
                  sd  x2, 16(x13)
                  sd  x3, 24(x13)
                  sd  x4, 32(x13)
                  sd  x5, 40(x13)
                  sd  x6, 48(x13)
                  sd  x7, 56(x13)
                  sd  x8, 64(x13)
                  sd  x9, 72(x13)
                  sd  x10, 80(x13)
                  sd  x11, 88(x13)
                  sd  x12, 96(x13)
                  sd  x13, 104(x13)
                  sd  x14, 112(x13)
                  sd  x15, 120(x13)
                  sd  x16, 128(x13)
                  sd  x17, 136(x13)
                  sd  x18, 144(x13)
                  sd  x19, 152(x13)
                  sd  x20, 160(x13)
                  sd  x21, 168(x13)
                  sd  x22, 176(x13)
                  sd  x23, 184(x13)
                  sd  x24, 192(x13)
                  sd  x25, 200(x13)
                  sd  x26, 208(x13)
                  sd  x27, 216(x13)
                  sd  x28, 224(x13)
                  sd  x29, 232(x13)
                  sd  x30, 240(x13)
                  sd  x31, 248(x13)
                  add x28, x13, zero
                  csrr x16, 0x342 # MCAUSE
                  srli x16, x16, 0x3f
                  beqz x16, 1f
                  j mmode_intr_handler
                  1: la x25, test_done
                  jalr x0, x25, 0

mmode_intr_vector_4:
                  addi x28, x28, -4
                  sd  x13, (x28)
                  add x13, x28, zero
                  addi x13, x13, -256
                  sd  x1, 8(x13)
                  sd  x2, 16(x13)
                  sd  x3, 24(x13)
                  sd  x4, 32(x13)
                  sd  x5, 40(x13)
                  sd  x6, 48(x13)
                  sd  x7, 56(x13)
                  sd  x8, 64(x13)
                  sd  x9, 72(x13)
                  sd  x10, 80(x13)
                  sd  x11, 88(x13)
                  sd  x12, 96(x13)
                  sd  x13, 104(x13)
                  sd  x14, 112(x13)
                  sd  x15, 120(x13)
                  sd  x16, 128(x13)
                  sd  x17, 136(x13)
                  sd  x18, 144(x13)
                  sd  x19, 152(x13)
                  sd  x20, 160(x13)
                  sd  x21, 168(x13)
                  sd  x22, 176(x13)
                  sd  x23, 184(x13)
                  sd  x24, 192(x13)
                  sd  x25, 200(x13)
                  sd  x26, 208(x13)
                  sd  x27, 216(x13)
                  sd  x28, 224(x13)
                  sd  x29, 232(x13)
                  sd  x30, 240(x13)
                  sd  x31, 248(x13)
                  add x28, x13, zero
                  csrr x16, 0x342 # MCAUSE
                  srli x16, x16, 0x3f
                  beqz x16, 1f
                  j mmode_intr_handler
                  1: la x25, test_done
                  jalr x0, x25, 0

mmode_intr_vector_5:
                  addi x28, x28, -4
                  sd  x13, (x28)
                  add x13, x28, zero
                  addi x13, x13, -256
                  sd  x1, 8(x13)
                  sd  x2, 16(x13)
                  sd  x3, 24(x13)
                  sd  x4, 32(x13)
                  sd  x5, 40(x13)
                  sd  x6, 48(x13)
                  sd  x7, 56(x13)
                  sd  x8, 64(x13)
                  sd  x9, 72(x13)
                  sd  x10, 80(x13)
                  sd  x11, 88(x13)
                  sd  x12, 96(x13)
                  sd  x13, 104(x13)
                  sd  x14, 112(x13)
                  sd  x15, 120(x13)
                  sd  x16, 128(x13)
                  sd  x17, 136(x13)
                  sd  x18, 144(x13)
                  sd  x19, 152(x13)
                  sd  x20, 160(x13)
                  sd  x21, 168(x13)
                  sd  x22, 176(x13)
                  sd  x23, 184(x13)
                  sd  x24, 192(x13)
                  sd  x25, 200(x13)
                  sd  x26, 208(x13)
                  sd  x27, 216(x13)
                  sd  x28, 224(x13)
                  sd  x29, 232(x13)
                  sd  x30, 240(x13)
                  sd  x31, 248(x13)
                  add x28, x13, zero
                  csrr x16, 0x342 # MCAUSE
                  srli x16, x16, 0x3f
                  beqz x16, 1f
                  j mmode_intr_handler
                  1: la x25, test_done
                  jalr x0, x25, 0

mmode_intr_vector_6:
                  addi x28, x28, -4
                  sd  x13, (x28)
                  add x13, x28, zero
                  addi x13, x13, -256
                  sd  x1, 8(x13)
                  sd  x2, 16(x13)
                  sd  x3, 24(x13)
                  sd  x4, 32(x13)
                  sd  x5, 40(x13)
                  sd  x6, 48(x13)
                  sd  x7, 56(x13)
                  sd  x8, 64(x13)
                  sd  x9, 72(x13)
                  sd  x10, 80(x13)
                  sd  x11, 88(x13)
                  sd  x12, 96(x13)
                  sd  x13, 104(x13)
                  sd  x14, 112(x13)
                  sd  x15, 120(x13)
                  sd  x16, 128(x13)
                  sd  x17, 136(x13)
                  sd  x18, 144(x13)
                  sd  x19, 152(x13)
                  sd  x20, 160(x13)
                  sd  x21, 168(x13)
                  sd  x22, 176(x13)
                  sd  x23, 184(x13)
                  sd  x24, 192(x13)
                  sd  x25, 200(x13)
                  sd  x26, 208(x13)
                  sd  x27, 216(x13)
                  sd  x28, 224(x13)
                  sd  x29, 232(x13)
                  sd  x30, 240(x13)
                  sd  x31, 248(x13)
                  add x28, x13, zero
                  csrr x16, 0x342 # MCAUSE
                  srli x16, x16, 0x3f
                  beqz x16, 1f
                  j mmode_intr_handler
                  1: la x25, test_done
                  jalr x0, x25, 0

mmode_intr_vector_7:
                  addi x28, x28, -4
                  sd  x13, (x28)
                  add x13, x28, zero
                  addi x13, x13, -256
                  sd  x1, 8(x13)
                  sd  x2, 16(x13)
                  sd  x3, 24(x13)
                  sd  x4, 32(x13)
                  sd  x5, 40(x13)
                  sd  x6, 48(x13)
                  sd  x7, 56(x13)
                  sd  x8, 64(x13)
                  sd  x9, 72(x13)
                  sd  x10, 80(x13)
                  sd  x11, 88(x13)
                  sd  x12, 96(x13)
                  sd  x13, 104(x13)
                  sd  x14, 112(x13)
                  sd  x15, 120(x13)
                  sd  x16, 128(x13)
                  sd  x17, 136(x13)
                  sd  x18, 144(x13)
                  sd  x19, 152(x13)
                  sd  x20, 160(x13)
                  sd  x21, 168(x13)
                  sd  x22, 176(x13)
                  sd  x23, 184(x13)
                  sd  x24, 192(x13)
                  sd  x25, 200(x13)
                  sd  x26, 208(x13)
                  sd  x27, 216(x13)
                  sd  x28, 224(x13)
                  sd  x29, 232(x13)
                  sd  x30, 240(x13)
                  sd  x31, 248(x13)
                  add x28, x13, zero
                  csrr x16, 0x342 # MCAUSE
                  srli x16, x16, 0x3f
                  beqz x16, 1f
                  j mmode_intr_handler
                  1: la x25, test_done
                  jalr x0, x25, 0

mmode_intr_vector_8:
                  addi x28, x28, -4
                  sd  x13, (x28)
                  add x13, x28, zero
                  addi x13, x13, -256
                  sd  x1, 8(x13)
                  sd  x2, 16(x13)
                  sd  x3, 24(x13)
                  sd  x4, 32(x13)
                  sd  x5, 40(x13)
                  sd  x6, 48(x13)
                  sd  x7, 56(x13)
                  sd  x8, 64(x13)
                  sd  x9, 72(x13)
                  sd  x10, 80(x13)
                  sd  x11, 88(x13)
                  sd  x12, 96(x13)
                  sd  x13, 104(x13)
                  sd  x14, 112(x13)
                  sd  x15, 120(x13)
                  sd  x16, 128(x13)
                  sd  x17, 136(x13)
                  sd  x18, 144(x13)
                  sd  x19, 152(x13)
                  sd  x20, 160(x13)
                  sd  x21, 168(x13)
                  sd  x22, 176(x13)
                  sd  x23, 184(x13)
                  sd  x24, 192(x13)
                  sd  x25, 200(x13)
                  sd  x26, 208(x13)
                  sd  x27, 216(x13)
                  sd  x28, 224(x13)
                  sd  x29, 232(x13)
                  sd  x30, 240(x13)
                  sd  x31, 248(x13)
                  add x28, x13, zero
                  csrr x16, 0x342 # MCAUSE
                  srli x16, x16, 0x3f
                  beqz x16, 1f
                  j mmode_intr_handler
                  1: la x25, test_done
                  jalr x0, x25, 0

mmode_intr_vector_9:
                  addi x28, x28, -4
                  sd  x13, (x28)
                  add x13, x28, zero
                  addi x13, x13, -256
                  sd  x1, 8(x13)
                  sd  x2, 16(x13)
                  sd  x3, 24(x13)
                  sd  x4, 32(x13)
                  sd  x5, 40(x13)
                  sd  x6, 48(x13)
                  sd  x7, 56(x13)
                  sd  x8, 64(x13)
                  sd  x9, 72(x13)
                  sd  x10, 80(x13)
                  sd  x11, 88(x13)
                  sd  x12, 96(x13)
                  sd  x13, 104(x13)
                  sd  x14, 112(x13)
                  sd  x15, 120(x13)
                  sd  x16, 128(x13)
                  sd  x17, 136(x13)
                  sd  x18, 144(x13)
                  sd  x19, 152(x13)
                  sd  x20, 160(x13)
                  sd  x21, 168(x13)
                  sd  x22, 176(x13)
                  sd  x23, 184(x13)
                  sd  x24, 192(x13)
                  sd  x25, 200(x13)
                  sd  x26, 208(x13)
                  sd  x27, 216(x13)
                  sd  x28, 224(x13)
                  sd  x29, 232(x13)
                  sd  x30, 240(x13)
                  sd  x31, 248(x13)
                  add x28, x13, zero
                  csrr x16, 0x342 # MCAUSE
                  srli x16, x16, 0x3f
                  beqz x16, 1f
                  j mmode_intr_handler
                  1: la x25, test_done
                  jalr x0, x25, 0

mmode_intr_vector_10:
                  addi x28, x28, -4
                  sd  x13, (x28)
                  add x13, x28, zero
                  addi x13, x13, -256
                  sd  x1, 8(x13)
                  sd  x2, 16(x13)
                  sd  x3, 24(x13)
                  sd  x4, 32(x13)
                  sd  x5, 40(x13)
                  sd  x6, 48(x13)
                  sd  x7, 56(x13)
                  sd  x8, 64(x13)
                  sd  x9, 72(x13)
                  sd  x10, 80(x13)
                  sd  x11, 88(x13)
                  sd  x12, 96(x13)
                  sd  x13, 104(x13)
                  sd  x14, 112(x13)
                  sd  x15, 120(x13)
                  sd  x16, 128(x13)
                  sd  x17, 136(x13)
                  sd  x18, 144(x13)
                  sd  x19, 152(x13)
                  sd  x20, 160(x13)
                  sd  x21, 168(x13)
                  sd  x22, 176(x13)
                  sd  x23, 184(x13)
                  sd  x24, 192(x13)
                  sd  x25, 200(x13)
                  sd  x26, 208(x13)
                  sd  x27, 216(x13)
                  sd  x28, 224(x13)
                  sd  x29, 232(x13)
                  sd  x30, 240(x13)
                  sd  x31, 248(x13)
                  add x28, x13, zero
                  csrr x16, 0x342 # MCAUSE
                  srli x16, x16, 0x3f
                  beqz x16, 1f
                  j mmode_intr_handler
                  1: la x25, test_done
                  jalr x0, x25, 0

mmode_intr_vector_11:
                  addi x28, x28, -4
                  sd  x13, (x28)
                  add x13, x28, zero
                  addi x13, x13, -256
                  sd  x1, 8(x13)
                  sd  x2, 16(x13)
                  sd  x3, 24(x13)
                  sd  x4, 32(x13)
                  sd  x5, 40(x13)
                  sd  x6, 48(x13)
                  sd  x7, 56(x13)
                  sd  x8, 64(x13)
                  sd  x9, 72(x13)
                  sd  x10, 80(x13)
                  sd  x11, 88(x13)
                  sd  x12, 96(x13)
                  sd  x13, 104(x13)
                  sd  x14, 112(x13)
                  sd  x15, 120(x13)
                  sd  x16, 128(x13)
                  sd  x17, 136(x13)
                  sd  x18, 144(x13)
                  sd  x19, 152(x13)
                  sd  x20, 160(x13)
                  sd  x21, 168(x13)
                  sd  x22, 176(x13)
                  sd  x23, 184(x13)
                  sd  x24, 192(x13)
                  sd  x25, 200(x13)
                  sd  x26, 208(x13)
                  sd  x27, 216(x13)
                  sd  x28, 224(x13)
                  sd  x29, 232(x13)
                  sd  x30, 240(x13)
                  sd  x31, 248(x13)
                  add x28, x13, zero
                  csrr x16, 0x342 # MCAUSE
                  srli x16, x16, 0x3f
                  beqz x16, 1f
                  j mmode_intr_handler
                  1: la x25, test_done
                  jalr x0, x25, 0

mmode_intr_vector_12:
                  addi x28, x28, -4
                  sd  x13, (x28)
                  add x13, x28, zero
                  addi x13, x13, -256
                  sd  x1, 8(x13)
                  sd  x2, 16(x13)
                  sd  x3, 24(x13)
                  sd  x4, 32(x13)
                  sd  x5, 40(x13)
                  sd  x6, 48(x13)
                  sd  x7, 56(x13)
                  sd  x8, 64(x13)
                  sd  x9, 72(x13)
                  sd  x10, 80(x13)
                  sd  x11, 88(x13)
                  sd  x12, 96(x13)
                  sd  x13, 104(x13)
                  sd  x14, 112(x13)
                  sd  x15, 120(x13)
                  sd  x16, 128(x13)
                  sd  x17, 136(x13)
                  sd  x18, 144(x13)
                  sd  x19, 152(x13)
                  sd  x20, 160(x13)
                  sd  x21, 168(x13)
                  sd  x22, 176(x13)
                  sd  x23, 184(x13)
                  sd  x24, 192(x13)
                  sd  x25, 200(x13)
                  sd  x26, 208(x13)
                  sd  x27, 216(x13)
                  sd  x28, 224(x13)
                  sd  x29, 232(x13)
                  sd  x30, 240(x13)
                  sd  x31, 248(x13)
                  add x28, x13, zero
                  csrr x16, 0x342 # MCAUSE
                  srli x16, x16, 0x3f
                  beqz x16, 1f
                  j mmode_intr_handler
                  1: la x25, test_done
                  jalr x0, x25, 0

mmode_intr_vector_13:
                  addi x28, x28, -4
                  sd  x13, (x28)
                  add x13, x28, zero
                  addi x13, x13, -256
                  sd  x1, 8(x13)
                  sd  x2, 16(x13)
                  sd  x3, 24(x13)
                  sd  x4, 32(x13)
                  sd  x5, 40(x13)
                  sd  x6, 48(x13)
                  sd  x7, 56(x13)
                  sd  x8, 64(x13)
                  sd  x9, 72(x13)
                  sd  x10, 80(x13)
                  sd  x11, 88(x13)
                  sd  x12, 96(x13)
                  sd  x13, 104(x13)
                  sd  x14, 112(x13)
                  sd  x15, 120(x13)
                  sd  x16, 128(x13)
                  sd  x17, 136(x13)
                  sd  x18, 144(x13)
                  sd  x19, 152(x13)
                  sd  x20, 160(x13)
                  sd  x21, 168(x13)
                  sd  x22, 176(x13)
                  sd  x23, 184(x13)
                  sd  x24, 192(x13)
                  sd  x25, 200(x13)
                  sd  x26, 208(x13)
                  sd  x27, 216(x13)
                  sd  x28, 224(x13)
                  sd  x29, 232(x13)
                  sd  x30, 240(x13)
                  sd  x31, 248(x13)
                  add x28, x13, zero
                  csrr x16, 0x342 # MCAUSE
                  srli x16, x16, 0x3f
                  beqz x16, 1f
                  j mmode_intr_handler
                  1: la x25, test_done
                  jalr x0, x25, 0

mmode_intr_vector_14:
                  addi x28, x28, -4
                  sd  x13, (x28)
                  add x13, x28, zero
                  addi x13, x13, -256
                  sd  x1, 8(x13)
                  sd  x2, 16(x13)
                  sd  x3, 24(x13)
                  sd  x4, 32(x13)
                  sd  x5, 40(x13)
                  sd  x6, 48(x13)
                  sd  x7, 56(x13)
                  sd  x8, 64(x13)
                  sd  x9, 72(x13)
                  sd  x10, 80(x13)
                  sd  x11, 88(x13)
                  sd  x12, 96(x13)
                  sd  x13, 104(x13)
                  sd  x14, 112(x13)
                  sd  x15, 120(x13)
                  sd  x16, 128(x13)
                  sd  x17, 136(x13)
                  sd  x18, 144(x13)
                  sd  x19, 152(x13)
                  sd  x20, 160(x13)
                  sd  x21, 168(x13)
                  sd  x22, 176(x13)
                  sd  x23, 184(x13)
                  sd  x24, 192(x13)
                  sd  x25, 200(x13)
                  sd  x26, 208(x13)
                  sd  x27, 216(x13)
                  sd  x28, 224(x13)
                  sd  x29, 232(x13)
                  sd  x30, 240(x13)
                  sd  x31, 248(x13)
                  add x28, x13, zero
                  csrr x16, 0x342 # MCAUSE
                  srli x16, x16, 0x3f
                  beqz x16, 1f
                  j mmode_intr_handler
                  1: la x25, test_done
                  jalr x0, x25, 0

mmode_intr_vector_15:
                  addi x28, x28, -4
                  sd  x13, (x28)
                  add x13, x28, zero
                  addi x13, x13, -256
                  sd  x1, 8(x13)
                  sd  x2, 16(x13)
                  sd  x3, 24(x13)
                  sd  x4, 32(x13)
                  sd  x5, 40(x13)
                  sd  x6, 48(x13)
                  sd  x7, 56(x13)
                  sd  x8, 64(x13)
                  sd  x9, 72(x13)
                  sd  x10, 80(x13)
                  sd  x11, 88(x13)
                  sd  x12, 96(x13)
                  sd  x13, 104(x13)
                  sd  x14, 112(x13)
                  sd  x15, 120(x13)
                  sd  x16, 128(x13)
                  sd  x17, 136(x13)
                  sd  x18, 144(x13)
                  sd  x19, 152(x13)
                  sd  x20, 160(x13)
                  sd  x21, 168(x13)
                  sd  x22, 176(x13)
                  sd  x23, 184(x13)
                  sd  x24, 192(x13)
                  sd  x25, 200(x13)
                  sd  x26, 208(x13)
                  sd  x27, 216(x13)
                  sd  x28, 224(x13)
                  sd  x29, 232(x13)
                  sd  x30, 240(x13)
                  sd  x31, 248(x13)
                  add x28, x13, zero
                  csrr x16, 0x342 # MCAUSE
                  srli x16, x16, 0x3f
                  beqz x16, 1f
                  j mmode_intr_handler
                  1: la x25, test_done
                  jalr x0, x25, 0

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

mmode_exception_handler:
                  addi x28, x28, -4
                  sd  x13, (x28)
                  add x13, x28, zero
                  addi x13, x13, -256
                  sd  x1, 8(x13)
                  sd  x2, 16(x13)
                  sd  x3, 24(x13)
                  sd  x4, 32(x13)
                  sd  x5, 40(x13)
                  sd  x6, 48(x13)
                  sd  x7, 56(x13)
                  sd  x8, 64(x13)
                  sd  x9, 72(x13)
                  sd  x10, 80(x13)
                  sd  x11, 88(x13)
                  sd  x12, 96(x13)
                  sd  x13, 104(x13)
                  sd  x14, 112(x13)
                  sd  x15, 120(x13)
                  sd  x16, 128(x13)
                  sd  x17, 136(x13)
                  sd  x18, 144(x13)
                  sd  x19, 152(x13)
                  sd  x20, 160(x13)
                  sd  x21, 168(x13)
                  sd  x22, 176(x13)
                  sd  x23, 184(x13)
                  sd  x24, 192(x13)
                  sd  x25, 200(x13)
                  sd  x26, 208(x13)
                  sd  x27, 216(x13)
                  sd  x28, 224(x13)
                  sd  x29, 232(x13)
                  sd  x30, 240(x13)
                  sd  x31, 248(x13)
                  add x28, x13, zero
                  csrr x16, 0x341 # MEPC
                  csrr x16, 0x342 # MCAUSE
                  li x31, 0x3 # BREAKPOINT
                  beq x16, x31, ebreak_handler
                  li x31, 0x8 # ECALL_UMODE
                  beq x16, x31, ecall_handler
                  li x31, 0x9 # ECALL_SMODE
                  beq x16, x31, ecall_handler
                  li x31, 0xb # ECALL_MMODE
                  beq x16, x31, ecall_handler
                  li x31, 0x1
                  beq x16, x31, instr_fault_handler
                  li x31, 0x5
                  beq x16, x31, load_fault_handler
                  li x31, 0x7
                  beq x16, x31, store_fault_handler
                  li x31, 0xc
                  beq x16, x31, pt_fault_handler
                  li x31, 0xd
                  beq x16, x31, pt_fault_handler
                  li x31, 0xf
                  beq x16, x31, pt_fault_handler
                  li x31, 0x2 # ILLEGAL_INSTRUCTION
                  beq x16, x31, illegal_instr_handler
                  csrr x31, 0x343 # MTVAL
                  1: la x25, test_done
                  jalr x1, x25, 0

ecall_handler:    
                  la x16, _start
                  sd x0, 0(x16)
                  sd x1, 8(x16)
                  sd x2, 16(x16)
                  sd x3, 24(x16)
                  sd x4, 32(x16)
                  sd x5, 40(x16)
                  sd x6, 48(x16)
                  sd x7, 56(x16)
                  sd x8, 64(x16)
                  sd x9, 72(x16)
                  sd x10, 80(x16)
                  sd x11, 88(x16)
                  sd x12, 96(x16)
                  sd x13, 104(x16)
                  sd x14, 112(x16)
                  sd x15, 120(x16)
                  sd x16, 128(x16)
                  sd x17, 136(x16)
                  sd x18, 144(x16)
                  sd x19, 152(x16)
                  sd x20, 160(x16)
                  sd x21, 168(x16)
                  sd x22, 176(x16)
                  sd x23, 184(x16)
                  sd x24, 192(x16)
                  sd x25, 200(x16)
                  sd x26, 208(x16)
                  sd x27, 216(x16)
                  sd x28, 224(x16)
                  sd x29, 232(x16)
                  sd x30, 240(x16)
                  sd x31, 248(x16)
                  la x25, write_tohost
                  jalr x0, x25, 0

instr_fault_handler:
                  add x13, x28, zero
                  ld  x1, 8(x13)
                  ld  x2, 16(x13)
                  ld  x3, 24(x13)
                  ld  x4, 32(x13)
                  ld  x5, 40(x13)
                  ld  x6, 48(x13)
                  ld  x7, 56(x13)
                  ld  x8, 64(x13)
                  ld  x9, 72(x13)
                  ld  x10, 80(x13)
                  ld  x11, 88(x13)
                  ld  x12, 96(x13)
                  ld  x13, 104(x13)
                  ld  x14, 112(x13)
                  ld  x15, 120(x13)
                  ld  x16, 128(x13)
                  ld  x17, 136(x13)
                  ld  x18, 144(x13)
                  ld  x19, 152(x13)
                  ld  x20, 160(x13)
                  ld  x21, 168(x13)
                  ld  x22, 176(x13)
                  ld  x23, 184(x13)
                  ld  x24, 192(x13)
                  ld  x25, 200(x13)
                  ld  x26, 208(x13)
                  ld  x27, 216(x13)
                  ld  x28, 224(x13)
                  ld  x29, 232(x13)
                  ld  x30, 240(x13)
                  ld  x31, 248(x13)
                  addi x13, x13, 256
                  add x28, x13, zero
                  ld  x13, (x28)
                  addi x28, x28, 4
                  mret

load_fault_handler:
                  add x13, x28, zero
                  ld  x1, 8(x13)
                  ld  x2, 16(x13)
                  ld  x3, 24(x13)
                  ld  x4, 32(x13)
                  ld  x5, 40(x13)
                  ld  x6, 48(x13)
                  ld  x7, 56(x13)
                  ld  x8, 64(x13)
                  ld  x9, 72(x13)
                  ld  x10, 80(x13)
                  ld  x11, 88(x13)
                  ld  x12, 96(x13)
                  ld  x13, 104(x13)
                  ld  x14, 112(x13)
                  ld  x15, 120(x13)
                  ld  x16, 128(x13)
                  ld  x17, 136(x13)
                  ld  x18, 144(x13)
                  ld  x19, 152(x13)
                  ld  x20, 160(x13)
                  ld  x21, 168(x13)
                  ld  x22, 176(x13)
                  ld  x23, 184(x13)
                  ld  x24, 192(x13)
                  ld  x25, 200(x13)
                  ld  x26, 208(x13)
                  ld  x27, 216(x13)
                  ld  x28, 224(x13)
                  ld  x29, 232(x13)
                  ld  x30, 240(x13)
                  ld  x31, 248(x13)
                  addi x13, x13, 256
                  add x28, x13, zero
                  ld  x13, (x28)
                  addi x28, x28, 4
                  mret

store_fault_handler:
                  add x13, x28, zero
                  ld  x1, 8(x13)
                  ld  x2, 16(x13)
                  ld  x3, 24(x13)
                  ld  x4, 32(x13)
                  ld  x5, 40(x13)
                  ld  x6, 48(x13)
                  ld  x7, 56(x13)
                  ld  x8, 64(x13)
                  ld  x9, 72(x13)
                  ld  x10, 80(x13)
                  ld  x11, 88(x13)
                  ld  x12, 96(x13)
                  ld  x13, 104(x13)
                  ld  x14, 112(x13)
                  ld  x15, 120(x13)
                  ld  x16, 128(x13)
                  ld  x17, 136(x13)
                  ld  x18, 144(x13)
                  ld  x19, 152(x13)
                  ld  x20, 160(x13)
                  ld  x21, 168(x13)
                  ld  x22, 176(x13)
                  ld  x23, 184(x13)
                  ld  x24, 192(x13)
                  ld  x25, 200(x13)
                  ld  x26, 208(x13)
                  ld  x27, 216(x13)
                  ld  x28, 224(x13)
                  ld  x29, 232(x13)
                  ld  x30, 240(x13)
                  ld  x31, 248(x13)
                  addi x13, x13, 256
                  add x28, x13, zero
                  ld  x13, (x28)
                  addi x28, x28, 4
                  mret

ebreak_handler:   
                  csrr  x16, 0x341
                  addi  x16, x16, 4
                  csrw  0x341, x16
                  add x13, x28, zero
                  ld  x1, 8(x13)
                  ld  x2, 16(x13)
                  ld  x3, 24(x13)
                  ld  x4, 32(x13)
                  ld  x5, 40(x13)
                  ld  x6, 48(x13)
                  ld  x7, 56(x13)
                  ld  x8, 64(x13)
                  ld  x9, 72(x13)
                  ld  x10, 80(x13)
                  ld  x11, 88(x13)
                  ld  x12, 96(x13)
                  ld  x13, 104(x13)
                  ld  x14, 112(x13)
                  ld  x15, 120(x13)
                  ld  x16, 128(x13)
                  ld  x17, 136(x13)
                  ld  x18, 144(x13)
                  ld  x19, 152(x13)
                  ld  x20, 160(x13)
                  ld  x21, 168(x13)
                  ld  x22, 176(x13)
                  ld  x23, 184(x13)
                  ld  x24, 192(x13)
                  ld  x25, 200(x13)
                  ld  x26, 208(x13)
                  ld  x27, 216(x13)
                  ld  x28, 224(x13)
                  ld  x29, 232(x13)
                  ld  x30, 240(x13)
                  ld  x31, 248(x13)
                  addi x13, x13, 256
                  add x28, x13, zero
                  ld  x13, (x28)
                  addi x28, x28, 4
                  mret

illegal_instr_handler:
                  csrr  x16, 0x341
                  addi  x16, x16, 4
                  csrw  0x341, x16
                  add x13, x28, zero
                  ld  x1, 8(x13)
                  ld  x2, 16(x13)
                  ld  x3, 24(x13)
                  ld  x4, 32(x13)
                  ld  x5, 40(x13)
                  ld  x6, 48(x13)
                  ld  x7, 56(x13)
                  ld  x8, 64(x13)
                  ld  x9, 72(x13)
                  ld  x10, 80(x13)
                  ld  x11, 88(x13)
                  ld  x12, 96(x13)
                  ld  x13, 104(x13)
                  ld  x14, 112(x13)
                  ld  x15, 120(x13)
                  ld  x16, 128(x13)
                  ld  x17, 136(x13)
                  ld  x18, 144(x13)
                  ld  x19, 152(x13)
                  ld  x20, 160(x13)
                  ld  x21, 168(x13)
                  ld  x22, 176(x13)
                  ld  x23, 184(x13)
                  ld  x24, 192(x13)
                  ld  x25, 200(x13)
                  ld  x26, 208(x13)
                  ld  x27, 216(x13)
                  ld  x28, 224(x13)
                  ld  x29, 232(x13)
                  ld  x30, 240(x13)
                  ld  x31, 248(x13)
                  addi x13, x13, 256
                  add x28, x13, zero
                  ld  x13, (x28)
                  addi x28, x28, 4
                  mret

pt_fault_handler: 
                  nop

.align 2
mmode_intr_handler:
                  csrr  x16, 0x300 # MSTATUS;
                  csrr  x16, 0x304 # MIE;
                  csrr  x16, 0x344 # MIP;
                  csrrc x16, 0x344, x16 # MIP;
                  add x13, x28, zero
                  ld  x1, 8(x13)
                  ld  x2, 16(x13)
                  ld  x3, 24(x13)
                  ld  x4, 32(x13)
                  ld  x5, 40(x13)
                  ld  x6, 48(x13)
                  ld  x7, 56(x13)
                  ld  x8, 64(x13)
                  ld  x9, 72(x13)
                  ld  x10, 80(x13)
                  ld  x11, 88(x13)
                  ld  x12, 96(x13)
                  ld  x13, 104(x13)
                  ld  x14, 112(x13)
                  ld  x15, 120(x13)
                  ld  x16, 128(x13)
                  ld  x17, 136(x13)
                  ld  x18, 144(x13)
                  ld  x19, 152(x13)
                  ld  x20, 160(x13)
                  ld  x21, 168(x13)
                  ld  x22, 176(x13)
                  ld  x23, 184(x13)
                  ld  x24, 192(x13)
                  ld  x25, 200(x13)
                  ld  x26, 208(x13)
                  ld  x27, 216(x13)
                  ld  x28, 224(x13)
                  ld  x29, 232(x13)
                  ld  x30, 240(x13)
                  ld  x31, 248(x13)
                  addi x13, x13, 256
                  add x28, x13, zero
                  ld  x13, (x28)
                  addi x28, x28, 4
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
