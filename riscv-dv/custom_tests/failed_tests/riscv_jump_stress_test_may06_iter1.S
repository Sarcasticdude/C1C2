.include "user_define.h"
.globl _start
.section .text
_start:           
                  .include "user_init.s"
                  csrr x5, 0xf14
                  li x6, 0
                  beq x5, x6, 0f

0: la x23, h0_start
jalr x0, x23, 0
h0_start:
                  li x17, 0x8000000000001105
                  csrw 0x301, x17
kernel_sp:        
                  la x11, kernel_stack_end

trap_vec_init:    
                  la x17, mtvec_handler
                  ori x17, x17, 0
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
                  li x0, 0x7
                  li x1, 0x0
                  li x2, 0xb
                  li x3, 0xc
                  li x5, 0xf
                  li x6, 0x80000000
                  li x7, 0xa
                  li x8, 0x575ecb6a
                  li x9, 0x4eb4adb8
                  li x10, 0x80000000
                  li x12, 0x80000000
                  li x13, 0x80000000
                  li x14, 0xfeb0d788
                  li x15, 0xc4b327d
                  li x16, 0x3
                  li x17, 0x0
                  li x18, 0xcaf54ac7
                  li x19, 0xf9634bda
                  li x20, 0x0
                  li x21, 0x3
                  li x22, 0x0
                  li x23, 0x0
                  li x24, 0xf228fb70
                  li x25, 0xf78c1ed5
                  li x26, 0xb6edce23
                  li x27, 0x5
                  li x28, 0x62802cfc
                  li x29, 0x0
                  li x30, 0xfe3538ce
                  li x31, 0x0
                  la x4, user_stack_end
main:             mulw         a7, s2, t5
                  la           t4, sub_4
                  divw         s6, sp, s9
                  c.srli       s0, 19
                  mulhsu       s2, s3, t2
                  add          t6, a4, ra
                  c.or         a5, s0
                  addi         t4, t4, -160
                  and          t3, t6, s0
                  bltu         s2, a5, main_j3 #branch to jump instr
                  c.addi       sp, 1
                  sub          a5, t4, t1
main_j3:          jalr         ra, t4, 161 #jump main -> sub_4
                  subw         s5, gp, s9
                  slti         s4, zero, 655
                  xori         gp, s1, -1658
                  la           a5, sub_1
                  slli         a2, s3, 28
                  c.lui        a0, 18
                  auipc        gp, 438884
                  addi         a5, a5, -1009
                  sraw         s10, t5, a5
                  c.or         s0, a0
main_j4:          jalr         ra, a5, 1010 #jump main -> sub_1
                  c.addi16sp   sp, 240
                  mulh         a3, s0, a3
                  addiw        s10, s7, -1460
                  la           s0, sub_3
                  sltiu        s11, s2, -1482
                  addi         s0, s0, -680
                  c.or         s1, s1
main_j5:          jalr         ra, s0, 680 #jump main -> sub_3
                  la           t4, sub_2
                  addi         t4, t4, -576
                  mulhu        s9, a2, a0
                  srliw        t6, a0, 30
                  mul          gp, s7, t6
                  slli         s6, ra, 34
                  bne          a2, a7, main_j6 #branch to jump instr
                  c.or         s0, s0
                  c.addi       s5, 20
                  c.srai       s0, 20
main_j6:          jalr         ra, t4, 576 #jump main -> sub_2
main_1:           jal          ra, 6f
0:                jal          t1, 13f
1:                jal          t1, 14f
2:                c.j          16f
3:                c.j          9f
4:                jal          t1, 0b
5:                c.j          7f
6:                jal          gp, 8f
7:                c.j          4b
8:                jal          t1, 3b
9:                c.j          2b
10:               jal          s9, 15f
11:               c.j          21f
12:               c.j          18f
13:               jal          t0, 1b
14:               c.j          10b
15:               jal          ra, 11b
16:               c.j          20f
17:               c.j          19f
18:               jal          ra, 5b
19:               jal          ra, 12b
20:               c.j          17b
21:               mulhu        s2, sp, t5
                  rem          s10, s3, t5
                  sraiw        a3, tp, 9
                  c.li         s1, -1
                  c.andi       s1, -1
                  la           t0, sub_5
                  addi         t0, t0, 744
                  divw         s8, a0, a7
                  c.and        a3, s0
                  slli         s1, s3, 17
                  xori         s8, s10, 1612
                  remw         a5, gp, s4
                  bge          t1, t2, main_j2 #branch to jump instr
                  sraw         a7, ra, s5
                  addiw        a5, s6, 1470
main_j2:          jalr         ra, t0, -743 #jump main -> sub_5
                  rem          s10, s7, a1
main_0:           jal          ra, 9f
0:                c.j          5f
1:                c.j          2f
2:                jal          ra, 4f
3:                c.j          1b
4:                jal          ra, 10f
5:                c.j          7f
6:                c.j          3b
7:                jal          ra, 8f
8:                jal          ra, 6b
9:                jal          t1, 0b
10:               mulhsu       t4, a6, a5
                  and          s3, tp, s0
                  bltu         s4, s2, 22f
                  srlw         t4, a6, a0
                  ori          s4, s3, 1420
                  mulw         s10, s7, s7
                  c.addiw      a7, -1
                  sll          s11, s9, t0
                  sub          s9, a5, t5
                  c.srli       a3, 22
                  divu         t5, s6, s4
                  c.andi       a5, -1
                  c.subw       a5, a2
                  blt          a4, t5, 33f
                  srlw         gp, t0, s10
                  c.srai       a2, 24
                  divw         s4, zero, sp
                  c.slli       t4, 16
                  and          s6, s5, s1
                  div          a7, sp, s7
                  c.andi       s1, -1
22:               c.slli       s3, 24
                  bgeu         s6, t0, 35f
                  addi         s6, t2, 1321
                  bge          a0, t5, 38f
                  c.addw       s1, s1
                  sltiu        a2, a5, 521
                  div          s2, s0, a6
                  c.or         a3, s0
                  mulh         a0, a2, zero
                  c.subw       s0, a5
                  mulhu        s3, a7, s9
33:               beq          s6, s0, 52f
                  addiw        s8, a0, 534
35:               slti         s5, t6, 1993
                  add          s6, s1, s2
                  mulh         t1, a2, a1
38:               c.bnez       a4, 50f
                  c.slli       s5, 9
                  c.li         s10, -1
                  sltu         gp, tp, gp
                  subw         s1, s6, t1
                  sll          s9, a2, s5
                  c.subw       a5, s1
                  c.addi4spn   s0, sp, 400
                  c.or         s1, a2
                  bgeu         a5, s3, 58f
                  divu         t1, t2, s11
                  c.slli       s6, 27
50:               c.and        s0, a0
                  c.addw       a3, a2
52:               slti         sp, s7, 159
                  c.subw       a5, a5
                  remuw        t4, s10, a2
                  auipc        s10, 310838
                  addiw        a0, sp, 1384
                  c.or         a4, a3
58:               sll          s2, t6, t1
                  la           s9, sub_1
                  addi         s9, s9, -293
                  c.srli       a4, 3
                  mulw         t1, s9, a5
                  bne          a3, t4, main_j1 #branch to jump instr
                  rem          s0, s0, t3
                  c.addw       s1, a1
                  srliw        s3, a4, 3
main_j1:          jalr         ra, s9, 293 #jump main -> sub_1
                  sltiu        ra, s8, -1286
                  mulhsu       s2, t0, a4
                  xori         a6, s10, 1254
                  c.mv         s4, s5
                  blt          s1, s2, 67f
                  sraiw        a3, t4, 26
                  sllw         s4, sp, t1
                  c.add        ra, s2
67:               c.sub        s0, s1
                  mulh         t3, a6, tp
                  c.add        gp, a5
                  srl          s1, s3, s2
                  slt          t1, t6, s3
                  xor          s1, zero, s8
                  sltiu        zero, s7, 175
                  c.addi       t3, 12
                  c.sub        s0, s1
                  c.slli       s3, 2
                  bltu         s0, s4, 97f
                  c.addw       a3, s0
                  c.andi       a3, -1
                  c.xor        a4, a4
                  c.srli       a5, 27
                  remw         a6, a4, a3
                  slt          sp, a6, a1
                  sraiw        a4, s1, 2
                  sraiw        zero, s7, 0
                  c.subw       a3, a3
                  c.addiw      s6, 20
                  srlw         s2, s6, gp
                  c.sub        a3, a4
                  and          t6, s5, tp
                  c.srli       s1, 3
                  blt          s6, s4, 100f
                  mulw         a5, s10, t6
                  c.nop
                  mulhu        s4, s2, a6
                  mulhsu       s9, t5, s8
97:               remu         s9, sp, s2
                  mulhsu       s0, t3, a4
                  remuw        t0, a2, t6
100:              slti         s3, t3, 1349
                  c.sub        a4, a0
                  c.addi4spn   s1, sp, 656
                  remw         s8, a3, a3
                  slli         s5, a3, 63
                  slti         gp, a1, -821
                  c.nop
                  c.xor        a4, s1
                  c.or         a2, a3
                  srl          t1, s5, t6
                  nop
                  c.and        a5, a1
                  c.beqz       s0, 121f
                  c.addi16sp   sp, 256
                  rem          s0, t0, s1
                  slt          s3, t4, t3
                  mulw         s10, ra, a1
                  xor          a6, t6, a3
                  sub          s11, s7, sp
                  mulw         s2, s9, t4
                  c.lui        s4, 7
121:              sraiw        a6, a1, 10
                  sraiw        t6, t2, 8
                  or           s0, s5, a3
                  nop
                  c.slli       a0, 31
                  auipc        s0, 67489
                  mulh         gp, s1, a3
                  c.nop
                  c.addi4spn   s0, sp, 1008
                  c.bnez       a3, 133f
                  blt          t5, ra, 133f
                  slli         t2, s8, 24
133:              remu         a3, tp, s4
                  la x23, test_done
                  jalr x0, x23, 0
test_done:        
                  li gp, 1
                  ecall
sub_2:            addi         tp, tp, -56
                  rem          a7, a7, t1
                  sd           ra, 8(tp)
                  subw         s9, a5, t6
                  sraiw        s10, a1, 25
                  rem          a0, s1, sp
sub_2_8:          jal          ra, 28f
0:                c.j          24f
1:                c.j          9f
2:                jal          ra, 1b
3:                jal          t5, 10f
4:                c.j          16f
5:                jal          ra, 15f
6:                jal          ra, 11f
7:                jal          ra, 0b
8:                c.j          17f
9:                c.j          30f
10:               c.j          26f
11:               c.j          27f
12:               c.j          23f
13:               jal          ra, 6b
14:               jal          ra, 2b
15:               jal          ra, 29f
16:               jal          ra, 18f
17:               jal          t1, 19f
18:               c.j          13b
19:               jal          t6, 22f
20:               c.j          5b
21:               jal          ra, 7b
22:               jal          a6, 3b
23:               c.j          4b
24:               c.j          20b
25:               jal          ra, 12b
26:               c.j          21b
27:               c.j          14b
28:               c.j          8b
29:               c.j          25b
30:               slt          ra, zero, a6
sub_2_10:         jal          ra, 15f
0:                c.j          12f
1:                jal          t1, 14f
2:                jal          s6, 7f
3:                jal          ra, 21f
4:                jal          ra, 20f
5:                c.j          4b
6:                c.j          10f
7:                c.j          18f
8:                c.j          6b
9:                c.j          19f
10:               c.j          9b
11:               c.j          0b
12:               jal          ra, 3b
13:               c.j          17f
14:               c.j          2b
15:               jal          ra, 1b
16:               c.j          13b
17:               c.j          8b
18:               jal          a7, 5b
19:               jal          ra, 11b
20:               c.j          16b
21:               c.li         a5, -1
sub_2_12:         jal          ra, 12f
0:                jal          ra, 1f
1:                jal          t1, 3f
2:                jal          ra, 7f
3:                jal          ra, 8f
4:                c.j          21f
5:                jal          sp, 4b
6:                jal          ra, 22f
7:                c.j          16f
8:                c.j          14f
9:                c.j          18f
10:               jal          t3, 6b
11:               c.j          19f
12:               c.j          13f
13:               c.j          20f
14:               jal          ra, 23f
15:               jal          ra, 2b
16:               jal          ra, 9b
17:               jal          sp, 5b
18:               jal          ra, 0b
19:               jal          ra, 10b
20:               c.j          17b
21:               c.j          11b
22:               jal          ra, 15b
23:               c.addi       a7, -1
sub_2_21:         jal          ra, 18f
0:                jal          ra, 19f
1:                jal          a5, 28f
2:                jal          ra, 6f
3:                c.j          20f
4:                jal          ra, 12f
5:                c.j          15f
6:                jal          ra, 22f
7:                jal          t5, 14f
8:                c.j          29f
9:                jal          gp, 7b
10:               jal          t1, 26f
11:               c.j          17f
12:               c.j          23f
13:               c.j          4b
14:               c.j          16f
15:               c.j          24f
16:               jal          ra, 25f
17:               c.j          21f
18:               jal          t1, 11b
19:               jal          t1, 1b
20:               c.j          5b
21:               jal          t0, 2b
22:               jal          t1, 0b
23:               c.j          3b
24:               jal          ra, 9b
25:               c.j          8b
26:               c.j          13b
27:               c.j          10b
28:               jal          ra, 27b
29:               xor          t5, a3, a5
sub_2_14:         jal          ra, 15f
0:                jal          t1, 4f
1:                jal          a3, 7f
2:                jal          gp, 13f
3:                jal          s0, 12f
4:                c.j          5f
5:                jal          ra, 14f
6:                c.j          8f
7:                c.j          3b
8:                jal          ra, 2b
9:                c.j          10f
10:               jal          ra, 0b
11:               jal          t0, 16f
12:               jal          ra, 11b
13:               c.j          9b
14:               jal          ra, 1b
15:               c.j          6b
16:               c.addi16sp   sp, -16
sub_2_15:         jal          ra, 3f
0:                c.j          7f
1:                jal          t0, 16f
2:                jal          ra, 8f
3:                c.j          15f
4:                jal          gp, 1b
5:                c.j          11f
6:                c.j          4b
7:                jal          t0, 20f
8:                jal          ra, 5b
9:                c.j          14f
10:               c.j          2b
11:               c.j          18f
12:               jal          ra, 13f
13:               c.j          9b
14:               c.j          19f
15:               jal          t1, 12b
16:               c.j          17f
17:               c.j          10b
18:               c.j          0b
19:               jal          ra, 6b
20:               jal          ra, 21f
21:               remu         s5, t6, s7
sub_2_28:         jal          ra, 14f
0:                jal          ra, 18f
1:                jal          ra, 2f
2:                jal          ra, 16f
3:                jal          s0, 7f
4:                jal          s5, 1b
5:                jal          ra, 17f
6:                c.j          8f
7:                jal          ra, 10f
8:                c.j          3b
9:                jal          t0, 15f
10:               jal          ra, 11f
11:               c.j          12f
12:               jal          s2, 13f
13:               jal          t1, 0b
14:               jal          t2, 5b
15:               jal          s6, 4b
16:               c.j          6b
17:               c.j          9b
18:               subw         zero, tp, s0
sub_2_17:         jal          ra, 9f
0:                c.j          18f
1:                jal          ra, 15f
2:                c.j          19f
3:                c.j          10f
4:                c.j          16f
5:                c.j          3b
6:                jal          s8, 27f
7:                jal          t4, 14f
8:                jal          s1, 17f
9:                c.j          8b
10:               c.j          23f
11:               c.j          12f
12:               jal          sp, 20f
13:               jal          t1, 11b
14:               c.j          4b
15:               jal          t1, 0b
16:               c.j          2b
17:               jal          ra, 22f
18:               jal          t1, 6b
19:               jal          ra, 24f
20:               c.j          26f
21:               jal          s3, 7b
22:               c.j          25f
23:               c.j          1b
24:               jal          ra, 5b
25:               jal          t1, 13b
26:               jal          t1, 21b
27:               c.addi       s5, -1
sub_2_27:         jal          ra, 27f
0:                c.j          24f
1:                c.j          20f
2:                jal          ra, 29f
3:                c.j          12f
4:                c.j          9f
5:                c.j          21f
6:                c.j          28f
7:                jal          t1, 17f
8:                jal          sp, 2b
9:                c.j          5b
10:               c.j          1b
11:               c.j          14f
12:               c.j          13f
13:               jal          ra, 30f
14:               c.j          10b
15:               c.j          19f
16:               c.j          3b
17:               jal          ra, 25f
18:               c.j          0b
19:               c.j          16b
20:               jal          t1, 4b
21:               c.j          15b
22:               jal          ra, 26f
23:               c.j          22b
24:               c.j          11b
25:               jal          t1, 23b
26:               c.j          6b
27:               c.j          7b
28:               c.j          8b
29:               c.j          18b
30:               sllw         t4, zero, ra
sub_2_24:         jal          ra, 26f
0:                jal          s1, 21f
1:                c.j          15f
2:                c.j          7f
3:                c.j          28f
4:                jal          s5, 20f
5:                jal          ra, 16f
6:                jal          a5, 4b
7:                jal          ra, 5b
8:                c.j          24f
9:                jal          t4, 29f
10:               jal          s10, 22f
11:               c.j          17f
12:               c.j          1b
13:               jal          t0, 11b
14:               jal          ra, 23f
15:               jal          t6, 2b
16:               jal          ra, 3b
17:               jal          ra, 18f
18:               jal          ra, 25f
19:               jal          ra, 14b
20:               c.j          8b
21:               c.j          19b
22:               c.j          12b
23:               c.j          6b
24:               jal          ra, 27f
25:               jal          t1, 0b
26:               c.j          13b
27:               jal          t1, 10b
28:               c.j          9b
29:               addi         s2, s8, 1256
sub_2_23:         jal          ra, 3f
0:                c.j          16f
1:                c.j          12f
2:                jal          ra, 0b
3:                jal          ra, 1b
4:                jal          ra, 13f
5:                jal          ra, 10f
6:                jal          ra, 2b
7:                c.j          8f
8:                c.j          15f
9:                jal          s9, 5b
10:               c.j          11f
11:               c.j          14f
12:               jal          a6, 7b
13:               c.j          6b
14:               c.j          4b
15:               jal          ra, 9b
16:               c.mv         s5, s10
sub_2_9:          jal          ra, 4f
0:                c.j          9f
1:                c.j          3f
2:                jal          ra, 11f
3:                c.j          5f
4:                c.j          1b
5:                jal          ra, 10f
6:                jal          a7, 8f
7:                c.j          12f
8:                c.j          7b
9:                jal          t3, 6b
10:               jal          t1, 2b
11:               jal          ra, 0b
12:               sraiw        t1, a4, 9
sub_2_26:         jal          ra, 16f
0:                c.j          13f
1:                jal          t5, 4f
2:                c.j          14f
3:                c.j          6f
4:                jal          t0, 17f
5:                c.j          15f
6:                c.j          0b
7:                jal          ra, 10f
8:                c.j          5b
9:                c.j          11f
10:               jal          t1, 1b
11:               c.j          7b
12:               c.j          3b
13:               jal          ra, 2b
14:               jal          t1, 9b
15:               jal          ra, 12b
16:               c.j          8b
17:               srai         sp, s1, 8
sub_2_1:          jal          ra, 2f
0:                c.j          5f
1:                jal          gp, 7f
2:                jal          ra, 0b
3:                jal          t1, 4f
4:                jal          s3, 10f
5:                c.j          1b
6:                jal          ra, 8f
7:                jal          ra, 9f
8:                c.j          11f
9:                c.j          3b
10:               c.j          6b
11:               and          a6, a7, s1
sub_2_4:          jal          ra, 12f
0:                c.j          13f
1:                c.j          10f
2:                c.j          1b
3:                jal          ra, 5f
4:                jal          ra, 9f
5:                c.j          19f
6:                c.j          21f
7:                c.j          6b
8:                jal          ra, 2b
9:                jal          ra, 22f
10:               jal          ra, 15f
11:               jal          t0, 18f
12:               c.j          7b
13:               c.j          16f
14:               jal          ra, 3b
15:               c.j          11b
16:               jal          t1, 8b
17:               jal          t1, 14b
18:               c.j          20f
19:               jal          t6, 0b
20:               jal          ra, 4b
21:               jal          a2, 17b
22:               c.addi16sp   sp, -16
sub_2_22:         jal          ra, 11f
0:                jal          t1, 7f
1:                c.j          9f
2:                jal          t1, 4f
3:                c.j          2b
4:                jal          ra, 0b
5:                c.j          16f
6:                jal          ra, 17f
7:                c.j          15f
8:                c.j          19f
9:                jal          t1, 6b
10:               c.j          3b
11:               jal          s6, 14f
12:               c.j          10b
13:               c.j          12b
14:               jal          t1, 5b
15:               c.j          18f
16:               c.j          13b
17:               jal          t1, 8b
18:               c.j          1b
19:               div          s5, ra, sp
sub_2_20:         jal          ra, 5f
0:                c.j          7f
1:                jal          s0, 2f
2:                c.j          16f
3:                jal          ra, 26f
4:                c.j          0b
5:                c.j          27f
6:                jal          ra, 12f
7:                c.j          20f
8:                c.j          1b
9:                c.j          24f
10:               c.j          4b
11:               c.j          21f
12:               jal          ra, 28f
13:               jal          ra, 3b
14:               jal          t1, 19f
15:               jal          ra, 6b
16:               jal          ra, 22f
17:               jal          ra, 11b
18:               jal          ra, 25f
19:               jal          ra, 9b
20:               c.j          17b
21:               c.j          13b
22:               c.j          14b
23:               c.j          8b
24:               c.j          18b
25:               jal          ra, 15b
26:               c.j          23b
27:               c.j          10b
28:               slti         s5, t1, 326
sub_2_25:         jal          ra, 8f
0:                jal          s5, 9f
1:                c.j          15f
2:                c.j          10f
3:                c.j          4f
4:                jal          t1, 0b
5:                jal          sp, 2b
6:                jal          t1, 5b
7:                jal          t1, 11f
8:                c.j          3b
9:                jal          t1, 12f
10:               jal          ra, 1b
11:               jal          ra, 14f
12:               c.j          13f
13:               c.j          7b
14:               c.j          6b
15:               c.slli       a5, 25
sub_2_6:          jal          ra, 12f
0:                jal          ra, 7f
1:                c.j          20f
2:                c.j          14f
3:                c.j          15f
4:                c.j          2b
5:                jal          t6, 4b
6:                jal          t1, 3b
7:                c.j          8f
8:                c.j          22f
9:                jal          t1, 10f
10:               c.j          28f
11:               c.j          21f
12:               c.j          19f
13:               jal          ra, 29f
14:               jal          t1, 0b
15:               c.j          23f
16:               c.j          6b
17:               jal          t1, 27f
18:               jal          t1, 1b
19:               c.j          26f
20:               c.j          11b
21:               c.j          9b
22:               jal          ra, 25f
23:               jal          ra, 18b
24:               c.j          5b
25:               jal          ra, 13b
26:               c.j          16b
27:               c.j          24b
28:               jal          ra, 17b
29:               slt          a5, t2, a5
sub_2_19:         jal          ra, 14f
0:                jal          ra, 2f
1:                jal          s2, 6f
2:                c.j          25f
3:                jal          a2, 5f
4:                c.j          12f
5:                c.j          22f
6:                jal          ra, 27f
7:                jal          ra, 16f
8:                c.j          19f
9:                jal          ra, 20f
10:               jal          t1, 11f
11:               c.j          13f
12:               jal          ra, 0b
13:               c.j          1b
14:               c.j          24f
15:               jal          t6, 28f
16:               c.j          23f
17:               jal          ra, 10b
18:               c.j          21f
19:               c.j          9b
20:               jal          t1, 18b
21:               c.j          15b
22:               jal          gp, 4b
23:               jal          ra, 26f
24:               c.j          7b
25:               jal          t1, 8b
26:               c.j          17b
27:               jal          ra, 3b
28:               c.srli       a2, 11
sub_2_7:          jal          ra, 12f
0:                c.j          14f
1:                jal          ra, 5f
2:                c.j          0b
3:                c.j          10f
4:                c.j          15f
5:                c.j          16f
6:                jal          ra, 1b
7:                jal          ra, 4b
8:                c.j          7b
9:                jal          s0, 13f
10:               jal          ra, 11f
11:               c.j          6b
12:               c.j          8b
13:               c.j          18f
14:               c.j          17f
15:               c.j          2b
16:               c.j          9b
17:               jal          ra, 3b
18:               c.addi       s6, 18
sub_2_5:          jal          ra, 5f
0:                jal          sp, 3f
1:                c.j          4f
2:                c.j          6f
3:                c.j          9f
4:                jal          ra, 0b
5:                c.j          2b
6:                jal          sp, 8f
7:                jal          ra, 1b
8:                jal          ra, 7b
9:                c.j          10f
10:               c.addw       a3, a1
sub_2_2:          jal          ra, 5f
0:                jal          ra, 8f
1:                c.j          0b
2:                jal          t1, 1b
3:                jal          t1, 6f
4:                c.j          14f
5:                c.j          13f
6:                c.j          7f
7:                c.j          15f
8:                jal          ra, 10f
9:                jal          ra, 19f
10:               c.j          20f
11:               c.j          9b
12:               c.j          2b
13:               c.j          18f
14:               c.j          11b
15:               c.j          12b
16:               c.j          4b
17:               jal          a7, 3b
18:               c.j          16b
19:               jal          ra, 17b
20:               rem          a2, s9, t3
sub_2_3:          jal          ra, 5f
0:                jal          t1, 19f
1:                c.j          2f
2:                jal          ra, 10f
3:                jal          ra, 6f
4:                c.j          25f
5:                jal          t1, 8f
6:                c.j          14f
7:                c.j          18f
8:                c.j          0b
9:                c.j          29f
10:               jal          gp, 16f
11:               c.j          24f
12:               c.j          21f
13:               c.j          7b
14:               c.j          4b
15:               jal          s8, 27f
16:               jal          s1, 20f
17:               c.j          15b
18:               jal          t1, 22f
19:               jal          t1, 17b
20:               c.j          23f
21:               c.j          1b
22:               c.j          26f
23:               jal          ra, 11b
24:               c.j          9b
25:               jal          ra, 12b
26:               jal          t1, 3b
27:               jal          s6, 28f
28:               jal          gp, 13b
29:               c.srli       s0, 6
sub_2_11:         jal          ra, 7f
0:                jal          s6, 4f
1:                jal          s9, 5f
2:                jal          ra, 6f
3:                c.j          1b
4:                c.j          9f
5:                jal          ra, 8f
6:                c.j          3b
7:                jal          ra, 0b
8:                jal          ra, 10f
9:                jal          ra, 2b
10:               c.j          11f
11:               sraiw        s9, a6, 6
                  xori         t1, a4, 363
                  addw         a5, t2, s9
                  divu         s1, ra, ra
                  divw         gp, a3, a2
                  c.nop
                  c.lui        t2, 18
                  auipc        a3, 535357
                  or           t3, sp, a5
                  subw         a4, gp, s1
                  sub          a0, s7, a7
                  srl          t2, s10, a3
                  c.addw       a5, a3
                  c.andi       s0, 1
                  xori         s6, s0, 148
                  divuw        t6, s9, t1
                  mul          a3, s4, s7
                  c.sub        a2, a3
                  bgeu         a0, s4, 35f
                  nop
                  c.beqz       a0, 24f
                  mulhsu       s11, a2, t3
                  remu         a4, s6, t5
                  xor          t4, tp, a0
                  bgeu         sp, t5, 37f
24:               c.mv         s2, t0
                  slt          a6, s7, a7
                  c.addi4spn   a5, sp, 960
                  c.bnez       a5, 37f
                  mulh         s4, t1, a5
                  bne          a5, t4, 30f
30:               c.addiw      t0, -1
                  bltu         a5, tp, 39f
                  divuw        s11, s11, s11
                  c.sub        a4, a5
                  c.subw       a0, a5
35:               slliw        t6, t3, 27
                  remu         zero, t0, a5
37:               add          s10, t3, a7
                  remu         gp, t4, a0
39:               slti         s0, a5, 1985
                  sllw         s1, s0, a3
                  slti         s1, s5, 1914
                  c.srli       a0, 28
                  blt          zero, gp, 57f
                  c.mv         sp, a7
                  andi         ra, t2, -704
                  slli         s1, s3, 33
                  c.addi4spn   a4, sp, 720
                  bge          a4, sp, 63f
                  slli         s10, s10, 13
                  ori          t5, t5, 400
                  auipc        t2, 142735
                  rem          a5, s7, a1
                  c.addw       a5, s1
                  bltu         s8, s5, 66f
                  nop
                  andi         t3, tp, -1596
57:               srai         a4, a5, 47
                  slti         a3, t1, 1262
                  addiw        t2, t0, -154
                  c.andi       a5, -1
                  addiw        t0, s1, 1915
                  sltu         a3, s3, a4
63:               c.addi       s5, -1
                  c.mv         s6, a1
                  sllw         zero, t3, a7
66:               c.slli       s8, 15
                  mulh         t6, sp, s4
                  srl          s6, s11, a3
                  sll          s2, a4, a7
                  srlw         a0, t1, s7
                  mulhsu       zero, gp, s2
                  nop
                  c.li         t3, -1
                  c.beqz       a5, 87f
                  divuw        s8, s7, s3
                  c.bnez       a4, 94f
                  sllw         a0, t3, ra
                  srli         t5, s0, 56
                  c.li         t0, -1
                  c.nop
                  mulh         t1, a4, s4
                  sltu         s4, a4, t1
                  srli         s10, s7, 63
                  c.sub        a5, s1
                  c.li         sp, 26
                  rem          s3, s10, t2
87:               c.add        t3, t5
                  andi         t1, s11, 1252
                  bne          ra, s1, 106f
                  c.addi4spn   s0, sp, 848
                  c.addw       a4, a2
                  sll          sp, a4, a6
                  bne          sp, t1, 94f
94:               c.sub        a3, a4
                  mul          s8, s2, a1
                  auipc        a3, 67754
sub_2_18:         jal          ra, 6f
0:                c.j          5f
1:                c.j          3f
2:                jal          t1, 12f
3:                c.j          11f
4:                c.j          9f
5:                c.j          1b
6:                c.j          4b
7:                c.j          13f
8:                jal          t1, 7b
9:                jal          t6, 0b
10:               jal          ra, 8b
11:               jal          t1, 2b
12:               jal          t1, 10b
13:               divw         s5, a3, t1
                  nop
                  mulh         s2, t4, t0
                  slli         t5, sp, 21
                  slli         a7, zero, 32
                  slt          s3, ra, s7
                  or           t5, a3, s10
                  rem          gp, a5, s2
                  c.mv         gp, a1
                  c.xor        a3, a4
106:              c.addi       a2, -1
                  c.srai       a0, 15
                  srl          t5, gp, a5
                  addiw        a5, sp, 572
                  c.lui        t6, 30
                  c.sub        a3, a1
                  c.add        s8, a5
                  sll          s2, s4, a5
                  beq          a5, zero, 130f
                  or           s2, t2, s0
                  sra          sp, s1, a6
                  div          s10, s4, s4
                  lui          a4, 677459
                  c.addi4spn   a2, sp, 64
                  c.srai       a4, 31
                  sra          t6, s0, ra
                  slli         s5, a1, 25
                  addw         sp, t2, a0
                  sraiw        s1, t2, 9
                  div          a7, s1, s6
                  srl          a0, t3, sp
                  addw         s6, s8, ra
                  slli         s6, t4, 53
                  subw         s6, s8, t0
130:              c.bnez       a4, 138f
                  remu         s9, t0, s6
                  c.srli       a4, 21
                  remu         a5, a6, s5
                  c.and        s1, a4
                  divw         t0, t6, t6
                  bltu         ra, s2, 144f
                  srl          s6, t5, a2
138:              c.add        ra, a6
                  c.addw       a5, a0
                  mulhu        a6, t0, t1
                  subw         t4, s9, s0
                  beq          a2, a3, 145f
                  c.addw       a3, a4
144:              c.beqz       a0, 154f
145:              bltu         s0, s3, 155f
                  nop
                  c.li         s5, -1
                  sltiu        t0, t6, 1321
                  c.beqz       a3, 160f
                  c.mv         t1, a7
                  srliw        t3, t5, 17
                  sllw         a4, t4, s4
                  mul          t6, s1, s7
154:              subw         t6, s1, s1
155:              sll          a0, s3, t6
                  ori          s2, a5, -1946
                  c.addiw      s9, 6
                  remw         s1, a6, a5
                  mulw         t6, t3, a2
160:              beq          t3, s11, 165f
                  mulhsu       ra, a3, s7
                  sll          s1, t5, t5
                  c.mv         s5, s5
                  andi         t2, a2, 227
165:              bgeu         a5, s9, 171f
                  sraiw        t1, t0, 24
                  srlw         t1, t0, a3
                  srai         t2, a1, 24
                  c.andi       a3, -1
                  sra          s11, s2, a6
171:              c.srai       a3, 19
                  bne          t1, ra, 184f
                  addi         zero, t3, -410
                  c.mv         a7, s3
                  xori         zero, t1, -1851
                  sraiw        s5, s4, 23
                  rem          sp, a4, t4
                  c.beqz       a0, 182f
                  blt          s5, s10, 181f
                  c.addi       t4, 22
181:              addw         a3, a1, s4
182:              sll          s11, t6, s9
                  mulhu        s3, a1, zero
184:              andi         a2, t5, -1149
                  c.addi16sp   sp, 496
                  bge          s4, t2, 206f
                  bge          a5, t3, 190f
                  add          sp, a4, t0
                  add          zero, t6, s2
190:              c.subw       a4, a4
                  remuw        a6, s10, t0
                  remw         a6, a5, a5
                  mul          s0, s0, a7
                  c.li         s10, -1
                  c.sub        a3, a0
                  div          s1, s2, a5
                  sltu         s4, t1, s11
                  c.mv         s10, t6
                  blt          a6, a5, 210f
                  addw         a7, a2, t2
                  remw         a7, s6, s3
                  c.addi4spn   s1, sp, 400
                  c.addi4spn   a2, sp, 320
                  c.subw       a5, s1
                  auipc        ra, 649405
206:              c.addw       s1, a0
                  addw         a3, s5, t1
                  sraiw        a3, s9, 22
                  c.srai       a3, 21
210:              divuw        s0, t3, s10
                  slti         s9, s7, 19
                  bltu         s1, t6, 222f
                  rem          t5, a2, s2
                  c.addi4spn   s0, sp, 752
                  c.and        a2, a1
                  c.beqz       s0, 230f
                  sub          t2, a6, a7
                  c.nop
                  nop
                  slti         t5, a6, -1686
                  srai         s9, s10, 48
222:              sll          a3, s8, a5
                  c.andi       a0, 3
                  srliw        a2, a3, 29
                  blt          s5, s7, 230f
                  c.and        s1, a5
                  c.addi       s0, 26
                  c.lui        s9, 28
                  sraiw        a0, t4, 13
230:              bgeu         zero, s6, 242f
                  mul          s10, t3, t4
                  c.bnez       s0, 237f
                  divuw        a6, tp, s6
                  ori          t4, gp, 1941
                  c.addw       s1, a3
                  c.nop
237:              c.li         ra, -1
                  blt          a2, s8, 252f
                  divw         t2, a1, s1
                  c.sub        s0, a1
                  c.add        s4, ra
242:              slti         a7, a0, -283
                  c.addi4spn   a4, sp, 48
                  srai         t0, s1, 28
                  bne          zero, s6, 258f
                  c.mv         s10, a0
                  bge          t5, s6, 265f
                  c.bnez       a3, 249f
249:              or           t3, s10, s5
                  c.srai       a0, 31
                  divu         a4, tp, t3
252:              slli         t2, s6, 54
                  ori          a0, gp, 88
                  slli         t2, s10, 1
                  mul          s4, s3, a2
                  sltu         a0, s8, a3
                  c.addw       a3, a4
258:              addiw        a2, gp, 1514
                  xor          t6, s10, s4
                  mul          t2, s6, s2
                  sltiu        s9, sp, -1537
                  c.slli       s4, 28
                  xor          a0, s10, a5
                  nop
265:              xor          a2, s2, t3
                  divu         s3, s10, s11
                  xor          s10, s0, s5
                  or           s1, s2, t5
                  c.andi       a0, 17
                  mulh         a7, a5, t1
                  c.nop
                  slliw        t4, gp, 24
                  c.andi       a3, -1
                  c.beqz       a5, 290f
                  addiw        t0, t4, 351
                  remuw        sp, sp, t5
                  and          ra, s5, ra
                  c.addw       a5, a2
                  addw         s6, gp, gp
                  beq          s5, s11, 294f
                  slli         t4, a3, 9
                  blt          s10, tp, 285f
                  sub          t2, a6, a2
                  remuw        s3, s5, s2
285:              rem          s9, a2, s9
                  mulh         s8, t2, s0
                  sll          gp, a4, a2
                  sra          s5, a4, a4
                  rem          sp, s8, a4
290:              c.slli       gp, 2
                  srli         t5, tp, 34
                  c.li         t3, -1
                  sraiw        s8, t0, 31
294:              sub          zero, s7, a5
                  c.addi4spn   a3, sp, 192
                  slli         s10, s1, 16
                  or           a6, s1, t4
                  slliw        ra, t2, 19
                  c.sub        a5, a4
                  divw         s2, s7, a7
                  c.or         a4, a0
                  remw         t5, s11, zero
                  c.lui        s11, 14
                  mulw         t4, s9, t2
                  remuw        t6, a4, a6
                  c.beqz       a5, 310f
                  mulhu        a2, a1, t1
                  addiw        t2, s11, -975
                  lui          t3, 264357
310:              c.and        a0, a0
                  c.addi16sp   sp, 96
                  bne          s11, a3, 323f
                  remw         ra, a6, zero
                  sltu         s4, tp, s10
                  c.add        s5, t3
                  sraw         t1, t5, s5
                  div          s5, s6, a3
                  srli         t4, a2, 63
                  remuw        s1, a2, a2
                  sllw         gp, ra, a4
                  rem          t1, sp, sp
                  slt          s4, s8, s2
323:              mulhu        s8, t5, sp
                  sub          s5, t3, t5
                  addiw        sp, tp, 212
                  addw         s10, t4, t6
                  sub          sp, zero, tp
                  slliw        t4, s6, 20
                  c.srli       a0, 5
                  rem          s8, s1, a4
                  c.and        s0, a4
                  sub          t1, tp, s1
                  slli         a6, t6, 54
                  nop
                  c.addw       a3, a4
                  sraiw        s8, t4, 4
                  mulhu        a6, tp, a6
                  bltu         s0, t2, 346f
                  addiw        s11, a4, 1117
                  ori          gp, s5, 1551
                  c.bnez       a4, 355f
                  auipc        a7, 339400
                  slti         sp, tp, 560
                  rem          s10, t1, a0
                  mulw         t4, s0, zero
346:              bge          s10, a5, 356f
                  c.addw       a4, a0
                  bgeu         a6, s11, 359f
                  beq          s2, t3, 352f
                  addiw        s9, s1, -1580
                  c.addi4spn   a0, sp, 848
352:              mulh         a6, a2, sp
                  auipc        gp, 603951
                  srai         s2, s10, 8
355:              c.addiw      t6, -1
356:              c.sub        s1, s0
                  c.li         s6, -1
                  rem          s4, a1, a0
359:              addw         s4, t5, a3
                  xor          sp, zero, tp
                  slliw        sp, t5, 29
                  c.xor        a5, a3
                  srai         t1, t4, 31
                  blt          a7, s6, 372f
                  remuw        t1, s6, t0
                  bne          ra, a2, 381f
                  add          gp, s2, s3
                  divw         zero, t2, a1
                  c.addi16sp   sp, -16
                  bgeu         a7, a4, 388f
                  bgeu         s7, s7, 388f
372:              sltu         s4, a3, t5
                  sltu         s3, t3, a3
                  c.addi4spn   a3, sp, 96
                  sub          s10, t5, s0
                  sraiw        s5, t0, 27
                  divuw        ra, s2, a7
                  nop
                  div          s3, t4, s0
                  and          t0, tp, tp
381:              xor          s5, t4, a1
                  sltu         t0, t6, s0
                  c.slli       t2, 11
                  sra          a5, t4, t1
                  sllw         sp, sp, s4
                  xori         t2, s0, 692
                  srai         t6, a0, 32
388:              c.srai       a5, 12
                  c.addi16sp   sp, -16
                  sraiw        a5, t1, 21
                  c.beqz       a4, 401f
                  slti         s9, t1, 618
                  c.xor        a3, a1
                  ori          a6, a4, 1442
                  slti         t1, s0, 1876
                  andi         t1, ra, -1625
                  remuw        t1, a5, a3
                  sltiu        s10, t5, -694
                  mulw         s0, t4, a1
                  c.li         a2, 3
401:              mul          s10, a4, s10
                  c.addi4spn   s1, sp, 240
                  xor          a5, a3, sp
                  c.andi       s1, 16
                  sraiw        s8, s1, 20
                  c.addi4spn   a3, sp, 144
                  subw         s11, s2, a4
                  c.srai       a3, 22
                  sra          sp, a0, a7
                  c.sub        a5, a5
                  addiw        s8, a5, 1785
                  c.addw       s1, a3
                  addi         a7, a2, -1438
                  c.addi4spn   s1, sp, 336
                  srl          s0, t1, s3
                  c.addi4spn   a4, sp, 1008
                  divw         s1, a4, s11
                  bgeu         s0, s11, 420f
                  sra          s11, a1, sp
420:              mulw         s2, gp, gp
                  srai         a7, tp, 50
                  sllw         t6, s5, ra
                  and          t4, a1, s9
                  c.subw       a3, s1
                  xori         t0, s10, -1317
                  andi         zero, s3, 1517
                  divw         a4, t5, s8
                  sll          a3, t0, a5
                  c.subw       a3, a5
                  c.sub        a5, a5
                  mulh         t6, t4, a4
                  divw         gp, ra, s5
                  addw         s11, a3, s9
                  remu         zero, zero, s6
                  ori          zero, sp, 1419
                  rem          t4, s1, zero
                  addiw        t4, a6, -1287
                  slli         t3, s1, 19
                  sll          s3, zero, a3
                  c.slli       t5, 18
                  divu         ra, t2, s2
                  sltu         s9, tp, t5
                  c.slli       gp, 2
                  srliw        t3, a1, 3
                  c.lui        ra, 3
                  sub          sp, a5, t5
                  sllw         s6, zero, zero
                  auipc        ra, 719360
                  blt          s6, a5, 461f
                  subw         s5, s0, t5
                  sra          t1, s1, t5
                  slti         s11, a6, 1660
                  c.addw       a3, a1
                  remw         s11, tp, t3
                  and          sp, ra, gp
                  subw         a5, a1, a4
                  sra          a7, s7, t6
                  c.srai       a2, 5
                  slt          zero, s9, a4
                  srl          a4, s2, gp
461:              srliw        s2, a7, 11
                  mul          s3, s4, t0
                  addi         t3, t5, -447
                  remw         s6, a5, t3
                  c.xor        a5, a0
                  add          t0, s6, t5
                  rem          a7, a4, a3
                  divw         s0, a3, ra
                  mul          s10, t6, s6
                  rem          s5, t6, a4
                  c.addi16sp   sp, -16
                  add          t1, a1, s11
                  c.srli       a4, 31
                  ori          t2, gp, -1436
                  c.slli       s0, 12
                  mulw         s9, t2, s1
                  srl          t1, zero, gp
                  andi         s10, s5, 456
                  divw         t4, tp, zero
                  mulhsu       s3, t2, s8
                  c.subw       a5, s1
                  beq          t0, sp, 492f
                  mulhsu       gp, tp, t2
                  c.srai       s0, 23
                  subw         s4, t0, s3
                  c.andi       a5, -1
                  c.addi       t6, 28
                  c.sub        s1, a4
                  c.bnez       a3, 490f
490:              c.addiw      t4, 28
                  mul          t3, a0, a5
492:              sllw         a7, t3, a0
                  divuw        t1, zero, t0
sub_2_0:          jal          ra, 19f
0:                jal          ra, 21f
1:                c.j          4f
2:                jal          sp, 14f
3:                c.j          13f
4:                jal          ra, 10f
5:                c.j          15f
6:                jal          ra, 17f
7:                c.j          20f
8:                jal          a0, 23f
9:                jal          s4, 1b
10:               c.j          6b
11:               jal          t1, 5b
12:               jal          ra, 3b
13:               jal          ra, 7b
14:               jal          t1, 9b
15:               c.j          22f
16:               c.j          12b
17:               c.j          18f
18:               c.j          0b
19:               c.j          2b
20:               c.j          11b
21:               c.j          16b
22:               jal          ra, 8b
23:               divw         t5, t4, s0
                  mulh         s8, a6, s11
                  xor          s1, s1, t3
                  remw         a2, a6, t2
                  or           s9, s7, s4
                  xori         a5, s3, -701
                  c.bnez       s0, 507f
                  c.xor        a4, a3
                  mulhu        sp, a0, s7
                  srliw        t6, s10, 18
                  mulh         a7, a2, t5
                  mulhsu       t3, t5, s1
                  bge          s9, t2, 511f
                  c.add        s2, a5
507:              mulh         s2, a5, s3
                  c.lui        s10, 28
                  and          s0, s1, gp
                  c.beqz       a2, 520f
511:              mulhsu       s3, sp, a0
                  beq          a6, ra, 532f
                  bne          t5, a0, 514f
514:              srlw         s0, a7, t2
                  srli         s3, a6, 4
                  c.sub        a2, a3
                  c.nop
                  addw         a5, a0, s11
                  ori          zero, a1, -780
520:              srli         s8, s4, 59
                  c.lui        a3, 16
                  and          a0, a5, a1
                  andi         t1, s8, 1369
                  andi         a0, s5, -771
                  c.beqz       a0, 539f
                  slliw        t5, t3, 5
                  or           a4, t2, s11
                  addiw        a5, s3, -405
                  andi         t2, s11, 957
                  c.add        a5, ra
                  addiw        s5, a4, 421
532:              c.nop
                  lui          t1, 694793
                  sltu         a7, s11, s10
                  c.addw       a2, s0
                  divuw        s1, t4, t0
                  sraw         s6, s4, t4
                  sll          t6, s5, t6
539:              slli         zero, s7, 59
                  add          a6, a5, t0
                  divw         ra, s11, s6
                  c.lui        s11, 26
                  blt          s1, s2, 548f
                  mulhu        t5, s7, tp
                  bgeu         a1, s0, 551f
                  remu         a2, t3, a0
                  c.subw       s1, a5
548:              c.srli       a4, 22
                  c.nop
                  remuw        s6, s9, a6
551:              sltu         gp, a6, t5
                  sraw         t2, s9, s5
                  c.addw       s0, a2
                  remw         a2, a1, t3
                  sltu         zero, t6, s10
                  c.srli       a4, 22
                  sraw         t3, s2, t2
                  sll          s8, s2, s9
                  ori          a0, a3, -1829
                  c.addiw      t1, -1
                  divu         t3, a5, s10
                  andi         s0, a1, 1746
                  c.addi4spn   a5, sp, 464
                  c.andi       s0, 4
                  c.add        t3, s10
                  beq          s6, s8, 574f
                  blt          s3, ra, 581f
                  c.andi       a5, -1
                  c.or         s0, a3
                  blt          s11, t4, 580f
                  bgeu         a3, t1, 573f
                  mul          s6, t0, s10
573:              c.srai       a3, 8
574:              slti         s1, zero, -64
                  bltu         tp, tp, 579f
                  c.li         t4, 31
                  mul          s11, t3, a1
                  sltu         t2, t3, s7
579:              xori         t0, s2, -2022
580:              srliw        s11, s1, 11
581:              slli         t6, s3, 60
                  slli         a0, tp, 18
                  divu         t2, t3, s11
                  mulhsu       a7, s3, s0
                  c.sub        a0, a3
                  c.or         a0, a0
                  divuw        t2, ra, t6
                  addw         s0, zero, t0
                  blt          a5, s3, 599f
                  slti         a4, zero, 300
                  c.bnez       a0, 608f
                  rem          t0, tp, a5
                  c.srli       s1, 31
                  sraiw        zero, a3, 21
                  c.addi4spn   s0, sp, 416
                  xor          a0, sp, s3
                  c.slli       t5, 28
                  c.addi16sp   sp, -16
599:              c.slli       s10, 16
                  c.srli       a4, 15
                  mulhsu       t4, t0, ra
                  c.addi       s11, -1
                  rem          s4, gp, sp
                  c.or         a3, s0
                  bne          gp, s9, 617f
                  add          t3, t5, a1
                  c.addi4spn   s1, sp, 16
608:              c.and        a5, a3
                  c.addi       s11, 24
                  slliw        ra, t5, 2
                  c.beqz       a5, 627f
                  c.beqz       a0, 615f
                  c.addi4spn   a3, sp, 288
                  divu         a2, t1, a4
615:              lui          a0, 864565
                  c.xor        s1, a3
617:              c.li         a7, -1
                  andi         t1, t4, -1161
                  c.subw       s0, a3
                  c.subw       s1, s1
                  remu         a6, ra, a4
                  c.or         a0, a0
                  c.addw       a5, a0
                  sra          s6, sp, zero
                  andi         s8, zero, -903
                  mulhu        s4, tp, ra
627:              and          s1, s0, a3
                  blt          s7, s5, 629f
629:              mulw         s10, s0, a5
                  xori         t2, a5, -668
                  bgeu         a7, a6, 644f
                  and          sp, sp, a3
                  subw         a4, s11, t5
                  divw         s5, t1, s9
                  mulhsu       a0, a5, t0
                  c.addiw      a3, 26
                  mulhsu       s1, a2, t2
                  c.bnez       a0, 646f
                  c.srai       s0, 19
                  sltiu        t4, a7, 719
                  bne          sp, t3, 656f
                  add          s11, a7, a0
                  sraiw        a3, s2, 26
644:              div          s6, a7, t4
                  c.andi       s0, 5
646:              srlw         sp, s11, a7
                  mul          zero, s6, zero
                  remu         a2, t1, t3
                  remuw        a5, t5, a7
                  c.addi       a2, -1
                  remw         a4, s5, s4
                  srli         sp, tp, 22
                  srli         ra, s3, 13
                  bgeu         s3, a3, 668f
                  nop
656:              addw         gp, a4, zero
                  sub          t3, s10, s1
                  divuw        a6, s4, s9
                  or           t1, s5, a5
                  remuw        s4, s7, gp
                  sll          t3, s6, a5
                  c.addi4spn   a2, sp, 144
                  slti         gp, zero, -163
                  sltu         t1, a7, s10
                  c.andi       a4, 25
                  slt          t2, t3, s1
                  c.nop
668:              srliw        a5, t6, 14
                  slli         t1, t3, 53
                  andi         t5, a3, -1876
                  lui          s8, 714501
                  srl          s0, s11, gp
                  c.lui        s8, 30
                  and          t2, a7, a0
                  c.addi16sp   sp, 432
                  c.and        a4, a5
                  srl          t4, sp, zero
                  c.nop
                  c.slli       a7, 18
                  andi         gp, t5, -1024
                  divuw        t6, a7, t2
                  xori         s9, t2, 507
                  blt          t0, sp, 691f
                  addw         t6, gp, t5
                  c.lui        s11, 24
                  mulhsu       a5, s0, s10
                  c.beqz       a4, 707f
                  rem          s10, ra, zero
                  addw         s9, gp, s8
                  bge          a4, a3, 702f
691:              sub          t3, a1, t5
                  mulhsu       s1, t5, t4
                  srl          a4, a0, a2
                  slli         s11, a6, 20
                  divu         a2, a3, s7
                  sltu         s9, t1, s9
                  c.nop
                  slliw        s1, ra, 28
                  slli         ra, a2, 61
                  bltu         tp, s2, 711f
                  sltiu        zero, ra, -1059
702:              blt          t1, a4, 707f
                  mulhu        sp, a4, sp
                  slt          t3, s4, s8
                  lui          a7, 386503
                  c.addw       a0, s1
707:              addw         t4, s8, a0
                  srliw        s11, zero, 25
                  c.lui        s4, 8
                  divw         t4, s5, s0
711:              sltu         s8, t4, a0
                  c.addw       a4, a0
                  c.andi       a0, -1
                  or           t2, a7, s5
                  andi         s1, t2, 1415
                  c.addw       a4, a0
                  nop
                  or           t6, s10, a6
                  c.li         a3, 30
                  subw         a2, gp, gp
                  sllw         t1, ra, t1
                  bgeu         s8, t3, 733f
                  c.or         a0, a0
                  c.slli       a7, 16
                  or           a4, zero, a5
                  remu         s5, t0, gp
                  sltiu        t4, s3, 765
                  c.addi       a4, 20
                  rem          t0, t5, s1
                  divu         t3, a2, s0
                  c.xor        a3, a3
                  c.xor        s0, s0
733:              div          s10, ra, a7
                  sraiw        s5, a4, 1
                  srlw         s2, t3, a3
                  c.srli       a4, 23
                  addw         a7, t4, t1
                  c.and        s1, s0
                  mulhsu       a7, s7, s4
                  c.lui        s4, 30
                  c.beqz       a3, 744f
                  bge          a4, a1, 752f
                  srliw        t0, s6, 6
744:              and          a0, s1, ra
                  c.addw       a0, a0
                  c.slli       s2, 26
                  sltiu        t4, tp, -1568
                  bge          a0, a2, 766f
                  c.lui        gp, 21
                  c.subw       s1, a2
                  divw         s11, zero, ra
752:              slti         s8, a5, 1174
                  andi         sp, s6, 1798
                  sraw         a4, s5, s1
                  c.xor        a5, a5
                  c.xor        a4, a4
                  rem          t2, t0, s10
                  remuw        a6, t6, s8
                  divw         s4, t0, a1
                  mulhu        a6, s2, s10
                  mulh         zero, t2, a0
                  auipc        gp, 323753
                  c.beqz       a3, 781f
                  c.lui        a3, 29
                  addiw        a5, t3, 510
766:              slt          s2, t3, a3
                  c.add        t4, a3
                  c.lui        t4, 18
                  c.srli       s1, 20
                  c.srai       a0, 9
                  lui          s9, 98442
                  c.srai       a3, 24
                  remw         t3, s5, ra
                  c.andi       s1, 24
                  xor          s8, s7, t2
                  c.beqz       s0, 786f
                  mulw         sp, a4, a6
                  bgeu         s1, a7, 786f
                  lui          gp, 886496
                  srl          s10, s6, t1
781:              sub          t2, gp, s9
                  nop
                  c.add        t5, t5
                  mulh         t2, a3, s3
                  c.nop
786:              c.andi       a4, 18
                  blt          a1, s4, 798f
                  mulhu        a7, s3, a3
                  c.xor        a3, a0
                  rem          t0, t0, t6
                  c.subw       a4, a5
                  addiw        a0, a2, -1462
                  sll          s8, s3, t4
                  c.addi       t6, -1
                  c.beqz       s0, 809f
                  bltu         a4, s5, 810f
                  c.beqz       a4, 812f
798:              srlw         s5, zero, s5
                  bltu         s8, a7, 804f
                  c.mv         ra, a5
                  lui          t4, 717106
                  sraiw        t3, a6, 2
                  sraw         a5, s11, t1
804:              c.subw       a4, a1
                  c.beqz       a2, 822f
                  remuw        zero, s0, s5
                  c.and        a4, a0
                  c.xor        a0, a3
809:              beq          s7, t3, 819f
810:              c.srai       a5, 7
                  or           a0, s5, s11
812:              addw         s5, t5, t2
                  sra          a4, s7, gp
                  srlw         a7, a5, a1
                  mulhu        t6, t2, a0
                  c.or         a4, a5
                  c.xor        a5, a0
                  and          a4, ra, s8
819:              xor          s10, s7, a0
                  xori         t0, a2, 1082
                  sllw         a4, a4, s9
822:              rem          s2, a7, s11
                  c.beqz       a3, 841f
                  blt          t4, t0, 832f
                  mulhsu       gp, a6, a2
                  div          a7, zero, s4
                  slti         s1, s10, 648
sub_2_16:         jal          ra, 0f
0:                c.j          4f
1:                c.j          8f
2:                jal          t1, 17f
3:                c.j          15f
4:                jal          ra, 18f
5:                c.j          1b
6:                jal          ra, 5b
7:                jal          s6, 9f
8:                c.j          3b
9:                c.j          12f
10:               jal          ra, 11f
11:               c.j          20f
12:               jal          ra, 22f
13:               c.j          6b
14:               c.j          13b
15:               c.j          2b
16:               c.j          10b
17:               jal          ra, 7b
18:               jal          ra, 21f
19:               c.j          14b
20:               jal          ra, 19b
21:               c.j          16b
22:               mulhsu       t3, t5, a4
                  sra          ra, ra, a0
                  addi         s10, zero, -1356
                  c.li         ra, 11
                  mulhu        t6, s10, a0
832:              lui          s6, 868320
                  andi         s11, t6, 377
                  sllw         a3, gp, t1
                  subw         s2, a1, t2
                  addw         ra, s10, s5
                  srli         t4, t2, 13
                  auipc        s11, 375405
                  mulw         a7, zero, a7
                  sra          s4, s4, s1
841:              c.addi16sp   sp, -16
                  mulw         t3, a1, zero
                  c.lui        t6, 18
                  slliw        t0, a1, 2
                  sltu         t4, t6, zero
                  c.and        a4, a2
                  remw         a0, s9, a7
                  c.add        gp, s2
                  addw         a6, a0, a0
                  bne          ra, ra, 862f
                  bne          a0, s4, 862f
                  nop
                  xor          a5, s4, t3
                  nop
                  srli         s4, s0, 26
                  srai         s8, s11, 9
                  xor          zero, s9, s8
                  mulh         t4, s0, a5
                  bge          t4, a1, 877f
                  blt          a4, s2, 873f
                  c.slli       t1, 27
862:              sub          s2, ra, s6
                  c.andi       s1, -1
                  ori          t1, tp, -1608
                  c.add        s5, sp
                  beq          a4, s0, 874f
                  addw         a0, a5, t6
                  add          s6, s0, a2
                  slti         sp, a5, -310
                  sltiu        sp, a2, 973
                  c.addi       t6, -1
                  add          s2, sp, s3
873:              divw         sp, s0, zero
874:              andi         a4, gp, -1419
                  remu         gp, a0, s11
                  blt          a5, a7, 886f
877:              srl          t0, s11, a0
                  c.and        a4, s1
                  andi         a6, gp, -549
                  c.addi4spn   s0, sp, 208
                  addi         zero, s5, 424
                  add          t6, s9, s4
                  add          s0, s8, s3
                  slt          s0, t2, s11
                  c.lui        s10, 19
886:              slliw        t2, ra, 14
                  c.bnez       a2, 899f
                  bge          s7, tp, 893f
                  bge          t2, t6, 905f
                  c.srai       a2, 22
                  remuw        s8, s1, gp
                  subw         s2, a1, s0
893:              blt          ra, s1, 896f
                  or           s0, t0, a3
                  andi         a5, s10, -2006
896:              c.add        sp, ra
                  c.slli       a4, 27
                  bge          s6, s3, 900f
sub_2_13:         jal          ra, 13f
0:                jal          ra, 6f
1:                c.j          7f
2:                jal          t1, 4f
3:                jal          a2, 12f
4:                jal          ra, 5f
5:                jal          gp, 9f
6:                jal          s6, 8f
7:                c.j          14f
8:                c.j          2b
9:                c.j          3b
10:               jal          s11, 17f
11:               c.j          0b
12:               c.j          10b
13:               jal          ra, 16f
14:               jal          s8, 11b
15:               c.j          1b
16:               c.j          15b
17:               slti         s9, a7, 674
899:              ori          ra, s2, -1529
900:              add          s8, t1, a4
                  c.srai       a4, 5
                  xori         a5, s5, -1591
                  sllw         t0, s2, a1
                  remuw        s6, t5, s8
905:              c.subw       s0, a4
                  bne          t4, tp, 920f
                  c.addi4spn   a4, sp, 208
                  mulhu        zero, s7, t4
                  nop
                  xori         zero, tp, -1775
                  rem          t2, s2, a2
                  mulw         t5, s10, t3
                  bltu         s9, sp, 923f
                  mulhsu       t2, s3, s3
                  mulhsu       a3, ra, t3
                  xori         s5, a1, 152
                  slti         a2, t6, 434
                  mul          s5, a5, a0
                  mulh         t2, tp, a5
920:              nop
                  sraw         s11, t5, s0
                  remw         a0, a5, t6
923:              addi         s10, t2, -1508
                  c.andi       a0, 1
                  sraiw        s1, t0, 21
                  slli         s10, t4, 49
                  c.and        a0, a5
                  sra          sp, s3, s7
                  c.li         s9, -1
                  slli         a6, a4, 15
                  add          a6, s2, a7
                  c.beqz       a0, 942f
                  slliw        s0, s3, 16
                  slliw        a6, a6, 3
                  nop
                  sraiw        t4, a5, 7
                  mulhu        s10, t1, ra
                  divw         t5, a4, t2
                  bltu         s11, s2, 959f
                  sllw         a0, s11, a3
                  mul          ra, s1, s10
942:              remuw        s2, a7, s3
                  c.addi16sp   sp, -16
                  mulhu        t5, t2, ra
                  mulhsu       s9, s3, gp
                  sltiu        a5, a5, 482
                  c.nop
                  srai         sp, sp, 38
                  subw         s10, s10, a0
                  c.beqz       a5, 951f
951:              srai         a5, a3, 21
                  sraw         a3, t6, s6
                  mulw         s9, s3, s11
                  auipc        s9, 659277
                  or           a0, s10, a2
                  c.addi4spn   a5, sp, 320
                  srai         gp, s4, 20
                  srai         t2, s3, 31
959:              mulhu        a0, t2, a3
                  sraiw        s2, a5, 12
                  srlw         a6, s8, t6
                  sraiw        a6, zero, 26
                  mulw         sp, s8, t1
                  c.srai       a3, 28
                  c.slli       a4, 27
                  srlw         t0, s1, a2
                  remu         ra, s2, s6
                  addw         t6, t2, t2
                  slti         a7, a2, -388
                  c.addw       a2, a0
                  lui          t4, 820362
                  blt          t0, s8, 975f
                  srli         t5, a3, 18
                  sraw         a5, sp, zero
975:              srl          s2, t3, s5
                  beq          t4, t4, 977f
977:              c.addi16sp   sp, 432
                  bltu         s3, s10, 984f
                  lui          zero, 846083
                  lui          t5, 568572
                  c.addi16sp   sp, -16
                  and          t4, s2, t6
                  mulhu        a0, a5, t5
984:              c.beqz       s1, 988f
                  addiw        a2, a5, 1625
                  c.mv         a0, a0
                  subw         t0, s11, zero
988:              or           s6, s9, s10
                  ori          s10, a3, 1391
                  c.sub        a4, a2
                  c.li         s1, -1
                  add          s4, t0, sp
                  c.mv         t5, a6
                  c.beqz       s0, 1004f
                  remw         a5, t2, s10
                  srl          s0, tp, ra
                  sub          s1, s0, s8
                  remw         s4, a2, s6
                  remw         t6, t2, t6
                  xori         t2, s11, 150
                  c.sub        a3, a0
                  c.add        s3, s6
                  mulw         ra, s7, s2
1004:             sraw         a4, sp, s9
                  add          a4, t2, t4
                  c.addi4spn   s1, sp, 320
                  c.beqz       s1, 1010f
                  slliw        s8, s7, 3
                  divw         a2, s8, s2
1010:             c.srli       s0, 9
                  subw         s8, a4, a5
                  c.subw       a3, s1
                  divu         a6, s6, s10
                  remw         gp, t3, s2
                  c.slli       t1, 7
                  sltu         s6, a4, a2
                  c.and        a3, a4
                  beq          t2, s11, 1026f
                  subw         s3, s6, s3
                  lui          s3, 990348
                  beq          s4, tp, 1041f
                  srl          s3, t6, s7
                  c.addi4spn   a3, sp, 528
                  c.srai       a5, 5
                  c.srli       a2, 26
1026:             slti         a0, t6, -1740
                  c.sub        s1, a1
                  sltiu        s4, s8, -990
                  c.addi       s3, -1
                  or           gp, s0, s2
                  c.srli       s1, 27
                  srli         s5, t2, 47
                  c.subw       s1, s1
                  c.srli       s1, 26
                  mulhsu       t4, a1, s9
                  c.add        gp, s3
                  c.addi16sp   sp, 272
                  beq          s5, gp, 1041f
                  srliw        s1, t0, 5
                  bne          s6, t0, 1052f
1041:             srli         t1, a0, 6
                  remw         s6, a0, s6
                  mulhu        a7, s8, a0
                  c.addi       sp, -1
                  mulw         a6, s8, sp
                  addw         t1, a3, s11
                  sltu         s1, s0, a3
                  sltu         ra, s0, a6
                  bgeu         a3, s10, 1057f
                  and          zero, t3, t5
                  xor          gp, s8, s11
1052:             c.beqz       a0, 1057f
                  mulhu        s6, t2, t0
                  mulw         t1, a0, a6
                  c.beqz       s1, 1065f
                  divw         a3, s1, t2
1057:             add          ra, ra, zero
                  or           t3, t0, tp
                  sra          ra, s8, sp
                  addiw        s6, zero, -1409
                  sra          s10, ra, t5
                  c.slli       sp, 12
                  addiw        s5, s7, -1247
                  sll          a2, s4, ra
1065:             remuw        s8, s8, a6
                  remuw        t6, s3, t3
                  c.or         s0, s0
                  divuw        s4, tp, t4
                  beq          a4, s6, 1087f
                  auipc        s10, 692214
                  sll          t6, a5, s10
                  andi         s1, a6, -1818
                  and          s9, s10, sp
                  div          a6, s4, a7
                  c.li         t5, -1
                  slli         a5, a6, 3
                  beq          s9, sp, 1082f
                  lui          a0, 883695
                  mulhsu       t3, a2, s9
                  c.andi       s1, 22
                  lui          s2, 775449
1082:             srli         t5, a7, 9
                  bltu         s9, s7, 1093f
                  xori         zero, a6, -372
                  divw         s4, ra, a4
                  mulhsu       a6, t3, ra
1087:             sraw         a3, s11, a3
                  c.srli       a5, 13
                  c.subw       a3, s1
                  or           s5, gp, a2
                  srlw         ra, t0, ra
                  andi         t0, s3, 1351
1093:             slli         a2, s9, 60
                  c.addw       a4, a4
                  sllw         s8, t6, t2
                  c.addi4spn   a3, sp, 272
                  mulhu        t5, s6, s4
                  bge          s2, a0, 1099f
1099:             c.li         a5, -1
                  andi         s10, t1, -156
                  divw         s6, sp, s0
                  or           s5, s3, s0
                  c.andi       a2, -1
                  srli         t2, s11, 41
                  slti         a4, s2, 1495
                  rem          s8, a3, a3
                  mulh         zero, s7, s10
                  divuw        a2, s1, s7
                  bge          s1, t0, 1120f
                  addw         a0, gp, zero
                  sra          t3, s9, a2
                  c.nop
                  bltu         t3, s8, 1124f
                  divuw        s9, s4, t2
                  andi         a7, t6, -700
                  sltiu        t2, a2, -811
                  mulhsu       t2, s4, a7
                  c.lui        gp, 8
                  sllw         a0, s0, t0
1120:             remuw        s6, a1, s0
                  c.add        t2, t0
                  add          s11, ra, s6
                  c.andi       s1, 1
1124:             addiw        t5, a6, -1645
                  divu         a7, zero, a7
                  sltiu        s0, s5, 38
                  c.addi16sp   sp, -16
                  c.addi16sp   sp, -16
                  slli         t1, a2, 29
                  remu         a4, s2, s7
                  c.addi4spn   a4, sp, 64
                  mul          s4, a1, t2
                  c.addw       a3, a4
                  mulhsu       t4, a3, t0
                  sltu         s0, s9, s7
                  srlw         t3, s1, gp
                  c.addi16sp   sp, 128
                  slt          ra, a1, a4
                  c.slli       s3, 8
                  c.add        s5, tp
                  blt          t2, t5, 1156f
                  add          gp, s4, t4
                  blt          s8, sp, 1159f
                  remuw        s5, t4, s3
                  remuw        t2, s8, t4
                  c.addi4spn   a4, sp, 736
                  c.sub        a5, a1
                  mulh         s4, gp, a2
                  srlw         s11, a0, a5
                  ori          s8, zero, 1402
                  mul          zero, s8, s9
                  rem          zero, a7, t4
                  remw         gp, t5, s9
                  c.nop
                  srliw        zero, a2, 24
1156:             addw         s1, t5, a3
                  c.addi16sp   sp, 304
                  c.nop
1159:             srlw         zero, s9, s9
                  c.sub        s0, a3
                  c.addiw      a6, -1
                  slliw        a4, a4, 1
                  nop
                  bgeu         a7, t6, 1177f
                  srli         s6, tp, 1
                  sraiw        t0, t3, 27
                  srai         t6, t3, 24
                  bgeu         zero, s4, 1182f
                  div          a6, a7, t4
                  sltiu        a4, s5, -1093
                  xori         s10, t4, -359
                  c.bnez       s1, 1186f
                  addi         t1, s2, -1747
                  divw         s3, s8, a3
                  xori         s5, s1, 866
                  c.slli       t5, 10
1177:             slliw        s3, zero, 27
                  srai         s4, t0, 20
                  addw         t1, t2, zero
                  c.addi       s0, 10
                  c.add        t5, s9
1182:             sltu         s0, s6, s0
                  sltiu        t2, s9, -1853
                  remu         gp, s6, tp
                  sraw         a4, s5, t2
1186:             c.sub        s1, a1
                  c.nop
                  srl          s4, a3, gp
                  srliw        s9, s1, 27
                  c.subw       s0, a5
                  c.beqz       s0, 1201f
                  c.bnez       a3, 1209f
                  addi         t0, a6, 466
                  sll          a5, gp, t5
                  slt          s2, sp, s7
                  c.addi16sp   sp, 144
                  bge          t1, a1, 1211f
                  divuw        s11, t4, s8
                  lui          s5, 676699
                  addw         zero, t5, s3
1201:             slt          t5, s7, s8
                  bgeu         t4, a7, 1206f
                  sll          t6, a0, a3
                  sra          s5, s5, s11
                  c.or         a3, a4
1206:             c.and        s0, a2
                  slti         ra, a5, -749
                  slli         a5, s8, 22
1209:             xori         t3, a0, 116
                  c.add        a0, t6
1211:             sltiu        s4, a6, -1559
                  sra          t0, s9, s7
                  bgeu         t3, a4, 1215f
                  sltiu        a6, s8, -62
1215:             c.addw       s0, s0
                  ori          s11, s1, -828
                  ori          s3, t0, -460
                  slli         t2, sp, 63
                  c.or         a4, a4
                  slli         s10, s4, 2
                  sub          a3, s1, s4
                  srai         a5, sp, 3
                  slli         s3, a6, 27
                  sra          s6, a3, s10
                  mulw         sp, s2, s10
                  div          t3, a3, t3
                  remuw        t6, s0, ra
                  c.addiw      t4, -1
                  c.addw       a4, s0
                  srlw         t1, s6, t0
                  c.xor        s1, s1
                  divu         s0, t1, s11
                  srai         a6, a4, 36
                  c.sub        a2, a4
                  srai         a7, a4, 41
                  rem          s2, ra, t6
                  and          s1, a7, s2
                  c.li         t3, 25
                  srli         t2, tp, 7
                  sllw         t0, s4, s8
                  c.sub        a5, s1
                  c.addw       s0, s0
                  remw         s4, s4, a5
                  or           a3, s10, s4
                  divu         s0, zero, s4
                  bgeu         tp, zero, 1264f
                  sltu         s11, s5, sp
                  sraiw        a2, s11, 27
                  bge          t6, s11, 1255f
                  mulh         ra, a5, a0
                  divu         ra, t1, t2
                  divuw        s2, s6, a2
                  lui          t1, 827766
                  mulh         zero, a7, a1
1255:             addw         s9, sp, t4
                  mul          a4, a2, sp
                  mulw         a4, a4, a5
                  srlw         a7, zero, tp
                  mulhu        a7, s8, s0
                  lui          t4, 1029914
                  auipc        s1, 1015255
                  sraw         a3, s5, s0
                  c.lui        a2, 31
1264:             mulw         a3, t4, s8
                  addiw        t1, a0, -203
                  c.add        t3, t6
                  sraiw        gp, tp, 27
                  or           s6, t2, a7
                  c.addi       s11, 11
                  c.mv         s0, gp
                  divu         a0, s2, t1
                  remuw        s2, t0, ra
                  c.xor        a0, a0
                  c.bnez       a5, 1286f
                  mul          s11, s8, a4
                  mulhu        s6, s7, a3
                  sra          gp, t6, s10
                  c.mv         t4, ra
                  sltiu        t2, t6, -1062
                  beq          s10, s7, 1281f
1281:             bge          a6, s8, 1289f
                  remuw        t0, s0, s4
                  ori          a7, s0, -1417
                  subw         a3, s1, s0
                  subw         s2, s11, s7
1286:             addw         a6, t1, s11
                  c.nop
                  addi         t1, a5, -1215
1289:             c.addw       a0, a5
                  srli         s10, s6, 14
                  c.addi       t1, -1
                  c.slli       s3, 30
                  bne          s4, t6, 1307f
                  c.nop
                  divw         a4, t4, s8
                  subw         t2, s4, t6
                  c.srai       s1, 23
                  remu         a7, a2, a5
                  remw         a6, t0, a4
                  c.srai       s1, 8
                  slli         s9, a4, 25
                  addw         a7, gp, gp
                  c.or         a3, a3
                  sltu         s4, t0, a4
                  c.bnez       a3, 1306f
1306:             c.addi       gp, 31
1307:             remuw        t0, s10, a7
                  slliw        s8, s9, 27
                  nop
                  c.add        s11, s5
                  c.bnez       a2, 1312f
1312:             addw         t1, s8, ra
                  c.srli       s0, 13
                  sra          s0, a0, t0
                  divw         a5, a2, a3
                  sltu         s1, a1, s11
                  addiw        t0, s4, 1053
                  sra          s4, s8, a1
                  srai         t0, s1, 46
                  auipc        zero, 513539
                  beq          s4, s5, 1335f
                  addw         t5, a2, ra
                  c.addi       t2, 28
                  subw         t3, s5, t2
                  sll          a2, s4, s9
                  and          s0, a2, sp
                  slli         s5, t0, 35
                  divw         t0, t1, a1
                  c.andi       a0, -1
                  c.xor        s0, a1
                  c.bnez       s1, 1341f
                  bgeu         sp, gp, 1350f
                  c.slli       a6, 28
                  slli         t3, a7, 34
1335:             auipc        t2, 931812
                  subw         s3, s2, t6
                  c.subw       a2, a2
                  c.addiw      sp, 2
                  c.addi16sp   sp, 288
                  sllw         zero, sp, a3
1341:             remw         s0, a1, ra
                  c.xor        a3, a3
                  sltiu        t4, t0, 713
                  bne          a6, a5, 1347f
                  slti         t5, t6, 38
                  mulhsu       a6, t0, tp
1347:             sltu         s5, a5, s11
                  ori          t5, s4, 1446
                  c.add        a6, s0
1350:             sub          s3, s2, a7
                  subw         ra, t3, a7
                  bne          t2, tp, 1362f
                  mulw         a5, a6, s7
                  c.addiw      s3, -1
                  xori         gp, ra, 1541
                  sraw         t1, s10, s5
                  subw         t3, a4, zero
                  c.slli       a2, 30
                  sub          a5, s1, s8
                  slli         t4, a0, 62
                  addi         s3, t6, 1471
1362:             c.and        a5, a5
                  mul          t5, t1, s3
                  remw         a3, a7, a1
                  add          s4, t6, t5
                  c.addiw      t6, 8
                  srliw        a2, s4, 3
                  lui          s0, 434564
                  sub          s5, a5, s11
                  c.nop
                  divu         s5, s1, a1
                  lui          s3, 102717
                  c.mv         t2, t5
                  and          s2, s11, a1
                  subw         s8, gp, sp
                  sub          s1, a3, s9
                  c.slli       t3, 24
                  mulh         s5, s11, gp
                  c.and        a3, a5
                  c.or         s1, a5
                  ori          t3, gp, -1800
                  c.or         a4, a1
                  c.addiw      a4, -1
                  remw         ra, s5, a1
                  c.addi       s11, 3
                  c.addi       t1, -1
                  remw         a7, a0, s6
                  sltu         s8, s8, s4
                  ori          s5, s3, -1040
                  c.and        a5, a0
                  mulh         s10, zero, s4
                  lui          s10, 250096
                  and          sp, s0, t6
                  slti         t0, a2, 1348
                  c.li         s11, -1
                  blt          s7, t5, 1409f
                  c.sub        s0, a5
                  addw         a6, a7, sp
                  bltu         a3, a1, 1414f
                  c.or         a0, s0
                  addi         s6, s8, -1898
                  rem          t1, a1, t5
                  divu         t4, s1, tp
                  c.beqz       a3, 1421f
                  c.mv         s10, t1
                  addw         s10, a6, ra
                  sub          t2, zero, a3
                  remw         a5, t4, s3
1409:             sra          s0, t1, t5
                  c.srai       a3, 2
                  mulh         t0, s3, s11
                  srlw         sp, s6, s4
                  slti         s10, a6, -1696
1414:             divw         s11, t2, gp
                  c.slli       a6, 23
                  srl          s11, tp, gp
                  sll          s1, s0, gp
                  bgeu         gp, s6, 1423f
                  mulhsu       a5, a5, s2
                  c.srli       a5, 14
1421:             rem          a7, s3, a1
                  subw         t5, s6, s5
1423:             subw         s0, a4, t3
                  mul          sp, t4, t3
                  srli         s5, s4, 9
                  c.sub        a4, s1
                  slli         a2, t0, 5
                  srl          s5, zero, t1
                  divu         a3, a1, a0
                  auipc        s8, 728482
                  c.mv         a2, a6
                  ori          s4, s9, 1134
                  c.beqz       s0, 1444f
                  mulh         t6, sp, a2
                  c.and        a4, a1
                  c.srli       a0, 5
                  mulhsu       t6, a5, a2
                  c.addw       a2, a1
                  mulhu        a7, a0, s1
                  c.xor        a2, s1
                  bltu         a4, s4, 1451f
                  c.addw       a0, a4
                  slti         t0, s11, -1080
1444:             mulh         s5, a1, s11
                  beq          s9, a5, 1459f
                  c.and        a3, s0
                  c.addi4spn   a3, sp, 528
                  andi         s3, s0, -1174
                  c.beqz       a0, 1461f
                  mulhu        s1, a7, a6
1451:             sltu         s9, tp, zero
                  remw         t2, t1, s9
                  divu         sp, a5, a5
                  srlw         sp, a7, s11
                  c.slli       a0, 11
                  slliw        zero, s6, 11
                  bne          a7, a7, 1468f
                  c.beqz       a4, 1460f
1459:             subw         a4, s8, t5
1460:             c.add        s9, t0
1461:             c.addiw      t1, -1
                  bltu         a7, a0, 1466f
                  c.add        t3, gp
                  sltiu        a7, s2, 510
                  divuw        a5, s6, a5
1466:             c.add        s2, s11
                  c.bnez       s0, 1479f
1468:             remu         s10, s7, a4
                  bne          s3, a7, 1485f
                  c.addiw      s3, -1
                  c.srai       s1, 7
                  c.addi       t2, 16
                  sraiw        t0, s7, 6
                  mulw         s3, a2, a4
                  sub          a5, sp, s2
                  add          t0, s0, s6
                  divu         s11, tp, a5
                  xor          t5, t1, s5
1479:             sub          t5, t1, t4
                  c.add        t0, sp
                  mulhsu       ra, ra, a0
                  sraw         a6, s11, t3
                  bltu         s8, s6, 1485f
                  slti         ra, s0, 1259
1485:             sltiu        sp, a4, -1592
                  xor          a4, s10, s8
                  c.addi4spn   a0, sp, 640
                  sltu         t4, s9, s2
                  ld           ra, 8(tp)
                  c.and        s0, a5
                  srli         t4, t4, 21
                  addi         tp, tp, 56
                  c.nop
                  subw         a3, t3, t1
                  remw         s1, t4, zero
2164:             addi x30, x1, 1
2164:             c.jr x30
sub_1:            sraw         s3, a4, a6
                  sra          t0, t4, s9
                  blt          t5, gp, sub_1_stack_p
                  divu         a5, t3, t6
                  ori          t3, a0, 436
                  sra          t1, a7, a6
sub_1_stack_p:    addi         tp, tp, -16
                  srliw        gp, t6, 13
                  c.andi       a0, 9
                  sd           ra, 8(tp)
                  xori         a4, s4, 1497
                  c.nop
sub_1_1:          jal          ra, 17f
0:                c.j          28f
1:                c.j          15f
2:                c.j          16f
3:                jal          ra, 27f
4:                c.j          21f
5:                jal          t1, 9f
6:                jal          s9, 26f
7:                jal          ra, 10f
8:                jal          s4, 7b
9:                c.j          0b
10:               jal          ra, 1b
11:               c.j          18f
12:               c.j          11b
13:               c.j          2b
14:               jal          t1, 22f
15:               jal          ra, 13b
16:               c.j          24f
17:               jal          t0, 23f
18:               c.j          5b
19:               jal          ra, 12b
20:               c.j          6b
21:               c.j          14b
22:               jal          ra, 20b
23:               jal          ra, 4b
24:               c.j          3b
25:               c.j          19b
26:               jal          ra, 8b
27:               jal          ra, 25b
28:               andi         t4, t1, -862
sub_1_0:          jal          ra, 11f
0:                c.j          2f
1:                c.j          7f
2:                c.j          4f
3:                c.j          6f
4:                c.j          3b
5:                jal          t1, 1b
6:                c.j          17f
7:                jal          ra, 15f
8:                c.j          5b
9:                jal          t1, 10f
10:               jal          ra, 14f
11:               jal          t2, 13f
12:               jal          ra, 0b
13:               c.j          8b
14:               jal          t0, 16f
15:               c.j          9b
16:               jal          ra, 12b
17:               andi         sp, sp, 1783
                  sra          s3, s5, a2
                  mul          s6, a2, tp
                  c.beqz       a0, 5f
                  c.or         a4, s0
                  c.sub        s1, a1
5:                nop
                  c.mv         t0, tp
                  sub          t6, a6, t5
                  sub          t0, a7, a4
                  bltu         a6, s5, 16f
                  remu         s6, s1, s8
                  remw         t6, s5, gp
                  ori          s5, s10, 2019
                  andi         s9, s4, 69
                  c.xor        a5, a5
                  sra          t2, s5, a1
16:               c.addi       a3, -1
                  div          s9, t3, a4
                  bgeu         s1, a5, 29f
                  beq          t0, zero, 32f
                  c.addi16sp   sp, 384
                  srliw        t0, t1, 25
                  c.mv         a4, s8
                  srli         s5, gp, 0
                  divu         s3, a6, t5
                  sltu         s5, s1, s3
                  blt          a6, s8, 32f
                  remuw        ra, t2, s11
                  c.addiw      a3, -1
29:               c.sub        a0, a1
                  c.and        a2, a4
                  c.slli       t0, 22
32:               mul          t3, s10, t5
                  slt          sp, t2, s11
                  bge          sp, zero, 36f
                  sraiw        a2, zero, 16
36:               blt          a6, t5, 53f
                  remw         s2, s2, t1
                  auipc        zero, 186370
                  bgeu         ra, t1, 43f
                  c.bnez       a5, 52f
                  slt          s1, a7, s4
                  slt          a5, gp, ra
43:               c.addi       t3, 11
                  addi         t0, t6, -1380
                  c.and        s0, a3
                  c.andi       a0, -1
                  add          t1, t5, a7
                  c.slli       t3, 16
                  and          t4, tp, tp
                  xori         s10, s4, 479
                  sltu         ra, s3, s8
52:               sra          t1, zero, a2
53:               c.subw       a5, a4
                  sllw         t1, s3, a3
                  divuw        a6, sp, t5
                  mulhsu       a6, a1, t4
                  lui          s9, 344800
                  sllw         s11, s1, a1
                  c.lui        a0, 12
                  slliw        t3, t4, 18
                  c.and        a0, a1
                  srlw         t5, s6, s4
                  sllw         s4, s11, s10
                  c.addi16sp   sp, 496
                  slt          a3, a3, s5
                  mul          ra, s9, s9
                  c.addi16sp   sp, 96
                  add          t4, gp, s1
                  divw         s8, tp, s3
                  c.srai       a5, 13
                  remw         t4, t0, s0
                  srliw        a2, s10, 3
                  c.bnez       s1, 86f
                  sra          a2, a3, a6
                  srli         s10, a1, 6
                  or           t2, a4, ra
                  divuw        s1, a0, t6
                  mul          a4, s2, s5
                  c.subw       s1, a1
                  addiw        s2, zero, 837
                  c.beqz       s1, 96f
                  remuw        s10, s4, a3
                  mulh         s2, a0, t4
                  mulh         t6, s5, s3
                  c.srai       a2, 26
86:               c.addiw      ra, -1
                  c.addw       a5, a0
                  addi         t3, s3, -1404
                  blt          a0, a5, 93f
                  slliw        t2, t1, 21
                  sra          s2, s0, s0
                  c.andi       s1, -1
93:               mulh         s8, gp, gp
                  c.add        t0, s0
                  and          a3, sp, a3
96:               c.nop
                  mulhsu       t5, a2, t3
                  divu         s4, s4, s9
                  andi         t1, s0, -1962
                  srl          s10, zero, a1
                  xor          t3, zero, s10
                  c.or         a4, a3
                  c.beqz       a0, 106f
                  bltu         gp, t0, 110f
                  srl          s0, s2, a3
106:              sllw         a4, t1, t5
                  slli         sp, s4, 12
                  sraw         sp, s4, zero
                  mulh         t1, zero, a5
110:              srl          t1, s8, a5
                  ld           ra, 8(tp)
                  c.addi       s3, -1
                  addi         tp, tp, 16
                  slliw        a5, a1, 6
                  div          zero, t4, a3
177:              addi x12, x1, 1
177:              c.jalr x12
sub_4:            subw         zero, s1, a3
                  c.lui        a7, 1
                  remu         t2, s9, s4
                  c.andi       s0, -1
                  addi         tp, tp, -96
                  mulhsu       a4, s0, s0
                  slliw        t3, a5, 15
                  sd           ra, 8(tp)
                  lui          s0, 575536
                  and          zero, s0, s9
sub_4_14:         jal          ra, 13f
0:                jal          t6, 5f
1:                jal          ra, 15f
2:                c.j          9f
3:                jal          s0, 12f
4:                jal          ra, 7f
5:                jal          t1, 10f
6:                c.j          2b
7:                c.j          14f
8:                c.j          1b
9:                c.j          4b
10:               jal          s9, 6b
11:               c.j          16f
12:               c.j          11b
13:               jal          s3, 8b
14:               jal          gp, 3b
15:               c.j          0b
16:               andi         gp, s1, -1048
sub_4_32:         jal          ra, 25f
0:                jal          ra, 4f
1:                c.j          20f
2:                c.j          0b
3:                c.j          2b
4:                c.j          16f
5:                jal          s1, 17f
6:                c.j          19f
7:                c.j          27f
8:                c.j          22f
9:                jal          t1, 21f
10:               c.j          6b
11:               c.j          1b
12:               jal          ra, 11b
13:               c.j          3b
14:               jal          ra, 15f
15:               c.j          26f
16:               c.j          12b
17:               c.j          14b
18:               jal          ra, 10b
19:               jal          t1, 29f
20:               c.j          5b
21:               jal          ra, 7b
22:               c.j          13b
23:               jal          t1, 18b
24:               jal          ra, 28f
25:               jal          t1, 8b
26:               c.j          24b
27:               jal          ra, 23b
28:               c.j          9b
29:               auipc        gp, 555585
sub_4_29:         jal          ra, 10f
0:                jal          ra, 9f
1:                jal          ra, 15f
2:                jal          ra, 6f
3:                jal          s2, 8f
4:                c.j          1b
5:                c.j          3b
6:                c.j          0b
7:                jal          ra, 4b
8:                c.j          11f
9:                jal          t1, 16f
10:               c.j          5b
11:               jal          sp, 7b
12:               c.j          2b
13:               c.j          14f
14:               jal          ra, 12b
15:               jal          ra, 13b
16:               sub          s1, gp, t6
sub_4_46:         jal          ra, 18f
0:                jal          t1, 4f
1:                jal          gp, 6f
2:                jal          ra, 14f
3:                jal          ra, 12f
4:                jal          ra, 13f
5:                jal          sp, 21f
6:                c.j          20f
7:                c.j          10f
8:                c.j          16f
9:                c.j          3b
10:               jal          t1, 1b
11:               c.j          15f
12:               jal          ra, 7b
13:               jal          ra, 2b
14:               c.j          9b
15:               jal          t6, 0b
16:               c.j          11b
17:               c.j          8b
18:               jal          ra, 17b
19:               jal          sp, 5b
20:               jal          ra, 19b
21:               sltu         t2, s9, a3
sub_4_3:          jal          ra, 19f
0:                c.j          20f
1:                jal          gp, 15f
2:                c.j          13f
3:                c.j          16f
4:                c.j          18f
5:                c.j          3b
6:                jal          s8, 14f
7:                c.j          11f
8:                jal          gp, 0b
9:                c.j          8b
10:               jal          t1, 2b
11:               c.j          9b
12:               c.j          7b
13:               jal          t1, 1b
14:               jal          t1, 17f
15:               jal          ra, 22f
16:               c.j          10b
17:               jal          sp, 5b
18:               jal          ra, 6b
19:               c.j          12b
20:               c.j          21f
21:               c.j          4b
22:               c.mv         s10, tp
sub_4_9:          jal          ra, 17f
0:                jal          s5, 14f
1:                c.j          5f
2:                jal          gp, 25f
3:                jal          t1, 1b
4:                jal          t1, 12f
5:                jal          ra, 20f
6:                jal          t1, 0b
7:                jal          t0, 21f
8:                jal          ra, 26f
9:                c.j          15f
10:               c.j          27f
11:               c.j          30f
12:               c.j          22f
13:               jal          gp, 3b
14:               jal          ra, 4b
15:               c.j          29f
16:               c.j          7b
17:               c.j          28f
18:               c.j          9b
19:               c.j          13b
20:               jal          ra, 2b
21:               c.j          10b
22:               jal          ra, 16b
23:               jal          s2, 8b
24:               c.j          11b
25:               c.j          6b
26:               c.j          19b
27:               c.j          24b
28:               c.j          18b
29:               jal          ra, 23b
30:               c.xor        a3, a4
sub_4_49:         jal          ra, 6f
0:                c.j          14f
1:                jal          ra, 4f
2:                jal          sp, 8f
3:                jal          t1, 11f
4:                jal          t6, 5f
5:                jal          ra, 7f
6:                jal          ra, 12f
7:                c.j          0b
8:                jal          ra, 3b
9:                c.j          2b
10:               jal          ra, 13f
11:               jal          t1, 1b
12:               jal          ra, 10b
13:               jal          ra, 9b
14:               slliw        s9, s5, 22
sub_4_21:         jal          ra, 26f
0:                jal          s10, 27f
1:                c.j          10f
2:                c.j          19f
3:                jal          ra, 0b
4:                c.j          14f
5:                c.j          11f
6:                c.j          5b
7:                c.j          22f
8:                jal          sp, 9f
9:                jal          ra, 21f
10:               jal          a4, 18f
11:               jal          t3, 24f
12:               c.j          20f
13:               jal          t1, 12b
14:               c.j          6b
15:               c.j          3b
16:               jal          t3, 17f
17:               c.j          28f
18:               jal          ra, 15b
19:               jal          t0, 8b
20:               c.j          2b
21:               jal          ra, 25f
22:               c.j          4b
23:               c.j          29f
24:               c.j          13b
25:               c.j          16b
26:               jal          ra, 7b
27:               jal          ra, 23b
28:               c.j          1b
29:               c.j          30f
30:               srli         sp, t4, 17
sub_4_43:         jal          ra, 18f
0:                jal          a3, 1f
1:                c.j          21f
2:                jal          ra, 15f
3:                c.j          11f
4:                c.j          3b
5:                c.j          13f
6:                c.j          5b
7:                jal          gp, 4b
8:                c.j          10f
9:                c.j          6b
10:               jal          a3, 2b
11:               jal          t1, 20f
12:               c.j          16f
13:               jal          ra, 7b
14:               jal          ra, 17f
15:               jal          ra, 14b
16:               c.j          19f
17:               jal          gp, 0b
18:               jal          s5, 12b
19:               jal          t1, 9b
20:               c.j          8b
21:               c.srli       a2, 5
sub_4_18:         jal          ra, 0f
0:                jal          s10, 2f
1:                jal          ra, 3f
2:                c.j          8f
3:                c.j          7f
4:                jal          a4, 13f
5:                c.j          10f
6:                c.j          4b
7:                jal          a6, 11f
8:                c.j          1b
9:                c.j          15f
10:               c.j          14f
11:               jal          ra, 6b
12:               jal          gp, 9b
13:               jal          ra, 5b
14:               c.j          12b
15:               sltiu        s6, s8, -1743
sub_4_39:         jal          ra, 7f
0:                jal          ra, 23f
1:                jal          ra, 13f
2:                c.j          11f
3:                c.j          12f
4:                jal          t1, 20f
5:                jal          t1, 17f
6:                jal          ra, 3b
7:                jal          s11, 9f
8:                c.j          19f
9:                c.j          5b
10:               c.j          1b
11:               c.j          6b
12:               jal          t1, 18f
13:               jal          s0, 15f
14:               jal          ra, 16f
15:               jal          t1, 21f
16:               c.j          10b
17:               c.j          4b
18:               jal          ra, 24f
19:               c.j          0b
20:               c.j          22f
21:               c.j          2b
22:               jal          s6, 8b
23:               jal          ra, 14b
24:               c.or         a3, s1
sub_4_6:          jal          ra, 15f
0:                c.j          1f
1:                jal          a0, 6f
2:                c.j          0b
3:                jal          ra, 19f
4:                c.j          9f
5:                c.j          12f
6:                c.j          16f
7:                jal          t1, 18f
8:                c.j          17f
9:                c.j          2b
10:               jal          t1, 11f
11:               jal          ra, 7b
12:               c.j          21f
13:               c.j          10b
14:               c.j          13b
15:               jal          t1, 8b
16:               c.j          14b
17:               jal          t1, 20f
18:               c.j          3b
19:               c.j          5b
20:               c.j          4b
21:               slliw        a4, t5, 2
sub_4_47:         jal          ra, 0f
0:                c.j          9f
1:                c.j          15f
2:                c.j          12f
3:                jal          s3, 13f
4:                c.j          2b
5:                jal          ra, 3b
6:                c.j          4b
7:                jal          t1, 14f
8:                c.j          1b
9:                c.j          8b
10:               jal          ra, 5b
11:               c.j          10b
12:               jal          s4, 7b
13:               jal          ra, 16f
14:               c.j          11b
15:               jal          t6, 6b
16:               srli         s5, zero, 37
sub_4_0:          jal          ra, 0f
0:                jal          s5, 20f
1:                c.j          13f
2:                jal          ra, 14f
3:                c.j          10f
4:                jal          ra, 25f
5:                jal          t1, 23f
6:                c.j          26f
7:                jal          ra, 11f
8:                jal          ra, 24f
9:                jal          ra, 7b
10:               c.j          18f
11:               c.j          12f
12:               jal          ra, 2b
13:               c.j          9b
14:               jal          ra, 17f
15:               c.j          6b
16:               c.j          15b
17:               jal          t1, 16b
18:               jal          a4, 4b
19:               c.j          21f
20:               jal          t1, 8b
21:               c.j          22f
22:               jal          s8, 3b
23:               c.j          19b
24:               c.j          5b
25:               c.j          1b
26:               rem          t4, s11, s9
sub_4_51:         jal          ra, 14f
0:                jal          t0, 12f
1:                jal          ra, 7f
2:                c.j          8f
3:                jal          a6, 9f
4:                jal          s4, 6f
5:                c.j          18f
6:                jal          gp, 19f
7:                jal          ra, 5b
8:                jal          sp, 11f
9:                jal          ra, 20f
10:               c.j          0b
11:               c.j          16f
12:               c.j          17f
13:               c.j          3b
14:               c.j          10b
15:               c.j          4b
16:               c.j          13b
17:               jal          s3, 1b
18:               jal          ra, 15b
19:               c.j          2b
20:               c.addi4spn   s0, sp, 64
sub_4_36:         jal          ra, 5f
0:                c.j          13f
1:                jal          ra, 4f
2:                jal          a5, 17f
3:                c.j          7f
4:                jal          ra, 19f
5:                c.j          15f
6:                c.j          22f
7:                jal          gp, 0b
8:                c.j          9f
9:                c.j          21f
10:               jal          s4, 2b
11:               jal          sp, 14f
12:               c.j          16f
13:               jal          ra, 10b
14:               c.j          1b
15:               c.j          20f
16:               jal          sp, 6b
17:               jal          t0, 12b
18:               c.j          11b
19:               c.j          8b
20:               c.j          18b
21:               jal          ra, 3b
22:               addiw        t3, a1, -1034
sub_4_30:         jal          ra, 12f
0:                jal          ra, 25f
1:                c.j          27f
2:                c.j          19f
3:                jal          t1, 20f
4:                jal          ra, 1b
5:                c.j          23f
6:                c.j          15f
7:                jal          s11, 3b
8:                c.j          18f
9:                jal          ra, 5b
10:               jal          ra, 26f
11:               jal          t1, 21f
12:               jal          s10, 7b
13:               jal          ra, 14f
14:               c.j          16f
15:               jal          t1, 11b
16:               jal          ra, 10b
17:               jal          gp, 9b
18:               c.j          2b
19:               jal          ra, 22f
20:               c.j          13b
21:               jal          ra, 0b
22:               jal          ra, 24f
23:               c.j          6b
24:               jal          sp, 17b
25:               c.j          4b
26:               jal          ra, 8b
27:               c.nop
sub_4_13:         jal          ra, 0f
0:                c.j          14f
1:                c.j          17f
2:                jal          t1, 18f
3:                c.j          12f
4:                c.j          19f
5:                jal          ra, 6f
6:                jal          gp, 13f
7:                c.j          9f
8:                jal          gp, 4b
9:                jal          t1, 1b
10:               jal          t1, 15f
11:               jal          ra, 8b
12:               c.j          20f
13:               jal          t0, 7b
14:               c.j          16f
15:               jal          t1, 22f
16:               c.j          10b
17:               c.j          23f
18:               c.j          11b
19:               c.j          21f
20:               c.j          5b
21:               jal          s5, 3b
22:               jal          ra, 2b
23:               c.subw       a3, a5
sub_4_7:          jal          ra, 6f
0:                c.j          10f
1:                c.j          8f
2:                c.j          4f
3:                c.j          28f
4:                jal          ra, 27f
5:                jal          s6, 22f
6:                jal          t1, 15f
7:                jal          ra, 19f
8:                jal          ra, 17f
9:                jal          ra, 20f
10:               c.j          26f
11:               c.j          16f
12:               c.j          24f
13:               jal          sp, 0b
14:               jal          gp, 25f
15:               jal          s8, 21f
16:               jal          ra, 3b
17:               c.j          5b
18:               c.j          23f
19:               c.j          12b
20:               c.j          29f
21:               c.j          1b
22:               c.j          2b
23:               jal          ra, 11b
24:               jal          ra, 14b
25:               jal          s3, 9b
26:               jal          ra, 7b
27:               c.j          18b
28:               c.j          13b
29:               srl          s10, s8, s7
sub_4_22:         jal          ra, 24f
0:                jal          ra, 5f
1:                c.j          16f
2:                c.j          26f
3:                jal          a0, 11f
4:                jal          t1, 19f
5:                jal          sp, 1b
6:                jal          t1, 4b
7:                c.j          10f
8:                c.j          21f
9:                jal          t1, 20f
10:               jal          ra, 6b
11:               c.j          17f
12:               c.j          15f
13:               jal          t6, 8b
14:               c.j          9b
15:               c.j          0b
16:               jal          ra, 23f
17:               c.j          22f
18:               c.j          7b
19:               c.j          13b
20:               jal          sp, 28f
21:               jal          t2, 25f
22:               jal          ra, 2b
23:               jal          ra, 14b
24:               c.j          27f
25:               c.j          12b
26:               c.j          18b
27:               c.j          3b
28:               mulhu        s8, a6, s3
sub_4_26:         jal          ra, 6f
0:                c.j          2f
1:                c.j          8f
2:                jal          sp, 1b
3:                jal          ra, 14f
4:                c.j          5f
5:                c.j          7f
6:                jal          ra, 0b
7:                jal          t1, 9f
8:                jal          ra, 11f
9:                jal          t1, 12f
10:               c.j          3b
11:               c.j          4b
12:               c.j          10b
13:               c.j          15f
14:               c.j          13b
15:               ori          s0, s10, -67
sub_4_20:         jal          ra, 6f
0:                jal          ra, 14f
1:                c.j          0b
2:                jal          ra, 12f
3:                c.j          15f
4:                c.j          5f
5:                c.j          11f
6:                jal          ra, 8f
7:                jal          t1, 4b
8:                jal          ra, 9f
9:                jal          t0, 7b
10:               c.j          1b
11:               jal          t5, 2b
12:               jal          ra, 10b
13:               jal          s3, 3b
14:               jal          t1, 13b
15:               srli         s5, a5, 11
sub_4_52:         jal          ra, 4f
0:                c.j          9f
1:                jal          ra, 10f
2:                jal          ra, 3f
3:                c.j          8f
4:                jal          t1, 7f
5:                jal          ra, 2b
6:                c.j          12f
7:                jal          t1, 0b
8:                jal          ra, 6b
9:                c.j          11f
10:               jal          sp, 13f
11:               c.j          5b
12:               c.j          1b
13:               c.nop
sub_4_10:         jal          ra, 0f
0:                jal          sp, 10f
1:                c.j          28f
2:                c.j          11f
3:                c.j          16f
4:                jal          ra, 23f
5:                c.j          7f
6:                jal          t1, 26f
7:                c.j          19f
8:                jal          ra, 18f
9:                c.j          22f
10:               c.j          14f
11:               c.j          12f
12:               c.j          5b
13:               jal          ra, 20f
14:               c.j          8b
15:               c.j          3b
16:               jal          ra, 25f
17:               jal          t1, 4b
18:               c.j          6b
19:               jal          gp, 30f
20:               jal          gp, 29f
21:               jal          ra, 17b
22:               jal          ra, 21b
23:               c.j          1b
24:               jal          ra, 27f
25:               jal          ra, 13b
26:               jal          t1, 9b
27:               c.j          15b
28:               c.j          24b
29:               jal          t1, 2b
30:               c.srli       a3, 5
sub_4_24:         jal          ra, 6f
0:                jal          s11, 3f
1:                c.j          14f
2:                jal          ra, 0b
3:                c.j          10f
4:                c.j          12f
5:                jal          t0, 8f
6:                jal          ra, 7f
7:                jal          ra, 5b
8:                c.j          4b
9:                jal          ra, 2b
10:               c.j          1b
11:               jal          ra, 13f
12:               c.j          11b
13:               c.j          9b
14:               c.addw       a0, a1
sub_4_23:         jal          ra, 0f
0:                jal          a6, 19f
1:                jal          ra, 11f
2:                jal          ra, 12f
3:                jal          s1, 14f
4:                jal          ra, 3b
5:                c.j          15f
6:                jal          ra, 10f
7:                jal          t1, 6b
8:                jal          ra, 13f
9:                c.j          18f
10:               c.j          5b
11:               jal          t2, 2b
12:               c.j          7b
13:               jal          ra, 4b
14:               jal          ra, 16f
15:               jal          ra, 17f
16:               jal          ra, 1b
17:               jal          sp, 21f
18:               jal          s9, 20f
19:               c.j          9b
20:               c.j          8b
21:               jal          ra, 22f
22:               sraiw        t3, s11, 10
sub_4_15:         jal          ra, 12f
0:                jal          t1, 3f
1:                c.j          14f
2:                c.j          4f
3:                jal          ra, 11f
4:                c.j          1b
5:                c.j          7f
6:                jal          ra, 2b
7:                c.j          9f
8:                jal          ra, 5b
9:                c.j          15f
10:               c.j          6b
11:               jal          t1, 10b
12:               c.j          0b
13:               c.j          8b
14:               jal          t0, 13b
15:               c.addi       a3, 28
sub_4_54:         jal          ra, 0f
0:                c.j          9f
1:                jal          ra, 5f
2:                c.j          10f
3:                c.j          8f
4:                c.j          6f
5:                c.j          2b
6:                jal          t2, 7f
7:                c.j          1b
8:                jal          ra, 4b
9:                c.j          3b
10:               sltu         a4, s10, s8
sub_4_2:          jal          ra, 4f
0:                jal          t2, 15f
1:                jal          ra, 7f
2:                jal          t1, 17f
3:                jal          t3, 19f
4:                jal          t0, 13f
5:                c.j          6f
6:                jal          ra, 12f
7:                c.j          3b
8:                c.j          5b
9:                jal          ra, 0b
10:               jal          ra, 11f
11:               jal          s11, 2b
12:               c.j          14f
13:               jal          ra, 10b
14:               c.j          9b
15:               jal          ra, 1b
16:               c.j          8b
17:               jal          ra, 18f
18:               c.j          16b
19:               div          t0, a0, s0
sub_4_40:         jal          ra, 4f
0:                jal          ra, 22f
1:                jal          ra, 13f
2:                jal          ra, 11f
3:                c.j          19f
4:                jal          ra, 15f
5:                jal          a3, 2b
6:                c.j          7f
7:                c.j          3b
8:                c.j          14f
9:                c.j          21f
10:               c.j          18f
11:               c.j          17f
12:               jal          a6, 6b
13:               c.j          16f
14:               c.j          10b
15:               jal          t1, 20f
16:               c.j          23f
17:               jal          t3, 0b
18:               jal          a6, 12b
19:               c.j          1b
20:               c.j          9b
21:               c.j          5b
22:               c.j          8b
23:               mulhsu       t5, zero, a7
sub_4_42:         jal          ra, 15f
0:                c.j          5f
1:                c.j          8f
2:                jal          t0, 9f
3:                c.j          11f
4:                jal          t4, 13f
5:                c.j          6f
6:                c.j          12f
7:                c.j          0b
8:                c.j          16f
9:                c.j          14f
10:               jal          ra, 4b
11:               c.j          2b
12:               jal          s0, 3b
13:               jal          ra, 1b
14:               jal          t1, 10b
15:               jal          ra, 7b
16:               c.addi16sp   sp, 208
sub_4_33:         jal          ra, 5f
0:                jal          ra, 11f
1:                jal          t1, 13f
2:                c.j          0b
3:                c.j          7f
4:                jal          a5, 15f
5:                jal          gp, 4b
6:                c.j          3b
7:                c.j          2b
8:                jal          ra, 19f
9:                c.j          12f
10:               c.j          8b
11:               jal          t1, 16f
12:               c.j          10b
13:               c.j          6b
14:               c.j          21f
15:               c.j          20f
16:               jal          s11, 18f
17:               c.j          9b
18:               c.j          14b
19:               jal          ra, 1b
20:               c.j          17b
21:               jal          t1, 22f
22:               auipc        t5, 862212
sub_4_4:          jal          ra, 7f
0:                jal          s11, 13f
1:                c.j          0b
2:                jal          s11, 8f
3:                jal          a2, 10f
4:                jal          ra, 12f
5:                jal          ra, 4b
6:                c.j          9f
7:                c.j          2b
8:                jal          ra, 5b
9:                c.j          11f
10:               jal          a5, 14f
11:               c.j          3b
12:               c.j          1b
13:               jal          t1, 6b
14:               addiw        t4, ra, 1135
sub_4_28:         jal          ra, 5f
0:                jal          ra, 8f
1:                c.j          9f
2:                jal          s8, 12f
3:                c.j          2b
4:                c.j          17f
5:                c.j          10f
6:                c.j          4b
7:                c.j          16f
8:                jal          ra, 3b
9:                c.j          7b
10:               jal          ra, 11f
11:               c.j          14f
12:               c.j          13f
13:               jal          ra, 1b
14:               c.j          15f
15:               jal          t6, 0b
16:               c.j          6b
17:               remuw        a5, t6, s5
sub_4_19:         jal          ra, 20f
0:                jal          t1, 3f
1:                jal          ra, 6f
2:                jal          ra, 7f
3:                c.j          21f
4:                jal          t5, 15f
5:                c.j          12f
6:                jal          t1, 10f
7:                jal          t1, 19f
8:                jal          s4, 4b
9:                c.j          23f
10:               c.j          17f
11:               jal          t1, 22f
12:               jal          ra, 9b
13:               jal          ra, 14f
14:               jal          ra, 18f
15:               jal          ra, 13b
16:               jal          ra, 0b
17:               jal          ra, 5b
18:               c.j          16b
19:               c.j          8b
20:               c.j          2b
21:               jal          sp, 11b
22:               c.j          1b
23:               c.slli       s0, 15
sub_4_5:          jal          ra, 9f
0:                c.j          18f
1:                c.j          2f
2:                jal          a4, 24f
3:                c.j          21f
4:                jal          t1, 12f
5:                c.j          20f
6:                c.j          3b
7:                jal          ra, 10f
8:                c.j          14f
9:                c.j          17f
10:               c.j          6b
11:               c.j          0b
12:               jal          a0, 7b
13:               c.j          15f
14:               c.j          13b
15:               c.j          11b
16:               jal          ra, 4b
17:               c.j          23f
18:               jal          t1, 5b
19:               jal          s4, 16b
20:               c.j          19b
21:               jal          ra, 22f
22:               jal          ra, 1b
23:               c.j          8b
24:               divw         a0, s5, sp
sub_4_12:         jal          ra, 9f
0:                c.j          3f
1:                jal          t2, 4f
2:                jal          ra, 10f
3:                c.j          16f
4:                c.j          26f
5:                c.j          8f
6:                c.j          0b
7:                c.j          18f
8:                c.j          1b
9:                jal          ra, 12f
10:               c.j          22f
11:               c.j          24f
12:               jal          t0, 20f
13:               c.j          7b
14:               c.j          17f
15:               jal          ra, 11b
16:               c.j          14b
17:               c.j          2b
18:               jal          t1, 19f
19:               c.j          5b
20:               c.j          25f
21:               c.j          6b
22:               jal          ra, 15b
23:               jal          ra, 13b
24:               c.j          23b
25:               c.j          21b
26:               c.li         t5, 12
sub_4_41:         jal          ra, 12f
0:                jal          t1, 4f
1:                jal          t1, 6f
2:                c.j          9f
3:                jal          t1, 0b
4:                c.j          5f
5:                c.j          16f
6:                c.j          15f
7:                c.j          11f
8:                c.j          10f
9:                jal          ra, 18f
10:               c.j          14f
11:               jal          ra, 8b
12:               jal          t0, 1b
13:               jal          ra, 17f
14:               jal          ra, 3b
15:               c.j          7b
16:               c.j          13b
17:               c.j          2b
18:               sltiu        s5, a3, 437
sub_4_38:         jal          ra, 4f
0:                jal          ra, 26f
1:                c.j          19f
2:                c.j          28f
3:                jal          ra, 17f
4:                c.j          20f
5:                c.j          0b
6:                c.j          22f
7:                c.j          14f
8:                c.j          15f
9:                jal          ra, 24f
10:               jal          ra, 5b
11:               c.j          27f
12:               jal          t1, 2b
13:               jal          a0, 25f
14:               c.j          8b
15:               c.j          10b
16:               c.j          13b
17:               c.j          6b
18:               jal          ra, 7b
19:               jal          t0, 12b
20:               c.j          9b
21:               jal          gp, 16b
22:               c.j          21b
23:               jal          t1, 11b
24:               jal          t1, 18b
25:               c.j          1b
26:               jal          t1, 23b
27:               jal          s1, 3b
28:               mulh         s2, t1, s7
sub_4_17:         jal          ra, 6f
0:                c.j          25f
1:                c.j          23f
2:                c.j          24f
3:                jal          ra, 11f
4:                jal          gp, 12f
5:                jal          s6, 21f
6:                jal          ra, 22f
7:                c.j          2b
8:                jal          a3, 4b
9:                jal          ra, 14f
10:               c.j          7b
11:               jal          t1, 16f
12:               jal          ra, 17f
13:               c.j          26f
14:               jal          s6, 13b
15:               c.j          27f
16:               jal          ra, 9b
17:               jal          ra, 20f
18:               c.j          0b
19:               c.j          5b
20:               c.j          15b
21:               c.j          1b
22:               c.j          3b
23:               jal          ra, 8b
24:               c.j          18b
25:               c.j          19b
26:               jal          ra, 10b
27:               addw         s6, t1, t5
sub_4_53:         jal          ra, 9f
0:                c.j          2f
1:                c.j          10f
2:                c.j          16f
3:                c.j          14f
4:                c.j          15f
5:                jal          t2, 12f
6:                c.j          4b
7:                c.j          8f
8:                jal          ra, 21f
9:                jal          ra, 18f
10:               c.j          5b
11:               c.j          1b
12:               jal          ra, 20f
13:               c.j          3b
14:               c.j          7b
15:               c.j          11b
16:               jal          s5, 6b
17:               c.j          0b
18:               jal          ra, 17b
19:               jal          ra, 13b
20:               c.j          19b
21:               c.srai       s0, 17
sub_4_34:         jal          ra, 1f
0:                jal          t1, 5f
1:                c.j          16f
2:                c.j          6f
3:                c.j          24f
4:                c.j          19f
5:                jal          sp, 18f
6:                c.j          21f
7:                c.j          2b
8:                jal          ra, 9f
9:                jal          ra, 20f
10:               c.j          12f
11:               c.j          23f
12:               c.j          3b
13:               c.j          17f
14:               c.j          10b
15:               jal          t1, 14b
16:               c.j          8b
17:               jal          s10, 22f
18:               jal          ra, 11b
19:               c.j          0b
20:               jal          ra, 7b
21:               jal          ra, 4b
22:               jal          ra, 15b
23:               c.j          13b
24:               srli         a2, t6, 5
                  bne          t2, t4, 6f
                  c.and        a5, a1
                  mulhu        s9, s4, s7
                  bne          a1, t0, 9f
                  or           ra, s11, a1
                  sraw         t2, s8, t2
6:                c.mv         s1, s1
                  c.slli       t5, 26
                  srai         a2, s7, 33
9:                addi         t3, tp, -190
                  c.slli       a6, 2
                  xori         a2, s0, -1978
                  c.srai       s0, 2
                  slt          s6, a0, s7
                  c.and        s1, s1
                  srli         s6, a1, 8
                  sraiw        gp, s7, 19
                  mulw         t0, s6, t4
                  div          s0, t1, s6
                  ori          a3, a1, 1720
                  divuw        sp, t3, s0
                  c.mv         a3, a5
                  slli         t4, s4, 32
                  remu         zero, sp, t3
                  div          a4, s0, s0
                  remu         t6, s10, s4
                  bne          s9, ra, 31f
                  c.addi       a6, -1
                  mul          sp, t5, a7
                  srai         s2, a3, 13
                  add          a2, a5, a6
31:               sra          a7, s1, t3
                  subw         zero, t5, a0
                  c.srai       a0, 29
                  remu         s10, a2, s8
                  sub          gp, t2, a4
                  bgeu         s6, t3, 41f
                  srl          gp, s2, s8
                  c.xor        a4, a3
                  xori         t5, a2, -55
                  beq          a0, a2, 47f
41:               c.and        a5, a5
                  sub          a5, s9, s7
                  blt          s7, s1, 53f
                  rem          a4, tp, s7
                  srliw        a6, a1, 11
                  slt          s8, s5, a4
47:               c.slli       a3, 28
                  blt          t5, s9, 66f
                  slliw        a7, s8, 16
                  slli         t6, s5, 6
                  sltu         a2, s8, a5
                  c.nop
53:               mulhu        s9, ra, a1
                  c.li         s5, -1
                  c.andi       a3, -1
                  slli         t1, a3, 44
                  c.subw       a2, a4
                  lui          t3, 457616
                  c.li         ra, 30
                  c.addiw      t5, -1
                  c.addiw      t6, -1
                  and          t4, ra, zero
                  c.lui        t6, 13
                  srl          a3, a2, a1
                  nop
66:               srai         s9, zero, 6
                  sll          t0, t5, t3
                  slli         sp, a5, 19
                  c.or         a3, s1
                  c.add        a4, s3
                  bge          s9, t2, 79f
                  sraiw        s10, zero, 4
                  beq          s10, a3, 82f
                  addiw        s5, t3, 716
                  mulh         s9, s4, s3
                  mulh         t5, a6, s0
                  sraiw        gp, a3, 23
                  slli         t1, s3, 9
79:               sltiu        a3, t0, -1836
                  sraw         sp, s2, t3
                  sltiu        t6, a5, 1850
82:               slliw        t5, a3, 8
                  remuw        a7, zero, t4
                  c.beqz       a2, 95f
                  mulw         a5, s10, a4
                  nop
sub_4_55:         jal          ra, 12f
0:                c.j          5f
1:                jal          s9, 3f
2:                c.j          8f
3:                jal          a0, 16f
4:                jal          t1, 17f
5:                c.j          27f
6:                jal          t1, 22f
7:                c.j          20f
8:                jal          ra, 1b
9:                c.j          21f
10:               c.j          25f
11:               jal          ra, 4b
12:               c.j          11b
13:               jal          ra, 10b
14:               c.j          23f
15:               c.j          14b
16:               c.j          9b
17:               jal          gp, 6b
18:               jal          ra, 24f
19:               jal          ra, 26f
20:               jal          t1, 0b
21:               jal          ra, 15b
22:               c.j          13b
23:               c.j          18b
24:               jal          ra, 19b
25:               c.j          2b
26:               c.j          7b
27:               div          s5, t4, ra
                  auipc        t0, 379465
                  xori         s9, tp, -1279
                  sraw         ra, s3, a7
                  srlw         t4, s9, zero
                  c.li         a4, 7
                  remuw        sp, s9, s6
                  sll          t3, s3, t4
                  c.addw       a2, a5
95:               srlw         sp, s6, gp
                  bltu         s8, s6, 113f
                  sraw         t4, a1, t0
                  mulhsu       a4, t3, a0
                  bgeu         s7, a0, 116f
                  srli         s0, tp, 11
                  c.and        a5, s1
                  sub          gp, s3, t1
                  sub          s11, ra, s5
                  c.mv         a2, t2
                  sraw         t5, s0, s4
                  c.bnez       s1, 115f
                  c.lui        t4, 14
                  mulw         t6, a0, a7
                  srli         a7, a6, 45
                  andi         s6, s11, 1877
                  divuw        s3, s11, sp
                  sraiw        t6, s0, 1
113:              lui          sp, 467582
                  div          a4, t0, a7
115:              remw         a5, s11, s6
116:              c.add        a3, t1
                  srliw        t5, a4, 2
                  divu         s9, s3, a5
                  and          a7, s10, s9
                  ori          a5, s3, 416
                  andi         t2, zero, 1680
                  c.beqz       a3, 128f
                  srli         t6, a1, 60
                  bge          a5, a0, 127f
                  mulh         a4, t1, a5
                  c.xor        s0, s0
127:              srlw         s11, a6, s8
128:              srli         s8, s10, 60
                  c.slli       t4, 19
                  c.and        a0, s0
                  srl          s3, s7, t4
                  subw         a5, tp, s8
                  srl          s1, a0, t2
                  sllw         s11, t6, zero
                  c.and        a3, a2
                  div          a2, s11, gp
                  xori         gp, a7, 2010
                  sllw         a4, tp, s8
                  c.slli       gp, 23
                  remuw        a0, t4, s9
                  andi         sp, s7, 162
                  andi         s3, s10, 1333
                  sraw         ra, t0, t0
                  xor          s6, ra, s7
                  remu         s2, s1, s7
                  c.bnez       a3, 155f
                  andi         s0, s7, 1612
                  c.slli       t2, 13
                  add          a5, ra, a1
                  sltu         t2, s7, a2
                  lui          t6, 460286
                  c.srli       a0, 22
                  nop
                  srl          s10, a3, t4
155:              sraiw        s3, tp, 22
                  sraw         a5, gp, s4
                  nop
                  c.bnez       s1, 176f
                  c.slli       s10, 8
                  sub          sp, tp, t3
                  blt          s11, t0, 172f
                  c.lui        t1, 24
                  addi         s0, a0, 109
                  srli         t5, t3, 36
                  c.sub        a3, a1
                  c.srli       a0, 21
                  c.subw       a0, a0
                  c.li         s5, 17
                  addw         s5, a6, s11
                  c.slli       ra, 30
                  andi         s8, t3, 948
172:              c.addiw      a7, 21
                  c.srai       s0, 1
                  xori         t1, zero, 1283
                  c.addi4spn   a5, sp, 624
176:              c.li         s4, -1
                  blt          s7, t5, 194f
                  addiw        s9, a4, 136
                  c.addi4spn   a4, sp, 432
                  bne          t2, s10, 191f
                  srli         s2, zero, 44
                  c.addi4spn   a3, sp, 736
                  and          t4, s8, t5
                  beq          s3, a5, 204f
                  srl          s3, a3, a6
                  c.bnez       a2, 194f
                  c.subw       a0, a0
                  c.bnez       s1, 199f
                  remu         t2, t1, zero
                  c.sub        s1, s1
191:              add          a7, t6, a7
                  rem          s10, t0, tp
                  mulhu        s6, t3, a2
194:              ori          t2, s10, -951
                  c.srli       s0, 27
                  divuw        ra, ra, a4
                  add          gp, s9, s7
                  ori          a6, a0, -1077
199:              c.slli       t0, 10
                  xori         a4, t6, -32
                  c.addw       a4, a4
                  c.srai       a0, 6
                  sraw         a2, s2, t2
204:              sub          t2, a0, a2
                  sraiw        sp, sp, 28
                  add          t5, a3, s5
                  c.slli       s6, 11
                  and          a3, a0, s10
                  c.addi4spn   a2, sp, 144
                  divu         t1, t3, t1
                  xor          s4, s2, s4
                  bgeu         a1, a3, 230f
                  beq          s6, t3, 220f
                  lui          s2, 1025545
                  remuw        sp, s11, s2
                  ori          s6, a7, -1342
                  srli         s2, ra, 8
                  c.bnez       a4, 229f
                  c.addiw      t3, 3
220:              sll          t0, s11, a3
                  blt          s8, a2, 240f
                  auipc        t1, 739545
                  remuw        s4, t4, a6
                  c.bnez       a2, 233f
                  c.slli       ra, 13
                  blt          a7, s5, 242f
                  addiw        gp, t3, 1527
                  xor          s6, t3, s1
229:              c.addi16sp   sp, 432
230:              c.srai       s0, 13
                  c.lui        s10, 20
                  c.addw       a0, a5
233:              blt          a7, s11, 244f
                  sllw         a5, a1, a0
                  lui          a6, 845940
                  addiw        a2, t2, 388
                  srlw         ra, t5, s6
                  c.nop
                  ori          t6, t5, -1035
240:              srai         zero, a2, 58
                  c.addi16sp   sp, -16
242:              mulw         s6, a7, a2
                  c.xor        s1, a3
244:              c.addiw      s11, 26
                  rem          s6, s1, t6
                  sraiw        s2, a3, 12
                  addw         s0, s0, s2
                  c.addi16sp   sp, 192
                  sra          a0, s0, t2
                  sra          s5, a4, t2
                  divu         t3, t0, s1
                  c.addi4spn   s0, sp, 704
                  mulhu        a0, s3, s8
                  srl          a5, s1, s0
                  remuw        s9, t3, s6
                  remu         s5, zero, sp
                  bltu         s0, s9, 267f
                  sltu         t6, zero, t1
                  srliw        s8, s11, 3
                  or           a4, t1, a3
                  c.srai       a5, 31
                  c.addi4spn   a2, sp, 368
                  c.nop
                  div          t1, t3, zero
                  c.addi       s10, -1
                  c.beqz       a5, 275f
267:              sltu         s11, a7, t2
                  c.xor        a5, s1
                  div          sp, s4, s8
                  sllw         s0, t3, s1
                  div          sp, a0, t1
                  and          s10, zero, a7
                  mulhu        t3, t5, sp
                  c.addi       s10, -1
275:              c.addi4spn   a4, sp, 16
                  c.addiw      s1, -1
                  srl          s4, a2, s3
                  slti         s3, s2, -1934
                  addw         s6, s0, t4
                  sll          s6, a3, t5
                  c.slli       s10, 11
                  srai         ra, s6, 34
                  remuw        s10, gp, a2
                  bltu         tp, t2, 301f
                  sltiu        a3, s8, -1080
                  sra          t4, s7, s3
                  and          t1, s8, a3
                  bgeu         s3, a2, 293f
                  sltu         t6, a3, gp
                  addiw        s4, s8, -1545
                  c.addi16sp   sp, 112
                  slt          t4, a3, a4
293:              or           s4, a3, s4
                  sllw         s4, s11, s8
                  divuw        t3, s7, s8
                  c.slli       t6, 9
                  mul          a3, ra, a7
                  c.beqz       a0, 309f
                  srl          a2, a4, zero
                  addiw        a3, zero, -1751
301:              mulh         s3, t2, s7
                  c.xor        a2, a0
                  add          a7, s8, s8
                  srl          s10, s3, ra
                  c.li         t5, -1
                  c.addiw      gp, -1
                  srlw         t2, t6, sp
                  c.beqz       a0, 327f
309:              c.srli       a3, 16
                  srliw        t6, t1, 21
                  remu         t0, a1, t1
                  c.srli       a4, 30
                  c.bnez       a0, 324f
                  c.li         t0, 24
                  remw         ra, a0, ra
                  sub          t0, s10, s4
                  srl          t2, t2, s11
                  beq          t0, a2, 321f
                  beq          t2, ra, 336f
                  addiw        sp, a1, -978
321:              mulhu        gp, s10, a5
                  c.xor        s1, a1
                  c.srai       a5, 17
324:              remuw        t5, s7, zero
                  remu         sp, t5, s2
                  xori         s11, s8, -1500
327:              c.addi       s11, -1
                  c.and        s0, a5
                  beq          s5, gp, 336f
                  c.beqz       a0, 341f
                  remu         s1, s0, a3
                  andi         t1, t2, 1645
                  srl          t1, s4, a2
                  srlw         t2, a1, a2
                  divuw        s8, s3, s10
336:              c.beqz       s0, 353f
                  mul          s1, gp, s10
                  c.sub        a3, a3
                  bltu         s1, s3, 359f
                  srli         sp, s4, 54
341:              slliw        t1, a2, 1
                  c.or         a5, a4
                  srli         s9, s4, 14
                  c.srli       a3, 2
                  remu         t6, t2, s7
                  subw         t2, s10, t4
                  c.subw       a5, a4
                  slti         t6, s10, -1100
                  srli         a5, s8, 45
                  remw         a6, a5, s4
                  mulhu        a6, gp, a3
                  c.nop
353:              divu         a7, a4, s4
                  sllw         t3, a6, s6
                  auipc        ra, 724797
                  slti         a0, t4, -1071
                  bgeu         a0, zero, 362f
                  divw         s5, t3, zero
sub_4_27:         jal          ra, 15f
0:                jal          t1, 17f
1:                c.j          0b
2:                jal          a3, 13f
3:                jal          ra, 8f
4:                c.j          3b
5:                c.j          7f
6:                c.j          18f
7:                jal          ra, 2b
8:                c.j          11f
9:                jal          ra, 12f
10:               c.j          4b
11:               c.j          16f
12:               c.j          6b
13:               jal          ra, 14f
14:               c.j          9b
15:               jal          ra, 10b
16:               c.j          5b
17:               c.j          19f
18:               c.j          1b
19:               slt          t5, a4, s1
359:              remw         s10, s1, t5
                  c.or         a4, a1
                  lui          s4, 470115
362:              c.addiw      sp, 21
                  c.add        t2, t5
                  addiw        s10, a2, -806
                  c.add        s8, s0
                  sllw         s8, a2, tp
                  c.andi       s0, 8
                  sll          s8, s2, tp
                  addi         s3, t6, -528
                  sllw         t5, s11, t0
                  c.addi       s0, 15
                  addi         t3, t6, 1142
                  mul          s6, a2, a7
                  addi         s3, s2, 804
                  remuw        s4, s4, a4
                  sltiu        s4, a2, -670
                  sraw         sp, t4, zero
                  bgeu         s6, a1, 384f
                  nop
                  srl          a5, a2, a7
                  divw         a6, s7, a5
                  sub          s11, sp, a3
                  remu         s10, a0, a0
384:              c.addi16sp   sp, 240
                  remw         t6, a3, s0
                  c.add        sp, s4
                  sraw         zero, t2, s10
                  lui          t4, 708285
                  sll          t6, s2, a7
                  c.srli       a4, 2
                  mulhsu       t4, a3, a7
                  lui          s8, 12532
                  divuw        zero, s4, ra
                  c.li         s10, 18
                  bgeu         t2, s5, 413f
                  c.srai       a3, 9
                  or           s3, s9, t0
                  div          s4, s9, t4
                  c.addi       s0, -1
                  remuw        a4, t6, a1
                  c.addi4spn   a2, sp, 944
                  remuw        s10, t1, s0
                  slt          t6, a7, a3
                  srli         s10, ra, 35
                  addiw        a0, s9, 1548
                  blt          s4, t1, 417f
                  c.and        s1, a4
                  remw         t4, s3, tp
                  div          s10, t6, t2
                  srliw        a6, s5, 13
                  slliw        ra, a4, 10
                  addi         a6, a4, 1037
413:              divw         s10, s7, a1
                  sub          s6, t4, s0
                  c.li         a3, 9
                  slt          s5, s7, t3
417:              slt          t0, s3, s11
                  bltu         sp, ra, 429f
                  c.addi4spn   a2, sp, 16
                  srl          ra, zero, zero
                  divw         a2, ra, s6
                  c.lui        t0, 20
                  or           t6, s7, a4
                  c.addiw      s2, -1
                  c.addi4spn   a2, sp, 448
                  addiw        s2, s0, 1353
                  mulhsu       a3, s1, t4
                  mul          s8, s11, a1
429:              slliw        t5, t2, 20
                  c.addi16sp   sp, 480
                  slliw        t3, s7, 24
                  c.lui        t3, 16
                  srl          t1, zero, s0
                  auipc        a0, 59806
                  subw         a4, a4, a1
                  ori          t1, a3, 1563
                  blt          ra, zero, 445f
                  and          t4, ra, s10
                  c.beqz       a0, 445f
                  c.addw       s1, s1
                  divw         s9, t5, s4
                  xori         t6, s9, -144
                  c.mv         t4, s5
                  c.addw       s0, a2
445:              divuw        a7, t5, s2
                  addiw        s0, s1, 946
                  c.add        a7, s3
                  add          s5, a3, a1
                  and          a2, t2, s1
                  srli         t5, sp, 58
                  remuw        t2, a7, t4
                  bltu         tp, s10, 460f
                  srliw        s6, a2, 9
                  c.and        a2, a2
                  c.lui        a0, 28
                  sll          t6, s1, a2
                  ori          s1, s8, -869
                  srai         t6, a3, 63
                  c.beqz       a3, 468f
460:              slti         s5, a6, 1009
                  addi         a5, s7, 1736
                  c.beqz       a3, 471f
                  c.lui        s2, 1
                  remuw        s3, a0, s1
                  c.addiw      a6, -1
                  addi         gp, a6, -751
                  c.subw       a2, a4
468:              slti         t1, t4, -1915
                  blt          s6, gp, 475f
                  srai         a6, s10, 31
471:              c.xor        a5, a1
                  c.nop
                  sraw         t3, a2, a6
                  c.lui        a6, 19
475:              sra          a5, s1, t4
                  and          s10, s4, a2
                  c.addiw      t4, 25
                  c.beqz       a3, 485f
                  div          a3, s7, s3
                  lui          a7, 540271
                  c.srli       s1, 9
                  c.subw       a5, a1
                  add          s11, zero, s5
                  mulhu        s1, a5, t2
485:              or           s5, tp, s1
                  c.slli       t5, 9
                  bne          t1, a1, 503f
                  c.li         s10, 23
                  c.andi       s0, -1
                  ori          s2, s2, 345
                  c.srli       a2, 29
                  or           t0, t2, s10
                  srl          s10, t2, s7
                  c.sub        a5, a4
                  sltu         t5, a5, s7
                  c.slli       gp, 15
                  mulw         s9, s3, s3
                  slt          s1, s0, s8
                  sllw         a4, a4, a4
                  auipc        t5, 513560
                  sra          s5, zero, gp
                  c.beqz       a4, 511f
503:              c.lui        s1, 4
                  slli         s10, t4, 47
                  sll          ra, a6, s5
                  c.xor        a5, a1
                  srli         a0, t5, 41
                  auipc        s10, 789638
                  lui          a6, 328780
                  c.bnez       a4, 528f
511:              sll          ra, zero, zero
                  c.addi       gp, -1
                  bge          t0, s1, 531f
                  or           a7, gp, s11
                  mul          a2, tp, a4
                  slt          a4, s2, a4
                  slti         s1, s3, 714
                  nop
                  slli         a3, t1, 52
                  c.or         s1, a4
                  addiw        s5, s9, 317
                  sltu         a3, s3, s8
                  add          t5, s2, t0
                  c.addw       s0, s0
                  mulw         s0, t0, a2
                  divu         zero, s8, a2
                  sltiu        t0, s4, 820
528:              c.addi16sp   sp, -16
                  c.addw       a5, a2
                  sra          a6, t5, s5
531:              sltiu        s9, s4, -1922
                  div          s1, s3, s0
                  srai         s3, a0, 56
                  beq          t1, gp, 545f
                  srai         s2, s4, 22
                  xor          t1, s4, s8
                  nop
                  divuw        s1, t4, s10
                  add          t0, s5, t3
                  slliw        a6, sp, 2
                  sll          t4, s4, a4
                  addi         s2, s2, 499
                  ori          s11, gp, 1057
                  slli         s10, s11, 12
545:              ori          ra, t1, -899
                  divu         s2, a7, sp
                  c.subw       a2, a3
                  xori         ra, s6, -363
                  srai         ra, a7, 3
                  remuw        a7, sp, s0
                  remw         t4, zero, t1
                  c.or         s0, a5
                  auipc        gp, 104466
                  slliw        t4, t4, 19
                  blt          s9, t0, 564f
                  c.li         a6, 12
                  blt          t1, a5, 568f
                  srai         a7, t1, 55
                  c.andi       s0, 20
                  or           s3, a5, s6
                  addiw        s0, ra, -1261
                  slliw        t2, s11, 7
                  sll          t2, s0, sp
564:              c.sub        a5, a4
                  addiw        a3, s10, -266
                  blt          a4, t1, 582f
                  div          s5, s6, s9
568:              sra          s3, s1, s7
                  sllw         s0, s7, t3
                  rem          t1, s8, s3
                  lui          s5, 123374
                  mulw         t5, ra, s8
                  add          s11, a2, t0
                  c.sub        a4, a5
                  c.andi       s1, 30
                  slti         t1, s6, -918
                  divw         a3, s9, s1
                  c.lui        s1, 26
                  andi         zero, t4, 1550
                  c.addiw      ra, 16
                  beq          tp, s7, 592f
582:              c.mv         t5, a4
                  srlw         s10, zero, t0
                  c.beqz       s0, 587f
                  srl          s10, gp, a6
                  c.nop
587:              xori         a2, t1, -1019
                  or           t4, s6, s0
                  sltiu        t4, t1, -957
                  nop
                  ori          t2, gp, -1221
592:              mulhsu       a5, s10, t3
                  c.beqz       a0, 603f
                  sra          s8, gp, sp
                  divw         t6, tp, s5
                  c.addi16sp   sp, 224
                  bgeu         t3, t5, 614f
                  ori          t6, gp, -628
                  bltu         tp, s2, 608f
                  divuw        s3, s3, tp
                  lui          a5, 860660
                  sllw         s11, a2, s7
603:              addw         sp, s3, s2
                  lui          t2, 479239
                  c.and        s0, a3
                  c.addiw      s2, -1
                  bgeu         t5, s5, 613f
608:              subw         zero, s7, s11
                  andi         s10, s10, 1942
                  sub          gp, s10, s7
                  c.slli       t5, 31
                  slt          a0, sp, t0
613:              sra          s8, tp, s0
614:              divw         s8, t1, a3
                  divuw        s9, a1, t0
                  bne          s3, t5, 625f
                  addi         sp, a6, -480
                  sraw         a6, t0, zero
                  c.lui        s2, 24
                  addiw        gp, a2, -73
                  rem          a7, sp, a0
                  mul          s9, t4, tp
                  c.andi       a5, -1
                  mul          s1, s9, a3
625:              slli         s11, zero, 21
                  sraiw        t2, t2, 3
                  c.add        sp, a1
                  srliw        zero, a5, 21
                  srliw        s4, s10, 0
                  c.add        gp, tp
                  divw         ra, tp, s8
                  mulh         s3, gp, sp
                  sra          a4, t6, s7
                  sltiu        s2, a4, 961
                  lui          ra, 902335
                  rem          t5, a2, t5
                  addw         s8, s4, a1
                  divw         t2, s1, a7
                  c.slli       s6, 3
                  c.slli       a5, 11
                  mul          s10, t1, a6
                  sltu         t5, ra, t0
                  c.lui        a7, 23
                  slti         s3, s6, 931
                  srli         gp, s6, 33
                  remuw        a0, s3, a5
                  xor          a4, s3, s2
                  srlw         gp, a4, s5
                  sraiw        a3, s10, 14
                  c.or         a5, s1
                  sltiu        t2, gp, 382
                  c.xor        a0, a1
                  sraw         t5, s1, a7
                  divw         a2, s1, s4
                  divw         a5, s1, s6
                  sraw         s9, s9, s7
                  slli         zero, s3, 55
                  c.and        a3, a0
                  bgeu         a6, t3, 678f
                  remw         s1, s11, a0
                  c.and        s0, a2
                  c.bnez       s1, 682f
                  remuw        a6, a4, s0
                  ori          s8, s1, -505
                  slli         t6, s1, 57
                  mulhu        t1, s1, s9
                  divuw        s4, a6, s4
                  c.srai       a4, 23
                  nop
                  mulhsu       s3, s10, t4
                  beq          s0, a7, 676f
                  mulw         a5, t1, s3
                  c.slli       s10, 16
                  and          s1, t6, a6
                  c.nop
676:              rem          t5, s4, s1
                  c.li         ra, -1
678:              sraw         s0, gp, t4
                  remw         t0, a5, a7
                  xori         a3, t3, 1305
                  srli         s4, s11, 23
682:              srlw         t6, s1, s4
                  ori          a5, t0, 1044
                  divu         s4, a6, t4
                  mulhsu       s11, t2, t6
                  lui          a5, 749150
                  c.addi       a0, -1
                  remu         s11, s6, s6
                  srli         s5, t4, 10
                  c.nop
                  addw         s5, a6, t2
                  c.srli       a3, 19
                  c.addi16sp   sp, 96
                  bge          s0, a4, 699f
                  c.beqz       a5, 701f
                  blt          a5, t3, 702f
                  c.sub        a0, s0
                  c.sub        s1, a5
699:              c.subw       a2, a3
                  slli         gp, s3, 60
701:              sll          a7, s3, zero
702:              mulh         t0, a5, a4
                  sra          a4, tp, a6
                  mulh         s9, a2, t2
                  c.addw       a5, a3
                  lui          a4, 418532
                  xori         a7, s3, -1921
                  blt          a5, a1, 719f
                  divw         s1, a0, s0
                  andi         s10, s3, -2037
                  srl          s6, a0, tp
                  c.mv         s6, s11
                  c.addw       a5, a2
                  c.li         a5, 28
                  xori         a4, s2, -1011
                  slli         t2, sp, 39
                  xori         s11, s8, -458
                  slti         s10, s8, -1773
719:              mulhsu       s1, a4, t2
                  slliw        t5, ra, 14
                  c.subw       a4, a3
                  c.add        s5, gp
sub_4_31:         jal          ra, 8f
0:                jal          s10, 1f
1:                jal          ra, 11f
2:                c.j          10f
3:                jal          ra, 0b
4:                jal          gp, 5f
5:                c.j          2b
6:                jal          t1, 7f
7:                jal          ra, 3b
8:                c.j          6b
9:                jal          ra, 12f
10:               jal          ra, 9b
11:               c.j          4b
12:               slli         zero, s9, 17
                  sltu         s8, a7, s8
                  remuw        t3, s2, t1
                  c.addw       s0, a1
                  srlw         t4, t2, s0
                  subw         zero, s6, t4
                  and          t6, t1, a5
                  sraiw        s0, a5, 30
                  c.addi4spn   s0, sp, 544
                  addw         a2, s0, s1
                  divw         s5, a1, a6
                  c.and        a2, a2
                  c.addw       s0, a3
                  c.li         t4, -1
                  divw         s10, t6, s8
                  xor          s0, s5, s4
                  xori         t1, s0, -87
                  subw         a6, s6, s1
                  beq          s6, a3, 751f
                  or           s4, a5, t6
                  sub          a5, a1, a5
                  c.addi4spn   a4, sp, 336
                  c.addi16sp   sp, 320
                  auipc        t3, 594281
                  sra          zero, a6, a3
                  c.addi       a2, 18
                  bne          s8, a5, 766f
                  c.srli       a5, 19
                  c.slli       a7, 4
751:              c.addi4spn   a0, sp, 736
                  remuw        ra, gp, t4
                  sltu         t2, gp, t0
                  remw         a0, s5, s8
                  sllw         gp, s8, t4
                  c.beqz       a0, 765f
                  c.addi16sp   sp, 416
                  bge          s7, t0, 775f
                  sllw         t0, a7, s5
                  bgeu         s9, a0, 778f
                  mulw         a7, s0, t0
                  c.addi       a2, 16
                  add          t1, a7, zero
                  divuw        gp, t5, a0
765:              xor          a3, a4, a4
766:              c.andi       a5, 26
                  sra          zero, s4, s11
                  addw         zero, s7, ra
                  mulw         a5, s4, t0
                  c.slli       s8, 16
                  c.add        t0, a3
                  c.andi       a0, -1
                  srlw         gp, a4, t6
                  c.nop
775:              c.sub        s0, a1
                  bne          t1, t5, 783f
                  addi         s0, s6, 221
778:              addi         s4, t4, -850
                  bgeu         s2, zero, 787f
                  c.srli       a3, 12
                  c.addw       a0, s0
                  addw         s11, s8, t6
783:              c.srai       a5, 1
                  c.srli       a3, 3
                  remuw        a5, t1, s2
                  srai         t1, t4, 37
787:              sra          s2, s3, s0
                  mulw         t2, sp, s5
                  c.mv         a2, s11
                  divw         s8, t1, ra
                  divw         s0, tp, s8
                  c.addiw      s2, -1
                  andi         a0, t1, 1154
                  sltiu        a7, s7, 1653
                  addw         t2, s6, t2
                  mul          s10, a6, a5
                  addw         ra, s1, s6
                  srl          s3, a0, a7
                  srli         s5, t2, 1
                  srai         s4, s1, 13
                  remu         s2, a6, s9
                  auipc        s9, 1035350
                  auipc        gp, 126326
                  srl          t1, s9, s11
                  sltiu        a5, s0, -1218
                  ori          s4, s2, 206
                  c.sub        a4, a1
                  c.slli       gp, 7
                  srai         s2, s6, 29
                  sraw         t1, t4, s4
                  remw         s9, s7, s2
                  sraiw        zero, a4, 14
                  beq          t5, a7, 820f
                  mulw         a3, s7, a4
                  add          s8, s11, s6
                  sll          s0, s4, s7
                  add          s4, s8, s9
                  c.beqz       a4, 829f
                  c.andi       a0, 13
820:              mulhu        a5, tp, s10
                  c.addi16sp   sp, -16
                  divu         s3, t6, s0
                  rem          t6, a6, t5
                  mulw         s9, s11, s3
                  addw         a0, a1, gp
                  c.or         a2, a4
                  c.andi       s0, -1
                  sltiu        s9, zero, -1976
829:              sll          s6, gp, s11
                  c.srai       a0, 2
                  slliw        s11, s2, 15
                  srai         ra, zero, 21
                  mul          t0, t2, a4
                  c.bnez       a3, 842f
                  mul          t2, s11, ra
                  nop
                  sllw         t4, s10, s8
                  ori          s3, s6, -817
                  remu         s4, a6, t2
                  c.and        s1, a5
                  c.addi       a4, -1
842:              c.li         t3, -1
                  c.nop
                  andi         a0, s4, 1806
                  mul          s10, a1, gp
                  bge          s3, sp, 863f
                  and          a6, s0, a4
                  ori          a5, s7, 162
                  srai         a6, s0, 50
sub_4_11:         jal          ra, 1f
0:                jal          ra, 6f
1:                jal          t4, 13f
2:                jal          t1, 3f
3:                c.j          4f
4:                c.j          5f
5:                c.j          11f
6:                jal          ra, 7f
7:                jal          ra, 2b
8:                jal          t1, 0b
9:                jal          ra, 15f
10:               c.j          14f
11:               jal          s9, 12f
12:               jal          ra, 9b
13:               jal          t1, 10b
14:               c.j          8b
15:               remu         a5, a5, zero
                  c.addi4spn   a3, sp, 832
                  remw         zero, s2, a5
                  srl          a2, t2, tp
                  beq          a4, a3, 864f
                  subw         t4, t2, s1
                  c.addi16sp   sp, 272
                  sra          t1, a7, s7
                  slt          s9, a5, s5
                  c.andi       a2, -1
                  c.srli       a2, 19
                  sub          s5, t3, a3
                  addiw        t5, t0, -708
                  c.and        a4, a4
863:              sraw         s9, ra, s11
864:              sll          s9, s3, a1
                  and          t5, s7, t1
                  c.addi16sp   sp, 480
                  slliw        t2, s1, 15
                  auipc        a7, 748412
                  divuw        t1, a7, s9
                  c.sub        a2, a0
                  xori         a2, a7, -1599
                  divuw        s6, a1, t1
                  c.srai       a5, 11
                  c.addiw      t1, -1
                  c.beqz       s0, 893f
                  srliw        t2, s8, 22
                  slliw        t4, s9, 31
                  slliw        s8, t5, 0
                  c.srli       s1, 29
                  c.addw       s1, a0
                  nop
                  c.addi16sp   sp, 256
                  c.addi4spn   s1, sp, 912
                  c.addi       s6, -1
                  bltu         zero, zero, 890f
                  sraiw        a7, s4, 29
                  auipc        t1, 698316
                  slti         zero, a2, 1111
                  slti         s11, t1, 295
890:              ori          a5, a2, 1223
                  slt          s8, a4, a4
                  addiw        t2, t2, -511
893:              sllw         a5, t6, a4
                  slti         a6, s8, -903
                  sraiw        sp, gp, 26
                  sraw         t5, t5, t2
                  remu         s9, t0, s3
                  remuw        t3, t1, s5
                  c.addi       s5, 6
                  c.mv         s11, s4
                  divw         zero, s0, a2
                  c.addi4spn   s0, sp, 528
                  c.or         a3, a4
                  divw         t4, t4, s1
                  c.addi4spn   s0, sp, 480
                  srli         a0, t3, 30
                  mulhsu       zero, sp, t1
                  bne          a0, s11, 917f
                  slliw        sp, ra, 10
                  mulhu        t3, s10, s9
                  bltu         t1, sp, 916f
                  slli         s2, a0, 47
                  subw         s0, s0, tp
                  c.nop
                  beq          t1, s11, 921f
916:              sltiu        a7, t1, -1653
917:              c.andi       s1, 9
                  sraiw        t4, t5, 27
                  divuw        s5, s9, a4
                  slti         a0, s4, 519
921:              c.srai       s1, 17
                  slli         a0, s8, 35
                  subw         a3, a6, s4
                  c.subw       s0, a5
                  mulw         t5, s4, s3
                  bge          t1, a5, 935f
                  c.addiw      t5, -1
                  c.li         s4, 18
                  mul          ra, a1, gp
                  bge          t3, s0, 938f
                  c.addi       t5, -1
                  mulh         t2, t6, a7
                  xor          t5, s8, s7
                  div          t5, s2, zero
935:              bgeu         t5, t6, 952f
                  subw         a7, t3, gp
                  c.mv         s9, tp
938:              sll          s3, s11, t0
                  lui          s5, 587096
                  sltiu        t3, s6, 168
                  divu         t0, zero, t6
                  sraiw        s5, s9, 13
                  sub          gp, a3, s5
                  c.addi16sp   sp, 384
                  srlw         s9, a5, s8
                  srai         s6, s1, 59
                  srliw        t3, s2, 23
                  xori         sp, ra, -1451
                  c.or         a0, a5
                  or           s9, t6, t5
                  c.srai       a0, 7
952:              c.lui        s8, 9
                  addiw        ra, s5, -605
sub_4_35:         jal          ra, 28f
0:                c.j          9f
1:                jal          ra, 15f
2:                jal          ra, 22f
3:                jal          ra, 8f
4:                jal          ra, 17f
5:                c.j          18f
6:                jal          ra, 13f
7:                jal          ra, 11f
8:                jal          gp, 30f
9:                c.j          25f
10:               c.j          2b
11:               jal          ra, 20f
12:               jal          ra, 26f
13:               jal          ra, 19f
14:               jal          t1, 27f
15:               jal          t1, 5b
16:               jal          s8, 21f
17:               c.j          14b
18:               c.j          3b
19:               jal          ra, 23f
20:               jal          gp, 1b
21:               jal          ra, 4b
22:               jal          t1, 24f
23:               c.j          10b
24:               c.j          0b
25:               jal          t1, 12b
26:               jal          ra, 7b
27:               jal          t1, 29f
28:               c.j          16b
29:               c.j          6b
30:               c.li         a7, 5
                  c.or         a4, a5
                  c.addi       a0, 5
                  bgeu         s5, a0, 967f
                  c.and        s1, a4
                  xori         a2, s9, -53
                  c.or         a4, a4
                  or           a4, t5, s10
                  blt          a7, s7, 967f
                  mulhu        t2, a2, a7
                  srli         s5, s9, 59
                  addiw        s1, zero, 869
                  divw         zero, s1, t6
                  c.addi4spn   a0, sp, 112
967:              c.li         s3, -1
                  bne          s1, sp, 986f
                  c.andi       s1, -1
                  sraiw        t0, ra, 8
                  srliw        t6, s0, 1
                  bgeu         s8, a1, 983f
                  c.or         a2, a5
                  remuw        zero, a7, a4
                  rem          s1, a0, s8
                  addi         a2, t6, 292
                  c.slli       a2, 12
                  add          a0, s0, gp
                  addiw        s3, ra, 521
                  and          s1, s10, s11
                  sltu         s6, a5, t4
                  addw         t0, a7, t4
983:              and          a7, tp, sp
                  sltu         s2, s9, tp
                  c.addw       a3, a2
986:              andi         sp, a2, 1335
                  remw         zero, sp, t4
                  c.add        s4, a4
                  slt          s4, s3, t1
                  beq          t5, a3, 1007f
                  srlw         s11, a7, t6
                  c.andi       s1, -1
                  c.addi       a0, 3
                  slti         t6, s2, -124
                  bne          s11, s9, 1005f
                  mulw         ra, t3, gp
                  c.srai       s0, 19
                  add          s0, s0, s3
                  sll          s2, zero, a7
                  lui          t4, 171174
                  srli         a5, s4, 25
                  sltiu        s3, s7, 1691
                  rem          a3, sp, t1
                  c.srai       a5, 19
1005:             c.sub        a0, a1
                  c.xor        a5, a1
1007:             blt          s1, s0, 1014f
                  c.xor        a5, a0
                  beq          t0, a2, 1020f
                  sllw         t1, s11, t3
                  c.beqz       s1, 1027f
                  c.li         a2, -1
                  srai         t3, s11, 54
1014:             c.andi       s1, -1
                  xor          t0, t0, tp
                  nop
                  mul          s2, s0, t4
                  divuw        t3, s0, s7
                  srl          t2, t6, s5
1020:             c.xor        a5, a3
                  sraw         a0, a1, a7
                  and          a3, s6, s6
                  c.addi       a4, 28
                  slt          a0, s7, s8
                  mulhsu       s5, t0, t3
                  slliw        a3, t5, 8
1027:             bgeu         s6, t4, 1035f
                  remw         s6, a6, s3
                  divw         t1, s3, s1
                  ori          a0, zero, -672
                  remw         sp, s1, a5
                  mulh         t6, s9, t0
                  beq          s1, s2, 1042f
                  sll          s1, s9, t5
1035:             bgeu         s11, s0, 1044f
                  c.and        a2, s1
                  divu         s11, t4, t1
                  auipc        s0, 1036992
                  c.subw       a2, a3
                  slti         zero, ra, 1677
                  c.mv         s2, s4
sub_4_37:         jal          ra, 22f
0:                c.j          17f
1:                jal          ra, 11f
2:                c.j          1b
3:                c.j          23f
4:                c.j          8f
5:                c.j          20f
6:                jal          t4, 5b
7:                c.j          12f
8:                jal          ra, 13f
9:                jal          t1, 21f
10:               jal          t1, 9b
11:               jal          ra, 6b
12:               c.j          3b
13:               c.j          2b
14:               c.j          16f
15:               jal          ra, 18f
16:               c.j          4b
17:               jal          ra, 14b
18:               jal          ra, 0b
19:               jal          ra, 10b
20:               jal          ra, 19b
21:               jal          ra, 7b
22:               c.j          15b
23:               sraiw        s0, t0, 18
1042:             sltu         a3, t0, s6
                  slti         t2, s5, 133
1044:             sllw         a6, s5, s3
                  subw         t5, a5, s8
                  c.srai       a3, 23
                  sraw         sp, zero, s8
                  divu         gp, a5, a1
                  remw         a6, tp, s9
                  sub          t3, a0, t6
                  divw         t3, t2, sp
                  mulhsu       s3, t6, s1
                  bgeu         t6, s4, 1071f
                  c.sub        s0, a4
                  beq          sp, a3, 1074f
                  srai         a7, a4, 62
                  srliw        s8, s3, 2
                  c.xor        s0, a2
                  c.bnez       a2, 1062f
                  bne          zero, t0, 1071f
                  sltiu        a2, gp, 1935
1062:             sub          a2, sp, s4
                  bgeu         t2, s11, 1083f
                  c.or         a2, a5
                  subw         s3, sp, a6
                  mulw         t4, a7, t0
                  addw         sp, a5, t5
                  mulw         a4, ra, s3
                  bltu         ra, s10, 1076f
                  mulw         t6, a6, s8
1071:             slt          gp, s6, t1
                  mulh         s8, s9, a6
                  divu         t5, a5, s9
1074:             c.beqz       s1, 1085f
                  addw         s5, t3, t4
1076:             addw         s11, a0, a1
                  c.and        a2, a0
                  sra          t0, gp, a3
                  sltiu        t2, s1, 1858
                  div          a6, s3, tp
                  c.subw       a3, a0
                  slti         a3, a5, -717
1083:             andi         s5, zero, -545
                  c.slli       s1, 20
1085:             bge          a6, t1, 1103f
                  sltiu        t2, s7, 1003
                  srlw         a0, s9, s4
                  sll          s0, s6, s8
                  c.andi       s0, -1
                  c.addiw      a3, 13
                  andi         ra, a3, -231
                  c.addi4spn   s0, sp, 368
                  sllw         ra, tp, tp
                  ori          s4, s11, 1264
                  c.srai       a0, 13
                  mulh         a6, s1, ra
                  remuw        t6, s4, a3
                  slli         gp, s5, 18
                  sraw         t4, zero, gp
                  c.srai       s1, 31
                  c.srli       a4, 4
                  mulh         s6, t4, t4
1103:             subw         s1, t4, s8
                  c.add        t4, s2
                  mulh         gp, a1, zero
                  c.nop
                  and          s6, s0, t6
                  sltu         ra, s11, a2
                  mulw         sp, s0, sp
                  srai         t1, a7, 33
                  slt          a6, t0, t3
                  addw         t5, gp, s11
                  bgeu         t0, t0, 1130f
                  mul          a6, s7, a7
                  srliw        s1, a5, 9
                  c.mv         sp, s11
                  sra          t4, s11, t6
                  slliw        t1, sp, 24
                  c.addi       a2, 25
                  c.nop
                  bge          a0, s2, 1132f
                  srli         ra, a6, 9
                  nop
                  blt          tp, s10, 1130f
                  rem          zero, s9, s11
                  c.andi       a3, -1
                  c.lui        t5, 9
                  andi         t6, t3, -925
                  or           s0, t1, s4
1130:             xor          t3, a6, tp
                  bne          gp, a4, 1139f
1132:             remw         s6, a2, t2
                  bgeu         s7, s7, 1150f
                  divu         s10, t3, t0
                  or           s10, gp, a5
                  bge          s7, t4, 1147f
                  c.nop
                  xor          t0, a5, t5
1139:             c.addi16sp   sp, -16
                  divu         s10, a6, zero
                  sub          a4, tp, s6
                  bltu         a3, s0, 1151f
                  c.xor        a3, a0
                  remw         s5, gp, a7
                  lui          s3, 929521
                  divu         t2, t2, tp
1147:             c.nop
                  c.addi       t0, 10
                  sll          zero, a6, s8
1150:             c.srli       s0, 28
1151:             sltiu        s0, t2, -815
                  c.addi4spn   a3, sp, 816
                  mulw         s3, zero, t0
                  mulh         s10, zero, a2
                  divuw        s2, a2, a1
                  remuw        gp, s2, t3
                  bne          s10, t2, 1168f
                  bgeu         a4, s9, 1167f
                  c.mv         t0, s5
                  c.addiw      a3, -1
                  slli         t0, s11, 2
                  c.addi4spn   a4, sp, 752
                  rem          s8, zero, t6
                  c.addi16sp   sp, -16
                  c.add        t3, a1
                  bne          s1, t2, 1177f
1167:             add          t1, s5, t3
1168:             c.slli       a5, 13
                  c.addi16sp   sp, -16
                  mulh         s2, s8, s3
                  xori         s9, s2, -919
                  c.srli       a2, 25
                  sraw         a3, s6, s1
                  sltiu        a4, a3, 892
                  slliw        gp, gp, 12
                  c.addiw      sp, 21
1177:             mulh         t0, s10, t1
                  c.addi       a6, -1
                  srai         t0, t6, 39
                  and          t5, t6, t6
                  rem          a6, t5, zero
                  divu         a0, s5, a6
                  c.srai       a4, 26
                  mulw         s10, s10, sp
                  divuw        a5, t5, a5
                  addi         a5, s6, -1353
                  or           t4, tp, a1
                  c.bnez       a0, 1194f
                  blt          a0, a0, 1207f
                  xori         s5, ra, -2027
                  srlw         t6, s0, t6
                  sltiu        a3, s7, 1320
                  mulw         s5, s11, s4
1194:             slt          s5, s10, zero
                  c.and        s1, a3
                  sraw         t4, t2, a5
                  slti         s8, s6, -1194
                  c.bnez       a4, 1217f
                  sllw         sp, s2, a2
                  c.srai       a4, 6
                  auipc        a4, 712470
                  remu         a2, gp, s0
                  slli         sp, t4, 41
                  c.bnez       a0, 1215f
                  addi         s11, s11, -919
                  slti         s11, t6, -1853
1207:             sltiu        t6, s6, -1817
                  slt          s6, s9, a2
                  c.bnez       a2, 1212f
                  nop
                  addw         s4, t2, gp
1212:             divu         a5, t6, a1
                  sllw         t6, s3, s11
                  addw         a6, s7, a7
1215:             rem          zero, a2, zero
                  sraiw        s4, s1, 0
1217:             srli         s11, gp, 62
                  c.bnez       a5, 1235f
                  nop
                  srai         t3, s3, 22
                  nop
                  mulhu        s2, s8, s6
                  mulw         sp, tp, a5
                  c.nop
                  divu         zero, t3, gp
                  remuw        s6, a1, a4
                  sraiw        s11, t0, 11
                  lui          a0, 10629
                  or           t4, s5, t6
                  bgeu         a6, s11, 1248f
                  c.sub        a3, a0
                  sltu         s1, s10, t5
                  c.sub        a3, s0
                  sraiw        s3, t2, 29
1235:             srai         sp, a1, 16
                  bge          s7, a0, 1243f
                  and          t2, s5, t5
                  bge          s2, t4, 1244f
                  c.slli       a6, 4
                  c.lui        s5, 21
                  c.srai       s0, 22
                  mulh         a0, a6, a7
1243:             bltu         s2, s7, 1252f
1244:             lui          s8, 900751
                  c.slli       t0, 9
                  mulh         a2, s4, t2
                  slt          a4, s9, t6
1248:             sllw         zero, sp, a3
                  mulh         t4, gp, a6
                  subw         t4, a4, zero
                  bge          t2, a2, 1257f
1252:             sllw         s4, a2, zero
                  bge          t2, t1, 1271f
                  c.srai       a2, 9
                  addi         s8, s10, -1635
                  srlw         s4, s11, s9
1257:             divuw        a3, a3, a1
                  xori         s5, s6, -1817
                  c.nop
                  sltiu        a3, gp, 362
                  nop
                  bne          ra, a5, 1273f
                  auipc        a5, 540316
                  div          s8, a5, t2
                  mul          s11, s2, s3
                  andi         t0, a2, 316
                  c.sub        a2, a1
                  sraw         a2, s4, s0
                  sllw         sp, s3, a7
                  slliw        s5, s6, 3
1271:             auipc        a7, 398874
                  bltu         a3, ra, 1283f
1273:             auipc        s11, 126202
                  subw         a3, gp, t2
                  lui          s5, 527357
                  c.beqz       a0, 1285f
sub_4_1:          jal          ra, 14f
0:                c.j          1f
1:                c.j          9f
2:                c.j          7f
3:                c.j          13f
4:                jal          ra, 2b
5:                c.j          16f
6:                c.j          15f
7:                jal          ra, 3b
8:                c.j          17f
9:                jal          ra, 10f
10:               jal          t1, 11f
11:               jal          t1, 5b
12:               c.j          18f
13:               c.j          8b
14:               c.j          4b
15:               jal          s11, 0b
16:               c.j          12b
17:               c.j          6b
18:               srliw        s4, s0, 2
                  c.srai       s0, 13
                  c.li         s9, 8
                  remu         t0, t1, a7
                  addiw        s4, a6, 1342
                  c.and        a3, a4
                  c.addiw      t4, 16
1283:             c.addiw      gp, 8
                  c.add        s0, a7
1285:             mul          s2, t6, s2
                  c.nop
                  beq          t5, s4, 1295f
                  or           s9, s7, zero
                  srl          t3, a1, a6
                  remuw        s1, t0, s5
                  c.lui        a2, 2
                  c.or         s0, a2
                  subw         s9, a4, a4
                  sll          a3, s8, s11
1295:             c.srli       s1, 7
                  c.li         s8, 5
                  addiw        s0, ra, -490
                  srl          s5, zero, t2
                  sub          s8, a5, t2
                  bltu         a4, sp, 1316f
                  divu         t0, gp, tp
                  addw         a6, t5, s5
                  blt          t3, zero, 1308f
                  sraw         s5, s2, zero
                  xor          gp, a2, t3
                  remu         zero, tp, s10
                  c.sub        a0, a0
1308:             c.add        a5, a4
                  slt          t4, a5, t3
                  c.subw       a5, s1
                  sub          gp, a6, s7
                  add          t0, a2, s2
                  sraw         s8, tp, a3
                  c.addiw      s9, -1
                  sllw         sp, a5, a1
1316:             mul          t2, t2, t4
                  ori          a3, t4, -390
                  mulh         t0, a7, s3
                  or           s4, s4, t3
                  ori          s0, t0, 1828
                  sltu         t3, s8, ra
                  subw         t0, a0, t4
                  sll          s11, t5, a6
                  c.add        a0, a1
                  sltiu        a3, a7, 177
                  bgeu         gp, gp, 1343f
                  sraw         s9, tp, a3
                  bge          t2, s2, 1335f
                  and          s5, a1, s11
                  remuw        s11, t0, s9
                  c.addw       a4, a2
                  slti         a4, s8, -2019
                  div          a3, sp, t6
                  c.slli       gp, 15
1335:             or           s8, ra, s8
                  beq          t0, ra, 1346f
                  or           s0, t4, s0
                  rem          s9, a3, t6
                  addw         t6, s4, a6
                  bltu         a5, s9, 1345f
                  mul          s10, s11, t6
                  srlw         a6, t6, s9
1343:             c.srai       a3, 27
                  c.srli       a5, 19
1345:             mulhu        t4, a4, s10
1346:             c.addi4spn   a3, sp, 64
                  remu         zero, a7, s10
                  c.mv         s6, a3
                  sltu         s11, t0, t2
                  or           t0, gp, s10
                  c.and        a5, a4
sub_4_48:         jal          ra, 5f
0:                jal          t1, 4f
1:                jal          ra, 17f
2:                c.j          9f
3:                jal          ra, 0b
4:                jal          ra, 11f
5:                c.j          12f
6:                jal          ra, 14f
7:                c.j          13f
8:                c.j          3b
9:                jal          ra, 6b
10:               jal          ra, 2b
11:               jal          ra, 1b
12:               c.j          15f
13:               c.j          8b
14:               c.j          7b
15:               jal          ra, 16f
16:               c.j          10b
17:               c.addi4spn   a2, sp, 864
                  divuw        a6, s6, s8
                  rem          s2, a4, t0
                  xori         t0, gp, -71
                  c.srli       a5, 14
                  rem          s1, t1, s4
                  srl          a3, tp, s11
                  c.addi16sp   sp, 352
                  divu         s9, s7, a3
                  nop
                  addi         s11, t3, 761
                  addw         s3, s7, s0
                  c.nop
                  c.mv         ra, t3
                  beq          s1, a4, 1385f
                  slliw        sp, s0, 14
                  or           s8, gp, s10
                  xor          s2, a2, a2
                  slliw        ra, a1, 22
                  c.srli       a2, 6
                  remw         a7, s9, s7
                  c.addiw      a2, 20
                  addi         t6, t3, 572
                  beq          a0, t2, 1380f
                  c.bnez       s0, 1385f
                  div          a0, a3, s6
                  rem          t4, s3, t5
                  lui          s6, 306869
                  auipc        s3, 213491
1380:             srliw        a2, t6, 14
                  srlw         s6, a0, a1
                  srli         a2, a0, 63
                  divu         t5, a5, s11
                  or           s2, a5, t2
1385:             c.andi       a4, -1
                  mulh         a0, t2, s6
                  divuw        t6, s2, s2
                  sllw         t2, s1, ra
                  c.add        s11, s1
                  c.and        a4, a3
                  c.nop
                  c.and        a0, s0
                  xori         t1, s3, -795
                  srl          t2, s10, s8
                  or           s11, t0, s8
                  divw         a2, s0, zero
                  rem          t1, a6, a7
                  c.bnez       a3, 1415f
                  mulhsu       s1, ra, a2
                  c.sub        a0, a1
                  c.beqz       s0, 1419f
                  c.addw       a3, a4
                  c.xor        a3, a5
                  c.mv         s2, t1
                  c.addw       s1, a5
                  c.nop
                  c.and        s1, a0
                  c.beqz       s0, 1416f
                  divu         s8, a6, t4
                  sub          t5, s0, s0
                  blt          a6, a7, 1419f
                  c.addi       t4, 14
                  c.slli       s8, 21
                  addw         s8, a6, s8
1415:             xori         t3, sp, -1972
1416:             sraw         s0, s2, t4
                  c.mv         a5, a4
                  c.subw       s1, s0
1419:             srl          a2, a0, a6
                  srlw         t1, s3, s11
                  mul          t5, a1, s6
                  blt          zero, t0, 1428f
                  div          s1, ra, s6
                  bltu         a7, a7, 1441f
                  c.xor        s0, a3
                  c.subw       a3, s1
                  c.slli       s9, 21
1428:             mulhu        a7, t5, s11
                  c.andi       a5, -1
                  slliw        s1, s4, 28
                  mulhu        s11, s11, s8
                  c.srai       a4, 28
                  srliw        s6, a5, 1
                  remw         a5, s8, gp
                  subw         s11, a0, s0
                  bne          s9, ra, 1442f
                  mulh         ra, a2, a3
                  mul          a0, a6, t1
                  mulhsu       ra, t0, a0
                  lui          s6, 1000142
1441:             xori         t4, s4, -1376
1442:             c.addiw      s1, 21
                  sllw         a0, a6, t6
                  mul          a0, s9, a1
                  c.sub        a2, s0
                  bltu         s9, t6, 1455f
                  bge          s8, s3, 1458f
                  mul          a3, a5, t4
                  lui          t2, 498857
                  c.beqz       a3, 1461f
                  andi         s2, zero, -1435
                  c.add        t5, ra
                  c.lui        s8, 23
                  srl          ra, s4, s7
1455:             sllw         s10, a1, s8
                  c.subw       a4, a4
                  remw         ra, s9, t2
1458:             lui          s6, 211410
                  c.srai       a0, 13
                  add          t5, a0, s6
1461:             srl          s3, s11, s0
                  c.addiw      s5, 9
                  lui          s2, 782507
                  divu         s1, a4, a4
                  rem          ra, a3, s6
                  c.mv         a0, ra
                  sub          s3, a6, a4
                  slli         t1, s10, 50
                  c.nop
                  mul          a6, s9, s2
                  ori          s5, tp, 536
                  and          s5, s5, a3
                  slti         a4, t1, -1257
                  c.xor        a2, a4
                  bge          a3, a4, 1491f
                  c.addi4spn   a2, sp, 976
                  or           s8, s8, s3
                  c.beqz       a3, 1487f
                  div          a7, gp, sp
                  bge          t3, t6, 1487f
                  divw         s8, t1, a6
                  beq          s6, t5, 1502f
                  remu         ra, a0, t4
                  c.xor        a2, s1
                  rem          a5, a6, a6
                  andi         t3, s10, -921
1487:             mulw         gp, t0, a6
                  sll          t2, s3, t1
                  bgeu         a2, s4, 1500f
                  slli         a5, a1, 51
1491:             c.or         a4, a4
                  c.addw       a0, a3
                  sraiw        t1, s10, 17
                  or           zero, gp, a3
                  bgeu         a1, tp, 1514f
                  c.lui        t1, 22
                  c.addiw      a7, 8
                  c.srai       a4, 31
                  andi         a5, t3, -381
1500:             c.addi       t0, 8
                  bltu         s9, t0, 1510f
1502:             remu         s3, s4, a0
                  addw         ra, s1, a3
                  andi         sp, a2, -958
                  mulhsu       s9, s11, s6
                  nop
                  srlw         t5, s4, t2
                  lui          s0, 156468
                  sra          s4, a6, s2
1510:             nop
                  sllw         s5, t3, t4
                  nop
                  remw         t4, a3, a6
1514:             slliw        a7, s5, 19
                  c.xor        a2, a1
                  c.nop
                  mulhu        zero, t4, s11
                  c.addi       s1, -1
                  c.or         a3, a5
                  sltu         a3, s1, s2
                  nop
                  c.sub        a5, a3
                  divw         s1, t4, s10
                  remuw        t4, s10, t0
                  slti         s11, s8, 869
                  c.sub        s0, s0
                  c.addi       t3, -1
                  c.lui        t1, 19
                  mul          gp, s7, ra
                  c.add        t3, s0
                  beq          t6, s3, 1540f
                  bge          s2, s0, 1537f
                  or           s9, a6, a6
                  div          t0, s3, s7
                  c.slli       a3, 25
                  div          a5, s9, s10
1537:             c.slli       gp, 30
                  c.beqz       a5, 1549f
                  c.and        s1, a0
1540:             srai         s11, a3, 63
                  remw         s3, s7, a6
                  subw         ra, t2, s6
                  c.addw       a0, a1
                  mulh         t4, t6, ra
                  beq          s2, t0, 1556f
                  c.xor        s0, a2
                  sllw         s6, s10, t4
                  srai         t6, ra, 6
1549:             srliw        a2, sp, 29
                  bne          t6, s2, 1557f
                  divu         s0, s9, s1
                  divu         s0, a6, t4
                  andi         t1, a0, -1709
                  c.slli       s5, 10
                  sllw         s10, a2, tp
1556:             subw         s2, s6, t4
1557:             sub          t1, a0, s0
                  sub          a4, zero, gp
                  divuw        gp, a0, ra
                  divw         zero, t0, s5
                  mulhu        ra, a5, t5
                  beq          t5, s11, 1573f
                  c.lui        a6, 1
                  and          t6, a2, t5
                  c.xor        a3, s0
                  mulw         s11, a5, t0
                  mulhsu       t3, t3, s0
                  addw         a4, s3, s1
                  addw         t6, tp, t0
                  c.slli       t6, 16
                  addw         s1, a2, a1
                  c.andi       a2, 9
1573:             c.andi       a4, 21
                  sllw         sp, s2, t2
                  blt          a4, s9, 1593f
                  div          t5, s9, s8
                  c.xor        a5, a0
                  c.bnez       a4, 1595f
                  bgeu         gp, t2, 1597f
                  mulh         s2, gp, sp
                  sltu         a6, t4, a3
                  slti         s8, t2, 2036
                  c.sub        a2, a2
                  c.bnez       a2, 1587f
                  bgeu         ra, a7, 1590f
                  srai         a7, s5, 13
1587:             c.beqz       a2, 1593f
                  remuw        s10, s7, tp
                  c.or         a5, a2
1590:             c.srai       a5, 26
                  div          t4, t3, a0
                  c.addiw      s11, 16
1593:             rem          t0, s7, a2
                  rem          gp, t0, t3
1595:             sllw         s5, s6, s3
                  bne          s7, s7, 1607f
1597:             c.sub        s0, a0
                  sltu         sp, s7, t5
                  nop
                  c.sub        a4, s1
                  divu         a3, s9, t1
                  bgeu         s0, t3, 1620f
                  srli         s3, tp, 10
                  and          zero, a1, s1
                  addiw        sp, s6, -918
                  bgeu         a0, a5, 1616f
1607:             beq          s5, s2, 1624f
                  xor          a7, s3, a1
                  addiw        a0, t4, -1623
                  or           s1, zero, a2
                  slliw        s0, a4, 2
                  slliw        s9, t0, 28
                  c.addi4spn   s0, sp, 320
                  sra          a4, a0, s4
                  c.and        a3, a0
1616:             sra          t0, sp, t5
                  srliw        s6, t5, 8
                  srl          a5, tp, a6
                  blt          s7, t6, 1625f
1620:             mul          t4, s9, a5
                  c.addi       s8, -1
                  bge          t0, s8, 1627f
                  mul          s0, s7, a7
1624:             slli         t2, s5, 23
1625:             bne          s9, t2, 1636f
                  addw         a7, s10, s6
1627:             xor          t5, gp, t4
                  c.lui        a5, 27
                  srlw         s4, zero, ra
                  remuw        t4, sp, zero
                  remu         a2, s11, t5
                  srli         a4, s8, 44
                  c.add        a2, t3
                  beq          s7, ra, 1643f
                  c.addw       a3, a0
1636:             nop
                  div          a2, s1, s8
                  c.sub        a3, a3
                  mulh         s2, t5, s1
                  c.addi16sp   sp, 48
                  mulh         s10, s6, tp
                  addi         a5, a4, 1640
1643:             bne          s5, zero, 1646f
                  mul          a0, s2, t2
                  c.sub        s0, a4
1646:             div          a7, a0, zero
                  slt          a2, t4, s3
                  sraw         a3, t0, s8
                  mul          ra, zero, t3
                  remu         s8, t3, s0
                  c.add        s6, t0
                  slti         s8, t5, 1757
                  addw         t1, s6, s5
                  bltu         t1, s3, 1672f
                  and          a0, s4, s0
                  bgeu         s7, a6, 1665f
                  c.or         a2, a5
                  c.slli       s9, 17
                  c.and        s0, a2
                  c.nop
                  c.subw       a5, a5
                  srai         a3, s11, 20
                  remw         a5, t4, s3
                  c.addi4spn   a0, sp, 960
1665:             c.addiw      s6, 8
                  sltiu        s0, a2, 1623
                  slt          a3, s10, t2
                  c.mv         s11, s10
                  c.sub        a0, a2
                  c.lui        t4, 25
                  sllw         a4, t6, s8
1672:             srli         zero, t1, 60
                  c.lui        s2, 21
                  c.xor        s0, a2
                  srlw         a5, tp, t6
                  c.bnez       a3, 1684f
                  sllw         s1, s11, s3
                  mul          a4, t5, ra
                  c.srli       s0, 6
                  bgeu         a2, a5, 1697f
                  nop
                  srli         s5, s10, 47
                  subw         gp, s1, t2
1684:             sra          s1, t2, a0
                  c.slli       s5, 13
                  nop
                  slti         s6, s9, 1766
                  sraiw        s9, s0, 30
                  slti         a0, t4, 403
                  or           zero, s11, a0
                  subw         t5, t5, a7
                  xori         s8, t0, -815
                  remw         zero, s2, a0
                  sltiu        a6, t5, -731
                  auipc        t5, 544781
                  rem          sp, s10, ra
1697:             divuw        a6, s4, s4
                  c.or         a2, a3
                  c.addi16sp   sp, 112
                  and          t3, a3, t5
                  srlw         a0, s11, zero
                  c.addiw      s9, -1
                  nop
                  c.addi16sp   sp, 192
                  c.addi4spn   a4, sp, 672
                  sraiw        t5, tp, 28
                  c.xor        a0, s1
                  c.or         a4, a4
                  c.slli       s6, 12
                  c.and        a2, a4
                  addiw        t2, a0, -106
                  xori         t1, ra, -25
                  srli         a4, s0, 27
                  subw         s0, s1, s11
                  sll          s8, t6, a7
                  c.nop
                  c.subw       a0, a2
                  sub          t2, zero, ra
                  sraw         s1, s6, s6
                  c.andi       a3, -1
                  c.li         s10, 21
                  c.addw       a4, s1
                  andi         t6, a5, 302
                  mul          zero, a4, a7
                  slliw        a7, s6, 7
                  mulhu        t3, s5, t3
                  andi         s3, s2, 1997
                  remuw        t0, t3, s9
                  mulh         t2, s4, s2
                  divu         s2, a2, a4
                  mulw         t2, a5, t1
                  divw         s0, s2, s11
                  bge          a2, ra, 1744f
                  bltu         a0, s6, 1750f
                  addi         s0, s9, -99
                  andi         s10, s1, 873
                  ori          ra, t4, 1315
                  c.slli       a4, 4
                  div          s6, s2, a6
                  c.lui        s8, 28
                  srli         zero, t5, 63
                  c.subw       a4, s0
                  xori         s2, sp, -1981
1744:             c.slli       a7, 31
                  c.addi16sp   sp, 496
                  srlw         t1, s5, s2
                  and          t2, tp, gp
                  c.slli       s6, 23
                  sllw         a5, a1, a4
1750:             c.srli       a3, 12
                  and          sp, s9, gp
                  addw         s5, a4, s3
                  slli         s1, ra, 33
                  mulhsu       t0, s10, s5
                  bltu         s6, s7, 1764f
                  sll          s2, t0, s6
                  c.sub        a2, a4
                  c.or         s1, a0
                  c.mv         s10, sp
                  mulhu        a4, s8, s7
                  c.and        s0, a1
                  xor          s3, gp, s4
                  add          s11, a7, a5
1764:             c.add        sp, t6
                  c.li         t0, -1
                  c.slli       s10, 6
                  c.nop
                  subw         t3, s7, t0
                  rem          t0, s11, a1
                  slli         s3, a1, 28
                  and          s0, s8, s4
                  srliw        s11, s9, 26
                  c.addi16sp   sp, -16
                  c.srai       a2, 27
                  sll          s9, sp, s9
                  lui          a5, 399340
                  and          s9, t1, s3
                  xor          s11, s8, a1
                  c.subw       a4, a5
sub_4_25:         jal          ra, 23f
0:                c.j          24f
1:                c.j          17f
2:                jal          ra, 0b
3:                c.j          4f
4:                c.j          15f
5:                c.j          6f
6:                c.j          11f
7:                jal          t1, 14f
8:                jal          t1, 12f
9:                c.j          5b
10:               jal          ra, 20f
11:               c.j          26f
12:               jal          t3, 21f
13:               jal          ra, 8b
14:               jal          a0, 22f
15:               c.j          1b
16:               jal          gp, 25f
17:               jal          t1, 16b
18:               c.j          7b
19:               c.j          3b
20:               c.j          2b
21:               jal          a7, 9b
22:               c.j          27f
23:               c.j          10b
24:               jal          sp, 19b
25:               c.j          13b
26:               c.j          18b
27:               lui          s2, 953103
                  c.lui        s10, 10
                  sra          s11, s5, s4
                  div          a4, t4, t1
                  add          s0, sp, t1
                  ori          s2, s5, 470
                  xori         a7, a5, 1111
                  subw         s9, ra, t5
                  subw         t6, a3, s10
                  c.addi       t4, 16
                  c.slli       s10, 29
                  slti         ra, s1, 837
                  and          s9, a7, tp
                  subw         a3, a6, sp
                  subw         s8, gp, a4
                  c.andi       a0, -1
                  sraw         s0, t1, t5
                  c.li         a5, 23
                  c.or         s0, a5
                  bne          s8, a3, 1818f
                  remw         s10, t2, a6
                  sllw         ra, t5, s11
                  c.mv         s0, ra
                  c.mv         t6, s9
                  c.addi       a3, 24
                  c.slli       s5, 1
                  c.and        a5, a5
                  mulhu        s1, t2, tp
                  blt          sp, s9, 1826f
                  divu         s8, t3, a6
                  mulw         s11, ra, a1
                  srai         a2, ra, 22
                  c.addi       a7, -1
                  xori         a4, a0, -315
                  srlw         s3, a5, s5
                  srl          s9, s5, tp
                  divu         t4, a5, t4
                  srliw        s5, s3, 24
                  lui          sp, 133740
1818:             bgeu         t2, s4, 1825f
                  mulw         s9, gp, s3
                  c.add        a5, t2
                  c.andi       a2, -1
                  sll          a5, s2, s2
                  mulhsu       t5, s9, a6
                  c.nop
1825:             sllw         a4, s10, a1
1826:             sraw         a4, t5, a6
                  sll          a6, a0, a4
                  remw         s1, a2, t2
                  bne          a3, s6, 1838f
                  c.sub        a5, a0
                  mul          s1, t0, zero
                  lui          t3, 349610
                  c.addiw      a7, -1
                  slliw        a4, t1, 19
                  beq          zero, gp, 1841f
                  addiw        ra, t3, -304
                  c.or         a5, a3
1838:             sltiu        zero, t2, 202
                  sraiw        a0, s5, 23
                  sltu         s2, ra, t4
1841:             mulw         zero, t0, t6
                  c.sub        a3, s1
                  bgeu         zero, a1, 1850f
                  c.addiw      s3, 7
                  andi         s0, s3, -1399
                  sra          a7, t6, s7
                  remw         t3, t3, s5
                  sll          a7, t6, t0
                  c.and        a5, s0
1850:             c.addi16sp   sp, 224
                  ori          t1, a0, 1044
                  c.srli       a5, 1
                  addi         a3, a0, 1100
                  c.addw       a5, a2
                  divw         a7, a7, s9
                  add          a6, s8, t4
                  sra          a6, a4, zero
                  sllw         t6, t0, a1
                  mul          s6, a2, s4
                  mulh         s8, s2, a6
                  sltiu        gp, t3, 961
                  c.and        a3, a3
                  remuw        sp, s11, t2
                  nop
                  subw         s8, s8, t1
                  c.srli       s1, 27
                  mulw         a0, a6, s11
                  c.xor        a5, s1
                  rem          s3, a3, t0
                  c.beqz       a3, 1888f
                  c.lui        s8, 29
                  c.srai       s0, 20
                  srli         s4, t1, 1
                  c.nop
                  c.or         s1, a3
                  rem          s1, s7, t5
                  c.bnez       a2, 1888f
                  c.lui        t6, 3
                  sra          a4, ra, t3
                  bltu         s1, s3, 1885f
                  slli         t4, a1, 42
                  ori          t1, s2, 1120
                  c.and        s1, s0
                  srli         zero, s11, 16
1885:             slliw        a4, a0, 20
                  bgeu         s2, a4, 1894f
                  c.srli       s1, 3
1888:             srlw         gp, a2, a6
                  sll          t0, t1, sp
                  c.srli       a2, 20
                  subw         s0, gp, a4
                  sraw         s5, t3, s9
                  slliw        sp, zero, 5
sub_4_8:          jal          ra, 9f
0:                jal          ra, 15f
1:                jal          s5, 4f
2:                c.j          16f
3:                jal          ra, 10f
4:                jal          t2, 0b
5:                c.j          12f
6:                jal          ra, 13f
7:                c.j          6b
8:                c.j          20f
9:                c.j          11f
10:               jal          ra, 19f
11:               jal          s4, 3b
12:               jal          ra, 7b
13:               c.j          17f
14:               jal          t1, 18f
15:               c.j          14b
16:               c.j          5b
17:               jal          t0, 1b
18:               jal          t4, 21f
19:               jal          t1, 8b
20:               c.j          2b
21:               c.mv         a0, t6
1894:             c.or         a5, a3
                  lui          s1, 753205
                  sll          a7, gp, s1
                  subw         s1, a4, t3
                  c.subw       a5, a4
                  c.or         a5, s1
                  xori         t4, t5, -436
                  sra          s6, t5, t4
                  c.addi       a6, -1
                  remw         s5, s2, a6
                  xori         a6, s11, -896
                  auipc        s10, 854606
                  c.nop
                  subw         s6, s2, a1
                  c.add        a0, s2
                  auipc        s10, 1015765
                  remuw        s9, a3, s0
                  c.nop
                  slliw        ra, t6, 10
                  mul          s10, a7, s5
                  auipc        zero, 749701
                  sll          s9, a4, a6
                  c.xor        a4, s1
                  xor          s10, a0, tp
                  bltu         sp, s0, 1929f
                  add          s11, zero, ra
                  addw         t5, t2, s7
                  mulhsu       a0, s8, s11
                  sllw         s1, zero, t3
                  sltiu        s11, a2, 1752
                  sraw         s0, a0, s4
                  c.addiw      gp, -1
                  c.addi16sp   sp, -16
                  divw         t0, s3, t3
                  c.mv         s4, t2
1929:             remuw        s2, t5, s10
                  xori         ra, s6, -1264
                  add          a7, t4, s9
                  c.add        t3, a3
                  bge          t5, ra, 1950f
                  c.srai       a5, 31
                  c.nop
                  addiw        t1, s4, -343
                  c.addi16sp   sp, -16
                  sraiw        s11, s8, 31
                  or           s3, s7, t2
                  sll          a3, t1, s3
                  mulhsu       a0, t4, s2
                  c.srli       a3, 5
                  beq          s8, s7, 1954f
                  sltu         sp, tp, s8
                  sllw         t2, s6, s1
                  divuw        s1, s3, a3
                  srl          zero, zero, s11
                  c.xor        a3, s0
                  bgeu         tp, ra, 1960f
1950:             c.or         s0, a4
                  c.addiw      s6, -1
                  c.srli       a2, 17
                  addw         a2, tp, s4
1954:             srli         t3, s6, 47
                  divw         s2, t1, s6
                  c.addi16sp   sp, 432
                  c.nop
                  div          s9, a3, a0
                  remuw        s10, s11, t4
1960:             remw         a0, gp, s8
                  mulhsu       a0, zero, a3
                  sllw         ra, s2, t3
                  bltu         t2, a3, 1974f
                  divuw        sp, t0, ra
                  xor          t2, s6, a4
                  srlw         t2, a5, t4
                  srlw         a0, s8, s9
                  c.addi       t0, 28
                  c.andi       a0, -1
                  sra          s5, s6, a4
                  ori          a4, a2, 758
                  c.xor        a2, a1
                  c.lui        s3, 25
1974:             c.mv         s11, s0
                  or           s6, s11, t4
                  c.addiw      s8, -1
                  c.addiw      t3, 31
                  c.addi4spn   s1, sp, 288
                  ori          t4, s4, -1095
                  slt          s2, a6, a3
                  srl          sp, sp, t1
                  srli         a2, s7, 29
                  remw         t6, s6, ra
                  c.add        t1, s6
                  c.li         t0, 1
                  slti         t4, tp, 1869
                  srliw        t2, gp, 7
                  c.beqz       s0, 2006f
                  c.addi16sp   sp, 304
                  and          a6, a1, t0
                  bne          gp, s9, 2009f
                  slt          s1, s2, a5
                  xor          s0, s9, s11
                  addw         sp, a7, a2
                  add          t4, s5, s10
                  mulh         a2, t0, gp
                  mulhsu       s6, t4, a7
                  c.addi16sp   sp, -16
                  auipc        s5, 382816
                  nop
                  blt          s11, a0, 2018f
                  c.add        s6, s0
                  bltu         ra, a0, 2008f
                  blt          s11, s4, 2014f
                  ori          a5, s2, -1797
2006:             c.addi4spn   a5, sp, 560
                  srliw        a2, s1, 11
2008:             sltiu        a5, t1, -851
2009:             c.nop
                  andi         s9, s4, 1096
                  blt          zero, t4, 2031f
                  sllw         s1, tp, a3
                  remuw        t5, t6, a1
2014:             c.addw       a3, a4
                  c.andi       a4, -1
                  c.beqz       a2, 2027f
                  xor          a5, t2, a5
2018:             sra          s3, s10, a3
                  slti         sp, a5, -430
                  add          s5, s11, t5
                  mulhu        s6, t3, s9
                  c.li         s1, -1
                  mulhu        s0, s0, a6
                  c.addi       a0, 31
                  c.bnez       a4, 2031f
                  sub          t6, s0, gp
2027:             bge          t4, t0, 2035f
                  srliw        t5, s10, 8
                  remu         s6, t2, s8
                  c.srai       a4, 5
2031:             c.andi       a2, 10
                  sll          zero, s11, s9
                  bge          t2, t0, 2044f
                  xori         s5, sp, 792
2035:             c.bnez       a4, 2044f
                  srai         s0, s6, 43
                  c.beqz       a2, 2054f
                  c.srli       a3, 31
                  addw         a6, s9, t2
                  c.addi16sp   sp, -16
                  remuw        t0, a3, a4
                  mulh         s6, t3, s11
                  xor          t2, t0, sp
2044:             rem          a4, t3, ra
                  slliw        a5, a0, 21
                  bne          t0, t5, 2065f
                  c.slli       s6, 25
                  xori         t6, a2, 142
                  sra          t1, s5, t4
                  c.addiw      s8, -1
                  bltu         t5, a7, 2057f
sub_4_16:         jal          ra, 10f
0:                jal          ra, 19f
1:                c.j          21f
2:                c.j          12f
3:                jal          ra, 11f
4:                c.j          18f
5:                c.j          8f
6:                jal          t5, 16f
7:                jal          ra, 0b
8:                jal          ra, 3b
9:                c.j          4b
10:               jal          ra, 20f
11:               c.j          6b
12:               c.j          15f
13:               c.j          14f
14:               jal          t1, 7b
15:               c.j          5b
16:               c.j          9b
17:               jal          t1, 2b
18:               c.j          1b
19:               jal          ra, 17b
20:               jal          ra, 13b
21:               srli         s10, t4, 22
                  remu         s8, a6, a3
                  c.xor        s0, a3
2054:             addiw        t2, t4, -1029
                  slt          a2, s5, t1
                  c.mv         t2, t0
2057:             lui          a6, 652574
                  addiw        s4, ra, -1692
                  c.addi4spn   s1, sp, 336
                  srai         s9, tp, 24
                  beq          a1, tp, 2068f
                  c.and        s1, a2
                  c.addi4spn   a2, sp, 32
                  remuw        a5, t4, s10
2065:             rem          t6, ra, s4
                  c.nop
                  sltiu        a7, s1, 1780
2068:             c.srai       a3, 11
                  mulhsu       s8, t0, t3
                  sllw         t5, a2, s9
                  div          s8, a4, s10
                  sltu         s1, s7, a5
                  xori         s3, ra, -576
                  c.andi       s1, 22
                  and          t4, s1, t1
                  slti         s3, t2, -2008
                  c.addw       s0, a1
                  srli         s10, s1, 53
                  addw         s8, s8, s7
                  c.and        a2, a0
                  slti         t0, a6, -1883
                  auipc        a2, 261523
                  nop
                  remu         s4, a4, a5
                  andi         a2, s9, -817
                  srliw        t5, s5, 21
                  slli         s0, s11, 24
                  c.addi16sp   sp, 400
                  mulw         s0, s0, t2
                  xor          a7, s9, tp
                  auipc        a0, 224350
                  slti         s10, ra, -1655
                  c.mv         t4, a5
                  andi         s9, a2, -874
                  c.addw       a0, a4
                  c.addiw      t3, -1
                  c.addi16sp   sp, 336
                  c.sub        a4, s1
                  c.srli       a5, 24
                  c.li         s1, -1
                  auipc        s5, 300676
                  xor          a4, a4, s1
                  c.slli       a0, 20
                  sub          t2, a4, a2
                  bltu         t2, ra, 2114f
                  sra          t4, s0, t0
                  bltu         a4, s5, 2116f
                  mulw         a6, s6, ra
                  c.addiw      s2, 14
                  c.subw       a3, s0
                  beq          ra, t1, 2122f
                  lui          a0, 538721
                  srl          s8, s8, a4
2114:             and          a7, s6, a7
                  sll          t5, zero, t5
2116:             c.addi4spn   a2, sp, 944
                  and          gp, t2, s11
                  addw         gp, a3, t4
                  remu         s1, a1, sp
                  sltu         a0, s9, t2
                  mul          s3, s3, s4
2122:             sraw         t3, sp, t4
                  srlw         a0, s3, a7
                  sllw         a2, t6, a5
                  slliw        s5, t1, 7
                  beq          t2, sp, 2135f
                  remuw        t0, ra, tp
                  srl          a3, s5, tp
                  mulw         a0, s8, s8
                  mulw         s4, s7, s1
                  sltu         s2, zero, a2
                  divw         ra, t0, s2
                  ori          s4, t0, -320
                  bge          t6, a4, 2140f
2135:             and          t6, a2, t4
                  nop
                  c.addiw      s8, 10
                  c.add        a6, s11
                  divu         s9, a3, s5
2140:             mulhu        t5, t4, s2
                  auipc        a7, 834450
                  c.beqz       s1, 2149f
                  nop
                  subw         gp, zero, s5
                  nop
                  c.addi16sp   sp, -16
                  addw         s5, t4, a0
                  blt          ra, a4, 2166f
2149:             c.xor        a2, a5
                  mulhu        a4, s2, tp
                  sra          a3, t0, t0
                  c.lui        a3, 20
                  add          a0, t5, s5
                  mul          s11, s2, a0
                  mul          t1, ra, s3
                  rem          s10, tp, t4
                  c.subw       s1, a4
                  addiw        t6, a6, -1188
                  sraiw        t2, s1, 3
                  mulhu        s9, s3, s11
                  slt          s3, a5, a0
                  c.bnez       s0, 2167f
                  c.srai       a0, 19
                  c.lui        s11, 16
                  c.lui        s2, 13
2166:             addw         zero, a5, sp
2167:             c.srai       a0, 2
                  c.li         s9, 8
                  c.lui        a0, 30
                  sllw         ra, s11, t5
                  div          t1, a2, tp
                  c.beqz       a2, 2189f
                  c.nop
                  xor          t3, s8, a3
                  c.li         t4, 16
                  mulhsu       t5, s2, s8
                  subw         s5, s8, t6
                  sraw         t6, s2, s3
                  c.addi       a3, -1
                  div          s9, t5, s4
                  slti         s2, s10, -959
                  remw         s6, t6, ra
                  addi         s10, a0, 1466
                  sraiw        a7, zero, 23
                  or           s4, s5, a0
                  divuw        s10, gp, a0
                  ori          s9, a4, -471
                  bltu         t4, t4, 2204f
2189:             sub          s10, t2, a0
                  sltu         gp, s11, s7
                  srlw         s2, a0, t1
                  bge          s5, t1, 2203f
                  add          s4, s0, s2
                  subw         a7, ra, s11
                  c.addi4spn   a4, sp, 704
                  bne          s1, t3, 2199f
                  div          t4, a5, s9
                  divu         t1, s1, s11
2199:             srliw        s4, s5, 27
                  remw         a5, s8, a4
                  c.subw       s0, a1
                  c.addi       a6, 12
2203:             c.andi       a3, 0
2204:             sub          a5, a1, zero
                  and          s1, s7, a7
                  slli         s10, s3, 46
                  c.and        a2, a1
                  bltu         t3, sp, 2216f
                  sltiu        s8, a4, 1486
                  c.beqz       a3, 2216f
                  c.addi4spn   s1, sp, 496
                  mulhu        s1, s7, s8
                  c.srli       a2, 17
                  sraiw        s9, t3, 19
                  or           a2, t4, t4
2216:             c.or         a3, a4
                  add          a3, t5, t2
                  bgeu         s11, s9, 2229f
                  nop
                  xor          a0, a4, s1
                  c.addiw      t2, -1
                  c.addi16sp   sp, -16
                  c.addi16sp   sp, 192
                  c.addi4spn   s0, sp, 384
                  c.subw       s0, a4
                  divuw        t3, a2, s9
                  and          a5, sp, a7
                  c.addw       a5, a3
2229:             sra          a3, s10, s0
                  c.sub        s0, a3
                  c.addw       a2, a5
                  remuw        s6, s11, t2
                  sub          s9, s8, t2
                  nop
                  c.or         a4, s1
                  c.addi       sp, -1
                  sll          sp, a3, s2
                  sraiw        s8, a3, 6
                  c.li         a6, -1
                  c.mv         a3, t3
                  sraiw        a4, t6, 29
                  xor          s1, s7, a7
                  bne          s8, s10, 2252f
                  c.sub        a3, a5
                  c.and        s1, a3
                  mulh         s4, s4, t1
                  sll          t4, a5, t0
                  mul          t6, s6, s1
                  c.addi4spn   a5, sp, 720
                  c.lui        t2, 20
                  c.addi4spn   a4, sp, 192
2252:             remw         s9, ra, t5
                  c.lui        s10, 2
                  addiw        s9, t2, -1983
                  addiw        s8, s0, -1869
                  remu         s9, s1, t4
                  c.bnez       s1, 2274f
                  srliw        ra, t0, 5
                  mulhsu       t2, a6, s8
                  c.srai       a4, 15
                  remw         s4, s3, a0
                  xor          s3, tp, s2
                  sraiw        sp, sp, 9
                  andi         s6, s7, -1994
                  sll          s3, s5, s9
                  sub          s11, a2, gp
                  divuw        t4, t0, s4
                  lui          t4, 527146
                  c.sub        a0, s0
                  slt          sp, t0, a3
                  rem          a5, s1, s2
                  nop
                  mulhsu       t2, s0, t5
2274:             div          s1, a1, s5
                  lui          s11, 469027
                  c.addi       a6, -1
                  bgeu         s0, t1, 2286f
                  and          a2, ra, s9
                  c.add        s8, a6
                  sra          t6, tp, s6
                  sraiw        zero, zero, 14
                  bne          s0, t1, 2293f
                  c.add        s9, gp
                  c.or         a2, a3
                  divu         sp, s5, s5
2286:             srli         s8, s11, 63
                  slt          s1, s11, t6
                  sraw         t5, s7, a2
                  lui          sp, 1036904
                  auipc        s1, 214575
                  mulhu        s10, a4, t6
                  srliw        ra, t4, 17
2293:             and          zero, s6, s3
                  c.add        t4, a0
                  mulh         sp, s7, s0
                  addi         s8, t4, 27
                  divw         s6, s8, s0
                  xori         gp, s2, -954
                  slti         ra, ra, -343
                  c.srai       s1, 26
                  sltu         t3, gp, a6
                  c.addi4spn   a5, sp, 544
                  c.srli       a2, 20
                  c.srai       s1, 22
                  bltu         s4, a0, 2312f
                  remu         s0, ra, s2
                  rem          t0, t5, t1
                  srai         t4, zero, 25
                  c.or         a4, a4
                  mulhsu       s5, s5, s10
                  sraw         a6, s11, s3
2312:             c.addiw      s9, 4
                  sraiw        a0, a5, 29
                  rem          gp, a1, s11
                  c.addw       a4, a3
                  addiw        s9, s9, 261
                  slli         s2, t0, 52
                  mul          t2, t5, s9
                  remu         a7, gp, ra
                  rem          a4, t0, a4
                  mulhsu       a3, t0, a5
                  c.slli       a3, 7
                  c.addiw      s9, 7
                  c.li         a4, 14
                  remuw        a3, sp, zero
                  sraw         a3, ra, t3
                  srliw        a5, s8, 0
                  c.nop
                  c.mv         ra, a4
                  c.srai       s1, 10
                  andi         s3, t1, -202
                  slli         sp, a2, 10
                  c.subw       a0, a0
                  mulhu        zero, s6, s3
                  mulh         s9, s2, a7
                  srai         s8, t4, 18
                  sub          a4, a6, t4
                  slliw        s0, t0, 12
                  sltiu        a2, a1, 615
                  slli         t2, s7, 11
                  c.addw       a2, a2
                  xor          s11, zero, s8
                  c.addiw      t3, 10
                  mulh         s11, t5, sp
                  ori          sp, a4, 150
                  srlw         s1, a7, s1
                  or           a7, t6, a7
                  divu         t5, t0, a3
                  divuw        s10, a2, t5
                  bne          t1, s6, 2366f
                  c.subw       a0, s0
                  bne          s7, a3, 2357f
                  c.bnez       s1, 2372f
                  lui          t0, 323561
                  ori          t2, s9, -1164
                  mulhu        a3, t0, s7
2357:             c.add        t6, s9
                  mul          s3, a6, s2
                  c.sub        s1, a0
                  add          s6, t1, a5
                  c.beqz       a4, 2370f
                  c.or         a5, a5
                  sltiu        ra, gp, 519
                  addiw        t6, s9, 1518
                  nop
2366:             bge          a6, tp, 2376f
                  c.lui        s8, 10
                  srai         t2, a2, 56
                  srli         a4, t4, 53
2370:             subw         a7, a2, s5
                  sll          s4, a1, ra
2372:             c.beqz       a0, 2383f
                  divu         s8, s9, a6
                  sub          s1, s11, t2
                  slti         s6, a4, 1193
2376:             bgeu         t1, s8, 2385f
                  c.xor        a4, a2
                  mulw         a7, t5, s4
                  rem          t1, t6, zero
                  c.and        s0, s0
                  srliw        s9, a1, 22
                  sltiu        t6, s2, 1302
2383:             sraw         a6, s0, s1
                  c.add        a4, s4
2385:             c.addiw      t1, -1
                  remw         s0, s0, s10
                  blt          s1, s2, 2405f
                  c.slli       s4, 10
                  c.addi4spn   a2, sp, 544
                  addw         a2, a6, tp
                  addi         ra, t3, -263
                  sltiu        zero, s8, 811
                  c.or         s1, a3
                  beq          sp, a5, 2405f
                  rem          t0, a4, s3
                  c.andi       a2, 28
                  mulh         sp, sp, tp
                  remu         a7, s8, s9
                  srliw        a0, a5, 17
                  or           s4, t3, a2
                  or           s10, s2, s5
                  beq          s3, s9, 2420f
                  c.sub        s0, a2
                  c.li         s9, -1
2405:             sllw         a7, zero, s11
                  c.li         s0, -1
                  c.slli       s5, 9
                  mul          a3, a1, a2
                  sra          t6, s9, a6
                  sraiw        t1, t6, 6
                  c.srai       s0, 30
                  c.slli       s11, 15
                  c.addiw      t2, 1
                  srliw        a4, a0, 5
                  c.addi4spn   s0, sp, 896
                  c.addi4spn   s1, sp, 368
                  sltu         s10, tp, s9
                  sraw         t5, t6, tp
                  xori         a4, s6, 544
2420:             c.srli       s0, 1
                  bgeu         a1, s7, 2427f
                  nop
                  slti         s10, s1, -817
                  c.addi16sp   sp, 336
                  subw         sp, s11, a1
                  c.andi       s0, 14
2427:             beq          s2, s5, 2435f
                  sllw         t0, a1, a7
                  slti         s10, t6, 1929
                  mulw         a3, a0, a7
                  c.addi16sp   sp, -16
                  nop
                  remu         s5, s11, t2
                  srai         a4, t6, 61
2435:             c.mv         a6, t4
                  auipc        s2, 566033
                  c.slli       a4, 16
                  slti         t0, gp, -1437
                  slti         t5, a7, 1059
                  srai         t3, a0, 58
                  c.sub        a4, a5
                  c.srai       a4, 6
                  c.xor        a4, a0
                  sub          t6, t4, s8
                  xori         s0, s4, -1527
                  srliw        ra, s4, 3
                  c.lui        t5, 9
                  srli         s6, gp, 28
                  sra          s1, t1, a5
                  slti         t2, a4, -533
                  c.add        a5, s4
                  sll          sp, gp, t3
                  mulhu        gp, tp, zero
                  and          t1, s5, gp
                  srlw         t3, s0, a0
                  bltu         a5, t3, 2473f
                  remw         gp, s4, a7
                  remu         s8, s2, a7
                  sllw         a3, a3, tp
                  sraiw        a4, a3, 9
                  lui          a4, 542389
                  c.addiw      s2, -1
                  or           sp, t6, a4
                  c.or         a4, a2
                  srliw        t4, s6, 22
                  c.li         t3, -1
                  mulh         a4, s9, s1
sub_4_50:         jal          ra, 6f
0:                jal          ra, 7f
1:                c.j          5f
2:                jal          ra, 4f
3:                c.j          2b
4:                jal          t0, 1b
5:                jal          t1, 10f
6:                c.j          3b
7:                c.j          12f
8:                c.j          13f
9:                c.j          8b
10:               c.j          11f
11:               jal          ra, 0b
12:               c.j          9b
13:               sllw         t3, a4, s8
                  divu         t3, s2, s8
                  addw         ra, zero, s0
                  auipc        gp, 551422
                  c.srai       a3, 9
                  remu         gp, a1, gp
2473:             xori         a0, s7, -1096
                  divuw        s2, s8, t6
                  remuw        a7, a4, t1
                  mulhsu       t1, zero, t1
                  mulw         t6, s7, tp
                  c.xor        s0, s0
                  c.srai       s0, 30
                  mul          t6, tp, gp
                  sraiw        zero, zero, 20
                  xor          s9, t2, a2
                  divw         s1, s5, s3
                  c.li         t0, -1
                  c.or         a4, a0
                  c.add        ra, s6
                  lui          t1, 95938
                  divu         t3, s4, a1
                  c.addi16sp   sp, 272
                  rem          s1, ra, sp
                  bne          s6, t5, 2509f
                  sraw         s2, ra, s7
                  c.addi       s3, 31
                  xor          zero, t6, a7
                  sllw         t3, a4, gp
                  or           sp, t1, s3
                  and          gp, a2, s9
                  rem          t6, zero, a0
                  c.addw       a3, s1
                  divuw        a0, a5, t2
                  c.srai       a0, 23
                  sltiu        t1, gp, 1690
                  addiw        s0, s2, -571
                  c.and        a3, a5
                  c.or         a0, a1
                  sub          t6, zero, s5
                  sllw         s5, a4, s9
                  c.lui        s2, 19
2509:             sllw         a3, a1, s10
                  c.add        t4, a0
                  c.xor        s0, a5
                  divw         s3, s3, s2
                  sllw         s4, a5, s1
                  blt          s4, a5, 2531f
                  remw         t5, t6, s10
                  c.srai       s0, 18
                  andi         t3, s1, 1646
                  or           gp, s6, s11
                  addiw        s3, t3, 1070
                  c.subw       s1, a5
                  bltu         s7, s8, 2527f
                  c.sub        a5, s0
                  sraiw        sp, t0, 16
                  addw         t1, s11, s3
                  sllw         sp, s9, s3
                  mul          t0, tp, s6
2527:             rem          a3, a7, t3
                  c.addi16sp   sp, 256
                  srliw        s5, s11, 5
                  remuw        a5, t0, gp
2531:             c.or         s1, s0
sub_4_44:         jal          ra, 8f
0:                c.j          3f
1:                jal          t1, 9f
2:                c.j          7f
3:                jal          ra, 4f
4:                c.j          11f
5:                jal          ra, 10f
6:                jal          ra, 5b
7:                jal          ra, 1b
8:                jal          ra, 6b
9:                jal          t0, 0b
10:               c.j          2b
11:               c.nop
                  c.sub        a2, a1
                  mulh         a2, s8, tp
                  remu         t1, a5, s4
                  sltiu        t3, t1, -511
                  remu         a5, ra, s10
                  bge          a6, s9, 2545f
                  srli         a0, a3, 17
                  c.addi       s2, -1
                  srli         a0, s6, 52
                  addw         a7, a6, t6
                  sra          a5, t2, a5
                  subw         ra, a2, a6
                  sllw         zero, s1, s11
2545:             blt          s11, t0, 2552f
                  c.or         a3, a1
                  divu         ra, a5, s6
                  mulh         s4, sp, zero
                  slt          sp, a2, s11
                  addiw        t4, gp, -1177
                  c.srai       a4, 16
2552:             auipc        a0, 220727
                  divu         s3, s1, sp
                  c.addi16sp   sp, 96
                  mul          sp, t0, s1
                  c.xor        a2, a3
                  c.addi16sp   sp, 128
                  srai         a7, t3, 53
                  srli         a4, t1, 10
                  c.add        sp, gp
                  or           t0, a5, s6
                  sraw         zero, ra, s7
                  xor          s0, s0, t5
                  remu         s5, t2, a7
                  srliw        s6, t0, 26
                  srai         t4, ra, 22
                  c.subw       a5, a4
                  bgeu         t1, s10, 2579f
                  c.addiw      s8, 0
                  blt          s5, zero, 2581f
                  subw         gp, s3, ra
                  slt          t5, t1, sp
                  nop
                  c.slli       a7, 16
                  xori         t4, s3, -1149
                  c.srai       a3, 21
                  mulh         t3, s6, s6
                  sllw         t6, t0, t2
2579:             c.li         t1, -1
                  add          a4, t3, s9
2581:             bltu         t0, t1, 2584f
                  c.srai       a4, 7
                  c.beqz       a3, 2588f
2584:             c.lui        s11, 4
                  divu         t2, t6, s7
                  sll          zero, t3, t6
                  lui          a4, 244562
2588:             c.sub        a2, a3
                  c.slli       s5, 21
                  beq          t3, s4, 2610f
                  beq          t3, sp, 2611f
                  c.subw       a4, s1
                  c.li         ra, 19
                  xor          s5, s7, s5
                  slli         a0, tp, 34
                  bgeu         a2, s9, 2607f
                  slti         s3, s1, -1182
                  c.addiw      t0, -1
                  c.addi       t0, -1
                  lui          s6, 259932
                  srli         t3, ra, 10
                  c.andi       a5, -1
                  andi         s0, t0, 1145
                  sub          t0, t5, a6
                  rem          t3, s10, t6
                  srai         s1, s3, 20
2607:             addiw        s4, ra, -1172
                  remu         a3, a2, s11
                  srli         a6, a6, 36
2610:             andi         t0, a2, -746
2611:             c.addi4spn   s1, sp, 896
                  sltu         t3, a3, t6
                  srli         s9, zero, 15
                  srliw        a4, gp, 22
                  c.srai       s0, 31
                  c.addw       a2, s0
                  c.addi       s2, 18
                  bne          a5, t1, 2624f
                  andi         a4, s7, -273
                  c.addw       s1, a0
                  nop
                  mulh         sp, s2, s0
                  bge          s10, s1, 2634f
2624:             c.xor        s0, a5
                  andi         s4, s6, -921
                  sltu         a7, t0, s4
                  mulhu        t0, s10, s1
                  c.add        a7, s6
                  addi         a2, t0, 13
                  divu         s5, gp, s2
                  c.addi16sp   sp, -16
                  beq          a2, ra, 2643f
                  remu         a3, gp, a5
2634:             c.slli       s10, 31
                  c.addiw      t3, -1
                  add          s0, zero, s7
                  c.or         a2, s0
                  ori          s11, s10, -1995
                  sraw         t0, a6, t2
                  c.addiw      a3, 20
                  sub          t2, a6, t3
                  auipc        s6, 581272
2643:             c.sub        s0, s1
                  c.andi       a3, -1
                  divuw        t5, a4, t1
                  sltiu        a3, a0, -422
                  srai         s5, s3, 55
                  slliw        s0, sp, 29
                  sllw         t6, t3, s3
                  auipc        s10, 665448
                  c.addi16sp   sp, 80
                  c.andi       a3, -1
                  c.addi       s10, 4
                  c.lui        t1, 18
                  div          t4, t2, t6
                  sllw         t3, t4, tp
                  slli         a0, a6, 56
                  c.lui        s6, 29
                  mulhsu       s8, s1, a0
                  c.addiw      t3, 18
                  rem          s11, a3, t5
                  srl          s4, a5, gp
                  remw         t1, s11, t1
                  sub          zero, t0, gp
                  divu         s10, zero, zero
                  remw         s5, s6, t3
                  xor          t5, s6, t1
                  sll          t4, s4, a7
                  sllw         s11, a6, s9
                  divu         s9, s5, s1
                  sllw         s5, s2, t2
                  c.srli       a4, 3
                  slli         s2, a5, 22
                  mulhu        zero, a5, s2
                  mul          s9, s2, s3
                  c.addiw      s8, 27
                  divw         s4, s5, s9
                  bge          gp, t1, 2681f
                  c.and        a4, a5
                  andi         zero, t5, 1904
2681:             srliw        t4, a3, 15
                  mulw         sp, s3, t2
                  c.addi16sp   sp, 16
                  c.addi16sp   sp, 352
                  c.nop
                  c.sub        a0, a3
                  c.bnez       a4, 2704f
                  sllw         sp, t6, s1
                  lui          zero, 945628
                  slt          t6, s2, a6
                  c.li         s2, -1
                  remuw        a3, t1, s4
                  c.beqz       a0, 2704f
                  and          s8, s6, a6
                  c.addi4spn   a0, sp, 416
                  sltu         t3, t1, a0
                  remu         a0, s0, s2
                  srliw        zero, ra, 17
                  bgeu         t1, s5, 2707f
sub_4_45:         jal          ra, 7f
0:                jal          ra, 2f
1:                jal          ra, 10f
2:                c.j          6f
3:                c.j          9f
4:                jal          ra, 8f
5:                jal          t1, 15f
6:                jal          ra, 1b
7:                jal          ra, 12f
8:                c.j          5b
9:                jal          gp, 13f
10:               jal          t1, 14f
11:               c.j          0b
12:               c.j          3b
13:               jal          t1, 11b
14:               c.j          4b
15:               mulw         s2, s5, t1
                  c.and        a5, a4
                  bgeu         t1, s11, 2718f
                  bltu         t1, a0, 2712f
                  c.add        a5, s2
2704:             lui          s5, 846191
                  remw         t4, a4, a5
                  andi         t0, s3, -1017
2707:             addi         s0, a5, 1116
                  c.slli       ra, 13
                  c.beqz       a0, 2718f
                  andi         gp, s0, 2027
                  c.li         t1, -1
2712:             andi         zero, tp, -1364
                  or           t0, a3, a1
                  divu         s9, s7, ra
                  add          a0, s5, a0
                  sraw         t2, zero, t1
                  divw         zero, s10, s8
2718:             lui          a2, 957143
                  or           sp, t6, ra
                  c.srli       a5, 10
                  c.add        s5, a0
                  andi         s10, sp, -958
                  c.srai       a2, 17
                  srlw         s9, s4, a3
                  mulh         s6, gp, s0
                  subw         a6, zero, s7
                  remu         s11, t5, t2
                  sraw         a2, t6, a6
                  slt          a6, s5, s2
                  addw         t2, a4, s3
                  mulhsu       s4, a5, t1
                  or           a7, a1, s11
                  c.slli       s8, 1
                  bltu         s5, t4, 2740f
                  c.addi16sp   sp, 496
                  srl          t4, s5, zero
                  c.addi       s4, 3
                  addi         zero, s3, 51
                  blt          s7, s3, 2746f
2740:             subw         a0, s7, t2
                  xori         t4, s2, 1741
                  and          a3, t4, s11
                  c.beqz       a4, 2752f
                  bne          t0, t6, 2753f
                  bne          a6, a3, 2762f
2746:             addw         gp, t6, s11
                  sll          s5, tp, t2
                  sltiu        s5, s9, 1672
                  xori         sp, a4, 1794
                  auipc        a2, 152818
                  beq          t2, s8, 2769f
2752:             srai         s3, s5, 17
2753:             divw         s3, a2, t4
                  sllw         t6, t2, s1
                  sll          t6, t6, t3
                  slli         a7, zero, 44
                  add          s3, s5, t2
                  bge          t4, t6, 2763f
                  c.sub        s0, a4
                  remuw        s6, a2, s5
                  bne          s2, t2, 2780f
2762:             add          t6, sp, t1
2763:             divw         s9, s11, a0
                  c.addw       a5, a3
                  ori          t1, t3, 1646
                  andi         s0, s0, -1945
                  div          a6, ra, s0
                  mulhsu       s5, a6, t2
2769:             nop
                  and          t3, s1, gp
                  rem          a2, s3, s8
                  sllw         t2, sp, sp
                  c.slli       t0, 3
                  bge          t5, gp, 2792f
                  srai         t1, s2, 40
                  slli         s1, t5, 51
                  bge          s2, s8, 2784f
                  mulh         t6, t6, s8
                  bge          ra, s1, 2790f
2780:             addiw        t4, a0, -1103
                  subw         s11, a3, zero
                  c.addw       a4, a4
                  divu         s1, s0, gp
2784:             bgeu         t6, a1, 2790f
                  sllw         a7, a0, t3
                  srai         s5, sp, 28
                  slt          gp, a3, a3
                  sll          a2, s4, s9
                  slt          t4, t6, zero
2790:             c.srai       s0, 2
                  sra          sp, a6, a6
2792:             c.xor        a4, a2
                  c.andi       a2, 5
                  c.addi16sp   sp, -16
                  mulhsu       s9, a7, s8
                  c.addiw      a7, -1
                  xori         s6, a7, 1766
                  and          s10, a2, s6
                  c.beqz       s1, 2808f
                  beq          s8, gp, 2816f
                  c.li         t4, -1
                  c.addi16sp   sp, 432
                  c.mv         gp, t5
                  c.lui        a5, 22
                  nop
                  auipc        gp, 372196
                  remu         s0, a5, s1
2808:             slti         t6, s9, 1895
                  auipc        s2, 547878
                  c.addi4spn   a5, sp, 112
                  c.add        t3, ra
                  sra          s4, s5, a7
                  c.srai       a3, 9
                  divuw        s10, s1, s3
                  c.beqz       s1, 2823f
2816:             bne          s10, gp, 2821f
                  nop
                  srl          s4, a2, s11
                  c.addi       t6, 6
                  blt          s5, gp, 2831f
2821:             subw         s9, s6, a4
                  or           a0, s3, a1
2823:             c.and        a3, a0
                  bgeu         t6, a6, 2831f
                  xori         gp, s0, 1965
                  c.li         s1, -1
                  srl          ra, a6, s8
                  add          a2, sp, s3
                  add          a6, zero, zero
                  c.andi       s1, -1
2831:             sraiw        t4, s9, 30
                  divu         a4, a7, t3
                  ld           ra, 8(tp)
                  addi         tp, tp, 96
                  c.li         a5, -1
                  xori         t6, s11, -1582
4114:             addi x10, x1, 1
4114:             jalr x10, x10, 0
sub_5:            addi         a3, s8, 632
                  and          a5, t5, s7
                  slliw        sp, s0, 14
                  c.lui        a6, 30
                  sllw         t4, s5, a5
                  c.bnez       a2, sub_5_stack_p
                  c.addi16sp   sp, -16
                  c.or         a0, s1
sub_5_stack_p:    addi         tp, tp, -88
                  sd           ra, 8(tp)
                  rem          a3, s5, a3
                  c.addiw      s3, 22
sub_5_2:          jal          ra, 1f
0:                jal          t1, 6f
1:                jal          s10, 18f
2:                jal          ra, 8f
3:                jal          ra, 22f
4:                jal          ra, 13f
5:                c.j          11f
6:                jal          ra, 17f
7:                c.j          12f
8:                c.j          15f
9:                c.j          3b
10:               jal          ra, 7b
11:               c.j          19f
12:               jal          ra, 5b
13:               jal          gp, 10b
14:               c.j          21f
15:               c.j          4b
16:               jal          t0, 20f
17:               c.j          2b
18:               c.j          16b
19:               jal          t1, 14b
20:               c.j          0b
21:               jal          t1, 9b
22:               remuw        s6, gp, s10
sub_5_3:          jal          ra, 10f
0:                jal          t1, 16f
1:                jal          ra, 11f
2:                jal          t1, 29f
3:                jal          s8, 13f
4:                c.j          9f
5:                c.j          27f
6:                c.j          14f
7:                jal          sp, 18f
8:                jal          ra, 0b
9:                c.j          15f
10:               c.j          26f
11:               jal          ra, 5b
12:               c.j          19f
13:               jal          ra, 12b
14:               c.j          23f
15:               c.j          22f
16:               c.j          25f
17:               c.j          4b
18:               jal          ra, 21f
19:               c.j          6b
20:               c.j          24f
21:               jal          ra, 3b
22:               c.j          2b
23:               jal          ra, 28f
24:               c.j          1b
25:               c.j          20b
26:               jal          t1, 7b
27:               c.j          17b
28:               c.j          8b
29:               c.addi16sp   sp, 80
sub_5_4:          jal          ra, 10f
0:                c.j          11f
1:                jal          ra, 5f
2:                c.j          4f
3:                c.j          15f
4:                c.j          13f
5:                c.j          12f
6:                jal          ra, 19f
7:                c.j          29f
8:                jal          t1, 2b
9:                jal          a3, 27f
10:               jal          t0, 17f
11:               jal          ra, 21f
12:               jal          ra, 14f
13:               c.j          7b
14:               c.j          16f
15:               jal          sp, 6b
16:               jal          ra, 18f
17:               c.j          26f
18:               c.j          3b
19:               c.j          20f
20:               c.j          24f
21:               c.j          8b
22:               c.j          0b
23:               jal          ra, 25f
24:               c.j          9b
25:               jal          ra, 1b
26:               c.j          23b
27:               jal          a2, 28f
28:               jal          ra, 22b
29:               c.addi4spn   s0, sp, 848
                  addiw        a0, sp, -1370
                  divuw        a7, t4, a0
                  mulh         a7, s2, a0
                  c.or         a3, a3
                  c.mv         a3, a2
                  addw         t5, a4, a1
                  or           s11, tp, a6
                  c.subw       a5, s0
                  c.xor        a3, a3
                  c.beqz       a4, 18f
                  blt          s11, a7, 14f
                  sub          ra, s9, t5
                  srl          s9, tp, sp
                  slt          t6, sp, s4
14:               c.sub        s1, a2
                  slliw        t3, ra, 22
                  c.subw       a0, s0
                  add          sp, s2, s4
18:               c.mv         a0, sp
                  c.lui        s6, 9
                  c.li         s2, -1
                  subw         a2, a5, zero
                  divw         t3, a1, a6
                  c.sub        a4, a5
                  xori         t5, t0, -1922
                  sll          t6, a6, s2
                  slti         t0, t0, 1839
                  c.srli       a4, 5
                  beq          t6, s4, 39f
                  lui          a5, 655174
                  subw         s11, t3, a6
                  add          a6, s1, a0
                  beq          a7, s5, 52f
                  sraiw        s10, a1, 28
sub_5_1:          jal          ra, 15f
0:                jal          ra, 11f
1:                c.j          21f
2:                jal          ra, 3f
3:                c.j          14f
4:                c.j          10f
5:                c.j          2b
6:                c.j          16f
7:                jal          ra, 5b
8:                jal          s3, 0b
9:                jal          ra, 17f
10:               jal          ra, 24f
11:               c.j          26f
12:               c.j          25f
13:               c.j          4b
14:               c.j          9b
15:               jal          ra, 1b
16:               c.j          12b
17:               c.j          23f
18:               jal          t3, 6b
19:               c.j          18b
20:               c.j          19b
21:               c.j          7b
22:               jal          ra, 20b
23:               c.j          13b
24:               c.j          22b
25:               c.j          8b
26:               srai         t6, tp, 42
                  c.or         a5, s0
                  c.addi4spn   s0, sp, 192
                  add          a2, tp, s11
                  or           s4, sp, t0
                  sraiw        t6, s11, 3
39:               srai         s8, a2, 32
                  mulhsu       s1, t6, s2
                  ori          s2, a7, -1969
                  divu         s2, s1, a3
                  c.xor        a4, a1
                  addw         s6, a7, t0
                  sra          s5, tp, s0
                  c.slli       s9, 15
                  mulh         a2, a7, s6
                  c.addi       ra, -1
                  lui          gp, 294961
                  divu         s6, a4, s3
                  c.slli       a2, 18
52:               c.li         s11, -1
                  andi         s9, s11, 465
                  lui          gp, 170895
                  div          s3, zero, s2
                  sllw         s3, s4, s7
                  divuw        s10, a1, sp
                  c.and        s1, a4
                  divu         s5, t2, a5
                  slliw        t6, zero, 22
                  divu         s11, gp, s3
                  beq          s10, s8, 76f
                  c.lui        s6, 18
                  c.addi       t0, 1
                  bgeu         s10, zero, 80f
                  c.addw       a3, a0
                  mulhu        a5, gp, s1
                  and          ra, a5, ra
                  bge          tp, t2, 71f
                  remw         s9, a7, a0
71:               slliw        a3, t6, 28
                  and          gp, s2, gp
                  mulhu        a0, s10, t4
                  bltu         a1, a0, 78f
                  divuw        t3, t2, t6
76:               c.nop
                  bgeu         s5, s0, 92f
78:               sltiu        s4, zero, -894
                  c.add        t0, s0
80:               divu         t0, t2, s7
                  lui          s11, 182511
                  bne          s6, s7, 86f
                  andi         t3, s11, -996
                  and          sp, s10, a3
                  sltiu        zero, t3, -7
86:               and          gp, s3, zero
                  c.addw       s0, a1
                  slt          s8, a1, t1
                  auipc        sp, 934650
                  div          s8, gp, a4
                  add          s2, s5, a0
92:               andi         t2, tp, 732
                  c.addi16sp   sp, -16
                  addi         s11, a5, -1252
                  lui          s9, 359179
                  sra          s0, a7, s1
                  c.addiw      t5, -1
                  bge          ra, sp, 118f
                  remw         ra, t1, a6
                  slt          t0, s5, s10
                  divw         a7, s5, t1
                  bge          s0, s3, 109f
                  c.or         a2, a0
                  slli         t3, t3, 41
                  sub          s5, a1, s8
                  srlw         t2, t6, t2
                  xori         a5, t1, 651
                  add          s6, s8, s1
109:              c.addw       a2, a2
                  addw         s4, a4, t4
                  ori          s8, a6, -1539
                  sra          a7, a4, a7
                  slliw        s9, s7, 27
                  srl          s2, tp, sp
                  c.srai       a4, 13
                  rem          a4, t1, s5
                  bgeu         s1, s2, 137f
118:              remuw        a4, t2, a6
                  c.beqz       a5, 136f
sub_5_0:          jal          ra, 14f
0:                jal          ra, 6f
1:                jal          ra, 7f
2:                jal          ra, 8f
3:                jal          s1, 0b
4:                jal          a2, 3b
5:                c.j          2b
6:                jal          sp, 20f
7:                c.j          17f
8:                jal          ra, 12f
9:                c.j          11f
10:               jal          ra, 5b
11:               jal          t4, 18f
12:               c.j          4b
13:               jal          ra, 19f
14:               c.j          15f
15:               c.j          9b
16:               c.j          13b
17:               jal          ra, 16b
18:               c.j          1b
19:               c.j          10b
20:               divu         a2, s1, s0
                  c.srli       a0, 18
                  rem          a5, a2, t3
                  andi         a2, gp, -670
                  bltu         ra, a1, 134f
                  slt          a6, s0, a0
                  c.or         a5, a4
                  rem          s0, s9, t0
                  sltu         s3, t5, ra
                  c.slli       s0, 26
                  bne          a5, t5, 141f
                  sltu         s2, t5, gp
                  c.mv         s10, s7
                  c.or         a3, a1
                  and          t0, s2, s8
134:              sra          s8, ra, s2
                  srl          s10, a0, s6
136:              lui          s8, 746106
137:              sub          s3, sp, sp
                  lui          s10, 26789
                  sub          s1, sp, s4
                  srliw        s4, s10, 27
141:              divw         s0, s9, zero
                  bltu         t1, s3, 146f
                  mulhu        s10, t0, a4
                  c.addi16sp   sp, 16
                  c.andi       a5, 8
146:              mulh         a3, s9, t3
                  c.subw       s1, a5
                  c.nop
                  c.srli       a0, 5
                  c.lui        a5, 4
                  lui          t4, 890804
                  mulw         a5, t3, a2
                  c.add        a6, t6
                  srli         gp, s1, 31
                  bgeu         t6, a2, 175f
                  c.subw       a2, a2
                  bne          t1, s1, 167f
                  sllw         sp, a4, t6
                  srl          t3, a2, a0
                  c.srai       a4, 28
                  c.srai       s0, 10
                  ori          t5, ra, -625
                  remuw        ra, t4, a5
                  slli         s1, s8, 36
                  remuw        t4, tp, s3
                  mulhu        a2, s4, t6
167:              c.li         t4, -1
                  c.lui        s3, 4
                  srli         s2, a5, 18
                  srlw         a7, gp, gp
                  c.srai       a3, 2
                  subw         s1, t1, t0
                  sub          s1, s10, sp
                  or           sp, gp, t0
175:              xor          a7, a0, t6
                  and          s1, zero, s8
                  c.sub        a5, s1
                  c.slli       a5, 15
                  c.xor        a0, a4
                  sllw         t3, t1, gp
                  sra          zero, tp, sp
                  c.lui        s11, 21
                  xori         a5, s2, 1479
                  sraiw        s8, s3, 20
                  c.add        sp, s2
                  c.andi       a4, -1
                  ori          t1, a7, 1107
                  and          s1, s9, a3
                  c.srli       a5, 18
                  srlw         s10, s10, s6
                  c.lui        a6, 23
                  and          zero, gp, tp
                  or           s9, s7, t1
                  remu         s10, a4, s1
                  c.beqz       s1, 209f
                  sra          zero, s4, t3
                  bge          a1, t1, 202f
                  bltu         ra, s10, 211f
                  sll          s4, t1, s10
                  srai         sp, zero, 9
                  slliw        t5, t5, 19
202:              c.addi       s9, 2
                  slti         zero, tp, -1383
                  c.beqz       a4, 220f
                  sltu         a3, t3, t6
                  or           t5, t5, t2
                  sll          s5, a3, a0
                  c.srli       s0, 10
209:              sraiw        s10, s7, 9
                  auipc        zero, 870911
211:              addw         s10, a4, a3
                  slt          zero, t4, s2
                  c.bnez       a4, 225f
                  srai         s10, s4, 40
                  xori         t1, s10, 171
                  remu         a3, a4, s11
                  ori          t2, t4, -1173
                  divu         gp, ra, t5
                  c.mv         t1, s2
220:              c.or         s0, a2
                  xor          t5, a7, s1
                  c.srli       a4, 18
                  divw         a4, s10, s7
                  slt          a3, zero, s0
225:              bltu         sp, s11, 243f
                  mulhu        a6, s10, s5
                  or           s2, t2, a6
                  srliw        s9, t4, 24
                  sraw         a7, a6, t6
                  slt          a5, t4, s5
                  or           t0, gp, s8
                  mulhu        s4, a7, t3
                  div          a0, ra, t1
                  or           a3, t0, a1
                  c.and        a5, a1
                  beq          t5, a7, 247f
                  slti         a0, s8, 379
                  and          s6, s7, a5
                  srai         a5, t3, 39
                  ori          s5, s9, -1860
                  bgeu         s4, t1, 253f
                  bltu         a2, s11, 255f
243:              addw         t5, t2, gp
                  lui          s6, 715752
                  sra          a6, s3, s7
                  mulw         t0, s0, s11
247:              or           t2, t0, s4
                  mulhu        a2, a0, s0
                  c.li         t6, 13
                  lui          s9, 133139
                  c.srai       a5, 10
                  subw         a4, s0, t2
253:              c.addi16sp   sp, 320
                  sll          t0, a3, s6
255:              or           s1, s6, a1
                  srl          s9, a0, s9
                  c.add        s10, a2
                  bge          a7, sp, 269f
                  sllw         a7, t6, a5
                  slti         a6, t3, -9
                  c.addi       a6, -1
                  c.srai       a3, 18
                  divw         sp, s10, a4
                  slti         s11, s9, 2004
                  slli         ra, sp, 59
                  nop
                  c.sub        a4, s1
                  mul          s3, t0, t2
269:              c.srli       a5, 5
                  remu         sp, zero, t0
                  sltu         s5, tp, a3
                  c.nop
                  remuw        sp, s10, a4
                  bltu         t6, s2, 283f
                  beq          s11, t6, 288f
                  remw         a4, t3, s6
                  c.nop
                  div          t6, a3, s8
                  c.sub        a0, a1
                  sraiw        s0, s0, 22
                  slliw        sp, s1, 0
                  c.addi4spn   a0, sp, 496
283:              subw         zero, s1, tp
                  mul          s1, sp, a4
                  c.xor        a2, a1
                  c.addw       a4, a4
                  mulhsu       s8, s3, a5
288:              ori          s6, t5, -659
                  xori         s0, t4, -1385
                  ld           ra, 8(tp)
                  sll          t4, s10, t4
                  addi         tp, tp, 88
                  auipc        s11, 46153
                  c.addiw      s11, 29
443:              addi x21, x1, 1
443:              c.jr x21
sub_3:            bgeu         gp, s5, sub_3_stack_p
                  remuw        a0, s11, t5
                  div          s2, s4, sp
                  divw         sp, s10, s3
sub_3_stack_p:    addi         tp, tp, -112
                  addiw        t2, t0, 1962
                  c.xor        a0, s1
                  ori          a6, s5, -319
                  divw         s3, a5, t6
                  sd           ra, 8(tp)
                  xori         t0, zero, 1752
sub_3_1:          jal          ra, 10f
0:                jal          ra, 6f
1:                c.j          22f
2:                jal          ra, 13f
3:                c.j          19f
4:                jal          a2, 27f
5:                c.j          0b
6:                jal          ra, 26f
7:                jal          a7, 23f
8:                c.j          4b
9:                c.j          24f
10:               jal          ra, 20f
11:               c.j          12f
12:               jal          ra, 1b
13:               jal          t1, 9b
14:               c.j          7b
15:               c.j          25f
16:               jal          ra, 2b
17:               c.j          5b
18:               c.j          11b
19:               c.j          8b
20:               jal          ra, 16b
21:               c.j          15b
22:               c.j          3b
23:               c.j          18b
24:               c.j          21b
25:               jal          ra, 17b
26:               c.j          14b
27:               c.j          28f
28:               slli         t4, s5, 44
sub_3_0:          jal          ra, 15f
0:                jal          sp, 11f
1:                jal          s0, 4f
2:                c.j          22f
3:                jal          ra, 17f
4:                jal          ra, 19f
5:                jal          ra, 12f
6:                c.j          20f
7:                jal          s6, 1b
8:                c.j          5b
9:                jal          ra, 16f
10:               jal          a2, 13f
11:               jal          ra, 21f
12:               jal          ra, 23f
13:               jal          s6, 14f
14:               c.j          8b
15:               jal          ra, 9b
16:               jal          t2, 2b
17:               c.j          10b
18:               jal          ra, 6b
19:               jal          ra, 18b
20:               c.j          24f
21:               jal          t1, 7b
22:               jal          ra, 3b
23:               c.j          0b
24:               slt          t0, a0, t4
                  mulh         s6, tp, t4
                  remuw        a4, s2, s0
                  c.nop
                  sll          s8, s1, s7
                  addi         a0, s10, 1806
                  bne          s8, t0, 10f
                  ori          a2, tp, -1699
                  addiw        t4, s9, -54
                  div          a0, a4, a0
                  remw         s10, ra, ra
10:               addi         s5, s3, 867
                  c.xor        s0, a4
                  mul          a5, a5, t1
                  srai         s11, a3, 54
                  mulhu        t0, a0, s11
                  c.subw       a0, a0
                  c.or         a0, a0
                  divu         s6, t5, zero
                  c.sub        a2, a0
                  bgeu         s2, s6, 20f
20:               bge          a4, a5, 39f
                  c.nop
                  c.slli       a2, 13
                  sraiw        s4, a4, 23
                  slti         t2, s9, 949
                  mulhsu       a5, s5, a1
                  subw         s5, s7, s0
                  c.addi4spn   a4, sp, 80
                  srliw        a0, tp, 1
                  or           t1, a1, s5
                  bltu         t3, a1, 42f
                  c.andi       a3, -1
                  slt          s3, a7, tp
                  remu         a0, s6, a5
                  sltu         s3, a7, s0
                  bge          s3, a7, 53f
                  c.addi       gp, 3
                  c.xor        a4, s0
                  c.add        s10, s2
39:               c.addiw      s11, -1
                  remuw        zero, t4, s9
                  c.slli       t0, 8
42:               c.xor        a3, a0
                  slliw        t1, t1, 19
                  mulhsu       t5, s0, s0
                  divu         t2, s5, s3
                  c.sub        a3, a3
                  srai         zero, ra, 62
                  addi         ra, tp, -393
                  slliw        s8, a5, 8
                  c.slli       t4, 29
                  remw         s0, s9, s6
                  c.beqz       a4, 65f
53:               addi         s3, ra, -909
                  slli         ra, t4, 56
                  ori          s11, a7, -156
                  c.addi4spn   s0, sp, 288
                  bne          t4, a1, 67f
                  sltu         gp, zero, a7
                  sraw         sp, s7, tp
                  rem          s2, t2, s5
                  sltiu        s8, s4, 252
                  or           a2, a4, gp
                  srl          a7, s3, s2
                  sraw         s3, s2, t3
65:               c.li         s8, -1
                  addiw        s1, s1, -1327
67:               c.add        a5, a2
                  blt          s1, s2, 86f
                  slt          a6, zero, t4
                  c.add        gp, t6
                  c.nop
                  sra          zero, t3, tp
                  c.slli       a3, 14
                  c.addi4spn   a0, sp, 384
                  mulhsu       t6, a6, s9
                  c.subw       a5, a4
                  c.li         s8, 15
                  c.and        s1, a4
                  addw         s4, s2, t0
                  srlw         s5, a7, zero
                  ori          s9, a1, -1199
                  slt          t1, a7, s0
                  slt          t4, t6, a3
                  sltiu        s0, zero, 1692
                  c.xor        a0, a5
86:               bltu         t2, a6, 101f
                  srli         s5, a4, 47
                  mulw         t6, a5, t6
                  addiw        s1, a1, -25
                  c.xor        s1, s1
                  add          t4, t3, ra
                  ori          s4, a7, 552
                  nop
                  bne          s3, s9, 100f
                  sub          gp, zero, s4
                  c.srli       a5, 9
                  c.srai       a0, 14
                  mulhu        sp, s6, s9
                  mulhsu       a2, s2, s7
100:              slt          a0, a0, s4
101:              divuw        s10, gp, a5
                  c.addw       a4, a1
                  c.srai       s1, 2
                  slt          s10, s3, s9
                  divw         s5, s2, a1
                  and          a0, s0, zero
                  ori          t5, a4, -1276
                  srl          a7, t4, a7
                  sraw         s1, a2, t1
                  bgeu         t6, t6, 112f
                  c.li         s3, 19
112:              c.subw       s1, s1
                  sra          t2, s4, s6
                  c.addi16sp   sp, 208
                  c.addi4spn   a0, sp, 16
                  add          s8, s5, gp
                  div          a5, t3, a2
                  bgeu         a5, t2, 120f
                  sraw         a7, s5, tp
120:              c.add        a6, s2
                  sllw         a5, s4, s6
                  slti         a4, gp, -1871
                  addiw        s11, a0, 1933
                  mulhu        a7, a0, t6
                  bne          sp, s3, 126f
126:              c.addi       t3, -1
                  add          t4, a7, t6
                  c.nop
                  mulhsu       s3, sp, ra
                  nop
                  srliw        gp, t4, 26
                  mulh         s11, s7, t2
                  c.subw       a3, a1
                  c.addi       s11, 21
                  sltu         s3, s4, a1
                  mul          a2, sp, t1
                  bne          ra, s5, 143f
                  slli         t5, t5, 20
                  sltiu        t2, a5, -1975
                  c.and        s0, a3
                  c.andi       s0, -1
                  c.addi16sp   sp, -16
143:              c.sub        a2, a2
                  sraiw        ra, s4, 11
                  srlw         zero, s10, t3
                  auipc        a4, 192914
                  ld           ra, 8(tp)
                  c.srai       s0, 7
                  addi         tp, tp, 112
                  mul          s8, zero, s4
                  c.sub        s1, a1
219:              addi x29, x1, 1
219:              jalr x29, x29, 0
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
                  addi x11, x11, -4
                  sd  x4, (x11)
                  add x4, x11, zero
                  addi x4, x4, -256
                  sd  x1, 8(x4)
                  sd  x2, 16(x4)
                  sd  x3, 24(x4)
                  sd  x4, 32(x4)
                  sd  x5, 40(x4)
                  sd  x6, 48(x4)
                  sd  x7, 56(x4)
                  sd  x8, 64(x4)
                  sd  x9, 72(x4)
                  sd  x10, 80(x4)
                  sd  x11, 88(x4)
                  sd  x12, 96(x4)
                  sd  x13, 104(x4)
                  sd  x14, 112(x4)
                  sd  x15, 120(x4)
                  sd  x16, 128(x4)
                  sd  x17, 136(x4)
                  sd  x18, 144(x4)
                  sd  x19, 152(x4)
                  sd  x20, 160(x4)
                  sd  x21, 168(x4)
                  sd  x22, 176(x4)
                  sd  x23, 184(x4)
                  sd  x24, 192(x4)
                  sd  x25, 200(x4)
                  sd  x26, 208(x4)
                  sd  x27, 216(x4)
                  sd  x28, 224(x4)
                  sd  x29, 232(x4)
                  sd  x30, 240(x4)
                  sd  x31, 248(x4)
                  add x11, x4, zero
                  csrr x17, 0x300 # MSTATUS
                  csrr x17, 0x342 # MCAUSE
                  srli x17, x17, 63
                  bne x17, x0, mmode_intr_handler

mmode_exception_handler:
                  csrr x17, 0x341 # MEPC
                  csrr x17, 0x342 # MCAUSE
                  li x12, 0x3 # BREAKPOINT
                  beq x17, x12, ebreak_handler
                  li x12, 0x8 # ECALL_UMODE
                  beq x17, x12, ecall_handler
                  li x12, 0x9 # ECALL_SMODE
                  beq x17, x12, ecall_handler
                  li x12, 0xb # ECALL_MMODE
                  beq x17, x12, ecall_handler
                  li x12, 0x1
                  beq x17, x12, instr_fault_handler
                  li x12, 0x5
                  beq x17, x12, load_fault_handler
                  li x12, 0x7
                  beq x17, x12, store_fault_handler
                  li x12, 0xc
                  beq x17, x12, pt_fault_handler
                  li x12, 0xd
                  beq x17, x12, pt_fault_handler
                  li x12, 0xf
                  beq x17, x12, pt_fault_handler
                  li x12, 0x2 # ILLEGAL_INSTRUCTION
                  beq x17, x12, illegal_instr_handler
                  csrr x12, 0x343 # MTVAL
                  1: la x23, test_done
                  jalr x1, x23, 0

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
                  la x23, write_tohost
                  jalr x0, x23, 0

instr_fault_handler:
                  add x4, x11, zero
                  ld  x1, 8(x4)
                  ld  x2, 16(x4)
                  ld  x3, 24(x4)
                  ld  x4, 32(x4)
                  ld  x5, 40(x4)
                  ld  x6, 48(x4)
                  ld  x7, 56(x4)
                  ld  x8, 64(x4)
                  ld  x9, 72(x4)
                  ld  x10, 80(x4)
                  ld  x11, 88(x4)
                  ld  x12, 96(x4)
                  ld  x13, 104(x4)
                  ld  x14, 112(x4)
                  ld  x15, 120(x4)
                  ld  x16, 128(x4)
                  ld  x17, 136(x4)
                  ld  x18, 144(x4)
                  ld  x19, 152(x4)
                  ld  x20, 160(x4)
                  ld  x21, 168(x4)
                  ld  x22, 176(x4)
                  ld  x23, 184(x4)
                  ld  x24, 192(x4)
                  ld  x25, 200(x4)
                  ld  x26, 208(x4)
                  ld  x27, 216(x4)
                  ld  x28, 224(x4)
                  ld  x29, 232(x4)
                  ld  x30, 240(x4)
                  ld  x31, 248(x4)
                  addi x4, x4, 256
                  add x11, x4, zero
                  ld  x4, (x11)
                  addi x11, x11, 4
                  mret

load_fault_handler:
                  add x4, x11, zero
                  ld  x1, 8(x4)
                  ld  x2, 16(x4)
                  ld  x3, 24(x4)
                  ld  x4, 32(x4)
                  ld  x5, 40(x4)
                  ld  x6, 48(x4)
                  ld  x7, 56(x4)
                  ld  x8, 64(x4)
                  ld  x9, 72(x4)
                  ld  x10, 80(x4)
                  ld  x11, 88(x4)
                  ld  x12, 96(x4)
                  ld  x13, 104(x4)
                  ld  x14, 112(x4)
                  ld  x15, 120(x4)
                  ld  x16, 128(x4)
                  ld  x17, 136(x4)
                  ld  x18, 144(x4)
                  ld  x19, 152(x4)
                  ld  x20, 160(x4)
                  ld  x21, 168(x4)
                  ld  x22, 176(x4)
                  ld  x23, 184(x4)
                  ld  x24, 192(x4)
                  ld  x25, 200(x4)
                  ld  x26, 208(x4)
                  ld  x27, 216(x4)
                  ld  x28, 224(x4)
                  ld  x29, 232(x4)
                  ld  x30, 240(x4)
                  ld  x31, 248(x4)
                  addi x4, x4, 256
                  add x11, x4, zero
                  ld  x4, (x11)
                  addi x11, x11, 4
                  mret

store_fault_handler:
                  add x4, x11, zero
                  ld  x1, 8(x4)
                  ld  x2, 16(x4)
                  ld  x3, 24(x4)
                  ld  x4, 32(x4)
                  ld  x5, 40(x4)
                  ld  x6, 48(x4)
                  ld  x7, 56(x4)
                  ld  x8, 64(x4)
                  ld  x9, 72(x4)
                  ld  x10, 80(x4)
                  ld  x11, 88(x4)
                  ld  x12, 96(x4)
                  ld  x13, 104(x4)
                  ld  x14, 112(x4)
                  ld  x15, 120(x4)
                  ld  x16, 128(x4)
                  ld  x17, 136(x4)
                  ld  x18, 144(x4)
                  ld  x19, 152(x4)
                  ld  x20, 160(x4)
                  ld  x21, 168(x4)
                  ld  x22, 176(x4)
                  ld  x23, 184(x4)
                  ld  x24, 192(x4)
                  ld  x25, 200(x4)
                  ld  x26, 208(x4)
                  ld  x27, 216(x4)
                  ld  x28, 224(x4)
                  ld  x29, 232(x4)
                  ld  x30, 240(x4)
                  ld  x31, 248(x4)
                  addi x4, x4, 256
                  add x11, x4, zero
                  ld  x4, (x11)
                  addi x11, x11, 4
                  mret

ebreak_handler:   
                  csrr  x17, 0x341
                  addi  x17, x17, 4
                  csrw  0x341, x17
                  add x4, x11, zero
                  ld  x1, 8(x4)
                  ld  x2, 16(x4)
                  ld  x3, 24(x4)
                  ld  x4, 32(x4)
                  ld  x5, 40(x4)
                  ld  x6, 48(x4)
                  ld  x7, 56(x4)
                  ld  x8, 64(x4)
                  ld  x9, 72(x4)
                  ld  x10, 80(x4)
                  ld  x11, 88(x4)
                  ld  x12, 96(x4)
                  ld  x13, 104(x4)
                  ld  x14, 112(x4)
                  ld  x15, 120(x4)
                  ld  x16, 128(x4)
                  ld  x17, 136(x4)
                  ld  x18, 144(x4)
                  ld  x19, 152(x4)
                  ld  x20, 160(x4)
                  ld  x21, 168(x4)
                  ld  x22, 176(x4)
                  ld  x23, 184(x4)
                  ld  x24, 192(x4)
                  ld  x25, 200(x4)
                  ld  x26, 208(x4)
                  ld  x27, 216(x4)
                  ld  x28, 224(x4)
                  ld  x29, 232(x4)
                  ld  x30, 240(x4)
                  ld  x31, 248(x4)
                  addi x4, x4, 256
                  add x11, x4, zero
                  ld  x4, (x11)
                  addi x11, x11, 4
                  mret

illegal_instr_handler:
                  csrr  x17, 0x341
                  addi  x17, x17, 4
                  csrw  0x341, x17
                  add x4, x11, zero
                  ld  x1, 8(x4)
                  ld  x2, 16(x4)
                  ld  x3, 24(x4)
                  ld  x4, 32(x4)
                  ld  x5, 40(x4)
                  ld  x6, 48(x4)
                  ld  x7, 56(x4)
                  ld  x8, 64(x4)
                  ld  x9, 72(x4)
                  ld  x10, 80(x4)
                  ld  x11, 88(x4)
                  ld  x12, 96(x4)
                  ld  x13, 104(x4)
                  ld  x14, 112(x4)
                  ld  x15, 120(x4)
                  ld  x16, 128(x4)
                  ld  x17, 136(x4)
                  ld  x18, 144(x4)
                  ld  x19, 152(x4)
                  ld  x20, 160(x4)
                  ld  x21, 168(x4)
                  ld  x22, 176(x4)
                  ld  x23, 184(x4)
                  ld  x24, 192(x4)
                  ld  x25, 200(x4)
                  ld  x26, 208(x4)
                  ld  x27, 216(x4)
                  ld  x28, 224(x4)
                  ld  x29, 232(x4)
                  ld  x30, 240(x4)
                  ld  x31, 248(x4)
                  addi x4, x4, 256
                  add x11, x4, zero
                  ld  x4, (x11)
                  addi x11, x11, 4
                  mret

pt_fault_handler: 
                  nop

.align 2
mmode_intr_handler:
                  csrr  x17, 0x300 # MSTATUS;
                  csrr  x17, 0x304 # MIE;
                  csrr  x17, 0x344 # MIP;
                  csrrc x17, 0x344, x17 # MIP;
                  add x4, x11, zero
                  ld  x1, 8(x4)
                  ld  x2, 16(x4)
                  ld  x3, 24(x4)
                  ld  x4, 32(x4)
                  ld  x5, 40(x4)
                  ld  x6, 48(x4)
                  ld  x7, 56(x4)
                  ld  x8, 64(x4)
                  ld  x9, 72(x4)
                  ld  x10, 80(x4)
                  ld  x11, 88(x4)
                  ld  x12, 96(x4)
                  ld  x13, 104(x4)
                  ld  x14, 112(x4)
                  ld  x15, 120(x4)
                  ld  x16, 128(x4)
                  ld  x17, 136(x4)
                  ld  x18, 144(x4)
                  ld  x19, 152(x4)
                  ld  x20, 160(x4)
                  ld  x21, 168(x4)
                  ld  x22, 176(x4)
                  ld  x23, 184(x4)
                  ld  x24, 192(x4)
                  ld  x25, 200(x4)
                  ld  x26, 208(x4)
                  ld  x27, 216(x4)
                  ld  x28, 224(x4)
                  ld  x29, 232(x4)
                  ld  x30, 240(x4)
                  ld  x31, 248(x4)
                  addi x4, x4, 256
                  add x11, x4, zero
                  ld  x4, (x11)
                  addi x11, x11, 4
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
