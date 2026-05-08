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
                  li x5, 0x8000000000001105
                  csrw 0x301, x5
kernel_sp:        
                  la x25, kernel_stack_end

trap_vec_init:    
                  la x5, mtvec_handler
                  ori x5, x5, 0
                  csrw 0x305, x5 # MTVEC

mepc_setup:       
                  la x5, init
                  csrw 0x341, x5

custom_csr_setup: 
                  nop

init_machine_mode:
                  li x5, 0x1800
                  csrw 0x300, x5 # MSTATUS
                  li x5, 0x0
                  csrw 0x304, x5 # MIE
                  mret
init:             
                  li x0, 0x0
                  li x1, 0x3
                  li x2, 0x80000000
                  li x3, 0x80000000
                  li x4, 0x71838159
                  li x5, 0xf96742b5
                  li x6, 0xf055b31b
                  li x7, 0x13ca65cc
                  li x8, 0xc71570a3
                  li x9, 0x2eab1d3e
                  li x10, 0xbfaeb911
                  li x11, 0x983dad66
                  li x12, 0x80000000
                  li x13, 0x1856f4d9
                  li x14, 0xf98da60e
                  li x15, 0xe164b2cb
                  li x16, 0x5
                  li x17, 0x0
                  li x18, 0xf
                  li x19, 0x5
                  li x20, 0x0
                  li x21, 0x3
                  li x22, 0xfb9482d7
                  li x23, 0xf39978c7
                  li x24, 0x80000000
                  li x26, 0x80000000
                  li x27, 0xf4bdbca
                  li x28, 0xfab7269c
                  li x30, 0xf021f039
                  li x31, 0xf48d94b1
                  la x29, user_stack_end
main:             la           s7, sub_1
                  addiw        s8, t0, 656
                  sub          t5, tp, zero
                  mulhu        s2, s11, s3
                  mulhsu       a1, s11, s1
                  divu         s8, a1, t0
                  divu         s10, s9, a1
                  addi         s7, s7, -920
                  c.xor        a3, a2
                  bgeu         a5, a4, main_j2 #branch to jump instr
                  slli         a3, gp, 56
main_j2:          jalr         t1, s7, 921 #jump main -> sub_1
main_0:           jal          t1, 9f
0:                jal          gp, 16f
1:                c.j          3f
2:                c.j          5f
3:                c.j          10f
4:                jal          t1, 12f
5:                c.j          7f
6:                jal          t1, 11f
7:                jal          ra, 15f
8:                jal          ra, 18f
9:                c.j          8b
10:               c.j          13f
11:               c.j          14f
12:               c.j          17f
13:               c.j          20f
14:               jal          ra, 19f
15:               c.j          1b
16:               c.j          6b
17:               c.j          2b
18:               jal          ra, 0b
19:               jal          a2, 4b
20:               c.addi16sp   sp, 64
                  c.or         a5, s1
                  sraw         zero, tp, a3
                  c.add        s11, a6
                  c.subw       a3, a3
                  c.addiw      t3, 25
                  nop
                  srli         a7, s7, 7
                  bgeu         t6, a7, 8f
8:                c.add        t5, t0
                  c.andi       a3, 31
                  c.andi       a5, 1
                  divu         t3, t3, gp
                  lui          s6, 867431
                  c.subw       a4, a2
                  c.mv         s6, gp
                  sraw         s4, tp, gp
                  c.srai       a5, 27
                  sll          t3, a7, s4
                  c.addi       a1, -1
                  c.addi       s5, -1
                  sll          a0, a6, tp
                  sub          s0, s6, t4
                  slli         s2, t0, 8
                  c.andi       a0, 0
                  beq          zero, s2, 34f
                  c.sub        a5, a1
                  addi         t5, a0, -346
                  add          s8, a0, t1
                  c.or         a1, s0
                  remw         ra, a7, a0
                  divu         a0, ra, s1
                  beq          t2, t3, 34f
                  divw         a7, t4, s11
                  subw         t5, zero, s0
                  and          s11, s8, gp
                  addw         t2, a2, t6
                  la           sp, sub_1
                  c.andi       s0, -1
                  addi         sp, sp, 530
                  mulhu        a2, s1, s9
                  slti         ra, ra, 1706
                  srliw        t5, s5, 6
                  bge          s5, t2, main_j1 #branch to jump instr
                  ori          s4, s9, -1653
main_j1:          jalr         t1, sp, -529 #jump main -> sub_1
                  slti         a3, t3, -1518
                  remw         s4, ra, s2
34:               divw         s4, t3, s0
                  la x4, test_done
                  jalr x0, x4, 0
test_done:        
                  li gp, 1
                  ecall
sub_1:            blt          a6, gp, sub_1_stack_p
                  c.sub        a4, a4
sub_1_stack_p:    addi         t4, t4, -96
                  c.add        s6, s7
                  sraiw        a0, a4, 24
                  sd           t1, 8(t4)
                  c.addi       t3, -1
                  sltu         a4, tp, a6
                  la           t2, sub_2
                  or           t3, s7, t1
                  slt          t1, zero, t3
                  divw         t3, a1, s11
                  addi         t2, t2, -56
                  div          zero, a6, a6
                  srlw         s6, a0, a6
                  or           s0, a3, s9
                  c.nop
sub_1_j3:         jalr         t1, t2, 56 #jump sub_1 -> sub_2
sub_1_0:          jal          t1, 8f
0:                c.j          6f
1:                c.j          2f
2:                c.j          7f
3:                jal          s5, 1b
4:                jal          ra, 10f
5:                c.j          11f
6:                c.j          9f
7:                jal          s2, 0b
8:                c.j          3b
9:                jal          s8, 4b
10:               c.j          5b
11:               addw         s6, s2, s1
                  addiw        s8, ra, -1729
                  slliw        t3, a4, 11
                  beq          s9, s8, 13f
                  rem          s1, ra, a4
                  c.addw       s0, s0
                  sra          s4, t4, t1
                  sltiu        t0, t0, -495
                  c.xor        s0, a1
                  c.slli       a5, 1
                  c.bnez       a3, 16f
                  slt          t0, s1, s2
                  c.li         sp, -1
                  remu         s0, a4, a1
13:               srl          a4, s0, t3
                  srliw        s0, zero, 8
                  slt          a3, a6, a5
16:               c.nop
                  slt          gp, t2, s1
                  ori          a4, a0, -96
                  or           a4, t2, s9
                  slliw        t2, a4, 5
                  auipc        s11, 374426
                  sraiw        gp, t5, 23
                  mul          s11, s4, t3
                  srl          t1, s11, t5
                  sub          s3, t3, zero
                  c.srli       a5, 28
                  mulh         s1, ra, s7
                  sub          a3, t3, s5
                  add          ra, s2, gp
                  mulh         t0, a5, t5
                  divw         s5, t4, s11
                  c.beqz       a3, 40f
                  remw         s5, a4, s10
                  c.addi       a5, -1
                  div          s1, a1, ra
                  sraiw        ra, ra, 22
                  sllw         a3, t4, t5
                  c.beqz       a4, 50f
                  sra          s3, a0, s2
40:               bne          t1, s11, 41f
41:               c.nop
                  addw         a7, gp, t6
                  bgeu         t4, sp, 63f
                  xori         t0, a0, -345
                  slliw        t2, s0, 30
                  bge          s2, s7, 54f
                  c.mv         a5, s8
                  sltiu        a5, t5, 970
                  c.lui        s7, 5
50:               slt          s2, t4, t6
                  c.andi       a4, 7
                  remuw        a5, s6, gp
                  divuw        a6, s11, zero
54:               divw         a7, a2, zero
                  c.nop
                  div          a2, t4, gp
                  lui          a2, 405672
                  remu         sp, s3, s1
                  c.addi4spn   a5, sp, 368
                  addi         a3, t0, -372
                  c.andi       a0, 15
                  divuw        t5, ra, s2
63:               remuw        s1, gp, tp
                  slt          s3, s2, s1
                  srlw         s0, t0, s11
                  c.li         t3, 19
                  slli         a1, a2, 1
                  blt          a5, tp, 73f
                  xori         ra, s11, -826
                  divw         a7, zero, s1
                  beq          t0, s0, 73f
                  blt          a6, a6, 80f
73:               srli         t5, t0, 21
                  sllw         t3, s5, s11
                  remu         s1, s9, gp
                  remuw        sp, a0, s9
                  c.slli       a2, 23
                  xor          t3, t2, s6
                  sub          a2, s0, a3
80:               ori          s10, s5, -1691
                  bgeu         gp, s7, 85f
                  mulh         s4, s6, t0
                  slli         s7, sp, 20
                  sub          s4, s3, ra
                  la           s0, sub_2
                  addi         s0, s0, -206
                  srai         zero, s10, 5
                  c.addw       a5, a4
sub_1_j4:         jalr         t1, s0, 207 #jump sub_1 -> sub_2
                  c.or         a0, a2
                  rem          a6, gp, s10
                  c.mv         a6, a7
85:               slliw        t5, t3, 29
                  c.sub        a1, a1
                  ld           t1, 8(t4)
                  sll          zero, a6, tp
                  c.addiw      s0, -1
                  addi         t4, t4, 96
                  mul          s5, t3, tp
                  and          a5, a5, a0
                  c.xor        a5, a3
133:              addi x6, x6, 1
133:              c.jr x6
sub_3:            srli         t5, a0, 39
                  addi         t4, t4, -32
                  sd           t1, 8(t4)
                  mulh         t6, a0, s4
                  mulhu        a5, s8, s10
                  c.srli       a5, 3
sub_3_1:          jal          t1, 13f
0:                jal          ra, 9f
1:                jal          ra, 10f
2:                c.j          1b
3:                jal          a4, 29f
4:                c.j          11f
5:                jal          t3, 7f
6:                c.j          17f
7:                c.j          23f
8:                c.j          3b
9:                jal          t1, 5b
10:               c.j          22f
11:               c.j          2b
12:               c.j          15f
13:               jal          ra, 24f
14:               jal          ra, 18f
15:               jal          t1, 27f
16:               jal          a0, 0b
17:               c.j          16b
18:               jal          ra, 20f
19:               jal          t1, 14b
20:               c.j          21f
21:               jal          t2, 4b
22:               jal          t1, 6b
23:               c.j          28f
24:               c.j          25f
25:               c.j          19b
26:               c.j          12b
27:               c.j          8b
28:               c.j          26b
29:               or           t1, a4, tp
sub_3_42:         jal          t1, 20f
0:                c.j          10f
1:                jal          a1, 17f
2:                jal          t0, 21f
3:                c.j          0b
4:                jal          ra, 13f
5:                c.j          12f
6:                c.j          2b
7:                jal          ra, 14f
8:                c.j          7b
9:                c.j          18f
10:               c.j          9b
11:               c.j          16f
12:               jal          s0, 11b
13:               c.j          5b
14:               jal          gp, 15f
15:               jal          ra, 6b
16:               jal          t6, 3b
17:               jal          ra, 19f
18:               c.j          1b
19:               c.j          22f
20:               c.j          8b
21:               c.j          4b
22:               c.addi16sp   sp, -16
sub_3_35:         jal          t1, 24f
0:                jal          a3, 26f
1:                c.j          4f
2:                c.j          15f
3:                jal          t0, 23f
4:                c.j          19f
5:                jal          ra, 16f
6:                c.j          14f
7:                jal          ra, 5b
8:                jal          ra, 0b
9:                c.j          8b
10:               jal          t5, 1b
11:               jal          ra, 17f
12:               jal          t1, 6b
13:               jal          ra, 11b
14:               c.j          25f
15:               jal          t1, 7b
16:               jal          t1, 10b
17:               jal          gp, 21f
18:               c.j          20f
19:               c.j          22f
20:               jal          s5, 9b
21:               c.j          18b
22:               jal          ra, 3b
23:               jal          t1, 12b
24:               jal          ra, 2b
25:               jal          t1, 13b
26:               c.subw       a5, a3
sub_3_22:         jal          t1, 5f
0:                c.j          1f
1:                c.j          10f
2:                c.j          7f
3:                c.j          8f
4:                jal          ra, 0b
5:                jal          t1, 6f
6:                jal          ra, 3b
7:                c.j          9f
8:                jal          t2, 4b
9:                jal          ra, 11f
10:               jal          t1, 2b
11:               c.xor        a0, a3
sub_3_3:          jal          t1, 17f
0:                jal          t1, 8f
1:                c.j          9f
2:                jal          ra, 25f
3:                jal          ra, 19f
4:                c.j          7f
5:                c.j          0b
6:                jal          t1, 16f
7:                c.j          1b
8:                jal          ra, 26f
9:                jal          gp, 10f
10:               c.j          11f
11:               jal          ra, 21f
12:               jal          t1, 28f
13:               c.j          22f
14:               c.j          20f
15:               jal          s2, 27f
16:               c.j          24f
17:               c.j          6b
18:               jal          t1, 2b
19:               c.j          12b
20:               c.j          23f
21:               c.j          3b
22:               jal          ra, 29f
23:               jal          t6, 5b
24:               jal          ra, 15b
25:               c.j          14b
26:               c.j          13b
27:               c.j          4b
28:               c.j          18b
29:               c.sub        a5, a2
sub_3_2:          jal          t1, 5f
0:                c.j          6f
1:                jal          ra, 4f
2:                c.j          7f
3:                c.j          1b
4:                c.j          21f
5:                c.j          10f
6:                jal          sp, 16f
7:                jal          ra, 11f
8:                c.j          18f
9:                c.j          8b
10:               c.j          13f
11:               jal          ra, 20f
12:               c.j          17f
13:               jal          ra, 19f
14:               c.j          2b
15:               jal          ra, 14b
16:               c.j          3b
17:               c.j          0b
18:               jal          gp, 15b
19:               c.j          9b
20:               c.j          12b
21:               srlw         t2, a6, s11
sub_3_28:         jal          t1, 14f
0:                c.j          4f
1:                jal          ra, 13f
2:                c.j          1b
3:                jal          gp, 15f
4:                c.j          12f
5:                c.j          11f
6:                c.j          8f
7:                jal          ra, 2b
8:                c.j          9f
9:                jal          ra, 3b
10:               jal          t6, 16f
11:               jal          ra, 0b
12:               jal          s3, 10b
13:               c.j          5b
14:               c.j          6b
15:               jal          a7, 7b
16:               c.add        a2, gp
sub_3_29:         jal          t1, 8f
0:                c.j          6f
1:                jal          ra, 12f
2:                c.j          18f
3:                jal          ra, 13f
4:                jal          ra, 20f
5:                jal          t0, 24f
6:                jal          ra, 11f
7:                c.j          27f
8:                c.j          10f
9:                jal          t1, 25f
10:               jal          t1, 23f
11:               c.j          1b
12:               c.j          28f
13:               jal          t1, 15f
14:               jal          s10, 5b
15:               c.j          22f
16:               c.j          21f
17:               c.j          4b
18:               jal          ra, 16b
19:               c.j          7b
20:               jal          t1, 2b
21:               c.j          14b
22:               jal          ra, 9b
23:               jal          t1, 3b
24:               jal          t1, 26f
25:               c.j          17b
26:               c.j          19b
27:               jal          ra, 0b
28:               jal          t1, 29f
29:               auipc        s2, 316388
sub_3_8:          jal          t1, 12f
0:                jal          a6, 18f
1:                c.j          19f
2:                jal          ra, 3f
3:                jal          ra, 17f
4:                c.j          24f
5:                c.j          16f
6:                c.j          5b
7:                c.j          13f
8:                jal          s5, 7b
9:                c.j          6b
10:               c.j          1b
11:               jal          s5, 25f
12:               c.j          21f
13:               jal          ra, 22f
14:               c.j          20f
15:               jal          ra, 9b
16:               jal          t1, 23f
17:               c.j          0b
18:               jal          ra, 15b
19:               jal          sp, 2b
20:               c.j          8b
21:               c.j          10b
22:               jal          ra, 11b
23:               c.j          4b
24:               c.j          14b
25:               mulw         ra, t6, zero
sub_3_40:         jal          t1, 13f
0:                c.j          7f
1:                jal          s6, 18f
2:                jal          ra, 19f
3:                jal          t1, 10f
4:                jal          t1, 14f
5:                jal          ra, 0b
6:                c.j          9f
7:                jal          ra, 11f
8:                jal          t1, 1b
9:                jal          ra, 20f
10:               jal          gp, 2b
11:               jal          t1, 16f
12:               jal          ra, 3b
13:               jal          s6, 12b
14:               jal          ra, 6b
15:               c.j          17f
16:               jal          t1, 23f
17:               jal          t1, 22f
18:               c.j          4b
19:               jal          a4, 15b
20:               c.j          21f
21:               jal          ra, 5b
22:               c.j          8b
23:               c.sub        a2, a3
sub_3_9:          jal          t1, 23f
0:                jal          t1, 1f
1:                c.j          26f
2:                c.j          17f
3:                c.j          11f
4:                jal          ra, 19f
5:                c.j          3b
6:                c.j          12f
7:                jal          t1, 9f
8:                jal          ra, 22f
9:                c.j          13f
10:               jal          t1, 7b
11:               c.j          20f
12:               jal          ra, 2b
13:               jal          ra, 15f
14:               c.j          4b
15:               c.j          5b
16:               jal          t1, 8b
17:               jal          t0, 24f
18:               c.j          21f
19:               c.j          25f
20:               jal          ra, 14b
21:               c.j          6b
22:               jal          s3, 0b
23:               c.j          10b
24:               jal          ra, 27f
25:               c.j          16b
26:               jal          ra, 18b
27:               lui          t2, 453211
sub_3_39:         jal          t1, 22f
0:                jal          gp, 12f
1:                c.j          8f
2:                c.j          18f
3:                jal          ra, 5f
4:                jal          t1, 3b
5:                jal          t1, 2b
6:                c.j          1b
7:                jal          ra, 27f
8:                jal          ra, 16f
9:                jal          t5, 10f
10:               c.j          4b
11:               jal          ra, 20f
12:               jal          ra, 11b
13:               jal          ra, 0b
14:               c.j          17f
15:               jal          ra, 14b
16:               jal          ra, 15b
17:               jal          ra, 21f
18:               jal          s11, 24f
19:               jal          ra, 13b
20:               c.j          7b
21:               c.j          23f
22:               c.j          29f
23:               jal          ra, 25f
24:               c.j          30f
25:               jal          ra, 19b
26:               jal          gp, 9b
27:               jal          s5, 26b
28:               c.j          6b
29:               c.j          28b
30:               c.sub        a4, a3
sub_3_37:         jal          t1, 10f
0:                jal          ra, 12f
1:                c.j          3f
2:                c.j          0b
3:                c.j          13f
4:                jal          t1, 1b
5:                c.j          8f
6:                jal          t0, 7f
7:                c.j          11f
8:                jal          ra, 9f
9:                c.j          4b
10:               c.j          2b
11:               c.j          5b
12:               c.j          6b
13:               sraiw        gp, tp, 16
sub_3_55:         jal          t1, 6f
0:                jal          gp, 4f
1:                c.j          5f
2:                jal          s1, 8f
3:                c.j          2b
4:                jal          t1, 10f
5:                jal          ra, 7f
6:                c.j          9f
7:                c.j          0b
8:                c.j          1b
9:                jal          ra, 3b
10:               c.addi16sp   sp, 128
sub_3_26:         jal          t1, 10f
0:                c.j          3f
1:                c.j          5f
2:                c.j          13f
3:                c.j          4f
4:                c.j          6f
5:                c.j          11f
6:                jal          ra, 9f
7:                c.j          14f
8:                jal          ra, 0b
9:                jal          ra, 2b
10:               jal          t5, 12f
11:               jal          s1, 7b
12:               c.j          8b
13:               c.j          1b
14:               add          gp, t6, t3
sub_3_59:         jal          t1, 3f
0:                jal          ra, 17f
1:                jal          t0, 10f
2:                c.j          0b
3:                jal          a6, 7f
4:                c.j          11f
5:                c.j          12f
6:                c.j          13f
7:                c.j          5b
8:                c.j          2b
9:                jal          sp, 16f
10:               jal          ra, 19f
11:               jal          t1, 18f
12:               jal          ra, 6b
13:               c.j          14f
14:               c.j          1b
15:               c.j          8b
16:               jal          ra, 15b
17:               jal          ra, 4b
18:               jal          t1, 20f
19:               c.j          9b
20:               c.xor        a5, a2
sub_3_10:         jal          t1, 6f
0:                jal          ra, 7f
1:                c.j          5f
2:                c.j          10f
3:                c.j          2b
4:                c.j          0b
5:                c.j          8f
6:                jal          ra, 9f
7:                jal          ra, 11f
8:                jal          t1, 4b
9:                jal          ra, 3b
10:               c.j          1b
11:               c.addi16sp   sp, 16
sub_3_47:         jal          t1, 2f
0:                c.j          11f
1:                c.j          6f
2:                c.j          5f
3:                jal          sp, 1b
4:                c.j          8f
5:                c.j          4b
6:                c.j          13f
7:                c.j          0b
8:                c.j          10f
9:                c.j          7b
10:               jal          ra, 12f
11:               jal          ra, 3b
12:               jal          sp, 9b
13:               sub          ra, a7, zero
sub_3_7:          jal          t1, 7f
0:                jal          ra, 11f
1:                jal          ra, 12f
2:                c.j          4f
3:                jal          gp, 10f
4:                c.j          1b
5:                jal          ra, 0b
6:                jal          s3, 9f
7:                c.j          5b
8:                jal          t1, 3b
9:                c.j          2b
10:               jal          t0, 6b
11:               c.j          8b
12:               c.or         a4, a1
sub_3_19:         jal          t1, 9f
0:                c.j          15f
1:                c.j          12f
2:                c.j          10f
3:                jal          t0, 5f
4:                jal          ra, 2b
5:                jal          ra, 11f
6:                jal          ra, 7f
7:                jal          ra, 1b
8:                c.j          14f
9:                c.j          8b
10:               jal          ra, 3b
11:               c.j          13f
12:               jal          ra, 0b
13:               c.j          6b
14:               c.j          4b
15:               mulhu        a1, tp, a3
sub_3_32:         jal          t1, 5f
0:                jal          ra, 13f
1:                jal          ra, 3f
2:                jal          ra, 8f
3:                c.j          7f
4:                c.j          14f
5:                jal          s10, 4b
6:                jal          t1, 9f
7:                jal          s1, 12f
8:                c.j          10f
9:                jal          gp, 11f
10:               c.j          15f
11:               c.j          2b
12:               jal          ra, 6b
13:               jal          t1, 1b
14:               jal          ra, 0b
15:               srai         gp, s1, 58
sub_3_30:         jal          t1, 7f
0:                jal          ra, 25f
1:                c.j          21f
2:                c.j          11f
3:                c.j          5f
4:                jal          ra, 2b
5:                c.j          10f
6:                jal          ra, 22f
7:                c.j          19f
8:                jal          ra, 15f
9:                jal          ra, 8b
10:               c.j          1b
11:               c.j          3b
12:               jal          ra, 6b
13:               c.j          16f
14:               c.j          17f
15:               c.j          0b
16:               c.j          4b
17:               c.j          20f
18:               jal          ra, 23f
19:               jal          a6, 18b
20:               c.j          9b
21:               jal          ra, 12b
22:               c.j          24f
23:               jal          ra, 13b
24:               jal          ra, 14b
25:               subw         a2, s6, gp
sub_3_38:         jal          t1, 17f
0:                c.j          8f
1:                jal          ra, 10f
2:                c.j          4f
3:                jal          ra, 0b
4:                c.j          3b
5:                c.j          15f
6:                c.j          16f
7:                jal          ra, 9f
8:                jal          ra, 18f
9:                c.j          1b
10:               jal          ra, 11f
11:               c.j          14f
12:               c.j          2b
13:               c.j          12b
14:               c.j          6b
15:               jal          s6, 13b
16:               c.j          5b
17:               c.j          7b
18:               sltu         t5, t3, s0
sub_3_24:         jal          t1, 0f
0:                c.j          3f
1:                c.j          4f
2:                c.j          9f
3:                c.j          2b
4:                c.j          5f
5:                c.j          7f
6:                jal          ra, 1b
7:                jal          t1, 8f
8:                jal          a6, 10f
9:                c.j          6b
10:               and          gp, sp, s6
sub_3_6:          jal          t1, 14f
0:                jal          a4, 5f
1:                jal          gp, 6f
2:                jal          ra, 4f
3:                c.j          15f
4:                jal          t1, 17f
5:                jal          ra, 8f
6:                jal          ra, 11f
7:                jal          t1, 2b
8:                jal          ra, 13f
9:                c.j          0b
10:               jal          t1, 9b
11:               c.j          16f
12:               jal          s2, 7b
13:               jal          t1, 3b
14:               c.j          1b
15:               c.j          12b
16:               c.j          10b
17:               sraw         a0, t3, t4
sub_3_44:         jal          t1, 2f
0:                c.j          9f
1:                c.j          10f
2:                c.j          0b
3:                jal          ra, 8f
4:                jal          ra, 14f
5:                jal          s2, 3b
6:                c.j          13f
7:                jal          ra, 18f
8:                jal          t1, 6b
9:                c.j          17f
10:               c.j          19f
11:               jal          ra, 5b
12:               jal          ra, 7b
13:               jal          ra, 12b
14:               jal          ra, 1b
15:               c.j          11b
16:               jal          s6, 15b
17:               jal          ra, 16b
18:               c.j          4b
19:               c.xor        a2, a0
sub_3_51:         jal          t1, 24f
0:                jal          ra, 6f
1:                jal          a1, 15f
2:                c.j          4f
3:                c.j          21f
4:                c.j          7f
5:                jal          t0, 0b
6:                c.j          25f
7:                c.j          19f
8:                jal          sp, 3b
9:                jal          t1, 13f
10:               c.j          18f
11:               jal          t1, 23f
12:               c.j          10b
13:               jal          ra, 14f
14:               jal          gp, 11b
15:               c.j          20f
16:               c.j          17f
17:               c.j          5b
18:               jal          sp, 9b
19:               jal          ra, 12b
20:               c.j          16b
21:               c.j          2b
22:               c.j          8b
23:               c.j          26f
24:               c.j          1b
25:               c.j          22b
26:               andi         a6, a6, 970
sub_3_46:         jal          t1, 0f
0:                jal          ra, 10f
1:                jal          t1, 14f
2:                jal          ra, 4f
3:                jal          t1, 7f
4:                jal          ra, 9f
5:                c.j          12f
6:                jal          s2, 1b
7:                c.j          6b
8:                c.j          13f
9:                jal          sp, 8b
10:               jal          t2, 5b
11:               jal          ra, 3b
12:               jal          ra, 2b
13:               jal          gp, 11b
14:               c.addw       a1, a0
sub_3_45:         jal          t1, 8f
0:                jal          ra, 7f
1:                jal          t1, 3f
2:                c.j          9f
3:                c.j          5f
4:                c.j          2b
5:                c.j          10f
6:                c.j          4b
7:                jal          ra, 11f
8:                jal          ra, 6b
9:                jal          ra, 1b
10:               jal          sp, 0b
11:               c.addw       a5, a1
sub_3_21:         jal          t1, 13f
0:                jal          a3, 8f
1:                jal          ra, 21f
2:                jal          ra, 20f
3:                c.j          2b
4:                c.j          5f
5:                jal          a3, 10f
6:                c.j          22f
7:                c.j          19f
8:                c.j          9f
9:                jal          t1, 15f
10:               c.j          17f
11:               c.j          14f
12:               c.j          1b
13:               jal          s8, 4b
14:               c.j          0b
15:               c.j          3b
16:               jal          t1, 18f
17:               c.j          16b
18:               c.j          12b
19:               jal          ra, 11b
20:               jal          ra, 6b
21:               c.j          7b
22:               c.addi       a5, -1
sub_3_52:         jal          t1, 7f
0:                jal          ra, 5f
1:                c.j          9f
2:                c.j          6f
3:                c.j          13f
4:                c.j          16f
5:                c.j          4b
6:                c.j          15f
7:                jal          t6, 10f
8:                c.j          2b
9:                c.j          12f
10:               jal          ra, 1b
11:               jal          t1, 8b
12:               c.j          14f
13:               c.j          11b
14:               jal          ra, 3b
15:               c.j          0b
16:               slti         s8, s0, -1621
sub_3_36:         jal          t1, 3f
0:                jal          ra, 13f
1:                jal          t1, 8f
2:                jal          t1, 1b
3:                c.j          9f
4:                jal          ra, 2b
5:                jal          ra, 23f
6:                jal          ra, 10f
7:                c.j          16f
8:                jal          ra, 5b
9:                jal          s4, 22f
10:               jal          sp, 17f
11:               jal          ra, 19f
12:               c.j          4b
13:               c.j          11b
14:               jal          t1, 20f
15:               jal          ra, 6b
16:               c.j          21f
17:               c.j          0b
18:               jal          ra, 12b
19:               c.j          14b
20:               jal          gp, 7b
21:               jal          t1, 25f
22:               c.j          24f
23:               jal          s7, 15b
24:               c.j          18b
25:               c.j          26f
26:               andi         zero, s9, 267
sub_3_54:         jal          t1, 19f
0:                c.j          7f
1:                c.j          4f
2:                jal          ra, 1b
3:                c.j          16f
4:                jal          a3, 12f
5:                jal          t1, 18f
6:                jal          ra, 20f
7:                c.j          9f
8:                jal          sp, 13f
9:                c.j          3b
10:               jal          ra, 6b
11:               jal          ra, 8b
12:               jal          t1, 0b
13:               c.j          14f
14:               c.j          10b
15:               c.j          5b
16:               jal          a2, 21f
17:               jal          ra, 11b
18:               jal          ra, 2b
19:               c.j          15b
20:               jal          gp, 22f
21:               c.j          17b
22:               c.addw       a2, a3
sub_3_0:          jal          t1, 15f
0:                jal          t1, 24f
1:                jal          ra, 0b
2:                jal          t1, 13f
3:                jal          ra, 7f
4:                c.j          11f
5:                jal          t1, 20f
6:                jal          t1, 1b
7:                c.j          4b
8:                jal          t0, 2b
9:                c.j          5b
10:               jal          s0, 16f
11:               jal          ra, 12f
12:               c.j          23f
13:               c.j          21f
14:               jal          t6, 19f
15:               c.j          17f
16:               c.j          9b
17:               jal          ra, 14b
18:               c.j          8b
19:               jal          ra, 3b
20:               jal          s3, 18b
21:               jal          t1, 6b
22:               c.j          10b
23:               jal          ra, 22b
24:               c.lui        t2, 13
sub_3_34:         jal          t1, 0f
0:                jal          ra, 13f
1:                jal          ra, 4f
2:                jal          ra, 9f
3:                c.j          1b
4:                jal          ra, 2b
5:                jal          ra, 12f
6:                c.j          5b
7:                jal          ra, 6b
8:                jal          t1, 10f
9:                c.j          8b
10:               jal          t1, 14f
11:               c.j          3b
12:               jal          ra, 11b
13:               jal          s11, 7b
14:               c.andi       a2, -1
sub_3_57:         jal          t1, 7f
0:                jal          ra, 14f
1:                jal          ra, 13f
2:                c.j          22f
3:                c.j          19f
4:                c.j          16f
5:                c.j          4b
6:                c.j          3b
7:                c.j          12f
8:                jal          ra, 2b
9:                jal          sp, 21f
10:               c.j          18f
11:               jal          ra, 23f
12:               c.j          1b
13:               c.j          10b
14:               jal          s2, 17f
15:               c.j          9b
16:               c.j          20f
17:               jal          ra, 11b
18:               c.j          6b
19:               c.j          15b
20:               c.j          8b
21:               c.j          0b
22:               c.j          24f
23:               c.j          5b
24:               srlw         t5, t2, t1
sub_3_58:         jal          t1, 13f
0:                jal          ra, 21f
1:                c.j          17f
2:                jal          ra, 4f
3:                c.j          6f
4:                c.j          9f
5:                c.j          0b
6:                c.j          15f
7:                c.j          24f
8:                jal          a2, 2b
9:                c.j          7b
10:               c.j          3b
11:               jal          a7, 18f
12:               jal          ra, 23f
13:               jal          sp, 20f
14:               jal          ra, 1b
15:               jal          ra, 16f
16:               c.j          14b
17:               c.j          5b
18:               jal          sp, 22f
19:               jal          t1, 12b
20:               jal          ra, 8b
21:               jal          t0, 11b
22:               c.j          19b
23:               c.j          25f
24:               jal          s1, 10b
25:               c.add        a3, a1
sub_3_65:         jal          t1, 13f
0:                c.j          4f
1:                jal          ra, 12f
2:                jal          ra, 14f
3:                c.j          15f
4:                c.j          5f
5:                jal          ra, 9f
6:                c.j          1b
7:                jal          ra, 10f
8:                jal          ra, 11f
9:                jal          ra, 3b
10:               c.j          16f
11:               c.j          6b
12:               jal          s5, 0b
13:               c.j          8b
14:               c.j          7b
15:               c.j          2b
16:               c.addi4spn   s0, sp, 864
sub_3_69:         jal          t1, 16f
0:                c.j          9f
1:                c.j          7f
2:                jal          ra, 4f
3:                jal          ra, 8f
4:                jal          ra, 10f
5:                c.j          11f
6:                jal          ra, 13f
7:                jal          a6, 17f
8:                jal          t1, 12f
9:                jal          ra, 3b
10:               jal          sp, 5b
11:               jal          a1, 1b
12:               c.j          6b
13:               jal          t1, 18f
14:               c.j          15f
15:               jal          t1, 2b
16:               c.j          14b
17:               jal          ra, 0b
18:               c.xor        a5, a3
sub_3_41:         jal          t1, 5f
0:                c.j          7f
1:                jal          ra, 3f
2:                c.j          12f
3:                jal          ra, 6f
4:                c.j          1b
5:                c.j          10f
6:                c.j          11f
7:                c.j          4b
8:                jal          ra, 13f
9:                c.j          8b
10:               c.j          0b
11:               c.j          9b
12:               jal          ra, 14f
13:               jal          t1, 2b
14:               c.or         s0, a1
sub_3_68:         jal          t1, 13f
0:                jal          ra, 16f
1:                c.j          8f
2:                c.j          10f
3:                jal          t1, 14f
4:                c.j          18f
5:                jal          s8, 21f
6:                jal          s5, 11f
7:                c.j          26f
8:                c.j          0b
9:                c.j          1b
10:               jal          s3, 23f
11:               c.j          5b
12:               c.j          7b
13:               jal          t1, 24f
14:               jal          ra, 2b
15:               c.j          19f
16:               jal          ra, 17f
17:               c.j          15b
18:               jal          sp, 25f
19:               c.j          22f
20:               c.j          3b
21:               c.j          9b
22:               c.j          12b
23:               c.j          6b
24:               c.j          4b
25:               jal          t1, 20b
26:               c.lui        s6, 5
sub_3_20:         jal          t1, 14f
0:                jal          t1, 18f
1:                c.j          9f
2:                jal          ra, 8f
3:                jal          ra, 13f
4:                c.j          2b
5:                c.j          10f
6:                jal          ra, 3b
7:                jal          ra, 1b
8:                c.j          16f
9:                jal          ra, 15f
10:               jal          t1, 0b
11:               c.j          7b
12:               jal          ra, 11b
13:               jal          ra, 5b
14:               jal          t1, 17f
15:               c.j          6b
16:               c.j          12b
17:               jal          ra, 4b
18:               remuw        s4, t4, s9
sub_3_12:         jal          t1, 24f
0:                c.j          10f
1:                jal          t1, 23f
2:                c.j          6f
3:                jal          ra, 22f
4:                c.j          0b
5:                c.j          18f
6:                jal          ra, 11f
7:                jal          t1, 4b
8:                jal          ra, 19f
9:                c.j          2b
10:               jal          ra, 27f
11:               jal          ra, 1b
12:               c.j          7b
13:               c.j          20f
14:               c.j          17f
15:               c.j          12b
16:               jal          ra, 14b
17:               c.j          9b
18:               c.j          25f
19:               c.j          21f
20:               c.j          8b
21:               jal          ra, 3b
22:               c.j          16b
23:               jal          ra, 15b
24:               c.j          5b
25:               jal          ra, 26f
26:               jal          ra, 13b
27:               c.srli       a2, 4
sub_3_53:         jal          t1, 3f
0:                jal          sp, 8f
1:                jal          t1, 4f
2:                c.j          1b
3:                jal          ra, 2b
4:                jal          ra, 7f
5:                c.j          6f
6:                c.j          9f
7:                jal          t1, 5b
8:                jal          sp, 10f
9:                jal          ra, 0b
10:               ori          a0, a1, 1427
sub_3_13:         jal          t1, 0f
0:                c.j          15f
1:                c.j          11f
2:                jal          ra, 12f
3:                c.j          14f
4:                c.j          16f
5:                jal          t1, 6f
6:                jal          a7, 9f
7:                c.j          3b
8:                jal          t0, 2b
9:                jal          ra, 8b
10:               jal          t1, 4b
11:               jal          t0, 10b
12:               jal          ra, 13f
13:               c.j          7b
14:               jal          t1, 1b
15:               jal          sp, 5b
16:               c.xor        a3, a0
sub_3_64:         jal          t1, 14f
0:                c.j          19f
1:                c.j          17f
2:                jal          t3, 1b
3:                jal          t0, 7f
4:                jal          ra, 8f
5:                c.j          4b
6:                c.j          11f
7:                jal          ra, 6b
8:                jal          t1, 10f
9:                c.j          13f
10:               c.j          12f
11:               jal          sp, 18f
12:               c.j          16f
13:               c.j          2b
14:               jal          t1, 3b
15:               c.j          9b
16:               c.j          15b
17:               jal          t1, 0b
18:               jal          ra, 5b
19:               jal          ra, 21f
20:               jal          ra, 22f
21:               jal          t1, 20b
22:               remuw        s1, a7, a1
sub_3_43:         jal          t1, 5f
0:                jal          ra, 9f
1:                jal          ra, 8f
2:                jal          ra, 13f
3:                c.j          11f
4:                c.j          17f
5:                jal          ra, 2b
6:                c.j          20f
7:                jal          t0, 15f
8:                c.j          19f
9:                c.j          6b
10:               c.j          16f
11:               c.j          0b
12:               c.j          1b
13:               jal          a0, 4b
14:               jal          ra, 3b
15:               jal          a6, 10b
16:               jal          ra, 18f
17:               jal          s8, 12b
18:               c.j          14b
19:               jal          gp, 7b
20:               c.andi       a0, 13
sub_3_18:         jal          t1, 5f
0:                jal          ra, 11f
1:                jal          a2, 0b
2:                c.j          13f
3:                jal          t1, 2b
4:                jal          sp, 15f
5:                jal          ra, 14f
6:                c.j          7f
7:                jal          s6, 10f
8:                c.j          4b
9:                jal          ra, 12f
10:               jal          ra, 1b
11:               jal          ra, 3b
12:               c.j          18f
13:               jal          ra, 16f
14:               jal          ra, 17f
15:               c.j          9b
16:               c.j          8b
17:               c.j          6b
18:               div          a7, a7, t4
sub_3_50:         jal          t1, 15f
0:                jal          ra, 3f
1:                c.j          21f
2:                jal          ra, 9f
3:                jal          t1, 14f
4:                c.j          26f
5:                c.j          12f
6:                jal          ra, 8f
7:                c.j          1b
8:                c.j          24f
9:                c.j          11f
10:               jal          a4, 7b
11:               jal          t1, 20f
12:               c.j          10b
13:               c.j          5b
14:               c.j          2b
15:               jal          ra, 4b
16:               jal          ra, 6b
17:               c.j          23f
18:               c.j          25f
19:               c.j          17b
20:               c.j          19b
21:               c.j          16b
22:               c.j          18b
23:               jal          a0, 27f
24:               c.j          22b
25:               c.j          0b
26:               jal          ra, 13b
27:               sltu         a3, s6, s1
sub_3_14:         jal          t1, 8f
0:                c.j          20f
1:                jal          ra, 6f
2:                c.j          0b
3:                jal          ra, 9f
4:                jal          ra, 16f
5:                jal          ra, 18f
6:                jal          a1, 19f
7:                c.j          2b
8:                jal          gp, 14f
9:                c.j          13f
10:               c.j          5b
11:               c.j          3b
12:               c.j          11b
13:               c.j          10b
14:               c.j          12b
15:               c.j          7b
16:               jal          ra, 17f
17:               jal          t5, 1b
18:               jal          t2, 4b
19:               jal          s6, 15b
20:               lui          t5, 40448
sub_3_49:         jal          t1, 13f
0:                jal          gp, 3f
1:                jal          ra, 10f
2:                jal          ra, 9f
3:                c.j          12f
4:                jal          ra, 8f
5:                c.j          6f
6:                c.j          1b
7:                jal          ra, 11f
8:                jal          ra, 5b
9:                c.j          15f
10:               c.j          7b
11:               c.j          14f
12:               jal          ra, 16f
13:               c.j          4b
14:               jal          sp, 2b
15:               c.j          0b
16:               addiw        a6, s2, 412
sub_3_16:         jal          t1, 7f
0:                jal          t1, 22f
1:                c.j          14f
2:                jal          ra, 8f
3:                c.j          2b
4:                c.j          10f
5:                c.j          17f
6:                c.j          0b
7:                c.j          21f
8:                jal          s7, 15f
9:                c.j          19f
10:               jal          ra, 18f
11:               c.j          3b
12:               jal          t1, 6b
13:               jal          ra, 16f
14:               jal          s10, 5b
15:               jal          ra, 1b
16:               jal          t5, 9b
17:               c.j          20f
18:               jal          a4, 11b
19:               c.j          4b
20:               jal          gp, 12b
21:               c.j          13b
22:               slliw        s7, s3, 13
sub_3_17:         jal          t1, 8f
0:                jal          ra, 11f
1:                jal          ra, 22f
2:                jal          ra, 15f
3:                c.j          5f
4:                jal          t0, 17f
5:                c.j          19f
6:                c.j          10f
7:                c.j          16f
8:                c.j          21f
9:                c.j          7b
10:               c.j          9b
11:               c.j          2b
12:               jal          ra, 20f
13:               jal          ra, 0b
14:               jal          ra, 18f
15:               c.j          12b
16:               c.j          1b
17:               c.j          13b
18:               c.j          6b
19:               c.j          4b
20:               jal          ra, 14b
21:               c.j          3b
22:               addw         s10, s10, s8
sub_3_31:         jal          t1, 3f
0:                c.j          17f
1:                c.j          26f
2:                jal          ra, 14f
3:                jal          t1, 23f
4:                jal          ra, 1b
5:                jal          a2, 10f
6:                c.j          13f
7:                c.j          5b
8:                c.j          24f
9:                c.j          0b
10:               c.j          6b
11:               jal          sp, 16f
12:               jal          s5, 21f
13:               jal          s11, 8b
14:               jal          ra, 12b
15:               c.j          2b
16:               jal          ra, 4b
17:               c.j          25f
18:               jal          t6, 9b
19:               jal          t1, 20f
20:               c.j          18b
21:               jal          ra, 11b
22:               jal          s11, 7b
23:               jal          ra, 22b
24:               c.j          19b
25:               c.j          15b
26:               sltiu        sp, s4, -1493
sub_3_66:         jal          t1, 12f
0:                c.j          13f
1:                jal          ra, 24f
2:                jal          ra, 6f
3:                c.j          11f
4:                jal          s8, 17f
5:                jal          ra, 1b
6:                c.j          20f
7:                c.j          23f
8:                jal          ra, 27f
9:                jal          sp, 4b
10:               jal          ra, 30f
11:               jal          t3, 8b
12:               jal          ra, 28f
13:               c.j          15f
14:               jal          ra, 2b
15:               c.j          21f
16:               c.j          14b
17:               jal          ra, 7b
18:               c.j          3b
19:               c.j          10b
20:               c.j          25f
21:               jal          ra, 16b
22:               c.j          5b
23:               c.j          26f
24:               jal          s4, 9b
25:               jal          t1, 22b
26:               c.j          19b
27:               jal          ra, 0b
28:               c.j          29f
29:               c.j          18b
30:               srai         a7, s7, 26
sub_3_27:         jal          t1, 0f
0:                jal          t6, 3f
1:                c.j          23f
2:                c.j          22f
3:                jal          ra, 10f
4:                c.j          7f
5:                jal          t1, 4b
6:                jal          t1, 16f
7:                c.j          17f
8:                c.j          24f
9:                c.j          1b
10:               jal          t1, 8b
11:               jal          sp, 18f
12:               jal          s7, 19f
13:               jal          sp, 15f
14:               jal          ra, 25f
15:               c.j          21f
16:               jal          ra, 11b
17:               c.j          6b
18:               c.j          9b
19:               c.j          5b
20:               c.j          2b
21:               c.j          14b
22:               c.j          12b
23:               c.j          13b
24:               c.j          20b
25:               xor          t2, a3, s6
sub_3_23:         jal          t1, 9f
0:                jal          ra, 8f
1:                c.j          16f
2:                c.j          15f
3:                c.j          14f
4:                c.j          13f
5:                jal          ra, 12f
6:                c.j          7f
7:                jal          ra, 2b
8:                c.j          3b
9:                c.j          6b
10:               jal          s3, 1b
11:               jal          t5, 0b
12:               c.j          10b
13:               jal          a3, 5b
14:               c.j          4b
15:               c.j          11b
16:               subw         s4, ra, zero
                  c.li         a3, 10
                  c.subw       a1, s0
                  remu         t2, s11, s0
                  c.xor        s0, a2
                  srl          s10, t6, s0
                  divu         s0, s9, a5
                  c.addi4spn   s1, sp, 160
                  divuw        s11, t4, s3
                  bltu         t2, s9, 11f
                  sllw         a6, ra, s11
                  slt          s10, s11, a0
11:               addiw        s1, s0, -523
                  c.nop
                  c.nop
                  sltiu        s6, s8, -178
                  andi         s7, a5, 678
                  c.srli       a1, 4
                  srlw         s11, t5, gp
                  c.li         t6, -1
                  bge          s0, a0, 38f
                  mulw         s0, s4, sp
                  divu         s1, t6, a4
                  c.li         a3, -1
                  divuw        s2, s0, zero
                  slliw        s1, t5, 5
                  c.srli       s0, 3
                  add          s1, s7, a7
                  c.addw       a4, a3
                  bne          a7, a4, 43f
                  divu         gp, s6, t1
                  sltu         a3, a7, s1
                  c.addw       a2, s1
                  c.subw       a3, a0
                  mulhu        s1, s1, s8
                  bltu         s4, t6, 50f
                  nop
                  mulh         a2, tp, a7
                  c.beqz       a2, 54f
38:               rem          t0, t4, a0
                  sraw         t0, t2, t5
                  addiw        zero, t1, 1374
                  slliw        s0, zero, 27
                  sltiu        s8, t3, -1505
43:               mul          ra, s1, a4
                  c.addi4spn   a1, sp, 384
                  lui          a2, 279027
                  sll          s0, s2, t6
                  addi         a0, s1, -1008
                  srai         gp, t2, 11
                  remuw        t5, s8, a2
50:               remw         s2, t1, a5
                  c.addi       gp, 2
                  sra          a4, zero, t6
                  c.or         s0, a0
54:               c.or         a2, a4
                  mul          a6, zero, a4
                  c.xor        s0, a2
                  slt          s8, t3, a2
                  c.srai       a1, 13
                  divuw        s11, t0, a4
                  mul          a2, ra, s11
                  remu         t3, s0, t4
                  sll          s3, s7, s3
                  sub          t0, s4, s11
                  srl          t3, gp, s11
                  sltiu        a2, t2, 1162
                  bne          s9, t1, 83f
                  mulhsu       s5, t3, t6
                  beq          a6, s3, 85f
                  blt          s6, a1, 74f
                  xori         a3, s3, 1481
                  srai         t2, a4, 50
                  c.mv         s5, t6
                  slli         s2, s10, 44
74:               c.slli       a4, 18
                  c.addi4spn   s1, sp, 624
                  sub          s1, a5, a0
                  sub          s7, t2, s10
                  c.li         t3, -1
                  bge          s10, zero, 98f
                  c.srli       a3, 3
                  remuw        a0, s5, s1
                  mulhsu       a2, sp, s5
83:               addi         t0, t1, -1285
                  divuw        a3, t2, s1
85:               slti         a0, a2, -1838
                  xor          t2, t6, s7
                  rem          t1, s8, a4
                  c.and        a0, a0
                  add          s8, s7, a2
                  mulhu        gp, t5, a5
                  srlw         t3, t4, t0
                  bgeu         a4, s4, 94f
                  c.subw       a5, a4
94:               nop
                  divw         s7, t4, s8
                  andi         s3, s9, -552
                  c.nop
98:               bge          a0, s10, 114f
                  c.bnez       a3, 104f
                  c.and        s1, a5
                  c.subw       a2, s1
                  divw         sp, a5, s3
                  c.mv         a0, s0
104:              c.addi4spn   s0, sp, 288
                  nop
                  blt          a2, t2, 120f
                  remu         a7, t6, s9
                  rem          a6, tp, a0
                  remuw        a3, ra, t5
                  c.slli       gp, 2
                  addi         ra, s9, -1323
                  addi         s11, ra, -1711
                  srli         s11, s7, 37
114:              mulhsu       t6, a3, s10
                  sllw         t0, s11, s1
                  sllw         t5, s3, t6
                  addiw        ra, s10, 56
                  addiw        a7, a1, -280
                  and          t1, s6, s0
120:              ori          a1, a7, 1761
                  blt          a3, a7, 131f
                  bne          t6, tp, 137f
                  xori         s4, a4, -220
                  sraw         s5, a5, s7
                  c.mv         a6, a0
                  ori          zero, tp, 1695
                  subw         zero, t2, a4
                  c.bnez       a3, 131f
                  c.lui        t6, 8
                  c.and        s1, s1
131:              xor          t2, a7, a3
                  sltu         s11, s0, a1
                  sltiu        s1, a7, -1872
                  c.add        s3, s1
                  ori          s6, a1, -697
                  c.srli       a0, 30
137:              bne          t5, t2, 140f
                  c.and        a1, a5
                  or           a7, t4, t6
140:              xori         s6, gp, 868
                  c.subw       s1, a4
                  c.subw       s0, s1
                  addiw        t1, s5, 633
                  mulhsu       s3, s4, a6
                  addw         t3, s1, s6
                  c.lui        s8, 1
                  mulh         a4, a2, a1
                  sllw         t1, a6, zero
                  mulw         t6, t5, s9
                  divw         t6, gp, s9
                  divw         a4, t2, a1
                  c.slli       s0, 17
                  auipc        t6, 992071
                  bltu         s9, t5, 168f
                  slliw        s4, a0, 13
                  beq          t6, t2, 160f
                  c.and        s0, a1
                  c.slli       t3, 12
                  c.andi       a5, -1
160:              xor          s2, a5, s9
                  sllw         a4, sp, t1
                  slti         t6, s0, 982
                  srai         a6, gp, 33
                  slt          t1, a3, a4
                  ori          gp, s3, -1348
                  sllw         s8, t6, a1
                  and          a0, ra, s0
168:              auipc        s7, 433815
                  mulw         t3, zero, s8
                  and          a5, s3, a0
                  sltu         a0, a6, ra
                  sraiw        t0, a3, 11
                  rem          s4, s3, sp
                  c.addi4spn   a4, sp, 832
                  sraw         t3, zero, s6
                  c.sub        a2, a0
                  bgeu         sp, s4, 183f
                  nop
                  subw         sp, a5, s5
                  c.mv         t1, s5
                  lui          t2, 863118
                  auipc        t5, 334723
183:              sllw         sp, a7, sp
                  and          s2, t2, t2
                  c.srli       a5, 6
                  and          t0, t0, ra
                  remuw        s1, gp, s11
                  c.mv         ra, a4
                  c.subw       a1, s0
                  ori          a0, tp, -338
                  sraiw        a1, s2, 9
                  divw         a0, a7, a2
                  c.and        a0, a1
                  c.addi4spn   a1, sp, 944
                  mulhu        a6, s0, t5
                  c.addi       s2, 8
                  subw         s8, s7, t0
                  divw         s4, ra, tp
                  srlw         s6, t1, s10
                  c.addw       a3, a1
                  rem          a6, s10, ra
                  sllw         s6, s6, a7
                  subw         a0, s0, t0
                  and          t6, a4, s6
                  c.srli       s1, 24
                  addw         a1, t3, s10
                  sll          s0, s3, s6
                  c.addi       s7, 24
                  rem          s10, a4, t5
                  c.li         t3, -1
                  sltiu        s5, zero, 13
                  andi         t0, s3, 95
                  remuw        t6, t2, a5
                  sll          s5, s11, s5
                  blt          zero, t2, 216f
216:              c.li         a7, -1
                  srlw         a2, t2, t3
                  divw         s11, a0, s1
                  sltiu        a6, t5, -346
                  nop
                  mulhu        a2, a2, t4
                  c.xor        a5, a2
                  c.bnez       a1, 243f
                  addiw        a0, gp, 256
                  c.addi16sp   sp, 448
                  divu         a7, a4, s1
                  srlw         s4, a2, s10
                  slti         s8, s7, 1548
                  c.xor        a0, s0
                  c.mv         gp, s6
                  slli         s7, t3, 12
                  slliw        sp, a7, 10
                  srli         a0, a7, 43
                  beq          t4, a0, 245f
                  mulhsu       t2, t1, a7
                  xori         a1, s8, -1779
                  c.addiw      t3, 26
                  c.li         sp, -1
                  divw         a5, s3, a0
                  c.li         t0, -1
                  add          s11, ra, s7
                  c.add        s2, s9
243:              auipc        ra, 429260
                  addw         s0, s4, t0
245:              c.li         s11, -1
                  remuw        a0, t2, tp
                  remw         a1, t6, t0
                  addiw        gp, ra, 1477
                  sub          zero, s3, a2
                  slliw        s2, t6, 25
                  remw         gp, zero, a6
                  add          s3, gp, a0
                  sraw         s10, s4, t0
                  or           t3, s4, t5
                  divuw        a5, sp, s11
                  sra          s5, a4, s2
                  div          s7, a2, zero
                  divuw        a6, s8, sp
                  c.mv         s3, sp
                  c.srli       s0, 25
                  sllw         s10, s9, s0
sub_3_56:         jal          t1, 6f
0:                c.j          7f
1:                c.j          11f
2:                jal          ra, 10f
3:                c.j          5f
4:                c.j          9f
5:                jal          ra, 1b
6:                jal          ra, 0b
7:                jal          t1, 8f
8:                c.j          4b
9:                c.j          12f
10:               jal          t1, 3b
11:               jal          t1, 13f
12:               c.j          2b
13:               c.j          14f
14:               sllw         s7, gp, s10
                  remu         s2, ra, t4
                  c.and        s1, s0
                  c.srli       a2, 29
                  and          s10, gp, s0
                  xor          a1, t4, s4
                  slt          s0, s0, t2
                  andi         zero, a1, 1093
                  divuw        t2, a5, s4
                  c.srai       a1, 5
                  srlw         t2, t4, s8
                  c.mv         a7, sp
                  beq          a4, s6, 293f
                  xor          s11, t3, ra
                  c.sub        a1, a5
                  remw         s3, t6, t1
                  c.nop
                  sra          s8, s7, t5
                  srlw         t2, s7, t1
                  srai         a3, s6, 44
                  srl          t2, a5, t3
                  rem          s11, a1, a7
                  divw         a4, t4, gp
                  xor          s1, s5, gp
                  srliw        t0, a5, 23
                  bne          gp, t2, 289f
                  mulhsu       a0, a1, a4
                  divw         t2, s1, gp
289:              rem          t2, a6, s6
                  sraw         t1, t6, s0
                  c.srli       s0, 10
                  divu         gp, s10, t1
293:              auipc        sp, 162189
                  xor          a5, t1, s7
                  sltiu        zero, s2, 1497
                  and          a4, s3, s4
                  blt          t1, s3, 309f
                  c.srai       a5, 2
                  srlw         zero, t5, ra
                  slliw        a6, t1, 11
                  add          sp, s4, t1
                  sraw         a7, s0, t3
                  c.xor        a2, s1
                  c.bnez       a2, 309f
                  div          s10, gp, a2
                  c.sub        a5, a3
                  sll          a1, t1, t0
                  xor          a1, a6, a3
309:              sraw         a2, a0, t5
                  c.srli       s0, 18
                  divw         gp, gp, s8
                  c.addi4spn   a4, sp, 176
                  c.addw       a3, a2
                  or           a7, s10, t3
                  sll          s3, a3, s2
                  remuw        a7, s1, a0
                  slti         t2, t3, 433
                  c.add        a5, s8
                  remw         gp, a0, s0
                  mulh         t6, tp, a3
                  addiw        s6, gp, 1167
                  auipc        s3, 860564
                  remu         t5, zero, s3
                  c.addw       s1, a3
                  remw         a6, a3, s3
                  c.addi16sp   sp, -16
                  c.addi4spn   a4, sp, 752
                  remw         s7, s11, t5
                  srlw         a1, zero, s7
                  andi         s7, a2, -1541
                  c.andi       a0, 30
                  mulh         a6, s2, a5
                  c.addi       s1, -1
                  c.li         t2, -1
                  c.addiw      s6, 26
                  divw         t0, s0, s4
                  c.add        s5, t5
                  srl          t6, sp, s5
                  c.or         a1, a0
                  addiw        s2, s2, -1097
                  beq          a7, t1, 348f
                  divw         t2, ra, a5
                  sll          zero, s5, t3
                  c.sub        a0, a1
                  sraw         s11, a7, a3
                  c.nop
                  ori          a4, s10, 1284
348:              c.slli       a3, 18
                  sll          a6, a4, t6
                  srliw        t1, a4, 9
                  c.beqz       s0, 360f
                  c.xor        a3, s1
                  c.xor        a4, a3
                  c.addi16sp   sp, 192
                  xori         t2, t1, -1932
                  remw         s5, s10, t3
                  divw         a2, a2, sp
                  slliw        s11, s1, 30
                  slti         s2, s11, -416
360:              sll          s8, t2, ra
                  c.srai       a2, 19
                  slli         a3, zero, 9
                  slti         t0, sp, 1979
                  c.addi16sp   sp, -16
                  c.nop
                  bge          a0, a6, 375f
                  c.srai       s1, 7
                  srlw         t6, s3, a6
                  c.li         t3, 31
                  remuw        a0, s3, s3
                  addw         a0, s5, t2
                  ori          a6, t1, 227
                  sub          s4, a0, s7
                  slliw        a2, s8, 5
375:              xor          a0, tp, t2
                  srli         t0, a6, 40
                  nop
                  mulhu        a2, ra, a6
                  srlw         s4, t6, s3
                  mulhu        ra, s1, zero
                  bltu         s7, a0, 396f
                  sub          s3, s11, sp
                  addi         t6, s5, -1603
                  remu         t1, a1, t0
                  srliw        t1, sp, 22
                  remuw        t3, a0, s9
                  sraw         s4, a1, a1
                  addi         s11, a3, 679
                  slliw        ra, a2, 16
                  c.mv         t1, tp
                  c.xor        a1, a0
                  bne          s10, t0, 402f
                  slliw        zero, a1, 10
                  bge          a4, a4, 400f
                  c.addi4spn   a3, sp, 624
396:              slti         a2, t4, -624
                  c.addi16sp   sp, -16
                  sraiw        a4, t2, 30
                  and          t1, t0, t1
400:              c.addi4spn   a5, sp, 64
                  c.mv         t3, a0
402:              c.addi4spn   s1, sp, 448
                  mulhsu       t5, ra, a3
                  sraiw        s3, s1, 22
                  bltu         s0, s1, 422f
                  sllw         zero, s9, a6
                  c.li         a4, -1
                  addw         t0, s2, a1
                  srli         t5, s11, 18
                  srliw        s2, a1, 25
                  ori          a6, s5, 947
                  or           a7, t6, a1
                  mulhu        t6, s5, zero
                  c.li         t5, 26
                  c.lui        s4, 23
                  srl          s10, a0, a4
                  srai         s1, tp, 29
                  divuw        t6, s4, t3
                  slti         s8, s10, -1053
                  srl          s10, t0, a6
                  mulhsu       a0, s2, a6
422:              c.addi16sp   sp, -16
                  slli         s11, t6, 1
                  mul          t0, a6, ra
                  c.nop
                  c.slli       gp, 17
                  divu         s7, s3, s2
                  andi         s7, gp, -925
                  c.nop
                  ori          t1, gp, 774
                  auipc        a5, 183826
                  divu         s0, ra, s4
                  mul          sp, gp, a5
                  bge          s4, sp, 451f
                  beq          t2, s5, 450f
                  c.addi4spn   a4, sp, 960
                  c.andi       a3, 29
                  c.xor        a0, s0
                  bltu         a2, s7, 442f
                  divu         a7, sp, tp
                  sltiu        a3, zero, 645
442:              subw         a6, s9, a5
                  c.beqz       s0, 455f
                  srli         s8, s11, 19
                  c.srli       a0, 3
                  rem          s7, t0, t0
                  mul          t2, s1, s11
                  slt          s5, t2, t1
                  beq          s4, t0, 452f
450:              srliw        zero, tp, 23
451:              slliw        s5, a5, 1
452:              sraw         t1, t1, s6
                  remu         s3, s4, zero
                  c.lui        s0, 8
455:              subw         s3, t1, t6
                  rem          t1, t5, t2
                  c.add        s4, s3
                  andi         sp, t1, 202
                  c.slli       s3, 7
                  slli         ra, t4, 59
                  remw         t3, a7, a0
                  srliw        a2, t0, 24
                  slli         gp, t3, 30
                  lui          s6, 554681
                  c.slli       s8, 27
                  sraw         t2, a5, s6
                  remu         a5, gp, a0
                  andi         s6, a0, 671
                  remw         a1, a4, s4
                  add          a3, s0, t1
                  c.li         a4, -1
                  sltu         zero, a3, t5
                  add          sp, a2, gp
                  c.and        a4, a4
                  c.andi       a0, -1
                  c.addi4spn   a2, sp, 192
                  divuw        t3, t4, s9
                  c.addiw      a2, 9
                  c.addi4spn   a1, sp, 304
                  bgeu         s4, tp, 487f
                  xori         gp, a3, -361
                  c.bnez       a2, 499f
                  c.and        a5, s1
                  bne          t5, t5, 498f
                  c.and        a0, a0
                  divu         a2, gp, tp
487:              or           a1, t6, a0
                  rem          s8, a4, s3
                  c.slli       a5, 30
                  srl          t2, a6, ra
                  mulhsu       s7, t3, t3
                  beq          s6, t5, 508f
                  add          a0, t5, gp
                  c.subw       a3, a4
                  addw         s6, t0, s7
                  andi         zero, s0, 1195
                  c.srai       a1, 25
498:              c.addi16sp   sp, -16
499:              mulh         s3, a1, tp
                  sll          a4, t0, a6
                  srai         s0, s10, 49
                  subw         s5, a2, a7
                  andi         zero, s7, 1567
                  c.add        s1, s1
                  sra          s6, a1, s4
                  c.bnez       s1, 525f
                  sll          a6, a1, gp
508:              c.addi4spn   a0, sp, 592
                  c.sub        a5, a4
                  mulh         s4, zero, t4
                  sll          s8, t3, s5
                  remw         s10, a6, a0
                  srlw         t5, s5, t6
                  remu         s5, t1, s4
                  srl          s1, s1, s8
                  c.xor        a2, s1
                  c.li         t6, 31
                  andi         a0, t5, 1488
                  sltiu        s11, s6, -383
                  bge          a2, s2, 540f
                  sra          s3, t6, s0
                  c.addi       a3, 18
                  xori         s10, a7, 1911
                  div          t5, t0, s11
525:              subw         t5, a3, a6
                  addiw        s10, t3, -1079
                  addiw        s11, t3, -1138
                  c.subw       a2, a0
                  blt          a2, t3, 540f
                  c.srai       a3, 1
                  nop
                  mulhu        a6, ra, t3
                  div          ra, t1, s1
                  xori         a5, s8, 1506
                  c.addi4spn   a5, sp, 592
                  c.bnez       a3, 538f
                  bge          a0, a0, 542f
538:              c.srli       a1, 12
                  c.bnez       a5, 548f
540:              c.or         a2, a1
                  divw         ra, s1, a2
542:              sraw         s7, t2, a3
                  remu         s1, t0, t4
                  sltiu        gp, s6, -238
                  add          a2, t2, t3
                  c.sub        a4, a5
                  c.slli       s3, 16
548:              subw         t3, s6, s8
                  c.and        s1, a1
                  bne          t1, gp, 555f
                  srli         a3, a4, 8
                  c.mv         s10, s10
                  c.nop
                  c.addi       a4, -1
555:              sltiu        a5, s7, 170
                  remuw        s10, s2, t4
                  xor          s11, a0, s5
                  addi         a6, a2, 1359
                  c.slli       s4, 17
                  sraw         s5, s0, t4
                  c.addi16sp   sp, 320
                  ori          s0, tp, 529
                  sll          a4, t0, s7
                  mulw         sp, t0, tp
                  srlw         s1, s0, a1
                  sraw         a5, s1, a0
                  bgeu         a2, s9, 586f
                  sll          s3, s10, t3
                  lui          s5, 193670
                  addw         t6, s8, s3
                  mulhu        s4, s1, t6
                  c.xor        a1, s0
                  divu         s3, t4, s2
                  lui          a6, 618547
                  srlw         s0, t5, a1
                  c.subw       s0, s0
                  remw         s2, gp, tp
                  c.mv         a2, sp
                  addiw        s4, a5, 750
                  addw         t0, zero, s11
                  slli         s11, gp, 41
                  c.mv         t5, s0
                  lui          t5, 290373
                  c.sub        a3, a4
                  addiw        s6, gp, 820
sub_3_15:         jal          t1, 21f
0:                jal          t1, 22f
1:                c.j          14f
2:                c.j          24f
3:                c.j          1b
4:                jal          s8, 17f
5:                jal          ra, 16f
6:                c.j          26f
7:                jal          t1, 19f
8:                c.j          7b
9:                jal          a1, 20f
10:               jal          a2, 4b
11:               c.j          23f
12:               jal          ra, 5b
13:               jal          sp, 25f
14:               jal          ra, 6b
15:               jal          s5, 2b
16:               c.j          8b
17:               c.j          11b
18:               c.j          12b
19:               jal          ra, 10b
20:               c.j          28f
21:               c.j          27f
22:               jal          ra, 15b
23:               c.j          9b
24:               jal          s1, 29f
25:               jal          ra, 0b
26:               c.j          18b
27:               c.j          3b
28:               c.j          13b
29:               sltiu        a6, a2, 1756
586:              slli         a6, s7, 28
                  slti         a6, s5, 1275
                  addi         s10, s8, 1150
                  beq          t3, zero, 590f
590:              mul          s1, s4, t4
                  sltu         a6, zero, a3
                  beq          a0, zero, 606f
                  sll          s0, s6, a2
                  mul          s2, a6, t2
                  srliw        t6, t1, 23
                  c.lui        s11, 11
                  slli         a4, s3, 2
                  mulh         s3, s7, t4
                  srlw         s11, s6, a0
                  bltu         t6, tp, 603f
                  c.andi       s0, -1
                  ori          t0, s0, 318
603:              and          s0, a2, t6
                  mulh         s3, tp, a6
                  blt          sp, t1, 609f
606:              slliw        s6, a5, 2
                  andi         t5, ra, -315
                  sllw         ra, a6, a5
609:              divu         t5, a1, ra
                  addw         zero, s9, s8
                  mulhu        s5, t2, t0
                  or           s0, s9, a7
                  c.lui        gp, 18
                  c.mv         t2, s2
                  c.and        a5, s0
                  rem          a2, a7, a6
                  c.slli       t3, 9
                  xori         a0, sp, 563
                  addi         t6, s2, -1038
                  c.xor        a3, s1
                  c.xor        a4, a5
                  addi         s11, a3, -1030
                  addw         a2, s8, t1
                  sllw         t6, t4, s5
                  bne          s8, s6, 628f
                  remu         s2, s8, s7
                  c.li         s5, -1
628:              bne          t2, t4, 633f
                  rem          a5, s4, t2
                  bgeu         t3, zero, 639f
                  bltu         s1, t2, 651f
                  c.addiw      a4, -1
633:              add          t6, s0, s7
                  remuw        a4, t4, zero
                  srai         sp, a1, 39
                  sltiu        t3, s3, -1418
                  c.slli       t3, 3
                  ori          s6, s11, 14
639:              c.nop
                  c.nop
                  c.nop
                  divuw        t6, s0, s8
                  mulw         sp, t2, t0
                  c.or         a4, a3
                  add          a6, t0, t4
                  srai         t2, a1, 37
                  c.addi       s11, 15
                  srl          a3, a1, tp
                  sraiw        s1, t3, 8
                  mul          a7, s0, s9
651:              sub          sp, gp, t2
                  addiw        t3, t0, -185
                  and          t0, a5, a5
                  div          a6, t2, a7
                  or           s7, s1, s6
                  bltu         a5, gp, 672f
                  c.addi       a0, 2
                  c.beqz       a5, 667f
                  sraw         t2, s10, t1
                  andi         s10, a0, 700
                  c.addi       s5, 18
                  or           a6, s1, t2
                  c.srli       a1, 31
                  lui          a4, 935069
                  addw         s7, tp, a3
                  sltiu        a6, a6, 2032
667:              mulhu        sp, a3, a0
                  c.srli       s1, 24
                  sll          s10, t3, s1
                  divw         s1, a4, s5
                  ori          a7, s2, 1399
672:              rem          a3, t6, s2
                  slliw        a1, a7, 30
                  remu         gp, t3, s8
                  xori         t3, s10, 1818
                  sraw         s10, s7, a7
                  bltu         t2, ra, 694f
                  c.nop
                  andi         s11, s9, 926
                  sllw         t1, t1, s1
                  mulhu        a0, tp, t5
                  c.srai       a1, 8
                  c.subw       a1, a2
                  bgeu         s10, s5, 689f
                  srl          t2, gp, zero
                  remu         s3, s10, t2
                  bltu         a6, s9, 706f
                  slti         a6, t0, 1341
689:              c.slli       t3, 20
                  lui          s5, 913117
                  nop
                  nop
                  c.xor        a0, a4
694:              c.addw       a3, a4
                  srl          s4, s7, s5
                  c.slli       t6, 11
                  c.lui        s3, 2
                  addw         ra, a4, t0
                  beq          s6, sp, 702f
                  remuw        s10, s6, a7
                  c.nop
702:              sub          s5, s9, s11
                  mul          a6, gp, sp
                  subw         t0, a7, s10
                  and          a2, t1, s11
706:              divuw        s5, s5, s4
                  slti         a7, s1, 1019
                  divu         t5, t3, tp
                  c.add        s5, t4
                  remu         a3, t3, gp
                  sltiu        s11, sp, 655
                  sub          a3, a0, s3
                  beq          t0, a6, 729f
                  subw         s3, tp, s3
                  andi         t6, gp, -1137
                  c.sub        a4, a5
                  srlw         gp, s1, s0
                  add          gp, s5, s9
                  xori         s3, a2, -1218
                  srliw        s10, t0, 13
                  nop
                  bne          a2, s0, 723f
723:              lui          s5, 269499
                  bltu         s6, gp, 727f
                  c.addw       a4, s1
                  blt          s3, s11, 728f
727:              sub          a5, gp, s3
728:              remuw        a5, a1, t2
729:              c.lui        s10, 1
                  mul          zero, tp, s8
                  srliw        a7, a3, 25
                  addi         s0, t3, -572
                  div          a3, s0, s3
                  mul          a5, a7, t0
                  add          s8, a2, a3
                  rem          s1, ra, s5
                  c.subw       a4, a0
                  c.addi16sp   sp, 304
                  srl          s1, a7, gp
                  sll          a7, s7, ra
                  blt          s0, gp, 746f
                  c.srai       s1, 25
                  c.srli       a1, 23
                  c.srli       a2, 6
                  bltu         s3, gp, 749f
746:              mulw         s0, t5, s9
                  sll          a2, s2, s11
                  c.addi       s11, -1
749:              addiw        a5, s4, -395
                  c.addi16sp   sp, 208
                  c.addi16sp   sp, -16
                  c.srli       a5, 2
                  slt          zero, a6, t4
                  c.bnez       s0, 774f
                  sraiw        t5, sp, 13
                  beq          tp, a1, 770f
                  c.bnez       a3, 777f
                  c.lui        t6, 15
                  sub          a2, a2, tp
                  c.xor        s1, a3
                  xori         a1, tp, 888
                  bne          s4, s5, 777f
                  xori         s6, tp, -1413
                  c.or         a1, s0
                  srliw        a3, s1, 15
                  remu         t0, a0, t4
                  beq          a5, s9, 778f
                  c.nop
                  c.beqz       a4, 778f
770:              mul          a2, tp, s2
                  addw         t1, t5, t6
                  c.andi       a5, -1
                  ori          s5, a2, 1670
774:              srl          s10, a1, s10
                  nop
                  divw         t6, a3, a4
777:              sltiu        s4, a3, 796
778:              srl          s2, s5, t0
                  c.srai       a1, 17
                  add          s10, s1, a1
                  andi         a6, t6, 1891
                  bltu         a7, s11, 799f
                  sllw         a6, s11, s3
                  subw         s1, s10, s9
                  srliw        t1, a2, 0
                  c.and        a0, a1
                  sra          a5, a7, s4
                  c.add        a1, s2
                  andi         s7, s10, -843
                  addiw        a0, s0, 1705
                  c.bnez       a4, 794f
                  srl          a6, a3, sp
                  remw         s10, t2, gp
794:              srai         s11, s5, 13
                  addiw        ra, a7, 1358
                  remw         ra, s6, s10
                  c.slli       s10, 25
                  addw         a3, t3, t2
799:              or           zero, s9, s7
                  srai         a3, tp, 53
                  sltu         zero, s0, s4
                  c.and        s1, a1
                  srliw        sp, s7, 26
                  sra          s10, s11, s11
                  c.lui        s4, 26
                  bgeu         s11, zero, 811f
                  remw         a3, ra, t0
                  bgeu         s0, t6, 815f
                  srliw        s4, a2, 22
                  c.add        s7, s8
811:              c.srai       a4, 28
                  mulh         a2, sp, t1
                  rem          a1, t2, s3
                  c.srai       a3, 20
815:              srai         t2, a4, 28
                  or           s3, t0, s3
                  c.addi       s11, -1
                  bgeu         t5, a0, 821f
                  sraiw        a7, a7, 14
                  c.nop
821:              slliw        a5, s11, 7
                  sra          s4, s2, a2
                  beq          t0, a6, 840f
                  c.li         s0, -1
                  mulhsu       s1, s6, s0
                  remw         s8, s5, s8
                  xor          a3, s2, ra
                  div          s8, a2, a4
                  bltu         s7, a7, 835f
                  remuw        s0, a3, s4
                  c.li         a4, 17
                  xor          s11, s3, s2
                  or           s5, t4, s9
                  c.subw       a2, a0
835:              or           s11, s6, s3
                  andi         a3, s2, -952
                  sra          s0, s11, t6
                  lui          a7, 761063
                  c.xor        a2, a2
840:              addi         a5, a2, 91
                  srlw         s3, zero, a0
                  subw         a7, t0, s6
                  c.xor        a3, a2
                  srlw         s7, t3, a6
                  divu         zero, sp, tp
                  c.slli       t0, 3
                  sll          t2, sp, a2
                  addi         s1, s1, 503
                  sltu         a0, s10, s5
                  nop
                  c.bnez       a4, 863f
                  c.add        a0, s1
                  mulhu        t3, s10, t1
                  c.addi       s0, 23
                  xor          s4, s2, t5
                  lui          sp, 49930
                  auipc        gp, 574657
                  srl          a5, a7, sp
                  sltu         a6, a6, zero
                  c.addi4spn   a0, sp, 384
                  bgeu         a5, sp, 875f
                  and          a4, t2, gp
863:              addiw        s4, a5, -578
                  addiw        a3, a2, -854
                  remu         a2, sp, t4
                  or           ra, s9, s7
                  c.nop
                  sltiu        sp, a5, -1521
                  mulw         a5, s11, a1
                  c.xor        s0, s1
                  c.or         a2, a4
                  srliw        t2, s4, 5
                  c.addi16sp   sp, 416
                  slt          a2, a3, s6
875:              sub          s5, s8, a3
                  sllw         s2, s7, a1
                  ori          t1, a7, 1888
                  c.addi4spn   a5, sp, 880
                  sub          a6, a2, ra
                  divu         t1, sp, a2
                  div          sp, t4, t0
                  beq          a2, zero, 892f
                  c.add        t6, tp
                  mul          a4, s1, t0
                  subw         t6, a7, sp
                  srliw        s4, a2, 18
                  mulhu        a0, sp, s9
                  srai         s8, a1, 22
                  slt          t5, s6, a0
                  c.xor        a2, a2
                  divuw        a4, a0, t2
892:              ori          s8, s0, -787
                  sub          s0, a2, ra
                  slli         s10, s0, 61
                  c.slli       ra, 24
                  divu         t5, sp, t6
                  mulhu        a4, t1, a1
                  ori          t1, ra, 1993
                  c.addi       t5, 18
                  c.beqz       a0, 915f
                  subw         t2, s10, t2
                  srliw        s10, a3, 29
                  sra          s2, gp, s7
                  sltiu        sp, t3, 1354
                  sltiu        ra, s0, -732
                  c.subw       a4, a2
                  subw         t2, gp, s5
                  rem          a4, s4, a7
                  c.li         s11, -1
                  remuw        t1, gp, a1
                  c.andi       s0, 17
                  c.addw       s1, a0
                  c.srai       a1, 23
                  mulw         s1, t4, t2
915:              sltu         t2, s10, t0
                  slt          t5, zero, t4
                  andi         a4, s8, -216
                  and          s7, s8, a2
                  remuw        a1, s4, a0
                  or           s6, t6, tp
                  srl          a4, a4, a2
                  bge          t6, s10, 941f
                  slti         t2, t4, -1896
                  addw         sp, s1, s8
                  xori         t0, a4, 41
                  sltu         a6, a2, s5
                  bltu         s4, s8, 943f
                  c.subw       a1, a4
                  sltu         s7, s3, t1
                  mulhsu       s0, a3, a1
                  andi         a7, t4, -152
                  c.addi4spn   a2, sp, 528
                  div          a7, s5, a7
                  bge          s10, s7, 946f
                  subw         a6, s7, s5
                  auipc        s1, 722672
                  bne          s5, s7, 948f
                  c.srai       a4, 6
                  srlw         s5, a6, a5
                  c.andi       a1, -1
941:              mul          a3, s3, a3
                  remu         s0, t3, t4
943:              slli         s10, t4, 28
                  c.and        a1, a4
                  addi         gp, s7, -436
946:              andi         a1, s11, -1156
                  c.add        t5, t1
948:              sltiu        t0, ra, -745
                  subw         s10, t4, t6
                  c.addi       a6, -1
                  sltiu        a2, tp, -608
                  c.addi       a0, -1
                  c.nop
                  c.bnez       a4, 970f
sub_3_70:         jal          t1, 16f
0:                c.j          7f
1:                jal          s7, 15f
2:                c.j          3f
3:                jal          a4, 10f
4:                c.j          13f
5:                c.j          14f
6:                jal          ra, 11f
7:                jal          ra, 5b
8:                c.j          12f
9:                jal          sp, 4b
10:               c.j          17f
11:               c.j          1b
12:               c.j          0b
13:               c.j          6b
14:               c.j          2b
15:               c.j          8b
16:               jal          ra, 9b
17:               divw         a3, t5, zero
                  sltu         t1, a1, s7
                  remuw        s10, a4, s8
                  c.sub        a1, a3
                  or           t6, t4, s0
                  remu         sp, t2, a5
                  srl          t2, s7, tp
                  srlw         a4, a3, t4
                  addiw        s5, t1, 1012
                  c.subw       a2, s1
                  c.addw       a1, a1
                  nop
                  c.andi       s0, 21
                  c.subw       a2, a1
                  divu         t1, s9, t5
                  c.beqz       a4, 983f
970:              c.addw       a5, a3
                  bltu         t6, t6, 977f
                  sraw         s2, zero, t2
                  mulh         t1, s0, s4
                  c.addw       a2, s1
                  c.srli       a5, 27
                  srai         s3, a7, 56
977:              divuw        t3, s9, a7
                  c.xor        a3, a2
                  blt          s6, s11, 982f
                  sra          s0, s7, t1
                  divw         t0, s8, gp
982:              sub          a6, a3, s3
983:              mulhu        s11, s9, t6
                  subw         s3, s9, a6
                  mulw         s4, a6, a5
                  sub          t2, s10, s2
                  subw         s2, s2, s2
                  bltu         a0, a7, 991f
                  c.nop
                  blt          s7, t1, 993f
991:              sll          a2, t0, a7
                  and          a3, s4, s10
993:              lui          s7, 108344
                  srl          s8, a5, s7
                  add          t1, t5, s4
                  remw         s7, a7, t5
                  c.mv         a1, sp
                  rem          t3, t1, zero
                  c.add        s2, s10
                  c.xor        a0, a3
                  c.nop
                  mulh         t3, ra, ra
                  c.srli       s0, 27
                  divu         s5, a1, s4
                  sltu         s2, gp, s6
                  remw         gp, t2, s3
                  c.slli       a3, 19
                  c.nop
                  mulhsu       a4, s1, t1
                  srai         s11, s2, 13
                  slt          s4, s11, a0
                  beq          a3, s8, 1021f
                  xori         s6, s9, 1960
                  divw         s1, s8, a5
                  bltu         a6, s9, 1024f
                  c.addw       s0, s0
                  divuw        s0, s7, gp
                  c.mv         s6, a0
                  c.or         a0, s1
                  bltu         t6, a3, 1027f
1021:             auipc        s8, 412794
                  blt          a1, s9, 1041f
                  divuw        a6, t3, a2
1024:             sll          ra, t5, a5
                  slt          a2, a1, s3
                  mulh         s2, a0, s0
1027:             or           s3, s10, a2
                  sll          s3, t2, a2
                  c.addi4spn   a5, sp, 80
                  remuw        t5, gp, t5
                  bltu         a7, t5, 1048f
                  srai         t6, s9, 28
                  xor          a0, t4, s2
                  c.addw       s0, a2
                  sraw         t3, s7, a3
                  add          s10, s0, gp
                  addiw        a2, a0, -1494
                  beq          gp, a3, 1043f
                  mulw         sp, a6, t6
                  bne          t3, s10, 1057f
1041:             and          s11, s3, t6
                  sltu         s8, a6, a5
1043:             rem          t3, gp, t1
                  c.sub        a2, s0
                  andi         s0, t3, 1100
                  andi         a3, s4, 1273
                  c.addiw      s5, 16
1048:             lui          s8, 183091
                  slt          s8, ra, s1
                  remuw        ra, s5, ra
                  sra          s0, t5, a5
                  c.srai       s0, 14
                  divuw        sp, s5, s0
                  c.slli       gp, 6
                  c.mv         s6, s6
                  c.mv         gp, gp
1057:             bltu         s4, t1, 1059f
                  srli         s0, s11, 58
1059:             c.addw       a0, a2
                  addi         a5, t4, 770
                  c.or         a0, a3
                  c.or         a1, a3
                  c.add        s10, t0
                  bne          tp, a0, 1069f
                  ori          sp, s2, 317
                  sraw         s5, tp, s0
                  xor          a5, a0, a7
                  slliw        gp, t2, 2
1069:             ori          t0, a0, -1361
                  sraiw        s2, zero, 7
                  sll          s6, s10, s10
                  mulhu        t6, a1, t3
                  and          s3, s1, t6
                  c.and        a3, a5
                  mulhu        s10, s1, s1
                  c.xor        s1, a4
                  sllw         gp, gp, t6
                  c.addiw      s4, -1
                  slli         s5, s2, 58
                  addw         t1, t3, sp
                  sltiu        s6, a5, -754
                  srliw        a4, t6, 3
                  c.li         s3, 28
                  slli         s5, t3, 5
                  sraw         t2, t0, s7
                  sll          gp, s8, s7
                  sra          t1, s11, t2
                  c.lui        s7, 27
                  srli         gp, t6, 17
sub_3_48:         jal          t1, 1f
0:                jal          ra, 6f
1:                c.j          9f
2:                c.j          8f
3:                c.j          14f
4:                c.j          5f
5:                jal          t1, 11f
6:                c.j          13f
7:                jal          ra, 12f
8:                c.j          7b
9:                c.j          4b
10:               jal          t6, 3b
11:               c.j          0b
12:               jal          ra, 10b
13:               c.j          19f
14:               c.j          18f
15:               c.j          17f
16:               c.j          2b
17:               jal          ra, 16b
18:               jal          sp, 20f
19:               c.j          15b
20:               addw         s6, ra, s0
                  srliw        t5, s11, 22
                  div          t3, t0, t0
                  slliw        s8, t2, 1
                  blt          a3, t0, 1098f
                  bltu         t3, sp, 1111f
                  srli         t3, s5, 35
                  lui          zero, 7210
                  bltu         zero, gp, 1111f
1098:             c.add        s10, s3
                  beq          t1, s8, 1109f
                  sraiw        s2, a3, 20
                  c.andi       a4, -1
                  c.sub        s1, a3
                  bgeu         s2, t1, 1123f
                  mulhu        zero, a3, s0
                  sll          t5, s7, s7
                  ori          a1, a4, 770
                  c.nop
                  sll          s5, a2, t5
1109:             rem          a6, s3, ra
                  slliw        t1, a5, 26
1111:             auipc        s8, 306146
                  c.addi4spn   a1, sp, 128
                  div          a5, ra, s4
                  bltu         a7, s2, 1129f
                  c.addi16sp   sp, 80
                  slt          a0, s4, s6
                  sltiu        s10, t4, -315
                  c.addi4spn   a1, sp, 640
                  c.bnez       s0, 1120f
1120:             mulw         sp, s8, s6
                  slt          s1, s0, tp
                  remw         zero, a2, s5
1123:             c.li         s3, 22
                  addiw        s6, s7, 1790
                  c.li         s4, 18
                  c.andi       a0, 12
                  or           t2, t3, s11
                  c.andi       a0, -1
1129:             xori         t3, zero, -638
                  mul          t6, s1, gp
                  c.mv         s7, s10
                  ori          a0, t6, 546
                  c.addi       s7, -1
                  sraiw        a7, t2, 18
                  slti         a5, s11, 1700
                  c.addw       a4, a0
                  addiw        ra, a7, 798
                  and          s1, s10, t1
                  rem          sp, s3, a6
                  xor          a5, a6, t5
                  bge          s3, t5, 1144f
                  xori         a3, t2, -830
                  bge          s2, sp, 1162f
1144:             blt          s6, s5, 1159f
                  c.li         a1, 3
                  srliw        s3, t4, 25
                  bge          t1, a1, 1163f
                  slt          s0, s10, s1
                  bgeu         s10, t4, 1169f
                  remw         t6, a3, a1
                  mulhu        s10, a7, a3
                  nop
                  c.sub        a5, a1
                  bgeu         t3, s7, 1158f
                  c.mv         gp, a2
                  addw         s10, s11, tp
                  c.or         a4, a3
1158:             srai         s0, s9, 35
1159:             srl          a3, s6, s7
                  rem          a1, t1, a4
                  addw         t5, a2, s5
1162:             bge          a1, a4, 1174f
1163:             c.srli       s0, 20
                  c.subw       a0, a0
                  add          zero, s1, zero
                  c.bnez       s1, 1186f
                  c.mv         a3, sp
                  sllw         s3, s1, ra
1169:             c.xor        s1, a0
                  sltiu        s2, t1, 1772
                  srl          t2, a4, s4
                  c.beqz       a2, 1183f
                  div          a7, a5, t4
1174:             mulhu        a6, a1, a4
                  divw         s5, a4, s10
                  blt          a1, s6, 1190f
                  and          s7, a3, s7
                  mulhsu       t5, s7, sp
                  c.addi       s2, -1
                  srliw        t3, t1, 4
                  c.mv         s2, s2
                  sltiu        t0, tp, -1144
1183:             c.or         s0, s0
                  rem          sp, a3, s5
                  mulw         s7, a6, a7
1186:             ori          s1, s9, 834
                  c.addi4spn   a3, sp, 864
                  c.xor        a2, a1
                  c.sub        s0, a0
1190:             remw         zero, s8, ra
                  sltu         a2, s3, ra
                  nop
                  c.add        a7, t6
                  or           a3, ra, s0
                  c.xor        a2, a5
                  mulhu        a1, a4, zero
                  sraw         t1, t3, s9
                  srlw         t3, s3, s11
                  lui          t6, 795009
                  xori         s10, s7, -970
                  c.mv         a6, a0
                  srliw        sp, s3, 10
                  beq          t6, s4, 1212f
                  c.mv         s11, s5
sub_3_25:         jal          t1, 14f
0:                jal          ra, 4f
1:                jal          ra, 16f
2:                c.j          3f
3:                c.j          1b
4:                c.j          30f
5:                jal          ra, 9f
6:                c.j          2b
7:                jal          ra, 28f
8:                jal          ra, 17f
9:                c.j          26f
10:               jal          t1, 7b
11:               c.j          8b
12:               jal          ra, 19f
13:               c.j          24f
14:               c.j          23f
15:               c.j          5b
16:               jal          t1, 21f
17:               jal          t1, 18f
18:               jal          t5, 22f
19:               c.j          11b
20:               c.j          6b
21:               c.j          10b
22:               c.j          25f
23:               c.j          27f
24:               jal          a7, 0b
25:               jal          ra, 13b
26:               jal          ra, 20b
27:               c.j          15b
28:               jal          ra, 29f
29:               c.j          12b
30:               sltu         a6, a6, a7
                  sltiu        a2, s7, 1535
                  bge          s0, t3, 1211f
                  subw         s4, tp, a4
                  add          s4, zero, s7
                  lui          zero, 50594
                  c.andi       a4, -1
1211:             c.addi4spn   s1, sp, 48
1212:             sltiu        a1, s4, -321
                  c.add        ra, s3
                  sra          a0, s11, t4
                  sltu         t3, s5, s8
                  mulhsu       s3, ra, tp
                  c.add        s1, s11
                  slliw        zero, a5, 26
                  bgeu         s9, s11, 1235f
                  sltu         a3, sp, s5
                  mulhu        s6, s9, a7
                  div          a6, s5, a1
                  c.xor        a2, a1
                  c.or         a5, s0
                  srl          gp, s7, s8
                  subw         a1, s6, s8
                  nop
                  beq          t6, s3, 1238f
                  blt          a2, s7, 1244f
                  c.slli       a6, 25
                  c.andi       s1, -1
                  slliw        ra, s8, 14
                  nop
                  c.addi4spn   a0, sp, 992
1235:             sll          a6, s11, t4
                  c.or         a3, s0
                  srli         gp, s0, 20
1238:             addi         s8, a2, -580
                  c.lui        t5, 11
                  divw         s6, sp, zero
                  remw         s3, t4, s5
                  bne          s11, a2, 1261f
                  auipc        a4, 238252
1244:             c.addi16sp   sp, 448
                  addw         a3, zero, s0
                  mulh         s3, a2, t3
                  rem          sp, s10, s7
                  addi         a0, s5, -600
                  bne          a7, s9, 1265f
                  c.beqz       a5, 1254f
                  sltiu        a6, tp, 2017
                  srl          t1, t4, a1
                  remuw        s1, s1, t1
1254:             c.and        s1, a1
                  c.srli       a1, 18
                  c.andi       a4, 8
                  remu         s2, tp, s6
                  subw         s10, s1, s0
                  srli         a5, t3, 10
                  mulhu        t1, s1, s1
1261:             mulhu        a6, s9, ra
                  c.li         gp, -1
                  auipc        t5, 524413
                  add          t3, t5, t0
1265:             c.and        s0, s1
                  divw         s3, gp, t0
                  ori          a6, s8, -23
                  slt          a6, s6, t4
                  c.addi       t6, -1
                  sll          s7, sp, t2
                  mulhsu       a2, zero, a0
                  sra          s11, s1, ra
                  sra          t0, a0, a4
                  lui          t1, 590467
                  mulhsu       a6, s11, a7
                  slt          s7, t0, s8
                  mulhsu       a5, a0, s5
                  andi         s1, s11, -109
                  srl          a6, gp, t5
                  srlw         s8, s0, tp
                  divu         zero, s1, s9
                  xor          t1, s1, a4
                  auipc        a7, 89065
                  or           t0, tp, s1
                  c.and        a2, a4
                  c.li         s11, -1
                  ori          t1, s2, -797
                  sllw         s7, t5, s0
                  c.xor        a3, a1
                  mul          a1, a5, a0
                  xor          t2, a3, a4
                  c.or         a3, a4
                  srlw         a5, a3, a2
                  auipc        sp, 428140
                  c.add        t1, s11
                  srl          a0, s6, tp
                  addw         a7, t4, sp
                  mulhu        t6, s7, gp
                  c.lui        s7, 25
                  div          t5, t4, a1
                  c.addi4spn   a3, sp, 704
                  c.addi4spn   a0, sp, 528
                  addiw        s3, t6, -1604
                  c.and        a3, a3
                  slliw        a6, tp, 26
                  slt          s11, zero, s9
                  remw         s4, t3, sp
                  bgeu         s11, s4, 1328f
                  bne          tp, a1, 1316f
                  c.slli       t6, 16
                  remw         s7, s8, a6
                  c.subw       s1, s1
                  divw         a1, a6, s3
                  c.addi4spn   a3, sp, 176
                  sraw         t5, s7, t5
1316:             c.addi       s6, 13
                  beq          t0, s5, 1320f
                  bgeu         s0, a4, 1321f
                  bgeu         s3, a3, 1322f
1320:             srliw        s7, t1, 13
1321:             c.sub        a5, s0
1322:             slti         sp, s3, -1562
                  ori          a1, a4, 722
                  mulh         s7, a1, ra
                  sra          a4, a3, s3
                  srliw        s4, a6, 12
                  slli         a3, a2, 16
1328:             divw         s10, s11, tp
                  blt          t4, s3, 1334f
                  remw         s11, s5, s6
                  divuw        a5, s10, tp
                  c.lui        t6, 29
                  xori         sp, s0, -1522
1334:             nop
                  rem          a1, s2, s9
                  c.addw       a5, s0
                  c.lui        t6, 22
                  c.addw       a2, a2
                  addw         t1, zero, t1
                  slt          t3, a6, t6
                  srai         t0, a4, 28
                  c.addi16sp   sp, -16
                  c.addi       s8, 23
                  addiw        s10, t6, -31
                  srl          a6, s4, t2
                  bgeu         t3, ra, 1363f
                  mulh         t1, s1, t4
                  c.xor        s0, a4
                  c.nop
                  mulw         a2, a2, s0
                  sltu         t2, s0, t1
                  subw         s5, s8, s8
                  divuw        a0, s8, s3
                  lui          s4, 1017116
                  nop
                  c.lui        s5, 3
                  slliw        s7, a4, 20
                  c.mv         gp, s5
                  srl          a7, a4, s9
                  remw         t3, a4, s8
                  divu         s1, t6, a6
                  addiw        s5, t2, 1483
1363:             slt          s7, a5, s6
                  sra          s11, t0, a3
                  add          s5, a1, a2
                  sraw         s10, t2, a1
                  addiw        a3, s9, 625
                  remuw        sp, s7, s3
                  c.addi16sp   sp, 80
                  srl          a7, ra, s3
                  mulw         a6, s6, sp
                  divu         s2, t6, zero
                  slti         s3, a5, 1987
                  auipc        s3, 20330
                  sllw         a6, t1, s9
                  bne          t4, s1, 1379f
                  bge          s2, ra, 1383f
                  divu         a0, s6, s6
1379:             slliw        gp, a5, 19
                  or           s0, a6, ra
                  addi         s10, t3, -235
                  c.bnez       a0, 1384f
1383:             c.and        a4, a4
1384:             ori          t0, ra, 846
                  sltu         sp, s4, t1
                  c.nop
                  nop
                  mul          gp, s4, a1
                  blt          t0, a5, 1398f
                  c.or         a1, a1
                  c.add        a5, t2
                  c.add        t5, gp
                  c.addi16sp   sp, -16
                  c.and        a3, s1
                  rem          t6, a0, a5
                  c.mv         t0, t0
                  beq          t1, s5, 1416f
1398:             c.srai       a4, 15
                  c.addi       a5, -1
                  bge          a5, s8, 1417f
                  divu         s10, t3, a0
                  sllw         t6, t1, t4
                  c.nop
                  bltu         t1, a6, 1405f
1405:             divuw        s2, t2, s1
                  xori         s4, t6, -625
                  sll          a3, s5, a1
                  lui          s3, 492822
                  bgeu         t6, s8, 1414f
                  addi         s4, a6, -1913
                  c.addi       s11, -1
                  c.xor        s1, a3
                  addi         a2, a7, -1086
1414:             slli         ra, s10, 5
                  divu         a0, s6, a4
1416:             remw         a0, s9, tp
1417:             add          a6, a5, s4
                  and          t5, s9, s1
                  subw         s4, t1, s0
                  addi         t3, s8, -1938
                  c.addi4spn   a4, sp, 976
                  c.and        s1, a1
                  c.slli       s11, 11
                  c.nop
                  slliw        a2, sp, 5
                  lui          a3, 832555
                  sra          s4, s11, s5
                  bgeu         t0, t5, 1443f
                  srai         s1, a0, 54
                  mulhu        a5, s3, s4
                  c.mv         a6, a1
                  blt          a7, a3, 1449f
                  slliw        t5, s9, 18
                  slliw        s2, t4, 30
                  bne          s0, a5, 1449f
                  blt          a2, ra, 1445f
                  rem          t2, s10, s4
                  c.beqz       a4, 1439f
1439:             c.addi4spn   a4, sp, 80
                  lui          t1, 419750
                  slti         s8, s3, 880
                  sltu         a5, gp, a1
1443:             addw         a0, a6, ra
sub_3_67:         jal          t1, 16f
0:                c.j          11f
1:                c.j          6f
2:                c.j          14f
3:                c.j          12f
4:                jal          s10, 7f
5:                jal          t5, 18f
6:                jal          ra, 5b
7:                c.j          21f
8:                c.j          17f
9:                c.j          3b
10:               c.j          13f
11:               c.j          20f
12:               jal          ra, 22f
13:               c.j          9b
14:               jal          ra, 15f
15:               c.j          4b
16:               c.j          1b
17:               jal          ra, 2b
18:               jal          ra, 8b
19:               c.j          10b
20:               c.j          19b
21:               jal          t1, 0b
22:               c.addi4spn   a0, sp, 688
                  bge          s1, s2, 1450f
1445:             blt          zero, s9, 1465f
                  bne          s1, s11, 1458f
                  slli         s2, a4, 58
                  mulhsu       ra, s5, t4
1449:             c.and        s0, a2
1450:             auipc        a2, 221827
                  c.lui        s11, 18
                  ori          t5, a3, 137
                  c.subw       a4, s0
                  xor          sp, s2, s10
                  xor          a4, t3, gp
                  c.mv         a6, t2
                  sub          s6, s0, s0
1458:             c.nop
                  andi         sp, s0, 135
                  c.srai       a0, 14
                  addiw        t5, t1, -1020
                  c.srli       s0, 12
                  or           s0, t2, s1
                  c.addi       t6, 19
1465:             c.bnez       a0, 1482f
                  divw         t0, t0, a4
                  sra          s3, s2, a6
                  c.mv         ra, a2
                  xor          a0, s2, gp
                  c.nop
                  xori         a0, s9, 348
                  slliw        s2, gp, 13
                  addw         s4, ra, s2
                  remu         a5, s5, a7
                  c.lui        a3, 16
                  lui          a5, 890760
                  srliw        a4, t1, 12
                  bgeu         tp, t2, 1498f
                  c.srli       s0, 29
                  c.xor        a2, a1
                  andi         a5, s4, 1105
1482:             sll          s10, s4, a5
                  c.addi       gp, 12
                  remw         a4, gp, a1
                  c.beqz       a0, 1488f
                  sraiw        ra, t5, 5
                  srliw        a7, tp, 7
1488:             slli         s6, s0, 31
                  lui          t6, 632145
                  c.addi4spn   a2, sp, 816
                  addi         t1, s4, 29
                  c.slli       a5, 2
                  c.beqz       a5, 1510f
                  mulh         s0, ra, s9
                  c.nop
                  c.addi16sp   sp, 48
                  beq          a4, a0, 1508f
1498:             c.nop
                  c.addi4spn   a4, sp, 304
                  remu         t6, t0, s5
                  ori          s1, a7, -1139
                  bge          t1, a2, 1505f
                  and          t1, t5, a2
                  slliw        a0, s2, 29
1505:             divu         s3, t4, s6
                  lui          s5, 755191
                  sltiu        a2, t5, -899
1508:             sraw         s8, s1, s1
                  c.lui        a3, 22
1510:             divw         a7, a7, s2
                  srliw        s3, s1, 0
                  andi         s8, s6, 1081
                  mulh         a2, a0, zero
                  c.xor        a2, a2
                  mulw         a3, s2, s6
                  c.addi       s6, 16
                  c.or         a5, a4
                  c.srai       a0, 14
                  c.subw       a5, a4
                  mulh         a6, gp, a6
                  divuw        a0, a0, sp
                  c.addiw      s2, -1
                  sra          s4, t0, s7
                  sraw         t6, a0, gp
                  c.li         a7, 16
                  blt          a0, s3, 1531f
                  mulhsu       s11, s3, s2
                  c.add        a6, t6
                  remu         ra, a2, a0
                  c.addi16sp   sp, 144
1531:             blt          ra, sp, 1546f
                  mul          a7, ra, s5
                  sltiu        a1, s4, -1767
                  remu         zero, s7, s10
                  xori         s5, s3, 973
                  c.addi4spn   a3, sp, 640
                  mul          s11, t6, s3
                  mul          a0, ra, t2
                  blt          s4, gp, 1553f
                  divu         t2, a2, s5
                  sll          s10, gp, s11
                  c.addw       a1, a0
                  c.srai       a0, 1
                  c.andi       a5, -1
                  c.srai       a4, 11
1546:             bgeu         a4, s11, 1550f
                  lui          t6, 674952
                  slt          ra, a5, t5
                  sltu         t3, a5, t6
1550:             ori          zero, t5, -493
                  remuw        s11, t5, a6
                  xori         s6, s8, 1075
1553:             c.add        t0, gp
                  c.srli       a4, 25
                  sltiu        a5, s0, 1757
                  mulw         a1, a0, s9
                  lui          ra, 866759
                  sltiu        s8, tp, 364
                  sltu         a0, ra, ra
                  c.slli       a3, 26
                  c.xor        s0, a1
                  beq          s2, s9, 1578f
                  slliw        s0, t5, 11
                  remu         s7, t2, t0
                  c.addw       a1, a1
                  sltiu        s5, t0, -1484
                  sub          s5, s7, sp
                  srli         s1, a3, 1
                  mul          s1, a2, s6
                  c.addi16sp   sp, -16
                  c.subw       a4, s1
                  subw         a0, zero, t1
                  bltu         tp, ra, 1576f
                  bne          s3, t4, 1589f
                  mulw         t0, sp, s7
1576:             c.addi16sp   sp, -16
                  slt          gp, a1, s5
1578:             xor          s5, tp, tp
                  bge          a4, a2, 1593f
                  c.slli       t3, 26
                  c.li         t2, -1
                  c.addiw      a5, -1
                  c.mv         a6, a5
                  mulhsu       gp, s6, ra
                  c.addw       s1, a5
                  sra          s4, a2, sp
                  sraw         a7, a6, s2
                  bge          s11, a1, 1604f
1589:             remuw        s0, a7, t5
                  c.addi       s3, 9
                  c.or         a3, a0
                  lui          s7, 787353
1593:             c.and        a2, s0
                  srliw        s5, s10, 4
                  beq          s2, s2, 1600f
                  mulhu        s10, t0, t2
                  sll          t6, s2, s5
                  remu         s2, s0, a1
                  c.addiw      gp, 4
1600:             c.add        a6, s9
sub_3_5:          jal          t1, 4f
0:                jal          ra, 6f
1:                c.j          9f
2:                jal          ra, 3f
3:                c.j          5f
4:                jal          a7, 12f
5:                jal          s10, 10f
6:                c.j          2b
7:                jal          t1, 8f
8:                jal          t1, 0b
9:                jal          ra, 11f
10:               jal          t1, 13f
11:               c.j          7b
12:               jal          ra, 1b
13:               remuw        s6, sp, a1
                  mulhu        t0, a6, a0
                  c.add        a7, s2
                  sltu         s6, s5, zero
1604:             c.beqz       s0, 1606f
                  mulw         s3, t0, a0
1606:             c.bnez       a3, 1613f
                  srl          t5, a2, s11
                  rem          s2, s8, s8
                  lui          sp, 57339
                  c.subw       a3, a3
                  c.subw       a2, a0
                  slli         a7, tp, 47
1613:             remw         s11, ra, t1
                  sllw         a5, t6, s11
                  xor          s10, t4, s11
                  mul          ra, a1, t1
                  slt          a5, t3, a7
                  c.xor        a2, s0
                  sra          s8, s2, a6
                  sll          zero, a7, t4
                  xor          s4, a0, t4
                  c.andi       a0, 5
                  addi         t1, s10, 84
                  beq          a1, s6, 1643f
                  srlw         s6, tp, a1
                  divu         a6, s10, zero
                  lui          s3, 615946
                  c.and        a1, s0
                  bgeu         s4, a1, 1646f
                  slli         zero, t0, 22
                  c.lui        t2, 1
                  c.li         s2, -1
                  xor          s3, a2, zero
                  c.lui        s1, 12
                  remuw        ra, a6, gp
                  div          a2, a2, s11
                  sraiw        s4, t5, 31
                  c.and        a0, a5
                  c.xor        s1, a4
                  mulw         s2, a3, a5
                  mulhu        a0, a2, s3
                  slti         a0, s9, 1321
1643:             sub          a4, t6, a3
                  sllw         gp, s3, zero
                  c.and        a3, a1
1646:             sltu         a0, t6, t0
                  remw         a7, gp, a5
                  ori          a6, a6, -65
                  c.or         a0, a5
                  remu         s8, s1, gp
                  c.add        a3, sp
                  c.addi4spn   a4, sp, 928
                  lui          s3, 288465
                  bgeu         t3, s2, 1673f
                  xor          a6, s9, a1
                  and          a1, zero, a6
                  mul          s7, ra, t5
                  divuw        a0, a0, s3
                  addi         a0, t1, 1895
                  xor          t2, s9, t2
                  srlw         t2, s7, a3
                  mulw         s10, a6, t0
                  c.addi16sp   sp, -16
                  remuw        sp, a7, s5
                  bne          t6, s2, 1674f
                  mulhsu       s1, a0, tp
                  c.lui        s7, 4
                  c.subw       a3, a1
                  and          gp, s4, s4
                  c.li         s6, -1
                  blt          t4, s11, 1681f
                  c.beqz       a5, 1675f
1673:             c.lui        s1, 6
1674:             c.li         t6, -1
1675:             rem          s1, a0, s4
                  c.addiw      sp, 20
                  remw         a2, a4, gp
                  c.subw       a1, a4
                  mulw         a0, tp, a2
                  c.subw       s0, a5
1681:             srlw         s8, t6, a0
                  slt          a4, t1, sp
                  sll          a6, s9, gp
                  xor          ra, t6, s8
                  c.mv         gp, s0
                  bge          a3, t5, 1691f
                  sraiw        s10, s5, 19
                  bgeu         t3, a3, 1691f
                  xori         gp, sp, -485
                  bgeu         s2, ra, 1691f
1691:             addi         s11, t3, 1780
                  bge          t0, s4, 1697f
sub_3_4:          jal          t1, 14f
0:                jal          ra, 18f
1:                jal          t1, 13f
2:                jal          ra, 3f
3:                jal          t1, 23f
4:                jal          t1, 8f
5:                jal          a5, 6f
6:                jal          t1, 4b
7:                c.j          2b
8:                jal          s2, 22f
9:                c.j          24f
10:               jal          ra, 15f
11:               jal          ra, 16f
12:               c.j          25f
13:               c.j          9b
14:               jal          t3, 7b
15:               jal          ra, 17f
16:               c.j          19f
17:               c.j          21f
18:               c.j          12b
19:               c.j          1b
20:               jal          s5, 10b
21:               c.j          11b
22:               jal          ra, 0b
23:               c.j          20b
24:               c.j          5b
25:               c.slli       ra, 25
                  c.subw       a3, a5
                  c.srai       a3, 9
                  xor          a1, t4, s11
                  ori          ra, s4, -1835
1697:             c.nop
                  bne          s2, zero, 1712f
                  c.lui        a5, 13
                  nop
                  addiw        s10, a2, 1873
                  sraw         s10, a2, a2
                  subw         s0, a0, s0
                  nop
                  c.srai       a2, 2
                  xori         t0, a5, 971
                  mulw         s3, s4, a0
                  xor          t6, a0, t2
                  bne          s0, s6, 1714f
                  c.andi       s1, 15
                  srlw         s7, s6, a5
1712:             srl          t2, tp, t6
                  remw         a1, a4, tp
1714:             rem          a5, t0, s1
                  slli         s10, s6, 51
                  mulhu        s0, s3, a2
                  srl          a6, s5, s8
                  bltu         t1, t3, 1727f
                  sra          ra, zero, t0
                  slt          t1, s5, s4
                  xori         a3, a6, 41
                  lui          sp, 274896
                  and          t5, ra, s3
                  c.add        s0, a7
                  mulhu        a5, t1, a2
                  remuw        a2, a7, a5
1727:             c.and        s0, s1
                  bgeu         s7, tp, 1731f
                  mulh         s0, a0, s10
                  blt          s7, tp, 1750f
1731:             div          s7, tp, a3
                  srlw         t2, sp, t0
                  c.beqz       s0, 1748f
                  remw         s1, a1, t6
                  c.nop
                  rem          a4, s6, t3
                  beq          t6, s8, 1749f
                  c.addiw      t2, -1
                  c.beqz       s0, 1754f
                  mul          s5, ra, sp
                  remu         t2, t3, s0
                  slliw        s4, s6, 13
                  bge          t4, t4, 1746f
                  c.subw       a2, a4
                  c.subw       a2, a0
1746:             c.and        a5, s0
                  remu         a3, s9, s4
1748:             divw         a7, a0, t6
1749:             ori          t2, s4, 1234
1750:             xor          zero, a0, t2
                  slt          s7, zero, t4
                  and          a6, s1, tp
                  c.nop
1754:             c.sub        s1, s1
                  c.addi4spn   s1, sp, 336
                  c.xor        s0, a0
                  sllw         t3, s11, s0
                  c.sub        a4, a3
                  c.sub        s1, a4
                  ori          s3, s0, 1091
                  divu         s11, zero, gp
                  srl          s7, s4, s10
sub_3_11:         jal          t1, 18f
0:                jal          a5, 16f
1:                jal          t1, 14f
2:                jal          a6, 3f
3:                c.j          17f
4:                jal          t1, 7f
5:                jal          t5, 0b
6:                c.j          11f
7:                c.j          1b
8:                jal          gp, 5b
9:                jal          t1, 12f
10:               c.j          2b
11:               jal          ra, 10b
12:               c.j          15f
13:               c.j          4b
14:               c.j          19f
15:               jal          ra, 6b
16:               jal          ra, 13b
17:               jal          ra, 8b
18:               c.j          9b
19:               mulw         t2, gp, t6
                  bgeu         gp, s3, 1780f
                  c.li         s4, 8
                  sra          t6, s2, s1
                  divu         s7, a2, s6
                  divu         s1, t1, sp
                  c.subw       a3, a5
                  sraw         s11, a4, tp
                  remuw        a5, t3, s11
                  c.addw       a5, a2
                  bne          t2, tp, 1791f
                  mulhu        t1, s8, s7
                  divuw        a6, a5, s2
                  c.srai       a4, 7
                  slti         a4, sp, 927
                  srai         s8, s6, 52
                  c.sub        a1, s0
                  or           t6, t3, t2
1780:             c.lui        s6, 16
                  and          t1, a0, a3
                  subw         a4, a0, a6
                  mul          a7, s9, t4
                  c.addi4spn   a3, sp, 384
                  bne          t0, a6, 1792f
                  bltu         s0, a5, 1790f
                  divuw        a5, t3, a6
                  bne          s7, a6, 1793f
                  c.and        s1, a1
1790:             c.li         s11, -1
1791:             srai         t5, t2, 19
1792:             rem          a4, a3, s9
1793:             rem          s7, a6, s0
                  mulhu        s4, t2, s5
                  addiw        s11, s7, 1624
                  div          a4, t6, a4
                  bne          s1, zero, 1816f
                  c.beqz       a4, 1807f
                  and          a2, s3, t3
                  add          s1, a5, a7
                  c.bnez       a3, 1803f
                  c.lui        gp, 26
1803:             blt          t1, t3, 1806f
                  bltu         t4, s2, 1810f
                  c.addi4spn   a3, sp, 928
1806:             xor          a2, tp, a5
1807:             c.add        a4, t6
                  c.li         s5, 24
                  srlw         a1, s9, t5
1810:             mulw         a7, sp, t0
                  addi         sp, t1, -1942
                  c.nop
                  xor          t3, a3, a0
                  sraiw        s7, t3, 19
                  srliw        s0, gp, 15
1816:             slli         a7, zero, 24
                  mulhsu       a2, a7, t0
                  sra          t3, a0, t5
                  srliw        t1, a3, 30
                  srliw        s4, a0, 30
                  and          t0, s4, ra
                  subw         s10, t6, t4
                  c.or         a1, a4
                  mulh         s4, t5, t1
                  sltiu        a1, t3, 454
                  bge          a1, t2, 1843f
                  sll          t3, a6, t0
                  slliw        t3, s5, 7
                  mul          s10, a6, zero
                  slt          a7, s6, t5
                  c.addw       a0, a0
                  bne          a0, tp, 1848f
                  lui          s10, 612002
                  mul          a7, s9, t5
                  c.slli       a5, 29
                  mulw         t3, t1, s5
                  slli         a5, a0, 8
                  c.srai       a5, 31
sub_3_62:         jal          t1, 17f
0:                c.j          14f
1:                jal          ra, 6f
2:                c.j          4f
3:                jal          ra, 12f
4:                jal          a2, 0b
5:                jal          ra, 8f
6:                c.j          21f
7:                jal          ra, 5b
8:                c.j          1b
9:                c.j          7b
10:               jal          ra, 16f
11:               jal          ra, 13f
12:               c.j          2b
13:               jal          a0, 18f
14:               jal          t1, 9b
15:               jal          t0, 10b
16:               c.j          11b
17:               c.j          20f
18:               jal          t1, 3b
19:               jal          ra, 15b
20:               jal          ra, 19b
21:               c.li         s2, 28
                  c.or         s1, a2
                  c.andi       a5, -1
                  sltu         t0, a7, sp
                  c.srli       a2, 15
1843:             bge          t2, t2, 1863f
                  srl          s11, t4, a0
                  xor          a6, t5, tp
                  ori          s2, s8, 1008
                  sllw         a7, s3, t2
1848:             c.bnez       s0, 1865f
                  c.addi       a4, 8
                  c.lui        a2, 17
                  srl          s0, t0, sp
                  lui          s2, 402604
                  srlw         t0, gp, a0
                  c.and        a0, a4
                  c.lui        s4, 8
                  sub          s11, a3, a2
                  lui          t3, 675357
                  c.mv         s6, s11
                  sra          ra, t5, ra
                  c.beqz       s0, 1874f
                  nop
                  sra          t2, a6, t1
1863:             c.or         a1, a3
                  remw         a5, s4, zero
1865:             srl          s7, t1, a4
                  sub          s4, s3, s1
                  c.srli       a3, 1
                  slti         t0, s4, -1100
                  c.addw       a2, a0
                  sraw         a4, t4, zero
                  c.mv         t5, a0
                  sraiw        zero, tp, 30
                  add          t2, zero, a1
1874:             mulhsu       s0, s7, t1
                  c.addiw      s1, 1
                  c.addi       s8, -1
                  sll          a4, s11, a7
                  c.subw       a4, a0
                  sllw         t3, s10, s2
                  xor          a2, a7, ra
                  mulhu        s6, tp, s6
                  mulw         zero, t0, a0
                  srlw         t3, s9, t6
                  subw         t3, s0, t4
                  srli         gp, t2, 28
                  mulhu        ra, ra, a1
                  sra          s0, s2, t2
                  c.add        t2, t5
                  c.srli       a0, 24
                  c.mv         s4, a6
                  srlw         a3, ra, s6
                  sltu         zero, a6, s2
                  divuw        zero, gp, a6
                  blt          a7, a7, 1904f
                  sllw         t3, t1, a2
                  remu         s6, a3, a2
                  sltiu        s4, s1, 142
                  xori         sp, s6, -497
                  xor          a3, s1, s6
                  c.or         a1, s1
                  c.slli       s7, 28
                  c.andi       a3, -1
                  c.addiw      s0, 7
1904:             bge          zero, s4, 1915f
                  c.addiw      a3, 6
                  c.nop
                  srli         t2, a1, 28
                  remu         a5, a1, a2
                  sll          s6, sp, a5
                  andi         s8, s10, -873
                  remuw        s6, s11, sp
                  rem          a2, t3, s6
                  lui          s6, 919522
                  srai         a7, a4, 15
1915:             bgeu         ra, s3, 1931f
                  divu         t2, s8, s4
                  addiw        s0, ra, 164
                  xori         t3, zero, 641
                  c.srai       a3, 8
                  c.mv         s0, t4
                  or           t6, t2, sp
                  sub          a6, t1, t5
                  slti         sp, t4, 1213
                  c.srai       a0, 29
                  c.srai       a4, 1
                  or           t0, s4, ra
                  srl          a1, s3, s11
                  sltiu        a0, t6, 1933
                  slti         a7, t4, 691
                  auipc        a6, 784506
1931:             slti         s1, s0, -379
                  slti         s6, a3, 1992
                  beq          s8, t3, 1935f
                  slti         a2, gp, -517
1935:             srliw        a4, a5, 30
                  c.beqz       a3, 1939f
                  srl          sp, s9, gp
                  sra          a0, gp, zero
1939:             sra          t0, s10, t1
                  xor          a7, t0, a1
                  xori         t5, a3, 500
                  or           s5, sp, tp
                  blt          s5, s9, 1948f
                  mulh         gp, s4, s4
                  srliw        t5, s8, 20
                  mulhu        t2, t1, s3
                  srai         s10, s2, 42
1948:             addw         a4, a6, a1
                  c.li         s8, 16
                  andi         s1, t5, 1090
                  c.addiw      t5, -1
                  bgeu         s6, a5, 1967f
                  c.addi4spn   a4, sp, 624
                  andi         s1, s4, -1169
                  mulh         zero, gp, s11
                  srai         t5, a3, 27
                  c.sub        a3, a2
                  srli         s7, t6, 3
                  bltu         s4, sp, 1962f
                  subw         t5, a0, a0
                  sllw         a4, ra, s10
1962:             bne          s2, sp, 1967f
                  div          a6, t3, s1
                  divuw        a7, sp, zero
                  sltiu        a1, s2, 406
                  sll          s0, t3, a1
1967:             c.srli       s1, 15
                  lui          a3, 9943
                  c.beqz       a0, 1988f
                  remw         sp, a5, t0
                  divu         a4, s10, a1
                  srl          t2, ra, s1
                  slt          t6, t3, s9
                  sraiw        sp, t6, 18
                  sraiw        t1, s1, 0
                  c.sub        a3, a2
                  add          s8, s8, s5
                  add          s8, s4, s10
                  sra          s0, t3, t1
                  c.and        a5, a4
                  divuw        a6, t3, s7
                  sltiu        a0, s4, 1232
                  c.xor        a0, a5
                  srl          s6, ra, a2
                  ori          t3, s6, 783
                  c.mv         a5, sp
                  bge          t5, s7, 2004f
1988:             mulw         a7, a6, s5
                  c.bnez       s1, 1998f
                  mulhsu       s4, s11, s3
                  sraw         s6, s11, s3
                  bltu         s7, s8, 1999f
                  lui          a5, 66141
                  xor          a7, t4, a6
                  srliw        s4, s1, 1
                  c.addw       a3, a0
                  divuw        s5, a6, gp
1998:             c.andi       s0, 18
1999:             xori         a2, s11, -124
                  mulhu        t5, a4, t2
                  sltu         t3, a3, a0
                  bge          s8, a5, 2022f
                  c.addi4spn   a2, sp, 304
2004:             c.addi16sp   sp, 80
                  remuw        s3, s0, tp
                  mulhu        zero, t3, s3
                  remw         s5, s11, s1
                  div          zero, a6, tp
                  c.bnez       s0, 2014f
                  c.beqz       s1, 2026f
                  addw         a7, s7, ra
                  divu         zero, t1, t5
                  remu         s2, ra, s3
2014:             sllw         a0, ra, a4
                  div          gp, t1, s0
                  slliw        a6, s1, 8
                  blt          a0, a3, 2031f
                  c.addw       s0, a1
                  c.andi       s1, -1
                  mulhu        s1, s4, s4
                  c.srli       a0, 28
2022:             c.addw       a0, a5
                  mulhu        s2, tp, s10
                  lui          s6, 281843
                  beq          t4, a7, 2040f
2026:             bltu         t3, s11, 2027f
2027:             or           t0, a0, t6
                  c.lui        gp, 15
                  c.and        a1, a1
                  c.subw       a1, s0
2031:             subw         t5, t1, t1
                  remuw        gp, t0, zero
                  c.or         a3, s1
                  beq          s9, zero, 2044f
                  c.addi       s0, -1
                  mul          s4, tp, s0
                  c.addw       s0, s1
                  rem          t1, s2, s10
                  divuw        zero, a5, t0
2040:             c.addi4spn   a5, sp, 288
                  blt          a0, s10, 2044f
                  beq          a1, s8, 2059f
                  divu         gp, s7, t5
2044:             c.addi4spn   a5, sp, 816
                  c.srai       a1, 12
                  c.beqz       a5, 2055f
                  c.beqz       a4, 2067f
                  remu         t3, s8, s2
                  c.lui        t5, 30
                  sraiw        a3, s2, 7
                  c.xor        s0, a4
                  c.xor        s1, a5
                  c.addi16sp   sp, -16
                  bltu         gp, t3, 2066f
2055:             slli         t5, sp, 29
                  addw         a5, t4, zero
                  divw         s0, s3, s7
                  mulhsu       a5, zero, s0
2059:             lui          s6, 715428
                  srliw        s11, t0, 22
                  c.or         a3, s1
                  mul          a1, s10, s0
                  sllw         s3, a6, a7
                  sra          s1, a0, s2
                  xor          a5, s1, t6
2066:             and          t2, s5, a5
2067:             sltiu        t2, sp, 537
                  mulhu        s0, sp, s5
                  c.addi16sp   sp, -16
                  slti         t2, t6, -296
                  c.addi16sp   sp, 112
                  mul          s6, gp, s1
                  srl          t1, a5, ra
                  c.sub        s0, a3
                  blt          gp, a5, 2089f
                  xori         a4, t6, 752
                  c.mv         a0, a7
                  bltu         s3, sp, 2094f
                  slli         a6, s4, 34
                  c.beqz       a4, 2084f
                  ori          t1, s10, 1202
                  sra          a4, a4, s10
                  remw         s11, s3, t1
2084:             andi         s4, s6, 1862
                  ori          a7, s0, 644
                  sllw         zero, t5, gp
                  c.addi       t3, -1
                  sll          s1, tp, s0
2089:             addiw        t0, s1, 588
                  auipc        s0, 623002
                  srlw         t2, t0, a2
                  slt          a2, ra, s3
                  mulhsu       a1, ra, sp
2094:             srlw         s5, t0, s1
                  divw         sp, s5, a0
                  slliw        s2, s1, 14
                  remuw        a0, t1, t3
                  c.addiw      a1, 20
                  sllw         s5, a4, a1
                  mulhu        s5, s7, a0
                  c.addi       t6, 17
                  rem          s5, s1, s9
                  addiw        t0, t1, -1665
                  remw         gp, s2, t0
                  remuw        a1, s10, t4
                  c.addi4spn   a5, sp, 80
                  bgeu         s0, s2, 2113f
                  c.add        t6, s2
                  addiw        t6, t6, 199
                  c.sub        a3, s0
                  c.bnez       s1, 2128f
                  sraiw        sp, a4, 26
2113:             c.addi       t2, 22
                  c.xor        a5, a0
                  c.beqz       a1, 2134f
                  bne          zero, t0, 2127f
                  xor          a6, a0, a2
                  sll          gp, t5, a4
                  c.subw       a3, a0
                  slli         t6, s3, 11
                  mulhsu       zero, zero, s8
                  c.slli       s7, 3
                  sub          s6, a2, a3
                  andi         s4, s6, -391
                  slt          s5, tp, zero
                  c.srai       a3, 3
2127:             c.slli       a3, 30
2128:             slti         s10, s11, 496
                  slliw        s1, s10, 18
                  c.slli       s10, 3
                  addw         s11, s11, t6
                  bltu         s1, a6, 2135f
                  mulh         t5, ra, t2
2134:             c.lui        t3, 16
2135:             ori          s8, gp, 1792
                  bltu         ra, zero, 2152f
                  subw         t1, a4, s11
                  xori         s5, a0, 405
                  bgeu         a6, s8, 2144f
                  c.andi       s1, -1
                  divw         s10, s9, a7
                  c.xor        a0, a5
                  remu         t6, s9, s5
2144:             c.or         s1, a2
                  mul          s7, zero, s10
                  divw         zero, s8, a6
                  mulw         s8, sp, a4
                  mulw         a0, a2, ra
                  remuw        a1, a4, t5
                  lui          gp, 32676
                  c.lui        s5, 20
2152:             slliw        s5, a2, 12
                  c.mv         t5, s1
                  or           s5, ra, t5
                  c.subw       a5, a5
                  c.addiw      t2, 7
                  sltu         t0, s9, s4
                  c.andi       s1, 1
                  divw         ra, s11, t4
                  c.addi       s3, 15
                  addiw        t5, s1, -283
                  c.xor        a5, a5
                  c.slli       s6, 12
                  c.andi       a0, 21
                  c.li         s6, -1
                  srli         s11, s0, 28
                  c.addi4spn   s0, sp, 688
                  c.mv         t1, a2
                  divu         t6, s8, a0
                  mulw         ra, t4, t0
                  remu         s10, t3, s10
                  addi         t5, ra, -761
                  c.or         a0, a3
                  bge          s3, a4, 2177f
                  c.nop
                  auipc        s7, 863895
2177:             srlw         a7, a6, t3
                  sraw         s5, s4, s2
                  slli         s5, tp, 10
                  xori         a3, s0, -1311
                  divu         s1, s11, gp
                  mulh         a4, a6, a6
                  c.and        s1, a3
                  lui          s10, 102265
                  div          gp, zero, s5
                  c.add        a3, t4
                  mulh         s10, a7, t4
                  bltu         t4, a2, 2193f
                  auipc        zero, 627413
                  c.add        a7, s11
                  c.bnez       a0, 2200f
                  bge          s6, t4, 2199f
2193:             mulh         s7, a4, a4
                  xori         s5, a6, 505
                  c.slli       a1, 14
                  srl          s3, zero, s10
                  xor          s3, t2, s11
                  bgeu         s8, s2, 2218f
2199:             sll          s6, s7, s6
2200:             sltu         s0, tp, t4
                  slti         a7, s8, -487
                  sra          t0, s7, t4
                  c.srli       a0, 12
                  sra          a6, t5, tp
                  divu         s8, tp, s6
                  sltu         sp, tp, zero
                  divu         s8, s0, t5
                  sltu         a2, gp, s7
                  c.xor        a0, a3
                  sltu         s6, zero, gp
                  c.li         s10, -1
                  divw         ra, s10, a2
                  c.or         a1, a1
                  slt          s6, gp, t1
                  c.addw       a1, a4
                  divw         a2, a2, a6
                  srai         t2, s8, 31
2218:             bgeu         t0, t1, 2221f
                  xori         a0, s3, -1016
                  nop
2221:             srliw        s5, s10, 10
                  remw         t1, s11, a7
                  sltu         t5, t0, s1
                  xor          t6, sp, a1
                  xor          t2, s4, gp
                  mulhsu       a4, zero, s9
                  divuw        a2, ra, a2
                  sraiw        a2, a4, 16
                  addw         s10, s8, s6
                  sra          ra, a7, s6
                  sll          gp, a1, a0
                  blt          a3, t3, 2237f
                  mulhsu       t0, a2, s6
                  sltu         a5, a3, a5
                  c.addi       a3, 24
                  blt          s8, t0, 2239f
2237:             beq          sp, t6, 2257f
                  bgeu         gp, a0, 2257f
2239:             add          s0, t6, zero
                  mulh         s0, s3, a0
                  bltu         a5, s7, 2256f
                  add          s4, a7, a0
                  bne          t3, s11, 2260f
                  bltu         t1, t1, 2259f
                  sub          s11, t0, s8
                  and          a2, t4, t1
                  c.addi4spn   s0, sp, 976
                  blt          s2, a4, 2254f
                  c.or         a0, a1
                  xori         gp, t6, 751
                  divu         gp, s2, sp
                  nop
                  c.slli       t3, 19
2254:             c.li         a0, -1
                  mulh         t3, zero, t1
2256:             blt          s1, sp, 2272f
2257:             c.addiw      s8, 22
                  mulh         ra, a4, a3
2259:             c.subw       a0, s0
2260:             rem          s6, ra, s7
                  c.xor        a2, s0
                  c.add        a1, tp
                  addw         a6, ra, s5
                  mul          s6, a2, a7
                  srai         s11, s10, 29
                  bne          a7, s11, 2270f
                  divu         s3, t3, s8
                  mulhsu       s6, t6, s4
                  srl          s10, s2, s6
2270:             bge          t0, s2, 2272f
                  add          t6, gp, a7
2272:             c.srai       s0, 2
                  auipc        ra, 1016879
                  nop
                  slliw        t5, s0, 27
                  sraiw        a7, s9, 17
                  mul          s2, s0, a1
                  xori         ra, s6, -1857
                  remw         s1, s7, s9
                  sltiu        t1, a0, 1845
                  c.mv         s1, a0
                  div          s5, s9, a6
                  srl          s11, a1, s5
                  bge          a3, s8, 2287f
                  srai         t0, t6, 30
                  divuw        ra, a1, gp
2287:             c.xor        a4, a2
                  sltiu        a5, gp, 1771
                  c.addiw      a4, 13
                  bltu         s5, t3, 2304f
                  ori          s6, zero, -717
                  c.and        s1, a3
                  div          t5, s0, s8
                  c.addw       a5, a2
                  slt          s5, t2, a4
                  sra          s2, s9, t3
                  divw         a3, s9, s5
                  slti         sp, a5, 1088
                  sraiw        s2, s10, 9
                  c.srli       a0, 12
                  sraw         ra, s7, sp
                  c.subw       a0, a2
                  add          s10, sp, t1
2304:             c.subw       a3, a0
                  addw         a3, a1, t5
                  sltiu        a7, s10, 289
                  mulw         t3, s3, s2
                  srl          s2, ra, gp
                  sra          a3, a1, a5
                  srlw         s10, t6, s0
                  bne          t6, a7, 2323f
                  add          a5, s3, a1
                  srli         s10, s3, 29
                  c.slli       s2, 21
                  div          s3, a1, gp
                  mulhsu       sp, a4, s2
                  add          t5, a5, s9
                  addi         s3, ra, -226
                  sub          t5, zero, s2
                  srlw         a3, s6, ra
                  remu         t6, a0, t2
                  c.and        a3, a1
2323:             c.subw       s0, a0
                  c.srli       a4, 13
                  srlw         a5, s11, a3
                  bge          t4, t4, 2343f
                  bgeu         s9, t6, 2328f
2328:             sraw         a7, s8, t4
                  lui          ra, 622656
                  slti         s7, zero, 657
                  remu         s7, a2, s10
                  slli         ra, a5, 30
                  c.subw       a0, s1
                  nop
                  remw         zero, s0, tp
                  c.andi       s0, -1
                  mul          s0, a1, t5
                  c.addi16sp   sp, -16
                  xor          s10, s5, t5
                  c.nop
                  sub          gp, s3, t3
                  mulhu        s11, s11, t4
2343:             c.nop
                  or           t1, s1, s7
                  mulhsu       s11, zero, s0
                  divuw        a5, s3, s2
                  c.srai       a1, 13
                  c.or         a2, s0
                  c.add        t5, a1
                  divw         a4, a6, a5
                  c.bnez       a0, 2360f
                  divw         s3, a1, t3
                  mulw         s6, a7, t3
                  divw         t3, a6, s11
                  sraw         sp, t4, t3
                  c.subw       a5, a2
                  sltu         s7, sp, tp
                  c.and        a4, a5
                  c.srai       a2, 25
2360:             blt          t2, s0, 2370f
                  blt          t2, s5, 2378f
                  andi         a5, s2, 426
                  mulhu        s11, s7, s10
                  divw         s2, a3, sp
                  c.addi       t6, -1
                  c.beqz       a2, 2380f
                  slt          a6, a0, a1
                  auipc        t5, 327739
                  addw         a1, zero, t5
2370:             lui          s4, 981163
                  nop
                  sll          s2, a3, sp
                  bge          s0, a7, 2384f
                  div          a0, a0, s9
                  slli         t1, s2, 48
                  c.add        s3, s2
                  c.and        a0, a0
2378:             c.nop
                  c.andi       s1, -1
2380:             addi         a3, a3, -2007
                  slti         s10, t1, -683
                  slt          a6, tp, a2
                  c.addi16sp   sp, -16
2384:             srlw         s10, t1, s10
                  bltu         s6, a1, 2404f
                  auipc        a2, 815729
                  divu         a3, s6, a5
                  srli         s1, a7, 60
                  c.and        s1, a0
                  divuw        s7, s5, tp
                  xor          s6, a1, gp
                  subw         sp, t0, t1
                  c.li         t3, -1
                  c.li         a4, 23
                  srlw         s3, a1, t3
                  remw         s8, a5, s7
                  sub          s11, a4, a3
                  c.addiw      t1, -1
                  sltiu        a5, t6, -553
                  c.addi16sp   sp, -16
                  addw         a0, zero, s10
                  sltiu        s1, a0, -1034
                  addi         s1, a5, 1476
2404:             slti         s3, t4, 321
                  subw         s10, a2, s7
                  auipc        s0, 618372
                  auipc        s11, 955048
                  bne          s1, s7, 2417f
                  sraiw        s6, t3, 12
                  and          t6, s4, t0
                  c.srli       a4, 26
                  mul          t5, s5, s0
                  c.xor        a0, a5
                  c.li         s2, -1
                  c.addi4spn   s0, sp, 224
                  sraw         t6, sp, a5
2417:             remw         t0, a3, a5
                  c.and        a0, a2
                  c.addi4spn   s0, sp, 560
                  c.srai       s0, 2
                  srli         ra, a6, 37
                  addiw        a1, t0, -275
                  divw         ra, s4, sp
                  c.xor        a2, a3
                  bge          t3, ra, 2437f
                  sra          a5, a0, t4
                  xor          t6, a0, a1
                  divu         s2, s0, s10
                  srli         a7, t5, 26
                  c.mv         gp, s6
                  c.beqz       a1, 2434f
                  bge          a3, s6, 2449f
                  addiw        a1, sp, 894
2434:             srliw        s0, ra, 28
                  bgeu         s4, zero, 2452f
                  sltiu        s4, gp, -192
2437:             c.li         t1, -1
                  srliw        ra, s5, 14
                  c.xor        a0, a0
                  sraiw        t6, s9, 20
                  addiw        zero, s1, 676
                  c.mv         a0, s7
                  c.bnez       a5, 2449f
                  c.and        a5, a3
                  c.addi16sp   sp, -16
                  remw         a0, a2, s9
                  c.mv         a4, t3
                  slliw        s0, ra, 7
2449:             xor          t2, s3, t3
                  div          ra, gp, s4
                  sltiu        s6, a6, 1384
2452:             remw         s5, s1, s9
                  srai         a7, a3, 36
                  bne          t1, t3, 2458f
                  divw         s0, s7, t6
                  mulw         a6, gp, s5
                  bne          s6, s6, 2477f
2458:             mulw         t6, zero, a0
                  c.sub        a0, a5
                  divu         gp, sp, s11
                  or           s7, s2, t0
                  mulhsu       t3, s4, s7
                  add          s11, a0, s5
                  mulhsu       s6, s10, s11
                  c.addi16sp   sp, 464
                  divw         s6, s9, s8
                  sll          s6, a1, s6
                  rem          s0, a3, s2
sub_3_33:         jal          t1, 4f
0:                c.j          3f
1:                jal          ra, 0b
2:                c.j          6f
3:                c.j          20f
4:                jal          gp, 12f
5:                c.j          19f
6:                c.j          8f
7:                jal          s1, 10f
8:                c.j          11f
9:                jal          s1, 1b
10:               c.j          5b
11:               jal          ra, 17f
12:               c.j          2b
13:               c.j          15f
14:               jal          a2, 9b
15:               jal          t1, 14b
16:               jal          ra, 7b
17:               c.j          18f
18:               c.j          16b
19:               jal          t1, 13b
20:               nop
                  remw         s8, s6, t3
                  remw         a4, a5, ra
                  c.srli       a4, 15
                  c.xor        s0, a4
                  c.addi16sp   sp, -16
                  ori          t2, zero, -1609
                  andi         t1, t2, -335
                  c.beqz       a1, 2481f
2477:             srlw         zero, zero, t4
                  lui          a0, 19398
                  sll          a0, gp, t0
                  divu         s1, a1, s11
2481:             c.lui        a2, 13
                  sub          a5, t1, s7
                  blt          gp, s7, 2498f
                  c.nop
                  rem          ra, gp, tp
                  c.addw       a3, a0
                  add          a0, a3, s0
                  divuw        s3, a5, t2
                  div          sp, s3, s1
                  xor          t6, t6, s7
                  srliw        s5, gp, 8
                  c.or         s0, a3
                  c.xor        a1, a2
                  bgeu         s7, s11, 2508f
                  mulw         t1, a7, sp
                  c.srai       s1, 8
                  c.li         t1, 0
2498:             beq          a2, t4, 2501f
                  xor          gp, a3, a1
                  srlw         a7, s1, t5
2501:             c.addw       a2, s0
                  andi         s8, t4, 42
                  srai         s8, t0, 8
                  addw         s11, s10, tp
                  addiw        s4, a1, -150
                  mulw         t3, a3, s5
                  addiw        t1, s10, 1600
2508:             c.or         a3, a3
                  mulhsu       a5, s0, t3
                  slt          s7, s3, t2
                  mulh         zero, a2, s6
                  c.andi       a4, 15
                  xor          s2, s2, s4
                  c.addi4spn   a0, sp, 544
                  c.addw       a5, s0
                  add          a6, s2, t0
                  c.mv         t2, t6
                  mul          a0, s0, gp
                  c.mv         t6, a5
                  divu         t0, s9, s3
                  sltu         sp, t0, t1
                  andi         a5, gp, 766
                  and          ra, t0, s10
                  bltu         a2, t2, 2525f
2525:             blt          t3, s3, 2545f
                  mulhsu       t3, t5, sp
                  divuw        ra, t5, a0
                  blt          t1, s10, 2533f
                  c.sub        a4, a3
                  c.subw       a2, a3
                  slt          s0, ra, tp
                  and          s1, s10, s7
2533:             subw         sp, t1, a5
                  and          a6, zero, s2
                  c.and        a1, a1
                  add          s11, t1, s8
                  srliw        a7, t1, 27
                  blt          s4, sp, 2557f
                  c.xor        a3, a1
                  c.srai       s1, 3
                  subw         s1, s1, a4
                  addiw        a6, s0, 1317
                  c.subw       s1, s0
                  sltiu        s0, t1, 543
2545:             c.or         a4, a4
                  c.lui        t6, 15
                  sltu         sp, s1, t5
                  sltiu        s11, sp, -169
                  c.sub        a0, a3
                  xori         ra, t1, -1754
                  blt          a0, tp, 2565f
                  c.sub        s1, a0
                  mulhu        t3, s5, s0
                  divu         t1, a2, s2
                  bge          s4, t3, 2574f
                  mulh         t3, a4, a4
2557:             c.addiw      s6, -1
                  srl          zero, ra, a2
                  addw         ra, s5, s5
                  bgeu         t2, t3, 2576f
                  c.addi16sp   sp, 208
                  andi         a2, s9, -137
                  sltiu        t0, t3, 1207
                  c.slli       t1, 26
2565:             c.or         a0, s1
                  addw         t0, s3, s5
                  sltu         t5, a7, s5
                  c.add        t5, s6
                  c.srai       a1, 12
                  remuw        s10, zero, t2
                  divu         a4, a7, a6
                  bne          s0, t1, 2583f
                  or           s4, a0, s10
2574:             srliw        a1, t4, 26
                  srliw        a6, a1, 6
2576:             rem          s11, s4, t1
                  sltiu        t6, zero, 1942
                  divw         a7, s9, t5
                  c.srai       a3, 25
                  srliw        t3, t6, 17
                  blt          t4, a0, 2597f
                  c.subw       a1, s1
2583:             c.addiw      ra, -1
                  sllw         gp, s1, a5
                  remuw        a4, t2, tp
                  c.sub        a0, a3
                  c.addi4spn   a4, sp, 800
                  remu         s8, s4, t3
                  c.mv         s3, s0
                  add          a4, a7, t2
                  remu         gp, s9, t6
                  c.andi       a1, 5
                  andi         s11, s0, -819
                  sltu         sp, t0, s1
                  srl          a3, s7, zero
                  mul          s3, s3, a0
2597:             remu         s0, sp, s3
                  c.srli       a5, 4
                  c.srai       a0, 4
                  mulhu        s0, s9, s5
                  andi         a3, gp, -1242
                  c.add        s8, s10
                  c.slli       t2, 24
                  sra          zero, gp, t5
                  c.subw       a5, a4
                  bltu         gp, s10, 2613f
                  c.xor        a2, s1
                  slliw        t0, zero, 13
                  blt          sp, a1, 2618f
                  c.lui        s4, 21
                  srli         a7, sp, 48
                  andi         s4, s1, 1474
sub_3_63:         jal          t1, 23f
0:                c.j          4f
1:                c.j          22f
2:                c.j          7f
3:                c.j          11f
4:                c.j          3b
5:                jal          ra, 19f
6:                c.j          5b
7:                jal          t0, 20f
8:                c.j          12f
9:                c.j          21f
10:               c.j          17f
11:               c.j          6b
12:               c.j          24f
13:               jal          ra, 16f
14:               c.j          1b
15:               c.j          9b
16:               jal          sp, 10b
17:               c.j          8b
18:               c.j          15b
19:               jal          ra, 18b
20:               jal          s5, 14b
21:               jal          ra, 2b
22:               c.j          13b
23:               c.j          0b
24:               slti         a1, a2, 1682
2613:             sub          t5, a5, t5
                  divu         gp, a6, s1
                  addiw        s1, sp, 304
                  sra          s4, s9, t6
                  auipc        s1, 362686
2618:             c.subw       a5, s0
                  subw         a4, a3, s3
                  mulw         gp, a3, a1
                  c.sub        s1, a2
                  slliw        a1, s3, 20
                  c.add        a5, a5
                  beq          a0, s3, 2627f
                  srliw        s8, a2, 9
                  addw         t0, a1, sp
2627:             c.srai       a0, 4
                  and          s4, s7, a2
                  bltu         t3, t1, 2644f
                  srl          gp, s0, s1
                  sltu         s3, zero, s4
                  slliw        s5, s3, 5
                  sltiu        sp, a6, 1655
                  sltu         t2, s9, sp
                  c.and        a2, a1
                  c.beqz       a1, 2639f
                  c.andi       a4, 2
                  c.beqz       a2, 2640f
2639:             remw         a1, s9, s2
2640:             sltiu        t1, s9, 777
                  slti         s0, s8, 983
                  remuw        a0, a6, s7
                  mulhu        sp, t3, s3
2644:             add          t5, a1, t6
                  c.subw       a5, a0
                  sltiu        a1, sp, 1735
                  sub          a3, s10, s1
                  c.addi4spn   a2, sp, 368
                  slliw        s0, t1, 11
                  c.nop
                  sllw         sp, s8, sp
                  c.subw       a3, a5
                  srl          a6, a0, sp
                  or           s8, t6, ra
                  srli         t2, sp, 7
                  sltiu        s8, s1, -1868
                  divuw        s2, s1, t5
                  srai         a1, t3, 53
                  c.and        a5, a1
                  sraw         t2, s0, zero
                  bgeu         s0, t4, 2666f
                  blt          s11, s9, 2679f
                  addiw        s7, a6, 1576
                  mulh         a2, s11, s1
                  divuw        a1, s3, s5
2666:             c.add        t1, s10
                  sraw         s11, sp, s11
                  c.addi4spn   s0, sp, 128
                  nop
                  rem          a6, t6, gp
                  srlw         t0, t1, t0
                  sltiu        s7, t3, 107
                  c.addi4spn   s0, sp, 400
                  divu         a5, a2, s7
                  lui          a7, 129121
                  c.sub        a3, a3
                  c.andi       a4, -1
                  andi         t0, a3, -1013
2679:             c.addi       a3, 13
                  rem          t2, a4, a2
                  div          t5, t2, s2
                  c.or         a0, a5
                  div          s0, s11, s0
                  bge          s8, a5, 2694f
                  sub          a5, t1, t3
                  andi         s5, a6, -399
                  andi         s1, s3, -1312
                  addi         t5, ra, -1851
                  srai         ra, zero, 19
                  srl          t0, a0, t1
                  and          ra, ra, a3
                  remw         s10, s10, s5
                  remw         s1, a5, a4
2694:             bgeu         t6, a6, 2713f
                  c.mv         s0, s0
                  c.srai       a1, 24
                  c.nop
                  mulhu        t0, t4, s2
                  c.addi16sp   sp, -16
                  c.li         sp, -1
                  srli         a0, sp, 10
                  c.or         a1, a1
                  bge          s9, s5, 2718f
                  srl          t6, s0, a6
                  slt          a1, sp, s5
                  c.and        a5, s0
                  andi         s7, zero, 129
                  sll          s7, a2, gp
                  sll          s3, s5, tp
                  divu         s3, s9, s6
                  sll          a6, s5, t3
                  div          a6, a1, ra
2713:             sub          sp, s0, s2
                  bltu         s1, tp, 2717f
                  mulhu        t0, s10, a7
                  and          t2, t3, s11
2717:             remuw        a5, a2, t3
2718:             c.and        a5, s0
                  c.and        s0, a3
                  c.addi4spn   s1, sp, 960
                  mulhsu       s4, s9, s8
                  div          a3, s10, sp
                  c.li         ra, -1
                  c.addw       a0, s0
                  add          s6, a5, a5
                  slti         a5, gp, 144
                  sll          a6, gp, a0
                  c.addi16sp   sp, 432
                  srl          s3, s10, a7
                  remu         s11, s6, t6
                  sraiw        t0, a2, 10
                  divu         a6, a6, s6
                  slli         s8, a3, 6
                  c.addiw      a4, -1
                  addiw        t0, t3, 1321
                  c.andi       a5, 21
                  slli         s11, s2, 38
                  c.addw       a1, s0
                  lui          a5, 344859
                  c.srli       a5, 14
                  c.addiw      gp, 21
                  xor          zero, t3, tp
                  xor          s11, a3, a6
                  c.subw       a1, a0
                  sraiw        a1, a1, 13
                  c.xor        s0, a1
                  ori          a3, gp, 1639
                  mulw         s0, gp, a2
                  subw         s2, t5, s0
                  c.addw       s1, a0
                  mulw         s8, a2, a4
                  auipc        s3, 149700
                  nop
                  or           s2, t4, s3
                  auipc        t3, 416729
                  xor          a7, a0, sp
                  sltu         t6, s2, t4
                  c.nop
                  andi         s1, a5, 2017
                  addi         s11, s10, 1786
                  divu         s3, s7, s4
                  and          a3, s1, s9
                  c.or         a2, a0
                  addw         s6, s1, a7
                  c.bnez       a5, 2776f
                  c.srli       s0, 22
                  c.add        a5, a3
                  c.sub        s1, a2
                  sllw         s4, t6, gp
                  slliw        a7, a5, 14
                  or           t3, t6, gp
                  subw         s2, s4, s9
                  sub          a1, a5, tp
                  andi         s6, ra, -1390
                  c.beqz       s0, 2779f
2776:             remu         t2, a5, t1
                  c.srai       a2, 23
                  sra          a5, a6, sp
2779:             addi         ra, s11, -201
                  remu         a4, a2, gp
                  sllw         s8, t6, s10
                  add          a5, sp, gp
                  ori          t6, t5, 1227
                  beq          a1, a7, 2791f
                  c.lui        s6, 11
                  c.sub        a1, a0
                  mulhu        s8, s7, a6
                  bltu         s2, s1, 2789f
2789:             srai         t5, s0, 61
                  slli         s11, s3, 20
2791:             bge          t4, a5, 2806f
                  andi         gp, tp, -1799
                  mulhsu       a0, s7, s5
                  mulw         s1, a7, s10
                  sltu         t1, t2, s5
                  and          gp, s0, gp
                  bne          a4, s1, 2814f
                  slt          t2, t2, s10
                  sraiw        s7, t3, 21
                  or           s1, t5, a5
                  sraiw        a0, s0, 4
                  sraiw        s5, t4, 8
                  c.sub        a5, a1
                  slt          ra, a4, s5
                  sra          t5, a6, ra
2806:             slliw        t1, tp, 10
                  nop
                  sraiw        s2, a6, 8
                  beq          t1, s1, 2819f
                  slti         t3, a7, -763
                  remu         zero, s7, s10
                  c.srai       a5, 28
                  sraw         s8, a6, a4
2814:             addi         a7, s10, -1188
                  c.nop
                  mulh         sp, a6, sp
                  addw         a3, s3, t6
                  addiw        t2, s2, 778
2819:             c.subw       a1, a1
                  sll          sp, s2, a2
                  c.andi       a4, -1
                  bne          tp, s4, 2838f
                  add          a3, a6, s8
                  c.addiw      s2, 23
                  c.srai       a2, 1
                  bgeu         s6, s10, 2829f
                  srlw         t1, a6, a5
                  slli         s0, s5, 12
2829:             c.nop
                  c.addiw      ra, 21
                  sub          s7, t6, a3
                  bltu         t6, s0, 2852f
                  xori         sp, ra, -376
                  srli         s10, gp, 58
                  blt          s8, a3, 2844f
                  rem          s4, s10, t2
                  mulh         a2, a4, a7
2838:             nop
                  c.nop
                  c.slli       t2, 26
                  blt          a6, s6, 2855f
                  c.lui        s5, 10
                  c.lui        t3, 13
2844:             c.bnez       a0, 2847f
                  xori         s3, s5, 839
                  c.andi       s1, 13
2847:             c.addw       a0, s0
                  divuw        s11, s6, s4
                  lui          t2, 282054
                  c.srai       a1, 3
                  mulh         sp, t4, t4
2852:             c.addi       a5, -1
                  c.lui        s3, 3
                  addiw        s4, t6, -2009
2855:             mul          a0, a1, s9
                  bge          tp, a0, 2861f
                  addw         s10, a2, t5
                  srliw        s4, a1, 9
                  srai         s3, s5, 9
                  beq          a3, ra, 2863f
2861:             c.mv         s8, s2
                  mulhu        a3, s7, ra
2863:             c.lui        a4, 4
                  c.or         a0, a4
                  c.addi4spn   s1, sp, 688
                  c.nop
                  c.addi4spn   a4, sp, 272
                  c.sub        s0, a4
                  sra          sp, a3, t2
                  c.lui        t3, 5
                  c.addi4spn   a4, sp, 320
                  c.addi16sp   sp, 48
                  c.subw       a3, a0
                  slt          a5, s4, a3
                  rem          t3, a3, a5
                  c.srli       s1, 24
                  c.subw       a3, s0
                  auipc        sp, 94967
                  divw         s10, a6, t4
                  addw         a2, t3, t0
                  xor          a4, s3, t3
                  blt          a0, s1, 2891f
                  remu         s8, s11, t0
                  xori         s4, tp, 2014
                  c.lui        s4, 1
                  srl          a0, gp, tp
                  c.addi4spn   a0, sp, 128
                  srl          t1, gp, a0
                  bne          s11, s10, 2895f
                  c.addw       s0, s1
2891:             ori          s8, s1, 684
                  c.subw       a4, a2
                  blt          s0, s6, 2905f
                  divw         a5, s5, a2
2895:             beq          zero, s9, 2897f
                  xor          a6, a6, sp
2897:             xor          a2, t3, t1
                  c.xor        a4, a0
                  bgeu         a5, s11, 2916f
                  nop
                  lui          a2, 363571
                  sllw         t6, s7, s5
                  bge          sp, a6, 2917f
                  ori          a3, a7, -1904
2905:             xori         s11, s7, -505
                  or           s8, a0, sp
                  beq          s4, a7, 2912f
                  and          s11, tp, s4
                  c.bnez       a3, 2925f
                  lui          t6, 1017734
                  or           t2, s0, t6
2912:             c.or         a1, s0
                  c.mv         a7, s1
                  c.addi4spn   a0, sp, 240
                  c.addiw      a7, 26
2916:             remw         s7, tp, tp
2917:             slli         t2, s11, 37
                  xori         a7, t6, -1390
                  c.sub        s0, a1
                  c.srli       s1, 20
                  and          gp, s3, s2
                  sub          a0, t5, s1
                  and          s2, gp, a6
                  c.addiw      a2, 4
2925:             remw         s0, t3, s11
                  lui          a7, 629509
                  srlw         ra, s6, t1
                  div          a1, t3, a4
                  ori          t3, s8, -1405
                  c.addi       t1, 20
                  c.slli       gp, 16
                  c.beqz       a2, 2951f
                  srlw         t0, a7, t5
                  c.addi16sp   sp, -16
                  c.xor        a1, a4
                  c.mv         a6, gp
                  lui          s4, 922630
                  bltu         s1, a0, 2958f
                  c.or         a3, a1
                  beq          t5, zero, 2945f
                  mul          t3, s0, ra
                  c.mv         a2, a1
                  sraiw        s11, a4, 13
                  divw         s11, s8, t5
2945:             divuw        t0, s2, gp
                  div          gp, t2, s5
                  c.bnez       a2, 2964f
                  auipc        t6, 679654
                  c.beqz       a0, 2958f
                  addw         s6, t6, s1
2951:             mulh         s2, sp, t2
                  sra          t1, sp, a1
                  slliw        t5, s9, 1
                  addw         a4, a1, a4
                  addiw        s4, ra, -1658
                  slt          s11, a1, t4
                  srl          s6, tp, a0
2958:             slliw        t3, a1, 27
                  remw         s0, zero, a0
                  srlw         a6, s11, s0
                  mulhu        s3, t0, gp
                  srli         sp, a3, 58
                  c.andi       s0, -1
2964:             c.li         sp, -1
                  mulhsu       s2, t2, s0
                  nop
                  sra          t6, a3, s11
                  or           s4, a1, t6
                  c.or         a0, a1
                  c.mv         s2, s10
                  add          s11, t6, a1
                  mulw         a6, a7, gp
                  xor          s10, a0, s10
                  subw         s11, a3, s9
                  c.li         t6, 28
                  addw         ra, zero, t3
                  beq          t4, t4, 2982f
                  div          s0, t1, s5
                  srlw         a5, s10, t6
                  blt          t4, a6, 2996f
                  c.addw       a0, a2
2982:             mulh         a4, sp, a1
                  divw         a1, t2, s10
                  sub          t0, s9, a5
                  srli         s10, a4, 51
                  c.bnez       s0, 2991f
                  srai         t0, ra, 57
                  srl          s6, a5, s0
                  slti         s4, s1, 604
                  nop
2991:             mulw         s1, a5, s2
                  c.lui        s0, 6
                  slliw        s11, a7, 17
                  sra          s6, s1, t0
                  c.or         a2, a1
2996:             slt          s7, s1, s8
                  c.xor        a3, a2
                  add          a7, a6, s1
                  c.andi       a1, 30
                  c.bnez       a4, 3019f
                  lui          t6, 461128
                  bltu         t3, a3, 3008f
                  sltu         t1, sp, a2
                  addw         a6, a4, t3
                  sraiw        t2, t1, 10
                  subw         s0, s5, ra
                  div          s3, s1, t5
3008:             c.srli       a4, 4
                  c.addw       s1, a5
                  beq          a5, a2, 3011f
3011:             c.andi       a4, 4
                  and          a3, t0, s6
                  or           a7, s2, t2
                  remw         a4, s10, t0
                  remu         s8, zero, s3
                  remw         s10, zero, s1
                  lui          s3, 467351
                  srl          s7, t4, a1
3019:             c.srai       s0, 2
                  srliw        a7, t2, 15
                  c.addi4spn   a5, sp, 992
                  rem          zero, t3, sp
                  c.slli       a7, 12
                  c.addiw      ra, 4
                  blt          t0, t3, 3032f
                  c.add        sp, s10
                  c.subw       a3, a4
                  remuw        t1, a1, a3
                  add          t1, s5, s9
                  mul          t2, zero, s10
                  c.or         s0, a0
3032:             sll          t0, ra, a1
                  c.and        a1, s1
                  c.addiw      t3, -1
                  div          a3, t0, s8
                  c.srli       a4, 1
                  c.andi       a5, 14
                  sraiw        a3, s1, 24
                  mulhsu       t0, s9, s10
                  c.nop
                  mulh         sp, s10, a2
                  c.srai       a0, 17
                  andi         a4, s11, -722
                  bltu         t5, s11, 3061f
                  c.nop
                  c.and        s1, a4
                  c.lui        ra, 26
                  auipc        s3, 360390
                  srliw        a6, zero, 4
                  sllw         s0, a0, s5
                  subw         s0, a1, t1
                  c.addw       a1, s0
                  slli         a5, s4, 39
                  subw         s7, a7, s11
                  c.nop
                  c.li         s2, -1
                  srliw        s7, t6, 1
                  c.andi       a1, -1
                  slt          a0, s10, zero
                  or           s8, a6, tp
3061:             bge          t6, a0, 3077f
                  rem          t1, sp, s8
                  ori          s2, a7, -308
                  c.srai       a0, 5
                  and          a7, s0, a5
                  remuw        a2, a6, a4
                  sllw         s7, s5, a6
                  nop
                  xori         a2, tp, 952
                  mulhu        t1, zero, s9
                  srlw         t6, t5, s7
                  addi         a3, gp, -1825
                  mulh         s3, s5, a6
                  c.lui        s11, 2
                  c.addw       a1, a4
                  divw         ra, t0, s5
3077:             ori          a6, s8, -597
                  sraw         t2, s0, a3
                  mul          s7, a2, s2
                  srai         s0, a1, 13
                  div          sp, s4, t3
                  c.addw       a4, a2
                  rem          s0, a0, t2
                  bgeu         s5, t1, 3094f
                  remu         t0, s2, s8
                  sraw         s6, s5, gp
                  c.srli       s0, 17
                  bltu         s1, t3, 3091f
                  bne          t3, t4, 3093f
                  mulhsu       t0, t4, a6
3091:             remu         s0, t3, a5
                  xori         a3, s6, -1936
3093:             c.beqz       a3, 3108f
3094:             c.addiw      gp, -1
                  srai         s7, s3, 32
                  sub          s6, t3, zero
                  auipc        t5, 1006299
                  srli         gp, zero, 12
                  c.srli       a0, 31
                  bgeu         zero, a4, 3103f
                  sll          s3, s11, a4
                  c.addw       a3, s0
3103:             c.addiw      t3, 26
                  mulhu        s6, a5, s10
                  c.addi       s2, -1
                  blt          s0, a1, 3123f
                  mulhsu       t2, a1, s10
3108:             or           a1, ra, a0
                  bgeu         s2, ra, 3121f
                  slt          t0, s5, s1
                  remuw        a4, t5, s5
                  add          s8, a0, a2
                  slliw        s10, t5, 4
                  mulhu        t5, gp, a3
                  mulh         a2, a2, s4
                  beq          s4, s2, 3121f
                  sltu         s2, s8, s3
                  sraw         s5, a2, a1
                  ori          gp, a3, -503
                  srlw         s8, s9, a0
3121:             bltu         t6, a2, 3132f
                  mulhu        a5, t1, a0
3123:             remw         s8, t0, s3
                  sllw         s2, t4, s5
                  addiw        sp, ra, 981
                  bne          a1, sp, 3129f
                  c.mv         s1, t6
                  and          t0, t2, a7
3129:             divuw        a0, a5, s6
                  xor          s0, s5, t5
                  c.srai       a4, 5
3132:             c.srai       a2, 20
                  sub          s8, s3, tp
                  srai         a2, s6, 14
                  c.addw       a5, a0
                  srlw         s7, s7, s11
                  rem          ra, s8, t0
                  remu         t6, s6, s3
                  c.srai       a0, 12
                  c.beqz       s0, 3154f
                  bge          sp, t3, 3160f
                  remw         s5, s6, t4
                  nop
                  ori          s4, a1, 245
                  bge          tp, s11, 3147f
                  sllw         s5, t1, t6
3147:             xor          s11, s0, s8
                  divu         ra, gp, t6
                  c.srli       a0, 7
                  bne          s8, a3, 3153f
                  or           a6, a5, s6
                  c.xor        a5, a2
3153:             c.bnez       s1, 3173f
3154:             sub          t5, s7, sp
                  addw         t1, zero, sp
                  bgeu         s7, sp, 3165f
                  sub          t6, s4, a4
                  c.and        a4, a3
                  c.or         a3, s1
3160:             div          gp, a2, a6
                  mulw         t1, s3, sp
                  c.or         a1, s0
                  addiw        s1, t3, 271
                  c.lui        s1, 14
3165:             c.addi4spn   a2, sp, 160
                  c.xor        a2, a4
                  c.addi       s8, -1
                  srai         gp, s6, 41
                  c.xor        a4, s0
                  c.addiw      s0, 16
                  c.subw       a3, a2
                  sll          t0, a1, t5
3173:             c.nop
                  c.mv         s7, sp
                  sra          gp, a6, ra
                  rem          sp, t6, s0
                  remw         t0, s6, zero
                  remuw        gp, zero, a7
                  srliw        ra, s6, 7
                  c.li         ra, 1
                  xor          t1, s1, zero
                  c.addi16sp   sp, -16
                  c.mv         a1, ra
                  addw         s11, a3, t2
                  mulh         s10, s1, a6
                  bge          ra, s6, 3200f
                  c.or         a3, a0
                  c.srai       a0, 18
                  sltu         s7, t6, a5
                  c.xor        a0, a5
                  srli         sp, t4, 39
                  bgeu         a3, s6, 3207f
                  slti         s8, s10, -1884
                  c.andi       s0, 12
                  srai         t1, s8, 8
                  bne          sp, tp, 3213f
                  srlw         a0, t1, a1
                  srli         ra, t4, 16
                  bge          s10, t0, 3219f
3200:             addiw        s8, s11, 216
                  add          s5, t6, ra
                  div          s4, sp, s8
                  sllw         s5, a6, s2
                  remu         t3, s4, s6
                  c.slli       t3, 24
                  remw         s4, t1, s6
3207:             c.and        a1, s1
                  bne          s7, a1, 3225f
                  mul          s3, s0, tp
                  c.srli       a2, 6
                  c.addi16sp   sp, 80
                  srliw        a4, a7, 4
3213:             addi         s10, s4, 1538
                  sltu         s0, s3, a1
                  c.addi       a6, -1
                  sraiw        s8, sp, 18
                  srlw         ra, tp, a6
                  xor          s10, s3, t5
3219:             sub          a7, s0, a2
                  beq          a4, tp, 3240f
                  or           a2, a4, s8
                  xori         gp, a5, -1747
                  addiw        a1, a6, 187
                  c.addiw      s5, -1
3225:             c.slli       s6, 17
                  c.or         a5, a4
                  slti         a5, s2, 259
                  c.addi4spn   a4, sp, 16
                  and          s11, s7, t1
                  c.nop
                  srli         a5, sp, 58
                  sll          t1, a7, a4
                  sltu         s2, a2, s2
                  c.nop
                  srliw        sp, a4, 7
                  c.addi       s2, -1
                  sub          a1, s1, a5
                  remuw        t0, a6, s2
                  c.srai       a2, 24
3240:             mulh         s2, s0, s9
                  c.srai       a3, 28
                  mulh         s4, s6, s0
                  sraw         t0, a6, s1
                  srli         s11, gp, 20
                  mulhu        s0, a3, t5
                  add          a4, ra, a3
                  or           a4, a5, a2
sub_3_60:         jal          t1, 18f
0:                jal          ra, 22f
1:                jal          t1, 23f
2:                c.j          21f
3:                jal          sp, 10f
4:                c.j          0b
5:                jal          ra, 1b
6:                jal          ra, 26f
7:                jal          ra, 27f
8:                c.j          17f
9:                c.j          11f
10:               jal          t1, 15f
11:               c.j          5b
12:               jal          ra, 25f
13:               c.j          6b
14:               jal          t1, 16f
15:               c.j          9b
16:               c.j          24f
17:               jal          ra, 7b
18:               c.j          2b
19:               jal          ra, 8b
20:               c.j          14b
21:               c.j          13b
22:               jal          ra, 3b
23:               jal          t1, 20b
24:               c.j          19b
25:               c.j          4b
26:               c.j          12b
27:               sllw         a4, s8, s10
                  c.lui        gp, 6
                  remu         a4, tp, s0
                  c.srai       a2, 25
                  c.xor        s1, a4
                  div          t3, s10, s4
                  slli         s4, s3, 36
                  c.addi4spn   a1, sp, 16
                  slt          s11, tp, s2
                  c.srli       a3, 3
                  c.xor        s1, a5
                  addiw        s0, a3, -74
                  sraiw        t3, s7, 25
                  c.bnez       s1, 3265f
                  mulw         s5, t1, t4
                  mulhu        t1, s7, s3
                  mulh         t6, s11, t1
                  mulhu        t2, t0, s0
3265:             c.addiw      a5, 19
                  c.li         ra, 23
                  slt          s5, a0, s7
                  mulhu        sp, s7, t3
                  c.andi       s0, 9
                  addi         s3, t5, -2029
                  beq          t5, a1, 3286f
                  xori         t5, s6, 1503
                  sra          a3, tp, a6
                  sra          t0, s8, t6
                  or           gp, s5, s5
                  beq          a5, a1, 3286f
                  sll          t3, s3, a5
                  mul          a4, gp, t5
                  srli         s11, s11, 51
                  c.addi4spn   s0, sp, 560
                  srliw        s2, a1, 15
                  srli         a0, s10, 24
                  mulh         t6, a0, a0
                  srl          s11, t3, a5
                  sltiu        a6, gp, 1707
3286:             srliw        a7, t2, 16
                  c.mv         a6, gp
                  rem          s0, a4, ra
                  divu         s1, a6, s1
                  div          s7, t6, sp
                  c.sub        a2, a5
                  c.lui        s8, 17
                  mulhu        a6, a6, t6
                  c.mv         s8, s3
                  c.addw       a5, a4
                  xor          s3, a2, t0
                  sltu         a5, a1, s4
                  bgeu         s0, ra, 3310f
                  or           a5, a1, s9
                  addw         a2, a4, s6
                  subw         a2, t2, ra
                  remw         ra, t0, a1
                  remw         t6, s5, s0
                  c.mv         sp, a6
                  slti         a7, zero, -1197
                  c.mv         a2, s4
                  c.lui        a1, 14
                  divuw        a3, s9, a4
                  beq          sp, t5, 3311f
3310:             c.li         s0, 4
3311:             addiw        s1, sp, 1420
                  sltiu        t6, a2, 979
                  bltu         t4, s3, 3316f
                  remw         s0, s11, t3
                  rem          zero, t5, s6
3316:             slli         s3, a3, 51
                  c.li         t5, -1
                  c.srli       s1, 19
                  srliw        t0, t0, 6
                  c.srli       a5, 11
                  c.mv         a1, s9
                  c.srli       a0, 23
                  c.or         s0, a3
                  beq          gp, ra, 3335f
                  srai         sp, t2, 12
                  sltiu        a7, t3, 279
                  c.addiw      s3, -1
                  mulh         a6, a2, s8
                  c.mv         a0, t0
                  andi         t0, t2, -2028
                  sltu         s5, a2, ra
                  c.addiw      s5, -1
                  nop
                  slt          a3, ra, a5
3335:             c.sub        s1, a1
                  slliw        a2, a2, 6
                  sraiw        gp, s3, 20
                  srl          a0, s10, a3
                  lui          a1, 686412
                  sub          t3, s0, s3
                  blt          s9, s11, 3344f
                  sra          sp, a5, s9
                  srl          a4, t5, s6
3344:             c.or         a2, s0
                  mul          t5, t1, s8
                  srlw         t3, a4, sp
                  remw         t5, t5, a1
                  sub          a6, s10, a3
                  remu         a1, s0, tp
                  srl          a4, ra, s9
                  sllw         s4, a1, t1
                  c.and        a4, a1
                  addw         s4, s2, s5
                  addi         a3, a0, 1214
                  c.xor        s1, a1
                  sltu         s1, t2, s9
                  c.addi       t0, 1
                  mulh         a0, t4, s8
                  andi         a5, a6, -896
                  addi         s3, a5, 1064
                  auipc        a2, 499654
                  sltiu        s3, a5, -1431
                  addiw        s2, t1, 732
                  bltu         t2, a3, 3378f
                  divuw        sp, s8, a6
                  or           s2, s2, sp
                  c.nop
                  and          s0, a7, s8
                  bne          s9, s1, 3388f
                  c.srai       s1, 28
                  bge          sp, a3, 3376f
                  c.sub        s1, a1
                  srai         s3, tp, 52
                  divu         t6, t1, a7
                  ori          s0, tp, -1259
3376:             sltiu        zero, a0, 527
                  remw         a6, s8, s0
3378:             xor          s3, t6, a6
                  remuw        a3, zero, s8
                  addiw        s11, a0, 1545
                  c.addiw      a0, 5
                  c.subw       s0, a0
                  c.andi       a3, -1
                  bge          a6, s11, 3387f
                  mulw         a7, tp, s11
                  remw         s3, a4, sp
3387:             and          t0, s10, a6
3388:             srl          s8, a7, a2
                  sub          s6, s8, s8
                  c.li         s8, -1
                  sra          s8, s8, s6
                  blt          s7, t5, 3399f
                  or           s7, a3, t6
                  c.addi4spn   a2, sp, 848
                  subw         s4, t3, ra
                  sltu         gp, t3, t0
                  c.nop
                  remuw        s2, s9, s4
3399:             mulhsu       s0, zero, s2
                  remu         a2, t6, s11
                  c.nop
                  beq          t4, ra, 3419f
                  sraw         a6, t0, a0
                  sltu         a3, s4, t2
                  nop
                  srl          t5, a6, s5
                  c.or         s1, a1
                  subw         ra, ra, s2
                  c.add        a5, a2
                  mulh         ra, a1, s7
                  auipc        s1, 314880
                  addiw        ra, sp, -573
                  c.bnez       a4, 3433f
                  sraiw        s1, ra, 14
                  bne          s8, s2, 3429f
                  sllw         t5, s7, t5
                  remuw        s2, s8, ra
                  beq          s6, s2, 3434f
3419:             xor          t0, t0, s11
                  remw         t0, s9, t0
                  rem          s6, s8, t1
                  c.slli       a5, 25
                  c.addi       t1, -1
                  c.addi16sp   sp, 464
                  mulhsu       a4, t5, s0
                  c.add        a5, s4
                  divw         s11, s7, sp
                  sllw         a5, a3, gp
3429:             subw         t6, s4, a0
                  blt          a5, s10, 3436f
                  c.nop
                  remw         t6, s0, t6
3433:             bge          a6, sp, 3434f
3434:             beq          t2, s5, 3438f
                  subw         a0, gp, t3
3436:             remw         s5, s5, s2
                  c.addw       a1, a5
3438:             c.nop
                  divw         sp, a7, a6
                  divw         s4, s1, t4
                  c.xor        s1, a5
                  nop
                  c.addi       s3, 21
                  remu         t5, t0, a1
                  slli         s1, a7, 12
                  xor          sp, s1, sp
                  mul          a4, s0, a3
                  xor          t0, t2, s1
                  sll          a3, t3, a0
                  mulw         a7, s6, a0
                  srai         t0, a5, 18
                  bne          sp, s10, 3468f
                  andi         s1, s4, 825
                  srli         s11, a0, 6
                  bge          gp, tp, 3472f
                  c.and        a2, a4
                  mulhu        a6, s4, s3
                  c.addi16sp   sp, -16
                  sltu         t0, a5, s9
                  divu         t6, s5, a4
                  srlw         s6, t1, a6
                  sltiu        t6, s11, 449
                  remw         a5, t6, s8
                  divuw        a5, s1, sp
                  c.li         s5, -1
                  c.sub        a1, a2
                  blt          t3, t3, 3482f
3468:             srliw        a0, a1, 9
                  srai         s1, a2, 7
                  mulhsu       a2, t1, s5
                  add          s7, a3, s2
3472:             sub          s8, a4, a6
                  sraw         ra, t6, a3
                  sra          a0, gp, s1
                  add          s6, t1, ra
                  c.xor        a5, a4
                  mul          s0, t6, t6
                  c.lui        a1, 14
                  addi         sp, s4, 421
                  c.nop
                  c.andi       a2, -1
3482:             c.subw       a0, s1
                  mulhu        s8, t5, t6
                  xor          t1, a2, t1
                  c.addw       a5, a5
                  c.addi16sp   sp, -16
                  sra          t0, s5, a6
                  c.xor        s0, s1
                  c.nop
                  c.srai       a0, 28
                  auipc        t2, 254695
                  blt          s11, a7, 3511f
                  nop
                  c.srli       a0, 8
                  bne          t1, a4, 3504f
                  slli         s10, s7, 60
                  mulh         a4, s3, s11
                  c.addiw      t2, -1
                  c.addi       s6, -1
                  c.slli       a7, 5
                  sub          s10, ra, s9
                  mulw         a3, s4, gp
                  rem          a0, s11, s2
3504:             c.addi4spn   s1, sp, 560
                  c.addiw      t5, 16
                  c.srli       a1, 11
                  slti         s4, zero, -29
                  nop
                  c.li         s8, 24
                  c.and        a2, a3
3511:             add          a2, gp, s3
                  c.slli       s6, 30
                  addiw        s7, t0, -1695
                  sra          s10, s10, a1
                  c.bnez       a4, 3518f
                  c.addi16sp   sp, -16
                  auipc        a1, 458889
3518:             sraw         s4, a6, tp
                  c.beqz       a4, 3524f
                  bne          s3, t4, 3529f
                  beq          s3, t5, 3535f
                  andi         a2, a3, 482
                  srlw         sp, t2, s9
3524:             mulhu        sp, t6, s2
                  addw         ra, s6, a6
                  or           a4, a3, s8
                  c.li         gp, 8
sub_3_61:         jal          t1, 4f
0:                jal          ra, 12f
1:                jal          ra, 14f
2:                jal          ra, 11f
3:                c.j          23f
4:                jal          ra, 1b
5:                c.j          3b
6:                jal          ra, 2b
7:                c.j          13f
8:                c.j          21f
9:                jal          t0, 19f
10:               c.j          22f
11:               jal          a1, 7b
12:               c.j          6b
13:               c.j          17f
14:               jal          s1, 5b
15:               jal          t1, 0b
16:               jal          ra, 10b
17:               c.j          20f
18:               jal          gp, 8b
19:               c.j          24f
20:               c.j          16b
21:               c.j          15b
22:               jal          ra, 9b
23:               jal          gp, 18b
24:               nop
                  slt          a0, t3, a1
3529:             sraw         s8, tp, s8
                  bltu         a4, t4, 3533f
                  slt          a3, t2, s5
                  c.or         a4, a5
3533:             sllw         t6, s9, s1
                  divw         t1, s11, gp
3535:             c.lui        a7, 12
                  c.and        s1, a4
                  divu         s6, t2, t4
                  c.and        s1, s1
                  remw         a7, s1, s5
                  c.srai       s0, 6
                  c.and        a1, s1
                  sltiu        s2, s0, -697
                  slliw        a1, a3, 17
                  c.or         a4, a2
                  rem          s3, tp, s3
                  bltu         s4, s6, 3551f
                  remuw        t2, t2, t6
                  mulh         s8, s9, s6
                  divuw        zero, ra, s6
                  srli         s11, s8, 40
3551:             c.andi       a4, -1
                  srl          zero, a4, a5
                  ld           t1, 8(t4)
                  mulhsu       a0, s11, s1
                  divw         a1, a6, s6
                  c.addi       s7, 30
                  mulhsu       s4, sp, a7
                  c.addi4spn   s0, sp, 784
                  addi         t4, t4, 32
                  c.srai       a4, 17
                  divu         s0, t3, t6
5148:             addi x7, x6, 1
5148:             c.jr x7
sub_5:            mulhsu       a5, tp, a3
                  mulw         gp, gp, s9
                  addi         t4, t4, -104
                  sraiw        a6, t0, 10
                  sd           t1, 8(t4)
                  add          a6, gp, s0
                  add          a2, t5, a5
                  srl          s1, s4, s2
sub_5_2:          jal          t1, 0f
0:                c.j          1f
1:                jal          s1, 5f
2:                jal          t1, 6f
3:                jal          ra, 4f
4:                c.j          10f
5:                jal          ra, 9f
6:                c.j          3b
7:                c.j          2b
8:                jal          sp, 7b
9:                jal          ra, 8b
10:               c.addiw      s1, -1
sub_5_1:          jal          t1, 0f
0:                c.j          1f
1:                c.j          3f
2:                jal          t1, 11f
3:                c.j          14f
4:                jal          ra, 10f
5:                jal          s0, 4b
6:                jal          ra, 12f
7:                c.j          5b
8:                jal          ra, 9f
9:                jal          a7, 7b
10:               jal          ra, 15f
11:               c.j          6b
12:               jal          ra, 8b
13:               jal          ra, 2b
14:               jal          ra, 13b
15:               mulhu        gp, a6, s1
                  c.or         a0, a4
                  addw         s7, ra, ra
                  c.mv         t3, t3
                  remu         s8, a3, sp
                  mulh         s8, s7, s5
                  lui          sp, 106972
                  sltiu        s0, t4, 923
                  c.subw       a0, a5
                  xor          s0, s5, a3
                  c.srai       a3, 7
                  xor          s10, a6, a0
                  mulh         ra, a3, s4
                  c.addi       t2, 29
                  ori          t1, s10, -477
                  c.andi       s0, 19
                  mulhsu       t3, s1, t0
                  bne          t6, s0, 23f
                  c.lui        s7, 27
                  c.addi4spn   a2, sp, 704
                  addw         s11, a5, a0
                  and          a2, a7, a3
                  mulhsu       a6, s7, s10
                  srliw        s6, a4, 4
23:               remuw        s10, t5, zero
                  rem          a0, s4, s6
                  beq          s7, t5, 32f
                  remu         a0, s1, s1
                  srlw         t5, t5, ra
                  remu         s11, sp, s1
                  addw         sp, t4, a4
                  div          s7, s5, a7
                  mulw         s8, t5, s10
32:               sll          ra, s9, zero
                  c.and        a2, a2
                  divu         t2, a4, s7
                  remuw        s8, s2, a4
                  rem          a7, a0, sp
                  remu         s5, a4, t4
                  divw         gp, s10, a4
                  bne          t4, s4, 47f
                  sltiu        a3, ra, 100
                  xori         s11, a5, 832
                  auipc        s11, 1008707
                  srl          a0, s8, gp
                  srli         sp, t2, 41
                  auipc        a3, 586119
                  mulh         t3, s11, a7
47:               auipc        sp, 208156
                  nop
                  mulh         a0, a7, s8
                  c.nop
                  c.nop
                  divw         s0, t6, ra
sub_5_0:          jal          t1, 17f
0:                jal          t1, 11f
1:                jal          ra, 8f
2:                c.j          25f
3:                c.j          19f
4:                c.j          1b
5:                jal          t1, 7f
6:                c.j          5b
7:                jal          t1, 24f
8:                jal          s0, 27f
9:                jal          ra, 12f
10:               c.j          18f
11:               jal          t1, 28f
12:               jal          ra, 15f
13:               c.j          4b
14:               jal          t0, 3b
15:               jal          ra, 23f
16:               c.j          0b
17:               c.j          2b
18:               c.j          22f
19:               jal          t1, 16b
20:               c.j          9b
21:               jal          t1, 14b
22:               jal          t1, 20b
23:               c.j          6b
24:               c.j          13b
25:               jal          ra, 10b
26:               jal          t1, 21b
27:               jal          ra, 26b
28:               srliw        t3, t1, 17
                  bgeu         t6, s9, 71f
                  srl          a5, ra, s4
                  sll          s5, t4, zero
                  c.slli       s7, 8
                  c.xor        a0, a0
                  c.srai       s0, 2
                  sltiu        s6, gp, -710
                  c.subw       a1, a1
                  divw         a1, tp, ra
                  c.addi16sp   sp, 144
                  blt          t4, s10, 72f
                  c.srli       a5, 11
                  srai         a3, s6, 33
                  remuw        s6, a4, s6
                  c.mv         a0, sp
                  srlw         zero, a1, s9
                  sra          t5, a3, s9
                  divw         zero, s9, sp
71:               addw         zero, a6, s9
72:               xor          s0, zero, a1
                  remu         t3, t0, a5
                  slt          a4, a2, t4
                  srliw        s4, t5, 23
                  c.xor        a5, a2
                  addw         s1, s11, gp
                  bne          gp, t1, 96f
                  c.lui        ra, 10
                  slli         t5, tp, 2
                  mulh         t3, a3, a2
                  sra          s4, a2, sp
                  blt          t3, a2, 85f
                  c.subw       s0, a3
85:               sraw         s8, a7, s9
                  add          s0, t6, a7
                  c.or         a0, a4
                  sraw         t3, s11, ra
                  slli         a0, t0, 20
                  c.sub        a3, s1
                  c.addiw      s0, 0
                  ori          a3, a6, -585
                  blt          gp, t4, 95f
                  bgeu         s9, a5, 99f
95:               divw         a1, sp, tp
96:               sraiw        s0, a7, 24
                  c.andi       a4, 26
                  c.lui        a7, 28
99:               ori          zero, zero, 2046
                  c.addw       a1, s0
                  blt          t1, tp, 121f
                  mulh         a4, s6, sp
                  div          s1, s10, s7
                  srl          a6, s5, tp
                  c.sub        a0, a1
                  mulhu        a4, a1, sp
                  blt          s0, t3, 111f
                  bne          t1, s10, 124f
                  bne          a6, t5, 115f
                  sraiw        a7, s11, 28
111:              addiw        t5, s7, 1872
                  c.addiw      a7, -1
                  c.lui        s10, 1
                  remw         s6, s2, zero
115:              andi         a7, t2, -68
                  mul          s3, s4, a0
                  c.lui        s2, 9
                  beq          t4, s3, 127f
                  subw         s1, a3, a7
                  remu         s6, s11, a6
121:              c.addi       s10, -1
                  blt          s9, tp, 127f
                  mulhu        s6, s8, s1
124:              srliw        zero, s9, 3
                  addw         s2, tp, s2
                  srlw         t6, a0, s7
127:              c.sub        a3, a5
                  sltiu        sp, t3, -1853
                  bgeu         tp, t5, 148f
                  or           s5, s2, s10
                  divw         ra, s0, s5
                  c.mv         a2, s2
                  c.andi       a0, -1
                  srliw        s11, s4, 14
                  c.addw       s0, a2
                  andi         s10, a1, 21
                  c.or         s0, s1
                  srl          t2, s10, a7
                  c.srai       s1, 29
                  c.or         a5, s1
                  sraiw        s5, sp, 0
                  c.li         s3, -1
                  c.beqz       s0, 150f
                  beq          a4, t1, 156f
                  c.addi4spn   a5, sp, 832
                  mulh         a4, sp, s5
                  slli         s4, s9, 60
148:              c.and        a3, a2
                  srai         sp, t4, 55
150:              c.lui        s1, 25
                  slt          s2, s3, t2
                  bgeu         t6, a6, 157f
                  nop
                  srliw        s1, s2, 6
                  c.srli       s0, 26
156:              srlw         a1, s5, gp
157:              mulh         t5, s4, s10
                  bgeu         t3, zero, 165f
                  srliw        s3, s2, 0
                  subw         a3, s7, a7
                  bge          a7, t3, 169f
                  c.addi16sp   sp, 224
                  nop
                  addiw        s3, s6, 501
165:              c.lui        s3, 2
                  c.xor        s0, a5
                  srl          zero, tp, tp
                  bltu         ra, s11, 176f
169:              c.nop
                  mulhsu       s11, t3, t4
                  srai         s8, a1, 26
                  addi         s0, a2, -521
                  c.addw       a4, a5
                  lui          a7, 410564
                  c.srli       s1, 1
176:              c.li         a4, 21
                  c.mv         s6, ra
                  ld           t1, 8(t4)
                  mulh         a7, a2, a7
                  sll          t6, zero, a5
                  divu         s6, a7, t6
                  addi         t4, t4, 104
                  c.subw       a0, a1
251:              addi x22, x6, 1
251:              jalr x22, x22, 0
sub_4:            c.nop
                  addi         t4, t4, -104
                  lui          zero, 719530
                  slti         a7, t0, -169
                  sd           t1, 8(t4)
                  divw         t0, a1, ra
sub_4_15:         jal          t1, 1f
0:                jal          ra, 2f
1:                jal          ra, 0b
2:                c.j          9f
3:                c.j          7f
4:                jal          ra, 10f
5:                jal          ra, 11f
6:                c.j          12f
7:                jal          ra, 6b
8:                jal          t2, 4b
9:                jal          ra, 8b
10:               c.j          5b
11:               jal          ra, 3b
12:               mulhsu       a1, t6, a2
sub_4_6:          jal          t1, 5f
0:                jal          t1, 6f
1:                c.j          4f
2:                c.j          0b
3:                jal          ra, 7f
4:                jal          ra, 9f
5:                c.j          8f
6:                c.j          3b
7:                c.j          1b
8:                jal          ra, 11f
9:                c.j          10f
10:               jal          sp, 12f
11:               jal          ra, 2b
12:               mulhsu       gp, s3, t2
sub_4_9:          jal          t1, 2f
0:                c.j          10f
1:                c.j          6f
2:                jal          s4, 5f
3:                c.j          13f
4:                jal          ra, 7f
5:                jal          ra, 3b
6:                c.j          11f
7:                c.j          1b
8:                jal          ra, 14f
9:                c.j          8b
10:               jal          ra, 12f
11:               c.j          0b
12:               jal          ra, 9b
13:               c.j          4b
14:               slti         s4, t3, 85
sub_4_21:         jal          t1, 2f
0:                jal          ra, 25f
1:                c.j          23f
2:                jal          a6, 6f
3:                c.j          1b
4:                jal          ra, 8f
5:                jal          ra, 13f
6:                jal          sp, 4b
7:                c.j          10f
8:                jal          t1, 11f
9:                jal          ra, 0b
10:               c.j          18f
11:               jal          ra, 20f
12:               c.j          22f
13:               jal          a6, 15f
14:               jal          ra, 21f
15:               jal          ra, 16f
16:               jal          s10, 12b
17:               jal          ra, 3b
18:               c.j          24f
19:               c.j          14b
20:               jal          t1, 17b
21:               c.j          9b
22:               c.j          7b
23:               jal          t1, 5b
24:               c.j          19b
25:               c.addiw      t5, -1
sub_4_7:          jal          t1, 8f
0:                c.j          23f
1:                jal          gp, 4f
2:                jal          ra, 27f
3:                jal          t1, 11f
4:                c.j          2b
5:                c.j          25f
6:                c.j          17f
7:                c.j          22f
8:                c.j          6b
9:                c.j          15f
10:               jal          t2, 28f
11:               jal          sp, 13f
12:               jal          a1, 21f
13:               c.j          16f
14:               jal          t1, 18f
15:               c.j          3b
16:               jal          t1, 19f
17:               jal          ra, 7b
18:               jal          ra, 24f
19:               c.j          5b
20:               c.j          1b
21:               jal          ra, 10b
22:               jal          s2, 12b
23:               jal          ra, 20b
24:               c.j          0b
25:               jal          ra, 29f
26:               c.j          14b
27:               c.j          9b
28:               c.j          26b
29:               c.lui        s11, 7
sub_4_0:          jal          t1, 16f
0:                c.j          15f
1:                jal          ra, 18f
2:                c.j          6f
3:                c.j          1b
4:                jal          t1, 0b
5:                c.j          3b
6:                jal          ra, 4b
7:                jal          ra, 14f
8:                jal          sp, 7b
9:                jal          ra, 8b
10:               jal          ra, 5b
11:               c.j          12f
12:               c.j          13f
13:               c.j          20f
14:               jal          t0, 19f
15:               c.j          9b
16:               jal          ra, 2b
17:               c.j          10b
18:               jal          ra, 11b
19:               jal          s11, 17b
20:               add          a5, tp, ra
sub_4_5:          jal          t1, 7f
0:                c.j          13f
1:                c.j          11f
2:                c.j          1b
3:                jal          ra, 12f
4:                jal          ra, 3b
5:                jal          ra, 2b
6:                jal          ra, 4b
7:                jal          s0, 8f
8:                c.j          9f
9:                c.j          6b
10:               c.j          0b
11:               jal          t1, 10b
12:               jal          t1, 5b
13:               auipc        a1, 497658
sub_4_3:          jal          t1, 4f
0:                c.j          11f
1:                jal          ra, 19f
2:                c.j          17f
3:                c.j          9f
4:                c.j          10f
5:                c.j          21f
6:                jal          t1, 20f
7:                jal          ra, 27f
8:                c.j          12f
9:                c.j          22f
10:               jal          t1, 3b
11:               c.j          15f
12:               c.j          5b
13:               jal          ra, 2b
14:               jal          ra, 18f
15:               c.j          16f
16:               jal          ra, 14b
17:               jal          ra, 0b
18:               c.j          23f
19:               jal          ra, 24f
20:               c.j          8b
21:               jal          ra, 7b
22:               c.j          26f
23:               jal          sp, 6b
24:               jal          t0, 28f
25:               c.j          1b
26:               c.j          13b
27:               jal          ra, 25b
28:               remw         t2, a0, a4
sub_4_12:         jal          t1, 13f
0:                c.j          15f
1:                c.j          3f
2:                jal          t1, 14f
3:                jal          sp, 17f
4:                jal          t1, 5f
5:                c.j          8f
6:                c.j          12f
7:                c.j          1b
8:                c.j          16f
9:                jal          ra, 0b
10:               c.j          4b
11:               jal          ra, 10b
12:               c.j          9b
13:               c.j          2b
14:               c.j          6b
15:               jal          t1, 11b
16:               jal          s1, 7b
17:               addi         a3, a7, -33
sub_4_18:         jal          t1, 7f
0:                jal          sp, 23f
1:                c.j          2f
2:                jal          t1, 24f
3:                c.j          16f
4:                c.j          17f
5:                c.j          14f
6:                c.j          13f
7:                jal          t0, 6b
8:                jal          ra, 11f
9:                jal          s0, 0b
10:               c.j          3b
11:               jal          sp, 1b
12:               c.j          4b
13:               c.j          22f
14:               jal          ra, 15f
15:               c.j          8b
16:               jal          ra, 18f
17:               c.j          9b
18:               c.j          20f
19:               c.j          10b
20:               jal          a3, 12b
21:               c.j          5b
22:               c.j          19b
23:               c.j          21b
24:               divu         a3, a2, a4
sub_4_14:         jal          t1, 13f
0:                jal          ra, 7f
1:                c.j          3f
2:                c.j          15f
3:                jal          t0, 14f
4:                c.j          10f
5:                c.j          17f
6:                jal          ra, 8f
7:                c.j          1b
8:                jal          t1, 9f
9:                jal          ra, 11f
10:               c.j          6b
11:               c.j          2b
12:               c.j          16f
13:               jal          t1, 12b
14:               c.j          4b
15:               jal          ra, 5b
16:               jal          ra, 0b
17:               c.addw       s0, a2
sub_4_4:          jal          t1, 12f
0:                c.j          9f
1:                c.j          4f
2:                c.j          7f
3:                jal          sp, 5f
4:                jal          ra, 0b
5:                c.j          2b
6:                jal          ra, 13f
7:                jal          s2, 1b
8:                c.j          10f
9:                c.j          8b
10:               c.j          11f
11:               c.j          6b
12:               jal          ra, 3b
13:               srli         t3, s7, 5
sub_4_16:         jal          t1, 8f
0:                c.j          13f
1:                jal          s3, 14f
2:                jal          t0, 3f
3:                jal          t1, 9f
4:                c.j          1b
5:                c.j          7f
6:                c.j          11f
7:                jal          t1, 2b
8:                c.j          12f
9:                c.j          4b
10:               c.j          6b
11:               jal          t1, 0b
12:               jal          a4, 10b
13:               c.j          5b
14:               auipc        t6, 344331
sub_4_11:         jal          t1, 17f
0:                c.j          3f
1:                c.j          18f
2:                c.j          12f
3:                c.j          14f
4:                c.j          19f
5:                jal          s2, 24f
6:                jal          a0, 23f
7:                jal          ra, 15f
8:                c.j          7b
9:                jal          t1, 11f
10:               jal          ra, 20f
11:               jal          t1, 16f
12:               jal          s1, 0b
13:               jal          a4, 6b
14:               c.j          10b
15:               jal          a1, 4b
16:               c.j          13b
17:               c.j          1b
18:               jal          a0, 22f
19:               c.j          21f
20:               jal          s7, 9b
21:               c.j          2b
22:               c.j          8b
23:               jal          ra, 5b
24:               jal          t1, 25f
25:               andi         s4, a4, -1494
sub_4_13:         jal          t1, 6f
0:                c.j          21f
1:                jal          sp, 2f
2:                c.j          12f
3:                c.j          17f
4:                c.j          10f
5:                jal          ra, 20f
6:                c.j          3b
7:                c.j          0b
8:                jal          t1, 14f
9:                c.j          7b
10:               c.j          18f
11:               c.j          9b
12:               jal          s4, 19f
13:               c.j          5b
14:               c.j          13b
15:               jal          ra, 8b
16:               jal          ra, 15b
17:               c.j          4b
18:               c.j          16b
19:               jal          ra, 11b
20:               c.j          1b
21:               or           a2, a2, a0
sub_4_17:         jal          t1, 1f
0:                jal          ra, 8f
1:                jal          ra, 17f
2:                jal          ra, 21f
3:                c.j          10f
4:                c.j          20f
5:                c.j          7f
6:                jal          s5, 0b
7:                jal          t1, 22f
8:                c.j          11f
9:                c.j          14f
10:               c.j          12f
11:               c.j          23f
12:               c.j          18f
13:               c.j          2b
14:               c.j          15f
15:               c.j          6b
16:               jal          ra, 13b
17:               jal          t1, 5b
18:               jal          ra, 19f
19:               jal          ra, 9b
20:               jal          a1, 16b
21:               c.j          3b
22:               c.j          4b
23:               c.subw       a1, a1
sub_4_1:          jal          t1, 0f
0:                jal          gp, 15f
1:                jal          t5, 7f
2:                jal          ra, 19f
3:                jal          ra, 28f
4:                c.j          27f
5:                jal          s8, 2b
6:                c.j          23f
7:                jal          t1, 8f
8:                jal          a6, 21f
9:                c.j          1b
10:               jal          a3, 25f
11:               jal          sp, 20f
12:               jal          t1, 26f
13:               c.j          5b
14:               c.j          10b
15:               c.j          9b
16:               c.j          29f
17:               c.j          30f
18:               c.j          11b
19:               c.j          18b
20:               jal          ra, 6b
21:               jal          t1, 4b
22:               c.j          24f
23:               jal          ra, 14b
24:               c.j          12b
25:               c.j          17b
26:               c.j          3b
27:               c.j          22b
28:               jal          t1, 16b
29:               c.j          13b
30:               ori          s2, t0, 1346
                  auipc        a7, 760848
                  subw         t0, a1, s8
                  beq          a6, s9, 18f
                  c.addi16sp   sp, 288
                  rem          ra, t4, ra
                  c.addi4spn   a3, sp, 448
                  lui          t6, 833180
                  bgeu         s11, a7, 13f
                  c.srai       s0, 13
                  c.nop
                  sltu         a5, t4, s3
                  srli         a7, t5, 40
                  srl          a4, ra, s10
13:               blt          s6, a6, 24f
                  c.andi       a4, -1
                  addi         s4, gp, -1528
                  c.or         a4, a3
                  and          s5, a5, s11
18:               c.lui        s11, 10
                  srlw         t3, t0, s9
                  bgeu         s5, t1, 35f
                  addi         sp, a1, -282
                  remw         s2, tp, s7
                  mulhsu       t6, a4, t0
24:               beq          a6, t4, 30f
                  addi         s3, a1, -896
                  srl          t1, s8, a6
                  auipc        a3, 860779
                  c.xor        a5, s0
                  c.mv         a3, s8
30:               bne          t2, t3, 41f
                  sub          t3, s9, t5
                  addiw        s7, s9, -291
                  slli         sp, s3, 45
                  c.addw       s0, a3
35:               slli         s1, s4, 29
                  addi         s11, s3, 1141
                  remu         t1, s2, tp
                  nop
                  slli         t5, t3, 54
                  c.addi       a6, -1
41:               mulhsu       s0, s3, s7
                  c.nop
                  sltiu        s2, s9, -1507
                  sltu         s0, tp, t0
                  srlw         gp, s9, t5
                  remw         t2, s8, t5
                  c.srli       a3, 29
                  bltu         s0, tp, 59f
                  sltiu        s10, s8, -1358
                  c.andi       a2, 31
                  srl          sp, s6, a2
                  c.srai       a0, 7
                  slliw        t6, zero, 25
                  sub          t1, t2, s1
                  c.addi4spn   a0, sp, 624
                  div          s6, a3, s6
                  or           zero, a0, s4
                  c.andi       a1, 25
59:               srai         ra, a6, 45
                  c.addiw      s3, 1
                  c.addiw      t2, -1
                  divuw        sp, s5, t2
                  sllw         a0, t1, s10
                  srai         s10, a2, 30
                  c.or         s1, a5
                  c.addiw      s7, 1
                  divw         a3, a2, a2
                  c.andi       a1, -1
                  sraiw        s4, t2, 10
                  xori         t3, sp, -1767
                  xor          s10, a4, s10
                  c.beqz       a0, 77f
                  c.addi       t3, 3
                  divu         sp, zero, a0
                  c.and        s1, a2
                  xor          sp, t6, a5
77:               auipc        a3, 253153
                  c.add        t3, a4
                  remuw        a7, t5, sp
                  c.bnez       s0, 90f
                  ori          a2, s2, -928
                  srai         s5, s10, 3
                  lui          s3, 1019515
                  c.addiw      a6, -1
                  andi         s10, t3, 1838
                  c.srai       s1, 28
                  mulh         sp, a6, t5
                  bgeu         s11, tp, 103f
                  subw         s6, s7, a1
90:               mulhu        s0, gp, a0
                  c.xor        s1, s0
                  c.mv         s5, s8
                  or           a4, t0, a3
                  sllw         a4, zero, s10
                  c.bnez       a2, 114f
                  sltu         s7, s2, s7
                  c.beqz       a4, 115f
                  c.xor        a4, a3
                  c.andi       s1, 5
                  sllw         sp, a0, s5
                  or           a1, s1, sp
sub_4_10:         jal          t1, 15f
0:                c.j          12f
1:                c.j          0b
2:                c.j          1b
3:                jal          ra, 23f
4:                c.j          8f
5:                jal          t1, 18f
6:                jal          ra, 19f
7:                jal          t1, 13f
8:                c.j          10f
9:                c.j          22f
10:               jal          ra, 11f
11:               jal          sp, 14f
12:               c.j          4b
13:               jal          ra, 21f
14:               c.j          7b
15:               c.j          2b
16:               jal          t1, 20f
17:               jal          ra, 3b
18:               c.j          17b
19:               jal          gp, 16b
20:               jal          a7, 24f
21:               jal          t6, 9b
22:               jal          ra, 5b
23:               c.j          6b
24:               lui          a6, 1045722
                  c.addi16sp   sp, -16
103:              and          sp, s7, s4
                  c.li         t5, 2
                  subw         a5, gp, a7
                  sltiu        t5, t4, 865
                  mulhsu       s11, a4, s9
                  c.li         t2, 3
                  mulhu        s1, s10, s8
                  mulhsu       a3, s6, a5
                  remw         t3, ra, s10
                  slliw        a5, t4, 15
                  xor          s5, s10, sp
114:              sub          s11, t6, s3
115:              addw         ra, s8, s3
                  srli         t2, s8, 31
                  c.addw       a5, s1
                  c.li         s2, 27
                  slli         s0, a5, 19
                  beq          s5, t4, 132f
                  bge          s9, a4, 137f
                  c.srai       a0, 12
                  c.add        a7, ra
                  c.subw       a0, a0
                  c.nop
                  mul          s7, a4, s2
                  rem          s6, s0, gp
                  c.lui        a7, 5
                  bgeu         ra, s8, 136f
                  remuw        s10, a4, t5
                  bge          t3, t1, 138f
132:              and          s10, t0, a3
                  bgeu         t2, t6, 140f
                  c.andi       s1, 26
                  xor          s1, t4, sp
136:              c.mv         gp, t2
137:              c.addi16sp   sp, -16
138:              auipc        s0, 290578
                  c.add        ra, ra
140:              subw         a7, t5, t4
                  andi         a5, s11, -15
                  xor          zero, tp, a7
                  mulhsu       sp, t6, t5
                  c.andi       s1, 19
                  remu         a1, a6, gp
                  c.beqz       a1, 161f
                  sltiu        a1, t1, -939
                  blt          s9, s1, 167f
                  c.and        a4, s1
                  rem          s2, t4, zero
                  c.and        a1, a4
                  sltiu        t6, a0, 1799
                  andi         t0, t2, 56
                  srlw         a7, a7, s9
                  c.xor        s0, a2
                  divu         s0, s11, s7
                  c.and        a4, a3
                  mulhu        sp, a6, s7
                  sub          ra, t3, s5
                  c.addi       s10, 31
161:              rem          a0, t4, a7
                  c.subw       a0, s0
                  sltiu        ra, s7, 625
                  c.subw       a5, s1
                  blt          t4, a3, 171f
                  c.subw       a3, a1
167:              c.srli       a5, 25
                  srlw         s4, ra, a1
                  c.andi       a4, 26
                  sltu         s8, a3, a1
171:              subw         a5, s1, a4
                  mul          a3, s7, s9
                  sra          a6, s0, s4
                  srliw        a0, t3, 4
                  c.mv         a1, s9
                  c.addi16sp   sp, -16
                  xori         t0, s9, -1881
                  addi         t1, gp, 1403
                  bne          s9, s1, 196f
                  slli         s1, a5, 21
                  c.srai       a3, 13
                  bne          a6, s10, 201f
                  remu         a1, sp, s6
                  mul          t2, t4, a3
                  c.addi       ra, 26
                  beq          t0, s4, 201f
                  c.bnez       a1, 200f
                  mulh         ra, s6, t0
                  divuw        s5, gp, s9
                  lui          s1, 920857
                  c.nop
                  mulh         sp, a3, ra
                  slt          a5, t0, s5
                  nop
                  sltu         s5, sp, zero
196:              bne          a6, a5, 198f
                  subw         a1, a6, a1
198:              remw         s0, s10, a6
                  or           a0, s6, t5
200:              divu         s0, s3, a6
201:              c.andi       s0, 28
                  mulw         s5, t3, a1
                  c.bnez       a3, 212f
                  mulhsu       s0, tp, sp
                  andi         a3, t5, 1569
                  c.sub        s1, a0
                  c.bnez       a1, 210f
                  srlw         t5, zero, a2
                  lui          gp, 1000301
210:              auipc        ra, 605387
                  sltu         zero, s7, t2
212:              c.beqz       a4, 216f
                  srliw        s8, s10, 12
                  c.or         a0, s0
                  or           a7, a1, s6
216:              c.srli       s0, 29
                  sll          s4, gp, s6
                  c.or         a4, s0
                  and          s11, a3, s7
                  c.sub        s1, a3
                  lui          a6, 56708
                  c.and        a1, a4
                  c.slli       sp, 9
                  sllw         t0, tp, s8
                  mulh         gp, a4, a4
                  c.srli       a1, 16
                  mul          s10, s3, s3
                  slliw        ra, zero, 25
                  c.add        a3, s6
                  c.li         t1, 27
                  c.li         t6, 30
                  c.andi       a1, -1
                  and          s1, tp, t4
                  mulhsu       s7, s4, s1
                  ori          ra, s2, 1785
                  addi         sp, s5, -1351
                  bgeu         sp, s6, 245f
                  mulhsu       t2, t1, sp
                  mulhsu       a7, a7, a5
                  srlw         s1, s5, a5
                  mul          s8, s6, a5
                  divu         zero, a1, a3
                  mul          t5, s4, zero
                  nop
245:              xori         t0, s4, 1358
                  addi         s10, t6, 1571
                  bne          s2, a0, 258f
                  add          a1, t4, ra
                  srliw        t2, t6, 1
                  c.or         a4, s1
                  srliw        s0, s6, 20
                  sraiw        gp, t0, 20
                  remu         t1, ra, t5
                  c.bnez       a0, 267f
                  addi         s8, a1, 417
                  bne          t2, a2, 258f
                  divw         a1, t0, a5
258:              remw         s4, a3, s8
                  c.addi       s6, 8
                  c.addi16sp   sp, -16
                  beq          s8, s4, 268f
                  c.beqz       a2, 277f
                  addiw        s6, sp, 522
                  sllw         s6, t4, zero
                  addiw        s1, a0, 1911
                  c.addw       a3, a1
267:              remuw        s1, t5, s3
268:              rem          s1, s11, a6
                  lui          a3, 946074
                  c.add        t6, a1
                  nop
                  xori         a7, t0, -1468
                  sllw         a2, s7, s6
                  sltu         s0, s11, s9
                  sub          s8, t0, a6
                  c.addiw      s2, 24
277:              slt          t5, s5, t4
                  div          s1, s1, t0
                  c.addi4spn   s1, sp, 704
                  xori         s10, s4, 431
                  c.lui        t1, 4
                  bne          s11, t2, 286f
                  sraw         a3, t0, a7
                  add          s4, zero, t4
                  mulhu        s4, a1, t3
286:              c.bnez       a5, 294f
                  auipc        s2, 227668
                  addiw        gp, t0, 946
                  sltiu        t6, a1, 961
                  slli         t0, t4, 55
                  addiw        s3, t6, 1716
                  slli         a7, s11, 9
                  sll          s3, a6, ra
294:              c.addi       a0, -1
                  add          t6, a7, s9
                  andi         t1, s9, 1215
                  slli         a5, s9, 55
                  c.li         a1, 24
                  c.mv         ra, s7
                  lui          a2, 542553
                  bltu         a4, a5, 307f
                  srai         a3, a6, 58
                  c.or         a2, a1
                  c.addi       a7, -1
                  andi         a5, s8, -710
                  addiw        ra, a0, -1022
307:              subw         a3, a1, s9
                  srliw        s0, s4, 22
                  c.xor        a1, a3
                  slti         sp, s7, 1048
                  c.sub        a5, a4
                  mul          s3, a4, zero
                  and          s1, a7, a3
                  sllw         s3, s1, s7
                  c.add        s6, s8
                  c.or         a0, s1
                  mulw         s6, s9, a0
                  auipc        s5, 282771
                  srl          s7, s2, a1
                  bge          s4, s2, 331f
                  c.addw       a1, a3
                  sltu         s7, sp, a2
                  slli         s6, t1, 49
                  xor          a3, t1, s5
                  mulh         a0, t5, t6
                  div          a7, t3, t6
                  c.subw       s0, a3
                  divw         s0, a0, a7
                  c.srai       a2, 25
                  slliw        s3, s5, 11
331:              subw         s2, a0, s7
                  remw         a5, t4, t4
                  subw         a1, s3, zero
                  srli         s2, t1, 1
                  c.addw       a4, a2
                  slli         s3, zero, 50
                  slli         a2, t6, 3
                  beq          t0, tp, 341f
                  sllw         a5, a5, s11
                  c.addw       s0, s0
341:              c.xor        a3, a5
                  slt          a2, s4, a5
                  auipc        a4, 862672
                  xori         t3, a1, -1365
                  divw         sp, a6, a5
                  sll          a2, gp, s6
                  srl          t1, s1, t6
                  c.xor        s0, s0
                  nop
                  c.mv         s2, tp
                  addiw        t2, s9, 853
                  nop
                  c.or         a2, a4
                  c.addi16sp   sp, 48
                  remuw        a0, a0, zero
                  addw         a0, t5, t3
                  c.nop
                  subw         t3, a1, s2
                  c.li         a7, -1
                  nop
                  blt          tp, t6, 380f
                  srlw         s6, t5, a3
                  c.xor        s0, s0
                  srli         t3, s10, 0
                  xori         t0, a3, -441
                  c.addi16sp   sp, 272
                  c.xor        a3, a1
                  beq          tp, t0, 375f
                  mulw         t5, t4, a1
                  sra          a0, a7, t6
                  beq          tp, t1, 387f
                  xor          a3, s1, t3
                  sub          a0, t6, a5
                  xor          a0, s8, sp
375:              srlw         t1, a2, a3
                  c.lui        a6, 27
                  srli         a1, a1, 48
                  subw         t1, s3, zero
                  addiw        t3, t0, 637
380:              addw         t1, s1, a6
                  and          a5, s4, ra
                  srliw        a7, a2, 13
                  bltu         t2, s9, 399f
                  addw         a5, a7, a3
                  remw         a2, s2, zero
                  mulh         t0, gp, s5
387:              c.add        s7, s8
                  c.sub        s1, a1
                  sraiw        s4, gp, 21
                  c.addi16sp   sp, -16
                  c.nop
                  addw         s0, s2, s5
                  mulhu        t6, tp, a0
                  c.beqz       s0, 409f
                  sltu         s7, zero, t5
                  addi         a3, t2, 444
                  c.lui        s3, 24
                  remu         a3, s6, a5
399:              c.slli       s10, 1
                  sll          s2, a3, s0
                  sraw         s6, t5, s10
                  rem          a3, a2, tp
                  srli         s6, s3, 45
                  remw         gp, ra, t6
                  addw         t1, tp, s1
                  sra          s8, s7, t0
                  c.nop
                  c.lui        t6, 2
409:              c.andi       a1, -1
                  xor          s3, s0, gp
                  mulh         a7, a5, t4
                  add          s5, sp, s1
                  c.addi16sp   sp, -16
                  remw         a5, t3, s0
                  remuw        s11, a2, s3
                  c.srai       a5, 4
                  xor          s7, a4, s11
                  xori         a2, s7, 617
                  sltu         sp, a4, s11
                  auipc        t6, 130008
                  remu         a7, s1, a1
                  c.li         s11, -1
                  c.sub        s1, a0
                  or           t3, s10, s3
                  srai         s7, t5, 34
                  c.add        a6, a4
                  mul          s7, a4, t2
                  remw         a6, t4, sp
                  lui          s10, 775386
                  slliw        s0, s1, 30
                  remuw        t1, s9, sp
                  c.slli       ra, 17
                  sub          s10, a7, zero
                  c.or         a1, a3
                  c.bnez       a0, 450f
                  c.nop
                  srai         s0, t1, 36
                  mulh         ra, s7, a5
                  and          s7, a4, t2
                  c.addi16sp   sp, -16
                  add          a3, s8, tp
                  blt          tp, s9, 454f
                  mulh         s0, a4, s0
                  c.beqz       a5, 463f
                  xor          s3, t1, t0
                  c.srli       a1, 26
                  auipc        s10, 506113
                  subw         a1, t4, s1
                  divu         a3, ra, s2
450:              c.nop
                  c.lui        s7, 18
                  bne          a0, s2, 470f
                  xor          s1, t0, s2
454:              rem          s6, s0, s6
                  c.addw       a3, a3
                  c.addi       t1, 12
                  c.or         s0, a4
                  beq          s7, t6, 464f
                  c.srli       a1, 2
                  c.nop
                  slti         s3, s2, -182
                  slliw        t2, gp, 29
463:              addiw        s4, s3, 553
464:              c.sub        a5, a2
                  remuw        a5, a1, s5
                  srlw         sp, a5, zero
                  andi         gp, s0, 321
                  c.srli       a3, 23
                  andi         ra, t0, -1985
470:              c.and        a1, a2
                  mulhu        s7, t6, a4
                  srliw        a0, gp, 22
                  addw         s4, s2, s11
                  auipc        t0, 573808
                  addiw        s4, t2, -1665
                  mulhu        gp, s2, a7
                  divuw        s1, a7, s7
                  andi         a4, t4, -1681
                  xor          s3, a4, t5
                  bgeu         a1, t6, 490f
                  sraiw        t2, a3, 7
                  ori          s0, s5, -682
                  c.nop
                  beq          s3, s3, 499f
                  c.addi16sp   sp, -16
                  c.xor        s1, a5
sub_4_19:         jal          t1, 4f
0:                jal          t1, 9f
1:                c.j          7f
2:                c.j          11f
3:                c.j          6f
4:                c.j          5f
5:                jal          ra, 10f
6:                c.j          8f
7:                c.j          13f
8:                jal          ra, 2b
9:                jal          gp, 1b
10:               c.j          0b
11:               c.j          12f
12:               jal          ra, 14f
13:               jal          t1, 3b
14:               mul          s7, a7, a2
                  sll          t0, s7, a6
                  addi         t6, t5, -1754
                  addiw        s7, a2, -1020
490:              slliw        a4, tp, 1
                  mulhsu       s3, s1, t3
                  bltu         ra, t1, 503f
                  blt          a4, t2, 510f
                  c.li         a7, -1
                  or           t6, tp, s6
                  c.addiw      s10, 6
                  mul          t3, s11, s6
                  c.or         s1, s0
499:              srli         t1, a4, 20
                  c.sub        a4, s0
sub_4_20:         jal          t1, 8f
0:                c.j          7f
1:                jal          s0, 10f
2:                jal          ra, 12f
3:                c.j          16f
4:                c.j          2b
5:                jal          t1, 11f
6:                jal          ra, 4b
7:                c.j          14f
8:                c.j          1b
9:                jal          s5, 3b
10:               c.j          13f
11:               c.j          15f
12:               jal          s1, 17f
13:               c.j          9b
14:               c.j          6b
15:               jal          ra, 0b
16:               jal          ra, 5b
17:               c.j          18f
18:               c.li         t2, -1
                  remu         s5, s8, s0
                  addiw        t0, s10, -1435
503:              divuw        t3, a3, s3
                  bltu         ra, t4, 509f
                  sraiw        sp, a2, 1
                  c.li         s3, 20
                  mulh         t5, a7, gp
                  c.addiw      a5, 10
509:              mulh         s6, a1, a1
510:              c.nop
                  ori          s2, s9, -1565
                  sra          t0, t4, t6
                  sltu         s6, s2, a7
                  xor          a0, sp, a1
                  c.srli       a0, 7
                  c.li         s7, -1
                  rem          s8, s3, s6
                  srlw         s5, t4, zero
                  c.addw       s0, a2
                  c.srli       a3, 8
                  c.slli       a5, 16
                  xor          t3, s0, s3
                  c.addw       a3, a3
                  auipc        s5, 944909
                  sll          gp, a4, a7
                  slti         a2, s5, 1205
                  c.and        a1, a4
                  slli         a4, sp, 62
                  c.mv         t6, s1
                  sraw         gp, a3, a1
                  remw         t2, tp, s8
                  nop
                  sraiw        s8, a7, 15
                  ori          a3, s5, 1627
                  div          t6, a4, a2
                  slliw        s10, s8, 0
                  c.lui        a3, 12
                  c.addiw      s1, -1
                  c.addi4spn   s0, sp, 128
                  remu         s5, t2, s9
                  nop
                  mulw         t0, s7, tp
                  sub          a2, a4, a0
                  c.slli       s6, 14
                  lui          a6, 367813
                  divw         s6, s8, sp
                  subw         s8, s11, t4
                  c.mv         a4, tp
                  c.addi4spn   a2, sp, 144
                  lui          s3, 279439
                  c.slli       s3, 19
                  nop
                  beq          tp, s6, 572f
                  c.addw       a5, a1
                  c.addiw      t5, -1
                  mulw         t0, a6, s5
                  bge          a3, s11, 568f
                  xori         a5, a7, 859
                  c.addiw      a3, 20
                  c.srli       a5, 1
                  srl          t1, s1, t3
                  bltu         a6, a0, 573f
                  srliw        t5, t6, 2
                  c.addi16sp   sp, 336
                  c.lui        s4, 5
                  slli         a0, a0, 3
                  mulhsu       t2, a6, t2
568:              auipc        s5, 631192
                  rem          t1, t5, s8
                  srlw         s0, a2, a2
                  bge          a4, a7, 578f
572:              addiw        s5, a2, 1411
573:              c.mv         t5, t2
                  or           s5, t5, a1
                  lui          zero, 21101
                  c.and        a3, a0
                  sraiw        a1, s4, 0
578:              slli         s7, t1, 62
                  sra          a3, t0, t0
                  sllw         gp, a5, ra
                  srli         t2, t5, 4
                  srli         a6, s0, 60
                  sub          s4, s7, s11
                  sub          t1, s9, a2
                  slli         s10, s0, 37
                  srl          s10, t5, tp
                  mulh         ra, s3, a1
                  mulw         t0, s11, t3
                  divuw        t2, t0, t2
                  sraw         s5, s11, s7
                  c.addiw      a7, 31
                  c.srai       a3, 24
                  xor          s7, sp, a4
                  bge          gp, tp, 600f
                  xori         a7, t5, 208
                  slliw        sp, s7, 27
                  c.srli       a2, 18
                  c.and        a5, a4
                  sltiu        s7, a4, 709
600:              c.addi4spn   a1, sp, 816
                  slliw        s1, a6, 14
                  slt          t3, t3, sp
                  subw         s5, s5, a6
                  slti         a6, s4, 1441
                  bgeu         a6, ra, 614f
                  c.srai       s0, 20
                  or           s10, a4, s3
                  or           s11, t2, s7
                  mulw         t2, gp, s4
                  rem          s3, t4, s6
                  c.add        s0, s6
                  c.addi4spn   a3, sp, 608
                  blt          a4, a7, 616f
614:              sltu         a0, s5, a7
                  c.addi16sp   sp, 80
616:              div          a1, s2, t3
                  mul          s2, s3, a1
                  c.addiw      a3, 21
                  c.addi16sp   sp, -16
                  bgeu         sp, s3, 622f
                  c.sub        a0, a0
622:              sraw         s7, a0, s7
                  c.addw       a2, a0
                  bge          s5, t4, 635f
                  addiw        a2, s5, 478
                  sltu         s4, a7, a3
                  xor          t2, a4, t5
                  srliw        s0, s0, 11
                  xor          a7, a1, a0
                  slliw        t6, s4, 27
                  remu         s10, a5, a2
                  or           t3, s3, t6
                  c.slli       s6, 30
                  addw         t1, a3, a1
635:              c.beqz       a4, 646f
                  bltu         t4, s4, 641f
                  c.nop
                  sltu         s11, a6, s6
                  rem          s2, s3, a6
                  c.andi       a0, 1
641:              srlw         t6, a6, s9
                  mul          zero, s1, t2
                  bne          ra, s10, 650f
                  bge          s5, a1, 648f
                  sraw         gp, s3, s10
646:              remw         sp, s11, ra
                  c.or         a2, a2
648:              rem          a5, s6, tp
                  remw         a3, t1, s1
650:              bltu         sp, gp, 658f
                  c.andi       a4, 0
                  c.addiw      s6, 0
                  srli         a3, a4, 3
                  nop
                  srliw        s11, s0, 23
                  divuw        a2, s8, t3
                  bne          s1, s10, 676f
658:              c.bnez       a4, 675f
                  bltu         s10, s3, 674f
                  c.addw       a1, a5
                  bge          ra, a6, 667f
                  c.addiw      a1, -1
                  div          a5, s0, s1
                  c.andi       a2, -1
                  c.nop
                  beq          a4, a4, 672f
667:              c.lui        s0, 25
                  slli         t0, a1, 1
                  c.xor        a2, s0
                  srliw        s4, s1, 12
                  div          a2, s3, zero
672:              and          s1, t1, s2
                  c.addi16sp   sp, -16
674:              c.li         s3, 22
675:              slli         s5, tp, 25
676:              remu         gp, sp, t3
                  bne          a2, s8, 692f
                  addi         a4, s2, 794
                  c.beqz       s1, 694f
                  xori         a0, a2, -1389
                  divuw        a7, s2, sp
                  c.addi       t1, 27
                  srli         s2, t3, 19
                  c.bnez       s0, 694f
                  bltu         s0, s9, 696f
                  sra          a5, s4, a3
                  c.nop
                  srl          s10, s2, s9
                  c.li         a0, 26
                  sra          t2, ra, a6
                  c.addi       s7, -1
692:              subw         s3, a0, a6
                  sltu         s0, s3, t1
694:              slt          s7, s8, s4
                  and          s8, sp, s7
696:              c.addi       s4, -1
                  c.beqz       a3, 709f
                  srl          a1, t0, a1
                  sllw         a2, a1, a0
                  blt          a5, a2, 719f
                  srli         a4, s3, 8
                  c.lui        s2, 20
                  c.subw       a1, s0
                  c.mv         a3, s4
                  sraiw        s0, s7, 12
                  remu         s7, t6, s4
                  mulh         a6, a5, s8
                  c.bnez       a5, 727f
709:              c.nop
                  slliw        a4, s3, 19
                  add          s0, ra, tp
                  blt          t2, gp, 723f
                  slliw        s8, a2, 16
                  srli         a6, t3, 3
                  slti         t0, a1, -878
                  slt          s5, t0, s7
                  bne          s0, zero, 735f
                  srliw        s0, t6, 7
719:              remu         t3, s3, t4
                  sraw         a7, a3, t3
                  c.add        a3, s8
                  addiw        a7, s9, -983
723:              mulhu        zero, a0, a0
                  sllw         s7, s8, a1
                  sltu         a6, t6, tp
                  addw         sp, t1, sp
727:              sll          s6, a5, s0
                  andi         s11, s8, -1427
                  div          t5, ra, t0
                  srl          a5, sp, ra
                  c.srli       a1, 14
                  nop
                  c.beqz       a0, 749f
                  c.subw       a5, s1
735:              srai         a6, t3, 32
                  mulw         t6, ra, a2
                  or           t1, s9, a3
                  c.mv         s5, s2
                  mulhsu       s6, s9, s2
                  subw         a1, a3, t1
                  andi         s4, a5, 2019
                  c.srli       a1, 26
                  slli         s8, a0, 20
                  bgeu         a5, t1, 751f
                  c.addw       a4, a0
                  c.andi       a5, 29
                  c.addi16sp   sp, -16
                  nop
749:              c.li         s10, -1
                  c.beqz       s1, 763f
751:              mulhsu       t6, s11, t6
                  bgeu         sp, a4, 759f
                  subw         s1, t4, s5
                  sub          t5, s9, t2
                  sll          t2, s0, tp
                  c.bnez       s0, 765f
                  or           t5, s7, t0
                  remuw        t6, s7, s6
759:              c.xor        s0, s0
                  c.srai       s0, 5
                  mulhsu       ra, s10, a2
                  slliw        a4, sp, 3
763:              c.lui        a3, 7
                  sra          s6, ra, s10
765:              mulhsu       s5, a0, s3
                  beq          a2, a2, 782f
                  c.sub        s0, a3
                  andi         s1, sp, -1294
                  remuw        s5, t3, s7
                  slliw        a0, s11, 10
                  slti         s8, t4, 1711
                  sra          gp, s11, s1
                  c.slli       s0, 28
                  blt          a7, s2, 780f
                  sllw         ra, s9, a2
                  blt          s0, a4, 791f
                  divw         t0, s6, s2
                  remuw        t0, t4, t2
                  xori         a4, s9, -732
780:              sll          gp, a4, ra
                  bgeu         s9, a1, 800f
782:              divw         s1, s8, a6
                  c.addi       a6, 2
                  subw         s7, t4, tp
                  nop
                  c.li         s2, -1
                  c.nop
                  bltu         s7, t1, 807f
                  srai         s10, s10, 35
                  c.srai       a1, 17
791:              srl          a0, t2, a0
                  remuw        a2, t6, s11
                  nop
                  add          s3, s2, s5
                  srli         t5, t6, 48
                  xor          s0, zero, s9
                  c.and        s1, a0
                  c.nop
                  c.addw       a5, a4
800:              sraw         s11, t4, a4
                  remuw        s2, ra, a3
                  c.addi16sp   sp, -16
                  auipc        a4, 232037
                  sllw         s0, t0, t2
                  auipc        a6, 189646
                  auipc        ra, 775433
807:              beq          s9, t6, 818f
                  c.li         a7, 9
                  c.subw       a5, a1
                  mulh         ra, s4, a6
                  c.srai       s1, 6
                  c.srai       a2, 18
                  c.add        s0, gp
                  remu         s8, t0, t3
                  blt          s3, t3, 826f
sub_4_8:          jal          t1, 10f
0:                c.j          22f
1:                jal          ra, 28f
2:                jal          ra, 7f
3:                c.j          14f
4:                jal          ra, 23f
5:                jal          s11, 9f
6:                c.j          20f
7:                jal          t1, 0b
8:                c.j          26f
9:                jal          ra, 18f
10:               c.j          25f
11:               c.j          24f
12:               jal          t0, 19f
13:               jal          ra, 2b
14:               c.j          16f
15:               c.j          11b
16:               jal          t1, 21f
17:               jal          ra, 8b
18:               c.j          6b
19:               c.j          3b
20:               jal          a6, 27f
21:               jal          a4, 17b
22:               jal          ra, 15b
23:               c.j          12b
24:               c.j          1b
25:               jal          a1, 5b
26:               c.j          13b
27:               c.j          4b
28:               mulhsu       t6, t1, s4
                  and          s7, gp, tp
                  c.sub        a0, a3
818:              slt          t3, t0, a6
                  bltu         a0, s7, 826f
                  rem          sp, s11, s11
                  c.addiw      s2, -1
                  sltu         s4, a1, ra
                  slti         t5, s0, -1145
                  srai         s8, s3, 25
                  sll          a6, s3, t1
826:              add          s11, s8, t1
                  c.addi16sp   sp, 16
                  mulh         a2, t1, a5
                  bgeu         s3, t5, 840f
                  slliw        s4, ra, 23
                  addi         a2, s4, 763
                  divw         s8, zero, a5
                  slt          a3, a6, a2
                  srai         t1, t0, 60
                  c.or         a0, s1
                  bltu         a5, a5, 842f
                  c.addi4spn   a2, sp, 224
                  sraiw        a7, t0, 6
                  ori          a1, t4, 690
840:              c.addiw      s11, -1
                  c.sub        a2, a0
842:              c.lui        a1, 2
                  c.and        a3, a0
                  srai         a0, t4, 41
                  sltu         t6, s0, t6
                  c.subw       a3, a2
                  c.srai       a0, 12
                  add          ra, s8, s10
                  slliw        a7, a7, 16
                  addiw        t5, zero, -1525
                  blt          a5, gp, 868f
                  addiw        a1, s5, -12
                  srli         ra, a6, 25
                  bge          a2, t2, 859f
                  xor          s8, s10, s1
                  c.srli       s0, 25
                  divw         t6, s9, a2
                  c.beqz       a1, 877f
859:              sll          t2, s2, t6
                  ori          t1, s0, 395
                  c.andi       a5, 8
                  remu         a7, s9, t6
                  xori         s7, ra, -1221
                  bgeu         t3, s0, 882f
                  c.beqz       a1, 878f
                  divuw        t0, t5, t1
                  slti         a7, a6, 302
868:              c.mv         s10, s1
                  blt          s1, a0, 875f
                  bltu         t1, s7, 878f
                  c.srli       s0, 7
                  and          zero, s10, a5
                  c.xor        s0, s0
                  add          sp, s9, s8
875:              sub          s8, t2, a4
                  c.addi4spn   a2, sp, 960
877:              divu         s3, gp, s1
878:              c.and        a1, a3
                  c.srli       a1, 17
                  c.nop
                  c.nop
882:              c.srli       a2, 26
                  slt          ra, s5, s8
                  c.beqz       a2, 895f
                  add          s6, t1, a6
                  sltu         s6, a6, t1
                  sll          a0, t2, a5
                  srliw        a2, t4, 13
                  c.mv         s3, a7
                  sltiu        t3, s11, 807
                  srliw        a2, t1, 1
                  sraiw        s7, tp, 25
                  c.and        a5, a3
                  mulhu        s2, s3, a6
895:              bge          a1, t2, 911f
                  sll          s4, gp, a1
                  srai         a4, a3, 17
                  addiw        a1, s5, -2006
                  c.nop
                  c.and        a3, s1
                  sltiu        a2, a2, 1532
                  srai         t1, t5, 42
                  srli         s4, t2, 1
                  sub          gp, a4, t3
                  divu         a3, zero, t1
                  slliw        s6, a4, 10
                  remuw        s11, ra, s6
                  add          s11, a4, s4
                  c.add        a3, t4
                  addi         zero, s9, 825
911:              sraiw        s2, s2, 12
                  c.addw       a5, a2
                  subw         s5, a4, s8
                  c.srli       a1, 16
                  mul          a3, sp, ra
                  c.bnez       a1, 928f
                  xori         a3, sp, -1803
                  addw         t2, t2, s1
                  c.nop
sub_4_2:          jal          t1, 16f
0:                c.j          24f
1:                jal          ra, 7f
2:                jal          t1, 26f
3:                c.j          25f
4:                jal          ra, 14f
5:                jal          ra, 2b
6:                c.j          15f
7:                jal          s3, 0b
8:                c.j          9f
9:                jal          t1, 27f
10:               c.j          21f
11:               jal          ra, 22f
12:               jal          ra, 19f
13:               jal          ra, 8b
14:               jal          ra, 3b
15:               c.j          4b
16:               jal          s7, 20f
17:               jal          sp, 13b
18:               c.j          11b
19:               c.j          18b
20:               c.j          1b
21:               jal          s4, 12b
22:               c.j          6b
23:               jal          gp, 10b
24:               c.j          5b
25:               jal          t1, 17b
26:               jal          t6, 23b
27:               or           s2, tp, a1
                  slli         s10, t4, 32
                  mulw         s10, a2, s4
                  mul          t0, a1, t2
                  sltu         t0, a6, tp
                  c.addw       s1, a4
                  bge          a5, a0, 932f
                  bgeu         t1, s11, 930f
                  sltiu        a4, s3, 2034
928:              div          s7, s5, s8
                  xori         t1, a2, -1035
930:              c.addi       t6, -1
                  c.beqz       s0, 941f
932:              lui          s4, 709367
                  sltiu        t1, t0, -90
                  blt          ra, s3, 936f
                  blt          a0, t6, 950f
936:              slti         s3, t1, -160
                  sraw         zero, a0, a6
                  remw         s6, a2, tp
                  c.li         a2, 29
                  c.and        a1, a1
941:              remw         a3, s9, s11
                  beq          s3, a4, 949f
                  c.addiw      a5, 30
                  c.bnez       a2, 960f
                  c.sub        a4, s1
                  addiw        s1, t6, -1258
                  c.slli       s6, 23
                  c.srli       s0, 3
949:              srai         ra, s5, 57
950:              addw         a7, t6, s11
                  c.addiw      t6, 14
                  and          t3, s10, s8
                  c.andi       a0, 9
                  srai         a1, t3, 5
                  auipc        t2, 538754
                  divu         gp, s2, a3
                  bne          s11, s10, 972f
                  rem          s7, a3, a2
                  slliw        gp, a7, 8
960:              remw         t0, t0, t6
                  sraiw        sp, t3, 29
                  sllw         a2, s5, t4
                  c.mv         t2, t4
                  srli         s5, zero, 10
                  c.and        s0, a0
                  sltu         s10, s5, t1
                  ori          t2, s0, 2026
                  sll          t6, zero, s7
                  xor          zero, s2, a6
                  mulhu        ra, a4, s0
                  mulhu        s10, s2, t5
972:              slti         t3, t0, -642
                  mulh         a0, t3, s0
                  xori         a5, s6, -267
                  c.addi4spn   a4, sp, 448
                  remuw        a6, t6, a7
                  slliw        s0, s11, 24
                  or           t6, s2, s4
                  addw         s3, s11, t5
                  c.subw       s1, a3
                  ori          s10, a4, 498
                  c.and        a2, a1
                  srliw        a7, sp, 23
                  mul          a5, t4, t0
                  bgeu         t5, t5, 1000f
                  sraw         t6, s2, s10
                  xor          s11, s0, a7
                  remuw        s10, zero, s5
                  sraw         s10, gp, t0
                  sllw         s6, a6, a5
                  bne          s6, a4, 997f
                  beq          a6, s7, 1001f
                  c.slli       a5, 11
                  bgeu         t4, s6, 1009f
                  c.srli       a5, 15
                  c.addi       s5, 19
997:              bgeu         a7, s5, 1000f
                  remu         a6, s7, a1
                  blt          s4, a2, 1003f
1000:             sltu         t0, s10, ra
1001:             srli         s1, a5, 31
                  srlw         s8, zero, a4
1003:             c.addi16sp   sp, -16
                  c.slli       a3, 21
                  mulhsu       t0, t1, a4
                  c.bnez       s1, 1017f
                  sllw         s3, a4, t2
                  blt          t5, a4, 1019f
1009:             sllw         t3, tp, a3
                  sraiw        sp, a7, 0
                  div          a4, t0, s2
                  bge          s4, a6, 1028f
                  srl          s7, s6, a4
                  c.addi4spn   a5, sp, 48
                  mul          s7, s8, t3
                  slli         s6, a0, 56
1017:             srai         s7, a1, 60
                  c.sub        a3, s0
1019:             rem          t6, t4, s3
                  c.or         a2, a5
                  bge          s9, s4, 1033f
                  c.bnez       a0, 1041f
                  slti         s5, s10, 1965
                  auipc        s3, 851944
                  srl          gp, s3, s2
                  mulhu        s11, s4, a1
                  bltu         ra, t3, 1037f
1028:             andi         sp, a5, 319
                  beq          a2, tp, 1044f
                  c.bnez       a3, 1036f
                  c.srai       a5, 7
                  ori          a5, a3, -1107
1033:             xor          s7, sp, a2
                  div          t1, t2, t5
                  slti         sp, s5, 827
1036:             c.addi4spn   a1, sp, 992
1037:             c.addiw      t3, 8
                  sraw         s1, s9, zero
                  sltiu        s4, s3, 844
                  c.slli       s7, 23
1041:             sllw         t6, t5, a5
                  xori         s6, a6, 1804
                  c.li         s6, 13
1044:             sltiu        s1, zero, 1682
                  c.slli       t2, 4
                  nop
                  addi         s5, a7, 1002
                  c.subw       a1, a1
                  c.li         s5, -1
                  srai         s10, a2, 23
                  c.addi4spn   s0, sp, 608
                  c.sub        a3, a2
                  c.sub        a4, a5
                  div          t2, a7, a5
                  c.add        s10, s11
                  srli         a0, t6, 37
                  c.xor        s0, s1
                  bltu         a3, zero, 1069f
                  lui          sp, 665620
                  c.subw       a1, a2
                  slliw        s10, a4, 11
                  addw         a7, s2, tp
                  sra          sp, a0, s11
                  c.and        s1, a5
                  sllw         zero, t3, a0
                  beq          a2, t2, 1081f
                  slliw        t5, s7, 2
                  c.li         t1, -1
1069:             beq          t4, t3, 1088f
                  ori          t5, tp, 607
                  xor          s7, ra, t0
                  c.li         s6, -1
                  lui          s4, 55234
                  sll          s11, s7, a3
                  c.addi       gp, 5
                  or           t6, a3, s2
                  c.addi4spn   a1, sp, 576
                  addi         s5, tp, 1920
                  addw         t1, t1, a5
                  c.and        a1, a2
1081:             srai         a0, gp, 26
                  c.li         ra, -1
                  xor          a0, s0, s7
                  c.addi16sp   sp, -16
                  c.bnez       a4, 1098f
                  sra          s5, s3, t1
                  c.beqz       a4, 1103f
1088:             lui          s7, 512225
                  mulw         a7, a0, s11
                  c.xor        s0, a5
                  srlw         s4, t3, s3
                  slli         t5, s11, 51
                  xor          s1, s7, s7
                  c.add        s4, a2
                  c.srai       a5, 4
                  remuw        t1, sp, s5
                  ori          s2, gp, 81
1098:             remu         a3, t6, zero
                  c.slli       s8, 21
                  c.xor        s0, a2
                  slt          sp, s10, s8
                  xor          s0, t6, s5
1103:             c.addw       a0, s1
                  c.li         a6, 26
                  addiw        s7, a1, -1372
                  nop
                  or           t3, s10, t0
                  c.sub        a1, a0
                  bgeu         t0, s9, 1117f
                  beq          a4, s3, 1125f
                  divw         a3, t0, s7
                  c.addw       a3, a3
                  divu         s4, s5, tp
                  c.andi       a5, -1
                  lui          s5, 132548
                  srliw        t6, s8, 20
1117:             subw         a4, tp, t2
                  c.addw       a1, a3
                  andi         s11, a2, 588
                  sraiw        s1, ra, 15
                  mulhu        s5, a2, a2
                  xor          s11, s11, a7
                  c.subw       s0, s1
                  mulh         t3, s1, a2
1125:             mulhsu       gp, t5, a7
                  c.li         a5, 27
                  mulw         s4, a3, a0
                  mul          s1, t2, a4
                  sltiu        t2, a0, -1130
                  ori          s5, zero, 1326
                  addi         t6, s2, -515
                  ld           t1, 8(t4)
                  mulhsu       t2, gp, s0
                  srli         s2, s1, 29
                  addi         t4, t4, 104
                  xori         a6, a7, 943
1635:             addi x10, x6, 1
1635:             c.jr x10
sub_2:            slt          s8, s9, t5
                  blt          s4, t5, sub_2_stack_p
                  c.addiw      a4, 27
                  divu         a7, ra, s5
sub_2_stack_p:    addi         t4, t4, -32
                  c.or         a1, a5
                  sd           t1, 8(t4)
                  srliw        a5, s1, 21
                  c.lui        s11, 10
                  c.addi16sp   sp, 320
                  remuw        t0, s10, t4
                  addw         t1, s0, s10
                  andi         s6, a6, 1837
sub_2_j5:         jal          t1, sub_4 #jump sub_2 -> sub_4
                  c.srli       a2, 8
                  c.addi4spn   a3, sp, 208
                  sub          s5, a2, a1
                  c.nop
                  mulhsu       zero, s4, s0
                  sllw         s7, tp, zero
                  add          a5, s9, s0
                  rem          gp, s4, gp
                  sraw         s5, zero, tp
                  and          s0, s5, s0
sub_2_j6:         jal          t1, sub_5 #jump sub_2 -> sub_5
                  slt          s10, s10, a1
                  nop
                  c.xor        a3, s0
                  c.sub        a4, a5
                  c.li         a5, 14
                  la           t3, sub_3
                  c.sub        s0, a3
                  sra          a5, t1, a0
                  addi         t3, t3, 772
                  c.addi4spn   s1, sp, 720
sub_2_j7:         jalr         t1, t3, -772 #jump sub_2 -> sub_3
                  beq          zero, gp, 3f
                  bne          s5, t4, 3f
                  remu         s10, ra, sp
3:                mulhsu       t1, a2, s8
                  remw         a1, a5, t6
                  srlw         t3, s10, s2
                  mulhsu       ra, s2, t5
                  sra          t1, t0, a7
                  bge          t2, t4, 15f
                  c.addw       a3, a1
                  srl          s0, t3, a0
                  c.beqz       a3, 15f
                  rem          a0, t0, t1
                  c.addw       s1, a0
                  auipc        a3, 700555
15:               addiw        a1, s8, -682
                  srai         a5, s8, 20
                  ld           t1, 8(t4)
                  c.slli       a4, 26
                  add          s8, t2, a3
                  remuw        t2, s3, a6
                  divw         zero, gp, s4
                  addi         t4, t4, 32
                  c.or         a5, a5
                  c.addw       a0, a4
                  div          s6, a4, t4
62:               addi x23, x6, 1
62:               c.jr x23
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
.align           2
mtvec_handler:    
                  addi x25, x25, -4
                  sd  x29, (x25)
                  add x29, x25, zero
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
                  add x25, x29, zero
                  csrr x5, 0x300 # MSTATUS
                  csrr x5, 0x342 # MCAUSE
                  srli x5, x5, 63
                  bne x5, x0, mmode_intr_handler

mmode_exception_handler:
                  csrr x5, 0x341 # MEPC
                  csrr x5, 0x342 # MCAUSE
                  li x20, 0x3 # BREAKPOINT
                  beq x5, x20, ebreak_handler
                  li x20, 0x8 # ECALL_UMODE
                  beq x5, x20, ecall_handler
                  li x20, 0x9 # ECALL_SMODE
                  beq x5, x20, ecall_handler
                  li x20, 0xb # ECALL_MMODE
                  beq x5, x20, ecall_handler
                  li x20, 0x1
                  beq x5, x20, instr_fault_handler
                  li x20, 0x5
                  beq x5, x20, load_fault_handler
                  li x20, 0x7
                  beq x5, x20, store_fault_handler
                  li x20, 0xc
                  beq x5, x20, pt_fault_handler
                  li x20, 0xd
                  beq x5, x20, pt_fault_handler
                  li x20, 0xf
                  beq x5, x20, pt_fault_handler
                  li x20, 0x2 # ILLEGAL_INSTRUCTION
                  beq x5, x20, illegal_instr_handler
                  csrr x20, 0x343 # MTVAL
                  1: la x4, test_done
                  jalr x1, x4, 0

ecall_handler:    
                  la x5, _start
                  sd x0, 0(x5)
                  sd x1, 8(x5)
                  sd x2, 16(x5)
                  sd x3, 24(x5)
                  sd x4, 32(x5)
                  sd x5, 40(x5)
                  sd x6, 48(x5)
                  sd x7, 56(x5)
                  sd x8, 64(x5)
                  sd x9, 72(x5)
                  sd x10, 80(x5)
                  sd x11, 88(x5)
                  sd x12, 96(x5)
                  sd x13, 104(x5)
                  sd x14, 112(x5)
                  sd x15, 120(x5)
                  sd x16, 128(x5)
                  sd x17, 136(x5)
                  sd x18, 144(x5)
                  sd x19, 152(x5)
                  sd x20, 160(x5)
                  sd x21, 168(x5)
                  sd x22, 176(x5)
                  sd x23, 184(x5)
                  sd x24, 192(x5)
                  sd x25, 200(x5)
                  sd x26, 208(x5)
                  sd x27, 216(x5)
                  sd x28, 224(x5)
                  sd x29, 232(x5)
                  sd x30, 240(x5)
                  sd x31, 248(x5)
                  la x4, write_tohost
                  jalr x0, x4, 0

instr_fault_handler:
                  add x29, x25, zero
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
                  add x25, x29, zero
                  ld  x29, (x25)
                  addi x25, x25, 4
                  mret

load_fault_handler:
                  add x29, x25, zero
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
                  add x25, x29, zero
                  ld  x29, (x25)
                  addi x25, x25, 4
                  mret

store_fault_handler:
                  add x29, x25, zero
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
                  add x25, x29, zero
                  ld  x29, (x25)
                  addi x25, x25, 4
                  mret

ebreak_handler:   
                  csrr  x5, 0x341
                  addi  x5, x5, 4
                  csrw  0x341, x5
                  add x29, x25, zero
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
                  add x25, x29, zero
                  ld  x29, (x25)
                  addi x25, x25, 4
                  mret

illegal_instr_handler:
                  csrr  x5, 0x341
                  addi  x5, x5, 4
                  csrw  0x341, x5
                  add x29, x25, zero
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
                  add x25, x29, zero
                  ld  x29, (x25)
                  addi x25, x25, 4
                  mret

pt_fault_handler: 
                  nop

.align 2
mmode_intr_handler:
                  csrr  x5, 0x300 # MSTATUS;
                  csrr  x5, 0x304 # MIE;
                  csrr  x5, 0x344 # MIP;
                  csrrc x5, 0x344, x5 # MIP;
                  add x29, x25, zero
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
                  add x25, x29, zero
                  ld  x29, (x25)
                  addi x25, x25, 4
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
