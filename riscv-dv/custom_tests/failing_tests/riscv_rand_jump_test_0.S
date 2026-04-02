.include "user_define.h"
.globl _start
.section .text
.option norvc;
_start:           
                  .include "user_init.s"
                  csrr x5, 0xf14
                  li x6, 0
                  beq x5, x6, 0f

0: la x21, h0_start
jalr x0, x21, 0
h0_start:
                  li x18, 0x8000000000001100
                  csrw 0x301, x18
kernel_sp:        
                  la x31, kernel_stack_end

trap_vec_init:    
                  la x18, mtvec_handler
                  ori x18, x18, 0
                  csrw 0x305, x18 # MTVEC

mepc_setup:       
                  la x18, init
                  csrw 0x341, x18

custom_csr_setup: 
                  nop

init_machine_mode:
                  li x18, 0x1800
                  csrw 0x300, x18 # MSTATUS
                  li x18, 0x0
                  csrw 0x304, x18 # MIE
                  mret
init:             
                  li x0, 0xfda0d162
                  li x1, 0xde9d3aa3
                  li x2, 0x80000000
                  li x3, 0x1
                  li x4, 0xe
                  li x5, 0x80000000
                  li x6, 0x80000000
                  li x7, 0x669f8dc4
                  li x8, 0x0
                  li x9, 0x0
                  li x10, 0x80000000
                  li x11, 0xff19f553
                  li x12, 0x80000000
                  li x13, 0x0
                  li x14, 0xe
                  li x15, 0x0
                  li x16, 0x6b3ef91c
                  li x17, 0x0
                  li x18, 0xf9cd7c25
                  li x19, 0xfec8f0fd
                  li x20, 0xfbbfdbc8
                  li x21, 0xa
                  li x22, 0x0
                  li x23, 0x1242226e
                  li x24, 0xd1f3e9f9
                  li x26, 0x48c84536
                  li x27, 0xe56c9a8b
                  li x28, 0xf277f237
                  li x29, 0xf9bc44f3
                  li x30, 0x80000000
                  la x25, user_stack_end
main:             la           sp, region_1+337 #start riscv_load_store_rand_instr_stream_0
                  lw           t4, 107(sp)
                  rem          s7, s7, s3
                  sh           ra, 57(sp)
                  srl          t4, s1, s1
                  sraiw        s4, t4, 6
                  lb           a5, -82(sp)
                  mulhsu       t3, s7, a0
                  lb           a1, 253(sp)
                  sltu         zero, a7, s6
                  sw           s0, -53(sp)
                  lbu          t5, 142(sp)
                  lbu          s10, -146(sp)
                  lwu          a0, 15(sp)
                  mulh         s0, t6, s8
                  lui          s7, 867459
                  sb           a6, -28(sp)
                  lb           s0, -84(sp)
                  lbu          s11, -177(sp)
                  lb           a0, 238(sp)
                  slt          t1, s7, s7
                  sb           a7, -44(sp)
                  sb           a3, -24(sp)
                  sh           tp, 109(sp)
                  and          s0, t3, t0
                  lh           s6, 73(sp)
                  div          t2, a4, a1
                  lbu          t0, -190(sp)
                  auipc        a3, 620245
                  lh           a5, 185(sp)
                  sh           s6, -113(sp)
                  lb           s1, -8(sp)
                  nop
                  lbu          s8, -230(sp)
                  add          s6, a4, a1
                  lb           gp, 242(sp)
                  lb           gp, -175(sp)
                  lh           a6, -249(sp)
                  sh           s9, -75(sp)
                  div          zero, a2, t4
                  sb           t1, 94(sp)
                  sh           s6, 165(sp)
                  slti         a1, t3, 1864
                  lb           a2, -168(sp) #end riscv_load_store_rand_instr_stream_0
                  la           gp, region_0+584 #start riscv_load_store_rand_instr_stream_2
                  srli         sp, gp, 56
                  sb           s6, 85(gp)
                  lb           t1, 251(gp)
                  lb           a3, -65(gp)
                  lwu          ra, 176(gp)
                  sllw         zero, ra, ra
                  slti         a2, a7, -366
                  lui          a4, 385416
                  sh           s2, -186(gp)
                  sb           t4, -195(gp)
                  srli         s6, a3, 26
                  sb           s5, -3(gp)
                  ori          a5, s10, -162
                  lbu          s1, -146(gp)
                  lh           t4, -242(gp)
                  andi         s1, s3, 581
                  sra          t4, t2, tp
                  slliw        t4, s1, 15
                  sh           sp, -146(gp)
                  sh           s4, -232(gp)
                  sb           sp, -61(gp)
                  sh           t1, -254(gp)
                  mul          a7, a6, a6
                  srli         sp, zero, 32
                  div          s8, s0, t2
                  slliw        s1, t6, 14
                  lb           s11, 211(gp)
                  sb           t4, -245(gp)
                  lbu          s6, 10(gp)
                  lb           sp, 203(gp) #end riscv_load_store_rand_instr_stream_2
                  la           sp, region_1+1408 #start riscv_load_store_rand_instr_stream_1
                  addi         s7, a3, 729
                  lb           ra, 15(sp)
                  lb           s6, 61(sp)
                  sh           a5, -12(sp)
                  sb           a2, 64(sp)
                  mulw         t1, t2, s0
                  srl          a0, gp, s6
                  lbu          ra, -52(sp)
                  sb           t5, 9(sp)
                  sh           a4, 36(sp)
                  lb           s7, -23(sp)
                  lb           a5, 32(sp)
                  mul          a3, s8, s6
                  sltiu        a5, s6, -1401
                  sllw         gp, s7, gp
                  lbu          t5, -3(sp)
                  sub          a0, zero, a0
                  slli         a4, s1, 48
                  lbu          s8, 27(sp)
                  sraiw        s1, t3, 26
                  lbu          s3, -59(sp)
                  divu         zero, sp, s2
                  sb           a4, -45(sp)
                  lb           t2, -23(sp)
                  sw           t4, -40(sp)
                  lbu          a0, -21(sp)
                  lbu          a1, 42(sp)
                  lbu          a0, 1(sp)
                  lb           s1, -25(sp)
                  lb           t2, -25(sp)
                  sw           s10, 56(sp)
                  sb           a2, -25(sp)
                  sb           s0, 17(sp)
                  sd           s7, -24(sp)
                  sh           sp, 58(sp) #end riscv_load_store_rand_instr_stream_1
                  sllw         s3, s7, t6
                  bne          t6, s0, 14f
                  add          t1, s7, s0
                  or           a0, a7, a5
                  rem          sp, zero, ra
                  mulhu        t4, t4, s11
                  div          a6, ra, s3
                  remuw        s1, s4, a3
                  srlw         s1, ra, t4
                  bge          s3, a6, 22f
                  srl          s3, a3, a6
                  and          s3, s9, s4
                  sltu         t5, a0, ra
                  mulh         s1, t0, a3
14:               sub          s8, s3, t0
                  lui          a7, 569637
                  nop
                  ori          s7, s1, 1285
                  srliw        a6, s3, 9
                  bgeu         s9, ra, 34f
                  and          s3, s11, s7
                  addw         t3, a2, s4
22:               addw         sp, t0, s7
                  xor          s7, a7, s5
                  mulhsu       s0, sp, s10
                  divu         zero, s1, s8
                  add          s7, a4, gp
                  mul          s0, s1, a3
                  blt          s2, s8, 44f
                  ori          t2, s5, 1253
                  mulh         a0, s4, t1
                  mul          a5, t0, s6
                  mul          a0, a4, a4
                  bge          a6, t2, 34f
34:               auipc        s7, 508165
                  bge          s3, zero, 43f
                  srliw        t4, s6, 9
                  srai         a5, a4, 63
                  sra          a5, a3, t5
                  srlw         t1, s0, s5
                  srliw        a6, ra, 6
                  mulhsu       a7, s3, t6
                  remw         s11, t1, a1
43:               bltu         a0, t6, 55f
44:               subw         tp, sp, a5
                  slt          s7, t0, a4
                  and          t2, t4, s6
                  blt          s7, s0, 52f
                  srai         s11, s8, 28
                  remu         a1, s8, t3
                  add          t2, zero, s11
                  slti         s0, sp, 1542
52:               addiw        s6, a1, -1824
                  srliw        a2, t6, 8
                  sltiu        s10, a4, 353
55:               blt          ra, a2, 74f
                  mulhsu       gp, s9, s3
                  sllw         gp, a4, s1
                  subw         a6, tp, t3
                  nop
                  rem          s10, s1, a4
                  mulhsu       t3, t3, s6
                  srl          zero, s9, t0
                  beq          tp, t4, 73f
                  slti         a4, s8, 728
                  slliw        t0, a2, 7
                  sraw         s0, zero, t0
                  and          s11, t0, zero
                  ori          a1, a6, 114
                  add          sp, s11, gp
                  div          s8, s2, s0
                  mulhu        a6, s2, zero
                  andi         s3, s7, -1860
73:               remu         s4, tp, t4
74:               bge          a7, t5, 91f
                  remuw        a7, zero, t4
                  xori         t4, t0, 1517
                  sll          t3, ra, ra
                  slliw        s4, a3, 16
                  mulhu        t1, tp, t6
                  remu         s8, a5, t1
                  bne          s4, t3, 85f
                  divu         s6, s2, sp
                  srli         t0, s1, 47
                  srl          gp, s6, a3
85:               slliw        t0, sp, 15
                  sraiw        a4, zero, 16
                  sub          t5, a3, a6
                  blt          s8, s3, 93f
                  sltu         zero, a7, s11
                  remu         t3, a1, t3
91:               addw         a3, t5, ra
                  blt          s4, t4, 98f
93:               slli         s3, a0, 54
                  bgeu         a7, s2, 102f
                  remuw        s11, zero, sp
                  addw         a6, t4, a5
                  blt          ra, a6, 107f
98:               div          t1, s9, a6
                  srliw        a5, s0, 10
                  sllw         a2, a3, s4
                  addw         s1, s7, t5
102:              and          ra, s5, a7
                  slti         a6, zero, -811
                  remw         t0, s0, s0
                  add          s10, s0, a7
                  mul          s8, t0, s3
107:              slt          a6, s2, a6
                  or           a7, a5, a4
                  srli         s7, sp, 47
                  and          s1, a1, s1
                  slti         zero, tp, 1400
                  divu         s0, s3, s11
                  blt          t5, t3, 121f
                  addi         gp, s5, -1728
                  xor          gp, s6, a1
                  mulh         s4, t4, ra
                  srlw         a1, gp, s6
                  mulh         s10, s9, t2
                  beq          s10, s3, 139f
                  sllw         s3, s5, a0
121:              srliw        a4, t5, 9
                  remuw        a1, s4, t3
                  blt          tp, a1, 136f
                  ori          tp, s7, -1648
                  addiw        a6, t2, 1883
                  bge          s7, s8, 127f
127:              srai         s11, a6, 15
                  addw         s3, tp, t3
                  bge          sp, t3, 149f
                  mul          t5, s6, s8
                  nop
                  ori          a6, a4, 1730
                  sra          zero, s1, tp
                  slli         s4, s3, 19
                  bne          t3, t5, 136f
136:              beq          t5, sp, 149f
                  add          a1, s11, sp
                  remw         t2, t4, a6
139:              nop
                  andi         a1, a4, -311
                  srli         a1, t1, 13
                  mul          zero, s9, ra
                  sraiw        sp, t3, 15
                  remw         a0, t6, gp
                  sllw         s6, t3, s4
                  sll          a7, zero, t5
                  xori         s10, s6, -1823
                  sllw         zero, s2, a2
149:              srlw         s10, s5, s1
                  div          t4, s11, tp
                  mulhu        s7, t4, a6
                  xor          a5, tp, s6
                  bge          a4, t2, 166f
                  nop
                  slti         a3, t6, -1136
                  mulh         s2, a2, a0
                  bne          s3, a0, 168f
                  slliw        t2, zero, 8
                  srai         a1, tp, 22
                  sll          s2, t1, s10
                  bgeu         s4, ra, 162f
162:              mulhsu       s4, t6, a1
                  mulh         ra, s4, t2
                  remw         s3, t0, s2
                  blt          a4, t4, 169f
166:              bne          t5, s4, 170f
                  divw         s1, a0, s6
168:              srliw        s8, t4, 2
169:              sll          s3, s10, sp
170:              andi         t1, a6, 1688
                  mulhsu       t4, ra, s11
                  mulh         a7, s1, zero
                  srlw         t5, zero, a5
                  ori          ra, a1, 1922
                  srl          tp, a5, s1
                  lui          s11, 799834
                  sltiu        s2, t2, 444
                  slliw        s2, t6, 22
                  sltiu        gp, t3, -58
                  divw         s6, t1, t6
                  mulw         s6, a0, s3
                  remu         s10, s10, sp
                  bgeu         a4, s11, 186f
                  auipc        s10, 298425
                  sraw         s10, sp, t4
186:              ori          ra, a6, -1392
                  srli         t3, t2, 13
                  addw         t5, s5, a4
                  add          t5, sp, s1
                  add          a7, t2, a6
                  bgeu         s2, t2, 198f
                  bge          gp, a2, 198f
                  srlw         s2, t1, s5
                  bltu         s3, t0, 195f
195:              sraw         t5, t0, s6
                  mulh         s10, t0, sp
                  remw         a7, a1, s2
198:              mulhsu       s10, s11, a0
                  addw         zero, a7, sp
                  bgeu         s1, s2, 207f
                  divw         a5, s11, s5
                  remu         ra, s6, s8
                  remu         a6, s4, a0
                  bgeu         ra, s4, 219f
                  slli         s0, a0, 6
                  slt          a1, ra, s10
207:              auipc        a1, 349191
                  remuw        s7, s7, a4
                  bltu         s3, s5, 217f
                  srl          a0, sp, tp
                  beq          s4, s10, 212f
212:              srliw        a7, s11, 13
                  ori          tp, a2, 826
                  slliw        tp, t4, 12
                  srai         a4, s3, 54
                  mulh         zero, s7, s1
217:              divu         t0, s5, s11
                  srai         s3, t1, 53
219:              sraw         s6, a7, ra
                  sll          s3, s6, t4
                  srli         t5, ra, 24
                  slti         a6, t4, 1266
                  auipc        a5, 470381
                  addi         gp, s0, -729
                  nop
                  and          a2, zero, t4
                  or           s11, t1, t6
                  remw         t4, t1, zero
                  srli         a2, t5, 9
                  xori         a6, s11, 691
                  srlw         t1, a2, s10
                  remuw        s0, s10, tp
                  bltu         t6, s9, 246f
                  sub          gp, s3, zero
                  lui          t3, 393040
                  subw         t5, s1, s5
                  andi         a5, s10, 1618
                  rem          t4, s7, t4
                  subw         sp, t2, t4
                  slliw        gp, s1, 21
                  sra          s3, t0, t3
                  add          t1, t1, t0
                  mulhsu       t1, s2, s9
                  remu         zero, s6, s10
                  addw         a4, zero, zero
246:              nop
                  add          s6, a7, s9
                  mul          s0, a5, s7
                  sllw         t4, t5, t0
                  slt          t1, tp, zero
                  bge          s6, s4, 259f
                  sllw         t0, a1, a5
                  divuw        tp, s7, sp
                  bgeu         a6, t1, 262f
                  ori          s10, s8, 1847
                  mulw         zero, s11, a2
                  rem          s0, t1, ra
                  blt          s3, a0, 271f
259:              andi         s6, zero, 1643
                  slt          a1, t6, a4
                  andi         s4, s1, -10
262:              xori         s7, s2, 837
                  mulhu        a3, sp, a4
                  divw         s8, a1, a1
                  addiw        a3, a7, -1569
                  mulhsu       s1, t0, t3
                  mul          t3, s9, a0
                  srlw         a6, s9, t6
                  sra          a2, sp, s8
                  ori          a2, a1, 1806
271:              xor          a3, a7, ra
                  andi         zero, t4, -2010
                  mulhsu       t4, tp, s7
                  sra          s11, ra, t5
                  nop
                  slt          sp, a5, tp
                  sub          a0, s9, t5
                  srlw         s0, t2, s8
                  srai         s2, t3, 52
                  bgeu         a7, s8, 293f
                  mulh         a5, a2, s7
                  auipc        s0, 500547
                  mulh         a4, a3, s3
                  remu         s2, a7, t1
                  nop
                  ori          t1, s5, 1976
                  xori         t1, s10, -340
                  bge          ra, t0, 305f
                  mulh         s6, t2, a1
                  srli         a4, a3, 9
                  lui          a2, 696152
                  bge          s9, s2, 312f
293:              addi         a3, a2, 887
                  remw         t2, ra, t1
                  nop
                  nop
                  divu         tp, a0, s11
                  auipc        s4, 387972
                  sraiw        a5, t5, 3
                  sra          gp, a1, s10
                  subw         a6, a2, s3
                  mulhu        a1, t5, t2
                  remu         a1, tp, s6
                  and          t3, s4, s3
305:              remuw        s6, tp, t1
                  mul          t5, s7, ra
                  beq          t4, t6, 320f
                  divu         a6, zero, a7
                  divw         a6, s8, a1
                  mul          s7, a2, s9
                  beq          zero, a3, 321f
312:              sltiu        s8, t6, -1577
                  xor          a3, t6, gp
                  sraiw        a2, s3, 28
                  auipc        s8, 851435
                  sll          a4, sp, s6
                  div          t0, s11, t3
                  div          s4, a5, a6
                  sltiu        a0, t6, 744
320:              sllw         a4, s11, t0
321:              sltiu        a0, t5, 338
                  slt          t1, a0, a5
                  mulhu        t5, sp, s6
                  lui          s8, 190896
                  bne          t1, a6, 326f
326:              beq          a2, t2, 331f
                  sraiw        s8, t5, 16
                  remuw        t3, s2, ra
                  bgeu         a1, a4, 345f
                  slt          gp, a1, s0
331:              remuw        tp, s2, s11
                  xori         a1, t5, 594
                  lui          a7, 293801
                  mul          s1, s11, ra
                  sltiu        t1, a0, -85
                  xor          zero, s4, gp
                  mulhu        ra, s9, a7
                  subw         s8, a3, s9
                  la           tp, sub_1
                  auipc        t3, 209802
                  or           a1, a5, t1
                  addi         tp, tp, -594
                  sllw         s3, a3, t0
                  div          s0, a3, s8
main_j1:          jalr         ra, tp, 594 #jump main -> sub_1
                  addi         s7, s7, -544
                  andi         zero, a2, 117
                  mulh         t3, s7, a4
                  mul          s3, s0, t1
                  mulh         a6, t0, zero
                  mul          ra, zero, s8
                  remuw        a4, s0, s1
                  mulhu        t3, s5, t3
345:              blt          s7, s1, 349f
                  divw         s1, sp, s10
                  remuw        a0, t1, t4
                  srli         t3, zero, 21
349:              andi         gp, a0, -31
                  srliw        a3, a7, 30
                  xori         t0, a7, -589
                  mulh         s11, a0, a2
                  rem          a4, sp, a4
                  addw         a2, s1, gp
                  divw         a6, t2, tp
                  mulw         t5, s7, sp
                  rem          a3, s0, t1
                  srli         t5, a2, 48
                  ori          t3, a2, 799
                  srli         t1, a3, 41
                  sraw         s11, t0, a4
                  divuw        s7, s2, t1
                  addw         t3, t5, t6
                  bne          s2, a7, 377f
                  rem          a5, a5, a0
                  divuw        a5, a2, a2
                  mulhu        a5, a7, s3
                  divuw        s1, t4, ra
                  bne          t0, t0, 372f
                  mulw         sp, s5, a2
                  sltiu        sp, s7, 1595
372:              bgeu         a6, a1, 376f
                  nop
                  slliw        a0, s5, 30
                  subw         sp, s10, a4
376:              bne          t6, a3, 380f
377:              add          s3, s2, t3
                  and          a2, a2, tp
                  lui          zero, 784120
380:              divw         s7, a2, a3
                  remu         t1, zero, t1
                  slliw        s8, ra, 26
                  mulhu        t5, a4, a6
                  slti         t1, gp, -1344
                  srai         a0, a5, 41
                  and          s11, sp, s8
                  srlw         a7, s9, a7
                  divu         t0, sp, a1
                  andi         a2, t0, -1911
                  divuw        t1, gp, ra
                  la x21, test_done
                  jalr x0, x21, 0
test_done:        
                  li gp, 1
                  ecall
sub_4:            bltu         s0, a1, sub_4_stack_p
sub_4_stack_p:    addi         s9, s9, -80
                  divuw        a2, s6, s1
                  remu         a4, t2, s8
                  slliw        gp, t2, 6
                  sd           ra, 8(s9)
                  subw         zero, a7, t0
                  nop
                  blt          a0, a6, 9f
                  slti         tp, s2, 1739
                  bne          t0, t2, 6f
                  srli         sp, t5, 31
                  sraiw        s0, a1, 16
                  sraiw        ra, zero, 30
6:                slti         t4, t1, 1259
                  remu         a1, s0, t2
                  beq          zero, s1, 9f
9:                sllw         t0, s11, s10
                  rem          a4, t4, s9
                  slt          a4, s8, t3
                  ld           ra, 8(s9)
                  sll          s0, t1, t2
                  addi         s9, s9, 80
                  div          t5, tp, sp
24:               addi x27, x1, 0
24:               jalr x27, x27, 0
sub_1:            sltu         t0, s4, gp
                  bgeu         s8, a7, sub_1_stack_p
                  divuw        s11, zero, s8
sub_1_stack_p:    addi         s9, s9, -16
                  remw         a2, a2, s8
                  slt          a6, a4, s1
                  sd           ra, 8(s9)
                  sltu         s2, a5, a3
                  divu         s4, a3, s0
                  la           a7, region_1+1331 #start riscv_load_store_rand_instr_stream_5
                  sllw         s6, s9, a7
                  sub          a5, t2, s2
                  sb           gp, -26(a7)
                  mulw         t3, s7, a4
                  sltu         a0, t6, a6
                  sb           s3, 39(a7)
                  srli         s10, t6, 4
                  addiw        ra, s2, 693
                  sb           s11, -18(a7)
                  sltu         t4, s8, sp
                  lb           tp, 49(a7)
                  ori          t0, a6, -1746
                  andi         s8, a6, -354
                  sraw         s6, zero, s1
                  add          ra, s3, t4
                  sh           a0, -17(a7)
                  remu         ra, a3, s2
                  sb           s0, -34(a7)
                  addw         a6, t6, s7
                  addw         t3, sp, a4
                  lbu          tp, 18(a7)
                  or           t1, s9, zero
                  remu         s11, s10, s10
                  sb           a2, -44(a7)
                  divuw        t0, s4, t6
                  sb           s3, -44(a7)
                  lbu          t3, -30(a7)
                  srai         tp, ra, 53
                  lbu          t1, -34(a7) #end riscv_load_store_rand_instr_stream_5
                  la           sp, region_1+682 #start riscv_load_store_rand_instr_stream_11
                  lb           a2, 17(sp)
                  sraw         s6, t3, a2
                  sd           gp, 22(sp)
                  or           s7, s2, a7
                  mul          ra, s3, a7
                  sltu         a1, s3, s7
                  srliw        tp, a3, 25
                  lbu          a0, 31(sp)
                  lhu          a6, 54(sp)
                  sub          s7, t0, t6
                  lb           a4, 58(sp)
                  lh           s1, -26(sp)
                  sb           s4, -51(sp)
                  lb           t1, 16(sp)
                  lb           a3, -12(sp)
                  srli         s2, tp, 37
                  sb           s3, -32(sp)
                  sb           a3, 29(sp)
                  xor          zero, zero, s4
                  remuw        a5, s0, tp
                  srlw         s1, s4, s1
                  addi         t0, a6, -1312
                  lbu          zero, 47(sp)
                  sb           s6, -5(sp) #end riscv_load_store_rand_instr_stream_11
                  la           t0, region_0+1653 #start riscv_load_store_rand_instr_stream_8
                  and          s0, s4, t5
                  div          s3, t4, s10
                  lh           s11, -85(t0)
                  sb           s0, -207(t0)
                  and          zero, s4, s8
                  lb           gp, 144(t0)
                  mul          t5, sp, a7
                  lb           s2, -252(t0)
                  sll          a7, s2, t6
                  sraiw        ra, t3, 7
                  lb           s10, 178(t0)
                  srai         s6, t2, 20
                  lbu          s10, -64(t0)
                  mulw         t1, s10, s11
                  sd           s3, -109(t0)
                  sb           s5, 102(t0)
                  lbu          a4, -43(t0)
                  lbu          s3, -187(t0)
                  lbu          a3, 252(t0)
                  lb           a0, -106(t0)
                  divuw        s10, s0, t3
                  slti         a1, s4, 1716
                  slt          sp, t5, ra
                  sd           a3, -173(t0)
                  srai         ra, tp, 51
                  lb           tp, 22(t0)
                  slli         sp, s11, 9
                  lb           s3, 38(t0)
                  sb           t0, 236(t0)
                  mul          s2, t3, t2
                  mulhu        s10, s11, s1
                  slti         a3, s10, 1394
                  sb           gp, -9(t0)
                  subw         a2, zero, a7
                  andi         s1, s0, -1134
                  xor          gp, sp, s1
                  slli         s2, t6, 9
                  lb           s1, -226(t0)
                  sb           a4, 62(t0)
                  divu         a4, s6, s9
                  srlw         s3, s3, a4
                  sb           a5, -20(t0)
                  lbu          t5, 192(t0)
                  mulh         s2, a2, t2
                  sraw         tp, t5, tp
                  lhu          a1, 157(t0)
                  sra          s11, zero, a1
                  divuw        a4, s1, ra
                  divu         a2, t0, s1
                  srliw        a3, a1, 7
                  sb           a0, 174(t0) #end riscv_load_store_rand_instr_stream_8
                  la           s8, region_1+778 #start riscv_load_store_rand_instr_stream_3
                  lhu          t1, -8(s8)
                  lhu          a7, 0(s8)
                  divw         t3, s4, s9
                  srli         s7, t1, 63
                  lh           t3, -44(s8)
                  lb           t0, -8(s8)
                  remw         tp, a7, t0
                  auipc        gp, 65135
                  sb           a4, -15(s8)
                  sb           t2, 19(s8)
                  remw         s4, gp, s7
                  lhu          a6, -36(s8)
                  lbu          a2, 17(s8)
                  add          ra, s7, ra
                  lw           s3, -34(s8)
                  ori          s7, s4, 948
                  sra          s7, t2, s7
                  sll          a5, s1, t5
                  mulw         t1, a0, s8
                  lb           a5, -59(s8)
                  srl          t5, a3, t2
                  rem          s0, a4, a2
                  lwu          t1, -42(s8)
                  slti         t2, ra, -406
                  lbu          gp, 26(s8)
                  lhu          a2, 26(s8)
                  sb           t6, 25(s8)
                  lbu          s0, 43(s8)
                  andi         s11, tp, 1628
                  slti         s2, a4, -1459
                  lui          s2, 152910
                  lh           zero, 48(s8)
                  lui          a3, 48800
                  lb           a7, 25(s8) #end riscv_load_store_rand_instr_stream_3
                  la           sp, region_1+753 #start riscv_load_store_rand_instr_stream_12
                  addiw        s0, s11, 1774
                  sb           a3, 1200(sp)
                  remu         s4, gp, a3
                  mulw         a0, s6, t0
                  lbu          t0, 918(sp)
                  lb           a2, 94(sp)
                  mulw         s10, t1, s5
                  lbu          s8, 437(sp)
                  mulhsu       a2, a1, gp
                  lbu          tp, 790(sp)
                  lb           t2, 110(sp)
                  sw           tp, 1015(sp)
                  lbu          a3, 364(sp)
                  lh           s2, 425(sp)
                  sb           tp, 127(sp)
                  remuw        tp, a5, s1
                  remw         a3, s3, s0
                  lb           a5, 562(sp)
                  andi         zero, a5, -367
                  lwu          s10, 567(sp)
                  divuw        a1, s5, t3
                  sh           a2, 223(sp)
                  mulhsu       ra, s0, t4
                  sraw         a5, t2, t1
                  sb           s10, -576(sp)
                  lbu          t2, 976(sp)
                  lhu          t1, -59(sp)
                  sltu         zero, s6, a2
                  divu         t3, ra, t3
                  lhu          s2, 657(sp)
                  sb           s11, -508(sp)
                  remuw        s0, a3, zero
                  mulhsu       a6, t0, a5
                  xori         t2, t0, -539
                  lw           s1, -173(sp)
                  remuw        t5, sp, s5
                  subw         s8, s1, a5
                  lhu          a7, -603(sp)
                  xori         a4, s3, -261
                  lui          t5, 863191
                  sb           a2, -38(sp) #end riscv_load_store_rand_instr_stream_12
                  la           sp, region_0+841 #start riscv_load_store_rand_instr_stream_4
                  sllw         ra, t0, zero
                  lh           s7, -7(sp)
                  auipc        ra, 1029364
                  lw           t3, -17(sp)
                  slli         t5, zero, 62
                  lbu          s4, -44(sp)
                  or           gp, ra, t1
                  lbu          s2, 5(sp)
                  add          a1, a1, t4
                  andi         t5, s11, 1576
                  slt          s0, zero, s10
                  addiw        a3, ra, -1317
                  sllw         s8, t3, s6
                  mulh         ra, a5, a3
                  remu         gp, a5, s10
                  nop
                  lbu          t5, 30(sp)
                  lbu          t5, -28(sp)
                  lb           s1, -34(sp)
                  lw           a2, 23(sp)
                  and          s11, s10, s3
                  xor          a4, a4, t3
                  sh           s9, -13(sp)
                  addiw        s7, tp, -32
                  add          s1, s2, a0
                  remuw        a6, sp, s1
                  lwu          t5, -1(sp)
                  subw         a5, t3, a3
                  srai         ra, zero, 47
                  lbu          s11, 38(sp)
                  srlw         a2, a1, t0
                  addiw        a4, a7, 632
                  xori         ra, t6, -830
                  srlw         s10, ra, a4
                  sb           a7, -60(sp)
                  subw         a7, a6, a2
                  addw         t2, s10, s11
                  srli         s6, a6, 24
                  rem          s8, a7, s5
                  sw           zero, -13(sp) #end riscv_load_store_rand_instr_stream_4
                  la           a3, region_1+945 #start riscv_load_store_rand_instr_stream_7
                  lhu          s11, -7(a3)
                  lhu          a4, -31(a3)
                  addw         a1, s6, s4
                  lh           s8, 59(a3)
                  mul          t1, t5, t5
                  slti         gp, a1, -1719
                  slli         t4, a0, 34
                  srl          s10, s7, gp
                  and          a6, t1, a0
                  remu         s0, t2, ra
                  slt          t3, t3, a4
                  sb           s5, -64(a3)
                  sb           s0, -63(a3)
                  lb           t4, 38(a3)
                  or           s6, s8, gp
                  lh           s10, 47(a3)
                  andi         gp, a5, -1238
                  slti         s8, t0, 674
                  sd           a2, 63(a3)
                  rem          s3, t1, t4
                  rem          s11, t4, s5
                  slti         s4, s7, 690
                  xor          sp, t4, s9
                  lb           a6, 10(a3)
                  lbu          tp, -36(a3)
                  mulhsu       a5, t1, s6
                  sh           a1, -41(a3)
                  addi         t1, a6, -503
                  ld           t5, 55(a3)
                  lhu          a4, 25(a3)
                  lbu          sp, -52(a3)
                  sb           s2, -24(a3) #end riscv_load_store_rand_instr_stream_7
                  la           s8, region_1+1215 #start riscv_load_store_rand_instr_stream_0
                  divu         s10, sp, t5
                  sraiw        s6, a4, 17
                  sb           t4, -46(s8)
                  sw           a7, -55(s8)
                  lh           s2, 23(s8)
                  lhu          ra, 47(s8)
                  sllw         s0, s0, a0
                  lb           t0, -10(s8)
                  sltu         s6, s6, s3
                  sll          s2, s10, s5
                  sd           a0, -39(s8)
                  xori         a0, a5, -1294
                  lb           sp, -22(s8)
                  lbu          s0, -45(s8)
                  lb           a4, -52(s8)
                  mul          s11, s5, t3
                  divw         ra, s6, s3
                  sb           t3, -32(s8)
                  lb           a1, 6(s8)
                  slt          a7, t0, a1
                  addi         t0, a5, 1377
                  lb           zero, -16(s8)
                  lh           a3, 61(s8)
                  mulh         a2, gp, s10
                  addw         gp, gp, a3
                  sltiu        t1, s0, -1855
                  sraiw        a7, a5, 31
                  sraw         zero, t1, s9
                  mul          a0, s3, s2
                  srai         t2, s9, 9
                  sd           t5, -55(s8)
                  lbu          a4, 54(s8)
                  lbu          zero, -38(s8)
                  sb           a4, 4(s8)
                  sllw         t5, t4, s8
                  lbu          a2, 10(s8)
                  lbu          a0, 40(s8) #end riscv_load_store_rand_instr_stream_0
                  andi         a6, ra, -270
                  divu         s3, a2, a5
                  addiw        s8, sp, 1407
                  blt          gp, s3, 12f
                  mulh         s8, sp, t1
                  bltu         a0, t0, 10f
                  add          t2, a4, t3
                  subw         s8, a3, t6
                  bgeu         s9, t1, 25f
                  sllw         a4, a4, s4
10:               remuw        s11, t1, s9
                  bne          a1, s11, 20f
12:               bne          s3, s4, 26f
                  ori          s1, tp, -1317
                  mulh         tp, gp, t2
                  divu         a6, t2, a1
                  slti         s2, s9, 548
                  sraw         zero, s5, s10
                  nop
                  divw         a2, s9, s3
20:               beq          gp, a0, 31f
                  srlw         t4, a0, a7
                  sub          s10, a0, a0
                  rem          s6, s3, s1
                  mulw         ra, s5, a6
25:               slli         tp, sp, 57
26:               sltu         a1, a4, s4
                  mulh         sp, a3, s10
                  add          t1, s9, t5
                  beq          t6, a2, 47f
                  sra          s8, s1, s5
31:               sllw         s2, s9, t6
                  divw         gp, gp, s5
                  auipc        sp, 316288
                  rem          a4, t4, t1
                  bgeu         a0, s2, 45f
                  srli         t1, s0, 55
                  and          t2, tp, a0
                  divw         a1, s11, zero
                  divuw        s4, s4, a7
                  div          s8, a7, s6
                  addiw        s11, a1, -1449
                  divu         gp, gp, a3
                  xori         t0, sp, -1297
                  subw         zero, s2, s2
45:               mul          gp, t6, a4
                  blt          t1, t2, 61f
47:               mulhu        s2, a4, t5
                  rem          t0, s5, a2
                  bltu         sp, gp, 60f
                  blt          s9, t5, 68f
                  lui          s4, 390695
                  mulhsu       s7, s6, a7
                  bge          s7, a1, 73f
                  rem          ra, s11, s9
                  mul          a3, s5, t4
                  div          t3, s2, a2
                  slli         a2, t4, 21
                  slli         s4, t0, 29
                  sllw         a7, s7, t0
60:               sraw         s4, s2, t2
61:               mulhsu       gp, t6, s4
                  xori         t5, s1, -558
                  remw         gp, s5, a6
                  slt          s1, s6, a1
                  addw         s1, a4, t2
                  slt          sp, s11, ra
                  rem          t0, a7, a5
68:               bge          a4, a1, 75f
                  addw         s8, a2, t6
                  srl          a7, t2, s6
                  mulw         gp, s3, s2
                  addiw        s7, s6, 565
73:               nop
                  addi         s0, s6, 325
75:               sltiu        s2, a7, 1571
                  div          t4, s5, a2
                  remu         s0, s10, s9
                  bge          s2, a1, 96f
                  srl          a6, a0, s0
                  srli         t4, s0, 9
                  andi         ra, t5, -537
                  sllw         s7, a1, s9
                  addiw        a6, t4, 1098
                  srliw        gp, s5, 11
                  mul          ra, t1, t3
                  bge          s10, a6, 95f
                  and          sp, a4, s11
                  remw         a5, s1, a5
                  auipc        t2, 249086
                  remu         t2, s5, t3
                  or           t3, t5, a2
                  sraiw        a7, t4, 22
                  slliw        a5, a3, 29
                  addi         a0, t3, 1046
95:               and          a4, s4, s3
96:               sltiu        s6, t4, -424
                  addiw        tp, t2, 1864
                  divuw        a1, s0, zero
                  srliw        sp, t6, 0
                  remuw        s7, gp, a0
                  auipc        a1, 501021
                  remw         s7, a0, zero
                  bltu         s2, t0, 109f
                  sraw         s6, s2, s10
                  or           s11, t4, a1
                  lui          a5, 748746
                  add          t5, ra, s10
                  slliw        t4, a2, 16
109:              mulhsu       s6, s11, t4
                  divw         t3, tp, t6
                  sraw         s0, a6, a1
                  sltu         s1, t4, a1
                  slt          gp, t6, s8
                  sll          ra, a5, a5
                  add          s4, a1, t2
                  slt          t2, sp, s8
                  subw         a1, tp, a7
                  remw         s4, s3, a7
                  srlw         a5, s8, s7
                  sltu         t3, t6, s11
                  xor          t1, a2, t0
                  bne          t1, s2, 135f
                  sll          a2, a6, t5
                  bge          s5, s0, 135f
                  srliw        a2, s7, 9
                  xori         s7, a7, -1035
                  ori          t2, a4, -989
                  divuw        sp, t4, s5
                  bge          s9, tp, 131f
                  bge          s0, a0, 143f
131:              mulh         a7, a7, t0
                  bge          s5, a4, 139f
                  and          s4, s8, t4
                  remu         t2, s2, a4
135:              bgeu         t4, s4, 139f
                  remw         sp, zero, s0
                  div          t4, t1, s5
                  srl          a6, t6, a3
139:              sraw         zero, a2, a5
                  remuw        t3, s8, a3
                  srai         s11, s0, 34
                  auipc        gp, 490048
143:              addiw        zero, t0, 283
                  remu         a3, s0, t6
                  sub          s11, a7, a1
                  bltu         t0, s11, 164f
                  bltu         s8, t0, 156f
                  divu         s7, s4, tp
                  slt          t2, t0, t1
                  divw         a7, s4, t3
                  sllw         t2, s10, s10
                  bne          a4, s0, 170f
                  remuw        t3, gp, gp
                  divu         a3, t3, s0
                  bge          t4, a0, 167f
156:              divu         t4, a7, s8
                  div          a5, t3, tp
                  slli         s1, zero, 56
                  slti         zero, s4, -2012
                  sraw         s11, zero, a2
                  sllw         a6, t1, s5
                  div          t2, s5, a5
                  sllw         s7, s2, a2
164:              xori         t3, a5, 63
                  srl          zero, gp, a0
                  mulh         s2, zero, s3
167:              divuw        a5, zero, s1
                  sllw         s4, s2, a3
                  sraiw        a5, t6, 10
170:              mulw         s8, ra, s2
                  nop
                  srai         s4, a4, 30
                  slliw        a5, s0, 21
                  andi         a1, s10, -1803
                  divu         t5, t1, t5
                  bgeu         t5, t6, 193f
                  xori         gp, s3, -465
                  mulh         s7, a3, s3
                  sraw         t1, t4, a6
                  xori         a5, gp, -1325
                  mul          s2, gp, a2
                  subw         t3, s10, t3
                  mulhsu       s8, s10, sp
                  rem          gp, s1, t3
                  remuw        a0, s7, s11
                  or           a1, a6, s5
                  divuw        sp, s9, t2
                  divuw        gp, t2, ra
                  add          a4, a4, a2
                  divuw        zero, gp, ra
                  add          t5, gp, a3
                  remu         s2, t0, s11
193:              subw         zero, t5, sp
                  srliw        a6, a5, 16
                  subw         s1, s10, s6
                  srlw         a6, a2, a2
                  mulhsu       a2, s6, tp
                  nop
                  remu         a7, a3, a2
                  mulh         a2, t3, ra
                  auipc        a5, 601871
                  addw         zero, a2, s6
                  sll          t2, s4, s6
                  bge          s2, zero, 209f
                  add          sp, t5, zero
                  ori          t5, s2, -590
                  xori         ra, t5, -895
                  rem          s7, t5, t6
209:              slt          a5, t0, a2
                  sra          t4, t0, s10
                  or           t1, a2, t0
                  slti         s11, s5, -625
                  addw         ra, s11, ra
                  nop
                  mul          ra, s4, gp
                  beq          s6, s9, 223f
                  rem          s10, s6, a5
                  mulh         s11, a5, t5
                  sll          t5, s11, gp
                  srlw         t4, a4, s3
                  add          ra, a6, a5
                  mulh         a2, t4, tp
223:              blt          s6, t5, 233f
                  rem          ra, a3, a2
                  mulhu        a7, sp, s10
                  ori          s0, s7, -2005
                  addi         a3, s8, 1988
                  xor          t0, tp, t5
                  xor          s6, s9, a3
                  sra          s11, t4, s8
                  mulhu        a6, zero, t3
                  slli         a5, t5, 44
233:              sltiu        a3, t4, 220
                  srl          s11, s5, a0
                  divuw        a3, tp, a2
                  remuw        ra, t6, sp
                  sltiu        a1, s7, 108
                  sltu         a6, a6, s7
                  mulhu        s1, t0, s9
                  sll          zero, s2, zero
                  blt          zero, s0, 246f
                  bltu         a5, t4, 253f
                  remu         ra, s3, s6
                  subw         tp, sp, tp
                  sltiu        gp, s5, -640
246:              srliw        gp, a2, 7
                  mulh         t0, sp, s0
                  and          a3, s2, t6
                  srl          a7, a2, t3
                  sllw         t3, a7, s3
                  bge          a2, t3, 256f
                  bltu         ra, a1, 266f
253:              nop
                  bgeu         s4, tp, 263f
                  ori          zero, s11, 171
256:              remu         t5, s0, s7
                  rem          t3, s8, gp
                  srli         a0, sp, 44
                  mulh         t0, t5, t3
                  mul          s3, a7, t3
                  sltu         s8, tp, s0
                  sltu         s0, tp, sp
263:              slliw        s7, s3, 9
                  beq          s11, s10, 277f
                  sra          s2, t5, t0
266:              ori          a5, t6, -1014
                  mulw         gp, t2, s3
                  add          sp, sp, t3
                  srl          t2, t3, a6
                  sltiu        s8, sp, -1650
                  bgeu         a7, a5, 291f
                  beq          a4, a1, 289f
                  addiw        s0, gp, -738
                  srlw         ra, s10, a0
                  mulw         s3, s4, a5
                  nop
277:              nop
                  beq          s2, s4, 285f
                  mulhsu       t0, t4, gp
                  addi         tp, zero, 1346
                  nop
                  slliw        s8, t4, 4
                  div          a7, zero, s4
                  rem          s11, a2, s2
285:              andi         a1, t2, -1274
                  addi         s0, s11, 833
                  srai         sp, ra, 32
                  bgeu         t3, s11, 295f
289:              srlw         s2, a1, s7
                  sltiu        s6, a1, -511
291:              srl          s3, sp, tp
                  srli         a5, t1, 7
                  andi         t2, s4, 1597
                  bltu         s3, t2, 312f
295:              and          t5, s11, sp
                  slti         s7, zero, -169
                  addw         s1, t6, ra
                  xori         s8, s0, -1883
                  sraiw        s1, s1, 17
                  sraiw        sp, tp, 18
                  xori         a6, a4, 505
                  remw         t5, s3, a3
                  mulw         a4, ra, a6
                  or           s1, s2, s4
                  divuw        t3, t1, a6
                  andi         t3, t5, -2003
                  xor          a6, a5, a7
                  srai         tp, ra, 43
                  remu         s10, ra, s4
                  sllw         ra, a2, s9
                  srlw         s1, s1, a4
312:              div          gp, a5, t1
                  blt          t6, a5, 322f
                  la           sp, region_0+901 #start riscv_load_store_rand_instr_stream_10
                  sb           a6, 16(sp)
                  sra          t1, s3, a0
                  lbu          gp, 0(sp)
                  slti         s3, gp, 1038
                  lh           a0, -7(sp)
                  lbu          t2, 5(sp)
                  lbu          ra, -1(sp)
                  srai         s0, a2, 12
                  rem          t3, sp, s1
                  xori         t4, t1, -1496
                  lbu          gp, -3(sp)
                  sub          s4, a5, t2
                  lbu          s8, 6(sp)
                  mul          s1, ra, s1
                  lbu          a7, -13(sp)
                  lbu          s2, 11(sp)
                  lhu          gp, 13(sp)
                  remw         a0, t0, s5
                  lbu          zero, 16(sp)
                  addi         s8, ra, -1198
                  mulhsu       a5, a0, s6
                  lbu          t2, 14(sp)
                  nop
                  sraiw        s7, sp, 25
                  lbu          t3, 8(sp)
                  lui          t0, 951289
                  srai         t1, a5, 11
                  sh           s4, -3(sp)
                  lh           a1, 1(sp)
                  sll          s4, s0, s7
                  srl          ra, gp, s1
                  lb           s2, -9(sp)
                  lh           t4, -3(sp)
                  addw         a2, s2, t0
                  slli         t4, a4, 27
                  mulh         a6, a6, gp
                  lb           gp, -16(sp)
                  addiw        zero, s5, -1788
                  sb           a7, 4(sp)
                  srl          s4, s0, ra
                  remuw        s2, s6, a6
                  sra          ra, a5, a7
                  sb           s11, 11(sp)
                  lbu          a4, 16(sp)
                  lbu          s7, -10(sp)
                  mulhsu       a5, s4, t6
                  lbu          t1, -8(sp)
                  lh           s7, 13(sp)
                  lbu          a3, 14(sp)
                  remu         s3, s10, a1
                  lb           s3, 2(sp) #end riscv_load_store_rand_instr_stream_10
                  srliw        a5, a4, 7
                  sraiw        t3, a2, 0
                  srli         t2, a6, 51
                  bge          a5, tp, 329f
                  div          a6, gp, a7
                  slliw        tp, s2, 25
                  slli         s1, s10, 37
                  srai         t1, s3, 44
322:              bgeu         t2, t3, 340f
                  bltu         t1, t5, 338f
                  bne          t1, a1, 335f
                  sltu         a0, gp, a4
                  slt          a2, a5, sp
                  srlw         gp, s10, s10
                  sllw         s11, s1, s1
329:              sltu         sp, a0, a1
                  xori         a4, s0, 1077
                  bne          s2, s10, 337f
                  srai         ra, s5, 49
                  addw         s7, s0, t5
                  divu         ra, a6, t3
                  sltu         s0, t2, t3
                  la           a1, sub_2
                  andi         s11, sp, 200
                  addi         a1, a1, 260
                  beq          s7, t3, sub_1_j2 #branch to jump instr
                  lui          s6, 358516
                  slliw        a0, t2, 7
sub_1_j2:         jalr         ra, a1, -260 #jump sub_1 -> sub_2
                  srliw        s8, s5, 3
335:              bltu         a3, s10, 352f
                  srli         t3, sp, 48
337:              bne          s2, s3, 355f
338:              sraw         a3, s5, s9
                  slti         s7, s8, -1808
340:              addiw        a4, gp, 943
                  beq          a0, s6, 352f
                  mulhsu       a2, s5, a1
                  bgeu         a7, s9, 345f
                  mulh         ra, t2, a6
345:              xor          s2, t1, s7
                  bgeu         t4, s2, 364f
                  srai         s11, tp, 46
                  sll          zero, s9, a2
                  sraw         a3, t3, sp
                  la           s7, sub_2
                  sra          a3, s10, s1
                  addi         s7, s7, 972
                  bltu         s3, t3, sub_1_j3 #branch to jump instr
                  mulw         s11, s4, s0
                  remu         t1, a7, gp
                  xori         a6, s10, 1502
sub_1_j3:         jalr         ra, s7, -971 #jump sub_1 -> sub_2
                  divuw        a3, s4, t0
                  bne          a7, t1, 354f
                  blt          s8, a5, 361f
352:              addiw        s2, t5, -28
                  addiw        s6, t0, -1104
354:              mul          t5, t1, a5
355:              sll          s11, s5, t3
                  remw         zero, tp, t6
                  ori          t4, gp, -301
                  sub          s10, a0, a1
                  rem          a1, t1, t1
                  or           ra, a3, a3
361:              div          t5, t3, a6
                  nop
                  beq          t4, a6, 370f
364:              addiw        a2, s3, -443
                  xor          tp, s9, a0
                  mul          a4, t3, s5
                  rem          a6, a1, gp
                  addiw        s0, s9, 1632
                  remw         s8, sp, s6
370:              rem          s1, s5, s11
                  sllw         s10, t6, s6
                  blt          t4, t4, 381f
                  remuw        t2, s1, a5
                  slti         a5, s6, 1769
                  xor          s2, a6, tp
                  bltu         s6, sp, 394f
                  sra          zero, a7, t4
                  srliw        a0, s9, 28
                  div          t4, a3, t5
                  mulw         a7, t6, a3
381:              remu         t0, ra, s11
                  mulhu        s10, s5, s4
                  mulh         t4, a1, a6
                  add          a6, s2, s11
                  mulhsu       a5, ra, t0
                  addw         t5, a3, t6
                  sra          s8, s6, a6
                  bltu         a1, t5, 397f
                  srli         s2, t6, 51
                  or           t3, zero, t6
                  slliw        s6, t5, 22
                  div          s8, ra, t3
                  remuw        t5, s10, a4
394:              beq          a5, t3, 407f
                  sltiu        a3, a6, 153
                  mulhsu       t1, t2, a7
397:              xor          t2, a6, s2
                  ori          gp, a0, 1452
                  sub          ra, a3, t3
                  srl          a2, s9, s5
                  add          t0, sp, a3
                  sra          s6, s11, t0
                  lui          gp, 848869
                  sraiw        tp, a0, 9
                  slt          a0, a2, tp
                  mul          t5, s5, a7
407:              mulh         a2, s2, s3
                  slt          s8, a5, zero
                  slliw        s2, sp, 10
                  subw         a4, tp, s11
                  srliw        zero, a3, 24
                  and          t0, a6, a6
                  rem          sp, t1, a1
                  mulhsu       t4, s1, s1
                  divuw        s10, a5, s11
                  divu         s4, a5, a5
                  remw         s6, gp, tp
                  srliw        s10, a2, 19
                  srl          ra, s6, s11
                  sltu         s0, sp, t3
                  divu         s1, s4, a3
                  srai         gp, t4, 28
                  slliw        s0, t0, 19
                  slti         s8, a2, 1437
                  srliw        s4, s9, 14
                  slli         s0, s10, 5
                  remu         t3, s11, a3
                  sltiu        a4, s11, 758
                  srli         t1, s0, 30
                  srlw         gp, s3, a1
                  mulhsu       s6, sp, t1
                  sub          t3, a3, s3
                  bgeu         s5, s0, 443f
                  mulhu        s10, t5, t1
                  bgeu         zero, t0, 453f
                  beq          a2, a1, 447f
                  nop
                  bge          a5, ra, 449f
                  srli         s4, zero, 4
                  divuw        s8, s5, s8
                  sub          zero, t4, s0
                  add          s8, s7, gp
443:              mul          s1, s10, s10
                  addw         s8, s5, s1
                  mulhsu       a2, sp, t6
                  bge          s7, t4, 459f
447:              remuw        s0, a4, t3
                  divuw        s4, a0, s9
449:              ori          a6, s5, -1258
                  addiw        t0, a0, 863
                  bne          s9, a7, 471f
                  mulw         ra, s5, t0
453:              slt          s1, s8, sp
                  bltu         s2, s7, 464f
                  bgeu         t5, s8, 473f
                  slli         t0, s2, 33
                  sltu         t4, t6, s2
                  mulw         t1, t1, t0
459:              addi         t3, a4, 852
                  rem          t4, tp, s2
                  add          s6, s11, s3
                  div          t2, zero, s9
                  and          zero, s6, s2
464:              ori          s6, s6, 495
                  divuw        t5, s0, gp
                  slti         zero, a0, 1484
                  ori          tp, a5, -474
                  srliw        a1, s7, 9
                  div          a5, s0, s6
                  blt          s9, t6, 485f
471:              slt          a0, a4, s6
                  sra          s11, t4, a7
473:              subw         a0, t0, s1
                  sra          t4, s6, ra
                  addw         s8, a1, a6
                  slt          s10, t5, s8
                  sra          s4, t6, a5
                  and          a4, a7, s10
                  sub          s1, a7, s9
                  blt          a5, tp, 487f
                  mulw         s7, sp, a6
                  beq          t2, a6, 493f
                  srlw         a5, a4, a6
                  and          a6, a7, s4
485:              divuw        s8, s8, a4
                  divw         s7, a3, t2
487:              sraiw        s8, t1, 10
                  remu         s10, t0, s5
                  nop
                  nop
                  lui          s4, 154634
                  remuw        s0, s7, a2
493:              sraw         sp, s2, s0
                  slt          s2, t2, s5
                  andi         s7, t1, 1917
                  divu         a3, a0, s2
                  bge          s2, s3, 503f
                  divw         s4, t3, s1
                  sll          a4, a7, ra
                  sra          t3, a6, ra
                  remu         t5, s4, t1
                  sllw         a2, a3, a1
503:              mulw         a2, a2, zero
                  slliw        s10, s11, 16
                  sllw         a3, t6, t3
                  srli         t4, s3, 13
                  addiw        a6, s7, -1506
                  sll          s1, ra, t4
                  mul          a7, a1, s1
                  srai         zero, t1, 50
                  xor          t0, s0, a3
                  bgeu         a4, t4, 530f
                  mulh         a3, s6, s3
                  divuw        zero, a2, s0
                  mulhsu       t0, s4, ra
                  bltu         s11, a5, 529f
                  bge          a2, t4, 529f
                  add          a0, s0, s4
                  divu         s8, t4, t3
                  addi         s2, gp, -368
                  addiw        a0, t5, -1540
                  mulh         t0, s3, t6
                  sub          a2, t2, a1
                  sraw         t4, a5, s10
                  slli         a7, s4, 41
                  slti         tp, a4, 119
                  remuw        a7, gp, s2
                  sra          t5, a3, t4
529:              slliw        a0, s2, 24
530:              bgeu         a7, ra, 548f
                  xori         ra, s3, 1742
                  bgeu         t3, a5, 550f
                  sll          sp, s2, s4
                  sll          s2, s5, a3
                  blt          t4, s4, 544f
                  beq          s9, ra, 541f
                  beq          a0, s4, 544f
                  andi         t1, a4, -1657
                  mulh         ra, s6, s10
                  srli         a3, a5, 44
541:              bgeu         s1, s0, 546f
                  sltu         a1, a3, t3
                  nop
544:              sltiu        s6, t5, -1464
                  divuw        a4, s9, t2
546:              sra          t4, s6, s9
                  addi         t2, a3, 1750
548:              andi         sp, s0, -1746
                  divuw        s4, s3, a5
550:              sllw         t4, s5, t4
                  mulw         t0, t0, s0
                  bge          a2, a4, 559f
                  addi         a4, t1, 1612
                  sltiu        s8, a3, -1030
                  divw         s4, s3, a4
                  mulhu        s3, a7, a5
                  sll          s6, s10, a0
                  addi         s0, ra, -1973
559:              or           a7, tp, s6
                  or           gp, s0, t4
                  nop
                  srliw        t0, s4, 16
                  sll          s1, t1, s2
                  bgeu         t6, t5, 573f
                  addw         s10, s10, a0
                  remuw        gp, s5, s11
                  sltu         a6, zero, s3
                  sltiu        a1, a1, -1471
                  addi         a6, t5, 1449
                  subw         tp, s6, s10
                  mulhsu       gp, s7, a1
                  slt          s0, s8, a6
573:              lui          t1, 251092
                  addw         zero, t3, ra
                  bgeu         a5, t0, 589f
                  sraiw        a0, a4, 14
                  mulhsu       s3, t2, a3
                  xori         s4, t6, 218
                  addi         tp, gp, -1603
                  nop
                  addw         a5, s6, s11
                  mulhsu       a2, tp, s1
                  xori         a3, t1, -362
                  srl          s3, a2, sp
                  beq          s6, sp, 602f
                  remw         t5, s0, t0
                  mulw         s4, a0, s10
                  andi         s2, a0, -616
589:              xor          t2, s6, t2
                  nop
                  addiw        t2, t0, -1737
                  bge          s9, t5, 609f
                  andi         a6, s6, -1579
                  srlw         t1, s10, tp
                  addi         a3, a0, -1735
                  slli         a6, s8, 19
                  sraiw        s1, s0, 11
                  sllw         s10, a4, t6
                  addiw        ra, sp, -1422
                  subw         a1, s7, s5
                  mulhsu       zero, s10, a7
602:              blt          s0, s8, 611f
                  mulhu        t0, t2, a4
                  slti         s10, s9, -531
                  and          a0, tp, t4
                  slti         s4, s7, 1128
                  or           tp, a6, s5
                  mul          s7, a0, s8
609:              rem          t3, a4, t4
                  sraw         s8, a3, zero
611:              slli         a2, s9, 7
                  ori          s8, t5, 1323
                  mul          tp, tp, s5
                  ori          s6, sp, -561
                  subw         a7, a6, a3
                  subw         s0, s11, s6
                  sraiw        ra, gp, 7
                  or           a6, a7, s5
                  nop
                  andi         s3, t2, 1312
                  mulhsu       t0, s6, s6
                  bne          gp, a6, 624f
                  sltu         a4, a1, s2
624:              divw         s8, tp, s7
                  mulw         t1, s0, t2
                  srlw         s10, s11, a5
                  addw         a7, t5, ra
                  andi         zero, t1, 1886
                  srl          s0, t6, a4
                  sll          a2, t3, a7
                  ori          s11, tp, 336
                  srliw        ra, a4, 15
                  mulhu        t2, t1, a7
                  mulhu        s4, s9, ra
                  sra          sp, s5, s8
                  sraiw        a0, s2, 9
                  bge          t2, a0, 641f
                  auipc        ra, 6234
                  ori          a3, t6, 1989
                  subw         a4, t5, s11
641:              xori         tp, s4, 40
                  divu         a0, s6, t3
                  divw         t2, a7, s2
                  slti         gp, t0, -1044
                  slt          a1, gp, t5
                  addiw        s8, s2, 343
                  bge          s3, s7, 656f
                  and          s0, t0, a7
                  mulw         t3, tp, zero
                  remuw        s3, s9, a3
                  srliw        sp, a5, 29
                  addiw        s10, ra, 1867
                  sllw         t4, sp, a0
                  srlw         ra, s11, s10
                  xori         s10, t4, 1174
656:              nop
                  divuw        s6, a1, s2
                  mulhu        t1, t4, s8
                  mulw         a7, s2, s2
                  mulw         s1, s3, s4
                  srli         s11, s0, 49
                  srl          s0, a5, sp
                  andi         t0, a1, -734
                  srliw        a5, t4, 24
                  srli         sp, a2, 54
                  sltu         a6, gp, a1
                  xori         a6, s3, 1595
                  mulhu        t3, t6, a3
                  sub          s8, a5, s4
                  sraiw        t4, t6, 16
                  mul          s3, a0, t0
                  mul          a2, s5, s4
                  subw         s0, a7, a1
                  auipc        a2, 24584
                  xori         gp, s5, 267
                  auipc        a3, 165054
                  add          gp, sp, a6
                  remw         sp, s9, sp
                  slt          t1, gp, sp
                  sub          a3, a4, t1
                  andi         tp, tp, -2012
                  mulh         zero, s9, s0
                  srlw         ra, s7, s0
                  mulw         a5, gp, t3
                  add          t5, t4, gp
                  rem          t2, a3, s5
                  divw         t4, t5, t4
                  srlw         tp, a3, s2
                  bne          s10, gp, 699f
                  divu         t2, s3, a2
                  bne          t3, s11, 711f
                  addi         a6, t1, -1001
                  add          s4, t1, t0
                  addiw        sp, s1, -957
                  divu         t3, tp, t0
                  beq          t2, t5, 709f
                  mul          a7, s10, zero
                  blt          a4, s8, 707f
699:              remw         s10, tp, sp
                  mulw         t5, t2, s11
                  srlw         tp, a7, gp
                  addw         s8, s5, s9
                  sub          s10, a1, sp
                  sltu         s8, a7, a5
                  remuw        a3, zero, t1
                  srliw        s0, zero, 12
707:              mulhsu       a0, s11, t0
                  srliw        ra, gp, 30
709:              xori         s3, a7, 1161
                  xori         t4, s6, -1349
711:              bge          gp, s2, 718f
                  sra          ra, tp, a1
                  sll          s3, s1, t0
                  sllw         s3, t1, s7
                  auipc        s3, 25782
                  xor          a0, s10, a2
                  divw         a1, t6, s3
718:              slt          t5, a7, a6
                  lui          s10, 566132
                  bge          t1, a6, 738f
                  srliw        t2, a0, 28
                  addw         a3, a6, s2
                  mul          a3, a2, a1
                  mulh         s11, t5, s1
                  remu         t3, s6, t5
                  srl          s6, a2, s7
                  sll          s10, a5, s1
                  xor          a2, a0, s10
                  andi         s1, a6, 1019
                  div          a5, a3, s7
                  addiw        t4, t4, 1953
                  divuw        s3, sp, t6
                  xor          s1, t2, t6
                  remu         a7, a2, s2
                  sltu         t4, gp, s5
                  rem          sp, a0, t5
                  divu         s6, t4, a5
738:              sll          t4, t6, s5
                  addiw        s0, s10, 680
                  subw         tp, a1, s6
                  sltu         a5, s5, t0
                  slt          s4, s5, s1
                  ori          ra, s5, -1541
                  rem          s7, s10, a6
                  rem          tp, a7, s11
                  auipc        ra, 31361
                  remuw        s3, tp, s5
                  or           s3, a6, a6
                  slli         s7, ra, 42
                  mul          s2, sp, a6
                  div          s7, t0, s1
                  bge          s8, s8, 759f
                  bltu         a6, t5, 771f
                  xor          t2, s4, s4
                  mulh         s2, s7, s4
                  sll          t1, t2, s10
                  slli         t2, a5, 4
                  remw         s7, tp, t3
759:              xori         gp, t0, -302
                  divw         t2, s10, t5
                  remw         a3, s9, s4
                  mulhsu       t4, s2, t1
                  srli         a4, sp, 48
                  slliw        s3, s7, 19
                  srli         s8, t4, 11
                  slt          gp, a0, s6
                  slt          s10, a1, s4
                  sraiw        tp, a2, 26
                  divu         t1, s2, s2
                  lui          s2, 531939
771:              xor          t1, t0, s7
                  rem          a6, a0, s2
                  sltu         s10, t0, t1
                  bne          t5, t4, 783f
                  blt          t4, t3, 779f
                  slli         s7, t5, 35
                  andi         s2, s2, -1738
                  slliw        zero, t6, 16
779:              divuw        ra, s10, t0
                  sub          t5, s5, a7
                  remu         s10, gp, s11
                  lui          t4, 544786
783:              mulhsu       s10, a5, s8
                  div          t5, s4, a1
                  sltu         t1, t1, t3
                  srli         t2, t3, 17
                  srliw        a2, a6, 2
                  srli         zero, a3, 24
                  mul          a0, ra, s9
                  slli         s7, a6, 20
                  sraiw        s1, t0, 18
                  srlw         t3, s6, s7
                  slli         a2, s4, 4
                  ori          a4, tp, 1204
                  divuw        s6, t6, a0
                  slti         t1, a7, -516
                  bltu         t5, a0, 799f
                  mul          a3, s4, s3
799:              divu         s11, a7, t6
                  la           s8, region_1+1189 #start riscv_load_store_rand_instr_stream_9
                  lb           a5, 10(s8)
                  lbu          t4, -34(s8)
                  nop
                  srliw        a0, s11, 13
                  sb           a5, -49(s8)
                  lb           s4, -27(s8)
                  lwu          t3, -37(s8)
                  ori          s1, t2, 278
                  srai         t3, a0, 23
                  srl          ra, t6, s10
                  sb           a2, 51(s8)
                  mulh         a4, tp, a3
                  sb           a5, -60(s8)
                  mulh         s10, a6, a2
                  mulw         a3, t6, a3
                  lbu          a7, -28(s8)
                  lb           t2, 33(s8)
                  sb           a7, -64(s8)
                  sltu         a1, s8, t4
                  lb           s7, -30(s8)
                  lb           s3, -4(s8)
                  lbu          a3, 58(s8)
                  sb           s9, 32(s8)
                  lb           s3, 0(s8)
                  sraw         t2, s6, a0
                  sw           s0, 19(s8)
                  lb           a0, 40(s8)
                  sltu         a7, s6, tp
                  lh           t1, -7(s8)
                  lbu          s11, -41(s8)
                  sh           t0, 45(s8)
                  sb           sp, 56(s8)
                  sw           s5, 63(s8)
                  sub          a2, s8, s10
                  lw           t4, 11(s8)
                  ori          s7, a5, -986
                  lh           s7, 31(s8)
                  lh           a2, 63(s8)
                  lbu          s7, -40(s8)
                  lbu          t2, 33(s8)
                  lb           ra, 23(s8) #end riscv_load_store_rand_instr_stream_9
                  blt          s2, a6, 812f
                  lui          s3, 695593
                  divu         t2, a3, t1
                  slli         s7, s10, 23
                  slti         s2, s10, -508
                  sltu         a6, a4, gp
                  beq          a3, zero, 815f
                  andi         ra, s6, -590
                  remw         t3, a7, a2
                  mulw         a1, s10, tp
                  mulh         zero, s8, a2
                  beq          t5, a4, 822f
812:              mulh         s4, t2, s7
                  mulhsu       gp, t5, a2
                  remuw        t5, t5, s9
815:              mulh         gp, t6, a2
                  xori         ra, s7, 1368
                  or           a4, s11, s6
                  blt          a3, s1, 836f
                  remuw        a6, s4, s7
                  bltu         s10, t2, 826f
                  slti         tp, s8, -1079
822:              mul          sp, a3, s2
                  remuw        s2, t5, a3
                  divuw        a3, zero, t0
                  mul          a0, s3, t0
826:              bne          gp, t6, 839f
                  slti         gp, s1, 791
                  sraiw        t5, s4, 2
                  subw         s1, s0, s1
                  sraiw        s2, a6, 24
                  sll          t0, t1, t2
                  srlw         a0, a1, tp
                  slliw        a0, t0, 18
                  bgeu         a2, t3, 843f
                  and          a2, a7, s9
836:              rem          t3, s5, a4
                  divu         a0, gp, ra
                  remu         zero, a7, t0
839:              mulh         a7, t3, s4
                  slti         s8, gp, 1814
                  slliw        a6, s10, 18
                  srl          zero, a7, s9
843:              mulhu        a0, a3, a3
                  divw         s0, zero, a5
                  lui          s8, 912634
                  srlw         a6, tp, a1
                  sltu         tp, tp, s8
                  srliw        s6, s5, 28
                  remuw        tp, s8, s1
                  ori          a4, s8, -385
                  sltiu        a2, tp, 775
                  srai         s0, a3, 34
                  auipc        t4, 588778
                  bne          t5, gp, 871f
                  sraiw        t1, s11, 25
                  addi         sp, tp, -1397
                  sll          a6, t0, a0
                  auipc        zero, 969880
                  slti         gp, t4, -49
                  and          s3, t3, s7
                  and          sp, t1, a1
                  lui          s10, 314112
                  blt          a3, tp, 877f
                  rem          a2, a4, a7
                  sllw         s3, s7, t5
                  sllw         s3, a2, a1
                  bltu         s2, a5, 884f
                  remu         s8, t2, t3
                  ori          a6, s11, 754
                  xori         gp, a6, -1206
871:              bne          a3, sp, 876f
                  srai         a5, t3, 11
                  divu         a7, ra, t1
                  beq          a6, s7, 884f
                  la           tp, region_0+1734 #start riscv_load_store_rand_instr_stream_2
                  mul          t2, a7, ra
                  nop
                  mul          s8, t1, a2
                  srli         t0, t1, 62
                  lbu          a1, 14(tp)
                  srliw        a2, s4, 2
                  lb           a1, -11(tp)
                  remw         zero, s1, s10
                  lbu          s0, 3(tp)
                  addiw        a1, s7, 167
                  divuw        s11, a2, zero
                  addiw        s11, a2, -861
                  sb           s2, 15(tp)
                  srl          a3, ra, t4
                  lb           sp, -11(tp)
                  lbu          s7, 5(tp)
                  sraw         ra, s5, a4
                  sb           s3, 6(tp)
                  addw         a2, t0, s4
                  sraw         t1, a4, a6
                  sh           s1, -16(tp)
                  sra          t1, s11, sp
                  sub          t5, a1, s2
                  slti         t4, gp, -671
                  divw         s7, a5, s7
                  lb           s3, -7(tp)
                  sltiu        s0, s4, -481
                  remuw        zero, a7, zero
                  sltiu        s4, a6, -347
                  sb           t5, 4(tp)
                  sb           ra, -9(tp)
                  remw         a3, a7, a7
                  divu         t0, s2, s5
                  sb           s11, -10(tp)
                  lwu          zero, 2(tp)
                  sd           s5, -6(tp)
                  mulw         t3, zero, t4
                  lh           a7, 12(tp)
                  lhu          a4, 12(tp)
                  lbu          s2, 2(tp)
                  divw         a2, a3, s0
                  sb           s11, -7(tp)
                  sra          t3, s1, s10
                  lh           a1, -16(tp)
                  divuw        a2, a4, t0
                  andi         t5, ra, 717
                  sb           s3, -5(tp)
                  lbu          t4, 9(tp)
                  ori          s0, s2, -1749
                  lhu          t1, -8(tp)
                  nop
                  sb           s7, -3(tp)
                  sb           a3, -7(tp)
                  lb           t4, 15(tp)
                  lb           a0, -13(tp) #end riscv_load_store_rand_instr_stream_2
                  mulhsu       s4, t6, s1
876:              sraw         t5, s4, t5
877:              subw         tp, zero, a5
                  div          s4, s6, t6
                  or           a0, s3, s2
                  bge          a1, tp, 887f
                  divw         s6, t5, a5
                  bgeu         tp, a5, 887f
                  subw         t3, a3, a0
884:              remuw        a1, t5, s2
                  mulh         sp, s2, s7
                  auipc        a7, 381041
887:              sraw         s6, a5, a3
                  sll          a7, s2, a0
                  addiw        s7, s11, -1737
                  divu         a6, a3, t3
                  divuw        a1, s0, a5
                  lui          t4, 501418
                  slt          gp, s11, s10
                  addi         a0, t6, -747
                  mulhsu       sp, s7, s2
                  sraiw        a7, t4, 21
                  mulw         s6, s4, s1
                  sltu         s3, a0, s3
                  srlw         tp, s9, t0
                  sra          s8, gp, s1
                  mul          a2, t0, t2
                  bltu         a3, a2, 917f
                  addiw        gp, gp, 1267
                  remw         s6, a3, s9
                  blt          a4, tp, 923f
                  subw         a0, s8, s0
                  mulw         a5, s4, s2
                  div          t0, tp, a1
                  sub          s3, s9, zero
                  srliw        ra, s4, 29
                  sltu         s1, s10, t6
                  sra          t3, t4, s10
                  mulhu        t5, a7, a1
                  mulhu        sp, s0, a4
                  srl          s8, a2, s1
                  xor          gp, a7, a7
917:              srli         gp, s4, 37
                  sll          a6, s4, t6
                  andi         t4, s6, 1726
                  slli         t5, zero, 8
                  srliw        s0, a1, 17
                  la           a5, region_1+1120 #start riscv_load_store_rand_instr_stream_1
                  mulh         s7, a3, s4
                  lb           s8, 105(a5)
                  lw           a6, -876(a5)
                  sb           s8, -807(a5)
                  divw         t1, s7, s7
                  auipc        t3, 181754
                  divuw        t4, s2, s2
                  sb           s5, -257(a5)
                  addi         s11, s4, 1922
                  sb           a6, 226(a5)
                  sh           a4, 638(a5)
                  mulw         t2, s5, s10
                  lb           zero, 451(a5)
                  lui          t5, 326791
                  lb           a6, -1023(a5)
                  divu         a7, s0, s8
                  lb           tp, 171(a5)
                  divw         s2, a7, s4
                  nop
                  remuw        sp, s8, s10
                  lb           s6, 815(a5)
                  or           t2, t3, t3
                  mulh         sp, tp, t0
                  slti         a6, t5, 970
                  lb           s10, 517(a5)
                  lbu          a0, 707(a5)
                  lbu          t4, 873(a5)
                  lbu          tp, -816(a5)
                  srai         s7, s6, 6
                  sra          s11, t3, s3
                  slli         t4, a4, 21
                  srliw        s8, s11, 7
                  sb           s8, 188(a5)
                  slti         s3, t4, 563
                  mulhu        zero, ra, t0
                  lb           s11, 569(a5)
                  mulhsu       s11, a4, s5
                  srliw        t0, a1, 5
                  sh           s7, -458(a5) #end riscv_load_store_rand_instr_stream_1
                  add          ra, s11, sp
923:              addiw        a4, s4, 774
                  remu         a5, a3, a6
                  auipc        tp, 532962
                  xor          s1, s10, a7
                  mulw         t5, s11, s11
                  nop
                  slti         t4, s1, 319
                  divuw        s10, t2, a1
                  bltu         s8, gp, 942f
                  mulhsu       gp, s9, s8
                  bgeu         t3, s9, 944f
                  srl          t0, a3, s8
                  mulhu        a1, t2, ra
                  andi         s0, gp, 1598
                  andi         s7, s5, 360
                  divw         t5, sp, t4
                  divu         t2, tp, s0
                  srl          t2, tp, a6
                  div          a2, s4, t1
942:              sraiw        s3, sp, 24
                  sra          sp, a4, s3
944:              sraiw        t3, gp, 10
                  add          s2, s4, s1
                  bltu         a5, a1, 964f
                  divw         s11, t2, s11
                  divuw        gp, a1, s2
                  srli         s8, t5, 52
                  andi         s8, s2, -2044
                  slli         a1, s4, 7
                  bne          t5, tp, 962f
                  sltu         t4, s11, tp
                  divu         s6, a1, s2
                  slti         s8, s7, 1142
                  mulw         s1, s9, t4
                  bltu         sp, zero, 974f
                  sltiu        t1, t0, -1199
                  slti         a3, a5, -1894
                  sraw         s2, a5, a3
                  remu         sp, t6, t0
962:              or           a1, a4, t2
                  rem          sp, a4, s0
964:              mulw         sp, s7, s7
                  bltu         ra, sp, 978f
                  beq          s5, sp, 973f
                  divuw        t0, s5, t0
                  sltu         gp, s8, s2
                  mulhu        a6, t3, t0
                  nop
                  divu         sp, a5, ra
                  div          ra, zero, s8
973:              mulhu        a0, t5, s7
974:              slti         t3, gp, 196
                  mul          s3, t6, a7
                  rem          s4, gp, s1
                  mulhu        t2, tp, ra
978:              bltu         s8, t1, 996f
                  bne          s3, s9, 997f
                  divuw        t2, sp, t1
                  slli         a1, s10, 54
                  sll          t1, s6, gp
                  andi         a6, a4, -1443
                  and          s4, t6, s5
                  mulhsu       ra, s11, t0
                  sltu         t5, s2, t4
                  bltu         s0, s0, 994f
                  bgeu         ra, a1, 1001f
                  and          t2, s4, t1
                  subw         s2, gp, t4
                  bne          t1, s1, 1005f
                  addiw        t0, s9, -1329
                  sltu         a7, s0, t1
994:              sub          gp, s0, sp
                  sltiu        ra, s5, 1735
996:              sraiw        t2, s11, 14
997:              srli         zero, a3, 38
                  auipc        tp, 610219
                  or           t4, zero, t6
                  and          gp, s3, t0
1001:             ori          a3, s0, 269
                  remu         s3, s7, s5
                  addi         s4, s5, -151
                  sraiw        ra, sp, 10
1005:             auipc        a3, 145910
                  or           s11, t0, a2
                  xor          s1, t2, s7
                  mulh         ra, t0, sp
                  sra          s11, s10, a7
                  addw         gp, a1, sp
                  subw         s4, a0, a6
                  sllw         a4, a0, a1
                  mulh         s7, s5, t2
                  nop
                  mulhu        a0, a7, tp
                  bgeu         t6, t4, 1025f
                  srl          t2, gp, a7
                  sra          s11, s1, t5
                  xor          ra, a7, t0
                  slt          s1, a5, t6
                  mul          a6, s9, a2
                  bltu         a6, s4, 1033f
                  mul          a4, t1, t6
                  and          s7, s0, s11
1025:             xor          s0, t6, s3
                  srai         sp, s5, 43
                  and          a6, s1, zero
                  divw         a0, sp, gp
                  mulhsu       tp, s4, t4
                  srai         t0, t5, 48
                  bne          s7, t0, 1042f
                  srli         gp, a2, 32
1033:             ori          gp, t0, 1591
                  sltu         a6, s3, a1
                  ori          s0, s10, 386
                  beq          s1, s8, 1046f
                  div          a6, a3, t5
                  sltu         s11, s8, zero
                  bne          s3, t5, 1048f
                  mulhu        s11, a4, gp
                  and          sp, a2, zero
1042:             ori          tp, t3, 1383
                  slli         zero, a2, 59
                  sub          s1, s5, t6
                  nop
1046:             addi         a6, gp, 1556
                  mulhu        t5, sp, s8
1048:             mulhsu       gp, t6, t6
                  ori          sp, tp, -1353
                  slliw        s4, s1, 3
                  addw         a0, s7, sp
                  ori          t1, tp, -1760
                  remuw        s1, sp, a4
                  bne          s11, s8, 1059f
                  remu         s10, a7, s4
                  ori          t4, zero, 968
                  nop
                  sub          a4, s7, t5
1059:             or           a1, a7, t6
                  remuw        s3, t6, s2
                  blt          s8, s9, 1065f
                  addw         t3, s4, a6
                  rem          tp, t3, s7
                  mul          a2, tp, a7
1065:             remu         t3, s1, a2
                  divuw        a3, a5, t2
                  xor          a0, gp, t4
                  divu         s4, s3, s10
                  remw         t0, a4, t2
                  sraiw        zero, a1, 12
                  remw         s7, zero, a7
                  remw         gp, a2, a1
                  sraiw        a2, a4, 28
                  remw         s1, a5, s1
                  sllw         a0, s1, sp
                  srlw         s11, a4, s1
                  auipc        a7, 385704
                  sra          s3, s2, zero
                  remuw        t4, a7, zero
                  remw         s7, gp, t0
                  addi         a2, t4, -17
                  slli         tp, s3, 55
                  mul          s6, t5, zero
                  sub          s4, a7, t2
                  subw         a2, a7, s7
                  slliw        a6, tp, 7
                  divuw        a7, s10, t0
                  ori          s4, t5, -410
                  mulh         a1, t6, t2
                  sltu         t3, s0, a4
                  xor          s10, s10, t4
                  mulhu        t3, s11, s8
                  xor          s7, t4, s2
                  slti         t3, a7, 899
                  addi         t3, sp, -1750
                  rem          sp, s9, sp
                  xori         s11, s10, -1458
                  divu         s3, s11, s5
                  bge          t5, s9, 1117f
                  auipc        gp, 786326
                  ori          a0, s10, -1904
                  addw         t4, s4, a1
                  bne          a7, ra, 1120f
                  xori         t1, ra, -600
                  divu         s6, ra, s2
                  beq          sp, s4, 1117f
                  xor          a4, s7, s7
                  andi         s6, s6, 1889
                  and          a2, t5, a5
                  sraw         t2, ra, s8
                  xori         t0, tp, 1706
                  xor          t2, s7, s2
                  divw         zero, a1, s5
                  srl          tp, s10, s5
                  divuw        a0, a6, t4
                  bne          a7, s5, 1136f
1117:             mulh         s2, t1, s9
                  addi         t1, tp, 691
                  blt          a0, s9, 1128f
1120:             srli         a1, tp, 17
                  nop
                  sra          s1, sp, a3
                  mulhu        s2, s11, s10
                  sll          ra, a2, t3
                  subw         sp, a2, s6
                  divu         zero, a1, a0
                  mulhsu       t3, s9, ra
1128:             xor          s7, s0, ra
                  remu         s11, a4, t1
                  sraw         s4, a2, sp
                  divuw        s2, a2, t0
                  srliw        a1, gp, 12
                  slli         t4, s1, 3
                  srlw         s11, s5, a3
                  bltu         s1, a3, 1153f
1136:             or           a1, t1, zero
                  slli         tp, a6, 4
                  remu         a4, a0, zero
                  sll          t4, s5, s0
                  and          sp, s5, s6
                  srliw        a7, a1, 4
                  lui          s8, 603705
                  divuw        s1, s8, s4
                  addw         a7, a2, t0
                  sll          s1, s0, s8
                  sub          t2, t5, ra
                  addi         t2, a2, 1844
                  andi         s7, t2, -188
                  sltiu        s0, a7, 1787
                  auipc        zero, 1006293
                  nop
                  srl          s10, s8, t4
1153:             mulhu        s0, a6, t2
                  mulhu        s4, a3, s8
                  ori          s10, s6, -1069
                  slt          a0, s1, s11
                  divu         a1, a1, zero
                  divu         a1, s9, s10
                  and          s7, tp, t5
                  xori         t3, s4, -1104
                  beq          t3, s10, 1179f
                  or           t0, a7, sp
                  remw         s8, a2, s9
                  add          zero, s8, tp
                  srl          a4, zero, tp
                  divu         s0, a1, s0
                  add          a3, s9, s4
                  mulhu        s4, a4, s11
                  divw         t4, s4, s11
                  blt          t5, tp, 1180f
                  divw         sp, a2, t6
                  sraw         s10, a7, s10
                  slt          s0, a4, s5
                  ori          a0, t2, 1918
                  xor          t4, s5, a7
                  sraw         s10, a5, t0
                  bltu         t3, t5, 1184f
                  sra          t5, s7, zero
1179:             xori         s0, sp, -1150
1180:             sub          tp, t1, t1
                  xor          a3, s11, s11
                  remw         gp, a4, zero
                  beq          t3, s7, 1198f
1184:             srlw         t2, s9, a2
                  sraw         a1, t3, tp
                  add          ra, a4, t5
                  remw         s8, ra, t4
                  mulhsu       t3, s10, ra
                  addi         s8, a1, -545
                  beq          s1, t3, 1199f
                  lui          a1, 539808
                  bge          s11, s6, 1194f
                  xor          ra, s1, s4
1194:             remu         s6, s7, s10
                  sll          t4, t1, zero
                  sltiu        zero, a5, 1186
                  and          s1, t5, s7
1198:             remuw        s7, s4, s11
1199:             rem          t0, s11, s10
                  sltu         s7, s8, s5
                  srai         s8, t1, 4
                  bgeu         a1, zero, 1214f
                  add          sp, tp, s2
                  bne          a0, a2, 1209f
                  lui          ra, 899076
                  and          s2, s11, s6
                  bge          s8, s10, 1213f
                  divu         t2, s6, t3
1209:             sltiu        t1, s8, 191
                  slli         gp, a2, 1
                  andi         tp, s10, 373
                  remu         s2, s7, a7
1213:             addiw        gp, s5, -843
1214:             sll          gp, s2, ra
                  ori          s3, a6, -838
                  sllw         s6, s7, s0
                  or           sp, zero, a3
                  mul          tp, s2, a6
                  sub          a0, a2, s3
                  bgeu         s11, a5, 1237f
                  srli         zero, s2, 20
                  slli         s1, s10, 4
                  remuw        t2, s5, s5
                  mulh         s1, s0, t3
                  sra          a7, s9, a6
                  slt          a4, t2, s0
                  divuw        tp, tp, s7
                  add          sp, a4, s4
                  addw         t1, t1, s8
                  sll          sp, zero, ra
                  auipc        a1, 654130
                  bne          a1, a2, 1234f
                  lui          s10, 465998
1234:             remw         s6, a2, a4
                  sllw         sp, a5, zero
                  addi         t4, s11, 1035
1237:             rem          s3, t1, a7
                  div          s2, t1, t1
                  or           a5, a4, s6
                  srai         s2, s11, 19
                  sllw         s4, t6, s7
                  srl          a5, a1, t5
                  add          a1, s4, s6
                  sraw         s8, a6, s4
                  remw         t1, a5, gp
                  divw         zero, s6, a5
                  auipc        a1, 290987
                  div          a5, s10, s8
                  bgeu         t2, s9, 1267f
                  bne          zero, t6, 1264f
                  mulhsu       a3, ra, ra
                  mulhsu       t2, a4, s5
                  srlw         zero, a2, a6
                  slliw        s2, a0, 13
                  addiw        t5, t1, -893
                  subw         ra, s1, s7
                  remuw        zero, a3, t3
                  sraiw        s11, s2, 28
                  remuw        ra, s5, s0
                  sllw         t2, t1, s3
                  bltu         t6, sp, 1265f
                  srl          s10, s1, gp
                  mulhu        s2, gp, s0
1264:             sll          s8, t4, s3
1265:             sllw         s3, t2, s6
                  mul          t4, t6, t5
1267:             sll          sp, s5, ra
                  sll          a6, s8, s3
                  add          t3, ra, s2
                  slli         a3, s11, 11
                  srliw        gp, gp, 13
                  sraiw        tp, t4, 21
                  bltu         s9, s8, 1280f
                  srai         tp, s2, 54
                  sub          t5, gp, s0
                  bgeu         a1, s1, 1281f
                  sraw         t1, s7, s0
                  slt          tp, t6, t1
                  nop
1280:             sllw         t0, s10, s4
1281:             sraiw        s3, t3, 25
                  lui          a3, 327396
                  mulhu        a6, s5, a4
                  sltu         a4, a1, a0
                  slt          a5, zero, gp
                  div          ra, s6, t1
                  div          t5, a3, a0
                  slli         t5, a5, 24
                  andi         s7, s4, 377
                  auipc        ra, 163360
                  xori         s3, t4, 1772
                  andi         s8, a0, 877
                  slt          s3, a2, a0
                  mul          s0, t5, t4
                  beq          s4, sp, 1304f
                  blt          a6, t3, 1316f
                  srai         s6, s6, 8
                  remu         sp, t0, a3
                  mulh         t1, a5, a7
                  remuw        s0, tp, a4
                  sra          s0, s6, s0
                  auipc        tp, 685133
                  slli         gp, ra, 61
1304:             auipc        t4, 481623
                  divw         a5, s10, a6
                  remuw        tp, s10, t5
                  slli         t4, s8, 14
                  sltu         s8, a2, s1
                  and          a5, a3, t1
                  mulw         t2, s11, a5
                  sraw         s7, s6, s6
                  addi         t4, t1, -46
                  add          zero, a7, s7
                  bgeu         tp, t1, 1320f
                  xori         t5, a3, 1247
1316:             mulh         s10, a4, s6
                  andi         s11, t2, -427
                  mul          sp, sp, sp
                  lui          t1, 491080
1320:             blt          s7, s1, 1329f
                  divu         s4, t1, tp
                  subw         a3, zero, a4
                  sraw         a3, s9, s8
                  sraiw        s2, s9, 6
                  srliw        s11, s11, 17
                  mulhsu       s3, t2, zero
                  remu         a7, s1, s10
                  sraw         a5, a3, s1
1329:             beq          s8, a2, 1339f
                  mulhsu       a5, s6, ra
                  and          s8, a3, s2
                  sllw         a7, t3, t0
                  xori         s6, s4, -1700
                  sub          s11, a5, zero
                  xori         s3, a1, 394
                  mulhsu       ra, a0, t1
                  bge          t0, s4, 1348f
                  or           a0, zero, a1
1339:             addw         tp, a5, a6
                  mul          a6, sp, tp
                  sllw         a4, a0, t4
                  sraiw        s11, s7, 15
                  beq          s5, a3, 1361f
                  srlw         t0, sp, gp
                  blt          s2, a5, 1356f
                  lui          s3, 745776
                  bne          zero, tp, 1352f
1348:             srlw         a3, s6, s11
                  subw         s8, t3, a7
                  subw         a0, a2, t2
                  remw         s11, s10, s5
1352:             slti         a2, s1, 1763
                  bge          t3, s6, 1365f
                  slt          a2, s1, s9
                  srlw         t4, a6, t6
1356:             srliw        a2, a5, 1
                  srliw        s0, a6, 6
                  sltu         a2, s4, s3
                  slliw        s7, s11, 3
                  rem          a5, s10, a6
1361:             add          zero, tp, a0
                  or           gp, a3, a0
                  divuw        s7, s2, s2
                  mulw         a3, a0, s1
1365:             or           s0, a2, a0
                  srai         a1, sp, 33
                  mulw         s4, ra, s1
                  sraw         a5, a7, tp
                  or           a0, t5, s6
                  bltu         s11, a5, 1379f
                  blt          s0, a1, 1381f
                  slli         s0, s2, 45
                  remw         s7, s3, a3
                  add          a4, s4, s3
                  addiw        s11, s8, 1598
                  auipc        t5, 557589
                  ori          a6, a2, 1910
                  slti         s4, t3, -306
1379:             divuw        s6, s2, s1
                  sraw         t0, a6, a6
1381:             slti         a3, s10, 971
                  addi         s6, t1, -921
                  srl          a1, s8, a7
                  slli         ra, s2, 57
                  sltiu        s0, s5, -959
                  srli         a4, a4, 23
                  add          a7, t5, t2
                  div          s6, zero, tp
                  mul          s1, t2, a5
                  sraiw        a1, s7, 7
                  blt          s8, s7, 1402f
                  sltu         sp, t3, t6
                  and          sp, s1, t3
                  slt          s1, t3, s1
                  lui          s8, 415249
                  sll          s1, s1, s6
                  xor          a6, a1, s3
                  ori          t1, s1, 1993
                  divuw        t3, t6, a5
                  srli         s1, s4, 6
                  and          s6, s3, a2
1402:             mulh         a7, s7, s9
                  subw         s0, s3, t0
                  mul          a0, t1, ra
                  remw         s7, t2, a6
                  slt          a7, s2, a4
                  remu         s11, t5, a5
                  add          s11, t5, s4
                  srli         s8, a4, 19
                  slt          s7, a5, a4
                  addw         t3, a3, a4
                  andi         s1, a7, 1102
                  srli         t0, s11, 19
                  addw         t3, t0, gp
                  mulhu        a2, s2, ra
                  srli         a6, s1, 20
                  ori          s7, gp, -41
                  remuw        a4, a4, s11
                  and          s0, s4, ra
                  ori          ra, s3, -1638
                  subw         a6, a2, t6
                  slti         s6, t6, -1948
                  remu         a5, s7, s1
                  mulw         sp, a4, a6
                  mulhsu       a5, s3, zero
                  remw         t4, t4, s0
                  mulh         a0, s2, s5
                  andi         s4, a3, 486
                  srai         gp, sp, 58
                  bltu         s11, gp, 1443f
                  bge          t1, s3, 1444f
                  xori         a0, tp, -1578
                  bltu         t6, s6, 1451f
                  mulh         a2, s3, s2
                  remuw        s8, a4, s2
                  beq          a1, a6, 1454f
                  div          t2, a7, a6
                  slli         s7, s3, 8
                  bne          a7, t6, 1448f
                  add          s0, t2, s11
                  srl          s10, t2, s7
                  addw         t4, sp, tp
1443:             addw         s3, t6, s9
1444:             sllw         s11, t4, a4
                  divuw        s11, a0, s7
                  bltu         s0, t6, 1453f
                  div          t0, s10, t6
1448:             divw         t2, a0, a6
                  blt          s9, s10, 1464f
                  mulhu        a3, a6, t6
1451:             auipc        s1, 545251
                  divu         a2, t0, a4
1453:             rem          t0, s11, t4
1454:             sub          s10, s8, s0
                  srai         t2, s1, 50
                  xor          t5, tp, a0
                  mulw         s10, a0, s0
                  addi         a0, zero, -1509
                  ori          zero, t5, 515
                  and          s4, a1, t3
                  remw         t2, t6, a3
                  sraiw        s0, s8, 20
                  rem          s4, ra, ra
1464:             nop
                  bge          t1, ra, 1483f
                  divw         t5, a6, a3
                  ori          t3, a2, -502
                  remw         a2, ra, s7
                  xori         s10, s6, 1828
                  mulhsu       t1, a3, a5
                  bge          t5, t1, 1478f
                  addi         t5, ra, -77
                  bne          s4, tp, 1490f
                  auipc        s1, 674089
                  srl          s10, t4, t6
                  nop
                  remu         s1, a5, s4
1478:             sub          a1, a6, s5
                  slliw        sp, tp, 8
                  remuw        t5, zero, s9
                  mul          s11, s4, ra
                  remu         s7, s1, t0
                  la           s0, region_0+211 #start riscv_load_store_rand_instr_stream_6
                  sw           t3, 5(s0)
                  lhu          s11, -3(s0)
                  addi         tp, s6, -1598
                  sh           t4, 5(s0)
                  sraiw        a3, t4, 1
                  lbu          a7, -4(s0)
                  lb           a1, 6(s0)
                  lb           a6, 9(s0)
                  sb           a3, 6(s0)
                  lb           t1, 15(s0)
                  sltu         s7, s11, s2
                  lb           a3, 12(s0)
                  lbu          s11, 9(s0)
                  lbu          t0, 13(s0)
                  lbu          s4, 4(s0)
                  lb           s1, -10(s0)
                  sb           s2, -3(s0)
                  sw           a0, -7(s0)
                  xori         zero, s4, -194
                  sh           tp, 3(s0)
                  sb           ra, -16(s0)
                  sd           a4, -3(s0)
                  sraiw        sp, s3, 18
                  lb           a1, 10(s0)
                  lh           s4, 7(s0)
                  mulw         s10, s0, s4
                  slt          zero, s8, gp
                  sb           t5, 16(s0)
                  and          gp, tp, s6
                  sh           zero, -13(s0)
                  mulh         t0, s0, tp
                  lb           a6, 14(s0)
                  lb           s11, -6(s0)
                  sraiw        t4, t6, 9
                  sub          a3, tp, sp
                  lhu          a4, -9(s0)
                  slt          tp, gp, s1
                  lwu          a4, 13(s0) #end riscv_load_store_rand_instr_stream_6
1483:             sll          tp, a5, s6
                  addw         s10, t0, a5
                  subw         tp, tp, a7
                  sltiu        s8, a5, -403
                  slliw        s0, t3, 13
                  xor          s2, a1, s9
                  remw         a0, t4, s0
1490:             bltu         t0, s8, 1495f
                  srlw         a0, t3, s4
                  divw         s8, a0, s2
                  mulw         a5, a5, tp
                  srlw         s11, s4, s0
1495:             slliw        a5, s1, 18
                  subw         s7, ra, a3
                  subw         a7, t6, a2
                  bgeu         s8, sp, 1503f
                  auipc        s4, 898595
                  divu         s4, zero, a3
                  addiw        s3, t3, 393
                  mul          a5, a0, s5
1503:             addiw        s2, a2, -633
                  sraw         s10, a2, s7
                  addw         a5, t4, t4
                  nop
                  divuw        t2, t1, s1
                  blt          s0, s11, 1519f
                  beq          a4, t2, 1513f
                  nop
                  mulhsu       t5, t3, a4
                  srli         s1, s10, 24
1513:             srliw        s7, s11, 1
                  srliw        t4, a4, 10
                  slli         t2, s10, 12
                  remuw        gp, s10, t3
                  divuw        a7, s3, t5
                  srlw         a7, s3, a4
1519:             bge          t6, zero, 1521f
                  sltiu        t0, s9, 1352
1521:             remu         s7, s6, a2
                  and          zero, a3, t6
                  addi         a5, a3, -197
                  andi         a3, a0, -199
                  slti         s11, a3, -1717
                  addi         ra, a5, -1711
                  addw         a5, t3, s2
                  div          s11, a2, s3
                  mulhsu       a0, s7, a2
                  slti         sp, tp, -1564
                  bge          t5, s8, 1542f
                  mulh         t2, t0, t4
                  divu         s6, s11, s7
                  andi         t1, a3, -153
                  sltiu        a3, t6, 844
                  mulw         t5, t3, t6
                  divw         a0, s5, a6
                  mulh         t3, s8, zero
                  remu         s4, s6, s4
                  beq          t4, s11, 1547f
                  srlw         s0, a0, s0
1542:             remu         a4, a7, a4
                  srli         s3, s9, 48
                  sll          s7, t4, a1
                  remu         t5, a6, a7
                  mulhu        sp, a4, t1
1547:             xori         s0, t4, 230
                  mulw         s0, ra, a1
                  sllw         ra, a6, gp
                  srl          a0, gp, s11
                  srliw        s1, a6, 4
                  divuw        sp, gp, s10
                  srl          s4, s11, zero
                  addw         s7, a1, a5
                  rem          a5, t0, t6
                  div          s3, a5, t0
                  bge          s10, t2, 1567f
                  auipc        gp, 830200
                  nop
                  ori          gp, t6, -1910
                  addi         s1, sp, -1789
                  sltu         a5, s7, s4
                  add          s7, a1, s7
                  srli         tp, a1, 48
                  bltu         sp, s10, 1574f
                  mulhsu       t4, ra, s1
1567:             sllw         a0, s0, sp
                  xor          s8, a6, t3
                  slti         s3, s5, -2042
                  mul          zero, t2, s2
                  sllw         s3, gp, zero
                  add          sp, s5, s0
                  auipc        s6, 520106
1574:             bgeu         s1, t0, 1587f
                  sub          a6, a5, t0
                  mulh         t5, t3, s3
                  divu         s4, s6, s5
                  sub          gp, a7, s2
                  addi         zero, t6, 1754
                  slt          a3, a7, s11
                  mulhsu       a7, s2, s8
                  mulhsu       t1, s8, s2
                  and          s6, s4, a0
                  sllw         t3, gp, s5
                  mulh         s4, t2, t1
                  addi         s8, s10, 1172
1587:             sllw         a4, s5, s7
                  remu         gp, a4, s11
                  xori         t3, ra, -947
                  lui          s6, 486335
                  slliw        s11, s10, 14
                  srai         a1, gp, 45
                  blt          s6, s3, 1602f
                  bgeu         s10, s0, 1612f
                  remuw        a7, a7, t4
                  remu         sp, t4, s7
                  sltu         ra, t6, sp
                  srli         a3, t6, 36
                  bge          gp, a5, 1617f
                  slt          s2, s7, a7
                  srl          s6, zero, a4
1602:             sll          s0, gp, s8
                  addiw        a0, s7, 1429
                  sub          s7, s7, s0
                  xori         s4, t1, 146
                  sllw         a0, s9, a4
                  mulhsu       a0, s4, t4
                  addw         s2, a3, ra
                  sub          a3, s11, a4
                  bne          s8, a3, 1627f
                  xori         s4, a4, 1673
1612:             remw         gp, a4, t3
                  divuw        a0, a0, s8
                  xori         a5, gp, -1201
                  srai         s2, gp, 24
                  subw         a0, a7, a5
1617:             divw         a4, a1, s2
                  and          gp, s0, a7
                  blt          s2, a4, 1632f
                  beq          a5, s7, 1634f
                  ori          a6, s9, -318
                  bge          s3, s5, 1640f
                  add          ra, t6, t2
                  add          a2, s11, s9
                  slli         zero, a4, 13
                  div          t4, a1, t4
1627:             srai         tp, s9, 32
                  addiw        a7, s11, 572
                  srlw         s8, s7, gp
                  lui          a4, 54941
                  bltu         a1, t3, 1640f
1632:             auipc        zero, 977819
                  divuw        tp, t2, s11
1634:             div          t5, sp, s4
                  remuw        gp, t4, s10
                  remuw        t4, s11, tp
                  addi         t3, ra, -497
                  bltu         t5, t5, 1656f
                  and          s7, tp, t2
1640:             sltu         s6, a6, a4
                  mulw         s2, a3, zero
                  bne          a2, zero, 1651f
                  mul          t2, t4, t2
                  sltiu        t2, a5, -245
                  subw         zero, s3, a0
                  mul          a6, zero, sp
                  mulh         zero, t0, a3
                  divuw        a1, s7, t4
                  andi         a6, s5, 694
                  remuw        a5, s2, a6
1651:             srlw         zero, s9, a1
                  bgeu         t1, s8, 1659f
                  mulw         a4, t4, t1
                  bge          a2, t4, 1664f
                  beq          zero, a1, 1670f
1656:             sltu         s6, tp, a4
                  srai         s11, zero, 16
                  rem          a1, t1, s10
1659:             addi         s1, s1, 897
                  div          a4, t2, t5
                  addiw        a2, t3, 73
                  lui          s0, 731959
                  slt          a3, a0, t6
1664:             remu         a3, s2, s5
                  xor          a1, s0, sp
                  mulh         a0, s1, a4
                  rem          a6, s3, a2
                  divw         a2, a3, t6
                  sraiw        s11, gp, 7
1670:             sllw         s4, tp, s7
                  sltu         t3, ra, sp
                  addiw        s4, s3, 325
                  addw         t3, t3, s2
                  sraw         s11, t4, s1
                  mul          s4, a0, a2
                  divw         t1, a5, s4
                  sraw         t5, a4, s2
                  srl          t4, s11, a7
                  srl          t2, a3, s10
                  div          a6, s9, t4
                  remu         t3, a4, tp
                  mulh         a7, t5, s6
                  blt          s0, tp, 1690f
                  add          a4, s7, a2
                  remuw        s2, gp, a2
                  andi         tp, s10, -378
                  bne          s2, s5, 1704f
                  mulhsu       t3, s3, s6
                  slli         s0, sp, 38
1690:             divu         a4, a1, t0
                  slti         t3, s8, -1480
                  bne          tp, a2, 1703f
                  nop
                  nop
                  srliw        t1, a6, 20
                  srai         gp, t3, 58
                  blt          t0, zero, 1717f
                  divuw        gp, s0, sp
                  add          zero, t3, sp
                  mulh         a6, a1, s11
                  andi         s2, a2, 1015
                  div          t3, a7, a1
1703:             sltiu        t4, s7, 1859
1704:             sll          s1, s11, gp
                  bge          t6, sp, 1723f
                  slti         a6, s7, -327
                  beq          ra, s1, 1719f
                  mul          zero, t6, s0
                  srlw         s3, ra, a3
                  sraw         a3, t2, s4
                  xor          ra, t3, s3
                  slli         s1, a0, 38
                  srai         t4, t0, 30
                  srai         s3, s6, 3
                  sub          t3, s0, zero
                  remu         s7, t3, t1
1717:             sra          a1, s6, t3
                  lui          a0, 885455
1719:             xori         a7, s11, -1042
                  or           s11, a3, a2
                  srliw        zero, a2, 19
                  bne          s10, zero, 1728f
1723:             rem          t5, s2, s5
                  divuw        gp, t4, tp
                  srlw         s0, gp, ra
                  ori          a0, s6, 1980
                  srlw         s4, a1, a4
1728:             mulw         a1, a4, a6
                  lui          t5, 593399
                  slt          t0, t6, s4
                  divuw        a5, t1, a1
                  divuw        s0, a3, a2
                  slli         a5, a6, 40
                  sra          a5, s9, s8
                  addw         s3, a5, t0
                  ld           ra, 8(s9)
                  divw         s1, t4, s8
                  slti         t3, s1, -1506
                  sraw         s2, s10, a3
                  rem          a2, s2, gp
                  addi         s9, s9, 16
                  mulhu        t1, tp, a2
2295:             addi x9, x1, 1
2295:             jalr x9, x9, 0
sub_8:            beq          s6, a2, sub_8_stack_p
                  sltiu        zero, s1, 1628
                  mulhsu       s4, s5, s0
                  srliw        a6, s2, 12
sub_8_stack_p:    addi         s9, s9, -32
                  slliw        t3, a6, 31
                  sd           ra, 8(s9)
                  subw         s0, a7, s1
                  divw         sp, s7, s8
                  remu         s1, t6, s2
                  la           tp, sub_9
                  sub          s1, tp, a7
                  slliw        ra, a2, 8
                  addi         tp, tp, -735
                  ori          s3, s1, -1471
                  xor          a4, a4, s11
sub_8_j12:        jalr         ra, tp, 736 #jump sub_8 -> sub_9
                  slt          t0, s10, s9
                  mulh         a5, t1, t6
                  blt          s5, t1, 6f
                  bltu         s4, s2, 14f
                  sraw         s7, t0, s0
                  mulhsu       zero, a2, a0
6:                blt          t3, s9, 22f
                  sllw         a1, t0, a2
                  bltu         a5, s10, 14f
                  mul          t2, s7, s1
                  slt          ra, s7, a0
                  sraiw        t4, s0, 31
                  slliw        ra, a0, 8
                  srlw         t3, tp, s11
14:               sllw         s3, a5, s8
                  srliw        s8, t1, 14
                  mulhsu       s8, s4, a0
                  bne          gp, tp, 24f
                  mulhsu       t4, a0, tp
                  sub          s3, s9, s7
                  mulhsu       a4, t2, a6
                  mul          a6, s2, t6
22:               srai         s2, t1, 58
                  bgeu         a3, t5, 32f
24:               div          a7, s9, s7
                  sraiw        s1, s1, 20
                  addw         s10, s11, t5
                  sraw         s1, s2, t6
                  add          t5, t1, a6
                  remuw        zero, a0, s8
                  srliw        t3, t2, 20
                  sll          s8, a3, a2
32:               mulw         s1, ra, t2
                  beq          t6, t0, 41f
                  or           zero, t0, gp
                  sltiu        s2, a1, 1425
                  sllw         a0, t4, t0
                  div          t1, t5, tp
                  lui          zero, 792955
                  xori         t5, s3, 1077
                  srai         t3, s4, 21
41:               bgeu         t4, s9, 45f
                  mulhu        s11, t2, s3
                  remw         a5, tp, s0
                  xor          a0, ra, a5
45:               andi         a7, zero, 1843
                  subw         s10, s2, sp
                  addiw        s10, a4, 937
                  sraw         a2, ra, t6
                  and          t0, a7, t4
                  sraw         t1, t0, t3
                  ld           ra, 8(s9)
                  slliw        a7, s11, 13
                  addi         s9, s9, 32
                  subw         t4, t2, s6
                  remw         s6, a0, gp
                  slt          t1, s11, a4
                  remu         s3, a5, t3
75:               addi x20, x1, 0
75:               jalr x20, x20, 0
sub_7:            addi         s9, s9, -104
                  sltiu        a6, s9, 199
                  sd           ra, 8(s9)
                  addiw        t2, t3, -509
                  sraiw        a0, t6, 14
                  la           a0, region_1+31 #start riscv_load_store_rand_instr_stream_0
                  sra          t5, sp, s7
                  div          t5, ra, s10
                  andi         s8, sp, -970
                  lbu          zero, 1170(a0)
                  lhu          gp, 1515(a0)
                  srliw        s3, a3, 7
                  slli         t0, s2, 1
                  remuw        tp, a1, s10
                  lb           s6, 6(a0)
                  div          s7, a6, ra
                  srlw         ra, s1, s2
                  sra          s4, s1, s4
                  lbu          a2, 404(a0)
                  slti         ra, a7, -1491
                  lh           s11, 501(a0)
                  addw         s11, s9, s3
                  ori          s7, s11, 1770
                  slti         t5, t3, -1292
                  sh           ra, 1491(a0)
                  nop
                  slli         s8, s7, 12
                  mulhsu       s4, t6, a4
                  remu         tp, s10, t3
                  lbu          a7, 530(a0)
                  sw           s3, 1213(a0)
                  lw           t1, 1521(a0)
                  mulh         t0, t2, t0
                  sllw         zero, t2, t1
                  mulhu        zero, a7, a2
                  mulh         s2, s11, t0
                  lh           gp, 961(a0)
                  sll          t2, s0, t4
                  divuw        t3, t1, a2
                  lh           a6, 899(a0)
                  and          zero, sp, s9
                  mulhsu       s3, sp, s7
                  lb           a3, 1930(a0)
                  sb           sp, 248(a0) #end riscv_load_store_rand_instr_stream_0
                  sraiw        zero, t4, 23
                  slt          s10, s1, s2
                  andi         ra, s0, 1893
                  sra          t1, t3, a3
                  slti         s8, t2, -1973
                  divu         a4, t6, s9
                  slliw        s1, s4, 10
                  lui          a5, 109379
                  lui          s0, 617835
                  divw         s10, a0, t3
                  addw         t4, s7, a2
                  mul          s8, a0, a0
                  addi         t1, t0, -1109
                  divw         s10, s0, s10
                  bgeu         s0, t3, 28f
                  srliw        s8, tp, 0
                  ori          ra, zero, 1200
                  or           t5, a4, t4
                  sra          zero, s8, s4
                  remw         s3, s10, t5
                  subw         a0, s8, s4
                  addiw        a1, s2, -1647
                  sub          s7, a4, s9
                  srli         a3, s6, 51
                  sll          a3, t5, a3
                  remw         a6, s1, s4
                  mulw         a5, sp, t6
                  mulhsu       t2, s4, a4
28:               divuw        s4, a6, s8
                  sraiw        s3, t5, 5
                  slliw        a4, a2, 30
                  div          t0, zero, a1
                  sub          t4, s6, s4
                  nop
                  or           t2, s3, s6
                  srli         t3, s6, 53
                  sra          sp, t1, s6
                  mulh         s0, a4, t0
                  and          zero, s2, a4
                  beq          t6, sp, 46f
                  srliw        a2, zero, 26
                  sraw         ra, s7, s11
                  mul          a0, t4, tp
                  beq          s4, s10, 63f
                  mulhu        s11, s1, s2
                  divw         a5, a1, t2
46:               addw         s6, s1, t0
                  srli         s4, s6, 27
                  or           zero, a0, s3
                  la           t1, region_0+1431 #start riscv_load_store_rand_instr_stream_1
                  lbu          a7, -10(t1)
                  mulw         t3, t2, sp
                  lb           a0, -35(t1)
                  sh           s7, 3(t1)
                  xor          t4, a0, s10
                  mulw         a7, a0, a7
                  sllw         ra, s1, a3
                  lb           t4, 32(t1)
                  slt          ra, s0, t5
                  sh           s10, 15(t1)
                  srai         a1, s2, 62
                  divu         t4, s1, zero
                  sra          a4, t2, a2
                  lhu          t4, 11(t1)
                  lb           s7, 51(t1)
                  xori         a1, tp, 484
                  sh           t3, -5(t1)
                  sltu         t5, zero, tp
                  srlw         t2, s8, s5
                  mulh         a7, a7, a5
                  lbu          a4, 16(t1)
                  sll          s6, s1, a4
                  addiw        tp, s8, 1626
                  nop
                  divw         s8, s5, a3
                  sltiu        gp, a7, -47
                  sh           a6, -23(t1)
                  lb           ra, 32(t1)
                  auipc        t0, 42874
                  sllw         a2, t1, s8
                  lhu          zero, 43(t1)
                  divuw        a6, s6, tp
                  divw         t3, s4, s10
                  lb           tp, 30(t1)
                  mulhsu       t3, a7, a7
                  lb           s4, 49(t1)
                  sb           t6, 30(t1)
                  lb           a6, -54(t1) #end riscv_load_store_rand_instr_stream_1
                  and          t0, t3, s0
                  sub          gp, s10, s6
                  beq          t3, s5, 65f
                  div          a4, s8, zero
                  sltiu        s7, s8, 393
                  addw         a0, s8, s6
                  slliw        t0, s3, 13
                  mulh         s1, s8, s3
                  bgeu         s10, a3, 70f
                  lui          sp, 644135
                  div          t2, a4, ra
                  slt          s3, s7, a3
                  remw         a3, s3, s4
                  xori         s4, s4, -1657
63:               remw         s2, s9, a5
                  srlw         gp, t1, a1
65:               addw         s4, t3, a7
                  divu         t1, s1, s8
                  divuw        s11, s10, s8
                  sltiu        s7, s2, 1408
                  remu         t2, t6, s8
70:               bgeu         s6, tp, 80f
                  addw         a2, s4, t4
                  sub          s8, s3, t1
                  bltu         zero, s1, 93f
                  slt          s7, s4, t3
                  slli         s1, s5, 46
                  srai         s7, a3, 27
                  div          t4, s3, s3
                  sraw         t3, s8, a6
                  remu         s11, zero, a5
80:               mulh         t3, a4, t0
                  mulw         s2, t3, a2
                  rem          zero, t0, s6
                  ori          sp, a4, -1394
                  blt          a0, t6, 104f
                  divw         a1, gp, s1
                  nop
                  bgeu         ra, zero, 94f
                  srlw         s7, s8, a4
                  andi         t2, a1, 1723
                  bne          s3, zero, 108f
                  remuw        gp, t4, a5
                  remw         a7, a0, s5
93:               mulh         ra, s3, s10
94:               sltiu        s8, s5, -187
                  divw         gp, a1, zero
                  lui          a6, 606786
                  srlw         tp, s5, ra
                  bge          a5, s0, 105f
                  rem          t3, a1, s6
                  addiw        a6, s7, 1161
                  blt          s4, s7, 109f
                  subw         t4, s4, a2
                  remw         s1, a7, s10
104:              srliw        t4, sp, 13
105:              addw         a0, s6, t5
                  and          a7, t4, s5
                  slliw        s11, t0, 27
108:              addi         a5, s0, -383
109:              auipc        a0, 498663
                  remuw        tp, ra, s3
                  sltiu        a4, a7, -1628
                  sll          s4, ra, s9
                  div          s10, a2, t1
                  bgeu         s4, s8, 119f
                  ori          ra, a2, 1149
                  srli         s0, t6, 23
                  remw         s8, ra, t4
                  remuw        t0, t0, a3
119:              sltu         a2, s0, t5
                  xor          a3, s9, s8
                  add          tp, s9, s4
                  mulhsu       s2, s2, sp
                  auipc        ra, 399529
                  divu         sp, a0, s8
                  remu         t4, t4, s2
                  addi         s10, a3, 359
                  bne          s11, s6, 129f
                  addi         s8, a0, -525
129:              lui          t0, 669793
                  ori          s11, a7, 693
                  sllw         s10, t2, ra
                  subw         t3, a5, s5
                  mulw         a4, s0, s5
                  lui          s4, 1006381
                  divw         a6, t3, s11
                  mulh         zero, t2, a7
                  mulhu        s10, tp, s11
                  mulhu        s1, a7, s7
                  srlw         s3, a4, t3
                  nop
                  bge          t4, gp, 142f
142:              nop
                  srliw        s8, s0, 29
                  nop
                  auipc        a5, 75157
                  slli         ra, s9, 58
                  srliw        t4, s3, 12
                  lui          a1, 224041
                  bgeu         sp, sp, 160f
                  divuw        s4, s2, t4
                  lui          s11, 127190
                  ori          t0, s7, -1489
                  addw         a3, t2, t4
                  srl          a1, s9, t3
                  lui          s7, 757046
                  rem          tp, s5, a4
                  remu         gp, s11, s8
                  srli         gp, t4, 49
                  remuw        t5, a6, gp
160:              blt          a6, tp, 180f
                  divuw        a1, s0, t0
                  sra          t2, s11, t5
                  ori          s2, s5, -732
                  mulhsu       t1, a2, a4
                  rem          zero, a6, sp
                  srlw         a1, t0, s10
                  and          s1, s11, tp
                  sllw         t2, a0, s5
                  remuw        s3, sp, s6
                  slliw        a4, a3, 28
                  remuw        ra, s3, a2
                  remw         s8, s9, s9
                  mulhsu       t0, s11, s2
                  slt          t0, t2, t2
                  srli         a0, s11, 45
                  sub          s8, t3, a2
sub_7_j11:        jal          ra, sub_9 #jump sub_7 -> sub_9
                  slti         a7, gp, 554
                  sltiu        a1, a7, -642
                  divu         s6, t1, s8
                  bgeu         t6, a7, 182f
                  sub          a4, s6, t3
                  addw         s8, a7, s0
                  srlw         zero, a0, s1
                  mul          a3, s7, s8
                  divu         sp, a7, t3
                  srai         t2, s2, 47
                  and          t2, a6, a7
180:              subw         gp, zero, a0
                  remuw        s6, s3, t6
182:              div          ra, t4, s11
                  sltu         gp, t3, s9
                  and          s8, s8, s8
                  slt          t0, t4, s2
                  divuw        ra, t4, a3
                  div          a2, t5, a5
                  srli         s0, a7, 54
                  addw         s1, s5, s4
                  srai         zero, s10, 21
                  bltu         ra, s5, 198f
                  beq          a0, t5, 207f
                  ori          s8, s4, -1227
                  divw         t1, s7, s8
                  bltu         t4, a1, 196f
196:              div          s1, a3, s1
                  sltu         a4, s11, t2
198:              nop
                  bltu         ra, a2, 205f
                  mulw         a0, a1, t0
                  srl          a2, s7, s7
                  srlw         t1, s0, s7
                  xor          gp, t4, s9
                  subw         ra, t0, a2
205:              auipc        s1, 139898
                  divu         t2, t1, a1
207:              sltiu        ra, s0, 686
                  divw         s10, a3, s4
                  slliw        t3, a4, 31
                  sraw         gp, a7, s11
                  sra          s11, t5, s10
                  andi         s6, s1, -953
                  srli         s4, a5, 21
                  mulw         s6, t5, s1
                  srlw         s2, zero, s7
                  srlw         a4, tp, s11
                  mulh         t2, s8, t3
                  xori         a3, a3, 883
                  mul          zero, s4, gp
                  sltiu        ra, t0, -166
                  remu         s7, t6, s9
                  srli         s8, s7, 25
                  addi         a7, s6, -1705
                  bge          s10, tp, 226f
                  bge          t4, zero, 228f
226:              addiw        s8, a7, -1220
                  srl          zero, s9, t5
228:              auipc        a5, 971742
                  mul          s11, zero, a2
                  bltu         a6, t0, 240f
                  slt          sp, a2, a0
                  srl          s6, s3, a2
                  bgeu         s3, s7, 238f
                  bne          a6, s4, 250f
                  remu         s3, s2, zero
                  remu         tp, s2, zero
                  slli         a6, s1, 53
238:              sltiu        a3, s8, 373
                  remu         a2, a4, s10
240:              srliw        s2, s5, 30
                  sll          a7, a2, s8
                  remu         t0, s6, a4
                  blt          s4, s11, 252f
                  sllw         ra, t4, sp
                  mul          tp, a3, s9
                  sraiw        s4, t0, 0
                  bltu         s1, t6, 255f
                  sub          t4, s0, s2
                  ori          a2, t1, 51
250:              sra          a4, s9, t4
                  slt          tp, t2, a1
252:              mul          s11, tp, sp
                  sub          a4, a5, t2
                  sraw         s11, ra, a0
255:              bgeu         a1, t4, 259f
                  xori         s2, t0, 883
                  srai         ra, t5, 30
                  srliw        a0, s0, 19
259:              sraw         s10, s6, a3
                  remu         a5, a0, s9
                  add          a7, s10, s10
                  srai         t5, s1, 6
                  srlw         a7, s10, a6
                  divw         s3, a1, s11
                  slli         a4, zero, 17
                  mul          sp, a1, s5
                  ori          s2, a3, 1011
                  divw         ra, a1, s10
                  srlw         s4, s8, tp
                  lui          t1, 589356
                  bgeu         s0, t5, 274f
                  srlw         t0, a6, ra
                  bgeu         s0, s4, 281f
274:              mulhu        s3, sp, s2
                  mulw         t0, sp, a0
                  div          s7, s6, a0
                  addiw        a0, s7, 1958
                  slt          zero, s3, tp
                  divuw        a4, a6, a0
                  bltu         t5, a1, 295f
281:              subw         a0, s0, a4
                  addiw        a0, t3, -505
                  slli         s7, gp, 59
                  srai         t4, a1, 4
                  addw         t0, a0, a7
                  remuw        s6, a6, s1
                  div          zero, s7, a3
                  divu         a7, s5, a5
                  and          s10, a3, a3
                  divu         a5, sp, s5
                  bge          a2, t0, 302f
                  divw         s0, t1, s2
                  sraiw        t5, gp, 20
                  bgeu         s1, t1, 301f
295:              xor          t5, s0, a0
                  mulhu        a4, t0, gp
                  bne          tp, ra, 317f
                  mulhu        s0, t5, a0
                  sll          s2, t0, a1
                  lui          ra, 197813
301:              sraw         a0, t1, ra
302:              srli         t1, a6, 49
                  rem          s4, gp, t6
                  rem          a4, s10, t0
                  divuw        t2, ra, s2
                  mulhsu       s6, t1, t4
                  mulh         t0, t0, s9
                  auipc        t1, 452030
                  divu         s7, s1, s5
                  divw         a6, a4, t0
                  remw         s8, a2, s7
                  srai         a4, gp, 33
                  mulh         t2, a3, t5
                  remuw        s1, s6, a0
                  mul          t0, s6, s5
                  mulhsu       s3, a7, t5
317:              xor          s2, ra, s7
                  sraiw        a7, gp, 30
                  sub          a3, a2, a5
                  remuw        a6, t5, s11
                  sra          s7, a1, t2
                  ld           ra, 8(s9)
                  addw         s1, s6, s4
                  mulhu        a6, zero, s9
                  ori          a5, s4, 984
                  sltiu        s4, s8, 240
                  mulhu        s10, s4, t1
                  rem          s2, s7, t4
                  addi         s9, s9, 104
                  andi         t4, t4, 1734
                  sltiu        s8, s7, -1415
                  slti         a6, a7, -1150
                  rem          s0, s6, gp
426:              addi x4, x1, 1
426:              jalr x4, x4, 0
sub_3:            bne          sp, a3, sub_3_stack_p
                  srai         a6, s5, 42
                  divu         s2, s0, s11
sub_3_stack_p:    addi         s9, s9, -112
                  srli         s8, tp, 50
                  sd           ra, 8(s9)
                  remu         t1, t4, t6
                  auipc        a4, 105514
                  la           t0, sub_6
                  xor          a4, t6, a3
                  addi         t4, t1, -1417
                  mulhu        a2, s5, a0
                  nop
                  addi         t0, t0, -648
                  srai         t3, s1, 27
                  divw         s11, s11, a7
                  slt          s4, t4, a1
                  addiw        s4, a4, 429
sub_3_j8:         jalr         ra, t0, 648 #jump sub_3 -> sub_6
                  addw         s3, tp, s3
                  beq          s0, t2, 6f
                  remu         t0, s10, a1
                  bltu         s5, t0, 9f
                  or           a4, zero, sp
                  divu         s4, tp, t4
6:                beq          sp, s5, 9f
                  remuw        a2, ra, s9
                  sraiw        s10, t3, 13
9:                add          s1, zero, a5
                  divuw        a7, a0, a2
                  sraiw        s6, t1, 7
                  remu         s11, s0, t6
                  sltiu        t5, sp, 1854
                  ld           ra, 8(s9)
                  addi         s9, s9, 112
                  auipc        a5, 381107
                  andi         sp, tp, 302
37:               addi x3, x1, 0
37:               jalr x3, x3, 0
sub_2:            divw         s6, s0, t2
                  bgeu         a0, t4, sub_2_stack_p
                  srl          t4, tp, s10
sub_2_stack_p:    addi         s9, s9, -96
                  ori          a6, s0, 1451
                  sltu         s3, a7, tp
                  addiw        s2, s5, -782
                  sd           ra, 8(s9)
                  divw         t3, a3, a0
                  sll          sp, s8, tp
                  slti         s7, t4, 1425
                  la           t4, sub_4
                  slt          a7, s11, s4
                  xori         s2, a5, -221
                  addi         t4, t4, 396
                  add          s11, s9, a7
sub_2_j4:         jalr         ra, t4, -395 #jump sub_2 -> sub_4
                  subw         a3, a5, a3
                  slliw        gp, a4, 1
                  xor          a0, t5, zero
                  divuw        a0, t5, t6
                  ori          t5, s10, -157
                  mulw         s8, t5, gp
sub_2_j5:         jal          ra, sub_3 #jump sub_2 -> sub_3
                  slliw        t5, ra, 29
                  sraiw        s3, s1, 24
                  addi         s7, a4, -2008
                  sll          s4, s8, t6
                  la           ra, sub_3
                  remu         zero, s7, t5
                  addi         ra, ra, -320
                  sub          s0, a3, s9
                  bge          tp, s6, sub_2_j6 #branch to jump instr
                  remw         a7, t3, t3
                  addi         gp, s1, 2
                  mulw         s1, gp, a3
                  sllw         t2, s5, a1
sub_2_j6:         jalr         ra, ra, 321 #jump sub_2 -> sub_3
                  slti         a6, s3, 965
                  la           s10, sub_5
                  addi         s10, s10, -825
                  nop
                  beq          a5, a3, sub_2_j7 #branch to jump instr
                  mulh         a5, gp, tp
                  srl          s3, ra, s4
                  andi         a5, t1, 536
sub_2_j7:         jalr         ra, s10, 826 #jump sub_2 -> sub_5
                  divw         s3, s5, a3
                  sub          a2, s6, t3
                  addi         sp, t5, -1169
                  remuw        t0, gp, s6
                  sltu         s4, tp, s3
                  add          s10, tp, t0
                  remuw        a7, a6, s3
                  mulh         t4, s11, a4
                  subw         t0, t4, a0
                  mulh         sp, sp, s9
                  andi         s4, a5, -1236
                  rem          t1, a1, s8
                  ld           ra, 8(s9)
                  and          a7, ra, s6
                  addi         s9, s9, 96
                  or           s0, s2, tp
                  mulhu        a6, s11, a0
64:               addi x3, x1, 1
64:               jalr x3, x3, 0
sub_5:            mulhsu       t1, a3, t1
                  and          t5, a0, a7
                  mulhsu       s11, s3, t3
                  rem          gp, s7, s6
                  mul          t1, t2, s6
                  andi         t1, t5, -1799
                  sub          a2, s2, s1
                  addi         s9, s9, -128
                  addiw        t0, gp, 1896
                  sd           ra, 8(s9)
                  remu         t4, a2, s4
                  divw         s10, t5, t4
                  la           sp, region_0+1950 #start riscv_load_store_rand_instr_stream_8
                  sb           s10, -1335(sp)
                  sraiw        gp, s7, 27
                  sb           t2, -107(sp)
                  or           a2, s7, s11
                  sb           s5, -1331(sp)
                  sb           s11, -1147(sp)
                  remu         a7, t5, s11
                  lh           s2, -104(sp)
                  srai         a3, s6, 60
                  remu         s11, s7, s11
                  sw           s0, -1658(sp)
                  lbu          t1, -1325(sp)
                  remw         a0, a7, a3
                  lb           tp, -757(sp)
                  lh           a3, -252(sp)
                  lbu          t3, -5(sp)
                  andi         s7, s1, 696
                  lb           s7, -533(sp)
                  sw           s0, -614(sp)
                  lb           zero, -559(sp)
                  srai         t5, gp, 54
                  slli         t3, t6, 58
                  lhu          s0, -1686(sp)
                  sb           gp, -37(sp)
                  subw         a4, a3, ra
                  lb           s0, -759(sp)
                  sraw         s4, s10, sp
                  sraw         s10, a0, a3
                  lbu          tp, -1905(sp) #end riscv_load_store_rand_instr_stream_8
                  la           gp, region_1+1162 #start riscv_load_store_rand_instr_stream_6
                  mulw         t3, a6, s10
                  lbu          s1, 1(gp)
                  lhu          s4, 6(gp)
                  sraiw        s11, t0, 1
                  lb           a3, -6(gp)
                  lb           s1, -2(gp)
                  lhu          a3, 0(gp)
                  remw         s0, tp, s6
                  sh           a4, -10(gp)
                  lb           s3, 4(gp)
                  div          tp, t5, sp
                  lh           a2, -4(gp)
                  xor          s4, a4, a4
                  sb           t5, -9(gp)
                  lb           s3, 13(gp)
                  lb           a6, 13(gp)
                  remu         s7, a1, zero
                  lbu          s0, 7(gp)
                  lb           s4, 3(gp)
                  lb           t5, 9(gp)
                  divu         s0, a5, a7
                  lbu          ra, -5(gp)
                  sltiu        t3, a4, -1277
                  and          s6, a6, s3
                  lb           s1, -15(gp)
                  sb           a6, -14(gp)
                  xori         a3, gp, 6
                  slt          s10, t3, gp
                  sub          s1, s6, s0
                  lh           a2, 8(gp)
                  ori          s11, s9, -1863
                  slli         t1, s4, 15
                  lw           a2, 10(gp)
                  lhu          s8, -12(gp)
                  remw         a5, s2, s9
                  lb           t5, -13(gp)
                  sh           s1, 16(gp)
                  slt          s1, s1, a0
                  andi         t3, a4, -1805
                  divu         zero, s7, a2
                  add          t4, s6, s3
                  lbu          s0, 5(gp)
                  ori          tp, a5, 64
                  auipc        a4, 539725
                  ori          s6, s10, -1177
                  addiw        t2, a1, 1941
                  div          s1, s9, ra
                  lb           s3, -12(gp)
                  sb           s1, -5(gp)
                  lh           t4, 4(gp)
                  sra          t0, s2, s10
                  lui          s4, 252160
                  sltu         s4, ra, a0
                  slliw        s4, tp, 29
                  slti         a0, s3, -2029
                  lwu          t0, 6(gp)
                  sb           s4, 15(gp) #end riscv_load_store_rand_instr_stream_6
                  la           gp, region_0+521 #start riscv_load_store_rand_instr_stream_7
                  lb           t3, -342(gp)
                  srl          s0, a7, a1
                  lbu          t1, 544(gp)
                  sd           t1, 351(gp)
                  sraw         zero, a5, tp
                  xori         s8, s8, 570
                  lw           tp, 787(gp)
                  lb           s6, 1288(gp)
                  lb           t2, 3(gp)
                  sb           s6, 446(gp)
                  lb           a2, 307(gp)
                  srli         a0, t4, 32
                  sb           t3, 169(gp)
                  sb           a6, 242(gp)
                  sb           sp, 157(gp)
                  sb           t5, 1310(gp)
                  remw         a3, ra, ra
                  lbu          s6, 1066(gp)
                  lhu          s4, 421(gp)
                  lbu          a1, 998(gp)
                  sraw         sp, s11, a5
                  lb           a7, -28(gp)
                  ld           t3, 47(gp)
                  sb           s4, -506(gp)
                  div          s0, s10, t0
                  srli         a6, s9, 63
                  lbu          s2, -163(gp)
                  sh           s3, 739(gp)
                  sh           sp, 1437(gp)
                  addiw        t4, a5, -1191
                  lb           s8, 1065(gp)
                  lbu          a2, 873(gp)
                  sllw         a0, a4, a7
                  mulh         s1, t3, a3
                  lbu          a1, 893(gp)
                  lbu          t3, 410(gp)
                  lbu          ra, 616(gp)
                  sb           t2, -102(gp) #end riscv_load_store_rand_instr_stream_7
                  la           s11, region_1+1407 #start riscv_load_store_rand_instr_stream_12
                  sb           t0, 156(s11)
                  lb           s10, 84(s11)
                  lbu          a7, 46(s11)
                  sb           s8, 4(s11)
                  lbu          s3, 202(s11)
                  lbu          zero, -50(s11)
                  mulhu        a1, t5, s0
                  sub          t0, tp, s11
                  remw         a0, a6, t3
                  lw           t3, 17(s11)
                  sb           t1, 68(s11)
                  lbu          s4, -139(s11)
                  lh           s8, 217(s11)
                  lb           s0, 206(s11)
                  xori         a6, s2, -1715
                  lbu          s6, -23(s11)
                  lbu          t3, 72(s11)
                  sub          s4, a5, t6
                  lb           sp, -11(s11)
                  sb           s8, 255(s11)
                  sraw         t0, t2, gp
                  sh           s9, 37(s11)
                  lbu          a3, 38(s11)
                  srliw        s10, s10, 17
                  sb           zero, 226(s11)
                  lb           t5, 24(s11)
                  and          s10, s8, s8
                  sllw         a2, s8, t3
                  lbu          a7, -28(s11)
                  addw         s10, t3, s7
                  sra          a7, t2, a7
                  sh           s3, 193(s11)
                  sra          s1, ra, a7
                  lbu          t2, 30(s11)
                  sd           t3, -159(s11)
                  or           gp, s4, zero
                  mulhu        s10, s6, s3
                  or           s7, t4, s7
                  lhu          sp, -17(s11)
                  lhu          s4, -53(s11)
                  sb           sp, 57(s11)
                  lbu          a6, 70(s11) #end riscv_load_store_rand_instr_stream_12
                  la           sp, region_0+1350 #start riscv_load_store_rand_instr_stream_11
                  slt          s6, s9, a2
                  lbu          a2, 23(sp)
                  rem          t2, t3, s1
                  slliw        t5, s11, 23
                  remw         a0, a5, t5
                  lb           ra, 119(sp)
                  slli         ra, t0, 17
                  sb           t4, -32(sp)
                  sb           s8, -15(sp)
                  lbu          s8, -31(sp)
                  lb           s1, -240(sp)
                  lw           a6, 210(sp)
                  sllw         a0, s7, s9
                  divw         t5, s2, s9
                  lw           a0, 42(sp)
                  srlw         t5, s9, a4
                  lbu          t0, -83(sp)
                  lbu          s8, -121(sp)
                  sltiu        t4, s1, 250
                  rem          s7, zero, t6
                  sb           sp, -15(sp)
                  remuw        s3, t0, ra
                  sb           sp, 159(sp)
                  xor          ra, sp, a3
                  rem          zero, a6, s6
                  addw         s10, s9, s9
                  sra          s3, t6, s7
                  slti         a0, a2, -624
                  slti         a3, s9, -1598
                  sraiw        a3, t4, 31
                  lb           t1, -49(sp)
                  sub          tp, sp, s10
                  xori         s11, t5, 1070
                  lb           s2, 8(sp)
                  sltu         a0, t0, a2
                  addi         t2, t3, 1059
                  remuw        t2, s0, s6
                  lb           ra, 89(sp)
                  lbu          s10, -2(sp)
                  sb           s2, -48(sp)
                  sb           t4, -204(sp)
                  divu         s11, a0, s9
                  slt          s4, a0, a7
                  sllw         a6, s9, sp
                  lhu          t0, 168(sp)
                  add          zero, a5, s9
                  sb           s8, 71(sp)
                  auipc        s4, 432880
                  lbu          s2, 103(sp)
                  addiw        t5, t3, 1117
                  srl          t1, t2, t3
                  lbu          a1, -79(sp) #end riscv_load_store_rand_instr_stream_11
                  la           t2, region_0+1315 #start riscv_load_store_rand_instr_stream_2
                  lhu          s6, -1097(t2)
                  sh           t3, -487(t2)
                  rem          a7, s10, s9
                  rem          s1, s5, tp
                  lb           zero, -776(t2)
                  lbu          t5, -778(t2)
                  sb           zero, -115(t2)
                  lh           a2, -627(t2)
                  srliw        s4, s10, 21
                  lui          tp, 722320
                  add          s4, s8, s9
                  sh           t1, -757(t2)
                  lb           tp, 238(t2)
                  sh           zero, -449(t2)
                  slli         s1, a0, 2
                  srliw        s8, s6, 25
                  sb           s8, 654(t2)
                  or           t0, t3, s4
                  ld           t1, -355(t2)
                  lh           s10, -971(t2)
                  xor          ra, a0, a7
                  lhu          a1, 321(t2)
                  subw         zero, ra, gp
                  divu         s6, zero, s4
                  divu         tp, s7, s0
                  lb           tp, -412(t2)
                  nop
                  sb           t2, 535(t2) #end riscv_load_store_rand_instr_stream_2
                  la           s10, region_1+1426 #start riscv_load_store_rand_instr_stream_1
                  sh           s10, 16(s10)
                  sb           t2, 48(s10)
                  sd           a0, 6(s10)
                  lbu          a5, 10(s10)
                  slt          s1, s6, s4
                  mulhsu       s6, s0, a5
                  lb           a0, 43(s10)
                  sb           t2, 52(s10)
                  srli         s2, tp, 9
                  ori          zero, s3, -543
                  divw         sp, s4, s10
                  sb           a3, 52(s10)
                  mulh         t3, t0, t0
                  sra          s11, tp, tp
                  sh           t2, -8(s10)
                  lbu          s6, 3(s10)
                  lhu          t1, 30(s10)
                  mulw         a6, s0, s7
                  sraw         a3, s11, ra
                  sra          s7, s9, sp
                  ori          a0, t0, -1058
                  lb           a0, -52(s10)
                  sraw         gp, a0, s5
                  sh           sp, -16(s10)
                  addi         a1, t3, -446
                  lhu          s8, -42(s10)
                  sw           t4, 58(s10)
                  addiw        tp, a2, -1049
                  sltu         tp, ra, s6
                  sh           t6, -14(s10)
                  andi         s1, ra, 1403
                  remw         s3, a2, s11
                  sraiw        s6, s11, 6
                  and          zero, a1, s9
                  srai         sp, t1, 16
                  divw         s4, tp, s0
                  sb           a4, -63(s10)
                  xori         s0, s8, -342
                  lb           a3, -37(s10)
                  mulhu        a7, t2, s1
                  srlw         s4, zero, a6
                  sh           s8, 64(s10)
                  addiw        t5, a0, -504
                  subw         s4, t5, t4
                  remw         a0, t6, sp
                  divuw        t3, s8, s6
                  sb           t4, 21(s10)
                  sb           gp, -36(s10)
                  lh           sp, 52(s10) #end riscv_load_store_rand_instr_stream_1
                  la           sp, region_1+1403 #start riscv_load_store_rand_instr_stream_13
                  or           t2, s8, zero
                  sb           t6, -1305(sp)
                  sraiw        s7, s7, 15
                  or           a0, t6, gp
                  remw         gp, a1, zero
                  lwu          t5, -1307(sp)
                  sb           s10, -850(sp)
                  slliw        s11, a1, 1
                  lb           s1, -842(sp)
                  sh           s11, -1295(sp)
                  sltu         s3, s4, t6
                  addi         tp, t4, 632
                  srl          a0, tp, ra
                  subw         a6, a4, a2
                  lb           s8, -296(sp)
                  remu         ra, tp, a1
                  mulhsu       a3, s9, s1
                  rem          t5, s6, a2
                  nop
                  sh           zero, -741(sp)
                  sub          s8, s5, a6
                  sw           a2, -1327(sp)
                  lb           t0, 236(sp)
                  remw         a6, t0, t1
                  mulw         s4, s6, ra
                  auipc        s3, 507970
                  div          a4, a4, s8
                  slti         t0, s11, -259
                  andi         s1, a6, 142
                  mulw         s4, s10, a1
                  lb           s11, -562(sp)
                  srlw         a2, s8, a5
                  div          a2, s10, t0
                  div          s8, t2, s8
                  sltu         s10, ra, s7
                  lhu          a4, 377(sp)
                  sb           t1, 38(sp) #end riscv_load_store_rand_instr_stream_13
                  la           sp, region_0+1866 #start riscv_load_store_rand_instr_stream_15
                  lbu          a7, 24(sp)
                  sh           t0, 64(sp)
                  sb           t4, 2(sp)
                  lhu          a3, -44(sp)
                  mulhsu       t0, t4, t3
                  sb           t4, -44(sp)
                  auipc        s7, 420324
                  xor          a7, s9, sp
                  mul          a5, a3, a0
                  slt          t1, a5, s7
                  lbu          a5, 55(sp)
                  lbu          s11, 23(sp)
                  lb           s0, 39(sp)
                  lbu          t2, -33(sp)
                  lh           s7, 6(sp)
                  lh           t4, 38(sp)
                  xori         s6, t4, -1709
                  lw           s8, 14(sp)
                  slliw        s3, a1, 9
                  sb           t4, -3(sp)
                  sraw         a0, t0, s2
                  mulhsu       s6, s2, t3
                  sb           tp, 25(sp)
                  lb           a3, 4(sp)
                  nop
                  mulh         s4, zero, s1
                  lbu          t1, 60(sp)
                  and          a7, s6, s10
                  sb           a6, 35(sp)
                  lb           gp, -25(sp)
                  lhu          t1, 52(sp)
                  sh           a3, -8(sp)
                  srliw        t3, zero, 18
                  lb           s6, -25(sp)
                  lhu          a4, -48(sp)
                  sra          s10, a4, zero
                  sb           a7, 18(sp)
                  lbu          s1, -49(sp)
                  lhu          t1, -40(sp)
                  remu         a5, s4, tp
                  lhu          a1, -48(sp)
                  sb           t5, -33(sp)
                  lbu          a7, -11(sp) #end riscv_load_store_rand_instr_stream_15
                  la           sp, region_0+1279 #start riscv_load_store_rand_instr_stream_5
                  remuw        a0, a4, tp
                  srl          s4, t3, t6
                  lh           t2, 67(sp)
                  lb           a0, 62(sp)
                  lbu          tp, -154(sp)
                  sb           tp, -188(sp)
                  sb           t1, 136(sp)
                  sb           t4, 206(sp)
                  auipc        t4, 840678
                  sra          a2, t0, s2
                  sb           tp, 106(sp)
                  slliw        t0, a2, 24
                  mul          s4, a1, t1
                  sb           gp, -186(sp)
                  sb           s3, 42(sp)
                  sb           ra, -146(sp)
                  lui          s8, 788002
                  sra          a4, s9, a3
                  sb           s3, -133(sp)
                  lbu          t2, 68(sp)
                  lb           s10, 74(sp)
                  lb           a5, -127(sp)
                  sll          a2, s2, t2
                  sllw         s0, sp, a5
                  lbu          s6, 56(sp)
                  andi         a1, t4, 1915
                  sh           s7, 59(sp)
                  lbu          a2, -155(sp)
                  sb           a5, 228(sp)
                  sb           a2, 26(sp)
                  lh           s4, -229(sp)
                  slliw        s1, s2, 9
                  div          t2, t3, t2
                  sb           t5, -46(sp)
                  remu         t5, a2, t6
                  lh           a6, -85(sp)
                  lb           t0, -84(sp)
                  lbu          s4, 127(sp)
                  addw         a3, s4, s10
                  sb           t6, -224(sp)
                  sb           s11, -216(sp)
                  lbu          s2, -178(sp)
                  sh           s7, 81(sp)
                  sb           s4, 180(sp) #end riscv_load_store_rand_instr_stream_5
                  la           sp, region_0+416 #start riscv_load_store_rand_instr_stream_3
                  lb           s6, 31(sp)
                  sb           a4, 57(sp)
                  lui          gp, 1042197
                  lui          a0, 815852
                  sllw         tp, s11, ra
                  mulh         s2, ra, s1
                  lbu          t5, -4(sp)
                  sb           sp, -41(sp)
                  lhu          ra, 14(sp)
                  sraw         s6, s9, tp
                  slti         a0, a6, -1066
                  sraw         zero, s7, s5
                  lw           tp, -40(sp)
                  sb           sp, -17(sp)
                  lh           s2, 40(sp)
                  sltu         s1, a5, s1
                  lh           s2, -30(sp)
                  lbu          s4, -51(sp)
                  srai         s2, a0, 4
                  sllw         s10, ra, zero
                  lh           s2, -50(sp)
                  lbu          t0, -11(sp)
                  slli         s8, t5, 10
                  sw           a5, -24(sp)
                  lbu          ra, 33(sp)
                  subw         a6, t0, s3
                  sb           ra, -17(sp)
                  mulhu        a0, sp, t4
                  sb           ra, 47(sp) #end riscv_load_store_rand_instr_stream_3
                  la           sp, region_1+345 #start riscv_load_store_rand_instr_stream_9
                  lbu          a2, 209(sp)
                  sb           t1, 161(sp)
                  sub          s0, s7, a0
                  mulw         s10, s0, tp
                  div          s11, t3, s4
                  addw         s2, zero, t4
                  sh           t2, 19(sp)
                  lbu          t0, -28(sp)
                  remw         a0, s11, t6
                  and          s2, a6, t3
                  lb           t2, -186(sp)
                  lhu          a3, 97(sp)
                  sb           a6, -207(sp)
                  srliw        zero, a3, 24
                  lbu          t4, -250(sp)
                  sb           t1, 77(sp)
                  divu         tp, a5, s2
                  sb           s4, -206(sp)
                  sub          s8, a0, t6
                  slt          t0, a4, s11
                  sh           ra, 249(sp)
                  auipc        s4, 687196
                  lhu          tp, 91(sp)
                  divw         s3, a7, a4
                  mulh         s1, sp, a1
                  lui          s3, 405749
                  slt          gp, t2, s10
                  sraw         tp, s1, a7
                  rem          a1, ra, s0
                  lbu          t1, -241(sp)
                  srliw        a3, gp, 21
                  sb           a5, -168(sp)
                  srl          a3, s8, t3
                  lh           t2, -7(sp)
                  lhu          t4, -43(sp)
                  lb           s0, 221(sp)
                  slt          s7, a2, a5
                  addiw        tp, tp, -528
                  lb           s2, 198(sp) #end riscv_load_store_rand_instr_stream_9
                  srliw        t0, s7, 23
                  srliw        a6, t1, 14
                  ori          t3, s4, 138
                  slli         s7, t0, 63
                  slli         s11, t1, 3
                  srl          a1, a4, s3
                  bgeu         a2, a5, 19f
                  sllw         a3, a3, s1
                  bne          a1, gp, 15f
                  srlw         s2, s5, a4
                  remw         s6, s3, tp
                  sll          s1, s3, s5
                  sraiw        a4, t1, 19
                  add          s11, s4, a7
                  xori         t5, a1, 1361
15:               sllw         s4, t6, zero
                  ori          s10, a2, -1716
                  blt          sp, a5, 26f
                  remuw        t5, s0, t2
19:               div          a2, s1, t6
                  blt          s10, s11, 28f
                  divu         t3, s6, t4
                  xor          gp, a1, t4
                  srli         s2, s8, 49
                  bgeu         s7, s4, 43f
                  mulw         s2, t4, s7
26:               ori          a1, s3, -358
                  lui          s2, 724543
28:               srl          s3, s7, t6
                  nop
                  addi         zero, t4, -1320
                  mulh         t4, t3, a1
                  sllw         a1, t3, s3
                  sltiu        a3, t3, -381
                  nop
                  bge          s8, s4, 51f
                  sll          t3, s0, a6
                  mulhu        s0, a7, a4
                  mulhu        s6, gp, sp
                  addw         a3, ra, s2
                  remu         t5, s6, gp
                  blt          t6, t2, 58f
                  bltu         a3, s6, 47f
43:               srlw         sp, a2, s9
                  slliw        s0, t4, 4
                  srliw        sp, a3, 19
                  bgeu         t6, t6, 60f
47:               subw         a4, s7, ra
                  bltu         a5, s2, 59f
                  add          zero, a0, t3
                  mulhu        t3, s6, t0
51:               and          t0, t5, t1
                  sra          a3, t4, t2
                  mulhu        a4, t6, tp
                  mulhu        zero, a7, a5
                  slliw        t0, gp, 1
                  rem          t3, sp, s2
                  remuw        a6, s7, a7
58:               andi         t2, t6, -1312
59:               slti         t3, a6, 2047
60:               bltu         gp, s5, 70f
                  addi         s10, t5, 630
                  divw         a6, tp, sp
                  mulhu        a0, ra, t4
                  mul          t5, a4, t0
                  andi         a5, s2, -225
                  auipc        s0, 546532
                  sraiw        s11, t6, 13
                  slt          s7, a6, s3
                  blt          t5, s6, 71f
70:               srai         t0, a2, 46
71:               mulhu        t2, s6, s5
                  divw         ra, zero, a3
                  xori         s2, t2, -530
                  bge          a2, tp, 91f
                  slt          a3, a7, s3
                  addi         t0, s10, -1553
                  and          s8, s2, gp
                  slti         sp, t0, 1263
                  sraiw        a6, a6, 1
                  sra          tp, a2, s8
                  div          a7, t4, a3
                  mulhsu       a0, t0, s10
                  or           a6, sp, a5
                  slt          s4, t3, s1
                  sraiw        a1, a1, 25
                  sltu         gp, s9, gp
                  sra          s4, t0, s10
                  lui          t0, 499890
                  nop
                  mulw         s4, sp, t4
91:               div          s1, s7, a1
                  srlw         s6, t5, a3
                  mulw         a3, s7, a4
                  sllw         s1, a4, s9
                  and          t5, s6, s6
                  remw         t5, t3, t4
                  sra          s7, t3, s9
                  sra          t0, a0, t1
                  add          s2, a2, tp
                  bltu         s4, a7, 109f
                  lui          s2, 642219
                  slliw        t2, t4, 12
                  lui          sp, 63028
                  sub          t5, s3, t0
                  slti         a5, a5, -400
                  addiw        s3, s5, 118
                  add          t2, t0, ra
                  srai         s3, s11, 14
109:              div          a0, s0, zero
                  divu         a3, s7, s10
                  slt          t4, s10, t5
                  divuw        a2, s7, a0
                  bgeu         s10, t0, 121f
                  mulh         ra, a3, t4
                  slli         t3, a1, 27
                  bne          gp, a6, 126f
                  xor          gp, zero, s9
                  bltu         t4, tp, 130f
                  sub          s3, a3, s10
                  div          t0, a6, a3
121:              slli         s11, a7, 27
                  bge          zero, a6, 137f
                  divw         gp, a5, s5
                  addw         a0, tp, s1
                  and          sp, s6, s6
126:              divw         a1, gp, a4
                  mulw         a7, s11, s1
                  remuw        t2, a7, a4
                  slliw        s10, a3, 11
130:              remuw        a1, s8, s2
                  sraw         s10, tp, sp
                  auipc        t3, 450061
                  xor          s11, s3, a2
                  beq          s8, a6, 136f
                  mulh         a7, s8, t3
136:              bltu         s2, a2, 152f
137:              mul          s2, t5, a5
                  srlw         s0, s5, s3
                  subw         sp, a2, s8
                  divu         a3, t3, gp
                  xor          s11, s6, t1
                  sltiu        s11, s3, -940
                  lui          gp, 48553
                  addiw        tp, ra, -1299
                  divuw        t3, a2, zero
                  subw         s7, s10, a2
                  rem          sp, ra, s6
                  divu         t0, s4, gp
                  remw         t2, s11, s4
                  ori          s0, t2, -406
                  auipc        a6, 955852
152:              lui          s3, 71652
                  beq          a2, sp, 155f
                  slti         sp, t5, 1506
155:              rem          a4, sp, a4
                  bge          a2, a3, 162f
                  srl          s8, s9, t3
                  sll          s7, ra, ra
                  sllw         a6, s4, t4
                  remu         a3, ra, gp
                  xor          sp, s2, s8
162:              auipc        a5, 902305
                  auipc        s2, 569386
                  add          a4, s11, s0
                  mulhsu       gp, s9, a0
                  sltu         zero, zero, s3
                  mul          a4, gp, s3
                  divuw        sp, t6, a3
                  slti         tp, a5, -1777
                  andi         t1, s7, 485
                  xori         s4, ra, -1920
                  mulh         s4, a0, s3
                  and          t5, s4, t4
                  xor          a3, s10, s9
                  srli         s0, s0, 45
                  bne          t2, ra, 183f
                  lui          t4, 904145
                  sltu         tp, s2, s4
                  srlw         a2, s11, s2
                  beq          t2, a4, 184f
                  divw         s3, zero, s2
                  nop
183:              addw         gp, s3, gp
184:              xori         s3, s11, 799
                  remu         zero, t0, s3
                  sltiu        s10, s10, 1369
                  slliw        t0, s4, 9
                  bne          s2, s5, 208f
                  mulh         t2, s3, s5
                  srl          s2, t5, s5
                  remuw        sp, t6, ra
                  bne          t3, t0, 206f
                  beq          a3, a6, 200f
                  divuw        gp, a6, a7
                  sllw         s10, s7, t6
                  sllw         a2, s0, gp
                  mulw         a7, t0, s2
                  divuw        a7, t0, s11
                  slliw        a5, t3, 20
200:              mulh         a2, t1, s5
                  addi         t2, t5, 1189
                  sllw         a2, a1, a0
                  mulhsu       a5, s0, t6
                  addiw        gp, a7, -1963
                  slti         ra, gp, 1468
206:              divuw        a2, t3, s10
                  addiw        s10, t1, -1517
208:              slli         a1, a6, 8
                  mulw         s2, a3, a2
                  or           s4, a2, s8
                  srli         ra, t4, 63
                  divw         s11, s7, s11
                  bltu         ra, t4, 222f
                  div          sp, s3, a2
                  or           a1, a2, a4
                  srai         s2, s2, 26
                  sraiw        gp, s6, 8
                  remw         s3, s4, a5
                  bne          s9, ra, 238f
                  beq          s2, s1, 222f
                  auipc        a5, 201443
222:              remw         s2, a4, s2
                  add          s2, s1, zero
                  slli         a3, a3, 31
                  lui          t2, 554599
                  srl          tp, s4, t1
                  sraiw        a1, a1, 30
                  sltu         t2, s4, t4
                  divu         s2, gp, t1
                  blt          s5, a0, 246f
                  slt          s3, s8, tp
                  srl          a4, s4, a6
                  addiw        ra, s10, 392
                  divuw        t3, t6, a2
                  slliw        a6, a6, 27
                  sraiw        ra, s6, 12
                  add          s2, s8, s0
238:              slliw        s11, s3, 22
                  mul          s8, s2, a5
                  mul          t5, t4, s7
                  srl          s1, s3, s9
                  bne          a6, ra, 253f
                  slti         s7, s7, -72
                  sllw         a0, a7, a6
                  div          a6, t3, s6
246:              sll          s11, s2, a6
                  nop
                  mulhu        s3, s1, s2
                  nop
                  sltiu        a6, a4, 188
                  mulhsu       a0, t4, t4
                  rem          t0, gp, s6
253:              mulh         s8, s10, s7
                  divuw        a4, a3, s4
                  sra          a6, s6, s1
                  srli         s8, s11, 30
                  remuw        t1, s8, s11
                  subw         a1, s10, ra
                  nop
                  mulhu        s6, t3, a2
                  bne          t0, t3, 265f
                  sra          a1, s5, s0
                  addw         zero, a1, a5
                  sllw         s0, s10, a5
265:              sraw         zero, s3, gp
                  mulh         zero, sp, s9
                  or           t1, ra, s0
                  sllw         s8, a3, s1
                  slliw        a0, a6, 18
                  xori         zero, a2, 1189
                  remuw        t1, s4, s7
                  blt          t6, a0, 274f
                  beq          s5, tp, 293f
274:              sllw         ra, a7, t6
                  andi         t3, a2, 1532
                  blt          t1, s0, 284f
                  mulhsu       a1, a3, a4
                  slliw        t4, s8, 15
                  srl          sp, t5, s9
                  mulh         t3, s7, s5
                  ori          t2, s3, -1460
                  slli         a2, s1, 62
                  divw         t2, a2, a7
284:              lui          a5, 58430
                  sub          a7, t2, a5
                  srlw         gp, s11, t1
                  srai         a5, a6, 30
                  lui          t1, 93949
                  srl          s11, a5, s6
                  divw         a6, s8, s9
                  slli         ra, a4, 39
                  srlw         s1, s2, tp
293:              divuw        t3, ra, a6
                  bgeu         a0, s0, 299f
                  andi         s1, t3, 688
                  srliw        zero, t2, 20
                  sltiu        zero, s5, 1443
                  remuw        t5, s6, s0
299:              blt          s4, ra, 309f
                  remw         s1, s10, tp
                  remw         a6, a5, tp
                  mul          t0, t2, a3
                  auipc        ra, 815521
                  slli         zero, t2, 47
                  la           s2, region_0+726 #start riscv_load_store_rand_instr_stream_10
                  srliw        a5, s5, 27
                  mulhu        s0, a0, s5
                  slti         t1, t4, 1216
                  sltu         s7, s0, s2
                  divuw        t5, a7, s11
                  lh           ra, 12(s2)
                  sraw         t3, sp, t5
                  lui          a3, 339490
                  lbu          a1, -12(s2)
                  lui          s11, 690305
                  sb           s6, 16(s2)
                  slti         gp, t2, 1400
                  lui          a7, 54540
                  lb           t3, 5(s2)
                  lhu          t5, -14(s2)
                  slt          a5, tp, a5
                  srai         s1, s10, 4
                  sll          s1, t6, gp
                  lbu          t1, -11(s2)
                  lb           s3, 1(s2)
                  srlw         t2, sp, s7
                  lh           s1, -2(s2)
                  lbu          t0, 6(s2)
                  srli         a6, t1, 11
                  lui          ra, 8545
                  mul          t4, t3, sp
                  xori         s0, gp, 1350
                  divw         zero, ra, s1
                  addiw        t1, s11, 548
                  lb           a3, -11(s2)
                  sra          a6, a7, gp
                  addi         a5, s2, 1135
                  sb           s5, -13(s2)
                  lh           ra, -16(s2)
                  mulw         gp, a4, s8
                  sb           sp, 11(s2)
                  sb           s8, 1(s2)
                  sb           s4, 0(s2) #end riscv_load_store_rand_instr_stream_10
                  sltiu        t2, s3, 405
                  addi         s3, s0, 1772
                  bgeu         zero, t1, 321f
                  beq          s5, sp, 317f
309:              addiw        a7, s1, 194
                  or           a5, ra, s10
                  bne          t0, gp, 327f
                  sll          gp, s7, s0
                  sll          t5, t3, gp
                  mulhu        s6, t0, a2
                  srli         s10, t6, 18
                  mulhsu       t5, a1, a6
317:              divu         t0, a6, t1
                  div          s10, t1, s0
                  blt          s6, a7, 326f
                  mulw         a1, sp, sp
321:              sraw         t3, a7, t3
                  srli         a6, a4, 1
                  srai         sp, gp, 40
                  sraw         a5, a1, s10
                  divw         gp, zero, zero
326:              and          a7, s1, s3
327:              xor          s1, zero, s8
                  mulw         a4, s3, s2
                  nop
                  remu         ra, t6, s2
                  srli         s11, s9, 21
                  sra          zero, ra, sp
                  add          gp, s2, s2
                  blt          gp, s0, 349f
                  blt          s9, s4, 352f
                  and          s2, s6, s5
                  xor          tp, a2, a1
                  mulh         s8, a7, a0
                  div          s3, s10, s2
                  mulhsu       a2, t1, a1
                  xor          s11, s9, s8
                  srl          t1, a2, tp
                  subw         s10, s0, tp
                  sraw         s11, zero, tp
                  lui          gp, 942244
                  slli         t0, t0, 26
                  and          a5, t5, t2
                  div          s8, zero, s10
349:              addi         zero, gp, -1726
                  remu         a0, gp, s4
                  add          s10, a3, a2
352:              bge          s7, s1, 354f
                  divuw        gp, s1, a5
354:              slliw        a0, s4, 31
                  addw         t4, t4, t2
                  srai         t0, zero, 55
                  mulhu        tp, s3, s11
                  srli         s7, s4, 18
                  sltiu        zero, t3, -596
                  slt          s8, s10, s2
                  addi         s11, a6, 1775
                  srl          gp, a5, s11
                  srliw        t5, s4, 11
                  remu         t4, s5, t1
                  srliw        sp, a0, 26
                  addw         gp, gp, a0
                  remuw        t4, s4, a2
                  slti         s1, t6, 843
                  bne          s7, s10, 378f
                  divuw        t0, t3, a3
                  auipc        sp, 817001
                  srlw         gp, s11, s2
                  bne          t6, a0, 380f
                  rem          ra, s4, a6
                  divuw        sp, t6, t3
                  addi         t3, s6, 20
                  remuw        a7, s0, s0
378:              div          s7, tp, s8
                  rem          sp, t0, s8
380:              addw         a6, a4, s1
                  andi         a4, t4, -1115
                  srl          s11, ra, s11
                  beq          t0, a6, 397f
                  divuw        t4, s7, s11
                  addi         a6, s4, 1131
                  blt          t4, s7, 393f
                  addiw        a5, t0, -271
                  divw         t2, a5, a3
                  srliw        a2, s4, 6
                  sllw         s10, gp, a1
                  mulw         s8, s0, a7
                  bne          zero, t6, 411f
393:              bne          s0, s7, 412f
                  srliw        s7, t4, 4
                  remw         s8, s0, s11
                  slliw        s0, t3, 24
397:              addiw        a3, s2, 462
                  subw         t3, t1, a6
                  bgeu         s7, t3, 409f
                  mul          a1, a1, a3
                  divu         s11, s9, t5
                  srai         a6, t4, 16
                  auipc        s4, 435221
                  bltu         t3, t2, 406f
                  xor          s6, s1, s2
406:              bgeu         tp, t4, 408f
                  xor          gp, s3, s9
408:              bltu         s1, t2, 414f
409:              sll          t4, a3, a7
                  divw         s10, t2, t4
411:              remuw        s10, s11, t4
412:              blt          a4, s9, 420f
                  subw         t2, s8, a2
414:              div          s0, a1, a3
                  slti         zero, t2, 625
                  divuw        a1, a2, s1
                  divu         s10, a5, t0
                  slt          a5, t0, s11
                  blt          s6, sp, 428f
420:              rem          a2, a4, s3
                  srlw         s2, t3, t3
                  divuw        s2, s1, gp
                  sraw         gp, a7, s4
                  bge          s3, sp, 437f
                  bge          a6, s2, 437f
                  slliw        s7, a3, 9
                  bgeu         t2, a3, 444f
428:              slliw        zero, s11, 30
                  sll          s8, s6, s6
                  bne          a3, t2, 440f
                  bge          s9, a1, 433f
                  beq          t0, s1, 443f
433:              subw         a5, ra, t0
                  srli         t0, t0, 41
                  sraw         a1, t5, a5
                  slt          a0, s5, s6
437:              and          s7, t4, t4
                  bgeu         t6, s1, 446f
                  slt          a6, s8, t5
440:              auipc        sp, 986688
                  and          ra, a3, s3
                  xori         gp, zero, -1100
443:              mulhu        a3, s5, t1
444:              mulh         s8, a5, s10
                  divu         s11, t4, a7
446:              sraw         gp, s5, s1
                  subw         s8, s4, ra
                  srl          s4, a4, sp
                  bne          ra, s5, 457f
                  auipc        s6, 12867
                  slti         a5, s9, -1899
                  bltu         a6, a2, 454f
                  divuw        a1, t2, a2
454:              mul          t3, t3, s6
                  addiw        a6, gp, 934
                  mulw         s4, s9, a7
457:              srliw        a1, sp, 16
                  sra          t3, t1, zero
                  slt          s0, t4, a3
                  sraw         sp, t0, s4
                  remuw        s10, a5, a1
                  mulh         t4, s9, s2
                  ori          s3, tp, 1056
                  mulhsu       a3, t6, s4
                  mulh         sp, s5, t0
                  srliw        a5, s4, 25
                  add          s4, t1, gp
                  andi         a0, s6, -1942
                  bgeu         t1, a0, 476f
                  sraw         t2, t3, s7
                  xor          ra, a1, ra
                  divuw        t3, s2, s4
                  ori          a3, s9, 1483
                  xori         s4, s7, -2018
                  lui          s0, 305141
476:              xori         s8, s6, -10
                  bge          a2, a7, 494f
                  sra          ra, s3, a0
                  sub          tp, t2, s5
                  srliw        s6, sp, 17
                  remw         a7, s0, s4
                  sraw         s11, s7, s4
                  srliw        a5, s4, 15
                  sraw         t4, s11, t0
                  divuw        s4, s9, s6
                  mulhu        t2, s8, sp
                  div          sp, a6, a4
                  slti         a2, t2, -1915
                  sra          s3, tp, t3
                  bgeu         t1, t2, 496f
                  bltu         a2, s3, 498f
                  mulh         t4, t6, t2
                  bge          s5, a7, 497f
494:              srlw         s11, t6, s9
                  beq          t2, t0, 509f
496:              srai         s6, s10, 46
497:              div          s0, sp, s2
498:              and          a2, a6, s8
                  or           a6, a0, s2
                  addw         s3, t5, t5
                  slt          t3, a3, s3
                  xori         a3, t6, -934
                  slliw        s10, a3, 26
                  add          t4, a5, t3
                  blt          a1, s5, 520f
                  bgeu         t0, ra, 522f
                  andi         s7, s9, -1133
                  srl          ra, t1, a1
509:              sltiu        t2, a7, 169
                  addi         a7, a1, 800
                  sltu         tp, t6, t5
                  subw         s10, gp, a7
                  divw         a1, s10, a5
                  sra          gp, t2, s0
                  addw         s0, gp, ra
                  remuw        a7, sp, a5
                  bge          t5, zero, 530f
                  add          a0, s10, t6
                  divw         t1, t4, s2
520:              srl          a0, s9, s0
                  bltu         s7, a5, 530f
522:              sraiw        t0, s4, 6
                  xori         tp, ra, 1215
                  sltu         s8, s7, a3
                  mulh         a0, s8, s5
                  srl          s3, t5, a6
                  auipc        ra, 362021
                  bgeu         s11, t3, 547f
                  srl          s2, s6, t6
530:              xori         s6, t2, 1794
                  or           t4, s0, a1
                  sltiu        a3, t6, 562
                  mulhsu       s1, gp, a7
                  nop
                  mulw         s2, t6, s7
                  slliw        s0, gp, 28
                  divw         a2, s5, a0
                  srliw        a2, t4, 19
                  sltu         ra, s10, a2
                  addi         s0, t0, 274
                  divuw        ra, a3, t3
                  lui          t5, 631517
                  or           s1, gp, a4
                  divu         tp, tp, a6
                  sraiw        sp, s2, 1
                  sll          a2, s5, s8
547:              ori          a6, t3, 324
                  andi         a0, tp, -891
                  lui          gp, 752326
                  bltu         s9, tp, 569f
                  slliw        s8, t2, 4
                  slliw        a5, s11, 13
                  sllw         t5, a2, s10
                  sltu         s10, t0, a3
                  rem          s8, t0, a3
                  sll          ra, a3, a7
                  remuw        a0, ra, s10
                  div          a0, t0, t6
                  sraiw        a7, a0, 16
                  rem          sp, a7, s10
                  remuw        a0, a2, t0
                  srl          a2, tp, t1
                  divuw        a3, t2, s4
                  mulhsu       zero, sp, s3
                  mulw         s7, gp, a3
                  mulhsu       a1, sp, s8
                  or           a6, zero, tp
                  add          tp, s11, s7
569:              slliw        t3, a5, 25
                  sraw         s11, s5, s2
                  mulhu        sp, s0, s7
                  slli         t2, s5, 0
                  addw         t2, a6, a2
                  bgeu         zero, a1, 576f
                  add          a0, t1, a3
576:              andi         tp, a5, -52
                  addi         t3, t3, -1319
                  sltiu        t3, gp, 917
                  divu         s3, ra, t2
                  auipc        a0, 299670
                  divu         s0, t4, s7
                  blt          s5, sp, 602f
                  sllw         t4, t4, a2
                  bge          a7, t1, 596f
                  mul          s7, s6, t1
                  beq          t3, a2, 588f
                  srlw         t0, ra, s7
588:              mulhu        tp, t6, s2
                  bge          s9, t4, 603f
                  sltu         s3, t0, a4
                  srl          zero, t3, ra
                  xori         s7, s10, 853
                  sub          s3, t3, a2
                  xor          s7, s3, a5
                  div          s8, s9, t3
596:              nop
                  mulw         s4, t1, a3
                  subw         ra, tp, t2
                  auipc        a2, 831093
                  div          a4, sp, s1
                  sltu         tp, t1, a6
602:              sub          s3, s5, gp
603:              beq          s2, ra, 610f
                  and          s3, s9, s8
                  rem          t0, t0, zero
                  nop
                  divu         s10, s5, s4
                  slli         s10, s9, 28
                  sltiu        s6, s5, -453
610:              sllw         s11, s4, a4
                  nop
                  sraw         ra, t3, zero
                  sll          s8, s7, s7
                  xor          s0, s8, s8
                  mulw         t5, s6, sp
                  sll          ra, s8, a4
                  ori          s10, a3, 1486
                  sraiw        a5, t5, 4
                  blt          s2, sp, 635f
                  srai         s7, t5, 57
                  mulw         zero, s11, t6
                  sll          t4, t0, a6
                  beq          ra, s6, 628f
                  sltiu        t0, t0, -853
                  add          gp, s3, s10
                  divw         t4, t2, a0
                  subw         s6, s4, s7
628:              ori          a1, s5, -423
                  divu         t1, t5, a7
                  blt          s1, s1, 639f
                  srai         t0, sp, 4
                  la           s11, region_1+1033 #start riscv_load_store_rand_instr_stream_0
                  sb           t4, 254(s11)
                  lb           s3, 144(s11)
                  addw         a5, t1, s2
                  andi         a3, s7, 1899
                  lbu          s1, 113(s11)
                  lbu          s4, -180(s11)
                  mul          tp, t1, s7
                  ld           t2, -49(s11)
                  lh           t3, -3(s11)
                  srl          t5, s7, a4
                  lbu          sp, -68(s11)
                  sb           sp, -11(s11)
                  lb           s4, -220(s11)
                  lhu          tp, -47(s11)
                  lbu          s10, -184(s11)
                  sb           s1, -30(s11)
                  sb           tp, 102(s11)
                  lui          s10, 674315
                  lh           s0, 73(s11)
                  lbu          s8, 165(s11)
                  sub          sp, gp, a1
                  divw         s1, tp, a2
                  slti         ra, a0, 1101
                  sh           a3, 155(s11)
                  remuw        t4, zero, s10
                  sb           s5, -156(s11)
                  sb           s9, 77(s11)
                  xor          a3, t0, tp
                  lbu          zero, 70(s11)
                  lb           s10, 120(s11)
                  slliw        tp, a7, 15
                  lw           gp, -17(s11)
                  auipc        t5, 949911
                  sw           t2, -197(s11)
                  lw           s10, -129(s11)
                  addiw        s7, s3, 1485
                  addiw        t4, s11, -1373
                  lhu          s8, -105(s11)
                  lbu          a5, 168(s11)
                  lbu          sp, 24(s11)
                  sb           a5, -150(s11) #end riscv_load_store_rand_instr_stream_0
                  mulh         t2, t3, s11
                  remuw        s11, a1, a5
                  mulhsu       t4, gp, t0
635:              beq          s2, t3, 645f
                  sra          a3, s7, a7
                  xori         s1, a2, -1228
                  sra          a6, t3, a2
639:              sllw         ra, t5, a0
                  xor          t2, t4, a5
                  beq          t1, s4, 650f
                  addi         s3, tp, 1249
                  sraw         a7, s9, a0
                  sraiw        a7, a1, 26
645:              bne          t0, s3, 662f
                  sll          s8, a0, s0
                  sll          s8, zero, tp
                  mulh         tp, s11, t6
                  divuw        a7, s5, s6
650:              andi         a2, s3, -1599
                  add          t5, s1, t5
                  auipc        t0, 324422
                  bge          t0, a0, 655f
                  srl          a6, s3, s0
655:              bltu         t3, zero, 669f
                  nop
                  or           a2, t2, s11
                  mulh         t0, a4, s1
                  nop
                  srli         s6, s4, 20
                  nop
662:              addw         zero, s11, t2
                  addiw        t0, s4, 397
                  sub          t1, a2, s9
                  mulhsu       a6, a2, t5
                  add          s1, sp, gp
                  or           a7, tp, s10
                  add          t5, a6, a6
669:              slliw        t5, gp, 22
                  slt          t4, s10, zero
                  xor          t0, gp, tp
                  mulhu        sp, a0, a2
                  sra          a0, a5, tp
                  sub          s11, s2, ra
                  mul          s7, a2, gp
                  ori          s1, gp, -1552
                  lui          s10, 654713
                  div          s4, s0, t2
                  mulw         a6, a5, s7
                  srai         sp, t1, 33
                  div          a5, t1, a3
                  sltiu        a5, tp, 1512
                  auipc        t1, 800001
                  srai         a6, zero, 16
                  addiw        t1, a6, 348
                  addiw        a2, s8, -739
                  addw         t4, a7, a3
                  divuw        a5, s9, s5
                  mul          a5, s1, s3
                  remuw        a1, t6, s8
                  rem          a1, sp, a7
                  srlw         t5, zero, t2
                  bge          a3, a5, 712f
                  slliw        zero, ra, 31
                  lui          s10, 714595
                  auipc        s7, 980384
                  blt          s9, s7, 709f
                  addiw        tp, s3, 1390
                  slliw        t4, s1, 0
                  subw         t4, s6, t0
                  sltu         s4, zero, a3
                  sltu         t5, s8, s3
                  or           t0, s0, a7
                  addw         a6, s1, s9
                  xor          gp, ra, sp
                  mulhu        t1, a1, s10
                  sraw         s1, s4, s7
                  mulhsu       a7, a2, s11
709:              remuw        sp, t6, a3
                  lui          a3, 794665
                  ori          a1, ra, -350
712:              sll          gp, a5, a4
                  add          zero, s4, s11
                  sltu         t5, s5, s7
                  mulh         a7, zero, a2
                  and          t2, t2, a0
                  addiw        s0, s8, 1266
                  beq          s6, a5, 738f
                  mulhu        s1, s10, a1
                  add          tp, s9, ra
                  lui          s0, 303505
                  sll          a6, s3, a5
                  andi         a4, t5, 202
                  srai         a2, s3, 50
                  sltiu        t2, tp, -1678
                  remuw        t3, t4, s7
                  beq          s8, t0, 734f
                  mulhsu       t3, a1, t6
                  remu         t4, tp, s7
                  sltu         tp, s1, t2
                  andi         s10, s0, -1887
                  mulhu        sp, gp, a6
                  mulhu        sp, s3, t0
734:              blt          s1, a3, 741f
                  or           s11, s0, ra
                  bne          s1, a2, 744f
                  slliw        a3, t0, 25
738:              slliw        t5, a6, 12
                  rem          s8, a2, a2
                  slliw        s11, s7, 22
741:              mulhsu       a6, tp, tp
                  srl          gp, t4, s1
                  addiw        t2, a1, 344
744:              addiw        t0, s1, 591
                  srli         zero, ra, 44
                  sllw         s7, s7, t5
                  nop
                  add          sp, a1, s6
                  ori          s11, gp, -64
                  auipc        t2, 37486
                  remw         t4, t5, s6
                  or           a0, a2, s7
                  xori         s7, a2, -1541
                  la           t0, region_1+1286 #start riscv_load_store_rand_instr_stream_14
                  auipc        a5, 808755
                  slli         a4, a0, 44
                  auipc        s8, 933571
                  lb           s1, -13(t0)
                  srliw        a5, a7, 12
                  mulhu        s1, t3, zero
                  sw           a4, -2(t0)
                  xori         s2, a1, -1319
                  lb           t2, -12(t0)
                  mul          gp, t6, s6
                  lb           ra, 3(t0)
                  srliw        gp, a6, 27
                  lbu          a1, -11(t0)
                  divw         a3, t6, s9
                  sb           s10, 5(t0)
                  sb           s11, 5(t0)
                  sb           s2, 0(t0)
                  lbu          sp, -14(t0)
                  mul          gp, s10, t4
                  subw         t3, gp, s6
                  divw         s1, s3, ra
                  div          sp, t4, s7
                  lh           a3, 16(t0)
                  lbu          a7, -14(t0)
                  sb           t0, -13(t0)
                  slli         s1, a0, 0
                  mul          a3, tp, s7
                  srliw        a2, s1, 21
                  add          s3, a0, s11
                  addiw        s1, a1, -1756
                  lbu          s3, 12(t0)
                  lw           a3, 6(t0)
                  lbu          a4, 16(t0)
                  sw           a2, -14(t0)
                  ori          zero, gp, -31
                  lhu          t5, 14(t0)
                  xori         s10, s10, 1912
                  mulh         s8, s5, t5
                  auipc        a4, 209193
                  auipc        s2, 193268
                  sltu         a4, a1, a3
                  mul          a3, t3, t4
                  lhu          s8, 16(t0)
                  lb           s4, 16(t0) #end riscv_load_store_rand_instr_stream_14
                  or           s3, s9, s11
                  remw         s6, zero, s10
                  remuw        gp, s2, s7
                  and          s2, s11, t5
                  remuw        s6, t0, s4
                  nop
                  sltu         a5, a2, s11
                  mul          a5, sp, s5
                  sltiu        s6, a6, -780
                  or           zero, a2, a3
                  divu         sp, s10, t5
                  la           sp, region_1+1964 #start riscv_load_store_rand_instr_stream_17
                  lb           s11, -1903(sp)
                  lb           t0, -563(sp)
                  lb           s7, -1073(sp)
                  srli         ra, a0, 25
                  sb           tp, -622(sp)
                  sw           t3, -1092(sp)
                  lb           t0, -1372(sp)
                  and          s6, s8, a1
                  lb           a1, -357(sp)
                  remuw        a5, ra, a0
                  lb           a7, -1853(sp)
                  sb           s8, -1955(sp)
                  srl          a0, tp, a0
                  sb           a7, -1789(sp)
                  and          s0, a4, s1
                  sb           t6, -1946(sp)
                  mulh         t3, t1, zero
                  sd           t2, -276(sp)
                  mulhsu       t3, s9, s5
                  lb           s3, -1423(sp)
                  sltu         a2, s1, s6
                  lbu          a3, -127(sp)
                  sub          s0, s11, t2
                  divuw        zero, s7, a6
                  sb           t2, -66(sp)
                  remw         s0, a5, s10
                  sb           a5, -1157(sp)
                  lb           t0, -659(sp)
                  lhu          t0, -1378(sp)
                  srli         s1, zero, 16
                  divuw        tp, t4, a5
                  lbu          a0, -1429(sp)
                  mul          zero, t1, a3
                  xori         a7, s8, -1066
                  sll          s2, s8, a0
                  sb           gp, -499(sp)
                  lui          s7, 924511
                  sb           t0, -1219(sp)
                  ld           a2, -764(sp)
                  or           s1, a3, t0
                  sh           t5, -1176(sp) #end riscv_load_store_rand_instr_stream_17
                  ori          s11, tp, -95
                  mulhsu       a1, zero, t2
                  srlw         gp, t0, s2
                  mulw         a3, a0, s5
                  xori         s8, s3, 927
                  addw         a4, s10, a5
                  srlw         s1, a5, a5
                  ori          t5, t3, -1413
                  auipc        a3, 278009
                  bge          t5, s5, 783f
                  bltu         ra, s1, 780f
                  sltu         a0, t1, a7
                  slt          a4, ra, a3
                  remu         s10, s10, s5
                  xor          t0, s11, a2
780:              slt          a6, s6, a6
                  bgeu         s0, sp, 783f
                  bne          t6, t6, 788f
783:              divuw        t2, s9, sp
                  mulh         t4, a2, a3
                  sraiw        a1, s1, 21
                  xori         tp, s8, -403
                  addiw        a2, t6, 897
788:              slti         a2, a0, 308
                  sll          t2, s7, a7
                  divw         s10, tp, gp
                  srlw         gp, t3, a7
                  slli         a4, a0, 5
                  mulhu        s1, a0, t5
                  mulh         gp, ra, t4
                  ori          s7, t3, -896
                  sltu         s2, s11, zero
                  sll          s0, t3, t0
                  srai         a2, gp, 27
                  divu         s1, t6, a7
                  remuw        a3, s3, a4
                  divuw        s1, s7, s11
                  srai         s3, a5, 57
                  divuw        s11, s1, gp
                  add          a1, gp, s11
                  srl          s8, s11, s6
                  addi         t2, a7, -246
                  slti         s8, a7, 1259
                  rem          zero, t2, a3
                  beq          s8, s5, 820f
                  bge          t0, a5, 820f
                  bge          s4, s0, 827f
                  add          s0, a6, a6
                  slti         s6, s5, 1560
                  slt          a5, s2, a5
                  beq          a2, a7, 832f
                  divuw        a4, s8, t6
                  sraw         a5, t2, gp
                  mul          a6, s6, a6
                  and          a7, t6, t4
820:              addw         s1, s6, s4
                  sltu         t5, t3, s5
                  blt          s7, a6, 836f
                  sltu         a5, zero, s4
                  divuw        s7, s4, s11
                  add          s8, s4, t2
                  divw         a5, s1, s6
827:              subw         zero, t1, s3
                  nop
                  and          t3, t6, a0
                  lui          t3, 134335
                  mulhsu       t3, s11, t3
832:              bltu         sp, s9, 841f
                  slti         gp, a7, 1906
                  sltiu        s2, a7, -1023
                  srl          a7, t2, tp
836:              sraw         a7, s9, s6
                  slti         a3, t0, -964
                  slti         s8, t0, -40
                  srl          sp, zero, t1
                  sll          s7, a4, s5
841:              remuw        gp, s0, s2
                  sll          s7, s2, gp
                  bge          zero, a3, 852f
                  andi         s2, t1, -894
                  sltiu        t3, t5, -1500
                  slli         gp, a1, 58
                  divuw        a0, a4, s11
                  addi         s6, a3, 178
                  mulhsu       s4, s3, t2
                  slti         t2, t5, -944
                  sraw         a2, a4, a0
852:              sltiu        s3, s4, -1279
                  auipc        t4, 434140
                  sltu         gp, a0, t6
                  slt          a0, t1, s4
                  sra          t1, t4, a0
                  sllw         t2, sp, a2
                  sra          t2, tp, t1
                  mulh         s8, zero, s8
                  mulhu        s6, s0, s1
                  remuw        t5, a2, s7
                  mulw         a4, s0, a6
                  nop
                  add          a6, s2, s9
                  bgeu         s1, ra, 884f
                  bgeu         s8, a4, 881f
                  andi         a1, a3, 1933
                  bge          s4, a3, 870f
                  sltu         s0, a6, s8
870:              and          tp, s5, s7
                  auipc        tp, 501105
                  or           a5, s8, a4
                  remw         a6, t2, t5
                  sra          s3, sp, t0
                  sraiw        gp, s6, 9
                  andi         s2, gp, 1599
                  remuw        a0, s4, a1
                  beq          s6, a3, 888f
                  slliw        s4, t1, 18
                  mulw         ra, s6, s6
881:              mul          a1, a6, zero
                  remw         t3, s10, tp
                  divu         zero, s1, s7
884:              mul          s3, t0, a5
                  sraiw        t3, sp, 25
                  ori          ra, s11, -117
                  remw         a7, t2, s8
888:              divuw        a6, s1, s0
                  blt          a2, a2, 902f
                  slti         a5, gp, -264
                  srl          s6, zero, tp
                  srlw         s10, s9, a3
                  bgeu         a7, t4, 901f
                  auipc        a2, 695621
                  lui          s11, 923404
                  sltu         t1, t0, a2
                  auipc        zero, 1005022
                  mul          zero, s4, t6
                  mulhsu       t2, a5, a2
                  srlw         gp, s4, a6
901:              add          zero, t0, s10
902:              sll          s4, t0, s7
                  div          tp, a5, s3
                  divuw        gp, t3, t3
                  mulh         a7, a3, s6
                  srai         s4, t3, 12
                  lui          zero, 209652
                  ori          a7, a2, -427
                  lui          t3, 736062
                  slti         gp, zero, -52
                  remuw        sp, a7, ra
                  bltu         sp, sp, 914f
                  addi         s6, a0, 1756
914:              remuw        s10, t4, zero
                  addiw        s11, a4, 1227
                  and          t4, s5, zero
                  remuw        a5, t4, t1
                  bgeu         s0, ra, 935f
                  sltiu        s3, a4, -2014
                  sll          a2, s4, s3
                  div          s0, s5, a3
                  div          s1, zero, t5
                  addiw        t0, s1, -1676
                  xor          tp, s2, t6
                  mulhsu       s4, s9, s8
                  or           s2, s5, a2
                  blt          s5, s6, 934f
                  sra          t4, s11, s6
                  sub          a5, s10, tp
                  sraiw        s1, s6, 11
                  sllw         t4, sp, sp
                  addw         s10, s1, tp
                  bne          a5, a2, 949f
934:              sra          a4, a5, t0
935:              sraw         t2, a1, s1
                  divu         a2, a6, a4
                  divw         s10, t3, t3
                  mulw         s0, a3, s0
                  ori          s7, a6, 79
                  or           s7, s4, s7
                  sll          s3, a2, s8
                  div          a5, a2, sp
                  lui          s2, 226373
                  slli         t3, s1, 30
                  addiw        s10, ra, -1637
                  srli         t0, t2, 61
                  slli         s8, t6, 52
                  mul          tp, t0, s3
949:              srl          a0, s6, t2
                  srliw        s8, a2, 23
                  mul          s4, s11, tp
                  sllw         a4, s5, s8
                  srl          gp, s7, t0
                  mulh         s7, s11, tp
                  mulhsu       t1, a5, s7
                  sll          s0, s10, s0
                  or           a5, s9, ra
                  srliw        zero, t2, 18
                  srl          t2, t2, s10
                  divuw        s3, a4, a2
                  srai         t0, s10, 14
                  divuw        s2, tp, s7
                  srliw        ra, a7, 12
                  sltiu        a2, a5, 1846
                  slliw        sp, s6, 7
                  add          s10, t1, a1
                  sll          s8, t0, t6
                  sltu         s4, a2, s5
                  add          a0, s1, s8
                  remuw        a6, a1, a3
                  sllw         sp, s8, a2
                  sub          t0, t4, t1
                  xori         zero, s1, -1317
                  ori          gp, s5, 512
                  sub          a4, sp, s4
                  and          a3, s6, t2
                  mulh         a6, s4, zero
                  sraw         a3, t6, t3
                  addw         a7, t1, a0
                  auipc        tp, 219910
                  andi         t2, a2, -392
                  xor          a6, a3, s8
                  sll          s7, tp, s7
                  bgeu         t2, a6, 988f
                  divu         a4, t6, ra
                  slti         a3, s4, -1638
                  divw         s11, s6, t5
988:              mulhsu       s0, t3, sp
                  srlw         s4, s8, zero
                  divu         t5, a7, s9
                  nop
                  subw         tp, sp, s1
                  auipc        s2, 196942
                  sllw         sp, s7, a7
                  srl          t3, a7, s11
                  nop
                  remu         t1, t0, a0
                  divuw        s6, gp, s10
                  srlw         s11, s9, t3
                  mulw         t3, t5, t1
                  mulhu        t0, t5, a0
                  slli         s6, t4, 32
                  bne          s1, t1, 1010f
                  srliw        s11, a1, 31
                  auipc        zero, 314583
                  remw         s7, a7, a4
                  blt          s2, s4, 1022f
                  mulw         ra, a3, s6
                  nop
1010:             add          s8, s8, t0
                  mulhu        zero, s8, ra
                  sltiu        a0, a4, -1782
                  remuw        a6, tp, a6
                  sraiw        s0, s4, 30
                  bne          s11, s4, 1025f
                  or           gp, s2, a2
                  mulhu        s4, s3, t0
                  mulh         a1, t5, s10
                  sltu         s2, s0, a2
                  addi         s0, a1, 863
                  sraw         s11, a1, s5
1022:             beq          s10, s9, 1029f
                  mul          s1, a3, s10
                  srlw         t1, zero, s0
1025:             sub          ra, gp, s7
                  slli         t4, s10, 42
                  blt          t5, s7, 1044f
                  mul          s8, s6, a6
1029:             slli         s3, a1, 62
                  xor          t0, ra, t1
                  sltu         a5, s5, a7
                  mulhu        a0, a0, s3
                  srliw        ra, t2, 23
                  remuw        t0, s3, a2
                  bne          a7, ra, 1054f
                  mulw         t3, t3, s10
                  mulhu        a2, s3, t6
                  slti         t0, t6, 1399
                  bge          s9, s8, 1049f
                  div          t3, t1, s9
                  mulhu        t2, t0, t1
                  slliw        a3, t6, 9
                  add          a3, t3, a0
1044:             sltiu        t4, s2, -174
                  srai         t2, sp, 10
                  sltiu        s2, a7, -1870
                  bne          s2, a2, 1066f
                  srlw         s1, sp, t5
1049:             mulhu        zero, s7, t2
                  srai         a2, s0, 41
                  remu         a1, s8, zero
                  rem          zero, a7, ra
                  sll          s8, zero, a7
1054:             remu         a4, s4, s0
                  xori         a5, sp, -1825
                  mulhu        a4, t3, s0
                  remw         s3, a7, a3
                  andi         a5, s9, 256
                  addw         s7, s3, t6
                  bge          s8, s1, 1076f
                  sraiw        a0, a2, 13
                  sllw         sp, zero, a6
                  remw         a1, s9, t1
                  remu         a6, s5, tp
                  xor          ra, t5, t0
1066:             and          t3, s9, a3
                  remuw        s7, s6, s3
                  slliw        a6, t5, 8
                  andi         s4, s5, -1023
                  andi         s10, t6, 933
                  remw         s7, a4, a1
                  and          s10, s11, s2
                  remw         sp, t4, a5
                  mulhu        s6, s2, s1
                  srliw        s1, a1, 20
1076:             lui          a6, 946202
                  mulhu        t5, s2, a6
                  add          t4, a6, s0
                  slli         s6, a0, 25
                  ori          a5, s2, -951
                  sll          sp, s1, t2
                  srliw        zero, s6, 8
                  divuw        a6, t1, t3
                  addw         a0, s5, s3
                  divuw        tp, t6, s3
                  addiw        s1, s3, 1654
                  addi         t3, t4, 2033
                  blt          a6, gp, 1092f
                  and          t4, a5, a7
                  xor          t3, sp, s10
                  divuw        sp, gp, s10
1092:             beq          s6, a2, 1101f
                  xor          t2, sp, s1
                  add          gp, ra, t6
                  mulhu        a5, tp, a1
                  nop
                  srli         zero, t5, 54
                  sraw         t4, t3, t3
                  slliw        t2, zero, 18
                  sraw         t1, a5, s2
1101:             nop
                  sraw         s2, ra, t3
                  srliw        s11, ra, 0
                  xor          s1, s1, s7
                  sllw         a1, t0, s10
                  subw         a7, t3, sp
                  mulw         s2, a3, gp
                  auipc        s2, 468989
                  sraw         t4, a5, tp
                  addiw        a7, t1, -617
                  sllw         zero, s4, s11
                  srl          a2, s4, a5
                  auipc        ra, 424623
                  addiw        s3, zero, -476
                  addiw        s7, s4, -1985
                  xor          t3, t5, a2
                  or           t5, a1, a3
                  bgeu         a3, t6, 1120f
                  add          s7, s3, t6
1120:             blt          tp, t1, 1137f
                  sub          t0, gp, tp
                  addiw        s0, t5, 186
                  or           zero, s3, s9
                  slti         zero, tp, -129
                  addiw        s4, a2, 1100
                  or           a0, s2, s9
                  rem          s8, t4, a3
                  ori          t4, a4, 751
                  sub          t4, t3, t0
                  or           a5, a2, s4
                  sub          t0, t0, t2
                  bge          a1, s7, 1141f
                  nop
                  slliw        t4, a4, 0
                  srliw        a7, t2, 22
                  bltu         t5, s9, 1144f
1137:             addw         s6, t3, s1
                  sra          t2, a1, a1
                  sub          t3, s11, sp
                  blt          t4, a6, 1149f
1141:             addw         s11, s1, a6
                  nop
                  bne          t4, s10, 1159f
1144:             mulw         t5, s5, t3
                  div          a4, a6, ra
                  addi         s8, a1, -936
                  auipc        t0, 421730
                  bltu         s5, s8, 1150f
1149:             bne          a7, a3, 1155f
1150:             beq          ra, t5, 1163f
                  slliw        t4, a5, 14
                  add          s3, t0, a0
                  xor          a1, ra, t2
                  sltiu        s7, s11, 260
1155:             divu         zero, s4, a5
                  and          s0, tp, zero
                  rem          t0, t5, s11
                  slt          t0, s3, gp
1159:             srl          a3, a1, s9
                  slt          a5, a7, zero
                  sraiw        s11, tp, 14
                  beq          s10, s3, 1170f
1163:             sraw         t5, t1, a7
                  bltu         s1, t4, 1169f
                  bgeu         a2, s1, 1179f
                  sraw         t4, s11, s11
                  slli         t5, t3, 42
                  bgeu         s7, a5, 1180f
1169:             sltiu        t1, gp, 701
1170:             andi         s7, t6, 1569
                  sll          s1, t6, tp
                  sraw         s1, sp, t0
                  srli         s10, zero, 5
                  addiw        s1, a1, -1751
                  div          s4, a7, t3
                  mulhu        s10, s2, t6
                  divw         sp, a2, s9
                  beq          s4, s0, 1180f
1179:             bge          s9, a1, 1181f
1180:             xor          t3, s9, t3
1181:             srliw        a0, s11, 21
                  srliw        a3, t3, 8
                  divu         s4, a5, s4
                  remw         a3, a6, gp
                  mulhu        a5, gp, s1
                  sub          s3, s2, tp
                  auipc        t1, 38484
                  mulw         t0, sp, s1
                  ori          zero, s11, -577
                  sllw         a4, t3, s4
                  slliw        ra, t4, 23
                  nop
                  bne          t5, a0, 1207f
                  beq          zero, a5, 1214f
                  rem          t2, a0, a1
                  bltu         t5, t2, 1207f
                  andi         a5, a0, -1806
                  remuw        a1, t2, t1
                  xor          a2, t6, s0
                  add          t2, s9, zero
                  remw         t4, s1, a6
                  lui          a4, 329388
                  lui          s2, 999661
                  bne          s0, s4, 1211f
                  remu         s8, ra, ra
                  srliw        s0, s4, 6
1207:             lui          gp, 82808
                  mulhu        a3, t1, s0
                  and          a7, a3, zero
                  andi         t2, s8, 936
1211:             ori          t0, s1, 1850
                  sra          a2, a4, a2
                  beq          s4, gp, 1218f
1214:             sraiw        a1, a7, 1
                  sll          s8, a5, s5
                  slli         ra, s3, 58
                  sraw         s6, tp, t2
1218:             blt          s11, a1, 1226f
                  srli         gp, s10, 48
                  mulhsu       t4, s0, ra
                  mulhu        t3, s6, a3
                  mulw         t5, t0, a7
                  sraw         sp, s2, a0
                  sltu         tp, a5, t3
                  bltu         t2, a6, 1232f
1226:             bltu         s10, tp, 1243f
                  addi         s4, a4, 1479
                  andi         t2, a0, -1363
                  mul          t3, ra, t5
                  bne          a0, s4, 1244f
                  remuw        s10, a3, t2
1232:             mulhu        t5, ra, s3
                  ori          s1, s8, -1745
                  srl          a7, s5, gp
                  remu         s3, t2, s2
                  mulh         a6, t2, s11
                  ori          s10, s5, -1609
                  remuw        tp, a4, s4
                  lui          a1, 798911
                  divw         a1, t6, t0
                  beq          a6, s0, 1247f
                  sllw         t3, s3, s5
1243:             xor          tp, zero, zero
1244:             xori         a7, s8, -705
                  xori         t0, t6, 1065
                  bgeu         zero, s5, 1248f
1247:             srl          a6, t1, a2
1248:             bltu         s1, a7, 1258f
                  remuw        a7, s1, s3
                  srl          ra, s10, t3
                  bgeu         t3, s3, 1270f
                  slt          a4, zero, s4
                  mulhsu       s10, s9, a7
                  mulhsu       sp, s4, s5
                  slliw        tp, s6, 13
                  mulh         s10, s6, t4
                  add          a0, a0, t1
1258:             sll          a4, s10, s4
                  and          t2, t3, t5
                  srl          s6, s4, s7
                  slt          tp, a3, a7
                  mulw         s3, a6, s1
                  srlw         t5, a5, a7
                  srli         s6, a2, 35
                  add          s3, s1, s1
                  ori          s10, t5, 1126
                  bltu         s10, t5, 1275f
                  slliw        s0, s11, 5
                  auipc        s11, 1026714
1270:             mulhsu       t4, s5, sp
                  sll          s11, a3, s7
                  sltu         a4, tp, tp
                  sllw         t4, ra, s8
                  addw         s8, t3, a2
1275:             bge          ra, a6, 1279f
                  slliw        t2, a0, 29
                  addw         zero, a2, zero
                  beq          s11, t3, 1294f
1279:             div          t2, a7, gp
                  srli         tp, s0, 24
                  add          s2, t6, s6
                  srliw        s3, ra, 25
                  slliw        s7, t3, 0
                  auipc        a0, 73021
                  remuw        t1, t6, t5
                  slli         s8, s3, 38
                  mulhu        s4, t2, t1
                  remw         s0, a7, s1
                  nop
                  andi         t2, a3, -1976
                  sllw         a1, a5, s9
                  bge          t5, s4, 1299f
                  remuw        t5, t3, ra
1294:             bgeu         a4, s8, 1309f
                  remuw        s2, s11, s6
                  mul          s11, s11, s11
                  rem          s10, s2, tp
                  mulhsu       s3, tp, t5
1299:             sll          a6, t3, a2
                  xori         sp, a4, 1328
                  subw         s8, s0, tp
                  auipc        a4, 450042
                  addiw        s8, s11, -667
                  bne          a2, t6, 1323f
                  remuw        gp, t3, gp
                  xori         t1, s2, -1352
                  mulw         a0, t2, a6
                  subw         s8, s8, a4
1309:             sraiw        t2, tp, 12
                  sltu         t2, a1, t6
                  slliw        gp, t2, 14
                  addi         s6, t6, 389
                  sltu         tp, a7, s10
                  remu         s0, s11, gp
                  add          t1, s8, zero
                  slliw        t2, s2, 2
                  divu         zero, tp, s1
                  divu         ra, s5, s11
                  addi         s2, s1, 1845
                  lui          a5, 834018
                  add          s0, tp, t5
                  mulh         sp, s2, ra
1323:             mulhsu       s7, t0, s8
                  mulh         a7, sp, a6
                  bgeu         s0, s5, 1334f
                  andi         a7, a2, 465
                  srli         s4, s4, 2
                  mulh         t5, s3, ra
                  srai         a2, ra, 36
                  bgeu         s0, s1, 1346f
                  sll          s4, t1, zero
                  lui          s6, 93260
                  srlw         a4, a6, ra
1334:             or           t0, s3, s8
                  sra          s1, t5, s1
                  rem          t3, t3, gp
                  slli         s0, zero, 35
                  mulhu        t4, a1, sp
                  srai         a5, s0, 6
                  slt          gp, a0, zero
                  divuw        t3, s9, a5
                  remu         a6, a5, s4
                  divw         t1, s7, t4
                  mulhu        s8, t0, t1
                  slli         s3, t4, 9
1346:             andi         t4, s7, 894
                  rem          s10, a3, s1
                  sltu         s1, t5, s11
                  addiw        t2, zero, 1192
                  addi         a3, t0, -1926
                  addw         a3, s8, s11
                  sll          s1, t0, s0
                  mulhu        t5, s11, t2
                  blt          s3, a7, 1374f
                  divu         t0, sp, sp
                  slti         s10, a0, 1442
                  mulhsu       a3, a3, s7
                  bne          t3, t1, 1365f
                  sub          s11, s6, s9
                  or           a5, a4, s5
                  blt          a2, s2, 1363f
                  slt          ra, s11, s1
1363:             xor          t5, s3, zero
                  ori          a0, t5, -810
                  la           sp, region_0+173 #start riscv_load_store_rand_instr_stream_16
                  sh           s4, -169(sp)
                  sh           s6, -109(sp)
                  sra          s6, s10, ra
                  lhu          s0, 185(sp)
                  sb           s7, 33(sp)
                  sb           t6, -26(sp)
                  mulhsu       s2, zero, s0
                  sb           s8, 118(sp)
                  or           s8, s4, a0
                  srlw         a7, a5, a0
                  lh           a7, -79(sp)
                  remw         t1, a2, gp
                  lb           s6, 40(sp)
                  lw           s1, 95(sp)
                  xori         t1, t5, 480
                  lui          a4, 783098
                  lhu          s2, -37(sp)
                  sb           s7, -106(sp)
                  lh           t0, 77(sp)
                  lw           s4, -65(sp)
                  srai         tp, gp, 46
                  add          tp, t2, t0
                  lbu          s8, 252(sp)
                  srlw         ra, a7, a6
                  srliw        a0, s10, 29
                  srai         ra, a1, 61
                  lb           s0, 140(sp)
                  lbu          a0, -90(sp)
                  sub          a4, t4, tp
                  nop
                  lb           a2, -74(sp)
                  sh           tp, 147(sp) #end riscv_load_store_rand_instr_stream_16
1365:             addw         s3, s7, a3
                  addiw        t1, s7, 1006
                  sltu         t3, sp, t3
                  sraw         s2, s4, a3
                  slti         a3, a2, 368
                  blt          t0, sp, 1384f
                  xori         t0, t5, 1011
                  bgeu         a7, s0, 1383f
                  divuw        s2, s8, t4
1374:             xor          ra, s4, a4
                  and          s2, sp, t3
                  sllw         s4, t2, s10
                  addi         t0, sp, -1973
                  sll          zero, s10, s10
                  srli         s0, s0, 9
                  div          t2, t5, s5
                  srli         s2, s5, 44
                  or           t4, a7, s10
1383:             rem          s10, a6, zero
1384:             mulhu        t4, t0, a2
                  xori         a5, ra, 801
                  ori          t3, gp, -94
                  srlw         t2, t3, s1
                  slli         t5, s9, 23
                  sltiu        a5, zero, 1623
                  nop
                  mulh         s11, t4, a2
                  mul          t3, a4, s9
                  subw         s6, a3, t5
                  sll          sp, s8, s2
                  remw         s2, t0, zero
                  sltiu        a2, s10, 1454
                  or           t2, s4, t0
                  subw         tp, s4, s3
                  rem          sp, zero, t1
                  add          zero, s8, a3
                  remw         zero, s9, a0
                  or           ra, s5, a0
                  nop
                  xor          a4, s11, s4
                  mulw         tp, s11, s4
                  remw         s3, tp, s0
                  sra          a2, t4, a0
                  sraiw        gp, s1, 3
                  remw         a5, ra, s9
                  addiw        a7, s11, -886
                  xori         a5, s8, 1831
                  or           s11, t3, a5
                  and          zero, s11, s3
                  beq          a3, s10, 1423f
                  mulw         a6, s6, t5
                  ori          s10, s10, -1484
                  divu         tp, a4, a3
                  srli         a5, a4, 35
                  blt          t2, t5, 1431f
                  subw         a3, a2, t1
                  srliw        a7, a6, 17
                  and          gp, a0, s0
1423:             rem          s11, s6, s8
                  sllw         t3, t3, t3
                  ori          s6, s6, -1707
                  addi         ra, s6, 1414
                  andi         s11, t1, 329
                  slli         s10, s2, 31
                  sllw         zero, t3, a0
                  ori          t1, s3, 445
1431:             addi         sp, s0, -1890
                  remuw        gp, t1, s6
                  bge          zero, a3, 1450f
                  bgeu         s8, ra, 1436f
                  addw         a5, sp, ra
1436:             sltiu        zero, s3, 1309
                  divuw        s7, zero, a6
                  sraw         s7, t5, s7
                  addw         gp, s6, s1
                  addiw        sp, s6, 243
                  mulhsu       s10, zero, s5
                  bge          a2, t4, 1455f
                  sltiu        sp, tp, -2015
                  bge          s5, gp, 1454f
                  slliw        s11, t1, 19
                  sra          sp, a6, s5
                  divu         s1, s5, s2
                  divu         gp, s1, a6
                  subw         s3, a1, zero
1450:             div          t2, t2, s2
                  subw         ra, s2, s10
                  remu         s4, gp, t3
                  slti         t3, sp, -828
1454:             remu         a2, t5, a1
1455:             sra          s4, a0, t3
                  slliw        a6, s11, 6
                  mulhsu       a7, zero, a3
                  addi         t5, s0, 177
                  ori          zero, s3, 18
                  add          s3, s6, a6
                  sltu         a5, s9, a3
                  srliw        t2, a2, 7
                  and          a7, s4, a4
                  addiw        t4, a1, -692
                  mul          t0, gp, s0
                  mulh         gp, t3, ra
                  lui          s0, 909604
                  slli         t0, t3, 20
                  and          a2, a0, t0
                  andi         a3, t5, -1380
                  xori         a4, a5, 1397
                  slti         s10, tp, -1732
                  xori         s2, s9, -1314
                  addi         sp, a7, 1781
                  remw         s8, tp, t2
                  srli         a4, a2, 33
                  srliw        gp, gp, 17
                  mulhsu       t2, s7, a4
                  remu         s11, t2, t1
                  add          s10, t1, a4
                  div          gp, s8, t2
                  srli         s4, tp, 39
                  srliw        t1, s8, 7
                  mulw         tp, a1, s7
                  bge          ra, ra, 1487f
                  beq          t6, tp, 1495f
1487:             mul          a4, a0, a6
                  mulw         t5, ra, t0
                  sub          s3, ra, tp
                  sllw         a6, a4, t1
                  mulhu        ra, t0, sp
                  sraw         a6, sp, gp
                  remu         s2, s11, s9
                  addw         t3, t1, a3
1495:             mulh         sp, s2, t3
                  add          t0, a4, sp
                  addi         s3, a2, -969
                  srli         s7, s0, 50
                  ori          s1, s2, 47
                  srliw        t3, t3, 5
                  divuw        t2, t6, s9
                  sltu         s4, t4, a6
                  mulh         t2, ra, t6
                  and          ra, s4, s5
                  divu         s8, gp, a1
                  divw         a5, s10, a4
                  remu         t4, a2, sp
                  bne          s7, a1, 1527f
                  slt          s6, t4, t3
                  subw         s4, t1, s1
                  xori         s4, zero, 911
                  addiw        zero, s11, -1434
                  divu         t1, t0, s8
                  mulw         t0, a4, s6
                  lui          a5, 329860
                  remu         zero, s10, a1
                  bgeu         a7, s1, 1524f
                  sllw         t5, s8, s1
                  divu         s6, s10, a7
                  srl          a6, t5, t2
                  mulhu        sp, a2, s6
                  mulhu        s0, ra, a4
                  sltu         t5, t6, a2
1524:             srai         t5, s5, 59
                  auipc        a7, 607944
                  beq          s6, a6, 1528f
1527:             subw         gp, t6, s6
1528:             slliw        a1, s5, 20
                  xor          s10, s6, tp
                  divuw        t1, s7, tp
                  nop
                  srl          t2, ra, s0
                  sraiw        s11, s9, 2
                  sraw         t1, a6, gp
                  ori          s8, s5, 1530
                  andi         zero, gp, -2029
                  mulh         t1, s11, a5
                  bltu         sp, t1, 1551f
                  addiw        t0, a1, -825
                  bge          t1, s2, 1559f
                  mul          s1, t3, a6
                  sltu         s11, s2, t0
                  sltu         s10, sp, t3
                  divu         s2, s9, t0
                  divuw        s6, t2, s7
                  mulhsu       s4, s2, s5
                  remw         t0, a4, a1
                  bltu         s1, a1, 1557f
                  div          s0, t3, s6
                  addiw        t4, s4, -1949
1551:             sraw         s1, s4, a4
                  divw         ra, a5, a5
                  mulhu        t4, a5, s6
                  ori          ra, s2, 1095
                  andi         a3, s1, -705
                  addi         s8, s3, 272
1557:             div          a5, s3, tp
                  sll          zero, s3, s8
1559:             bne          sp, tp, 1573f
                  addiw        s4, a2, -790
                  srlw         tp, s9, a4
                  xori         t0, a2, -1902
                  remuw        a0, s11, a5
                  slt          s3, s1, a2
                  subw         s11, gp, t0
                  sub          a0, t2, a1
                  rem          a6, sp, s10
                  slli         a7, a4, 19
                  srl          s3, a7, a1
                  srai         s6, s6, 39
                  remw         a3, s8, s11
                  sltu         ra, t4, s5
1573:             subw         s7, a5, zero
                  sub          s0, s7, s7
                  remu         s10, t3, sp
                  sub          a0, s7, s7
                  mulhu        s3, s1, a2
                  mulhsu       a7, a2, t0
                  addi         s6, gp, -1442
                  xori         a3, zero, -1095
                  sll          gp, s3, s1
                  slliw        s10, tp, 9
                  lui          s6, 82463
                  remuw        a3, gp, s1
                  beq          ra, s8, 1595f
                  or           t3, a6, s11
                  lui          s10, 619242
                  and          t0, s1, s2
                  sub          s8, a0, a1
                  sraiw        a3, a1, 12
                  sra          zero, s7, a6
                  xor          s8, s4, tp
                  addw         t1, s10, a1
                  auipc        ra, 821256
1595:             srai         sp, sp, 38
                  srliw        t0, t3, 8
                  bne          s8, s2, 1613f
                  sraw         sp, s5, s4
                  bgeu         a7, s6, 1608f
                  blt          t1, a1, 1607f
                  divw         t0, s5, s1
                  divuw        a5, s5, s11
                  slliw        t1, s4, 14
                  blt          gp, a7, 1620f
                  remw         s7, a7, s5
                  sraiw        a7, a3, 11
1607:             bltu         s2, s3, 1616f
1608:             divu         tp, a3, t4
                  divu         s4, s11, a5
                  srli         zero, a4, 8
                  xor          t3, s7, zero
                  beq          tp, a7, 1627f
1613:             sraw         t5, s5, t2
                  remuw        s4, sp, tp
                  addw         s3, s8, t3
1616:             lui          s7, 557297
                  sltiu        t3, a6, 1884
                  srlw         t3, s10, s3
                  remu         ra, a1, s6
1620:             slti         a1, s3, -1952
                  beq          a5, t4, 1623f
                  slti         a6, s8, 1428
1623:             remuw        t2, a1, s2
                  bgeu         a0, a5, 1626f
                  bgeu         a7, s6, 1636f
1626:             sra          t2, s0, a4
1627:             srl          s6, zero, s3
                  slli         gp, t4, 45
                  sraw         t1, t4, s0
                  slli         t0, s7, 8
                  slli         zero, s7, 0
                  remu         s2, t2, s6
                  ori          a1, s3, 660
                  ori          zero, tp, 877
                  bltu         t1, s3, 1652f
1636:             addiw        s2, a5, -597
                  remw         s0, a3, s5
                  bgeu         ra, t4, 1645f
                  auipc        s1, 699397
                  srli         a0, a4, 48
                  srai         s11, t3, 31
                  mulw         gp, s0, a5
                  remuw        a2, s0, a7
                  srai         a7, a7, 17
1645:             sllw         t4, ra, a0
                  divu         s10, s11, a3
                  slt          zero, a7, zero
                  subw         a2, tp, a2
                  srl          a3, t4, s8
                  sltiu        a4, a5, 1087
                  auipc        t4, 784073
1652:             subw         s6, t3, s10
                  sltu         s8, s1, t6
                  sra          s1, s3, a6
                  rem          s11, zero, s11
                  or           tp, t1, zero
                  addiw        s2, t3, -813
                  bne          a1, t2, 1662f
                  remuw        s1, s10, s10
                  srl          a4, s10, s10
                  remu         t1, a7, t2
1662:             ori          zero, a6, 1803
                  mulh         s1, s2, s9
                  srlw         s4, t4, t2
                  divw         a0, t0, tp
                  mulhsu       s7, a5, t2
                  addiw        s6, t0, -314
                  andi         t0, ra, -1149
                  mul          t2, t3, a7
                  addiw        s6, a1, 1660
                  auipc        a1, 482584
                  mulhu        s1, a4, gp
                  srlw         t4, s2, a4
                  rem          t1, s7, sp
                  addi         s7, a2, -40
                  or           t4, s3, a1
                  divuw        zero, tp, a2
                  xor          s2, s8, a5
                  sllw         s1, gp, s2
                  sraw         s6, a2, s11
                  mul          s2, t6, ra
                  addw         s11, a5, a5
                  divw         a3, s7, s7
                  remw         t0, s6, a4
                  sra          t5, zero, s10
                  bltu         s7, s5, 1694f
                  auipc        s2, 607273
                  addiw        a1, s1, -1089
                  divuw        a4, s4, a3
                  sraiw        s2, t2, 11
                  bltu         a7, s4, 1703f
                  xori         a6, a5, 1033
                  slti         a2, s10, -1283
1694:             srai         a7, s1, 29
                  xor          t1, t5, s9
                  divuw        a0, s6, a5
                  blt          s11, t4, 1703f
                  sltiu        t3, s0, -143
                  beq          a3, t0, 1704f
                  xor          t1, t1, s1
                  addw         s8, s6, t6
                  slli         s6, a0, 41
1703:             div          s1, t0, a2
1704:             sraw         a4, a2, t2
                  xor          a6, tp, t1
                  xori         a5, a4, -398
                  and          ra, s0, a6
                  addiw        s4, s0, -1462
                  addi         a7, gp, -1620
                  sra          t0, a6, t1
                  addiw        t3, s1, 401
                  and          t2, a7, zero
                  ori          gp, t0, -885
                  addi         t0, sp, 109
                  add          t2, a1, s11
                  sub          s8, a4, tp
                  nop
                  add          s11, tp, s0
                  remw         s7, t6, a4
                  nop
                  or           t1, s5, s5
                  slt          t2, t5, t3
                  subw         s10, a5, zero
                  rem          t1, s8, s5
                  remuw        sp, tp, a4
                  blt          s7, a6, 1734f
                  srli         s8, sp, 2
                  addw         s10, a6, t3
                  mulh         t0, t0, t3
                  subw         a5, s4, s8
                  bgeu         s5, a2, 1733f
                  nop
1733:             remw         t1, s0, s9
1734:             srl          s10, t6, a6
                  xor          ra, s5, s7
                  bne          s6, a0, 1756f
                  sltiu        zero, s11, 452
                  xori         sp, s8, 120
                  beq          s7, a3, 1749f
                  xori         s11, s3, 683
                  bgeu         t4, s8, 1755f
                  sraiw        t1, a0, 6
                  mulh         t0, s9, s4
                  bltu         sp, t4, 1761f
                  sll          s7, a0, s11
                  slli         tp, a1, 2
                  sltiu        s11, t1, -1915
                  slli         tp, ra, 6
1749:             mulhu        s3, ra, a5
                  sraw         t4, gp, t1
                  mulhsu       ra, a1, t1
                  or           t0, s0, a3
                  srai         t5, a4, 10
                  mulhsu       ra, t2, s10
1755:             nop
1756:             divw         a2, s11, t0
                  slliw        sp, s5, 3
                  beq          t3, s2, 1775f
                  ori          s6, a4, -568
                  ori          s6, a4, -1459
1761:             mulhsu       tp, gp, ra
                  mulh         a3, gp, a4
                  sltiu        s10, a3, 1093
                  addiw        ra, a0, -886
                  divw         s0, t4, s0
                  blt          a2, s1, 1773f
                  mul          ra, s2, s0
                  mulh         ra, s4, s9
                  sll          s11, s1, s4
                  mulhsu       s4, sp, s5
                  slli         tp, s4, 26
                  srai         a4, s10, 46
1773:             and          t3, s5, a4
                  sltiu        s10, a1, -874
1775:             andi         s11, s2, 1989
                  rem          gp, a3, a4
                  slliw        t2, s0, 1
                  slt          a2, a0, zero
                  mul          gp, t2, t5
                  addw         s2, s5, s0
                  srliw        t2, s2, 11
                  remu         t4, t0, s3
                  xor          s2, t4, t3
                  sraiw        t5, t1, 29
                  divw         s1, s1, a6
                  bltu         s6, s2, 1801f
                  sraiw        t5, a2, 0
                  rem          s0, t1, a2
                  slliw        s6, t6, 5
                  addi         a5, t2, -1892
                  sltu         a2, a0, zero
                  bgeu         s7, a6, 1802f
                  slli         s4, s4, 49
                  auipc        t0, 685752
                  lui          s6, 546110
                  divu         tp, zero, t3
                  mulh         ra, s8, s5
                  divuw        s1, t2, s4
                  sub          tp, s6, a0
                  divuw        s8, a0, t4
1801:             lui          a2, 845364
1802:             srlw         s1, s9, s1
                  beq          s6, s4, 1819f
                  andi         a7, t2, -1
                  bgeu         sp, s9, 1810f
                  sllw         gp, t2, s8
                  sub          gp, s4, gp
                  remu         a3, a2, s3
                  srl          t1, t4, a6
1810:             andi         a4, s2, 1232
                  sltiu        a1, s1, 658
                  mulhu        s2, s5, a6
                  div          s6, s10, t6
                  sra          a1, t4, a7
                  sltu         tp, a7, s2
                  bgeu         t5, a4, 1830f
                  bgeu         s10, a5, 1828f
                  remw         s7, a2, a7
1819:             rem          a7, a3, a5
                  slli         ra, s11, 41
                  mulhu        s6, ra, s9
                  lui          s8, 838448
                  slti         t0, s11, -826
                  sllw         s3, s8, s1
                  srlw         a2, t6, a0
                  divu         t3, t2, a2
                  xori         s3, t6, 1446
1828:             and          zero, gp, s1
                  mulw         t0, s8, t1
1830:             srlw         gp, t6, s0
                  srlw         a6, a1, s10
                  sll          a5, s3, ra
                  mul          zero, sp, a1
                  srlw         a5, ra, t2
                  div          s8, t2, s2
                  bltu         a3, t5, 1842f
                  or           t0, s6, t3
                  sub          a3, a0, s10
                  nop
                  bgeu         s11, gp, 1854f
                  auipc        t1, 348486
1842:             bne          s3, t0, 1844f
                  slli         t2, s5, 22
1844:             mulhsu       a3, s8, s9
                  divuw        t0, a0, a2
                  xor          gp, a0, a7
                  xori         s1, t3, 962
                  mulhu        ra, a4, a5
                  mul          t5, s9, s7
                  and          a1, t2, t2
                  divu         s4, t6, t0
                  sraw         gp, ra, s11
                  srliw        s11, t2, 21
1854:             remuw        a0, a5, t4
                  nop
                  sll          s2, a7, t0
                  or           s6, zero, s4
                  divu         ra, t5, s5
                  subw         t1, a1, s11
                  subw         a3, a4, tp
                  xor          t5, t0, s0
                  srai         s1, s11, 52
                  subw         a7, s0, sp
                  addi         s8, t1, 683
                  slti         s0, t3, -1650
                  divuw        s0, sp, t1
                  sraiw        zero, s7, 25
                  slti         gp, a7, -242
                  bgeu         s5, s1, 1889f
                  srli         s2, t3, 7
                  sltiu        t1, s6, 683
                  sll          s4, a5, a2
                  mulh         a7, s5, s1
                  divuw        a2, a7, a0
                  sll          sp, s6, t4
                  srli         sp, t5, 5
                  mulh         t3, sp, s5
                  andi         s3, s6, -1888
                  div          a6, tp, t0
                  ori          tp, s1, -173
                  lui          t4, 858275
                  lui          t1, 427786
                  subw         s7, s0, s9
                  xori         t0, s9, -1326
                  sraiw        ra, a3, 1
                  addiw        s1, s2, -868
                  auipc        a3, 420764
                  mul          s8, t3, a0
1889:             mul          t5, s9, zero
                  slli         gp, s3, 47
                  nop
                  divw         zero, a4, t5
                  slt          a7, t2, s9
                  bge          a0, a5, 1913f
                  sraw         s7, a6, s9
                  slli         s2, s4, 40
                  sraiw        s11, t6, 11
                  xori         t4, t3, 299
                  sraiw        a5, s5, 31
                  addiw        a2, s1, 732
                  rem          t1, gp, t1
                  xori         s6, s6, 997
                  div          t0, s6, s10
                  sltiu        a0, a4, 355
                  bgeu         a1, s9, 1907f
                  lui          s6, 573962
1907:             srliw        t4, a3, 1
                  sll          a1, zero, a5
                  addiw        a4, s8, 680
                  slt          a5, zero, a0
                  bge          s9, zero, 1930f
                  slli         a6, s5, 14
1913:             slli         a1, t2, 22
                  beq          s5, ra, 1922f
                  divuw        s8, s4, s8
                  beq          s11, s3, 1932f
                  blt          s9, s9, 1926f
                  add          s7, a3, a4
                  addi         s4, s7, -682
                  srliw        s8, sp, 13
                  bge          a4, s2, 1930f
1922:             remu         sp, a6, a0
                  xori         t1, a5, 1725
                  subw         tp, a6, a7
                  slli         s0, t5, 34
1926:             srliw        s10, s8, 4
                  mulw         a4, a4, s1
                  mulw         s1, t6, s4
                  remw         sp, s11, a3
1930:             bltu         ra, tp, 1947f
                  sltu         t2, s6, a4
1932:             bltu         s1, ra, 1940f
                  sraw         s0, a2, tp
                  auipc        s4, 564397
                  auipc        s2, 816456
                  srliw        s11, gp, 22
                  mulhsu       s7, s11, t6
                  nop
                  and          s8, a1, s2
1940:             sll          s2, t2, t2
                  sltu         a7, s7, gp
                  beq          a7, t2, 1952f
                  bgeu         t4, gp, 1950f
                  addi         s0, a5, 518
                  bge          s9, s0, 1952f
                  sll          gp, ra, s2
1947:             sraiw        sp, s3, 15
                  divw         sp, t6, sp
                  bge          s9, gp, 1951f
1950:             blt          a7, t5, 1963f
1951:             addiw        a6, s8, -1473
1952:             and          s8, a4, t4
                  divu         t4, s2, a6
                  srli         t4, t0, 16
                  mulhsu       s11, t5, t6
                  sub          s7, a4, t5
                  beq          t5, a4, 1969f
                  sllw         zero, t2, a1
                  divu         t0, a7, t0
                  mulw         ra, s7, a5
                  addw         s7, s10, s5
                  ori          a1, s8, -1864
1963:             mulh         s3, s6, t0
                  ori          zero, a1, -432
                  divuw        s6, s4, t4
                  sraw         a6, s0, a3
                  sll          t4, s11, s3
                  sraw         a0, s0, zero
1969:             srl          t0, ra, s11
                  sraw         s3, a7, t6
                  addw         t2, s7, a6
                  mulw         s6, t0, a0
                  sltiu        s7, t2, -1250
                  remw         t2, s2, s0
                  sraw         sp, a4, s7
                  sub          a1, t3, a0
                  slt          t0, s11, t3
                  bltu         t1, a6, 1980f
                  nop
1980:             srai         a6, a5, 17
                  mul          t2, t3, t5
                  rem          zero, a3, t5
                  sra          ra, s2, a4
                  addiw        a6, a1, -359
                  divw         a4, s6, gp
                  sra          gp, s9, a6
                  srlw         sp, a0, s6
                  bltu         tp, s10, 1992f
                  div          t1, a0, s2
                  srlw         s4, a2, s8
                  auipc        t4, 461440
1992:             and          s2, t0, s7
                  slli         s8, zero, 48
                  bltu         t2, s6, 2003f
                  nop
                  remuw        t3, t5, t0
                  addw         s0, t6, s6
                  remw         s6, s1, a6
                  sub          a4, gp, s1
                  divuw        a2, t1, t3
                  remu         s3, sp, a3
                  remu         s4, s0, s7
2003:             srli         s6, t6, 40
                  lui          t1, 995589
                  sltiu        s4, t6, -1707
                  divu         a2, zero, t2
                  beq          a5, gp, 2017f
                  blt          a6, a4, 2010f
                  sub          tp, s10, a4
2010:             xor          a0, s8, s3
                  addw         a5, s2, a4
                  auipc        a7, 829100
                  mulhu        t1, s0, ra
                  or           a1, a3, s9
                  slti         ra, s6, 1777
                  slt          gp, t2, t3
2017:             divw         s11, s2, s4
                  mulhsu       s7, s8, s0
                  divu         a5, a3, s3
                  divu         s6, s10, gp
                  srlw         s11, t0, a4
                  addw         a4, s0, t5
                  rem          ra, t5, ra
                  sltu         tp, s11, t0
                  divw         ra, s11, t0
                  sltu         t1, s10, t2
                  srlw         a1, gp, s8
                  addw         s11, s11, t5
                  div          s4, t2, zero
                  ori          a3, s5, -1282
                  slt          s8, a1, t6
                  srli         t1, t0, 62
                  mulw         a6, zero, t5
                  xori         a5, a5, 1662
                  slt          t5, a7, sp
                  remuw        a1, s8, s5
                  remu         s8, t6, s8
                  sraiw        s0, sp, 6
                  remw         a0, s10, s0
                  add          a7, s6, a0
                  sub          s4, tp, a5
                  sra          a4, a7, s7
                  bge          a5, t1, 2050f
                  sraw         s1, a5, s6
                  slti         sp, s4, -742
                  sub          t4, s8, s10
                  blt          t2, t0, 2064f
                  remu         a0, a0, a6
                  sll          t4, a7, t5
2050:             blt          s0, s5, 2052f
                  slli         s6, t5, 26
2052:             bne          s6, s11, 2062f
                  add          a3, a1, s9
                  xor          a0, a1, s6
                  rem          s10, sp, s0
                  addiw        t1, a1, 2011
                  addiw        s6, a1, 1995
                  blt          t2, a1, 2067f
                  ori          tp, gp, -106
                  sra          s11, s11, zero
                  srliw        s4, s8, 29
2062:             remuw        a1, t2, ra
                  mulhu        s7, s11, a0
2064:             and          t4, s11, s10
                  sraw         t2, a7, t2
                  sltu         gp, s8, a1
2067:             srli         ra, tp, 15
                  addi         t2, t0, 887
                  mul          s8, s8, tp
                  srl          s3, ra, t0
                  mul          zero, s11, s7
                  sraiw        a7, s1, 6
                  rem          sp, zero, s0
                  subw         t0, ra, a3
                  sraiw        s6, a4, 0
                  slliw        a4, t1, 12
                  beq          a7, s3, 2084f
                  sub          zero, sp, t0
                  subw         s2, a4, s7
                  slti         t5, gp, 1786
                  srlw         s8, a7, s1
                  sub          a0, gp, t2
                  slliw        s2, s4, 1
2084:             divuw        t5, a2, a7
                  slliw        t2, a5, 7
                  sub          a6, t4, t0
                  mulhu        s2, zero, s3
                  sra          s7, zero, t2
                  sltiu        tp, ra, 348
                  slliw        s1, a2, 10
                  bne          zero, s9, 2093f
                  sraiw        t5, sp, 17
2093:             sraiw        s4, a0, 29
                  mulhu        t4, s9, a3
                  subw         t0, s3, ra
                  mulw         t3, a4, s5
                  sraw         s2, a3, s11
                  mulhu        s8, s7, a4
                  srli         t4, sp, 29
                  divuw        tp, sp, t0
                  nop
                  remuw        s6, t2, t5
                  and          ra, s1, s9
                  remw         a0, s1, s11
                  bltu         s2, a3, 2117f
                  bltu         a4, zero, 2125f
                  div          a7, a1, t4
                  lui          s1, 99643
                  sll          t3, t0, s5
                  srli         t0, a1, 0
                  mulh         a4, a5, s5
                  addw         t3, a1, s5
                  sraw         s2, s3, s0
                  addw         a0, s7, s3
                  srl          t4, s2, t5
                  slliw        t4, a2, 12
2117:             slliw        tp, ra, 19
                  divw         s2, a2, s3
                  addiw        t2, s5, 694
                  rem          zero, ra, gp
                  slliw        s11, s2, 6
                  nop
                  sub          zero, s10, a1
                  and          a5, a0, sp
2125:             sltu         zero, t2, t6
                  lui          a7, 115326
                  andi         s6, a7, -612
                  sraw         s6, a3, gp
                  addw         a0, s10, ra
                  slli         a4, a3, 43
                  mul          s4, tp, s1
                  slliw        t0, t5, 9
                  ori          s3, t3, 591
                  rem          a5, s2, s3
                  remu         a2, a1, tp
                  srl          a6, s8, s3
                  addw         s11, s4, tp
                  or           t1, t6, a0
                  addiw        t3, gp, -390
                  subw         zero, t6, t3
                  andi         a4, a5, -221
                  mul          a7, s4, s11
                  div          s4, t1, a4
                  mulhsu       ra, t6, tp
                  xor          t1, a5, s2
                  and          s1, a7, t4
                  add          a3, s2, t2
                  srli         s2, a0, 4
                  sltiu        a7, s2, 953
                  remuw        a3, zero, t0
                  xori         tp, a7, 277
                  mul          zero, s5, s2
                  sltu         a4, s6, s3
                  and          t3, s2, a2
                  auipc        sp, 949469
                  sltu         ra, a6, s8
                  slliw        t0, s7, 11
                  slt          a3, t1, s6
                  nop
                  addiw        a0, s4, -1844
                  xor          t3, a1, a2
                  addw         s4, a4, sp
                  sra          a5, s9, a6
                  sll          tp, t3, t1
                  divu         gp, s4, s6
                  and          a1, a1, s8
                  divw         a7, gp, s2
                  lui          a5, 921229
                  srli         ra, a3, 0
                  ori          a4, tp, -477
                  or           a7, s2, t3
                  addw         s7, s5, t2
                  bltu         a1, s9, 2192f
                  sllw         t1, a6, t2
                  srai         tp, a0, 0
                  divuw        s10, t3, t2
                  mulh         t1, s0, s8
                  mulw         s2, s10, s2
                  bge          a0, a1, 2190f
                  sllw         t1, s3, ra
                  add          a7, s11, s2
                  sub          a1, t5, s7
                  mulhu        zero, a2, s6
                  blt          s9, t4, 2199f
                  ori          a1, a2, -1970
                  mulhu        s0, t3, tp
                  mulhu        a4, a1, s1
                  addw         s1, s1, tp
                  sll          s0, a7, t5
2190:             divw         t0, s9, a4
                  auipc        s6, 769566
2192:             addw         t5, s1, sp
                  xori         a3, sp, 1405
                  sllw         a7, a7, s0
                  bgeu         t6, s4, 2204f
                  sll          s0, a6, t6
                  lui          gp, 862972
                  andi         s3, a1, 990
2199:             and          s4, s4, s9
                  div          s3, s8, s2
                  remuw        t1, s2, a0
                  and          a1, s4, s2
                  divu         t1, s9, t5
2204:             srliw        gp, t2, 29
                  srliw        t0, s10, 0
                  blt          a3, a7, 2214f
                  xori         ra, t6, -1313
                  slliw        gp, a6, 14
                  addw         a6, a4, t6
                  div          tp, a2, t0
                  sll          t4, tp, s0
                  or           a4, tp, s9
                  andi         a0, sp, 488
2214:             slti         t0, a1, -607
                  bltu         s6, a6, 2231f
                  and          t2, s11, s1
                  srlw         sp, t1, t4
                  remuw        t0, a4, a4
                  bne          t6, s2, 2232f
                  remw         tp, a2, s6
                  bgeu         a6, t3, 2223f
                  mul          a3, a4, s9
2223:             srlw         s2, s6, sp
                  or           t5, s10, sp
                  rem          ra, zero, t1
                  divu         a4, a3, s2
                  addiw        a1, t0, 1259
                  rem          a5, gp, a0
                  andi         s10, t1, -1927
                  sllw         a3, sp, a1
2231:             or           a5, ra, gp
2232:             blt          t3, a0, 2248f
                  sll          s3, tp, s2
                  srlw         s10, a0, s2
                  rem          a7, a5, t1
                  srli         a7, a1, 42
                  divw         s0, s2, zero
                  subw         zero, sp, s2
                  rem          t1, s11, s8
                  srliw        s7, t4, 20
                  rem          a3, s0, a0
                  addw         ra, tp, s7
                  subw         zero, s1, s4
                  srli         a7, s9, 46
                  blt          s4, s8, 2252f
                  sraiw        a6, s10, 8
                  sll          a0, t1, s2
2248:             remuw        tp, s8, t6
                  bne          s11, s10, 2254f
                  xori         a3, a5, 1673
                  remu         a6, a4, t6
2252:             divuw        gp, sp, s6
                  auipc        s4, 134465
2254:             sltiu        a5, t4, 520
                  slti         t2, s11, -1556
                  slt          a6, a0, ra
                  bge          a0, a3, 2271f
                  sraw         ra, s8, a0
                  slli         gp, a1, 29
                  remuw        ra, ra, s3
                  slt          s7, s6, t4
                  auipc        ra, 27819
                  div          t0, s10, a1
                  remw         s1, s2, t1
                  sraiw        s3, a3, 16
                  beq          t4, s7, 2275f
                  addw         t3, s4, s5
                  nop
                  mulhu        s8, gp, zero
                  blt          t3, a0, 2287f
2271:             andi         t0, a6, -195
                  srai         s7, a7, 10
                  or           t0, t0, s1
                  mulhsu       sp, a0, t3
2275:             srli         s7, a3, 28
                  slti         t3, a2, 1934
                  divu         s8, a4, a7
                  div          s0, a0, a7
                  la           t1, region_0+1985 #start riscv_load_store_rand_instr_stream_4
                  srli         tp, s0, 49
                  remw         a7, a6, ra
                  mulhsu       a2, s6, tp
                  slt          t5, s4, a5
                  sb           t2, -10(t1)
                  sb           t5, 12(t1)
                  slliw        ra, a6, 2
                  sb           a1, -4(t1)
                  sh           s8, 13(t1)
                  lw           sp, -5(t1)
                  srli         a0, t5, 1
                  xor          a0, t1, s11
                  sraiw        t0, s6, 11
                  sb           s3, -2(t1)
                  addw         a6, s8, a1
                  nop
                  xor          a5, a7, s10
                  remu         sp, a5, t1
                  lh           s1, 1(t1)
                  nop
                  lbu          s0, -7(t1)
                  sb           s0, -7(t1)
                  sh           s9, -3(t1)
                  lb           s8, 14(t1)
                  slli         s3, s1, 57
                  divuw        ra, a1, t6
                  lh           ra, -11(t1)
                  sllw         s0, s9, a0
                  lbu          a3, 0(t1)
                  lh           sp, -1(t1)
                  xor          s7, t5, a7
                  ld           t2, -1(t1)
                  slli         s2, s0, 5
                  nop
                  remw         t3, t5, t2
                  sllw         ra, s10, t5
                  subw         tp, t4, t0
                  lh           t3, -13(t1)
                  lb           a1, 14(t1)
                  lb           t3, 14(t1)
                  lbu          s1, 11(t1)
                  lb           s8, -12(t1) #end riscv_load_store_rand_instr_stream_4
                  srai         gp, a6, 44
                  slliw        a2, a6, 12
                  mulhsu       a5, a5, s4
                  bltu         a0, gp, 2290f
                  addi         s3, s10, 621
                  slt          a0, t0, t1
                  slt          s8, a5, s2
                  sraw         a6, t3, a1
2287:             subw         a0, ra, t1
                  div          a1, s11, sp
                  sltu         a7, t0, a0
2290:             andi         s3, s3, -1665
                  div          s11, t6, ra
                  sra          a2, a4, a6
                  ld           ra, 8(s9)
                  slliw        s4, t1, 14
                  addi         s9, s9, 128
                  sll          t2, t0, a0
3052:             addi x7, x1, 0
3052:             jalr x7, x7, 0
sub_10:           sub          t5, t5, gp
                  beq          s4, t0, sub_10_stack_p
                  mulhsu       s11, a7, a0
sub_10_stack_p:   addi         s9, s9, -112
                  auipc        s8, 845417
                  mulh         s7, s3, s5
                  rem          sp, t6, t3
                  sd           ra, 8(s9)
                  sll          s7, s8, t3
                  srliw        a4, a4, 22
                  mulw         a6, ra, a0
                  divw         t3, s0, s7
                  divu         t1, sp, tp
                  sltu         tp, a4, a4
                  slti         s6, s6, 914
                  mulhu        a0, s9, a5
                  bge          a0, ra, 10f
                  addw         a5, s6, gp
                  xori         s1, s3, -824
10:               remuw        s10, a7, t4
                  mulw         s1, a4, t4
                  srli         t2, s3, 51
                  srliw        tp, t0, 31
                  ori          a6, s10, -630
                  mulh         a3, a5, s9
                  slt          a7, t0, s8
                  remw         a5, s7, t1
                  ld           ra, 8(s9)
                  ori          s11, t3, -577
                  addi         s9, s9, 112
                  addw         s10, t6, a4
                  ori          tp, s4, 611
32:               addi x8, x1, 0
32:               jalr x8, x8, 0
sub_6:            bge          a7, a1, sub_6_stack_p
sub_6_stack_p:    addi         s9, s9, -112
                  srai         a2, t3, 39
                  sll          a1, a2, a1
                  slti         a6, s0, 718
                  sd           ra, 8(s9)
                  srliw        sp, t2, 2
                  lui          s1, 658720
                  divuw        s1, t2, gp
                  la           t2, sub_8
                  add          t0, t6, a6
                  srai         s7, t2, 1
                  lui          s8, 31735
                  srl          a6, a6, s9
                  lui          zero, 948488
                  addi         t2, t2, 450
                  remuw        ra, zero, t2
                  bge          a3, s2, sub_6_j9 #branch to jump instr
                  sra          ra, a0, a5
                  sltiu        t3, a5, 362
sub_6_j9:         jalr         ra, t2, -450 #jump sub_6 -> sub_8
                  divuw        zero, s11, t3
                  mulw         sp, s4, s2
                  ori          sp, s9, -1381
                  ori          s7, t3, -1997
                  sltiu        t2, a4, -470
                  la           a6, sub_7
                  auipc        t4, 891392
                  addi         a6, a6, -28
                  divu         sp, s11, t4
                  sraiw        a3, s1, 11
                  srli         t3, s8, 37
sub_6_j10:        jalr         ra, a6, 29 #jump sub_6 -> sub_7
                  la           sp, region_0+1684 #start riscv_load_store_rand_instr_stream_0
                  lhu          a6, -1534(sp)
                  mulw         a5, s9, a4
                  lbu          s8, -1589(sp)
                  lhu          t1, -1386(sp)
                  lw           zero, -60(sp)
                  divw         t2, a6, s1
                  sra          s8, t5, s8
                  sraw         a3, tp, s3
                  mulhsu       s8, s4, s11
                  sraw         zero, s6, a0
                  divw         gp, s10, zero
                  and          s2, a0, s11
                  lbu          zero, -1259(sp)
                  sraw         ra, a7, t1
                  sb           a1, -1383(sp)
                  srai         t5, s10, 1
                  sw           s1, 240(sp)
                  srl          s3, t6, s3
                  lbu          s6, -1603(sp)
                  xor          s7, a6, a3
                  divu         t0, t3, s8
                  sb           a5, -662(sp)
                  lbu          a5, -1408(sp)
                  mulhu        s4, s7, sp
                  srli         tp, s3, 6
                  sb           a7, -997(sp)
                  lbu          tp, 123(sp)
                  lb           s8, -775(sp)
                  sb           a6, -439(sp)
                  mulhu        a5, t4, t6
                  sraiw        a7, t1, 17
                  mulhsu       t3, ra, t0
                  lb           t1, -1559(sp)
                  lb           ra, 160(sp)
                  rem          s3, s8, s10
                  sub          tp, a0, t3
                  slti         s2, t5, 1895
                  auipc        ra, 340882
                  sb           zero, 225(sp)
                  sub          t1, t0, t4
                  sb           s8, -857(sp)
                  sb           a0, -1038(sp)
                  lb           a3, -1303(sp)
                  lb           s8, -977(sp)
                  auipc        a7, 619038
                  mulh         s6, t1, a3
                  addw         s4, t0, tp
                  lb           s11, -1319(sp) #end riscv_load_store_rand_instr_stream_0
                  mulhsu       a3, s6, gp
                  srli         t2, a2, 36
                  mulhsu       s1, t2, s9
                  nop
                  srl          s6, t2, t5
                  addw         s6, s2, gp
                  or           s6, t4, a2
                  bgeu         t4, t6, 8f
8:                or           s7, a7, a0
                  blt          s1, t2, 19f
                  srai         a0, a0, 50
                  remu         s7, ra, sp
                  sub          a4, s10, s1
                  srai         a6, s10, 1
                  mulh         a6, zero, s6
                  addi         a2, a2, -1067
                  remw         a1, sp, s2
                  beq          a6, tp, 33f
                  srl          s10, s8, s4
19:               sra          s8, s10, t0
                  bge          ra, t2, 40f
                  mulw         a3, t3, s9
                  sltu         a0, a2, t3
                  or           tp, a6, s0
                  sraiw        t5, t3, 8
                  srli         s11, a0, 29
                  slli         s8, a2, 21
                  andi         s2, s0, -1852
                  rem          a3, s8, ra
                  nop
                  addw         ra, s1, a3
                  sub          gp, a2, tp
                  sll          s7, sp, t0
33:               remuw        t5, a2, t3
                  bge          s2, tp, 47f
                  addiw        tp, a1, 241
                  rem          s10, s8, t5
                  bgeu         s6, a1, 42f
                  xori         zero, sp, -535
                  sraiw        a2, a1, 29
40:               slli         t3, a7, 7
                  bne          a1, ra, 52f
42:               bgeu         sp, ra, 49f
                  sll          a3, t0, s1
                  srai         sp, a0, 37
                  remu         t1, s5, sp
                  sltiu        a4, tp, -685
47:               remuw        s8, s10, s5
                  or           a0, a3, a6
49:               add          a1, s6, a5
                  ori          s10, ra, 68
                  remu         zero, a4, a7
52:               sra          s8, a2, t6
                  sraiw        a7, s0, 23
                  auipc        s0, 152338
                  sltu         t1, t0, a1
                  srlw         s4, s0, t2
                  sltiu        zero, s8, -976
                  bne          t6, gp, 65f
                  srlw         zero, gp, s11
                  divw         a3, s8, t1
                  mul          a4, a5, s5
                  or           sp, sp, s8
                  sraiw        s3, t1, 0
                  lui          t3, 758507
65:               sra          t2, s11, s9
                  ori          a6, t3, 182
                  sltiu        s0, a0, 1139
                  slti         t4, t0, -237
                  bge          s8, s5, 84f
                  bge          t1, a4, 82f
                  bge          zero, ra, 87f
                  nop
                  mulhsu       t3, a4, a3
                  sltu         zero, s8, t6
                  slti         s8, s5, 721
                  andi         s11, s7, 912
                  bge          sp, a0, 85f
                  remu         t2, tp, t2
                  srli         gp, s0, 50
                  andi         a2, s0, -1299
                  slti         tp, a7, -1533
82:               sllw         s2, t0, a5
                  srli         t3, s0, 0
84:               div          a7, ra, s11
85:               mulh         s4, zero, t2
                  slliw        gp, t5, 31
87:               sraiw        tp, s8, 20
                  sltiu        zero, ra, 805
                  remu         t0, a6, s6
                  auipc        t4, 819743
                  slti         gp, t4, 1820
                  ori          s10, a0, -926
                  divu         t4, t5, a1
                  sllw         sp, s3, s10
                  sll          s4, t5, t3
                  div          s1, s7, t4
                  sllw         s3, a2, s11
                  divw         a1, t0, s4
                  addiw        s2, s1, 1080
                  sra          a7, s2, ra
                  and          s2, zero, t5
                  srai         a7, t5, 37
                  divu         a6, gp, ra
                  xor          a0, s8, a1
                  sub          s6, t4, a6
                  sll          a4, zero, a6
                  xori         t1, s7, 568
                  or           sp, a4, t4
                  slli         s3, t5, 62
                  ori          a0, a3, 160
                  srli         tp, s1, 60
                  remu         t5, gp, ra
                  slli         t4, zero, 13
                  mulw         gp, t5, a0
                  remu         s1, a4, a7
                  auipc        s2, 938126
                  auipc        s11, 798119
                  addiw        a5, t0, 1127
                  sltu         a6, a0, a3
                  mulhsu       sp, s10, a6
                  divu         s4, s0, zero
                  slt          t0, t0, s7
                  ori          t3, a6, 1993
                  slli         a7, tp, 15
                  divw         s6, t5, tp
                  bne          a7, a7, 140f
                  blt          s5, a4, 130f
                  mulhu        sp, gp, a0
                  bgeu         t2, t5, 134f
130:              srl          s6, a2, a4
                  lui          t1, 415792
                  xori         a1, s3, 718
                  sllw         gp, t0, s3
134:              bne          t0, a4, 150f
                  sra          t0, s4, a4
                  sra          a7, s8, t5
                  lui          a3, 706262
                  sltiu        s6, t4, 1975
                  blt          s5, t5, 145f
140:              blt          a5, s1, 149f
                  srliw        a4, s0, 25
                  mul          a3, zero, a3
                  xori         t1, a4, 1957
                  sraiw        tp, sp, 0
145:              div          zero, t1, tp
                  nop
                  mulh         s10, a2, s3
                  rem          zero, s2, t3
149:              slli         s3, s0, 58
150:              sub          s0, s1, s2
                  sllw         s2, t3, sp
                  ori          zero, a3, -43
                  divuw        s7, t2, a5
                  divu         a3, t2, t6
                  slti         s3, s10, 1170
                  ld           ra, 8(s9)
                  addiw        a5, t5, 817
                  remu         a1, t3, a3
                  slliw        t1, s11, 4
                  remw         a3, s4, s10
                  mulw         a2, s0, t1
                  andi         a4, a5, 1471
                  addi         s9, s9, 112
                  remuw        s0, s2, a3
247:              addi x3, x1, 0
247:              jalr x3, x3, 0
sub_9:            addw         t1, a0, a5
                  nop
                  addi         s9, s9, -16
                  addw         s10, t6, a1
                  sd           ra, 8(s9)
                  lui          s8, 595784
                  mulhsu       a3, a2, a7
                  remw         s10, s11, t6
                  and          s2, s11, sp
                  sraw         t4, a4, a2
                  mulw         a3, a7, s0
                  la           s10, sub_10
                  srai         s4, a7, 9
                  slliw        tp, t1, 10
                  addi         s10, s10, 759
                  srlw         a5, t5, gp
                  beq          s0, t3, sub_9_j13 #branch to jump instr
                  addi         s8, a0, 1595
                  mulhu        s7, s2, a6
                  auipc        sp, 584227
sub_9_j13:        jalr         ra, s10, -758 #jump sub_9 -> sub_10
                  srai         s0, s1, 28
                  xor          t1, t0, a2
                  sltiu        a3, a4, -469
                  and          a4, a4, s1
                  slliw        t4, t1, 2
                  rem          a4, a2, s7
                  divuw        s10, t0, a2
                  slliw        s8, a0, 0
                  divw         a1, s4, t6
                  addiw        t4, s5, 1575
                  slli         gp, s5, 6
                  slli         a5, t3, 42
                  srai         t2, t4, 58
                  srl          a0, t4, s10
                  mulw         t2, a3, sp
                  add          a3, t5, sp
                  slt          gp, t1, a0
                  ld           ra, 8(s9)
                  sll          zero, s0, t4
                  xori         t1, tp, -37
                  addi         s9, s9, 16
                  remu         t2, s11, s8
43:               addi x17, x1, 1
43:               jalr x17, x17, 0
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
.align           2
mtvec_handler:    
                  addi x31, x31, -4
                  sd  x25, (x31)
                  add x25, x31, zero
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
                  add x31, x25, zero
                  csrr x18, 0x300 # MSTATUS
                  csrr x18, 0x342 # MCAUSE
                  srli x18, x18, 63
                  bne x18, x0, mmode_intr_handler

mmode_exception_handler:
                  csrr x18, 0x341 # MEPC
                  csrr x18, 0x342 # MCAUSE
                  li x28, 0x3 # BREAKPOINT
                  beq x18, x28, ebreak_handler
                  li x28, 0x8 # ECALL_UMODE
                  beq x18, x28, ecall_handler
                  li x28, 0x9 # ECALL_SMODE
                  beq x18, x28, ecall_handler
                  li x28, 0xb # ECALL_MMODE
                  beq x18, x28, ecall_handler
                  li x28, 0x1
                  beq x18, x28, instr_fault_handler
                  li x28, 0x5
                  beq x18, x28, load_fault_handler
                  li x28, 0x7
                  beq x18, x28, store_fault_handler
                  li x28, 0xc
                  beq x18, x28, pt_fault_handler
                  li x28, 0xd
                  beq x18, x28, pt_fault_handler
                  li x28, 0xf
                  beq x18, x28, pt_fault_handler
                  li x28, 0x2 # ILLEGAL_INSTRUCTION
                  beq x18, x28, illegal_instr_handler
                  csrr x28, 0x343 # MTVAL
                  1: la x21, test_done
                  jalr x1, x21, 0

ecall_handler:    
                  la x18, _start
                  sd x0, 0(x18)
                  sd x1, 8(x18)
                  sd x2, 16(x18)
                  sd x3, 24(x18)
                  sd x4, 32(x18)
                  sd x5, 40(x18)
                  sd x6, 48(x18)
                  sd x7, 56(x18)
                  sd x8, 64(x18)
                  sd x9, 72(x18)
                  sd x10, 80(x18)
                  sd x11, 88(x18)
                  sd x12, 96(x18)
                  sd x13, 104(x18)
                  sd x14, 112(x18)
                  sd x15, 120(x18)
                  sd x16, 128(x18)
                  sd x17, 136(x18)
                  sd x18, 144(x18)
                  sd x19, 152(x18)
                  sd x20, 160(x18)
                  sd x21, 168(x18)
                  sd x22, 176(x18)
                  sd x23, 184(x18)
                  sd x24, 192(x18)
                  sd x25, 200(x18)
                  sd x26, 208(x18)
                  sd x27, 216(x18)
                  sd x28, 224(x18)
                  sd x29, 232(x18)
                  sd x30, 240(x18)
                  sd x31, 248(x18)
                  la x21, write_tohost
                  jalr x0, x21, 0

instr_fault_handler:
                  add x25, x31, zero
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
                  add x31, x25, zero
                  ld  x25, (x31)
                  addi x31, x31, 4
                  mret

load_fault_handler:
                  add x25, x31, zero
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
                  add x31, x25, zero
                  ld  x25, (x31)
                  addi x31, x31, 4
                  mret

store_fault_handler:
                  add x25, x31, zero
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
                  add x31, x25, zero
                  ld  x25, (x31)
                  addi x31, x31, 4
                  mret

ebreak_handler:   
                  csrr  x18, 0x341
                  addi  x18, x18, 4
                  csrw  0x341, x18
                  add x25, x31, zero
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
                  add x31, x25, zero
                  ld  x25, (x31)
                  addi x31, x31, 4
                  mret

illegal_instr_handler:
                  csrr  x18, 0x341
                  addi  x18, x18, 4
                  csrw  0x341, x18
                  add x25, x31, zero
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
                  add x31, x25, zero
                  ld  x25, (x31)
                  addi x31, x31, 4
                  mret

pt_fault_handler: 
                  nop

.align 2
mmode_intr_handler:
                  csrr  x18, 0x300 # MSTATUS;
                  csrr  x18, 0x304 # MIE;
                  csrr  x18, 0x344 # MIP;
                  csrrc x18, 0x344, x18 # MIP;
                  add x25, x31, zero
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
                  add x31, x25, zero
                  ld  x25, (x31)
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
