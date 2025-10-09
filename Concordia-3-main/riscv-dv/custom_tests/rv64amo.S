.include "user_define.h"
.globl _start
.section .text
.option norvc;
_start:           
                  .include "user_init.s"
                  csrr x5, 0xf14
                  li x6, 0
                  beq x5, x6, 0f

0: la x26, h0_start
jalr x0, x26, 0
h0_start:
                  li x30, 0x8000000000001105
                  csrw 0x301, x30
kernel_sp:        
                  la x4, kernel_stack_end

trap_vec_init:    
                  la x30, mtvec_handler
                  ori x30, x30, 0
                  csrw 0x305, x30 # MTVEC

mepc_setup:       
                  la x30, init
                  csrw 0x341, x30

custom_csr_setup: 
                  nop

init_machine_mode:
                  li x30, 0x1800
                  csrw 0x300, x30 # MSTATUS
                  li x30, 0x0
                  csrw 0x304, x30 # MIE
                  mret
init:             
                  li x0, 0x0
                  li x1, 0x0
                  li x2, 0x80000000
                  li x3, 0x6
                  li x5, 0x0
                  li x6, 0xf86ac01a
                  li x7, 0xc
                  li x8, 0xf
                  li x9, 0x0
                  li x10, 0xf8fe8f8b
                  li x11, 0xf453444f
                  li x12, 0x3
                  li x13, 0xf9339753
                  li x14, 0x962d7048
                  li x15, 0x80000000
                  li x16, 0x0
                  li x17, 0xae0e1714
                  li x18, 0x3
                  li x19, 0x446711a9
                  li x20, 0xffaf6102
                  li x21, 0x0
                  li x22, 0xf4700a22
                  li x23, 0x1dfe2e1d
                  li x25, 0x9c445cb
                  li x26, 0x80000000
                  li x27, 0xf2f46553
                  li x28, 0x3
                  li x29, 0x80000000
                  li x30, 0x0
                  li x31, 0xe
                  la x24, user_stack_end
main:             la           a0, region_0+475 #start riscv_load_store_rand_instr_stream_0
                  slliw        s4, s2, 10
                  lb           ra, 1498(a0)
                  slliw        s9, s4, 14
                  addw         s2, t6, t2
                  sllw         s3, s4, a5
                  lb           a7, 673(a0)
                  remuw        a4, s9, a0
                  addw         t5, t5, a2
                  lb           s4, 40(a0)
                  lhu          s2, -137(a0)
                  sb           t6, 1040(a0)
                  remuw        sp, a5, t6
                  sllw         t2, s5, t3
                  lbu          ra, -154(a0)
                  srlw         t3, t6, s6
                  divw         s3, t4, a0
                  srliw        t0, a5, 30
                  divuw        a2, a0, s9
                  lh           ra, 1483(a0)
                  sllw         sp, a3, a4
                  lbu          zero, 984(a0)
                  lbu          t6, -72(a0)
                  sraw         s4, s0, s7
                  sw           s6, 233(a0)
                  sb           zero, -26(a0)
                  lb           s0, 810(a0)
                  sb           gp, 737(a0)
                  sh           a5, -171(a0)
                  srliw        a6, s9, 6
                  remuw        s3, t2, a5
                  mulw         s3, tp, s0
                  lbu          t1, 1348(a0)
                  lb           t3, -290(a0)
                  addiw        s3, s5, -1212
                  slliw        zero, s7, 29
                  sb           gp, -58(a0)
                  sb           s9, -472(a0)
                  lbu          s4, 1032(a0)
                  sb           t6, 610(a0)
                  lb           t5, 1132(a0)
                  sraw         t3, s2, s8
                  addw         s4, t2, t1
                  sb           a3, -63(a0)
                  sw           gp, -143(a0) #end riscv_load_store_rand_instr_stream_0
                  la           sp, region_0+331 #start riscv_hazard_instr_stream_0
                  addw         a6, s0, t6
                  slliw        t4, a5, 8
                  srlw         a5, s0, a5
                  sraiw        t1, s0, 12
                  sraiw        t1, a6, 18
                  lb           a6, -220(sp)
                  lbu          t4, 150(sp)
                  lhu          t4, -27(sp)
                  addiw        t4, a6, -741
                  lb           t1, -18(sp)
                  lbu          s0, 214(sp)
                  lbu          t4, 190(sp)
                  lb           t6, 123(sp)
                  sb           s0, 22(sp)
                  lbu          a5, 250(sp)
                  subw         t6, t4, t6
                  sh           t4, 121(sp)
                  lbu          s0, -152(sp)
                  lh           t4, 5(sp)
                  sb           a5, -78(sp)
                  sh           t4, 3(sp)
                  lhu          t4, -103(sp)
                  sw           t1, -91(sp)
                  sb           t6, -96(sp)
                  sllw         t1, a5, t6
                  subw         t1, t4, s0
                  lwu          t6, 245(sp)
                  srliw        s0, t1, 3
                  subw         a5, t6, t6
                  addw         a5, t6, t1
                  lbu          s0, 235(sp)
                  subw         t1, a5, t1
                  ld           t1, -211(sp)
                  sd           a5, -19(sp)
                  slliw        t1, t1, 12
                  srlw         t1, t6, t1
                  srliw        a5, t4, 16
                  sb           t6, -198(sp)
                  sh           a5, -153(sp)
                  lb           a5, -165(sp)
                  lbu          t4, -248(sp)
                  sraw         t4, t1, a6
                  sb           t1, 236(sp)
                  addiw        t4, t1, 947
                  sraw         a6, t6, t1
                  lbu          t6, 10(sp)
                  sb           a5, 57(sp)
                  srliw        t4, a6, 20
                  divuw        t4, a6, t6
                  sb           t6, -44(sp)
                  lbu          s0, 175(sp) #end riscv_hazard_instr_stream_0
                  la           a4, region_1+1063 #start load_store_instr_stream_0
                  sd           s7, 1(a4)
                  la           t4, region_0+1367 #start load_store_instr_stream_1
                  lb           t1, -2(a4)
                  lb           a3, -1021(t4)
                  lb           t0, -2(a4)
                  lb           t3, 528(t4)
                  lb           zero, 38(t4)
                  lhu          s11, -5(a4)
                  lbu          s2, -440(t4)
                  lb           a6, 340(t4) #end load_store_instr_stream_1
                  lwu          zero, 1(a4) #end load_store_instr_stream_0
                  addi         s2, zero, 10 #init loop 1 counter
                  slliw        s7, t6, 21
                  addi         sp, zero, 10 #init loop 1 limit
                  remw         a1, a0, s2
main_5_1_t:       divuw        t4, s4, a5
                  addi         s2, s2, -9 #update loop 1 counter
                  addi         a4, zero, 2 #init loop 0 counter
                  remw         t1, s2, s7
                  addi         s5, zero, 9 #init loop 0 limit
main_5_0_t:       divuw        a2, s6, t4
                  remuw        ra, a3, gp
                  addi         a4, a4, 1 #update loop 0 counter
                  mulw         s0, t5, s2
                  beq          a4, s5, main_5_0_t #branch for loop 0
                  divuw        s9, t3, s10
                  bgeu         s2, sp, main_5_1_t #branch for loop 1
                  divw         s0, t4, s1
                  la           ra, region_1+1695 #start riscv_load_store_hazard_instr_stream_0
                  lb           a0, 4(ra)
                  lbu          s5, 11(ra)
                  lhu          t2, 15(ra)
                  slliw        t5, a0, 17
                  sh           t6, 13(ra)
                  lhu          a3, -1(ra)
                  slliw        s7, zero, 7
                  lb           s11, 15(ra)
                  sb           a7, 15(ra)
                  addw         s5, s11, t4
                  sb           a1, 0(ra)
                  sh           a0, 15(ra)
                  lb           t3, -4(ra)
                  lh           t6, -1(ra)
                  lbu          s2, 0(ra)
                  lbu          a4, 0(ra)
                  sraw         a5, s6, s7
                  lbu          s6, 0(ra) #end riscv_load_store_hazard_instr_stream_0
                  la           a3, amo_0+40 #start riscv_amo_instr_stream_0
                  la           a1, amo_0+16
                  amomax.d      a6, ra, (a1)
                  amoswap.d.rl  s2, t2, (a3) #end riscv_amo_instr_stream_0
                  la           ra, region_1+190 #start load_store_instr_stream_3
                  la           a5, region_1+1077 #start load_store_instr_stream_1
                  sb           a1, -32(a5)
                  la           t4, region_1+1563 #start load_store_instr_stream_0
                  lbu          t1, 467(ra)
                  la           a4, region_1+724 #start load_store_instr_stream_4
                  sh           zero, -45(a5)
                  sb           s8, 715(a4)
                  la           s0, region_1+682 #start load_store_instr_stream_2
                  lbu          a3, 883(ra)
                  lb           t6, 7(s0)
                  lh           s4, 346(ra)
                  sb           a3, 1151(ra)
                  lb           zero, -13(t4)
                  ld           a0, 828(a4)
                  ld           a2, 3(a5)
                  lbu          zero, -3(s0)
                  lh           t3, 1428(ra)
                  sw           a3, 5(t4)
                  lh           zero, 7(t4)
                  lbu          gp, 62(a5)
                  lh           gp, 5(t4)
                  sb           s11, -7(a5)
                  lh           zero, -8(s0)
                  sb           s11, 12(t4)
                  lhu          t3, -15(t4)
                  sb           s6, -530(a4)
                  sb           t4, 16(t4)
                  lbu          t5, -310(a4)
                  lh           a1, -390(a4)
                  lhu          a0, -3(a5)
                  lb           gp, 289(a4)
                  lb           t5, -46(a5)
                  sb           tp, -501(a4)
                  lh           a3, 12(s0)
                  lb           s5, 1115(a4)
                  lbu          a0, -14(t4)
                  sh           t2, 2(s0) #end load_store_instr_stream_2
                  lhu          t0, 13(t4)
                  lb           t5, 48(a5) #end load_store_instr_stream_1
                  lb           t6, 1767(ra) #end load_store_instr_stream_3
                  lh           zero, -102(a4) #end load_store_instr_stream_4
                  sb           t0, 10(t4) #end load_store_instr_stream_0
main_2:           jal          gp, 13f
0:                jal          s0, 12f
1:                jal          ra, 14f
2:                jal          t6, 5f
3:                jal          ra, 17f
4:                jal          ra, 2b
5:                jal          t1, 1b
6:                jal          t0, 9f
7:                jal          s4, 6b
8:                jal          ra, 15f
9:                jal          ra, 3b
10:               jal          gp, 11f
11:               jal          t1, 7b
12:               jal          s4, 8b
13:               jal          t1, 4b
14:               jal          a6, 16f
15:               jal          ra, 10b
16:               jal          t0, 0b
17:               addiw        ra, a4, -1245
                  srliw        s5, t1, 11
                  divw         t0, s7, t0
                  sraiw        a0, s4, 13
                  subw         s3, t5, sp
                  mulw         s5, a7, t4
                  sraiw        t6, ra, 16
                  srlw         s4, a3, s0
                  slliw        ra, ra, 26
                  sllw         t5, s4, s10
                  sraiw        t2, s1, 15
                  mulw         a0, zero, s7
                  addiw        s3, t0, -1260
                  addiw        s9, t2, -307
                  sraiw        t4, ra, 29
                  slliw        s5, s9, 22
                  sllw         a1, t1, zero
                  subw         zero, a7, a2
                  divw         a0, a6, tp
                  subw         t1, a7, s6
                  divuw        t2, t4, t1
                  srlw         s1, t1, t3
                  subw         a6, a2, s10
                  divw         s3, s8, t6
                  remuw        s4, s6, gp
                  srliw        a7, s1, 28
                  addw         sp, s1, t4
                  sllw         gp, s3, s1
                  srliw        a2, s0, 28
                  divw         a4, tp, a3
                  srlw         a5, s2, tp
                  remuw        a7, a1, t1
                  remuw        a2, t3, a6
                  mulw         t5, a1, t3
                  sraw         s1, gp, a7
                  addw         s0, s8, sp
                  mulw         a4, zero, s10
                  divw         a3, zero, s4
                  divuw        s4, a7, t5
                  addw         ra, zero, t6
                  divw         t5, a6, a4
                  srliw        a7, s5, 17
                  remw         a2, t3, t4
                  divuw        ra, a0, s10
                  srlw         s6, a6, a0
                  srliw        s4, a5, 5
                  mulw         t5, t4, t5
                  subw         s4, a3, gp
                  remw         s11, s3, a5
                  srlw         s3, tp, s11
                  addw         t5, a6, a2
                  remw         s2, s9, s8
                  remuw        t0, a7, s6
                  remw         s1, t3, s5
                  slliw        gp, t1, 23
                  slliw        zero, zero, 17
                  sllw         a3, a5, sp
                  subw         t1, ra, a4
                  remuw        zero, s11, a0
                  sraiw        a4, t4, 21
                  srliw        a0, t0, 29
                  subw         s4, t0, t2
                  remw         s11, t0, a7
                  addw         a7, t3, s10
                  divuw        sp, a4, t5
                  slliw        t2, a6, 20
                  sraiw        t5, s1, 27
                  sraw         a0, a4, t6
                  sraiw        s3, t4, 29
                  mulw         ra, s5, zero
                  divw         t4, a4, s5
                  subw         s5, gp, t6
                  mulw         a3, a3, t5
                  sllw         s7, t2, a5
                  slliw        gp, ra, 11
                  slliw        s3, t1, 0
                  slliw        a4, s4, 9
                  sraw         t2, s10, s6
                  sllw         t1, s9, t3
                  addiw        a5, a6, 1807
                  addw         sp, gp, a0
                  slliw        s5, a4, 23
                  slliw        a5, s10, 15
                  divw         t3, a7, s8
                  sraw         t1, a5, a0
                  la           a5, sub_1
                  divw         t5, a2, tp
                  addi         a5, a5, 262
                  srlw         sp, a6, s9
                  divw         a4, t1, gp
                  blt          gp, tp, main_j1 #branch to jump instr
                  addiw        gp, t3, 1739
                  addiw        t4, a6, 1237
                  sraiw        a3, s5, 31
                  divw         s9, a3, a3
                  divuw        a4, a1, s11
main_j1:          jalr         gp, a5, -261 #jump main -> sub_1
                  sllw         a5, s10, a2
                  remw         a5, s11, a5
                  slliw        t3, s10, 17
                  slliw        a0, s5, 24
                  mulw         ra, a4, a7
                  divuw        s9, s3, a7
                  sraiw        t5, s0, 25
                  sllw         s11, a5, s4
                  divw         s4, a2, s0
                  remuw        t6, a3, s3
                  remuw        a0, s9, sp
                  remuw        t3, t2, zero
                  subw         s5, t2, s3
                  srliw        a7, t2, 6
                  srlw         t3, a0, a3
                  srliw        a5, t5, 9
                  srlw         sp, s6, a3
                  srlw         zero, s7, tp
                  addiw        sp, s1, -1934
                  srliw        s0, s9, 0
                  remw         t4, t0, t0
                  remuw        a0, t6, t2
                  addw         t2, t1, s1
                  divuw        s4, a5, s3
                  sraiw        s5, a3, 5
                  srlw         ra, a1, gp
                  divw         a3, a0, tp
                  srlw         sp, sp, s9
                  srliw        gp, t6, 8
                  divw         s4, gp, s3
                  addw         t0, s3, a7
                  sraiw        sp, t5, 16
                  remw         s11, t2, a0
                  subw         sp, t6, t5
                  addiw        zero, a5, -793
                  sraiw        a3, s1, 5
                  divuw        a7, a5, t0
                  remw         s6, t4, s1
                  srliw        t1, a5, 8
                  divuw        a5, s1, tp
                  subw         s4, a4, a1
                  addiw        ra, a1, 1351
                  addw         t2, s2, t6
                  addw         t0, s3, a6
                  sraw         t3, a5, s5
                  srlw         s6, s10, s7
                  srlw         s6, t1, a1
                  remuw        a4, s4, a7
                  subw         s9, s11, t0
                  slliw        a0, s0, 29
                  sraw         s6, ra, s1
                  addiw        s1, s9, 1151
                  srliw        a1, t4, 31
                  subw         a1, t4, a7
                  addw         zero, a4, s7
                  divw         s6, zero, a5
                  divuw        s0, a5, t3
                  addiw        zero, a2, 1957
                  remw         s3, s10, zero
                  remuw        a0, t3, a7
                  divw         t5, a6, a7
                  srliw        t0, zero, 24
                  sllw         s5, s6, gp
                  sraiw        a4, s4, 3
                  addiw        t6, s0, -672
                  divw         a7, t1, t4
                  remw         s2, a0, s11
                  addiw        t3, a3, -418
                  addiw        s1, a5, 1879
                  addw         gp, s6, a1
                  sllw         s7, s9, sp
                  divuw        t4, a2, s9
                  sraw         zero, s6, a3
                  remuw        t6, s9, sp
                  remw         a0, s9, s4
                  remw         zero, s1, s7
                  addw         sp, a3, s3
                  divuw        a0, t2, a6
                  remw         s1, s1, a4
                  addw         s7, t2, t2
                  mulw         a3, s9, s4
                  divuw        s6, a1, t1
                  addw         a4, a7, s4
                  addiw        a5, s10, -2004
                  remuw        s9, gp, a1
                  srliw        zero, a5, 3
                  remuw        a0, s4, a2
                  addw         t6, t2, s9
                  addw         s5, s11, tp
                  slliw        s1, a5, 4
                  slliw        a3, s4, 3
                  sllw         a4, s2, s6
                  remw         a3, s6, s8
                  divw         s2, s2, t1
                  divuw        a4, t1, t6
                  addw         t1, s7, sp
                  divw         t2, s9, sp
                  remuw        s6, a4, a7
                  srliw        t0, tp, 5
                  slliw        s6, ra, 22
                  mulw         s3, a2, s5
                  sraw         t2, s7, a1
                  remuw        zero, s6, a7
                  sllw         t5, s1, sp
                  slliw        s5, s10, 3
                  subw         ra, s10, t5
                  mulw         t5, a4, s4
                  remuw        s3, gp, gp
                  sraiw        a6, ra, 31
                  srlw         a3, a3, a3
                  mulw         s6, t5, sp
                  divw         s2, a3, a0
                  subw         t5, tp, t1
                  addw         s4, s2, s11
                  srliw        s6, s5, 30
                  sllw         t5, tp, t4
                  remuw        s6, a2, s3
                  addiw        t6, sp, 565
                  divuw        a0, sp, s11
                  sllw         a3, a1, s3
                  srlw         s1, s9, s7
                  addw         s5, t5, s1
                  subw         t1, s2, t4
                  divw         gp, a1, a5
                  addw         s0, ra, zero
                  sraw         s7, a7, s1
                  sraw         s1, a7, s7
                  mulw         a7, a0, t2
                  slliw        s0, a2, 19
                  sllw         s5, s8, sp
                  srlw         s6, zero, s11
                  remw         s9, s1, s1
                  srlw         s0, a2, s5
                  addw         t3, t4, t0
                  srlw         s9, t4, tp
                  remw         a4, t0, s3
                  sraw         t6, s4, t6
                  sraw         t0, s6, a4
                  subw         a3, s2, t6
                  srlw         ra, a4, sp
                  sraiw        t0, a2, 21
                  addw         t0, s2, t2
                  divw         s7, s3, t3
                  sraiw        t4, a7, 24
                  divw         s1, s10, a0
                  sraiw        t3, s11, 11
                  addw         s0, s9, s1
                  divw         gp, s1, s11
                  sraiw        a4, s9, 30
                  sraw         t1, a7, gp
                  sraw         a3, a5, t4
                  sraiw        gp, s1, 13
                  subw         s5, s10, t5
                  srliw        s4, s1, 16
                  slliw        t3, s10, 16
                  sraw         a7, a2, t3
                  divw         a4, gp, t6
                  divw         a1, a7, s3
                  sllw         a0, ra, a5
                  mulw         a7, tp, a2
                  remw         t5, s7, s6
                  divw         a7, s10, t3
                  remw         a1, s9, a1
                  divw         t3, t6, t6
                  addiw        s4, s0, 442
                  addw         s4, a3, s3
                  sllw         s2, a7, a0
                  divuw        s3, s0, ra
                  sraiw        s0, s5, 25
                  addiw        ra, s7, 1505
                  sraw         t1, s6, s6
                  la           t2, amo_0+32 #start riscv_lr_sc_instr_stream_0
                  slliw        s6, s0, 21
                  remuw        t3, s6, gp
                  divw         s2, t3, s11
                  remuw        sp, a2, a3
                  addw         s0, t1, t0
                  subw         ra, a1, s9
                  divuw        a6, a3, t0
                  lr.d          s4, (t2)
                  addiw        a3, a6, 1703
                  sc.d          s3, sp, (t2) #end riscv_lr_sc_instr_stream_0
                  sraw         s5, s2, t3
                  remuw        s2, a0, gp
                  remw         sp, sp, a1
                  divw         a3, a5, t2
                  mulw         s1, s4, a0
                  divw         sp, s8, s6
                  subw         t4, t2, t4
                  addiw        a7, s10, -1827
                  srliw        ra, a0, 24
                  divw         s9, s6, s7
                  divuw        s11, t0, t5
                  subw         s9, a0, s8
                  mulw         t3, s1, a2
                  sraw         t2, s9, s10
                  remw         sp, s0, a5
                  srliw        t3, a0, 12
                  srliw        a2, s2, 5
                  sllw         a1, zero, s8
                  slliw        s6, s7, 27
                  divuw        s1, s7, s8
                  sllw         s4, tp, t5
                  sllw         t2, s7, t5
                  addw         a2, a7, t6
                  addiw        s11, gp, -1812
                  divuw        s9, a3, t6
                  remw         a0, s6, s4
                  mulw         t5, a7, t4
                  slliw        s4, s10, 26
                  srliw        s5, s6, 12
                  remuw        s4, t1, sp
                  divw         a4, t5, s6
                  slliw        t5, a7, 3
                  srliw        t6, s0, 3
                  srliw        a3, a7, 30
                  sraiw        t4, a3, 20
                  addiw        s7, zero, 308
                  addw         s2, ra, a5
                  slliw        t2, s0, 1
                  addiw        a6, s3, -716
                  remw         ra, s5, s5
                  remuw        ra, a1, s11
                  remuw        t6, a5, zero
                  sraw         t4, a0, sp
                  divuw        a1, zero, s9
                  sllw         t3, t1, t2
                  addw         s0, t2, a0
                  remw         s2, a2, s9
                  divuw        t4, s6, a7
                  sraw         a5, t5, s6
                  divuw        a6, s5, s8
                  sraw         a4, gp, s11
                  sraiw        t5, sp, 5
                  remw         s0, s4, t0
                  sraiw        zero, t0, 3
                  srliw        a5, s2, 1
                  slliw        t3, a1, 12
                  srlw         t0, s8, s8
                  remuw        a2, s2, s11
                  sraiw        t3, t2, 7
                  srliw        s11, a1, 3
                  srlw         s6, s8, s8
                  sraiw        t6, sp, 22
                  divuw        ra, s8, ra
                  remuw        t2, a5, a6
                  divw         s0, a6, a1
                  addw         a4, t3, s3
                  sllw         t4, sp, s6
                  divw         t0, s11, ra
                  srliw        a5, a2, 28
                  addiw        s5, s11, 347
                  addw         t3, a0, gp
                  remuw        a3, t4, s11
                  remw         a3, a0, s4
                  slliw        t3, s6, 16
                  slliw        t4, a6, 16
                  divuw        s6, s0, s2
                  remuw        a5, tp, t5
                  remw         t1, a6, s0
                  divw         t2, s6, a6
                  addiw        t2, gp, -68
                  mulw         sp, s2, s9
                  divw         a0, t2, a1
                  subw         zero, a4, t6
                  subw         sp, a3, a6
                  remuw        t2, a2, s9
                  addw         s2, s1, s6
                  addw         s0, s5, tp
                  divw         ra, s6, s6
                  divw         a5, t3, tp
                  sraiw        t3, a4, 20
                  mulw         s3, a5, a5
                  remuw        gp, zero, s2
                  divw         a1, a0, s5
                  sraw         zero, a4, t0
                  remw         zero, t4, t6
                  sraiw        s2, s10, 12
                  slliw        sp, a4, 24
                  divw         a0, s11, gp
                  remw         t1, s2, a0
                  slliw        t2, gp, 14
                  srlw         s7, s8, s7
                  slliw        a4, t5, 29
                  sraiw        t4, t4, 25
                  remuw        a3, a7, s6
                  remuw        s6, s7, t6
                  subw         t5, t6, a1
                  srlw         t3, s1, ra
                  slliw        gp, ra, 11
                  slliw        a1, s11, 25
                  divuw        s5, s10, s4
                  mulw         s6, gp, s8
                  slliw        t4, s6, 27
                  divw         t1, s5, t5
                  subw         s7, a1, s11
                  slliw        a7, a6, 2
                  divuw        a5, s5, s7
                  remw         a7, s1, t1
                  slliw        s5, s7, 5
                  divw         s5, gp, a0
                  sraiw        s11, a6, 29
                  addiw        sp, sp, -1418
                  sllw         t5, a1, sp
                  sraiw        gp, s11, 5
                  divuw        gp, t6, a0
                  divuw        s11, a3, t4
                  srlw         a5, s2, gp
                  addw         s3, t6, t5
                  remw         a6, gp, s3
                  subw         a7, gp, s9
                  srlw         t0, a5, a7
                  sraiw        a5, t2, 14
                  addiw        a0, s10, -204
                  addw         a3, s8, a2
                  remuw        s9, s3, t5
                  sraiw        a5, a6, 9
                  divw         a1, s5, tp
                  srliw        s7, a7, 20
                  divw         a0, a4, t0
                  subw         a7, s11, ra
                  slliw        s6, t1, 4
                  remuw        a7, s4, t3
                  sllw         t5, a6, t4
                  remw         t3, t3, a0
                  subw         a5, a0, a4
                  divuw        t1, gp, s9
                  addw         a0, ra, a7
                  addiw        a3, tp, -659
                  srlw         t6, s3, s10
                  srlw         gp, s0, a4
                  srliw        sp, a1, 8
                  sraiw        s0, zero, 10
                  srlw         gp, a6, s2
                  sllw         s9, tp, t1
                  sraw         s11, s0, zero
                  remw         t2, t5, t4
                  addw         s9, a6, a2
                  addw         ra, s7, t6
                  srlw         a2, s6, s1
                  sraw         gp, a3, s10
                  srliw        s4, a3, 31
                  divw         a2, t5, a3
                  remw         t6, s2, a3
                  srlw         t6, s7, t5
                  sraw         a5, tp, gp
                  srlw         a5, s9, zero
                  addw         s7, t3, tp
                  srlw         s11, zero, s1
                  divuw        t5, t2, a0
                  divuw        s9, zero, s1
                  divuw        s2, s7, gp
                  sllw         t0, a0, t3
                  sraiw        s5, a6, 7
                  slliw        s3, s6, 22
                  sraw         a5, t0, t1
                  divuw        t0, s6, t2
                  addw         t0, s6, s11
                  srliw        s4, s10, 9
                  mulw         sp, a6, ra
                  mulw         gp, s5, a4
                  divw         t4, a0, t3
                  remuw        t3, a7, zero
                  slliw        a0, t1, 16
                  addiw        a7, a7, -1173
                  divw         s11, a7, s1
                  srliw        zero, s2, 15
                  srliw        s9, a2, 9
                  divuw        t6, a1, zero
                  srliw        s11, t0, 26
                  divuw        sp, a5, a7
                  addiw        s4, s10, 195
                  addiw        s1, a6, -902
                  addiw        a1, s7, -819
                  sllw         t5, s7, s7
                  sllw         zero, s3, t6
                  sraiw        s4, s2, 29
                  remuw        a4, s7, sp
                  slliw        s3, a3, 7
                  remw         s2, t0, s1
                  divw         a4, t1, t4
                  sraw         sp, t2, t2
                  mulw         t1, zero, s2
                  sraw         t0, s2, s0
                  addiw        s6, a2, 781
                  slliw        a7, s7, 2
                  subw         a7, s1, s0
                  remuw        t2, ra, s4
                  subw         a3, s5, s4
                  addiw        s3, s1, -658
                  divuw        s5, tp, ra
                  addw         t4, ra, t4
                  srlw         t5, s6, t1
                  mulw         t1, a2, s8
                  srliw        a3, a7, 26
                  addiw        a2, t1, 1638
                  remuw        t5, a0, ra
                  remw         s7, a5, t3
                  remw         s0, s4, a6
                  divuw        a0, a1, ra
                  la x26, test_done
                  jalr x0, x26, 0
test_done:        
                  li gp, 1
                  ecall
sub_4:            sllw         a5, s4, t5
                  subw         a5, s4, t6
                  amoand.d.rl   tp, s5, (t2)
                  sraiw        a5, sp, 26
                  divuw        s4, s1, s7
                  subw         s1, gp, s0
sub_4_stack_p:    addi         s8, s8, -120
                  sd           gp, 8(s8)
                  divw         a4, tp, sp
                  la           a7, amo_0+24 #start riscv_lr_sc_instr_stream_0
                  sraw         a5, s2, s6
                  lr.d.rl       a2, (a7)
                  sraiw        s2, s3, 16
                  subw         a0, t5, s7
                  addiw        t5, t1, -113
                  sraiw        t4, s10, 30
                  divw         t3, tp, s1
                  sraw         t6, zero, a1
                  remuw        sp, s4, s9
                  divuw        t0, s5, a0
                  sraw         a4, a1, a3
                  sraiw        s9, a4, 20
                  slliw        t1, s10, 28
                  sraw         s6, s2, a5
                  sc.d          s4, zero, (a7) #end riscv_lr_sc_instr_stream_0
                  la           s0, region_1+1709 #start riscv_load_store_hazard_instr_stream_0
                  sb           t3, -1395(s0)
                  sraiw        s2, ra, 0
                  sb           t6, -715(s0)
                  lh           a3, 45(s0)
                  lb           t4, 45(s0)
                  addiw        a7, s6, -8
                  sraw         t3, s3, t2
                  lhu          s3, -1195(s0)
                  lbu          t1, -1183(s0)
                  sh           t5, -1183(s0)
                  lh           s1, -921(s0)
                  lb           t3, -1056(s0)
                  mulw         sp, t1, s11
                  lbu          s11, 216(s0) #end riscv_load_store_hazard_instr_stream_0
sub_4_2:          jal          gp, 16f
0:                jal          ra, 5f
1:                jal          ra, 8f
2:                jal          ra, 13f
3:                jal          t1, 9f
4:                jal          ra, 18f
5:                jal          sp, 11f
6:                jal          ra, 2b
7:                jal          s0, 15f
8:                jal          ra, 10f
9:                jal          t1, 17f
10:               jal          sp, 4b
11:               jal          ra, 19f
12:               jal          ra, 1b
13:               jal          ra, 20f
14:               jal          a0, 6b
15:               jal          ra, 12b
16:               jal          ra, 3b
17:               jal          t1, 7b
18:               jal          t1, 0b
19:               jal          ra, 14b
20:               addw         a7, s4, s0
                  la           s7, amo_0+48 #start riscv_amo_instr_stream_0
                  la           sp, amo_0+16
                  la           s5, amo_0+24
                  la           a3, amo_0+40
                  amomaxu.d.aq  a2, s11, (a3)
                  amoswap.d.aq  a4, s8, (s7)
                  amoor.d.aq    s4, t5, (s7)
                  amomin.d.rl   t6, s10, (s7)
                  amoswap.d.aq  t1, s0, (sp)
                  amoand.d      t1, s11, (sp) #end riscv_amo_instr_stream_0
                  addi         t4, zero, 8 #init loop 0 counter
                  addi         s4, zero, 19 #init loop 0 limit
sub_4_5_0_t:      addw         t2, a5, s8
                  addi         t4, t4, 7 #update loop 0 counter
                  blt          t4, s4, sub_4_5_0_t #branch for loop 0
                  srlw         t0, s9, s10
                  la           a5, region_1+1836 #start riscv_load_store_rand_instr_stream_0
                  srlw         t4, t1, s0
                  remw         t4, s8, a4
                  sllw         t0, s10, zero
                  sraiw        s9, s10, 19
                  sllw         a7, t5, t4
                  mulw         sp, s9, a1
                  mulw         t1, t6, a1
                  lb           s3, 155(a5)
                  lb           a4, -209(a5)
                  lbu          t1, -171(a5)
                  lb           t0, -49(a5)
                  lhu          s11, -48(a5)
                  lb           t0, 61(a5)
                  slliw        t1, a5, 9
                  sraiw        t6, s4, 3
                  divuw        a0, tp, s5
                  lb           a3, 10(a5)
                  lbu          s3, 82(a5)
                  lbu          t2, -162(a5)
                  lb           t4, -199(a5)
                  lb           s5, -119(a5)
                  lb           ra, -107(a5)
                  remuw        t3, s6, a3
                  lbu          s5, -245(a5)
                  subw         a6, a7, s4
                  lbu          s0, 115(a5)
                  lbu          t3, -222(a5)
                  sb           a3, -223(a5)
                  sb           a1, -234(a5)
                  sraiw        gp, a6, 25
                  srlw         zero, t5, t5
                  sraiw        a0, a5, 21
                  sraw         a0, t6, s10
                  lbu          a3, 21(a5)
                  lb           ra, -55(a5)
                  srlw         t6, s1, a6
                  lb           s9, 83(a5)
                  lbu          gp, -165(a5)
                  lw           a3, 148(a5)
                  sraw         s6, s0, t2
                  lb           t0, 117(a5)
                  sb           s4, 0(a5)
                  sb           t6, -145(a5)
                  srlw         s0, zero, sp
                  addw         a2, s8, s1
                  sraw         s2, s4, s10
                  srliw        s7, s9, 18
                  lw           t1, -172(a5)
                  sw           t5, -140(a5)
                  sb           a4, 122(a5) #end riscv_load_store_rand_instr_stream_0
                  la           s7, region_0+991 #start load_store_instr_stream_0
                  lbu          s5, -64(s7)
                  lbu          t0, 3(s7)
                  la           s3, region_1+1997 #start load_store_instr_stream_1
                  lhu          s6, 45(s7)
                  lb           a2, -47(s3)
                  lh           s5, 19(s7)
                  lb           s4, -24(s3)
                  sh           t3, -37(s3)
                  sb           a6, 14(s7)
                  lbu          a6, 37(s7)
                  sb           s3, 25(s7)
                  lbu          ra, -64(s7)
                  sb           s10, -40(s3)
                  lh           t6, -31(s3) #end load_store_instr_stream_1
                  lb           a2, 18(s7)
                  sb           s5, 12(s7) #end load_store_instr_stream_0
                  la           a6, region_1+1987 #start load_store_instr_stream_4
                  la           t6, region_1+503 #start load_store_instr_stream_1
                  la           s7, region_1+799 #start load_store_instr_stream_2
                  la           a0, region_1+1191 #start load_store_instr_stream_0
                  la           s1, region_1+1232 #start load_store_instr_stream_3
                  lh           s9, 11(t6)
                  sh           a4, -5(t6)
                  sh           t5, -615(a6)
                  lbu          t2, -1648(a6)
                  sb           tp, 53(s1)
                  sb           a2, 24(a0)
                  lbu          s6, -1228(a6)
                  lhu          gp, -1109(a6)
                  lh           zero, 27(t6)
                  lbu          a1, 51(s1)
                  sb           s4, 145(s7)
                  lb           t3, -16(a0)
                  lbu          a4, 29(s1)
                  sb           zero, -56(a0)
                  sw           t1, -7(a6)
                  sb           zero, -11(s1)
                  sb           a6, -50(s7)
                  lhu          t0, 61(s7)
                  sb           s9, 57(a0)
                  lbu          s4, -28(t6)
                  lbu          a2, -31(s7)
                  sh           s3, -18(s1)
                  lbu          sp, -174(s7)
                  sh           a6, -1945(a6)
                  lbu          a2, 38(a0)
                  lw           sp, -587(a6)
                  lb           s2, 215(s7)
                  sb           zero, -36(t6)
                  lb           s6, 33(t6)
                  lh           a2, -43(t6)
                  sb           t0, -94(a6)
                  lbu          s11, -4(s1)
                  lb           s11, 27(s7) #end load_store_instr_stream_2
                  lbu          s2, -61(t6)
                  lbu          s0, -34(a0)
                  lbu          a7, 54(t6) #end load_store_instr_stream_1
                  sh           s8, -1349(a6)
                  lbu          t2, -43(s1)
                  sh           t6, -8(s1) #end load_store_instr_stream_3
                  lb           ra, -100(a6) #end load_store_instr_stream_4
                  sb           a3, -4(a0) #end load_store_instr_stream_0
                  srliw        t5, a5, 10
                  srliw        s3, s11, 23
                  slliw        a4, s5, 19
                  mulw         a0, s8, ra
                  subw         a0, s6, s5
                  sraw         zero, t1, s10
                  sraiw        a4, s10, 7
                  addw         a0, s7, a1
                  divw         a4, a4, t1
                  addw         ra, s7, tp
                  addw         s4, s2, s10
                  sllw         a4, a5, a3
                  srliw        a6, s7, 5
                  sraiw        ra, s2, 21
                  subw         s9, s7, s1
                  subw         a4, a0, s4
                  mulw         a7, t3, a1
                  sraw         gp, sp, s6
                  subw         t0, zero, sp
                  srliw        s11, ra, 5
                  divw         a2, s0, s7
                  remuw        s9, s9, s11
                  srliw        s1, a4, 19
                  srlw         s5, s6, a2
                  subw         t2, s10, a6
                  addiw        s3, a3, -1052
                  remw         a6, t0, s6
                  srlw         t6, a4, s6
                  sraw         s1, t2, a4
                  slliw        s1, a3, 31
                  addiw        s5, gp, 649
                  addw         zero, s2, t5
                  sllw         a4, s6, s10
                  srlw         s9, t3, a4
                  remw         t1, t4, s10
                  slliw        s9, tp, 31
                  srliw        s3, s3, 8
                  sllw         sp, a1, t0
                  addw         sp, a5, t0
                  divw         t3, a6, t4
                  divw         t1, s8, a4
                  remw         ra, a6, s5
                  remuw        t1, s10, t6
                  sraiw        ra, s7, 5
                  sllw         gp, s5, ra
                  remw         a6, a6, s3
                  remuw        a5, s10, t5
                  slliw        ra, s5, 13
                  remuw        t4, t0, a6
                  sraw         t6, ra, s8
                  sraiw        t4, a3, 4
                  addiw        t3, s4, -645
                  la           sp, region_0+1301 #start riscv_hazard_instr_stream_0
                  sllw         a1, a1, s1
                  sb           t5, 31(sp)
                  lhu          gp, 61(sp)
                  lbu          t5, -26(sp)
                  lb           s3, 56(sp)
                  remw         t5, a1, t5
                  subw         gp, s3, t5
                  lhu          s0, 5(sp)
                  lb           a1, -6(sp)
                  remuw        a1, s0, s1
                  sb           gp, 20(sp)
                  sraw         s1, a1, gp
                  lhu          s0, -31(sp)
                  lb           gp, 5(sp)
                  remuw        s3, t5, a1
                  lhu          s0, -15(sp)
                  sllw         a1, a1, s3
                  srliw        gp, gp, 18
                  sraw         gp, gp, t5
                  sraiw        t5, s3, 17
                  srliw        s0, s3, 28
                  addiw        s1, s0, -675
                  sb           a1, -22(sp)
                  lbu          t5, 16(sp)
                  addiw        s1, a1, -931
                  sb           s0, -27(sp)
                  lbu          s0, -15(sp)
                  sb           s1, -1(sp)
                  lb           s1, 14(sp)
                  lhu          s0, 43(sp)
                  lhu          s1, 47(sp)
                  ld           t5, -53(sp)
                  lbu          t5, -32(sp)
                  sraiw        a1, t5, 22
                  lb           s3, 34(sp)
                  mulw         gp, a1, s1
                  subw         a1, a1, gp
                  lb           gp, 12(sp)
                  sraw         gp, gp, a1
                  divuw        a1, a1, a1
                  lbu          s1, 49(sp)
                  lhu          s0, -25(sp)
                  remw         s1, a1, gp
                  lb           s3, 4(sp)
                  addiw        gp, s3, -530
                  lw           s3, 59(sp)
                  lwu          a1, 35(sp)
                  slliw        gp, s1, 26
                  sh           a1, -47(sp) #end riscv_hazard_instr_stream_0
                  addw         s1, s6, s7
                  slliw        s9, a3, 2
                  slliw        gp, s3, 8
                  srliw        a6, a6, 8
                  mulw         zero, s6, s2
                  addiw        a3, a4, -901
                  remw         gp, t2, s8
                  sraiw        s6, a7, 28
                  divuw        s1, zero, a3
                  remuw        a4, gp, a7
                  addw         a5, s0, a2
                  divuw        a6, t1, a5
                  subw         s3, s5, a1
                  divuw        s3, ra, a2
                  addiw        s4, t2, -1835
                  srlw         s1, s0, a3
                  divuw        s3, s9, zero
                  remw         a7, s11, a4
                  addw         a4, t2, tp
                  mulw         t0, t1, s8
                  sraw         s5, t4, t4
                  sraw         a5, s5, s3
                  addiw        a3, s7, -831
                  sraw         s11, s5, t1
                  srliw        a1, a2, 27
                  srlw         s3, t4, a1
                  srliw        ra, s9, 30
                  addw         zero, s9, a3
                  slliw        a3, a5, 19
                  sraiw        a0, s8, 9
                  divw         gp, s0, t4
                  subw         a6, zero, s7
                  divuw        s0, s1, s9
                  divuw        t3, s1, s3
                  remw         a6, s2, tp
                  addw         a6, s10, s5
                  slliw        a7, a7, 3
                  subw         a1, s2, t1
                  divw         t5, s3, t2
                  srliw        a4, s6, 27
                  sllw         s4, a7, a5
                  remuw        t4, gp, a5
                  divuw        s0, s10, a2
                  srlw         a5, s2, a4
                  remw         a5, t6, sp
                  sllw         t2, sp, s1
                  addw         t3, s9, s4
                  divw         s2, s9, a2
                  srliw        t6, a6, 18
                  addw         t2, a3, s5
                  addw         s11, s8, s0
                  srliw        a5, a3, 24
                  srliw        s0, a2, 11
                  slliw        a5, t1, 20
                  srlw         zero, s7, t5
                  remuw        sp, s2, t5
                  slliw        t6, a0, 4
                  srliw        a6, t5, 17
                  addw         t6, s0, t1
                  subw         a7, ra, a3
                  addiw        t6, a6, -1876
                  slliw        s4, a2, 24
                  sraiw        gp, a4, 14
                  remw         a4, s8, a0
                  srlw         a5, s10, s2
                  remuw        s7, s3, a3
                  sllw         s0, a1, gp
                  remw         t1, t2, a4
                  remuw        s0, s11, s9
                  sllw         s6, tp, a0
                  sllw         t2, a6, s4
                  sraiw        s1, s11, 25
                  addiw        t1, s3, -88
                  subw         t4, s8, a3
                  addiw        a0, t3, 1565
                  sllw         t2, zero, s7
                  remuw        sp, s11, t1
                  remw         zero, s8, s5
                  mulw         a6, s7, s3
                  sllw         s4, t1, ra
                  sraw         t6, t3, s10
                  addiw        t0, s10, 995
                  subw         s0, a2, t6
                  divuw        a1, a0, sp
                  sraw         s4, t3, gp
                  addiw        gp, t3, 793
                  divw         s9, s2, a7
                  subw         a4, s7, s5
                  srliw        t5, s2, 14
                  divw         t5, ra, s8
                  srlw         s4, t5, a7
                  addw         t3, ra, t6
                  srliw        ra, s10, 23
                  addiw        zero, s3, 263
                  srliw        a1, s0, 24
                  srliw        t3, s8, 17
                  mulw         s7, a3, t4
                  srlw         t0, s6, a1
                  addiw        zero, sp, -166
                  srlw         t2, a7, tp
                  sraiw        a1, s6, 26
                  subw         s0, s8, s2
                  remuw        s2, a1, s0
                  subw         t0, a5, a7
                  addiw        gp, ra, 320
                  sraiw        zero, s8, 31
                  divuw        a0, a1, gp
                  divw         s3, s7, a5
                  srliw        ra, a7, 20
                  srlw         a3, s1, s9
                  subw         t4, s7, t6
                  sraiw        a2, s0, 31
                  addiw        a0, a7, 1957
                  addiw        zero, s10, -1595
                  subw         s3, s11, s4
                  sraw         s6, s4, s6
                  divw         a3, tp, zero
                  sllw         zero, a4, t2
                  addiw        t2, s4, 635
                  sraw         sp, s5, t6
                  sllw         s0, a5, t5
                  remw         s4, t1, t5
                  remw         s4, s9, s9
                  addw         a0, s8, s9
                  remw         a7, a1, t2
                  addw         s11, t5, sp
                  sraiw        t1, s6, 24
                  sraw         ra, s11, a5
                  srliw        t0, t2, 12
                  subw         a4, a4, a3
                  srlw         t3, a0, a2
                  sraw         t4, s4, t3
                  sllw         a3, a4, s2
                  remw         s6, a5, s4
                  remuw        s0, ra, s4
                  remuw        t6, s10, t1
                  srlw         a6, s5, zero
                  srliw        s3, s8, 25
                  srlw         t4, ra, t5
                  divuw        gp, t4, t4
                  addiw        a4, a2, -504
                  addiw        a0, t2, 760
                  addw         s3, a4, t4
                  divuw        t1, a6, s9
                  remw         s11, t0, tp
                  sraw         ra, t5, tp
                  divw         a4, t3, a0
                  mulw         s6, s9, ra
                  sllw         s6, a5, t4
                  remw         a4, t1, a4
                  slliw        t0, s3, 2
                  sraw         a2, t4, s4
                  sraiw        s3, zero, 26
                  remw         s4, s5, s2
                  sraiw        s3, t1, 31
                  remw         s6, a7, tp
                  slliw        t1, ra, 6
                  remw         s0, a7, s2
                  sraiw        zero, a4, 7
                  addiw        t3, gp, 552
                  sllw         a2, s6, t4
                  remuw        s0, sp, a1
                  remuw        t5, a0, s3
                  sllw         s0, ra, tp
                  remuw        t5, t2, a0
                  sllw         a0, s0, t3
                  mulw         t1, s3, s11
                  subw         s1, s2, t5
                  subw         a0, ra, tp
                  addiw        t3, t3, 1081
                  addiw        s6, a3, 282
                  addw         s5, s2, a4
                  divuw        a3, s4, s6
                  addw         t4, s9, s6
                  divuw        t0, a6, ra
                  divw         zero, s7, s11
                  addw         sp, s3, t5
                  srlw         zero, s9, a3
                  subw         t1, gp, s6
                  remuw        a5, sp, s3
                  subw         t2, s2, t1
                  remuw        a5, a0, s0
                  divw         s3, a7, ra
                  srlw         s5, a5, t2
                  remuw        s5, s3, s8
                  divuw        s9, s11, s3
                  slliw        a3, s0, 22
                  sllw         t1, sp, gp
                  remuw        t0, s8, t3
                  sraiw        s1, sp, 30
                  remw         t6, tp, a6
                  remuw        ra, a2, a5
                  remuw        s0, s11, s4
                  mulw         t2, s6, s1
                  sraw         s0, s2, s3
                  srlw         s9, t4, gp
                  addiw        s11, a2, 522
                  divw         t3, a2, s8
                  addiw        s9, t3, 1131
                  divuw        s3, zero, t5
                  divuw        zero, s2, s10
                  slliw        a5, s2, 5
                  divw         s4, t2, t0
                  sllw         t0, s10, a5
                  sllw         a3, t4, s0
                  mulw         a1, a3, a1
                  mulw         s9, s11, s6
                  subw         s3, s11, gp
                  slliw        a0, a2, 28
                  addiw        s1, a2, -274
                  remw         t3, tp, s11
                  subw         t6, t6, t0
                  divuw        s3, t2, t1
                  divuw        a5, t3, t4
                  slliw        ra, s1, 0
                  addw         t6, s8, a2
                  slliw        zero, t0, 18
                  addw         s1, a3, s6
                  srlw         zero, s0, t6
                  divw         t0, a6, gp
                  remuw        s9, s3, s2
                  addw         a5, s7, s8
                  sllw         a4, zero, a1
                  srlw         s3, a3, s10
                  divuw        s6, t2, s3
                  mulw         a6, t3, s1
                  mulw         t1, a5, t6
                  sraiw        t0, s8, 7
                  divuw        t6, a6, s3
                  sraiw        t1, t1, 14
                  addiw        t3, s2, 1829
                  subw         t6, s2, s6
                  sraiw        s4, s10, 15
                  addw         t1, a1, s9
                  srliw        t0, s10, 7
                  srlw         s5, s11, s5
                  slliw        ra, s9, 14
                  subw         s4, s4, s3
                  remuw        a7, a4, s10
                  srliw        t5, a3, 17
                  addiw        t6, a5, -1369
                  divw         s9, s6, s8
                  divw         ra, a6, a1
                  slliw        a4, t5, 28
                  remuw        a5, t1, a4
                  divuw        sp, s10, t3
                  sraw         t0, t3, s5
                  sraw         s6, a3, tp
                  divw         zero, zero, s6
                  slliw        s1, t6, 17
                  addiw        s9, s0, -792
                  remw         a3, a4, s8
                  remw         s6, t6, a3
                  slliw        t1, sp, 2
                  slliw        t4, tp, 30
                  srlw         t6, t5, a3
                  mulw         a2, s7, a4
                  sraw         a1, a6, tp
                  remuw        gp, a2, a6
                  remuw        a7, s5, s8
                  srliw        s11, t6, 28
                  srliw        a5, zero, 0
                  sraiw        s11, s11, 27
                  addiw        t3, a6, -1537
                  mulw         s0, t0, tp
                  srliw        zero, a6, 27
                  srlw         a2, gp, s3
                  remuw        s5, t2, t3
                  mulw         t1, t4, s10
                  sllw         s2, s6, a3
                  mulw         zero, a5, s7
                  divw         s2, tp, s2
                  srliw        zero, s7, 20
                  sllw         ra, s4, a7
                  sraw         s6, a7, zero
                  sllw         a7, t1, s3
                  addiw        a7, a2, -835
                  remw         s11, gp, a1
                  sraw         t2, s4, s5
                  subw         a1, s2, a5
                  addiw        a7, s9, -1354
                  srliw        t3, a7, 14
                  srlw         s7, s2, t1
                  sllw         t5, s9, gp
                  subw         s7, s5, t1
                  divuw        sp, t6, sp
                  subw         a0, s8, s8
                  remuw        s9, t5, t6
                  srlw         t1, t4, gp
                  srlw         a5, tp, a6
                  remuw        sp, s11, sp
                  addiw        ra, t4, -669
                  subw         a4, a1, gp
                  mulw         s6, ra, a4
                  sraiw        t1, t6, 14
                  srliw        ra, a6, 3
                  sraiw        a1, ra, 19
                  addw         s5, a7, a4
                  addiw        ra, s1, 681
                  slliw        a4, s4, 18
                  addw         zero, s9, s5
                  sraiw        sp, sp, 13
                  srliw        s6, tp, 9
                  remw         s4, t5, s0
                  slliw        s2, a1, 3
                  divuw        a2, a6, s1
                  remw         s0, a5, t2
                  remuw        t2, s10, s6
                  remw         t3, s2, a6
                  remuw        s6, s7, s0
                  srliw        s4, t5, 25
                  srlw         t4, s3, a6
                  srlw         a2, s11, s1
                  remuw        s11, a7, a0
                  remuw        a1, a7, t3
                  addw         ra, s11, t1
                  divuw        t5, s11, s11
                  addw         s11, t1, s11
                  addiw        ra, t2, -561
                  srlw         gp, ra, t5
                  addw         t1, t3, sp
                  remw         t2, s3, s0
                  divuw        a0, s2, a3
                  sraw         a0, t0, t6
                  addw         a1, t2, t3
                  addw         a1, sp, zero
                  addiw        s1, t1, -1585
                  remuw        t6, a0, t2
                  addiw        t0, a2, 301
                  slliw        t5, t0, 23
                  divuw        s7, t5, a2
                  sraiw        s7, s8, 15
                  subw         sp, a5, a1
                  sraw         t5, ra, t2
                  mulw         s6, t6, s0
                  mulw         a6, s6, s11
                  addiw        a0, t0, -24
                  srlw         t4, s0, s2
                  ld           gp, 8(s8)
                  addi         s8, s8, 120
                  remw         s2, s11, s11
                  divuw        s9, s11, a1
                  remw         zero, s6, s7
                  sraiw        a1, s0, 9
                  subw         t6, a7, s2
                  srlw         t3, s11, s8
640:              addi x2, x3, 0
640:              jalr x2, x2, 0
sub_2:            amomin.d.rl   zero, t0, (s5)
                  sraiw        t4, sp, 9
                  mulw         t3, t1, s5
sub_2_stack_p:    addi         s8, s8, -16
                  sd           gp, 8(s8)
                  remuw        s3, a2, t1
                  subw         a1, ra, t4
                  la           a1, region_1+695 #start riscv_load_store_rand_instr_stream_2
                  sraw         s11, s0, t0
                  lw           a0, 229(a1)
                  sb           s1, -143(a1)
                  lh           a6, -179(a1)
                  lbu          gp, 177(a1)
                  subw         s9, s4, a4
                  sraw         a5, s1, t6
                  sraw         s7, s0, s1
                  lhu          gp, -69(a1)
                  addiw        s7, a5, 1900
                  srlw         a2, t6, a7
                  slliw        a5, a6, 13
                  addw         a7, t6, a2
                  lhu          s0, -163(a1)
                  divuw        s11, s11, t2
                  divuw        ra, a7, s2
                  sb           a3, 193(a1)
                  lh           s2, -131(a1)
                  divuw        sp, t4, t4
                  lb           a4, 116(a1)
                  remuw        s2, s10, a4
                  srliw        s1, ra, 15
                  mulw         sp, tp, s0
                  subw         a0, tp, t0
                  lw           ra, 177(a1)
                  lbu          t5, -96(a1)
                  addw         a6, gp, s3
                  mulw         a0, s7, t0
                  lbu          a0, -97(a1)
                  lb           s3, 245(a1)
                  divw         s7, s7, s0
                  divw         t5, gp, a0
                  sllw         sp, a3, s5
                  subw         t5, s8, ra
                  srliw        t0, gp, 19
                  lb           gp, -98(a1)
                  sllw         s11, a1, a6
                  lhu          s11, -193(a1) #end riscv_load_store_rand_instr_stream_2
                  la           t6, amo_0+40 #start riscv_lr_sc_instr_stream_1
                  lr.d          s7, (t6)
                  subw         t5, s6, s6
                  sraiw        a5, t1, 12
                  addiw        t5, s2, 1542
                  sc.d.rl       a2, a0, (t6) #end riscv_lr_sc_instr_stream_1
                  la           a5, region_1+25 #start load_store_instr_stream_0
                  la           a3, region_0+1404 #start load_store_instr_stream_1
                  sb           a2, 7(a5)
                  sb           zero, 45(a3)
                  lbu          s9, 2(a5)
                  lbu          s9, -3(a5)
                  lbu          s7, -5(a3)
                  lb           a1, -14(a5)
                  sb           s9, 1(a3)
                  lbu          a1, -16(a5)
                  sb           t6, -4(a5)
                  sb           s10, -38(a3)
                  lb           a0, 40(a3)
                  lb           t0, 0(a5)
                  lb           s9, 42(a3) #end load_store_instr_stream_1
                  ld           a0, -1(a5) #end load_store_instr_stream_0
                  la           s7, region_0+1983 #start riscv_load_store_rand_instr_stream_4
                  subw         t0, s7, tp
                  remw         t1, sp, s11
                  lhu          a4, -635(s7)
                  lb           a4, -1086(s7)
                  sllw         s3, t6, s1
                  sraw         a6, a1, s6
                  sraiw        t5, zero, 21
                  remw         t2, ra, t3
                  sb           s10, -1393(s7)
                  divuw        a6, s1, s2
                  sraiw        s2, s1, 15
                  slliw        a6, s9, 31
                  sllw         t3, a7, s4
                  sllw         t3, t5, gp
                  lbu          a0, -1491(s7)
                  addiw        a5, a7, 1294
                  lbu          a7, -92(s7)
                  divw         t1, t6, t4
                  remw         t5, s9, t5
                  addiw        a6, gp, 761
                  lb           a7, -1598(s7)
                  divuw        gp, s5, a1
                  lh           gp, -635(s7)
                  sraiw        gp, ra, 14
                  slliw        a3, t6, 17
                  divuw        a0, s1, s7
                  addw         s11, s2, t0
                  remw         s3, s9, ra
                  subw         a2, a4, t5
                  lb           s9, -1540(s7)
                  lhu          t5, -1979(s7)
                  sb           a7, -608(s7) #end riscv_load_store_rand_instr_stream_4
                  la           s0, amo_0+32 #start riscv_lr_sc_instr_stream_5
                  remw         gp, s6, sp
                  divuw        a6, sp, s5
                  remuw        s3, s3, t5
                  sraiw        s1, s5, 24
                  remw         s3, a3, t5
                  addiw        s9, s10, -1021
                  lr.d.rl       s1, (s0)
                  sllw         s4, s1, a3
                  sc.d          s11, zero, (s0) #end riscv_lr_sc_instr_stream_5
                  la           a3, region_1+888 #start load_store_instr_stream_0
                  la           s2, region_1+1667 #start load_store_instr_stream_1
                  lb           t5, -52(s2)
                  sh           ra, 44(a3)
                  lhu          t5, 20(a3)
                  sh           s4, -14(a3)
                  lb           a2, 60(s2)
                  lb           a0, 20(s2)
                  sb           a7, -1(a3)
                  lhu          a1, -62(a3)
                  sb           t4, -64(s2)
                  lb           s5, -64(s2)
                  sb           ra, 33(a3)
                  lb           t6, -10(s2)
                  lbu          t3, 57(s2) #end load_store_instr_stream_1
                  lh           a2, 48(a3)
                  sb           a7, 23(a3)
                  lbu          t4, 54(a3)
                  sb           ra, 11(a3) #end load_store_instr_stream_0
                  la           a4, region_1+827 #start load_store_instr_stream_0
                  la           t2, region_0+1957 #start load_store_instr_stream_1
                  lh           s6, 47(a4)
                  lb           t0, -2(t2)
                  lh           t3, 17(a4)
                  lbu          s6, -235(t2)
                  sd           s4, -77(t2)
                  lbu          s11, 41(a4)
                  sb           a3, -17(a4)
                  sh           gp, -11(a4)
                  lbu          s0, -252(t2)
                  lb           s4, -48(a4)
                  lh           s1, -253(t2)
                  lbu          s3, -22(t2)
                  lhu          a0, -107(t2)
                  lbu          s2, -72(t2) #end load_store_instr_stream_1
                  lbu          s9, -5(a4) #end load_store_instr_stream_0
                  la           ra, region_0+1061 #start riscv_load_store_rand_instr_stream_1
                  lbu          s6, 228(ra)
                  lbu          t3, 664(ra)
                  lbu          a4, 728(ra)
                  mulw         t3, tp, a3
                  lbu          a6, 767(ra)
                  sw           s10, 403(ra)
                  divw         s4, s4, s10
                  lh           a7, -211(ra)
                  lh           s4, 517(ra)
                  lbu          t6, 295(ra)
                  subw         s9, s6, zero
                  lwu          t4, -669(ra)
                  sd           t3, -405(ra)
                  mulw         a1, a5, a7
                  sb           s8, -926(ra)
                  lw           s7, 787(ra)
                  lb           t0, 875(ra)
                  lhu          s3, -163(ra)
                  lh           t1, 901(ra)
                  sllw         t5, t6, a1
                  divuw        t6, t6, a3
                  addiw        t5, s9, 1086
                  srlw         a1, a7, a3
                  lw           a0, -77(ra)
                  sb           a3, -172(ra)
                  lbu          s1, 300(ra)
                  srliw        s11, s6, 24
                  lhu          a5, -685(ra)
                  lhu          s5, 301(ra)
                  sb           sp, 314(ra)
                  sb           s2, -366(ra)
                  sllw         s7, s4, t1
                  lb           s4, 654(ra)
                  srlw         s2, ra, s9
                  lbu          s6, 188(ra)
                  lb           a7, -762(ra)
                  sb           a6, -992(ra)
                  subw         s4, a5, t0
                  lbu          sp, 304(ra)
                  lbu          a5, -480(ra)
                  lb           zero, 540(ra)
                  lbu          t6, 579(ra) #end riscv_load_store_rand_instr_stream_1
                  la           ra, region_1+1452 #start riscv_load_store_hazard_instr_stream_1
                  lwu          t1, -4(ra)
                  lwu          s9, -4(ra)
                  sh           t6, -4(ra)
                  lw           a7, -4(ra)
                  addw         a4, s9, t2
                  lbu          s3, -4(ra)
                  lbu          s3, -4(ra)
                  lwu          t5, -4(ra)
                  sb           s5, -5(ra)
                  lb           a0, -5(ra)
                  lb           s6, -5(ra)
                  lb           s11, -5(ra) #end riscv_load_store_hazard_instr_stream_1
sub_2_16:         jal          gp, 15f
0:                jal          t1, 12f
1:                jal          ra, 13f
2:                jal          ra, 5f
3:                jal          ra, 2b
4:                jal          ra, 19f
5:                jal          a1, 8f
6:                jal          ra, 11f
7:                jal          ra, 3b
8:                jal          ra, 9f
9:                jal          ra, 10f
10:               jal          s0, 17f
11:               jal          ra, 4b
12:               jal          ra, 6b
13:               jal          s3, 16f
14:               jal          ra, 18f
15:               jal          t3, 14b
16:               jal          t2, 7b
17:               jal          ra, 0b
18:               jal          t0, 1b
19:               divw         t2, gp, t3
                  la           s7, region_1+1332 #start load_store_instr_stream_2
                  la           t1, region_1+688 #start load_store_instr_stream_0
                  la           s2, region_1+248 #start load_store_instr_stream_1
                  sb           a7, -43(s2)
                  sd           gp, 664(t1)
                  lbu          a4, 719(t1)
                  sb           s1, -154(s7)
                  lb           s4, 59(s7)
                  sb           s1, 27(s2)
                  sb           t4, 732(t1)
                  sb           t6, 275(t1)
                  sw           a6, -184(s7)
                  sh           a3, 30(s2)
                  lhu          a2, -250(t1)
                  lh           s3, -18(s2)
                  lbu          s4, 4(s7)
                  lb           t6, -51(s2)
                  lh           s0, -158(s7)
                  lb           s9, -22(s2)
                  sw           s10, 244(s7)
                  lb           s5, -563(t1)
                  lbu          t4, 86(s7) #end load_store_instr_stream_2
                  sw           t3, -48(s2)
                  lbu          s5, -53(s2)
                  lhu          a1, -22(s2) #end load_store_instr_stream_1
                  lb           a1, 84(t1)
                  sb           s10, 99(t1) #end load_store_instr_stream_0
                  la           t3, amo_0+56 #start riscv_lr_sc_instr_stream_4
                  addw         s11, a1, a1
                  divuw        a6, sp, gp
                  addw         s1, zero, ra
                  lr.d.aq       a2, (t3)
                  remuw        a6, s11, a6
                  remw         s1, a6, a6
                  sraw         t5, tp, s9
                  remuw        t1, a4, a2
                  sraw         s4, tp, t4
                  slliw        a5, s1, 0
                  srliw        t6, t3, 12
                  sc.d.aq       s0, zero, (t3) #end riscv_lr_sc_instr_stream_4
                  la           s5, amo_0+8 #start riscv_amo_instr_stream_5
                  la           t0, amo_0+24
                  la           s6, amo_0+32
                  la           t4, amo_0+16
                  amoand.d.aq   s11, s4, (t4)
                  mulw         a1, a6, sp
                  addiw        gp, s0, -1335
                  amomaxu.d.rl  s11, t5, (t0)
                  amoand.d.rl   t1, s4, (t0)
                  amoadd.d.rl   a7, a4, (s6)
                  amomax.d.aq   zero, s0, (t0)
                  amoswap.d     t2, t4, (s6)
                  amominu.d.aq  s3, s4, (t0)
                  amominu.d     t3, t5, (t0)
                  amomax.d.aq   t5, s10, (s6)
                  amomax.d.rl   s4, ra, (t4) #end riscv_amo_instr_stream_5
                  addi         a4, zero, 4 #init loop 0 counter
                  divw         s9, t3, s6
                  sraiw        a6, s1, 1
                  srlw         a1, s10, t1
                  subw         a3, a2, zero
                  addi         t2, zero, 16 #init loop 0 limit
                  subw         t6, tp, s0
                  remw         s9, a4, t6
                  mulw         s1, s6, s7
                  sllw         a7, t2, gp
                  mulw         t3, s6, t3
                  addw         s6, s8, s7
                  mulw         s5, s7, s9
                  sraiw        s1, t3, 25
                  srlw         s7, t4, gp
sub_2_38_0_t:     mulw         sp, a7, s5
                  sraw         t5, s1, s10
                  srlw         a7, t2, s7
                  slliw        t1, s11, 26
                  sraiw        sp, a3, 12
                  subw         s7, ra, t5
                  addi         a4, a4, 6 #update loop 0 counter
                  subw         s5, s7, t5
                  sraiw        s0, s8, 7
                  divuw        t1, a2, a0
                  remuw        a2, t2, t5
                  beq          a4, t2, sub_2_38_0_t #branch for loop 0
                  addiw        a5, s6, 1798
                  la           a6, region_0+1391 #start riscv_load_store_rand_instr_stream_5
                  addiw        t0, a7, -1817
                  sb           tp, -9(a6)
                  lb           s2, 16(a6)
                  slliw        a7, s0, 11
                  sb           a2, -4(a6)
                  lb           sp, 12(a6)
                  lhu          a1, 7(a6)
                  sllw         s9, sp, a5
                  lhu          t6, -13(a6)
                  remw         s5, t2, gp
                  lhu          t1, -13(a6)
                  ld           zero, -15(a6)
                  addiw        s1, s4, 127
                  addw         s0, t6, s6
                  remuw        t2, s8, zero
                  sraw         gp, a1, s8
                  lb           s9, 11(a6)
                  sb           s6, 0(a6)
                  lwu          a0, 9(a6)
                  addw         t5, s0, s2
                  lbu          a2, 6(a6)
                  srliw        t2, t3, 27
                  lb           a7, -12(a6)
                  mulw         a5, sp, t1
                  subw         t0, sp, ra
                  lb           a7, 0(a6)
                  mulw         t3, s5, s6
                  lbu          t2, -10(a6)
                  lhu          zero, -5(a6)
                  srliw        a3, s4, 2
                  slliw        t4, s4, 23
                  lb           a1, -16(a6) #end riscv_load_store_rand_instr_stream_5
                  la           t5, region_0+463 #start riscv_hazard_instr_stream_6
                  divuw        a0, s7, sp
                  lb           a1, -176(t5)
                  lb           a1, 74(t5)
                  sb           t0, -124(t5)
                  remw         a0, a3, sp
                  sh           a0, -35(t5)
                  addiw        a3, a3, 1901
                  sd           a1, 249(t5)
                  srlw         a0, a3, a0
                  sd           a0, -71(t5)
                  lb           a3, 58(t5)
                  sb           s7, 237(t5)
                  sb           t0, -155(t5)
                  sb           a1, 18(t5)
                  lhu          a0, -181(t5)
                  divw         a3, a3, a0
                  lb           s7, -14(t5)
                  lh           s7, 59(t5)
                  sh           a3, -81(t5)
                  addiw        s7, s7, 1523
                  lb           a1, 108(t5)
                  srliw        a0, sp, 1
                  lbu          sp, 123(t5)
                  sraiw        a1, sp, 13
                  lbu          sp, 130(t5)
                  sraw         t0, a1, t0
                  sraiw        a3, s7, 7
                  lbu          s7, -70(t5)
                  sraiw        a3, a0, 30
                  remw         sp, a1, sp
                  lbu          t0, -231(t5)
                  srliw        s7, a0, 7
                  addw         a3, sp, t0
                  lbu          t0, -101(t5)
                  sb           sp, -166(t5) #end riscv_hazard_instr_stream_6
                  la           s1, region_0+1555 #start load_store_instr_stream_2
                  la           a7, region_0+1823 #start load_store_instr_stream_0
                  sh           tp, -157(s1)
                  la           a3, region_0+1593 #start load_store_instr_stream_3
                  la           gp, region_0+738 #start load_store_instr_stream_1
                  sh           t2, -35(a3)
                  lbu          sp, 10(s1)
                  sb           a4, 250(s1)
                  lbu          t3, -77(s1)
                  lbu          s11, 409(gp)
                  lb           a1, 9(a3)
                  lbu          a1, -8(a7)
                  sh           s9, -127(s1)
                  lb           a6, -166(s1)
                  sb           t3, 11(a3)
                  lbu          s4, 173(gp)
                  lb           t1, 982(gp)
                  lbu          sp, 643(gp)
                  sd           a6, 9(a7)
                  sb           zero, 885(gp)
                  lb           s11, -47(a3)
                  lbu          a4, -52(a3)
                  ld           s5, -41(a3)
                  sh           s10, -97(s1)
                  lhu          s0, 812(gp)
                  lb           a2, 9(a7)
                  lhu          s4, 740(gp)
                  sh           tp, -112(gp)
                  lbu          t2, -226(s1)
                  lb           a0, 10(a7)
                  lbu          s11, -63(a3)
                  lbu          sp, 363(gp) #end load_store_instr_stream_1
                  sb           s9, 40(a3)
                  lb           a1, 152(s1) #end load_store_instr_stream_2
                  sb           s2, 38(a3) #end load_store_instr_stream_3
                  lh           t0, 5(a7) #end load_store_instr_stream_0
                  la           s2, region_1+608 #start riscv_load_store_hazard_instr_stream_0
                  sb           s0, 385(s2)
                  sb           s6, 385(s2)
                  lb           t5, 385(s2)
                  lbu          s9, 385(s2)
                  lb           a4, 978(s2)
                  lb           s7, -93(s2)
                  lbu          a1, -93(s2)
                  lb           s6, -93(s2)
                  subw         a5, t0, a7
                  lb           s1, 891(s2)
                  addw         a2, a5, a6
                  subw         a2, a6, a6
                  lb           gp, -84(s2)
                  lhu          s9, -84(s2)
                  sh           s9, -84(s2)
                  sraw         a1, s7, a5
                  sb           t3, 388(s2)
                  lb           ra, 10(s2)
                  lhu          sp, 10(s2)
                  lbu          a4, 111(s2)
                  divw         s9, t4, s4
                  remw         s1, a5, a3
                  lbu          t1, 111(s2)
                  sb           t2, 111(s2) #end riscv_load_store_hazard_instr_stream_0
                  la           s1, region_1+1678 #start riscv_load_store_rand_instr_stream_7
                  sraw         gp, a4, a6
                  srlw         s5, a1, s1
                  sb           s6, -6(s1)
                  lb           t6, 11(s1)
                  sllw         s6, s7, s6
                  lw           a0, 2(s1)
                  lb           sp, 11(s1)
                  sb           a6, -2(s1)
                  remw         s11, a4, a4
                  addiw        a3, sp, -1460
                  remuw        s0, a6, a4
                  srliw        a5, s9, 18
                  addw         s4, t4, t4
                  srlw         s0, s2, a4
                  lw           s4, 10(s1)
                  sh           s4, 6(s1)
                  sllw         a2, s4, s5
                  remw         s7, a6, a4
                  lbu          s0, 11(s1)
                  divuw        ra, t5, sp
                  sllw         a0, gp, tp
                  lh           a3, -6(s1)
                  divuw        t2, a3, s9
                  subw         s6, t2, s2
                  sw           s9, 14(s1)
                  subw         t2, s4, a7
                  remw         a0, ra, s9
                  lbu          t5, 3(s1)
                  addw         s6, t4, s0
                  divuw        a3, t3, a4
                  addw         sp, t5, t1
                  lh           s2, -16(s1)
                  divuw        t5, a5, s10
                  addiw        a7, a0, -389
                  lh           a6, -8(s1)
                  srlw         a6, s0, a6
                  srlw         t2, s0, s4
                  sraw         t2, s8, s5
                  slliw        a6, a4, 17
                  sraw         s7, s2, s2
                  divw         t3, zero, a1
                  sb           t1, -15(s1) #end riscv_load_store_rand_instr_stream_7
                  la           t3, amo_0+48 #start riscv_amo_instr_stream_4
                  addw         t6, t0, s6
                  amoswap.d.rl  s3, gp, (t3) #end riscv_amo_instr_stream_4
sub_2_17:         jal          gp, 8f
0:                jal          ra, 15f
1:                jal          t1, 5f
2:                jal          s5, 24f
3:                jal          t4, 17f
4:                jal          t1, 7f
5:                jal          ra, 12f
6:                jal          ra, 11f
7:                jal          ra, 22f
8:                jal          s2, 23f
9:                jal          t1, 28f
10:               jal          ra, 0b
11:               jal          ra, 26f
12:               jal          ra, 2b
13:               jal          ra, 1b
14:               jal          ra, 16f
15:               jal          ra, 25f
16:               jal          s3, 21f
17:               jal          s2, 4b
18:               jal          ra, 27f
19:               jal          ra, 3b
20:               jal          gp, 9b
21:               jal          ra, 13b
22:               jal          ra, 20b
23:               jal          t6, 18b
24:               jal          t1, 19b
25:               jal          t0, 14b
26:               jal          ra, 10b
27:               jal          t0, 6b
28:               remw         zero, a2, s3
                  la           s2, amo_0+8 #start riscv_lr_sc_instr_stream_3
                  slliw        ra, t6, 20
                  sllw         sp, t5, ra
                  sllw         sp, ra, s0
                  addw         a1, ra, t2
                  lr.d.aq       sp, (s2)
                  divw         a5, s9, s6
                  subw         s6, s0, t2
                  divuw        a2, s5, s7
                  slliw        a6, gp, 21
                  addiw        s9, t3, -1290
                  sraiw        t6, s6, 22
                  slliw        t3, s10, 7
                  mulw         s0, s2, sp
                  sc.d          s9, s4, (s2) #end riscv_lr_sc_instr_stream_3
                  la           a2, region_0+1239 #start riscv_hazard_instr_stream_5
                  divuw        s0, a0, a0
                  remw         a6, a0, a6
                  lbu          t6, 222(a2)
                  sb           a5, -553(a2)
                  sraiw        t6, t6, 10
                  lw           a5, -411(a2)
                  divuw        a6, s0, a5
                  divuw        t6, t6, s0
                  remuw        t6, s0, a6
                  sb           a6, -184(a2)
                  addiw        a3, a5, 1171
                  lb           a0, 306(a2)
                  srlw         a6, a3, a3
                  slliw        a5, a6, 27
                  addiw        s0, a5, 444
                  srlw         a5, a5, s0
                  sw           a0, 389(a2)
                  lh           a5, -385(a2)
                  sb           a6, -214(a2)
                  mulw         a3, s0, a5
                  divuw        a3, a5, t6
                  lh           a3, -871(a2)
                  sraw         t6, a5, a5
                  slliw        a5, t6, 6
                  remw         s0, t6, a5
                  lb           a0, 638(a2)
                  lbu          a5, -654(a2)
                  sh           t6, 135(a2)
                  lb           s0, -940(a2)
                  lbu          a6, -777(a2) #end riscv_hazard_instr_stream_5
                  la           sp, region_0+597 #start riscv_hazard_instr_stream_2
                  lb           s4, 5(sp)
                  lbu          a1, -44(sp)
                  remw         t4, gp, t4
                  sb           s2, 37(sp)
                  addw         gp, s4, a1
                  sraiw        s4, s1, 14
                  divw         s4, s4, s1
                  sh           s4, 1(sp)
                  addiw        s4, s4, -1193
                  lbu          gp, 12(sp)
                  divuw        gp, s2, gp
                  lh           gp, 29(sp)
                  lbu          s2, 33(sp)
                  divuw        t4, s2, s1
                  sb           s4, 6(sp)
                  lb           gp, -36(sp)
                  srlw         s4, gp, gp
                  divuw        gp, t4, s1
                  lbu          s4, -43(sp)
                  sh           s2, -33(sp)
                  subw         s1, gp, gp
                  lw           gp, -17(sp)
                  lb           gp, 52(sp)
                  divuw        gp, t4, s1
                  sraw         gp, s1, gp
                  remw         t4, s4, a1
                  mulw         s2, s4, s4
                  srlw         gp, s1, s2
                  divw         a1, s1, s4
                  mulw         t4, t4, s4
                  sb           gp, -56(sp)
                  lh           t4, 61(sp)
                  lbu          s1, -64(sp) #end riscv_hazard_instr_stream_2
                  la           t4, region_0+1008 #start riscv_load_store_hazard_instr_stream_5
                  lbu          a5, 2(t4)
                  sb           t5, 2(t4)
                  srliw        s11, zero, 1
                  sb           a1, 2(t4)
                  addw         s5, a4, t0
                  lhu          s6, 2(t4)
                  sb           a6, 3(t4)
                  sb           a3, 3(t4)
                  sraw         a3, s5, s4
                  lb           s4, 3(t4)
                  lb           a1, 3(t4)
                  addw         t6, a5, s2
                  addiw        t2, a4, 1352
                  lb           a1, 3(t4)
                  sb           a1, 3(t4)
                  divw         s0, ra, t3
                  lb           t0, -11(t4)
                  sb           s11, -11(t4) #end riscv_load_store_hazard_instr_stream_5
sub_2_15:         jal          gp, 1f
0:                jal          t1, 14f
1:                jal          ra, 19f
2:                jal          t0, 7f
3:                jal          ra, 0b
4:                jal          a6, 13f
5:                jal          ra, 18f
6:                jal          a2, 5b
7:                jal          ra, 20f
8:                jal          t1, 11f
9:                jal          t1, 15f
10:               jal          ra, 9b
11:               jal          t0, 4b
12:               jal          t1, 6b
13:               jal          ra, 2b
14:               jal          ra, 17f
15:               jal          sp, 16f
16:               jal          ra, 3b
17:               jal          s9, 12b
18:               jal          t0, 8b
19:               jal          t5, 10b
20:               sllw         zero, s11, s8
                  la           t4, region_1+409 #start riscv_hazard_instr_stream_4
                  lb           t3, 5(t4)
                  lb           a6, 16(t4)
                  sraw         s2, a6, s0
                  divuw        s1, s1, s9
                  lhu          t3, -9(t4)
                  sb           s0, 1(t4)
                  srlw         t3, s9, s0
                  lbu          s2, 6(t4)
                  lbu          a6, 4(t4)
                  lb           s1, 0(t4)
                  lb           a6, 12(t4)
                  mulw         s9, s2, s1
                  addw         s1, s2, t3
                  subw         s2, s0, s0
                  slliw        t3, s0, 0
                  subw         a6, t3, a6
                  lbu          a6, -10(t4)
                  srliw        s0, t3, 20
                  lbu          s9, -12(t4)
                  sraiw        s0, t3, 26
                  sb           s2, 11(t4)
                  sb           s1, -10(t4)
                  lhu          a6, -11(t4)
                  lbu          s0, 12(t4)
                  divuw        s1, a6, s0
                  srliw        a6, t3, 5
                  lb           s0, -10(t4)
                  sw           a6, 3(t4)
                  lh           t3, 11(t4)
                  sb           a6, -15(t4)
                  sh           s1, 9(t4)
                  sllw         s9, t3, s9
                  lhu          s9, -11(t4)
                  lb           s0, 12(t4)
                  srliw        s1, s2, 25
                  sh           s9, -3(t4)
                  lhu          s9, -15(t4)
                  remuw        s9, t3, a6
                  lb           s0, 10(t4)
                  addw         s1, s0, s2
                  sb           s2, 8(t4) #end riscv_hazard_instr_stream_4
                  la           sp, region_1+62 #start riscv_hazard_instr_stream_7
                  addiw        s3, s3, -138
                  lbu          a2, 143(sp)
                  lb           a2, 81(sp)
                  lh           ra, 142(sp)
                  sb           s3, 151(sp)
                  remuw        t5, ra, t5
                  mulw         ra, a1, a2
                  divuw        a2, a1, t5
                  srlw         a2, ra, ra
                  lhu          s3, 36(sp)
                  remuw        t5, a1, t5
                  divw         a2, s3, a1
                  srliw        a2, s7, 26
                  lb           s7, 75(sp)
                  lbu          ra, -9(sp)
                  lbu          ra, 202(sp)
                  sh           s3, 4(sp)
                  srliw        s7, t5, 27
                  sh           t5, 62(sp)
                  lb           a2, 163(sp)
                  lhu          ra, 114(sp)
                  lb           a1, 73(sp)
                  ld           s7, 194(sp)
                  lw           s3, -38(sp)
                  subw         ra, t5, s3
                  divw         ra, s3, s7
                  remw         ra, s3, ra
                  divw         a1, a2, a1
                  divw         s3, s7, s3
                  divuw        a1, s3, s7
                  lhu          s7, 208(sp)
                  slliw        t5, s3, 2
                  sraw         t5, s3, t5
                  subw         s7, s3, a2
                  srliw        ra, s7, 10
                  lb           a1, 97(sp)
                  sh           a2, 70(sp)
                  addiw        a2, a1, -1939
                  lb           a2, 142(sp)
                  sb           ra, 251(sp)
                  sb           s7, 89(sp)
                  lb           a2, -16(sp)
                  lw           ra, 46(sp)
                  remuw        ra, a2, a1
                  addiw        s7, a2, 902
                  lbu          t5, 17(sp)
                  divw         s3, t5, s3
                  lb           a1, -16(sp)
                  mulw         t5, s3, t5
                  subw         t5, a2, a2
                  sraiw        a1, a1, 23
                  lbu          ra, 41(sp)
                  lwu          a1, -6(sp)
                  lbu          s3, 103(sp)
                  slliw        s7, ra, 12
                  lbu          ra, 71(sp) #end riscv_hazard_instr_stream_7
                  la           s7, region_1+1070 #start load_store_instr_stream_1
                  la           t1, region_1+898 #start load_store_instr_stream_2
                  lbu          zero, -428(t1)
                  la           s9, region_1+979 #start load_store_instr_stream_0
                  lbu          s4, 34(s9)
                  lh           t4, 922(t1)
                  lbu          a0, -355(t1)
                  lbu          t4, -1(s7)
                  lbu          t4, 32(s9)
                  lb           a1, 603(t1)
                  sh           t0, 25(s9)
                  lbu          t6, 56(s9)
                  sb           s6, 3(s7)
                  sb           a1, -27(s9)
                  sb           ra, -505(t1)
                  lbu          s4, -10(s7)
                  lb           a3, 693(t1)
                  sd           s9, 5(s9)
                  lhu          a4, -61(s9)
                  lb           t3, -245(t1)
                  lbu          sp, 20(s9)
                  lb           s0, 1(s7)
                  lb           s0, 72(t1) #end load_store_instr_stream_2
                  lh           s0, 0(s7) #end load_store_instr_stream_1
                  sb           t5, -58(s9)
                  sh           a6, -25(s9) #end load_store_instr_stream_0
                  la           ra, amo_0+24 #start riscv_amo_instr_stream_1
                  la           t4, amo_0+48
                  amoswap.d.rl  a2, t0, (t4)
                  remuw        a4, s10, tp
                  amomaxu.d.aq  t6, a6, (ra)
                  srliw        s7, t1, 18
                  remuw        t3, a1, a1
                  amomin.d      a1, zero, (t4)
                  amomaxu.d.rl  a2, a7, (ra)
                  amoxor.d.aq   s7, a0, (t4)
                  amoxor.d.aq   s0, a0, (ra)
                  amoswap.d     s3, s5, (ra)
                  srlw         gp, a5, s2
                  srliw        s6, a5, 0
                  amomaxu.d.rl  t6, zero, (ra)
                  remuw        a1, s2, s4
                  srliw        a7, a6, 5
                  mulw         t1, t0, s5
                  addiw        a7, a2, -1809
                  amoxor.d.aq   a2, s5, (t4)
                  amominu.d.rl  s7, a4, (ra) #end riscv_amo_instr_stream_1
                  la           a4, region_1+1039 #start riscv_load_store_hazard_instr_stream_4
                  sb           s11, 14(a4)
                  subw         a1, s7, t0
                  lbu          t1, 14(a4)
                  lb           a1, 14(a4)
                  lb           s4, -38(a4)
                  remuw        t2, s3, s9
                  sb           t4, -2(a4)
                  sb           s4, 24(a4)
                  sb           t1, 24(a4)
                  lb           s1, 23(a4)
                  lh           s9, 23(a4)
                  sb           t6, 23(a4)
                  lbu          s3, 23(a4)
                  lb           a3, -5(a4)
                  lhu          s0, -31(a4)
                  lbu          s4, -32(a4)
                  lbu          a6, -32(a4)
                  lb           s11, -32(a4)
                  sb           sp, -32(a4)
                  lb           a7, -32(a4) #end riscv_load_store_hazard_instr_stream_4
                  la           sp, region_0+1596 #start riscv_load_store_hazard_instr_stream_7
                  lbu          s7, 67(sp)
                  sb           s1, 67(sp)
                  srlw         gp, a3, s7
                  sb           a1, 67(sp)
                  sb           a3, 251(sp)
                  lbu          s3, 251(sp)
                  mulw         s0, tp, s5
                  lb           s2, 50(sp)
                  sraiw        t5, a2, 5
                  lb           s2, 69(sp)
                  lbu          t4, 69(sp)
                  sb           zero, 69(sp)
                  lb           s2, 69(sp)
                  lb           s2, 69(sp) #end riscv_load_store_hazard_instr_stream_7
                  la           t3, region_0+538 #start load_store_instr_stream_0
                  la           a5, region_1+1190 #start load_store_instr_stream_1
                  sw           s2, -130(a5)
                  sh           s11, -208(t3)
                  sb           s8, -168(t3)
                  lhu          a2, -218(a5)
                  sb           a6, -211(t3)
                  lwu          s11, -54(a5)
                  sh           a7, -68(t3)
                  lbu          s11, 28(a5)
                  lbu          t6, -199(t3)
                  sd           tp, 78(t3)
                  lhu          t1, 130(a5) #end load_store_instr_stream_1
                  sb           s9, -65(t3) #end load_store_instr_stream_0
                  la           s3, region_0+1109 #start load_store_instr_stream_0
                  lb           a5, 248(s3)
                  lwu          a4, 67(s3)
                  la           sp, region_1+1378 #start load_store_instr_stream_1
                  lbu          t0, 26(sp)
                  sb           ra, -59(sp)
                  lb           ra, 37(sp)
                  lb           t5, -64(s3)
                  lhu          s6, 113(s3)
                  lbu          s9, -25(sp)
                  lh           s7, -22(sp)
                  lb           t0, 146(s3)
                  lb           t0, 45(sp) #end load_store_instr_stream_1
                  lh           a1, 51(s3) #end load_store_instr_stream_0
                  la           s3, region_1+645 #start riscv_load_store_hazard_instr_stream_2
                  lb           s4, -64(s3)
                  sb           a4, -64(s3)
                  lb           gp, -64(s3)
                  lb           a6, -8(s3)
                  sb           s9, -8(s3)
                  lb           a5, -8(s3)
                  lbu          a1, -8(s3)
                  lw           zero, 35(s3)
                  ld           a4, 35(s3)
                  sraiw        s9, s9, 31
                  lb           t0, 35(s3)
                  addw         a1, s0, gp
                  sh           s2, 35(s3)
                  lb           t2, 5(s3)
                  lb           a4, 5(s3)
                  sb           s1, 5(s3)
                  lh           t6, 5(s3) #end riscv_load_store_hazard_instr_stream_2
                  la           s6, amo_0+48 #start riscv_lr_sc_instr_stream_2
                  lr.d          ra, (s6)
                  sc.d          t5, t3, (s6) #end riscv_lr_sc_instr_stream_2
sub_2_21:         jal          gp, 26f
0:                jal          ra, 23f
1:                jal          ra, 13f
2:                jal          ra, 25f
3:                jal          ra, 19f
4:                jal          t1, 18f
5:                jal          t1, 14f
6:                jal          t5, 16f
7:                jal          t1, 5b
8:                jal          ra, 1b
9:                jal          s4, 21f
10:               jal          s9, 20f
11:               jal          t1, 9b
12:               jal          ra, 0b
13:               jal          sp, 4b
14:               jal          ra, 11b
15:               jal          ra, 29f
16:               jal          ra, 7b
17:               jal          ra, 28f
18:               jal          t1, 22f
19:               jal          s7, 6b
20:               jal          ra, 17b
21:               jal          ra, 2b
22:               jal          sp, 12b
23:               jal          s7, 27f
24:               jal          t1, 8b
25:               jal          s4, 30f
26:               jal          ra, 15b
27:               jal          ra, 10b
28:               jal          t0, 3b
29:               jal          ra, 24b
30:               srlw         s3, t3, tp
                  la           a7, region_1+1387 #start load_store_instr_stream_1
                  sb           s7, -376(a7)
                  la           t0, region_0+478 #start load_store_instr_stream_0
                  lb           a4, -596(a7)
                  lh           a6, -132(t0)
                  lh           s6, 379(a7)
                  ld           gp, -763(a7)
                  lbu          a2, 89(t0)
                  sb           tp, 184(t0)
                  sb           t6, 69(t0)
                  sh           s5, 515(a7)
                  sb           t5, -694(a7)
                  sb           t3, 65(a7)
                  lbu          s2, -151(t0)
                  lbu          s1, 176(t0)
                  lhu          zero, -267(a7)
                  sb           s6, -128(t0)
                  lbu          s9, -328(a7) #end load_store_instr_stream_1
                  lw           t2, -254(t0) #end load_store_instr_stream_0
                  la           t0, region_1+823 #start load_store_instr_stream_1
                  la           s2, region_1+761 #start load_store_instr_stream_2
                  lbu          s4, -36(t0)
                  la           t6, region_1+448 #start load_store_instr_stream_3
                  la           ra, region_1+902 #start load_store_instr_stream_4
                  sd           a5, -166(ra)
                  lb           s3, -4(s2)
                  lbu          a1, -148(t0)
                  sb           s10, -159(ra)
                  sb           s4, -137(t6)
                  lhu          t2, -11(s2)
                  la           a5, region_1+1397 #start load_store_instr_stream_0
                  sb           s5, 851(t6)
                  lh           s6, -9(s2)
                  sb           s6, 75(t0)
                  lb           s5, 990(t6)
                  lb           t3, 45(ra)
                  lb           s9, 335(t6)
                  lbu          a7, 1327(t6)
                  lb           t4, -15(s2)
                  lhu          s0, -48(ra)
                  lbu          s9, 322(t6)
                  lbu          s7, -1216(a5)
                  lh           a3, 994(t6)
                  sh           s6, -1009(a5)
                  lhu          zero, 736(t6)
                  lh           t4, -99(t0)
                  sh           s10, 205(t0)
                  sb           a7, -10(s2) #end load_store_instr_stream_2
                  lb           zero, -1204(a5)
                  sb           t2, -25(ra)
                  sb           a3, -154(t0)
                  lbu          s3, 871(t6) #end load_store_instr_stream_3
                  lh           s1, -156(ra) #end load_store_instr_stream_4
                  sb           a6, -1018(a5)
                  lbu          a4, -256(t0)
                  sb           s9, -22(t0) #end load_store_instr_stream_1
                  lb           zero, -186(a5) #end load_store_instr_stream_0
                  addi         a2, zero, 4 #init loop 0 counter
                  sraw         t4, a4, t3
                  srliw        a3, t1, 10
                  remuw        a7, t0, s3
                  sraw         zero, gp, a1
                  addi         t6, zero, 8 #init loop 0 limit
sub_2_41_0_t:     addw         t0, gp, s2
                  sraiw        zero, t6, 17
                  remw         a1, s6, s11
                  slliw        a3, s2, 29
                  addi         a2, a2, 4 #update loop 0 counter
                  srlw         t5, tp, s7
                  beq          a2, t6, sub_2_41_0_t #branch for loop 0
                  sraw         t5, s5, t0
                  la           s3, amo_0+40 #start riscv_amo_instr_stream_3
                  la           s5, amo_0+0
                  la           t1, amo_0+8
                  addw         a2, a4, zero
                  amominu.d.rl  ra, a3, (s3)
                  amomaxu.d     a2, s1, (s3)
                  addiw        a1, s10, 1361
                  addw         sp, s2, s10
                  amoand.d.rl   s7, tp, (s3) #end riscv_amo_instr_stream_3
sub_2_14:         jal          gp, 9f
0:                jal          ra, 8f
1:                jal          ra, 7f
2:                jal          ra, 6f
3:                jal          ra, 0b
4:                jal          ra, 3b
5:                jal          t1, 10f
6:                jal          ra, 1b
7:                jal          ra, 5b
8:                jal          t1, 11f
9:                jal          ra, 2b
10:               jal          t1, 4b
11:               sllw         s11, t6, t6
                  la           sp, region_0+496 #start riscv_load_store_rand_instr_stream_6
                  slliw        a5, t3, 14
                  divuw        t6, s9, a7
                  lb           t5, -22(sp)
                  lw           a5, -48(sp)
                  remw         s4, ra, a4
                  sb           s9, 19(sp)
                  srlw         s9, t6, a6
                  sllw         s1, gp, a4
                  sb           s1, -46(sp)
                  sllw         a4, gp, a3
                  sraw         s1, s3, sp
                  sllw         a7, t1, a1
                  sraiw        a1, a7, 13
                  addw         a3, a4, s8
                  srlw         t5, s2, s3
                  remuw        s7, zero, t2
                  sh           t4, 52(sp)
                  mulw         t2, ra, a2
                  lb           t5, 8(sp)
                  srlw         s11, s11, s11
                  divuw        s0, s9, s2
                  lb           s9, -55(sp)
                  lh           zero, 54(sp)
                  srliw        s3, s0, 13
                  lw           s3, 52(sp)
                  sb           s7, 38(sp)
                  sb           a4, 35(sp)
                  lbu          a3, -36(sp)
                  lbu          t3, -27(sp)
                  lb           a5, 48(sp)
                  subw         a3, a4, a1
                  lb           a7, 37(sp)
                  lbu          t4, 52(sp)
                  remw         t3, s6, s5
                  srliw        s9, a2, 1
                  sh           ra, -32(sp)
                  srlw         a2, a1, a2
                  sb           t3, -39(sp)
                  lb           s6, -34(sp)
                  lb           s1, -17(sp)
                  remw         a3, t5, sp
                  slliw        a1, t3, 5
                  srliw        s11, a6, 27
                  mulw         a3, s6, s8
                  sb           a7, 14(sp)
                  slliw        s3, t4, 5
                  lh           a6, -22(sp)
                  lbu          s7, 55(sp)
                  srlw         a3, a5, a4
                  lb           a6, 41(sp)
                  lbu          s4, -25(sp)
                  mulw         t0, a2, a1
                  sraiw        s6, s0, 2
                  divuw        a3, s11, s8
                  sraiw        s11, s5, 27
                  lh           a7, 16(sp) #end riscv_load_store_rand_instr_stream_6
                  addi         t1, zero, 0 #init loop 1 counter
                  addi         t3, zero, -4 #init loop 1 limit
                  srlw         ra, t6, s10
                  srliw        sp, t6, 7
sub_2_43_1_t:     divw         s9, t6, gp
                  divuw        a5, s4, s2
                  addi         t1, t1, -4 #update loop 1 counter
                  addi         a7, zero, 5 #init loop 0 counter
                  addi         s7, zero, -2 #init loop 0 limit
                  mulw         t0, a4, a3
sub_2_43_0_t:     divuw        t0, s8, s8
                  addi         a7, a7, -7 #update loop 0 counter
                  bne          a7, s7, sub_2_43_0_t #branch for loop 0
                  beq          t1, t3, sub_2_43_1_t #branch for loop 1
                  addiw        a6, a1, 447
                  la           s4, amo_0+48 #start riscv_amo_instr_stream_0
                  la           s7, amo_0+32
                  slliw        zero, s11, 29
                  amoadd.d.aq   zero, a0, (s4)
                  slliw        a6, s8, 22
                  remuw        s1, t4, a1
                  sraiw        t6, t4, 18
                  amoswap.d.aq  s11, t1, (s4)
                  amoadd.d.aq   t2, s5, (s4)
                  amominu.d.aq  s2, s1, (s4) #end riscv_amo_instr_stream_0
                  addi         a4, zero, 9 #init loop 1 counter
                  sraw         s0, a3, s1
                  srlw         a1, s6, gp
                  addi         a3, zero, -7 #init loop 1 limit
sub_2_40_1_t:     divuw        t1, s0, a6
                  slliw        a7, a3, 22
                  addi         a4, a4, -4 #update loop 1 counter
                  sllw         s3, s7, s2
                  addiw        t2, sp, 1207
                  mulw         t6, t1, a6
                  addi         s5, zero, 7 #init loop 0 counter
                  addi         s6, zero, -1 #init loop 0 limit
                  slliw        t6, a0, 25
sub_2_40_0_t:     addiw        s2, a7, -21
                  mulw         s0, a7, t2
                  addi         s5, s5, -4 #update loop 0 counter
                  divuw        a1, t1, s6
                  subw         t1, a4, t6
                  divuw        t2, t5, gp
                  bne          s5, s6, sub_2_40_0_t #branch for loop 0
                  mulw         zero, s5, s11
                  bne          a4, a3, sub_2_40_1_t #branch for loop 1
                  sllw         t3, t4, a7
sub_2_19:         jal          gp, 9f
0:                jal          ra, 8f
1:                jal          s5, 23f
2:                jal          gp, 6f
3:                jal          ra, 0b
4:                jal          ra, 18f
5:                jal          s2, 12f
6:                jal          t5, 4b
7:                jal          s6, 14f
8:                jal          t0, 5b
9:                jal          ra, 1b
10:               jal          ra, 15f
11:               jal          s5, 17f
12:               jal          ra, 24f
13:               jal          ra, 26f
14:               jal          ra, 2b
15:               jal          ra, 11b
16:               jal          a7, 25f
17:               jal          ra, 27f
18:               jal          ra, 22f
19:               jal          ra, 3b
20:               jal          ra, 7b
21:               jal          s5, 16b
22:               jal          sp, 10b
23:               jal          t0, 13b
24:               jal          ra, 21b
25:               jal          ra, 20b
26:               jal          t1, 19b
27:               mulw         a1, s9, s3
sub_2_20:         jal          gp, 13f
0:                jal          ra, 2f
1:                jal          ra, 16f
2:                jal          ra, 9f
3:                jal          ra, 10f
4:                jal          a3, 6f
5:                jal          ra, 3b
6:                jal          t1, 8f
7:                jal          ra, 1b
8:                jal          ra, 15f
9:                jal          ra, 17f
10:               jal          gp, 11f
11:               jal          ra, 7b
12:               jal          t1, 4b
13:               jal          ra, 5b
14:               jal          t1, 12b
15:               jal          t1, 0b
16:               jal          ra, 14b
17:               srlw         a2, s3, s1
                  la           s11, region_0+1387 #start riscv_hazard_instr_stream_1
                  slliw        a1, t0, 17
                  divuw        a0, a1, zero
                  lhu          a2, -319(s11)
                  addw         a1, t0, gp
                  sb           a1, -830(s11)
                  lb           t0, 32(s11)
                  mulw         a0, gp, a2
                  sraiw        t0, a2, 16
                  remw         a0, a2, zero
                  remuw        a1, a0, a2
                  mulw         a2, gp, a0
                  sh           t0, -241(s11)
                  lbu          a0, -892(s11)
                  lb           a2, -1114(s11)
                  lbu          zero, -679(s11)
                  lb           t0, -96(s11)
                  lbu          gp, -182(s11)
                  remuw        a1, t0, t0
                  addw         a1, gp, t0
                  sb           a1, -1021(s11) #end riscv_hazard_instr_stream_1
                  la           a4, region_0+885 #start load_store_instr_stream_0
                  la           t5, region_1+696 #start load_store_instr_stream_1
                  sh           t2, -65(a4)
                  lbu          gp, 7(a4)
                  lbu          gp, 179(a4)
                  sb           s1, -293(t5)
                  lbu          s2, -284(t5)
                  lb           t6, 206(a4)
                  lhu          t0, -243(a4)
                  sh           ra, 682(t5)
                  lbu          s3, 116(a4)
                  lbu          t2, -9(a4)
                  lbu          gp, 76(a4)
                  sh           a5, -622(t5)
                  lb           a7, -248(a4)
                  lh           a5, 1246(t5) #end load_store_instr_stream_1
                  lbu          t0, 74(a4) #end load_store_instr_stream_0
                  la           s5, region_1+1549 #start load_store_instr_stream_0
                  la           a2, region_0+1267 #start load_store_instr_stream_1
                  sd           t4, 299(s5)
                  sb           a3, 15(a2)
                  ld           s7, -19(a2)
                  lbu          ra, -1185(s5)
                  lb           s1, -1024(s5)
                  lbu          t0, -18(a2)
                  lb           a5, 60(a2)
                  sb           a4, -32(a2)
                  lb           a1, -1056(s5)
                  lbu          t5, 30(a2)
                  lhu          t3, 55(a2)
                  lbu          t4, 204(s5)
                  sb           s0, -710(s5)
                  lb           s2, -677(s5)
                  lbu          s11, 4(a2) #end load_store_instr_stream_1
                  lbu          a1, 292(s5) #end load_store_instr_stream_0
                  la           s1, region_1+1092 #start load_store_instr_stream_0
                  la           s7, region_1+432 #start load_store_instr_stream_1
                  lb           t5, -38(s7)
                  lbu          ra, 47(s7)
                  sb           tp, -561(s1)
                  ld           a2, 24(s7)
                  lbu          a4, 19(s7)
                  sb           a7, 581(s1)
                  lb           a7, -5(s7)
                  sh           s8, 24(s7)
                  sb           a7, -255(s1)
                  lbu          t1, -49(s7)
                  sb           s6, 11(s7)
                  sb           s8, 2(s7)
                  lh           s11, 512(s1)
                  lb           s11, 539(s1)
                  lbu          a0, -396(s1)
                  lb           t4, -9(s7) #end load_store_instr_stream_1
                  lb           a1, 139(s1) #end load_store_instr_stream_0
                  la           sp, region_1+386 #start riscv_load_store_rand_instr_stream_3
                  lb           s0, 1271(sp)
                  lbu          a2, -317(sp)
                  lbu          gp, 599(sp)
                  sb           s6, 121(sp)
                  remw         zero, gp, tp
                  divuw        s9, s6, s4
                  lb           s6, -203(sp)
                  lbu          a4, 535(sp)
                  lb           t3, 1068(sp)
                  divw         a6, s3, s7
                  lb           t1, 781(sp)
                  sb           sp, 789(sp)
                  sraw         s2, a5, a5
                  sllw         s3, t6, s8
                  lbu          t2, 954(sp)
                  srlw         gp, s7, ra
                  mulw         a5, s6, t4
                  lbu          a7, 236(sp)
                  srliw        t2, s3, 8
                  lb           s2, 1025(sp)
                  addiw        zero, a4, 1673
                  remw         a5, zero, t2
                  addw         s7, s9, t0
                  srliw        a3, tp, 14
                  sh           s2, -256(sp)
                  lbu          a7, -317(sp)
                  addw         t6, ra, s0
                  subw         t5, t2, a6
                  slliw        a7, s5, 27
                  lh           a0, -140(sp)
                  sb           s10, 133(sp)
                  srliw        s9, s0, 9
                  lb           s6, 1472(sp)
                  sb           a6, -231(sp)
                  sh           s5, 920(sp)
                  slliw        t5, t3, 20
                  lb           s4, 1225(sp)
                  divuw        t4, s9, s10
                  sraw         gp, t4, s11
                  lhu          s1, -336(sp)
                  sraiw        s11, a6, 4
                  lhu          s9, 1462(sp)
                  slliw        s2, t4, 15
                  divw         s2, s6, a2
                  slliw        ra, s5, 17
                  sb           t0, 653(sp)
                  lh           a3, 180(sp)
                  lb           s1, 575(sp)
                  mulw         zero, s5, s11
                  addiw        t2, ra, -736
                  sraiw        t5, t4, 17
                  sb           a1, 725(sp)
                  addiw        a7, ra, -1639
                  sb           t5, 707(sp)
                  subw         t5, t2, s3
                  sraw         a1, gp, a4
                  sb           gp, 474(sp)
                  sb           a6, 805(sp) #end riscv_load_store_rand_instr_stream_3
                  la           s2, region_1+1676 #start riscv_load_store_rand_instr_stream_0
                  divw         a2, t5, s8
                  divuw        a4, ra, t1
                  slliw        a3, s4, 0
                  divuw        ra, s8, s8
                  sb           t2, -939(s2)
                  lb           a0, -504(s2)
                  subw         t3, a0, s11
                  lb           s1, 233(s2)
                  subw         t0, t0, t0
                  sb           s5, -29(s2)
                  sraiw        gp, s0, 14
                  sllw         a3, s9, t5
                  lb           s4, -299(s2)
                  sh           s2, -1138(s2)
                  subw         s6, s1, s7
                  sb           s7, -191(s2)
                  lbu          gp, -124(s2)
                  remuw        a1, a1, s7
                  lbu          a1, -995(s2)
                  sb           a2, -803(s2)
                  lb           s4, -91(s2)
                  divuw        t6, s9, s0
                  sd           t6, -52(s2)
                  srlw         ra, a7, t3
                  divuw        t2, s8, s7
                  sb           a5, -279(s2)
                  lb           s0, -1397(s2)
                  sllw         a6, a6, s10
                  lb           a3, -221(s2)
                  remw         a0, a1, s7
                  sh           a4, -1094(s2)
                  divuw        ra, a3, a4
                  sb           s10, 307(s2)
                  subw         t2, s8, zero
                  remw         ra, a4, ra
                  remw         zero, s0, t4
                  sb           a0, 1(s2)
                  sb           s1, -875(s2)
                  divuw        a6, sp, t1
                  divw         s11, s5, a2
                  lb           a2, -1016(s2)
                  sb           ra, -716(s2)
                  sraiw        s6, s10, 1
                  sb           gp, 59(s2)
                  slliw        t2, s7, 19
                  divuw        a6, s7, s4
                  srlw         t5, s1, s4
                  sw           t2, -488(s2) #end riscv_load_store_rand_instr_stream_0
                  la           t3, region_1+1132 #start riscv_hazard_instr_stream_3
                  slliw        s4, a3, 2
                  divw         s2, s4, s2
                  sllw         s4, s3, s3
                  mulw         s4, s2, s2
                  sb           s4, -11(t3)
                  srliw        a3, a1, 17
                  lb           s4, -9(t3)
                  addiw        a1, sp, 1836
                  lbu          s4, -4(t3)
                  addw         s3, sp, sp
                  sw           sp, -4(t3)
                  addiw        s3, a3, 1595
                  slliw        s4, a3, 21
                  sb           s4, -3(t3)
                  lbu          s2, -11(t3)
                  sllw         s3, a1, a3
                  lb           s4, -10(t3)
                  subw         s2, a1, a1
                  subw         s2, sp, s2
                  lb           s4, 8(t3)
                  sb           sp, -7(t3)
                  srliw        a1, a3, 14
                  lbu          a1, -15(t3)
                  sraw         s3, a3, s4
                  subw         s4, a1, s4
                  sraw         a3, sp, s2
                  sb           s4, 7(t3)
                  divuw        s4, s2, s4
                  remuw        sp, s2, sp
                  slliw        sp, a3, 27
                  srliw        s3, a3, 3
                  sllw         s4, s4, s2
                  addiw        s3, s4, -1070
                  remw         a1, s4, a3
                  lb           s4, -5(t3)
                  lb           a1, 15(t3)
                  srliw        a1, s4, 15
                  sb           s4, 9(t3)
                  lb           a3, 13(t3)
                  sllw         s3, s2, a1
                  addw         s2, s4, s2
                  divw         s2, s4, s4
                  addiw        a3, s4, -1759
                  sllw         s4, s2, s3
                  lhu          sp, 6(t3) #end riscv_hazard_instr_stream_3
                  la           t1, region_0+789 #start riscv_load_store_hazard_instr_stream_3
                  sraw         s0, s7, s4
                  lb           s6, 195(t1)
                  addw         a0, t0, a5
                  divuw        ra, a5, a0
                  slliw        s0, s7, 15
                  sd           t5, 195(t1)
                  ld           a7, 195(t1)
                  srliw        s7, s6, 31
                  lw           s5, 195(t1)
                  lh           a7, 195(t1)
                  lhu          t0, 195(t1)
                  lh           s5, -139(t1)
                  lh           s1, -139(t1)
                  lh           s7, -139(t1)
                  lh           s7, -139(t1)
                  lhu          s4, -139(t1)
                  lbu          s9, 210(t1)
                  lb           t6, 210(t1) #end riscv_load_store_hazard_instr_stream_3
sub_2_18:         jal          gp, 27f
0:                jal          t0, 24f
1:                jal          t1, 23f
2:                jal          t1, 14f
3:                jal          ra, 11f
4:                jal          ra, 25f
5:                jal          ra, 28f
6:                jal          ra, 18f
7:                jal          ra, 1b
8:                jal          ra, 2b
9:                jal          ra, 17f
10:               jal          t4, 9b
11:               jal          a3, 22f
12:               jal          ra, 0b
13:               jal          a1, 7b
14:               jal          ra, 4b
15:               jal          a0, 26f
16:               jal          ra, 5b
17:               jal          ra, 19f
18:               jal          s7, 8b
19:               jal          ra, 13b
20:               jal          ra, 10b
21:               jal          t1, 15b
22:               jal          t0, 16b
23:               jal          ra, 21b
24:               jal          t1, 3b
25:               jal          t1, 12b
26:               jal          ra, 6b
27:               jal          t1, 20b
28:               jal          ra, 29f
29:               srliw        a0, a4, 12
                  la           s1, region_1+288 #start load_store_instr_stream_1
                  la           s2, region_0+845 #start load_store_instr_stream_0
                  lb           t6, 1448(s1)
                  sb           t1, 60(s2)
                  lh           s4, 57(s2)
                  lbu          a4, 367(s1)
                  lb           sp, 699(s1)
                  lbu          a7, 48(s2)
                  lbu          sp, -133(s1)
                  lbu          s0, 13(s2)
                  lb           t2, 1175(s1)
                  sb           t1, -18(s2)
                  lb           a3, 26(s2)
                  sh           a6, 186(s1)
                  sd           a1, 768(s1) #end load_store_instr_stream_1
                  lh           t0, 25(s2) #end load_store_instr_stream_0
                  addi         ra, zero, 9 #init loop 1 counter
                  remuw        sp, tp, sp
                  addi         a3, zero, 15 #init loop 1 limit
                  divuw        t5, t5, s9
sub_2_39_1_t:     mulw         s2, t1, s6
                  addi         ra, ra, 10 #update loop 1 counter
                  subw         s5, s0, s5
                  slliw        zero, t0, 24
                  slliw        t0, t5, 2
                  remuw        s3, a4, s7
                  addi         s0, zero, -3 #init loop 0 counter
                  addi         s7, zero, 10 #init loop 0 limit
sub_2_39_0_t:     addw         s3, t1, s4
                  sraw         sp, t5, a2
                  addi         s0, s0, 1 #update loop 0 counter
                  bltu         s0, s7, sub_2_39_0_t #branch for loop 0
                  subw         gp, s11, s9
                  remw         s5, s9, tp
                  blt          ra, a3, sub_2_39_1_t #branch for loop 1
                  addiw        t2, t1, 833
                  la           s9, region_1+1523 #start riscv_load_store_hazard_instr_stream_6
                  lw           ra, -199(s9)
                  lb           s6, -199(s9)
                  lh           sp, -199(s9)
                  lw           s0, -199(s9)
                  sllw         gp, t5, s9
                  lhu          s3, -199(s9)
                  lh           s5, -199(s9)
                  sw           s3, -199(s9)
                  lbu          s6, -199(s9)
                  lb           t4, -199(s9)
                  sb           t3, -199(s9)
                  sw           a7, -199(s9)
                  remuw        s7, gp, s2
                  lh           s11, -199(s9)
                  sh           s6, -199(s9)
                  srliw        t4, s1, 16
                  sw           s9, -199(s9)
                  srliw        a1, a7, 29
                  sw           a1, -199(s9)
                  lb           s0, -199(s9)
                  lb           t5, -199(s9) #end riscv_load_store_hazard_instr_stream_6
                  la           a5, region_1+32 #start riscv_hazard_instr_stream_0
                  sb           a4, -15(a5)
                  addw         a4, a3, t3
                  sllw         t3, s7, s1
                  subw         a4, a3, s7
                  lb           a2, 101(a5)
                  addiw        s7, a2, -11
                  sb           s7, 97(a5)
                  sb           a4, 69(a5)
                  lb           a2, 183(a5)
                  remw         s1, a4, a3
                  sw           a4, 12(a5)
                  lbu          t3, 252(a5)
                  divw         a3, s7, t3
                  sb           a4, 249(a5)
                  sb           a2, 235(a5)
                  lb           s1, 229(a5)
                  sraiw        t3, a4, 10
                  subw         a2, a2, t3
                  lb           s1, 249(a5)
                  srlw         s7, a3, a3
                  srlw         s1, s7, a3
                  divuw        s1, s1, s7
                  slliw        a4, t3, 6
                  divuw        s1, a2, a3
                  lb           a4, 184(a5)
                  srliw        a3, a2, 2
                  lh           a3, 234(a5)
                  sllw         a4, s1, a4
                  sb           s7, 33(a5)
                  mulw         a3, a3, s7
                  sraw         s1, s7, a4
                  lbu          a4, 39(a5)
                  remuw        a4, s1, s7
                  lbu          s7, 35(a5)
                  lb           a2, 187(a5)
                  lb           a3, 205(a5)
                  lb           s1, 53(a5) #end riscv_hazard_instr_stream_0
                  addw         s2, s10, t2
                  addiw        a0, a0, 1747
                  remuw        s3, s5, s0
                  slliw        s1, s9, 15
                  srlw         s9, s10, s7
                  slliw        t0, a2, 18
                  sraw         s0, t1, s7
                  sllw         s0, s11, s9
                  addiw        t1, t6, -10
                  srlw         s7, a1, t6
                  remuw        s9, s7, s4
                  remuw        sp, t0, s10
                  slliw        s3, a6, 6
                  sllw         ra, s5, s9
                  addiw        s0, s10, -813
                  subw         a0, a6, s4
                  divuw        s0, a6, a2
                  remw         s5, t2, a1
                  remw         zero, t3, s9
                  divw         ra, t3, s2
                  subw         s3, s5, a3
                  divuw        t3, a1, ra
                  slliw        t4, a6, 7
                  srliw        t5, s7, 25
                  subw         ra, t4, tp
                  sraw         t1, a6, s6
                  sllw         a6, s0, a1
                  remw         s2, s9, t4
                  mulw         t0, s0, a4
                  srlw         zero, ra, t4
                  sraw         a2, s0, t1
                  remuw        s1, s1, s7
                  addw         sp, ra, a5
                  srlw         gp, t1, s11
                  sraiw        s9, a4, 26
                  addw         a5, t3, a5
                  subw         a2, ra, t1
                  srliw        t5, a3, 19
                  remuw        a3, t1, s0
                  remw         a0, s2, a5
                  divuw        t0, t4, ra
                  sllw         a7, t3, a1
                  remuw        a6, a1, s0
                  srliw        s4, s6, 15
                  addiw        a6, s7, 1214
                  sraiw        s9, s4, 17
                  mulw         a1, s5, s8
                  divw         t4, s0, s11
                  sraiw        s0, zero, 9
                  subw         gp, a4, s5
                  srliw        t4, t1, 4
                  addiw        ra, s6, -1637
                  sllw         s4, a0, a0
                  addw         t2, t4, s7
                  slliw        ra, t0, 13
                  remw         t0, t1, a7
                  sllw         a1, s3, sp
                  subw         s7, s6, s4
                  addw         a1, t4, s3
                  remuw        ra, s2, ra
                  slliw        a1, t0, 17
                  sraw         s2, t3, s7
                  slliw        a6, s1, 22
                  srlw         zero, s10, s10
                  remuw        t4, t3, a1
                  sllw         a0, t4, a4
                  addw         sp, gp, s9
                  slliw        gp, a1, 19
                  srlw         a4, t1, s10
                  divw         t4, s0, zero
                  mulw         s4, t6, t0
                  divuw        a2, t4, t3
                  srliw        t2, s4, 7
                  sllw         a7, s11, t4
                  mulw         s6, s11, s3
                  addw         a4, s7, t1
                  remw         a6, t4, gp
                  subw         a4, a4, t6
                  slliw        a7, s1, 3
                  remw         t0, a3, tp
                  srlw         s7, s11, a5
                  mulw         t1, zero, s1
                  addw         t2, t6, a0
                  addiw        a2, s5, 1659
                  remuw        sp, s0, s4
                  subw         zero, s4, t1
                  remw         s3, sp, s1
                  mulw         t6, t2, s11
                  sraw         s6, t6, tp
                  subw         zero, a2, s4
                  subw         t0, a0, t0
                  slliw        a2, a1, 20
                  divw         s2, sp, t6
                  remuw        zero, a3, s10
                  srlw         s11, s8, a0
                  addw         s4, gp, t1
                  sraiw        t5, s6, 8
                  sraiw        t6, t3, 0
                  remuw        gp, zero, t3
                  subw         s7, s9, t2
                  addiw        t2, a5, 800
                  addw         a5, s8, s8
                  remw         s4, s3, gp
                  srliw        t6, a6, 22
                  divuw        s6, s2, s4
                  sraw         sp, s10, s2
                  sraw         a3, t1, s6
                  slliw        t6, s9, 17
                  remuw        a6, sp, gp
                  addw         s11, a7, ra
                  remw         s6, tp, tp
                  srlw         a4, s10, t6
                  remw         a3, s10, s2
                  mulw         t6, t5, zero
                  slliw        a2, t0, 16
                  srliw        a5, s1, 28
                  sraw         s11, a7, t4
                  addiw        sp, s4, 794
                  srlw         a6, t3, s2
                  addw         gp, s5, s0
                  srlw         a1, a0, t2
                  remuw        s2, zero, s0
                  remuw        a5, t6, t5
                  divw         a2, a5, t6
                  addw         t0, s5, gp
                  sraw         t1, s0, s3
                  sraw         t4, s11, s5
                  remuw        s5, s7, s11
                  addiw        a3, t3, 1127
                  sraw         t2, zero, t6
                  addiw        t0, s0, -1951
                  divuw        s5, t5, a2
                  divw         t4, a0, s1
                  divw         a3, t3, t1
                  remuw        a6, s5, a5
                  sraw         t2, t3, a6
                  divuw        s1, s9, t4
                  sllw         a7, t4, s3
                  remw         s9, t3, a2
                  sllw         sp, t1, s8
                  srlw         s4, s6, a3
                  srlw         t0, s7, t1
                  subw         t3, t6, s5
                  srlw         zero, s4, a7
                  remw         s6, s0, s2
                  addiw        gp, s4, -1828
                  divuw        a2, s5, t0
                  addw         t5, t1, t0
                  addw         t5, a6, s0
                  subw         s7, s4, a7
                  mulw         a1, s7, s6
                  srlw         a1, s5, a4
                  addw         s9, a5, a4
                  divw         a1, s11, s5
                  sraiw        gp, s7, 8
                  sllw         s9, ra, s9
                  addw         s11, t3, s2
                  remw         ra, sp, s2
                  addw         a6, s2, t1
                  sraiw        s4, zero, 5
                  remuw        t2, a0, t1
                  sraiw        t6, t1, 18
                  addw         zero, a0, t5
                  slliw        s4, s9, 15
                  subw         a7, t3, t1
                  sraiw        s2, s1, 6
                  srliw        s4, t3, 3
                  mulw         t3, t6, a5
                  srliw        a0, ra, 0
                  mulw         zero, a7, s8
                  srliw        sp, t3, 25
                  sraiw        gp, t1, 9
                  divw         t0, s6, t4
                  srlw         s11, s7, tp
                  sllw         s7, a1, s2
                  srlw         t3, s0, zero
                  addiw        s1, a2, 1572
                  remuw        a1, a6, t1
                  sraiw        s6, a3, 6
                  srlw         a0, s7, sp
                  divw         a6, t6, s7
                  sraiw        t3, t1, 26
                  sraw         t3, a1, t3
                  sraw         s5, a5, t3
                  mulw         s1, a5, s3
                  divuw        t0, t4, sp
                  divuw        t4, t2, t0
                  sraiw        a0, s8, 28
                  remw         a4, s7, gp
                  divw         a7, t6, t5
                  sllw         a1, s2, s5
                  divuw        t3, s0, s8
                  addiw        a3, a7, -160
                  divuw        a7, t1, a6
                  sraiw        t2, t4, 7
                  la           t0, amo_0+24 #start riscv_lr_sc_instr_stream_0
                  slliw        a3, s0, 17
                  srliw        a1, s3, 24
                  sllw         a1, s4, s3
                  slliw        a4, s6, 10
                  remw         t6, s9, s8
                  remw         t4, s5, a5
                  remw         s4, s0, a0
                  sllw         s11, s4, a3
                  subw         zero, t0, t6
                  srliw        s3, s3, 25
                  remw         t3, t3, s4
                  lr.d.rl       s4, (t0)
                  divw         s9, s9, s2
                  slliw        s9, a1, 15
                  srliw        t2, s10, 21
                  sc.d          s7, zero, (t0) #end riscv_lr_sc_instr_stream_0
                  divw         s5, a5, s2
                  sraiw        a6, a6, 25
                  slliw        s2, s4, 21
                  sraw         s2, t0, s1
                  srliw        t2, sp, 22
                  slliw        a4, t3, 17
                  remuw        zero, s6, t4
                  sraw         s2, a0, t1
                  remw         t3, a3, a2
                  addiw        a3, a5, 198
                  slliw        a3, s6, 0
                  addiw        t5, s5, 827
                  srlw         t2, s10, a4
                  sllw         a4, t1, s2
                  remuw        s0, s8, a6
                  addw         t6, t6, s5
                  srlw         s3, zero, s3
                  subw         t5, t0, t4
                  addiw        s9, t2, 173
                  remuw        a2, a4, s7
                  slliw        zero, ra, 8
                  mulw         t3, a5, s7
                  slliw        t1, ra, 7
                  remw         s7, a3, a0
                  sllw         a4, s10, s11
                  srliw        s2, a1, 19
                  addw         s9, t4, a7
                  remuw        s4, t5, t3
                  sllw         t2, ra, t4
                  sllw         s11, s4, tp
                  remw         s5, t5, sp
                  sraw         a2, zero, s8
                  srliw        s9, s0, 13
                  remw         s2, zero, t4
                  mulw         a7, a5, a2
                  divw         a1, t5, tp
                  addiw        a3, gp, 1826
                  sllw         a6, s6, s5
                  mulw         t6, zero, s1
                  remw         t1, s7, s0
                  addw         s7, a7, s5
                  sraiw        t5, ra, 16
                  divuw        gp, tp, s10
                  slliw        s4, a1, 17
                  srlw         zero, t3, a5
                  addw         a0, a3, gp
                  divw         s0, tp, s6
                  slliw        t4, s2, 28
                  srlw         a1, a2, s3
                  divw         t6, s0, t4
                  slliw        zero, t5, 22
                  addiw        t4, a2, -300
                  subw         sp, s3, gp
                  divw         t6, a3, t4
                  srliw        t0, a2, 15
                  sraiw        zero, a1, 28
                  slliw        a3, s5, 13
                  remuw        t1, t0, a4
                  sraw         a5, s0, s7
                  sraw         t2, a6, a5
                  remuw        sp, ra, t4
                  divw         a7, s9, t5
                  sraw         gp, s0, s6
                  remuw        zero, s4, s4
                  divuw        a6, t3, a4
                  remw         s0, sp, s1
                  sraw         t0, s6, s2
                  remuw        t6, t3, t4
                  sraw         s0, a6, t2
                  divuw        s11, t2, t5
                  sraiw        s5, s5, 29
                  remuw        ra, s5, s5
                  sraiw        s11, a3, 19
                  sllw         s4, zero, s2
                  subw         a5, gp, a7
                  mulw         t2, sp, t6
                  sllw         s7, t4, s6
                  divw         s11, a6, a2
                  srlw         a4, s5, t6
                  sraw         t5, s5, a4
                  addiw        a6, tp, -391
                  divw         s6, tp, t1
                  subw         t3, t5, t5
                  slliw        t6, a2, 28
                  remuw        t1, t3, a7
                  sraw         s7, a6, s5
                  remuw        s5, s0, ra
                  sraiw        sp, t0, 4
                  mulw         ra, ra, s3
                  srlw         s11, a6, s0
                  sraw         a2, tp, a3
                  remuw        zero, a2, s5
                  addiw        a5, t4, 1116
                  remw         s1, s10, gp
                  sraw         a4, a3, a1
                  sraw         s11, t0, t6
                  subw         s0, t6, t0
                  divuw        t4, t0, s7
                  srlw         sp, s10, s8
                  sllw         zero, sp, sp
                  srliw        a4, t1, 3
                  srlw         s9, s8, s5
                  sraw         s4, t1, a4
                  sraiw        a6, s6, 7
                  sllw         gp, s3, a7
                  srlw         ra, t4, a4
                  sllw         a2, a0, a5
                  mulw         t6, s11, a5
                  divuw        gp, s2, a6
                  sraiw        t5, a1, 28
                  sraw         a6, s6, a6
                  mulw         s6, t5, a4
                  addiw        s0, a7, 802
                  srlw         s9, a1, t4
                  srliw        t6, a0, 6
                  srliw        t2, tp, 21
                  sraw         a7, s0, a4
                  remw         a5, t3, a6
                  remw         s11, gp, t4
                  addiw        gp, s0, -355
                  srliw        a5, ra, 18
                  divw         t1, t3, s3
                  remw         a5, s8, a0
                  srliw        s4, a7, 10
                  subw         s5, s3, a5
                  addw         sp, t3, s4
                  mulw         t0, s2, s7
                  slliw        zero, gp, 11
                  remuw        s1, t6, s11
                  remuw        zero, gp, t6
                  subw         t1, a1, t0
                  sraiw        s6, t5, 4
                  sraw         t1, s0, a3
                  divw         t4, s1, s10
                  mulw         s1, t3, s2
                  addw         s0, s5, s10
                  srlw         s3, a3, t2
                  srliw        s9, t5, 27
                  sraw         s2, a7, a4
                  addiw        s11, s5, -1294
                  mulw         a1, t2, a1
                  sraiw        t3, s11, 11
                  sraw         s4, s9, gp
                  divuw        s7, s5, s0
                  la           t1, region_0+1812 #start load_store_instr_stream_3
                  la           s9, region_0+603 #start load_store_instr_stream_1
                  sb           t3, 1115(s9)
                  la           s5, region_0+395 #start load_store_instr_stream_0
                  lb           s0, 181(t1)
                  lb           s4, -1(s9)
                  lwu          gp, -92(t1)
                  la           t0, region_0+1920 #start load_store_instr_stream_2
                  lb           t5, 1118(s9)
                  lh           t6, -140(t0)
                  lbu          a7, 117(t1)
                  sb           s3, 883(s5)
                  lbu          t3, 547(s9)
                  lh           a1, -170(t1)
                  sh           t0, 111(s5)
                  lbu          a2, -247(t1)
                  lb           t5, -210(t1)
                  lhu          a0, -182(t0)
                  lbu          gp, -249(t1)
                  sh           t2, 807(s9)
                  sb           t0, 496(s5)
                  lb           a1, 842(s9)
                  ld           s4, -112(t0)
                  lbu          a0, -95(t0)
                  lb           a0, 285(s5)
                  lh           s1, -2(t1)
                  lbu          a1, 75(t0) #end load_store_instr_stream_2
                  lb           a7, 41(t1)
                  lhu          a6, 142(t1) #end load_store_instr_stream_3
                  lbu          s7, -475(s9) #end load_store_instr_stream_1
                  lbu          t4, 1512(s5) #end load_store_instr_stream_0
                  divw         s7, t2, a2
                  remw         t6, t0, s3
                  subw         a6, a0, a5
                  divw         a7, t4, s4
                  slliw        t4, zero, 17
                  sllw         a2, a3, a0
                  addw         t4, t2, s3
                  sraw         t3, t4, t6
                  slliw        t6, t4, 9
                  srliw        s2, s10, 17
                  remuw        t2, s9, tp
                  mulw         s6, s10, s3
                  addiw        a3, t1, 525
                  divuw        gp, t3, t2
                  sllw         a0, a7, tp
                  slliw        a1, s2, 28
                  mulw         a5, t2, a7
                  addiw        s6, s5, 1349
                  remw         a7, t3, s9
                  remw         a1, t4, s11
                  divw         a3, tp, t2
                  srliw        t5, a3, 10
                  addw         s6, s3, s1
                  sllw         t0, t1, a4
                  divuw        a3, s8, s11
                  divuw        s7, t0, s11
                  sraiw        s2, t3, 25
                  srlw         t0, tp, t6
                  slliw        t1, tp, 30
                  slliw        s11, s4, 22
                  sllw         ra, a6, a6
                  divuw        t3, gp, t0
                  addiw        s3, s3, 715
                  sllw         a3, s3, t2
                  addiw        ra, s0, 995
                  divuw        ra, sp, a7
                  addw         t3, s8, t4
                  sllw         ra, a1, s11
                  sllw         gp, a1, zero
                  addw         a0, s6, zero
                  remw         t4, t2, s3
                  sraiw        gp, t3, 5
                  sraiw        s0, ra, 1
                  divw         s5, zero, s5
                  remw         a2, t4, s2
                  slliw        s4, zero, 18
                  divuw        t0, s4, s1
                  remw         a1, t4, a1
                  addiw        sp, t0, 1082
                  remuw        a5, s8, s7
                  srliw        ra, t6, 10
                  divw         t1, s5, t5
                  divuw        s5, t2, s9
                  slliw        s0, s1, 25
                  remuw        a7, t5, t5
                  srliw        s6, a5, 30
                  slliw        a6, s9, 1
                  divuw        a6, t6, t6
                  divw         t1, s8, t2
                  divw         t5, t5, s9
                  sraiw        t0, s8, 9
                  divw         a1, a3, s3
                  divw         t1, a6, sp
                  remuw        s2, s5, s1
                  addw         s2, t3, s9
                  sraiw        t4, t5, 28
                  subw         s5, a0, zero
                  addiw        s0, s2, -571
                  remuw        s2, sp, a2
                  remw         s11, a2, t1
                  addiw        a4, ra, 622
                  mulw         a4, a6, s10
                  sraw         a7, ra, zero
                  mulw         a0, ra, zero
                  addiw        s0, a6, 143
                  addw         s4, ra, s7
                  mulw         s7, t6, s9
                  addw         t5, t2, sp
                  subw         sp, ra, t3
                  addiw        s1, a7, -1529
                  addw         a3, s4, s0
                  subw         a6, a3, s10
                  sraiw        a1, t4, 4
                  sraw         a4, a3, s5
                  divuw        a6, t4, sp
                  divuw        t3, s8, s2
                  remuw        a6, zero, tp
                  remw         s9, s3, a5
                  mulw         s4, s2, s1
                  addiw        s5, zero, -160
                  sllw         sp, zero, t4
                  sraiw        zero, s3, 5
                  remw         s7, t5, t5
                  remw         t0, a0, ra
                  addiw        t1, gp, -1790
                  srliw        s6, a6, 8
                  addiw        s2, t6, 910
                  divw         a4, a4, s0
                  srlw         s4, a4, ra
                  mulw         a6, s5, t3
                  sraiw        s7, t0, 22
                  subw         t0, t4, s3
                  divuw        s4, gp, t3
                  subw         a4, t3, t4
                  addiw        a6, a2, -126
                  remuw        s0, s4, gp
                  remuw        a6, a3, s6
                  remuw        sp, s5, tp
                  remw         gp, s3, s6
                  sllw         s7, s4, a1
                  sllw         s11, s2, tp
                  mulw         a1, s1, s7
                  subw         a1, s4, t1
                  remuw        s6, s3, a6
                  subw         s11, a7, tp
                  sllw         t0, s8, t4
                  remw         t3, a1, s4
                  addw         s3, a5, s10
                  remuw        a0, s0, tp
                  sraw         t1, a1, zero
                  slliw        a4, s7, 8
                  srlw         t1, s11, s3
                  sllw         a0, s5, t3
                  remuw        gp, a7, a3
                  srlw         t0, t3, t3
                  mulw         s11, zero, a5
                  divw         s0, t4, t6
                  slliw        s5, zero, 17
                  sraw         s6, s5, zero
                  sllw         s7, tp, s9
                  divuw        a2, zero, t6
                  srlw         s11, gp, a7
                  mulw         t1, a6, s10
                  divuw        a6, t1, s11
                  addiw        s7, ra, 1407
                  addw         t3, t6, s0
                  subw         s9, a4, t4
                  srliw        t5, a5, 17
                  addiw        s5, s0, 1705
                  addiw        s3, s3, 1222
                  remw         ra, zero, a5
                  subw         s4, t2, a3
                  slliw        a7, s8, 29
                  addiw        a7, t3, -1175
                  sraiw        t6, gp, 30
                  sraw         a6, zero, a7
                  addw         s2, s11, tp
                  divuw        a2, a5, s5
                  sraiw        t1, s0, 14
                  srliw        t3, s10, 4
                  divw         s6, a2, a3
                  sraw         s5, gp, a2
                  sllw         s3, tp, s9
                  srliw        s5, ra, 9
                  sllw         s2, t4, a4
                  sllw         t1, ra, tp
                  remw         s7, a5, s3
                  srliw        s2, t3, 21
                  remuw        t1, s1, t3
                  remw         t4, ra, tp
                  remw         a2, s5, a3
                  sllw         gp, a7, a6
                  sllw         gp, a5, a3
                  slliw        a0, s4, 16
                  srliw        s1, t6, 19
                  sraiw        gp, s6, 3
                  subw         t0, s5, a4
                  sraw         t0, ra, s7
                  sraiw        t5, s2, 17
                  remuw        a1, s10, s2
                  addw         t1, a1, tp
                  srlw         t6, s3, a4
                  remuw        a6, s10, sp
                  divw         s6, s1, s2
                  srlw         s3, s6, s11
                  divw         t2, t5, s2
                  sraiw        a0, s6, 21
                  sllw         a6, s8, t5
                  divuw        t5, s10, a6
                  slliw        t1, s10, 18
                  divw         s6, s4, t1
                  sraw         a2, a3, t0
                  remuw        a2, tp, t3
                  subw         s5, s4, s2
                  divuw        s7, s9, a6
                  addw         a6, gp, tp
                  sraiw        t3, s2, 11
                  sraiw        s3, s6, 26
                  sllw         a1, a5, s4
                  mulw         sp, s4, a4
                  divuw        t4, t2, a2
                  divuw        s6, t3, ra
                  srlw         t1, s11, zero
                  srliw        a2, s5, 23
                  mulw         s6, a1, t5
                  remw         ra, s3, a6
                  addiw        a4, t5, 610
                  sllw         a2, t0, s3
                  sraiw        ra, a1, 17
                  sraw         s4, ra, t3
                  divuw        zero, tp, a2
                  remw         ra, s5, t0
                  srlw         a1, t6, t3
                  srlw         s11, s0, t1
                  divw         t3, ra, tp
                  srlw         t5, a3, s5
                  srlw         a0, t2, t5
                  sraw         s3, a7, gp
                  sllw         a2, s8, a5
                  sllw         a7, t0, s8
                  remuw        s3, a1, s2
                  sraiw        a7, t1, 19
                  slliw        zero, a5, 12
                  remuw        sp, a5, a4
                  subw         t1, a0, t5
                  divuw        s7, t5, t2
                  addw         a0, tp, s2
                  mulw         a4, s1, t4
                  sllw         a2, t5, s2
                  sllw         zero, s9, s0
                  subw         t3, gp, s3
                  sraiw        a4, s5, 29
                  sllw         a7, zero, a6
                  mulw         a5, s5, s3
                  subw         ra, s2, a5
                  sraw         zero, t5, s11
                  subw         s6, zero, s2
                  srlw         s6, s5, t1
                  mulw         s5, ra, t2
                  sllw         s9, a2, s10
                  divw         gp, s3, t4
                  srlw         ra, a3, zero
                  slliw        t4, zero, 3
                  slliw        s0, a2, 14
                  divuw        s2, a6, s1
                  srliw        s7, tp, 15
                  addiw        t0, s9, 1171
                  sllw         a7, a0, t5
                  divuw        s0, a4, t1
                  addiw        gp, s3, 323
                  divw         a4, s11, s5
                  remuw        sp, tp, t4
                  srlw         t5, t0, a5
                  sraw         s0, gp, t1
                  addiw        s3, t4, 1028
                  sllw         t6, s2, a6
                  sraiw        s6, t6, 1
                  remw         s7, a5, a2
                  srliw        t1, s11, 16
                  sraw         ra, gp, a3
                  remw         s3, a2, s3
                  sraiw        s0, t2, 6
                  divw         s5, s9, s5
                  sllw         t0, t3, s1
                  srlw         t0, s0, sp
                  divw         a0, t6, s9
                  srliw        a6, a3, 8
                  subw         a7, a5, ra
                  sraw         s2, s9, a2
                  divw         a3, s3, s9
                  addiw        s5, t0, -1734
                  srliw        t6, s9, 10
                  remw         s7, a2, s4
                  remuw        t0, t0, s4
                  subw         a3, sp, zero
                  divuw        s5, s3, s6
                  subw         t3, a1, sp
                  sllw         gp, a2, zero
                  mulw         s9, a5, s5
                  divuw        ra, s3, s11
                  sllw         a6, sp, s2
                  mulw         t6, t0, s6
                  divw         a3, s9, s9
                  sraw         t1, gp, sp
                  remw         s4, a0, a6
                  remw         a6, s2, a7
                  divuw        t5, s6, t4
                  sraiw        s6, s7, 27
                  slliw        a7, a6, 13
                  remw         a5, a2, s10
                  sraw         s5, s8, s11
                  srlw         s3, t4, s3
                  sraw         s3, s3, t5
                  addw         s3, t3, a7
                  divuw        zero, t1, t0
                  sraiw        ra, s1, 31
                  remw         a1, a6, s8
                  addiw        a5, s7, 1093
                  divw         s11, t1, a1
                  srlw         s3, s1, s8
                  divw         s3, ra, s11
                  slliw        s0, s7, 8
                  subw         s7, t2, s4
                  remw         a1, tp, sp
                  subw         s0, a1, a7
                  divuw        a6, a3, a1
                  slliw        s1, s10, 6
                  addiw        a4, zero, -1206
                  sraw         gp, t2, s5
                  srliw        a2, t0, 1
                  divuw        t1, t2, a0
                  srlw         s1, s10, s2
                  remuw        t3, a5, s10
                  sraiw        s11, s1, 4
                  remw         s0, t6, s9
                  slliw        t1, s1, 10
                  sllw         s4, a5, gp
                  remw         t0, t6, s6
                  srliw        a5, a7, 21
                  srlw         t3, t0, a0
                  sraiw        zero, ra, 17
                  divw         t0, s11, t4
                  srlw         s1, a4, a5
                  remuw        s9, a7, s2
                  sllw         t2, a0, t1
                  addw         a6, ra, t1
                  addiw        t6, t6, -2030
                  slliw        s4, s2, 9
                  subw         a4, t0, s11
                  srlw         s1, t6, a0
                  divw         s1, sp, s0
                  subw         s0, t1, s7
                  remw         t2, ra, s2
                  addiw        t4, sp, 1384
                  addw         t2, t1, a7
                  sraw         t4, t1, s0
                  sraiw        t2, s5, 2
                  divuw        a5, s7, zero
                  addiw        s7, s7, -938
                  sllw         sp, a5, a6
                  sraw         s3, s1, t3
                  addiw        a3, s11, 622
                  sraiw        gp, t4, 9
                  addw         s1, a1, s9
                  mulw         s5, ra, tp
                  mulw         s1, gp, s2
                  addw         s2, t2, ra
                  remuw        zero, s11, t1
                  slliw        ra, a2, 7
                  remuw        a3, a6, a6
                  divw         a7, ra, a3
                  divuw        a6, t0, sp
                  srliw        s3, t4, 2
                  slliw        s6, a2, 17
                  slliw        s11, t1, 8
                  remw         s0, tp, tp
                  srliw        s4, s3, 22
                  sraiw        ra, tp, 23
                  srlw         s6, t1, a7
                  addiw        s2, a0, 157
                  remuw        a1, s4, s11
                  addiw        a3, t5, 1813
                  subw         t3, a4, a3
                  srliw        a6, a2, 15
                  slliw        t5, tp, 27
                  slliw        a2, s8, 9
                  srlw         s5, s5, a4
                  slliw        a6, t2, 25
                  addiw        a4, s10, 1941
                  sllw         s2, s2, s0
                  divw         a6, s5, t2
                  srlw         t3, s1, a7
                  sraw         s3, s11, s0
                  subw         sp, t5, a1
                  addiw        a4, t0, -1120
                  addiw        s7, s9, -1449
                  sraw         t3, t6, a3
                  remw         a5, s2, a2
                  remw         s1, t4, a0
                  addw         s3, s3, ra
                  divw         zero, s10, a5
                  srliw        s3, s6, 11
                  remuw        t1, a5, t3
                  remuw        a0, t6, ra
                  divw         gp, ra, a2
                  remuw        a2, a2, s9
                  subw         a7, s5, s0
                  divw         a4, s10, s10
                  divw         a4, t2, tp
                  divw         zero, a1, t6
                  slliw        a3, t3, 6
                  remw         t3, s6, tp
                  sllw         a5, ra, a7
                  sraw         t0, a2, s9
                  mulw         a3, s5, s0
                  slliw        ra, gp, 5
                  slliw        ra, s11, 19
                  mulw         t5, t5, tp
                  divuw        a7, sp, s1
                  addiw        s11, sp, -149
                  remw         a0, t3, s3
                  remw         t3, s11, s1
                  sraiw        s11, s1, 18
                  addiw        s5, a5, -36
                  divuw        t5, a4, t2
                  divuw        a7, sp, s10
                  divuw        gp, s11, a7
                  divuw        s0, s8, t3
                  remw         ra, t3, s10
                  addiw        s7, s3, -653
                  subw         a4, sp, t3
                  srlw         t5, s2, a4
                  srlw         a3, a0, t5
                  sraw         t2, s10, a0
                  sraw         t2, s7, t4
                  srliw        s0, t5, 2
                  divuw        a0, tp, s11
                  slliw        a5, t4, 11
                  subw         t1, a6, a2
                  remuw        s6, a6, a6
                  remw         s0, a6, t4
                  addiw        s0, s7, -1080
                  mulw         s5, sp, s7
                  mulw         t1, s8, zero
                  slliw        s5, a5, 13
                  srliw        s0, a6, 1
                  addw         a5, a1, s10
                  addw         s5, a7, t1
                  divuw        a2, gp, s1
                  srliw        a3, s11, 21
                  slliw        s9, s3, 26
                  addw         s2, zero, a6
                  remw         s9, s6, a1
                  srliw        zero, sp, 31
                  addw         a1, s1, tp
                  srlw         t3, s4, s6
                  divw         t3, tp, t5
                  sraw         s7, t5, t3
                  divw         a6, a0, a2
                  divuw        t3, a2, t1
                  srlw         zero, s5, a3
                  mulw         s11, a5, sp
                  sraw         a2, t3, t2
                  addiw        a0, s6, -847
                  addw         s7, s9, s1
                  sllw         t1, t0, s9
                  divw         s5, a2, gp
                  srlw         a1, s3, a5
                  remw         sp, gp, t5
                  srliw        sp, a0, 18
                  sllw         s3, t3, t4
                  sllw         a5, s10, sp
                  divw         s6, t4, tp
                  slliw        a5, a5, 28
                  slliw        t2, s5, 9
                  addw         t0, s11, zero
                  srlw         t2, a2, a5
                  sllw         zero, zero, ra
                  sraiw        s11, s10, 17
                  subw         a5, s10, t6
                  srlw         t1, ra, a2
                  addw         s5, s9, a6
                  addw         a7, sp, a4
                  sraiw        s0, s7, 25
                  subw         s3, s4, s11
                  remuw        t0, a5, a4
                  subw         s4, s1, t0
                  sraw         t4, a5, t6
                  remuw        a1, t4, a0
                  divw         a0, ra, t2
                  addiw        a0, s8, -599
                  addiw        s5, a5, 698
                  addw         s6, s10, a4
                  mulw         a2, t2, t3
                  subw         gp, a0, s0
                  remw         ra, s11, s1
                  addw         s5, s7, t0
                  mulw         t0, a1, s5
                  addw         t3, a1, s0
                  remuw        ra, t6, t4
                  sllw         t1, s11, t4
                  divuw        t0, ra, gp
                  remuw        s5, a7, s4
                  remw         s5, t6, s1
                  sllw         s4, tp, a5
                  divw         a7, s5, t5
                  sraiw        s2, s6, 25
                  mulw         s4, s1, tp
                  addw         s3, ra, s3
                  sraw         s0, s8, a3
                  sraiw        a3, t0, 6
                  slliw        a5, a2, 25
                  srlw         t6, t0, t3
                  sraw         a4, a2, s7
                  remw         s6, s10, t5
                  sraw         t6, s1, t5
                  addw         a2, s9, a7
                  sraw         s3, s9, t5
                  mulw         s6, a2, s3
                  slliw        a0, s6, 9
                  divuw        s1, s6, tp
                  subw         s3, s7, s8
                  remuw        t6, t1, s1
                  sllw         s9, a2, tp
                  subw         a6, t6, t2
                  remuw        s5, t3, s8
                  srliw        a0, t3, 11
                  subw         s2, zero, tp
                  divuw        s5, zero, s4
                  srliw        t6, s3, 15
                  subw         s6, tp, t5
                  sraw         s0, a6, a4
                  addw         a0, a7, t5
                  sraiw        t5, a2, 20
                  srlw         t5, s7, gp
                  mulw         a2, sp, t4
                  sraiw        ra, a0, 7
                  mulw         a2, t0, a0
                  divw         t1, a7, s11
                  remuw        s11, t0, s1
                  slliw        t2, t3, 18
                  srlw         a1, t4, ra
                  divuw        a0, s0, a6
                  mulw         a6, t1, a6
                  addw         a6, a5, t6
                  la           s2, sub_3
                  remw         sp, t1, zero
                  remw         zero, a6, t3
                  addi         s2, s2, 261
                  srlw         t1, a6, s6
                  mulw         s6, tp, t1
                  divw         zero, a3, tp
                  bge          t1, a5, sub_2_j4 #branch to jump instr
                  addw         t1, t4, s2
sub_2_j4:         jalr         gp, s2, -261 #jump sub_2 -> sub_3
                  divuw        ra, s2, t4
                  sraw         s7, a2, zero
                  remw         t0, t1, s7
                  divuw        a0, s7, s6
                  sraw         t4, s9, a4
                  remw         gp, s1, t1
                  addw         t6, s6, sp
                  sraw         s3, s4, s7
                  divuw        s6, s10, t5
                  subw         t3, t0, s8
                  remuw        a7, s3, s5
                  addiw        s11, ra, 1764
                  divuw        s11, s0, s1
                  slliw        t5, t5, 18
                  remuw        s2, s7, s6
                  subw         s4, a4, s6
                  srlw         s3, s8, s2
                  mulw         ra, t0, s3
                  slliw        a2, a4, 15
                  addw         zero, s7, ra
                  remw         t3, s2, sp
                  srliw        t1, s6, 7
                  addw         t4, s3, a2
                  srliw        ra, sp, 2
                  slliw        t4, s5, 12
                  srliw        a2, t2, 29
                  slliw        s5, s1, 16
                  addiw        s9, zero, -55
                  divuw        a3, s5, s8
                  addiw        a3, t2, 1760
                  remw         gp, sp, t2
                  sllw         s5, ra, a3
                  divuw        s2, t2, a2
                  srliw        s5, s2, 13
                  addw         s4, ra, s10
                  divw         t3, t5, t6
                  srlw         gp, s9, a3
                  addw         s4, a2, s9
                  divw         t0, s0, a3
                  addw         s4, a5, a4
                  addiw        t1, s8, -1679
                  remuw        a1, a2, a3
                  sraiw        sp, t0, 27
                  addw         a6, t0, gp
                  addi         s9, zero, -6 #init loop 0 counter
                  srlw         a0, s4, s4
                  subw         t3, zero, a7
                  addiw        a4, s7, 622
                  addiw        s6, t0, 1112
                  divuw        s5, gp, a4
                  remw         s0, t1, s6
                  sllw         s1, s6, t2
                  divuw        s5, t3, s8
                  addi         t1, zero, 10 #init loop 0 limit
                  addiw        gp, a7, -1847
                  addiw        t3, gp, -1645
                  slliw        s0, t4, 22
                  divuw        a2, s3, a6
                  subw         ra, s9, s1
                  subw         t3, s0, t5
                  srlw         s0, s10, s6
sub_2_42_0_t:     remw         t0, s10, a5
                  mulw         t2, zero, a3
                  divuw        ra, a3, s11
                  srlw         s2, t0, s0
                  sllw         s4, t3, gp
                  subw         sp, a3, ra
                  remw         a4, s11, s8
                  addi         s9, s9, 8 #update loop 0 counter
                  subw         t0, s5, t2
                  addw         sp, a7, t3
                  remw         s11, a3, s7
                  beq          s9, t1, sub_2_42_0_t #branch for loop 0
                  srliw        s11, a7, 3
                  addiw        gp, t4, -1258
                  remuw        a0, t3, a1
                  addiw        a3, sp, -845
                  mulw         t2, ra, s8
                  subw         s3, a7, sp
                  addw         s9, s5, s0
                  sraiw        s3, a3, 19
                  srlw         t5, s8, gp
                  slliw        s4, s8, 4
                  divw         s7, s11, s11
                  slliw        a4, a7, 31
                  sllw         zero, t5, s7
                  addw         sp, t0, a1
                  remw         a7, ra, t0
                  addiw        t1, s8, 1147
                  divuw        t4, s2, s5
                  slliw        s0, a4, 22
                  srliw        s11, a0, 17
                  remw         s0, s7, s0
                  divw         a2, s11, a7
                  subw         t5, a3, s4
                  sraw         a1, s6, s8
                  divuw        s0, s4, t5
                  mulw         a1, s0, a7
                  slliw        a4, a0, 27
                  divuw        s3, s10, t5
                  slliw        s5, tp, 1
                  slliw        s0, tp, 4
                  sllw         s5, s3, a0
                  slliw        a1, t5, 11
                  divw         t6, a6, t6
                  remw         t4, s6, s6
                  addw         zero, a1, gp
                  divuw        s5, a5, s7
                  divuw        s3, t3, a7
                  divuw        sp, a1, t6
                  srliw        a1, a5, 2
                  sraiw        s0, a7, 1
                  slliw        t5, zero, 30
                  divw         s7, t5, a2
                  divuw        ra, s0, s7
                  divw         s6, gp, t3
                  remw         a2, s1, a7
                  divw         t3, s5, s5
                  srlw         s11, t2, s4
                  srlw         gp, a3, ra
                  sllw         s7, gp, s1
                  sraw         t5, zero, a4
                  divuw        a3, s0, t3
                  sraw         s11, s9, s1
                  remuw        t0, s11, zero
                  subw         a6, t6, s7
                  srliw        sp, tp, 7
                  divw         t5, a2, s0
                  sraiw        t1, s10, 27
                  mulw         t6, t4, s5
                  divw         a6, t3, a6
                  addw         t4, s0, a1
                  sraiw        s3, a6, 20
                  divuw        a2, s1, a5
                  mulw         t3, tp, s8
                  sraiw        s11, s3, 22
                  remw         s11, s0, a6
                  divw         s1, s5, t0
                  slliw        a4, a3, 12
                  sraw         t0, a1, a4
                  sllw         a0, s4, sp
                  subw         gp, a1, s10
                  addiw        t2, s10, 131
                  srliw        s11, t4, 6
                  remuw        a1, s10, a3
                  divw         s5, t1, s4
                  divuw        t6, t4, a2
                  srlw         t5, s7, gp
                  mulw         t2, s6, a0
                  srliw        t4, a1, 19
                  mulw         s3, a4, t0
                  srlw         t6, a1, s8
                  sllw         s1, a3, a1
                  mulw         t4, s6, s8
                  remuw        t3, t0, s10
                  divuw        a0, t4, s0
                  remuw        t3, s7, s11
                  addw         t2, s2, ra
                  srliw        s7, s8, 19
                  slliw        a0, s6, 12
                  sraiw        s11, t0, 19
                  divw         a0, s1, t2
                  subw         t1, s9, s0
                  mulw         a2, s8, t3
                  remuw        a5, s11, ra
                  divuw        zero, a2, a1
                  sraiw        gp, t5, 23
                  addiw        ra, t3, 697
                  sraiw        s0, s6, 21
                  srlw         ra, a5, a6
                  srliw        s1, gp, 12
                  sraiw        a4, a4, 12
                  sraiw        ra, s9, 1
                  mulw         s0, t5, s2
                  sllw         t1, a7, s5
                  addiw        zero, t6, -1177
                  mulw         s11, s5, a4
                  srliw        s2, s11, 4
                  remuw        s3, t4, s5
                  divw         a7, s8, s9
                  remw         zero, t1, t3
                  addw         sp, sp, a4
                  addiw        s2, t1, -1294
                  sllw         t2, a4, t6
                  divw         a4, t4, t5
                  divw         s5, tp, t2
                  remuw        t2, s7, a2
                  mulw         zero, s6, s11
                  sraiw        t1, gp, 2
                  addiw        t0, sp, -1537
                  subw         a4, t0, a5
                  sraw         t4, t4, t1
                  sllw         t1, t0, ra
                  addw         s5, a5, s9
                  remw         t3, a5, s1
                  addiw        s4, a1, 1265
                  remw         t5, t2, t4
                  subw         t4, zero, s10
                  divuw        t2, s0, s11
                  mulw         ra, s6, s7
                  sraiw        s9, s3, 27
                  divuw        s9, t3, a5
                  srliw        t2, s5, 26
                  srlw         t1, t6, a7
                  remw         t0, t6, s5
                  srlw         t1, a6, t0
                  sraw         t0, t3, t4
                  divuw        a5, t6, s8
                  sllw         s9, s1, t0
                  sraiw        a2, sp, 7
                  divw         s7, s11, t6
                  addiw        s9, t0, -705
                  srlw         sp, s10, gp
                  slliw        a2, s11, 19
                  remuw        s11, s11, t1
                  slliw        a7, zero, 15
                  srliw        s11, s4, 8
                  srliw        zero, s6, 4
                  addiw        s2, t4, 1278
                  mulw         a1, a5, s10
                  srlw         s3, s3, t1
                  srliw        a1, s4, 23
                  sraw         t5, s10, s2
                  sraiw        s0, s1, 9
                  divw         s2, s3, s3
                  divuw        a7, a2, t4
                  remuw        t5, s6, a0
                  mulw         s7, t0, s0
                  addw         s6, a5, s2
                  mulw         t3, s1, t5
                  sraiw        s6, a6, 20
                  addiw        s3, t0, -1854
                  divw         s6, t3, a4
                  sllw         t6, t3, t6
                  srliw        t4, s0, 15
                  addiw        t5, a3, -311
                  sraw         a6, a3, s7
                  subw         s7, t4, t3
                  sraw         a1, t6, sp
                  remuw        a6, t4, t4
                  srlw         t4, s1, s2
                  slliw        zero, t2, 2
                  slliw        t6, a7, 6
                  divuw        a3, s1, s0
                  sraw         a0, tp, s9
                  slliw        t6, a1, 27
                  addw         ra, s7, t4
                  mulw         ra, t0, s2
                  mulw         s3, t0, t3
                  addiw        s6, sp, -692
                  remw         s11, s1, s4
                  subw         s11, zero, ra
                  remuw        zero, a3, s6
                  subw         t2, a5, t6
                  srliw        a0, gp, 16
                  sraiw        a5, a5, 9
                  srliw        t3, s3, 0
                  remw         s11, t2, a0
                  divuw        t6, a7, a5
                  divw         s2, t3, s0
                  subw         a7, a2, t4
                  srliw        a0, a3, 24
                  mulw         ra, a3, s2
                  remw         s9, a5, t0
                  mulw         a5, sp, s6
                  sraw         s1, t4, t5
                  divw         gp, a6, zero
                  slliw        a2, a6, 28
                  divw         t5, s9, a1
                  slliw        s3, a1, 13
                  slliw        zero, a2, 23
                  slliw        t0, t4, 19
                  remuw        s6, sp, s5
                  addiw        s1, tp, 837
                  sraw         s1, a7, sp
                  srliw        s1, gp, 21
                  divw         s4, t4, a5
                  srlw         t4, s10, s3
                  sraiw        a7, t1, 3
                  addw         a2, a7, t0
                  mulw         s2, ra, t2
                  addw         ra, s5, t2
                  addw         s0, zero, zero
                  remuw        s6, t3, s6
                  sraw         a0, t5, a4
                  divw         s5, sp, t2
                  sraiw        s2, s3, 28
                  mulw         t0, s2, t3
                  remw         a4, s2, a3
                  remuw        s3, a0, s2
                  divuw        s2, s7, gp
                  remuw        ra, tp, ra
                  mulw         zero, t6, a0
                  remw         ra, a1, s11
                  remuw        s9, s2, t2
                  mulw         ra, t0, a5
                  addiw        t5, s11, 354
                  remuw        t3, gp, t6
                  sllw         t5, ra, s3
                  srlw         ra, gp, s5
                  remw         a4, a6, t4
                  mulw         s0, ra, t6
                  divuw        a1, tp, sp
                  slliw        s3, s2, 2
                  srlw         gp, s4, s7
                  divuw        a2, s8, t4
                  divuw        t6, a0, t3
                  remuw        s2, t0, a6
                  mulw         s1, s4, a1
                  sraiw        s2, t1, 29
                  remuw        s0, s8, s0
                  sraiw        t4, t0, 13
                  divw         a7, t3, s7
                  remuw        s4, s3, ra
                  divw         a5, t5, a2
                  sraiw        sp, t5, 9
                  remw         a6, sp, s5
                  srliw        s1, t3, 26
                  subw         s6, s1, s3
                  srlw         s3, t2, s11
                  srliw        t2, a4, 24
                  divw         s4, s8, t2
                  sraiw        gp, s6, 15
                  srlw         a7, s10, t5
                  addw         t5, a1, s0
                  srliw        a7, t0, 30
                  divuw        s5, a2, a2
                  sraiw        s5, tp, 27
                  addw         t5, s4, zero
                  sraw         t6, s0, a3
                  sllw         s0, t4, a7
                  srliw        t5, s3, 15
                  srlw         a3, gp, s5
                  srlw         t1, a6, s4
                  sraw         a1, zero, t1
                  sraw         t3, a0, a2
                  divuw        t1, a1, s0
                  addw         s3, s8, s8
                  addiw        a0, s7, 1140
                  addiw        t6, s7, -1794
                  srliw        t5, t2, 24
                  remuw        zero, a6, a2
                  remuw        a3, s8, a1
                  subw         zero, tp, t2
                  sraiw        t3, s0, 18
                  remw         t5, a4, t6
                  sraiw        t3, a2, 10
                  sllw         gp, a5, a2
                  srliw        a1, zero, 22
                  remw         t3, s2, t6
                  sllw         gp, a6, a5
                  addw         s6, s4, t2
                  divuw        t5, a4, t5
                  addw         t0, t3, s9
                  sraiw        t2, t0, 0
                  divuw        a0, a2, sp
                  remw         s3, tp, s8
                  srliw        s6, s3, 29
                  srliw        ra, a1, 17
                  sllw         zero, t0, t5
                  sllw         t0, a1, s6
                  sraw         a2, s5, s6
                  sraiw        a1, t0, 10
                  slliw        a4, s1, 24
                  mulw         t6, gp, zero
                  addiw        s5, tp, 1554
                  addw         t3, a5, s2
                  srlw         t1, gp, a6
                  divw         s9, a6, s10
                  srliw        ra, s2, 14
                  srlw         t3, t0, a7
                  addiw        s11, tp, -233
                  srliw        a1, sp, 19
                  srliw        ra, s8, 1
                  divuw        a4, s3, s1
                  sllw         t5, a1, s0
                  addw         a1, s9, tp
                  sllw         t4, sp, t4
                  remuw        s7, t5, tp
                  sllw         s11, ra, t1
                  remuw        s11, s3, a5
                  divw         s2, s7, s11
                  slliw        s0, s11, 1
                  subw         a0, sp, t2
                  subw         t2, ra, a7
                  addw         a0, s1, t0
                  slliw        a1, s1, 1
                  remw         s2, a2, s5
                  remuw        s7, s8, s6
                  divw         a4, t5, s4
                  divuw        a0, sp, s3
                  divuw        a0, s4, t5
                  sraiw        ra, t4, 30
                  divuw        t3, s11, s7
                  remuw        s11, a7, s8
                  slliw        s2, a1, 21
                  sllw         a4, tp, s7
                  srlw         a0, gp, t2
                  remw         a5, t4, a7
                  sraw         a1, s11, a6
                  srlw         t3, t6, a3
                  subw         s2, gp, a0
                  slliw        s3, s5, 30
                  addiw        s7, t3, -953
                  subw         t0, s9, s9
                  divuw        t0, t0, s3
                  srlw         s9, ra, t4
                  srliw        a3, s9, 10
                  slliw        s0, a1, 11
                  srliw        t4, s7, 0
                  slliw        sp, s7, 9
                  srliw        s1, a5, 9
                  mulw         zero, a4, s5
                  remw         a4, s2, a2
                  remuw        zero, t0, zero
                  sllw         s5, a3, t5
                  divw         a6, t4, s6
                  srliw        a0, t6, 31
                  addw         t2, tp, t6
                  sraw         s9, s5, s2
                  addiw        t2, ra, 245
                  sllw         sp, a5, a0
                  remw         s2, t0, a7
                  srlw         s6, t6, s5
                  divw         a3, a5, t2
                  addw         s11, t0, a1
                  remuw        a4, s11, s2
                  divuw        a0, t6, a3
                  divuw        s0, a0, sp
                  sraiw        s6, a1, 2
                  srliw        s5, a2, 23
                  srliw        s2, s3, 31
                  divw         t0, tp, s9
                  sllw         t4, s9, s9
                  slliw        s0, a7, 25
                  addiw        t4, t6, -1914
                  divuw        gp, a1, zero
                  slliw        a7, t3, 29
                  addw         s9, s3, zero
                  remuw        s4, t6, a6
                  subw         a2, t6, s11
                  sraiw        a3, a1, 20
                  remw         sp, a4, s9
                  subw         s0, a0, s7
                  slliw        s3, t0, 21
                  divw         s2, t2, s4
                  divw         s5, a4, t6
                  subw         gp, a0, gp
                  slliw        a2, a4, 24
                  remw         a1, a2, a5
                  mulw         t2, a6, s5
                  subw         sp, t0, s2
                  sraiw        a4, s9, 29
                  addw         t2, a4, a1
                  remw         t4, gp, zero
                  remw         t4, a7, ra
                  sraw         s1, s11, s1
                  divuw        a2, t4, s3
                  sllw         ra, s2, t0
                  remw         a2, s6, t3
                  divw         s3, s11, s10
                  remuw        a1, s8, a0
                  slliw        sp, t6, 1
                  addiw        t3, s2, -671
                  subw         a5, s5, a0
                  divuw        s6, s11, s6
                  addiw        s3, a3, 1999
                  remw         s3, s10, a2
                  mulw         a7, gp, s2
                  remw         t5, t4, sp
                  divw         zero, a0, a1
                  remuw        s5, t0, s2
                  divuw        a2, a1, s9
                  addw         a1, t4, a5
                  sraiw        t1, s4, 5
                  srliw        s4, t3, 0
                  srlw         zero, s10, gp
                  sraw         a7, s1, a4
                  divuw        s3, a4, a2
                  addiw        a7, a7, -200
                  remuw        s0, zero, s7
                  sraiw        s11, zero, 5
                  addw         t2, t2, a0
                  divuw        ra, s4, s2
                  divw         ra, t3, a2
                  sraw         a6, t3, a7
                  srliw        a2, s5, 6
                  sllw         s6, s3, a7
                  addiw        s3, a6, -1320
                  divuw        ra, s6, s7
                  mulw         ra, s4, t1
                  remw         a6, s2, a6
                  divw         a4, a1, a5
                  subw         a5, ra, t1
                  mulw         zero, s9, t4
                  sraiw        gp, t0, 30
                  srlw         s7, t0, tp
                  subw         t1, s10, t0
                  slliw        sp, a4, 13
                  sllw         s6, a3, t2
                  addiw        a0, a4, -150
                  mulw         s7, s10, a6
                  mulw         t2, a7, a2
                  srliw        s6, t4, 7
                  sllw         t0, a1, s11
                  srliw        a7, t2, 31
                  addiw        s7, t3, 1695
                  slliw        a7, s1, 29
                  addiw        a7, s2, -1927
                  slliw        a3, s11, 10
                  sraw         s1, a5, zero
                  sraw         t6, a1, s8
                  la           t1, region_1+1661 #start load_store_instr_stream_2
                  lh           gp, -5(t1)
                  la           t2, region_1+1538 #start load_store_instr_stream_1
                  sd           a1, 22(t2)
                  sh           s3, 8(t2)
                  la           a7, region_1+1855 #start load_store_instr_stream_0
                  sh           t5, -40(t2)
                  lh           t6, -139(a7)
                  lb           s5, -8(t1)
                  sb           a0, 13(t1)
                  lhu          s1, -77(a7)
                  lbu          a6, 18(t2)
                  sh           s0, 24(t2)
                  sb           s10, 38(a7)
                  sh           a5, -32(t2)
                  lbu          a5, -129(a7)
                  lbu          zero, 32(t2)
                  lb           t0, -60(a7)
                  lh           a1, -14(t2)
                  lhu          a5, -11(t1)
                  sb           s1, -79(a7)
                  lbu          zero, -1(t2)
                  sb           t0, -123(a7)
                  lh           s2, 53(a7)
                  sb           a4, -4(t1)
                  lbu          s2, -43(t2) #end load_store_instr_stream_1
                  lbu          s7, -10(t1) #end load_store_instr_stream_2
                  sh           s7, 45(a7) #end load_store_instr_stream_0
                  srliw        sp, t3, 16
                  sllw         s6, s5, s11
                  srlw         s6, t4, s6
                  srliw        t6, s1, 10
                  subw         ra, s2, a0
                  remuw        gp, a4, t1
                  divuw        s6, a4, s0
                  sllw         a1, t1, s9
                  srliw        t2, t3, 9
                  remw         ra, s5, s7
                  mulw         a3, a4, zero
                  divuw        zero, a4, t2
                  slliw        t3, s3, 12
                  sllw         a5, s6, s8
                  sllw         t5, s11, t5
                  srliw        s11, a6, 3
                  remuw        s11, s8, s3
                  divuw        s9, s0, a7
                  addiw        t3, gp, -365
                  remuw        sp, ra, a7
                  srliw        a1, s2, 3
                  divw         zero, a4, s1
                  divw         s6, a4, s8
                  addiw        t5, ra, -1709
                  divuw        t1, s5, tp
                  mulw         t0, t0, t3
                  srliw        a6, t3, 23
                  subw         s5, t5, s1
                  slliw        t0, s4, 25
                  remuw        a4, s8, a4
                  sraw         t5, a5, t0
                  divw         s5, ra, tp
                  mulw         s7, s1, s0
                  remw         s11, s10, t6
                  addw         s3, t5, a7
                  divuw        a2, s3, ra
                  mulw         t5, s9, zero
                  addiw        t2, t2, -579
                  divuw        t1, a0, t5
                  slliw        a5, s3, 11
                  subw         t0, s8, t3
                  slliw        s11, s6, 13
                  slliw        gp, sp, 12
                  addiw        a3, zero, -1215
                  addiw        t4, s10, -1379
                  slliw        t6, s5, 29
                  remuw        ra, s2, s9
                  srliw        s4, s10, 22
                  sllw         a3, sp, s9
                  addw         a6, tp, ra
                  addw         a4, t3, s2
                  slliw        ra, a5, 2
                  srliw        a5, a6, 12
                  sraiw        t4, s5, 9
                  remuw        a3, s3, s4
                  mulw         t6, t5, ra
                  remw         s1, s11, s11
                  sraiw        s1, a1, 7
                  divw         a4, s1, t2
                  addw         t1, t4, zero
                  remw         a7, s6, s9
                  divw         s5, t3, s1
                  divw         a4, s2, s4
                  srlw         a2, a7, s8
                  sllw         s7, a7, a2
                  addiw        s1, s4, -1568
                  slliw        a0, s10, 22
                  divw         s0, s7, t2
                  srliw        s5, s0, 10
                  addw         t6, s7, a0
                  divuw        a2, s1, s0
                  remw         a6, s7, sp
                  mulw         s9, tp, a2
                  srlw         t2, s5, s0
                  mulw         t2, s11, gp
                  mulw         a3, s4, t1
                  remw         a3, t2, t6
                  slliw        s6, a2, 15
                  sraiw        t2, a0, 0
                  addw         a0, t1, a1
                  subw         sp, t4, t2
                  srlw         s2, t2, s5
                  subw         t1, s0, a6
                  mulw         a3, a6, a3
                  slliw        sp, a0, 20
                  divuw        t3, a7, t3
                  addiw        ra, t0, 824
                  divw         t3, a5, a7
                  sraw         t2, t0, s9
                  sllw         s3, s4, s11
                  divw         a6, s9, gp
                  srliw        a2, s5, 30
                  divw         s2, a1, a4
                  addiw        t4, a3, -323
                  divuw        t1, s7, s1
                  remuw        a6, t4, tp
                  remw         a3, s4, t3
                  sraw         gp, a6, t3
                  sllw         t3, s4, a7
                  sraw         a2, s3, t3
                  remw         a6, s4, t0
                  divw         sp, a0, s11
                  sraw         s3, a0, sp
                  slliw        a3, tp, 17
                  divuw        a6, gp, s7
                  sraiw        s11, a0, 18
                  srliw        t1, sp, 14
                  subw         a3, t3, a5
                  sraw         s9, a6, a1
                  addw         t4, s7, tp
                  sllw         s5, t5, t3
                  divuw        a1, t6, s5
                  srliw        a3, t2, 28
                  remw         s7, a2, a6
                  divuw        s0, s0, a7
                  divw         s4, t0, t5
                  sraw         gp, t5, a0
                  sraiw        a3, t2, 13
                  slliw        t0, a6, 22
                  srlw         sp, a6, a4
                  divw         s0, tp, s4
                  slliw        s2, zero, 11
                  srlw         t5, a7, a0
                  mulw         s4, t1, s6
                  mulw         s0, a5, s11
                  remuw        s5, s2, s6
                  srliw        ra, t1, 7
                  addiw        t1, s0, -20
                  slliw        ra, a4, 30
                  sraw         t6, a5, t2
                  sllw         s4, s3, t2
                  addiw        a4, s4, -1656
                  slliw        zero, s4, 12
                  sllw         t1, s5, t0
                  addw         a1, s7, t1
                  srlw         a1, t1, t2
                  subw         s7, t1, t3
                  divuw        a6, s9, s9
                  sraw         t2, s11, t2
                  mulw         t2, s7, a6
                  srliw        ra, ra, 1
                  remw         a4, ra, a3
                  addiw        s6, s1, 142
                  divw         s0, s11, t2
                  addw         s6, s3, s1
                  sraw         s11, a1, a4
                  mulw         a0, s10, t4
                  remw         a6, s8, s7
                  sllw         t6, s11, zero
                  srlw         s1, t6, a4
                  remw         s2, s8, s11
                  mulw         s4, t1, s3
                  divw         a2, t1, s1
                  slliw        s5, a1, 31
                  srliw        s7, s6, 17
                  subw         gp, s2, s0
                  addiw        s6, s8, 1503
                  divw         s3, sp, a4
                  addw         s11, a7, sp
                  srliw        a2, s2, 12
                  srliw        a3, s5, 8
                  subw         s9, t3, s7
                  addw         t6, gp, s9
                  sraw         a4, a6, a2
                  sllw         a3, a1, sp
                  remw         t3, t4, a3
                  mulw         s5, s0, s7
                  srliw        s3, tp, 22
                  srliw        t1, t2, 28
                  sllw         s11, t5, a2
                  subw         s11, t5, s0
                  sllw         a4, a0, s11
                  divw         s4, a0, s6
                  slliw        ra, t1, 10
                  srliw        a2, s10, 12
                  divuw        a5, s3, s5
                  remuw        a1, t2, t4
                  slliw        s7, zero, 6
                  sraiw        a0, t1, 2
                  mulw         t2, t4, s3
                  divuw        s3, s10, s4
                  remuw        zero, a4, zero
                  la           s6, amo_0+40 #start riscv_amo_instr_stream_2
                  amomin.d.aq   a3, t0, (s6)
                  srlw         s3, s1, a0
                  amoswap.d     s3, t3, (s6)
                  addiw        a6, a6, 569
                  amoxor.d      t3, a0, (s6)
                  sraiw        s5, tp, 5
                  amominu.d.aq  s2, s6, (s6)
                  amoor.d       a3, t2, (s6)
                  amominu.d.aq  s3, s8, (s6)
                  remuw        a3, ra, a3
                  amomaxu.d.rl  a0, s11, (s6) #end riscv_amo_instr_stream_2
                  divw         s4, gp, t2
                  remuw        zero, t5, s2
                  remw         t6, s9, a5
                  addiw        t2, ra, -901
                  subw         s7, t4, t4
                  divuw        t6, s9, t6
                  sraiw        zero, t3, 19
                  sraiw        s6, t4, 2
                  remw         s5, a4, zero
                  addw         s9, s0, a3
                  divuw        a2, s9, t4
                  remw         s9, zero, t3
                  sraw         sp, s9, gp
                  sllw         t3, t4, t1
                  srliw        a1, a4, 21
                  sraiw        t6, t5, 3
                  remuw        t0, s6, a3
                  remuw        s5, s7, a6
                  divw         sp, gp, a6
                  divuw        t3, t2, s1
                  addw         gp, a6, s1
                  divw         zero, a5, s8
                  divw         s7, s1, s2
                  remuw        s4, a0, s4
                  sllw         ra, ra, a4
                  addiw        s5, s11, 435
                  sllw         a6, s4, gp
                  divuw        a6, s9, s8
                  sllw         t4, s9, a6
                  srlw         a4, s3, a2
                  mulw         s2, a5, s5
                  srliw        t3, tp, 15
                  sraw         s4, t0, s11
                  addiw        gp, s3, 437
                  mulw         a5, s9, s2
                  sraw         sp, s8, t4
                  subw         s0, t2, t4
                  sllw         zero, s7, t2
                  srlw         s0, s2, a7
                  sraw         s5, t1, s2
                  slliw        s0, sp, 25
                  mulw         t6, s6, zero
                  sraw         a6, t6, a3
                  remuw        s11, t2, s1
                  addw         s2, s5, s11
                  divw         s2, s6, ra
                  mulw         a0, a5, s3
                  sraw         s3, a2, gp
                  remw         sp, s7, a6
                  slliw        a2, ra, 0
                  srlw         t1, s7, a5
                  sraw         a4, a6, sp
                  divuw        a7, s8, t4
                  subw         t6, a6, t2
                  remw         t1, a4, a5
                  mulw         s5, t6, t4
                  remw         a1, t4, sp
                  subw         sp, s6, t2
                  addw         a7, t2, a2
                  divuw        s9, a6, gp
                  sraw         s4, gp, a3
                  srlw         s7, s3, s9
                  divuw        s3, a7, a0
                  slliw        t4, ra, 18
                  srliw        a6, t5, 16
                  remuw        s1, s9, a0
                  slliw        t5, t0, 6
                  remw         a4, t2, ra
                  addw         t4, a3, ra
                  sraw         t2, t5, s1
                  sraiw        s4, a4, 2
                  remw         t0, s5, a4
                  sraw         s2, t1, s10
                  sllw         sp, t3, a7
                  sraw         ra, t6, tp
                  mulw         a5, s2, s11
                  remw         s3, sp, t5
                  divw         ra, t2, ra
                  addw         s4, a7, t6
                  addw         t2, sp, t2
                  slliw        t0, s6, 13
                  sllw         s4, s3, t6
                  sraw         s6, t1, s11
                  remw         a4, sp, ra
                  sraw         t6, a5, s3
                  divuw        s1, a0, t0
                  srlw         s7, t6, s9
                  subw         t4, t3, a3
                  subw         s2, s5, t4
                  addw         t1, t2, s8
                  divw         s7, a4, a5
                  divw         s0, a6, ra
                  sllw         s4, t2, s9
                  srlw         a3, t3, sp
                  remuw        zero, s2, s5
                  sraw         s3, a6, a4
                  divuw        t4, s9, s7
                  sllw         s5, t3, s0
                  srliw        s3, gp, 11
                  srliw        a6, s2, 28
                  divw         s7, a5, a4
                  remuw        s2, s8, a6
                  srliw        t5, ra, 12
                  divuw        t4, s3, tp
                  addw         a4, t4, s2
                  sraiw        t5, a7, 21
                  sraiw        s4, s9, 22
                  mulw         a6, a1, s5
                  mulw         ra, ra, t2
                  mulw         s6, s6, a3
                  sraiw        t4, s7, 0
                  sraiw        a7, s11, 18
                  slliw        a3, s1, 27
                  sraiw        s3, s11, 9
                  subw         s3, s4, a5
                  srlw         s4, sp, s1
                  srliw        a0, ra, 23
                  srlw         a0, a2, t4
                  sllw         t2, a2, s7
                  subw         ra, t5, s5
                  remuw        a3, t1, s2
                  remuw        s3, ra, zero
                  subw         s4, s4, s4
                  remw         t4, s1, a4
                  subw         t4, t0, a3
                  slliw        t2, s8, 4
                  subw         a7, gp, t3
                  srliw        a6, t3, 16
                  mulw         s11, t0, t5
                  sllw         s2, ra, s3
                  mulw         s6, a4, s3
                  sllw         s9, s4, t2
                  divw         s5, a4, t0
                  divw         a2, s9, a7
                  addiw        gp, t6, 834
                  mulw         sp, sp, s2
                  subw         s11, s3, t0
                  remuw        t6, gp, t1
                  subw         s4, sp, zero
                  divuw        zero, s11, a1
                  addiw        s5, a6, -1717
                  sraiw        a7, s7, 16
                  subw         s6, ra, t2
                  addiw        sp, s2, 1376
                  remw         s11, s11, s8
                  sraw         t0, a0, t2
                  srliw        t0, a6, 14
                  remw         a0, s9, t2
                  addw         sp, a7, s9
                  srlw         s5, t3, tp
                  addiw        t4, a4, 279
                  divuw        t6, sp, t1
                  slliw        a0, t0, 4
                  addw         a6, s8, ra
                  divw         t1, s5, s7
                  slliw        gp, tp, 2
                  sraw         t0, a6, a1
                  subw         s0, a3, s5
                  remuw        s4, s8, a4
                  sraiw        t4, tp, 23
                  sllw         t6, a7, s5
                  addiw        s3, s9, -1419
                  addw         a1, t1, s9
                  divw         a0, ra, t0
                  mulw         t4, tp, t6
                  srlw         s7, sp, s9
                  sllw         a5, a2, a0
                  sraiw        t6, a0, 21
                  sraiw        a3, s2, 28
                  srlw         s6, gp, s8
                  srlw         gp, a0, s10
                  addiw        a6, s3, 1906
                  subw         s4, gp, gp
                  sllw         a5, zero, s8
                  srlw         zero, a5, s8
                  remuw        a4, s2, s9
                  srlw         a4, s4, s1
                  divuw        t1, t0, t2
                  sraw         s6, s6, t1
                  addw         a4, s11, a0
                  sraiw        t6, t1, 19
                  remw         a0, s10, s0
                  remw         gp, a6, a1
                  addw         t3, t5, t6
                  divw         s4, t6, sp
                  subw         t3, a5, zero
                  mulw         t6, ra, s9
                  mulw         zero, a3, s1
                  sraiw        t2, s3, 18
                  divw         t3, gp, t1
                  subw         s0, sp, s0
                  sraiw        t3, t6, 22
                  slliw        gp, a1, 0
                  srliw        s2, a1, 27
                  mulw         a3, s7, a5
                  addw         ra, s5, a3
                  srlw         a2, t6, s4
                  srlw         a0, s6, a0
                  remw         a2, s8, gp
                  remuw        t2, s7, s8
                  divuw        s9, t6, ra
                  addiw        a0, t5, 830
                  sraw         ra, s2, s0
                  subw         s11, a4, s5
                  subw         gp, gp, a3
                  subw         s3, zero, t6
                  addiw        s2, s2, -1015
                  remuw        sp, s10, ra
                  addiw        t3, a2, -1593
                  subw         s6, s11, t6
                  addw         a6, a5, t0
                  addiw        a5, s5, -1974
                  slliw        gp, t4, 11
                  addiw        a2, tp, 168
                  subw         s5, s7, a1
                  slliw        s6, a6, 5
                  srlw         sp, s10, t2
                  srliw        t1, a5, 15
                  divw         a6, a2, a5
                  sraiw        zero, t0, 24
                  addiw        s0, s3, 1811
                  subw         a1, s0, gp
                  sraw         t6, a4, s1
                  divuw        t1, s8, a5
                  sraw         a7, t2, sp
                  remw         s6, t4, a1
                  sraiw        s7, tp, 14
                  addw         s3, a2, zero
                  srliw        sp, sp, 20
                  divw         a5, t3, a4
                  srlw         ra, s2, t0
                  srliw        s1, t5, 19
                  sraiw        s1, zero, 22
                  srlw         a1, t0, t3
                  divuw        t5, t1, s8
                  sraw         t4, t6, t6
                  addiw        t4, a0, 1119
                  mulw         t4, s11, a7
                  srlw         s6, s8, t3
                  addiw        s2, a7, 972
                  sraw         t0, gp, s1
                  divuw        t2, s1, a6
                  subw         s2, s8, s0
                  addw         t5, a2, t3
                  sraiw        t6, s5, 16
                  srliw        s2, s5, 31
                  slliw        s2, t4, 29
                  divuw        s11, a1, a1
                  sraw         s1, zero, a1
                  srliw        zero, s1, 9
                  srliw        s1, a1, 3
                  mulw         a6, tp, s6
                  sraw         s4, a0, s1
                  sraiw        s2, t0, 19
                  remw         zero, gp, s9
                  sraw         t2, t0, sp
                  srlw         t3, s7, s6
                  sraiw        t6, a1, 24
                  divuw        s11, s9, a2
                  subw         t5, s6, s0
                  remw         s4, a0, zero
                  divuw        s9, s2, s7
                  divw         s9, s4, a0
                  divuw        s9, s11, t5
                  sraiw        s9, s6, 6
                  sraiw        s2, s1, 23
                  remuw        a2, gp, a4
                  divw         a4, s10, t5
                  subw         s7, a5, s5
                  sllw         a1, s8, t5
                  remuw        t3, gp, t1
                  sllw         s1, t6, t1
                  srliw        ra, s5, 17
                  sllw         t4, s1, s9
                  remuw        zero, tp, s5
                  slliw        s1, t3, 31
                  sllw         a7, a6, s8
                  subw         s7, a6, t3
                  subw         a1, s1, s0
                  srliw        s6, s3, 25
                  sraiw        t6, tp, 4
                  remw         t3, s0, s6
                  sraiw        s4, s6, 22
                  sllw         a5, s9, t1
                  divuw        t5, t2, s6
                  srlw         t0, t3, ra
                  remw         a3, s11, tp
                  divw         a7, zero, zero
                  subw         s3, s8, zero
                  addw         t1, a5, tp
                  addiw        t1, s9, 1923
                  srlw         t2, a1, a6
                  divw         sp, a2, s11
                  divw         t3, a7, s0
                  remw         a3, t1, a1
                  remuw        a6, a7, tp
                  sllw         a3, s8, s4
                  srlw         a2, a2, t3
                  sraiw        a2, a7, 16
                  remuw        s7, t5, a7
                  srliw        a5, zero, 10
                  beq          a2, t3, sub_2_j3 #branch to jump instr
                  srliw        s2, s5, 20
                  mulw         zero, a7, a7
                  remw         a7, a7, s3
                  remuw        s9, t6, t5
sub_2_j3:         jal          gp, sub_3 #jump sub_2 -> sub_3
                  subw         a1, s2, t6
                  sraw         s6, s0, sp
                  divuw        s4, s3, s9
                  slliw        t4, s0, 6
                  addw         s9, t5, a6
                  srliw        t3, s0, 19
                  divuw        t4, a0, ra
                  addw         s1, s10, s3
                  addiw        zero, s4, 450
                  divw         zero, s2, t6
                  remw         t2, s5, s3
                  addiw        s2, sp, 41
                  slliw        t1, t2, 17
                  srliw        a0, s5, 16
                  subw         t0, sp, s11
                  subw         s6, a2, a2
                  srliw        t6, s6, 5
                  srlw         s2, s9, s11
                  sraiw        s2, t5, 27
                  addw         a1, zero, t2
                  srliw        a5, a4, 2
                  slliw        gp, a4, 19
                  subw         s2, gp, s8
                  srliw        ra, s4, 26
                  divw         ra, a2, s0
                  subw         s1, sp, zero
                  addiw        sp, s10, 1997
                  sraw         s3, a5, s2
                  srliw        a1, sp, 0
                  remuw        s0, s3, s4
                  slliw        t3, a0, 5
                  sraw         s2, s0, t2
                  remuw        a0, t6, t4
                  addiw        s3, a1, -355
                  addiw        s0, s8, -1908
                  divw         t1, a7, a3
                  addiw        a7, s5, 1678
                  divuw        t6, a1, gp
                  sllw         s3, zero, s4
                  sllw         t0, s0, gp
                  remw         a5, t1, s0
                  sraiw        zero, a5, 23
                  remuw        s9, sp, t6
                  slliw        t2, a5, 17
                  remw         t4, ra, gp
                  remw         a4, ra, s7
                  srlw         t3, t5, s9
                  remw         s11, s2, t6
                  divuw        t6, a3, a7
                  divuw        s5, tp, s11
                  addw         s0, sp, s5
                  divuw        s0, a3, s2
                  slliw        t2, a0, 0
                  mulw         s11, s8, s10
                  divuw        s1, a4, tp
                  sraw         a2, s1, a5
                  mulw         t2, t4, s5
                  slliw        s6, t3, 7
                  remuw        t5, ra, a6
                  srlw         s6, s5, a1
                  slliw        t4, t0, 18
                  srlw         s0, t5, a2
                  slliw        s6, t5, 31
                  addiw        a5, a0, 24
                  slliw        s2, t2, 1
                  srlw         sp, s4, t4
                  subw         t1, s5, s10
                  slliw        s9, t4, 25
                  remw         a3, s6, t3
                  subw         t6, t4, a5
                  divw         s4, t3, s6
                  srliw        s5, a2, 4
                  sraiw        t1, a5, 28
                  divuw        a7, t5, s11
                  remw         a7, s3, zero
                  mulw         a6, t5, t4
                  mulw         a0, gp, a4
                  sraw         t1, t3, a1
                  remuw        s11, s0, a5
                  sraw         sp, tp, t4
                  remuw        t1, s2, t5
                  srliw        s2, s11, 30
                  remuw        s11, s8, a1
                  slliw        s9, a5, 5
                  sraiw        s11, a2, 3
                  slliw        t4, t4, 12
                  sllw         s11, sp, t4
                  addiw        t5, t3, 94
                  mulw         a7, s8, s5
                  remuw        s4, a2, s2
                  slliw        t3, s4, 23
                  srliw        gp, s9, 4
                  srliw        t6, a3, 3
                  remw         t5, gp, s2
                  mulw         s9, t6, a4
                  sraw         a4, s3, a2
                  slliw        sp, s2, 19
                  remuw        a3, s10, s2
                  srliw        t2, s11, 16
                  subw         t0, a3, ra
                  subw         t3, a1, s7
                  remuw        t3, a7, s5
                  srlw         s2, gp, s8
                  remw         s6, sp, a3
                  addiw        s5, a3, 838
                  mulw         a6, t3, s9
                  mulw         a2, zero, t3
                  divw         s11, gp, s2
                  addw         t2, ra, a7
                  addiw        a1, gp, 736
                  addiw        zero, a6, -717
                  slliw        s1, s7, 27
                  sraiw        s6, s5, 23
                  divw         s2, a2, sp
                  slliw        zero, s0, 19
                  addiw        ra, sp, -912
                  remw         a4, s11, s2
                  divuw        s0, t6, s0
                  slliw        zero, s8, 30
                  srliw        a1, tp, 23
                  divw         ra, zero, a0
                  remw         ra, a1, ra
                  subw         gp, a4, t0
                  addiw        s2, t6, -108
                  addw         s6, s4, tp
                  remw         s2, gp, a0
                  srliw        gp, s11, 22
                  srliw        a2, s1, 16
                  sraw         t4, s5, t2
                  mulw         s0, s4, t2
                  addw         ra, t1, zero
                  addiw        t4, t3, 57
                  divuw        s7, t0, s9
                  remw         t0, t5, t0
                  addiw        a0, s6, -49
                  divuw        ra, t5, a0
                  sllw         s11, a6, zero
                  mulw         s0, tp, t4
                  subw         a4, sp, t6
                  mulw         a3, tp, t6
                  divuw        t6, s9, a0
                  mulw         a4, s6, a5
                  remw         ra, t6, ra
                  sraiw        a1, t3, 23
                  sraw         gp, zero, a2
                  slliw        s5, t6, 10
                  sraw         t6, zero, s1
                  divuw        sp, a4, s3
                  remw         t5, a7, a2
                  sllw         a0, a5, s8
                  divuw        a1, t1, gp
                  addiw        s4, ra, 1944
                  remw         a0, a4, a0
                  sraiw        s3, s8, 30
                  remw         sp, s7, t3
                  srliw        sp, s3, 15
                  addiw        s0, s6, 1831
                  slliw        s3, s5, 21
                  subw         s4, a7, a6
                  sraw         a1, sp, s0
                  divw         s0, s5, sp
                  remw         gp, s6, t3
                  subw         s3, t4, a3
                  sllw         a4, s5, a6
                  slliw        a2, t1, 9
                  addw         s0, s9, s6
                  sllw         t4, t0, t3
                  srlw         s5, s1, t4
                  sllw         t5, a3, a0
                  sllw         ra, s3, t3
                  addiw        t5, a1, 849
                  remw         zero, gp, a5
                  slliw        a5, gp, 29
                  subw         s5, s3, tp
                  addw         s4, s2, a1
                  divuw        t0, s6, t4
                  addw         s6, sp, s2
                  srliw        s2, a4, 19
                  divw         s3, a0, s10
                  addiw        t6, s6, 667
                  mulw         s1, s4, a1
                  mulw         s1, s4, s1
                  subw         s4, s10, s1
                  addw         s3, t3, t0
                  addw         t3, s7, t6
                  sraiw        a6, t1, 21
                  subw         t3, a0, a3
                  sllw         a3, s6, a0
                  divuw        t4, a6, s5
                  addw         s5, t2, s2
                  remuw        t4, s0, s4
                  remw         t5, t6, tp
                  srlw         a1, a1, a1
                  divuw        s4, s2, s4
                  remuw        s1, s8, a7
                  sraiw        a5, tp, 2
                  divuw        a3, a6, s2
                  srliw        t0, a6, 14
                  slliw        t2, a7, 23
                  addw         a1, t6, s3
                  sraw         s0, s9, a7
                  sraw         a0, s5, s0
                  sraw         a4, t2, sp
                  srlw         s6, a3, a0
                  remuw        s2, s11, t3
                  srlw         t5, s4, s3
                  slliw        zero, s5, 30
                  subw         s3, t2, t4
                  subw         t1, s4, a2
                  addw         t1, s4, sp
                  remuw        s1, sp, t3
                  remw         a0, a4, s5
                  sraw         a1, t0, t2
                  addw         s4, tp, s8
                  remw         zero, t0, a4
                  mulw         a4, a2, t1
                  srlw         s1, gp, a7
                  addw         a1, s0, zero
                  slliw        s6, t2, 21
                  slliw        a5, a2, 7
                  divuw        s4, s9, ra
                  sraw         t1, s11, t0
                  addw         a1, t5, s9
                  mulw         a0, t4, a0
                  sraiw        a6, s2, 27
                  slliw        a2, a3, 25
                  mulw         s3, t5, s1
                  sraiw        t4, t6, 27
                  sraw         a5, t4, s4
                  srliw        ra, a1, 9
                  subw         zero, s10, a7
                  sraw         t6, t3, s5
                  sllw         a4, gp, a3
                  srliw        s6, s1, 13
                  divw         a4, s1, s11
                  srlw         t0, a0, t6
                  slliw        s2, a5, 20
                  sraiw        t2, s6, 9
                  sraiw        a2, s3, 15
                  remuw        a3, a6, s10
                  subw         t1, s0, t5
                  mulw         gp, gp, t5
                  srliw        a3, s3, 16
                  srlw         a4, s9, s9
                  divw         t0, tp, s9
                  divuw        s0, sp, s10
                  addiw        t2, t4, -1310
                  subw         a3, a2, a6
                  slliw        s0, zero, 26
                  sraiw        ra, s11, 11
                  srlw         t0, a1, s9
                  srliw        t2, s5, 27
                  sraw         t5, a0, s1
                  sraiw        a7, s0, 24
                  addw         s2, a7, gp
                  subw         sp, t0, a5
                  addiw        t2, tp, -603
                  srliw        s5, sp, 3
                  remuw        s1, t5, t1
                  divuw        s5, tp, t5
                  subw         s4, s7, tp
                  sraw         s7, a1, t0
                  divuw        s5, a0, t4
                  divw         t0, a6, a1
                  addiw        s1, s5, -1464
                  sraw         ra, s8, s9
                  remw         zero, s3, a5
                  remw         a0, s0, t5
                  remuw        a2, a3, ra
                  subw         ra, s3, s9
                  srliw        t5, s7, 29
                  addw         ra, ra, a6
                  sraiw        s7, t6, 5
                  slliw        t1, a6, 27
                  remuw        a7, s5, a5
                  sraiw        t6, t4, 1
                  remw         s5, ra, t0
                  addiw        t0, t4, -1385
                  sraiw        a6, s8, 29
                  divw         s9, a1, gp
                  srliw        t2, s9, 27
                  addiw        s2, zero, -1767
                  srliw        s4, s3, 15
                  sllw         zero, t2, a0
                  sllw         s9, a5, t0
                  slliw        a3, s4, 29
                  sllw         s2, s8, t6
                  addw         s6, s5, t6
                  slliw        a3, a3, 29
                  srlw         a1, a7, t6
                  remuw        t2, s1, t2
                  addiw        s6, t0, 436
                  divw         a3, a7, s11
                  srliw        t4, a5, 28
                  addiw        t1, s4, -1764
                  addw         s1, s8, tp
                  sllw         t4, gp, t0
                  addiw        a6, s3, 548
                  slliw        sp, t6, 26
                  subw         sp, tp, a1
                  srlw         a3, a1, s0
                  divuw        s11, s9, t1
                  remw         sp, t6, a7
                  divuw        a4, t1, ra
                  sraw         a7, zero, a0
                  ld           gp, 8(s8)
                  addw         t1, a4, s1
                  sllw         a4, s2, ra
                  mulw         a0, tp, s10
                  addi         s8, s8, 16
                  slliw        a0, a0, 12
                  mulw         a4, zero, t3
                  sraw         zero, a0, sp
                  sraiw        s0, s8, 18
                  divuw        ra, s3, a2
                  remw         s6, s2, s6
3788:             addi x5, x3, 1
3788:             jalr x5, x5, 0
sub_5:            addi         s8, s8, -24
                  subw         t0, s2, a4
                  sd           gp, 8(s8)
                  srlw         s6, s3, s9
                  slliw        s2, t4, 0
                  la           a3, region_0+1338 #start load_store_instr_stream_0
                  la           ra, region_1+766 #start load_store_instr_stream_1
                  lhu          t1, 696(ra)
                  sb           s11, -254(a3)
                  lbu          s11, 83(a3)
                  lbu          s9, 141(a3)
                  lhu          a1, -184(ra)
                  lb           s4, 47(a3)
                  lbu          s6, -110(a3)
                  lbu          t1, 56(a3)
                  lb           a7, 103(ra)
                  lb           t6, 113(a3)
                  sh           gp, 242(ra)
                  lb           zero, 1047(ra) #end load_store_instr_stream_1
                  sh           gp, -190(a3) #end load_store_instr_stream_0
                  la           s7, amo_0+8 #start riscv_amo_instr_stream_7
                  la           s2, amo_0+24
                  la           ra, amo_0+32
                  srlw         s1, s2, s2
                  amominu.d     a2, s0, (ra)
                  mulw         s4, s2, s10
                  amomin.d.aq   a3, s1, (ra)
                  amominu.d.aq  s9, s9, (s2)
                  srlw         t5, a0, s9
                  sllw         s3, a3, s2
                  amomaxu.d.aq  s11, s2, (ra)
                  amoswap.d     t0, s7, (s2) #end riscv_amo_instr_stream_7
                  la           sp, region_0+499 #start riscv_load_store_hazard_instr_stream_16
                  sb           tp, -16(sp)
                  lbu          s6, -16(sp)
                  sb           s10, -5(sp)
                  sh           sp, 7(sp)
                  srliw        s2, ra, 18
                  lbu          a0, 7(sp)
                  sb           s0, 7(sp)
                  sh           t6, -9(sp)
                  lbu          s7, -9(sp)
                  lbu          t0, 14(sp)
                  sb           s4, -1(sp)
                  lbu          s2, -1(sp)
                  sb           s2, -1(sp)
                  lbu          s11, -2(sp)
                  slliw        a1, a6, 25
                  lb           s1, -2(sp)
                  remuw        t0, s5, s6
                  lbu          a6, -2(sp)
                  lbu          s9, -7(sp)
                  lb           s9, -11(sp) #end riscv_load_store_hazard_instr_stream_16
                  la           sp, region_0+310 #start riscv_load_store_rand_instr_stream_10
                  slliw        s7, s10, 2
                  lh           s7, -32(sp)
                  sraiw        zero, s4, 8
                  remuw        a1, a0, t0
                  sb           s8, -7(sp)
                  sraw         t1, a1, t5
                  lb           s7, -47(sp)
                  mulw         a2, t4, a7
                  sraw         a5, s9, s5
                  sb           t5, -64(sp)
                  addw         s4, a5, t0
                  mulw         a5, s0, s3
                  subw         a7, a6, t5
                  slliw        s2, s9, 5
                  sb           zero, 57(sp)
                  lbu          a0, -5(sp)
                  sb           s7, 11(sp)
                  srliw        t3, t5, 23
                  addw         s7, tp, gp
                  divw         t3, a0, t5
                  sraiw        s9, t4, 11
                  slliw        t2, s10, 8
                  divuw        a1, s5, s8
                  divw         t4, s2, t2
                  lb           t5, -12(sp)
                  sraw         a0, t6, t0
                  sraiw        a1, t3, 26
                  sraw         s5, tp, a1
                  sllw         s0, s0, ra
                  sh           s9, -10(sp)
                  subw         a4, s2, t0
                  sraw         gp, sp, s6
                  lbu          a3, -29(sp)
                  srliw        a3, s9, 28
                  addw         ra, s7, a6
                  divw         s7, s11, a1
                  lb           t4, 61(sp)
                  sb           a0, -63(sp) #end riscv_load_store_rand_instr_stream_10
sub_5_65:         jal          gp, 11f
0:                jal          t1, 8f
1:                jal          ra, 25f
2:                jal          ra, 10f
3:                jal          ra, 20f
4:                jal          a6, 21f
5:                jal          t1, 28f
6:                jal          ra, 2b
7:                jal          sp, 14f
8:                jal          ra, 18f
9:                jal          ra, 27f
10:               jal          gp, 0b
11:               jal          t0, 13f
12:               jal          ra, 9b
13:               jal          s5, 4b
14:               jal          ra, 22f
15:               jal          t1, 7b
16:               jal          ra, 19f
17:               jal          t1, 12b
18:               jal          t0, 17b
19:               jal          ra, 24f
20:               jal          ra, 5b
21:               jal          ra, 6b
22:               jal          ra, 3b
23:               jal          ra, 1b
24:               jal          t1, 15b
25:               jal          ra, 29f
26:               jal          t1, 16b
27:               jal          ra, 26b
28:               jal          ra, 23b
29:               divuw        a4, a1, a2
                  addi         s9, zero, 9 #init loop 1 counter
                  sraiw        a1, s8, 15
                  addi         t3, zero, 17 #init loop 1 limit
                  remw         a0, ra, gp
                  remw         a0, a5, gp
sub_5_132_1_t:    divw         t4, a7, ra
                  addi         s9, s9, 4 #update loop 1 counter
                  addi         s4, zero, 6 #init loop 0 counter
                  addi         t0, zero, 8 #init loop 0 limit
                  remw         t5, s0, s9
sub_5_132_0_t:    divw         t6, s2, t4
                  addi         s4, s4, 1 #update loop 0 counter
                  bne          s4, t0, sub_5_132_0_t #branch for loop 0
                  remw         s7, t6, s4
                  srliw        t2, s10, 20
                  srliw        t5, s10, 17
                  srlw         s11, t2, sp
                  beq          s9, t3, sub_5_132_1_t #branch for loop 1
                  divuw        t6, a4, s7
                  la           s2, region_0+654 #start load_store_instr_stream_1
                  lb           a7, -53(s2)
                  lbu          a2, -136(s2)
                  la           s9, region_1+1439 #start load_store_instr_stream_0
                  ld           s7, -254(s2)
                  sw           sp, 21(s9)
                  lb           s0, 99(s2)
                  lb           t2, -74(s2)
                  lw           sp, -19(s9)
                  sb           s7, 179(s2)
                  lb           a7, -182(s2)
                  lb           t5, 43(s9)
                  lbu          s0, 50(s9)
                  sb           s8, -177(s2)
                  lb           s4, 24(s2) #end load_store_instr_stream_1
                  sb           s7, 10(s9) #end load_store_instr_stream_0
                  la           a2, region_0+1742 #start riscv_load_store_hazard_instr_stream_17
                  lb           t6, -1427(a2)
                  sb           a6, -1427(a2)
                  lbu          s11, -1427(a2)
                  sb           s2, -1427(a2)
                  sb           s8, -1427(a2)
                  sb           s9, -1427(a2)
                  lbu          s5, -1427(a2)
                  lbu          a5, -1427(a2)
                  lb           s2, -1427(a2)
                  lbu          t2, -1372(a2)
                  lhu          s0, -1372(a2)
                  sb           s2, -1372(a2)
                  lhu          t6, -1372(a2)
                  lb           t1, -1372(a2)
                  lhu          a0, -1372(a2)
                  sh           a5, -1372(a2)
                  lh           sp, -1372(a2)
                  remw         s5, a1, a1
                  lbu          t2, -1372(a2) #end riscv_load_store_hazard_instr_stream_17
                  la           gp, amo_0+48 #start riscv_lr_sc_instr_stream_17
                  remuw        a7, a6, ra
                  divw         a1, s4, a5
                  sraiw        t5, sp, 12
                  lr.d.aq       a2, (gp)
                  mulw         ra, t1, a0
                  mulw         a2, tp, t1
                  sraiw        a2, s11, 9
                  mulw         a2, a0, sp
                  remw         s9, sp, t3
                  sllw         t4, s0, s8
                  slliw        s6, zero, 26
                  sc.d          a7, a2, (gp) #end riscv_lr_sc_instr_stream_17
                  la           a1, region_1+1767 #start load_store_instr_stream_2
                  la           sp, region_1+227 #start load_store_instr_stream_4
                  sb           t5, 636(sp)
                  la           t5, region_1+583 #start load_store_instr_stream_0
                  la           a5, region_1+529 #start load_store_instr_stream_3
                  lbu          a2, 85(t5)
                  lb           s0, 6(a5)
                  la           s1, region_1+383 #start load_store_instr_stream_1
                  lbu          a6, 610(sp)
                  sb           s4, -358(a1)
                  sw           s5, 7(a5)
                  sw           a0, -459(a1)
                  lh           zero, -209(t5)
                  lb           t2, -4(a5)
                  sw           t4, 125(s1)
                  lh           s11, -185(s1)
                  lb           s11, 3(a5)
                  lb           a4, -1140(a1)
                  lhu          a3, 1697(sp)
                  lb           t2, 6(a5)
                  lb           a6, 228(sp)
                  lbu          s3, 1164(sp)
                  lbu          a7, 140(a1)
                  lbu          a0, -104(s1)
                  lbu          s0, -696(a1)
                  lb           gp, 226(t5)
                  lbu          s9, -1297(a1)
                  sh           s2, -3(a5)
                  lbu          t6, 10(a5)
                  sh           t1, 63(t5)
                  sb           sp, -145(s1)
                  lbu          a7, 463(sp)
                  sb           a7, -57(s1)
                  lb           s9, 1240(sp)
                  lbu          gp, -418(a1)
                  lbu          a7, -1701(a1)
                  sb           s0, -148(t5)
                  lbu          a7, 129(s1)
                  sh           a3, 91(sp)
                  sw           s8, -13(a5)
                  sb           s3, -916(a1) #end load_store_instr_stream_2
                  lb           ra, -4(a5)
                  lb           gp, 2(a5) #end load_store_instr_stream_3
                  lb           t4, 190(s1)
                  lhu          t4, 1339(sp)
                  lbu          a3, 156(t5)
                  sb           t0, 650(sp) #end load_store_instr_stream_4
                  sb           a3, 234(s1) #end load_store_instr_stream_1
                  lb           a0, 10(t5) #end load_store_instr_stream_0
                  la           ra, region_0+382 #start load_store_instr_stream_0
                  la           s2, region_1+1070 #start load_store_instr_stream_1
                  lw           s11, -50(ra)
                  lh           a0, 54(ra)
                  lbu          zero, -15(ra)
                  sh           a3, -28(s2)
                  lh           s6, -30(s2)
                  sb           s9, -179(s2)
                  lbu          s5, -19(ra)
                  sb           zero, 49(ra)
                  lbu          s6, 229(s2)
                  sb           t4, 17(ra)
                  lb           t1, 5(ra)
                  sb           s9, 103(s2) #end load_store_instr_stream_1
                  lb           a6, 9(ra)
                  lh           t2, -42(ra) #end load_store_instr_stream_0
                  la           s11, region_0+1848 #start load_store_instr_stream_1
                  lw           s4, 0(s11)
                  la           a2, region_1+632 #start load_store_instr_stream_0
                  lbu          t0, -19(a2)
                  lbu          a4, 8(s11)
                  lbu          a1, 57(a2)
                  lw           zero, 60(s11)
                  lh           s9, -6(s11)
                  lw           a6, -56(a2)
                  lb           a6, -11(a2)
                  lb           s3, 27(s11)
                  sb           a0, 52(a2)
                  lb           s2, 57(a2)
                  lbu          a6, 40(s11)
                  sh           s9, 0(a2)
                  lb           s1, 63(s11)
                  ld           t4, 8(a2)
                  lb           t6, -7(s11)
                  lhu          a5, 54(s11)
                  sb           a1, -57(s11) #end load_store_instr_stream_1
                  sb           s10, 36(a2) #end load_store_instr_stream_0
                  la           s1, region_0+129 #start riscv_load_store_hazard_instr_stream_21
                  sb           a4, -42(s1)
                  lb           s7, -20(s1)
                  sb           t0, -20(s1)
                  lh           zero, -53(s1)
                  sw           a4, -53(s1)
                  lbu          a2, -10(s1)
                  divuw        a1, s1, s8
                  lbu          t5, 58(s1)
                  lbu          s6, 40(s1)
                  sb           a6, -41(s1)
                  sw           t1, -41(s1)
                  sb           a1, 16(s1)
                  lb           a0, 16(s1)
                  sb           s11, 16(s1)
                  lb           t0, -35(s1) #end riscv_load_store_hazard_instr_stream_21
                  la           t0, region_0+1835 #start riscv_load_store_hazard_instr_stream_24
                  lbu          s2, -1473(t0)
                  lb           t2, -994(t0)
                  sb           s10, 14(t0)
                  lbu          s0, -558(t0)
                  sh           t0, -83(t0)
                  lb           t1, -692(t0)
                  sb           s4, -845(t0)
                  sb           s6, -1285(t0)
                  lbu          a0, -582(t0)
                  lbu          a4, -582(t0)
                  remw         a2, s10, gp
                  lhu          s5, -903(t0)
                  sb           t1, -903(t0)
                  lhu          a0, -903(t0)
                  addw         s3, t6, s5
                  lbu          s4, 31(t0)
                  lwu          t6, -1499(t0) #end riscv_load_store_hazard_instr_stream_24
                  la           t2, region_1+859 #start riscv_hazard_instr_stream_20
                  lb           t6, 122(t2)
                  sraw         a2, s7, t3
                  addiw        t3, t6, 396
                  ld           t5, -211(t2)
                  subw         s7, a3, t5
                  divuw        t6, s7, s7
                  lh           a2, -183(t2)
                  lb           s7, -172(t2)
                  sraw         a2, t6, a2
                  lh           s7, -243(t2)
                  ld           s7, -251(t2)
                  sraw         t3, t3, t6
                  sb           t6, 3(t2)
                  lbu          s7, -116(t2)
                  sb           s7, -67(t2)
                  lw           t3, 141(t2)
                  slliw        s7, t3, 23
                  lbu          a3, -130(t2)
                  addiw        s7, a2, -19
                  lh           t3, 227(t2)
                  mulw         t5, t5, t5
                  sraw         t5, t6, a2
                  lb           a2, 152(t2)
                  srliw        s7, s7, 17
                  sb           a3, 102(t2)
                  sw           t6, 49(t2)
                  lb           t5, 242(t2)
                  lbu          a3, 170(t2)
                  subw         a2, t6, t3
                  lbu          t5, 242(t2)
                  sb           a3, -223(t2)
                  sraiw        a3, t5, 2
                  srliw        t6, s7, 24
                  srlw         s7, s7, a3
                  addiw        s7, a2, 718
                  lh           t3, -113(t2)
                  mulw         a3, t5, t6
                  lbu          t5, 64(t2)
                  mulw         t5, t5, a2
                  sh           t5, -241(t2)
                  srliw        a2, a3, 15
                  subw         a2, t3, a3
                  sb           t6, 100(t2)
                  lw           t6, -195(t2)
                  lb           t3, 8(t2)
                  lh           t3, -221(t2)
                  lbu          t5, -108(t2)
                  srliw        t5, t5, 24
                  srliw        t6, s7, 2
                  sraiw        t6, t3, 3
                  sb           a3, 68(t2)
                  sllw         t3, t6, t3
                  lb           a2, 250(t2) #end riscv_hazard_instr_stream_20
                  la           a4, region_1+1674 #start riscv_hazard_instr_stream_12
                  subw         t1, t0, t1
                  ld           a2, 22(a4)
                  sb           s2, 59(a4)
                  sb           a7, 47(a4)
                  sb           t0, 42(a4)
                  lhu          s2, 58(a4)
                  divuw        a2, a2, s2
                  lb           a2, -61(a4)
                  lb           a2, -16(a4)
                  sb           s2, -39(a4)
                  addw         t1, a2, a2
                  sb           s2, 23(a4)
                  addw         a7, a2, t1
                  lw           s2, 58(a4)
                  lb           t0, 27(a4)
                  lbu          gp, 29(a4)
                  lb           s2, -18(a4)
                  lb           a2, -4(a4)
                  sraiw        t0, a2, 10
                  sb           a2, 33(a4)
                  divw         gp, a2, a2
                  sh           s2, 58(a4)
                  addw         t0, gp, gp
                  lb           s2, -36(a4)
                  srlw         a2, t0, t0
                  lb           t0, -19(a4)
                  sd           t0, -50(a4)
                  srliw        a2, gp, 12
                  sb           a2, -7(a4)
                  lbu          t1, 30(a4)
                  sb           s2, 3(a4)
                  sllw         a2, a7, t1
                  lb           a7, -35(a4)
                  lb           t1, 26(a4)
                  lbu          a7, -39(a4)
                  lbu          a2, -33(a4)
                  mulw         s2, t0, t1
                  lhu          gp, 64(a4)
                  slliw        s2, gp, 5
                  sb           t1, 57(a4) #end riscv_hazard_instr_stream_12
                  la           t4, amo_0+8 #start riscv_amo_instr_stream_16
                  la           t2, amo_0+48
                  la           a2, amo_0+56
                  srliw        t3, s1, 6
                  amomax.d.aq   a1, s11, (a2)
                  addw         s6, t5, t4
                  amoxor.d.rl   a0, a7, (t4)
                  amomax.d.rl   s7, s3, (t2)
                  amomin.d.aq   s2, t0, (a2)
                  amoswap.d.rl  s9, t4, (t2)
                  amominu.d.aq  s9, a7, (t2)
                  amoadd.d.rl   t0, s9, (t4) #end riscv_amo_instr_stream_16
sub_5_58:         jal          gp, 10f
0:                jal          ra, 12f
1:                jal          ra, 9f
2:                jal          gp, 4f
3:                jal          ra, 28f
4:                jal          t1, 1b
5:                jal          ra, 17f
6:                jal          ra, 15f
7:                jal          ra, 3b
8:                jal          ra, 26f
9:                jal          t1, 0b
10:               jal          a5, 13f
11:               jal          ra, 22f
12:               jal          ra, 30f
13:               jal          t1, 11b
14:               jal          t6, 2b
15:               jal          ra, 8b
16:               jal          ra, 29f
17:               jal          ra, 20f
18:               jal          t1, 7b
19:               jal          ra, 23f
20:               jal          a1, 21f
21:               jal          ra, 18b
22:               jal          gp, 24f
23:               jal          gp, 27f
24:               jal          t1, 5b
25:               jal          ra, 14b
26:               jal          ra, 19b
27:               jal          t0, 25b
28:               jal          ra, 16b
29:               jal          ra, 6b
30:               subw         s9, tp, s11
                  la           s9, region_1+1389 #start riscv_load_store_rand_instr_stream_4
                  mulw         t3, a4, t3
                  srliw        t1, sp, 10
                  lb           t1, -83(s9)
                  lbu          t0, 312(s9)
                  lh           gp, 265(s9)
                  lb           s1, 429(s9)
                  lhu          t6, -913(s9)
                  srlw         zero, a4, t5
                  sb           s4, 570(s9)
                  lb           a0, 414(s9)
                  addw         s11, s11, s11
                  sb           s8, -800(s9)
                  sh           zero, 21(s9)
                  remw         a3, a4, s3
                  divw         s5, sp, a7
                  lbu          s2, -805(s9)
                  mulw         t4, a1, s10
                  sraw         a1, tp, s0
                  mulw         s3, t3, a3
                  sraw         t5, t4, s6
                  sraiw        zero, t3, 14
                  lbu          t3, -128(s9)
                  ld           a5, 11(s9)
                  srliw        s3, a1, 22
                  srliw        s3, t3, 30
                  sh           a5, 121(s9)
                  ld           s4, -621(s9)
                  sb           t2, -1256(s9)
                  ld           a2, 171(s9)
                  sb           ra, -961(s9)
                  sb           a4, -680(s9)
                  lbu          t4, -993(s9)
                  divw         t2, a7, t6
                  sb           a3, 131(s9)
                  lb           a1, 566(s9)
                  lbu          s11, -264(s9)
                  ld           s4, -549(s9)
                  sllw         a3, a4, s6
                  sb           tp, -78(s9)
                  divuw        t1, s2, gp
                  remw         a6, a6, s2
                  sraw         ra, sp, a4
                  sraw         t0, s4, s4
                  lb           t6, -640(s9) #end riscv_load_store_rand_instr_stream_4
                  la           sp, region_0+111 #start riscv_load_store_rand_instr_stream_18
                  sraw         t0, a7, a3
                  srlw         s1, t0, a4
                  lhu          t5, 123(sp)
                  addw         a3, s0, a7
                  remw         t1, a6, a2
                  srliw        gp, t2, 28
                  srliw        s2, s10, 12
                  lb           t1, 241(sp)
                  addiw        t1, t3, -464
                  lhu          t6, 143(sp)
                  sraw         t0, a7, zero
                  srliw        a4, t1, 23
                  srliw        a7, s4, 28
                  lbu          a1, 130(sp)
                  lb           s3, 199(sp)
                  addw         a7, t1, s3
                  lbu          t5, 76(sp)
                  remuw        s5, sp, t6
                  lhu          t3, -67(sp)
                  sraw         gp, s1, s0
                  subw         s4, t3, t6
                  sllw         t3, t5, s10
                  lbu          t1, -110(sp)
                  lb           a7, 19(sp)
                  addiw        t6, s3, -167
                  sraiw        a5, a1, 9
                  remw         s3, a4, sp
                  sraw         ra, s8, a7
                  sb           s6, 72(sp)
                  addw         s11, s9, t5
                  srlw         ra, a5, t1
                  lh           a7, 93(sp)
                  subw         gp, t6, t4
                  lb           gp, 220(sp)
                  divw         zero, a6, a3
                  lbu          t3, 17(sp)
                  lbu          s4, -52(sp)
                  sb           s8, 122(sp)
                  sb           a0, 170(sp)
                  sb           gp, -11(sp)
                  sraiw        s9, tp, 26
                  sw           s3, -95(sp)
                  divuw        a4, a6, t1
                  slliw        a4, a4, 11
                  sb           t1, 68(sp)
                  sb           s1, 164(sp)
                  sraiw        s3, tp, 0
                  lb           a6, -36(sp)
                  divw         a0, s6, t2
                  subw         a3, gp, s9
                  lh           a0, 167(sp)
                  sw           tp, -99(sp)
                  lb           t4, 114(sp)
                  lw           ra, 57(sp)
                  lwu          s6, -87(sp) #end riscv_load_store_rand_instr_stream_18
                  la           sp, region_1+963 #start riscv_load_store_rand_instr_stream_16
                  slliw        t4, a1, 25
                  remuw        s6, s10, t5
                  lbu          t2, -781(sp)
                  sraiw        t2, s6, 17
                  lbu          t6, -892(sp)
                  lb           s2, 84(sp)
                  divuw        gp, a7, t4
                  remw         a4, a0, a7
                  sraiw        zero, a2, 13
                  sb           s7, 410(sp)
                  sb           t0, 204(sp)
                  sh           s5, 187(sp)
                  sb           t0, -773(sp)
                  mulw         s5, s10, s3
                  lbu          s3, 759(sp)
                  addiw        s11, zero, -886
                  lb           a4, -260(sp)
                  lw           s4, 597(sp)
                  sraiw        t6, a6, 15
                  sh           s4, 57(sp)
                  lw           s6, -251(sp)
                  subw         s5, s4, tp
                  mulw         a5, t1, a1
                  sh           ra, -595(sp)
                  sllw         s3, a1, s4
                  sraw         a6, s3, a7
                  lb           t1, 536(sp)
                  remw         a3, t2, t0
                  sb           t0, 996(sp)
                  remw         s5, s4, gp
                  divuw        t2, s2, t4
                  lh           a0, 447(sp)
                  sh           ra, -329(sp)
                  divuw        s6, s2, s4
                  divw         a3, a1, tp
                  lb           a0, -656(sp)
                  lw           s7, -207(sp)
                  lbu          s3, 362(sp)
                  sb           s8, -164(sp)
                  sh           gp, -111(sp)
                  divuw        t2, a5, s7
                  lbu          s2, 872(sp) #end riscv_load_store_rand_instr_stream_16
                  la           s1, region_1+717 #start load_store_instr_stream_3
                  la           a6, region_1+1970 #start load_store_instr_stream_2
                  la           s7, region_1+1662 #start load_store_instr_stream_4
                  la           s2, region_1+1353 #start load_store_instr_stream_1
                  la           t3, region_1+1227 #start load_store_instr_stream_0
                  ld           a1, 75(s1)
                  lb           a7, 92(s1)
                  lbu          a5, 8(s2)
                  lwu          t2, 234(s7)
                  sd           tp, -214(s7)
                  lb           t4, -99(s1)
                  lb           s0, 70(s1)
                  lbu          t4, 196(s1)
                  lb           a5, 16(s2)
                  sb           t3, -243(a6)
                  sb           gp, 4(t3)
                  lbu          a7, 12(s1)
                  lb           t1, -127(s1)
                  lh           s0, -256(s7)
                  lbu          s0, 14(s2)
                  lb           sp, -95(a6)
                  lbu          a0, -247(s7)
                  lh           a7, -227(t3)
                  lbu          s5, -122(t3)
                  lb           a4, 9(s7)
                  sh           s9, 13(s2)
                  sb           s1, -143(s7)
                  sb           a2, -10(s2)
                  lbu          zero, 2(s2)
                  sb           s11, 12(s2)
                  sb           s2, 116(t3)
                  sb           s1, -28(s1)
                  lbu          sp, 16(s2)
                  lb           a2, 1(s2)
                  lbu          a7, -205(a6)
                  lbu          a2, -138(s1)
                  lbu          s4, -193(a6)
                  lhu          s11, 28(s7)
                  lbu          a4, -202(a6) #end load_store_instr_stream_2
                  lbu          a4, 14(s2) #end load_store_instr_stream_1
                  lbu          s11, -249(s7) #end load_store_instr_stream_4
                  sb           ra, -118(t3)
                  lh           a0, -249(s1) #end load_store_instr_stream_3
                  lw           a1, 65(t3) #end load_store_instr_stream_0
                  la           a4, amo_0+48 #start riscv_amo_instr_stream_5
                  la           a7, amo_0+16
                  la           s2, amo_0+16
                  la           s4, amo_0+0
                  sraw         gp, t3, s0
                  amomin.d.rl   a1, s2, (s2)
                  amomax.d.aq   t1, ra, (a7)
                  amomaxu.d.rl  t3, s0, (s4)
                  amoxor.d.rl   s5, t0, (a7)
                  amomin.d      t1, a1, (s2)
                  amomaxu.d.rl  ra, s8, (a7)
                  sllw         s5, t2, s8
                  amoswap.d.aq  t3, a3, (s4)
                  mulw         s11, t1, s1
                  mulw         a3, t0, s5
                  amoswap.d.aq  s11, a5, (a7)
                  mulw         s0, a0, s11
                  amominu.d     s0, s11, (s4)
                  amoor.d.aq    a5, tp, (s2) #end riscv_amo_instr_stream_5
                  la           s6, amo_0+0 #start riscv_amo_instr_stream_10
                  la           t2, amo_0+16
                  srliw        a1, a0, 16
                  amoor.d       t1, s9, (t2)
                  divw         s1, t5, ra
                  amoor.d.aq    s5, s2, (t2)
                  amomin.d.aq   ra, s4, (s6)
                  amominu.d.rl  t3, s1, (s6) #end riscv_amo_instr_stream_10
                  la           gp, region_1+1766 #start load_store_instr_stream_0
                  sb           s6, 11(gp)
                  la           s0, region_1+241 #start load_store_instr_stream_1
                  sb           s1, 6(s0)
                  lhu          t0, 8(gp)
                  lb           zero, 58(s0)
                  lhu          a3, -8(gp)
                  sb           s7, -13(gp)
                  lb           a4, -1(gp)
                  sb           s7, 6(gp)
                  lbu          t2, 30(s0)
                  lb           a0, -9(gp)
                  lbu          s11, -40(s0)
                  lbu          s4, 3(gp)
                  lh           a3, 39(s0)
                  lb           a0, 2(s0) #end load_store_instr_stream_1
                  lb           a7, -2(gp)
                  sb           a6, -11(gp) #end load_store_instr_stream_0
                  la           a7, region_1+267 #start load_store_instr_stream_0
                  la           t0, region_0+1299 #start load_store_instr_stream_1
                  sb           a7, 16(a7)
                  sb           s8, -1(a7)
                  lh           s11, 235(t0)
                  sb           a1, 12(a7)
                  lbu          a2, -176(t0)
                  lb           zero, -197(t0)
                  lb           t6, 0(a7)
                  sd           s9, 13(a7)
                  lh           t4, 3(a7)
                  lw           a1, -67(t0)
                  sb           s2, -12(a7)
                  lb           a4, 134(t0)
                  lb           a4, -8(a7)
                  lbu          gp, 182(t0)
                  lhu          t4, -153(t0)
                  sb           t5, -14(a7)
                  lbu          t1, -40(t0) #end load_store_instr_stream_1
                  sb           s1, -13(a7) #end load_store_instr_stream_0
                  la           s2, region_1+809 #start riscv_hazard_instr_stream_6
                  slliw        t3, s6, 29
                  lb           a1, -34(s2)
                  srlw         a1, t3, t3
                  lb           t2, -64(s2)
                  slliw        t3, a1, 7
                  lb           t3, -37(s2)
                  slliw        s9, a1, 8
                  lb           s0, 28(s2)
                  srliw        t3, t2, 25
                  lb           s9, -33(s2)
                  lbu          t3, 49(s2)
                  slliw        t2, s0, 27
                  lb           s0, -29(s2)
                  sh           t2, -63(s2)
                  lb           a1, -58(s2)
                  srliw        t3, t3, 3
                  sb           t3, 14(s2)
                  lh           t2, -13(s2)
                  lb           s6, -60(s2)
                  lb           s9, 62(s2)
                  sraiw        s6, t3, 24
                  sb           s0, 5(s2)
                  sw           s9, -29(s2)
                  addiw        s0, s0, 1021
                  sb           a1, -60(s2)
                  sb           s6, 10(s2)
                  sb           t2, -56(s2)
                  lh           s9, -7(s2)
                  addw         s0, t2, s9
                  lbu          t3, 15(s2)
                  sb           a1, 22(s2)
                  sh           s0, 47(s2)
                  sh           s0, -43(s2)
                  sb           s6, -44(s2)
                  lbu          s0, -27(s2)
                  sh           a1, 53(s2)
                  sh           s0, 45(s2) #end riscv_hazard_instr_stream_6
                  la           sp, region_0+1876 #start load_store_instr_stream_4
                  la           a6, region_0+1480 #start load_store_instr_stream_2
                  lbu          a7, -895(sp)
                  la           s0, region_0+1187 #start load_store_instr_stream_0
                  lhu          s11, 0(a6)
                  lb           a7, -27(s0)
                  la           a4, region_0+241 #start load_store_instr_stream_1
                  lb           s9, -29(s0)
                  lbu          s3, 1364(a4)
                  la           s6, region_0+304 #start load_store_instr_stream_3
                  sb           s6, -1072(sp)
                  sb           s6, -53(s0)
                  lbu          s5, -434(sp)
                  lbu          t1, -9(a6)
                  sh           s9, -1546(sp)
                  lh           s2, 1393(a4)
                  lh           a7, -2(a6)
                  lh           s2, -9(s0)
                  lh           s3, 148(s6)
                  sh           s4, -26(s6)
                  lb           s7, 2(s0)
                  lbu          s11, -93(s6)
                  sb           s9, -1(a6)
                  sb           t4, -179(a4)
                  lh           gp, -14(a6)
                  sb           t6, -74(s6)
                  lbu          s4, 5(a6)
                  sb           a2, 155(s6)
                  lbu          t1, -56(s0)
                  lb           gp, -1316(sp)
                  sb           s4, 12(a6)
                  lb           a2, 1204(a4)
                  lbu          s5, -15(a6) #end load_store_instr_stream_2
                  lbu          s9, 89(a4)
                  lwu          t1, -27(s0)
                  lhu          t0, 625(a4)
                  sw           a2, 5(s0)
                  lb           zero, 7(s6) #end load_store_instr_stream_3
                  lb           s11, 144(a4)
                  sb           ra, 193(a4) #end load_store_instr_stream_1
                  lbu          gp, -1446(sp) #end load_store_instr_stream_4
                  sh           tp, 35(s0) #end load_store_instr_stream_0
                  la           t2, region_1+407 #start load_store_instr_stream_0
                  la           s2, region_0+812 #start load_store_instr_stream_1
                  lbu          a6, 327(s2)
                  sh           t4, 856(s2)
                  sb           s7, 227(t2)
                  lh           s9, 121(t2)
                  lb           a2, -3(t2)
                  lb           a7, 1101(s2)
                  lbu          s1, 57(t2)
                  sb           ra, 398(s2)
                  lb           s6, 1136(s2)
                  lbu          ra, -120(t2)
                  lw           a5, 980(s2)
                  sh           a3, 127(t2)
                  lw           ra, -176(s2)
                  sb           t1, 77(t2)
                  lw           s11, -63(t2)
                  lhu          s1, 294(s2) #end load_store_instr_stream_1
                  sb           s8, 145(t2) #end load_store_instr_stream_0
sub_5_62:         jal          gp, 12f
0:                jal          t1, 17f
1:                jal          s3, 22f
2:                jal          s2, 15f
3:                jal          t1, 18f
4:                jal          t1, 11f
5:                jal          gp, 3b
6:                jal          a6, 8f
7:                jal          t1, 19f
8:                jal          ra, 5b
9:                jal          ra, 1b
10:               jal          ra, 21f
11:               jal          ra, 28f
12:               jal          sp, 20f
13:               jal          t1, 16f
14:               jal          ra, 29f
15:               jal          t1, 10b
16:               jal          ra, 9b
17:               jal          t1, 13b
18:               jal          t4, 23f
19:               jal          ra, 2b
20:               jal          ra, 27f
21:               jal          s9, 24f
22:               jal          ra, 26f
23:               jal          ra, 14b
24:               jal          ra, 4b
25:               jal          ra, 0b
26:               jal          ra, 6b
27:               jal          t0, 7b
28:               jal          ra, 25b
29:               divuw        zero, s11, t0
                  la           t1, amo_0+40 #start riscv_lr_sc_instr_stream_14
                  addiw        gp, a7, -332
                  lr.d.rl       t4, (t1)
                  srliw        s6, s6, 22
                  srlw         a6, s9, s9
                  addiw        s9, gp, 506
                  remw         a4, a2, s4
                  sraw         a6, s2, a7
                  sllw         a4, a0, a5
                  sraw         ra, s5, s6
                  sc.d          s2, a7, (t1) #end riscv_lr_sc_instr_stream_14
sub_5_50:         jal          gp, 1f
0:                jal          sp, 11f
1:                jal          a3, 3f
2:                jal          t1, 10f
3:                jal          ra, 2b
4:                jal          a5, 9f
5:                jal          ra, 7f
6:                jal          ra, 0b
7:                jal          ra, 6b
8:                jal          t1, 4b
9:                jal          t0, 5b
10:               jal          s1, 8b
11:               sraiw        t0, s8, 6
                  la           a7, region_0+1719 #start riscv_load_store_rand_instr_stream_21
                  lbu          s2, 187(a7)
                  addiw        s1, s5, 1316
                  lb           s2, 166(a7)
                  divuw        a4, s11, ra
                  lbu          a4, -310(a7)
                  srliw        s11, zero, 25
                  remw         zero, t5, s2
                  addiw        t1, s2, 1688
                  addw         t1, s5, s1
                  lb           s6, -1228(a7)
                  lbu          a2, -730(a7)
                  sllw         t5, s1, s1
                  lbu          a1, -1667(a7)
                  lbu          s11, -298(a7)
                  subw         s11, gp, s1
                  sb           s6, -931(a7)
                  sb           s11, -1065(a7)
                  lh           s4, -1161(a7)
                  lb           t3, -292(a7)
                  subw         a4, s11, s5
                  lb           a4, 208(a7)
                  lbu          a0, -918(a7)
                  sraiw        ra, s11, 23
                  divw         gp, tp, a6
                  lbu          s3, -548(a7)
                  remuw        a3, s8, t2
                  addiw        t5, s4, -690
                  lb           s9, -60(a7)
                  sb           a7, -966(a7)
                  sraiw        s9, tp, 25
                  sraiw        a5, a7, 16
                  lb           s6, -1236(a7)
                  remw         t3, gp, t6
                  lh           a0, -145(a7)
                  srlw         s5, tp, a0
                  lbu          a2, 200(a7)
                  mulw         t0, a5, s3
                  sb           s8, -1708(a7)
                  lbu          t6, -871(a7)
                  sllw         a4, s5, t5
                  srliw        s5, zero, 2
                  sh           s5, -1057(a7)
                  lw           ra, -283(a7)
                  remw         sp, a0, gp
                  divuw        a3, a4, s7
                  lb           ra, 202(a7)
                  sb           sp, -96(a7)
                  lbu          s3, -286(a7)
                  sllw         a1, tp, s2
                  lhu          t6, 189(a7)
                  lbu          s2, 272(a7)
                  lw           s2, -691(a7)
                  mulw         t6, zero, a0
                  sb           s7, -486(a7) #end riscv_load_store_rand_instr_stream_21
                  la           s7, amo_0+40 #start riscv_lr_sc_instr_stream_18
                  mulw         s4, t6, s8
                  subw         zero, a5, a0
                  sraw         s4, s10, a6
                  mulw         a1, tp, s4
                  lr.d.rl       s6, (s7)
                  subw         a2, s0, s2
                  sraw         s6, t4, s6
                  sraiw        s11, t6, 31
                  slliw        t4, ra, 29
                  addw         t2, s6, s2
                  sc.d.aq       a2, a2, (s7) #end riscv_lr_sc_instr_stream_18
                  la           s4, amo_0+48 #start riscv_amo_instr_stream_14
                  la           t3, amo_0+48
                  la           t5, amo_0+24
                  la           a6, amo_0+16
                  amomin.d.rl   t4, s11, (a6)
                  srliw        a5, t1, 20
                  divuw        t1, gp, a0
                  amoand.d.aq   s2, s0, (a6)
                  amomax.d      s6, s0, (t5)
                  addiw        ra, ra, -667
                  amoor.d       t6, a3, (t5)
                  srliw        sp, t5, 24
                  remuw        t4, s11, t6
                  amomax.d.aq   s5, t0, (a6)
                  addiw        a2, t6, 1194
                  amominu.d.aq  s5, a3, (s4)
                  amomin.d.rl   sp, s0, (t5)
                  addw         a0, tp, s1
                  amomaxu.d.aq  s11, s8, (s4) #end riscv_amo_instr_stream_14
                  la           s9, region_1+1251 #start load_store_instr_stream_1
                  la           t6, region_0+468 #start load_store_instr_stream_0
                  lbu          ra, 12(t6)
                  lh           a1, 3(s9)
                  lbu          s3, 13(t6)
                  lbu          t1, -12(s9)
                  lb           ra, -10(t6)
                  lhu          s1, 7(s9)
                  lh           t3, 7(s9)
                  ld           t3, 12(t6)
                  lb           s1, -11(s9) #end load_store_instr_stream_1
                  lbu          s7, 9(t6) #end load_store_instr_stream_0
                  la           a2, region_1+1500 #start load_store_instr_stream_1
                  lhu          s2, -30(a2)
                  la           s11, region_0+1574 #start load_store_instr_stream_0
                  lb           a7, -28(a2)
                  sb           s3, 189(a2)
                  lbu          ra, -8(s11)
                  lb           a5, -9(s11)
                  lbu          s4, 11(s11)
                  lbu          t0, -49(a2)
                  sb           s9, 16(s11)
                  sb           t1, 21(a2) #end load_store_instr_stream_1
                  lh           s5, -8(s11)
                  lbu          gp, 8(s11)
                  lbu          zero, 6(s11) #end load_store_instr_stream_0
                  la           t4, region_0+524 #start load_store_instr_stream_0
                  la           t0, region_0+804 #start load_store_instr_stream_1
                  la           s1, region_0+336 #start load_store_instr_stream_3
                  la           s2, region_0+1500 #start load_store_instr_stream_2
                  lbu          s6, 189(s1)
                  lbu          a1, 727(t4)
                  lbu          s3, 391(s2)
                  sh           tp, -234(s1)
                  lhu          a3, -330(t4)
                  lh           s9, -146(s1)
                  lb           gp, 8(s1)
                  lbu          s6, -1023(s2)
                  lb           a3, 943(t4)
                  lbu          s4, 419(t0)
                  sb           s10, 455(t0)
                  lb           a6, -234(t4)
                  lhu          s3, -440(s2)
                  lbu          s5, -1352(s2)
                  sb           a1, 1165(t0)
                  lbu          zero, 21(t0)
                  lh           s6, -424(t4)
                  lh           s4, -202(s2)
                  lb           t1, 99(s1)
                  sb           s2, -831(s2)
                  lbu          a5, 824(t4)
                  lbu          s6, 206(s1)
                  sb           a3, -497(s2)
                  lb           t1, -480(t4)
                  lh           s7, -82(s1)
                  lb           t6, 249(s1)
                  lb           sp, 162(s2) #end load_store_instr_stream_2
                  lbu          t2, 235(t0) #end load_store_instr_stream_1
                  sb           a1, -25(s1) #end load_store_instr_stream_3
                  lhu          zero, -154(t4) #end load_store_instr_stream_0
                  la           a1, region_1+435 #start riscv_load_store_hazard_instr_stream_22
                  divw         s0, s6, t3
                  sh           s6, 723(a1)
                  lh           t3, 1439(a1)
                  sh           s3, 1439(a1)
                  lhu          t3, 1179(a1)
                  lh           t2, 1179(a1)
                  mulw         s5, s1, t0
                  sb           tp, 475(a1)
                  lwu          sp, 5(a1)
                  lw           t0, 5(a1)
                  sb           t0, 1506(a1)
                  sd           t2, 325(a1)
                  lbu          s5, -312(a1)
                  lb           s11, 1471(a1) #end riscv_load_store_hazard_instr_stream_22
                  la           s1, region_0+657 #start riscv_load_store_rand_instr_stream_6
                  sb           sp, -278(s1)
                  lb           s3, -535(s1)
                  lhu          a7, -523(s1)
                  srliw        s2, s6, 28
                  slliw        a5, s4, 24
                  sraiw        sp, t2, 29
                  lh           t1, -605(s1)
                  sraw         a5, gp, a1
                  sb           t4, -123(s1)
                  remw         a7, s11, s0
                  addw         gp, a3, sp
                  ld           a6, 343(s1)
                  sraw         a3, a4, t4
                  sh           t3, 883(s1)
                  lb           ra, 232(s1)
                  addw         t4, a2, gp
                  slliw        s6, s6, 19
                  lhu          a6, 257(s1)
                  srliw        a4, s4, 14
                  divuw        t6, a4, tp
                  subw         a2, s11, s9
                  slliw        a0, s0, 22
                  lb           ra, -416(s1)
                  lbu          ra, -632(s1) #end riscv_load_store_rand_instr_stream_6
                  la           s4, amo_0+48 #start riscv_lr_sc_instr_stream_1
                  addw         s2, t4, tp
                  sllw         t0, s10, t0
                  lr.d          s2, (s4)
                  sraw         gp, gp, s8
                  addiw        s0, s0, 169
                  remw         t5, a4, t0
                  slliw        a5, t5, 16
                  remuw        s6, tp, s8
                  divuw        a3, s4, a3
                  divw         a7, sp, a3
                  sraw         t0, a2, a6
                  slliw        a6, s11, 23
                  sc.d.aq       t2, a7, (s4) #end riscv_lr_sc_instr_stream_1
                  la           s1, region_1+466 #start load_store_instr_stream_0
                  la           s7, region_0+562 #start load_store_instr_stream_1
                  lh           t2, -40(s7)
                  sb           s5, -99(s7)
                  sb           a5, -166(s1)
                  lh           t0, 80(s7)
                  sb           a1, -49(s1)
                  lhu          zero, -250(s7)
                  sb           sp, -3(s1)
                  lb           t1, 205(s1)
                  sh           a2, -20(s1)
                  lb           s3, 132(s1)
                  lb           s3, 250(s7) #end load_store_instr_stream_1
                  lhu          s6, 190(s1) #end load_store_instr_stream_0
                  la           a4, region_0+111 #start riscv_hazard_instr_stream_9
                  srliw        s1, s0, 23
                  addw         s1, t5, s0
                  lbu          s1, 1484(a4)
                  addw         s11, a3, a6
                  mulw         s11, a6, a3
                  lbu          a6, 206(a4)
                  lbu          s0, 1223(a4)
                  divuw        a6, a6, s11
                  lb           s11, 105(a4)
                  sraw         s1, a3, a3
                  mulw         a6, a3, a6
                  sllw         s1, s11, a6
                  srliw        a6, s0, 8
                  divw         s11, t5, t5
                  subw         s11, a3, s0
                  ld           s1, 1353(a4)
                  divuw        a3, s1, s11
                  srliw        s11, a6, 26
                  remw         s1, s1, s11
                  addw         a3, t5, a3
                  lwu          s1, 1425(a4)
                  sraw         a6, s0, s0
                  addw         t5, t5, a6
                  sb           s11, 1085(a4)
                  remw         s11, s0, s1
                  remuw        s1, s11, a3
                  divw         t5, t5, s0
                  sb           s1, 1315(a4)
                  mulw         a3, a3, t5
                  lb           t5, 1155(a4)
                  remuw        a3, s11, s1
                  lb           t5, 1236(a4)
                  sraiw        s0, s1, 13
                  remw         s1, s11, a3
                  sraw         a3, s11, s1
                  sb           a6, 1664(a4)
                  lbu          s0, 1836(a4)
                  sw           s11, 1697(a4)
                  mulw         s11, s1, s1
                  lbu          s11, 1410(a4) #end riscv_hazard_instr_stream_9
                  addi         s9, zero, 10 #init loop 1 counter
                  addw         a0, s4, s10
                  addiw        s6, a3, -1584
                  addi         a2, zero, 19 #init loop 1 limit
sub_5_137_1_t:    subw         a4, s5, s10
                  divw         s5, ra, a7
                  subw         s3, a1, s10
                  addi         s9, s9, 9 #update loop 1 counter
                  addi         t3, zero, -8 #init loop 0 counter
                  subw         a5, s8, a4
                  addi         s1, zero, 17 #init loop 0 limit
                  remw         s5, s5, ra
                  addiw        ra, t5, -8
                  subw         s7, s7, t2
sub_5_137_0_t:    divw         a6, ra, a7
                  addw         a4, a3, t3
                  divw         s5, t4, s10
                  sraw         a0, t1, t0
                  addi         t3, t3, 5 #update loop 0 counter
                  mulw         t2, t0, a4
                  mulw         a5, s8, s6
                  bltu         t3, s1, sub_5_137_0_t #branch for loop 0
                  bne          s9, a2, sub_5_137_1_t #branch for loop 1
                  addw         t4, a7, t5
                  la           t4, region_0+379 #start load_store_instr_stream_2
                  la           t1, region_0+1528 #start load_store_instr_stream_3
                  la           a3, region_0+1080 #start load_store_instr_stream_1
                  sh           zero, 76(t1)
                  lbu          gp, -97(t1)
                  sb           t6, 199(t4)
                  sh           t3, 24(a3)
                  sb           t0, -213(t4)
                  sb           a5, -35(a3)
                  lbu          a6, -65(t1)
                  la           s1, region_0+1270 #start load_store_instr_stream_0
                  lb           t5, -134(t4)
                  lbu          s11, 58(a3)
                  lh           zero, 2(a3)
                  sb           zero, -173(t1)
                  sb           t3, 615(s1)
                  sb           s11, 60(t4)
                  lb           s5, -193(t4)
                  lbu          t2, -435(s1)
                  lb           s5, -123(t1)
                  sb           a3, 76(t4)
                  lbu          s7, 29(t1)
                  lh           a5, -105(t4) #end load_store_instr_stream_2
                  lbu          t3, -40(t1)
                  sh           a4, -222(t1) #end load_store_instr_stream_3
                  lbu          s6, 583(s1)
                  sb           s4, -55(a3)
                  lh           s4, 2(a3) #end load_store_instr_stream_1
                  lbu          s5, 279(s1)
                  sd           t4, -838(s1) #end load_store_instr_stream_0
                  la           t5, region_1+336 #start riscv_hazard_instr_stream_23
                  sb           t3, -241(t5)
                  sraw         t3, s9, s2
                  lbu          t1, 77(t5)
                  lb           s1, -170(t5)
                  subw         s9, t3, t3
                  lhu          t1, 86(t5)
                  sw           t3, 112(t5)
                  lbu          sp, -21(t5)
                  lbu          s1, 119(t5)
                  srliw        t1, s2, 26
                  subw         t1, sp, t1
                  srliw        s9, s2, 28
                  lbu          s9, 233(t5)
                  lbu          s9, -198(t5)
                  sraiw        sp, t3, 6
                  lw           t1, 4(t5)
                  divuw        s1, sp, t3
                  lb           sp, 10(t5)
                  lb           sp, -7(t5)
                  subw         s1, t1, t3
                  sb           s1, -20(t5)
                  lbu          s1, 225(t5)
                  lbu          sp, -120(t5)
                  lbu          s2, -82(t5)
                  mulw         s1, t1, t3
                  lbu          s1, 1(t5)
                  lh           s1, 68(t5)
                  sh           sp, 30(t5)
                  sllw         sp, sp, sp
                  srliw        s9, sp, 8
                  divuw        t3, t3, s9
                  sraw         s1, s9, s2
                  sb           s1, -104(t5)
                  sraiw        t3, s9, 15
                  addiw        t1, s2, -1029
                  sb           s2, 226(t5)
                  sb           s9, -199(t5) #end riscv_hazard_instr_stream_23
                  la           t2, region_0+280 #start load_store_instr_stream_1
                  sh           s2, -126(t2)
                  la           t0, region_1+1206 #start load_store_instr_stream_0
                  sb           s11, -10(t0)
                  lbu          a5, -15(t0)
                  lbu          s5, -11(t2)
                  lh           a1, 34(t2)
                  lb           a5, 15(t0)
                  sh           gp, -16(t0)
                  lb           s5, 95(t2)
                  sb           ra, -177(t2)
                  lhu          s9, -12(t0)
                  sb           t5, 179(t2) #end load_store_instr_stream_1
                  sw           s7, -6(t0) #end load_store_instr_stream_0
                  la           sp, region_0+1225 #start riscv_load_store_rand_instr_stream_3
                  addiw        t3, t0, 331
                  lhu          t1, -11(sp)
                  sraiw        s3, ra, 18
                  lb           a7, -7(sp)
                  lb           s6, 15(sp)
                  sh           a7, 5(sp)
                  lbu          a4, 2(sp)
                  addw         s3, a2, s9
                  sraiw        s5, a3, 3
                  lb           s2, -6(sp)
                  sllw         s11, a1, s3
                  slliw        zero, gp, 29
                  slliw        s11, a5, 9
                  srlw         s11, s5, s3
                  lb           s3, -10(sp)
                  divw         a7, a4, t6
                  divuw        t6, s0, s6
                  srlw         s5, ra, t3
                  sb           s4, 0(sp)
                  divuw        t3, s3, t3
                  divw         t5, sp, a0
                  addiw        s7, a0, 1669
                  srlw         a3, t0, a3
                  addw         t0, a5, s0
                  addiw        s11, t1, -695
                  sraiw        a2, s11, 17
                  lbu          t4, 3(sp)
                  sraiw        t5, tp, 30
                  sllw         t4, a7, a3
                  divuw        t4, s11, s3
                  sllw         s7, s11, s10
                  sllw         a0, s6, s11
                  lb           ra, -3(sp)
                  sb           s8, -11(sp)
                  lb           s6, 13(sp) #end riscv_load_store_rand_instr_stream_3
                  la           sp, region_0+658 #start riscv_hazard_instr_stream_10
                  lh           s11, -16(sp)
                  srliw        a3, s0, 9
                  sb           s11, 8(sp)
                  lb           s0, -10(sp)
                  lb           s11, -10(sp)
                  lb           s11, -3(sp)
                  divw         a3, s11, s7
                  lb           s0, -11(sp)
                  sb           s9, 0(sp)
                  sllw         a3, s0, a3
                  srliw        s11, s9, 7
                  slliw        s0, s9, 20
                  sraiw        s0, s11, 10
                  sllw         a3, s0, s0
                  remuw        s7, s9, a3
                  addw         s0, a3, s0
                  lhu          s9, -14(sp)
                  mulw         s9, a3, s0
                  mulw         s9, a3, s0
                  sraw         s9, a3, s7
                  remw         s7, s11, s0
                  slliw        s0, s7, 16
                  lb           s0, 13(sp)
                  lbu          s0, -9(sp)
                  addiw        a3, s0, 1047
                  sh           s11, 8(sp)
                  lw           s7, -14(sp)
                  addw         s0, s0, s0
                  lb           s9, -11(sp)
                  lbu          a3, -11(sp)
                  lbu          s9, 11(sp)
                  sb           a3, -16(sp)
                  sllw         a6, s9, a6
                  divuw        s9, s0, a6
                  remw         s9, a3, a6
                  sllw         a6, s9, s0
                  sb           s0, -1(sp)
                  remw         s0, a3, s11
                  sb           s0, 3(sp)
                  divw         s9, a6, s11
                  lb           a6, 7(sp)
                  remw         s11, s0, a6
                  lb           s11, 11(sp)
                  lb           s9, -9(sp)
                  lbu          s11, 3(sp)
                  lbu          s7, 15(sp)
                  sraw         a3, s9, s0
                  sraw         s7, s0, s7
                  addiw        s0, a3, 835
                  sh           a6, 6(sp)
                  slliw        a3, s11, 2
                  sh           s9, -4(sp)
                  ld           s7, 14(sp)
                  remuw        s11, s7, s11
                  sb           a6, 15(sp)
                  divw         s7, s11, a3
                  sb           a3, -12(sp) #end riscv_hazard_instr_stream_10
sub_5_54:         jal          gp, 16f
0:                jal          ra, 11f
1:                jal          ra, 15f
2:                jal          ra, 14f
3:                jal          ra, 5f
4:                jal          ra, 6f
5:                jal          s6, 9f
6:                jal          t1, 12f
7:                jal          ra, 0b
8:                jal          ra, 7b
9:                jal          t4, 1b
10:               jal          t5, 8b
11:               jal          ra, 17f
12:               jal          gp, 18f
13:               jal          t3, 4b
14:               jal          t1, 19f
15:               jal          t1, 13b
16:               jal          ra, 10b
17:               jal          ra, 3b
18:               jal          s1, 2b
19:               addiw        ra, t0, 506
                  la           s6, region_1+76 #start load_store_instr_stream_2
                  la           t3, region_1+251 #start load_store_instr_stream_1
                  lb           s4, 1110(t3)
                  la           a0, region_1+1970 #start load_store_instr_stream_4
                  sb           zero, -174(t3)
                  sd           a7, 1412(s6)
                  la           t2, region_1+1211 #start load_store_instr_stream_3
                  sb           s10, -171(a0)
                  la           a1, region_1+1285 #start load_store_instr_stream_0
                  sh           t3, 602(s6)
                  lh           t4, -27(a1)
                  sh           a5, -6(a0)
                  sh           a2, 1379(t3)
                  sb           s8, 50(a1)
                  sb           s0, 369(s6)
                  sh           s5, 5(t2)
                  sb           t0, -61(s6)
                  lb           s3, -64(a1)
                  sh           t4, -96(a0)
                  lbu          t5, -52(t2)
                  lb           s0, 12(a1)
                  lbu          s2, 1885(s6)
                  lbu          a6, -122(a0)
                  sb           a0, -9(t2)
                  sb           a0, 820(t3)
                  sb           t2, 4(a1)
                  lhu          s1, -53(t2)
                  lh           t1, 61(t2)
                  lb           t6, -41(a0)
                  lh           s4, -158(a0)
                  sb           s4, 26(a1)
                  lb           t1, 61(a1)
                  sd           s9, 1172(s6) #end load_store_instr_stream_2
                  sb           s1, -31(t2) #end load_store_instr_stream_3
                  lh           sp, 23(a1)
                  sb           t4, 402(t3)
                  lbu          a2, 16(a1)
                  lb           s7, 1178(t3) #end load_store_instr_stream_1
                  sb           t4, -86(a0) #end load_store_instr_stream_4
                  lbu          sp, -64(a1) #end load_store_instr_stream_0
                  la           sp, region_0+549 #start riscv_load_store_hazard_instr_stream_13
                  sb           s0, 214(sp)
                  sraw         a6, a2, zero
                  sb           t6, 214(sp)
                  slliw        t6, s0, 16
                  sb           s0, -125(sp)
                  lh           s9, -125(sp)
                  sw           tp, -125(sp)
                  lh           zero, -93(sp)
                  lwu          a4, -93(sp)
                  lbu          s0, -191(sp)
                  lh           s0, -191(sp)
                  lhu          s11, 213(sp)
                  sb           t6, 96(sp) #end riscv_load_store_hazard_instr_stream_13
                  addi         t4, zero, -4 #init loop 0 counter
                  remw         s6, s10, t3
                  addi         ra, zero, -13 #init loop 0 limit
                  mulw         t6, s9, t2
                  slliw        s3, s9, 22
                  sraw         a1, s10, t1
sub_5_133_0_t:    divuw        s4, s8, a4
                  addi         t4, t4, -7 #update loop 0 counter
                  subw         s11, s3, s5
                  remw         gp, s5, tp
                  slliw        t6, tp, 23
                  srliw        t1, s8, 20
                  sllw         t2, a2, a2
                  bge          t4, ra, sub_5_133_0_t #branch for loop 0
                  sllw         a3, s10, t0
                  la           gp, region_0+491 #start load_store_instr_stream_1
                  la           a2, region_1+1262 #start load_store_instr_stream_0
                  lbu          a6, -2(gp)
                  lb           s2, 4(gp)
                  lb           s2, -9(a2)
                  sb           a1, -12(gp)
                  lbu          a3, -2(a2)
                  lhu          ra, 7(gp)
                  lb           t0, -4(a2)
                  sb           s5, 1(gp)
                  lb           a6, -4(a2)
                  lhu          s6, 13(gp) #end load_store_instr_stream_1
                  lb           a3, 15(a2)
                  sb           s8, 14(a2) #end load_store_instr_stream_0
                  la           a5, region_1+1214 #start load_store_instr_stream_1
                  sb           t0, -51(a5)
                  la           a6, region_0+873 #start load_store_instr_stream_0
                  lwu          gp, -6(a5)
                  lh           a4, -58(a5)
                  lb           t5, 115(a6)
                  lh           t6, 53(a6)
                  sh           s6, 16(a5)
                  lbu          t0, 27(a5)
                  sb           a1, 14(a6)
                  sb           a7, 46(a6)
                  lb           t3, 9(a5)
                  sb           a4, -31(a6)
                  sb           sp, -48(a5)
                  lw           t0, 6(a5) #end load_store_instr_stream_1
                  sb           s3, 222(a6) #end load_store_instr_stream_0
                  la           sp, region_1+449 #start riscv_load_store_rand_instr_stream_12
                  sb           s1, 51(sp)
                  srlw         a7, t4, s7
                  lbu          gp, -246(sp)
                  lw           a4, 83(sp)
                  lhu          s7, -119(sp)
                  lhu          t3, -23(sp)
                  lb           s7, -92(sp)
                  sllw         zero, zero, s0
                  subw         t3, a7, s9
                  lb           s4, -18(sp)
                  sraw         a6, a3, s6
                  subw         s5, a1, s10
                  divuw        a3, a2, zero
                  divw         s5, s5, s2
                  sb           s3, -176(sp)
                  sh           t2, -47(sp)
                  sb           a2, -244(sp)
                  sh           t6, -137(sp)
                  lb           s11, -252(sp)
                  lb           s0, 80(sp)
                  divw         a0, a4, a0
                  lbu          a7, 81(sp)
                  sraiw        ra, s10, 19
                  sb           t5, -64(sp)
                  srliw        a6, s2, 16
                  lbu          t0, -218(sp)
                  lbu          a2, 2(sp)
                  sraiw        s2, a1, 24
                  srlw         s5, tp, s2
                  divw         a4, s8, a2
                  remw         t0, tp, sp
                  lb           s11, -214(sp)
                  sb           t2, 18(sp)
                  lbu          a7, 90(sp)
                  sb           gp, -246(sp)
                  remw         a2, s5, s0
                  lb           t1, -23(sp)
                  slliw        t0, gp, 26
                  lhu          t2, 159(sp)
                  sh           s6, -157(sp)
                  divw         s9, a5, s7
                  srliw        s3, s8, 25
                  lb           t4, 194(sp)
                  lh           a4, 181(sp)
                  sb           s5, 212(sp)
                  sh           s4, -35(sp)
                  divuw        t4, t0, a6
                  sh           sp, 189(sp) #end riscv_load_store_rand_instr_stream_12
                  la           a1, region_1+533 #start load_store_instr_stream_3
                  la           s1, region_1+189 #start load_store_instr_stream_2
                  lh           a6, -71(a1)
                  sh           s7, -121(s1)
                  la           a2, region_1+1747 #start load_store_instr_stream_1
                  la           a7, region_1+1989 #start load_store_instr_stream_0
                  lbu          a3, -4(a2)
                  lw           t5, 603(s1)
                  lw           s11, -243(a2)
                  ld           s5, -101(s1)
                  sb           s6, 61(a2)
                  lbu          t4, -40(a1)
                  sb           a3, -20(a7)
                  lh           s11, -75(a1)
                  lb           t1, 1726(s1)
                  sb           s9, -184(a2)
                  sb           s7, -219(a7)
                  lbu          ra, -24(a2)
                  lhu          s7, 225(s1)
                  lhu          s7, 253(a1)
                  lbu          t4, -96(a7)
                  lbu          ra, 223(a2)
                  lh           a0, -215(a7)
                  lhu          t0, -79(a1)
                  sb           s4, -157(a2)
                  lbu          t4, 173(a1)
                  lb           t2, 261(s1)
                  sb           t1, -104(a7)
                  lb           s3, -116(a2)
                  sb           ra, 236(s1) #end load_store_instr_stream_2
                  ld           s9, -123(a2)
                  sb           gp, -134(a2) #end load_store_instr_stream_1
                  lbu          s5, -182(a1) #end load_store_instr_stream_3
                  sb           t1, -35(a7) #end load_store_instr_stream_0
                  la           sp, amo_0+40 #start riscv_lr_sc_instr_stream_15
                  divw         ra, t1, s8
                  slliw        s4, zero, 0
                  lr.d.aq       t0, (sp)
                  subw         t2, s5, t0
                  srliw        s2, t1, 2
                  sllw         zero, zero, s11
                  addiw        a3, s10, 724
                  sllw         s0, s11, sp
                  addiw        a3, s11, 672
                  mulw         s7, tp, s9
                  subw         gp, s8, s6
                  addiw        t0, t0, 741
                  slliw        a7, s8, 25
                  sraw         a6, s5, s4
                  mulw         s1, tp, s6
                  sc.d          s2, s0, (sp) #end riscv_lr_sc_instr_stream_15
                  la           t4, region_1+1814 #start load_store_instr_stream_1
                  lb           s7, -679(t4)
                  la           s3, region_0+193 #start load_store_instr_stream_0
                  sb           t1, -4(s3)
                  lb           gp, -751(t4)
                  lb           ra, -7(s3)
                  lbu          t1, -172(t4)
                  lb           a2, -299(t4)
                  lb           s1, 9(s3)
                  sb           t6, -1055(t4)
                  sh           a0, -9(s3)
                  lb           a1, -1623(t4)
                  sb           tp, 16(s3)
                  sh           s2, -1050(t4)
                  lbu          a0, -1671(t4)
                  lbu          ra, -1492(t4)
                  lhu          sp, -1248(t4) #end load_store_instr_stream_1
                  sb           s8, -16(s3) #end load_store_instr_stream_0
                  addi         gp, zero, -5 #init loop 0 counter
                  srliw        ra, s5, 9
                  remuw        s11, sp, t5
                  sllw         s0, gp, s3
                  remw         s2, zero, a2
                  addi         s9, zero, -3 #init loop 0 limit
sub_5_124_0_t:    addw         a0, s4, s11
                  slliw        t1, s2, 26
                  slliw        s2, t1, 19
                  srliw        s7, a1, 2
                  sraw         t0, a3, t1
                  sllw         t0, s4, t5
                  srlw         t0, a3, s8
                  divw         s6, s6, a3
                  remuw        s4, t5, s0
                  addw         a5, zero, a1
                  addiw        a7, s6, -261
                  srlw         sp, a1, s5
                  mulw         a4, s2, s8
                  sraw         s2, t5, t1
                  slliw        sp, s2, 20
                  srliw        a6, t3, 31
                  sraw         s1, s11, t6
                  addi         gp, gp, 2 #update loop 0 counter
                  mulw         t3, sp, t1
                  sraw         s4, s8, s4
                  addiw        t0, a2, 1839
                  subw         t1, s8, s11
                  beq          gp, s9, sub_5_124_0_t #branch for loop 0
                  divuw        a4, a1, s10
                  la           sp, region_1+1833 #start riscv_load_store_hazard_instr_stream_7
                  lbu          ra, 5(sp)
                  lbu          s0, 5(sp)
                  sb           t5, 5(sp)
                  divuw        s7, gp, s7
                  lbu          t3, -8(sp)
                  sb           t0, -8(sp)
                  srliw        s3, s5, 2
                  lb           t0, -8(sp)
                  srlw         ra, sp, t3
                  slliw        s3, t1, 4
                  lh           s4, 11(sp)
                  sb           a4, -10(sp)
                  sb           zero, -7(sp)
                  sb           a7, -4(sp)
                  lb           a7, -4(sp) #end riscv_load_store_hazard_instr_stream_7
                  la           sp, region_1+1145 #start riscv_hazard_instr_stream_24
                  lb           a2, 1(sp)
                  lhu          zero, 3(sp)
                  lb           zero, -16(sp)
                  slliw        a2, s6, 20
                  remw         a5, t2, zero
                  slliw        zero, t2, 21
                  lw           t5, -5(sp)
                  mulw         s6, zero, a5
                  lbu          zero, -4(sp)
                  addw         t5, a2, a2
                  sraiw        zero, t2, 29
                  addiw        a5, s6, 1609
                  addw         a5, a5, a2
                  addiw        a2, s6, 150
                  lhu          s6, 5(sp)
                  subw         s6, a2, t2
                  sh           s6, 15(sp)
                  remuw        zero, t5, t5
                  lb           a2, -6(sp)
                  lwu          s6, -1(sp)
                  lbu          t2, 10(sp)
                  lbu          a5, -14(sp)
                  lbu          a5, -10(sp) #end riscv_hazard_instr_stream_24
                  la           a0, amo_0+56 #start riscv_amo_instr_stream_17
                  la           a3, amo_0+16
                  la           a1, amo_0+0
                  la           t2, amo_0+40
                  amoor.d.aq    gp, s3, (a0)
                  amomax.d      s0, t5, (t2)
                  remuw        t6, a6, a1
                  amoadd.d      s5, sp, (t2)
                  amoadd.d.aq   s1, s0, (t2) #end riscv_amo_instr_stream_17
                  la           sp, region_0+1376 #start riscv_hazard_instr_stream_22
                  lbu          t2, 25(sp)
                  subw         s1, t2, s4
                  sraiw        s1, a1, 26
                  lb           s4, -107(sp)
                  remuw        s4, s1, t3
                  sh           t3, -122(sp)
                  mulw         s4, s4, t3
                  addw         t3, t2, s1
                  lh           a1, 148(sp)
                  remuw        a6, a1, s1
                  lbu          a1, -69(sp)
                  sw           a6, -148(sp)
                  remw         a6, s1, s4
                  lbu          a6, 176(sp)
                  addiw        s1, a6, 1140
                  sw           a1, -24(sp)
                  sraiw        t3, t3, 4
                  remuw        a6, a1, t3
                  lb           t2, 7(sp)
                  sb           a6, 54(sp)
                  subw         s4, a1, t2
                  mulw         a6, s4, t3
                  divw         a6, s1, a1
                  lw           a1, 52(sp) #end riscv_hazard_instr_stream_22
                  la           s2, region_1+690 #start load_store_instr_stream_1
                  la           t3, region_0+1734 #start load_store_instr_stream_0
                  lh           a1, -6(t3)
                  lb           t5, 541(s2)
                  lwu          a4, 10(t3)
                  sb           a7, 625(s2)
                  lbu          a3, -5(t3)
                  lb           a1, -422(s2)
                  lb           s9, 8(t3)
                  lbu          zero, -363(s2)
                  lbu          a4, 251(s2)
                  lw           a2, 798(s2)
                  sb           t2, 959(s2)
                  lb           t1, 355(s2) #end load_store_instr_stream_1
                  sh           a5, 6(t3) #end load_store_instr_stream_0
sub_5_48:         jal          gp, 6f
0:                jal          t1, 2f
1:                jal          ra, 5f
2:                jal          ra, 4f
3:                jal          ra, 0b
4:                jal          t2, 8f
5:                jal          a4, 7f
6:                jal          a1, 1b
7:                jal          a2, 3b
8:                jal          ra, 9f
9:                jal          ra, 10f
10:               mulw         t0, t0, gp
sub_5_66:         jal          gp, 21f
0:                jal          t1, 7f
1:                jal          ra, 15f
2:                jal          ra, 16f
3:                jal          ra, 9f
4:                jal          ra, 11f
5:                jal          t1, 23f
6:                jal          gp, 18f
7:                jal          ra, 13f
8:                jal          ra, 6b
9:                jal          ra, 19f
10:               jal          gp, 0b
11:               jal          t3, 12f
12:               jal          ra, 10b
13:               jal          t1, 14f
14:               jal          ra, 1b
15:               jal          ra, 20f
16:               jal          t4, 17f
17:               jal          t3, 3b
18:               jal          s4, 5b
19:               jal          ra, 22f
20:               jal          ra, 2b
21:               jal          t1, 4b
22:               jal          gp, 8b
23:               sraiw        s0, a4, 4
                  la           gp, region_1+1528 #start load_store_instr_stream_3
                  la           a4, region_1+1280 #start load_store_instr_stream_2
                  la           t1, region_1+1625 #start load_store_instr_stream_1
                  la           s5, region_1+958 #start load_store_instr_stream_0
                  lbu          s9, -46(t1)
                  sb           s4, 307(s5)
                  lbu          a5, 331(a4)
                  lh           t4, 406(a4)
                  lb           a5, 8(t1)
                  lbu          s11, 469(s5)
                  lb           a1, 1014(s5)
                  sb           a6, -870(s5)
                  lh           t0, 972(s5)
                  sb           a1, -4(t1)
                  sb           s11, -1033(a4)
                  lw           a1, -374(s5)
                  lhu          ra, 14(gp)
                  lb           a7, -64(t1)
                  lbu          a5, 7(gp)
                  lbu          a2, -34(t1)
                  sb           s9, -24(t1)
                  lbu          a5, -83(s5)
                  sb           a1, -191(s5)
                  sb           s2, -5(gp)
                  sb           gp, -38(t1)
                  lb           t0, 11(gp)
                  lbu          a0, 31(t1)
                  sb           a0, -9(gp)
                  sh           s7, -630(a4)
                  lw           a2, 4(gp)
                  sd           a4, 0(gp)
                  lb           t6, -919(s5)
                  lb           t2, 3(gp)
                  lbu          t4, 643(a4) #end load_store_instr_stream_2
                  lb           a2, 9(gp) #end load_store_instr_stream_3
                  lhu          a2, -17(t1) #end load_store_instr_stream_1
                  ld           s7, -270(s5) #end load_store_instr_stream_0
sub_5_55:         jal          gp, 1f
0:                jal          t1, 11f
1:                jal          ra, 25f
2:                jal          t1, 20f
3:                jal          ra, 8f
4:                jal          t5, 15f
5:                jal          t1, 4b
6:                jal          ra, 17f
7:                jal          ra, 13f
8:                jal          ra, 22f
9:                jal          a7, 2b
10:               jal          ra, 6b
11:               jal          s0, 23f
12:               jal          t1, 10b
13:               jal          ra, 16f
14:               jal          ra, 21f
15:               jal          s7, 19f
16:               jal          t1, 0b
17:               jal          ra, 5b
18:               jal          ra, 9b
19:               jal          t1, 3b
20:               jal          ra, 24f
21:               jal          sp, 7b
22:               jal          s1, 14b
23:               jal          ra, 26f
24:               jal          t3, 12b
25:               jal          s11, 18b
26:               sraiw        s5, s6, 31
                  la           s6, region_1+732 #start riscv_load_store_rand_instr_stream_7
                  sraw         s1, t0, t6
                  remw         t5, a3, s5
                  lbu          s3, -13(s6)
                  slliw        t6, zero, 13
                  lb           gp, -5(s6)
                  divuw        t2, a3, s9
                  srliw        a2, t3, 17
                  divuw        s11, a5, tp
                  srlw         s0, a0, a4
                  sllw         t4, t2, a3
                  srlw         s4, a6, gp
                  sw           s0, -16(s6)
                  ld           a2, -12(s6)
                  sraw         t2, s1, gp
                  lbu          a4, -13(s6)
                  divuw        a5, ra, t4
                  addiw        a7, a3, 318
                  lb           t4, 3(s6)
                  sw           ra, 12(s6)
                  lh           a7, -10(s6)
                  lb           a2, 9(s6)
                  sb           sp, -15(s6)
                  lbu          t3, -12(s6)
                  sh           t2, -6(s6)
                  srliw        a0, s11, 12
                  srliw        s4, a2, 6
                  sh           ra, -2(s6)
                  sllw         t4, t0, t2
                  addiw        a0, ra, 1378
                  addw         t2, s3, s6
                  addw         zero, a1, a5
                  sb           s5, 15(s6)
                  srlw         t4, sp, a7
                  sb           s8, -3(s6)
                  lh           t4, 12(s6)
                  slliw        t1, t4, 24
                  slliw        gp, s0, 14
                  slliw        a1, a0, 15
                  mulw         gp, s2, a2
                  lb           a7, 15(s6) #end riscv_load_store_rand_instr_stream_7
                  la           s6, region_0+1395 #start riscv_load_store_rand_instr_stream_11
                  lbu          t5, 287(s6)
                  sllw         a5, s3, s2
                  sllw         s3, a5, t1
                  mulw         a7, sp, t2
                  srlw         s1, zero, t4
                  srlw         s1, a4, a5
                  divuw        zero, s6, s7
                  lb           t5, 154(s6)
                  remuw        t3, a5, t2
                  sb           s5, 276(s6)
                  divw         s7, a3, t5
                  srlw         s7, s3, t6
                  lb           s0, -556(s6)
                  lw           t3, -891(s6)
                  lbu          zero, -1272(s6)
                  lbu          s3, 232(s6)
                  srliw        t5, s4, 17
                  subw         a3, a4, t6
                  addw         t2, s5, s7
                  slliw        s1, s2, 11
                  lh           s0, -1155(s6)
                  addw         s7, s4, tp
                  sllw         s2, t6, s3
                  sb           a0, -102(s6)
                  sb           t4, -453(s6)
                  lwu          s1, 597(s6)
                  lhu          a0, -871(s6)
                  divw         s7, t0, t3
                  lbu          a4, -1097(s6)
                  subw         s1, s10, gp
                  sraiw        s4, s2, 6
                  srliw        t1, a6, 20
                  sb           a7, 508(s6)
                  sllw         t5, sp, t0
                  lhu          t2, -149(s6)
                  lb           t6, -788(s6)
                  lw           t5, -347(s6) #end riscv_load_store_rand_instr_stream_11
                  la           a6, amo_0+48 #start riscv_amo_instr_stream_11
                  la           s6, amo_0+32
                  sraw         a2, s1, a5
                  amomaxu.d.rl  t2, ra, (a6)
                  amominu.d.aq  sp, a7, (a6) #end riscv_amo_instr_stream_11
                  la           sp, region_1+1372 #start riscv_hazard_instr_stream_16
                  lb           a0, 119(sp)
                  mulw         a1, a1, a0
                  mulw         a1, t6, a5
                  addiw        a5, a0, -679
                  remw         a5, a2, t6
                  sh           t6, -154(sp)
                  lb           a2, 161(sp)
                  sb           s0, -50(sp)
                  sllw         a5, a1, t6
                  sb           a2, -205(sp)
                  addiw        a1, a5, 413
                  srliw        a5, a1, 10
                  sw           a0, -164(sp)
                  mulw         a2, a2, a1
                  sh           s0, -64(sp)
                  lb           a1, 55(sp)
                  lb           a1, -19(sp)
                  sb           a0, -131(sp)
                  sraw         a5, t6, a0
                  srlw         a0, a5, a0
                  lhu          t6, 182(sp)
                  mulw         s0, t6, t6
                  lb           a2, -144(sp)
                  sb           t6, -139(sp)
                  sraw         a5, a0, s0
                  divw         a1, t6, a0
                  mulw         t6, t6, s0
                  subw         a0, a0, a0
                  lbu          a1, -215(sp)
                  remuw        a5, a0, a0
                  lb           s0, 176(sp)
                  lb           a0, 207(sp)
                  sb           a5, -32(sp) #end riscv_hazard_instr_stream_16
                  addi         s4, zero, -8 #init loop 0 counter
                  subw         a6, s0, t4
                  sraiw        t6, gp, 29
                  divuw        a5, t6, t0
                  remw         zero, s4, s0
                  srliw        s7, tp, 16
                  remuw        t5, s3, zero
                  subw         sp, s2, t6
                  subw         sp, gp, s7
                  addi         t4, zero, 3 #init loop 0 limit
                  srlw         s2, a7, s7
sub_5_126_0_t:    addw         s2, s4, tp
                  addiw        s2, t3, -1333
                  addi         s4, s4, 8 #update loop 0 counter
                  srlw         a4, a5, s4
                  sraw         s6, s1, tp
                  mulw         s0, t3, s2
                  divw         s3, s10, s3
                  remw         a7, a1, zero
                  divw         a2, a1, t4
                  remuw        zero, a3, t1
                  remw         s9, a2, t4
                  srliw        s3, ra, 28
                  divw         a2, a1, s0
                  bltu         s4, t4, sub_5_126_0_t #branch for loop 0
                  mulw         a6, tp, t5
                  la           a6, region_0+1291 #start load_store_instr_stream_0
                  la           t1, region_0+418 #start load_store_instr_stream_1
                  lb           s0, -147(t1)
                  lwu          s4, -131(a6)
                  lbu          a7, 87(t1)
                  sh           s8, 140(t1)
                  sh           a7, 205(a6)
                  lb           s6, -216(a6)
                  lb           a5, 225(a6)
                  sb           s4, 134(a6)
                  sb           s7, 83(t1)
                  lbu          t3, 211(a6)
                  sb           t4, -67(t1) #end load_store_instr_stream_1
                  lbu          t2, -225(a6) #end load_store_instr_stream_0
                  la           a6, region_0+1221 #start load_store_instr_stream_1
                  la           s1, region_1+844 #start load_store_instr_stream_0
                  lhu          s3, 10(s1)
                  sw           s11, -4(s1)
                  sb           s8, -5(s1)
                  sb           a3, -12(a6)
                  lh           a0, -4(s1)
                  sb           t5, 4(a6)
                  sb           a2, 2(a6)
                  sw           a3, -8(s1)
                  sb           a6, -11(a6)
                  lh           t5, -14(s1)
                  sh           a0, 1(a6) #end load_store_instr_stream_1
                  sh           s11, 16(s1)
                  sb           zero, 11(s1) #end load_store_instr_stream_0
                  la           a3, region_0+1318 #start riscv_hazard_instr_stream_7
                  sb           a7, -133(a3)
                  lh           a4, -250(a3)
                  srliw        a7, s4, 15
                  srlw         t3, s4, zero
                  sb           zero, 57(a3)
                  sb           a4, -123(a3)
                  sb           s2, -29(a3)
                  lb           s4, -37(a3)
                  lb           s4, -169(a3)
                  divw         zero, a7, a4
                  lbu          t3, 11(a3)
                  sraiw        s4, zero, 3
                  sb           s4, -40(a3)
                  lbu          t3, 93(a3)
                  sb           a4, -64(a3)
                  lb           s2, -207(a3)
                  mulw         t3, t3, s4
                  sraiw        s2, a4, 31
                  mulw         a4, zero, a7
                  divuw        a4, s2, t3
                  sb           a7, 195(a3)
                  remw         a7, a4, t3
                  lh           a4, -68(a3)
                  lb           a7, -50(a3)
                  lh           a7, -180(a3)
                  remuw        a4, s2, zero
                  sb           t3, 81(a3)
                  lbu          s2, -66(a3)
                  sb           a7, 21(a3)
                  addw         s2, a7, zero
                  sb           a4, -161(a3)
                  lhu          zero, -86(a3)
                  lb           zero, -20(a3)
                  lhu          t3, -44(a3)
                  lbu          zero, -55(a3)
                  lb           s4, -49(a3)
                  sraiw        a4, zero, 15
                  lbu          a4, -135(a3)
                  lb           a4, -228(a3)
                  subw         s2, a4, a7
                  lh           s2, -102(a3)
                  mulw         t3, a7, s4
                  lbu          t3, -111(a3) #end riscv_hazard_instr_stream_7
sub_5_51:         jal          gp, 22f
0:                jal          t1, 26f
1:                jal          a3, 10f
2:                jal          ra, 13f
3:                jal          ra, 25f
4:                jal          t5, 8f
5:                jal          t4, 19f
6:                jal          gp, 14f
7:                jal          ra, 3b
8:                jal          t1, 2b
9:                jal          s5, 23f
10:               jal          t3, 9b
11:               jal          ra, 12f
12:               jal          ra, 21f
13:               jal          ra, 16f
14:               jal          t1, 24f
15:               jal          gp, 0b
16:               jal          t1, 18f
17:               jal          ra, 1b
18:               jal          ra, 15b
19:               jal          ra, 7b
20:               jal          s3, 5b
21:               jal          gp, 4b
22:               jal          t1, 20b
23:               jal          sp, 6b
24:               jal          sp, 11b
25:               jal          ra, 17b
26:               slliw        s11, a7, 7
                  la           s3, region_0+882 #start load_store_instr_stream_1
                  la           s6, region_0+1760 #start load_store_instr_stream_0
                  la           a4, region_0+1773 #start load_store_instr_stream_3
                  la           ra, region_0+1679 #start load_store_instr_stream_2
                  sh           s0, -51(a4)
                  lbu          t2, -2(ra)
                  sb           a6, -8(ra)
                  lbu          t4, -38(s6)
                  lh           s11, -60(s3)
                  sb           t3, -140(a4)
                  lh           s9, -1(ra)
                  lbu          s7, -9(s6)
                  sh           s10, -8(s3)
                  lbu          t0, -3(s6)
                  sb           a2, 105(a4)
                  lb           gp, -188(a4)
                  lhu          a1, 10(s3)
                  lb           zero, -6(s6)
                  lb           t5, -64(s3)
                  lbu          t3, -9(ra)
                  lhu          s4, -62(s6)
                  lb           t6, -2(ra)
                  lb           a2, 18(a4)
                  lb           s7, 2(ra) #end load_store_instr_stream_2
                  lb           a1, 145(a4)
                  lh           a3, 30(s3) #end load_store_instr_stream_1
                  lbu          a3, 30(s6)
                  sw           tp, 24(s6)
                  lb           t5, 205(a4) #end load_store_instr_stream_3
                  lbu          sp, -7(s6) #end load_store_instr_stream_0
                  la           s1, region_0+1709 #start riscv_load_store_rand_instr_stream_24
                  sh           t1, 7(s1)
                  slliw        ra, s8, 17
                  divuw        s7, a3, gp
                  sllw         a4, s1, s7
                  sraiw        t6, a0, 25
                  lh           s2, -13(s1)
                  srliw        s7, t6, 8
                  divw         s4, t6, s0
                  lbu          a5, 9(s1)
                  sd           a3, -13(s1)
                  lbu          s4, -14(s1)
                  lb           s6, -6(s1)
                  lh           t0, 13(s1)
                  remw         s9, s4, zero
                  srliw        t2, s5, 24
                  srliw        t0, t1, 11
                  remuw        sp, ra, t4
                  divuw        s3, s9, t5
                  addiw        zero, gp, -772
                  mulw         s2, t3, s10
                  srlw         t2, sp, a7
                  lhu          s3, 9(s1)
                  mulw         s4, a3, a1
                  addiw        t3, s3, -1835
                  addw         s9, s5, a0
                  subw         s4, s7, t1
                  addw         s11, tp, a3
                  divuw        a7, s3, s3
                  divw         a0, a2, a3
                  srlw         zero, a5, s3
                  addw         zero, s9, t5
                  slliw        t3, t2, 25
                  ld           ra, -5(s1)
                  lbu          s11, 0(s1) #end riscv_load_store_rand_instr_stream_24
                  la           sp, region_1+1972 #start riscv_load_store_rand_instr_stream_2
                  lbu          t0, -1876(sp)
                  lbu          t1, -1787(sp)
                  lhu          s6, -368(sp)
                  remuw        s2, sp, s10
                  divuw        ra, s0, a0
                  mulw         s3, s2, s0
                  addiw        a7, gp, -1034
                  sraw         a2, s10, s8
                  srlw         t3, a5, gp
                  divw         a6, s8, t4
                  divw         t3, s10, s3
                  divw         a1, a1, s3
                  sllw         t4, s10, a1
                  remuw        t4, s1, t4
                  srlw         t6, gp, t1
                  lbu          a4, -1039(sp)
                  addiw        a2, t6, 1193
                  lh           a0, -452(sp)
                  lb           a1, -1221(sp)
                  sb           s7, -827(sp)
                  sw           gp, -1440(sp)
                  ld           a6, -1796(sp)
                  sb           ra, -1861(sp)
                  subw         gp, a4, s1
                  srlw         gp, a1, a1
                  remw         t1, s5, s8
                  addw         t1, s0, tp
                  remuw        s9, a1, t4
                  sb           a7, -292(sp)
                  srlw         t0, gp, a3
                  sraw         gp, a2, s6
                  remuw        gp, s2, t6
                  ld           a5, -1628(sp)
                  sb           t6, -1871(sp)
                  sllw         a7, s5, s3
                  divuw        gp, s9, a4
                  divuw        a7, s11, t4
                  divw         s0, t1, a3
                  sllw         t5, s4, s4
                  sb           s10, -1344(sp)
                  lh           a3, -1510(sp) #end riscv_load_store_rand_instr_stream_2
sub_5_69:         jal          gp, 10f
0:                jal          ra, 16f
1:                jal          t1, 18f
2:                jal          s4, 3f
3:                jal          t1, 1b
4:                jal          t1, 7f
5:                jal          ra, 14f
6:                jal          ra, 0b
7:                jal          s7, 12f
8:                jal          ra, 20f
9:                jal          t0, 5b
10:               jal          t1, 9b
11:               jal          s9, 15f
12:               jal          a2, 17f
13:               jal          t1, 11b
14:               jal          ra, 19f
15:               jal          sp, 4b
16:               jal          ra, 13b
17:               jal          t1, 8b
18:               jal          t1, 6b
19:               jal          ra, 2b
20:               remw         s3, a6, a2
                  la           a7, region_1+467 #start riscv_load_store_hazard_instr_stream_1
                  srlw         t6, t1, s4
                  srlw         s3, a0, a0
                  lb           s6, 16(a7)
                  lb           a0, 16(a7)
                  sraw         zero, s11, s11
                  subw         t6, t0, sp
                  sb           tp, -128(a7)
                  lbu          s9, 201(a7)
                  lh           t6, 201(a7)
                  lh           a1, 201(a7)
                  lbu          s9, -117(a7)
                  divw         a3, a3, tp
                  sh           s0, -117(a7)
                  lb           s4, 26(a7)
                  lb           t4, -68(a7)
                  sh           s2, -209(a7)
                  lh           s4, -209(a7)
                  mulw         t5, a7, gp
                  lbu          a4, 144(a7)
                  sb           t6, 144(a7)
                  lb           t2, -101(a7)
                  lhu          t1, -101(a7)
                  addw         t4, t4, s7
                  sw           s7, -243(a7) #end riscv_load_store_hazard_instr_stream_1
                  la           sp, region_1+1542 #start riscv_hazard_instr_stream_17
                  subw         a0, a3, a1
                  sb           a3, -46(sp)
                  sw           t5, 50(sp)
                  remuw        a1, a0, t5
                  slliw        a1, a5, 16
                  sraw         a3, a3, a5
                  lb           a3, 39(sp)
                  sraw         a3, a3, t5
                  lb           a1, -61(sp)
                  lhu          a3, -18(sp)
                  slliw        t0, t0, 22
                  remw         t0, t0, a1
                  sb           t0, -54(sp)
                  sw           a0, 58(sp)
                  subw         t0, a3, t0
                  divw         a3, t5, a5
                  lwu          t0, 2(sp)
                  srliw        a5, t0, 23
                  lb           t5, 57(sp)
                  sb           a1, -17(sp)
                  addw         a0, a1, a1
                  lh           t5, 36(sp)
                  addiw        t5, a1, -178
                  lb           a3, 27(sp)
                  divw         t5, t0, t5
                  lb           t0, 25(sp)
                  lh           a5, 40(sp)
                  remuw        t5, t5, t0
                  divw         a1, a1, t5
                  srlw         a0, t5, t5
                  lbu          t0, -31(sp)
                  sb           a1, 59(sp)
                  lw           a5, 54(sp)
                  sllw         a5, t0, a1
                  lb           t0, -9(sp)
                  sb           a3, 15(sp)
                  lbu          a3, 13(sp)
                  sb           t5, 47(sp)
                  lbu          t5, -60(sp)
                  addiw        t5, a3, -1882
                  lbu          a3, 27(sp)
                  divw         a3, t5, t0
                  sb           t5, 48(sp)
                  addw         a0, a1, a3
                  lbu          a1, -41(sp)
                  sb           a0, -35(sp) #end riscv_hazard_instr_stream_17
sub_5_46:         jal          gp, 9f
0:                jal          gp, 3f
1:                jal          ra, 0b
2:                jal          t1, 6f
3:                jal          t1, 10f
4:                jal          ra, 2b
5:                jal          t4, 1b
6:                jal          a2, 11f
7:                jal          ra, 5b
8:                jal          t1, 7b
9:                jal          t1, 8b
10:               jal          ra, 4b
11:               mulw         s9, s4, ra
sub_5_64:         jal          gp, 21f
0:                jal          t1, 25f
1:                jal          s7, 2f
2:                jal          t1, 14f
3:                jal          t1, 8f
4:                jal          s1, 11f
5:                jal          ra, 19f
6:                jal          sp, 10f
7:                jal          t1, 24f
8:                jal          t0, 15f
9:                jal          t1, 12f
10:               jal          ra, 16f
11:               jal          ra, 0b
12:               jal          t1, 22f
13:               jal          ra, 4b
14:               jal          s7, 6b
15:               jal          a5, 13b
16:               jal          sp, 7b
17:               jal          ra, 18f
18:               jal          ra, 23f
19:               jal          ra, 20f
20:               jal          ra, 9b
21:               jal          t1, 1b
22:               jal          ra, 17b
23:               jal          a7, 3b
24:               jal          ra, 5b
25:               srlw         a2, a5, t1
                  la           sp, region_0+711 #start riscv_load_store_rand_instr_stream_1
                  lb           s0, -213(sp)
                  addw         s2, a2, s1
                  sb           t4, -126(sp)
                  sraiw        s2, tp, 28
                  srliw        gp, t2, 30
                  sraw         a3, s2, a5
                  lbu          gp, 70(sp)
                  divuw        t5, ra, s8
                  divuw        s7, t1, zero
                  lbu          s5, -245(sp)
                  slliw        s3, zero, 29
                  divuw        s1, t4, s7
                  mulw         s2, t3, s10
                  addw         t1, t5, a7
                  lh           s7, 47(sp)
                  remuw        a4, s11, s4
                  lhu          zero, -211(sp)
                  lbu          s1, -214(sp)
                  lbu          a3, 94(sp)
                  mulw         s7, a4, s4
                  sb           t2, 103(sp)
                  srliw        a2, s3, 4
                  lh           t2, -193(sp)
                  slliw        zero, t5, 14
                  slliw        t3, a3, 30
                  lw           a1, 89(sp)
                  remuw        s3, s0, s5
                  slliw        a7, a3, 3
                  srlw         s11, a0, s7
                  lb           a1, 115(sp)
                  ld           ra, 89(sp)
                  ld           s6, 41(sp)
                  sraiw        a5, a0, 19
                  lbu          a0, 196(sp)
                  srlw         a4, s11, s11
                  lbu          a6, -54(sp)
                  srliw        s1, a1, 9
                  divw         s9, s10, ra
                  mulw         a6, s10, t3
                  sb           s6, 9(sp) #end riscv_load_store_rand_instr_stream_1
                  la           s3, region_0+515 #start load_store_instr_stream_0
                  la           t3, region_1+886 #start load_store_instr_stream_1
                  sb           t6, -651(t3)
                  lbu          t0, -114(s3)
                  lbu          gp, -506(s3)
                  sb           t0, 318(t3)
                  sb           s3, 611(t3)
                  lh           t6, 593(s3)
                  sb           s10, -389(s3)
                  sb           tp, 998(t3)
                  lbu          s6, -787(t3)
                  lbu          a4, 1340(s3)
                  ld           a3, 962(t3)
                  lbu          s2, 773(s3)
                  lbu          t5, 351(t3)
                  lhu          a3, 132(t3)
                  lbu          a0, 1035(t3) #end load_store_instr_stream_1
                  lbu          a7, -146(s3)
                  lbu          sp, 554(s3) #end load_store_instr_stream_0
sub_5_61:         jal          gp, 6f
0:                jal          t1, 10f
1:                jal          ra, 11f
2:                jal          ra, 1b
3:                jal          s1, 9f
4:                jal          ra, 13f
5:                jal          ra, 15f
6:                jal          ra, 3b
7:                jal          ra, 4b
8:                jal          s1, 12f
9:                jal          ra, 14f
10:               jal          t1, 2b
11:               jal          ra, 8b
12:               jal          t1, 5b
13:               jal          ra, 0b
14:               jal          ra, 7b
15:               srliw        s1, s7, 16
                  la           s4, region_1+1698 #start load_store_instr_stream_3
                  la           s6, region_1+24 #start load_store_instr_stream_2
                  la           sp, region_1+1353 #start load_store_instr_stream_1
                  la           s1, region_1+1536 #start load_store_instr_stream_0
                  lb           a7, 393(sp)
                  sb           t6, 29(s1)
                  sb           gp, 63(s6)
                  sb           t0, -24(s4)
                  sb           s11, -59(s1)
                  lb           s3, 44(s4)
                  sh           s9, -375(sp)
                  sb           t3, -23(s6)
                  lb           t6, -41(s1)
                  lbu          ra, -61(s4)
                  lbu          ra, 17(s4)
                  lb           a6, 47(s4)
                  lb           zero, -38(s1)
                  lhu          a6, -26(s1)
                  ld           t6, 48(s1)
                  lhu          s7, -651(sp)
                  lb           a5, 33(s1)
                  lbu          a2, -804(sp)
                  lb           a6, -1304(sp)
                  lb           ra, -27(s1)
                  sh           s4, -46(s4)
                  lb           s11, -12(sp)
                  lbu          a7, 35(s6)
                  lbu          a6, 5(s4)
                  lbu          a3, -508(sp)
                  lbu          s9, 11(s4)
                  lbu          s3, -645(sp)
                  sd           s7, 30(s4)
                  lb           t2, 30(sp)
                  lbu          a6, -23(s1)
                  sh           a7, 20(s4) #end load_store_instr_stream_3
                  lbu          a5, 538(sp) #end load_store_instr_stream_1
                  lhu          s9, -4(s6)
                  sb           ra, -13(s6) #end load_store_instr_stream_2
                  lb           ra, -15(s1) #end load_store_instr_stream_0
                  la           sp, region_1+249 #start riscv_load_store_hazard_instr_stream_8
                  subw         a3, zero, t6
                  sb           a2, -11(sp)
                  lb           gp, -16(sp)
                  lb           a6, -16(sp)
                  addw         s7, t5, t0
                  lbu          s2, -14(sp)
                  addw         s4, gp, t3
                  lb           a0, -14(sp)
                  lbu          a4, 9(sp)
                  lh           t3, -11(sp)
                  sh           s1, -11(sp)
                  lbu          zero, 7(sp)
                  lb           s9, 7(sp)
                  srliw        ra, a7, 12
                  lbu          a7, 14(sp) #end riscv_load_store_hazard_instr_stream_8
                  la           a1, region_1+1524 #start load_store_instr_stream_0
                  la           s9, region_0+1100 #start load_store_instr_stream_1
                  sd           a0, 204(a1)
                  lb           t2, 50(a1)
                  lw           s7, 32(s9)
                  sb           a2, 53(a1)
                  sh           s4, 204(a1)
                  lw           t0, -16(a1)
                  lh           s2, -60(s9)
                  sw           tp, -36(s9)
                  lb           s4, -177(a1)
                  sb           a3, -9(s9)
                  sh           t2, 36(a1)
                  lbu          gp, 61(s9)
                  lbu          a0, 29(s9) #end load_store_instr_stream_1
                  lbu          zero, 77(a1)
                  lbu          t6, 207(a1)
                  lw           s5, -212(a1) #end load_store_instr_stream_0
                  la           s5, amo_0+48 #start riscv_amo_instr_stream_6
                  la           sp, amo_0+0
                  amoswap.d.rl  s4, zero, (s5)
                  remuw        a0, tp, t2
                  amomaxu.d     t6, s11, (s5)
                  amomaxu.d.aq  a5, t2, (s5)
                  srliw        t6, t0, 19
                  amomin.d      a3, a2, (sp) #end riscv_amo_instr_stream_6
                  la           s3, region_1+450 #start load_store_instr_stream_1
                  lb           s9, -423(s3)
                  la           ra, region_0+1403 #start load_store_instr_stream_0
                  lbu          a7, 226(s3)
                  lb           a6, 525(s3)
                  lbu          s2, -701(ra)
                  lbu          t6, 422(ra)
                  lb           t5, -35(ra)
                  sb           s0, 383(s3)
                  ld           s0, -467(ra)
                  lw           s2, 778(s3)
                  sb           s7, 1439(s3)
                  lb           zero, -114(ra)
                  sb           t5, -342(s3) #end load_store_instr_stream_1
                  lb           sp, -264(ra) #end load_store_instr_stream_0
                  la           sp, region_1+1764 #start riscv_hazard_instr_stream_1
                  lw           a2, -112(sp)
                  addw         t0, a2, a2
                  sraw         t1, a2, a6
                  subw         s11, a2, a7
                  lbu          s11, -46(sp)
                  subw         t1, t0, s11
                  mulw         t0, t1, a2
                  lb           a2, -253(sp)
                  lb           a7, -151(sp)
                  addw         t1, a7, t1
                  lbu          s11, 94(sp)
                  divuw        a7, a7, a2
                  addw         a6, a7, t1
                  sb           a6, -2(sp)
                  slliw        a2, s11, 10
                  lbu          t0, 203(sp)
                  srliw        a2, a2, 20
                  divuw        s11, s11, a6
                  addw         a7, t1, a6
                  sh           a7, -94(sp)
                  lhu          a7, -38(sp)
                  lbu          a2, 97(sp) #end riscv_hazard_instr_stream_1
                  addi         s0, zero, 10 #init loop 0 counter
                  subw         s4, gp, s0
                  addi         t0, zero, 10 #init loop 0 limit
                  divuw        gp, a5, t2
sub_5_131_0_t:    mulw         a5, s9, s2
                  addi         s0, s0, -9 #update loop 0 counter
                  bgeu         s0, t0, sub_5_131_0_t #branch for loop 0
                  addw         t3, t5, s2
sub_5_60:         jal          gp, 15f
0:                jal          s1, 12f
1:                jal          t1, 4f
2:                jal          s0, 7f
3:                jal          s7, 16f
4:                jal          ra, 11f
5:                jal          ra, 26f
6:                jal          t1, 14f
7:                jal          ra, 22f
8:                jal          ra, 5b
9:                jal          ra, 17f
10:               jal          sp, 19f
11:               jal          ra, 6b
12:               jal          t4, 8b
13:               jal          t1, 10b
14:               jal          gp, 9b
15:               jal          t1, 18f
16:               jal          ra, 1b
17:               jal          t0, 25f
18:               jal          t1, 24f
19:               jal          ra, 23f
20:               jal          a3, 0b
21:               jal          t1, 2b
22:               jal          ra, 20b
23:               jal          a4, 21b
24:               jal          t1, 3b
25:               jal          t1, 13b
26:               srliw        a7, a1, 17
                  la           sp, region_0+429 #start riscv_load_store_rand_instr_stream_14
                  lhu          s9, -61(sp)
                  lb           t6, 159(sp)
                  slliw        a6, a5, 26
                  sb           s9, 218(sp)
                  lhu          zero, 35(sp)
                  sb           t2, 254(sp)
                  sb           s10, 128(sp)
                  remw         gp, s5, t1
                  sh           a0, -239(sp)
                  sraiw        a5, gp, 14
                  sd           s7, -197(sp)
                  lwu          t3, 163(sp)
                  srliw        s9, t1, 22
                  lb           s1, 230(sp)
                  remuw        gp, sp, t4
                  lh           a3, -151(sp)
                  sraiw        t2, gp, 12
                  lb           t1, -118(sp)
                  lb           s6, -35(sp)
                  remw         t1, a2, a5
                  subw         a3, s11, zero
                  sb           a2, 216(sp)
                  lh           a0, 31(sp)
                  sllw         t5, s1, t6
                  lb           t6, 249(sp)
                  lbu          gp, -70(sp)
                  sd           t6, -229(sp)
                  sllw         s9, t6, ra
                  sb           s1, 134(sp)
                  sraiw        a5, tp, 14
                  lb           a0, -191(sp)
                  addiw        a2, a0, 644
                  lh           s5, 79(sp)
                  srliw        t0, ra, 3
                  sllw         s4, s2, a7
                  sb           t0, -192(sp)
                  lbu          s9, -111(sp)
                  sb           t6, 223(sp)
                  divw         a2, s5, zero
                  sb           t4, 173(sp)
                  lb           a7, 162(sp)
                  lbu          t3, 74(sp) #end riscv_load_store_rand_instr_stream_14
                  la           t5, amo_0+56 #start riscv_lr_sc_instr_stream_16
                  sraiw        a6, sp, 18
                  lr.d.aq       t3, (t5)
                  subw         zero, s3, tp
                  sc.d.aq       s7, a4, (t5) #end riscv_lr_sc_instr_stream_16
                  la           a2, region_0+1559 #start riscv_hazard_instr_stream_15
                  lbu          s1, -962(a2)
                  srlw         s0, a0, a0
                  lb           s1, -264(a2)
                  sb           t3, 348(a2)
                  lbu          a4, -862(a2)
                  lbu          s11, -310(a2)
                  mulw         a4, s0, t3
                  sllw         s11, s0, t3
                  addw         s0, a0, s0
                  sh           s11, -1423(a2)
                  lbu          a0, -915(a2)
                  mulw         a4, s11, a4
                  addiw        a0, s0, 1927
                  srlw         s0, s1, a4
                  sllw         t3, s0, s1
                  srlw         a0, t3, a4
                  remw         s11, a4, s11
                  mulw         t3, s1, a0
                  mulw         s0, a0, s11
                  sh           s1, -721(a2)
                  sh           a0, -329(a2)
                  lbu          s0, -366(a2)
                  lbu          t3, -482(a2)
                  remw         a0, s1, s11
                  lbu          a4, -1436(a2)
                  addw         a0, s1, s11
                  lbu          s0, -328(a2)
                  subw         s1, s11, t3
                  lbu          s0, -235(a2)
                  sllw         a0, a0, s11
                  lw           a0, -615(a2)
                  addiw        s1, a0, 863
                  sraiw        t3, a0, 8
                  lbu          s0, 394(a2)
                  sraw         a0, s11, t3
                  remw         t3, t3, s1
                  sb           a4, -1394(a2) #end riscv_hazard_instr_stream_15
                  la           t1, region_0+1800 #start riscv_hazard_instr_stream_25
                  mulw         a2, a2, s11
                  lb           zero, 13(t1)
                  srlw         zero, s11, s11
                  sd           s2, -8(t1)
                  addiw        a1, s5, -977
                  lh           zero, 2(t1)
                  mulw         a2, s2, a1
                  addw         s11, a1, a1
                  sb           a2, 15(t1)
                  addw         a1, a1, s11
                  mulw         s5, s5, s2
                  srlw         s2, a2, s2
                  lw           a2, -12(t1)
                  lbu          s2, 12(t1)
                  addiw        zero, a1, 1952
                  lh           a2, -10(t1)
                  sllw         zero, s5, a2
                  divw         a2, s2, a2
                  sh           a2, -14(t1)
                  divuw        s2, a2, s11
                  sh           s2, -2(t1)
                  sh           s11, -10(t1)
                  sllw         s11, a2, a1
                  subw         a1, s11, s11
                  sllw         a1, a2, s11
                  divuw        a1, s5, s5
                  remw         s5, a1, zero
                  sb           s5, -15(t1)
                  sraiw        a2, a2, 12
                  srlw         zero, a2, s11
                  sraw         a1, s11, a1
                  lhu          s11, -4(t1)
                  mulw         a1, a1, s11
                  lb           s2, 15(t1)
                  lb           s2, 4(t1)
                  lbu          s11, 1(t1)
                  slliw        s5, a2, 14
                  mulw         a2, a2, a1
                  lbu          a1, -13(t1)
                  lb           a1, -1(t1)
                  lbu          a2, 10(t1)
                  lb           s11, 5(t1)
                  divw         s5, zero, s2
                  lb           s11, 9(t1)
                  sw           a1, 12(t1)
                  srlw         s5, zero, a1
                  lhu          zero, -2(t1)
                  lbu          zero, -7(t1) #end riscv_hazard_instr_stream_25
                  la           s11, amo_0+8 #start riscv_amo_instr_stream_13
                  la           s2, amo_0+40
                  amominu.d.rl  s1, s6, (s2)
                  slliw        t2, t6, 26
                  amoswap.d     t4, s2, (s11)
                  sllw         t5, s11, t4
                  amoadd.d.aq   s9, a7, (s11)
                  amoor.d       t5, s7, (s11)
                  amoadd.d.aq   s0, t0, (s2)
                  subw         t6, s11, sp
                  amoxor.d.aq   sp, s8, (s2)
                  amoand.d      a2, t4, (s2)
                  amoand.d.aq   t2, sp, (s2) #end riscv_amo_instr_stream_13
                  la           t1, region_0+785 #start riscv_load_store_hazard_instr_stream_18
                  divw         a0, t3, ra
                  lb           s2, -458(t1)
                  sllw         s4, a1, s1
                  sb           a4, 1098(t1)
                  lbu          a6, 29(t1)
                  lbu          t2, 29(t1)
                  sraw         s2, tp, s0
                  lw           s5, 55(t1)
                  lh           s6, 55(t1)
                  sb           a2, 652(t1)
                  sllw         a0, s10, a2
                  lhu          s9, 1067(t1)
                  lbu          s2, -252(t1)
                  addiw        t0, t1, 659
                  lb           a2, -166(t1)
                  sb           tp, -131(t1)
                  lb           t5, 1010(t1) #end riscv_load_store_hazard_instr_stream_18
                  la           a3, region_1+1906 #start riscv_load_store_rand_instr_stream_20
                  subw         s1, ra, s2
                  sb           zero, -925(a3)
                  addw         t0, t3, t4
                  lbu          s6, -1035(a3)
                  sb           a7, -418(a3)
                  sh           t6, -400(a3)
                  lh           t2, 88(a3)
                  lbu          a2, -1815(a3)
                  remuw        a4, sp, sp
                  addiw        s7, a7, -998
                  addw         t3, t0, a4
                  addiw        s6, a0, -1345
                  sb           s8, -1271(a3)
                  divw         gp, s5, s2
                  sb           ra, -1677(a3)
                  lhu          s2, -1720(a3)
                  sh           a1, -642(a3)
                  lbu          a0, -95(a3)
                  sllw         a4, a7, t4
                  sb           t3, -1196(a3)
                  remuw        sp, t2, s10
                  sllw         a4, a2, gp
                  sraw         a0, a1, a5
                  srliw        s1, a2, 1
                  sw           s6, -1878(a3)
                  srliw        a6, s11, 24
                  sb           t2, -361(a3)
                  mulw         a0, t0, s2
                  sb           t6, -103(a3)
                  lb           s0, -590(a3)
                  addw         a5, s2, t5
                  sraiw        sp, s10, 26
                  lbu          a4, -1701(a3)
                  sh           s6, -568(a3)
                  remw         s1, a0, s1
                  srliw        a7, a3, 22
                  lbu          t5, -1248(a3)
                  addiw        a7, s2, -992
                  lbu          s0, -1822(a3)
                  sh           ra, -1842(a3) #end riscv_load_store_rand_instr_stream_20
                  la           a5, region_1+379 #start riscv_load_store_hazard_instr_stream_3
                  sb           t0, 15(a5)
                  lh           s4, 15(a5)
                  lh           s5, 15(a5)
                  lhu          zero, 15(a5)
                  mulw         s5, ra, a2
                  lb           a7, 15(a5)
                  divuw        s6, a4, zero
                  sb           a2, 15(a5)
                  sb           s2, 15(a5)
                  lb           s9, 15(a5)
                  sb           a6, 15(a5)
                  sh           s3, 15(a5)
                  lh           a2, 15(a5)
                  lh           a7, 15(a5)
                  lh           t5, 15(a5)
                  lb           s9, 15(a5)
                  sb           a0, 15(a5)
                  lbu          zero, 15(a5)
                  lb           a0, 15(a5)
                  addiw        s6, s4, 766
                  divuw        s1, s0, t5
                  sh           ra, 15(a5)
                  lb           s2, 15(a5) #end riscv_load_store_hazard_instr_stream_3
                  la           t4, amo_0+16 #start riscv_amo_instr_stream_12
                  la           t0, amo_0+56
                  amoxor.d      s2, s11, (t0)
                  divw         s7, s10, s2
                  srliw        s6, s2, 22
                  amoswap.d.rl  a4, t4, (t0)
                  srlw         a6, zero, t4
                  amomax.d.aq   s6, t3, (t4)
                  amomin.d.aq   s5, t2, (t0)
                  remw         s9, a2, s5
                  amoxor.d.aq   a7, a7, (t0)
                  amoxor.d.aq   ra, s10, (t0) #end riscv_amo_instr_stream_12
                  la           a5, region_1+1858 #start load_store_instr_stream_3
                  la           a1, region_1+937 #start load_store_instr_stream_2
                  la           s7, region_1+667 #start load_store_instr_stream_0
                  la           t2, region_1+713 #start load_store_instr_stream_1
                  la           gp, region_1+1964 #start load_store_instr_stream_4
                  lw           s6, 41(s7)
                  lh           t3, -16(gp)
                  sh           s9, 203(t2)
                  lh           s5, 3(a1)
                  lwu          ra, 37(s7)
                  lbu          s0, -45(a5)
                  lbu          ra, -36(a5)
                  lh           a6, -29(t2)
                  lhu          s4, -77(s7)
                  lh           s6, 169(t2)
                  lh           a0, -4(a5)
                  lbu          t6, 186(t2)
                  lhu          s5, -32(a5)
                  lh           s1, 5(a1)
                  sh           t0, -5(a1)
                  sb           a0, 66(s7)
                  lbu          t5, 256(t2)
                  sb           t5, -54(s7)
                  sb           s10, 22(a5)
                  sb           s9, 4(a1)
                  lhu          a0, -8(gp)
                  lh           s1, 233(t2)
                  lbu          s5, -55(a5)
                  lb           zero, -197(t2)
                  lhu          a3, -10(gp)
                  lb           a3, -98(s7)
                  sb           s11, -7(gp)
                  lw           s5, 203(t2) #end load_store_instr_stream_1
                  lbu          t4, 4(a5)
                  lh           zero, -141(s7)
                  lhu          a7, 15(a1)
                  sb           tp, 25(a5)
                  ld           zero, 62(a5)
                  sb           s4, 188(s7)
                  sb           t4, -7(a1) #end load_store_instr_stream_2
                  sb           a1, -20(a5) #end load_store_instr_stream_3
                  lh           a2, -2(gp) #end load_store_instr_stream_4
                  lbu          s6, -216(s7) #end load_store_instr_stream_0
                  la           a5, region_1+1136 #start load_store_instr_stream_1
                  la           sp, region_1+173 #start load_store_instr_stream_3
                  la           t2, region_1+1552 #start load_store_instr_stream_4
                  sb           s6, -2(sp)
                  la           s11, region_1+667 #start load_store_instr_stream_0
                  lbu          s7, -27(a5)
                  la           s4, region_1+1059 #start load_store_instr_stream_2
                  lhu          a3, 70(a5)
                  sb           t5, -46(sp)
                  lb           a3, 10(s4)
                  sb           t5, -11(t2)
                  lw           t4, -49(sp)
                  sh           t0, 803(s11)
                  lbu          t5, -460(s11)
                  sb           s2, 2(sp)
                  lbu          t4, 0(s4)
                  lb           a4, 8(s4)
                  lwu          a2, 59(sp)
                  lbu          t1, 428(s11)
                  lbu          t5, 746(s11)
                  lb           a3, -22(sp)
                  lbu          t5, -11(t2)
                  lbu          a1, -125(a5)
                  lbu          s5, -31(sp)
                  lb           a3, -2(s4)
                  lbu          a4, 10(s4)
                  lbu          ra, -61(a5)
                  lbu          a1, 1142(s11)
                  lhu          t0, -309(s11)
                  sh           s6, 4(t2)
                  lbu          a7, -24(sp)
                  lhu          a0, 14(t2)
                  sb           s6, 27(a5)
                  lwu          t5, 925(s11)
                  lb           a2, 10(t2)
                  lb           zero, -12(sp)
                  lbu          a0, 53(a5)
                  lhu          gp, -238(a5) #end load_store_instr_stream_1
                  lb           a1, 13(t2)
                  lb           s9, 539(s11)
                  sh           a0, -3(s4)
                  sb           a1, 11(s4) #end load_store_instr_stream_2
                  sb           s2, -6(sp) #end load_store_instr_stream_3
                  lbu          s0, 15(t2) #end load_store_instr_stream_4
                  lb           s0, 772(s11) #end load_store_instr_stream_0
                  la           t0, amo_0+16 #start riscv_lr_sc_instr_stream_7
                  subw         a0, a7, t1
                  sllw         a1, t6, s11
                  addw         t3, ra, a2
                  lr.d.aq       t6, (t0)
                  slliw        s1, s5, 11
                  addw         a3, s7, s6
                  sc.d.aq       a7, s0, (t0) #end riscv_lr_sc_instr_stream_7
sub_5_47:         jal          gp, 21f
0:                jal          ra, 20f
1:                jal          ra, 12f
2:                jal          s7, 3f
3:                jal          ra, 14f
4:                jal          ra, 13f
5:                jal          ra, 22f
6:                jal          a3, 18f
7:                jal          t0, 11f
8:                jal          ra, 0b
9:                jal          ra, 16f
10:               jal          ra, 7b
11:               jal          ra, 8b
12:               jal          ra, 9b
13:               jal          ra, 17f
14:               jal          ra, 6b
15:               jal          ra, 10b
16:               jal          ra, 4b
17:               jal          ra, 15b
18:               jal          ra, 19f
19:               jal          ra, 1b
20:               jal          ra, 5b
21:               jal          ra, 2b
22:               srliw        t1, a5, 17
                  la           s3, region_0+1542 #start riscv_load_store_hazard_instr_stream_4
                  sb           t6, 75(s3)
                  lb           s4, 75(s3)
                  lb           zero, 75(s3)
                  lb           s2, 75(s3)
                  lb           zero, 75(s3)
                  sb           t0, 75(s3)
                  sraw         s1, tp, a3
                  addw         s0, s9, tp
                  lb           s9, 75(s3)
                  sraiw        s2, tp, 23
                  lbu          t6, 75(s3)
                  sraw         a1, t5, t5
                  sllw         t1, t3, s8
                  sb           sp, 75(s3)
                  sb           tp, 75(s3)
                  lb           a2, 75(s3) #end riscv_load_store_hazard_instr_stream_4
                  la           sp, region_1+318 #start riscv_hazard_instr_stream_18
                  sraw         s1, a4, s1
                  slliw        a3, s1, 19
                  divw         s6, s9, a4
                  mulw         a4, s9, a4
                  divw         s1, s6, s9
                  sraiw        a4, s9, 30
                  remuw        s6, s9, a3
                  subw         s6, s9, a4
                  divuw        a3, s1, s6
                  sllw         a1, a1, a1
                  remuw        s9, a4, s1
                  lbu          a3, -13(sp)
                  srlw         a4, s1, a3
                  lwu          a4, -14(sp)
                  remuw        s6, s1, s9
                  sb           s1, 7(sp)
                  sd           s9, -6(sp)
                  sb           s1, -1(sp)
                  remuw        s9, a1, a1
                  sraiw        s6, a3, 9
                  divw         a3, a3, a3
                  sraw         s9, a1, a4
                  remw         a4, s1, s6
                  divuw        s6, s9, a1
                  lb           s1, -9(sp)
                  addw         s1, a1, s6
                  divw         s1, s6, a1
                  addw         s6, s6, s9
                  sw           s9, -14(sp)
                  lb           s1, 1(sp)
                  lb           a1, 3(sp)
                  divuw        s6, a3, s9
                  sw           s6, -6(sp)
                  divuw        s9, s1, a1
                  subw         s1, a4, s9
                  remuw        a1, a4, s6
                  sraiw        s6, a1, 6
                  mulw         a1, s6, a3
                  lbu          s1, 1(sp) #end riscv_hazard_instr_stream_18
                  addi         a3, zero, -10 #init loop 1 counter
                  mulw         ra, a4, s3
                  subw         a2, gp, s8
                  divuw        a7, s5, a6
                  addiw        s4, a1, 875
                  addi         a4, zero, -18 #init loop 1 limit
                  slliw        a5, a6, 27
                  mulw         a7, s7, t3
sub_5_123_1_t:    remuw        t5, t6, s3
                  addi         a3, a3, -7 #update loop 1 counter
                  srliw        t2, a1, 13
                  addiw        t4, t0, -851
                  remuw        s1, s6, s1
                  divuw        ra, a5, s1
                  addi         s11, zero, 7 #init loop 0 counter
                  addi         s2, zero, 5 #init loop 0 limit
                  sllw         t3, s3, s9
                  srlw         t2, ra, s5
                  sraiw        a0, gp, 27
                  remuw        sp, s1, t5
                  remuw        s0, a6, s3
                  remw         t1, t3, s7
sub_5_123_0_t:    divw         t0, t5, t3
                  addi         s11, s11, -4 #update loop 0 counter
                  bgeu         s11, s2, sub_5_123_0_t #branch for loop 0
                  srliw        a0, a7, 2
                  divuw        a7, t6, t6
                  slliw        t4, a5, 26
                  addiw        t5, t2, 975
                  bge          a3, a4, sub_5_123_1_t #branch for loop 1
                  mulw         a6, gp, a7
                  addi         a7, zero, -7 #init loop 0 counter
                  sraw         gp, t5, s4
                  addi         a6, zero, 11 #init loop 0 limit
sub_5_141_0_t:    addw         sp, ra, a5
                  addi         a7, a7, 3 #update loop 0 counter
                  remw         s11, a2, a5
                  blt          a7, a6, sub_5_141_0_t #branch for loop 0
                  slliw        a0, ra, 2
                  la           a2, amo_0+16 #start riscv_lr_sc_instr_stream_10
                  sraiw        t0, s0, 23
                  remuw        a3, a3, t0
                  sraw         sp, s0, t0
                  remw         s3, ra, a4
                  lr.d          a1, (a2)
                  srlw         a5, ra, a3
                  sc.d.aq       sp, s1, (a2) #end riscv_lr_sc_instr_stream_10
                  la           s3, amo_0+56 #start riscv_lr_sc_instr_stream_2
                  addw         zero, ra, s7
                  sraiw        t4, gp, 6
                  divuw        a5, t0, s9
                  sraw         s11, s3, a6
                  remw         a7, s2, gp
                  srlw         t3, s0, a1
                  divuw        t2, t1, t5
                  subw         a3, s3, a2
                  lr.d          s1, (s3)
                  sc.d.aq       a6, s11, (s3) #end riscv_lr_sc_instr_stream_2
                  la           a7, amo_0+8 #start riscv_amo_instr_stream_9
                  la           s7, amo_0+56
                  la           ra, amo_0+24
                  la           s5, amo_0+32
                  amoor.d.rl    s4, a0, (s5)
                  amoor.d       s2, s5, (a7)
                  amoxor.d      gp, t4, (ra)
                  amomaxu.d     s6, s5, (s5)
                  amoor.d.aq    t5, s9, (s7)
                  amominu.d.rl  a2, t0, (a7)
                  addiw        a4, s0, 1971
                  addiw        a6, t3, -529
                  amoor.d.rl    a3, t6, (s5)
                  amoadd.d.rl   a1, ra, (s5)
                  amoand.d      t2, s5, (ra)
                  amoand.d.rl   t1, zero, (s7) #end riscv_amo_instr_stream_9
                  la           t1, region_1+761 #start load_store_instr_stream_0
                  lb           s2, 248(t1)
                  la           t6, region_1+831 #start load_store_instr_stream_1
                  lh           s5, 785(t1)
                  sb           a5, 3(t6)
                  lbu          s9, -5(t6)
                  lh           s7, 609(t1)
                  sb           s11, 11(t6)
                  lb           t4, -150(t1)
                  sb           a6, -4(t6)
                  lb           zero, -8(t6)
                  sb           a1, 584(t1)
                  lw           s0, -161(t1)
                  sh           t5, -9(t6)
                  lbu          s2, 14(t6)
                  lbu          a2, 2(t6)
                  lbu          zero, 5(t6)
                  sb           a3, -12(t6) #end load_store_instr_stream_1
                  lh           t4, 51(t1) #end load_store_instr_stream_0
                  la           gp, amo_0+48 #start riscv_lr_sc_instr_stream_3
                  sraiw        zero, s11, 13
                  remw         s7, s0, a3
                  srlw         a5, s5, s2
                  remw         a4, a1, s10
                  remuw        a2, ra, s10
                  srliw        s9, tp, 8
                  lr.d          s7, (gp)
                  sllw         t6, t5, t1
                  remw         s2, s1, gp
                  sraw         a5, a1, a4
                  sllw         ra, s11, t4
                  sc.d.rl       ra, s10, (gp) #end riscv_lr_sc_instr_stream_3
                  la           sp, region_0+1971 #start riscv_load_store_hazard_instr_stream_0
                  lb           s6, 10(sp)
                  sb           t5, 5(sp)
                  divw         t3, a6, zero
                  sraiw        zero, s1, 12
                  lb           s5, -4(sp)
                  sw           s1, -15(sp)
                  sraiw        s11, s6, 4
                  sw           t3, 1(sp)
                  sw           ra, -3(sp)
                  divuw        t3, a0, a7
                  lb           a1, -12(sp)
                  sllw         zero, ra, s7
                  sb           s9, -12(sp)
                  lb           a1, -9(sp)
                  lb           a6, 0(sp)
                  remuw        s7, t1, s6
                  ld           a2, -11(sp) #end riscv_load_store_hazard_instr_stream_0
                  addi         s0, zero, 10 #init loop 1 counter
                  remuw        t6, sp, a4
                  mulw         t1, s8, s4
                  addi         a0, zero, 10 #init loop 1 limit
                  slliw        s7, t4, 8
                  sraiw        t0, t1, 26
                  sraw         t3, a6, s8
                  srliw        s7, a0, 3
                  sraiw        s1, t2, 27
sub_5_134_1_t:    mulw         t5, a3, s7
                  addi         s0, s0, -9 #update loop 1 counter
                  sraw         t0, s6, s0
                  srliw        s6, t3, 9
                  divuw        s2, s3, s10
                  addi         s9, zero, 8 #init loop 0 counter
                  addi         a7, zero, 6 #init loop 0 limit
                  divuw        t1, t1, t5
sub_5_134_0_t:    addiw        t1, s2, 43
                  divw         s6, a1, s1
                  addi         s9, s9, -4 #update loop 0 counter
                  subw         zero, s7, gp
                  bgeu         s9, a7, sub_5_134_0_t #branch for loop 0
                  divw         sp, a2, t3
                  srlw         s11, t5, t0
                  srlw         s6, gp, a1
                  divuw        t5, s11, s11
                  remw         t2, s5, a6
                  sraiw        a2, a1, 30
                  srliw        ra, t6, 7
                  bgeu         s0, a0, sub_5_134_1_t #branch for loop 1
                  srlw         s5, a4, t6
sub_5_63:         jal          gp, 7f
0:                jal          ra, 1f
1:                jal          ra, 8f
2:                jal          s0, 11f
3:                jal          s5, 6f
4:                jal          t1, 10f
5:                jal          ra, 4b
6:                jal          ra, 5b
7:                jal          t1, 0b
8:                jal          ra, 3b
9:                jal          ra, 2b
10:               jal          t1, 9b
11:               subw         a5, t3, s5
                  la           a0, amo_0+24 #start riscv_amo_instr_stream_1
                  la           sp, amo_0+0
                  la           a3, amo_0+48
                  amominu.d     s5, sp, (a3)
                  amomaxu.d.aq  ra, a7, (a0)
                  amoswap.d     s3, gp, (sp)
                  amoadd.d      t2, a5, (sp)
                  amoand.d      s1, a6, (a3)
                  amomin.d.rl   s6, t2, (a3)
                  amoswap.d.aq  s0, s8, (a3)
                  amoand.d.aq   s4, a0, (a0)
                  amoswap.d.rl  t1, t6, (sp) #end riscv_amo_instr_stream_1
                  la           sp, region_0+1762 #start riscv_load_store_rand_instr_stream_22
                  lbu          t4, -25(sp)
                  sb           t1, 48(sp)
                  lb           s7, -11(sp)
                  slliw        s9, s4, 7
                  remuw        t4, t1, s10
                  srlw         s4, a2, a3
                  srliw        t6, gp, 17
                  sllw         s5, t0, a2
                  subw         a1, s7, a6
                  sb           a4, -5(sp)
                  lhu          a5, -48(sp)
                  lbu          s0, 39(sp)
                  addw         s2, s4, s2
                  sb           t1, 59(sp)
                  subw         t4, ra, t4
                  lhu          s6, 62(sp)
                  lb           t4, -34(sp)
                  sllw         a1, s2, s0
                  lb           t2, 28(sp)
                  remw         t5, s6, a6
                  srliw        s7, s6, 10
                  srlw         s3, t3, s2
                  subw         s3, sp, tp
                  addw         a3, s10, a5
                  srlw         t4, t6, t3
                  remuw        t2, sp, zero
                  lh           t5, -64(sp)
                  sb           a6, -27(sp)
                  slliw        t2, t3, 3
                  sb           s4, -6(sp)
                  lb           s2, 3(sp)
                  sh           zero, 62(sp)
                  divw         s1, t3, ra
                  sb           s2, -7(sp)
                  lhu          s7, 36(sp)
                  sb           a0, -13(sp)
                  sb           t5, -62(sp) #end riscv_load_store_rand_instr_stream_22
                  la           t0, amo_0+32 #start riscv_amo_instr_stream_18
                  la           s11, amo_0+40
                  la           a0, amo_0+16
                  la           t3, amo_0+32
                  amoor.d.rl    a6, s9, (t0)
                  amoor.d.aq    t1, s10, (s11)
                  amoadd.d.aq   s6, sp, (t0)
                  amoxor.d.aq   s6, a1, (t3)
                  amomin.d.rl   s9, s9, (t0)
                  amoand.d      a1, s9, (a0)
                  amoand.d.aq   s1, s5, (a0) #end riscv_amo_instr_stream_18
                  la           sp, region_1+1160 #start riscv_hazard_instr_stream_14
                  lbu          zero, 1(sp)
                  divuw        s1, t1, t1
                  sraw         t4, t4, t1
                  remw         t1, t1, zero
                  lb           gp, -39(sp)
                  subw         t6, s1, zero
                  slliw        t1, zero, 22
                  srliw        gp, zero, 30
                  lbu          t1, 21(sp)
                  sb           t4, 20(sp)
                  sb           t1, 63(sp)
                  remuw        gp, gp, zero
                  remw         s1, t1, s1
                  slliw        s1, t6, 30
                  sllw         zero, s1, s1
                  sb           t6, -30(sp)
                  lhu          s1, -28(sp)
                  addw         t6, gp, gp
                  divuw        s1, t6, t6
                  lbu          t6, 21(sp)
                  srliw        gp, s1, 11
                  remuw        t1, zero, zero
                  srliw        zero, zero, 10
                  divw         t4, gp, t6
                  addw         s1, t4, zero
                  sb           s1, -57(sp)
                  srliw        s1, t6, 5
                  sraw         t1, s1, zero
                  remw         gp, t6, s1
                  remuw        t4, t4, zero
                  remuw        gp, t6, t1
                  mulw         t1, t1, t6
                  sraw         zero, t6, s1
                  lb           zero, 61(sp) #end riscv_hazard_instr_stream_14
                  la           sp, region_0+768 #start riscv_load_store_hazard_instr_stream_25
                  sb           t1, -631(sp)
                  lb           t4, 9(sp)
                  lb           t6, 888(sp)
                  lb           t6, -555(sp)
                  lbu          t4, -317(sp)
                  lb           s11, -341(sp)
                  sb           tp, -297(sp)
                  lbu          t1, 21(sp)
                  srlw         t2, a0, a7
                  sw           s4, 1104(sp)
                  sw           a4, 1104(sp)
                  sw           s8, 1104(sp)
                  ld           a7, 1104(sp)
                  lbu          a3, 476(sp)
                  lb           a3, 1050(sp)
                  srlw         ra, sp, s9
                  sb           zero, 1223(sp)
                  sb           t6, -231(sp) #end riscv_load_store_hazard_instr_stream_25
                  la           s4, region_0+945 #start load_store_instr_stream_0
                  la           s2, region_1+889 #start load_store_instr_stream_1
                  lhu          t6, -255(s4)
                  lh           a7, 507(s2)
                  ld           t2, 567(s4)
                  sb           s8, -507(s2)
                  lbu          ra, -692(s2)
                  lb           s11, -861(s4)
                  sb           t5, 464(s2)
                  sb           a7, 384(s2)
                  lbu          ra, 754(s4)
                  sb           t4, -268(s4)
                  sw           t6, -265(s2) #end load_store_instr_stream_1
                  lbu          a3, -360(s4)
                  lw           s7, -569(s4)
                  lb           a2, 217(s4)
                  lhu          s1, 757(s4) #end load_store_instr_stream_0
                  la           s7, region_1+1388 #start riscv_load_store_rand_instr_stream_8
                  slliw        s5, a7, 1
                  lb           t1, -15(s7)
                  sb           s4, 1(s7)
                  sb           a6, -1(s7)
                  mulw         s11, gp, ra
                  lbu          a2, -16(s7)
                  divw         s9, t5, s9
                  ld           s9, -4(s7)
                  divw         t3, s6, t4
                  lbu          a7, 8(s7)
                  sraiw        a1, a6, 4
                  subw         s0, a4, s10
                  sllw         s3, t6, s4
                  sraw         a3, t3, a7
                  subw         t1, s5, s6
                  remuw        s2, a7, s1
                  mulw         s3, s9, gp
                  sb           gp, -3(s7)
                  lh           t6, -6(s7)
                  lbu          ra, -12(s7)
                  divw         gp, zero, a7
                  sraw         a1, s6, ra
                  lbu          a7, -15(s7)
                  divuw        zero, s9, tp
                  lbu          s0, 5(s7)
                  lhu          s4, -8(s7)
                  sb           s0, 3(s7)
                  subw         a1, t4, s7
                  sh           a3, -14(s7)
                  lbu          s4, -14(s7) #end riscv_load_store_rand_instr_stream_8
                  addi         s7, zero, 7 #init loop 0 counter
                  addiw        s4, s1, 626
                  subw         ra, a3, s0
                  srlw         t6, s11, s3
                  mulw         t6, s2, t0
                  slliw        s11, a2, 5
                  srlw         t2, zero, s3
                  sraw         a5, tp, sp
                  sraiw        s2, gp, 6
                  addi         s3, zero, -9 #init loop 0 limit
                  srlw         sp, s1, s8
sub_5_130_0_t:    remw         a7, ra, s11
                  divw         a0, t2, s2
                  sraiw        t6, s10, 26
                  addi         s7, s7, -4 #update loop 0 counter
                  srlw         s1, a0, tp
                  remuw        a4, t2, s10
                  beq          s7, s3, sub_5_130_0_t #branch for loop 0
                  sllw         a4, sp, t3
                  la           t4, amo_0+48 #start riscv_lr_sc_instr_stream_9
                  lr.d          a1, (t4)
                  subw         a5, t6, a2
                  addw         a1, t4, s6
                  sc.d.rl       t5, tp, (t4) #end riscv_lr_sc_instr_stream_9
                  la           a6, region_0+285 #start riscv_load_store_hazard_instr_stream_19
                  sb           a2, 179(a6)
                  lbu          a7, 179(a6)
                  lbu          t6, 179(a6)
                  sb           tp, -90(a6)
                  srlw         t1, a4, s11
                  lb           s5, -90(a6)
                  lb           a4, -90(a6)
                  sraiw        t6, a0, 23
                  sb           s5, -90(a6)
                  lbu          t0, -90(a6)
                  lb           t1, -90(a6)
                  sb           a5, -90(a6)
                  divw         t4, tp, s2
                  srlw         t5, s6, gp
                  lb           s7, -90(a6) #end riscv_load_store_hazard_instr_stream_19
sub_5_57:         jal          gp, 11f
0:                jal          a3, 13f
1:                jal          ra, 18f
2:                jal          t1, 23f
3:                jal          t1, 6f
4:                jal          t1, 14f
5:                jal          gp, 25f
6:                jal          ra, 10f
7:                jal          s7, 19f
8:                jal          ra, 17f
9:                jal          ra, 26f
10:               jal          ra, 21f
11:               jal          ra, 4b
12:               jal          ra, 3b
13:               jal          t1, 27f
14:               jal          ra, 22f
15:               jal          ra, 7b
16:               jal          ra, 15b
17:               jal          t2, 20f
18:               jal          t1, 12b
19:               jal          a1, 0b
20:               jal          t1, 9b
21:               jal          ra, 28f
22:               jal          t1, 24f
23:               jal          ra, 16b
24:               jal          s0, 5b
25:               jal          s5, 2b
26:               jal          t1, 1b
27:               jal          t1, 8b
28:               srliw        t2, a4, 10
                  addi         s1, zero, -10 #init loop 1 counter
                  addi         ra, zero, 20 #init loop 1 limit
sub_5_125_1_t:    divw         a1, a1, s7
                  remw         a5, t6, s0
                  addi         s1, s1, 3 #update loop 1 counter
                  addi         a2, zero, 5 #init loop 0 counter
                  sllw         a3, s1, s8
                  addi         s11, zero, 11 #init loop 0 limit
sub_5_125_0_t:    addiw        s2, a0, -281
                  sraw         t6, s10, a0
                  addi         a2, a2, 10 #update loop 0 counter
                  bltu         a2, s11, sub_5_125_0_t #branch for loop 0
                  bltu         s1, ra, sub_5_125_1_t #branch for loop 1
                  sraw         s7, s9, s6
                  la           ra, region_1+119 #start load_store_instr_stream_3
                  la           a4, region_1+1408 #start load_store_instr_stream_0
                  lbu          a5, 28(ra)
                  sb           s4, 28(a4)
                  sb           a0, 120(ra)
                  la           s11, region_1+551 #start load_store_instr_stream_2
                  lbu          a3, 6(s11)
                  sb           t6, -16(ra)
                  lb           t2, 34(ra)
                  la           s6, region_1+1751 #start load_store_instr_stream_1
                  lh           s4, 217(ra)
                  lbu          s9, -54(s6)
                  sh           zero, -38(a4)
                  lbu          s9, -37(s6)
                  sd           a3, 121(ra)
                  sh           t6, -13(s6)
                  lbu          zero, -68(s6)
                  lb           a3, 42(a4)
                  sb           t3, 90(ra)
                  lb           s3, -11(s11)
                  lbu          zero, 8(s11)
                  sb           t6, -232(s6)
                  lbu          a2, 2(s11)
                  lb           a5, 4(s11)
                  sb           a0, 252(ra)
                  sb           sp, 104(ra)
                  lb           s0, -34(a4)
                  lb           s2, -87(s6)
                  lbu          t4, 10(s11)
                  lbu          a1, 227(s6)
                  lbu          t6, -222(s6)
                  ld           t1, -32(a4)
                  lbu          t3, 162(s6)
                  sh           sp, 201(ra) #end load_store_instr_stream_3
                  lbu          a7, 12(s6) #end load_store_instr_stream_1
                  lh           a5, 7(s11) #end load_store_instr_stream_2
                  sb           t4, -35(a4) #end load_store_instr_stream_0
                  la           a7, region_0+1359 #start load_store_instr_stream_1
                  lwu          gp, 1(a7)
                  la           s7, region_1+767 #start load_store_instr_stream_0
                  lw           ra, 1(a7)
                  lw           t1, -11(s7)
                  lbu          s1, -4(a7)
                  sb           a2, 7(a7)
                  sb           a6, 14(s7)
                  lb           t2, -5(a7)
                  lwu          s2, -7(s7)
                  lbu          a6, -4(a7)
                  sh           a2, 11(s7)
                  lbu          a5, -6(a7)
                  sb           zero, 6(s7)
                  lbu          t6, -12(a7)
                  lhu          s4, -3(s7)
                  ld           s11, -7(a7)
                  lbu          s9, 10(s7)
                  lh           t5, 11(a7) #end load_store_instr_stream_1
                  sb           a2, -3(s7) #end load_store_instr_stream_0
                  la           t6, amo_0+48 #start riscv_lr_sc_instr_stream_6
                  sraw         a4, t6, t5
                  lr.d.rl       gp, (t6)
                  divw         a1, ra, s8
                  slliw        t0, a0, 24
                  mulw         t2, a5, t2
                  remw         s11, t6, s0
                  remw         gp, s7, s0
                  remw         s5, s10, s0
                  sc.d          a2, s4, (t6) #end riscv_lr_sc_instr_stream_6
sub_5_52:         jal          gp, 6f
0:                jal          t1, 1f
1:                jal          ra, 2f
2:                jal          ra, 5f
3:                jal          ra, 23f
4:                jal          s9, 15f
5:                jal          a6, 17f
6:                jal          ra, 0b
7:                jal          ra, 13f
8:                jal          ra, 16f
9:                jal          ra, 4b
10:               jal          ra, 8b
11:               jal          ra, 20f
12:               jal          t1, 11b
13:               jal          ra, 12b
14:               jal          ra, 21f
15:               jal          gp, 10b
16:               jal          s11, 24f
17:               jal          ra, 18f
18:               jal          ra, 19f
19:               jal          ra, 22f
20:               jal          t1, 14b
21:               jal          ra, 9b
22:               jal          ra, 3b
23:               jal          ra, 7b
24:               sraw         a3, a1, s8
                  la           sp, region_1+627 #start riscv_load_store_rand_instr_stream_15
                  sraiw        s3, s4, 0
                  lh           gp, 1(sp)
                  remuw        s7, s0, ra
                  remw         a4, s5, s9
                  sh           a0, 15(sp)
                  sraw         t0, sp, t4
                  lh           t5, -1(sp)
                  srlw         s0, s5, s11
                  sb           t3, -12(sp)
                  lh           gp, 15(sp)
                  sb           sp, -10(sp)
                  srliw        s3, sp, 22
                  lhu          t5, -7(sp)
                  subw         t1, s10, s1
                  mulw         s0, s9, a2
                  addiw        a7, s0, -1240
                  lb           zero, -7(sp)
                  lhu          a0, -7(sp)
                  sb           t2, 6(sp)
                  srliw        a1, t4, 18
                  lh           a3, -5(sp)
                  lb           t6, 1(sp)
                  lb           t6, 16(sp)
                  lbu          s2, -16(sp)
                  lb           a0, 9(sp)
                  sb           a2, 3(sp)
                  addiw        t6, gp, 828
                  srliw        a2, a0, 25
                  sb           s11, -15(sp)
                  divw         t3, a4, s3
                  lb           a5, -9(sp)
                  sb           t1, 14(sp)
                  addw         s4, t2, t1
                  lh           a4, -11(sp)
                  lbu          t6, -14(sp) #end riscv_load_store_rand_instr_stream_15
                  la           a0, amo_0+48 #start riscv_lr_sc_instr_stream_4
                  mulw         t1, a4, s6
                  lr.d          zero, (a0)
                  slliw        s1, a4, 8
                  srliw        t6, gp, 16
                  sraiw        s11, t4, 26
                  sraiw        s11, s0, 11
                  slliw        sp, s7, 29
                  sllw         a6, a6, s2
                  subw         a5, a4, s11
                  sc.d.aq       s7, t4, (a0) #end riscv_lr_sc_instr_stream_4
                  la           t4, amo_0+48 #start riscv_amo_instr_stream_2
                  la           a0, amo_0+0
                  srlw         t0, gp, s9
                  amoor.d.aq    a7, ra, (a0)
                  amoadd.d.rl   s11, s3, (a0)
                  amoor.d.aq    s5, t2, (a0)
                  amomax.d.rl   a3, t4, (t4)
                  amoxor.d.rl   a4, s3, (t4)
                  amominu.d     s7, t5, (t4)
                  amoxor.d      a1, s9, (a0)
                  divuw        a3, t0, sp
                  sraiw        a4, t6, 4
                  amomin.d.aq   s0, s3, (a0)
                  divuw        t1, a5, a6
                  divw         t3, a2, s3
                  addw         t1, tp, s7
                  subw         t1, a0, gp
                  amomax.d.rl   s0, t6, (t4)
                  amoadd.d      s11, a7, (a0) #end riscv_amo_instr_stream_2
sub_5_45:         jal          gp, 9f
0:                jal          ra, 23f
1:                jal          t1, 14f
2:                jal          ra, 13f
3:                jal          s6, 10f
4:                jal          s3, 18f
5:                jal          ra, 3b
6:                jal          s9, 7f
7:                jal          s9, 1b
8:                jal          ra, 6b
9:                jal          ra, 11f
10:               jal          t1, 4b
11:               jal          ra, 19f
12:               jal          t0, 22f
13:               jal          ra, 15f
14:               jal          ra, 16f
15:               jal          a7, 5b
16:               jal          ra, 21f
17:               jal          t1, 2b
18:               jal          t0, 20f
19:               jal          ra, 12b
20:               jal          ra, 8b
21:               jal          s9, 0b
22:               jal          ra, 17b
23:               subw         s7, a2, s8
sub_5_49:         jal          gp, 1f
0:                jal          t1, 2f
1:                jal          a3, 4f
2:                jal          t1, 8f
3:                jal          ra, 9f
4:                jal          ra, 3b
5:                jal          ra, 7f
6:                jal          t1, 13f
7:                jal          ra, 6b
8:                jal          t1, 5b
9:                jal          ra, 0b
10:               jal          s6, 11f
11:               jal          ra, 12f
12:               jal          t1, 14f
13:               jal          t1, 10b
14:               addiw        s11, t2, -1908
                  la           t6, region_1+1569 #start riscv_load_store_hazard_instr_stream_9
                  lbu          s2, -124(t6)
                  lb           a2, -124(t6)
                  sraiw        sp, s11, 3
                  lbu          s1, -1379(t6)
                  lw           s4, 295(t6)
                  lb           s7, -21(t6)
                  lb           t5, -852(t6)
                  lbu          t5, -852(t6)
                  sd           s3, -1457(t6)
                  lb           s9, -1534(t6)
                  sb           a7, -1312(t6)
                  sb           t0, -832(t6)
                  lbu          s9, -1556(t6)
                  lbu          s0, -1556(t6)
                  ld           s7, -1345(t6)
                  lbu          t1, -184(t6)
                  lh           s4, 25(t6) #end riscv_load_store_hazard_instr_stream_9
                  la           t3, region_1+1240 #start riscv_hazard_instr_stream_13
                  sraiw        a4, s6, 9
                  ld           sp, 0(t3)
                  addiw        sp, t0, -1968
                  subw         s1, sp, s6
                  sraiw        s1, s1, 18
                  lh           sp, 58(t3)
                  remuw        s1, sp, sp
                  lbu          s6, 47(t3)
                  sllw         gp, a4, s6
                  remw         a4, t0, s1
                  divw         a4, s6, t0
                  lhu          gp, 64(t3)
                  subw         gp, sp, a4
                  slliw        s6, sp, 21
                  addw         t0, sp, a4
                  lh           gp, -2(t3)
                  sraw         gp, s6, gp
                  lbu          s6, 44(t3)
                  mulw         gp, a4, s6
                  addw         gp, s1, s1
                  divw         s1, s1, gp
                  sraw         sp, sp, a4
                  lh           a4, 62(t3)
                  srliw        t0, t0, 11
                  lbu          s1, 29(t3)
                  slliw        a4, sp, 21
                  sraiw        s6, t0, 21
                  mulw         gp, s6, a4
                  slliw        sp, s1, 30
                  sw           a4, -40(t3)
                  lwu          sp, -48(t3)
                  lbu          gp, -59(t3)
                  lb           s1, 10(t3) #end riscv_hazard_instr_stream_13
                  la           a6, region_1+1182 #start load_store_instr_stream_0
                  la           t3, region_0+795 #start load_store_instr_stream_1
                  lb           s6, -15(a6)
                  lbu          s2, -15(a6)
                  sh           a1, 305(t3)
                  lw           t4, 10(a6)
                  lhu          a2, 4(a6)
                  ld           a5, 10(a6)
                  lwu          s2, -715(t3)
                  lh           a0, 513(t3)
                  lb           s1, 7(a6)
                  lb           t5, -1(a6)
                  sb           s11, 1146(t3)
                  sh           a0, -297(t3)
                  lb           s3, -11(a6)
                  lb           s1, 368(t3)
                  lb           t5, -432(t3)
                  sb           a4, 342(t3) #end load_store_instr_stream_1
                  lbu          t0, 5(a6) #end load_store_instr_stream_0
                  la           s2, region_1+556 #start load_store_instr_stream_1
                  la           gp, region_1+1503 #start load_store_instr_stream_0
                  lw           s7, -336(s2)
                  la           sp, region_1+1845 #start load_store_instr_stream_2
                  sb           s7, -241(sp)
                  sh           s7, 712(s2)
                  lwu          t4, 3(sp)
                  lbu          t0, 32(gp)
                  sb           t4, 1245(s2)
                  sb           s9, 36(gp)
                  lh           s0, -471(sp)
                  lbu          a0, 1289(s2)
                  sb           s1, -1328(sp)
                  lh           ra, -1569(sp)
                  lbu          a6, 174(s2)
                  lb           a3, -471(s2)
                  sb           t4, -1762(sp)
                  sb           s0, 1(gp)
                  lb           ra, -711(sp)
                  lb           a3, 1267(s2)
                  sb           t2, -46(gp)
                  lb           s3, -348(sp)
                  lh           s5, 1012(s2)
                  sb           s5, 1357(s2)
                  sh           a4, -863(sp) #end load_store_instr_stream_2
                  lb           t6, -64(gp)
                  lbu          a3, 295(s2) #end load_store_instr_stream_1
                  lw           s7, 21(gp) #end load_store_instr_stream_0
                  addi         a3, zero, 1 #init loop 0 counter
                  addi         a0, zero, 19 #init loop 0 limit
sub_5_129_0_t:    subw         s9, zero, sp
                  addi         a3, a3, 9 #update loop 0 counter
                  bne          a3, a0, sub_5_129_0_t #branch for loop 0
                  addw         s11, a5, a5
                  la           s7, region_1+1397 #start load_store_instr_stream_1
                  la           a1, region_1+1363 #start load_store_instr_stream_2
                  la           t3, region_1+533 #start load_store_instr_stream_0
                  lhu          s6, 121(a1)
                  lhu          a2, -209(t3)
                  sb           a5, -689(s7)
                  sb           a0, -884(s7)
                  sh           s0, -131(t3)
                  lh           t6, -35(a1)
                  lb           t5, -520(s7)
                  sb           s8, 199(a1)
                  lb           a7, -94(t3)
                  sb           s2, -1160(a1)
                  sh           gp, -397(a1)
                  lhu          t4, -1381(s7)
                  lb           zero, 458(a1)
                  lbu          t1, -97(a1)
                  sb           s8, -1267(a1)
                  sb           s1, -1164(s7)
                  lh           s0, 519(a1)
                  sb           s1, 242(t3)
                  sb           s7, -866(a1) #end load_store_instr_stream_2
                  sb           t5, -70(t3)
                  lbu          t2, 128(t3)
                  sb           ra, -954(s7)
                  sb           gp, -810(s7)
                  lbu          ra, -1265(s7) #end load_store_instr_stream_1
                  lbu          s1, -249(t3)
                  lb           s6, 134(t3)
                  sd           s2, 107(t3) #end load_store_instr_stream_0
                  la           sp, amo_0+8 #start riscv_amo_instr_stream_4
                  la           t2, amo_0+8
                  amoor.d       s9, ra, (sp)
                  divuw        s3, a6, a5
                  amomax.d.aq   s11, s2, (t2) #end riscv_amo_instr_stream_4
                  addi         a6, zero, -10 #init loop 0 counter
                  slliw        t4, a5, 11
                  sraw         a7, a4, a2
                  addi         s4, zero, -20 #init loop 0 limit
sub_5_140_0_t:    remuw        a1, s5, s7
                  subw         s1, gp, gp
                  subw         s0, s3, s6
                  sllw         s5, s6, a3
                  addi         a6, a6, -2 #update loop 0 counter
                  bne          a6, s4, sub_5_140_0_t #branch for loop 0
                  srliw        s1, t4, 22
                  la           t1, amo_0+48 #start riscv_amo_instr_stream_15
                  amoswap.d.aq  a6, a4, (t1)
                  divw         a0, s7, s10
                  sraw         s7, t0, s2
                  amomaxu.d.rl  t2, tp, (t1)
                  amomaxu.d.rl  s9, s3, (t1)
                  amoswap.d     ra, a7, (t1)
                  amoor.d       s0, s10, (t1)
                  subw         a4, a7, a0
                  amominu.d.aq  s3, a5, (t1)
                  amoswap.d.rl  ra, gp, (t1)
                  mulw         gp, s8, s10
                  remw         s5, s7, s6
                  amominu.d     sp, s2, (t1)
                  srlw         s5, a1, a2
                  remuw        s1, s8, t5
                  amominu.d.rl  a7, t1, (t1) #end riscv_amo_instr_stream_15
                  la           s11, region_1+1127 #start load_store_instr_stream_1
                  la           ra, region_0+1724 #start load_store_instr_stream_0
                  lw           s2, -15(s11)
                  sh           gp, 11(s11)
                  lhu          t4, 28(ra)
                  lhu          s2, 10(ra)
                  lbu          gp, -14(s11)
                  lb           t0, -36(ra)
                  sb           a5, -4(s11)
                  lhu          sp, -56(ra)
                  lbu          s1, -6(s11)
                  lb           zero, -57(ra)
                  lbu          t1, 15(s11)
                  lbu          s0, 29(ra)
                  lb           a4, -16(s11)
                  lh           s2, -3(s11)
                  lb           s1, 14(s11)
                  lbu          s4, 6(s11) #end load_store_instr_stream_1
                  lh           s7, -8(ra) #end load_store_instr_stream_0
                  la           s11, region_0+1202 #start load_store_instr_stream_0
                  la           s3, region_0+713 #start load_store_instr_stream_1
                  lbu          s6, -929(s11)
                  la           t0, region_0+1932 #start load_store_instr_stream_3
                  lb           s6, 39(s3)
                  sb           s10, 37(s3)
                  la           s1, region_0+1898 #start load_store_instr_stream_2
                  lbu          a6, -884(s11)
                  lb           s2, -1415(t0)
                  sb           a7, 38(s3)
                  sw           s2, -124(t0)
                  sh           gp, -680(t0)
                  sw           s7, -10(s1)
                  lbu          t1, -1329(t0)
                  lb           s6, -295(s11)
                  sb           t3, -1207(t0)
                  lb           t3, -10(s3)
                  lbu          ra, -11(s1)
                  lw           s4, -1660(t0)
                  sb           sp, 5(s1)
                  lbu          a5, -683(s11)
                  sb           a7, -3(s1)
                  sd           s2, 15(s3)
                  sh           sp, 750(s11)
                  lb           zero, -625(t0) #end load_store_instr_stream_3
                  sb           s2, 5(s3)
                  lh           sp, -55(s3)
                  lbu          s6, -115(s11)
                  lb           a3, 15(s1)
                  lb           s2, -49(s3)
                  lb           a3, 14(s1) #end load_store_instr_stream_2
                  lb           t2, -148(s11)
                  lhu          ra, 700(s11)
                  sb           t4, 56(s3)
                  lb           a5, 581(s11)
                  lbu          s5, -52(s3) #end load_store_instr_stream_1
                  sb           s4, 592(s11) #end load_store_instr_stream_0
                  la           a5, region_1+1139 #start riscv_load_store_hazard_instr_stream_15
                  lbu          s11, 44(a5)
                  lbu          ra, 44(a5)
                  lb           t6, 44(a5)
                  lb           s3, 44(a5)
                  sb           a2, 44(a5)
                  sb           gp, 44(a5)
                  sb           s11, 44(a5)
                  lb           ra, 44(a5)
                  lbu          gp, 44(a5)
                  sw           a1, -459(a5)
                  ld           s3, -459(a5)
                  lb           a1, -69(a5)
                  lbu          a6, -69(a5)
                  srlw         a6, s7, sp
                  lbu          sp, 294(a5)
                  sraiw        a2, t5, 18
                  sb           s2, 294(a5)
                  lbu          a4, 294(a5)
                  lb           a7, 294(a5)
                  lb           s11, 294(a5)
                  addiw        s6, t1, 116
                  lbu          s6, 294(a5) #end riscv_load_store_hazard_instr_stream_15
                  la           a2, region_0+1518 #start riscv_hazard_instr_stream_2
                  sraiw        s2, a3, 5
                  divw         a0, s11, a3
                  sraiw        s2, a4, 29
                  sw           s11, 62(a2)
                  sb           s11, 319(a2)
                  sb           a4, 465(a2)
                  addw         a3, s2, s11
                  srlw         s11, a3, zero
                  srliw        zero, a3, 17
                  remw         s2, a3, zero
                  subw         zero, s11, s11
                  lb           s11, -783(a2)
                  subw         a3, a0, a0
                  remuw        s11, s2, a4
                  sw           a4, -1302(a2)
                  lb           zero, -1348(a2)
                  sb           s2, 254(a2)
                  lbu          a0, -401(a2)
                  sraiw        s2, a0, 10
                  lbu          a4, -1410(a2)
                  lb           a3, -1235(a2)
                  subw         a0, a3, a4
                  lbu          a3, -1491(a2)
                  lb           s11, -813(a2)
                  remuw        a0, s2, s2
                  addw         s2, s11, zero
                  sw           zero, 134(a2)
                  sb           s2, -1247(a2)
                  lhu          a4, 102(a2)
                  lh           a4, -1372(a2)
                  sb           a3, -1283(a2)
                  sraiw        zero, s11, 1
                  addw         s2, zero, s11
                  divw         zero, a0, a3
                  mulw         s2, a4, a4
                  addiw        a0, a0, -1510
                  srliw        a3, a3, 5
                  sb           s11, 71(a2)
                  lbu          s11, -83(a2)
                  lb           a4, -146(a2)
                  lb           s11, -1131(a2) #end riscv_hazard_instr_stream_2
                  la           s7, amo_0+24 #start riscv_lr_sc_instr_stream_12
                  subw         a3, s8, a7
                  remw         s9, s11, gp
                  remuw        s1, a7, a6
                  srliw        t4, s9, 28
                  slliw        a1, s3, 3
                  subw         t0, s9, zero
                  lr.d.rl       t4, (s7)
                  sllw         a5, ra, s2
                  subw         s2, s3, a3
                  subw         a7, s11, a4
                  srliw        a2, s10, 24
                  addiw        a6, t5, 1263
                  mulw         a5, a4, a1
                  divuw        a5, s6, t0
                  remw         a4, s10, ra
                  sc.d.aq       s11, s2, (s7) #end riscv_lr_sc_instr_stream_12
                  la           sp, region_0+1835 #start riscv_load_store_rand_instr_stream_9
                  divuw        s4, tp, sp
                  remuw        s1, a7, s2
                  divw         a7, t3, t5
                  lb           t6, 14(sp)
                  lw           s7, 5(sp)
                  divuw        a3, t0, s2
                  addw         a6, a4, ra
                  addw         a0, s5, t4
                  addw         a7, a5, a5
                  lbu          t1, 55(sp)
                  lh           a4, 23(sp)
                  sw           tp, 21(sp)
                  sraiw        a1, a5, 31
                  lbu          ra, -7(sp)
                  mulw         t5, s7, s8
                  divuw        s9, a7, a7
                  lbu          t5, 32(sp)
                  sb           a2, -13(sp)
                  remuw        a6, a2, t1
                  lb           s6, 49(sp)
                  remw         s3, a7, s5
                  srliw        s0, s10, 2
                  subw         s5, s5, s4
                  sb           a0, -46(sp)
                  remuw        a1, s4, s10
                  sb           s2, 34(sp)
                  lb           t5, 52(sp)
                  lh           ra, -39(sp)
                  sllw         t5, s10, s11
                  lb           gp, -40(sp)
                  lb           a4, 29(sp)
                  sllw         t4, a6, tp
                  sb           t6, 15(sp)
                  sraw         t3, s7, s3
                  lb           s4, 14(sp)
                  srliw        a7, tp, 6
                  subw         s2, a3, s8
                  divw         a4, t1, s4
                  lh           a4, 19(sp)
                  remw         s7, s2, t5
                  sllw         t1, tp, s11
                  sb           s3, -47(sp)
                  lb           s11, -40(sp)
                  subw         a1, t0, sp
                  addiw        t1, s10, 1982
                  mulw         s0, s10, a2
                  addw         t1, gp, s2
                  subw         a4, a0, t2
                  lbu          s7, 3(sp)
                  sh           t5, -15(sp)
                  sb           s5, -59(sp)
                  lbu          s4, 8(sp)
                  lb           a1, 50(sp)
                  sb           t4, 55(sp)
                  srlw         s7, sp, a4
                  lbu          a6, -44(sp) #end riscv_load_store_rand_instr_stream_9
sub_5_68:         jal          gp, 10f
0:                jal          t1, 2f
1:                jal          a5, 14f
2:                jal          t1, 17f
3:                jal          t1, 25f
4:                jal          ra, 15f
5:                jal          s5, 13f
6:                jal          t5, 19f
7:                jal          ra, 22f
8:                jal          sp, 11f
9:                jal          s7, 21f
10:               jal          ra, 23f
11:               jal          s2, 4b
12:               jal          t1, 5b
13:               jal          a6, 7b
14:               jal          t1, 3b
15:               jal          t1, 12b
16:               jal          t1, 0b
17:               jal          ra, 8b
18:               jal          a2, 1b
19:               jal          sp, 16b
20:               jal          ra, 27f
21:               jal          ra, 18b
22:               jal          s0, 20b
23:               jal          ra, 9b
24:               jal          t0, 6b
25:               jal          t1, 26f
26:               jal          ra, 24b
27:               srlw         s6, a3, a1
                  la           sp, region_1+1575 #start riscv_load_store_rand_instr_stream_25
                  sb           a3, 58(sp)
                  sh           a4, 25(sp)
                  sb           gp, -6(sp)
                  lhu          gp, 51(sp)
                  subw         t2, a1, tp
                  srlw         s9, gp, t4
                  remuw        a4, s9, a7
                  srliw        a4, a0, 2
                  lbu          s5, -18(sp)
                  lh           s4, -5(sp)
                  sllw         s3, s10, t0
                  lbu          s3, 51(sp)
                  sllw         t0, a7, s0
                  sb           tp, 38(sp)
                  lb           a2, 19(sp)
                  sh           t3, 45(sp)
                  lb           s1, 42(sp)
                  lbu          t6, -5(sp)
                  sllw         s4, s8, s3
                  srlw         t6, s4, a7
                  remw         t3, t2, t1
                  sraiw        s6, s4, 30
                  lbu          t0, -64(sp)
                  srlw         s1, s5, s10
                  lb           a3, -10(sp)
                  divw         a1, s11, ra
                  lhu          s4, 23(sp)
                  sb           a6, -64(sp)
                  lhu          t2, -25(sp)
                  lb           a5, 18(sp)
                  sllw         s9, a6, s10
                  addiw        s9, a4, 858
                  lhu          t3, -35(sp)
                  sb           a0, 16(sp)
                  lh           s7, -11(sp)
                  srliw        a0, t3, 5
                  srliw        a2, t3, 20
                  sb           s10, 58(sp)
                  sh           sp, 45(sp)
                  lb           ra, 6(sp) #end riscv_load_store_rand_instr_stream_25
                  addi         a3, zero, 2 #init loop 0 counter
                  addw         a1, tp, s7
                  sllw         gp, t1, a6
                  srliw        t2, s3, 4
                  addi         s5, zero, 5 #init loop 0 limit
sub_5_136_0_t:    addw         a6, a6, t5
                  srlw         t0, t0, s0
                  divw         s0, a7, s2
                  divuw        s6, a2, s2
                  sraw         s7, a7, a6
                  addi         a3, a3, 3 #update loop 0 counter
                  remuw        t1, t5, s7
                  sraw         t5, a1, s4
                  addiw        t5, s0, 1464
                  srliw        s7, s0, 11
                  srliw        a2, gp, 20
                  mulw         a2, a4, s2
                  slliw        a1, a0, 8
                  subw         s4, s9, a2
                  sllw         a7, tp, t0
                  bne          a3, s5, sub_5_136_0_t #branch for loop 0
                  sraiw        s11, s5, 22
                  la           a5, region_0+1479 #start load_store_instr_stream_2
                  lb           a3, -10(a5)
                  la           t4, region_0+822 #start load_store_instr_stream_1
                  la           t2, region_0+1826 #start load_store_instr_stream_3
                  la           sp, region_0+206 #start load_store_instr_stream_0
                  lbu          a6, -82(t2)
                  lhu          gp, -586(t4)
                  sd           a1, -450(t2)
                  lb           s11, -519(t2)
                  sb           t6, 488(t4)
                  lbu          s4, -421(t4)
                  lb           ra, -2(a5)
                  lbu          s6, 1233(sp)
                  lh           ra, 378(sp)
                  sh           a4, 202(t4)
                  sb           s2, 461(t4)
                  sw           s0, -3(a5)
                  lbu          s1, 709(sp)
                  sh           t4, -1416(t2)
                  sb           s9, -12(a5)
                  lbu          s9, -506(t4)
                  sb           s6, 1128(sp)
                  sb           s0, -571(t2)
                  lb           t0, 950(t4)
                  sb           t4, 227(sp)
                  sb           a3, 299(t4)
                  lb           s0, -232(t4) #end load_store_instr_stream_1
                  lb           s9, 163(t2)
                  lh           s7, -11(a5) #end load_store_instr_stream_2
                  sb           s0, -463(t2) #end load_store_instr_stream_3
                  lbu          s1, 1237(sp) #end load_store_instr_stream_0
sub_5_67:         jal          gp, 6f
0:                jal          a4, 4f
1:                jal          ra, 19f
2:                jal          t1, 17f
3:                jal          t1, 13f
4:                jal          ra, 5f
5:                jal          s5, 7f
6:                jal          ra, 12f
7:                jal          t6, 2b
8:                jal          gp, 3b
9:                jal          a2, 10f
10:               jal          ra, 1b
11:               jal          ra, 8b
12:               jal          ra, 18f
13:               jal          s3, 16f
14:               jal          t1, 9b
15:               jal          a1, 11b
16:               jal          ra, 0b
17:               jal          t3, 14b
18:               jal          t2, 15b
19:               mulw         s11, a2, s4
                  la           sp, amo_0+16 #start riscv_lr_sc_instr_stream_11
                  sraw         a2, a0, s5
                  sraw         t5, s6, a5
                  divw         t0, zero, zero
                  lr.d.rl       s3, (sp)
                  srlw         s1, s8, t4
                  sc.d.aq       gp, a4, (sp) #end riscv_lr_sc_instr_stream_11
                  la           s1, region_0+729 #start riscv_hazard_instr_stream_21
                  remw         s6, a0, s6
                  lb           a5, 16(s1)
                  srliw        a5, s6, 22
                  slliw        s0, s6, 8
                  lw           s7, 11(s1)
                  addw         s0, s6, a4
                  addw         a5, a4, a5
                  lbu          s6, 4(s1)
                  lh           a0, -3(s1)
                  lbu          s6, 5(s1)
                  sb           s7, 8(s1)
                  srliw        a5, s6, 4
                  divuw        s0, a5, a5
                  addiw        a4, s7, 382
                  lwu          s0, -9(s1)
                  remuw        a5, s6, s0
                  divuw        a4, s0, s0
                  sraiw        a4, s0, 30
                  divuw        s0, a4, s6
                  sraw         a4, a4, a5
                  sh           a4, -7(s1)
                  lbu          s0, -11(s1)
                  lhu          s7, -13(s1)
                  sh           a5, -3(s1)
                  lh           a4, -13(s1)
                  divuw        s6, s7, s0
                  sh           s6, -15(s1)
                  lbu          s0, 6(s1)
                  subw         s6, a5, a5
                  lb           a4, -6(s1)
                  divw         s0, a0, a0
                  mulw         a4, a4, s7
                  lbu          a4, -8(s1)
                  sraiw        s0, s6, 12
                  lb           a5, 12(s1)
                  lw           a5, 11(s1)
                  sraiw        s0, s7, 10
                  divw         s7, s6, s7
                  sraw         a0, s0, a0
                  mulw         s7, s6, a4
                  slliw        s7, a0, 12
                  lbu          a0, -10(s1)
                  divw         a4, s6, a0
                  subw         s0, s0, a4
                  sb           s7, -10(s1)
                  lb           a5, 0(s1)
                  lb           a5, -1(s1)
                  lhu          a0, -3(s1)
                  lb           s6, 5(s1) #end riscv_hazard_instr_stream_21
                  la           a2, amo_0+48 #start riscv_lr_sc_instr_stream_8
                  mulw         gp, t5, s6
                  addw         t0, t1, t1
                  sraiw        s2, s1, 26
                  divuw        a3, t3, t0
                  remw         t1, s9, t1
                  remuw        t4, t4, gp
                  lr.d.rl       s7, (a2)
                  remuw        s0, a5, t0
                  addw         a3, a5, a4
                  srliw        s11, sp, 22
                  divw         s2, a7, t1
                  addiw        t3, tp, -1321
                  sc.d          s6, zero, (a2) #end riscv_lr_sc_instr_stream_8
                  la           a7, region_0+1683 #start riscv_load_store_rand_instr_stream_5
                  sraw         s3, s2, a0
                  sb           s9, -16(a7)
                  sraw         t6, s8, s3
                  lbu          a1, -16(a7)
                  lb           gp, -24(a7)
                  lbu          s1, 63(a7)
                  remuw        s5, t5, s4
                  mulw         s5, t0, ra
                  lhu          t6, -25(a7)
                  srliw        s6, ra, 1
                  srlw         a3, s6, t2
                  lb           s11, 14(a7)
                  subw         a2, s0, t0
                  srliw        t4, a1, 16
                  lhu          s6, -51(a7)
                  lbu          t4, -10(a7)
                  divw         s3, t3, a2
                  addw         s0, s9, t0
                  mulw         a5, s1, s7
                  lh           s7, 29(a7)
                  lbu          t4, 58(a7)
                  sraw         a1, s8, s4
                  lbu          t3, -12(a7)
                  mulw         s5, gp, ra
                  sb           a6, 64(a7) #end riscv_load_store_rand_instr_stream_5
                  la           sp, region_0+837 #start load_store_instr_stream_2
                  la           s2, region_0+1602 #start load_store_instr_stream_0
                  la           ra, region_0+729 #start load_store_instr_stream_1
                  sb           s3, 122(ra)
                  lh           t1, 21(ra)
                  la           a7, region_0+1607 #start load_store_instr_stream_3
                  lw           s11, -245(sp)
                  lh           t0, 21(a7)
                  lh           t6, -55(a7)
                  sh           t5, -489(sp)
                  lwu          t3, -225(ra)
                  la           a3, region_0+671 #start load_store_instr_stream_4
                  lhu          t6, -139(sp)
                  lbu          t6, 2(a7)
                  lb           s11, 48(a3)
                  lbu          a4, 49(s2)
                  sw           a1, -515(a3)
                  sb           s4, 352(a3)
                  lhu          a6, 219(ra)
                  lh           a4, -13(a7)
                  lb           s6, -322(a3)
                  lbu          zero, 36(s2)
                  lhu          t0, -17(a7)
                  lbu          s7, -11(s2)
                  lb           s5, -274(sp)
                  sh           t1, 713(sp)
                  lh           zero, -209(ra)
                  sb           s5, -66(ra)
                  lbu          t4, -74(ra)
                  lb           a6, 795(a3)
                  lbu          a5, 317(sp)
                  lb           zero, 91(ra)
                  lbu          t4, 58(a7) #end load_store_instr_stream_3
                  lbu          t2, -7(s2)
                  lh           s3, -493(a3) #end load_store_instr_stream_4
                  lb           a6, -157(ra)
                  sb           a3, -46(ra) #end load_store_instr_stream_1
                  ld           s11, 1003(sp) #end load_store_instr_stream_2
                  sh           tp, 16(s2) #end load_store_instr_stream_0
                  la           s3, region_1+993 #start load_store_instr_stream_2
                  la           sp, region_1+159 #start load_store_instr_stream_0
                  la           t1, region_1+1799 #start load_store_instr_stream_1
                  lbu          a3, -178(s3)
                  lbu          t6, -850(s3)
                  la           a2, region_1+26 #start load_store_instr_stream_3
                  sb           s10, 301(s3)
                  lb           t2, 45(a2)
                  lh           t0, -117(sp)
                  sh           s4, -1287(t1)
                  lbu          a6, 57(a2)
                  lwu          t3, -247(t1)
                  sb           s3, 236(s3)
                  lh           a6, 1725(sp)
                  sh           s3, 48(a2)
                  lhu          a3, -437(t1)
                  lbu          a0, 118(s3)
                  ld           t5, 921(sp)
                  sb           a1, 797(s3)
                  lb           zero, -417(t1)
                  sh           sp, -24(a2)
                  lh           s7, -4(a2)
                  sb           s4, 228(sp)
                  lb           t0, -102(t1)
                  lw           t3, 42(a2)
                  lbu          s7, 8(a2)
                  lb           gp, 3(a2) #end load_store_instr_stream_3
                  sd           t3, 231(s3)
                  lbu          s0, -761(s3)
                  lhu          s1, 1027(sp)
                  lb           s6, -39(s3)
                  sh           a4, 135(t1)
                  lbu          t0, -400(t1) #end load_store_instr_stream_1
                  lbu          s11, -814(s3) #end load_store_instr_stream_2
                  lbu          a0, 934(sp) #end load_store_instr_stream_0
                  la           s5, region_1+831 #start riscv_hazard_instr_stream_4
                  addiw        s1, a7, 1629
                  lbu          t0, 22(s5)
                  sb           s3, 40(s5)
                  lh           t0, -7(s5)
                  lbu          a7, -14(s5)
                  lb           s6, 58(s5)
                  sb           a7, -48(s5)
                  lhu          a0, -35(s5)
                  lbu          s3, 10(s5)
                  divw         a7, s3, t0
                  lb           s3, 56(s5)
                  lbu          s6, -61(s5)
                  lb           a7, -58(s5)
                  lb           s1, -29(s5)
                  mulw         s3, a0, a7
                  sh           s1, -53(s5)
                  sraw         a7, a7, a0
                  addiw        a0, s1, 1004
                  lhu          s6, 43(s5)
                  sllw         a0, s6, s1
                  sb           t0, -17(s5)
                  lbu          s3, -18(s5)
                  lbu          s6, -19(s5)
                  lb           t0, 36(s5)
                  lb           a7, -48(s5)
                  srlw         s6, s6, a7
                  lb           s6, 21(s5)
                  lbu          a0, -10(s5)
                  remuw        t0, t0, s6
                  remuw        a7, a0, t0
                  sllw         a0, a0, s3
                  lbu          a7, -58(s5)
                  sh           a0, -9(s5)
                  sllw         s3, a7, s3
                  lh           t0, -55(s5)
                  lb           t0, -8(s5)
                  slliw        a0, a0, 30
                  addw         t0, a0, s6
                  lbu          s1, 32(s5)
                  lbu          t0, 0(s5)
                  sraiw        a7, a0, 14
                  remuw        s3, t0, a0
                  lbu          s3, -11(s5) #end riscv_hazard_instr_stream_4
                  la           sp, region_1+1257 #start riscv_hazard_instr_stream_8
                  sraw         t4, gp, gp
                  sb           ra, 30(sp)
                  sraw         ra, a4, a4
                  sh           a4, -49(sp)
                  divuw        t4, a5, gp
                  srlw         a5, a5, ra
                  remw         t4, a4, gp
                  remuw        t4, t4, t0
                  sraiw        ra, t0, 7
                  lbu          t0, 2(sp)
                  lbu          gp, -13(sp)
                  sb           t0, -26(sp)
                  lhu          a5, -39(sp)
                  sllw         ra, t4, t4
                  lbu          a4, -50(sp)
                  lbu          t4, -64(sp)
                  sh           t4, 57(sp)
                  sllw         a4, ra, a4
                  sw           a5, 35(sp)
                  remuw        t4, t4, t4
                  remuw        ra, t4, a5
                  sb           a4, -64(sp)
                  remuw        t0, t0, a5
                  lhu          a5, 21(sp)
                  divw         a4, a5, t4
                  addw         a5, gp, a4
                  addw         t0, a4, t4
                  sraw         gp, a5, a4
                  lb           a4, 13(sp)
                  mulw         a4, t4, a4
                  addiw        a4, gp, 668
                  lb           a4, -64(sp)
                  slliw        a4, t0, 17
                  srliw        t4, t4, 31
                  mulw         gp, t4, t0
                  remw         gp, a5, t4
                  srliw        a5, t0, 1
                  lbu          gp, -32(sp)
                  slliw        a4, t4, 14
                  sh           t0, -47(sp)
                  srliw        a4, a4, 23
                  divw         ra, a4, t0
                  lbu          gp, 14(sp)
                  subw         ra, t4, t4
                  lbu          a4, 11(sp) #end riscv_hazard_instr_stream_8
                  la           sp, region_1+1606 #start load_store_instr_stream_1
                  la           s7, region_0+1486 #start load_store_instr_stream_0
                  sh           zero, -212(s7)
                  lh           a3, 30(sp)
                  sh           t6, 116(s7)
                  lh           t0, -42(sp)
                  lb           s0, 33(sp)
                  sb           t4, 57(s7)
                  lb           t6, 49(sp)
                  sh           s0, -100(s7)
                  sb           s11, -51(sp)
                  sh           t2, 36(sp)
                  lbu          a7, -123(s7)
                  lbu          s4, -15(sp)
                  lbu          t6, 8(sp)
                  sh           s7, 90(s7)
                  lbu          t4, 8(sp)
                  sd           t6, -38(sp) #end load_store_instr_stream_1
                  lb           t6, 13(s7)
                  sb           a1, 111(s7) #end load_store_instr_stream_0
                  la           s0, amo_0+56 #start riscv_amo_instr_stream_0
                  la           s7, amo_0+32
                  amoswap.d.rl  s5, a1, (s0)
                  slliw        a6, a7, 29
                  srlw         a3, tp, ra
                  amomax.d      t1, s7, (s7)
                  amomaxu.d.aq  ra, a7, (s0)
                  slliw        t1, s8, 2
                  amominu.d.aq  a4, t6, (s0)
                  divw         a0, s1, zero
                  amoxor.d      sp, t0, (s0)
                  srliw        a1, t6, 25
                  remw         t6, a4, s2
                  addiw        t2, s1, 466
                  amomax.d.aq   t5, s9, (s7)
                  amomaxu.d.rl  t3, t1, (s0) #end riscv_amo_instr_stream_0
                  la           t4, region_0+308 #start riscv_load_store_rand_instr_stream_19
                  srliw        t1, t6, 0
                  sb           s11, -53(t4)
                  mulw         a2, a0, t3
                  mulw         a1, s8, s1
                  addiw        a7, t3, -1272
                  lbu          ra, -17(t4)
                  lbu          t0, 59(t4)
                  lbu          t2, 20(t4)
                  lhu          a1, 24(t4)
                  lb           a1, 29(t4)
                  lwu          t1, 60(t4)
                  sb           s1, -38(t4)
                  subw         a2, s7, s10
                  lb           s7, -15(t4)
                  subw         a3, s2, a3
                  slliw        s4, tp, 9
                  sb           s1, 1(t4)
                  lb           s11, 34(t4)
                  slliw        s3, t5, 5
                  divw         t2, t6, s8
                  lb           t1, -56(t4)
                  lb           s4, 0(t4)
                  srliw        s7, a4, 3
                  sraiw        s5, s0, 9
                  remuw        s3, t4, tp
                  remuw        s1, t0, ra
                  lb           t0, -1(t4)
                  sb           t3, -18(t4)
                  divuw        t1, tp, a3
                  lb           s3, 11(t4)
                  subw         a5, t6, t4
                  subw         s0, s7, s6
                  lbu          s0, 49(t4)
                  sb           s4, 48(t4)
                  sb           s5, 49(t4)
                  lw           s7, 28(t4)
                  lb           t1, 34(t4)
                  lhu          a1, 24(t4)
                  addiw        zero, a6, 1473
                  lb           gp, -4(t4)
                  sraw         a5, zero, s11
                  remuw        s7, s9, a3
                  lb           a1, -54(t4)
                  mulw         t2, s4, t2
                  lb           t1, 53(t4)
                  lb           a1, -5(t4)
                  lhu          s5, 34(t4) #end riscv_load_store_rand_instr_stream_19
                  la           t0, amo_0+40 #start riscv_lr_sc_instr_stream_5
                  addw         s3, tp, s8
                  slliw        zero, s2, 9
                  addiw        a1, s7, -569
                  sraiw        t3, t0, 2
                  slliw        a2, t3, 28
                  srlw         gp, a2, a0
                  remuw        s1, s10, s0
                  mulw         s1, s7, a7
                  remw         s5, a3, t6
                  lr.d.rl       t4, (t0)
                  divw         t1, s10, s0
                  remuw        t3, a1, a7
                  sc.d          s9, s9, (t0) #end riscv_lr_sc_instr_stream_5
                  la           sp, region_0+281 #start riscv_load_store_hazard_instr_stream_5
                  lbu          t3, 10(sp)
                  lbu          t4, 10(sp)
                  sraiw        s5, zero, 13
                  lb           s7, -64(sp)
                  lb           t0, 19(sp)
                  remw         s9, a0, a7
                  lb           t4, 17(sp)
                  remw         s0, s0, s8
                  divw         a1, s0, t0
                  lb           s11, 56(sp)
                  addw         a1, t3, t6
                  divuw        a5, s10, tp
                  lb           t2, 56(sp)
                  lh           t4, -47(sp)
                  lbu          t4, 9(sp)
                  lb           a2, 9(sp) #end riscv_load_store_hazard_instr_stream_5
                  addi         t2, zero, 10 #init loop 1 counter
                  slliw        gp, t3, 11
                  addi         a6, zero, 18 #init loop 1 limit
sub_5_135_1_t:    mulw         s5, s11, s7
                  sraiw        t6, s6, 13
                  addi         t2, t2, 7 #update loop 1 counter
                  addi         a5, zero, 10 #init loop 0 counter
                  addi         s0, zero, 20 #init loop 0 limit
sub_5_135_0_t:    remuw        t3, s8, a5
                  sraiw        t6, a5, 27
                  addi         a5, a5, 9 #update loop 0 counter
                  addiw        ra, a7, 19
                  bltu         a5, s0, sub_5_135_0_t #branch for loop 0
                  srlw         a7, s11, t3
                  sllw         t3, t1, s11
                  mulw         a1, s1, s7
                  blt          t2, a6, sub_5_135_1_t #branch for loop 1
                  srlw         ra, s1, t0
                  la           a0, region_1+1292 #start riscv_hazard_instr_stream_19
                  srlw         a4, t1, a4
                  lbu          a7, 21(a0)
                  sh           a4, -70(a0)
                  lbu          a7, 7(a0)
                  divw         a3, a4, a3
                  mulw         s0, s0, s0
                  addw         s0, a4, t1
                  lbu          a3, -159(a0)
                  lhu          a4, 96(a0)
                  sb           a3, -253(a0)
                  remuw        a4, a3, a4
                  lh           s0, 226(a0)
                  sllw         a4, a4, a4
                  lb           s0, 12(a0)
                  remw         t5, t5, a7
                  sraiw        a7, t5, 7
                  addw         a7, a4, a4
                  lbu          a3, 70(a0)
                  sb           a4, 51(a0)
                  sh           t1, -224(a0)
                  remw         a7, a3, t1
                  subw         a4, t5, a7
                  lbu          a7, -184(a0)
                  sb           t5, 93(a0)
                  sraw         t1, s0, t1
                  lbu          t1, -139(a0)
                  lbu          t5, -217(a0)
                  lb           t5, -225(a0)
                  sb           t1, -175(a0)
                  divw         a4, a4, s0
                  sllw         a3, s0, a3
                  sraw         a3, t1, t1
                  sb           a4, -19(a0)
                  sb           t5, -246(a0)
                  remw         a7, a3, t1
                  srliw        s0, t1, 21
                  lbu          a7, 209(a0)
                  divw         a4, a4, s0
                  srlw         a7, a4, a7
                  remuw        a7, s0, t1
                  lbu          t5, 11(a0)
                  lbu          a4, 31(a0)
                  sb           a7, -141(a0) #end riscv_hazard_instr_stream_19
                  la           sp, region_1+963 #start riscv_load_store_hazard_instr_stream_2
                  sb           t3, -12(sp)
                  lbu          t4, -8(sp)
                  remuw        s2, s4, s10
                  srlw         s3, a0, t2
                  lb           a0, 0(sp)
                  lbu          s9, 11(sp)
                  slliw        s7, zero, 14
                  lb           s9, 13(sp)
                  lb           a6, -2(sp)
                  lb           a0, 6(sp)
                  lbu          a5, -14(sp)
                  lhu          t2, -1(sp)
                  lbu          s1, -4(sp) #end riscv_load_store_hazard_instr_stream_2
                  la           t1, region_0+1304 #start riscv_load_store_hazard_instr_stream_14
                  ld           gp, 64(t1)
                  lwu          a3, 64(t1)
                  ld           s1, 48(t1)
                  sh           t3, 48(t1)
                  sh           t6, 0(t1)
                  srlw         t3, t6, gp
                  sd           a2, 48(t1)
                  lhu          s7, 60(t1)
                  lh           t6, 60(t1)
                  lb           s11, 60(t1)
                  sh           t5, 60(t1)
                  lbu          s5, -7(t1)
                  lbu          a6, -7(t1)
                  sb           s5, -7(t1)
                  srlw         t3, zero, t4
                  sh           a3, 36(t1)
                  lbu          a7, 7(t1)
                  lbu          a7, 7(t1)
                  lbu          a2, 7(t1)
                  lb           s9, 7(t1) #end riscv_load_store_hazard_instr_stream_14
                  la           s11, region_1+281 #start load_store_instr_stream_1
                  lb           t4, -8(s11)
                  la           s0, region_1+712 #start load_store_instr_stream_3
                  la           a5, region_1+462 #start load_store_instr_stream_2
                  sh           s4, -8(s0)
                  lh           t4, 10(a5)
                  la           a0, region_1+1766 #start load_store_instr_stream_4
                  lh           s4, -44(a5)
                  lbu          s2, -10(a0)
                  la           a2, region_1+496 #start load_store_instr_stream_0
                  lbu          s4, -1(s0)
                  lb           s1, -12(s0)
                  lb           t2, 15(a2)
                  sb           a2, -2(a2)
                  sb           s8, 47(a5)
                  lb           gp, 1353(s11)
                  lb           a4, -13(a5)
                  lh           ra, -10(a2)
                  lbu          sp, -27(a5)
                  sb           s6, -13(s0)
                  lhu          s5, -64(a5)
                  lbu          sp, -10(a0)
                  sb           s1, -9(a5)
                  lb           a7, 15(s0)
                  lh           s6, -16(a0)
                  lb           gp, -274(s11)
                  sw           a6, 6(a0)
                  lb           s9, -4(a2)
                  lb           ra, -1(s0)
                  lbu          s5, -4(a0)
                  sh           s7, 0(s0)
                  lb           t4, -33(a5)
                  lh           a1, 641(s11)
                  lb           gp, -7(a0) #end load_store_instr_stream_4
                  lb           t5, -9(s0)
                  lb           s4, -172(s11)
                  sb           t4, -13(s0)
                  lb           a6, -53(a5) #end load_store_instr_stream_2
                  sb           t2, 137(s11) #end load_store_instr_stream_1
                  lh           s4, 12(s0) #end load_store_instr_stream_3
                  sh           zero, -2(a2) #end load_store_instr_stream_0
                  la           t5, amo_0+8 #start riscv_lr_sc_instr_stream_0
                  srliw        ra, t1, 11
                  lr.d.aq       t4, (t5)
                  slliw        t3, s8, 7
                  subw         t6, t5, zero
                  subw         a5, zero, t1
                  remw         s5, t5, s6
                  sllw         s11, a4, t4
                  mulw         s2, t3, t6
                  remuw        t4, a4, s2
                  addw         s0, t0, s7
                  sllw         a7, s5, a6
                  subw         t1, s0, s10
                  slliw        s7, a5, 9
                  subw         zero, t2, s6
                  sc.d.aq       s0, zero, (t5) #end riscv_lr_sc_instr_stream_0
                  la           a1, amo_0+24 #start riscv_lr_sc_instr_stream_13
                  lr.d.rl       s4, (a1)
                  divuw        t4, s7, s6
                  sc.d.rl       t2, t0, (a1) #end riscv_lr_sc_instr_stream_13
                  la           a3, region_0+1375 #start load_store_instr_stream_0
                  la           s7, region_0+108 #start load_store_instr_stream_1
                  sb           s11, -220(a3)
                  lbu          t1, 674(s7)
                  lb           s11, -34(s7)
                  lh           t3, 229(a3)
                  lbu          s4, 1667(s7)
                  lb           s4, 650(s7)
                  sd           s10, -47(a3)
                  lbu          t3, 211(a3)
                  lb           a1, -200(a3)
                  lbu          gp, -148(a3)
                  lb           t2, 851(s7)
                  lbu          a6, 1189(s7)
                  sh           s2, 147(a3)
                  sh           a4, 1560(s7)
                  lb           gp, -226(a3)
                  lb           a2, 682(s7)
                  lb           a0, -29(a3)
                  lbu          t6, 1656(s7) #end load_store_instr_stream_1
                  lbu          s2, 200(a3) #end load_store_instr_stream_0
                  addi         s2, zero, 4 #init loop 1 counter
                  addiw        s5, a2, -1889
                  addiw        t1, a2, 660
                  srlw         s1, s2, a0
                  slliw        t6, s2, 26
                  addi         sp, zero, -14 #init loop 1 limit
                  remw         s1, sp, s3
sub_5_128_1_t:    divw         a1, s7, s0
                  divuw        s4, s5, s11
                  sraiw        ra, a6, 20
                  addw         s11, a7, s5
                  remw         a2, t5, s0
                  addi         s2, s2, -2 #update loop 1 counter
                  addi         a6, zero, -2 #init loop 0 counter
                  sraiw        gp, a4, 23
                  sraw         s6, s4, gp
                  slliw        s9, t2, 8
                  srliw        t2, a7, 18
                  addi         a3, zero, 10 #init loop 0 limit
                  sraiw        t1, t5, 16
                  divw         a2, s11, t2
                  addw         a2, t2, t3
sub_5_128_0_t:    divuw        s3, a5, s9
                  slliw        t0, a1, 21
                  addi         a6, a6, 1 #update loop 0 counter
                  srlw         a4, zero, a6
                  srliw        t2, sp, 22
                  sraiw        ra, s9, 14
                  sraiw        a1, tp, 20
                  bltu         a6, a3, sub_5_128_0_t #branch for loop 0
                  sraiw        zero, s2, 3
                  sraiw        a1, tp, 27
                  beq          s2, sp, sub_5_128_1_t #branch for loop 1
                  slliw        a5, sp, 12
                  addw         a2, a6, s3
                  sraw         s3, s11, t3
                  sraiw        s5, s5, 22
                  mulw         s1, s7, a6
                  srliw        s6, a7, 0
                  slliw        s7, gp, 14
                  mulw         s0, t3, a2
                  divuw        t2, a1, s8
                  remuw        t4, s9, zero
                  remuw        gp, s1, a3
                  addiw        a6, zero, -153
                  addiw        s1, t3, -706
                  divw         t0, s5, s5
                  sraw         gp, a5, t2
                  addiw        s0, ra, -101
                  sraw         a2, a0, t0
                  addw         s1, t4, t1
                  srlw         t1, tp, a7
                  addiw        s9, s10, -1106
                  addiw        s7, t1, 216
                  divw         s3, t3, s9
                  sraw         t3, a5, s2
                  subw         t2, s0, s2
                  srliw        s1, t2, 14
                  srlw         t4, tp, s6
                  divw         s4, s2, a0
                  divw         t4, t6, s5
                  srlw         t0, t0, t1
                  addiw        s7, s7, 1854
                  slliw        s3, a2, 15
                  addiw        a6, t6, 137
                  remw         t3, a7, gp
                  remw         s0, s10, a4
                  srlw         t0, t1, s4
                  divw         a0, tp, a3
                  mulw         t0, a6, a3
                  remuw        s9, t0, s2
                  divw         t1, t0, s11
                  addw         t6, s5, s10
                  mulw         s9, t4, s4
                  divw         zero, a1, s10
                  sllw         s4, a6, t0
                  subw         t4, s9, t6
                  slliw        s6, s6, 8
                  slliw        a4, t5, 28
                  remuw        zero, t6, t1
                  slliw        s4, s10, 25
                  subw         a2, a3, t1
                  sraw         gp, t0, a1
                  sraw         s9, t6, gp
                  addw         zero, t5, t4
                  srliw        a4, s4, 18
                  mulw         sp, t6, s2
                  remuw        a1, s10, tp
                  sraiw        t4, a6, 21
                  remuw        sp, s5, s7
                  mulw         t0, a6, t1
                  sllw         s7, sp, s4
                  divuw        s1, a7, a3
                  remuw        a1, s3, a1
                  sraiw        a1, t3, 26
                  divw         s3, ra, a3
                  mulw         t2, ra, t2
                  srlw         s7, s10, a2
                  divuw        a0, s7, s11
                  sllw         sp, s11, s8
                  slliw        t1, s10, 13
                  addiw        s4, t1, -431
                  subw         a7, a3, a1
                  divuw        s1, a5, a4
                  addiw        s6, s3, 607
                  divw         a4, sp, t3
                  srlw         a1, s11, a0
                  subw         t6, s6, a6
                  divw         a1, t2, s10
                  sraw         t6, t0, s9
                  slliw        a7, s7, 1
                  addiw        a1, s11, -93
                  slliw        s1, s5, 7
                  addiw        sp, gp, -1380
                  addw         s2, zero, a0
                  sraw         a2, a6, s1
                  srliw        t5, t6, 6
                  subw         a0, t6, a3
                  sraw         t0, s4, s0
                  sraw         s5, t6, t0
                  sllw         s2, s1, s1
                  divw         a6, s1, t0
                  sllw         s2, s10, t5
                  srlw         s2, s0, t2
                  sraiw        t6, gp, 25
                  divw         s1, t3, gp
                  remuw        s5, s11, t4
                  slliw        s11, sp, 8
                  divuw        zero, t5, s5
                  divuw        t0, ra, t6
                  divuw        t6, s7, s6
                  mulw         s11, t2, s6
                  srliw        t1, t1, 17
                  srlw         t3, a4, a4
                  sraw         s11, s2, tp
                  slliw        s11, s6, 1
                  remw         s4, s4, sp
                  sllw         s2, s1, sp
                  sraw         s9, gp, tp
                  divuw        a7, s7, a7
                  remw         s4, t6, s8
                  sraw         a1, s5, a2
                  subw         a0, t0, sp
                  remuw        s7, s7, t6
                  slliw        a7, s10, 6
                  sraiw        s3, a2, 14
                  addiw        a2, a6, 722
                  slliw        t1, s2, 7
                  srlw         t6, s10, s6
                  addw         s4, ra, gp
                  addw         s5, s4, a4
                  sraw         s1, sp, t1
                  srliw        t4, a6, 19
                  addiw        s3, a4, -857
                  divw         a5, s1, gp
                  slliw        t5, s4, 8
                  sraw         t0, ra, s4
                  sraiw        s0, t1, 0
                  divuw        t0, s2, s11
                  slliw        s4, a2, 15
                  srlw         a6, s2, s1
                  slliw        s2, t5, 21
                  sllw         s7, s9, t5
                  mulw         t4, t6, t4
                  sraw         t4, zero, zero
                  sraw         t1, gp, a0
                  remw         a6, s7, t1
                  sllw         ra, a6, a2
                  sraw         s9, zero, t1
                  divuw        a7, s6, t3
                  slliw        a2, s6, 24
                  sraiw        a4, s11, 14
                  remuw        a2, t0, a4
                  sraw         s3, sp, s9
                  mulw         zero, s8, tp
                  sraw         a1, zero, t3
                  subw         s2, tp, a5
                  subw         a0, t3, t0
                  srlw         t1, t6, s8
                  remuw        s7, a5, t2
                  remuw        s4, a5, s2
                  slliw        ra, t2, 30
                  slliw        zero, s6, 2
                  divw         a0, sp, a2
                  sraiw        s3, a5, 3
                  remw         t4, t2, s11
                  addw         t0, a0, tp
                  mulw         t5, a0, a4
                  sraw         ra, s2, s8
                  remw         t2, s4, a1
                  srliw        zero, a2, 15
                  divuw        s9, tp, a6
                  sraw         t6, ra, s1
                  srliw        zero, s11, 15
                  remuw        zero, t6, s11
                  remuw        s7, a5, s0
                  mulw         a1, zero, s6
                  divw         s11, t1, zero
                  remuw        s0, s11, t1
                  addw         t0, a6, t0
                  sraiw        s2, gp, 17
                  addiw        s7, a4, 759
                  sraiw        t6, ra, 26
                  mulw         s3, t1, s2
                  srliw        t3, t6, 27
                  addw         a2, s1, s10
                  subw         a0, ra, t6
                  remw         s11, t4, t2
                  divuw        s6, ra, zero
                  divw         t2, s4, a2
                  addiw        a2, a6, 1494
                  mulw         t4, s2, t3
                  addiw        a4, a7, -653
                  sraiw        a1, s5, 6
                  srlw         s2, a1, s4
                  subw         s9, t1, sp
                  addw         s6, s7, t6
                  slliw        s11, a1, 21
                  remw         s3, s9, tp
                  mulw         t1, sp, t2
                  addiw        t4, t2, -1576
                  divw         t1, t1, s11
                  srliw        gp, s5, 18
                  subw         gp, s8, a0
                  divw         s3, t0, s11
                  sllw         s4, t0, a1
                  sllw         t5, a5, s0
                  sraw         s9, s1, sp
                  sraw         a5, s8, t6
                  slliw        a1, s6, 5
                  srlw         a5, tp, s2
                  remw         s0, a5, s10
                  addiw        t0, t1, 1974
                  slliw        s9, s6, 1
                  divuw        s1, t1, t5
                  sraiw        a1, a4, 31
                  addiw        a3, gp, -1841
                  remuw        s3, tp, s8
                  srliw        a7, s11, 28
                  divw         t1, s9, a2
                  subw         t4, s3, t2
                  sllw         a3, s0, s9
                  mulw         t4, s7, s5
                  sllw         a0, s5, s7
                  addw         a3, s10, s4
                  sraw         t4, t6, s11
                  remw         t2, a2, s5
                  divw         s7, s11, a2
                  remw         t3, a1, a6
                  divuw        a3, a1, a0
                  slliw        s7, t6, 16
                  slliw        gp, a4, 0
                  remuw        zero, t1, tp
                  srliw        s6, a5, 10
                  remw         a5, t3, s7
                  srliw        t4, s5, 5
                  subw         t6, s3, a1
                  sraw         t6, s7, t1
                  remuw        a2, s2, a2
                  addiw        a6, a0, -1438
                  srliw        a7, s5, 31
                  addiw        t4, s4, -158
                  divuw        t6, a4, a3
sub_5_70:         jal          gp, 12f
0:                jal          ra, 6f
1:                jal          a1, 3f
2:                jal          sp, 9f
3:                jal          t1, 7f
4:                jal          ra, 5f
5:                jal          sp, 8f
6:                jal          a5, 11f
7:                jal          ra, 0b
8:                jal          a0, 10f
9:                jal          sp, 13f
10:               jal          t1, 2b
11:               jal          ra, 4b
12:               jal          s0, 1b
13:               srlw         t0, tp, a0
                  subw         t3, t1, a5
                  srlw         a5, t4, a6
                  slliw        t3, s2, 21
                  slliw        s11, s7, 19
                  srlw         s4, ra, s2
                  srlw         a5, ra, a3
                  sraw         ra, zero, s5
                  mulw         s2, gp, s2
                  mulw         a4, t6, t5
                  mulw         s2, t2, s7
                  addiw        a2, t4, -873
                  remw         a0, s5, t2
                  srlw         t3, t3, s0
                  divuw        s4, t2, t1
                  sllw         t5, s1, tp
                  sllw         s6, t6, s5
                  sraiw        a5, s11, 30
                  divw         a2, a4, a7
                  srliw        s4, s11, 13
                  mulw         a0, a1, a5
                  sraiw        a2, a5, 19
                  divuw        a1, s4, s9
                  divuw        a5, s1, s8
                  sraiw        s4, t4, 6
                  divw         a5, zero, s5
                  addw         a3, t2, t5
                  addw         sp, s11, t1
                  remw         s7, s3, s0
                  sllw         s11, a6, s3
                  remw         t3, s10, a6
                  slliw        s1, s8, 22
                  divw         s0, t4, s7
                  slliw        t1, s11, 13
                  divw         t1, ra, t4
                  sraiw        s3, s3, 22
                  srlw         a7, t0, s10
                  addw         s0, t5, s9
                  sraw         t0, sp, a7
                  sllw         s9, tp, s7
                  addiw        t5, t3, 2033
                  remw         s4, zero, a4
                  remw         a1, s0, t4
                  divw         a7, gp, ra
                  addw         t3, s9, s4
                  mulw         sp, t3, t6
                  remuw        s3, a3, a3
                  slliw        s4, s5, 2
                  addw         s1, t1, t3
                  subw         a1, sp, s5
                  mulw         a4, t0, t6
                  sllw         s4, s6, tp
                  mulw         a1, s4, s2
                  sraiw        s5, s2, 5
                  subw         a6, gp, a5
                  srliw        s5, a5, 6
                  mulw         s5, t6, ra
                  subw         a2, a0, s3
                  mulw         a0, a6, t3
                  srliw        a0, t3, 5
                  mulw         t2, gp, t2
                  slliw        t6, a6, 31
                  remw         a7, t5, t4
                  addiw        a3, t4, -1587
                  mulw         s9, t6, a2
                  mulw         ra, s9, s4
                  sraiw        a2, s1, 20
                  sraiw        s1, a4, 24
                  sraw         a1, s9, s10
                  srliw        sp, s2, 17
                  sraw         gp, a4, s8
                  srliw        sp, s7, 9
                  subw         a5, a6, s5
                  srliw        a0, ra, 24
                  remw         s6, s3, s4
                  slliw        s6, t5, 30
                  divw         s6, tp, s5
                  addiw        a7, s3, -1794
                  addiw        sp, a3, -1189
                  remuw        a2, t0, a4
                  remw         s5, s8, a1
                  subw         s1, s9, a6
                  sraw         a3, t3, s3
                  sllw         zero, s11, a1
                  divuw        s9, t4, s2
                  addw         s2, t6, tp
                  sllw         gp, a7, s4
                  divuw        a6, t6, t4
                  sraw         t2, s8, s10
                  subw         a6, s5, s3
                  remw         zero, a3, t0
                  addiw        a5, zero, 1621
                  srliw        a4, sp, 22
                  remuw        s11, a0, t3
                  divuw        a6, s10, t0
                  srlw         t0, ra, s1
                  mulw         s6, t5, t6
                  srliw        zero, t1, 11
                  divw         a2, gp, s9
                  slliw        a0, s2, 17
                  sraw         s4, a2, a3
                  sllw         t6, a1, s9
                  addw         t0, s7, a7
                  addiw        a4, gp, -1809
                  slliw        t2, ra, 21
                  sraw         s5, a4, s2
                  srliw        s4, t6, 13
                  addiw        t1, a2, -370
                  addiw        a5, gp, -2036
                  divw         s9, a0, s5
                  remw         a1, t0, s3
                  srlw         s1, zero, t3
                  sllw         t1, t2, s6
                  slliw        a6, tp, 31
                  addiw        s5, s6, -350
                  srliw        s0, s5, 24
                  addw         s9, s8, t0
                  divw         sp, a3, a3
                  srlw         t0, a3, a0
                  remw         s7, s1, s0
                  slliw        gp, s9, 16
                  mulw         s11, a4, s5
                  slliw        t6, s0, 21
                  srliw        s0, s3, 14
                  divuw        s3, s6, a5
                  addw         a5, s11, s10
                  srlw         s7, s3, s2
                  remuw        gp, a2, s1
                  srlw         s3, zero, t6
                  sllw         a3, t5, tp
                  divw         s4, sp, a1
                  remuw        a3, s2, a7
                  divuw        a2, a5, t0
                  srliw        a2, a3, 16
                  divuw        s6, s4, t5
                  sraw         s0, s5, t6
                  divw         s6, t6, t2
                  addw         zero, s8, t0
                  srliw        sp, s7, 30
                  sraiw        a6, a0, 13
                  sraiw        t6, s7, 23
                  divw         a1, a1, a7
                  srliw        gp, s7, 19
                  slliw        a1, s4, 31
                  divw         s0, s8, a7
                  sllw         t5, t6, s0
                  sraiw        sp, s1, 19
                  slliw        s11, s10, 19
                  subw         t1, a7, s7
                  sraw         a6, s10, a4
                  mulw         s9, t5, s5
                  divuw        s7, a3, ra
                  subw         a0, t5, t6
                  subw         a5, s2, t3
                  divuw        ra, ra, a0
                  sllw         t4, a0, s6
                  addiw        s7, a2, -196
                  addw         s7, s9, t6
                  sllw         s5, s7, tp
                  remuw        t0, s7, sp
                  slliw        t4, t3, 21
                  sllw         s1, s5, s1
                  srliw        s2, t2, 25
                  divuw        t1, t4, t3
                  remuw        t5, sp, s6
                  mulw         s2, t6, t6
                  remw         s5, t2, s8
                  addiw        t0, sp, 701
                  addiw        s6, zero, 772
                  divw         t0, a5, a4
                  addiw        s3, s11, 969
                  addiw        s11, s10, -854
                  divw         s6, s4, t5
                  remuw        s5, t6, t3
                  addw         s2, t5, zero
                  remw         s11, t5, a7
                  remuw        s0, a7, s1
                  mulw         s9, gp, gp
                  addw         s4, t5, zero
                  mulw         s0, t0, a1
                  srliw        s6, s2, 20
                  remuw        a5, a0, s11
                  addw         t4, s4, a5
                  sraiw        t5, s11, 17
                  divuw        a6, s9, a6
                  slliw        s11, s1, 10
                  divuw        a1, a1, sp
                  divw         t0, s8, tp
                  addiw        s3, t6, -1945
                  sllw         s9, s5, t5
                  mulw         s4, s3, s5
                  divw         a0, s9, s8
                  divw         s7, s10, a2
                  addw         t4, tp, s3
                  remuw        s1, s1, a1
                  slliw        sp, a1, 16
                  addiw        a0, gp, -1529
                  addw         s4, a2, s4
                  slliw        s9, s7, 17
                  sllw         ra, s3, t4
                  subw         a1, a3, tp
                  divuw        sp, a7, t2
                  srlw         zero, t6, gp
                  sraiw        zero, s7, 3
                  addiw        a6, a1, 228
                  mulw         t5, zero, s2
                  sraiw        s1, sp, 31
                  addw         t5, a4, a6
                  sraiw        zero, s0, 18
                  remuw        a1, a5, a5
                  remuw        ra, t5, t2
                  mulw         sp, a5, s0
                  sllw         a7, a1, a1
                  remw         t6, s6, s1
                  subw         a4, gp, t3
                  mulw         ra, s4, s11
                  divw         s3, t5, zero
                  divuw        t5, s10, zero
                  sraiw        s0, a5, 30
                  remuw        a7, s5, s6
                  divuw        a4, t1, zero
                  slliw        gp, s11, 19
                  slliw        s2, s6, 22
                  addw         t0, zero, a3
                  mulw         t3, a1, zero
                  sraw         t6, tp, a4
                  srlw         a0, a3, s3
                  subw         ra, s4, ra
                  sraiw        s5, a2, 13
                  divuw        a6, a2, s2
                  remw         ra, t3, a3
                  sraiw        t1, a7, 8
                  srliw        s4, a0, 31
                  slliw        s5, t0, 13
                  srlw         zero, zero, s3
                  srlw         ra, a1, t6
                  remuw        a1, tp, zero
                  divuw        sp, a6, s11
                  addw         gp, t4, s0
                  sraiw        s7, ra, 3
                  mulw         gp, s6, s11
                  srliw        sp, a6, 30
                  srlw         s0, s10, t4
                  srliw        s4, a5, 20
                  remuw        a4, s0, s0
                  srliw        t1, t1, 8
                  remw         s1, ra, s2
                  sraiw        a4, t2, 3
                  mulw         a6, sp, a7
                  sraiw        t5, s1, 10
                  addiw        s0, t5, 1589
                  slliw        a6, ra, 7
                  sraiw        a5, t6, 22
                  divw         t6, s11, a2
                  remuw        t1, s7, s3
                  addw         t4, s11, t5
                  slliw        a6, s2, 14
                  srliw        t5, gp, 28
                  sraw         s6, s3, s4
                  sllw         sp, s7, s0
                  subw         s5, zero, a3
                  remw         zero, a1, a0
                  divw         a7, a3, a5
                  srlw         s1, s8, s10
                  divuw        a3, a6, t6
                  slliw        s3, s8, 26
                  sraiw        a5, s6, 17
                  slliw        a6, s4, 25
                  divuw        s1, s4, t3
                  addw         s2, a3, t0
                  addiw        s0, sp, 385
                  srliw        a5, s10, 25
                  srlw         a6, tp, t6
                  subw         gp, s7, a3
                  sraw         s6, s4, a3
                  divuw        a4, t5, s5
                  srlw         a5, t0, s9
                  remw         s3, t4, zero
                  sllw         t2, tp, zero
                  srliw        ra, s11, 2
                  slliw        t4, ra, 6
                  mulw         gp, a0, t1
                  divuw        t4, a0, gp
                  addiw        t4, a4, 81
                  srlw         t4, a4, s0
                  divw         t2, a0, t2
                  divuw        t3, sp, a4
                  slliw        s5, t4, 25
                  remw         a3, s5, t0
                  remw         a6, t2, s2
                  addiw        t6, s11, -488
                  remuw        s7, s4, s9
                  sraw         ra, sp, s3
                  addiw        s6, s3, 1289
                  srlw         t6, zero, s7
                  srliw        a5, s10, 3
                  srliw        s11, t6, 29
                  subw         a6, s5, tp
                  subw         a3, gp, t3
                  addiw        s1, t1, 1316
                  sraw         s7, s10, t2
                  mulw         t4, tp, t1
                  mulw         a1, t5, a1
                  srliw        t5, s7, 30
                  mulw         s1, s6, s7
                  slliw        s0, a2, 26
                  addiw        a3, t5, -86
                  addiw        t2, s11, -1442
                  addw         t1, a4, zero
                  slliw        t2, a6, 30
                  divw         s11, s5, t0
                  remuw        s5, t6, gp
                  addw         gp, s6, s7
                  addw         s4, a1, a7
                  addiw        s5, a6, 1851
                  sllw         a1, t0, s11
                  addw         s1, s9, t1
                  sraw         t1, t2, s7
                  sraiw        t3, t5, 19
                  sraiw        sp, s5, 1
                  subw         t2, s0, a1
                  srlw         s6, t6, s4
                  srlw         t5, s8, t0
                  addiw        t1, a3, -81
                  addiw        a4, t1, -707
                  divuw        zero, a5, t0
                  remw         s1, s2, t5
                  addw         a7, t3, t1
                  srliw        s11, s2, 21
                  slliw        s7, t0, 21
                  remw         t5, t5, gp
                  sraiw        a4, sp, 18
                  divuw        a5, zero, t3
                  srliw        s2, t6, 3
                  subw         a5, s8, a5
                  mulw         zero, t5, tp
                  sraiw        a6, t5, 31
                  addw         t1, t5, t0
                  mulw         sp, s11, a1
                  srlw         sp, s6, s11
                  remuw        a4, s4, a4
                  srlw         s6, s1, zero
                  sllw         s9, a0, a1
                  subw         t2, t2, s7
                  slliw        a6, s11, 17
                  subw         a7, s3, sp
                  addiw        s7, t3, 1192
                  srlw         a0, a5, sp
                  subw         t3, t0, a3
                  slliw        a7, tp, 16
                  divw         t0, s4, t5
                  addiw        ra, a5, 175
                  srliw        ra, s3, 11
                  sraw         t3, sp, a4
                  remw         zero, t5, t5
                  sraw         t4, a4, a1
                  subw         s7, a2, s8
                  sraw         a1, t5, ra
                  remw         s4, a3, a6
                  sraw         a0, s6, a6
                  sraiw        t4, tp, 26
                  remuw        t5, gp, a3
                  mulw         t5, a5, t5
                  remuw        s6, s9, t1
                  divuw        t6, ra, s2
                  addw         a6, tp, s10
                  addw         s0, gp, t5
                  divuw        a2, sp, s7
                  divuw        s7, a5, t0
                  addw         s2, a5, ra
                  sllw         s4, a0, s8
                  sllw         a1, sp, a1
                  divuw        s9, s10, a0
                  slliw        sp, t3, 25
                  srlw         gp, a0, s1
                  sllw         s3, tp, s10
                  remuw        a4, zero, s2
                  remw         a0, s10, sp
                  sllw         t1, s0, s3
                  slliw        t3, s9, 4
                  remuw        t6, s6, a3
                  remw         s2, sp, t3
                  divuw        s4, a5, a6
                  srliw        s9, a1, 1
                  slliw        s7, t6, 4
                  remw         s3, t3, a5
                  srlw         s9, s4, t1
                  srliw        s1, t6, 1
                  addw         sp, gp, t6
                  subw         gp, s1, s8
                  srliw        sp, t2, 22
                  mulw         s2, tp, s8
                  sraw         sp, a5, s10
                  addiw        a1, a6, 1081
                  sraiw        s2, s3, 17
                  srliw        zero, t2, 6
                  sllw         ra, a1, t5
                  sllw         s3, s7, t1
                  addw         t1, s6, a4
                  srlw         s4, s11, a1
                  addw         a0, gp, a6
                  subw         s11, a6, gp
                  mulw         t0, s2, s1
                  srliw        t5, gp, 20
                  addiw        a7, s3, -1375
                  srlw         a3, s11, a4
                  addiw        s0, a4, 312
                  divuw        s5, s11, s11
                  addi         a0, zero, 5 #init loop 1 counter
                  slliw        a4, a3, 22
                  srlw         t5, t2, a6
                  subw         t1, t1, t0
                  addiw        t1, s4, 326
                  divuw        s3, t6, s7
                  sraiw        sp, a4, 21
                  addi         s6, zero, 17 #init loop 1 limit
sub_5_139_1_t:    mulw         a2, s1, s4
                  remuw        s0, gp, t0
                  addi         a0, a0, 3 #update loop 1 counter
                  sraiw        a3, zero, 24
                  addi         t4, zero, 0 #init loop 0 counter
                  slliw        a7, s3, 5
                  addi         t2, zero, 20 #init loop 0 limit
                  sllw         t6, zero, a3
                  remuw        a5, gp, sp
sub_5_139_0_t:    addiw        a4, t2, -762
                  divw         a5, s6, s6
                  remw         t0, s1, t3
                  addi         t4, t4, 2 #update loop 0 counter
                  sraiw        a4, a7, 20
                  blt          t4, t2, sub_5_139_0_t #branch for loop 0
                  blt          a0, s6, sub_5_139_1_t #branch for loop 1
                  addw         a3, zero, s3
                  addiw        t1, a0, -1674
                  slliw        a3, s10, 5
                  srlw         s6, s8, t0
                  divuw        a2, a3, a2
                  divw         a2, s5, s10
                  subw         ra, t4, t4
                  slliw        a2, s0, 8
                  divw         a6, s7, s8
                  divw         t0, zero, t2
                  sllw         t3, a1, tp
                  addiw        a4, s3, -1221
                  slliw        s1, s7, 29
                  remw         a5, ra, a3
                  addiw        a5, a1, 925
                  srlw         s9, t3, s11
                  addiw        sp, a7, 301
                  remuw        t2, s7, s8
                  mulw         t3, a3, zero
                  sllw         s5, t0, gp
                  remuw        s7, tp, s11
                  mulw         a4, s5, s9
                  srlw         a3, s7, s9
                  srliw        s4, a3, 10
                  remuw        a0, a2, ra
                  srlw         s9, a5, sp
                  srliw        t1, t1, 12
                  slliw        t5, a2, 31
                  mulw         sp, s9, s2
                  addw         s1, a2, a3
                  remw         a7, s9, t4
                  remuw        a5, a1, s5
                  remw         ra, s7, a7
                  sraw         s11, t1, gp
                  mulw         t2, t0, sp
                  divuw        s3, t0, t0
                  sraiw        t2, s7, 18
                  addiw        s7, a0, 670
                  sraiw        a0, t2, 15
                  addw         s9, s8, s6
                  divuw        ra, a0, a1
                  divuw        s11, a1, a6
                  subw         a2, s6, zero
                  subw         s4, s5, s4
                  sllw         t4, s6, s11
                  addiw        ra, a6, -216
                  sllw         t6, a1, s5
                  sllw         s2, a0, a0
                  slliw        s3, s1, 23
                  addw         gp, a2, a0
                  srliw        a4, ra, 18
                  subw         s1, tp, t6
                  remuw        gp, a1, s5
                  addw         s11, t3, gp
                  divuw        s0, a6, ra
                  divuw        t2, t5, a2
                  srliw        a0, sp, 30
                  slliw        s5, s0, 29
                  remw         t4, ra, a2
                  slliw        s9, t2, 5
                  sllw         t0, ra, a7
                  divw         zero, sp, tp
                  remw         a0, s0, t0
                  remw         s6, t5, t0
                  remw         t0, a4, s4
                  subw         t3, s9, t6
                  addw         s2, zero, s7
                  sraw         a3, s0, t5
                  divuw        a7, a5, s9
                  subw         zero, t5, s10
                  srliw        a6, a4, 19
                  divuw        s2, a5, s1
                  divw         s0, ra, t0
                  mulw         s2, t2, s1
                  remw         t6, s0, a4
                  addiw        s3, t4, 1911
                  srlw         s3, ra, s8
                  sllw         s0, t4, a3
                  divw         a7, s3, s6
                  divuw        sp, s6, a7
                  sraiw        a2, a4, 21
                  srliw        s5, s7, 5
                  mulw         t0, zero, s2
                  remuw        s6, t0, a3
                  addw         s6, t3, t5
                  addw         s7, s11, s2
                  srlw         s3, s6, a5
                  divuw        a7, tp, s4
                  srliw        zero, s8, 3
                  srliw        zero, a2, 0
                  mulw         s3, t0, a5
                  divuw        s9, s5, s1
                  divw         s6, t6, s9
                  subw         t2, gp, s2
                  subw         s9, a0, t3
                  srlw         s3, a3, t4
                  srliw        t3, t2, 4
                  divw         a3, s6, s11
                  subw         t0, s11, a3
                  addiw        s0, a4, 1847
                  remw         s4, a4, t4
                  sraw         a6, t6, s10
                  addw         s3, s7, t4
                  slliw        s5, t2, 21
                  mulw         t2, a1, sp
                  sraiw        a4, t4, 27
                  mulw         s9, a1, s0
                  divuw        a3, a3, sp
                  sraiw        t6, a2, 31
                  sraw         a0, a2, t2
                  sraiw        a4, t1, 0
                  mulw         s3, a3, s10
                  srliw        a4, s9, 3
                  srlw         s6, sp, zero
                  sllw         s5, a6, s1
                  srlw         t6, t2, a4
                  remw         ra, t1, s1
                  remw         ra, zero, t5
                  sraiw        s1, tp, 15
                  addw         s4, s2, a7
                  remw         a4, t3, t5
                  srliw        a6, t5, 1
                  sllw         a7, sp, a2
                  sraiw        s3, t5, 26
                  slliw        zero, s7, 19
                  mulw         t6, ra, t3
                  sraw         a1, t5, t0
                  mulw         a4, t4, s1
                  addiw        t4, a4, 1625
                  sllw         s3, s10, a3
                  remuw        s11, t6, s10
                  addiw        s5, t1, 277
                  srlw         sp, s6, a3
                  sraiw        s11, s8, 17
                  divw         a6, t0, gp
                  remw         t4, sp, tp
                  mulw         t0, a4, tp
                  divuw        a2, s7, t3
                  subw         a5, s0, t2
                  sraw         s0, gp, t5
                  mulw         ra, a2, s6
                  srliw        gp, s6, 3
                  sraw         a7, t2, s1
                  sraw         s9, a6, sp
                  sraw         s6, t5, s3
                  remuw        a1, s6, s4
                  divw         a1, t5, zero
                  remuw        a2, sp, s0
                  srliw        t2, s5, 26
                  srlw         s2, s4, s8
                  la           s6, region_1+1699 #start riscv_hazard_instr_stream_5
                  divw         t5, t4, zero
                  sd           t5, -3(s6)
                  lb           ra, 6(s6)
                  subw         s2, a4, zero
                  sw           ra, -11(s6)
                  sb           ra, 4(s6)
                  sllw         zero, zero, s2
                  sraw         a4, t4, zero
                  srlw         ra, t4, t4
                  lhu          ra, 11(s6)
                  addw         ra, zero, zero
                  srlw         s2, t5, a4
                  lb           t4, -16(s6)
                  sw           t4, -11(s6)
                  sb           s2, -16(s6)
                  lhu          zero, -1(s6)
                  subw         ra, ra, t5
                  lhu          ra, -9(s6)
                  divw         zero, a4, zero
                  sllw         t4, ra, s2
                  sw           t5, 5(s6)
                  subw         t5, t4, t4
                  lw           zero, -7(s6)
                  lw           t4, 9(s6)
                  subw         zero, zero, s2
                  sraiw        s2, t5, 8
                  lb           s2, 5(s6)
                  sraw         t4, t5, t5
                  mulw         t5, zero, a4
                  lhu          ra, -13(s6)
                  mulw         t4, zero, t4
                  ld           ra, 13(s6)
                  sllw         a4, t5, t5
                  sraw         t4, t5, a4
                  lb           s2, -16(s6)
                  divw         a4, t5, t5
                  addiw        t5, t5, 1150
                  sraw         ra, zero, t4
                  lbu          ra, 12(s6)
                  lb           t4, -4(s6)
                  lbu          ra, -14(s6)
                  lb           s2, -2(s6)
                  sw           a4, 1(s6)
                  divuw        ra, a4, t4
                  sraiw        ra, ra, 4
                  divuw        ra, a4, zero
                  srliw        t5, ra, 16
                  remuw        t5, t5, t5
                  sllw         a4, ra, a4
                  sw           s2, -3(s6) #end riscv_hazard_instr_stream_5
                  divw         s6, a3, gp
                  addw         s2, s10, s4
                  sllw         s0, a3, a5
                  srliw        s7, t0, 2
                  remw         ra, t4, t3
                  divw         a2, s11, a2
                  divuw        s6, ra, s4
                  divuw        a1, a6, s8
                  srlw         t4, t4, gp
                  subw         sp, s1, t3
                  mulw         s7, zero, a2
                  addiw        s2, a3, -1560
                  slliw        a0, gp, 22
                  remuw        s4, gp, s8
                  srlw         zero, s1, t3
                  subw         a3, sp, s8
                  addw         zero, gp, s0
                  remuw        a3, a2, a0
                  subw         s6, gp, t5
                  remw         a0, a2, a5
                  srlw         s1, s1, s1
                  remuw        s1, s11, a3
                  remw         gp, s10, t6
                  slliw        t4, t1, 16
                  divw         t4, s7, sp
                  subw         sp, s9, t0
                  srlw         t2, a3, a6
                  addiw        a2, gp, -1926
                  sraw         s2, sp, s7
                  remw         a1, t3, s4
                  srlw         a6, a7, gp
                  slliw        t3, ra, 15
                  remuw        a3, s2, zero
                  sraiw        a7, s6, 29
                  subw         a5, t1, s8
                  mulw         s0, s8, a2
                  srliw        t0, t1, 3
                  subw         a6, t4, s3
                  mulw         sp, ra, tp
                  divw         a1, t6, t5
                  mulw         gp, a1, t1
                  srliw        s0, gp, 5
                  remuw        a3, a4, s7
                  mulw         a2, s2, t2
                  slliw        a3, gp, 27
                  remuw        a3, a3, zero
                  sraw         s0, t3, t6
                  divuw        t1, s7, a3
                  addw         t6, s1, s0
                  addw         a2, gp, s11
                  mulw         gp, t2, t6
                  srliw        s9, s8, 20
                  remuw        a3, s10, t2
                  divw         sp, t1, s7
                  sllw         s3, sp, a3
                  subw         t2, s1, a5
                  remw         a0, a4, s3
                  srlw         t6, s0, a7
                  addw         sp, t3, t2
                  remw         s1, a5, s0
                  slliw        a5, t0, 13
                  mulw         s0, s10, a0
                  sllw         t5, s1, tp
                  addw         a2, a1, t2
                  sraiw        s3, s7, 24
                  divw         s2, s4, a2
                  addw         t5, s3, t6
                  sraw         a7, s8, t3
                  slliw        s5, t0, 23
                  subw         s2, s8, s9
                  remuw        a7, a5, sp
                  slliw        s6, a7, 27
                  remuw        s9, t1, a4
                  sllw         t3, t1, a0
                  sraiw        t2, s4, 25
                  sraw         s3, s10, s3
                  slliw        s5, a5, 23
                  divuw        zero, s3, sp
                  srlw         a2, zero, t6
                  remw         s11, s10, t0
                  divw         a1, a5, t1
                  sraw         s7, t0, s6
                  subw         t0, a2, t6
                  srlw         s6, sp, a3
                  mulw         t3, s4, s10
                  srlw         a2, t3, sp
                  addiw        gp, s6, 1316
                  remw         t1, t1, s5
                  addiw        t3, s6, 79
                  sraiw        sp, s6, 12
                  addiw        a0, ra, 1395
                  srliw        a3, s11, 20
                  addiw        a6, s9, 29
                  slliw        s7, a1, 18
                  srliw        s6, s4, 24
                  slliw        t0, t3, 14
                  srliw        s11, s7, 5
                  sraiw        s2, s5, 4
                  subw         a5, a7, tp
                  srlw         s1, s2, t0
                  divuw        a3, s0, t5
                  mulw         s9, a0, a4
                  srliw        ra, s4, 9
                  sraiw        a5, t6, 21
                  addw         s1, s7, a4
                  sraw         a3, s4, a1
                  remuw        a3, a4, t6
                  sllw         a0, t6, s10
                  subw         s9, a0, s3
                  remuw        s11, s7, a0
                  addiw        s9, t3, 1342
                  srliw        t2, a0, 10
                  remw         zero, t6, zero
                  remw         s9, a5, t5
                  remw         s7, a2, tp
                  slliw        s0, t3, 4
                  remuw        s4, a3, a5
                  sraiw        s0, s8, 20
                  sllw         s7, t3, zero
                  subw         a1, s11, a7
                  divuw        s3, s3, t0
                  srliw        gp, t5, 29
                  srliw        t4, s8, 2
                  addw         t6, t4, a5
                  slliw        a0, s6, 2
                  remw         s0, tp, s7
                  sraiw        sp, t4, 16
                  subw         s3, s7, s11
                  divw         gp, a0, s4
                  addiw        t4, s7, -1496
                  slliw        sp, t0, 9
                  subw         s1, zero, s7
                  srlw         s7, a3, gp
                  sraw         ra, a6, s0
                  remuw        zero, t4, a3
                  srliw        s7, gp, 13
                  srliw        a1, gp, 13
                  subw         t2, a7, t4
                  divuw        a3, t2, a7
                  slliw        a5, a7, 29
                  divuw        s5, ra, s6
                  sraw         t4, tp, a7
                  remuw        a1, t5, t4
                  subw         s2, gp, a0
                  remuw        t0, zero, s5
                  addiw        t4, ra, -488
                  remw         zero, s11, a4
                  sraw         a3, tp, t5
                  addw         a0, sp, a0
                  srlw         s6, t5, s1
                  sllw         s7, t5, s1
                  mulw         s0, t0, ra
                  remw         s0, zero, s6
                  addiw        t1, t6, 96
                  srlw         gp, s3, ra
                  remw         a1, zero, t2
                  srliw        s11, a7, 5
                  divw         s1, tp, a0
                  divuw        s7, a3, ra
                  sraiw        s11, t6, 21
                  slliw        a2, t1, 5
                  addiw        t1, t1, -2031
                  sraw         s9, t2, s0
                  addw         a5, s4, s8
                  remuw        t1, s2, a7
                  sraw         s9, t4, s5
                  addw         s3, t1, s9
                  remuw        ra, t5, a2
                  divuw        gp, a2, t3
                  slliw        a1, t4, 25
                  mulw         s3, t5, a1
                  sraiw        t1, s9, 28
                  addiw        t3, a7, -1745
                  addw         s3, s11, s5
                  addiw        a3, s5, 304
                  sraw         a2, t1, a3
                  sraw         s11, s4, s6
                  srlw         t2, s9, a3
                  srliw        s1, a7, 27
                  remw         s0, zero, a2
                  addiw        ra, gp, 1643
                  sllw         a6, t0, s11
                  addiw        t0, ra, 500
                  sllw         t5, tp, zero
                  divuw        gp, s5, a3
                  srlw         t4, s10, s8
                  divuw        t1, s1, s6
                  divw         s9, a3, s2
                  sraiw        gp, zero, 14
                  divuw        a0, tp, a3
                  sllw         t1, tp, t1
                  slliw        s7, a2, 5
                  sllw         t3, s0, t5
                  divw         a6, s10, s8
                  divuw        s1, a4, s11
                  srlw         t4, t5, a3
                  addiw        s4, a3, 1490
                  remuw        s3, t1, s1
                  divuw        t1, s10, s9
                  divw         a7, s0, t4
                  remuw        t4, s8, t4
                  srlw         s7, s8, t4
                  divuw        s7, s8, gp
                  subw         a7, tp, s9
                  sraw         s11, s5, t2
                  subw         a2, a3, a7
                  remuw        a2, t0, a5
                  addiw        t6, a6, -1754
                  addw         a0, s1, gp
                  subw         a0, t6, s4
                  sllw         s1, ra, a6
                  divw         a1, s4, sp
                  srlw         s4, t0, sp
                  mulw         ra, a5, s5
                  slliw        t4, t2, 20
                  sraiw        t5, s11, 22
                  mulw         t1, s8, s8
                  addiw        s5, a1, -729
                  mulw         a2, ra, t4
                  remuw        a2, a3, t4
                  divuw        s5, t6, s7
                  sraw         s11, a7, s7
                  addiw        zero, a6, -1560
                  divuw        s3, t3, a2
                  mulw         s2, a7, t5
                  srlw         t6, t0, a4
                  subw         sp, sp, sp
                  addiw        t1, t0, -1831
                  srliw        s3, t4, 29
                  slliw        ra, a1, 14
                  addw         a6, s7, s6
                  divw         s4, t4, s11
                  addw         s11, s6, tp
                  slliw        t3, t2, 13
                  divw         s5, s7, s11
                  subw         a5, t5, t1
                  remw         s11, a3, s8
                  srliw        s5, a0, 28
                  remw         s1, gp, t3
                  divuw        s3, a4, t0
                  addw         ra, s7, t2
                  mulw         s5, s2, tp
                  addw         s0, s8, a7
                  subw         sp, ra, a2
                  sraw         s6, s4, s2
                  sraw         ra, s1, s2
                  srlw         s9, a5, zero
                  addw         t2, a0, s4
                  srliw        zero, tp, 28
                  remuw        t1, sp, s10
                  addiw        t4, s0, -1935
                  la           sp, region_1+1206 #start riscv_hazard_instr_stream_11
                  srlw         s1, a3, a7
                  sh           t5, -16(sp)
                  sb           s1, -1(sp)
                  sraiw        s0, a3, 7
                  lb           s1, -11(sp)
                  divuw        a7, s0, s0
                  divuw        t2, s0, a7
                  divuw        t2, a3, a7
                  lb           t5, 13(sp)
                  sb           a3, 1(sp)
                  sb           s1, 3(sp)
                  addiw        t2, t5, -1658
                  sllw         t2, a3, s1
                  sb           s0, -15(sp)
                  divuw        a3, t2, t5
                  lw           t5, -6(sp)
                  lb           a3, -11(sp)
                  divuw        a3, s1, t5
                  remw         a3, s0, t5
                  sw           t5, 14(sp)
                  lbu          t2, -3(sp)
                  divuw        s0, t2, a7
                  lb           s0, 11(sp)
                  sraw         a3, s0, a7
                  lb           s1, 0(sp)
                  sllw         a7, t2, a3
                  divw         s1, s1, s0
                  subw         t2, s0, s1
                  lhu          t5, 0(sp)
                  sb           a3, -7(sp)
                  mulw         a7, t2, t2
                  sraiw        s0, s0, 7
                  addiw        s1, s0, 1169
                  addiw        a3, s1, 1569
                  sh           a3, 12(sp)
                  addiw        s1, t5, 1508
                  lh           t5, 6(sp)
                  addw         s0, a3, a3
                  divw         a7, t2, s0
                  srlw         t2, t2, s0
                  sh           a7, 16(sp)
                  remw         s0, a3, s1
                  slliw        s1, t5, 11
                  sraw         a3, t5, t5
                  srliw        a3, t2, 11
                  sraiw        a3, a7, 14
                  lh           t5, -14(sp)
                  lb           a3, 3(sp) #end riscv_hazard_instr_stream_11
                  divuw        s11, s4, s4
                  srliw        t5, t5, 15
                  remw         s5, s3, s0
                  srlw         t0, a2, s1
                  srliw        zero, s11, 26
                  sraiw        a4, s0, 15
                  addiw        a7, s7, -142
                  subw         s0, t5, s0
                  divuw        s0, s10, a1
                  sllw         a3, s8, tp
                  mulw         a1, s2, a7
                  slliw        ra, s0, 8
                  remw         t1, gp, t5
                  divuw        t2, zero, a4
                  sraiw        s2, a6, 1
                  mulw         s0, tp, a7
                  addw         a6, s5, t6
                  mulw         gp, zero, s10
                  remw         s1, t3, s4
                  subw         s0, a2, s8
                  srliw        a1, a1, 4
                  sraiw        a3, a2, 5
                  remw         a7, t1, sp
                  sraw         s11, t4, s9
                  mulw         zero, s11, a3
                  addiw        s0, s8, -517
                  srliw        s6, t4, 23
                  sraw         t4, a4, t3
                  mulw         a1, a1, t5
                  divw         t5, s8, sp
                  remuw        t3, t0, a1
                  subw         s4, a2, ra
                  sllw         a5, a1, s5
                  divw         s11, a0, a2
                  addw         zero, s4, a4
                  sraw         a0, a0, s4
                  srliw        s5, t5, 31
                  remuw        a4, s10, s0
                  mulw         t5, zero, ra
                  divw         a6, a5, t3
                  divuw        s6, t5, a0
                  addiw        gp, s4, -1778
                  slliw        s2, t0, 0
                  srlw         a7, a3, t6
                  srlw         s6, s7, a7
                  sraiw        a0, zero, 9
                  srliw        s4, a1, 27
                  srliw        t1, a3, 15
                  addiw        s3, s2, 1108
                  mulw         t4, t5, s4
                  remw         a3, t2, a5
                  srliw        a1, ra, 20
                  divw         t0, s1, s7
                  slliw        s2, s11, 2
                  mulw         t3, a4, s4
                  slliw        s7, s1, 12
                  sraw         sp, s1, s6
                  srlw         a1, s1, a1
                  srliw        s7, s9, 23
                  divw         a5, s10, a3
                  srlw         s7, a4, s9
                  divw         s3, a2, s2
                  slliw        gp, s10, 14
                  slliw        t1, ra, 25
                  slliw        a1, s8, 19
                  addw         s5, s3, t0
                  sraw         s0, a7, a6
                  sllw         t3, s11, a5
                  sllw         t0, a0, zero
                  remw         a6, a2, s5
                  slliw        s9, t5, 10
                  divw         a6, s1, s2
                  sraw         s1, s5, t0
                  addw         s11, s3, gp
                  sraw         s7, s10, s3
                  divuw        sp, t6, gp
                  remw         t5, zero, a2
                  addw         a4, t0, t2
                  sraiw        s1, a5, 6
                  sraw         t5, a4, t2
                  subw         s9, s11, a1
                  mulw         s5, a7, ra
                  subw         s7, zero, s5
                  divuw        a3, a4, s11
                  addiw        gp, s9, -1649
                  srlw         s2, gp, zero
                  remw         t2, zero, s4
                  addw         gp, a1, t3
                  remuw        zero, gp, a2
                  divuw        t6, a0, s9
                  addiw        a2, s2, 1967
                  addw         s7, a0, tp
                  divw         a4, s9, s8
                  subw         s7, zero, t2
                  srliw        s6, s6, 22
                  remuw        s0, t2, s9
                  slliw        s5, s8, 13
                  slliw        t0, a7, 6
                  srliw        t4, s8, 11
                  mulw         t1, s6, a5
                  subw         a4, s7, s7
                  sraiw        sp, s0, 1
                  slliw        a5, s0, 19
                  divw         s5, t5, s5
                  srlw         s5, s10, a4
                  addiw        gp, t5, -424
                  sraiw        a4, s3, 20
                  srlw         s6, a1, s10
                  divuw        s6, a2, a0
                  divuw        ra, t1, a4
                  remuw        gp, s4, t5
                  mulw         t1, t4, a4
                  mulw         s2, t3, a5
                  slliw        s1, t2, 25
                  srlw         a0, t1, a0
                  remuw        a5, zero, s2
                  sraw         s3, s11, a3
                  addiw        s4, s2, 870
                  remw         s2, s5, s6
                  remuw        s6, s5, a3
                  sraw         sp, t3, a0
                  divuw        s6, tp, gp
                  addw         s5, a1, t1
                  divuw        a4, s8, s7
                  slliw        s9, s1, 1
                  srlw         a2, t3, s1
                  sraw         s6, ra, s0
                  sllw         s0, s4, tp
                  srlw         a2, sp, t4
                  sraw         s9, a5, s3
                  sraw         a7, t3, a4
                  srlw         a3, s0, t0
                  srlw         a6, s10, s9
                  sraiw        s6, a7, 4
                  subw         s11, a1, a2
                  sllw         s9, t5, s11
                  remw         t6, s5, a7
                  srlw         ra, t4, s3
                  divuw        s11, s9, s10
                  addiw        t3, a2, 551
                  sraw         s1, a5, a6
                  sraw         gp, s0, s2
                  sraiw        t0, a5, 24
                  srlw         s2, a5, s3
                  srliw        s5, s9, 13
                  subw         a2, t6, a4
                  divuw        t0, gp, t2
                  addiw        t3, a1, 725
                  subw         s5, s2, tp
                  addw         sp, a5, ra
                  slliw        t0, s3, 31
                  addiw        s7, t4, 1997
                  sraw         s0, s3, a3
                  sllw         s1, t5, ra
                  divuw        a2, t5, tp
                  remuw        t2, a7, t5
                  srliw        s9, s0, 31
                  addw         s1, a3, s9
                  srlw         a0, s5, s4
                  srliw        s0, a4, 20
sub_5_56:         jal          gp, 2f
0:                jal          ra, 22f
1:                jal          sp, 24f
2:                jal          ra, 3f
3:                jal          t0, 6f
4:                jal          ra, 21f
5:                jal          ra, 12f
6:                jal          t3, 20f
7:                jal          ra, 0b
8:                jal          ra, 15f
9:                jal          a4, 4b
10:               jal          ra, 5b
11:               jal          ra, 14f
12:               jal          ra, 1b
13:               jal          ra, 11b
14:               jal          ra, 18f
15:               jal          s5, 10b
16:               jal          ra, 23f
17:               jal          ra, 16b
18:               jal          ra, 7b
19:               jal          ra, 9b
20:               jal          t1, 17b
21:               jal          ra, 13b
22:               jal          ra, 8b
23:               jal          ra, 19b
24:               addw         s0, gp, s8
                  addiw        s0, a2, -1810
                  slliw        a3, s10, 6
                  srlw         s11, ra, s2
                  srlw         ra, s6, a1
                  srliw        t5, t6, 0
                  mulw         a3, s7, a2
                  sraw         s2, s2, s11
                  divw         a7, s0, a0
                  remuw        t1, gp, t3
                  srlw         s1, s3, a4
                  divw         t2, s11, t0
                  slliw        a4, a3, 2
                  divw         a5, t5, gp
                  srlw         a6, s6, gp
                  subw         a6, s4, s8
                  mulw         a4, s1, s8
                  mulw         sp, t4, s7
                  subw         t6, a6, zero
                  addw         s3, s8, s0
                  sllw         t3, s0, s10
                  divuw        t0, s4, s7
                  sraw         s3, a0, s5
                  divw         a3, t6, s6
                  divw         s5, a4, a0
                  sllw         a4, gp, t6
                  addw         t0, s10, t1
                  subw         s9, s6, s2
                  sraw         a4, s7, s10
                  srliw        ra, s0, 12
                  subw         s6, gp, a4
                  slliw        a6, t4, 2
                  addiw        a7, a0, 1572
                  remuw        t4, t5, s1
                  remw         s3, a1, t1
                  srliw        s0, a0, 15
                  sraw         t1, s10, sp
                  remuw        a6, a4, s11
                  srliw        s2, s11, 5
                  sraw         t3, zero, s2
                  slliw        s4, s11, 17
                  remuw        a6, s3, t2
                  srliw        s6, a6, 31
                  slliw        gp, a4, 25
                  sraw         s4, a5, a3
                  sraiw        s1, s3, 11
                  remuw        s2, s5, s4
                  sraw         ra, t4, zero
                  srlw         t4, a3, a0
                  srliw        s5, s10, 0
                  sraw         t5, s3, s3
                  srlw         s0, a6, s3
                  sllw         gp, zero, gp
                  subw         s1, t1, t0
                  subw         s1, t2, s5
                  sraw         a1, t4, t5
                  slliw        s1, s10, 22
                  divw         t6, a3, s11
                  sraw         s0, s11, t3
                  slliw        a4, t2, 12
                  addiw        t4, a1, 741
                  subw         t2, a0, t5
                  addiw        s0, ra, 1208
                  divw         t5, zero, t3
                  divuw        a1, a5, s2
                  mulw         t2, a0, ra
                  sraiw        s2, tp, 26
                  sraw         s9, a2, s1
                  sllw         s11, a2, a6
                  sraw         a4, a5, a6
                  divw         t6, a6, t4
                  sllw         t2, s0, sp
                  subw         a4, t3, a3
                  subw         a1, s6, a4
                  srliw        s11, a3, 7
                  remw         s7, a0, a1
                  remuw        t5, s11, s7
                  remw         s3, s9, s3
                  remw         a7, t6, zero
                  addw         t5, s0, t1
                  mulw         s7, a2, a3
                  srliw        a5, s2, 1
                  remw         t3, gp, a6
                  addw         a4, s8, gp
                  divuw        s9, a2, s2
                  sraiw        t0, a6, 21
                  addiw        t5, s4, 1702
                  mulw         t4, zero, s1
                  mulw         a1, t0, s4
                  remw         t4, t1, a0
                  srliw        t3, a0, 0
                  slliw        a4, t1, 12
                  srliw        t3, gp, 9
                  srlw         t2, t3, zero
                  la           a1, region_0+1215 #start load_store_instr_stream_0
                  sb           t1, 14(a1)
                  la           s0, region_1+736 #start load_store_instr_stream_1
                  lhu          s5, -38(s0)
                  lbu          gp, -11(a1)
                  sb           a0, 55(s0)
                  lb           t6, 43(s0)
                  lb           s9, -11(s0)
                  ld           t2, 1(a1)
                  lb           a6, 11(s0)
                  lb           s11, 12(a1)
                  lhu          s9, -14(s0)
                  lbu          sp, 1(a1)
                  lbu          s2, -28(s0)
                  sb           t0, 55(s0)
                  lb           t3, 27(s0) #end load_store_instr_stream_1
                  lb           a6, -6(a1) #end load_store_instr_stream_0
                  divw         s4, s11, s2
                  addiw        t5, a6, -825
                  addw         ra, s5, s7
                  srliw        ra, a1, 0
                  subw         s9, gp, s7
                  remw         t4, s4, t6
                  mulw         t4, s5, a3
                  subw         a7, s7, s4
                  addw         gp, a0, s11
                  subw         sp, sp, s10
                  remw         t0, t2, a4
                  addiw        a2, a1, -971
                  srliw        zero, a1, 4
                  sraw         a2, t2, a0
                  sraiw        a1, a0, 30
                  divw         t2, a4, t0
                  remuw        s2, s8, s10
                  mulw         s3, s2, ra
                  remw         t4, a7, a7
                  srliw        s9, s9, 19
                  mulw         s7, s5, t5
                  sraw         t2, s7, s0
                  remuw        t4, a4, s1
                  mulw         s2, t6, gp
                  remuw        sp, a2, a7
                  divw         a2, s9, sp
                  sraw         ra, s0, tp
                  mulw         sp, s5, s4
                  srlw         a6, s7, a2
                  slliw        s11, zero, 7
                  sraw         t4, t4, a2
                  sraw         t0, a2, s10
                  srlw         t6, t6, s8
                  sraw         a6, a4, s7
                  slliw        s11, t5, 1
                  subw         s7, a1, tp
                  slliw        t3, sp, 31
                  srliw        a0, t5, 20
                  mulw         t0, s6, s7
                  remuw        t5, t0, a1
                  divuw        t5, s9, t0
                  sraw         s6, t2, gp
                  remuw        a7, s9, ra
                  sllw         a6, ra, s7
                  subw         ra, gp, s2
                  subw         s5, t2, s9
                  sraiw        s7, s7, 26
                  divuw        zero, a4, s1
                  sraiw        s9, t2, 26
                  sraiw        t5, t3, 12
                  addiw        s5, s10, -1059
                  addw         zero, s0, a6
                  sllw         sp, a5, s6
                  addw         a3, s3, zero
                  mulw         s7, t0, t3
                  remuw        s9, a4, a5
                  subw         s0, t6, s0
                  divuw        s9, gp, t0
                  sraiw        gp, a5, 12
                  sraiw        ra, a4, 17
                  srliw        t5, t0, 30
                  sllw         t2, a1, a6
                  divw         t5, s2, s3
                  srliw        a5, a2, 1
                  remw         s11, s6, a2
                  sraw         t0, gp, a7
                  mulw         t4, s4, s10
                  srliw        a4, t0, 2
                  srlw         a0, s3, a5
                  sraiw        s6, t6, 5
                  remw         a0, a1, a3
                  remuw        s9, ra, a0
                  slliw        t0, a3, 14
                  srlw         a4, t0, s8
                  remuw        a5, s5, s10
                  divw         t2, a3, a6
                  addw         a5, s11, s10
                  addiw        t2, tp, -395
                  slliw        t2, a4, 14
                  sllw         ra, sp, t0
                  addw         s3, a6, t5
                  divw         s7, gp, s3
                  srlw         t1, t2, tp
                  sllw         ra, s1, s1
                  srliw        a0, t3, 14
                  sraiw        a6, tp, 20
                  subw         zero, ra, t3
                  srlw         a4, t4, a1
                  mulw         t1, t0, s11
                  divw         s9, s6, t0
                  sllw         a4, s2, s4
                  sraiw        s6, t1, 8
                  sllw         s0, a1, s9
                  sllw         a7, ra, t2
                  sraiw        t5, s4, 23
                  subw         t6, s0, t2
                  srlw         s1, a3, s0
                  mulw         a2, t6, s0
                  remuw        a2, s8, tp
                  remuw        t6, a3, zero
                  sraw         gp, t5, t1
                  addiw        s5, s7, -687
                  sraw         t0, gp, a3
                  addw         a6, t2, s9
                  subw         a6, s7, s3
                  addiw        a0, s8, 1900
                  addiw        s1, a1, -1111
                  srlw         s2, a2, t3
                  addw         t1, t3, t6
                  srlw         t1, t5, s11
                  divw         t2, t2, t5
                  addiw        s3, a2, -1263
                  divw         zero, s3, s9
                  sraiw        a0, a4, 18
                  sllw         a6, s2, s1
                  subw         t4, s3, a5
                  remuw        s0, s0, s6
                  remw         a5, s6, a3
                  sraiw        s5, t6, 25
                  sllw         s3, s7, tp
                  remw         s0, s10, s9
                  sraw         s9, a1, s4
                  mulw         t6, a0, a5
                  divuw        sp, a5, t6
                  sllw         t1, s4, a6
                  divw         a6, s11, t0
                  sraiw        a3, a0, 23
                  sraiw        s3, s0, 22
                  addw         s4, a5, t0
                  divw         a3, s1, a3
                  srlw         a3, s1, s11
                  remw         t1, s4, ra
                  srlw         a2, t5, s1
                  sraw         s6, a2, a0
                  sraw         s5, t4, s0
                  sllw         s4, a4, a7
                  srliw        a5, s0, 28
                  remw         a2, s11, s2
                  subw         gp, a3, a7
                  remw         t0, a5, s8
                  divuw        s7, s6, s9
                  sraw         t4, a6, ra
                  srliw        s7, s6, 2
                  sraw         t2, s0, s3
                  divw         s2, a7, ra
                  sllw         s0, tp, s4
                  sllw         s3, tp, s4
                  subw         a4, s6, a1
                  sllw         a2, s4, s10
                  sllw         a6, ra, s10
                  addw         s3, t4, a3
                  remuw        a1, a7, a7
                  srlw         t1, s7, s1
                  srlw         zero, s1, a0
                  divw         s4, t0, s9
                  sraw         t6, s10, a3
                  slliw        s11, zero, 22
                  divuw        s11, s8, a4
                  slliw        s0, s4, 4
                  remuw        t2, gp, s2
                  subw         s6, t4, a3
                  addw         s3, a7, t3
                  mulw         t1, a0, s3
                  remw         t1, a3, a1
                  addiw        t3, s1, 963
                  divuw        t5, t0, s1
                  remw         a4, s9, s1
                  divw         t2, a4, s1
                  slliw        t5, s2, 10
                  slliw        t1, s11, 27
                  srliw        a1, s3, 2
                  divw         t1, a1, t4
                  addiw        a6, t6, 815
                  srliw        a4, s6, 24
                  srlw         a0, t3, t5
                  addw         sp, a5, a5
                  slliw        a6, s5, 21
                  srliw        s11, a7, 16
                  sraw         s3, s6, s6
                  divuw        a6, s11, s2
                  remw         a2, t5, zero
                  mulw         a3, a1, s8
                  srliw        sp, a5, 5
                  sraiw        t4, tp, 29
                  subw         a1, a2, s5
                  sllw         s3, a3, t0
                  srlw         sp, a4, a1
                  divw         t0, s11, s9
                  srliw        s2, a6, 1
                  addiw        zero, s2, -987
                  addw         s2, s5, t3
                  divw         s0, s5, t3
                  divuw        s9, tp, s9
                  addw         a6, tp, s9
                  sraw         s11, zero, s5
                  sraiw        a7, t6, 24
                  remw         a7, t3, a1
                  mulw         t0, s6, a3
                  srliw        a1, s6, 25
                  mulw         s3, zero, t0
                  slliw        a2, s7, 23
                  remuw        s4, zero, sp
                  sllw         a0, a5, s0
                  divuw        s6, ra, a6
                  srlw         s2, a7, s2
                  divw         s7, t5, a0
                  addw         s7, zero, s1
                  sraw         a3, a2, t3
                  subw         sp, a4, s11
                  remuw        s4, a1, a2
                  subw         ra, t6, s10
                  addiw        t4, a6, -1515
                  srliw        t2, a3, 19
                  remuw        s2, a0, t4
                  addiw        t4, sp, -1943
                  remuw        t1, s3, tp
                  slliw        s1, t6, 27
                  sllw         a5, s8, t6
                  sraiw        t5, s9, 12
                  divuw        s5, zero, t5
                  remw         ra, s11, tp
                  subw         s11, s4, a0
                  slliw        s4, sp, 21
                  srlw         s0, s10, sp
                  addiw        gp, s1, 798
                  srlw         t1, a4, s8
                  subw         s9, t6, a7
                  addiw        a4, a5, -379
                  addiw        t6, tp, 800
                  srliw        a6, s2, 14
                  addiw        s11, tp, -2042
                  sllw         t0, s6, t4
                  mulw         sp, t4, t0
                  remuw        s6, s10, t1
                  addiw        t5, s1, -1585
                  addw         t4, s1, a5
                  remw         s11, gp, s0
                  remw         ra, a5, ra
                  mulw         gp, t6, s8
                  srlw         s9, s1, s7
                  remuw        a7, ra, s9
                  sraiw        s3, a2, 29
                  divw         a4, t4, sp
                  sraiw        sp, s7, 20
                  sraw         a3, a3, gp
                  divw         zero, t1, s10
                  la           t1, region_0+848 #start load_store_instr_stream_0
                  lbu          t5, -17(t1)
                  la           s4, region_1+547 #start load_store_instr_stream_1
                  lb           a6, 38(s4)
                  sb           gp, -50(t1)
                  sb           s8, 60(s4)
                  sh           ra, -26(t1)
                  sb           t0, 24(s4)
                  sb           gp, -42(t1)
                  lbu          zero, 17(t1)
                  lhu          t2, 59(s4)
                  lhu          a7, 58(t1)
                  lwu          s6, 45(s4)
                  lh           t0, 63(s4)
                  sb           a3, -29(t1)
                  lb           zero, -32(s4)
                  lh           a2, 52(t1)
                  lb           t0, -6(s4) #end load_store_instr_stream_1
                  lbu          a2, 18(t1) #end load_store_instr_stream_0
                  mulw         a4, s9, a6
                  addiw        s2, zero, 1888
                  addw         t4, t0, ra
                  slliw        s11, sp, 27
                  sraw         a0, s0, s3
                  addiw        a0, a6, 1916
                  remw         s0, s5, s2
                  subw         t2, s9, a5
                  subw         a3, t2, t6
                  addw         a4, a3, s8
                  slliw        s0, a6, 3
                  srliw        s7, a6, 19
                  remw         a6, s1, a6
                  srliw        ra, s4, 22
                  addw         s4, s11, t2
                  addiw        a4, gp, -1340
                  sraw         a3, zero, s9
                  addiw        a7, a7, -1418
                  divw         s3, gp, a6
                  srliw        s4, t5, 7
                  subw         a1, a2, s10
                  sraiw        a5, s3, 25
                  sraw         t4, s3, a4
                  addw         a6, sp, a4
                  sllw         a1, a0, a6
                  mulw         a7, s9, s11
                  divw         t0, t3, s6
                  remuw        s7, t1, s8
                  divuw        s11, s2, ra
                  addiw        a6, s5, 270
                  addiw        a2, s7, 1917
                  subw         a3, a7, a4
                  divw         sp, s0, s1
                  sraiw        a2, zero, 17
                  addiw        s3, a6, -489
                  subw         ra, s4, s10
                  addw         s5, t4, s10
                  sllw         s7, zero, t0
                  srliw        gp, s6, 10
                  addw         s3, s8, ra
                  sllw         s0, s7, s6
                  remw         zero, s4, s2
                  sraiw        a1, s4, 15
                  sllw         s11, ra, a1
                  sllw         a1, s8, gp
                  divw         a7, a5, s6
                  remuw        a3, s1, ra
                  mulw         t5, t6, a4
                  srlw         t4, a5, t5
                  addiw        t2, sp, 1031
                  subw         t6, s2, s1
                  remuw        a6, s9, s4
                  addiw        s9, s5, -180
                  srliw        s9, t2, 7
                  divuw        a1, s0, a6
                  srliw        a6, sp, 31
                  sllw         t4, t2, s9
                  sraw         ra, s5, ra
                  mulw         t0, s3, s4
                  addiw        a5, a0, 1435
                  slliw        a4, t4, 8
                  mulw         t2, t5, s6
                  srlw         s6, s9, s9
                  remw         t5, zero, gp
                  addw         t3, a0, s1
                  remuw        t5, zero, s5
                  mulw         a5, s11, s6
                  srliw        a7, a2, 25
                  remuw        s9, t1, s5
                  srliw        gp, t3, 8
                  srliw        t5, tp, 12
                  sraw         t3, t0, a6
                  subw         ra, a1, s4
                  subw         sp, zero, s3
                  srlw         sp, s3, zero
                  mulw         t1, s11, t4
                  remuw        zero, s10, s1
                  sllw         s6, gp, t3
                  srlw         a6, t3, zero
                  srliw        s3, s3, 2
                  remuw        t1, a3, t4
                  sraw         a7, s10, s7
                  slliw        a0, s8, 16
                  divuw        a3, ra, s11
                  divuw        t0, a2, tp
                  divw         a7, zero, s0
                  divuw        t3, t1, a0
                  addw         a4, sp, a4
                  sllw         zero, s11, s7
                  addiw        t0, a2, 1384
                  mulw         gp, t6, a1
                  remw         t5, s10, s7
                  divuw        t0, a6, a0
                  sraw         s9, a1, t5
                  srliw        a4, s10, 23
                  sraiw        t4, a4, 24
                  srliw        a5, s6, 10
                  sraiw        t1, ra, 4
                  remuw        s3, s11, s8
                  sraiw        s4, s8, 6
                  remuw        s4, s6, s3
                  divuw        a5, a7, t6
                  sraw         a2, gp, tp
                  divw         sp, a7, t3
                  sraiw        zero, a4, 10
                  sllw         s7, t2, a4
                  srlw         t2, s11, a0
                  subw         a5, s7, s10
                  sraw         t1, s6, a6
                  mulw         s11, zero, gp
                  divw         t4, a4, s6
                  addw         a7, t4, zero
                  remw         t5, t1, a1
                  srliw        s4, t0, 31
                  remw         s0, tp, sp
                  divw         s3, a6, t6
                  mulw         s11, gp, s0
                  srliw        s3, zero, 28
                  sraiw        a1, ra, 1
                  divw         a7, t3, a6
                  sraiw        t3, s5, 28
                  remw         a7, t1, tp
                  subw         s9, t4, s11
                  divuw        a0, t5, a5
                  divuw        s3, s7, s9
                  addiw        s3, t0, 1108
                  sraw         t5, tp, a1
                  sraw         ra, s5, t6
                  mulw         a3, a1, t2
                  slliw        a6, s0, 6
                  sraiw        zero, t6, 27
                  remuw        s6, a6, t0
                  srlw         sp, tp, sp
                  divuw        s0, s7, zero
                  mulw         a0, s11, sp
                  divuw        gp, s7, t1
                  sraiw        a1, t3, 1
                  slliw        s4, s7, 13
                  slliw        sp, a2, 12
                  sllw         s0, s2, s9
                  subw         s5, s0, t4
                  slliw        ra, s11, 14
                  slliw        t6, tp, 27
                  divw         sp, s0, t4
                  srlw         a5, s7, s9
                  addw         s6, t1, a2
                  srliw        zero, gp, 14
                  srliw        a5, a0, 27
                  sraiw        s0, s10, 7
                  subw         s0, t2, s2
                  mulw         zero, a5, s2
                  subw         a3, s9, t4
                  la           sp, region_1+1540 #start riscv_load_store_rand_instr_stream_13
                  lbu          a4, -1464(sp)
                  lbu          a7, -1199(sp)
                  lb           a0, -899(sp)
                  sb           t3, -1317(sp)
                  lbu          a0, 405(sp)
                  lh           t4, -98(sp)
                  subw         s11, gp, s8
                  sw           a2, -140(sp)
                  sb           a0, -509(sp)
                  sb           t5, -590(sp)
                  remuw        a7, s9, a6
                  lbu          t1, -192(sp)
                  sb           t6, -609(sp)
                  divuw        a1, s2, a5
                  sh           t3, 198(sp)
                  lb           t2, -708(sp)
                  ld           t4, -1236(sp)
                  addw         t4, a5, sp
                  lbu          t3, 392(sp)
                  divuw        a3, s5, s5
                  slliw        zero, sp, 23
                  divuw        a7, s9, t4
                  slliw        a4, a5, 15
                  lbu          s9, -1227(sp)
                  sraiw        t4, a2, 23
                  lh           a7, -618(sp)
                  sb           s10, -268(sp)
                  lbu          s5, -976(sp)
                  addiw        s4, a0, 1638
                  lh           a3, -1230(sp)
                  addw         t2, s4, s11
                  lh           s3, -1410(sp)
                  lh           a4, -10(sp)
                  ld           a2, -324(sp)
                  sh           a7, -920(sp)
                  lb           s2, -11(sp)
                  lbu          s3, 133(sp)
                  srliw        a5, t3, 24
                  slliw        a3, sp, 4
                  lb           a5, 418(sp)
                  lbu          t1, -559(sp)
                  subw         s2, a7, s8
                  lh           t0, -632(sp) #end riscv_load_store_rand_instr_stream_13
                  sraiw        s0, s8, 1
                  slliw        s2, a7, 17
                  addw         a1, a4, s11
                  sraw         s0, s7, ra
                  subw         s6, s8, s6
                  addiw        t0, s4, -499
                  sllw         s6, sp, gp
                  remw         s7, s11, a7
                  slliw        s6, t4, 3
                  sraiw        t1, t0, 24
                  mulw         a0, a3, sp
                  remw         s7, s10, t5
                  divuw        s1, s0, s11
                  addiw        s5, sp, 472
                  slliw        t1, t0, 3
                  remuw        t0, a6, s1
                  sraiw        sp, t2, 27
                  subw         a5, t2, t1
                  remw         a2, t3, s9
                  remuw        sp, s7, s11
                  remuw        s4, s9, s6
                  sraw         s2, s8, s8
                  mulw         s4, t5, a2
                  addiw        gp, gp, -1997
                  remw         a1, t5, s3
                  sraw         s5, s10, a0
                  remuw        s3, a6, t4
                  sraw         t0, s3, a3
                  subw         ra, a6, t2
                  remuw        t6, t4, t3
                  addiw        t1, a4, 1675
                  srliw        t2, ra, 6
                  divw         s0, zero, a7
                  srliw        a6, a3, 4
                  mulw         s0, tp, a1
                  slliw        sp, t5, 6
                  sraw         ra, ra, a5
                  mulw         t4, s5, a7
                  subw         gp, ra, t0
                  addiw        t5, s11, 1195
                  sraiw        a1, tp, 19
                  divw         zero, tp, t6
                  addiw        a5, a0, -1761
                  sraiw        gp, a7, 13
                  subw         s9, t0, t4
                  remuw        t3, t6, s5
                  slliw        zero, zero, 29
                  remw         sp, a0, s7
                  sllw         s3, s10, a1
                  sraiw        a1, t1, 3
                  divuw        s6, s4, t3
                  remw         t1, s7, s10
                  divw         s11, s8, a2
                  remw         s3, s9, t3
                  subw         s1, ra, a3
                  divuw        a1, s2, s11
                  remuw        t4, s9, s5
                  remw         s11, s1, t5
                  sraw         s4, s6, t3
                  remuw        s3, s10, t3
                  divuw        s3, a5, s0
                  srliw        s2, a2, 3
                  addw         t3, t2, t1
                  subw         t3, s8, a5
                  srlw         a1, a4, t3
                  sllw         sp, t0, s3
                  divw         t4, t1, s11
                  mulw         s0, s6, s3
                  divw         a0, s11, s11
                  remuw        s9, sp, t5
                  subw         t2, s10, tp
                  addw         t0, t2, s0
                  addw         ra, t5, t2
                  subw         s2, sp, sp
                  sllw         a3, t6, t1
                  srlw         a0, a2, a6
                  sraw         s1, a0, a4
                  remuw        s0, a7, gp
                  sllw         s7, s8, s9
                  subw         a3, tp, s11
                  sllw         s0, s7, sp
                  srlw         s11, a2, ra
                  srlw         a7, t0, a6
                  sraw         a1, s5, s7
                  divw         a3, tp, s10
                  subw         s11, a5, s6
                  divw         s11, s4, s4
                  srliw        s6, t2, 11
                  sraiw        a1, ra, 23
                  srliw        s1, s11, 6
                  divw         t3, gp, s1
                  remuw        s1, a0, a4
                  sllw         s5, zero, a4
                  srliw        s4, s9, 22
                  remuw        s6, ra, s5
                  remw         a0, s2, a1
                  sllw         a0, t5, s8
                  addiw        a2, s8, -1036
                  divuw        a0, a0, a3
                  addw         s2, s9, a4
                  srliw        s9, a5, 4
                  sllw         t5, t0, t5
                  remw         a5, t1, s11
                  remw         sp, t0, a5
                  srlw         s1, s5, gp
                  srlw         t6, t3, a0
                  sraiw        a7, a3, 8
                  remw         s6, s6, t2
                  addiw        a5, s2, 1351
                  divw         t4, s3, ra
                  remw         s4, s10, a5
                  remuw        s5, s6, a5
                  slliw        a1, a3, 21
                  sllw         a2, tp, a2
                  remw         t6, t2, a5
                  remw         s6, t6, s3
                  remuw        t0, a6, s2
                  divuw        t3, a5, tp
                  slliw        a4, t6, 27
                  sllw         t6, s2, s7
                  mulw         t1, t6, t3
                  srliw        zero, a1, 14
                  sllw         t3, s7, a7
                  srliw        a6, a1, 25
                  sllw         zero, a1, gp
                  sraw         a4, t0, a2
                  sraiw        s9, s0, 7
                  sllw         a7, s9, ra
                  sllw         zero, t2, s2
                  srlw         s3, s1, sp
                  sraw         a6, a0, s4
                  sraiw        a0, tp, 19
                  divuw        a6, t1, a2
                  sllw         a5, s1, t3
                  remw         t6, a0, a1
                  remw         gp, t3, t1
                  slliw        s7, a2, 22
                  sllw         s2, s8, s0
                  remuw        s4, t0, gp
                  slliw        t6, s5, 13
                  remw         a6, s3, s0
                  sraiw        t4, ra, 25
                  remuw        s2, a1, s2
                  sraiw        s5, zero, 1
                  srliw        s0, ra, 21
                  remuw        a5, a0, t6
                  remw         s1, t0, s9
                  slliw        zero, tp, 8
                  addw         t2, s6, s6
                  divuw        t4, s3, s3
                  slliw        sp, t5, 3
                  srlw         gp, a3, t4
                  sraiw        t4, a1, 9
                  sraiw        s6, a3, 12
                  addw         s6, t5, s1
                  remuw        t1, a7, a3
                  sllw         a6, s11, t4
                  remuw        s9, a0, a6
                  srlw         s4, s5, s1
                  sraw         s6, a5, t2
                  subw         t0, a2, t6
                  addw         s2, s8, a4
                  sraiw        t4, s3, 24
                  subw         sp, s8, t5
                  sraw         s4, t0, a7
                  srliw        a1, a0, 22
                  srlw         s3, t2, s4
                  sllw         t6, s0, a0
                  remuw        sp, t5, a0
                  subw         t6, s5, t6
                  addiw        s11, s9, -1062
                  addw         t2, t3, gp
                  divuw        s5, zero, t0
                  srliw        t6, a7, 28
                  subw         s11, s6, t5
                  sllw         s9, s5, t3
                  sraiw        gp, t5, 9
                  addiw        s3, t6, 186
                  mulw         s0, s5, a5
                  mulw         t2, t0, t4
                  sraw         t2, zero, gp
                  addw         s2, a0, t4
                  sraiw        zero, t2, 27
                  divw         s5, s3, tp
                  remw         t6, a7, gp
                  divuw        s6, a0, s9
                  srlw         s2, a0, a2
                  subw         zero, t1, t4
                  subw         a5, t1, a4
                  srliw        s0, t2, 14
                  addiw        s1, s2, 681
                  divw         sp, zero, t2
                  slliw        t2, t3, 21
                  srlw         s1, t2, t3
                  srlw         t1, ra, zero
                  slliw        s0, s10, 14
                  addiw        s1, ra, 1838
                  divw         a1, t2, a4
                  sraiw        a6, a2, 21
                  addiw        a2, s3, 1055
                  srlw         a5, a2, s4
                  divuw        a0, s2, s6
                  sllw         s7, a1, a5
                  subw         s4, t1, a4
                  divw         a5, s4, ra
                  sraiw        s4, s9, 8
                  addiw        a5, t3, -89
                  addw         zero, a6, tp
                  divw         ra, s0, gp
                  divuw        t5, a3, zero
                  addw         a4, s6, zero
                  sllw         t0, s7, a5
                  srlw         t1, s10, s8
                  srliw        zero, zero, 28
                  remw         t5, gp, s9
                  addw         a2, zero, ra
                  srlw         a2, t2, zero
                  divw         t5, s9, t0
                  divw         a2, t1, zero
                  slliw        t6, s9, 26
                  srliw        s4, tp, 20
                  srliw        s4, t3, 28
                  subw         s0, a7, t2
                  srliw        t2, a2, 15
                  subw         s3, a3, t4
                  srliw        s2, ra, 22
                  sraiw        a0, s3, 3
                  divuw        sp, t5, tp
                  srliw        s4, s10, 25
                  srliw        s9, a5, 15
                  remw         a4, a3, t4
                  divw         a3, a6, t2
                  divuw        sp, t0, t6
                  srlw         ra, t6, a3
                  sraw         ra, a6, s1
                  sraw         s5, zero, a0
                  srliw        s0, s11, 27
                  srlw         a6, t6, tp
                  slliw        t5, t4, 9
                  subw         t1, a1, s3
                  srlw         s0, s4, s6
                  srlw         a0, s2, s8
                  divuw        t1, t5, sp
                  remw         s0, a2, s7
                  addw         t2, a4, s9
                  divuw        s1, t6, s0
                  remw         a0, sp, t3
                  srlw         zero, s3, s1
                  sraiw        s9, s2, 12
                  sraw         s2, t3, a2
                  divw         s6, a2, t5
                  subw         s4, s6, a2
                  sllw         a6, t4, t6
                  remuw        s11, a0, t4
                  srliw        a7, a0, 16
                  srlw         a7, t1, a0
                  sraw         a7, a2, s10
                  srliw        s9, t6, 31
                  divw         s7, s11, s8
                  divuw        a0, ra, s11
                  divuw        t2, s10, s1
                  subw         a5, zero, a3
                  srlw         t4, zero, s5
                  subw         s3, a4, sp
                  sraw         t1, t1, a1
                  subw         a5, s2, a0
                  srliw        a2, ra, 12
                  addiw        s1, zero, 356
                  sraw         s1, s0, s5
                  divuw        s11, ra, a6
                  addiw        s2, s10, 457
                  remuw        a3, s1, zero
                  mulw         a3, a5, a1
                  remw         t1, t5, s6
                  divw         s5, a3, a5
                  remuw        s2, a1, a0
                  remuw        s0, s2, s0
                  srlw         t1, zero, a2
                  sllw         s3, a1, t2
                  remw         a5, s8, a6
                  subw         a6, t2, a2
                  divuw        t4, a5, t2
                  divuw        ra, ra, ra
                  srlw         a2, a2, t5
                  divuw        s11, s4, a7
                  divw         a6, a3, t3
                  remuw        zero, s6, t2
                  mulw         t0, s0, ra
                  addw         t4, t4, s6
                  srlw         ra, sp, s1
                  sllw         a0, gp, s0
                  addw         a4, a0, s5
                  la           a7, region_1+1599 #start riscv_load_store_hazard_instr_stream_10
                  lb           s11, -1028(a7)
                  lb           s9, -612(a7)
                  slliw        ra, s4, 25
                  sb           tp, -612(a7)
                  sb           t5, -612(a7)
                  addiw        s2, ra, 665
                  divuw        a0, s1, gp
                  lb           t6, -88(a7)
                  sb           s3, -88(a7)
                  remw         a4, s3, a1
                  sh           s7, -659(a7)
                  addw         t6, s4, s9
                  sb           s7, -1514(a7)
                  lb           sp, -1592(a7)
                  lh           s3, 315(a7)
                  lhu          t4, 315(a7)
                  sb           t2, -790(a7) #end riscv_load_store_hazard_instr_stream_10
                  mulw         t1, a2, t4
                  addw         t6, ra, s9
                  srliw        s0, a7, 0
                  divuw        gp, s11, t4
                  mulw         ra, s4, ra
                  subw         t0, sp, t1
                  divuw        t0, s2, s10
                  subw         s4, t1, s9
                  srliw        a6, t3, 11
                  slliw        t3, gp, 7
                  divw         s4, zero, sp
                  sraw         a7, sp, a5
                  sraw         a5, t3, s9
                  sllw         a4, s11, gp
                  srlw         t6, a4, ra
                  addiw        s1, ra, 2030
                  sraw         s11, s6, s9
                  sraw         s4, s9, t2
                  sraiw        t2, s8, 23
                  addw         s1, a6, a1
                  sraw         s0, a0, a5
                  addw         s3, a1, s3
                  sllw         zero, s10, tp
                  addiw        a4, t5, -1543
                  addiw        s2, s8, 1674
                  srliw        a1, a5, 20
                  mulw         s7, a6, s1
                  divw         ra, s10, s10
                  mulw         a7, s4, tp
                  sraw         s2, s3, s5
                  divuw        a2, s6, gp
                  sraiw        s7, s5, 20
                  remw         s0, t2, t2
                  remuw        zero, zero, a1
                  remuw        s0, zero, t1
                  sraw         a3, a2, gp
                  subw         a3, s9, s11
                  slliw        a4, gp, 17
                  subw         s6, t0, ra
                  divuw        t1, s5, s3
                  remw         sp, t6, a6
                  sllw         a3, tp, s2
                  addiw        a1, s8, -633
                  mulw         t4, t4, a3
                  subw         t4, t4, a7
                  divuw        a1, s2, s0
                  addiw        s7, a7, -1499
                  remw         s6, t5, a4
                  srliw        ra, a0, 30
                  srlw         s11, sp, s2
                  remuw        a2, t0, s1
                  sraw         s9, a5, t0
                  divuw        t0, ra, t0
                  subw         zero, s10, s10
                  mulw         t5, a1, s7
                  addw         t5, s1, s6
                  divw         t3, s0, t0
                  sraw         a1, sp, a6
                  remuw        t0, a1, s5
                  divuw        s9, t5, tp
                  addiw        a3, s4, 917
                  srlw         ra, t2, t2
                  subw         t0, gp, gp
                  divuw        sp, s2, zero
                  sraiw        s6, s8, 12
                  sraiw        t2, t4, 31
                  divw         s0, t0, s5
                  sraiw        a2, gp, 10
                  slliw        a1, t0, 18
                  mulw         zero, s10, a3
                  sraw         t2, s0, ra
                  slliw        s7, s11, 25
                  sllw         s6, a5, a7
                  subw         ra, a6, s2
                  subw         t5, a0, a4
                  divw         s0, s5, s8
                  srliw        t6, t2, 13
                  srlw         t0, t0, a6
                  divuw        s1, s5, ra
                  subw         s5, tp, s2
                  divw         s3, a2, ra
                  remw         t2, s4, s10
                  sraw         s5, s5, a0
                  srlw         a4, s4, tp
                  srlw         a6, t5, s0
                  sraiw        t5, t2, 19
                  addw         s11, a3, a3
                  sllw         s9, a5, s8
                  addiw        s7, t2, 1427
                  addiw        s0, s2, 2038
                  sraw         s1, t1, s10
                  sraw         zero, s10, s10
                  divuw        t0, a7, t6
                  remuw        s1, a1, ra
                  srlw         t1, zero, s2
                  subw         a5, s11, zero
                  sraw         s5, s8, s9
                  addiw        s5, gp, -1916
                  srliw        a5, s4, 26
                  sraw         t2, s8, t5
                  divw         zero, s0, gp
                  slliw        ra, sp, 7
                  sraiw        t4, tp, 31
                  sraw         a6, sp, a6
                  subw         t0, s4, t5
                  subw         t1, s5, ra
                  divw         s5, s2, s9
                  addw         a5, a5, t2
                  srlw         a1, s5, t3
                  sllw         t6, s2, s10
                  sraiw        a5, s11, 20
                  srlw         zero, a0, t3
                  addiw        a1, gp, 203
                  mulw         s5, t3, s9
                  mulw         a0, a1, s5
                  addw         t5, s3, zero
                  sraiw        sp, a3, 4
                  remuw        t2, t2, t6
                  slliw        zero, s1, 24
                  divw         a1, s11, tp
                  sllw         t3, a2, s5
                  divuw        t5, a5, t4
                  remw         zero, a6, s3
                  remuw        sp, t4, zero
                  sllw         s3, s6, zero
                  sraiw        a2, sp, 4
                  remw         t1, s5, s10
                  divuw        a6, t5, a1
                  remw         t0, zero, s3
                  addw         t1, s6, sp
                  mulw         a7, a3, t4
                  addw         a6, t5, s6
                  subw         a5, s5, a0
                  remuw        s6, a6, s3
                  slliw        gp, t4, 27
                  srliw        a2, t6, 28
                  subw         ra, a3, a4
                  mulw         s4, sp, t5
                  sllw         a6, t5, tp
                  divw         s2, gp, a3
                  sraw         t2, s0, gp
                  remuw        t3, tp, s2
                  sraw         t2, t3, ra
                  divuw        t4, s2, t3
                  remw         s3, a1, t4
                  addw         s4, a5, s9
                  subw         t2, sp, a2
                  mulw         s0, s5, gp
                  subw         t2, t6, gp
                  addw         s1, s2, a3
                  addw         t0, a6, s11
                  addw         s0, s5, s9
                  remuw        a2, s4, a2
                  srlw         s1, a3, s2
                  srliw        a5, t2, 0
                  remuw        a3, s0, a2
                  remuw        a3, a5, gp
                  slliw        gp, s5, 12
                  srliw        a6, tp, 12
                  remw         a4, t0, s10
                  divw         a4, t5, a6
                  sraw         s0, t3, a4
                  remw         gp, s6, t1
                  sllw         t6, t5, t5
                  remw         a0, zero, a1
                  srliw        s6, s0, 18
                  srliw        s11, a0, 0
                  srlw         a1, t0, a6
                  divuw        ra, s1, t1
                  divuw        s7, s5, a7
                  slliw        a6, t6, 14
                  sllw         s3, s9, s5
                  srlw         gp, a0, s9
                  sraw         ra, a5, a1
                  slliw        a6, s6, 4
                  remw         zero, s3, t1
                  addiw        ra, a5, -1085
                  remw         s1, zero, t6
                  remw         s1, s2, s8
                  addiw        s3, s11, 1413
                  sllw         t5, t5, zero
                  sllw         a0, t6, a0
                  sraiw        t1, s11, 5
                  srliw        a5, s4, 16
                  sraiw        t3, a4, 2
                  addw         a0, tp, t3
                  srliw        a7, a5, 23
                  srlw         s2, s5, s10
                  srlw         s3, a3, s5
                  slliw        t2, t2, 31
                  sraiw        s6, s1, 11
                  divuw        gp, s4, t4
                  addiw        s7, s4, -923
                  sraw         a5, t6, ra
                  srlw         a5, s10, zero
                  divw         sp, t0, s0
                  sraiw        s7, t3, 12
                  sllw         t3, ra, ra
                  srlw         s6, t2, t6
                  srlw         s11, s8, t1
                  divw         t4, t5, a6
                  slliw        s3, ra, 15
                  sraw         s3, s10, a4
                  srliw        a5, s4, 26
                  remw         t4, t5, a3
                  remuw        s11, gp, s0
                  subw         a3, s11, t0
                  addw         t5, zero, a5
                  addw         a3, s10, t0
                  addiw        a7, ra, -1227
                  sllw         a3, sp, s1
                  divw         t6, gp, a7
                  divw         a6, sp, sp
                  remuw        zero, a7, a0
                  divuw        a7, t3, a7
                  srliw        s5, a6, 30
                  addw         t1, a5, a4
                  addw         sp, zero, a6
                  sraw         t6, t2, t1
                  sllw         a3, s6, t6
                  remw         a7, s2, t1
                  srlw         a6, a6, s8
                  sraw         a6, a6, s8
                  divuw        t6, a7, s9
                  remw         s11, sp, t6
                  mulw         sp, s3, s10
                  mulw         t6, s5, a0
                  divw         s0, s3, s3
                  subw         a4, t6, a1
                  srlw         t1, s0, a6
                  subw         s6, zero, s6
                  addiw        zero, t2, 503
                  sllw         t3, a4, t2
                  remw         a1, s8, a3
                  addiw        s7, a4, 1635
                  slliw        a3, s6, 7
                  remw         t6, zero, s4
                  addw         zero, a4, t1
                  srlw         s5, t5, ra
                  remuw        s3, zero, s11
                  remw         a7, s7, s1
                  srliw        a7, s5, 1
                  sraiw        t3, a6, 11
                  slliw        s5, gp, 25
                  subw         s7, ra, t2
                  addw         s4, a0, s3
                  mulw         a6, gp, gp
                  sraiw        s5, s1, 24
                  srlw         s0, t0, s3
                  remuw        a2, a0, s7
                  subw         s5, a5, t2
                  srliw        a1, s7, 18
                  mulw         a0, s9, s3
                  subw         s3, s2, s8
                  srliw        t6, t3, 14
                  sraiw        a1, t4, 14
                  divuw        s2, t4, s8
                  slliw        a3, t3, 6
                  subw         t6, s11, sp
                  srliw        a3, a4, 21
                  subw         a7, t5, a4
                  srlw         t1, s8, s9
                  srliw        t6, zero, 20
                  mulw         t4, gp, s3
                  sllw         t5, s7, a4
                  addiw        s2, s6, 1409
                  sraw         s7, tp, a3
                  sllw         s11, s1, s7
                  mulw         a7, s2, t3
                  slliw        s6, s7, 9
                  slliw        s11, tp, 23
                  remw         s0, a0, a4
                  slliw        t3, t0, 13
                  remw         t4, s4, s11
                  divuw        a7, s5, zero
                  addiw        zero, sp, -501
                  divw         s3, t3, s2
                  mulw         t5, s1, a2
                  srliw        a5, tp, 18
                  srliw        ra, s2, 2
                  sraw         a6, s5, t4
                  divw         s2, tp, a7
                  srliw        s7, a2, 12
                  addw         a5, s6, sp
                  remuw        a0, a3, a2
                  slliw        a1, a6, 0
                  srliw        t0, tp, 16
                  subw         t4, a7, a5
                  remw         s0, s3, a2
                  sraiw        s1, t3, 20
                  srlw         a3, gp, gp
                  slliw        a4, gp, 21
                  slliw        s11, a6, 28
                  addiw        s4, s8, -180
                  divw         t6, t5, a7
                  sraiw        a6, t3, 12
                  sllw         a0, a4, zero
                  mulw         a3, zero, s2
                  divuw        s7, a1, s11
                  sraiw        t6, t0, 2
                  divuw        s3, s2, a6
                  addiw        a7, t4, -957
                  sllw         s7, a0, s8
                  divuw        ra, s10, a2
                  divuw        sp, t5, t0
                  mulw         s11, a2, s2
                  remuw        a6, s0, s9
                  divw         a5, s10, a2
                  subw         a2, s1, t4
                  divuw        sp, t5, a5
                  subw         s6, a2, s6
                  sraiw        a0, s1, 9
                  divuw        t6, gp, gp
                  subw         a6, a2, s4
                  divw         s11, t4, s0
                  srlw         a2, t6, s7
                  slliw        s0, a3, 20
                  divuw        a3, t4, a0
                  divw         gp, tp, gp
                  remuw        a5, a3, zero
                  srliw        sp, a7, 24
                  divuw        a0, tp, t2
                  srliw        zero, t0, 6
                  srlw         s5, a4, a1
                  remuw        s4, a4, t4
                  subw         a3, t6, a1
                  addiw        t2, a1, 117
                  remuw        t5, s8, zero
                  addw         a5, a1, t3
                  sllw         s0, sp, t6
                  srliw        t2, s4, 29
                  addiw        a2, a5, 1264
                  subw         ra, a7, s5
                  slliw        a0, s1, 28
                  divuw        t2, a1, a3
                  divuw        s9, s0, s10
                  divw         t6, a4, sp
                  sraiw        t0, a7, 25
                  addiw        t2, gp, 1718
                  mulw         a3, s11, gp
                  sraiw        s6, s9, 16
                  addiw        t5, t4, -1595
                  addiw        a3, s11, 1817
                  remw         s4, gp, sp
                  mulw         a6, a3, t0
                  sraiw        a5, s6, 19
                  subw         ra, t0, a6
                  slliw        s1, tp, 8
                  subw         s3, ra, t4
                  divuw        a5, s10, s11
                  addiw        a1, s11, -434
                  remuw        t4, a3, tp
                  divw         a0, t2, a3
                  srliw        a3, t3, 16
                  subw         zero, s7, s4
                  srliw        t1, sp, 4
                  sraiw        ra, t4, 17
                  sraiw        s3, s3, 3
                  divw         a6, s4, sp
                  addw         a1, a3, a5
                  sraw         gp, a7, a7
                  remw         s4, s9, s1
                  sraw         s9, ra, a7
                  divuw        a3, a1, s11
                  divw         t5, t6, t2
                  srlw         s9, t1, t2
                  sraw         s2, s7, s0
                  addw         t6, s2, a4
                  addiw        t6, s1, 1602
                  divw         a4, s8, t3
                  sllw         s9, t1, t1
                  sllw         s6, gp, s8
                  divw         t5, t4, s6
                  srlw         a1, s1, s3
                  remuw        t3, t4, t6
                  subw         gp, a3, gp
                  subw         zero, s11, a1
                  srliw        a7, a0, 9
                  divw         s1, a6, sp
                  srliw        sp, a4, 9
                  addiw        t6, t2, 1466
                  sllw         s6, t4, a0
                  slliw        t6, s2, 15
                  sraiw        a0, t0, 28
                  addw         ra, s11, s9
                  addiw        s7, a1, -1969
                  sllw         s9, s0, s0
                  subw         s3, s3, s10
                  sraw         s11, ra, s5
                  sraw         ra, s11, gp
                  slliw        a2, a7, 15
                  remuw        s9, t6, gp
                  divuw        s5, s1, ra
                  sllw         a5, ra, s9
                  sraw         s2, s1, t4
                  remw         s7, s6, s8
                  addiw        s5, a2, -1146
                  mulw         a7, t2, a3
                  srlw         t4, t2, s11
                  subw         a0, t3, s10
                  slliw        s9, s3, 10
                  srlw         a4, a4, t0
                  remw         s11, t3, s2
                  sraiw        a1, sp, 28
                  addw         s4, a6, t0
                  sraw         s0, zero, ra
                  divuw        a2, s5, s3
                  sraw         gp, s0, t6
                  slliw        s0, s9, 27
                  addiw        s0, s0, 160
                  srliw        sp, s6, 0
                  divuw        a5, gp, s2
                  srlw         gp, s2, a6
                  subw         s7, s6, s10
                  divw         s1, s0, a2
                  sraw         t5, a0, s3
                  srliw        zero, t2, 15
                  srliw        t6, s7, 18
                  divw         gp, t4, s1
                  srliw        a4, t1, 24
                  mulw         t0, s2, t3
                  divw         s3, t2, t2
                  sllw         t5, a4, a0
                  remuw        gp, s10, s2
                  mulw         gp, t1, tp
                  sraw         a2, s10, t5
                  sraiw        a4, sp, 26
                  mulw         s3, tp, s5
                  remw         gp, t3, s5
                  addw         s3, sp, s5
                  divuw        a5, s6, t3
                  mulw         s6, t1, s10
                  sraw         s3, a0, t4
                  addw         ra, s10, t6
                  addw         gp, s2, zero
                  la           ra, region_1+1736 #start riscv_load_store_hazard_instr_stream_11
                  lbu          a6, -15(ra)
                  sb           s2, 5(ra)
                  sb           a2, 5(ra)
                  lhu          s1, -2(ra)
                  sb           tp, -2(ra)
                  lbu          s3, -2(ra)
                  sb           s11, 15(ra)
                  lbu          gp, 15(ra)
                  lbu          s7, -14(ra)
                  lbu          s0, -1(ra)
                  lw           t3, -8(ra)
                  lb           a0, -13(ra)
                  lw           a7, 8(ra)
                  divuw        s4, s0, t3
                  lb           t5, 5(ra)
                  addw         s4, a0, a5
                  sraw         s7, t2, a4
                  lbu          t6, 13(ra)
                  lbu          a7, 9(ra)
                  lb           zero, 9(ra) #end riscv_load_store_hazard_instr_stream_11
                  divuw        t0, zero, t6
                  mulw         gp, t6, s6
                  subw         t5, t2, t1
                  srliw        s4, t3, 28
                  remuw        gp, a0, s2
                  srliw        a5, a5, 1
                  mulw         gp, a0, a0
                  srlw         t1, a1, a1
                  sllw         sp, tp, t6
                  addiw        zero, s4, 1352
                  addw         zero, sp, s7
                  sllw         s0, s4, s10
                  srlw         t3, t5, a1
                  sllw         t3, s3, t2
                  slliw        t1, sp, 23
                  divuw        t1, s0, s1
                  srlw         s0, t0, a0
                  addw         s0, s6, zero
                  divw         s6, sp, s4
                  slliw        s1, t5, 1
                  sraw         t4, t0, t0
                  addiw        a2, t5, 299
                  sllw         s4, zero, t2
                  divuw        t0, ra, tp
                  divw         a1, t3, ra
                  addiw        sp, a2, -514
                  divw         s6, s10, t1
                  divuw        zero, s7, s9
                  divuw        t6, gp, s6
                  mulw         a4, t3, s7
                  subw         a3, a0, t2
                  subw         s3, t2, s1
                  divw         a3, s3, t0
                  addiw        t2, t5, -1462
                  sllw         sp, t4, a5
                  sraiw        a2, a4, 14
                  mulw         a3, sp, s0
                  subw         a1, t2, a4
                  remw         s5, a1, sp
                  remw         s2, s3, s7
                  divuw        zero, t5, t5
                  slliw        a1, a0, 2
                  mulw         s9, a1, t0
                  remw         s2, gp, s3
                  remw         sp, sp, s4
                  remuw        s9, s10, tp
                  srliw        t3, t4, 2
                  la           a0, region_0+1664 #start load_store_instr_stream_0
                  la           t1, region_0+1388 #start load_store_instr_stream_2
                  lhu          a2, -760(t1)
                  la           t4, region_0+1385 #start load_store_instr_stream_1
                  sb           t3, 54(a0)
                  lhu          t6, 118(t1)
                  sw           sp, 391(t4)
                  lb           ra, -207(t1)
                  lbu          a2, -164(t4)
                  lhu          t3, -6(a0)
                  lh           a2, 333(t4)
                  sb           s0, 9(a0)
                  lh           s2, 610(t1)
                  lb           a1, 165(t4)
                  sb           t2, -1103(t1)
                  lbu          a6, 213(t4)
                  lbu          t2, -23(a0)
                  lhu          s9, 182(t1)
                  lbu          gp, -324(t4)
                  sh           t0, -759(t4)
                  lb           t6, -1251(t1) #end load_store_instr_stream_2
                  sb           a7, -1(a0)
                  lh           s9, -95(t4) #end load_store_instr_stream_1
                  lb           a1, -41(a0) #end load_store_instr_stream_0
                  subw         s2, zero, a5
                  srliw        s1, s9, 2
                  sraiw        s3, s11, 23
                  subw         s7, t1, s4
                  divw         s11, a6, s4
                  remuw        gp, t2, s2
                  mulw         s2, t4, a3
                  mulw         s4, a7, t5
                  slliw        a6, s9, 25
                  sraw         t5, s4, a4
                  srliw        a7, s6, 0
                  subw         s1, t6, t2
                  srlw         a6, gp, a7
                  subw         s11, t0, s8
                  slliw        s3, t5, 28
                  mulw         s3, a1, s0
                  srliw        t4, s7, 20
                  sraw         s7, t0, s8
                  subw         s11, t4, s11
                  remuw        t5, s9, a5
                  addiw        a6, s3, 873
                  sraiw        t6, s0, 8
                  addiw        s11, t4, 984
                  remuw        t6, a6, s2
                  sllw         s2, a6, a1
                  addw         a4, a4, a5
                  subw         a7, s11, s0
                  srliw        a3, t2, 26
                  mulw         a3, gp, s7
                  remw         t0, s7, s7
                  remuw        zero, s9, s9
                  remw         zero, s7, tp
                  divw         a7, tp, s1
                  divw         s4, a3, s11
                  slliw        a4, s1, 19
                  remw         s5, s6, s10
                  addw         t2, t4, s1
                  sraiw        ra, t6, 29
                  mulw         a1, tp, a2
                  remw         a0, t2, t1
                  addiw        s9, s9, 1287
                  divuw        t3, t6, a2
                  subw         a2, a6, a1
                  sllw         a5, s7, t5
                  sraiw        a7, s8, 26
                  srliw        a7, s8, 21
                  addw         a6, s7, s10
                  remuw        a6, a2, zero
                  sraiw        t5, t1, 26
                  srliw        ra, a3, 9
                  addw         t1, t1, s8
                  srlw         t0, s9, a2
                  sraiw        s7, s8, 26
                  sraiw        t2, a0, 27
                  sraiw        s9, t5, 6
                  srliw        s1, a7, 4
                  sllw         a1, a1, t0
                  sraiw        gp, t3, 20
                  remw         a7, s4, a0
                  divuw        a0, a1, s10
                  remw         t2, s8, s3
                  remuw        s6, a6, t2
                  addw         a2, s6, sp
                  addw         s2, s2, s7
                  srlw         a4, t5, s1
                  srlw         s9, t6, t6
                  sllw         s4, t6, t3
                  divw         t1, a6, s6
                  mulw         a5, s8, a0
                  addiw        s4, t0, 255
                  sraw         a0, t3, s5
                  srlw         s7, s6, t0
                  subw         gp, a5, a0
                  divuw        a0, tp, s9
                  remw         s9, t3, s10
                  remuw        t2, a4, a6
                  addw         t3, s5, a5
                  divw         s5, s0, s6
                  sllw         a1, sp, a5
                  subw         t2, sp, a0
                  divuw        a5, tp, s7
                  slliw        a0, s5, 2
                  divw         t4, t0, t1
                  srlw         s4, t2, s8
                  sraiw        a2, t6, 11
                  remuw        t6, a5, tp
                  addiw        s6, a2, -1862
                  sllw         ra, t6, s2
                  sraw         s6, s3, a3
                  sllw         a3, t1, s7
                  addw         s2, s8, t1
                  srliw        s1, s10, 28
                  divw         s2, a5, t6
                  sraiw        t3, t4, 3
                  subw         t5, t4, ra
                  sraw         s3, s9, a3
                  srliw        a0, a1, 31
                  srlw         a5, t4, ra
                  mulw         a2, s10, s2
                  srliw        s4, s1, 25
                  subw         s3, s4, tp
                  sraw         s11, zero, s11
                  mulw         a6, a0, s10
                  srliw        t5, a5, 29
                  mulw         s0, gp, s2
                  sraw         s5, zero, s9
                  sraw         s5, s10, s10
                  srliw        ra, t1, 29
                  remw         a5, zero, s6
                  sraw         zero, sp, t3
                  remuw        s4, gp, s1
                  addiw        s0, t4, 1535
                  remw         a0, a7, t2
                  srliw        a2, a4, 31
                  srlw         s0, s5, s1
                  remw         t0, a5, zero
                  sllw         s4, s2, a5
                  divw         t3, s0, s0
                  mulw         t2, s7, a7
                  addw         a0, t5, s9
                  sraiw        s9, a1, 5
                  slliw        a6, s6, 8
                  subw         gp, t5, tp
                  addiw        s5, a7, 688
                  addiw        s3, t2, 833
                  mulw         s9, s3, a4
                  subw         t0, a5, t6
                  divw         s9, s4, tp
                  srlw         a5, s6, gp
                  subw         zero, t3, s11
                  srliw        t3, t1, 2
                  divuw        t1, ra, s6
                  srliw        t6, zero, 15
                  remuw        t5, s3, a3
                  subw         t3, s3, s11
                  subw         s5, sp, a0
                  sraiw        a4, t3, 9
                  addw         a7, t4, a7
                  sraw         s6, t4, a1
                  slliw        s6, t3, 16
                  srlw         t3, s3, s7
                  srlw         a0, t4, s1
                  remw         s4, s2, ra
                  divw         a7, s1, a0
                  subw         t5, ra, s1
                  srlw         t2, s2, sp
                  srlw         a4, a2, gp
                  slliw        t3, zero, 27
                  sraw         a1, a0, s7
                  divuw        t6, a0, a0
                  remuw        s5, a3, s2
                  sraiw        t1, a3, 4
                  addiw        a3, s8, -944
                  remuw        s1, t1, s5
                  srliw        a0, t1, 15
                  divuw        s11, t1, s8
                  divw         s4, s4, s8
                  remuw        a4, t2, s6
                  sraiw        s3, s3, 29
                  slliw        zero, s2, 15
                  sllw         a2, t3, s4
                  divuw        t0, s1, t0
                  sraw         t4, t2, s2
                  addiw        s9, s5, -625
                  sraiw        a3, sp, 7
                  sraw         t1, a3, sp
                  slliw        a6, t2, 9
                  remuw        ra, s9, t6
                  addw         s7, a5, a3
                  remw         ra, t1, s5
                  addiw        s6, a6, -94
                  addw         s11, t1, s0
                  srliw        gp, s7, 30
                  srliw        s1, s11, 10
                  sllw         s9, a1, s1
                  addw         gp, a3, s2
                  subw         t0, s4, s7
                  divuw        t0, s7, t1
                  slliw        s1, s11, 16
                  subw         a5, s3, s7
                  sraiw        a0, t2, 10
                  addw         s11, s6, a1
                  subw         gp, ra, a2
                  slliw        s1, a4, 6
                  divuw        a7, s9, a3
                  sraw         t0, s5, s6
                  remw         a3, s3, t5
                  divuw        a4, s7, a3
                  addiw        t4, tp, -1208
                  remuw        t4, t3, zero
                  sraiw        gp, zero, 27
                  remuw        a4, ra, s0
                  slliw        s6, s4, 0
                  sraw         s2, s10, s8
                  remuw        t0, a0, t0
                  sraw         a3, ra, t2
                  divuw        s5, s2, zero
                  remuw        t5, s6, s11
                  srliw        a6, a5, 15
                  remw         a1, zero, s4
                  slliw        sp, t6, 10
                  addiw        t6, a4, 1492
                  remuw        a0, tp, zero
                  divuw        t2, a6, a7
                  srlw         s4, s11, tp
                  addiw        t5, a6, 1727
                  sraiw        a3, t5, 7
                  sraw         a7, sp, s2
                  addiw        t5, a0, 11
                  addiw        a7, a7, -1570
                  sllw         a0, t5, a1
                  divuw        a5, s0, a5
                  mulw         t3, gp, t4
                  remuw        s7, s7, s1
                  srlw         s3, s9, s9
                  sraw         s2, sp, s3
                  addw         ra, a2, a3
                  slliw        a3, s8, 24
                  slliw        a5, s9, 17
                  sllw         a7, a7, tp
                  srlw         s4, t3, zero
                  srlw         s1, sp, t1
                  sraw         a4, sp, gp
                  srliw        s6, t5, 24
                  subw         a0, a4, t0
                  srlw         a5, t3, s7
                  mulw         s0, gp, t1
                  divw         t1, s7, s10
                  sraw         s1, s5, t4
                  divw         sp, a0, gp
                  mulw         t6, gp, gp
                  sraiw        t0, s9, 31
                  remw         s5, s6, s3
                  sraiw        t5, s9, 26
                  divuw        s9, s3, s7
                  slliw        ra, a2, 15
                  addw         a6, t0, a6
                  remuw        t2, a3, t0
                  sraw         a2, a1, t0
                  sraw         ra, ra, t3
                  divuw        t4, a1, a2
                  srliw        t3, s3, 4
                  divw         a7, t0, s0
                  addw         s7, t1, zero
                  sraiw        s1, a7, 29
                  sllw         sp, s3, t5
                  slliw        s1, a3, 14
                  addw         a0, a5, s7
                  remuw        a3, a6, t4
                  sllw         s4, s5, s10
                  addw         a1, s10, s10
                  srliw        s11, s7, 2
                  addiw        a4, t0, 1290
                  addw         a7, s1, s8
                  srliw        t4, s7, 26
                  la           t6, region_0+698 #start riscv_load_store_hazard_instr_stream_12
                  lb           s1, 999(t6)
                  remw         s9, a7, a4
                  sb           t5, 1189(t6)
                  lhu          t4, -122(t6)
                  lw           sp, -122(t6)
                  sh           s1, -122(t6)
                  lbu          s6, 1021(t6)
                  lbu          gp, 288(t6)
                  lh           s3, 288(t6)
                  lhu          s2, 588(t6)
                  sh           a5, 588(t6)
                  sb           s9, -679(t6)
                  lbu          s11, -679(t6)
                  lbu          s9, -679(t6)
                  sb           s6, 1125(t6)
                  lb           zero, 1125(t6)
                  lbu          a0, 1125(t6)
                  remw         s1, t4, s5
                  lb           ra, 585(t6)
                  srliw        t2, a1, 12
                  sb           t0, 20(t6) #end riscv_load_store_hazard_instr_stream_12
                  subw         a5, s2, a1
                  mulw         t2, a7, s5
                  sllw         sp, s7, a4
                  srliw        a3, a3, 15
                  addiw        a4, t5, 1683
                  sllw         a7, t5, a2
                  sraiw        s2, a7, 25
                  divuw        s6, s8, zero
                  subw         t4, t3, s9
                  srliw        a1, a3, 17
                  mulw         s1, s8, s8
                  subw         zero, t4, a5
                  divw         a2, s6, a5
                  sraw         t3, a2, a6
                  divuw        s11, zero, a0
                  addiw        t0, t2, -981
                  divuw        a3, a4, s11
                  sllw         t2, s3, s11
                  remw         s2, gp, gp
                  sraw         s2, s9, a2
                  divw         s11, a6, a4
                  addiw        s5, a7, -797
                  sllw         s3, t3, a0
                  remw         s9, s7, a6
                  divuw        t5, a4, t1
                  srliw        t0, s8, 31
                  sraiw        s9, a4, 25
                  remuw        a2, t0, a3
                  slliw        s1, s4, 9
                  addiw        s5, s10, 1870
                  remw         s6, s5, s1
                  subw         t1, t0, s3
                  subw         s1, a4, a1
                  mulw         s5, a6, t6
                  remuw        ra, a1, t1
                  addiw        s0, t5, -1536
                  sllw         s6, t4, a4
                  remw         ra, s0, gp
                  sllw         gp, sp, sp
                  addw         t3, s0, s4
                  sraw         gp, s8, s1
                  sraiw        gp, t3, 24
                  sraiw        s1, s10, 25
                  srlw         s2, s1, s11
                  addiw        zero, t4, -1557
                  addiw        s6, sp, -2037
                  divw         zero, ra, t5
                  mulw         t0, s5, s6
                  sraiw        a1, a1, 20
                  sraiw        a3, tp, 25
                  subw         a5, s5, s9
                  divw         zero, s9, s9
                  addiw        s3, s3, -1504
                  slliw        t5, ra, 9
                  mulw         t2, t6, ra
                  slliw        s7, s5, 16
                  divw         sp, s9, s8
                  sraiw        s0, s9, 19
                  sraiw        a6, t1, 19
                  slliw        a5, s8, 16
                  mulw         s3, t4, tp
                  subw         t5, s10, a3
                  sllw         a3, a0, sp
                  sraiw        a5, t5, 13
                  divuw        gp, s7, t1
                  sraw         t2, t4, a4
                  remuw        t3, s0, a2
                  mulw         a4, zero, t5
                  srliw        t2, s6, 24
                  subw         s3, zero, a3
                  srliw        zero, a1, 10
                  divuw        s4, s0, sp
                  sllw         s11, a3, s5
                  srlw         s7, a3, s8
                  srlw         s0, t5, a5
                  slliw        a1, s2, 16
                  addiw        s5, tp, -436
                  srlw         s3, t6, a3
                  sraiw        s11, tp, 16
                  subw         a5, a5, sp
                  divw         t6, t0, a7
                  srlw         s3, s9, t5
                  divw         s3, t2, t1
                  sllw         a4, t0, s6
                  mulw         gp, gp, s0
                  srliw        s4, t6, 17
                  mulw         t5, s6, a4
                  remw         s4, a5, s9
                  sraw         a7, t1, t1
                  divw         sp, t1, t3
                  subw         t6, a6, t6
                  srlw         t6, a3, s1
                  divuw        a3, a0, t5
                  remw         sp, t2, tp
                  remuw        zero, s10, a3
                  sllw         s3, s5, s8
                  sraw         s7, t6, s7
                  sraiw        s2, t1, 25
                  remuw        a4, ra, t5
                  remuw        s9, a4, a4
                  addw         t4, a6, a1
                  remuw        s0, s6, s1
                  sraiw        s5, a7, 10
                  addw         t2, s9, s11
                  sraw         a1, gp, a6
                  remuw        ra, a3, a4
                  srlw         sp, a1, a2
                  subw         t6, a3, a2
                  srlw         t6, s10, s0
                  subw         s5, t5, s3
                  remw         t5, a3, s11
                  addw         t6, s10, s1
                  remw         s1, s1, a5
                  srliw        s5, t2, 25
                  addiw        t0, t5, 419
                  sllw         a2, s11, t2
                  divuw        s6, s9, s7
                  addw         s4, t0, gp
                  divw         s5, a1, s0
                  mulw         s4, a1, a6
                  slliw        s5, ra, 20
                  sraw         a2, s6, tp
                  remuw        s1, a6, gp
                  addw         gp, t0, s1
                  divuw        s9, s1, t2
                  sllw         ra, s1, t3
                  addiw        a0, t1, 1780
                  addw         a1, s9, a1
                  sllw         s9, sp, ra
                  remw         s0, s10, s5
                  mulw         a1, gp, a1
                  divw         s11, s1, t3
                  srlw         s1, s4, t3
                  addw         s11, ra, s1
                  remuw        t3, t4, t4
                  mulw         sp, t0, t0
                  divw         zero, t0, a2
                  addw         s9, t0, gp
                  mulw         sp, s0, a2
                  remw         s9, s8, s2
                  addiw        s9, zero, -88
                  srliw        a4, sp, 22
                  srlw         zero, a7, t5
                  remw         a7, s2, s5
                  sraw         sp, s5, a4
                  remuw        gp, t6, t1
                  sraiw        a2, t1, 11
                  sraw         gp, a1, t5
                  addiw        s5, t5, -519
                  remw         a3, s5, a1
                  sraw         s11, t0, s8
                  divuw        s3, t2, t6
                  sraw         a1, a3, a5
                  srlw         a7, a0, a6
                  slliw        a0, a5, 17
                  addw         s5, s5, s4
                  sraw         s6, a7, t5
                  sraw         a7, sp, t5
                  sraiw        s7, t2, 10
                  sraw         a4, t5, a0
                  srliw        s5, s0, 18
                  slliw        t3, t2, 24
                  sraw         s7, ra, s9
                  subw         s0, t3, s1
                  divw         t5, s7, a5
                  srlw         s9, sp, s0
                  sraw         t1, gp, t3
                  sraw         a5, s1, t5
                  srlw         gp, a4, s6
                  divw         a4, s6, t0
                  srliw        t4, t3, 14
                  addiw        t6, s6, -1291
                  srliw        s5, a0, 4
                  srlw         gp, a1, s0
                  remuw        s9, t5, zero
                  mulw         s5, s3, s9
                  sraiw        t5, a3, 18
                  slliw        s2, s5, 19
                  sraw         s0, s11, a7
                  srlw         a0, s11, gp
                  remuw        a5, sp, tp
                  addw         s3, s1, gp
                  srlw         a6, s5, s9
                  mulw         a0, a0, a3
                  sraiw        s5, a1, 31
                  srlw         t3, a0, zero
                  divuw        t6, s10, a6
                  remw         gp, s1, s11
                  sraiw        a4, a3, 20
                  addw         a4, t1, a3
                  subw         t6, t0, a2
                  remw         t5, s5, gp
                  sllw         a5, sp, a6
                  srlw         a2, t0, s11
                  mulw         a1, sp, s4
                  remw         a5, a7, a5
                  remw         a3, a5, s1
                  divuw        s6, t1, sp
                  mulw         a6, a1, tp
                  mulw         s11, t6, a1
                  mulw         t6, a4, zero
                  mulw         s3, tp, t0
                  srliw        t0, s9, 19
                  addw         a5, s8, ra
                  addw         t5, ra, s9
                  addw         s5, zero, s0
                  srliw        a0, s0, 13
                  slliw        s2, zero, 30
                  sraiw        a5, s0, 11
                  addiw        s0, a6, -81
                  sraw         s1, s5, s7
                  addiw        s6, a5, -1920
                  slliw        s1, t6, 14
                  subw         t3, s9, ra
                  srlw         s3, t5, a5
                  sllw         t6, t2, tp
                  divw         s7, s9, t2
                  subw         s11, a2, zero
                  sraiw        t5, t4, 7
                  addw         zero, gp, s0
                  srlw         t1, t4, t3
                  mulw         t2, s0, s1
                  sllw         s3, a3, a1
                  addw         a1, s4, s6
                  srlw         s11, tp, t1
                  mulw         t0, s11, a7
                  remuw        a7, s2, zero
                  sraw         a3, t1, a4
                  addiw        t1, s1, -849
                  remuw        s9, zero, t2
                  sraw         a1, s11, gp
                  addw         s4, t4, gp
                  sraiw        s11, a6, 30
                  addiw        t0, a7, -81
                  divw         s11, t3, a1
                  sllw         s3, t5, s2
                  sraw         t3, s11, t3
                  addiw        s1, s1, -2040
                  srliw        t3, s11, 19
                  divw         t2, a2, t4
                  mulw         s5, t6, s2
                  remuw        gp, sp, gp
                  remuw        t5, s7, t2
                  sraw         s0, sp, s7
                  sraw         a0, t0, t1
                  addiw        t2, t3, 21
                  divuw        sp, s4, t3
                  srlw         a5, s10, s0
                  divw         gp, s11, zero
                  divw         s5, s4, a7
                  divw         s6, sp, t3
                  addiw        s1, a7, -1848
                  subw         a4, s7, t6
                  addiw        s6, a7, 1738
                  sraw         s5, a4, a3
                  srlw         s2, t0, ra
                  divw         s7, s1, gp
                  sllw         t5, t6, a7
                  srliw        t6, s9, 6
                  remuw        s5, t5, s2
                  slliw        zero, t1, 27
                  divuw        a3, s3, a7
                  sraiw        a6, s6, 20
                  sraw         s0, zero, a4
                  srliw        sp, tp, 27
                  sraiw        t6, a0, 20
                  divuw        a0, t3, ra
                  addiw        s2, a3, -1622
                  subw         a4, a0, sp
                  remuw        t0, t2, tp
                  sraw         t0, s9, t3
                  divuw        s11, sp, s7
                  remuw        a5, a4, s10
                  divw         a7, t1, s2
                  sraw         a5, s5, sp
                  srliw        a7, t1, 10
                  srlw         a6, t4, t0
                  mulw         a6, t4, t3
                  divuw        s11, a2, s5
                  divuw        s1, s6, a1
                  divw         t4, t0, s0
                  divw         a3, a3, s0
                  addiw        a2, t6, -1733
                  subw         s2, sp, s11
                  remuw        s9, s6, s5
                  addiw        a5, tp, 483
                  addw         a7, a7, t4
                  subw         s11, a0, s5
                  divw         s3, t1, a2
                  sraiw        t4, a7, 21
                  subw         a0, s9, t5
                  srliw        ra, s11, 20
                  sllw         s0, s6, t1
                  srliw        ra, s9, 1
                  sllw         t2, a6, t4
                  sllw         s2, s11, zero
                  srliw        s3, t4, 26
                  divw         a6, a0, s6
                  addiw        s1, a5, 1421
                  remw         sp, t0, s10
                  remw         s6, ra, tp
                  subw         s6, s4, a2
                  sraw         s5, s0, s9
                  divuw        s4, tp, t1
                  divw         a7, t0, s0
                  addiw        s6, a7, -1553
                  sraiw        gp, a6, 18
                  mulw         s0, s4, s4
                  addw         s6, zero, a7
                  slliw        gp, gp, 30
                  remuw        s1, a4, a6
                  srliw        s4, t5, 31
                  subw         s9, t5, a6
                  remuw        s11, a2, a6
                  addiw        t2, a0, -1997
                  addiw        a3, ra, -575
                  mulw         zero, ra, s10
                  sraiw        a1, t6, 4
sub_5_53:         jal          gp, 3f
0:                jal          t1, 5f
1:                jal          ra, 2f
2:                jal          a0, 4f
3:                jal          t1, 11f
4:                jal          t1, 9f
5:                jal          sp, 12f
6:                jal          ra, 7f
7:                jal          ra, 0b
8:                jal          sp, 1b
9:                jal          t1, 10f
10:               jal          s3, 6b
11:               jal          t1, 8b
12:               slliw        t0, t1, 30
                  addiw        t6, sp, -754
                  subw         t6, gp, t3
                  addiw        t2, s6, 957
                  slliw        t3, t1, 2
                  sraw         a6, t0, s0
                  sllw         s1, s2, s10
                  mulw         a3, a0, a2
                  mulw         s11, s4, t4
                  addw         a0, s0, t1
                  addw         s7, tp, tp
                  mulw         s1, a3, s1
                  addw         a6, s0, s9
                  srlw         s9, s9, t0
                  divuw        s9, tp, a2
                  addiw        t4, tp, 1242
                  addiw        t5, sp, 525
                  addiw        gp, zero, -833
                  srliw        s6, tp, 18
                  divuw        a2, s7, t1
                  slliw        zero, s9, 27
                  addw         s9, s7, sp
                  slliw        a2, s7, 1
                  addiw        zero, a5, -1871
                  srliw        s11, a4, 11
                  addw         a1, a6, t1
                  slliw        zero, ra, 22
                  addw         a2, a5, a6
                  remw         sp, a5, a3
                  addiw        s11, s7, 664
                  sraw         a7, a6, ra
                  sllw         a1, t6, a5
                  mulw         a5, t0, s6
                  remuw        t0, a5, s6
                  remw         zero, gp, s1
                  sllw         ra, t5, t5
                  divw         s3, s9, t3
                  remw         s4, sp, s5
                  sllw         s4, a1, a6
                  addiw        a6, s4, 278
                  mulw         s9, s11, zero
                  sllw         ra, s10, a4
                  divw         s1, t2, s2
                  remuw        s0, zero, s3
                  srlw         s2, s0, s6
                  slliw        gp, a7, 10
                  remw         s4, s5, s4
                  mulw         t2, s7, s9
                  srliw        t0, t6, 22
                  divuw        a4, a7, gp
                  slliw        a1, t1, 16
                  mulw         a7, s8, t5
                  subw         s2, s10, t2
                  addiw        a3, tp, 1209
                  sraw         s1, a3, t6
                  subw         t6, s6, s0
                  slliw        a0, s0, 19
                  mulw         s9, ra, zero
                  divuw        a3, s2, s7
                  mulw         t5, t0, a4
                  srliw        t2, a5, 15
                  subw         s0, t4, tp
                  addw         t2, zero, a0
                  mulw         s3, s10, ra
                  remuw        t1, s3, a2
                  divw         a1, sp, t3
                  remw         s7, t2, sp
                  sraiw        t6, a1, 4
                  sraiw        a1, a7, 9
                  divuw        t2, s2, zero
                  remw         ra, s7, s5
                  sraw         s11, a3, s1
                  remw         t5, ra, t2
                  addw         s6, t3, ra
                  remuw        sp, a1, s5
                  divw         a2, s4, s4
                  srlw         s6, tp, s0
                  sraiw        t4, a4, 15
                  addiw        gp, s1, -1961
                  mulw         s9, t3, zero
                  mulw         zero, t4, gp
                  slliw        t5, s7, 0
                  remw         t5, t2, a5
                  remw         t0, tp, a6
                  remuw        t5, a5, t1
                  divuw        a3, a7, s1
                  mulw         t5, a4, s7
                  remw         ra, t6, s5
                  srliw        a7, t1, 2
                  divuw        s5, ra, gp
                  sraiw        ra, t2, 17
                  sraiw        a3, s11, 26
                  srliw        t5, sp, 24
                  divuw        s1, a3, t1
                  sraw         a7, tp, gp
                  remw         zero, s6, t4
                  srliw        sp, a6, 16
                  remuw        t4, zero, s4
                  subw         t1, ra, t2
                  sraw         ra, t3, a0
                  subw         s11, a6, s2
                  subw         a0, s0, s2
                  subw         a5, a3, s0
                  addiw        a5, s4, 1394
                  sraiw        s2, a2, 7
                  sraiw        t6, a1, 18
                  remw         s11, s5, s5
                  subw         sp, t0, sp
                  addw         s9, sp, a4
                  sraw         s9, t4, s6
                  sraw         sp, s3, zero
                  addw         s1, a0, s10
                  sraiw        t3, t5, 31
                  addw         t6, s6, a1
                  divw         s9, s3, a4
                  subw         gp, t5, a2
                  divuw        sp, s8, a6
                  addw         s0, a0, a6
                  srliw        a1, t2, 12
                  addw         a3, a6, t1
                  remw         t3, s10, s6
                  slliw        t6, t3, 7
                  sraw         zero, t2, s8
                  srliw        t1, ra, 21
                  slliw        s3, s11, 14
                  remw         t3, t3, t2
                  mulw         s11, a5, t0
                  subw         t6, t2, ra
                  mulw         t0, s8, s7
                  srlw         s1, s9, s2
                  slliw        zero, tp, 19
                  mulw         a2, sp, t3
                  divuw        a1, s2, s6
                  remuw        s11, s6, s2
                  sraw         t5, s6, t5
                  srlw         t6, a5, a0
                  addiw        sp, s9, 1126
                  sraiw        s9, s11, 17
                  sraiw        a7, s4, 29
                  slliw        t1, a1, 22
                  sraw         a2, ra, a3
                  srliw        s5, s7, 2
                  remuw        ra, a0, s8
                  slliw        a6, s10, 3
                  sraw         s1, s0, sp
                  slliw        a1, s6, 20
                  slliw        s4, s8, 10
                  slliw        s0, s11, 27
                  addiw        a5, a7, 1295
                  divw         s2, s5, t2
                  slliw        a1, t0, 19
                  sraw         t0, s3, a1
                  addw         zero, ra, t3
                  sraiw        s4, gp, 28
                  sllw         a3, s9, s5
                  addw         s5, s1, t4
                  mulw         s3, s11, a5
                  remw         a6, t4, s1
                  sraw         a1, a1, a7
                  sraw         a5, s8, s4
                  addiw        t1, t4, 1767
                  divuw        a7, t4, s6
                  sraiw        gp, t0, 26
                  slliw        s9, t5, 9
                  srliw        a1, s11, 28
                  srlw         a2, a2, s0
                  sraw         t1, s8, a6
                  addw         gp, s3, zero
                  mulw         a1, t1, a7
                  slliw        a5, a3, 27
                  srlw         s7, a1, gp
                  sraiw        a5, s11, 14
                  remw         a3, s6, s7
                  remuw        a5, a7, sp
                  sraiw        zero, a5, 24
                  remuw        s9, ra, t4
                  srlw         a6, a2, a4
                  divw         a4, s4, s7
                  sraiw        s5, t3, 5
                  slliw        s1, s6, 13
                  srlw         t5, t3, t5
                  addiw        s1, ra, -2005
                  addw         s1, a3, a3
                  addw         a3, zero, s2
                  divuw        gp, a5, s0
                  divuw        a1, t2, a6
                  sllw         t3, s7, t2
                  divuw        sp, ra, s5
                  divw         sp, a1, ra
                  slliw        a0, a0, 15
                  srliw        t4, a2, 19
                  remuw        t1, a7, a4
                  sraiw        sp, t4, 4
                  sllw         t1, s8, t5
                  sraiw        a5, t1, 3
                  addiw        s1, s10, -1189
                  divw         a7, zero, s11
                  remuw        ra, a5, zero
                  mulw         t3, a6, s7
                  slliw        sp, t2, 24
                  addw         t2, s9, t4
                  remw         t0, s5, a3
                  sraw         s1, a2, s2
                  subw         s9, t4, t4
                  srlw         sp, s2, gp
                  remuw        zero, s10, s7
                  sraw         a5, s7, a1
                  srlw         a1, a7, s7
                  sllw         a1, s10, a3
                  mulw         s11, a6, s3
                  remw         t1, s11, a0
                  divuw        s5, t1, t2
                  remuw        gp, a1, a3
                  sllw         a3, t2, t4
                  divw         a5, s4, s7
                  subw         s7, s1, t4
                  sraw         t1, a4, gp
                  srlw         s1, zero, a5
                  divuw        a4, a6, t6
                  sllw         s4, t4, s1
                  sraiw        t4, s4, 19
                  remw         s3, s3, t1
                  srlw         s4, s8, a6
                  mulw         a1, s0, zero
                  divuw        s0, s8, zero
                  sllw         sp, a1, gp
                  remuw        s2, s1, gp
                  subw         t6, a3, t1
                  remw         t2, sp, gp
                  remuw        t5, s6, s6
                  sllw         s9, zero, t4
                  remw         a4, s3, s8
                  srliw        a1, a5, 13
                  addiw        s1, gp, 334
                  divuw        s11, a5, a5
                  sraw         t3, a4, ra
                  divuw        s7, s2, t6
                  sraw         a7, a2, sp
                  remw         s11, t2, s0
                  mulw         a6, a2, t3
                  srliw        t6, tp, 30
                  subw         s11, t4, t4
                  srliw        s4, a2, 17
                  srliw        a1, s9, 17
                  addw         s1, ra, s0
                  srliw        t4, gp, 8
                  addw         t6, s4, gp
                  sraiw        a0, a3, 4
                  sllw         t1, sp, t6
                  subw         t0, s1, ra
                  addw         s1, zero, a6
                  addw         a6, t1, tp
                  remuw        t6, s4, s10
                  divw         s0, a6, t6
                  slliw        s4, a3, 19
                  divuw        a4, a0, s7
                  srlw         t4, a6, s10
                  sllw         s6, s7, ra
                  slliw        s1, t4, 31
                  divw         t6, t5, s8
                  addw         s0, a5, a6
                  srliw        a7, a3, 25
                  subw         gp, t1, a2
                  sllw         a3, tp, t5
                  srlw         a6, a3, t1
                  slliw        s11, s7, 13
                  divuw        a2, tp, a2
                  srlw         s9, a4, s0
                  remuw        t2, s11, s11
                  srlw         sp, gp, s3
                  sllw         a5, ra, a4
                  remw         t1, a6, a6
                  remuw        s1, a4, s9
                  sraiw        gp, a5, 13
                  divw         s7, a7, s7
                  sllw         ra, a1, s1
                  subw         s0, t1, s4
                  addw         s1, gp, t6
                  sraw         t6, zero, ra
                  mulw         t6, ra, tp
                  sraw         s5, s8, a2
                  sllw         t4, s8, s0
                  sraw         t1, t6, a1
                  divuw        ra, s8, a2
                  slliw        ra, sp, 11
                  remuw        t5, t5, s5
                  sraiw        a2, t4, 4
                  remw         s6, t5, t1
                  mulw         t4, t0, t5
                  addiw        ra, t6, 1679
                  divuw        s6, s5, t5
                  remw         a6, a4, s11
                  addw         s7, t1, sp
                  srlw         s7, a3, a1
                  srliw        ra, t6, 28
                  mulw         s2, s4, s1
                  subw         s9, tp, tp
                  divuw        t1, s7, t0
                  srliw        s9, s4, 10
                  slliw        s11, zero, 25
                  sraw         s1, a5, t2
                  sraiw        zero, t4, 16
                  mulw         s0, t5, a6
                  subw         a4, s7, a1
                  addiw        a6, a2, -10
                  srlw         s4, a1, gp
                  divw         gp, a7, s10
                  sraiw        s3, zero, 24
                  addw         ra, a2, t3
                  sllw         s4, t4, s9
                  srliw        a1, s3, 20
                  remw         t0, a5, t5
                  remw         s9, s10, a5
                  sraiw        s4, a7, 1
                  mulw         t4, t5, s3
                  mulw         t4, s0, a7
                  addw         s9, s11, a3
                  sraiw        a6, s2, 19
                  divw         a5, t5, a5
                  divw         t3, s10, a1
                  addiw        ra, t2, -1889
                  remw         a2, s11, gp
                  remuw        s0, t5, ra
                  divuw        s9, a3, t4
                  divuw        t2, s1, a6
                  remuw        zero, s10, s4
                  subw         t5, s6, s3
                  divuw        t2, a2, ra
                  sllw         t3, a7, a1
                  subw         s5, t3, t6
                  subw         ra, a4, s2
                  addiw        s11, s10, 1926
                  remuw        a0, s1, s4
                  sraw         s9, a5, a3
                  remuw        zero, s1, s1
                  slliw        a1, t0, 5
                  remw         s1, s0, a0
                  addiw        s6, sp, 1422
                  subw         s6, a4, zero
                  divw         s3, s9, s7
                  mulw         s2, sp, a3
                  sraw         a6, s7, s7
                  srlw         a0, a4, s11
                  addiw        t1, zero, -579
                  sraiw        sp, s4, 25
                  remuw        s7, ra, s4
                  slliw        s9, s3, 22
                  remw         s7, t4, t1
                  remuw        s1, t3, s2
                  srliw        t6, s6, 21
                  divw         a5, zero, s7
                  subw         s0, sp, a2
                  remw         s4, a1, t6
                  subw         s4, s6, t2
                  srliw        s2, t0, 30
                  addw         a2, s7, a1
                  subw         s9, s5, s9
                  subw         s2, s11, t4
                  divuw        s1, a5, s6
                  sraw         t1, a7, gp
                  addiw        a5, ra, 1453
                  la           s7, region_0+178 #start riscv_load_store_rand_instr_stream_0
                  subw         s1, s0, s6
                  lh           s3, 236(s7)
                  sb           t4, -173(s7)
                  sb           t0, 87(s7)
                  subw         s1, t0, a6
                  sb           s9, 141(s7)
                  lb           a3, -53(s7)
                  sllw         s0, a1, t5
                  remuw        s1, gp, s9
                  lbu          gp, -31(s7)
                  srliw        a6, t5, 25
                  sh           a0, 94(s7)
                  srliw        s11, t3, 4
                  addiw        s3, s0, 1606
                  lw           t4, -178(s7)
                  sw           a2, 114(s7)
                  lb           a6, -175(s7)
                  subw         a3, ra, s0
                  lb           t2, -47(s7)
                  mulw         s0, s2, t0
                  divuw        a2, s10, s8
                  sh           s0, -126(s7)
                  subw         t4, t0, a6
                  lhu          a6, 24(s7)
                  lh           t2, 104(s7)
                  ld           a7, 118(s7)
                  lw           a0, 42(s7)
                  slliw        a6, a7, 22
                  lbu          zero, 205(s7)
                  lbu          t1, 124(s7)
                  lh           s6, 74(s7)
                  mulw         a4, s9, a1
                  lb           s2, 205(s7)
                  lh           s1, 66(s7)
                  lh           t1, -136(s7)
                  lb           a2, 138(s7)
                  lhu          sp, -88(s7)
                  lbu          a1, 106(s7)
                  lwu          s1, -130(s7)
                  addiw        t5, gp, 1229
                  lbu          s1, 69(s7)
                  srlw         s1, ra, s4
                  sh           t6, 80(s7)
                  lw           s4, -170(s7) #end riscv_load_store_rand_instr_stream_0
                  mulw         a2, s1, s5
                  divuw        a2, s3, gp
                  srliw        s9, a1, 14
                  subw         ra, s4, zero
                  slliw        a2, s8, 5
                  subw         zero, a7, s1
                  divuw        a4, ra, a1
                  slliw        t3, t6, 13
                  subw         a7, tp, a5
                  remuw        a6, ra, a4
                  divuw        t0, a1, a1
                  subw         sp, s7, ra
                  slliw        a4, t1, 21
                  divuw        s9, s2, a4
                  remuw        sp, s3, gp
                  slliw        t1, t0, 22
                  srlw         t4, t5, s2
                  slliw        ra, s2, 3
                  sraw         a2, a6, s11
                  srliw        s3, zero, 23
                  subw         a3, s11, s2
                  mulw         t6, ra, a6
                  sraw         t0, s7, s9
                  remw         s11, ra, t3
                  subw         a1, a5, gp
                  sraw         t6, a2, sp
                  remw         t0, t3, t2
                  addw         s5, t3, a0
                  addw         t5, zero, a7
                  addw         s7, t1, a7
                  srliw        sp, sp, 28
                  remuw        s1, t2, s3
                  divuw        ra, t1, t3
                  addiw        t6, s10, -1296
                  slliw        t0, s9, 13
                  srlw         t5, s11, ra
                  addiw        gp, a0, 839
                  sraw         a4, t5, gp
                  sraiw        t0, a2, 25
                  addw         s5, s7, s8
                  srliw        s2, t0, 10
                  srliw        s1, s5, 11
                  subw         t1, s6, s5
                  addiw        a7, a4, -1053
                  sllw         s5, s5, t3
                  sraiw        gp, s0, 9
                  mulw         zero, s2, a0
                  addiw        s6, a6, 419
                  addiw        a2, a5, -1430
                  divuw        t5, t5, s1
                  subw         s4, t4, a3
                  addw         s6, t1, t1
                  addiw        s5, s8, -492
                  subw         t5, s7, t5
                  sllw         t5, a6, s4
                  addiw        a0, s5, -106
                  addiw        t5, t3, -1006
                  divw         a6, a5, a4
                  sllw         s3, s11, s10
                  remw         a1, s9, a1
                  mulw         a4, a6, s1
                  remw         t4, a1, s4
                  srlw         t5, s4, s11
                  addiw        s0, ra, 1951
                  remuw        a4, zero, s6
                  remw         s4, s0, a3
                  sraw         a0, s4, s11
                  srlw         s0, s4, t6
                  remw         t6, s6, s8
                  sraw         a7, a7, s8
                  srlw         a2, zero, zero
                  sraw         sp, a7, t1
                  addw         ra, a5, s9
                  remuw        t3, s11, a4
                  mulw         t0, s0, s3
                  sllw         t6, t4, ra
                  subw         sp, s9, t2
                  divuw        t1, t6, s10
                  mulw         zero, s4, t6
                  sraw         t0, s4, a3
                  sraw         s1, s7, s7
                  sraiw        sp, a2, 28
                  divuw        t4, a5, s5
                  sllw         s5, t1, s0
                  sraiw        a3, gp, 17
                  srliw        s1, t5, 1
                  addiw        s7, t5, 1678
                  mulw         a7, a3, a6
                  srliw        t4, a1, 13
                  slliw        ra, s2, 5
                  sraw         t4, s1, s5
                  slliw        a5, s3, 10
                  sraiw        ra, s5, 15
                  remuw        t2, s9, a2
                  slliw        a3, t5, 15
                  subw         a6, s7, zero
                  srlw         t3, a6, s7
                  remw         a2, a5, t2
                  la           s0, region_1+1992 #start riscv_hazard_instr_stream_0
                  lb           s2, -241(s0)
                  lbu          s5, -70(s0)
                  sb           t3, -75(s0)
                  slliw        a4, a4, 13
                  lb           a4, -153(s0)
                  lb           s2, -13(s0)
                  remw         a5, s2, s5
                  sllw         a5, s2, s5
                  srliw        t5, s2, 7
                  lb           a5, -82(s0)
                  divuw        s5, a5, s5
                  sb           t3, -123(s0)
                  subw         t5, a4, s5
                  sraw         t5, a4, t5
                  slliw        t3, t3, 16
                  sraiw        s5, t3, 27
                  sb           t5, 3(s0)
                  addiw        s5, t3, -167
                  divuw        a4, a4, a4
                  sllw         s2, t5, s2
                  lb           a4, -39(s0)
                  lb           s2, -3(s0)
                  slliw        t3, s5, 30
                  lb           a4, -111(s0)
                  sw           a4, -24(s0)
                  lbu          a5, -217(s0)
                  remuw        a5, a5, s2
                  lbu          t3, 0(s0)
                  sw           t3, -180(s0)
                  sllw         t5, s2, a4
                  lh           a4, -102(s0)
                  srliw        t5, s5, 4
                  slliw        s5, t5, 19
                  sb           a5, -197(s0)
                  addiw        s2, t5, 1007
                  sraw         a4, t3, s5
                  sraw         t5, s5, t5
                  remuw        a5, s5, t5
                  divw         t5, s5, t3
                  sh           t3, -10(s0)
                  mulw         t5, s2, a4
                  sb           a5, -3(s0)
                  sb           s5, -253(s0)
                  addiw        a4, s2, -1562
                  lbu          s2, -244(s0)
                  remw         a4, s5, a5
                  sb           t3, -157(s0)
                  sb           t5, -47(s0)
                  slliw        a5, t3, 1
                  sb           a5, -209(s0)
                  addiw        s2, t3, -1110
                  lbu          t5, -117(s0)
                  sraw         t5, a4, s2
                  lw           a4, -240(s0)
                  lhu          s5, -66(s0)
                  sb           t5, -180(s0) #end riscv_hazard_instr_stream_0
                  addiw        a1, s1, -294
                  mulw         a4, sp, t6
                  srliw        s0, s7, 11
                  addw         t3, a5, s5
                  remw         s9, a4, a6
                  divuw        t4, s3, s1
                  sllw         t4, s8, s0
                  srliw        a1, s6, 14
                  sraiw        s2, s0, 11
                  remuw        t0, s4, a7
                  remuw        a7, t2, t4
                  subw         gp, t6, tp
                  srlw         sp, gp, t6
                  sllw         t2, a4, s7
                  sraiw        s0, a2, 4
                  subw         t4, t6, gp
                  sraw         s9, t4, a7
                  addiw        s0, s4, 1763
                  sllw         a2, a2, a2
                  sraiw        s5, s4, 28
                  remw         s3, s9, t0
                  subw         t1, a6, t0
                  mulw         s7, s1, s2
                  mulw         s6, t4, t2
                  divuw        a0, a1, gp
                  addw         s9, s7, s5
                  srlw         t2, a5, a2
                  addw         a3, zero, t5
                  addiw        s4, a5, 1457
                  srliw        t6, s9, 5
                  srlw         s9, ra, sp
                  addw         t5, a4, s5
                  sraiw        t5, ra, 4
                  slliw        t4, s6, 20
                  divw         t4, s0, s2
                  addw         a6, s0, s3
                  divuw        a6, t6, a4
                  sraiw        s0, s6, 27
                  sllw         t4, sp, gp
                  srliw        a4, s10, 14
                  sraw         a1, a0, s8
                  divw         a4, s10, a6
                  subw         t5, a7, s2
                  srliw        t4, zero, 22
                  mulw         s9, t4, a7
                  sraiw        a3, t6, 10
                  srlw         s4, s7, a3
                  sraw         t2, ra, a2
                  remw         t2, t2, s11
                  slliw        a6, t2, 30
                  mulw         s6, a0, t6
                  sllw         t3, a2, ra
                  sraiw        s0, t1, 22
                  mulw         s3, s1, t4
                  mulw         zero, a3, t4
                  remw         s4, a3, a4
                  remw         a7, ra, a3
                  divw         s4, a0, s0
                  subw         a1, a3, s0
                  la           sp, region_1+1278 #start riscv_load_store_rand_instr_stream_23
                  lbu          t4, 10(sp)
                  srliw        a4, s4, 13
                  lb           a2, 15(sp)
                  lb           gp, 7(sp)
                  sb           a5, -15(sp)
                  sllw         t4, s10, a4
                  sraiw        a4, a6, 10
                  slliw        s5, a4, 27
                  lbu          t0, 5(sp)
                  sb           s9, -3(sp)
                  srlw         s0, s6, s2
                  remuw        t3, a4, a1
                  remuw        a6, a5, a5
                  srlw         ra, a0, gp
                  sraiw        s7, a4, 19
                  lhu          zero, -6(sp)
                  lbu          s11, -5(sp)
                  lbu          a5, -7(sp)
                  divw         s11, t3, sp
                  sraiw        a5, s8, 29
                  divw         t4, s8, tp
                  mulw         t2, zero, sp
                  addiw        t4, t0, -892
                  remuw        zero, s7, a1
                  subw         a2, a5, s1
                  lh           t1, 4(sp)
                  lb           s9, -3(sp) #end riscv_load_store_rand_instr_stream_23
                  remw         a4, t5, t4
                  srliw        a5, t3, 31
                  sraiw        t2, s4, 20
                  addw         zero, a1, gp
                  subw         t1, s10, t4
                  divuw        t3, a7, a6
                  sraiw        s9, s3, 30
                  srliw        s2, s7, 24
                  addiw        t3, sp, -1613
                  sraw         t3, t1, a7
                  sllw         a7, t2, t0
                  remw         s5, tp, a2
                  divw         t3, zero, t5
                  subw         zero, t4, t5
                  sraiw        s2, a3, 25
                  divuw        gp, s10, t0
                  divuw        s5, s2, s6
                  mulw         s6, s4, a0
                  sllw         s9, a7, t0
                  slliw        a6, s2, 29
                  sraiw        sp, gp, 30
                  remw         s5, a2, s5
                  divw         t0, a4, a5
                  sraw         a4, t6, zero
                  remuw        a5, s5, t6
                  divw         t2, s3, a0
                  mulw         s0, tp, s8
                  sllw         t4, s7, t5
                  addiw        s7, zero, -905
                  addiw        a4, t2, -741
                  srliw        gp, s1, 4
                  sraiw        s6, a6, 1
                  addiw        t3, a2, -216
                  sllw         s7, s11, ra
                  remuw        s6, t6, t5
                  divw         s4, s9, zero
                  sraw         a3, s0, s7
                  sllw         s3, gp, t5
                  srliw        a1, a2, 0
                  remuw        a4, t6, s1
                  remuw        sp, a3, s6
                  subw         t2, ra, a4
                  remuw        zero, t0, ra
                  addw         s5, t6, tp
                  subw         zero, s8, t2
                  addiw        a5, t6, 1445
                  srlw         a0, sp, s1
                  remuw        t0, t4, t2
                  srliw        s3, a2, 17
                  remuw        t2, s8, s11
                  srlw         t0, a5, a2
                  mulw         s9, s8, a6
                  divuw        gp, a2, t5
                  sraw         ra, a4, t3
                  slliw        t1, tp, 29
                  remuw        a2, t5, s4
                  slliw        a6, s10, 18
                  srliw        s5, t5, 2
                  sraiw        a6, s10, 5
                  remuw        s11, s5, t1
                  remw         a1, s8, gp
                  divuw        s4, a1, s4
                  sraw         zero, s2, t2
                  subw         t4, s9, a2
                  srlw         t1, t2, sp
                  sraw         t3, t2, a4
                  remw         s7, t5, t4
                  subw         a3, s5, s5
                  srlw         s6, t1, a4
                  addiw        a6, sp, -1792
                  srlw         s11, s7, a1
                  sraiw        s11, a1, 13
                  divuw        s5, a5, t1
                  divuw        s3, t2, tp
                  srlw         a7, tp, ra
                  mulw         t3, s4, a4
                  sraw         s9, ra, a4
                  addiw        a7, t3, -1291
                  remuw        t5, s9, a4
                  srlw         s4, s5, a4
                  slliw        a7, s3, 30
                  srlw         s2, t0, tp
                  sraiw        ra, a4, 27
                  srliw        gp, s2, 6
                  remw         t1, a0, gp
                  sraw         zero, s10, a7
                  remw         t6, ra, s1
                  slliw        s0, t1, 31
                  sllw         t3, t2, gp
                  divw         a7, s10, s6
                  remuw        t3, s4, t0
                  subw         t3, s0, s5
                  slliw        s7, s5, 30
                  sllw         t1, a3, ra
                  srliw        a6, t6, 2
                  srliw        ra, s9, 27
                  sraw         ra, a4, s8
                  mulw         gp, s10, gp
                  sraiw        a7, s5, 25
                  subw         a3, s4, gp
                  sllw         t5, t0, a1
                  divw         a5, s7, t0
                  sllw         s2, s2, s3
                  divuw        sp, a1, t4
                  subw         t3, ra, gp
                  subw         s7, a0, s4
                  sraw         a1, a2, t5
                  divuw        a5, t1, t5
                  sllw         t5, t1, s7
                  sraw         s5, t1, s7
                  sraiw        a7, s11, 12
                  addw         a7, a5, a1
                  addiw        s2, a4, -1162
                  sraw         s9, t0, a3
                  srlw         s11, s1, a3
                  subw         t2, t0, ra
                  sraiw        gp, s0, 20
                  sllw         a5, a5, t0
                  remw         t3, s4, a2
                  sllw         a6, zero, s0
                  sllw         zero, t2, a5
                  addw         t5, ra, a5
                  subw         t5, a5, a7
                  srliw        s3, ra, 0
                  sraiw        sp, s1, 8
                  subw         s11, gp, t3
                  addiw        a6, t6, 1941
                  sraiw        a4, a7, 22
                  addw         ra, s7, s5
                  srliw        a4, t0, 16
                  remuw        s5, s9, s7
                  srlw         s0, s11, a2
                  sraw         t0, s8, ra
                  addiw        zero, s1, -1239
                  remw         s9, gp, s7
                  srliw        t2, s1, 0
                  slliw        a1, sp, 26
                  slliw        a4, a2, 6
                  divw         t4, gp, t3
                  slliw        t5, s8, 24
                  sraw         s2, tp, t5
                  mulw         s2, s3, s2
                  remw         t1, t3, zero
                  sraiw        t0, s5, 16
                  addw         t2, t1, sp
                  divw         s11, s6, s3
                  sllw         s0, t2, a3
                  divw         t4, s6, s3
                  sraiw        sp, a7, 31
                  sraw         s3, s0, s11
                  sllw         a4, t2, t1
                  addiw        s7, s11, 682
                  divw         s3, s4, t3
                  divuw        t4, t4, a7
                  srliw        s0, s9, 10
                  addiw        zero, a4, 97
                  addiw        a0, a4, 1534
                  divuw        t2, a0, zero
                  srliw        sp, a7, 27
                  remw         s9, s10, zero
                  mulw         a0, a7, s6
                  srliw        a4, s7, 26
                  srliw        s4, zero, 28
                  addw         a0, t4, s6
                  slliw        t2, s7, 8
                  slliw        a2, a0, 4
                  remw         t4, gp, s0
                  slliw        ra, s8, 14
                  sllw         t1, gp, s7
                  srlw         s6, zero, a0
                  sllw         s5, s6, s4
                  srliw        a5, ra, 31
                  mulw         t5, s2, t4
                  divw         s2, a0, t4
                  sraw         s2, t5, s6
                  mulw         t5, zero, zero
                  addw         s3, s10, t3
                  srliw        s4, a7, 20
                  slliw        s2, s9, 14
                  sllw         t4, a0, s4
                  subw         s5, s6, t1
                  sraw         t3, s3, t1
                  srliw        s9, a0, 8
                  divuw        t4, a7, sp
                  srliw        t0, t2, 6
                  addw         s7, a3, sp
                  mulw         t3, t3, a4
                  subw         a7, a3, a1
                  addw         s7, s5, sp
                  srlw         sp, s11, s11
                  divw         ra, zero, s3
                  divuw        s4, s5, t4
                  sllw         a7, a7, s6
                  sraiw        s5, s5, 17
                  addiw        s0, s3, -1179
                  remuw        t4, zero, zero
                  divuw        ra, a6, gp
                  mulw         s7, a0, tp
                  srliw        s3, a4, 3
                  sraw         ra, a1, a6
                  srlw         s5, a6, s5
                  slliw        ra, a4, 3
                  divw         s2, a4, gp
                  srlw         zero, a2, zero
                  divuw        t3, s0, t2
                  remuw        t4, a5, a4
                  srlw         zero, s5, gp
                  slliw        s1, a0, 20
                  mulw         sp, sp, t3
                  addiw        s9, s11, 857
                  divuw        s0, s5, t3
                  addiw        gp, s8, 1131
                  mulw         s5, a6, s7
                  slliw        s11, zero, 1
                  remw         s9, a1, t5
                  mulw         s7, s11, a7
                  srlw         a4, s1, sp
                  srliw        t1, a0, 20
                  addiw        a4, gp, -559
                  addw         t6, s8, a3
                  subw         t6, t5, t5
                  sraw         t0, s0, a2
                  divuw        a6, t0, gp
                  srliw        t6, a2, 30
                  sraw         t3, t0, t4
                  addw         t3, s5, a5
                  addw         a7, t2, zero
                  divuw        zero, s2, s7
                  srlw         t2, a5, t0
                  sraiw        s0, s5, 4
                  divw         t6, a1, a5
                  remw         t1, a0, s4
                  subw         a0, t2, s7
                  remuw        t3, a5, a7
                  remuw        t1, t0, zero
                  addw         t0, tp, sp
                  slliw        s9, a4, 18
                  addiw        a6, s7, -1919
                  sraw         ra, s11, t6
                  mulw         a5, a5, tp
                  remw         zero, t4, s3
                  addw         s1, sp, t1
                  mulw         t6, sp, a1
                  remw         gp, a7, s8
                  sraiw        t4, s4, 4
                  subw         a1, a6, a4
                  divuw        t4, s0, s10
                  sllw         t2, t0, s1
                  srlw         t4, a5, t6
                  addiw        s9, s1, -907
                  slliw        s2, a3, 8
                  la           a4, amo_0+8 #start riscv_amo_instr_stream_3
                  amoor.d.rl    t4, s8, (a4)
                  amoor.d.rl    t1, t5, (a4) #end riscv_amo_instr_stream_3
                  divw         zero, s11, s11
                  divuw        a4, a4, t3
                  sraiw        t0, s7, 24
                  sllw         s6, s1, gp
                  sllw         sp, s11, s8
                  srlw         s2, s4, s3
                  slliw        a1, a0, 31
                  slliw        s0, a6, 9
                  sraiw        a0, zero, 26
                  sraw         s3, t6, t0
                  divuw        gp, t1, t6
                  la           s6, region_1+363 #start load_store_instr_stream_1
                  lb           s7, 4(s6)
                  la           t6, region_1+1059 #start load_store_instr_stream_0
                  lbu          a1, 16(s6)
                  sh           t5, -361(t6)
                  lhu          t4, 545(t6)
                  lw           ra, 73(t6)
                  sb           sp, 16(s6)
                  sb           sp, -809(t6)
                  lhu          a0, 11(s6)
                  sb           a5, -515(t6)
                  lhu          s3, 13(s6)
                  lbu          t5, -9(s6) #end load_store_instr_stream_1
                  sb           t1, 443(t6)
                  lbu          s7, 638(t6)
                  lh           t5, -1005(t6)
                  lbu          zero, -980(t6) #end load_store_instr_stream_0
                  srliw        a1, s1, 4
                  slliw        gp, s1, 29
                  mulw         s3, s2, s10
                  divuw        t4, t4, ra
                  divw         s3, s3, a0
                  divw         s1, ra, t6
                  sraiw        a1, s3, 21
                  divuw        s0, a0, a4
                  subw         a6, s6, s4
                  sraw         a7, ra, t3
                  mulw         a4, zero, t3
                  srlw         s2, tp, sp
                  srlw         a0, s3, s0
                  addiw        gp, gp, -1367
                  srliw        s5, tp, 7
                  remuw        s0, s10, a1
                  mulw         s7, t2, t6
                  sraiw        zero, s2, 0
                  sraw         t4, s9, s6
                  sllw         t4, zero, a4
                  remw         sp, s2, s8
                  sraw         ra, s9, a7
                  subw         a6, s4, s5
                  divw         s2, sp, ra
                  divw         t2, a7, s0
                  srliw        zero, s0, 2
                  addw         s0, t5, s9
                  divw         t2, a7, t0
                  srliw        gp, s7, 23
                  subw         a7, s3, gp
                  addw         a2, s6, t1
                  divw         s6, t3, t2
                  srlw         a2, s10, t2
                  remuw        a7, s6, s11
                  addiw        a5, t2, 192
                  addw         s9, t1, zero
                  remw         sp, a6, s6
                  addw         a5, s5, s9
                  divw         s1, s6, t5
                  sllw         a6, tp, a6
                  addw         s9, zero, s3
                  srliw        a7, s1, 24
                  sraw         s2, a4, t6
                  sraiw        s4, s9, 2
                  sraiw        s7, tp, 1
                  srlw         t1, s6, ra
                  sraiw        s2, s8, 2
                  srlw         a0, a0, a7
                  srlw         a4, a4, t6
                  divuw        t3, s1, s6
                  sraw         gp, a5, s0
                  addw         s6, s1, sp
                  addw         t5, a2, s6
                  sraiw        ra, sp, 7
                  slliw        s0, a4, 23
                  sraiw        t2, a6, 20
                  mulw         a7, a4, t2
                  srlw         t0, t3, s1
                  addiw        s3, a0, -1907
                  addiw        t2, ra, 1635
                  sraiw        a0, a2, 3
                  sraw         a2, a4, a2
                  slliw        a1, zero, 30
                  addw         a4, t6, a7
                  divw         s6, s11, t3
                  addw         a3, a0, t1
                  subw         s3, t4, s0
                  srliw        s5, t3, 11
                  sraw         zero, s2, s8
                  srlw         t2, a4, s9
                  addw         a2, a4, s7
                  sraiw        a0, s9, 9
                  divuw        a2, s11, a3
                  sraiw        s5, s2, 31
                  addiw        sp, sp, -1714
                  divw         gp, a0, a4
                  remuw        t4, a7, t0
                  divw         a3, a5, s8
                  addw         a3, s11, t1
                  divw         ra, s0, a0
                  sraw         a5, s3, s1
                  divuw        a2, t0, s9
                  sraw         s3, a5, a3
                  remuw        s0, a1, s11
                  mulw         s2, s2, t1
                  slliw        a1, a7, 7
                  sraiw        s9, gp, 3
                  sraw         s0, s0, t0
                  remuw        s2, t6, a4
                  mulw         sp, a2, s9
                  addiw        a3, t2, 962
                  slliw        a6, s11, 8
                  addiw        s3, s9, -16
                  divw         a3, s7, s6
                  sraw         a2, a1, t4
                  subw         s3, s10, t6
                  divuw        t5, zero, s3
                  mulw         s0, s3, s1
                  addiw        a4, s10, -1271
                  divw         s5, s1, t1
                  remuw        t4, t1, gp
                  remuw        s6, t1, t1
                  slliw        t1, s9, 0
                  subw         a7, s4, zero
                  remw         s11, s4, s10
                  addw         s1, a4, t0
                  sraw         s7, s6, t6
                  sraiw        s2, t0, 18
                  mulw         a7, s4, a3
                  srliw        s7, zero, 20
                  divuw        s0, s6, s10
                  addw         t1, a1, a5
                  remuw        t1, s2, s2
                  slliw        a3, a4, 4
                  addw         t1, s2, a2
                  subw         s0, s1, t6
                  divw         a5, t6, s6
                  sraw         a3, a5, s6
                  divuw        s5, s0, a7
                  remuw        s2, t4, a1
                  remuw        zero, t5, sp
                  mulw         t2, zero, t4
                  sraiw        a4, a3, 11
                  remuw        s9, a0, zero
                  subw         t0, t4, t2
                  srlw         a1, zero, s1
                  sraw         s5, s7, s4
                  addiw        s3, s6, 310
                  subw         s6, a3, s9
                  slliw        s3, t1, 11
                  subw         s7, t6, t3
                  addw         a0, t2, s2
                  sraw         s4, s9, sp
                  slliw        s9, a7, 8
                  divw         sp, a5, t0
                  remw         s7, a3, a7
                  divuw        t1, s7, s9
                  divw         t3, s7, t3
                  remuw        t4, s8, t3
                  slliw        a4, a3, 9
                  subw         s7, s9, t2
                  remw         sp, s11, a3
                  addw         sp, s6, t6
                  remuw        t5, t1, t2
                  srliw        s4, s7, 6
                  sraiw        a4, sp, 26
                  slliw        a0, a2, 16
                  srliw        s3, s10, 15
                  subw         a7, s10, s8
                  addw         t4, sp, s0
                  sraw         t1, a6, a5
                  slliw        a1, s8, 27
                  addiw        s1, sp, -1462
                  mulw         t5, a4, a5
                  sllw         t4, t3, s0
                  divuw        a1, t4, zero
                  subw         s4, s10, t5
                  divuw        gp, a4, a3
                  addw         t1, s7, t3
                  sllw         s6, zero, s11
                  addw         t5, s2, sp
                  sraw         a4, s3, s6
                  subw         a0, s1, s1
                  remw         s5, a4, s5
                  sllw         t2, s4, t5
                  addiw        a3, s4, -1282
                  subw         s6, s9, s1
                  sraw         gp, t5, s0
                  divw         a0, t3, s3
                  la           s9, region_1+586 #start riscv_hazard_instr_stream_3
                  srlw         s0, a5, a4
                  lb           s6, 28(s9)
                  addw         s1, a5, a5
                  slliw        a4, a4, 23
                  addw         s1, a5, a5
                  lbu          s0, -37(s9)
                  sraw         a4, s1, s1
                  sb           a4, -43(s9)
                  lh           s6, -14(s9)
                  lbu          s0, 7(s9)
                  divw         s0, a5, a5
                  lhu          a5, 50(s9)
                  lhu          a4, -56(s9)
                  remw         s1, a4, s1
                  divuw        s1, s1, s0
                  sraw         s1, s7, s0
                  remuw        a5, s7, s0
                  srlw         a5, s7, s6
                  sh           a4, 28(s9)
                  lbu          s1, 57(s9)
                  addw         s0, a5, s0
                  sb           s6, -15(s9)
                  sb           s7, 5(s9)
                  sraiw        s7, s7, 21
                  subw         a4, a4, s0
                  mulw         a5, s1, a5
                  lb           s7, -60(s9)
                  addiw        s1, s0, 652
                  divuw        a5, a5, s0
                  remuw        s0, s7, s6
                  lbu          s0, -34(s9)
                  lh           s7, -36(s9)
                  sb           a5, -32(s9)
                  srlw         a4, s6, s1
                  sb           s1, -26(s9)
                  lbu          s1, -55(s9)
                  lhu          a4, 58(s9)
                  lbu          a4, -32(s9)
                  sllw         s0, s6, a4
                  divw         s1, a4, a5
                  lb           s1, 56(s9)
                  divuw        a4, s7, s1
                  sb           s0, 12(s9)
                  divw         s0, s6, s6
                  sllw         a4, s6, a5
                  sb           a4, -39(s9)
                  lw           s1, 22(s9) #end riscv_hazard_instr_stream_3
                  remw         gp, a2, a3
                  srlw         a2, a3, sp
                  subw         t6, t5, a6
                  addiw        a7, a1, 1970
                  sraw         t1, sp, t4
                  remuw        a4, s1, a4
                  addiw        s3, t2, 2016
                  srlw         gp, s5, t0
                  srlw         a2, a5, s3
                  sraw         ra, a4, s3
                  divw         s3, t2, s8
                  divuw        t2, zero, a3
                  sllw         a4, sp, gp
                  srlw         s6, a5, s0
                  addw         s6, sp, s2
                  divuw        s7, a7, sp
                  remw         zero, a4, t5
                  slliw        t5, a2, 8
                  addw         t4, t4, t1
                  addw         sp, s3, t6
                  srliw        sp, ra, 13
                  divw         s9, t4, t5
                  remuw        s7, s4, t1
                  subw         s2, a4, a3
                  srlw         t5, s4, a7
                  remw         s4, s11, gp
                  srliw        t0, t1, 6
                  remuw        a1, t2, t4
                  srliw        a5, tp, 11
                  addw         s3, sp, ra
                  slliw        s0, s6, 16
                  remw         a2, ra, a7
                  remw         a3, s1, s5
                  addiw        s1, tp, 1887
                  subw         s0, t5, ra
                  remw         a1, s6, s4
                  slliw        t1, s11, 13
                  remw         s7, s2, t1
                  remuw        a5, t6, s6
                  divuw        sp, s6, s5
                  sraw         s11, s7, s7
                  remw         s7, s6, s7
                  addw         a1, gp, a6
                  addiw        ra, s8, 1229
                  remw         s7, s1, sp
                  mulw         t2, gp, tp
                  sllw         a7, t2, s6
                  addw         s5, s5, s0
                  divw         t3, s8, s6
                  remw         t6, t4, s9
                  sllw         s0, t4, t0
                  divuw        s9, zero, s2
                  sraw         t3, gp, s8
                  remuw        s6, a7, s11
                  sraiw        t5, a1, 18
                  sraw         gp, t0, s7
                  sraiw        t6, s4, 16
                  slliw        s4, a5, 30
                  sraiw        s4, t4, 27
                  slliw        s1, s3, 16
                  slliw        s11, s1, 9
                  sraw         s2, zero, t0
                  srliw        s0, zero, 13
                  subw         t3, t6, t4
                  sraiw        s1, s0, 17
                  addiw        t1, t2, -1744
                  remuw        sp, a0, ra
                  addw         t4, sp, t5
                  addw         a0, a3, t5
                  divw         a1, s5, a1
                  mulw         s11, tp, s4
                  divw         t4, tp, t6
                  slliw        s6, zero, 29
                  remw         s11, s10, a6
                  remuw        t6, t1, s10
                  mulw         t5, a2, gp
                  sllw         gp, a2, t6
                  sraiw        a3, s7, 23
                  addw         s4, a7, t3
                  remw         t6, a1, s8
                  subw         a5, s6, a7
                  mulw         ra, s2, t1
                  mulw         s0, a6, t1
                  remw         a1, s1, ra
                  addw         a4, s11, t3
                  mulw         zero, zero, t5
                  divw         t4, a2, s8
                  mulw         a3, sp, s6
                  addiw        s0, s7, 1177
                  sllw         s5, t3, s8
                  mulw         s2, a7, a0
                  srlw         t0, a3, t4
                  slliw        s9, t1, 30
                  divw         a5, s4, sp
                  sllw         sp, sp, t1
                  srlw         t3, s3, a5
                  subw         a6, s6, ra
                  addiw        a2, t3, -521
                  addw         s5, t2, a3
                  remuw        t0, a5, s5
                  remw         a3, s1, a7
                  srliw        t6, a1, 30
                  sllw         a4, t1, t0
                  sllw         s7, a1, a0
                  remuw        zero, a1, s0
                  srliw        a3, s10, 20
                  slliw        a6, tp, 24
                  remuw        t3, t6, s8
                  mulw         a7, t6, gp
                  divuw        a3, a7, t2
                  divuw        t5, s2, a2
                  srlw         t6, s2, tp
                  srliw        s1, s11, 17
                  divuw        s4, s7, s8
                  sraiw        s9, tp, 3
                  mulw         a5, t4, a5
                  remw         s5, t4, a0
                  subw         s0, a3, sp
                  sllw         s0, zero, gp
                  srliw        s1, t1, 8
                  addiw        t1, zero, 259
                  addiw        s5, a6, 26
                  divw         a2, tp, s8
                  remuw        sp, t5, s11
                  addw         s1, a0, s1
                  srlw         zero, s2, a1
                  addw         ra, ra, s8
                  srlw         s11, a3, s3
                  sraw         ra, a7, s6
                  remw         t5, t2, s4
                  srliw        t1, sp, 10
                  sraiw        t3, s0, 4
                  sllw         a1, s3, tp
                  sraiw        s7, sp, 17
                  sraw         s7, a3, a7
                  sraw         a7, t1, t4
                  sllw         a0, s0, t2
                  remw         t6, s11, t3
                  srliw        s5, t6, 31
                  sraw         t4, zero, t4
                  divw         t0, s7, a4
                  subw         s0, s7, t3
                  divuw        zero, t4, a2
                  mulw         s9, a7, s3
                  sraiw        a0, s8, 6
                  addiw        t2, s5, -40
                  srlw         s9, s7, s4
                  addiw        a0, s9, -490
                  sraiw        t1, sp, 25
                  sraw         s9, s5, s6
                  sllw         t0, ra, s4
                  remw         s11, s9, t6
                  sllw         ra, sp, s6
                  addiw        t3, t0, -307
                  remw         t0, a6, ra
                  srliw        s11, a4, 20
                  divuw        s11, a1, s6
                  subw         sp, zero, t6
                  sraiw        s7, t5, 30
                  remw         a6, a4, t5
                  addw         t1, s9, s7
                  divw         sp, a7, gp
                  remw         s5, t3, a0
                  sllw         s9, t5, gp
                  divw         a4, s3, s6
                  remw         a0, a6, a0
                  mulw         s11, s4, s5
                  sraw         a7, s0, a7
                  remuw        t3, s1, s5
                  addw         t5, t0, a4
                  slliw        a7, t2, 17
                  sllw         t4, s9, s8
                  addw         s9, t6, s2
                  divuw        gp, s9, s7
                  divw         a6, s0, t0
                  srliw        a2, a3, 18
                  addiw        gp, sp, -1842
                  srliw        s4, ra, 30
                  addiw        a3, t0, -1445
                  srliw        t5, a6, 16
                  mulw         s11, s2, s8
                  sllw         a2, sp, a5
                  sraiw        t6, s5, 6
                  slliw        a5, t3, 19
                  sllw         s5, s3, t5
                  addiw        s9, s5, 1270
                  sraiw        a7, t6, 0
                  sllw         a6, s11, a2
                  sllw         t1, a0, gp
                  srlw         t5, t5, a7
                  divuw        a5, t5, t3
                  slliw        s9, s10, 4
                  remw         s6, s6, zero
                  addiw        s4, s5, 1314
                  remuw        t3, a3, a7
                  addw         t0, s5, t6
                  remuw        ra, t2, a2
                  sraiw        gp, a7, 16
                  subw         a0, t4, gp
                  remuw        s9, t0, t6
                  slliw        s2, a6, 15
                  sraiw        t5, a4, 25
                  divuw        s0, s7, s7
                  sllw         sp, t5, a4
                  slliw        s7, s10, 22
                  srliw        t3, a6, 0
                  remuw        t3, sp, a6
                  addiw        s7, a0, -1212
                  addiw        s11, ra, 1236
                  remuw        s5, ra, tp
                  addiw        s6, s1, 1720
                  subw         s4, a4, a2
                  divw         t3, ra, s0
                  mulw         gp, s11, tp
                  slliw        zero, s8, 10
                  divw         a4, a0, t4
                  sraiw        a3, s9, 28
                  addiw        s0, gp, 596
                  sraw         zero, s3, zero
                  remuw        t0, gp, s5
                  sraw         s0, ra, t0
                  addw         ra, zero, a1
                  slliw        a2, s10, 25
                  divuw        a5, t1, s7
                  divw         s11, s3, s0
                  srlw         zero, a1, s1
                  divw         a4, a5, t5
                  divw         t1, gp, s3
                  mulw         t3, s5, s7
                  sraiw        s5, ra, 3
                  srliw        ra, a6, 2
                  divw         a1, a6, s4
                  srliw        t1, a6, 5
                  sllw         t5, s4, gp
                  divuw        s4, tp, s2
                  divw         a3, s0, s5
                  srlw         s11, a0, t4
                  divuw        t6, tp, a7
                  remw         a1, s6, a4
                  remw         t6, gp, sp
                  mulw         a6, a0, a2
                  slliw        s1, tp, 6
                  subw         zero, a1, s3
                  remw         s9, s9, s1
                  mulw         t3, s1, s11
                  sraw         a6, s10, s1
                  srlw         s9, s5, s0
                  remuw        s1, s5, t6
                  addiw        s4, s6, 1101
                  sraw         gp, a6, s3
                  remuw        s1, t2, s7
                  srliw        ra, a7, 25
                  divuw        s4, a0, t4
                  sllw         t5, s1, t2
                  divuw        s0, a1, s10
                  divuw        s6, t2, a0
                  addiw        s4, a6, 1157
                  remuw        a5, s7, sp
                  divuw        s0, t6, s9
                  divw         a3, tp, s0
                  subw         a3, a5, gp
                  mulw         s9, t5, tp
                  mulw         a1, s10, s0
                  srlw         s6, t6, s11
                  remuw        s0, s11, t6
                  slliw        s3, t1, 19
                  remw         t2, s11, s0
                  sllw         s2, a2, t4
                  remw         a0, s10, s8
                  mulw         s9, a5, a0
                  sllw         t2, a2, a1
                  divw         ra, s9, s4
                  srliw        s5, t2, 6
                  divw         s5, t3, t2
                  sraw         a0, t1, t4
                  srlw         a1, s7, t4
                  remw         t6, gp, s0
                  remw         t6, t2, t1
                  divuw        t0, a7, s11
                  remw         gp, t3, gp
                  slliw        s6, tp, 26
                  divw         s9, ra, s6
                  divw         t4, s3, s8
                  sllw         a0, t4, s7
                  subw         s2, s5, a4
                  srliw        s0, s5, 22
                  sraiw        t5, s4, 16
                  addiw        s11, t4, 808
                  sraiw        s1, a7, 31
                  divuw        s6, a7, s10
                  sllw         s9, s10, s3
                  subw         a1, sp, a3
                  divuw        t4, s10, s11
                  slliw        t5, s8, 2
                  divuw        t0, tp, t0
                  srlw         s3, zero, s0
                  sllw         s3, a1, sp
                  addw         a4, s5, s9
                  srlw         a0, s1, s0
                  srlw         a4, a4, tp
                  subw         ra, a1, s10
                  mulw         a4, s4, t1
                  srliw        s4, a2, 2
                  srlw         t3, a0, gp
                  srlw         ra, s1, t2
                  addw         t2, a4, a1
                  addiw        s3, a1, -232
                  srliw        a0, sp, 3
                  subw         s4, s7, s4
                  sllw         ra, gp, s5
                  sllw         t0, gp, s10
                  divw         t5, s9, sp
                  srliw        s4, s6, 18
                  slliw        a0, s11, 30
                  remw         a1, a3, a0
                  mulw         t5, a0, s3
                  slliw        s4, s1, 23
                  subw         t2, s11, s11
                  remw         a6, tp, s11
                  sraw         sp, s1, s10
                  slliw        t6, a5, 12
                  sraiw        a4, s4, 20
                  sraw         a2, a1, s3
                  subw         t3, a7, zero
                  addiw        ra, s3, 442
                  remw         a0, tp, s7
                  slliw        s7, s5, 25
                  divuw        sp, s2, s8
                  sllw         zero, s8, a6
                  subw         t5, a3, s10
                  addw         s9, s6, t4
                  remw         t4, a1, a2
sub_5_59:         jal          gp, 13f
0:                jal          t6, 8f
1:                jal          ra, 19f
2:                jal          t1, 1b
3:                jal          ra, 12f
4:                jal          ra, 18f
5:                jal          ra, 4b
6:                jal          ra, 21f
7:                jal          t5, 0b
8:                jal          ra, 15f
9:                jal          a7, 6b
10:               jal          ra, 7b
11:               jal          ra, 16f
12:               jal          ra, 20f
13:               jal          ra, 17f
14:               jal          s7, 3b
15:               jal          ra, 5b
16:               jal          t0, 2b
17:               jal          ra, 10b
18:               jal          t1, 9b
19:               jal          ra, 22f
20:               jal          ra, 11b
21:               jal          gp, 14b
22:               srliw        s11, t4, 7
                  divw         s4, a3, s7
                  sraw         a0, t3, a5
                  srliw        s9, t5, 29
                  sraiw        s2, gp, 27
                  mulw         s5, tp, a3
                  srliw        t1, ra, 1
                  addiw        a0, s11, 1225
                  srlw         ra, s11, a6
                  remw         s2, s7, s10
                  srliw        a6, a6, 11
                  subw         a1, t4, ra
                  addw         a6, s3, a3
                  sllw         s0, s7, s7
                  addw         s11, sp, s9
                  mulw         ra, t1, t4
                  slliw        s5, s6, 10
                  divuw        zero, a2, ra
                  sraw         s3, a0, tp
                  subw         sp, s11, s5
                  sllw         a5, s0, s5
                  divw         s0, sp, t2
                  srlw         s11, t2, s5
                  srliw        zero, gp, 31
                  sraiw        sp, s6, 20
                  subw         t3, t2, s1
                  remw         sp, s6, t1
                  subw         s5, a1, t1
                  srliw        t1, s3, 14
                  srliw        a0, t0, 4
                  remw         s7, a3, a3
                  divuw        a3, s0, sp
                  subw         t4, t2, t5
                  mulw         s0, tp, s1
                  slliw        zero, t0, 18
                  subw         a1, s6, s4
                  addiw        zero, zero, -437
                  sraiw        s11, t5, 12
                  slliw        s4, s10, 1
                  sraw         s4, a5, a2
                  srliw        s6, s0, 24
                  addw         t2, a4, a4
                  srliw        a0, t4, 4
                  sllw         s3, s8, t4
                  slliw        t1, tp, 14
                  subw         s0, s3, gp
                  srliw        a0, a3, 20
                  srlw         a0, t0, s5
                  divw         s0, s2, t4
                  addiw        s0, a6, -330
                  slliw        s9, s3, 26
                  sllw         s6, s6, tp
                  sraw         t4, t1, a5
                  slliw        s6, a0, 2
                  sraw         s2, s1, s10
                  sraw         t3, a2, s10
                  divuw        s5, a2, t0
                  divuw        s4, t3, gp
                  subw         t1, t2, a6
                  remw         s7, a1, s0
                  divw         a1, s4, zero
                  sllw         t4, t5, t0
                  sraiw        t1, s7, 30
                  srliw        gp, a6, 7
                  addw         a6, s8, s4
                  mulw         s9, s4, a6
                  addw         a2, a7, ra
                  divuw        a0, s8, a2
                  divw         s4, t2, s3
                  remw         a0, a4, a1
                  sraiw        a5, s4, 11
                  slliw        s2, a0, 21
                  sraiw        s1, zero, 30
                  mulw         s4, t6, a2
                  slliw        t1, a3, 16
                  slliw        t3, s5, 24
                  remuw        t2, t1, s8
                  remw         s7, tp, t6
                  addiw        s7, zero, -990
                  srliw        ra, a5, 8
                  addiw        sp, a1, 857
                  remuw        a5, s2, t5
                  slliw        a1, t3, 28
                  divuw        t5, s7, s4
                  sraiw        zero, a3, 27
                  mulw         a7, gp, s9
                  addiw        t1, s6, -1648
                  subw         a4, t1, zero
                  srlw         s11, s7, s2
                  sraiw        t0, gp, 16
                  slliw        t3, t0, 28
                  sllw         a1, zero, s4
                  mulw         a4, t3, a2
                  addw         t5, zero, t6
                  addiw        a3, s1, 487
                  divw         gp, s10, a5
                  divuw        a1, gp, s6
                  divw         t2, s0, s5
                  sraiw        t2, zero, 6
                  mulw         a7, s0, t4
                  srliw        sp, a3, 29
                  srliw        s9, gp, 28
                  sraw         a1, a5, ra
                  sraiw        a0, sp, 3
                  addiw        s3, s4, -13
                  mulw         t1, t1, s11
                  srliw        s2, ra, 17
                  divw         sp, s8, t6
                  sraiw        a3, s8, 8
                  sraw         s3, sp, s2
                  slliw        a6, a4, 17
                  subw         a5, a2, s4
                  slliw        s11, s0, 8
                  divw         ra, a7, gp
                  slliw        gp, s1, 11
                  remw         zero, t3, s0
                  remuw        zero, s8, t0
                  remuw        a3, s11, t4
                  remuw        s1, t0, t1
                  divuw        s5, s2, t3
                  la           s1, region_1+1336 #start load_store_instr_stream_1
                  la           a3, region_0+100 #start load_store_instr_stream_0
                  lw           zero, 0(s1)
                  lhu          s0, 12(s1)
                  lb           s2, 153(a3)
                  lb           ra, 15(s1)
                  sb           a1, 14(s1)
                  sb           s7, 1187(a3)
                  sh           gp, 890(a3)
                  lbu          s2, 1161(a3)
                  sh           zero, -4(s1)
                  lw           s3, 1096(a3)
                  lhu          t2, -6(s1)
                  lbu          a7, 4(s1)
                  sb           a5, 885(a3)
                  lbu          s7, 1049(a3)
                  lb           a0, 5(s1) #end load_store_instr_stream_1
                  lb           s4, 1750(a3) #end load_store_instr_stream_0
                  remuw        s6, a0, s2
                  divw         a7, t6, s3
                  divw         a7, t1, s1
                  divuw        a4, s8, t3
                  sllw         a6, s6, a7
                  sllw         sp, gp, a2
                  remw         s5, t5, t4
                  remuw        s7, t0, t2
                  addw         s11, s7, a6
                  divuw        s9, t1, gp
                  remw         a1, sp, a1
                  slliw        zero, a1, 15
                  addw         s5, a6, s10
                  sraw         t2, t4, a5
                  sraiw        t6, s2, 22
                  sraw         t2, t1, s3
                  remuw        t5, a6, a2
                  mulw         a1, gp, t4
                  slliw        s7, tp, 31
                  srlw         ra, s2, s11
                  remuw        gp, gp, s8
                  sraw         t6, a7, s8
                  remuw        a0, a2, tp
                  sraw         t3, t5, a2
                  remw         gp, s3, s3
                  remw         a6, t3, s1
                  sraiw        t1, a2, 0
                  addw         t3, tp, s1
                  sraw         t1, s3, t5
                  subw         s11, a1, a1
                  divw         a5, s9, s7
                  srliw        t4, s4, 11
                  remuw        t4, s4, t1
                  subw         s5, t3, s1
                  remuw        t5, s4, a3
                  sraw         sp, s8, a4
                  sraiw        t0, a6, 3
                  subw         s9, t4, ra
                  divw         s5, gp, s6
                  addw         a3, s0, t4
                  srliw        s4, gp, 12
                  remw         s11, t1, s10
                  sraiw        a6, a0, 19
                  srliw        s3, s5, 6
                  divuw        s4, a0, s0
                  addiw        t3, t0, -1713
                  subw         s5, a4, s9
                  divuw        a3, s4, s5
                  subw         a1, s0, gp
                  addiw        t0, a0, 1548
                  subw         s2, a5, a0
                  la           t1, region_1+586 #start riscv_load_store_hazard_instr_stream_20
                  lbu          s6, -15(t1)
                  lbu          s7, -16(t1)
                  sraiw        s4, s6, 9
                  lbu          sp, -16(t1)
                  lwu          s7, 14(t1)
                  sh           t5, 14(t1)
                  lh           s11, 14(t1)
                  lh           s7, 14(t1)
                  ld           a0, 14(t1)
                  ld           t3, 14(t1)
                  sh           a5, 14(t1)
                  slliw        a3, s2, 20
                  lh           a7, 14(t1)
                  lh           t3, 14(t1)
                  lh           t4, 14(t1)
                  sb           a1, -3(t1)
                  subw         a0, s0, s4
                  lbu          s3, 16(t1)
                  sb           zero, 5(t1)
                  sraiw        zero, s8, 30
                  lwu          t6, 14(t1)
                  lh           s9, 14(t1) #end riscv_load_store_hazard_instr_stream_20
                  addw         t2, t2, a1
                  srlw         a6, a4, s10
                  srliw        s1, sp, 10
                  slliw        a2, s5, 5
                  addiw        a5, s3, 800
                  sraiw        a7, a6, 10
                  sllw         t5, s4, tp
                  divw         a1, t2, t0
                  srlw         s1, sp, s11
                  sraiw        a1, t5, 9
                  remw         s3, s2, s10
                  remuw        a5, t5, t2
                  sraiw        zero, s6, 1
                  srlw         t1, zero, s4
                  mulw         s4, a0, t4
                  remw         t5, sp, a1
                  divuw        s7, zero, s11
                  srliw        gp, a4, 3
                  divuw        s7, t1, t6
                  sraiw        t4, a2, 1
                  srlw         t2, zero, t3
                  remuw        gp, s0, a1
                  remw         s1, s10, s2
                  addw         sp, a3, ra
                  srlw         zero, s10, a6
                  sraiw        a3, tp, 22
                  divw         t4, s2, a4
                  sraiw        a4, sp, 17
                  sllw         t5, a3, a4
                  sraiw        a2, gp, 14
                  addw         s1, s4, gp
                  slliw        zero, tp, 4
                  srliw        s1, s7, 16
                  addiw        t3, sp, -633
                  srliw        zero, s0, 4
                  srlw         zero, s0, t6
                  sraiw        s11, s9, 15
                  addiw        a6, a2, 1223
                  srlw         s5, s7, s0
                  srliw        a2, a5, 20
                  addiw        s1, s7, 1881
                  sllw         t5, t5, a1
                  sraw         s0, ra, s4
                  divw         t3, a6, ra
                  addw         s2, a1, s10
                  addw         a5, s1, s6
                  sraw         t5, a6, s6
                  subw         t5, s8, t6
                  divw         s11, s7, s6
                  subw         a0, a1, zero
                  sraiw        t3, t5, 4
                  remuw        a7, t3, s5
                  remuw        s3, ra, gp
                  divuw        a4, a1, s3
                  sraw         ra, t3, a6
                  sraw         s3, s8, a1
                  divw         a3, a4, a7
                  remuw        s5, t1, s1
                  slliw        a6, t5, 24
                  mulw         s0, s6, s2
                  addiw        a4, a4, 501
                  remw         s0, t1, s4
                  subw         t5, a2, s9
                  srlw         s11, s5, zero
                  sraw         t5, sp, a5
                  sraiw        t4, a0, 3
                  sllw         s7, zero, s9
                  slliw        s0, s5, 1
                  slliw        zero, s1, 24
                  sraw         t4, a3, s0
                  divw         t5, s8, a7
                  srlw         a0, zero, t1
                  divw         t6, t5, s7
                  srlw         zero, s3, sp
                  divw         t6, sp, a2
                  remw         a5, a5, a7
                  divw         a3, s7, sp
                  divuw        s4, s3, s7
                  remw         gp, a2, t3
                  srlw         t2, a4, a6
                  slliw        s7, a3, 22
                  addiw        t5, a2, 1954
                  subw         s9, a1, a5
                  sraw         gp, s0, s2
                  srlw         s0, s11, t0
                  srliw        s9, s8, 17
                  divuw        s4, a0, a1
                  srliw        a2, a6, 4
                  remuw        t2, ra, a7
                  subw         zero, a4, sp
                  remuw        s3, s1, s1
                  remw         t5, s1, s0
                  subw         s5, s10, a7
                  divw         s5, s2, s6
                  divuw        a3, s10, t2
                  sllw         s5, a0, s9
                  addw         s11, gp, s6
                  sraiw        t3, s2, 3
                  srliw        t1, t6, 21
                  remw         t0, s4, s4
                  divw         s1, a4, s8
                  divw         t6, t3, zero
                  remw         s4, t2, t0
                  srliw        a0, s5, 27
                  addw         s1, t5, t5
                  subw         t2, a5, a3
                  divw         s9, s0, t0
                  addiw        a0, a4, -986
                  slliw        ra, t1, 0
                  slliw        a5, a6, 18
                  mulw         gp, gp, t3
                  sraiw        t0, a6, 30
                  sraiw        t5, s11, 19
                  addw         s1, t2, t5
                  sllw         a2, t5, s6
                  remuw        zero, tp, s1
                  slliw        s9, t1, 16
                  divw         a6, t2, s9
                  sllw         t3, t6, s11
                  remw         t6, t3, a2
                  addw         sp, a3, t3
                  sraw         s0, a5, s10
                  addw         t5, s11, a3
                  subw         t0, t0, s0
                  sraiw        s0, a6, 29
                  srlw         ra, t3, a3
                  divuw        sp, ra, t5
                  sraw         a0, ra, a3
                  subw         sp, t4, s8
                  srliw        a0, s8, 29
                  sraiw        t0, t1, 3
                  mulw         t0, s7, s1
                  subw         a7, s0, t2
                  srliw        zero, a3, 22
                  divuw        a1, gp, t2
                  addw         a4, sp, t4
                  divuw        t6, sp, t3
                  addw         a6, a7, a1
                  subw         t1, a2, t2
                  srlw         a7, zero, t3
                  divw         t0, s10, s8
                  sraiw        t1, s11, 31
                  divw         a7, a5, s9
                  divw         t6, a2, t4
                  slliw        s6, s8, 30
                  mulw         t4, s6, ra
                  srlw         a6, s9, s11
                  srliw        s7, zero, 26
                  subw         t1, s7, s8
                  remuw        ra, s0, a5
                  srliw        a6, a7, 11
                  sllw         a4, sp, a6
                  srliw        a4, zero, 12
                  sraw         t1, s4, s1
                  addiw        s0, a7, -1860
                  remuw        s0, s0, t0
                  addiw        s0, t5, -632
                  divuw        t0, zero, a1
                  slliw        ra, a5, 25
                  subw         a1, s1, a2
                  sraw         gp, t5, a0
                  divw         gp, s0, s8
                  addw         t5, zero, s9
                  sraw         t5, a7, t6
                  srliw        a7, a3, 25
                  addiw        t2, s3, -1776
                  divw         a2, t5, s10
                  subw         t3, s6, t2
                  sraw         a1, a6, s0
                  srlw         zero, t4, s10
                  sraw         t1, s10, a1
                  slliw        a3, zero, 26
                  divw         t1, t1, s10
                  remw         t0, a1, tp
                  srliw        t2, t1, 31
                  sraiw        t3, t1, 15
                  slliw        a4, s5, 22
                  slliw        t5, a1, 31
                  sraiw        s0, tp, 30
                  mulw         a2, s0, a6
                  divw         gp, s2, zero
                  divw         s7, zero, a7
                  subw         t3, s1, s2
                  sllw         a6, zero, a3
                  sraw         zero, ra, s10
                  srlw         a3, a7, s0
                  remuw        a0, t3, ra
                  addi         a6, zero, 0 #init loop 1 counter
                  addi         t1, zero, -8 #init loop 1 limit
                  srlw         s11, a0, t3
sub_5_138_1_t:    divw         a2, gp, a0
                  remw         t0, a4, s11
                  addi         a6, a6, -2 #update loop 1 counter
                  sraw         s11, t2, zero
                  addi         a1, zero, 8 #init loop 0 counter
                  addi         s7, zero, 3 #init loop 0 limit
                  sllw         s6, a7, sp
sub_5_138_0_t:    addiw        s11, a0, -1021
                  addi         a1, a1, -3 #update loop 0 counter
                  bge          a1, s7, sub_5_138_0_t #branch for loop 0
                  addiw        t3, s7, 1716
                  divuw        s1, a2, t2
                  srliw        t6, ra, 22
                  beq          a6, t1, sub_5_138_1_t #branch for loop 1
                  sraw         t0, s6, s7
                  subw         s0, tp, ra
                  remuw        a7, t3, a1
                  remw         t6, t2, s8
                  sraiw        t3, s5, 0
                  slliw        t3, a4, 10
                  mulw         sp, a4, s11
                  remuw        ra, a0, s2
                  remuw        s7, t5, tp
                  srliw        ra, s4, 19
                  srliw        a1, s3, 9
                  sllw         a1, t4, ra
                  remw         s7, a3, a4
                  remw         t6, t4, ra
                  srlw         zero, ra, t6
                  sllw         s6, gp, t6
                  divw         a4, a0, ra
                  addw         a0, a7, t0
                  sraiw        a7, t0, 27
                  addiw        t6, a1, 1479
                  remw         a5, a2, s6
                  addw         t3, t4, s1
                  divw         s9, t5, a3
                  addiw        a3, s10, -1736
                  addiw        a4, t0, 1347
                  sraw         s11, s0, zero
                  sraw         t0, ra, a0
                  slliw        a3, t1, 31
                  remuw        s6, a5, t0
                  sraw         sp, t5, a6
                  srlw         a6, t3, t3
                  sraiw        s3, s5, 31
                  slliw        a7, s6, 21
                  sllw         s5, t1, t5
                  sraw         s4, s7, gp
                  addiw        a3, s2, 1138
                  srlw         ra, a1, a6
                  slliw        s3, a0, 3
                  subw         a1, sp, s3
                  remw         a2, t3, a6
                  sraw         sp, tp, s7
                  remw         s3, a6, t0
                  divuw        s2, t1, s1
                  slliw        t6, sp, 8
                  remuw        t0, sp, s3
                  divw         gp, s5, ra
                  remuw        gp, a2, s7
                  sraiw        t0, gp, 29
                  slliw        t0, s11, 11
                  srliw        t1, s3, 30
                  sraiw        a3, t0, 27
                  sraiw        s2, sp, 29
                  srliw        a2, s10, 11
                  srliw        t3, tp, 31
                  srliw        a2, s11, 17
                  addw         t0, s4, t2
                  mulw         t3, t2, t5
                  divw         t5, t3, t6
                  addw         gp, a0, a1
                  mulw         t6, t2, s7
                  divw         t1, s7, s8
                  addw         a4, t6, t6
                  sraiw        a7, zero, 28
                  srliw        s7, s9, 19
                  mulw         t1, ra, a3
                  divw         sp, s9, a4
                  mulw         ra, a5, s7
                  sraiw        t1, a7, 10
                  remuw        s4, t2, s1
                  remuw        s5, a5, a7
                  srliw        sp, s9, 22
                  addiw        a0, ra, 1813
                  addiw        s9, s0, -603
                  addw         a1, ra, s11
                  sllw         ra, s9, a6
                  slliw        a3, s11, 1
                  divw         s3, s9, a6
                  srlw         s4, s10, a0
                  addiw        gp, s3, 1289
                  sraiw        ra, a6, 7
                  divw         t6, gp, t5
                  addw         s6, s10, s9
                  sraw         t6, t6, s9
                  srliw        s3, t4, 4
                  sraiw        s5, t4, 8
                  divw         t0, sp, tp
                  sraiw        gp, zero, 27
                  addiw        t0, ra, -583
                  sllw         a5, s3, t0
                  addw         a7, s8, ra
                  addw         s4, s9, a7
                  subw         sp, t4, tp
                  sraw         s7, t6, zero
                  sllw         gp, s2, s5
                  divuw        s9, s11, t3
                  sllw         a1, a1, t1
                  mulw         a7, a4, s5
                  sllw         s9, s7, s5
                  addw         t2, t1, t5
                  slliw        s6, s11, 9
                  sllw         s5, a3, sp
                  sraw         s0, a5, a2
                  divuw        a7, a4, gp
                  divuw        s4, a4, s4
                  slliw        a4, a6, 20
                  mulw         s5, tp, s11
                  srlw         a4, a1, s8
                  sllw         ra, a1, t3
                  sraw         s2, t3, s4
                  divw         a3, s5, t5
                  srliw        a0, s6, 25
                  addiw        a0, t0, -1808
                  divuw        s3, s11, s8
                  addw         a0, t1, s0
                  sllw         a6, a3, a1
                  sllw         t1, s7, t3
                  mulw         s4, s7, t0
                  remuw        a5, a6, s6
                  subw         a0, s11, a4
                  divuw        gp, sp, t6
                  addw         sp, s3, a1
                  remuw        s0, s4, t2
                  slliw        a2, s1, 26
                  sraiw        a3, s0, 2
                  addw         s0, s5, t3
                  sllw         a0, t4, t4
                  sllw         sp, t4, ra
                  divuw        t4, t3, s9
                  remw         gp, a5, t2
                  srlw         s2, a0, a0
                  remuw        t1, t1, tp
                  sraw         a0, t6, s8
                  remw         a1, s3, t3
                  divuw        a7, s4, zero
                  srliw        t2, s10, 12
                  srliw        a2, s4, 4
                  sraiw        s1, tp, 26
                  remuw        s6, s3, a0
                  sllw         zero, t5, a7
                  addw         s3, a3, zero
                  mulw         gp, t6, a3
                  sllw         a6, s8, t4
                  sraw         s7, s11, s4
                  sraw         s5, s2, tp
                  srlw         t5, s0, s6
                  remw         a1, s6, sp
                  slliw        s11, a0, 31
                  slliw        t0, t3, 0
                  srlw         t4, s10, ra
                  divw         s7, s0, t1
                  divw         a0, s9, s3
                  subw         s5, t3, s6
                  sllw         t6, s1, gp
                  subw         s7, a2, a1
                  remuw        t3, a4, s2
                  remuw        a4, t5, sp
                  sraw         s4, t4, s2
                  mulw         gp, a6, t5
                  remuw        t4, s2, t3
                  addw         s2, s3, s6
                  divuw        a7, a6, t4
                  mulw         a4, a0, t3
                  addw         ra, s2, a4
                  addw         t4, zero, a4
                  addw         sp, s4, t2
                  sraw         t1, sp, s6
                  addw         t1, t1, a5
                  srlw         t6, t6, a5
                  srliw        zero, t2, 22
                  srliw        s0, t6, 23
                  subw         s3, s8, a6
                  srliw        a5, s7, 1
                  sllw         t1, s5, t0
                  remuw        s4, tp, a4
                  sraw         s9, s5, t0
                  sraiw        gp, s9, 10
                  subw         a4, a2, a7
                  addw         t0, ra, s8
                  srliw        sp, t3, 12
                  remw         s1, t0, t0
                  divuw        t3, s3, zero
                  remuw        t1, s10, s3
                  sraw         t6, s9, t0
                  mulw         t2, s8, a6
                  remw         s2, t0, a4
                  remuw        a0, s1, sp
                  divw         t0, ra, s5
                  slliw        s3, a7, 6
                  srliw        s11, a5, 7
                  srlw         s4, a6, s8
                  addw         t2, gp, a3
                  divw         a3, t2, sp
                  sllw         ra, s9, s8
                  slliw        t4, s8, 31
                  sllw         t2, gp, ra
                  slliw        t0, t5, 10
                  slliw        t5, s10, 9
                  addw         ra, s10, tp
                  addw         sp, s7, gp
                  divw         a4, zero, s7
                  remuw        ra, ra, zero
                  srlw         sp, a2, a4
                  addiw        a3, t3, 1924
                  srlw         a2, a1, s11
                  divuw        s2, a6, s6
                  remw         t1, s6, t4
                  subw         s3, s9, a1
                  srlw         s4, a3, a4
                  sraw         a0, s10, s8
                  remuw        gp, zero, a3
                  remw         a2, a5, s6
                  srliw        a4, s4, 14
                  slliw        a7, s1, 10
                  divw         s1, s11, sp
                  srlw         ra, s4, a6
                  slliw        s4, s4, 25
                  divuw        t5, a7, gp
                  sraw         a7, s11, a4
                  subw         s5, ra, a7
                  divw         a1, a1, s9
                  remuw        t5, a7, s2
                  slliw        a2, s10, 1
                  srlw         gp, ra, a0
                  sraiw        s9, a4, 13
                  remuw        s1, tp, a0
                  addiw        a0, s8, 614
                  subw         t5, t2, a3
                  remw         s11, s5, s1
                  srliw        s6, t6, 24
                  addw         t1, a6, s3
                  sraiw        t1, gp, 19
                  sraiw        t3, ra, 19
                  srliw        a1, a3, 20
                  srliw        t0, t4, 7
                  slliw        t3, t0, 6
                  divuw        a7, a4, s11
                  remuw        s0, sp, t3
                  sraiw        s9, t5, 13
                  sllw         ra, s10, ra
                  slliw        s7, s10, 7
                  addw         a0, s11, s6
                  la           s7, region_1+96 #start riscv_load_store_hazard_instr_stream_6
                  sw           s3, 156(s7)
                  lh           s5, 156(s7)
                  lb           a5, 187(s7)
                  lb           s11, 187(s7)
                  lb           s2, 187(s7)
                  lbu          gp, 187(s7)
                  lb           a7, 37(s7)
                  lbu          s9, 37(s7)
                  lbu          t5, 37(s7)
                  sb           s11, 37(s7)
                  sb           a0, 37(s7)
                  lb           t0, 37(s7)
                  srlw         a0, s7, a0
                  lb           a1, 37(s7)
                  lbu          t5, 37(s7)
                  lb           a1, 5(s7)
                  lbu          a4, 5(s7) #end riscv_load_store_hazard_instr_stream_6
                  sraw         zero, t5, s7
                  sraiw        s5, a4, 15
                  divuw        s1, a1, s0
                  remuw        t2, t5, sp
                  addiw        t3, t6, 1480
                  srlw         ra, a5, a2
                  subw         a1, s2, s2
                  slliw        s11, t5, 12
                  sraw         s7, a1, ra
                  divuw        sp, s2, s0
                  addiw        s4, a7, 242
                  remw         a6, t5, s9
                  addiw        t0, s6, 168
                  sraw         s11, a0, s2
                  sraw         a4, s4, s11
                  slliw        s3, s4, 22
                  divuw        t1, a3, ra
                  mulw         s0, gp, t5
                  remw         t2, s10, t1
                  mulw         a0, a5, t6
                  addw         s5, ra, s1
                  addw         sp, s9, ra
                  sraiw        s9, s4, 8
                  remuw        t0, a4, gp
                  sraiw        s5, t0, 30
                  subw         sp, s9, tp
                  mulw         s1, t4, a3
                  srliw        s6, t0, 4
                  divuw        s5, t3, t4
                  addw         a7, t5, s3
                  sraw         t2, a4, a6
                  sraw         a1, a3, t1
                  sraiw        s3, tp, 29
                  sraiw        gp, t0, 15
                  srliw        s2, a3, 20
                  sraiw        a0, s1, 2
                  sllw         s2, a1, s9
                  subw         ra, s7, s0
                  remuw        s6, a3, t0
                  divuw        s1, a6, a1
                  mulw         gp, tp, s5
                  divw         t0, t5, t2
                  sllw         t6, t5, a2
                  srliw        s11, s8, 30
                  remw         t0, s1, t0
                  sraw         s4, t4, zero
                  addw         a3, a1, tp
                  sraw         t4, ra, t4
                  sllw         s5, t4, s5
                  remw         s0, ra, a1
                  divw         a0, a0, s6
                  srliw        a2, s0, 4
                  sraw         a5, s3, a7
                  srlw         s3, s2, s5
                  addiw        t2, a4, 582
                  divw         s9, gp, t2
                  srlw         s11, a7, t0
                  divw         a5, a7, a0
                  remw         a2, a6, t3
                  addw         a5, gp, a7
                  srlw         s9, a6, s2
                  sraw         a7, s0, tp
                  divuw        t6, a4, s8
                  mulw         t5, s7, gp
                  mulw         s7, s9, s11
                  mulw         s11, s2, zero
                  mulw         sp, s7, sp
                  remuw        a1, t2, t2
                  remuw        zero, s1, a3
                  remuw        a4, s8, s10
                  addiw        a1, zero, 340
                  divw         a5, a4, t5
                  mulw         s4, a7, s6
                  remw         a5, t3, t4
                  remw         t6, a1, t6
                  divw         s7, t5, t4
                  srliw        s0, a3, 17
                  addw         a6, s2, t5
                  srliw        a7, t4, 11
                  mulw         a0, a4, s6
                  remw         t2, t0, a3
                  subw         zero, s3, a4
                  sllw         t6, s7, s6
                  divuw        t6, s8, s9
                  sraiw        s2, s9, 3
                  slliw        s1, t5, 8
                  sraiw        a3, t2, 30
                  divw         ra, a1, s9
                  remw         a0, ra, s6
                  slliw        a0, t2, 27
                  remw         s0, s9, gp
                  slliw        s11, t3, 17
                  mulw         t4, a4, t6
                  sraw         t0, s5, a6
                  srliw        s9, s8, 0
                  addw         a1, tp, a6
                  subw         s0, tp, sp
                  remuw        t0, gp, t1
                  addw         s3, s3, s0
                  srliw        gp, s10, 8
                  srliw        t5, sp, 17
                  remw         t1, s0, t2
                  divuw        a1, a2, t0
                  divw         t0, s8, s11
                  srlw         s0, t5, tp
                  divuw        s0, s2, t1
                  mulw         s4, a0, a4
                  slliw        t0, s4, 20
                  remuw        s0, t0, s3
                  mulw         s9, s6, ra
                  sraw         s4, gp, tp
                  sraiw        s2, s7, 1
                  srlw         s3, t3, a3
                  remw         t5, s3, a0
                  sraiw        a7, s5, 11
                  slliw        ra, a0, 0
                  sraiw        s9, t1, 0
                  srlw         a7, s3, ra
                  subw         a5, s0, t4
                  remw         a0, t0, a5
                  addiw        t0, s11, -1812
                  sllw         s2, zero, s0
                  sraw         a6, s4, sp
                  sllw         s7, a5, t4
                  sraiw        t0, t0, 0
                  subw         t2, s9, t6
                  addiw        s9, s9, -891
                  sraw         sp, a5, zero
                  remuw        a7, s5, a0
                  srliw        a4, s9, 18
                  sraiw        t3, a0, 30
                  remw         t3, a1, s5
                  divw         s11, a7, s9
                  sllw         t4, s8, s7
                  mulw         ra, s11, s4
                  sllw         zero, sp, sp
                  sllw         s4, a6, t5
                  mulw         t5, s5, s6
                  sllw         s4, t5, s6
                  divw         s6, s10, s5
                  sllw         s3, sp, s7
                  divw         a2, a7, a6
                  subw         t2, s8, s2
                  remw         a5, s4, tp
                  addiw        s9, a6, 1847
                  addiw        gp, a3, -1644
                  addiw        t1, s5, -1621
                  sraiw        s9, a4, 28
                  sraw         a4, t4, t0
                  addw         s0, s3, t1
                  addw         a3, t1, tp
                  addw         t5, s11, a2
                  subw         t6, s1, s8
                  mulw         ra, t0, s0
                  sraw         t0, gp, ra
                  addiw        t4, a7, 132
                  addiw        a2, sp, -1357
                  srliw        a3, s1, 0
                  mulw         ra, t5, s1
                  slliw        t3, t0, 19
                  srlw         s5, s3, s1
                  subw         gp, a2, s1
                  divw         t5, s5, t2
                  subw         zero, tp, s11
                  mulw         a5, t1, t0
                  addw         a6, s7, s11
                  srlw         s7, t5, t2
                  divuw        s1, t1, a0
                  slliw        a3, a1, 5
                  sllw         s7, s10, t2
                  remuw        a4, t5, a1
                  srlw         s0, s2, t2
                  remuw        s2, ra, gp
                  divuw        a2, t6, a7
                  sraiw        t0, sp, 21
                  sraiw        a3, a1, 26
                  subw         a2, gp, s9
                  divuw        a4, a5, s1
                  divw         t5, a7, s9
                  addiw        a2, a0, -3
                  subw         s2, t6, ra
                  sraiw        s2, a1, 14
                  remuw        t0, zero, gp
                  sraw         s2, a2, s11
                  sllw         t6, zero, s11
                  subw         ra, s7, ra
                  srlw         s3, s10, a5
                  srlw         a6, s2, s3
                  divuw        s6, t5, s1
                  srliw        s9, a3, 27
                  remuw        zero, a3, t4
                  mulw         s7, a4, sp
                  sllw         s0, a1, s11
                  srliw        s2, tp, 31
                  addw         a6, t6, zero
                  sraw         a0, t3, s5
                  remuw        gp, tp, ra
                  remuw        s5, a6, a7
                  remuw        s3, s1, a1
                  sraiw        sp, t0, 27
                  sraiw        zero, s7, 4
                  remw         s5, ra, a2
                  divuw        ra, s8, t2
                  addw         s4, s1, gp
                  sraw         a5, a1, t4
                  remuw        a6, t6, ra
                  divuw        s5, ra, s3
                  addiw        s6, t4, -1657
                  divuw        ra, s1, s8
                  addw         t3, s10, gp
                  srliw        t4, s7, 9
                  mulw         s1, a0, t3
                  remuw        gp, t3, t3
                  divw         gp, s0, s11
                  addw         a4, t2, ra
                  remw         s1, a4, sp
                  subw         t2, a6, a4
                  remw         t6, s11, s4
                  divuw        gp, a1, s11
                  addw         s6, t5, t1
                  remw         s11, tp, gp
                  addw         s6, ra, s10
                  sllw         t6, a7, t0
                  sraw         t5, a5, s8
                  remuw        s7, a7, s4
                  sraw         t3, t3, s5
                  subw         t0, s2, gp
                  divuw        t0, t5, s1
                  mulw         a4, a3, s5
                  divw         a5, s1, s6
                  srliw        a5, a4, 30
                  srlw         t2, gp, s6
                  sllw         t3, s6, ra
                  slliw        t0, t5, 22
                  srlw         a7, ra, a1
                  srlw         s2, a3, s0
                  remw         a4, a7, t3
                  sraw         s6, t1, s6
                  mulw         s7, t0, t5
                  slliw        t1, a6, 15
                  sllw         s11, t2, a7
                  sllw         s0, t2, s4
                  mulw         gp, s8, ra
                  remw         s0, s1, zero
                  subw         t4, a0, a6
                  sraiw        a0, s3, 17
                  remw         a1, s7, sp
                  addiw        sp, a7, -341
                  remw         s7, tp, a4
                  divw         t0, t4, s10
                  divw         sp, a6, t2
                  subw         a0, t0, t6
                  addiw        t3, t5, -645
                  mulw         s0, a7, a5
                  divw         t4, a4, t3
                  remw         s5, gp, s8
                  srliw        a7, a0, 22
                  mulw         a4, t4, s0
                  remuw        a2, t6, t6
                  mulw         s5, zero, t0
                  sraw         s2, a5, s8
                  remw         a5, gp, a1
                  slliw        a5, t2, 3
                  sraiw        t5, s11, 11
                  addw         s5, a5, s11
                  addw         t6, s9, t3
                  remw         s3, t1, t1
                  divuw        t6, s9, a3
                  sraiw        s7, s5, 25
                  subw         a6, t3, t6
                  sraiw        s4, a5, 31
                  addiw        a3, s1, 229
                  sraiw        s6, t0, 2
                  remw         s11, a0, s6
                  addiw        t5, a0, 205
                  addw         t3, s11, s1
                  divuw        t1, s2, s0
                  remuw        t3, gp, s0
                  addiw        t0, s5, 347
                  divw         s2, s9, a3
                  remuw        t6, s3, t0
                  sllw         s4, t4, a5
                  remw         sp, a3, ra
                  addw         t2, a6, s11
                  divuw        t6, s9, a3
                  sllw         a1, a6, a1
                  subw         t5, s10, t4
                  sraiw        a4, t1, 29
                  subw         zero, s4, s2
                  slliw        gp, s5, 20
                  remuw        t0, t1, t4
                  sraw         t2, a4, s5
                  sllw         s0, s11, a4
                  divuw        t3, a7, tp
                  divw         a2, a5, a1
                  divuw        a7, a6, s6
                  remw         gp, t6, a3
                  divuw        ra, a1, t5
                  addw         s2, s6, gp
                  remuw        a1, s3, gp
                  mulw         s11, sp, a3
                  addiw        a2, a1, -1224
                  mulw         ra, s10, s8
                  remuw        a6, s7, s7
                  srliw        t1, s6, 12
                  addw         a5, s5, t2
                  divw         s5, s2, a1
                  addiw        t3, a1, -1823
                  slliw        s7, a2, 20
                  srliw        t4, ra, 4
                  slliw        a3, a6, 22
                  addiw        t2, t1, 177
                  addiw        t4, a2, -821
                  sllw         t3, a4, a6
                  srliw        a6, s5, 21
                  subw         t6, t3, gp
                  addiw        a3, s11, 853
                  divuw        a6, s7, t5
                  sllw         s5, t0, a7
                  sllw         a5, a0, a6
                  divuw        s2, zero, tp
                  srlw         s1, t4, s8
                  sraiw        s5, s0, 10
                  addw         a3, s10, s5
                  divuw        t0, s2, a3
                  mulw         a3, s3, zero
                  mulw         s2, a0, s11
                  addiw        s11, s6, 624
                  divw         s9, s6, s4
                  slliw        t5, s5, 17
                  subw         s6, s7, s7
                  sraw         a4, s4, t1
                  divw         t1, a4, a4
                  mulw         ra, s5, t4
                  sraiw        t1, sp, 30
                  addiw        s1, t6, 1499
                  sllw         s3, a2, sp
                  sraw         t4, a2, tp
                  addw         ra, zero, s1
                  srliw        s3, a3, 1
                  remuw        s0, t0, s2
                  subw         a0, t6, t4
                  sraw         t2, s6, t1
                  sraw         s4, s10, a7
                  srlw         t5, a0, s9
                  srliw        t2, a4, 11
                  srlw         s1, tp, s8
                  slliw        s4, s10, 1
                  subw         a7, t4, a1
                  sraw         ra, s5, s1
                  mulw         s9, s9, t2
                  sraiw        s6, a2, 14
                  srlw         sp, t2, t5
                  slliw        t3, ra, 30
                  subw         zero, s2, s3
                  addiw        t1, s0, 2012
                  srliw        a1, a0, 19
                  addw         t3, tp, s4
                  sllw         s0, t2, s3
                  srliw        zero, t3, 29
                  subw         sp, a3, ra
                  remw         s3, s0, t0
                  remw         ra, s3, s9
                  remw         s1, s0, t6
                  divuw        s6, t2, a4
                  addw         s4, s7, tp
                  srlw         a0, t0, t1
                  sraiw        s1, a4, 16
                  subw         s7, zero, a2
                  divuw        t4, tp, ra
                  sraw         sp, a4, t3
                  slliw        a2, a0, 0
                  srlw         t3, sp, sp
                  sraw         a1, t5, a5
                  slliw        a3, gp, 21
                  remuw        a7, ra, t1
                  divuw        s4, t0, s2
                  sraw         s0, a1, t1
                  remuw        a4, s0, a3
                  divw         a5, a6, s3
                  sraw         t6, a3, a5
                  remw         s11, a1, s7
                  srlw         s6, a6, a5
                  sllw         sp, t0, a1
                  divuw        a6, s5, s2
                  srlw         a0, s5, a3
                  remw         t2, s3, tp
                  addiw        a6, sp, -1225
                  sllw         gp, a6, a7
                  divw         s5, a6, s8
                  sraiw        t3, a3, 22
                  subw         s7, s11, s3
                  sraw         t0, a0, ra
                  divw         t3, t4, s8
                  remw         s3, s5, a5
                  addiw        ra, s0, 1683
                  srlw         zero, s4, sp
                  slliw        s1, ra, 5
                  sraiw        t6, s2, 9
                  divuw        zero, a7, a7
                  addiw        s9, a7, 985
                  addiw        t2, s8, -908
                  remw         sp, t2, t2
                  addw         a5, s9, sp
                  sraiw        a4, t3, 24
                  sraw         t1, a6, t1
                  remw         t4, a1, ra
                  addw         s4, sp, sp
                  addiw        t6, s3, 1445
                  sraiw        gp, sp, 9
                  remuw        s5, s5, a7
                  divw         t3, gp, t4
                  slliw        s1, a6, 6
                  sllw         ra, a1, gp
                  remw         a4, a6, gp
                  addiw        sp, t2, -274
                  sraiw        s0, s7, 12
                  srlw         a0, sp, ra
                  srliw        ra, s5, 11
                  sraw         t2, s4, s5
                  mulw         t2, a3, s8
                  srlw         s0, tp, t0
                  srliw        ra, s7, 6
                  remuw        zero, a4, s2
                  remuw        s7, s4, a0
                  remw         s11, ra, t2
                  sllw         t1, a7, s11
                  divw         sp, t1, t1
                  addw         s9, a0, t6
                  subw         a0, a4, s9
                  sllw         s9, ra, a1
                  slliw        t4, gp, 8
                  addw         t1, s11, s2
                  divw         a5, a4, a6
                  divw         s11, t6, a7
                  remuw        t2, s2, s9
                  srlw         ra, a6, a6
                  subw         t2, s10, s3
                  slliw        sp, s10, 13
                  remw         s11, a0, a2
                  srliw        s1, zero, 18
                  slliw        t1, a2, 30
                  sraw         s4, s3, s11
                  addiw        a4, sp, 267
                  divw         t5, a7, a6
                  subw         a7, ra, tp
                  sraw         t0, s8, s10
                  mulw         a5, s0, a5
                  divuw        t1, a0, a0
                  remw         a3, t4, a7
                  sllw         a1, s3, a6
                  sllw         ra, s10, zero
                  divw         t6, tp, s1
                  subw         gp, a1, tp
                  slliw        a1, s9, 28
                  subw         ra, a5, s2
                  divuw        s1, s8, zero
                  remw         t6, gp, t3
                  sraw         ra, a6, t4
                  sraiw        a7, s6, 28
                  sraiw        s11, t0, 11
                  sllw         a1, s2, gp
                  divuw        a3, s11, s9
                  divuw        s3, s1, sp
                  addiw        s3, t3, 806
                  mulw         s2, tp, s1
                  subw         s11, s3, s0
                  sllw         a1, sp, a0
                  sraiw        s4, sp, 20
                  srliw        s7, a7, 20
                  remw         a7, sp, ra
                  addw         zero, s7, t3
                  remuw        s9, s0, zero
                  remw         s1, t5, t1
                  addiw        a5, t2, 1238
                  srlw         s1, t0, t5
                  slliw        t0, t3, 5
                  remw         t1, a5, s5
                  mulw         s0, t0, s3
                  srlw         t5, a7, t0
                  divuw        gp, a3, s4
                  sraw         s11, sp, s10
                  slliw        a2, a2, 27
                  addw         s2, s4, s10
                  slliw        s5, s6, 1
                  remuw        a3, t1, sp
                  remuw        s7, gp, a5
                  subw         a7, a6, t0
                  sllw         t4, s8, s2
                  remuw        zero, zero, a6
                  addw         s2, a6, t6
                  divuw        ra, tp, a6
                  addiw        gp, sp, -2032
                  addw         s7, s6, a4
                  divuw        a3, s9, t4
                  mulw         t4, tp, a6
                  addw         t6, t3, a3
                  addiw        s9, s7, 1853
                  divuw        zero, t2, a0
                  sraiw        zero, s9, 28
                  srliw        zero, a0, 29
                  subw         sp, t1, s4
                  subw         a3, a5, s3
                  remw         s4, t1, a6
                  subw         a5, s3, t4
                  srlw         t4, s9, s3
                  sraiw        s5, s2, 28
                  slliw        a7, s8, 7
                  remw         s11, a2, s11
                  mulw         t5, s10, s9
                  srlw         t4, t6, s2
                  addiw        t3, s7, 1812
                  remw         t6, s2, a1
                  srlw         s9, a3, s0
                  subw         a3, s4, t0
                  sraiw        s7, s1, 3
                  srlw         s6, s0, s9
                  sllw         s3, t2, s0
                  sraw         s1, a4, t5
                  sllw         s5, a6, s8
                  sraw         s9, a0, s9
                  addw         t2, t3, a0
                  srlw         a0, s11, t3
                  remw         s1, a7, s5
                  sraiw        t0, s11, 31
                  subw         t1, s8, sp
                  subw         a3, s0, s2
                  sraiw        t0, t2, 27
                  srlw         a2, s7, s8
                  slliw        a3, zero, 6
                  slliw        s9, s2, 10
                  divuw        s1, s4, a6
                  mulw         s4, s5, s11
                  sllw         s0, zero, s8
                  remuw        ra, s6, t5
                  remw         sp, s0, s10
                  sraw         t1, a3, t4
                  sraw         s0, t4, sp
                  remw         s0, a7, t4
                  sraw         zero, t2, s6
                  remw         a5, s6, s3
                  mulw         ra, a1, gp
                  slliw        s9, a3, 4
                  srliw        s1, sp, 29
                  addiw        s11, s6, 1503
                  divw         a3, zero, a7
                  slliw        zero, s3, 13
                  sraw         a5, t6, a4
                  divuw        sp, a1, sp
                  mulw         a4, a1, s10
                  mulw         sp, s11, s4
                  mulw         sp, s5, a3
                  mulw         a5, t6, s9
                  divw         gp, a5, t4
                  slliw        t0, s3, 4
                  slliw        s6, s7, 1
                  addiw        t3, t6, 874
                  remuw        t5, ra, s1
                  sraw         t0, s5, sp
                  addw         s2, a4, sp
                  addw         s2, t0, s11
                  divuw        s11, t0, s11
                  la           s0, amo_0+16 #start riscv_amo_instr_stream_8
                  la           gp, amo_0+16
                  amomax.d.rl   s7, tp, (gp)
                  amoand.d.rl   t3, a7, (gp)
                  amomax.d      s7, s2, (s0)
                  amoswap.d.rl  a1, t0, (s0)
                  amomax.d.rl   t5, s8, (gp)
                  remw         s11, s6, gp
                  srlw         a4, a2, sp
                  amomax.d      s6, t4, (s0)
                  srliw        s6, t0, 13
                  sllw         s11, a6, t5
                  amomax.d      a1, s9, (s0)
                  remw         t4, gp, a2
                  addiw        a6, t3, 1864
                  divuw        t6, t1, a2
                  amominu.d     a6, ra, (s0)
                  amomin.d.aq   s3, t3, (gp)
                  amominu.d.rl  s11, s10, (gp) #end riscv_amo_instr_stream_8
                  divw         a1, s2, s6
                  srliw        s7, s6, 9
                  slliw        s6, a0, 7
                  mulw         s6, t0, gp
                  sllw         s11, s0, s8
                  sraiw        s5, sp, 0
                  sraw         a4, t6, a7
                  srliw        zero, t2, 14
                  divuw        a1, a3, a5
                  addiw        s0, a5, -2033
                  remw         t2, zero, zero
                  slliw        a0, a4, 16
                  divuw        s0, a7, gp
                  sraw         a5, s5, s5
                  subw         t2, t3, t0
                  remw         s3, s11, s3
                  mulw         t3, t6, sp
                  sllw         ra, t3, t1
                  srliw        zero, ra, 6
                  sraw         t0, s4, a4
                  remw         a0, a3, s0
                  addw         s6, a6, t0
                  srliw        t2, a7, 21
                  remuw        s3, s3, a4
                  mulw         t2, t5, s2
                  addw         a5, a4, t6
                  addiw        a4, a7, 767
                  addiw        a4, t2, -686
                  mulw         s0, s2, sp
                  addiw        sp, a4, 676
                  addiw        t1, s3, 488
                  sllw         s5, t1, a5
                  addw         t2, t3, a3
                  divw         a0, t3, ra
                  sllw         t1, t6, t2
                  sllw         gp, s6, s3
                  divuw        a3, a5, a3
                  sllw         s1, sp, a0
                  divuw        a5, a6, sp
                  sllw         t1, a5, s7
                  divw         s1, zero, t4
                  sraiw        a2, s7, 0
                  sraiw        s4, s9, 26
                  sllw         s2, zero, s4
                  mulw         t0, a1, s9
                  remuw        s0, s0, a4
                  srlw         t2, ra, a6
                  sraiw        t6, t0, 31
                  mulw         t5, s6, a3
                  sllw         s3, s0, s7
                  sllw         s11, s10, t4
                  srliw        s7, s10, 6
                  addiw        ra, t6, 66
                  addiw        a0, a2, 437
                  mulw         s11, s9, s5
                  sraw         s7, a3, ra
                  slliw        s11, s3, 4
                  remw         s3, s10, a1
                  divw         t0, s1, s6
                  remw         t1, t6, a1
                  sraiw        a3, t1, 12
                  slliw        a4, a3, 3
                  subw         zero, a2, s6
                  divw         t2, sp, t3
                  sraiw        t5, t4, 16
                  remuw        s5, s1, a6
                  divuw        a6, t0, a2
                  remw         s7, s3, a4
                  remw         a1, ra, s1
                  slliw        s11, a7, 21
                  srliw        gp, a6, 11
                  srlw         a1, s6, a4
                  srliw        t4, a0, 23
                  mulw         t2, t4, tp
                  slliw        t1, tp, 30
                  subw         t6, tp, s9
                  subw         a5, a2, s5
                  srlw         t4, s9, zero
                  remuw        a7, t0, a1
                  srlw         t4, s9, tp
                  divw         t5, s8, a7
                  srliw        t4, s0, 20
                  addiw        s7, a4, -738
                  remuw        a7, s1, t0
                  srlw         t6, t4, a5
                  addw         s5, a4, s8
                  divuw        s1, zero, t1
                  slliw        gp, t6, 17
                  remuw        a7, s7, s0
                  mulw         a2, a7, t3
                  mulw         t3, s2, s11
                  srlw         t1, t2, gp
                  slliw        s9, t4, 29
                  subw         a5, t6, t3
                  slliw        a6, s8, 27
                  divw         a5, t0, a1
                  remuw        sp, s4, s9
                  sraw         ra, a3, a0
                  divuw        ra, s11, a7
                  remuw        t1, t6, s11
                  divuw        s9, a7, ra
                  divw         s11, s7, a5
                  sllw         s5, s1, s6
                  subw         a2, sp, a5
                  addw         ra, a4, s8
                  mulw         a2, s11, s10
                  addw         s4, s3, a5
                  mulw         s3, t6, a2
                  remw         a7, a6, s7
                  slliw        t6, t3, 2
                  srliw        t2, zero, 16
                  mulw         a4, s3, t0
                  sllw         t4, t1, s6
                  divw         gp, gp, s1
                  subw         t2, a7, gp
                  mulw         s4, t4, t1
                  addw         s3, s6, t1
                  mulw         s0, t0, t3
                  srliw        a2, a7, 31
                  addw         a3, a7, a1
                  srliw        a2, s6, 23
                  addiw        a2, zero, -145
                  sllw         a7, a6, s11
                  mulw         t5, t3, s0
                  slliw        a5, a0, 24
                  divw         s3, t6, t0
                  divuw        t1, t5, s11
                  remw         s2, s7, s5
                  srliw        t6, s6, 26
                  remw         s7, t4, a6
                  divw         t6, s9, a0
                  addiw        a2, t3, 654
                  mulw         a7, t4, t3
                  remw         s2, a2, a4
                  divuw        zero, t3, t0
                  addiw        s9, s9, 1885
                  srliw        s0, s6, 28
                  addw         zero, a2, a1
                  addw         s4, a2, s0
                  sllw         a0, a7, tp
                  divw         t1, s11, s11
                  addw         t0, s10, t0
                  subw         t3, zero, a6
                  sraiw        t0, s11, 30
                  divuw        t5, gp, a3
                  mulw         t0, t5, t5
                  srliw        a7, t3, 22
                  divw         s1, s4, a6
                  srlw         t6, a7, t3
                  sllw         s9, s5, s0
                  divuw        a3, a5, s0
                  divuw        gp, a0, t3
                  slliw        s1, ra, 31
                  divw         t6, t3, s10
                  srlw         sp, s8, gp
                  remw         ra, t2, s3
                  divuw        a1, t1, s11
                  slliw        a5, s7, 15
                  slliw        s4, s7, 4
                  addw         a0, s3, t4
                  sraiw        a0, s7, 28
                  mulw         t5, a7, tp
                  srliw        s9, gp, 18
                  sraw         a7, a4, a7
                  addw         s1, s11, a4
                  sraw         s0, t6, s9
                  subw         s4, s6, s7
                  srliw        a6, sp, 27
                  mulw         t2, a7, ra
                  sraiw        a4, s0, 8
                  srlw         s6, t1, t5
                  srlw         zero, t0, t6
                  sraiw        a2, t0, 0
                  sraw         s4, a7, t6
                  addiw        a5, s4, -601
                  remw         s5, a6, s4
                  slliw        s11, t6, 6
                  srlw         t1, tp, t1
                  divw         s6, t0, ra
                  mulw         s3, s10, a7
                  mulw         s9, s8, t4
                  mulw         t2, a1, t4
                  subw         a0, gp, a0
                  remw         zero, s10, a3
                  sraiw        zero, s8, 17
                  mulw         a2, s2, a7
                  sllw         a2, a3, ra
                  addw         s1, s10, s0
                  divw         s9, t6, t1
                  remw         s5, a4, t0
                  sraiw        s2, s8, 22
                  srliw        gp, a2, 30
                  divuw        t2, t4, a0
                  remuw        a7, a4, t2
                  divw         s7, t1, ra
                  addw         t2, s3, t3
                  addiw        t0, a5, 910
                  srlw         t2, zero, tp
                  divw         a6, sp, a4
                  sraiw        s0, t1, 18
                  divw         s5, t0, t0
                  remuw        t2, s9, t2
                  sllw         s9, s4, s5
                  slliw        t5, a2, 13
                  slliw        s4, a6, 8
                  mulw         s0, zero, t3
                  sraw         zero, s10, t5
                  slliw        s0, s1, 0
                  sllw         t5, t1, t3
                  divuw        s3, s0, t3
                  divw         s1, a1, s10
                  remuw        t4, s6, t3
                  mulw         gp, t5, tp
                  slliw        a4, s3, 4
                  addw         a0, a7, a4
                  divuw        t1, t5, a0
                  remuw        s5, a2, zero
                  sraiw        a7, a2, 29
                  remw         a2, ra, t2
                  divuw        t0, t2, s1
                  divw         t0, s7, s0
                  divuw        s0, s7, t2
                  mulw         s3, a3, s4
                  slliw        s4, s1, 0
                  mulw         t6, s5, gp
                  srliw        ra, s1, 27
                  addiw        a5, a0, -770
                  remuw        ra, s7, t4
                  divw         gp, s2, s11
                  remw         s4, t0, s6
                  remw         a2, s10, a0
                  subw         s1, t0, t4
                  remw         s11, s7, t4
                  sraiw        s3, gp, 11
                  mulw         a0, s2, a5
                  mulw         t5, s3, a4
                  srliw        t2, a0, 20
                  addiw        a0, s8, 82
                  mulw         s7, s9, gp
                  addw         s2, s3, s3
                  divuw        a6, a2, a0
                  sraw         s9, t5, t2
                  srlw         sp, t5, a7
                  mulw         a5, s11, t5
                  srlw         a3, s1, a3
                  remuw        s3, sp, s8
                  subw         t6, s2, a7
                  srliw        a1, s5, 18
                  mulw         a3, t3, s10
                  subw         a0, s8, gp
                  sraw         a7, gp, a7
                  divuw        ra, a5, a7
                  srliw        a2, s6, 27
                  addw         t3, a1, a2
                  divuw        a4, s9, s6
                  addw         sp, s10, a2
                  remuw        a5, t2, ra
                  subw         s3, t0, a4
                  remw         t4, s11, tp
                  addw         a5, s6, a3
                  divw         t2, a0, zero
                  srlw         s2, a2, s1
                  remw         a2, a1, s7
                  addw         a1, s11, t6
                  subw         s11, a1, sp
                  sraiw        t4, t5, 14
                  srliw        s6, a6, 2
                  sraw         sp, tp, t1
                  slliw        a4, s9, 9
                  addw         s11, t4, s4
                  remw         t6, t1, s5
                  addw         s9, t5, a6
                  subw         t5, s1, s0
                  srliw        t1, a5, 7
                  subw         s9, sp, s1
                  sraw         t6, t1, ra
                  addw         s0, sp, s10
                  sraiw        a6, t6, 25
                  remw         ra, t6, sp
                  mulw         t5, gp, tp
                  addiw        s1, t4, 73
                  remuw        t4, t2, s7
                  srlw         a2, s3, s4
                  srlw         a7, s10, a5
                  sraiw        t4, a2, 31
                  addw         t0, tp, t5
                  addw         a0, a6, s2
                  sllw         sp, tp, s10
                  remuw        a7, a3, t3
                  divw         s1, a0, s8
                  divw         a3, a6, a7
                  divuw        ra, zero, a1
                  slliw        s9, zero, 6
                  mulw         a4, t6, s8
                  divw         sp, s3, t2
                  remw         s2, s11, s4
                  remuw        s4, t3, t3
                  srlw         ra, s9, a2
                  srlw         t1, s9, t2
                  divw         gp, s0, s0
                  remuw        ra, ra, sp
                  slliw        t1, s10, 26
                  mulw         t0, a2, t4
                  addw         t3, s11, t5
                  divw         t4, s4, t2
                  addw         s3, t0, t1
                  mulw         t5, s0, a6
                  srlw         ra, s10, ra
                  sraiw        s11, a7, 18
                  remw         s11, s3, a5
                  remw         a1, t1, sp
                  divuw        t1, a4, t3
                  srlw         t2, s7, a1
                  addiw        s9, a3, -1584
                  addw         a3, s6, s5
                  remuw        t6, t3, a4
                  subw         s4, s9, a3
                  addw         s4, t4, s11
                  addiw        s2, a1, 106
                  remw         t4, a4, a5
                  slliw        t0, t1, 7
                  srlw         t4, a4, s8
                  srlw         a1, gp, t0
                  srliw        a2, a2, 13
                  remw         sp, a7, s4
                  mulw         s2, s6, a5
                  srliw        t4, a4, 0
                  srlw         a4, s11, s0
                  sllw         s6, s0, s0
                  remuw        zero, a7, s4
                  sraw         s0, a6, s6
                  remw         s5, s3, a0
                  remw         a7, s5, ra
                  srlw         a3, s11, a5
                  remuw        t0, a2, tp
                  remuw        a0, t6, s8
                  srliw        t3, t5, 5
                  remw         ra, s0, s0
                  addiw        a5, t1, 412
                  subw         a2, a0, s9
                  sraw         t4, gp, s10
                  sllw         a0, t0, s3
                  srlw         zero, ra, a4
                  divw         a1, a6, a2
                  subw         t2, a1, tp
                  divuw        a5, s2, tp
                  sllw         a2, a1, s11
                  srlw         t5, s11, zero
                  sllw         t0, a7, s2
                  remw         a1, s1, t2
                  addiw        s2, s7, 1555
                  addiw        t0, s7, -1195
                  srlw         a5, ra, t0
                  remw         t5, a6, s11
                  divw         s3, gp, gp
                  srliw        s3, zero, 0
                  mulw         s2, tp, a7
                  slliw        t4, s5, 12
                  remw         s9, a1, tp
                  subw         a6, t6, a5
                  divw         s6, t0, ra
                  mulw         t3, s7, t4
                  sraiw        s3, t5, 13
                  remuw        a5, a0, gp
                  addiw        t0, s4, 1495
                  mulw         s3, s1, a7
                  divw         t1, s4, t4
                  mulw         a1, sp, s4
                  subw         s9, a0, s8
                  subw         s0, s8, s2
                  remw         ra, s6, a2
                  mulw         s6, s10, a5
                  mulw         s11, a5, t4
                  remw         t4, a1, s5
                  addiw        s6, s11, -1378
                  sraw         a1, a7, t3
                  sllw         s5, s4, sp
                  sraw         s3, s1, s2
                  subw         ra, s8, gp
                  subw         s1, zero, t5
                  remuw        ra, t3, a0
                  remw         a4, t6, a3
                  remuw        s1, a2, gp
                  srlw         t4, s8, a5
                  remuw        a4, t1, gp
                  sraw         s11, zero, a3
                  divuw        a0, gp, ra
                  srliw        s6, t3, 15
                  sraw         s6, s1, s8
                  mulw         t2, zero, a2
                  slliw        t5, a1, 2
                  mulw         a0, s11, zero
                  addw         s7, s2, a4
                  mulw         a0, a1, s1
                  srlw         a0, t4, t0
                  srlw         s9, s7, zero
                  subw         s11, t0, s3
                  divw         a5, s5, a7
                  addw         t3, s9, a6
                  srlw         gp, t5, a6
                  srliw        a0, s3, 2
                  slliw        s9, a5, 28
                  srlw         zero, t2, a3
                  sraw         a1, s6, t3
                  divuw        s2, t4, gp
                  sllw         t5, t4, t2
                  srlw         t1, sp, gp
                  addiw        s3, gp, -865
                  mulw         t4, s3, a4
                  srliw        a5, a1, 25
                  srlw         t6, sp, a3
                  srlw         s1, t1, a2
                  srlw         a5, s7, a1
                  remuw        sp, s6, t0
                  srliw        s0, s5, 23
                  remuw        t5, a5, a7
                  sraw         t4, s2, a4
                  divuw        s6, ra, t6
                  slliw        s9, t5, 15
                  sraw         t5, t2, t3
                  srlw         t0, a3, ra
                  sllw         t3, tp, s4
                  subw         a4, ra, tp
                  divuw        a7, s2, t6
                  mulw         a6, s10, sp
                  divw         zero, s9, a7
                  sraiw        t4, s11, 17
                  addw         a5, a0, s0
                  srliw        s5, a2, 6
                  divw         a6, a4, t2
                  remw         a6, a2, a0
                  sllw         a6, t3, t6
                  mulw         s3, t6, t5
                  divuw        s1, gp, s9
                  remw         t0, a1, s8
                  divw         s0, sp, a5
                  remw         t3, t2, t3
                  divw         a6, s10, s2
                  mulw         t2, ra, s6
                  sraiw        s3, s4, 25
                  mulw         s11, s6, t5
                  sraw         t0, t5, t3
                  divuw        t2, s6, t3
                  remw         s4, sp, sp
                  subw         zero, a2, t5
                  addw         s4, t4, t4
                  srliw        s7, s0, 0
                  subw         t0, s4, s2
                  sllw         s1, a1, s1
                  remuw        s2, s3, s0
                  subw         gp, t3, gp
                  srlw         a7, s4, t3
                  srliw        s0, a0, 30
                  sraiw        t4, s2, 7
                  divw         ra, s9, s8
                  subw         s1, t0, t2
                  srliw        a3, t0, 5
                  srliw        s5, s0, 3
                  divuw        s9, a7, s2
                  srliw        s2, a4, 6
                  srlw         t2, t2, t6
                  remuw        t5, s9, s9
                  sraw         t2, s2, a0
                  srliw        s9, gp, 19
                  subw         s5, a4, a4
                  subw         s2, s8, tp
                  divuw        t5, s0, t1
                  divw         a6, t6, a6
                  sraiw        a0, t6, 20
                  sraw         s6, a1, gp
                  sllw         a6, t6, a7
                  subw         s3, s6, s3
                  mulw         sp, a7, s11
                  sllw         t1, ra, t6
                  srlw         s6, a5, a1
                  addiw        a5, a2, 914
                  divuw        s4, s7, t2
                  addiw        a2, s7, 795
                  sllw         s3, t0, s2
                  subw         s7, s8, s1
                  remuw        s2, s3, t5
                  sraw         s11, t6, s3
                  subw         s7, sp, gp
                  srliw        s2, s10, 29
                  slliw        a5, a0, 31
                  addw         s6, a5, s7
                  la           a3, region_1+329 #start riscv_load_store_rand_instr_stream_17
                  divw         s2, t2, sp
                  remw         a7, t1, s3
                  divuw        t0, t0, s8
                  lb           s2, 4(a3)
                  divuw        s3, a2, a6
                  sllw         a2, s8, a2
                  sb           a1, -3(a3)
                  sraw         a2, sp, a5
                  srliw        s3, a6, 4
                  remw         a4, a4, s0
                  remuw        t4, s11, t2
                  lb           t0, 5(a3)
                  sb           s6, 15(a3)
                  slliw        a1, tp, 21
                  srlw         t3, t0, s1
                  lb           s6, -13(a3)
                  lbu          t6, -13(a3)
                  remw         sp, s9, s7
                  sllw         t6, s6, s2
                  sb           t5, -14(a3)
                  lb           a6, -3(a3)
                  remw         s1, t1, tp
                  lbu          s7, 16(a3)
                  slliw        s7, s3, 31
                  lhu          ra, 7(a3)
                  srliw        t5, t6, 7
                  mulw         t0, s7, s2
                  mulw         zero, s0, zero
                  remuw        s4, s6, gp
                  srlw         s6, a6, s8
                  sh           t5, -13(a3)
                  sh           s0, -7(a3)
                  srliw        t5, a7, 7
                  slliw        s4, a6, 12
                  mulw         ra, a1, a2
                  srliw        a1, a4, 25
                  addw         a0, t2, s8
                  lb           t0, -10(a3)
                  mulw         a6, s0, s11
                  addiw        zero, t1, -422
                  lb           s3, 4(a3) #end riscv_load_store_rand_instr_stream_17
                  srlw         t6, s4, a3
                  remw         sp, a4, s8
                  divw         s3, s11, s1
                  divw         t5, a6, s7
                  sllw         s3, t3, t1
                  mulw         a4, s5, s4
                  divw         s11, s5, s10
                  divw         sp, tp, t0
                  slliw        t0, s6, 10
                  srliw        s4, s4, 16
                  sraw         ra, t2, t1
                  remuw        a3, s7, t0
                  subw         s7, s6, t2
                  mulw         a1, s4, zero
                  divw         gp, s3, t6
                  divuw        t3, s7, s1
                  sraiw        s7, s10, 21
                  addiw        s1, s1, 1242
                  sraiw        t1, sp, 4
                  srlw         gp, t6, s4
                  subw         a4, s6, s8
                  sllw         ra, t1, a0
                  divw         s3, a4, s1
                  mulw         a7, a7, zero
                  sraw         sp, tp, zero
                  addw         a5, s0, t0
                  mulw         t4, s0, s11
                  divuw        s1, a4, a1
                  addiw        s4, s5, 559
                  mulw         a6, s8, a3
                  remw         a4, s4, a3
                  subw         t3, t5, t3
                  sraw         a3, s4, a0
                  remuw        s7, t0, ra
                  divuw        a1, sp, zero
                  remuw        a6, s11, t0
                  sllw         s11, t2, s1
                  slliw        t1, t2, 0
                  divuw        s3, t3, s11
                  srliw        ra, s8, 30
                  slliw        t4, s5, 21
                  remw         t0, t1, ra
                  mulw         a5, s5, s7
                  remuw        s3, zero, a0
                  subw         t1, zero, s2
                  divw         s11, a2, sp
                  remuw        a1, t3, a1
                  remuw        s7, a6, zero
                  sraiw        s11, t5, 22
                  addiw        gp, t5, -1559
                  sraw         t4, a1, a4
                  remuw        s6, s2, t4
                  srlw         a2, s3, t6
                  sraiw        a7, s8, 1
                  slliw        a6, s6, 31
                  divuw        a4, s6, s3
                  divuw        a3, a1, a1
                  sllw         s1, ra, t0
                  srliw        t5, ra, 13
                  subw         t2, s9, sp
                  sraw         a7, t0, s11
                  slliw        t6, s11, 8
                  divw         s5, a5, a5
                  srlw         gp, t5, s4
                  remw         a4, tp, a4
                  mulw         a7, s4, zero
                  srliw        zero, a0, 25
                  subw         a0, a6, t0
                  remw         a6, t4, s9
                  addw         s7, a4, t0
                  slliw        a6, a4, 9
                  sraiw        t5, a4, 11
                  srlw         s3, s7, t4
                  sraw         t5, s0, s7
                  sraw         s0, t3, s2
                  sllw         sp, zero, tp
                  divuw        s5, s10, t6
                  slliw        a1, s2, 13
                  divw         a5, s2, gp
                  srlw         s11, t2, t0
                  remuw        s3, a6, zero
                  srliw        gp, s11, 18
                  slliw        s0, a2, 20
                  divw         s9, s1, s11
                  remuw        t6, a1, tp
                  slliw        ra, a3, 27
                  addw         t2, s2, tp
                  addw         a6, a2, a5
                  srlw         a4, s4, s10
                  sllw         t2, s0, s4
                  srliw        s4, s7, 4
                  slliw        a7, s1, 29
                  srliw        gp, a2, 30
                  mulw         t3, s5, s5
                  mulw         a5, t5, s5
                  subw         a5, t4, s4
                  addw         s4, s8, sp
                  addw         a1, a4, s8
                  divuw        t5, t5, a5
                  mulw         a6, s3, s3
                  mulw         s9, a6, t6
                  srliw        s1, a6, 26
                  sllw         a1, t1, a6
                  mulw         s4, tp, t4
                  remw         a0, t5, a7
                  srliw        s3, t5, 8
                  slliw        a5, t3, 7
                  addiw        t3, zero, 852
                  addiw        a5, tp, 503
                  divw         s1, tp, a1
                  remuw        s4, t5, t6
                  remuw        a2, a5, t6
                  sllw         s4, a7, t1
                  divuw        a1, ra, t2
                  sraw         t0, t4, gp
                  addw         t5, zero, t3
                  subw         a7, zero, t3
                  subw         a2, s7, t6
                  srlw         a4, a3, t3
                  divw         t1, s5, a5
                  divw         s3, a0, s1
                  srliw        s6, a7, 12
                  slliw        t6, s8, 31
                  srlw         s2, a0, s6
                  sraiw        a6, t4, 17
                  addiw        a6, s6, 1017
                  srlw         t0, t0, ra
                  addiw        s2, s10, 1933
                  sllw         a4, ra, a3
                  remuw        ra, s11, s9
                  addiw        s4, t3, -427
                  srlw         s6, t0, s10
                  sraw         a0, s3, t2
                  srliw        s5, a6, 23
                  addw         s6, s3, sp
                  sllw         t3, t1, s6
                  subw         t0, s7, s0
                  srlw         a3, s2, s0
                  remuw        a7, a2, s10
                  addiw        s1, tp, 51
                  sllw         s6, zero, s9
                  slliw        s0, s9, 17
                  srliw        a7, tp, 8
                  slliw        t6, a3, 20
                  remw         gp, a6, a7
                  addw         sp, zero, zero
                  mulw         gp, s9, a6
                  addiw        s1, s6, -311
                  remuw        zero, a0, a1
                  remw         a3, s10, a6
                  remuw        s7, a4, a5
                  divuw        a5, s9, s2
                  slliw        s1, s8, 15
                  sraiw        sp, t4, 16
                  divw         sp, sp, zero
                  srliw        s3, t2, 22
                  sllw         s11, s9, t5
                  subw         t0, s11, zero
                  subw         a6, s4, ra
                  sllw         s0, sp, s9
                  subw         t4, t4, t4
                  sraw         s1, a1, s9
                  slliw        a7, s0, 27
                  divw         s0, t4, ra
                  srlw         a5, s10, s4
                  srlw         s6, a1, t5
                  addw         ra, a2, a5
                  slliw        a7, s3, 6
                  remuw        s5, s10, a0
                  sllw         t6, a1, s8
                  remw         t0, t1, a5
                  srlw         t1, a5, s6
                  mulw         a7, a6, a3
                  sraiw        s5, a0, 30
                  sraiw        t0, t0, 21
                  divw         s9, s3, s9
                  mulw         a7, tp, s0
                  addiw        s11, a5, -1740
                  addiw        a1, s6, 1122
                  sllw         s5, t0, t1
                  sraiw        s1, s4, 24
                  srlw         t0, tp, t2
                  divuw        s5, s3, t3
                  remw         t6, a0, s7
                  srliw        t5, s7, 4
                  remuw        s1, a5, sp
                  addw         a5, t4, a5
                  addiw        a6, a4, 1162
                  sraiw        a4, ra, 11
                  addiw        t1, s11, -1804
                  addiw        zero, a7, 1969
                  remuw        t6, s5, s11
                  srlw         a1, a5, t6
                  addiw        a6, s1, 175
                  subw         s2, t1, a5
                  addiw        t2, s6, -938
                  srliw        sp, gp, 20
                  srlw         a3, s8, t6
                  remw         a5, a3, s1
                  sraiw        t6, a4, 9
                  sraw         a4, tp, t0
                  divuw        s0, a3, s7
                  subw         a5, a2, t1
                  srliw        a3, gp, 12
                  divw         gp, s10, a1
                  sraiw        t2, s7, 1
                  divuw        s11, zero, a5
                  divuw        a6, s1, s5
                  addiw        a7, s1, -1010
                  subw         s6, gp, a7
                  remw         zero, s2, t3
                  addiw        t6, t2, -649
                  sraw         t5, a1, s8
                  slliw        t6, sp, 21
                  addiw        a7, t3, -1705
                  sllw         s0, a6, s3
                  divuw        s1, s9, t3
                  addiw        a7, a4, 1041
                  divw         a0, t4, s10
                  divw         t6, sp, zero
                  remw         t3, t1, zero
                  remw         s3, sp, s10
                  remuw        s1, sp, t0
                  addw         a4, tp, sp
                  sllw         s3, sp, tp
                  slliw        a7, a6, 24
                  divuw        s4, t2, t3
                  remuw        s5, zero, s5
                  remuw        s1, s4, a1
                  addw         t6, a4, tp
                  divw         t3, s7, a7
                  slliw        a0, s9, 11
                  divw         t4, s8, a3
                  subw         t5, t2, s10
                  srlw         s5, tp, t2
                  divw         t5, sp, s1
                  mulw         gp, t3, tp
                  srliw        t2, t1, 26
                  divw         zero, a3, a2
                  subw         s11, s0, s4
                  slliw        s5, a1, 11
                  divuw        a6, a2, s9
                  slliw        t3, a2, 17
                  srlw         t1, s5, sp
                  divw         a0, a4, t0
                  srliw        a1, t1, 9
                  addiw        a3, s3, 1610
                  sllw         a4, t3, s2
                  addw         s5, a0, a0
                  addw         t6, zero, s5
                  addiw        a2, ra, 652
                  sraw         t4, t0, t4
                  sraw         s1, t4, t3
                  addw         ra, zero, s9
                  remw         t5, s6, s11
                  srlw         s3, t4, a1
                  divw         gp, ra, a5
                  addw         a7, t6, zero
                  slliw        s6, s10, 17
                  sraiw        t3, s1, 7
                  divuw        t3, sp, a7
                  addiw        a7, s2, 1846
                  sraw         t6, t1, s4
                  sraiw        zero, sp, 6
                  sraiw        s6, s10, 26
                  addiw        s0, a2, 199
                  divuw        a7, s4, a2
                  sraw         t5, s8, gp
                  slliw        a0, gp, 28
                  divuw        a1, tp, s9
                  addiw        t0, s1, 1799
                  sraw         a7, t4, s5
                  divuw        a6, s2, t0
                  remw         s6, gp, gp
                  addiw        t3, s1, 892
                  mulw         s1, ra, t6
                  mulw         s2, s0, a5
                  remuw        t3, s2, t6
                  sraw         a3, t0, a0
                  srlw         s4, zero, s1
                  srlw         a1, a5, s0
                  sraiw        s6, tp, 2
                  sraw         a0, s8, t0
                  sraw         a7, s11, a0
                  mulw         s4, t1, a4
                  sllw         s11, s3, a1
                  addw         t4, s3, ra
                  srliw        a5, t6, 2
                  addiw        a4, tp, -739
                  divuw        s7, a4, s11
                  addw         t5, s2, a6
                  srliw        t3, a2, 24
                  mulw         t4, gp, a7
                  remuw        s4, t2, s7
                  addiw        t4, t0, -1368
                  remuw        t0, a3, s0
                  subw         zero, a5, t4
                  subw         a7, s11, s0
                  slliw        s7, s4, 5
                  divuw        s7, a5, ra
                  subw         a4, s3, t0
                  sraiw        s2, zero, 30
                  sraiw        a4, tp, 3
                  remw         a5, a5, s8
                  addiw        s3, sp, 1137
                  sllw         s11, s5, s8
                  remuw        s7, t5, t5
                  subw         a0, s3, ra
                  srliw        a1, tp, 6
                  sllw         a3, a4, a6
                  sraw         a2, gp, s2
                  divw         a6, t6, s9
                  srliw        a3, t2, 22
                  sraw         sp, tp, s10
                  sllw         s11, s11, s8
                  srliw        zero, a5, 23
                  divuw        sp, s9, a1
                  addiw        t3, ra, -1821
                  slliw        ra, t4, 5
                  sraiw        ra, s2, 0
                  sraiw        a7, s2, 13
                  sllw         a4, s6, s1
                  addw         sp, s7, a2
                  sraiw        a2, a7, 13
                  srlw         a0, t0, a1
                  la           a4, region_1+1699 #start riscv_load_store_hazard_instr_stream_23
                  sllw         s1, t5, zero
                  lbu          s9, -4(a4)
                  lbu          t1, -4(a4)
                  srlw         t3, gp, s5
                  sb           t1, -4(a4)
                  lh           s7, 13(a4)
                  lb           a0, 13(a4)
                  ld           t0, 13(a4)
                  sd           s0, 13(a4)
                  sd           s1, 13(a4)
                  lbu          a7, 13(a4)
                  lbu          a7, -4(a4)
                  remuw        s4, a6, t6
                  lbu          t3, -13(a4)
                  lb           a1, -13(a4)
                  lhu          s0, -13(a4)
                  lb           a1, -13(a4)
                  lb           t4, -13(a4)
                  divuw        t0, s3, gp
                  divuw        s11, zero, s9
                  sh           a0, -5(a4)
                  sb           s7, -5(a4)
                  addw         t2, a5, s2
                  lbu          a3, -5(a4)
                  sh           a4, -5(a4) #end riscv_load_store_hazard_instr_stream_23
                  remw         t1, t2, a5
                  divuw        a7, s9, t4
                  remuw        t6, a7, a2
                  divuw        s2, s1, sp
                  divuw        a7, s8, a1
                  addiw        s2, t6, -1795
                  divuw        s11, a6, t4
                  addiw        a5, a7, 1036
                  addiw        s3, t3, -441
                  divuw        s11, s4, s6
                  srlw         s11, t4, a5
                  srliw        s6, t6, 11
                  sraiw        a3, t5, 10
                  sllw         s1, a6, s8
                  sraiw        zero, s11, 18
                  subw         s4, a2, tp
                  subw         s0, gp, a0
                  srliw        a3, s10, 4
                  srliw        a0, t1, 0
                  subw         t1, a2, s0
                  addiw        a6, a7, 1380
                  srlw         a3, s3, s11
                  sllw         t1, s5, a7
                  sraw         s1, t0, s1
                  addiw        t2, s1, -1828
                  subw         s0, sp, a5
                  srliw        t6, s4, 11
                  sraw         s0, a5, a6
                  slliw        sp, a6, 29
                  addw         s0, s4, s1
                  mulw         t1, t5, ra
                  divw         t3, a7, a0
                  mulw         t5, s2, s7
                  remw         sp, t0, a0
                  subw         sp, t4, t2
                  divw         s7, s3, s5
                  remw         s6, a3, ra
                  mulw         t3, s9, s1
                  srliw        t0, a1, 31
                  addw         s0, tp, a2
                  divw         a1, t5, a4
                  mulw         s9, a1, a5
                  remuw        a0, a1, s2
                  subw         gp, t5, s5
                  remw         s11, s2, t2
                  sraiw        a0, t4, 21
                  subw         s0, s10, s4
                  srlw         t4, s11, a3
                  mulw         t0, t0, s4
                  addw         t3, t2, a7
                  divuw        a1, a0, t5
                  divuw        s9, s2, t2
                  divw         a3, a7, s5
                  mulw         t6, s7, gp
                  divuw        a6, a3, t4
                  srlw         a6, sp, t2
                  addiw        a1, t6, -1132
                  srlw         a3, t1, s1
                  subw         s7, sp, gp
                  divuw        s11, s4, a7
                  remuw        ra, s2, a3
                  remw         s6, a7, sp
                  srliw        a7, s2, 31
                  remw         s9, s10, sp
                  sllw         a7, a6, ra
                  mulw         s3, a3, a4
                  sraw         s11, a3, zero
                  addw         t3, s4, ra
                  sraiw        s4, a3, 9
                  divw         a0, a1, s6
                  srlw         s4, t4, t0
                  divw         zero, s4, a0
                  slliw        t2, s9, 9
                  sraiw        s5, t2, 14
                  srlw         a7, s0, s5
                  mulw         t0, a6, s3
                  sllw         s4, ra, s10
                  remw         gp, a2, ra
                  addiw        s9, t6, 1482
                  srliw        s1, s8, 11
                  sraiw        a7, t5, 17
                  remw         s4, t6, ra
                  sraiw        sp, a0, 18
                  sllw         s6, a4, s3
                  addiw        ra, ra, 1269
                  addiw        s3, a6, 1492
                  srliw        a4, t2, 22
                  remw         s3, s0, t5
                  remw         gp, tp, s2
                  mulw         s9, t3, gp
                  srlw         s1, s11, a6
                  divuw        t2, s7, s11
                  subw         gp, s7, s6
                  addw         a7, a1, t2
                  slliw        s9, s1, 31
                  slliw        a7, s0, 29
                  addiw        t4, a2, 1816
                  sraiw        a2, a3, 15
                  addiw        a4, s5, -1569
                  subw         ra, a5, a0
                  addw         s5, t3, s5
                  divuw        t6, t1, a0
                  mulw         gp, s9, a4
                  sllw         a4, zero, t2
                  addiw        ra, t6, -1009
                  addiw        a3, s6, 1701
                  mulw         t2, zero, a7
                  divw         a3, t4, s9
                  remw         s1, tp, a1
                  addiw        a7, s9, -224
                  addiw        a3, ra, 1734
                  srlw         t3, s3, s1
                  sraw         t4, zero, s2
                  srliw        s6, a4, 29
                  srliw        s0, s0, 13
                  remw         zero, a7, t2
                  subw         s5, a0, gp
                  divw         s5, s2, a2
                  sraiw        a2, s8, 14
                  remuw        a5, s10, a6
                  sraiw        t2, s0, 10
                  divw         a2, s7, a7
                  subw         s4, a5, gp
                  sraw         t1, t3, t6
                  subw         s9, a3, a3
                  addi         s1, zero, 7 #init loop 0 counter
                  addi         t0, zero, 6 #init loop 0 limit
sub_5_127_0_t:    divw         a4, s8, zero
                  addi         s1, s1, -5 #update loop 0 counter
                  bgeu         s1, t0, sub_5_127_0_t #branch for loop 0
                  slliw        s11, zero, 14
                  sraiw        t3, t5, 0
                  sraw         t1, gp, gp
                  sllw         a5, t2, s9
                  remuw        t5, t6, s6
                  sraw         s5, zero, t4
                  divw         t6, t5, t1
                  addiw        a4, a7, 1229
                  remuw        t5, s3, t2
                  srlw         s5, s6, s0
                  divw         s6, t6, tp
                  sraiw        a1, ra, 30
                  srliw        a1, tp, 25
                  sllw         a4, t4, t0
                  addw         s3, t6, t6
                  addw         s3, s6, t4
                  addw         s6, gp, tp
                  srlw         t0, s5, s3
                  addiw        s11, s5, -1739
                  addw         s2, s7, a4
                  sllw         s0, s5, a3
                  remw         s3, t6, tp
                  srliw        s4, t4, 21
                  srlw         t2, t3, a0
                  sraiw        a0, a5, 24
                  divuw        s3, a2, tp
                  remuw        s5, s7, a2
                  addiw        t6, s5, 1600
                  sraw         a1, s10, a1
                  divuw        a6, t1, t2
                  sraiw        ra, t3, 7
                  sllw         a5, s8, s10
                  sllw         zero, s9, tp
                  subw         s7, a5, t3
                  addiw        t2, a3, 1790
                  srliw        s2, s4, 27
                  remuw        t4, s11, t3
                  subw         t4, s9, s1
                  srlw         t0, t4, a2
                  remuw        t2, t0, tp
                  slliw        t2, zero, 3
                  divuw        a7, a2, t5
                  sraiw        s1, s6, 17
                  srlw         t5, s3, s0
                  sraw         s11, s9, ra
                  sraw         sp, s9, s11
                  remw         s2, t5, t2
                  srliw        s1, s11, 25
                  sllw         s4, a1, s8
                  sllw         t6, s6, s7
                  remw         a0, t6, t0
                  sraiw        a5, s5, 3
                  remuw        t4, s1, s5
                  addiw        a4, t5, -1235
                  mulw         a2, s9, t6
                  divuw        a7, s3, sp
                  sllw         s11, s1, a1
                  srliw        t5, s4, 14
                  subw         a6, s8, sp
                  srliw        s6, a5, 2
                  remuw        t0, gp, a2
                  sraw         a1, a4, t6
                  srlw         t0, s6, a0
                  remw         s7, a0, s8
                  divw         t4, s0, zero
                  divw         s5, s3, a5
                  sraiw        s4, s10, 3
                  remuw        a1, sp, t5
                  addw         a3, s0, sp
                  addw         a0, a5, a1
                  divw         a1, a4, a3
                  divuw        a3, s6, t0
                  subw         t3, gp, s10
                  divw         t4, gp, t1
                  sraw         s9, zero, gp
                  remw         s1, s9, a3
                  divw         s3, s2, s5
                  addw         a5, a3, tp
                  addw         a3, ra, t5
                  addw         s1, ra, a0
                  sraw         s11, t3, s11
                  addiw        t3, tp, 291
                  addw         t2, ra, t5
                  srlw         t3, t1, gp
                  sraw         s3, a0, s9
                  divuw        a6, t3, t2
                  remuw        a6, s8, gp
                  srliw        s11, s7, 14
                  divuw        a2, t1, s6
                  srlw         a3, t1, a3
                  srliw        t6, s6, 14
                  remuw        t5, tp, s3
                  subw         t6, s5, sp
                  sllw         s5, t6, s0
                  remuw        s6, sp, s0
                  remuw        s2, ra, t1
                  addiw        s4, s11, 927
                  remw         t4, gp, a4
                  srlw         t6, t0, s2
                  slliw        ra, t1, 28
                  addw         zero, s6, t3
                  addiw        ra, a3, -688
                  srlw         zero, a6, t3
                  addw         s1, s10, s0
                  remuw        zero, s7, t4
                  addiw        gp, t2, 1895
                  divw         zero, a3, zero
                  addw         a0, s1, s4
                  remw         t4, s1, a6
                  remuw        s9, a7, t3
                  addw         a1, t5, gp
                  remuw        zero, t1, a2
                  srliw        s4, t1, 14
                  slliw        s2, t1, 10
                  remuw        t4, gp, s0
                  divuw        t0, s11, zero
                  mulw         s2, t6, t0
                  mulw         a4, s9, sp
                  sraiw        a2, t6, 3
                  sllw         s6, t1, t3
                  remw         t3, s5, s8
                  remuw        s11, a5, s3
                  srliw        t1, s9, 10
                  sraiw        s9, s7, 18
                  remuw        t1, s2, gp
                  addiw        a2, a7, -1821
                  srliw        s3, s8, 28
                  srliw        a5, t0, 26
                  addiw        t5, tp, 1254
                  addiw        s1, s1, 1184
                  addw         s9, a4, s7
                  srlw         a2, t1, s4
                  subw         a5, gp, s6
                  sllw         t4, s6, s7
                  addw         s9, s2, ra
                  srlw         a7, a4, t0
                  subw         t2, a5, s4
                  sraw         t3, t4, a1
                  mulw         a1, s0, t1
                  mulw         ra, s3, t1
                  sraw         t0, a6, s0
                  remw         t2, s6, s3
                  sllw         t2, s4, t3
                  srliw        a2, s8, 19
                  sllw         t1, gp, s8
                  remw         a3, tp, ra
                  addiw        t2, s7, -1145
                  remuw        s11, a6, s8
                  subw         a7, a0, s5
                  subw         s9, s3, a3
                  divw         sp, a7, s1
                  sllw         s5, s2, ra
                  addiw        a1, s2, -1269
                  srliw        ra, sp, 30
                  sraiw        s4, t1, 7
                  remw         s1, a5, ra
                  slliw        t6, s5, 16
                  sraw         s1, s3, t0
                  divw         t4, t6, s6
                  remw         t3, s8, a6
                  slliw        s9, s7, 24
                  srliw        s3, t3, 30
                  mulw         a5, s4, s0
                  srliw        a4, a3, 15
                  remuw        s6, ra, s11
                  addw         t4, a3, tp
                  remuw        a7, a5, t3
                  srlw         a4, a2, sp
                  sraw         s7, sp, s5
                  sllw         t3, s4, a6
                  subw         s0, a0, t2
                  srliw        ra, s9, 11
                  sllw         s7, a6, t5
                  srliw        s1, s7, 13
                  sraiw        s2, s1, 20
                  sraw         a2, s3, s2
                  slliw        t3, s7, 26
                  sraw         s7, a0, t5
                  remuw        t5, t2, t5
                  remw         zero, a6, a2
                  remuw        s0, s7, s8
                  subw         a0, a3, s9
                  sraiw        s9, t4, 22
                  remw         s5, s9, s0
                  sraiw        s0, a6, 23
                  addiw        a1, s3, -1458
                  remuw        s3, a7, s1
                  divuw        s4, a5, s8
                  remw         t3, s11, t3
                  divw         a6, tp, a6
                  addw         t6, s0, a4
                  mulw         sp, t4, a7
                  addiw        s9, s4, 547
                  mulw         s1, a7, gp
                  sraiw        a5, t0, 12
                  remw         t1, s11, sp
                  remw         s7, t6, s7
                  mulw         s3, a7, t3
                  remuw        s2, tp, gp
                  remw         s3, a2, t2
                  sraiw        a0, zero, 31
                  addiw        t5, a2, 1247
                  sraiw        a1, t4, 30
                  srliw        a0, a5, 17
                  sraw         t0, a3, a3
                  sllw         s5, zero, t4
                  srlw         gp, t2, t4
                  slliw        s11, s6, 3
                  mulw         gp, t4, gp
                  slliw        t3, a2, 4
                  subw         zero, a4, s3
                  mulw         t1, a1, a7
                  sllw         s6, s5, a1
                  divw         s4, a7, t0
                  slliw        t0, s5, 5
                  remuw        t5, s3, tp
                  sllw         gp, s11, a0
                  slliw        gp, gp, 22
                  addw         s3, s11, zero
                  sraiw        t3, s7, 18
                  remuw        gp, a5, s3
                  addw         t4, sp, sp
                  divuw        t6, t0, s9
                  sraw         t2, s1, s9
                  sllw         s9, s11, s8
                  divuw        sp, a1, t4
                  sraw         a1, s1, s11
                  srlw         a6, a5, t4
                  slliw        s9, s2, 23
                  sllw         s9, s2, a6
                  subw         s6, t3, zero
                  remuw        s2, ra, a2
                  remuw        s1, a3, t2
                  divw         s2, a2, s1
                  srlw         s5, a7, a4
                  divw         sp, s2, s10
                  slliw        t5, gp, 27
                  ld           gp, 8(s8)
                  addi         s8, s8, 24
                  srliw        sp, s8, 20
12005:            addi x10, x3, 0
12005:            jalr x10, x10, 0
sub_1:            remw         sp, sp, a3
                  addw         s7, zero, a7
                  addi         s8, s8, -80
                  mulw         s9, a7, t5
                  sllw         t0, s0, s8
                  sd           gp, 8(s8)
                  sllw         a0, a1, a5
                  sraw         zero, s2, s3
                  slliw        t4, s1, 13
                  subw         a6, s3, t2
                  mulw         s4, a6, s5
                  mulw         a0, tp, s10
                  la           s9, sub_2
                  divuw        a3, a1, t3
                  divw         t4, s5, s8
                  addi         s9, s9, -732
                  srlw         a0, t0, a6
                  mulw         t2, a3, t4
                  divw         a0, a4, s9
                  sllw         ra, s4, sp
                  bgeu         t2, gp, sub_1_j2 #branch to jump instr
                  divuw        a0, s2, t2
                  remw         s7, a4, s7
sub_1_j2:         jalr         gp, s9, 733 #jump sub_1 -> sub_2
                  sraw         s5, s6, tp
                  mulw         s11, a2, a6
                  remuw        s5, a6, s2
                  remuw        gp, s3, s9
                  addiw        t2, s9, 144
                  sraiw        sp, s2, 16
                  divw         a4, s8, gp
                  subw         s4, t2, t4
                  subw         t5, s5, a3
                  subw         a6, s3, sp
                  subw         t5, s2, a1
                  addw         t3, a3, a1
                  remw         a4, a5, s4
                  srliw        s11, t1, 7
                  sllw         a3, a7, a5
                  subw         t6, t5, t6
                  remuw        a7, t2, a1
                  divw         a1, t5, a4
                  remw         zero, t0, a1
                  sraw         gp, a4, s9
                  subw         s1, a6, zero
                  divuw        a7, s8, s11
                  srliw        t6, t4, 3
                  divw         a5, s6, zero
                  remw         t5, t0, s1
                  sraiw        sp, s1, 26
                  subw         a2, t6, s4
                  mulw         s2, s10, t0
                  ld           gp, 8(s8)
                  sraw         a4, t2, tp
                  addi         s8, s8, 80
                  subw         a5, a0, s8
                  srlw         s3, t5, a4
57:               addi x25, x3, 1
57:               jalr x25, x25, 0
sub_3:            sllw         t1, s5, gp
                  srliw        s7, sp, 6
                  addi         s8, s8, -80
                  sllw         t0, a5, s3
                  sd           gp, 8(s8)
                  sraiw        t6, s9, 20
                  slliw        t1, s2, 6
                  subw         t5, a1, zero
                  sllw         a5, t0, a0
                  sllw         a6, t5, a2
                  slliw        a7, a0, 23
                  sraw         s2, s6, s10
                  addiw        a3, s6, -532
                  divuw        t1, t0, s10
sub_3_j5:         jal          gp, sub_4 #jump sub_3 -> sub_4
                  divuw        a0, a4, s6
                  srliw        gp, s0, 31
                  srlw         s2, a3, a6
                  remuw        t0, s7, t2
                  addiw        s11, t5, 72
                  srliw        s6, zero, 8
sub_3_j6:         jal          gp, sub_5 #jump sub_3 -> sub_5
                  la           sp, region_0+498 #start riscv_hazard_instr_stream_0
                  srliw        ra, a0, 19
                  divuw        t2, t0, t2
                  addw         ra, t0, s7
                  divw         ra, t2, a0
                  divuw        t5, ra, t0
                  divuw        t5, t2, a0
                  divw         t5, t5, s7
                  lwu          t0, 6(sp)
                  lbu          t5, -57(sp)
                  remuw        s7, s7, t2
                  lb           t5, 13(sp)
                  lbu          a0, -33(sp)
                  remw         t0, ra, t0
                  sb           t5, 3(sp)
                  lb           ra, 50(sp)
                  remuw        t0, s7, s7
                  sh           s7, -38(sp)
                  lb           s7, 40(sp)
                  lbu          s7, 20(sp)
                  lh           s7, 26(sp)
                  mulw         s7, t5, s7
                  sb           s7, -5(sp)
                  slliw        s7, t5, 12
                  lb           t5, 55(sp)
                  srlw         a0, t2, s7
                  lb           a0, 32(sp)
                  sb           ra, 38(sp)
                  lh           ra, -6(sp)
                  lb           a0, 3(sp)
                  lhu          t0, -40(sp)
                  addw         a0, ra, t2
                  remw         a0, s7, t2
                  slliw        s7, ra, 25
                  lb           t2, -41(sp)
                  srlw         t5, t0, s7
                  lb           s7, 60(sp)
                  lb           t2, 51(sp)
                  mulw         t5, a0, t5
                  remuw        a0, a0, t0
                  lwu          t0, -34(sp)
                  sb           ra, -23(sp)
                  lbu          t2, -51(sp) #end riscv_hazard_instr_stream_0
                  la           a0, region_1+136 #start load_store_instr_stream_0
                  la           a7, region_0+1237 #start load_store_instr_stream_1
                  sh           t4, 329(a7)
                  lh           s3, 606(a0)
                  sb           t5, -112(a7)
                  lb           a3, 612(a7)
                  lbu          sp, 286(a7)
                  lb           a2, 928(a0)
                  lb           s11, -596(a7)
                  lhu          gp, -743(a7)
                  lhu          a5, -1001(a7)
                  sb           gp, 1640(a0)
                  lb           a1, -59(a7)
                  sh           s9, 70(a0)
                  sh           t3, -379(a7)
                  sb           s4, 1085(a0)
                  sb           zero, -508(a7) #end load_store_instr_stream_1
                  lb           s6, 26(a0) #end load_store_instr_stream_0
                  la           a2, amo_0+56 #start riscv_lr_sc_instr_stream_0
                  divuw        s6, s8, ra
                  lr.d          a5, (a2)
                  addiw        s0, t3, -1165
                  slliw        a6, ra, 8
                  sc.d.aq       s7, sp, (a2) #end riscv_lr_sc_instr_stream_0
                  la           ra, region_0+1923 #start load_store_instr_stream_1
                  la           s9, region_0+363 #start load_store_instr_stream_0
                  sh           s1, -3(ra)
                  lh           a5, 43(ra)
                  lbu          s11, -29(ra)
                  lb           a7, -26(ra)
                  lbu          a1, 6(s9)
                  sb           zero, -10(s9)
                  lb           s5, 0(s9)
                  lbu          t6, 2(s9)
                  lbu          s6, 8(s9)
                  sb           a2, 26(ra)
                  lbu          a5, 24(ra) #end load_store_instr_stream_1
                  lw           t0, -7(s9) #end load_store_instr_stream_0
sub_3_2:          jal          gp, 3f
0:                jal          ra, 7f
1:                jal          s3, 14f
2:                jal          t6, 10f
3:                jal          ra, 1b
4:                jal          s6, 15f
5:                jal          t5, 0b
6:                jal          ra, 16f
7:                jal          ra, 12f
8:                jal          a0, 2b
9:                jal          ra, 4b
10:               jal          s1, 9b
11:               jal          t1, 6b
12:               jal          a2, 17f
13:               jal          t6, 8b
14:               jal          t1, 18f
15:               jal          t1, 19f
16:               jal          ra, 13b
17:               jal          ra, 11b
18:               jal          ra, 5b
19:               sraw         t5, s5, a3
                  la           s6, region_0+1200 #start riscv_load_store_hazard_instr_stream_0
                  lbu          s5, -61(s6)
                  lbu          t0, -61(s6)
                  lbu          s4, -61(s6)
                  lb           a6, -61(s6)
                  sllw         t3, a2, sp
                  sb           t4, -61(s6)
                  lb           s11, -61(s6)
                  lb           a7, -42(s6)
                  lh           a4, -42(s6)
                  lbu          a7, -42(s6)
                  lh           a3, -42(s6)
                  lbu          t4, -42(s6)
                  lb           s2, 31(s6)
                  lbu          t0, 31(s6)
                  lbu          s3, 31(s6) #end riscv_load_store_hazard_instr_stream_0
                  la           a2, region_1+400 #start riscv_load_store_rand_instr_stream_0
                  lbu          s7, 117(a2)
                  divuw        t2, a1, s7
                  srlw         s11, sp, a2
                  sb           sp, 38(a2)
                  lbu          t4, -127(a2)
                  lbu          s11, 237(a2)
                  srliw        sp, s8, 29
                  remw         s4, s7, gp
                  addiw        t4, a4, -918
                  sllw         ra, s0, s9
                  lbu          s2, 102(a2)
                  sllw         t6, a7, a4
                  remw         t2, a6, t5
                  sh           ra, 30(a2)
                  sw           a6, 232(a2)
                  divw         s4, s9, a5
                  lbu          a7, -147(a2)
                  sh           s9, -22(a2)
                  sb           sp, 96(a2)
                  divuw        s0, sp, t3
                  subw         s5, gp, a3
                  sb           a3, 15(a2)
                  srlw         s4, a6, s10
                  addw         a5, s7, a2
                  remw         s11, zero, t6
                  lhu          s6, -198(a2)
                  mulw         a0, a3, zero
                  addiw        t0, s0, 1604
                  sb           t1, -36(a2)
                  lbu          a6, 122(a2)
                  addw         s3, a5, a0
                  lbu          s4, 78(a2)
                  lh           t0, 38(a2)
                  lbu          t0, 116(a2)
                  lb           s1, -189(a2)
                  lb           s5, -226(a2)
                  lbu          t2, 179(a2) #end riscv_load_store_rand_instr_stream_0
                  la           a2, amo_0+8 #start riscv_amo_instr_stream_0
                  la           s11, amo_0+8
                  la           sp, amo_0+0
                  la           t2, amo_0+0
                  amoor.d.aq    a6, s6, (t2)
                  amomaxu.d.rl  a5, zero, (a2)
                  subw         s0, s1, s11
                  amominu.d.rl  t5, s7, (sp)
                  amomax.d.rl   s9, s7, (t2)
                  amomin.d.rl   s6, t5, (a2)
                  amomin.d      ra, t0, (t2)
                  divuw        s6, a6, s4
                  slliw        t1, gp, 15
                  addw         t5, a5, t4
                  sraw         t5, s6, ra
                  amoadd.d      gp, a2, (a2)
                  amomin.d      t0, s10, (a2) #end riscv_amo_instr_stream_0
                  addi         a2, zero, 5 #init loop 0 counter
                  sllw         a0, t2, s1
                  divuw        a3, t5, s10
                  srliw        ra, s5, 11
                  srlw         s9, s8, s3
                  srlw         t2, t5, ra
                  addiw        a6, s7, 1795
                  remw         s11, s2, s4
                  addi         a4, zero, 13 #init loop 0 limit
sub_3_5_0_t:      subw         s9, s8, t1
                  divw         t6, t3, s0
                  addi         a2, a2, 8 #update loop 0 counter
                  addiw        s7, s0, 1809
                  addiw        a5, s6, 1947
                  sraiw        a7, s6, 6
                  divuw        ra, t6, t3
                  mulw         s0, ra, a4
                  subw         s0, t3, s10
                  srlw         t0, t6, s10
                  srlw         zero, t2, a1
                  remuw        s11, s5, ra
                  mulw         a6, s9, a2
                  remw         ra, a3, zero
                  mulw         t1, a6, s5
                  srlw         s7, t0, t0
                  remuw        s11, a1, s11
                  addw         a0, t5, ra
                  divw         s9, a4, s11
                  bne          a2, a4, sub_3_5_0_t #branch for loop 0
                  addw         a5, s9, s5
                  srlw         s1, s0, s9
                  addiw        s7, s8, -611
                  divw         t2, a5, ra
                  remuw        sp, a3, a2
                  sraiw        a3, a5, 6
                  addiw        a7, t0, 750
                  srlw         s7, t1, s4
                  remw         s4, a5, s8
                  remuw        a5, s5, s9
                  mulw         gp, s2, ra
                  subw         s2, s0, s5
                  divw         ra, s8, s11
                  sllw         s1, s4, s2
                  addw         s11, gp, s5
                  sllw         a6, tp, sp
                  subw         a4, s2, a0
                  sraw         s2, a4, s8
                  sraw         ra, s9, t0
                  sraiw        s7, a3, 6
                  addw         a2, s8, t6
                  addiw        s1, a2, 1069
                  sraiw        s7, a2, 30
                  slliw        s3, s9, 9
                  sraiw        a3, s1, 15
                  remw         zero, a0, a4
                  slliw        a3, s1, 1
                  srliw        t2, a4, 23
                  sllw         a3, s7, s8
                  subw         s9, gp, s8
                  sllw         gp, t2, s9
                  divw         zero, a3, t3
                  sllw         a0, sp, s10
                  addw         a1, a5, t4
                  sraiw        s1, gp, 26
                  subw         s1, t6, t6
                  sraw         t1, a5, gp
                  mulw         a1, s7, sp
                  slliw        s9, s4, 12
                  sraw         a0, s0, ra
                  mulw         t3, ra, t4
                  remw         s6, t5, t0
                  remw         a2, s5, s6
                  divuw        a7, a6, sp
                  divuw        a0, s9, a1
                  sraiw        zero, s0, 16
                  sraw         t3, a2, s2
                  sllw         ra, s10, t6
                  remuw        s0, tp, a5
                  sraw         s1, s1, s4
                  addiw        t1, a1, 872
                  slliw        s1, t5, 23
                  divuw        t0, s3, s2
                  sraiw        s11, s1, 25
                  sraw         s9, a2, s10
                  sraiw        t1, a7, 4
                  divw         t5, t2, s0
                  addiw        a5, zero, -1720
                  srliw        a6, s7, 16
                  subw         s3, s3, s9
                  srlw         a2, s9, zero
                  addw         t0, a6, s6
                  subw         ra, t0, gp
                  mulw         a7, t3, s6
                  srlw         a1, t3, t5
                  remw         t0, t3, gp
                  sraiw        s4, s6, 14
                  addiw        t2, t3, 891
                  sraw         sp, s5, a5
                  mulw         sp, s8, t0
                  slliw        t5, t6, 26
                  divuw        a3, s9, ra
                  divw         t4, s0, t2
                  sraw         t1, s8, s5
                  addw         s4, s11, a2
                  addw         s0, sp, a4
                  srlw         s1, s2, s11
                  remw         s2, tp, s3
                  addiw        a2, a0, -878
                  divuw        s11, s1, s8
                  addw         gp, a5, a1
                  srlw         a1, a5, t1
                  sraiw        t4, t0, 31
                  slliw        a0, s4, 28
                  sraw         a2, a0, a5
                  addw         s7, ra, t3
                  sllw         a6, s3, tp
                  sraw         s3, s4, sp
                  addw         a7, s8, s5
                  srliw        s11, zero, 27
                  addiw        a3, zero, -1681
                  srliw        t1, t1, 8
                  slliw        gp, s7, 3
                  mulw         t0, ra, zero
                  mulw         s9, t5, t0
                  subw         s7, s4, a6
                  divw         gp, s10, s0
                  slliw        ra, s11, 1
                  divuw        s0, tp, t6
                  sllw         s1, s7, s9
                  slliw        ra, s3, 8
                  sllw         s6, s5, s6
                  sraw         a1, zero, a2
                  divw         s11, t0, t4
                  slliw        t4, s6, 31
                  slliw        t3, gp, 3
                  remw         t0, t4, t4
                  remuw        gp, tp, zero
                  sllw         t1, sp, gp
                  remw         t5, s0, a1
                  sllw         a6, t2, s0
                  addiw        gp, s9, -1267
                  divw         s4, a1, a5
                  slliw        s1, a4, 8
                  srlw         sp, a5, ra
                  divuw        a3, s6, a7
                  srliw        t1, s5, 31
                  remuw        t6, ra, t2
                  sllw         s11, s10, tp
                  addw         s1, s8, a7
                  divuw        t2, zero, sp
                  mulw         t1, a5, s2
                  addiw        a3, t1, -477
                  sllw         s5, s6, s7
                  addw         s4, a4, a5
                  srliw        a4, a3, 21
                  slliw        a2, t3, 6
                  sraiw        a3, t4, 31
                  remuw        a1, a0, s4
                  mulw         t2, s4, ra
                  subw         a2, a4, t4
                  sraiw        a5, a6, 4
                  sllw         s11, a6, s3
                  srliw        s2, a2, 14
                  addiw        s7, s10, 1878
                  divw         s2, tp, a6
                  slliw        zero, gp, 0
                  divuw        t1, a7, ra
                  divw         t1, t3, s10
                  sraw         a0, a1, a2
                  divw         s4, a3, sp
                  addw         t5, t0, t2
                  remw         a2, s3, a7
                  sllw         t5, t2, a2
                  mulw         s3, s10, t0
                  addiw        a3, t0, 1534
                  sllw         sp, t2, a3
                  sllw         zero, a5, a7
                  subw         t2, gp, t3
                  divw         a6, a6, t2
                  srliw        s5, tp, 30
                  sraiw        a7, s8, 13
                  mulw         t2, s8, t2
                  remuw        t0, tp, t0
                  slliw        sp, a2, 17
                  srliw        s0, a0, 27
                  remw         s2, t6, t2
                  addiw        t5, a5, -939
                  remw         s4, s11, ra
                  sraiw        a6, s1, 6
                  divw         t0, a5, s11
                  srliw        sp, s7, 28
                  remuw        t4, sp, sp
                  divuw        gp, a3, a7
                  divw         a2, t0, a4
                  mulw         t2, t5, t4
                  sllw         a4, t0, s0
                  srlw         gp, s6, sp
                  divuw        t2, zero, sp
                  remw         s9, t4, s6
                  addiw        a2, a7, 1591
                  remuw        s7, s1, tp
                  addw         s6, ra, t3
                  slliw        ra, a0, 30
                  slliw        zero, s0, 24
                  sllw         s3, s8, a0
                  srliw        s11, s3, 4
                  divw         s5, s0, a1
                  remuw        a5, gp, s8
                  mulw         s7, t3, s0
                  addw         t2, ra, zero
                  subw         s4, zero, a1
                  sraw         a7, tp, a4
                  addiw        ra, a4, 1711
                  mulw         s5, s7, a5
                  divw         s3, s9, a2
                  sllw         t0, t3, s2
                  slliw        t6, s3, 26
                  addiw        ra, sp, -1292
                  divuw        ra, s1, s8
                  addw         a0, s0, a1
                  srlw         a0, s11, s4
                  slliw        t5, s8, 19
                  slliw        a3, s5, 30
                  sraw         t1, zero, t6
                  divw         a6, a1, t5
                  srlw         s11, a6, a1
                  sllw         a2, a1, t0
                  sllw         ra, t2, ra
                  srlw         s9, s2, t4
                  addw         a5, s10, s0
                  remuw        t6, t3, s4
                  sllw         t4, s10, a7
                  sllw         a2, a5, s0
                  subw         zero, a7, s6
                  divuw        a1, a5, a2
                  addw         t0, s9, a6
                  remw         s11, s7, t5
                  mulw         sp, a1, t6
                  divw         t5, tp, s4
                  divuw        s1, t6, s0
                  addiw        s0, s2, -43
                  sllw         t6, s8, a0
                  addw         s11, s2, ra
                  divuw        t5, s1, s10
                  sraw         s11, a5, s2
                  subw         t6, s6, tp
                  mulw         s9, gp, s8
                  addw         t5, s4, s8
                  slliw        s2, s9, 29
                  divw         ra, s11, s1
                  addw         t4, s0, s9
                  divuw        t5, s4, s7
                  remuw        a2, s7, a5
                  slliw        s2, a6, 6
                  subw         a0, s11, gp
                  subw         s5, s11, a7
                  remw         s1, s8, s11
                  addw         a5, s7, s4
                  addw         zero, t3, s10
                  addw         s9, gp, a4
                  slliw        s4, s2, 4
                  mulw         t3, t3, s1
                  sraw         s9, ra, a6
                  srlw         a2, s11, t1
                  addiw        gp, a6, -1355
                  divuw        t3, a6, s8
                  divw         s6, ra, s1
                  sllw         s1, a0, s2
                  addw         s6, s4, t0
                  remuw        s0, a4, t2
                  sllw         a5, a0, a4
                  addiw        s5, s6, 1727
                  mulw         a6, a2, a6
                  addw         s4, s1, t2
                  remuw        ra, t6, s7
                  sraw         a7, s6, s6
                  srlw         t1, zero, zero
                  subw         t5, s10, a6
                  addw         a1, s10, s5
                  sllw         t4, t4, sp
                  remw         s5, s3, s4
                  srlw         s9, a5, a7
                  sraiw        t0, t6, 30
                  sraiw        a1, s7, 6
                  sraiw        a1, s7, 23
                  addiw        a2, s1, 889
                  subw         t4, s7, s4
                  slliw        a0, a1, 9
                  slliw        zero, t6, 22
                  remuw        s7, t1, s7
                  sraw         a1, gp, s3
                  addiw        s5, t0, 815
                  mulw         sp, s7, a3
                  srlw         a1, a6, t5
                  addiw        a0, t1, -837
                  divw         t2, a7, ra
                  addiw        t1, tp, -561
                  divw         s2, ra, t1
                  sllw         a1, s8, a7
                  slliw        a3, s5, 12
                  divw         t0, t0, zero
                  remuw        a7, s5, tp
                  sraw         s0, tp, t6
                  addw         s3, a0, s0
                  sraw         a2, s5, t5
                  addw         s1, a3, a6
                  srliw        s7, s6, 12
                  sraw         t1, ra, tp
                  remw         s5, s5, s4
                  slliw        a6, s11, 13
                  sraiw        a0, s3, 7
                  remw         a1, s4, a1
                  addw         s6, t5, s0
                  addiw        t3, s4, -1891
                  srlw         s3, a7, a3
                  srlw         t1, t4, tp
                  sllw         t4, s0, tp
                  remw         s2, s9, s7
                  divuw        gp, s10, a7
                  divw         t1, ra, s1
                  slliw        t6, t1, 8
                  sraiw        a0, t1, 18
                  srliw        a6, a2, 27
                  addiw        t6, s7, -294
                  sllw         s4, s10, t5
                  srlw         a5, s1, s11
                  sllw         a1, t5, t3
                  srlw         a0, s1, a4
                  sraw         ra, a5, t0
                  addiw        t5, t5, -1229
                  addiw        s0, zero, -481
                  subw         a6, tp, s2
                  srlw         s11, a2, s2
                  srlw         s0, a2, s5
                  subw         s3, s10, a7
                  subw         a1, s6, s8
                  srlw         t1, a3, s4
                  addiw        zero, ra, 1563
                  addiw        s11, sp, -1379
                  remuw        s3, t2, s5
                  remuw        t4, a0, t3
                  remuw        gp, s8, t6
                  addw         a5, s8, s9
                  subw         t4, t2, s6
                  addw         a6, s0, t4
                  addiw        a6, s5, 1228
                  divuw        a5, a4, a2
                  slliw        t0, a2, 16
                  slliw        t1, s6, 30
                  divuw        sp, sp, a2
                  divw         t3, s1, tp
                  divuw        t0, s2, t5
                  srlw         t3, sp, a7
                  srliw        a7, s10, 3
                  remw         ra, t3, s1
                  subw         s7, s11, t6
                  remw         s5, a7, s1
                  srlw         s7, s2, a7
                  divw         s1, s8, s5
                  addw         s2, a7, s5
                  remuw        a3, s3, s8
                  slliw        s7, t1, 22
                  divuw        a5, a2, gp
                  addw         s4, t6, ra
                  remw         s7, s6, s7
                  srliw        a3, s0, 16
                  subw         s11, s9, a2
                  srlw         ra, s2, t1
                  divw         s4, t1, s8
                  remw         a2, a6, gp
                  addw         t1, tp, s11
                  remuw        a3, s4, a1
                  divuw        ra, t4, s1
                  sllw         t6, a4, tp
                  slliw        s7, s9, 28
                  divuw        s11, s4, s9
                  srlw         a4, t4, t3
                  sraw         zero, t4, a5
                  srliw        a7, t2, 24
                  subw         t6, a1, a7
                  addiw        a7, t4, -1409
                  remuw        s7, a6, t4
                  ld           gp, 8(s8)
                  sllw         t4, t2, s4
                  addi         s8, s8, 80
                  slliw        t3, s5, 10
581:              addi x15, x3, 1
581:              jalr x15, x15, 0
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
.word 0x5daca5d1, 0xdb2870ef, 0xae2b68c9, 0xfbe6109e, 0x6fed7d73, 0x2794464c, 0x67fa2db4, 0x5ac98384
.word 0x0f371dbe, 0xc86fd6f7, 0x6ebb3466, 0x044455e4, 0x2938b134, 0x53442f6e, 0x61b357eb, 0xd586e2f9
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
                  addi x4, x4, -4
                  sd  x24, (x4)
                  add x24, x4, zero
                  addi x24, x24, -256
                  sd  x1, 8(x24)
                  sd  x2, 16(x24)
                  sd  x3, 24(x24)
                  sd  x4, 32(x24)
                  sd  x5, 40(x24)
                  sd  x6, 48(x24)
                  sd  x7, 56(x24)
                  sd  x8, 64(x24)
                  sd  x9, 72(x24)
                  sd  x10, 80(x24)
                  sd  x11, 88(x24)
                  sd  x12, 96(x24)
                  sd  x13, 104(x24)
                  sd  x14, 112(x24)
                  sd  x15, 120(x24)
                  sd  x16, 128(x24)
                  sd  x17, 136(x24)
                  sd  x18, 144(x24)
                  sd  x19, 152(x24)
                  sd  x20, 160(x24)
                  sd  x21, 168(x24)
                  sd  x22, 176(x24)
                  sd  x23, 184(x24)
                  sd  x24, 192(x24)
                  sd  x25, 200(x24)
                  sd  x26, 208(x24)
                  sd  x27, 216(x24)
                  sd  x28, 224(x24)
                  sd  x29, 232(x24)
                  sd  x30, 240(x24)
                  sd  x31, 248(x24)
                  add x4, x24, zero
                  csrr x30, 0x300 # MSTATUS
                  csrr x30, 0x342 # MCAUSE
                  srli x30, x30, 63
                  bne x30, x0, mmode_intr_handler

mmode_exception_handler:
                  csrr x30, 0x341 # MEPC
                  csrr x30, 0x342 # MCAUSE
                  li x5, 0x3 # BREAKPOINT
                  beq x30, x5, ebreak_handler
                  li x5, 0x8 # ECALL_UMODE
                  beq x30, x5, ecall_handler
                  li x5, 0x9 # ECALL_SMODE
                  beq x30, x5, ecall_handler
                  li x5, 0xb # ECALL_MMODE
                  beq x30, x5, ecall_handler
                  li x5, 0x1
                  beq x30, x5, instr_fault_handler
                  li x5, 0x5
                  beq x30, x5, load_fault_handler
                  li x5, 0x7
                  beq x30, x5, store_fault_handler
                  li x5, 0xc
                  beq x30, x5, pt_fault_handler
                  li x5, 0xd
                  beq x30, x5, pt_fault_handler
                  li x5, 0xf
                  beq x30, x5, pt_fault_handler
                  li x5, 0x2 # ILLEGAL_INSTRUCTION
                  beq x30, x5, illegal_instr_handler
                  csrr x5, 0x343 # MTVAL
                  1: la x26, test_done
                  jalr x1, x26, 0

ecall_handler:    
                  la x30, _start
                  sd x0, 0(x30)
                  sd x1, 8(x30)
                  sd x2, 16(x30)
                  sd x3, 24(x30)
                  sd x4, 32(x30)
                  sd x5, 40(x30)
                  sd x6, 48(x30)
                  sd x7, 56(x30)
                  sd x8, 64(x30)
                  sd x9, 72(x30)
                  sd x10, 80(x30)
                  sd x11, 88(x30)
                  sd x12, 96(x30)
                  sd x13, 104(x30)
                  sd x14, 112(x30)
                  sd x15, 120(x30)
                  sd x16, 128(x30)
                  sd x17, 136(x30)
                  sd x18, 144(x30)
                  sd x19, 152(x30)
                  sd x20, 160(x30)
                  sd x21, 168(x30)
                  sd x22, 176(x30)
                  sd x23, 184(x30)
                  sd x24, 192(x30)
                  sd x25, 200(x30)
                  sd x26, 208(x30)
                  sd x27, 216(x30)
                  sd x28, 224(x30)
                  sd x29, 232(x30)
                  sd x30, 240(x30)
                  sd x31, 248(x30)
                  la x26, write_tohost
                  jalr x0, x26, 0

instr_fault_handler:
                  add x24, x4, zero
                  ld  x1, 8(x24)
                  ld  x2, 16(x24)
                  ld  x3, 24(x24)
                  ld  x4, 32(x24)
                  ld  x5, 40(x24)
                  ld  x6, 48(x24)
                  ld  x7, 56(x24)
                  ld  x8, 64(x24)
                  ld  x9, 72(x24)
                  ld  x10, 80(x24)
                  ld  x11, 88(x24)
                  ld  x12, 96(x24)
                  ld  x13, 104(x24)
                  ld  x14, 112(x24)
                  ld  x15, 120(x24)
                  ld  x16, 128(x24)
                  ld  x17, 136(x24)
                  ld  x18, 144(x24)
                  ld  x19, 152(x24)
                  ld  x20, 160(x24)
                  ld  x21, 168(x24)
                  ld  x22, 176(x24)
                  ld  x23, 184(x24)
                  ld  x24, 192(x24)
                  ld  x25, 200(x24)
                  ld  x26, 208(x24)
                  ld  x27, 216(x24)
                  ld  x28, 224(x24)
                  ld  x29, 232(x24)
                  ld  x30, 240(x24)
                  ld  x31, 248(x24)
                  addi x24, x24, 256
                  add x4, x24, zero
                  ld  x24, (x4)
                  addi x4, x4, 4
                  mret

load_fault_handler:
                  add x24, x4, zero
                  ld  x1, 8(x24)
                  ld  x2, 16(x24)
                  ld  x3, 24(x24)
                  ld  x4, 32(x24)
                  ld  x5, 40(x24)
                  ld  x6, 48(x24)
                  ld  x7, 56(x24)
                  ld  x8, 64(x24)
                  ld  x9, 72(x24)
                  ld  x10, 80(x24)
                  ld  x11, 88(x24)
                  ld  x12, 96(x24)
                  ld  x13, 104(x24)
                  ld  x14, 112(x24)
                  ld  x15, 120(x24)
                  ld  x16, 128(x24)
                  ld  x17, 136(x24)
                  ld  x18, 144(x24)
                  ld  x19, 152(x24)
                  ld  x20, 160(x24)
                  ld  x21, 168(x24)
                  ld  x22, 176(x24)
                  ld  x23, 184(x24)
                  ld  x24, 192(x24)
                  ld  x25, 200(x24)
                  ld  x26, 208(x24)
                  ld  x27, 216(x24)
                  ld  x28, 224(x24)
                  ld  x29, 232(x24)
                  ld  x30, 240(x24)
                  ld  x31, 248(x24)
                  addi x24, x24, 256
                  add x4, x24, zero
                  ld  x24, (x4)
                  addi x4, x4, 4
                  mret

store_fault_handler:
                  add x24, x4, zero
                  ld  x1, 8(x24)
                  ld  x2, 16(x24)
                  ld  x3, 24(x24)
                  ld  x4, 32(x24)
                  ld  x5, 40(x24)
                  ld  x6, 48(x24)
                  ld  x7, 56(x24)
                  ld  x8, 64(x24)
                  ld  x9, 72(x24)
                  ld  x10, 80(x24)
                  ld  x11, 88(x24)
                  ld  x12, 96(x24)
                  ld  x13, 104(x24)
                  ld  x14, 112(x24)
                  ld  x15, 120(x24)
                  ld  x16, 128(x24)
                  ld  x17, 136(x24)
                  ld  x18, 144(x24)
                  ld  x19, 152(x24)
                  ld  x20, 160(x24)
                  ld  x21, 168(x24)
                  ld  x22, 176(x24)
                  ld  x23, 184(x24)
                  ld  x24, 192(x24)
                  ld  x25, 200(x24)
                  ld  x26, 208(x24)
                  ld  x27, 216(x24)
                  ld  x28, 224(x24)
                  ld  x29, 232(x24)
                  ld  x30, 240(x24)
                  ld  x31, 248(x24)
                  addi x24, x24, 256
                  add x4, x24, zero
                  ld  x24, (x4)
                  addi x4, x4, 4
                  mret

ebreak_handler:   
                  csrr  x30, 0x341
                  addi  x30, x30, 4
                  csrw  0x341, x30
                  add x24, x4, zero
                  ld  x1, 8(x24)
                  ld  x2, 16(x24)
                  ld  x3, 24(x24)
                  ld  x4, 32(x24)
                  ld  x5, 40(x24)
                  ld  x6, 48(x24)
                  ld  x7, 56(x24)
                  ld  x8, 64(x24)
                  ld  x9, 72(x24)
                  ld  x10, 80(x24)
                  ld  x11, 88(x24)
                  ld  x12, 96(x24)
                  ld  x13, 104(x24)
                  ld  x14, 112(x24)
                  ld  x15, 120(x24)
                  ld  x16, 128(x24)
                  ld  x17, 136(x24)
                  ld  x18, 144(x24)
                  ld  x19, 152(x24)
                  ld  x20, 160(x24)
                  ld  x21, 168(x24)
                  ld  x22, 176(x24)
                  ld  x23, 184(x24)
                  ld  x24, 192(x24)
                  ld  x25, 200(x24)
                  ld  x26, 208(x24)
                  ld  x27, 216(x24)
                  ld  x28, 224(x24)
                  ld  x29, 232(x24)
                  ld  x30, 240(x24)
                  ld  x31, 248(x24)
                  addi x24, x24, 256
                  add x4, x24, zero
                  ld  x24, (x4)
                  addi x4, x4, 4
                  mret

illegal_instr_handler:
                  csrr  x30, 0x341
                  addi  x30, x30, 4
                  csrw  0x341, x30
                  add x24, x4, zero
                  ld  x1, 8(x24)
                  ld  x2, 16(x24)
                  ld  x3, 24(x24)
                  ld  x4, 32(x24)
                  ld  x5, 40(x24)
                  ld  x6, 48(x24)
                  ld  x7, 56(x24)
                  ld  x8, 64(x24)
                  ld  x9, 72(x24)
                  ld  x10, 80(x24)
                  ld  x11, 88(x24)
                  ld  x12, 96(x24)
                  ld  x13, 104(x24)
                  ld  x14, 112(x24)
                  ld  x15, 120(x24)
                  ld  x16, 128(x24)
                  ld  x17, 136(x24)
                  ld  x18, 144(x24)
                  ld  x19, 152(x24)
                  ld  x20, 160(x24)
                  ld  x21, 168(x24)
                  ld  x22, 176(x24)
                  ld  x23, 184(x24)
                  ld  x24, 192(x24)
                  ld  x25, 200(x24)
                  ld  x26, 208(x24)
                  ld  x27, 216(x24)
                  ld  x28, 224(x24)
                  ld  x29, 232(x24)
                  ld  x30, 240(x24)
                  ld  x31, 248(x24)
                  addi x24, x24, 256
                  add x4, x24, zero
                  ld  x24, (x4)
                  addi x4, x4, 4
                  mret

pt_fault_handler: 
                  nop

.align 2
mmode_intr_handler:
                  csrr  x30, 0x300 # MSTATUS;
                  csrr  x30, 0x304 # MIE;
                  csrr  x30, 0x344 # MIP;
                  csrrc x30, 0x344, x30 # MIP;
                  add x24, x4, zero
                  ld  x1, 8(x24)
                  ld  x2, 16(x24)
                  ld  x3, 24(x24)
                  ld  x4, 32(x24)
                  ld  x5, 40(x24)
                  ld  x6, 48(x24)
                  ld  x7, 56(x24)
                  ld  x8, 64(x24)
                  ld  x9, 72(x24)
                  ld  x10, 80(x24)
                  ld  x11, 88(x24)
                  ld  x12, 96(x24)
                  ld  x13, 104(x24)
                  ld  x14, 112(x24)
                  ld  x15, 120(x24)
                  ld  x16, 128(x24)
                  ld  x17, 136(x24)
                  ld  x18, 144(x24)
                  ld  x19, 152(x24)
                  ld  x20, 160(x24)
                  ld  x21, 168(x24)
                  ld  x22, 176(x24)
                  ld  x23, 184(x24)
                  ld  x24, 192(x24)
                  ld  x25, 200(x24)
                  ld  x26, 208(x24)
                  ld  x27, 216(x24)
                  ld  x28, 224(x24)
                  ld  x29, 232(x24)
                  ld  x30, 240(x24)
                  ld  x31, 248(x24)
                  addi x24, x24, 256
                  add x4, x24, zero
                  ld  x24, (x4)
                  addi x4, x4, 4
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
