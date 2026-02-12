.include "user_define.h"
.globl _start
.section .text
.option norvc;
_start:           
                  .include "user_init.s"
                  csrr x5, 0xf14
                  li x6, 0
                  beq x5, x6, 0f

0: la x4, h0_start
jalr x0, x4, 0
h0_start:
                  li x29, 0x8000000000000100
                  csrw 0x301, x29
kernel_sp:        
                  la x24, kernel_stack_end

trap_vec_init:    
                  la x29, mtvec_handler
                  ori x29, x29, 0
                  csrw 0x305, x29 # MTVEC

mepc_setup:       
                  la x29, init
                  csrw 0x341, x29

custom_csr_setup: 
                  nop

init_machine_mode:
                  li x29, 0x1800
                  csrw 0x300, x29 # MSTATUS
                  li x29, 0x0
                  csrw 0x304, x29 # MIE
                  mret
init:             
                  li x0, 0x0
                  li x1, 0x0
                  li x2, 0xc
                  li x3, 0x80000000
                  li x4, 0x4d938031
                  li x5, 0xf
                  li x6, 0xfc0a8e0d
                  li x7, 0x5
                  li x8, 0x5
                  li x9, 0x80000000
                  li x10, 0x163979e8
                  li x11, 0x80000000
                  li x12, 0x80000000
                  li x13, 0x2
                  li x14, 0x80000000
                  li x16, 0xdd9d1181
                  li x17, 0x7
                  li x18, 0xff691c95
                  li x19, 0xfab5c2fb
                  li x20, 0x80000000
                  li x21, 0x5
                  li x22, 0xe
                  li x23, 0xfe1c1813
                  li x25, 0x870b5677
                  li x26, 0x2
                  li x27, 0xfc27b7e4
                  li x28, 0xf1f74f17
                  li x29, 0x0
                  li x30, 0x80000000
                  li x31, 0xf5ff754a
                  la x15, user_stack_end
main:             la           a6, region_1+746 #start load_store_instr_stream_1
                  la           a3, region_1+1452 #start load_store_instr_stream_0
                  sw           a5, 10(a6)
                  sb           s9, -498(a3)
                  sb           a0, 11(a6)
                  lbu          a2, -395(a3)
                  lbu          a0, -12(a6)
                  lh           s9, 4(a6)
                  lhu          s1, -1130(a3)
                  lbu          t1, 0(a6)
                  lb           t0, -1369(a3)
                  lhu          ra, -380(a3)
                  lhu          a2, -16(a6)
                  sb           s9, -498(a3)
                  sb           t1, -12(a6)
                  sb           t3, 473(a3)
                  lh           s2, 16(a6)
                  sb           s10, 9(a6) #end load_store_instr_stream_1
                  lbu          ra, -917(a3) #end load_store_instr_stream_0
                  la           sp, region_1+1090 #start riscv_load_store_hazard_instr_stream_1
                  xor          t5, s7, t0
                  sd           zero, 30(sp)
                  lwu          s3, 30(sp)
                  ld           s1, 30(sp)
                  srlw         t6, s7, a7
                  sd           s3, 30(sp)
                  lhu          s5, 30(sp)
                  sra          a7, s9, t2
                  lwu          s9, 30(sp)
                  subw         ra, a7, ra
                  subw         a6, a4, s2
                  lhu          s9, 30(sp)
                  lui          s9, 718813
                  sw           a7, 30(sp)
                  sd           t3, 30(sp)
                  sra          s10, s7, s8
                  lhu          s6, 30(sp)
                  ld           t1, 30(sp) #end riscv_load_store_hazard_instr_stream_1
                  la           a4, region_1+1273 #start riscv_load_store_hazard_instr_stream_2
                  lbu          s5, 28(a4)
                  sh           s11, 41(a4)
                  slliw        zero, a5, 3
                  lbu          s3, -20(a4)
                  sraw         a6, a7, s8
                  lb           a2, 43(a4)
                  lbu          s11, -38(a4)
                  sh           t5, 1(a4)
                  sb           s5, -6(a4)
                  lb           ra, -26(a4)
                  add          t0, zero, a2
                  sw           s10, -49(a4)
                  slli         s3, t0, 35
                  sw           a6, 3(a4)
                  sllw         s10, gp, a0
                  sll          zero, a2, a7
                  lb           t1, 47(a4)
                  sb           s3, 47(a4)
                  lh           s9, 47(a4)
                  lb           t2, -52(a4)
                  lhu          a0, -7(a4) #end riscv_load_store_hazard_instr_stream_2
                  la           sp, region_0+34 #start riscv_load_store_rand_instr_stream_0
                  addi         t6, t0, -1754
                  sltu         s2, s0, s10
                  srai         a7, s7, 28
                  lb           t3, 399(sp)
                  sh           gp, 252(sp)
                  lbu          s0, 1195(sp)
                  sb           t3, 1386(sp)
                  lw           s1, 1810(sp)
                  lbu          s6, 1599(sp)
                  auipc        a7, 673482
                  sb           a3, 1266(sp)
                  lbu          s9, 1439(sp)
                  sub          zero, s2, t2
                  addi         t2, s0, -1452
                  lb           s10, 1644(sp)
                  lh           a7, 1904(sp)
                  xori         a4, s8, -140
                  sd           gp, 502(sp)
                  slliw        a7, s2, 23
                  addi         gp, t4, -337
                  lhu          t2, 1962(sp)
                  lh           s9, 220(sp)
                  lb           s5, 1651(sp)
                  subw         gp, s9, s11
                  lhu          s5, 1840(sp)
                  sltiu        s7, s11, 1114
                  lb           a2, 348(sp)
                  ld           a3, 230(sp)
                  srai         a1, t4, 59
                  lb           a3, 857(sp)
                  lb           s1, 1392(sp)
                  sh           gp, 1548(sp)
                  and          s2, a2, s7
                  sb           s0, 48(sp)
                  slti         t4, a7, 685
                  ori          t5, s2, -1315
                  sb           s0, 1523(sp)
                  sh           t2, 1930(sp) #end riscv_load_store_rand_instr_stream_0
                  la           sp, region_1+1119 #start riscv_load_store_hazard_instr_stream_0
                  lhu          a3, 7(sp)
                  lhu          s3, 7(sp)
                  addw         s2, s5, t5
                  lbu          s7, 7(sp)
                  lhu          ra, 7(sp)
                  lb           a6, 7(sp)
                  sb           s0, 7(sp)
                  sraw         s0, a0, s6
                  subw         a6, t2, a7
                  lh           t3, 7(sp)
                  sb           s6, 7(sp)
                  lb           zero, -62(sp)
                  lb           zero, -62(sp)
                  sub          a1, s3, s6
                  sraiw        s9, t0, 24
                  srliw        a6, ra, 0
                  lbu          s5, -62(sp)
                  sltiu        s4, s11, -550
                  sb           t0, -62(sp)
                  lbu          s10, -62(sp)
                  lb           t2, -62(sp)
                  lh           s1, -19(sp) #end riscv_load_store_hazard_instr_stream_0
                  la           sp, region_0+51 #start riscv_load_store_rand_instr_stream_2
                  lh           t0, 279(sp)
                  sh           s3, 1691(sp)
                  ori          t3, a1, -4
                  sb           s1, 882(sp)
                  slli         s7, s9, 0
                  andi         s9, a3, -1166
                  sb           s0, 1622(sp)
                  srlw         t6, s5, zero
                  andi         zero, s0, -2019
                  lh           a0, 1425(sp)
                  ori          t0, t1, 350
                  sh           t1, 1715(sp)
                  lb           s3, 1553(sp)
                  sb           t3, 1420(sp)
                  lui          s10, 282133
                  sra          s6, s3, a7
                  sll          s6, tp, s7
                  lbu          t3, 538(sp)
                  lhu          a0, 1191(sp)
                  lb           a2, 1232(sp)
                  srli         a4, a7, 38
                  sraw         s0, s10, s10
                  sb           a2, 120(sp)
                  addi         s9, a0, 96
                  sll          t2, a3, t1
                  lb           a4, 142(sp)
                  ld           s4, 885(sp)
                  srliw        a1, a6, 28
                  lh           a3, 227(sp)
                  lb           s10, 951(sp)
                  xori         a6, s6, 1442
                  sb           t1, 800(sp)
                  srai         a7, s10, 38
                  sub          a0, s1, s10
                  sub          a3, t4, t1
                  lbu          s3, -8(sp) #end riscv_load_store_rand_instr_stream_2
                  la           gp, region_0+107 #start riscv_load_store_rand_instr_stream_1
                  add          s5, s4, s8
                  auipc        a0, 205680
                  or           a6, a5, ra
                  lb           t0, 867(gp)
                  lh           s11, 185(gp)
                  andi         s6, s9, 600
                  lbu          s9, 733(gp)
                  sb           sp, 1006(gp)
                  slti         s7, s3, -664
                  lbu          t5, 595(gp)
                  sb           a5, 782(gp)
                  or           t4, zero, t5
                  lw           s1, 1693(gp)
                  lbu          s6, 1348(gp)
                  sb           s7, 26(gp)
                  sh           a0, 143(gp)
                  and          s4, a3, tp
                  lb           a3, 477(gp)
                  sb           s10, 70(gp)
                  sra          a0, s9, gp
                  srl          zero, ra, a7
                  srl          s9, a2, s3
                  xori         s11, a4, -874
                  sraw         t1, t2, s0
                  lb           s0, 1814(gp)
                  sltiu        t3, a6, 545
                  lb           ra, 203(gp)
                  sb           s9, 508(gp)
                  sll          t5, s0, s9
                  sltiu        ra, s3, -1464
                  sltiu        s6, a6, 1479
                  lbu          t1, 1166(gp)
                  lbu          sp, 1026(gp)
                  sra          t2, s9, a3
                  lbu          s5, 1156(gp)
                  add          a6, s4, s7
                  srai         s5, gp, 29
                  sll          a7, s10, s2
                  lbu          zero, 1544(gp)
                  lhu          s5, 597(gp)
                  srli         s11, a1, 54
                  ld           a6, 1621(gp)
                  ori          a3, s0, -1324
                  andi         a6, a2, 1888
                  sll          s0, a2, t0
                  lbu          s4, 832(gp)
                  sb           s11, 66(gp)
                  lb           s0, 461(gp)
                  lb           s3, 1841(gp)
                  lbu          s6, 1738(gp) #end riscv_load_store_rand_instr_stream_1
                  add          a7, a2, t3
                  xor          a0, s3, s7
                  sraw         s2, t4, s0
                  bne          a1, s0, 20f
                  slti         s5, t5, 1678
                  addw         ra, s0, s4
                  beq          a6, ra, 9f
                  srai         a0, s8, 49
                  sllw         a0, s8, t4
9:                srlw         a3, t2, s10
                  xor          s3, s11, a0
                  sllw         s9, s4, s8
                  bgeu         t5, a6, 27f
                  slt          t5, s11, sp
                  srai         a3, s9, 36
                  addi         a2, a4, -1872
                  sll          s6, sp, a3
                  sltiu        zero, a4, 700
                  sll          a3, a5, s10
                  bne          s8, a6, 26f
20:               and          a1, t3, a5
                  add          s11, s10, t1
                  slti         t1, s11, -1043
                  or           t2, s8, a6
                  srliw        s3, gp, 22
                  and          t5, s8, a7
26:               nop
27:               ori          t6, s8, -749
                  xor          a1, s11, t2
                  srl          t4, t2, sp
                  sltu         t6, a7, s5
                  addi         t1, s6, 1151
                  srai         s1, t3, 33
                  srli         s0, tp, 49
                  nop
                  slli         t1, t0, 62
                  la           s11, sub_2
                  srli         s2, s9, 10
                  xori         gp, s2, 1865
                  sra          s7, zero, a0
                  addi         s11, s11, 81
                  bgeu         s4, a4, main_j2 #branch to jump instr
                  slli         a4, zero, 41
                  addw         s3, sp, a0
                  addw         a6, t3, t0
main_j2:          jalr         t5, s11, -80 #jump main -> sub_2
                  ori          s3, ra, -557
                  addiw        s7, t1, -1573
                  bgeu         s4, a1, 39f
39:               addw         s1, s8, a6
                  addiw        s1, s3, 293
                  sub          ra, a2, a5
                  srai         zero, s5, 59
                  addi         a1, a4, 790
                  sraw         t5, s11, s7
                  sraw         s4, a7, s1
                  slti         a4, ra, 1306
                  and          s4, a6, s11
                  blt          a2, s3, 53f
                  srlw         a7, zero, t0
                  srai         t3, zero, 47
                  xori         s2, t2, 1008
                  sraiw        t2, ra, 10
53:               xor          gp, s10, a5
                  lui          s7, 204848
                  sraw         ra, t5, a7
                  sub          s11, s10, a0
                  bne          t5, a5, 77f
                  sraw         a3, a4, a0
                  addi         s6, s10, 1817
                  addiw        t0, s4, -246
                  bgeu         s8, t5, 63f
                  sra          t4, s0, s2
63:               addw         s6, ra, a5
                  blt          s10, s0, 77f
                  and          s7, a6, a1
                  sll          t4, s10, t4
                  add          ra, t4, a5
                  xori         s1, a1, -375
                  beq          s2, a7, 83f
                  addi         s3, t5, -1005
                  or           a4, s6, s6
                  and          t0, s4, t1
                  sllw         t5, zero, a3
                  srli         s0, s11, 7
                  srlw         a1, s4, t4
                  addi         t1, s10, -1344
77:               addi         a0, ra, -1034
                  and          zero, tp, s9
                  and          s7, t2, s5
                  addi         a2, a5, 726
                  sllw         s4, s6, ra
                  add          zero, t3, s6
83:               sub          ra, s6, a2
                  srliw        s11, s4, 1
                  and          s9, s9, t3
                  srliw        a6, zero, 19
                  srai         s1, ra, 44
                  or           s4, s5, a5
                  sub          sp, t0, s2
                  lui          a3, 117825
                  sub          t6, t4, t3
                  slt          t4, s3, t0
                  bne          s10, a2, 105f
                  bltu         t0, gp, 100f
                  srli         s3, s0, 63
                  addiw        sp, t0, 1791
                  add          s5, a7, sp
                  sllw         a7, a4, t5
                  srliw        t0, a3, 4
100:              sraw         a7, t1, t1
                  ori          t6, a1, 1694
                  bltu         a7, s8, 108f
                  slliw        s4, s5, 23
                  and          s10, s5, s4
105:              srli         t5, a1, 5
                  and          s11, a0, s10
                  sraiw        s4, s1, 28
108:              and          s3, s2, a0
                  srliw        s10, t1, 7
                  srliw        a7, a2, 7
                  blt          a7, sp, 112f
112:              bltu         gp, t4, 128f
                  bge          s7, s8, 115f
                  sub          t5, sp, s7
115:              srai         gp, s8, 55
                  beq          a7, t4, 122f
                  sltiu        s2, a1, 501
                  sraw         a1, gp, t2
                  bge          t4, a4, 128f
                  slti         sp, s6, -581
                  subw         s2, t0, s3
                  sltiu        s6, s8, 1728
                  xor          s9, s6, a0
                  or           s9, tp, a4
                  srli         gp, s4, 3
                  la           s3, sub_1
                  and          zero, t5, s10
                  sraw         t2, t0, s8
                  addi         s3, s3, -916
                  srai         s4, t2, 37
                  addi         s2, s2, -1223
main_j1:          jalr         t5, s3, 916 #jump main -> sub_1
122:              lui          s0, 1004445
                  sll          a4, a1, a1
                  srl          a7, a1, s1
                  sltu         a7, s3, s5
                  sltiu        t6, t1, 1154
                  subw         s11, s3, s3
128:              xor          gp, s1, s11
                  addi         zero, t4, 698
                  slt          sp, t5, s5
                  and          a1, a1, s4
                  subw         zero, tp, t3
                  bge          t2, s8, 147f
                  sub          a7, s10, a7
                  or           gp, a5, s6
                  sllw         s5, t0, s0
                  srliw        gp, s5, 14
                  srl          a6, a1, s1
                  bne          s5, t3, 142f
                  srliw        t0, a5, 18
                  or           s6, s4, a7
142:              sll          t4, a3, t1
                  addi         a0, s11, -873
                  subw         s0, gp, t4
                  sub          t6, t1, gp
                  slli         a1, sp, 54
147:              addw         ra, s7, s1
                  sraw         a1, a4, sp
                  srli         a2, ra, 30
                  slti         s9, tp, -1563
                  sll          s10, sp, a4
                  addiw        a7, s6, -2011
                  addi         t6, tp, -1072
                  addw         s11, a4, t6
                  or           a2, a3, s10
                  addi         s3, a6, -1216
                  srai         zero, sp, 45
                  addw         s4, s2, s11
                  bne          s4, a6, 165f
                  xori         s1, a4, 1774
                  srliw        s7, s1, 3
                  addiw        a0, a5, -655
                  auipc        a1, 565500
                  or           s11, gp, t2
165:              addw         a2, a4, s8
                  blt          s11, t2, 171f
                  addw         s0, zero, t6
                  srl          s1, t6, zero
                  or           s1, s8, t5
                  xori         s1, s6, 1946
171:              sltu         s5, s11, s11
                  subw         t0, s8, t4
                  slt          a1, t0, a4
                  addiw        s2, s9, 2004
                  slti         s1, s0, 643
                  slli         s1, a5, 14
                  blt          s9, gp, 185f
                  and          s4, s7, a1
                  bne          a5, s1, 183f
                  srlw         s0, t6, a4
                  srl          s6, zero, sp
                  bgeu         s7, s0, 185f
183:              addi         s11, s9, -1847
                  bge          s3, t6, 185f
185:              srliw        t1, s9, 18
                  la x4, test_done
                  jalr x0, x4, 0
test_done:        
                  li gp, 1
                  ecall
sub_1:            auipc        a7, 930258
                  addiw        ra, t0, 974
                  bltu         a4, ra, sub_1_stack_p
sub_1_stack_p:    addi         a5, a5, -88
                  sltu         a2, s0, s11
                  and          t0, a3, a2
                  xori         s7, t3, -132
                  sd           t5, 8(a5)
                  slti         a1, sp, 162
                  la           sp, region_0+246 #start riscv_load_store_rand_instr_stream_1
                  srai         s4, s7, 30
                  addiw        a1, t1, 55
                  xori         zero, a4, -1732
                  addiw        a6, t3, -1990
                  andi         s4, s11, -1427
                  srliw        t2, t4, 24
                  sb           a1, -11(sp)
                  sllw         t2, ra, a3
                  lbu          t6, 41(sp)
                  sb           a7, 33(sp)
                  addw         t2, s10, s0
                  srai         a2, a1, 3
                  addi         t2, s7, 100
                  lb           s10, -23(sp)
                  lb           t5, 38(sp)
                  sb           sp, -35(sp)
                  slt          s1, t0, s10
                  lw           t3, 54(sp)
                  lbu          t5, 64(sp)
                  subw         s6, t5, t6
                  srli         s3, t4, 40
                  sltiu        t0, t1, -1324
                  lb           s9, 20(sp)
                  or           t0, a0, a6
                  addw         a2, t0, a6
                  lhu          a3, 24(sp)
                  and          s2, s3, t0
                  sraw         ra, t4, t2
                  lb           t3, -25(sp)
                  lb           s1, 30(sp)
                  slti         a6, t2, 1524
                  lw           t4, -26(sp)
                  sb           sp, -15(sp)
                  lhu          a3, 38(sp)
                  srliw        a3, s8, 0
                  lui          s6, 463554
                  lb           gp, 40(sp)
                  slti         s9, s1, 926
                  sh           s10, -24(sp)
                  sraw         s0, s4, s8
                  lb           s9, 20(sp)
                  lbu          a1, -27(sp)
                  and          t4, t0, tp
                  lbu          gp, 44(sp)
                  sb           t0, -7(sp) #end riscv_load_store_rand_instr_stream_1
                  la           a2, region_0+1744 #start load_store_instr_stream_1
                  lb           s10, 15(a2)
                  la           ra, region_0+96 #start load_store_instr_stream_0
                  sb           s2, -7(a2)
                  sb           a1, 1183(ra)
                  lbu          a3, 11(a2)
                  lh           s4, -12(a2)
                  lhu          a0, 674(ra)
                  lhu          a0, 962(ra)
                  lb           a1, 14(a2)
                  sb           zero, 11(a2)
                  lb           t4, 10(a2)
                  lbu          s1, 990(ra)
                  sb           t2, 1034(ra)
                  lbu          a3, -7(a2)
                  lbu          a6, 578(ra)
                  lh           a7, 2(a2)
                  sw           a7, 1172(ra)
                  lb           t4, 1(a2) #end load_store_instr_stream_1
                  lbu          t0, 172(ra) #end load_store_instr_stream_0
                  la           ra, region_0+425 #start riscv_load_store_rand_instr_stream_0
                  slli         a1, s4, 36
                  sb           s7, 109(ra)
                  lb           a3, -19(ra)
                  addiw        s0, s10, 1990
                  srliw        s3, s1, 15
                  lh           t1, 235(ra)
                  nop
                  slliw        a2, a3, 25
                  srlw         a0, s4, sp
                  lhu          s10, -233(ra)
                  sb           t1, -208(ra)
                  sw           t0, 195(ra)
                  andi         t3, t0, 535
                  lbu          a6, 90(ra)
                  sh           a5, 105(ra)
                  sh           a6, -251(ra)
                  sraw         a6, s6, ra
                  sb           a4, -68(ra)
                  lbu          s11, 14(ra)
                  xor          s1, a4, s5
                  lhu          s2, 49(ra)
                  auipc        a1, 64217
                  lbu          s1, 24(ra)
                  addiw        s2, a1, -1282
                  lb           a4, -36(ra)
                  sb           s9, 98(ra)
                  lbu          t6, -179(ra)
                  lh           s10, -39(ra)
                  and          a4, sp, s4
                  lh           a6, -3(ra)
                  lb           zero, -247(ra)
                  auipc        s1, 764175
                  sb           s5, 215(ra)
                  sb           a4, 120(ra)
                  lb           a6, 192(ra)
                  sh           s7, -59(ra)
                  sb           a5, -26(ra)
                  lbu          t3, -143(ra)
                  sraw         t0, t1, s1
                  sh           tp, -227(ra) #end riscv_load_store_rand_instr_stream_0
                  la           s10, region_0+343 #start riscv_load_store_hazard_instr_stream_0
                  sb           a3, -126(s10)
                  lbu          t5, -126(s10)
                  lbu          sp, -126(s10)
                  lbu          a0, -126(s10)
                  lb           gp, -126(s10)
                  sb           s5, -126(s10)
                  sb           a2, -126(s10)
                  lb           zero, -126(s10)
                  lb           t4, -126(s10)
                  lhu          t2, -29(s10)
                  lb           a3, -29(s10)
                  sb           gp, -141(s10)
                  sb           a6, 201(s10)
                  lw           s1, -223(s10)
                  srli         zero, zero, 32
                  lbu          s1, -223(s10) #end riscv_load_store_hazard_instr_stream_0
                  la           t3, region_0+367 #start riscv_load_store_hazard_instr_stream_1
                  srlw         a0, a1, t2
                  srli         s10, s11, 2
                  srl          s1, a6, a0
                  slt          s5, gp, a5
                  lbu          s4, 475(t3)
                  sb           ra, -344(t3)
                  lb           sp, 512(t3)
                  sb           a0, 512(t3)
                  auipc        gp, 19929
                  srli         s7, a6, 39
                  lbu          t2, -141(t3)
                  lbu          zero, 742(t3)
                  lbu          a2, -181(t3)
                  lb           ra, -181(t3)
                  lb           a1, 1140(t3)
                  addi         s1, ra, 13
                  lbu          s0, 564(t3)
                  lb           a6, 300(t3)
                  sb           gp, 1235(t3) #end riscv_load_store_hazard_instr_stream_1
                  la           sp, region_0+470 #start riscv_load_store_rand_instr_stream_2
                  lbu          t0, 1085(sp)
                  nop
                  sltu         t2, zero, s11
                  addw         s6, s3, s6
                  sw           t6, -390(sp)
                  xori         t2, a4, 313
                  sub          gp, a7, gp
                  sb           t0, 577(sp)
                  sltiu        s6, ra, 1311
                  lui          a1, 475928
                  xor          gp, t2, t0
                  slliw        ra, zero, 19
                  srl          s10, t0, a5
                  sltu         s11, t4, s4
                  addiw        s9, t6, 1064
                  srl          a3, t4, s9
                  lhu          s5, 104(sp)
                  auipc        a0, 892553
                  lw           s6, -26(sp)
                  sb           s7, 135(sp)
                  sb           t3, 573(sp)
                  addi         t3, ra, -606
                  srlw         s10, s9, a0
                  srli         a4, s0, 21
                  lb           a6, -79(sp)
                  nop
                  subw         a2, s8, a2
                  srli         ra, s10, 9
                  sb           t6, 829(sp)
                  lui          s0, 277166
                  sh           t6, 534(sp)
                  srli         t2, t3, 47
                  sb           s10, 1265(sp)
                  auipc        t1, 343016
                  or           t3, s0, t6
                  add          a3, s7, a4
                  lb           t1, 589(sp) #end riscv_load_store_rand_instr_stream_2
                  la           sp, region_0+961 #start riscv_load_store_hazard_instr_stream_2
                  sraw         zero, t0, ra
                  sb           t4, -16(sp)
                  addiw        s4, gp, 1048
                  lhu          s2, 1(sp)
                  lb           s4, 16(sp)
                  lbu          t2, 16(sp)
                  lh           gp, -3(sp)
                  lbu          a6, -3(sp)
                  sb           s1, -3(sp)
                  lbu          s4, -3(sp)
                  srli         a3, a5, 17
                  sh           a0, -3(sp)
                  lb           ra, 2(sp)
                  lbu          zero, 10(sp)
                  sb           s9, -8(sp)
                  lh           t1, -7(sp)
                  sb           a7, -7(sp)
                  lbu          t3, -7(sp)
                  sb           s11, 16(sp)
                  lb           s7, 15(sp)
                  sh           a5, 1(sp) #end riscv_load_store_hazard_instr_stream_2
                  bgeu         s3, t2, 1f
1:                ori          s9, t5, 1139
                  ori          t3, t4, -1723
                  xor          s3, a4, s7
                  auipc        t1, 233780
                  srlw         a1, a7, t4
                  bgeu         t0, s6, 15f
                  addw         a3, gp, s2
                  sra          a3, t2, s5
                  addiw        s7, s8, 1840
                  bge          a0, gp, 20f
                  slti         t5, ra, 362
                  or           a1, s5, tp
                  addi         a6, tp, 667
                  nop
15:               srl          t6, t5, sp
                  srli         gp, a4, 61
                  or           a4, s9, sp
                  addi         t2, s2, 1725
                  slt          s9, s1, zero
20:               sltu         s5, sp, s7
                  beq          t0, a6, 24f
                  add          s11, a2, t4
                  ori          s6, s10, -1566
24:               sllw         a6, a7, s4
                  bge          s9, sp, 35f
                  beq          t6, t6, 27f
27:               bgeu         a7, tp, 44f
                  nop
                  srliw        ra, s3, 19
                  sraw         s9, t0, s7
                  slti         a1, s5, -1892
                  subw         s5, t3, s8
                  sll          a3, t6, s10
                  subw         s10, s9, s5
35:               addi         a7, s4, -2041
                  blt          a4, t0, 53f
                  sllw         s1, a3, sp
                  xori         ra, a1, 955
                  ori          t6, s11, 890
                  blt          a1, zero, 49f
                  addi         s7, s5, -1107
                  bltu         ra, zero, 44f
                  add          t5, s1, t0
44:               srlw         t5, s3, s11
                  sllw         t0, ra, gp
                  sltu         s5, t1, s11
                  blt          s9, t4, 48f
48:               bltu         t5, s0, 63f
49:               or           gp, ra, t1
                  bgeu         s2, a6, 70f
                  slt          a4, gp, s3
                  srai         t3, a6, 54
53:               addw         s9, s1, ra
                  ori          gp, s11, -1155
                  slt          s6, s0, a7
                  bgeu         s1, a4, 57f
57:               srliw        s5, t2, 31
                  slt          t1, s11, t2
                  addw         s11, t1, zero
                  sraw         t1, t4, a6
                  subw         s1, t5, s11
                  lui          sp, 14115
                  la           a0, sub_3
                  subw         t4, zero, s8
                  addi         a0, a0, 1
                  srlw         t6, a6, a1
                  sllw         sp, t1, t1
                  addi         t2, s7, 675
                  addiw        s1, a5, 1918
sub_1_j3:         jalr         t5, a0, -1 #jump sub_1 -> sub_3
63:               sraw         s1, s7, s7
                  sll          t0, zero, t3
                  sltu         t1, s5, t6
                  srl          s2, a5, t4
                  sraiw        a1, a5, 1
                  beq          t0, t6, 81f
                  sltiu        a0, a6, 943
70:               slti         s1, a1, 1607
                  srl          a6, s9, a4
                  auipc        s6, 524406
                  srlw         zero, s0, a6
                  addw         sp, sp, gp
                  sll          s4, a2, sp
                  sltu         s0, t3, gp
                  xor          s10, a7, a0
                  ori          sp, s1, 1833
                  sll          a4, a3, s4
                  subw         gp, a2, a7
81:               ori          t1, t6, 1645
                  slti         s3, s0, 324
                  sltu         s10, s8, a6
                  nop
                  subw         s5, a7, t4
                  xori         s10, a1, 1959
                  add          s3, gp, t5
                  nop
                  slt          sp, a1, s9
                  bgeu         a1, s9, 97f
                  bge          t5, s1, 106f
                  srlw         s1, zero, t4
                  nop
                  srai         sp, ra, 46
                  slt          s11, s5, a5
                  slti         t6, a0, -30
97:               bltu         s8, s8, 105f
                  addw         s1, t0, gp
                  lui          t0, 700411
                  slt          s10, s0, s9
                  or           sp, t5, zero
                  sub          s1, t0, s7
                  or           t6, t3, s8
                  sllw         gp, gp, t4
105:              blt          tp, t6, 120f
106:              or           s5, s4, t3
                  xor          a3, a5, a2
                  addw         s3, a4, t6
                  sllw         s10, a1, a2
                  subw         s11, a6, t3
                  slt          zero, s9, t5
                  bgeu         t5, s3, 128f
                  xori         a7, t3, 901
                  subw         t2, a4, t1
                  srlw         t6, s3, a4
                  xori         t4, s6, -140
                  slli         sp, s10, 17
                  sub          a0, s6, s5
                  sllw         t6, s7, a4
120:              sub          t5, t3, t2
                  srai         s10, s6, 25
                  nop
                  addi         s10, a3, -806
                  bge          s11, s5, 139f
                  nop
                  addiw        a2, t0, -1256
                  srai         s7, s1, 44
128:              sraw         s1, a2, a0
                  addw         a7, s0, t3
                  xori         a3, a5, 1991
                  bge          t5, a0, 145f
                  sll          gp, zero, s11
                  or           a7, s11, t1
                  sra          t4, s11, s1
                  bltu         t1, s11, 155f
                  slli         s5, a2, 61
                  sra          a3, s1, t4
                  sub          s11, a6, sp
139:              ori          a7, a3, -1373
                  addw         t3, t4, a4
                  xor          s6, s11, sp
                  sltiu        s1, s2, -110
                  add          a7, s6, a5
                  auipc        s0, 230726
145:              srliw        t2, a3, 25
                  slli         t6, s7, 29
                  blt          s10, a2, 167f
                  ori          sp, s4, -1198
                  slliw        s11, s9, 2
                  subw         s0, t4, t5
                  addiw        s6, t1, -1885
                  slti         a0, s4, -1031
                  and          t4, s10, a1
                  bgeu         a0, s11, 156f
155:              sltu         t0, t6, s6
156:              sltu         s10, t0, s1
                  auipc        a1, 389473
                  srliw        a2, t2, 28
                  nop
                  srl          s5, t1, a4
                  beq          a0, ra, 177f
                  bge          t3, zero, 168f
                  srai         sp, a0, 12
                  sltiu        zero, t1, 1704
                  srlw         a0, ra, s11
                  addi         a4, t5, 763
167:              sltiu        sp, tp, -1998
168:              bne          tp, s2, 177f
                  srl          a1, s4, s1
                  srli         t4, t5, 36
                  bltu         t0, ra, 175f
                  sra          a2, s2, s7
                  or           zero, a4, s0
                  add          zero, s1, s9
175:              srl          a0, zero, t2
                  or           s5, zero, sp
177:              slli         a6, t3, 19
                  sra          a3, t2, a4
                  srai         ra, t2, 20
                  xor          a7, a1, a5
                  srai         s7, s0, 61
                  nop
                  ld           t5, 8(a5)
                  sll          t4, s9, s10
                  addi         a5, a5, 88
                  andi         zero, t6, 1442
                  xori         s6, t5, -1450
                  sltu         s6, a7, s8
410:              addi x21, x30, 1
410:              jalr x21, x21, 0
sub_3:            addiw        t1, s3, 1250
                  addi         a5, a5, -80
                  auipc        t0, 848115
                  xori         t2, a4, 487
                  sraiw        a0, zero, 30
                  sd           t5, 8(a5)
                  sraiw        a6, s8, 11
                  srliw        s10, a4, 15
                  srlw         s2, t2, a3
                  nop
                  slti         s3, s10, 970
                  la           t3, region_1+1091 #start riscv_load_store_rand_instr_stream_4
                  lbu          s7, 6(t3)
                  sb           t4, 12(t3)
                  lbu          t6, -10(t3)
                  slliw        t5, t3, 17
                  sb           s0, 3(t3)
                  lbu          a7, 12(t3)
                  ori          a4, s8, 1924
                  sraiw        t6, t5, 5
                  srlw         s1, t0, a0
                  add          s2, s0, s7
                  lbu          s7, -16(t3)
                  addi         s6, ra, 1382
                  lbu          gp, -10(t3)
                  or           t0, t6, s6
                  sltu         s7, sp, s7
                  nop
                  xori         s6, s10, -507
                  lb           a0, 8(t3)
                  srl          s4, tp, s4
                  nop
                  sb           ra, -13(t3)
                  sb           t3, -3(t3)
                  addiw        a3, s2, 680
                  sd           s1, -3(t3)
                  lhu          s0, -15(t3)
                  sllw         s1, t0, s5
                  xori         s5, t5, 142
                  auipc        zero, 332421
                  lhu          a1, -5(t3)
                  lbu          t4, 12(t3)
                  xor          s6, t3, t3
                  lbu          s4, -6(t3)
                  lbu          a7, 14(t3)
                  lh           a6, 11(t3)
                  lb           ra, 13(t3)
                  andi         s9, s4, -1103
                  sll          a0, a0, s5
                  lb           t4, -9(t3)
                  slliw        s7, a6, 27
                  slti         zero, a4, -280
                  lb           a2, 6(t3)
                  sraw         s11, t4, zero
                  auipc        t4, 241632
                  sraw         s0, s3, s9
                  and          t0, t0, tp
                  sb           t0, 1(t3)
                  lb           t5, -9(t3)
                  lb           a4, -14(t3) #end riscv_load_store_rand_instr_stream_4
                  la           sp, region_0+125 #start riscv_load_store_rand_instr_stream_8
                  lui          t0, 68300
                  sra          gp, s7, sp
                  srli         t5, s9, 40
                  lbu          s2, 12(sp)
                  ori          s4, a5, 1701
                  nop
                  sb           gp, 62(sp)
                  srai         s11, s9, 54
                  lui          a1, 110544
                  lui          s9, 850381
                  lbu          s11, 18(sp)
                  sb           s3, 24(sp)
                  srl          s1, zero, a3
                  lbu          a4, 24(sp)
                  lb           s5, 12(sp)
                  lui          s7, 916755
                  addi         s2, s1, -923
                  srlw         s2, t3, a5
                  sllw         s2, s4, tp
                  srai         zero, s2, 26
                  lb           t3, -34(sp)
                  slt          s6, a2, t0
                  lbu          zero, -28(sp)
                  lb           t2, -24(sp)
                  lb           t6, 13(sp)
                  lb           t0, 33(sp)
                  sb           tp, -54(sp)
                  sb           a6, 58(sp)
                  srai         gp, s6, 22
                  lb           s2, 7(sp)
                  sb           s9, 36(sp)
                  srl          a4, a4, s3
                  slt          a6, a1, t2
                  xor          t5, s2, a4
                  sub          t6, t1, a0
                  lbu          a4, -14(sp)
                  lh           s3, 53(sp)
                  sraiw        s4, s4, 31
                  lh           s7, 5(sp)
                  sltiu        s2, s2, -1453
                  srai         ra, s0, 1
                  xori         t2, t3, 1671
                  sra          t4, s3, s4
                  sw           t0, 63(sp)
                  lb           a1, 24(sp)
                  or           zero, t1, a0
                  add          a6, a4, s3
                  lbu          t5, 10(sp)
                  sraiw        a6, s11, 3
                  lb           s6, -46(sp) #end riscv_load_store_rand_instr_stream_8
                  la           a0, region_0+367 #start riscv_load_store_hazard_instr_stream_9
                  sw           t3, 1(a0)
                  lh           s2, 1(a0)
                  sw           s7, 1(a0)
                  sd           a1, 1(a0)
                  sw           zero, 1(a0)
                  sra          s2, t5, s4
                  xor          s11, s4, a1
                  nop
                  slt          s0, ra, a4
                  sw           s11, 1(a0)
                  lb           s3, 1(a0)
                  sllw         t1, s8, t1
                  lhu          t1, 1(a0)
                  lbu          sp, 1(a0)
                  ld           s0, 1(a0)
                  lh           a6, 1(a0) #end riscv_load_store_hazard_instr_stream_9
                  la           sp, region_1+422 #start riscv_load_store_hazard_instr_stream_6
                  andi         s5, t6, -115
                  sub          s6, a1, s6
                  sll          a4, s0, a6
                  sb           s6, -88(sp)
                  ori          t6, s8, -1705
                  sh           a0, 468(sp)
                  lhu          a2, 468(sp)
                  lhu          t5, 468(sp)
                  lb           ra, -285(sp)
                  lb           s5, -285(sp)
                  lbu          t1, 1266(sp)
                  lw           a7, 1266(sp)
                  xori         a7, a3, 437
                  sh           s11, 1266(sp)
                  sb           s7, 384(sp)
                  lhu          t4, 384(sp)
                  lw           s4, 878(sp)
                  sb           s1, -93(sp)
                  lh           a7, 258(sp)
                  or           t1, s11, s10
                  sb           s7, 382(sp) #end riscv_load_store_hazard_instr_stream_6
                  la           sp, region_0+1110 #start riscv_load_store_rand_instr_stream_0
                  slli         s2, a3, 15
                  sltu         t6, gp, s6
                  and          t0, t6, sp
                  lb           s1, 581(sp)
                  xori         t1, tp, -736
                  addiw        t4, a1, 1186
                  slli         gp, s9, 39
                  slliw        t5, a2, 21
                  sra          t0, s2, ra
                  or           t4, t4, gp
                  lw           t5, 18(sp)
                  sb           s10, 303(sp)
                  lbu          s10, -1063(sp)
                  lb           s4, -399(sp)
                  lb           a7, -779(sp)
                  lhu          a3, 352(sp)
                  addw         t4, t5, a0
                  sraiw        s7, gp, 19
                  sub          s2, tp, s11
                  sltiu        t1, s2, 223
                  slt          t5, a2, s10
                  sb           a3, 753(sp)
                  lw           a7, 518(sp)
                  lb           s2, 401(sp)
                  srlw         t5, zero, t1
                  lh           s1, 518(sp)
                  auipc        s7, 744030
                  sra          t3, t5, a4
                  sllw         a1, a2, s11
                  xori         ra, s3, -98
                  xor          a7, s11, a0
                  ld           s11, -286(sp)
                  sh           gp, -844(sp)
                  sb           t5, 256(sp)
                  ori          t3, a3, 1761
                  nop
                  sraw         s3, s7, s0
                  sh           ra, 820(sp)
                  add          a2, ra, sp
                  slliw        s11, a4, 31
                  lh           s0, -696(sp)
                  addi         t6, t4, 1139
                  sw           s7, 282(sp)
                  addi         t0, s9, 1739
                  ld           s10, -294(sp)
                  nop
                  lb           s1, -889(sp) #end riscv_load_store_rand_instr_stream_0
                  la           ra, region_0+1825 #start riscv_load_store_rand_instr_stream_5
                  sraw         a7, a4, s10
                  slt          s2, t2, s4
                  lui          t2, 125623
                  auipc        a3, 476641
                  lh           t4, 117(ra)
                  lb           a7, -1816(ra)
                  sltiu        s9, s2, 856
                  sllw         s3, ra, a4
                  and          a7, s0, s2
                  addiw        a6, s10, -1196
                  sltu         a6, a7, t2
                  sb           a0, -667(ra)
                  auipc        s1, 31509
                  lb           t6, -550(ra)
                  lbu          a4, -756(ra)
                  lb           a6, -524(ra)
                  sraw         t3, a6, s9
                  slti         t2, a2, -1970
                  sltiu        s3, gp, 537
                  lh           s7, -1011(ra)
                  sraiw        s4, ra, 17
                  sraw         s2, s10, s5
                  lb           a0, -540(ra)
                  addi         t1, sp, 14
                  addiw        t3, ra, -1472
                  ori          gp, s1, 781
                  addw         s2, t1, s9
                  sb           a0, -1298(ra)
                  addiw        a6, a6, -792
                  subw         s7, s9, ra
                  srlw         t5, gp, s3
                  slt          a3, s5, s0
                  lb           s5, -560(ra)
                  xori         s3, s2, 1150
                  lui          t3, 335764
                  lbu          s9, -1740(ra)
                  sw           zero, 139(ra)
                  sb           t1, -577(ra) #end riscv_load_store_rand_instr_stream_5
                  la           sp, region_1+492 #start riscv_load_store_rand_instr_stream_2
                  sllw         gp, t2, gp
                  lh           ra, -50(sp)
                  xor          gp, t4, a4
                  lb           a6, 62(sp)
                  lb           s11, 1(sp)
                  lbu          s11, 63(sp)
                  ld           s1, 60(sp)
                  sb           s9, -45(sp)
                  slli         a1, s8, 11
                  sllw         a3, a7, a4
                  lb           s3, 26(sp)
                  lbu          t0, -3(sp)
                  sh           tp, 58(sp)
                  slli         a2, t0, 31
                  addi         s2, s2, 31
                  srli         s4, a0, 35
                  slli         a0, zero, 42
                  slt          t2, t0, s1
                  lbu          s2, 43(sp)
                  sb           sp, -8(sp)
                  lb           t5, -35(sp)
                  lb           s1, -62(sp)
                  xori         s7, t3, 863
                  sllw         s1, sp, t0
                  sh           t3, -30(sp)
                  lbu          s11, -3(sp)
                  sb           tp, -16(sp)
                  lbu          s0, 9(sp)
                  or           s9, a4, a2
                  lb           a2, 27(sp)
                  lb           t1, 32(sp)
                  addw         s6, s9, s1
                  sb           t2, 61(sp) #end riscv_load_store_rand_instr_stream_2
                  la           t5, region_1+442 #start load_store_instr_stream_1
                  la           a2, region_1+1790 #start load_store_instr_stream_0
                  lb           t6, 15(t5)
                  lbu          a3, 199(a2)
                  la           ra, region_1+1120 #start load_store_instr_stream_2
                  lh           a4, -50(ra)
                  lbu          s7, -1(a2)
                  lbu          s5, -153(ra)
                  lh           s0, 28(a2)
                  sd           s4, 48(ra)
                  lbu          s5, -197(a2)
                  lbu          t1, 186(ra)
                  sh           s10, 4(t5)
                  lh           a4, -40(ra)
                  lbu          s1, 193(a2)
                  lbu          a0, -16(t5)
                  lbu          s3, 53(a2)
                  lb           t0, 91(ra)
                  sb           s1, -3(t5)
                  lbu          s3, 101(a2)
                  sb           gp, -132(ra)
                  lb           a3, 147(a2)
                  lb           t6, 10(t5)
                  lb           t1, -97(ra)
                  lb           a4, 116(ra) #end load_store_instr_stream_2
                  lbu          s11, -149(a2)
                  lb           t6, -12(t5) #end load_store_instr_stream_1
                  lb           s7, 66(a2) #end load_store_instr_stream_0
                  la           t1, region_0+406 #start riscv_load_store_rand_instr_stream_3
                  sb           s4, 99(t1)
                  sra          zero, s2, s7
                  lb           s0, -8(t1)
                  lhu          t3, -232(t1)
                  lb           a1, 167(t1)
                  lbu          s4, -15(t1)
                  lb           s9, 129(t1)
                  sb           s10, 43(t1)
                  sraiw        ra, s9, 25
                  srl          a4, s6, a6
                  add          s1, a3, s6
                  sltu         t4, s1, t0
                  slt          s5, t4, a6
                  slti         t2, a4, -1625
                  sb           s10, 119(t1)
                  lh           sp, -80(t1)
                  lbu          s11, 205(t1)
                  sb           s7, -98(t1)
                  lbu          s11, 73(t1)
                  sb           s1, 99(t1)
                  lb           s11, 16(t1)
                  sw           a3, -118(t1)
                  sb           a3, -55(t1)
                  srli         zero, t1, 42
                  sd           a5, 186(t1)
                  lb           s10, -208(t1)
                  lbu          a1, -45(t1)
                  lb           gp, -37(t1)
                  lbu          s3, -237(t1)
                  sh           s0, -218(t1)
                  sh           s11, -30(t1)
                  sra          a1, t6, tp
                  srlw         gp, t1, a0
                  sb           a2, 145(t1)
                  lh           t3, 138(t1) #end riscv_load_store_rand_instr_stream_3
                  la           a3, region_1+76 #start riscv_load_store_hazard_instr_stream_7
                  sb           s10, 837(a3)
                  lbu          s4, 837(a3)
                  sub          a0, a3, s6
                  or           s2, s6, s8
                  sb           a4, 149(a3)
                  lh           s1, 252(a3)
                  lb           s2, 1570(a3)
                  lb           a0, 489(a3)
                  sh           a4, -30(a3)
                  sh           s11, 210(a3)
                  lbu          s11, 1243(a3)
                  lbu          a7, 1243(a3)
                  lhu          t5, 1112(a3)
                  lh           t0, 1526(a3)
                  sb           s6, 617(a3)
                  lbu          ra, 623(a3)
                  lbu          a4, 623(a3) #end riscv_load_store_hazard_instr_stream_7
                  la           t2, region_0+1653 #start load_store_instr_stream_1
                  la           ra, region_0+1643 #start load_store_instr_stream_2
                  la           t4, region_0+1500 #start load_store_instr_stream_0
                  la           gp, region_0+384 #start load_store_instr_stream_3
                  lbu          a4, 0(t2)
                  lbu          s9, -100(ra)
                  lw           s9, -15(ra)
                  lwu          s3, 3(t2)
                  lbu          s11, -32(t4)
                  lh           s11, 11(t2)
                  sd           t3, 253(ra)
                  lb           s5, -216(ra)
                  lb           a3, 9(gp)
                  lw           s4, -40(t4)
                  lb           a3, 29(gp)
                  sb           a1, 14(t2)
                  sb           a4, 25(t4)
                  lbu          sp, 50(gp)
                  sh           a1, 7(t2)
                  sb           s3, -214(ra)
                  lbu          s10, 45(t4)
                  lbu          a0, -48(gp)
                  sw           sp, 16(t4)
                  lbu          sp, -37(t4)
                  lbu          a2, 48(gp)
                  lbu          s7, -13(t2)
                  lb           t3, 19(gp) #end load_store_instr_stream_3
                  lb           t6, -234(ra)
                  lbu          s10, 2(t2)
                  lbu          t1, 4(t2) #end load_store_instr_stream_1
                  lh           a2, 39(ra)
                  sh           a0, 32(t4)
                  lbu          t5, 100(ra) #end load_store_instr_stream_2
                  lbu          a1, -48(t4) #end load_store_instr_stream_0
                  la           s11, region_1+277 #start riscv_load_store_hazard_instr_stream_8
                  sb           s4, 193(s11)
                  slti         s6, t4, 987
                  ori          t0, s7, -705
                  lh           t6, 193(s11)
                  sb           t0, 253(s11)
                  sb           s2, 56(s11)
                  lbu          s1, -136(s11)
                  lbu          gp, -136(s11)
                  lbu          a6, 224(s11)
                  lb           zero, 224(s11)
                  addw         a2, a2, a2
                  sraw         a6, a7, s4
                  lbu          a6, 104(s11)
                  sb           s5, 104(s11)
                  lbu          t1, -248(s11)
                  sd           t1, 131(s11)
                  xor          ra, s5, a1
                  lhu          s7, 131(s11)
                  subw         a3, a5, s10
                  lb           a0, -73(s11)
                  lh           sp, -223(s11) #end riscv_load_store_hazard_instr_stream_8
                  la           sp, region_0+492 #start riscv_load_store_hazard_instr_stream_2
                  sb           s5, -31(sp)
                  lb           s2, -31(sp)
                  sb           s1, -31(sp)
                  sb           a0, -3(sp)
                  lb           s1, -3(sp)
                  lui          a2, 98430
                  lb           s3, -41(sp)
                  sb           t2, -15(sp)
                  addi         t5, s3, -1745
                  lb           s2, -15(sp)
                  sllw         ra, a6, s6
                  sub          s9, zero, s3
                  lbu          s10, -15(sp)
                  lbu          t2, -44(sp)
                  slt          ra, tp, s7
                  lbu          a4, 41(sp)
                  lbu          t1, -11(sp)
                  lb           a0, -11(sp)
                  lb           t2, -11(sp)
                  lhu          a3, -38(sp)
                  ori          gp, s7, -289
                  lbu          s9, 13(sp) #end riscv_load_store_hazard_instr_stream_2
                  la           t2, region_1+533 #start riscv_load_store_hazard_instr_stream_1
                  sb           s2, 20(t2)
                  sb           a3, 20(t2)
                  lb           a3, 20(t2)
                  sb           s2, 1444(t2)
                  lhu          t4, 385(t2)
                  sraw         s2, a3, zero
                  lbu          s6, 826(t2)
                  sub          a2, t0, s2
                  sb           gp, 826(t2)
                  sh           gp, 47(t2)
                  lbu          s3, 588(t2)
                  sb           s8, 588(t2)
                  sb           ra, -204(t2)
                  subw         a4, t3, s1
                  sh           t6, 277(t2)
                  lbu          a4, 277(t2)
                  lh           s2, 279(t2)
                  addiw        sp, t2, -1202
                  sb           zero, 279(t2)
                  lbu          s0, 863(t2)
                  and          a4, s3, sp
                  sb           t3, 1059(t2)
                  lb           t5, 1390(t2)
                  lbu          s1, 1390(t2)
                  sh           a3, 463(t2) #end riscv_load_store_hazard_instr_stream_1
                  la           s6, region_1+1813 #start riscv_load_store_hazard_instr_stream_10
                  slli         a7, t5, 62
                  lbu          t4, 9(s6)
                  srliw        s1, s10, 28
                  lbu          s9, 9(s6)
                  lh           s2, 9(s6)
                  slt          a7, s6, tp
                  sh           a1, 9(s6)
                  lbu          t1, 9(s6)
                  sh           a1, -9(s6)
                  lh           s1, -9(s6)
                  sll          s4, t5, ra
                  slli         a4, a2, 36
                  lbu          zero, -9(s6)
                  sw           a1, -9(s6)
                  sb           t6, -6(s6)
                  auipc        s9, 795228
                  sraw         a7, t1, s7
                  lbu          t5, -6(s6)
                  lw           t1, 11(s6)
                  lw           t0, 11(s6) #end riscv_load_store_hazard_instr_stream_10
                  la           ra, region_1+596 #start load_store_instr_stream_0
                  la           t0, region_1+1095 #start load_store_instr_stream_2
                  lh           s0, -32(ra)
                  la           s9, region_1+186 #start load_store_instr_stream_3
                  sb           s1, -233(ra)
                  la           t3, region_1+221 #start load_store_instr_stream_1
                  sb           zero, -152(t0)
                  lb           t4, -15(t3)
                  lb           s5, -77(ra)
                  lb           a4, -65(s9)
                  sh           s1, 328(ra)
                  lb           s0, 901(ra)
                  lbu          t5, -208(t0)
                  lbu          s10, -206(t0)
                  lbu          s4, -4(t3)
                  lbu          t5, 551(ra)
                  sb           sp, 253(ra)
                  sb           a2, -51(t3)
                  lhu          a0, -136(s9)
                  sb           s1, 436(ra)
                  lb           t6, 143(s9)
                  sb           s10, -64(t3)
                  lhu          sp, -81(t0)
                  sw           s7, -58(s9)
                  lbu          s10, 541(ra)
                  lb           t5, 78(t0) #end load_store_instr_stream_2
                  lbu          a7, 151(s9) #end load_store_instr_stream_3
                  sb           s2, -17(t3) #end load_store_instr_stream_1
                  lbu          a6, 489(ra) #end load_store_instr_stream_0
                  la           sp, region_1+358 #start riscv_load_store_hazard_instr_stream_3
                  sb           a2, 225(sp)
                  sb           a1, -219(sp)
                  sraw         a1, t0, a6
                  lbu          s0, -219(sp)
                  sb           s10, -219(sp)
                  sb           s7, -219(sp)
                  lb           t2, -219(sp)
                  sb           t5, -219(sp)
                  lb           t2, -219(sp)
                  sb           a7, 13(sp)
                  lbu          a3, 13(sp) #end riscv_load_store_hazard_instr_stream_3
                  la           t0, region_0+1645 #start riscv_load_store_rand_instr_stream_6
                  srli         a3, tp, 7
                  srai         a2, t0, 56
                  sltiu        t2, tp, -1869
                  sh           a6, -7(t0)
                  lb           s1, 5(t0)
                  sll          s7, t2, s0
                  lb           t5, 1(t0)
                  sb           t4, -13(t0)
                  xor          t3, a2, s1
                  sb           a4, 4(t0)
                  lb           t4, 6(t0)
                  sb           t2, -4(t0)
                  sh           t0, -7(t0)
                  slt          s2, a6, s8
                  sw           t3, 3(t0)
                  lbu          s3, -6(t0)
                  sltu         s5, s3, a6
                  add          a2, s8, t4
                  sh           s10, 13(t0)
                  nop
                  xor          s11, s1, s2
                  sraiw        s11, t6, 21
                  lbu          gp, 15(t0)
                  srl          s11, a6, s6
                  auipc        a2, 545153
                  srai         s6, tp, 15
                  sb           s7, 14(t0)
                  lb           s9, -7(t0)
                  lb           t4, 14(t0)
                  lbu          gp, 13(t0)
                  addiw        a3, t1, -1843
                  lb           s11, 12(t0)
                  lh           t2, -3(t0)
                  lb           sp, 16(t0)
                  slli         t2, t4, 48
                  xori         a3, s4, 425
                  sh           t3, -15(t0)
                  andi         gp, s4, -137
                  sltu         a3, a6, t3
                  lb           s1, 2(t0)
                  lh           gp, -15(t0) #end riscv_load_store_rand_instr_stream_6
                  la           gp, region_0+510 #start riscv_load_store_rand_instr_stream_9
                  sra          t6, a4, t3
                  xor          a1, s7, t6
                  lb           a2, -6(gp)
                  sh           s2, 16(gp)
                  slt          t1, a6, zero
                  lhu          t5, 6(gp)
                  lb           ra, 15(gp)
                  lb           a4, -15(gp)
                  lbu          a6, 10(gp)
                  srli         t1, a4, 11
                  sltu         a6, s11, t5
                  lw           a1, 14(gp)
                  auipc        s10, 695588
                  sra          a0, s6, ra
                  lhu          s4, 0(gp)
                  sb           a3, -1(gp)
                  lbu          t5, 7(gp)
                  lb           a6, 8(gp)
                  sltiu        s1, gp, 540
                  ori          ra, s1, -459
                  srliw        sp, s6, 11
                  lb           s11, -13(gp)
                  addw         s3, s3, a1
                  add          a1, a3, a6
                  addiw        a0, a0, -435
                  slti         s6, s2, 1926
                  sb           zero, 0(gp)
                  lb           s7, 13(gp)
                  slt          s4, zero, a2
                  sh           s1, -6(gp)
                  addw         a2, a7, ra
                  ori          s7, t5, 379
                  lbu          a7, -13(gp)
                  lw           t4, -2(gp)
                  lb           a6, -3(gp)
                  subw         sp, ra, t4
                  addiw        s4, a3, 265
                  auipc        t1, 444227
                  xori         t0, a2, -439
                  lbu          s5, 11(gp)
                  sllw         s11, sp, s2
                  sh           gp, 16(gp)
                  and          zero, a7, s6
                  xori         s4, a6, 1497
                  sb           t3, -9(gp)
                  sb           s10, -13(gp) #end riscv_load_store_rand_instr_stream_9
                  la           ra, region_0+1361 #start riscv_load_store_hazard_instr_stream_0
                  sb           a5, -2(ra)
                  lb           s9, -2(ra)
                  lb           s1, -6(ra)
                  lbu          a1, -6(ra)
                  sb           a3, -6(ra)
                  lb           gp, -6(ra)
                  lwu          sp, 7(ra)
                  sb           a7, 16(ra)
                  lw           s4, -5(ra)
                  lh           s1, -5(ra)
                  sh           s10, -5(ra)
                  lh           a4, -5(ra)
                  lh           t3, -5(ra)
                  lb           a6, -11(ra)
                  lui          a6, 470602
                  lui          s4, 488580
                  sb           a5, -11(ra)
                  lbu          s10, -11(ra)
                  add          s0, s11, s0
                  addi         s10, t2, -1954
                  lb           zero, -11(ra) #end riscv_load_store_hazard_instr_stream_0
                  la           a2, region_1+1304 #start load_store_instr_stream_2
                  la           t1, region_1+1675 #start load_store_instr_stream_0
                  lh           t5, -59(t1)
                  la           s10, region_1+857 #start load_store_instr_stream_1
                  lb           ra, 684(s10)
                  lbu          s9, 20(t1)
                  lh           gp, 2(a2)
                  sb           tp, 44(t1)
                  lb           s0, 515(s10)
                  lb           s7, -27(s10)
                  lb           s5, 56(t1)
                  sb           ra, 424(s10)
                  lbu          a4, -672(s10)
                  lb           t5, 132(s10)
                  sw           a6, -12(a2)
                  lbu          a0, 40(t1)
                  sb           t6, -15(a2)
                  lbu          s2, -61(t1)
                  lw           a3, 8(a2)
                  lh           s11, -6(a2) #end load_store_instr_stream_2
                  sb           s1, 130(s10)
                  sb           s7, 3(t1)
                  lhu          ra, -717(s10) #end load_store_instr_stream_1
                  lw           zero, 17(t1) #end load_store_instr_stream_0
                  la           s9, region_1+588 #start riscv_load_store_rand_instr_stream_7
                  subw         s3, t2, gp
                  sb           s6, 1(s9)
                  lbu          a2, 5(s9)
                  xori         t2, t2, 55
                  lbu          a4, 14(s9)
                  auipc        t6, 712411
                  lhu          t0, -2(s9)
                  sb           t0, 11(s9)
                  lbu          t4, -11(s9)
                  lb           a2, -1(s9)
                  lbu          a1, 3(s9)
                  srai         s5, tp, 37
                  lbu          ra, -15(s9)
                  xori         s7, t4, 410
                  lb           t0, -7(s9)
                  lbu          gp, 9(s9)
                  and          s5, s3, t2
                  sb           s9, 9(s9)
                  lhu          a4, 12(s9)
                  sra          t4, t0, s2
                  xor          a3, a0, s0
                  sd           s1, 12(s9)
                  sub          s6, t1, a0
                  nop
                  lb           s1, -13(s9)
                  lh           zero, -12(s9)
                  sb           tp, -4(s9)
                  xor          t5, s5, s4
                  sub          a4, t1, s0
                  sb           t2, -5(s9)
                  or           s6, tp, s3
                  lb           t4, -13(s9)
                  srlw         t6, t1, a4
                  sb           t3, 7(s9)
                  lb           gp, -10(s9) #end riscv_load_store_rand_instr_stream_7
                  la           a4, region_0+1607 #start riscv_load_store_rand_instr_stream_1
                  xori         s11, a1, -1293
                  lbu          sp, -22(a4)
                  srliw        s5, t1, 13
                  lb           zero, 19(a4)
                  and          s4, gp, s8
                  lbu          s10, -26(a4)
                  lbu          t1, 38(a4)
                  ori          t3, a0, -1001
                  slti         ra, t5, 861
                  sh           s9, 43(a4)
                  slli         s7, a2, 52
                  and          s11, t3, s3
                  slti         t1, s4, -1890
                  add          zero, a0, a7
                  sb           a6, 30(a4)
                  add          ra, ra, s10
                  sb           s11, -30(a4)
                  srliw        s5, t5, 27
                  lhu          a7, -1(a4)
                  xor          t1, t1, s3
                  sb           s7, -8(a4)
                  lb           s1, -42(a4)
                  lb           s0, 6(a4)
                  sll          t6, s5, a3
                  lh           a0, -29(a4)
                  sraw         s5, a2, gp
                  srli         t0, ra, 37
                  slli         a2, a2, 23
                  ld           t0, -15(a4)
                  srliw        a1, a4, 15
                  lui          t1, 798835
                  auipc        t0, 9288
                  sb           s3, -60(a4)
                  slt          t1, a3, t2
                  addw         s6, a4, t3
                  lbu          zero, 23(a4)
                  lh           a0, 29(a4)
                  srliw        t5, a6, 7
                  sb           s4, 27(a4)
                  srai         s10, t6, 2
                  lb           a3, 9(a4)
                  lbu          s2, 22(a4)
                  sraiw        s9, s4, 10
                  xor          s0, s6, s11
                  lbu          s4, 39(a4)
                  srlw         s3, a0, t1
                  srl          s9, a0, s3
                  lhu          a1, 35(a4)
                  sraiw        s11, a5, 6
                  srli         t3, t1, 48
                  lbu          ra, 4(a4)
                  xori         s4, zero, -1027
                  lbu          t0, -46(a4) #end riscv_load_store_rand_instr_stream_1
                  la           sp, region_1+905 #start riscv_load_store_hazard_instr_stream_4
                  lh           s4, 9(sp)
                  sb           t2, 9(sp)
                  add          s1, s6, s4
                  lbu          s7, -12(sp)
                  sra          s9, s9, t5
                  sb           tp, -12(sp)
                  lbu          s10, -12(sp)
                  sltiu        s7, a7, 369
                  lbu          t3, -12(sp)
                  lbu          s4, 4(sp)
                  lb           s4, 4(sp)
                  lbu          t5, 4(sp)
                  and          t6, s7, a7
                  lb           s11, 4(sp)
                  lbu          t3, 5(sp)
                  lh           s3, 5(sp)
                  lb           s11, 6(sp)
                  lb           s5, 6(sp)
                  lb           a7, 6(sp)
                  sb           s3, 6(sp)
                  sb           ra, 6(sp)
                  xor          a7, a3, s10
                  lbu          s6, 6(sp) #end riscv_load_store_hazard_instr_stream_4
                  la           s1, region_0+714 #start riscv_load_store_hazard_instr_stream_5
                  lb           s7, 280(s1)
                  lhu          ra, 280(s1)
                  lhu          a0, 280(s1)
                  lh           zero, 280(s1)
                  lh           s2, 280(s1)
                  lhu          gp, 280(s1)
                  sb           t2, 280(s1)
                  sb           s7, 280(s1)
                  sb           s9, 280(s1)
                  lui          s5, 23682
                  lb           a0, 280(s1)
                  lh           t1, 280(s1)
                  lh           t2, 280(s1)
                  xor          s3, a3, a0
                  sb           s11, 280(s1)
                  sb           s0, 280(s1)
                  sh           a7, 280(s1) #end riscv_load_store_hazard_instr_stream_5
                  la           t0, region_0+1788 #start riscv_load_store_rand_instr_stream_10
                  sltiu        s7, t3, -1978
                  sb           s3, -13(t0)
                  sb           s11, -311(t0)
                  auipc        a4, 9168
                  nop
                  srlw         a3, t3, s2
                  lbu          s10, -1559(t0)
                  srai         a4, t2, 15
                  lbu          s7, -597(t0)
                  or           a7, a7, tp
                  and          s2, t1, t6
                  sraiw        zero, a4, 19
                  lwu          s10, -60(t0)
                  srli         a2, s7, 30
                  lb           t1, -1124(t0)
                  lui          t1, 18490
                  srliw        s6, t0, 15
                  lb           t3, -287(t0)
                  sh           t1, -1170(t0)
                  addw         s11, s0, t6
                  sub          s1, t1, a5
                  addw         s1, a1, s7
                  lh           s9, -998(t0)
                  lbu          s1, -114(t0)
                  ld           zero, -1484(t0)
                  sra          t6, s3, t1
                  sraw         s1, s5, s5
                  lbu          s1, -529(t0)
                  sw           a1, 20(t0)
                  lh           t2, -1022(t0)
                  sb           s10, 6(t0)
                  srliw        s1, s9, 4
                  lh           ra, -1610(t0)
                  addw         t5, a5, a6
                  nop
                  lui          s4, 632647
                  ori          s2, zero, 319
                  sraiw        s1, a2, 21
                  sb           a1, -1427(t0)
                  srlw         a0, s10, s6
                  or           a1, tp, s2
                  sb           s7, -1185(t0)
                  sw           s8, -224(t0)
                  lhu          a3, -94(t0)
                  sraiw        s6, a4, 16
                  sb           a2, -1751(t0)
                  lb           s9, -1300(t0)
                  and          s0, a3, a7
                  lbu          a6, -1710(t0)
                  srl          t1, tp, s9
                  lb           s7, -581(t0)
                  sh           s0, -844(t0) #end riscv_load_store_rand_instr_stream_10
                  la           a1, region_1+1871 #start load_store_instr_stream_0
                  lbu          s5, 51(a1)
                  la           a0, region_1+176 #start load_store_instr_stream_2
                  lb           s6, -112(a1)
                  sb           s8, -186(a1)
                  la           t6, region_1+1915 #start load_store_instr_stream_1
                  lbu          t1, -14(a1)
                  sb           s3, -14(a0)
                  sb           t1, -1220(t6)
                  sw           sp, 65(a1)
                  lbu          t1, -1392(t6)
                  sh           a1, -6(a0)
                  lh           s10, 10(a0)
                  lh           s11, 12(a0)
                  lbu          t1, 13(a0)
                  lb           s2, -799(t6)
                  lbu          gp, 9(a0)
                  lb           s3, -52(a1)
                  sh           a7, 4(a0)
                  lb           s5, 4(a0)
                  sb           a5, -1070(t6)
                  lh           s1, -16(a0)
                  sh           t1, -147(t6) #end load_store_instr_stream_1
                  lbu          t1, -13(a0) #end load_store_instr_stream_2
                  sh           t4, -115(a1) #end load_store_instr_stream_0
                  or           gp, s9, t3
                  xor          s9, s7, a3
                  blt          s11, a1, 10f
                  srl          a3, s1, s0
                  subw         s9, t2, t3
                  ori          t5, t4, 494
                  slli         s11, a7, 54
                  subw         s0, a1, s5
                  slli         a6, t4, 19
                  xori         s1, s1, 183
10:               andi         t5, t3, -321
                  sllw         s3, t1, s7
                  slti         s9, t6, 1575
                  sllw         zero, ra, a0
                  auipc        s5, 310455
                  andi         s9, t6, -485
                  srli         t6, s2, 53
                  srli         s9, t6, 61
                  bne          a6, a4, 35f
                  and          s1, a0, s10
                  sll          s7, a3, a5
                  srlw         t1, sp, s0
                  add          t3, a4, t4
                  nop
                  slt          s0, t1, a3
                  nop
                  or           t2, s0, t4
                  and          s5, a7, s7
                  sltiu        s2, s0, 465
                  srliw        s4, a4, 3
                  nop
                  andi         a6, zero, 266
                  sub          s1, tp, s8
                  sub          gp, t2, s6
                  sraw         s11, ra, a6
35:               srliw        s5, t5, 18
                  addw         a7, s4, a7
                  nop
                  slli         t1, a7, 55
                  lui          ra, 533755
                  xori         a7, a5, 1227
                  srl          t0, a7, s4
                  addiw        s6, s4, -126
                  bge          a4, ra, 45f
                  xor          s4, a1, s7
45:               auipc        s6, 725453
                  srliw        zero, a3, 20
                  bltu         a2, a0, 53f
                  sltu         s6, tp, t5
                  xor          s7, s4, sp
                  srliw        a1, s5, 4
                  beq          s8, a6, 52f
52:               sub          a0, t5, a1
53:               sll          a4, t3, s2
                  or           t5, a7, a3
                  bltu         a2, s2, 58f
                  srai         a7, a6, 5
                  nop
58:               addw         ra, sp, ra
                  sra          t4, s2, a1
                  sraiw        gp, t6, 9
                  bge          s0, tp, 77f
                  bge          s9, s7, 71f
                  bltu         t2, s7, 80f
                  sll          t6, a6, s8
                  add          zero, a7, t5
                  or           a6, a6, t6
                  bgeu         s0, zero, 86f
                  slliw        t3, s5, 9
                  beq          s5, sp, 73f
                  srlw         s4, t5, t6
71:               blt          a5, a6, 90f
                  ori          a2, s3, 1900
73:               auipc        s4, 190303
                  ori          a4, s1, -1738
                  srai         t1, s8, 38
                  sltiu        s10, s0, -1184
77:               nop
                  andi         sp, t2, 80
                  sll          s10, a7, s1
80:               slti         a0, ra, -1823
                  srai         sp, s11, 55
                  and          s5, s3, gp
                  and          s10, a5, s3
                  slti         s3, t1, -1053
                  nop
86:               srli         gp, s5, 61
                  bgeu         t3, t6, 104f
                  and          a3, t2, s9
                  slt          s6, ra, t4
90:               slli         a3, a3, 41
                  xor          a4, gp, s7
                  srai         s1, s4, 61
                  and          s9, s9, s0
                  nop
                  srli         s5, a3, 18
                  add          t1, s1, t6
                  slli         a1, a4, 0
                  sraw         a6, s9, s8
                  bltu         s10, t4, 113f
                  or           t5, s0, s2
                  bge          a6, a4, 119f
                  srlw         s2, s10, t0
                  sraw         s9, s6, a6
104:              lui          s10, 559883
                  auipc        s1, 805121
                  bge          s3, s3, 123f
                  srl          zero, t6, s4
                  sllw         sp, t2, a2
                  bltu         s11, s8, 126f
                  sltiu        s3, a4, 461
                  addw         a2, a0, s7
                  bge          a6, s2, 124f
113:              slli         s7, t2, 13
                  slti         zero, zero, 70
                  sllw         a6, t0, a0
                  xor          s9, s7, t5
                  sraiw        t1, s11, 7
                  sltu         gp, s4, a0
119:              sraw         s1, s6, t5
                  beq          s11, s7, 123f
                  srl          s1, s1, t0
                  add          a0, a5, ra
123:              subw         a7, t4, a7
124:              beq          ra, a5, 127f
                  or           s3, s3, a6
126:              blt          s3, sp, 132f
127:              sllw         t5, zero, t6
                  ori          t6, a3, 116
                  slli         s11, s10, 56
                  beq          t1, s1, 144f
                  andi         a7, a3, -461
132:              addi         sp, a7, 1455
                  sltiu        sp, s8, -657
                  addi         t2, a1, -329
                  bne          a1, zero, 143f
                  sltiu        a1, s5, 562
                  slliw        t0, a0, 1
                  lui          s5, 225593
                  srai         s5, t2, 35
                  slli         s5, a6, 62
                  auipc        s2, 517888
                  auipc        s2, 782689
143:              lui          s2, 365779
144:              sll          a2, t2, t5
                  sraiw        s4, s4, 20
                  srliw        a7, zero, 17
                  bge          t0, s5, 159f
                  blt          a1, s3, 159f
                  bne          t2, s8, 160f
                  addi         s5, s8, 1094
                  srl          a3, s9, s10
                  slliw        s5, a2, 13
                  sraw         s9, s7, a0
                  sraw         a2, t5, s11
                  addi         gp, a2, 1594
                  bgeu         s2, a0, 173f
                  andi         a3, s9, 1683
                  or           a3, t3, t5
159:              xori         t4, t0, -1416
160:              srliw        sp, t3, 24
                  sra          s2, tp, s11
                  or           a1, s6, s2
                  bne          s3, s5, 165f
                  sllw         ra, s7, zero
165:              add          t3, s6, a2
                  or           gp, s6, a4
                  andi         s5, t4, -1694
                  sltiu        s9, s8, -1156
                  sraiw        a2, a4, 29
                  beq          a3, s2, 188f
                  bne          s3, s6, 186f
                  lui          sp, 945217
173:              addw         a7, tp, a5
                  blt          s5, s7, 183f
                  sltiu        s3, ra, -1704
                  sraw         t5, a2, a3
                  ori          s10, a2, 1368
                  bltu         t1, t0, 194f
                  add          a2, a6, sp
                  sllw         gp, s7, gp
                  xor          s5, a2, s2
                  addi         t4, s5, 14
183:              sraw         t2, s4, s4
                  sll          t4, zero, t3
                  slti         t5, a3, 1699
186:              lui          t2, 884885
                  ori          s3, t1, 320
188:              xor          gp, s3, s0
                  bgeu         a4, sp, 206f
                  bgeu         a3, s2, 196f
                  sllw         s6, s5, s10
                  srl          s6, s10, s10
                  srliw        s5, a6, 10
194:              subw         a2, t0, s2
                  sra          s9, a2, gp
196:              slliw        a6, t2, 2
                  slli         s5, a4, 53
                  sraiw        s10, s10, 30
                  bgeu         a7, a3, 216f
                  sltiu        t2, t3, 1914
                  sraiw        a3, s7, 6
                  bgeu         t3, t0, 219f
                  nop
                  addiw        a4, t5, -214
                  sllw         t0, tp, s8
206:              addw         a3, t6, zero
                  sltiu        s9, t0, -1821
                  xori         a7, a6, -1880
                  addiw        t1, a7, 841
                  addw         t2, t5, t3
                  sra          s5, zero, s1
                  xori         a3, a6, -487
                  bgeu         s1, s11, 230f
                  sll          a7, a5, s2
                  subw         t6, a6, zero
216:              or           s11, a7, gp
                  beq          s5, a3, 225f
                  auipc        a3, 386022
219:              srlw         t4, s6, t4
                  srai         ra, t0, 63
                  or           a3, t3, sp
                  andi         a4, s9, 134
                  or           t5, s10, a2
                  slt          gp, s2, ra
225:              or           a1, a7, a3
                  beq          gp, t1, 228f
                  nop
228:              slt          s10, s9, a6
                  ori          s1, tp, -546
230:              beq          s5, t5, 236f
                  srai         t5, a1, 30
                  slli         t1, s1, 5
                  nop
                  subw         t0, zero, s1
                  addw         t4, t6, s0
236:              andi         t5, s6, 1471
                  beq          t5, t3, 241f
                  xori         t5, s0, 1895
                  nop
                  bne          gp, t1, 258f
241:              sra          a7, ra, a7
                  xori         a7, t2, -2033
                  beq          s8, a2, 254f
                  slti         s11, t2, -1448
                  slli         a7, tp, 35
                  ori          t1, t0, -1024
                  sraw         t5, a3, s1
                  bltu         zero, zero, 250f
                  auipc        ra, 910626
250:              srli         a1, zero, 11
                  nop
                  srai         s11, t5, 44
                  bne          s9, t1, 272f
254:              sraiw        t2, t0, 22
                  lui          t2, 550809
                  sraw         a4, t6, a3
                  lui          s1, 435733
258:              or           s2, a4, a7
                  xori         s6, a4, 71
                  srli         s5, t6, 36
                  or           t0, a3, zero
                  sll          a0, t2, s6
                  srl          a2, s4, s8
                  addiw        s7, s11, -443
                  xor          s5, s0, a0
                  lui          s2, 432381
                  add          s10, s1, t1
                  srliw        s10, s0, 10
                  srai         a0, s8, 21
                  slliw        a7, s0, 17
                  or           s1, s2, s6
272:              bgeu         t0, a7, 286f
                  ori          a0, t3, -1583
                  sub          t2, t2, a0
                  sltu         t5, s9, tp
                  sraiw        a0, ra, 26
                  sraiw        a3, s11, 15
                  sraw         s9, s4, a2
                  nop
                  srl          ra, tp, t6
                  sraiw        t6, tp, 27
                  srlw         a6, s3, ra
                  lui          t3, 261572
                  sltiu        a7, s4, -1340
                  subw         a7, a3, s0
286:              sra          t0, a0, t6
                  subw         s6, a5, tp
                  addw         s0, s8, s9
                  ori          zero, t3, -574
                  addw         a6, s3, s0
                  beq          t3, s0, 299f
                  bltu         s9, s7, 309f
                  bne          s11, t6, 308f
                  srli         s5, a6, 37
                  slti         a7, t5, 765
                  xori         t6, a7, 1853
                  srliw        gp, gp, 9
                  addiw        s9, a0, 74
299:              add          t1, s0, a4
                  xor          t3, s2, a4
                  sltu         s5, s9, t3
                  blt          s6, s8, 314f
                  srli         s7, s4, 37
                  sltu         t0, s2, s2
                  sllw         t5, s7, zero
                  addi         s0, ra, -589
                  lui          a6, 797821
308:              srliw        gp, a1, 17
309:              srliw        s2, a6, 30
                  subw         t4, a5, s11
                  andi         zero, tp, -1627
                  nop
                  srli         t5, a7, 5
314:              sub          t5, gp, a6
                  add          a2, t6, a2
                  bgeu         a7, a1, 330f
                  bne          s1, s6, 320f
                  add          s4, s9, t1
                  sra          t3, a3, t2
320:              addi         t1, t1, -1456
                  srli         a0, t3, 14
                  xor          a0, sp, s5
                  sub          a0, t2, gp
                  addiw        s10, t0, -1931
                  srl          t2, s5, s10
                  bgeu         s0, t1, 338f
                  sltiu        a2, s10, -565
                  add          t2, zero, t2
                  slti         a4, a5, 1295
330:              and          t0, s1, tp
                  addw         s3, s7, s4
                  ori          s5, s1, -436
                  addw         s5, a5, s6
                  bne          ra, s3, 337f
                  nop
                  andi         sp, a6, 617
337:              xor          s6, a1, t6
338:              auipc        s6, 805596
                  bge          ra, t6, 340f
340:              and          s2, a3, s11
                  slt          t6, gp, a6
                  sltu         s7, gp, s2
                  ori          s6, t6, 1713
                  addw         s10, s5, s9
                  slliw        a3, zero, 16
                  addi         a7, t5, -1655
                  nop
                  nop
                  subw         t5, s1, a1
                  ori          a6, t5, 1642
                  srlw         a1, a1, s7
                  sub          s1, ra, gp
                  bltu         s8, a7, 356f
                  xor          s6, a6, s0
                  nop
356:              sraw         s0, t3, s1
                  lui          t2, 619205
                  or           s10, t0, t0
                  srai         gp, a4, 20
                  xor          t6, a1, t6
                  blt          s1, s6, 372f
                  and          s6, a3, ra
                  subw         sp, t2, a5
                  subw         s10, a0, s1
                  bne          a0, t6, 384f
                  slli         s7, a1, 53
                  slt          s3, t2, s9
                  sllw         t2, t2, t2
                  xor          a6, gp, t2
                  addiw        gp, t5, 902
                  bne          tp, s5, 388f
372:              sra          t1, t5, t2
                  srli         s5, a7, 12
                  add          t6, t4, s0
                  bge          s6, s3, 393f
                  addi         t3, gp, -1732
                  sraw         zero, s7, ra
                  add          t1, t3, tp
                  sraw         s7, t3, s4
                  srl          s0, a5, s3
                  srai         t3, s8, 43
                  bne          a0, a3, 390f
                  auipc        a7, 445566
384:              blt          s5, s3, 387f
                  beq          s6, gp, 402f
                  sltiu        s10, t2, 986
387:              xor          t4, t4, t5
388:              slt          t5, s10, s9
                  sltu         a7, zero, s1
390:              sraw         a4, a0, s6
                  and          s5, a6, zero
                  slt          a7, t6, ra
393:              beq          a3, ra, 410f
                  sllw         sp, tp, s11
                  srl          s3, a6, s1
                  srl          s1, s1, t4
                  nop
                  blt          s1, a5, 414f
                  sraiw        s4, a4, 10
                  srai         zero, a4, 40
                  sll          s3, a7, s6
402:              or           sp, a6, sp
                  sraw         a3, a0, sp
                  slti         s10, a1, -270
                  srai         a2, a7, 42
                  srli         gp, t5, 29
                  add          s2, a3, s1
                  bne          t3, s7, 411f
                  srai         s10, t6, 53
410:              sraiw        gp, ra, 11
411:              srlw         s6, a5, t6
                  srlw         a0, zero, a6
                  lui          a7, 309476
414:              addi         zero, s9, -1185
                  addiw        s5, t0, 1793
                  addiw        a3, t0, -1254
                  sll          t2, t2, a0
                  sltiu        s2, tp, 770
                  srliw        s10, t5, 0
                  addiw        s7, s4, -269
                  bgeu         zero, zero, 423f
                  xor          a6, s9, t2
423:              beq          t4, t6, 427f
                  srli         t3, a4, 59
                  ori          s11, s8, 1965
                  xori         a7, s2, -2005
427:              sltiu        s2, s11, -915
                  sltu         t2, s4, s9
                  nop
                  blt          t0, t2, 431f
431:              blt          t0, a2, 449f
                  srlw         t1, tp, s10
                  xori         a6, t3, -497
                  addw         s6, a6, s2
                  xori         s7, ra, 1967
                  srai         a3, t5, 20
                  srliw        s0, tp, 31
                  bgeu         t2, s5, 457f
                  subw         a7, tp, a3
                  andi         t4, s9, 778
                  slt          s6, s5, gp
                  xor          t2, s3, s11
                  sub          s1, a6, s2
                  srlw         s11, t6, tp
                  sub          gp, a2, s7
                  slliw        a3, tp, 15
                  auipc        a0, 463964
                  slti         t0, a2, 320
449:              add          t6, s2, s4
                  slt          s4, a0, s9
                  slliw        t3, t5, 2
                  nop
                  sra          s7, a2, a7
                  slli         s3, t5, 22
                  sll          a7, s5, t6
                  bgeu         s7, a4, 473f
457:              xor          ra, s5, s0
                  srl          a3, t3, a2
                  or           a0, s10, s5
                  srlw         s11, s10, tp
                  andi         t3, tp, 308
                  srli         s7, gp, 41
                  sll          t1, s0, s8
                  addw         s6, s2, s1
                  srl          ra, s6, a2
                  auipc        s6, 1045489
                  bltu         a6, gp, 479f
                  srl          t4, s3, a7
                  srai         t5, t3, 48
                  slli         t2, ra, 11
                  sra          a6, s7, t1
                  addiw        a3, s9, -937
473:              srli         s7, tp, 63
                  blt          a6, s9, 488f
                  sltu         s5, s4, s2
                  beq          gp, t0, 490f
                  subw         a6, ra, a7
                  srai         a1, tp, 23
479:              srl          t1, s7, a2
                  slt          s10, tp, a0
                  addw         t2, s1, a5
                  nop
                  srli         a6, t1, 19
                  srai         s7, zero, 13
                  addiw        t6, s1, 1811
                  bge          a7, t1, 497f
                  addiw        t6, a2, -797
488:              slt          s11, zero, t2
                  srli         s9, t3, 34
490:              slti         gp, a3, -2012
                  srai         s1, a6, 29
                  bne          t0, t5, 509f
                  addi         s5, s3, 1273
                  srliw        a6, t6, 24
                  add          s4, t4, a3
                  slti         a4, a7, 1492
497:              add          s5, a6, sp
                  bne          a7, s3, 515f
                  sltu         s10, ra, s10
                  blt          gp, gp, 506f
                  and          zero, sp, ra
                  blt          zero, a4, 508f
                  bgeu         zero, s9, 521f
                  addi         a4, a3, -228
                  slti         s4, a6, 867
506:              srli         sp, zero, 57
                  sll          s0, s7, t0
508:              srliw        s7, s10, 1
509:              blt          ra, s10, 524f
                  sltiu        s7, t0, -1612
                  subw         a2, a5, a0
                  bne          s10, s9, 514f
                  bne          s5, a4, 516f
514:              add          s7, s10, a1
515:              andi         t3, tp, -1831
516:              addi         s5, s8, 1093
                  lui          gp, 965301
                  nop
                  sraw         s7, s8, gp
                  srai         ra, t6, 3
521:              xor          s9, ra, a7
                  srl          s6, s5, a2
                  bltu         s8, s10, 540f
524:              auipc        s3, 937263
                  sraiw        a2, s7, 6
                  srliw        sp, s8, 15
                  srli         a0, t2, 33
                  sra          t0, a7, s11
                  subw         t3, t6, t2
                  subw         t1, s3, a2
                  bgeu         zero, s10, 542f
                  bgeu         s8, t6, 544f
                  srai         t5, s1, 30
                  addi         a3, t2, -1883
                  addiw        a7, s0, 600
                  sltiu        gp, a1, -1080
                  sll          a3, sp, s2
                  subw         a0, t4, s4
                  bltu         s7, a2, 558f
540:              and          s3, t2, s8
                  subw         a0, zero, t3
542:              subw         t1, s8, t2
                  addw         t5, t0, a0
544:              slt          a4, a0, s11
                  addi         t3, t0, -410
                  slti         gp, t6, -57
                  srl          t1, t4, s1
                  bge          s4, a5, 557f
                  bne          a4, gp, 557f
                  xor          t1, gp, a2
                  blt          t0, s5, 563f
                  sll          s10, t2, ra
                  addw         s0, s0, s3
                  sraiw        s7, s2, 12
                  sra          t4, gp, t3
                  sraw         t1, t4, a5
557:              slt          s3, s11, s2
558:              add          s2, t0, s10
                  srlw         s5, a6, t4
                  slti         a1, s4, 1082
                  sraw         s7, t5, a1
                  or           sp, t5, a0
563:              slliw        a7, t1, 28
                  bgeu         a4, a4, 580f
                  sltu         a1, s7, s2
                  beq          s3, a6, 577f
                  ori          t5, s0, -875
                  addi         s7, a6, 1406
                  blt          t1, s9, 578f
                  slt          a2, t2, s8
                  sllw         t3, a2, a2
                  slt          s0, t6, a2
                  add          gp, a0, t6
                  bltu         s4, s3, 580f
                  bne          t1, gp, 580f
                  sltiu        s1, s8, -818
577:              bne          a0, t6, 580f
578:              xor          s0, s10, s8
                  srlw         s1, a1, t2
580:              or           t5, s7, t0
                  andi         s11, s10, 1177
                  srl          s11, s11, s5
                  ld           t5, 8(a5)
                  sllw         a0, t6, t3
                  nop
                  addi         a5, a5, 80
                  lui          a3, 1039805
                  slli         a3, s4, 35
1454:             addi x28, x30, 1
1454:             jalr x28, x28, 0
sub_2:            and          ra, t3, s10
                  bne          t0, ra, sub_2_stack_p
                  srliw        t3, t1, 22
sub_2_stack_p:    addi         a5, a5, -32
                  sltiu        ra, sp, -797
                  sd           t5, 8(a5)
                  addw         sp, tp, s2
                  srai         s9, a0, 34
                  add          s4, s3, a6
                  subw         gp, ra, t4
                  sraiw        s11, a2, 26
                  slt          t1, zero, t1
                  srliw        s3, zero, 8
                  sllw         gp, t0, a4
                  addi         s6, s8, 134
                  addiw        t5, s2, 1172
                  auipc        a4, 967659
sub_2_j4:         jal          t5, sub_3 #jump sub_2 -> sub_3
                  la           s6, region_0+199 #start riscv_load_store_hazard_instr_stream_0
                  lh           s4, -163(s6)
                  lh           s5, -163(s6)
                  sraiw        s11, a4, 7
                  lh           t1, -3(s6)
                  sb           s6, 160(s6)
                  auipc        a6, 783080
                  lwu          s1, 209(s6)
                  lbu          t1, -27(s6)
                  lb           gp, -27(s6)
                  sh           t3, 191(s6)
                  lhu          s0, 205(s6)
                  sb           a0, 205(s6)
                  lbu          s5, 229(s6)
                  sw           a4, 229(s6)
                  addiw        t4, gp, -1925
                  lbu          s5, -169(s6)
                  lh           a0, 35(s6)
                  slt          t0, t3, s3
                  sraiw        s7, s6, 1
                  lhu          t0, 35(s6)
                  lh           t3, 57(s6)
                  lbu          s11, 121(s6)
                  lb           ra, 122(s6) #end riscv_load_store_hazard_instr_stream_0
                  la           s4, region_0+1070 #start riscv_load_store_rand_instr_stream_0
                  lb           s9, 63(s4)
                  sub          t4, a5, s5
                  addiw        t0, t0, 149
                  sub          ra, sp, s8
                  addi         ra, gp, -142
                  lh           t5, -42(s4)
                  sb           t5, 11(s4)
                  lhu          s0, 58(s4)
                  sh           t2, 4(s4)
                  lbu          s3, 13(s4)
                  sb           a6, -59(s4)
                  sltu         t2, s5, a5
                  lbu          sp, -29(s4)
                  srai         s7, a7, 9
                  addi         s6, a0, -1176
                  add          t2, s5, s0
                  lb           s5, -13(s4)
                  slt          s7, a4, s2
                  sb           t1, -57(s4)
                  lbu          a3, 62(s4)
                  sll          a1, s10, a4
                  subw         s9, s2, s9
                  and          t3, s2, s10
                  add          sp, a1, s2
                  andi         s11, t4, -1161
                  addw         t4, t3, s3
                  lwu          s9, 50(s4)
                  sub          a0, t0, t0
                  lh           s1, -18(s4)
                  srl          s9, s8, s2
                  sra          zero, a4, t2
                  srl          t0, s5, t0
                  sub          a3, a1, s4
                  lbu          s1, 50(s4)
                  xor          t5, s7, s4
                  lb           gp, 34(s4)
                  addw         s0, a5, a0
                  lb           a4, -10(s4)
                  lbu          zero, 5(s4)
                  lbu          t5, -64(s4)
                  lbu          t5, 5(s4)
                  sltu         t3, tp, t6
                  lbu          a1, -34(s4)
                  auipc        a1, 619349
                  sb           s9, -11(s4)
                  lbu          t1, -39(s4)
                  sb           ra, -16(s4)
                  srai         s1, s5, 9
                  sb           s5, -55(s4)
                  sb           s10, 25(s4)
                  addi         t3, gp, 87
                  sw           a4, -10(s4)
                  nop
                  sllw         zero, a2, s7
                  lbu          a7, 6(s4)
                  sub          zero, t4, s1
                  andi         a7, s9, 208
                  ld           a6, 2(s4)
                  lb           a6, -37(s4) #end riscv_load_store_rand_instr_stream_0
                  sltu         t4, ra, a3
                  slt          gp, a1, s8
                  sll          t4, s4, a5
                  bge          a4, a5, 5f
                  xor          a3, s8, t1
5:                ori          zero, s7, -1213
                  andi         zero, s5, 1990
                  or           t6, s6, s9
                  subw         t1, s8, sp
                  slliw        t6, t0, 25
                  sll          gp, zero, a0
                  addiw        s5, a6, -15
                  xor          t2, a4, a4
                  nop
                  sraiw        a0, t6, 17
                  xori         gp, s10, 1810
                  addiw        s9, s8, -793
                  srliw        s4, zero, 3
                  lui          s3, 446200
                  xor          t5, a2, s10
                  xor          ra, s4, a0
                  srl          t1, a4, a3
                  addw         zero, s0, gp
                  bne          s8, s4, 39f
                  or           t1, s1, t6
                  addi         s7, t3, -1752
                  bgeu         s2, a2, 34f
                  sllw         s0, a3, a5
                  and          a3, a5, tp
                  addiw        s10, ra, 714
                  sltiu        a1, a3, -1159
                  sltiu        a4, a3, -322
                  subw         a7, a4, s0
                  addi         t5, t5, 1608
34:               subw         t6, t3, s2
                  slt          s1, a3, a5
                  auipc        a0, 790053
                  addw         a0, gp, t2
                  xori         t2, a1, 1316
39:               sltu         s3, s6, t0
                  lui          a7, 49272
                  auipc        a2, 628829
                  sll          s11, s9, t1
                  slti         s6, t6, -1917
                  subw         s11, a3, a0
                  subw         zero, s3, t6
                  slti         a2, t6, -1420
                  sltiu        t2, a6, 1729
                  bgeu         t0, t3, 53f
                  xor          s9, s6, gp
                  addw         t0, s0, s8
                  slti         t0, t3, 1574
                  auipc        t6, 754093
53:               addw         a3, a1, s10
                  sltu         s1, tp, tp
                  ld           t5, 8(a5)
                  andi         t4, s6, -20
                  srli         s5, t2, 20
                  auipc        s5, 922768
                  sraw         s5, s1, a2
                  addi         a5, a5, 32
                  addi         s5, ra, -997
                  or           t1, sp, s1
                  add          s7, s8, a6
                  sltu         a0, tp, s6
167:              addi x18, x30, 1
167:              jalr x18, x18, 0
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
                  addi x24, x24, -4
                  sd  x15, (x24)
                  add x15, x24, zero
                  addi x15, x15, -256
                  sd  x1, 8(x15)
                  sd  x2, 16(x15)
                  sd  x3, 24(x15)
                  sd  x4, 32(x15)
                  sd  x5, 40(x15)
                  sd  x6, 48(x15)
                  sd  x7, 56(x15)
                  sd  x8, 64(x15)
                  sd  x9, 72(x15)
                  sd  x10, 80(x15)
                  sd  x11, 88(x15)
                  sd  x12, 96(x15)
                  sd  x13, 104(x15)
                  sd  x14, 112(x15)
                  sd  x15, 120(x15)
                  sd  x16, 128(x15)
                  sd  x17, 136(x15)
                  sd  x18, 144(x15)
                  sd  x19, 152(x15)
                  sd  x20, 160(x15)
                  sd  x21, 168(x15)
                  sd  x22, 176(x15)
                  sd  x23, 184(x15)
                  sd  x24, 192(x15)
                  sd  x25, 200(x15)
                  sd  x26, 208(x15)
                  sd  x27, 216(x15)
                  sd  x28, 224(x15)
                  sd  x29, 232(x15)
                  sd  x30, 240(x15)
                  sd  x31, 248(x15)
                  add x24, x15, zero
                  csrr x29, 0x300 # MSTATUS
                  csrr x29, 0x342 # MCAUSE
                  srli x29, x29, 63
                  bne x29, x0, mmode_intr_handler

mmode_exception_handler:
                  csrr x29, 0x341 # MEPC
                  csrr x29, 0x342 # MCAUSE
                  li x11, 0x3 # BREAKPOINT
                  beq x29, x11, ebreak_handler
                  li x11, 0x8 # ECALL_UMODE
                  beq x29, x11, ecall_handler
                  li x11, 0x9 # ECALL_SMODE
                  beq x29, x11, ecall_handler
                  li x11, 0xb # ECALL_MMODE
                  beq x29, x11, ecall_handler
                  li x11, 0x1
                  beq x29, x11, instr_fault_handler
                  li x11, 0x5
                  beq x29, x11, load_fault_handler
                  li x11, 0x7
                  beq x29, x11, store_fault_handler
                  li x11, 0xc
                  beq x29, x11, pt_fault_handler
                  li x11, 0xd
                  beq x29, x11, pt_fault_handler
                  li x11, 0xf
                  beq x29, x11, pt_fault_handler
                  li x11, 0x2 # ILLEGAL_INSTRUCTION
                  beq x29, x11, illegal_instr_handler
                  csrr x11, 0x343 # MTVAL
                  1: la x4, test_done
                  jalr x1, x4, 0

ecall_handler:    
                  la x29, _start
                  sd x0, 0(x29)
                  sd x1, 8(x29)
                  sd x2, 16(x29)
                  sd x3, 24(x29)
                  sd x4, 32(x29)
                  sd x5, 40(x29)
                  sd x6, 48(x29)
                  sd x7, 56(x29)
                  sd x8, 64(x29)
                  sd x9, 72(x29)
                  sd x10, 80(x29)
                  sd x11, 88(x29)
                  sd x12, 96(x29)
                  sd x13, 104(x29)
                  sd x14, 112(x29)
                  sd x15, 120(x29)
                  sd x16, 128(x29)
                  sd x17, 136(x29)
                  sd x18, 144(x29)
                  sd x19, 152(x29)
                  sd x20, 160(x29)
                  sd x21, 168(x29)
                  sd x22, 176(x29)
                  sd x23, 184(x29)
                  sd x24, 192(x29)
                  sd x25, 200(x29)
                  sd x26, 208(x29)
                  sd x27, 216(x29)
                  sd x28, 224(x29)
                  sd x29, 232(x29)
                  sd x30, 240(x29)
                  sd x31, 248(x29)
                  la x4, write_tohost
                  jalr x0, x4, 0

instr_fault_handler:
                  add x15, x24, zero
                  ld  x1, 8(x15)
                  ld  x2, 16(x15)
                  ld  x3, 24(x15)
                  ld  x4, 32(x15)
                  ld  x5, 40(x15)
                  ld  x6, 48(x15)
                  ld  x7, 56(x15)
                  ld  x8, 64(x15)
                  ld  x9, 72(x15)
                  ld  x10, 80(x15)
                  ld  x11, 88(x15)
                  ld  x12, 96(x15)
                  ld  x13, 104(x15)
                  ld  x14, 112(x15)
                  ld  x15, 120(x15)
                  ld  x16, 128(x15)
                  ld  x17, 136(x15)
                  ld  x18, 144(x15)
                  ld  x19, 152(x15)
                  ld  x20, 160(x15)
                  ld  x21, 168(x15)
                  ld  x22, 176(x15)
                  ld  x23, 184(x15)
                  ld  x24, 192(x15)
                  ld  x25, 200(x15)
                  ld  x26, 208(x15)
                  ld  x27, 216(x15)
                  ld  x28, 224(x15)
                  ld  x29, 232(x15)
                  ld  x30, 240(x15)
                  ld  x31, 248(x15)
                  addi x15, x15, 256
                  add x24, x15, zero
                  ld  x15, (x24)
                  addi x24, x24, 4
                  mret

load_fault_handler:
                  add x15, x24, zero
                  ld  x1, 8(x15)
                  ld  x2, 16(x15)
                  ld  x3, 24(x15)
                  ld  x4, 32(x15)
                  ld  x5, 40(x15)
                  ld  x6, 48(x15)
                  ld  x7, 56(x15)
                  ld  x8, 64(x15)
                  ld  x9, 72(x15)
                  ld  x10, 80(x15)
                  ld  x11, 88(x15)
                  ld  x12, 96(x15)
                  ld  x13, 104(x15)
                  ld  x14, 112(x15)
                  ld  x15, 120(x15)
                  ld  x16, 128(x15)
                  ld  x17, 136(x15)
                  ld  x18, 144(x15)
                  ld  x19, 152(x15)
                  ld  x20, 160(x15)
                  ld  x21, 168(x15)
                  ld  x22, 176(x15)
                  ld  x23, 184(x15)
                  ld  x24, 192(x15)
                  ld  x25, 200(x15)
                  ld  x26, 208(x15)
                  ld  x27, 216(x15)
                  ld  x28, 224(x15)
                  ld  x29, 232(x15)
                  ld  x30, 240(x15)
                  ld  x31, 248(x15)
                  addi x15, x15, 256
                  add x24, x15, zero
                  ld  x15, (x24)
                  addi x24, x24, 4
                  mret

store_fault_handler:
                  add x15, x24, zero
                  ld  x1, 8(x15)
                  ld  x2, 16(x15)
                  ld  x3, 24(x15)
                  ld  x4, 32(x15)
                  ld  x5, 40(x15)
                  ld  x6, 48(x15)
                  ld  x7, 56(x15)
                  ld  x8, 64(x15)
                  ld  x9, 72(x15)
                  ld  x10, 80(x15)
                  ld  x11, 88(x15)
                  ld  x12, 96(x15)
                  ld  x13, 104(x15)
                  ld  x14, 112(x15)
                  ld  x15, 120(x15)
                  ld  x16, 128(x15)
                  ld  x17, 136(x15)
                  ld  x18, 144(x15)
                  ld  x19, 152(x15)
                  ld  x20, 160(x15)
                  ld  x21, 168(x15)
                  ld  x22, 176(x15)
                  ld  x23, 184(x15)
                  ld  x24, 192(x15)
                  ld  x25, 200(x15)
                  ld  x26, 208(x15)
                  ld  x27, 216(x15)
                  ld  x28, 224(x15)
                  ld  x29, 232(x15)
                  ld  x30, 240(x15)
                  ld  x31, 248(x15)
                  addi x15, x15, 256
                  add x24, x15, zero
                  ld  x15, (x24)
                  addi x24, x24, 4
                  mret

ebreak_handler:   
                  csrr  x29, 0x341
                  addi  x29, x29, 4
                  csrw  0x341, x29
                  add x15, x24, zero
                  ld  x1, 8(x15)
                  ld  x2, 16(x15)
                  ld  x3, 24(x15)
                  ld  x4, 32(x15)
                  ld  x5, 40(x15)
                  ld  x6, 48(x15)
                  ld  x7, 56(x15)
                  ld  x8, 64(x15)
                  ld  x9, 72(x15)
                  ld  x10, 80(x15)
                  ld  x11, 88(x15)
                  ld  x12, 96(x15)
                  ld  x13, 104(x15)
                  ld  x14, 112(x15)
                  ld  x15, 120(x15)
                  ld  x16, 128(x15)
                  ld  x17, 136(x15)
                  ld  x18, 144(x15)
                  ld  x19, 152(x15)
                  ld  x20, 160(x15)
                  ld  x21, 168(x15)
                  ld  x22, 176(x15)
                  ld  x23, 184(x15)
                  ld  x24, 192(x15)
                  ld  x25, 200(x15)
                  ld  x26, 208(x15)
                  ld  x27, 216(x15)
                  ld  x28, 224(x15)
                  ld  x29, 232(x15)
                  ld  x30, 240(x15)
                  ld  x31, 248(x15)
                  addi x15, x15, 256
                  add x24, x15, zero
                  ld  x15, (x24)
                  addi x24, x24, 4
                  mret

illegal_instr_handler:
                  csrr  x29, 0x341
                  addi  x29, x29, 4
                  csrw  0x341, x29
                  add x15, x24, zero
                  ld  x1, 8(x15)
                  ld  x2, 16(x15)
                  ld  x3, 24(x15)
                  ld  x4, 32(x15)
                  ld  x5, 40(x15)
                  ld  x6, 48(x15)
                  ld  x7, 56(x15)
                  ld  x8, 64(x15)
                  ld  x9, 72(x15)
                  ld  x10, 80(x15)
                  ld  x11, 88(x15)
                  ld  x12, 96(x15)
                  ld  x13, 104(x15)
                  ld  x14, 112(x15)
                  ld  x15, 120(x15)
                  ld  x16, 128(x15)
                  ld  x17, 136(x15)
                  ld  x18, 144(x15)
                  ld  x19, 152(x15)
                  ld  x20, 160(x15)
                  ld  x21, 168(x15)
                  ld  x22, 176(x15)
                  ld  x23, 184(x15)
                  ld  x24, 192(x15)
                  ld  x25, 200(x15)
                  ld  x26, 208(x15)
                  ld  x27, 216(x15)
                  ld  x28, 224(x15)
                  ld  x29, 232(x15)
                  ld  x30, 240(x15)
                  ld  x31, 248(x15)
                  addi x15, x15, 256
                  add x24, x15, zero
                  ld  x15, (x24)
                  addi x24, x24, 4
                  mret

pt_fault_handler: 
                  nop

.align 2
mmode_intr_handler:
                  csrr  x29, 0x300 # MSTATUS;
                  csrr  x29, 0x304 # MIE;
                  csrr  x29, 0x344 # MIP;
                  csrrc x29, 0x344, x29 # MIP;
                  add x15, x24, zero
                  ld  x1, 8(x15)
                  ld  x2, 16(x15)
                  ld  x3, 24(x15)
                  ld  x4, 32(x15)
                  ld  x5, 40(x15)
                  ld  x6, 48(x15)
                  ld  x7, 56(x15)
                  ld  x8, 64(x15)
                  ld  x9, 72(x15)
                  ld  x10, 80(x15)
                  ld  x11, 88(x15)
                  ld  x12, 96(x15)
                  ld  x13, 104(x15)
                  ld  x14, 112(x15)
                  ld  x15, 120(x15)
                  ld  x16, 128(x15)
                  ld  x17, 136(x15)
                  ld  x18, 144(x15)
                  ld  x19, 152(x15)
                  ld  x20, 160(x15)
                  ld  x21, 168(x15)
                  ld  x22, 176(x15)
                  ld  x23, 184(x15)
                  ld  x24, 192(x15)
                  ld  x25, 200(x15)
                  ld  x26, 208(x15)
                  ld  x27, 216(x15)
                  ld  x28, 224(x15)
                  ld  x29, 232(x15)
                  ld  x30, 240(x15)
                  ld  x31, 248(x15)
                  addi x15, x15, 256
                  add x24, x15, zero
                  ld  x15, (x24)
                  addi x24, x24, 4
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
