.include "user_define.h"
.globl _start
.section .text
.option norvc;
_start:           
                  .include "user_init.s"
                  csrr x5, 0xf14
                  li x6, 0
                  beq x5, x6, 0f

0: la x11, h0_start
jalr x0, x11, 0
h0_start:
                  li x9, 0x8000000000001100
                  csrw 0x301, x9
kernel_sp:        
                  la x30, kernel_stack_end

trap_vec_init:    
                  la x9, mtvec_handler
                  ori x9, x9, 1
                  csrw 0x305, x9 # MTVEC

mepc_setup:       
                  la x9, init
                  csrw 0x341, x9

custom_csr_setup: 
                  nop

init_machine_mode:
                  li x9, 0x1800
                  csrw 0x300, x9 # MSTATUS
                  li x9, 0x0
                  csrw 0x304, x9 # MIE
                  mret
init:             
                  li x0, 0x9
                  li x1, 0xc18c249d
                  li x2, 0x0
                  li x3, 0x0
                  li x4, 0xff62a5ea
                  li x5, 0x80000000
                  li x6, 0xf1010c2d
                  li x8, 0xe9b4ca83
                  li x9, 0x17b29543
                  li x10, 0xc
                  li x11, 0xffb95046
                  li x12, 0x80000000
                  li x13, 0x0
                  li x14, 0xf90b647c
                  li x15, 0x0
                  li x16, 0xba2f5a5e
                  li x17, 0x9b4047ac
                  li x18, 0x0
                  li x19, 0x8b71dbc5
                  li x20, 0x0
                  li x21, 0xf1fcd082
                  li x22, 0x0
                  li x23, 0x80000000
                  li x24, 0x80000000
                  li x25, 0xb
                  li x26, 0x0
                  li x27, 0x80000000
                  li x28, 0x0
                  li x29, 0x0
                  li x31, 0x0
                  la x7, user_stack_end
main:             li           ra, 0x0 #start riscv_int_numeric_corner_stream_16
                  li           s6, 0xffffffffffffffff
                  li           s2, 0xffffffffffffffff
                  li           a4, 0x0
                  li           s8, 0x0
                  li           tp, 0x0
                  li           t6, 0xabbdb92998b36c95
                  li           s0, 0x0
                  li           s10, 0x0
                  li           t4, 0xffffffffffffffff
                  auipc        t6, 31664
                  divw         ra, ra, tp
                  divu         t4, s0, ra
                  addi         ra, s0, 1317
                  auipc        s0, 820351
                  mulhu        s2, ra, s6
                  addw         s6, t6, t6
                  lui          tp, 633382
                  div          s2, t6, a4
                  mulh         s6, s0, a4
                  addw         s8, s10, t6
                  mul          s6, t6, t4
                  div          tp, t4, s2
                  div          s2, s10, s0
                  auipc        s8, 265004
                  div          t6, s10, s6 #end riscv_int_numeric_corner_stream_16
                  li           t6, 0x8000000000000000 #start riscv_int_numeric_corner_stream_7
                  li           s8, 0xffffffffffffffff
                  li           s7, 0x644f6f2331b65049
                  li           a3, 0x8000000000000000
                  li           s10, 0x8000000000000000
                  li           gp, 0xffffffffffffffff
                  li           a7, 0x0
                  li           s1, 0x8000000000000000
                  li           t0, 0x67b62049a99d3f21
                  li           a0, 0x0
                  subw         a3, a0, s7
                  lui          t6, 529375
                  addw         a3, a0, s1
                  mulhu        s7, t0, s7
                  remuw        s7, a7, a0
                  remw         a0, a3, s10
                  rem          t0, a7, s10
                  mul          s10, gp, a7
                  add          s10, a0, s7
                  remw         t6, s10, s1
                  divuw        a7, s10, a7
                  addi         a0, t6, 1867
                  auipc        gp, 86452
                  mulhu        a0, a7, a7
                  addi         s8, gp, -515
                  mulw         gp, a7, a7
                  subw         s8, s1, t6
                  mulhu        gp, t6, s1
                  mulw         s8, gp, t6
                  mulhu        a0, a7, a7 #end riscv_int_numeric_corner_stream_7
                  li           tp, 0xffffffffffffffff #start riscv_int_numeric_corner_stream_15
                  li           s8, 0x80c966ca63cc366d
                  li           sp, 0x0
                  li           s6, 0xeec9b7f64484bc35
                  li           a7, 0xffffffffffffffff
                  li           a2, 0x87e2fe151d65bf46
                  li           t4, 0x0
                  li           a3, 0x8000000000000000
                  li           s9, 0x8000000000000000
                  li           s5, 0xd9a55afecd3f159
                  mulw         a7, s8, sp
                  subw         a3, t4, sp
                  subw         s8, a7, s5
                  remw         a3, s6, tp
                  sub          tp, s6, t4
                  addiw        s5, t4, 834
                  mul          s9, a3, s9
                  div          s5, a7, a2
                  div          s5, tp, a3
                  mulw         s6, s9, a3
                  sub          s6, sp, a3
                  subw         s8, sp, t4
                  sub          a7, s5, t4
                  divu         s6, tp, a7
                  rem          t4, s9, a3
                  mulw         s6, tp, sp
                  remw         a3, sp, a7 #end riscv_int_numeric_corner_stream_15
                  li           a5, 0x5e8be72b328ea57d #start riscv_int_numeric_corner_stream_3
                  li           s2, 0x19895c8a22c3f03
                  li           s0, 0x8000000000000000
                  li           t0, 0x0
                  li           a7, 0x8000000000000000
                  li           gp, 0xc9d158e5177b491b
                  li           t4, 0x0
                  li           s1, 0x0
                  li           t1, 0x55681bb954d517fe
                  li           tp, 0x8000000000000000
                  nop
                  remw         gp, s0, gp
                  divw         s1, tp, t1
                  divw         a5, s2, s2
                  nop
                  addw         a5, s0, a5
                  mulhsu       t0, s0, t4
                  mul          t1, a7, t4
                  mulhsu       a5, t1, t0
                  mulhu        gp, t1, a7
                  div          s1, tp, s0
                  mulhu        tp, s1, gp
                  remuw        s2, t4, gp
                  addiw        tp, s2, -1468
                  addw         t1, tp, s2
                  sub          t4, a5, tp
                  lui          t4, 697397
                  subw         t0, gp, t1
                  mulhu        a5, a7, s0
                  add          s2, a7, tp
                  remuw        s1, gp, s1 #end riscv_int_numeric_corner_stream_3
                  li           s11, 0xffffffffffffffff #start riscv_int_numeric_corner_stream_6
                  li           s4, 0x0
                  li           t1, 0xffffffffffffffff
                  li           ra, 0xffffffffffffffff
                  li           sp, 0xffffffffffffffff
                  li           s2, 0xb8550039c546ebaf
                  li           t0, 0x6edbdd252e9989f9
                  li           a6, 0x0
                  li           s7, 0xdc3adda182cf800d
                  li           a7, 0x8000000000000000
                  nop
                  add          s7, t1, t1
                  mulw         s11, t0, a6
                  addiw        s11, s7, 69
                  rem          s2, ra, sp
                  mul          t1, a6, sp
                  divuw        a7, ra, a7
                  lui          t0, 364122
                  addiw        t1, a7, -534
                  divuw        s7, s7, a7
                  remuw        a7, a7, t0
                  mulhsu       sp, a7, sp
                  remuw        ra, ra, s7
                  sub          ra, sp, t1
                  remu         sp, a7, t1
                  mulh         s7, s11, ra
                  nop
                  remw         sp, a6, s11
                  div          s11, s4, s2
                  nop
                  divu         s11, s4, a6
                  rem          s2, ra, s7
                  addiw        sp, t1, -1248
                  divuw        a7, t0, ra
                  mulh         ra, ra, ra
                  lui          t0, 511681
                  rem          t1, s7, s11
                  mulhu        s2, a6, t1 #end riscv_int_numeric_corner_stream_6
                  li           s9, 0xffffffffffffffff #start riscv_int_numeric_corner_stream_13
                  li           a5, 0xffffffffffffffff
                  li           s4, 0x0
                  li           a7, 0x0
                  li           t3, 0x0
                  li           s3, 0x8000000000000000
                  li           s8, 0xc6e29cd83a6bcb2c
                  li           s7, 0xffffffffffffffff
                  li           a6, 0xffffffffffffffff
                  li           a0, 0xffffffffffffffff
                  remu         a5, a6, a0
                  mulw         s8, a5, s4
                  lui          s3, 50775
                  add          a5, a0, s7
                  remu         a6, a5, s9
                  mulh         a6, a5, s8
                  add          a6, s7, s9
                  addw         a0, a0, a7
                  lui          s3, 138918
                  addw         s9, a0, s7
                  lui          s7, 810665
                  remu         a5, a7, a7
                  remu         a6, a0, s8
                  divw         a6, a7, t3
                  nop
                  nop
                  addiw        a6, a5, 963
                  remw         a6, a5, t3
                  mulhsu       t3, s7, s7
                  divu         a6, a5, s8
                  addw         a0, a5, s4
                  divuw        s7, s4, a6
                  addw         s8, a0, t3
                  remu         t3, s9, s4
                  remu         a7, s3, a7
                  divw         a7, t3, s4 #end riscv_int_numeric_corner_stream_13
                  li           s8, 0x2a5d0b723cadf36f #start riscv_int_numeric_corner_stream_8
                  li           a4, 0xffffffffffffffff
                  li           tp, 0xe491943b3e6af8dd
                  li           t0, 0xffffffffffffffff
                  li           s10, 0x8000000000000000
                  li           ra, 0x93c0ccbb8e3267fd
                  li           t1, 0xffffffffffffffff
                  li           sp, 0xcd47a8858359d99
                  li           s1, 0x8000000000000000
                  li           gp, 0x0
                  remw         ra, t1, gp
                  divw         sp, t0, gp
                  divuw        sp, ra, ra
                  addiw        s8, t1, -540
                  divw         tp, a4, tp
                  addw         ra, t1, a4
                  sub          t1, tp, sp
                  mul          s10, s1, s1
                  rem          s1, s10, gp
                  addiw        t1, a4, -1542
                  mul          s8, gp, t0
                  nop
                  mulh         a4, sp, s1
                  rem          a4, ra, tp
                  remu         sp, s10, t0
                  lui          t1, 977433
                  subw         s8, sp, tp
                  add          tp, s1, t1
                  nop
                  divuw        ra, t1, s8
                  auipc        s8, 998026 #end riscv_int_numeric_corner_stream_8
                  li           t4, 0x8000000000000000 #start riscv_int_numeric_corner_stream_1
                  li           s7, 0xffffffffffffffff
                  li           s10, 0x8000000000000000
                  li           s5, 0xd16d2995d85fc833
                  li           s6, 0xffffffffffffffff
                  li           s2, 0x0
                  li           a6, 0xffffffffffffffff
                  li           s11, 0xae4895c08e40de2f
                  li           gp, 0x8000000000000000
                  li           t0, 0x2c373aebd3203fcd
                  add          a6, s5, t4
                  mulhsu       t4, s7, t4
                  subw         s2, s6, a6
                  rem          gp, s7, s10
                  remw         t0, t0, s7
                  remu         s11, a6, s10
                  sub          s2, gp, t0
                  mulh         s7, s7, s2
                  addw         s10, gp, s2
                  addi         t4, s10, 1364
                  divu         s11, s7, t4
                  mulhsu       s7, a6, s2
                  mulhu        s11, s7, gp
                  mulhu        s5, s5, s10
                  mulhu        gp, t4, s11
                  addiw        s2, t4, -987
                  remuw        s11, s7, a6
                  remu         s11, s11, s2 #end riscv_int_numeric_corner_stream_1
                  li           s7, 0x1e45451c575104ff #start riscv_int_numeric_corner_stream_0
                  li           t4, 0xa6ef725ed0966b5b
                  li           s2, 0xe0646b0b810ee35b
                  li           s10, 0xffffffffffffffff
                  li           s6, 0x8000000000000000
                  li           sp, 0x8dd3a11fd9df9ee3
                  li           s3, 0x0
                  li           a5, 0x0
                  li           t1, 0x0
                  li           a6, 0x3e948b16498d020c
                  divw         t4, a6, s2
                  mul          s6, sp, t1
                  mulhu        s10, s7, a5
                  remw         t4, a6, s10
                  mulh         a5, a6, a6
                  addw         s7, s2, s6
                  mulhu        s10, s3, t1
                  remuw        sp, t1, a5
                  remw         s2, s7, s7
                  mulhu        t4, s2, s6
                  sub          s6, s7, a5
                  addi         s7, s2, 698
                  addiw        sp, s6, -186
                  divuw        t4, t4, s2
                  divu         sp, s6, s6
                  divuw        s2, s2, t1
                  divw         t1, s10, a5
                  remw         s2, a6, t4
                  divuw        s10, s6, s7
                  mulhsu       a5, t4, sp
                  sub          sp, a5, s3
                  lui          t4, 645978
                  rem          s2, s10, a5
                  mulhu        a6, sp, s2 #end riscv_int_numeric_corner_stream_0
                  li           ra, 0x0 #start riscv_int_numeric_corner_stream_19
                  li           s4, 0xffffffffffffffff
                  li           s3, 0x0
                  li           s6, 0xffffffffffffffff
                  li           gp, 0x0
                  li           sp, 0x8000000000000000
                  li           a6, 0xffffffffffffffff
                  li           s2, 0xffffffffffffffff
                  li           s11, 0x8b8b7fdf57743078
                  li           a4, 0xffffffffffffffff
                  lui          s4, 509795
                  add          s3, sp, a6
                  addw         s11, s3, s6
                  lui          sp, 292870
                  nop
                  mulhu        a6, s3, a4
                  mulh         a4, sp, s4
                  remuw        s6, s6, s11
                  divu         s11, ra, s3
                  divw         s3, s11, a6
                  addi         s6, s11, 173
                  div          sp, s2, s11
                  auipc        s4, 128192
                  subw         sp, s6, s3
                  remuw        s11, sp, s11
                  mulw         s4, s4, s3
                  mul          s6, gp, s3
                  auipc        s4, 678713
                  add          s3, gp, ra
                  add          s2, a6, a6
                  nop
                  addw         s2, a4, a4
                  nop
                  mulh         s2, s2, a4 #end riscv_int_numeric_corner_stream_19
                  li           t0, 0x8000000000000000 #start riscv_int_numeric_corner_stream_18
                  li           t6, 0xffffffffffffffff
                  li           s6, 0xffffffffffffffff
                  li           s2, 0xffffffffffffffff
                  li           gp, 0x9f5e9fe1ea8d5deb
                  li           a3, 0x0
                  li           tp, 0x8000000000000000
                  li           sp, 0x0
                  li           a0, 0xd1277507c762a97
                  li           s10, 0x1894b4efad133406
                  divw         s10, t6, gp
                  div          s6, t6, tp
                  mulhsu       t0, a0, s2
                  lui          a3, 333596
                  addiw        a3, s6, 409
                  remuw        gp, t0, t6
                  div          a0, s2, a0
                  lui          a3, 208826
                  mulhsu       t6, a0, s2
                  divw         t6, tp, t0
                  divuw        a3, s2, t6
                  mulw         s2, sp, s6
                  mulh         a3, s6, a0
                  div          s2, s10, sp
                  auipc        s10, 882521
                  lui          a3, 27951
                  auipc        sp, 119342
                  divu         gp, gp, tp
                  addiw        a0, t6, -382
                  remw         sp, t6, gp
                  remuw        s2, a0, s10
                  mul          t6, tp, t0
                  add          t6, sp, s2
                  addw         s10, t6, s10
                  auipc        tp, 561120
                  divu         t0, gp, a0
                  remu         a3, s2, tp
                  remu         s10, a3, t0
                  mulh         a3, s10, a3 #end riscv_int_numeric_corner_stream_18
                  sltiu        a4, a2, 1866
                  mulhsu       t0, t0, tp
                  sltiu        a3, s10, -397
                  sllw         a6, zero, zero
                  srai         t6, gp, 11
                  srlw         s4, a0, s8
                  sll          zero, zero, t3
                  remw         s11, a1, t2
                  or           a4, ra, s8
                  addiw        s3, a4, -601
                  sllw         t3, s11, tp
                  remw         a2, a5, t4
                  slliw        t0, a2, 21
                  remu         zero, s5, a7
                  sra          s6, a7, t5
                  sra          ra, s10, a3
                  div          a6, s6, s9
                  slli         s2, t6, 51
                  srl          t0, s6, t0
                  slli         s10, a6, 31
                  addi         s6, a6, 607
                  and          s4, s7, a7
                  rem          s8, zero, a5
                  srai         s2, tp, 57
                  mul          t0, t1, a7
                  mulw         sp, s9, s7
                  xori         gp, t0, -513
                  mulh         s11, a5, t4
                  mulhu        a7, s5, s2
                  lui          s8, 387775
                  sraw         sp, s7, t5
                  sltiu        t1, t5, -1168
                  auipc        t0, 100118
                  divu         t0, tp, s10
                  sltu         t4, a0, t0
                  rem          a2, a6, s1
                  ori          s0, t1, 352
                  sll          s4, a4, t2
                  ori          s2, a3, -1017
                  xori         s8, a5, 694
                  sub          a4, t4, a2
                  mulw         s0, zero, a1
                  rem          a0, s5, s5
                  auipc        s5, 311505
                  slliw        s3, t0, 31
                  srl          s1, zero, s7
                  sraiw        s9, ra, 22
                  subw         s5, s11, a5
                  sllw         tp, t2, s9
                  slt          t4, a3, t2
                  li           s8, 0xe3b025ee912f50f1 #start riscv_int_numeric_corner_stream_9
                  li           s3, 0x8000000000000000
                  li           s2, 0xffffffffffffffff
                  li           a7, 0x0
                  li           gp, 0x0
                  li           t1, 0xf86d601c0fe8faab
                  li           s10, 0x8000000000000000
                  li           s1, 0x8000000000000000
                  li           a2, 0x6db2e1b8ffbd1c6f
                  li           a0, 0x8000000000000000
                  remu         s8, s8, s3
                  div          s10, s1, a2
                  divw         s3, s10, s3
                  auipc        a7, 1030165
                  mulw         gp, a7, s3
                  divuw        s10, a2, t1
                  mulhsu       s1, s2, a0
                  mul          a0, a0, t1
                  div          s8, s2, a0
                  sub          s10, gp, s2
                  remw         a0, s10, s3
                  mul          t1, s3, t1
                  mul          s8, a0, t1
                  subw         a0, s3, s2
                  mulw         s8, a2, s1
                  add          a7, s2, s10
                  addi         s10, a7, 685
                  addiw        s8, s8, 885
                  remw         gp, t1, t1
                  mulhu        t1, a7, gp
                  divu         a0, a2, s8
                  subw         s10, s3, s8
                  addiw        s2, s1, -138
                  div          gp, s10, gp
                  mulhu        s8, s10, a7
                  addw         t1, s2, s1
                  add          a7, a0, s1
                  rem          s2, t1, a0
                  addi         a2, s10, -1409
                  mulhsu       s10, t1, s3 #end riscv_int_numeric_corner_stream_9
                  sra          zero, a3, s4
                  ori          s2, t3, 664
                  srl          gp, s9, s0
                  addw         s9, a5, a4
                  xori         s4, a4, -1844
                  addw         s8, a6, t2
                  divu         s2, s4, s7
                  xor          gp, s0, t4
                  sltu         s10, s4, t1
                  divuw        s4, t6, t5
                  rem          a4, s8, ra
                  xori         s4, s6, 850
                  and          s3, a6, gp
                  sltu         t6, a6, s7
                  addw         s5, s9, t3
                  divw         s6, s9, a5
                  remu         a2, s5, t6
                  slt          t1, s1, s6
                  divu         t0, t6, t0
                  sraw         s5, a0, t6
                  auipc        s3, 667720
                  remu         s8, a3, s9
                  divuw        a2, sp, s2
                  nop
                  rem          s1, ra, s3
                  add          gp, s5, s2
                  srai         s6, zero, 40
                  remu         a0, s11, s9
                  subw         s11, s7, s0
                  add          t3, s9, a3
                  subw         s5, a6, a6
                  slli         s7, s10, 40
                  and          sp, s4, a5
                  remu         s1, a0, ra
                  xor          a6, a4, t4
                  srl          t1, s7, a0
                  sraiw        t1, t2, 11
                  srliw        t0, s10, 9
                  auipc        s0, 956321
                  sll          gp, t0, t5
                  remu         t1, s2, s3
                  remw         s9, s0, s3
                  sra          a4, s11, t2
                  slli         s0, s4, 16
                  srlw         s4, s0, s2
                  remw         a4, t3, a2
                  sraiw        s4, sp, 16
                  remu         t4, t6, a7
                  mulh         t6, s3, a1
                  sraiw        s7, sp, 25
                  ori          tp, a3, 1110
                  sllw         s8, s4, s9
                  xori         t3, s6, 156
                  nop
                  sltu         tp, t5, t5
                  subw         a0, s8, a6
                  sllw         s10, a4, s11
                  remw         ra, tp, a5
                  remuw        s4, s6, a2
                  sllw         t4, t0, t2
                  and          s9, t4, t5
                  sraiw        sp, ra, 29
                  rem          s8, s0, s6
                  ori          s10, sp, 303
                  andi         sp, gp, 612
                  srliw        s11, a1, 22
                  mulhu        a5, s4, a3
                  div          s5, s5, s11
                  sltu         t6, s0, s11
                  mulhu        s0, s6, t6
                  mulhu        s11, gp, t6
                  remu         t1, t1, s8
                  slli         s2, s9, 55
                  rem          s10, t5, s6
                  addi         ra, s11, -1270
                  xori         t4, t6, -1968
                  srai         t1, s8, 35
                  sll          t6, a6, s5
                  srlw         t3, a3, a0
                  add          s5, s7, a5
                  xori         gp, s4, -1778
                  xori         s8, s6, 1336
                  srli         s2, a6, 1
                  auipc        t0, 284480
                  slti         s10, t2, -1564
                  xor          t3, a5, ra
                  div          tp, s4, s0
                  addiw        t3, ra, 154
                  slli         t1, s0, 8
                  mulhsu       a6, s10, zero
                  sll          s9, t4, s8
                  xori         a0, a1, 716
                  sltu         tp, a1, a0
                  srlw         s7, t1, t4
                  sraw         a2, sp, gp
                  sraw         a4, a3, ra
                  remw         t6, t4, s0
                  srai         t3, s6, 58
                  ori          s10, tp, -1332
                  xori         t3, s11, 681
                  remu         s4, s4, t6
                  sra          t1, gp, a4
                  sub          t0, t0, t2
                  andi         a3, s6, -806
                  sraiw        s4, t3, 4
                  sub          s7, s4, a1
                  xor          s2, s7, t3
                  srai         a5, a4, 24
                  nop
                  or           s8, a7, s9
                  mulhu        s8, a0, a4
                  addi         s8, s5, 2035
                  srlw         tp, a0, s5
                  srli         t4, a4, 0
                  sra          s0, a2, a2
                  srli         s1, t5, 3
                  slti         s9, a1, 233
                  addw         a4, s2, t5
                  divu         s2, s11, zero
                  sub          s7, t4, s5
                  mulw         s3, zero, s1
                  sll          t1, s2, t3
                  nop
                  lui          a2, 846145
                  nop
                  divu         a5, zero, s5
                  addw         s3, a2, gp
                  sub          zero, t0, t4
                  rem          s1, t3, a4
                  addi         s8, s10, 1902
                  slli         a0, sp, 41
                  slti         s4, t0, 483
                  mulw         gp, ra, tp
                  div          a2, t6, s7
                  ori          t6, s4, -499
                  remuw        s7, a7, t4
                  auipc        s9, 665241
                  srli         t3, t0, 32
                  add          t6, a6, s1
                  subw         a3, zero, t6
                  and          t0, t0, t6
                  remuw        s1, tp, s2
                  sra          s8, a0, t6
                  and          sp, s4, s5
                  and          s8, a6, a5
                  nop
                  addw         s9, sp, s10
                  ori          gp, s2, -910
                  and          s11, s5, ra
                  slli         t1, s7, 45
                  slliw        t4, t5, 21
                  add          s9, s0, s8
                  sllw         s4, zero, t6
                  divu         s9, s7, t0
                  xori         s10, a7, -2044
                  mulh         a5, a0, t5
                  sllw         t1, tp, ra
                  xor          ra, s2, tp
                  srl          t4, t1, a3
                  sub          a0, s5, s2
                  sraiw        s8, a6, 15
                  sllw         ra, a0, ra
                  slt          s8, t3, t1
                  remuw        s0, t6, s6
                  auipc        a2, 965524
                  divu         s6, a1, a4
                  ori          s11, t4, 1768
                  divu         s1, gp, s8
                  auipc        t3, 85016
                  remw         s7, a6, s0
                  slt          a4, s5, a3
                  addiw        s2, s5, 93
                  divw         s11, s10, t6
                  slli         s4, s11, 1
                  sraiw        a5, zero, 31
                  remu         t3, s3, s0
                  and          s1, s11, a1
                  and          a4, a6, t0
                  xor          zero, s4, a0
                  div          a7, tp, s3
                  sra          a3, s2, sp
                  and          a6, t0, s4
                  sltiu        t1, a2, -502
                  mulhu        t6, a1, s1
                  lui          s10, 1008624
                  addw         s2, ra, s8
                  mulhu        t4, tp, t0
                  xor          s9, a7, s5
                  xor          a4, ra, t1
                  srlw         sp, a5, t2
                  add          t3, s10, t3
                  sll          tp, s5, t3
                  sraiw        s2, gp, 23
                  srli         zero, a7, 11
                  rem          s5, s10, ra
                  sub          s8, t4, gp
                  lui          a5, 829884
                  slli         s9, s6, 4
                  sub          ra, s1, t6
                  srai         a4, a5, 32
                  or           a3, s4, s1
                  rem          tp, a2, s8
                  slt          ra, a4, a1
                  sll          s6, s9, tp
                  addw         ra, a5, a3
                  xor          tp, ra, a1
                  sraw         s11, s3, sp
                  remuw        s6, a5, t0
                  mulhu        s1, s8, a6
                  srl          s1, s6, ra
                  xori         a7, s4, -998
                  ori          t4, s4, 1145
                  subw         s0, t1, a6
                  sub          s8, s2, a7
                  div          t3, t0, t3
                  mulhu        a3, s3, a0
                  and          a5, gp, t5
                  and          s11, t0, a0
                  or           s0, s5, s8
                  divu         s10, s7, s3
                  sraiw        s2, s6, 26
                  andi         s1, s10, -1042
                  srlw         s5, tp, s1
                  and          a0, a6, a4
                  divu         a3, t3, a5
                  sra          a6, a0, a1
                  slt          a7, a3, t4
                  sllw         s6, a0, t4
                  addi         t6, s1, -906
                  addi         gp, t4, -1323
                  slt          s7, a2, ra
                  xor          s1, a5, s9
                  and          s11, a2, s8
                  rem          s0, a0, s7
                  divuw        a7, a7, t4
                  mulhu        ra, t6, a5
                  div          s6, s6, s10
                  add          a0, a3, zero
                  mulh         a2, a6, s6
                  add          t0, s8, a5
                  xori         a7, t4, 2003
                  sub          s4, t6, s0
                  addw         a3, s2, a0
                  mulh         sp, a3, tp
                  remw         gp, s0, a4
                  divuw        a7, a2, t3
                  sltu         s8, s2, s10
                  srli         s1, a0, 30
                  sll          a0, a7, s10
                  srlw         s10, a3, ra
                  srli         tp, s5, 45
                  sllw         t6, a5, s1
                  srai         s2, a7, 16
                  sraw         t6, tp, a1
                  and          t6, s3, t1
                  add          s1, s6, zero
                  srli         t1, s3, 18
                  add          zero, t1, a1
                  sll          a5, s0, s9
                  addiw        s6, s5, -1333
                  addw         s9, t4, t2
                  srlw         a4, s6, a7
                  sllw         s4, s8, t5
                  mul          t1, s2, s8
                  lui          ra, 350613
                  sll          a4, s1, t0
                  addw         s4, a2, s7
                  subw         a6, s0, tp
                  srliw        s7, t4, 19
                  slli         s8, s8, 56
                  srlw         zero, s1, a7
                  mulhsu       ra, s9, s8
                  ori          s0, t6, -987
                  remuw        s2, s8, t1
                  auipc        s0, 2645
                  mulw         t0, t4, s11
                  divu         s4, gp, s8
                  mulw         tp, t4, t0
                  srl          zero, tp, t3
                  divuw        a2, s10, a4
                  sraiw        sp, s5, 1
                  slli         s3, a2, 20
                  srli         a6, s5, 60
                  nop
                  xori         t1, s8, 1559
                  divw         s10, s10, a5
                  add          a2, zero, s0
                  xor          s3, s2, s4
                  mul          s7, a6, s4
                  or           s9, gp, s0
                  remu         t6, s8, a0
                  auipc        s9, 416689
                  slt          a7, s2, t4
                  andi         zero, t2, 1975
                  sra          t4, s0, t4
                  add          s4, t0, s2
                  divu         a2, sp, s0
                  slt          s8, ra, s0
                  remuw        sp, s6, sp
                  remuw        s10, s10, t4
                  mulhsu       a4, t5, t1
                  srli         gp, s3, 29
                  srlw         sp, a7, gp
                  subw         s5, sp, a3
                  ori          a7, tp, -353
                  addiw        a3, s2, 1834
                  add          ra, s2, s9
                  mulw         tp, a3, a3
                  mul          s8, tp, s7
                  remu         s11, t6, s8
                  sraiw        a6, s5, 7
                  or           s2, a2, sp
                  ori          s9, s4, 850
                  slliw        a5, a4, 27
                  srli         s5, tp, 62
                  divu         tp, zero, s0
                  divuw        s7, s10, t2
                  remuw        a3, t6, tp
                  or           s10, t2, s4
                  sub          gp, t5, a1
                  srlw         s8, s9, s9
                  xori         t3, s8, -239
                  mul          a6, s7, s4
                  divw         gp, a4, s5
                  sub          s3, s10, tp
                  addiw        s10, s3, 913
                  addw         a2, zero, s0
                  addw         s1, s9, t3
                  srai         s9, s5, 3
                  srli         a7, s8, 53
                  rem          t1, a7, t6
                  mulw         a0, s4, s11
                  slli         a6, t4, 56
                  slli         t4, s8, 57
                  mul          s7, a5, s8
                  sra          s6, a2, zero
                  mulhu        s2, s4, t3
                  mulh         zero, a2, s7
                  slt          s2, ra, t4
                  mulh         s2, zero, a1
                  sraiw        a4, t4, 17
                  or           s5, s3, s5
                  sub          s11, t2, ra
                  sraw         ra, s2, t6
                  addi         a6, zero, -1132
                  srliw        t6, s11, 27
                  nop
                  addiw        sp, a3, 348
                  remuw        s0, t5, s11
                  auipc        s5, 921127
                  mulhu        a5, a4, sp
                  srai         a2, gp, 49
                  mulhsu       a0, tp, s11
                  addiw        s10, sp, -1918
                  sltiu        tp, tp, 892
                  slt          s0, t1, a1
                  andi         s4, t3, -1452
                  addi         s9, s9, 136
                  sraiw        s6, a0, 10
                  subw         t6, a7, tp
                  sraiw        s0, gp, 28
                  mulw         zero, t4, s9
                  slli         t3, a0, 37
                  srli         a2, t3, 52
                  divw         t3, gp, t2
                  sra          t1, ra, sp
                  sraiw        a7, a1, 14
                  sraw         a0, s6, a0
                  remu         a2, t4, s5
                  lui          a0, 931791
                  addi         s8, s2, -1138
                  add          s2, t2, sp
                  srai         s2, t1, 36
                  srl          s0, t3, a1
                  remu         t0, t2, s8
                  sll          gp, t6, a0
                  divuw        a5, s8, t3
                  addi         gp, sp, -519
                  sllw         gp, s11, t5
                  or           a6, s11, t4
                  lui          s3, 245328
                  add          s9, a5, s7
                  divu         sp, s3, sp
                  andi         gp, tp, 1394
                  ori          s0, s4, 556
                  sub          t4, tp, s5
                  srlw         s8, a0, s0
                  sltu         gp, s11, ra
                  div          a3, a2, sp
                  sra          t6, s6, ra
                  srai         a2, s1, 44
                  and          s7, s10, s3
                  mulw         ra, s5, s0
                  slliw        a6, a6, 0
                  ori          a0, t4, 570
                  remw         s7, a0, s9
                  or           tp, s0, t4
                  sraw         t3, s7, a0
                  xori         s0, a5, -1340
                  nop
                  srliw        a5, s7, 7
                  andi         s10, sp, -1174
                  rem          t1, a6, t3
                  mul          ra, s0, s3
                  srai         zero, a5, 39
                  addiw        a6, s2, 2004
                  auipc        t4, 435421
                  remw         t6, ra, t5
                  or           a3, t5, t1
                  andi         zero, t3, -27
                  slliw        s1, tp, 30
                  sllw         t0, s8, s3
                  div          s2, t0, zero
                  slliw        a0, a6, 0
                  mulw         zero, t3, t2
                  srliw        a7, s4, 4
                  add          sp, t6, ra
                  remuw        a2, t6, a0
                  sraiw        a4, t6, 22
                  sllw         s4, s7, a3
                  add          s0, a1, a6
                  mulw         ra, a3, s5
                  slli         a2, a7, 41
                  srl          t6, t2, a5
                  or           t0, tp, a3
                  sllw         s10, t4, zero
                  or           a3, t3, sp
                  sub          a6, t4, s6
                  or           t0, s0, s4
                  divw         a7, s3, s5
                  sltiu        a7, s4, -99
                  sltiu        t0, t3, 434
                  remuw        zero, s7, t3
                  slli         s8, tp, 25
                  xor          tp, a0, sp
                  sub          s4, a2, tp
                  mulh         a3, s4, t6
                  slliw        gp, zero, 14
                  xori         s2, a7, -905
                  sra          s4, a3, s3
                  andi         s10, t1, -1896
                  slli         s10, sp, 12
                  and          s8, s9, a1
                  sraw         t3, s8, s9
                  slti         zero, ra, -331
                  mulhsu       t0, s8, s5
                  slli         ra, s6, 37
                  add          s4, s4, a0
                  sraiw        s6, a2, 21
                  mulw         a7, s1, a3
                  sraw         s6, a2, t3
                  srl          t4, s3, a5
                  sltiu        s5, s3, -245
                  sra          a0, s1, a0
                  slti         s5, s0, -1699
                  subw         t3, s1, a0
                  ori          a6, sp, -1835
                  addw         tp, t3, s2
                  div          t3, t1, t1
                  div          a7, a1, s8
                  sll          s2, s10, s11
                  nop
                  slliw        t0, s2, 28
                  srai         a0, t0, 51
                  ori          t6, zero, -1288
                  remu         a6, t0, a7
                  lui          s5, 3209
                  auipc        t0, 185536
                  addiw        s3, zero, -1710
                  slt          s8, tp, t4
                  mulh         a0, a5, s3
                  sltiu        s11, s9, 156
                  sltu         s8, a2, t4
                  sraiw        a6, a3, 13
                  divw         s3, a7, s3
                  addi         t0, t1, -335
                  srlw         tp, a4, s2
                  mulh         s1, t3, s1
                  andi         s3, a1, -393
                  andi         s10, s1, 38
                  srai         ra, t5, 2
                  xor          s2, ra, a4
                  sltiu        ra, ra, -1748
                  remw         s8, s7, s0
                  or           tp, a3, a6
                  xori         s0, a1, -1379
                  sll          sp, t0, zero
                  srliw        gp, tp, 18
                  auipc        t3, 459272
                  slli         t1, t6, 53
                  xor          a6, a6, s7
                  subw         t0, s6, s7
                  mulhu        s7, ra, a4
                  xori         s8, a6, -1790
                  sraiw        s4, s7, 3
                  srl          a2, t2, s11
                  auipc        s10, 863800
                  addw         s9, t3, sp
                  mul          a2, s6, s0
                  srlw         s2, a7, t3
                  mulhu        t3, a6, s2
                  nop
                  sub          s8, s2, s5
                  mulhu        s8, a2, t3
                  andi         s1, s9, -854
                  mulh         a5, s5, t0
                  mulhsu       a4, s1, s0
                  mulhsu       s3, s4, tp
                  and          s7, sp, s11
                  sll          t4, t1, a3
                  divuw        s4, s10, s8
                  sra          t1, s11, gp
                  divuw        ra, a6, t6
                  auipc        a0, 413197
                  add          s3, a0, s9
                  srli         a7, t5, 50
                  auipc        ra, 257802
                  xori         ra, zero, -1408
                  ori          s7, s5, 162
                  sllw         a2, a7, s3
                  auipc        a5, 503222
                  and          t3, a2, t6
                  sltu         s8, s6, t4
                  sub          tp, s7, t5
                  sra          a3, s1, s10
                  nop
                  or           tp, s10, s1
                  srl          s0, t3, a3
                  sll          t4, t1, s7
                  subw         a6, a6, t4
                  sll          s11, s7, s9
                  mulh         t0, s5, ra
                  mul          gp, ra, s11
                  rem          s5, t6, s5
                  slti         ra, t3, 2028
                  ori          a6, ra, 1288
                  slti         s6, s8, -1490
                  sltiu        t6, s4, -1693
                  div          s11, s8, s5
                  sra          s5, sp, zero
                  or           a0, a4, s5
                  sltu         a2, gp, s11
                  remu         s9, a7, s4
                  div          t0, s5, t3
                  divw         a4, zero, s11
                  mulhsu       tp, a4, t5
                  xor          s10, s11, a7
                  srai         a6, s5, 29
                  auipc        a6, 990533
                  lui          s2, 822197
                  srliw        s4, t3, 15
                  addiw        a7, t6, -1565
                  remw         s4, s2, t3
                  sraiw        a7, zero, 7
                  ori          s9, s5, 1131
                  srlw         sp, t3, t5
                  sllw         t6, t5, s9
                  and          s9, a0, ra
                  remuw        zero, s10, t2
                  add          a6, t3, s0
                  subw         s9, s10, a2
                  div          s6, tp, zero
                  srl          t4, gp, t2
                  slt          a7, s3, t3
                  xori         a5, t6, -1567
                  slli         sp, a2, 44
                  sltu         t6, t1, sp
                  addiw        s8, s11, 1977
                  slt          gp, s0, s4
                  and          a2, a2, s3
                  sraw         tp, t4, a3
                  sraw         tp, s1, s5
                  sra          s11, t3, a5
                  xor          a3, s3, sp
                  sll          a3, a1, t4
                  mul          a7, a7, a3
                  subw         gp, ra, s7
                  remu         s9, s10, t1
                  mul          ra, tp, s11
                  srl          zero, t1, a7
                  lui          a6, 672465
                  sltiu        s3, s11, 706
                  remu         a2, s11, a3
                  subw         s2, a3, t3
                  srai         zero, a4, 41
                  srliw        s1, t0, 18
                  andi         a7, s4, 1583
                  divu         a6, a0, s11
                  subw         t6, s8, zero
                  sraiw        a6, s0, 17
                  slliw        gp, t6, 7
                  addi         s11, s0, -737
                  srliw        a4, a4, 3
                  sra          t3, gp, t1
                  srliw        ra, t5, 28
                  mulh         s4, a2, t6
                  srliw        s8, zero, 15
                  divw         s6, sp, s0
                  remu         a6, t2, t5
                  sll          s2, s3, s8
                  remuw        t0, zero, gp
                  sll          a0, s0, s6
                  xori         s8, a6, 1865
                  sub          a7, a6, s7
                  xor          s8, s10, t3
                  divw         s2, t5, a7
                  mulw         gp, t6, t4
                  nop
                  and          a2, a7, s8
                  xor          t6, t5, a3
                  slt          a3, s5, gp
                  addw         zero, a2, s9
                  mul          s0, a7, a0
                  sra          a2, s3, a3
                  subw         t3, t2, s0
                  nop
                  remuw        t4, s10, t3
                  sra          s7, t0, t6
                  slti         s11, s4, 2007
                  sllw         gp, s4, gp
                  xori         s11, s6, -1948
                  srai         s5, s0, 35
                  xor          a5, s3, zero
                  and          zero, a2, s11
                  add          a2, a6, a1
                  divw         s9, t1, s4
                  sltu         zero, s5, s4
                  divu         s0, s9, ra
                  subw         s8, a2, a7
                  mulw         t6, s6, s7
                  mul          t3, t6, s9
                  divw         t0, s4, s3
                  sltu         s8, s5, t2
                  sll          sp, a6, tp
                  slliw        s5, zero, 10
                  or           s11, a1, t2
                  div          a3, sp, s10
                  divu         s8, s7, s7
                  remu         sp, a3, t2
                  rem          s5, a3, s3
                  sraw         s2, a3, gp
                  div          s3, a7, a2
                  sllw         t1, s10, t0
                  add          a4, t0, s10
                  mulw         gp, s0, s7
                  addiw        tp, t1, 1551
                  srai         s7, a1, 3
                  lui          tp, 967529
                  sraiw        zero, a2, 14
                  divuw        s7, s9, s10
                  srlw         a6, s5, a5
                  mulw         s10, a2, s8
                  lui          t6, 579491
                  andi         s7, gp, 455
                  srl          a5, s8, s6
                  sraw         a4, a0, a3
                  srli         a5, s8, 4
                  or           t1, a5, s9
                  ori          a3, a7, 1954
                  mulhu        s11, t5, s3
                  slt          s3, sp, t2
                  xori         tp, t6, -1854
                  mulhu        t1, s6, s2
                  slliw        t6, a2, 31
                  xor          s2, a4, ra
                  rem          tp, a6, zero
                  sltu         a3, s9, s1
                  divuw        a5, t6, a7
                  rem          ra, s2, s5
                  xori         t1, a6, 1111
                  srliw        s1, s2, 8
                  sltiu        a0, a1, -1624
                  sllw         s5, a2, t2
                  sllw         t0, a7, a4
                  remu         a3, a3, s10
                  srli         s9, ra, 52
                  slli         s3, tp, 43
                  slli         a0, s1, 53
                  remuw        a3, t3, s11
                  divw         s11, ra, s11
                  remw         t6, zero, tp
                  and          t1, zero, s11
                  sll          a6, sp, t2
                  sraw         t6, a7, s11
                  mulw         s11, s0, a6
                  sll          s1, a5, s6
                  mulhu        a0, t2, t1
                  lui          s11, 161116
                  srai         s8, s10, 45
                  sltu         gp, s0, tp
                  nop
                  srlw         s7, t4, a0
                  divu         s11, s2, s3
                  sllw         a7, s10, s4
                  sllw         a2, a1, s7
                  divuw        s6, s6, t3
                  nop
                  srliw        zero, a0, 1
                  mulhsu       s2, a5, s2
                  sltu         s3, tp, t0
                  divu         gp, ra, s8
                  sltu         s5, s11, s0
                  mul          sp, a7, a5
                  ori          s10, s7, 827
                  sraiw        s4, t4, 27
                  remu         t4, s10, zero
                  divuw        s7, s3, t6
                  divuw        s0, t1, a0
                  xor          s10, ra, s2
                  sub          s7, t4, sp
                  remuw        sp, a0, s6
                  srl          s0, t1, s4
                  slt          a0, t0, a2
                  srl          s7, zero, a6
                  addi         sp, a4, 1083
                  sub          s10, t2, s6
                  slti         a6, tp, -1814
                  divw         a6, s2, a1
                  addw         a6, zero, tp
                  and          s6, a0, sp
                  sltu         s6, a2, t1
                  mulw         t4, t1, a3
                  and          a7, s8, a0
                  srai         a2, s1, 43
                  sraiw        s10, t4, 9
                  lui          a6, 266350
                  divw         s9, a6, t5
                  sltiu        tp, s5, 933
                  slti         a6, a1, 966
                  and          gp, t2, t1
                  sltiu        s0, zero, 1005
                  xor          s7, tp, ra
                  rem          t4, s5, a5
                  sub          s0, zero, s8
                  sraiw        s5, s8, 15
                  slli         t4, a6, 42
                  remu         a7, t2, t2
                  slt          t6, sp, a2
                  subw         t1, s2, s2
                  divw         a4, a4, s5
                  remu         t1, sp, t6
                  add          ra, a3, a5
                  srai         tp, zero, 9
                  div          t4, s5, t2
                  add          zero, t4, s9
                  sra          a7, sp, a5
                  sub          a5, s4, a3
                  mulw         a0, t6, t5
                  mulhu        t1, sp, ra
                  subw         s5, s2, sp
                  slliw        t6, s2, 25
                  divw         ra, t2, t4
                  auipc        s9, 601104
                  mulhsu       s5, a0, t3
                  srliw        s2, s8, 27
                  divuw        ra, a2, s10
                  sraw         s6, s5, s10
                  addw         s7, a5, s8
                  div          a2, a5, sp
                  mulw         t3, s1, t4
                  ori          s5, s6, 1880
                  auipc        s10, 680143
                  divu         s10, zero, zero
                  sraiw        a0, a3, 0
                  slti         a6, s7, 1254
                  sllw         t6, a3, ra
                  srl          s3, gp, t0
                  sllw         s9, ra, t4
                  remw         a3, a1, s8
                  add          s7, s0, t5
                  slli         s5, s3, 22
                  mulhu        s9, t5, a4
                  mulh         a0, a1, a4
                  ori          t3, t3, 1503
                  add          s11, s1, a6
                  remw         t3, zero, s2
                  mulh         s6, s6, a3
                  subw         s2, ra, a4
                  srli         a4, a2, 63
                  sra          s6, a4, s0
                  mulhu        s7, t0, t2
                  divuw        sp, a1, s10
                  addi         s9, a2, 887
                  sltiu        a6, s6, -944
                  slt          t4, a6, a5
                  srli         s0, s8, 50
                  mulhsu       t6, a0, ra
                  auipc        s4, 722805
                  lui          a2, 207956
                  slt          t6, a3, a7
                  sllw         s0, t1, s2
                  mulhsu       a7, a6, a7
                  lui          s3, 916545
                  slli         ra, a6, 11
                  rem          a7, a3, s5
                  mulw         s3, s1, ra
                  lui          s2, 705585
                  divuw        a2, a1, zero
                  slliw        a4, t1, 24
                  div          t4, sp, a3
                  add          s10, s6, a5
                  xori         s10, zero, -1288
                  slliw        a6, s2, 29
                  sllw         s9, a3, a2
                  srliw        sp, zero, 10
                  divuw        t1, ra, a3
                  srli         tp, s9, 14
                  and          s0, a2, s6
                  divw         a2, ra, s3
                  addi         t6, t4, 570
                  divw         a2, s3, s6
                  sll          a3, s5, s8
                  addw         a7, a3, s11
                  or           t6, s9, t6
                  mulw         a2, s2, t1
                  rem          a6, t5, s8
                  addi         s6, ra, -455
                  srai         sp, s5, 21
                  sltiu        a5, s7, -1746
                  slti         a2, t2, 2020
                  sra          s2, s5, a1
                  mulhsu       s9, s11, s1
                  srli         s7, t0, 32
                  nop
                  srlw         t0, t6, t0
                  sra          t0, s0, s1
                  and          t3, t0, s5
                  remu         s5, a7, s10
                  srai         sp, zero, 7
                  xori         s9, s7, -1190
                  divuw        t0, s0, s8
                  sub          s11, s4, a2
                  slliw        zero, a0, 3
                  sraw         s7, s0, a5
                  and          s5, t0, t3
                  sraw         s8, a3, s2
                  subw         a4, a2, a4
                  srli         a2, a0, 17
                  mul          s1, tp, a1
                  srli         s6, a2, 47
                  sll          s9, zero, s11
                  rem          s9, s8, a5
                  rem          t0, s5, t5
                  slli         gp, s4, 25
                  srl          t1, ra, a0
                  remuw        zero, t2, a5
                  or           t4, ra, s6
                  auipc        s0, 779583
                  sub          s6, s9, t0
                  mulhu        sp, a1, a2
                  slli         t0, tp, 37
                  slti         a6, a6, 38
                  remw         s11, a6, sp
                  divw         s4, t6, t3
                  sraiw        a6, a3, 17
                  srai         a5, s11, 24
                  nop
                  divu         a4, a6, t2
                  addw         s4, s5, t5
                  add          s11, t2, a0
                  sraiw        a4, s8, 28
                  srli         a7, a3, 3
                  rem          a6, a3, a4
                  rem          s9, s4, s1
                  slliw        tp, gp, 8
                  sraw         a3, gp, t6
                  sra          s3, t3, s5
                  div          t1, a6, a3
                  mulh         t4, ra, s4
                  sra          a5, s5, a0
                  or           t1, a3, sp
                  srl          t0, a7, a3
                  sltiu        tp, ra, -488
                  nop
                  slti         zero, tp, -404
                  add          t1, a6, zero
                  mulw         s3, t5, s11
                  rem          a4, a7, t3
                  slt          a4, s4, s10
                  lui          t0, 49706
                  lui          t4, 323368
                  sub          ra, a1, t2
                  sltiu        a5, t0, 589
                  mul          t0, a6, s11
                  nop
                  divuw        a2, s7, t6
                  mulh         s11, ra, zero
                  sll          t6, s2, a7
                  mulhu        s0, t4, t2
                  divw         gp, s3, s1
                  addi         a3, s8, -657
                  slliw        a6, t5, 1
                  addi         a6, a5, 909
                  ori          s5, gp, -437
                  add          sp, a5, t2
                  add          s9, t6, t0
                  sraiw        t4, t5, 13
                  addiw        sp, t1, 1584
                  and          zero, sp, a7
                  xori         s1, s7, 1622
                  sllw         ra, t0, gp
                  divw         a3, t3, s4
                  addi         a0, a7, -711
                  slliw        a4, s8, 20
                  div          s7, t0, zero
                  sll          t6, sp, a1
                  subw         t6, t2, sp
                  addiw        t0, gp, -847
                  xor          a2, s3, s8
                  sll          tp, s9, s0
                  mul          a0, a2, s2
                  mulh         zero, s5, t4
                  sllw         t3, s10, t6
                  remw         t4, s2, s3
                  srlw         a0, t0, sp
                  mulw         zero, s0, s10
                  remuw        s8, s11, s2
                  divw         s11, s7, s4
                  mulhu        s1, t0, t4
                  addw         s9, s8, a5
                  srlw         t0, s2, s11
                  addiw        t6, a5, 197
                  and          s10, s9, s7
                  sra          s6, s2, s2
                  slliw        ra, ra, 4
                  slli         tp, s6, 10
                  sllw         ra, s5, a3
                  subw         a3, s2, t3
                  addi         s8, s3, 1660
                  and          t0, s11, t5
                  and          s7, s3, s11
                  srl          s11, s2, t1
                  sltiu        s7, a0, -1101
                  rem          a3, t0, t4
                  divu         a7, a1, ra
                  sltiu        gp, s3, -1764
                  remuw        a3, a7, s10
                  divuw        s10, t3, t0
                  subw         a3, a3, s8
                  srlw         t6, sp, s11
                  rem          t1, s0, s0
                  add          t1, sp, s7
                  sra          s8, s6, gp
                  sltu         ra, t0, s3
                  sraw         s7, s0, t1
                  subw         t4, a6, s8
                  or           a7, t1, s8
                  sraw         s6, a2, ra
                  ori          t6, a5, 1007
                  slli         zero, t4, 40
                  addi         sp, s11, -1752
                  div          sp, a5, t2
                  divu         t1, a7, t5
                  addw         a5, s2, t3
                  or           ra, a4, a5
                  div          sp, s8, t0
                  sll          s10, tp, ra
                  mulh         t6, a0, a7
                  mulh         t0, s5, s7
                  subw         s11, t1, a0
                  sraiw        s6, a5, 24
                  subw         tp, a3, tp
                  andi         a4, s6, -796
                  nop
                  remuw        s6, s1, s5
                  add          t1, s0, s3
                  andi         a2, tp, -1187
                  mulh         s3, a4, s3
                  sltiu        tp, s8, -1331
                  sraw         s7, a0, s7
                  lui          s8, 663550
                  mulhsu       s5, s7, sp
                  sll          zero, s4, t2
                  mul          tp, gp, t3
                  mul          s9, s1, s4
                  slli         ra, t2, 9
                  ori          s5, t1, -1034
                  srli         s8, ra, 58
                  xor          a6, tp, tp
                  li           a4, 0xffffffffffffffff #start riscv_int_numeric_corner_stream_11
                  li           a2, 0x0
                  li           a5, 0xffffffffffffffff
                  li           s8, 0xffffffffffffffff
                  li           s5, 0x56ce47fcb7594c21
                  li           sp, 0x0
                  li           s6, 0x0
                  li           s0, 0xd62827ed80a73735
                  li           ra, 0xc36687b8d1bdbe22
                  li           s3, 0x8000000000000000
                  mulhsu       s5, sp, ra
                  rem          s0, s8, s8
                  addw         a5, a5, ra
                  remuw        a5, ra, s8
                  remw         ra, a2, ra
                  remw         s6, s0, s3
                  subw         s3, s8, ra
                  add          a2, s3, ra
                  rem          s5, sp, a5
                  remuw        a5, s6, s6
                  mulw         a2, a2, s5
                  mul          s8, a2, s8
                  addw         s8, a2, a4
                  divw         a4, sp, sp
                  addiw        s8, sp, 1691
                  nop
                  div          a5, s0, a5
                  divuw        a2, a4, s3
                  nop
                  remw         s5, s5, s0
                  rem          ra, s6, s0
                  mul          s6, s5, a2
                  mulhsu       a2, s6, s8
                  mulhu        ra, ra, a4 #end riscv_int_numeric_corner_stream_11
                  lui          s9, 208651
                  addw         a3, s8, s0
                  add          a4, s4, s0
                  nop
                  sra          s8, s4, s11
                  addi         s10, a7, -365
                  srli         s10, t4, 21
                  srai         s5, tp, 50
                  and          t1, s8, s4
                  srli         s3, ra, 40
                  sub          s6, s7, t6
                  sra          s11, tp, s1
                  addiw        a7, s7, -1403
                  or           s6, s11, tp
                  nop
                  srli         s10, t0, 31
                  div          a5, s8, a2
                  srliw        a3, t4, 21
                  sll          a0, a2, s0
                  nop
                  sltiu        t4, s2, 1244
                  slli         s4, a3, 15
                  sub          a6, a6, s3
                  sraiw        s1, a1, 28
                  addiw        s8, s1, 1529
                  srli         s5, t6, 39
                  mulw         tp, t6, t5
                  sltiu        a0, a2, -1950
                  subw         s4, s0, t1
                  andi         s8, s10, -1690
                  add          a6, t0, s11
                  srli         a4, a3, 6
                  slliw        a3, gp, 4
                  remuw        a0, sp, t3
                  addi         tp, s7, 211
                  slti         t6, a2, -128
                  andi         a3, tp, 1835
                  auipc        s2, 1041194
                  addw         t4, t3, a2
                  xori         t1, sp, 398
                  xori         s9, s3, -1164
                  sub          s7, sp, s6
                  andi         s2, sp, 1988
                  andi         s7, t4, 993
                  lui          t4, 579220
                  ori          t3, s11, -560
                  addiw        tp, a6, 1529
                  sltiu        s5, s8, 1908
                  mul          s2, s11, s7
                  sltu         sp, s4, a2
                  xor          s9, s1, t4
                  sraiw        a6, s8, 15
                  addi         zero, s5, -1525
                  mulw         a5, s8, a6
                  xor          zero, t3, t0
                  srlw         t0, s4, tp
                  addi         t3, s5, 51
                  rem          zero, a1, sp
                  auipc        s0, 782455
                  remu         a3, gp, t4
                  ori          t6, s4, 394
                  slti         a2, a6, 383
                  nop
                  nop
                  or           s10, t0, s8
                  xor          a3, zero, a0
                  mulhsu       s3, s2, t1
                  andi         s6, a1, -1698
                  add          t1, a3, s5
                  mulh         a5, s0, a2
                  li           tp, 0xffffffffffffffff #start riscv_int_numeric_corner_stream_14
                  li           t4, 0x0
                  li           s2, 0xffffffffffffffff
                  li           s1, 0x0
                  li           s10, 0xffffffffffffffff
                  li           t6, 0x8000000000000000
                  li           s11, 0x0
                  li           s7, 0xffffffffffffffff
                  li           a2, 0xf388156466fa25da
                  li           a4, 0xffffffffffffffff
                  add          a2, t6, a4
                  mulhsu       s10, s1, s10
                  sub          t4, s10, a2
                  mulh         s2, t4, a4
                  subw         s10, a4, s2
                  rem          s2, s7, s11
                  divuw        s2, t6, s1
                  divuw        s2, s2, s7
                  addw         a2, s2, a2
                  addiw        a4, a2, 1594
                  nop
                  auipc        tp, 35297
                  divu         t6, s7, a2
                  sub          s11, a4, a4
                  mulhu        s2, s10, s2
                  remw         s11, a4, a4
                  addiw        s10, s7, -1974
                  mulw         s1, tp, tp
                  addi         s11, s2, -195
                  mul          t6, s1, a2 #end riscv_int_numeric_corner_stream_14
                  slliw        s11, a4, 2
                  divw         t6, t0, ra
                  sllw         s8, gp, gp
                  sltiu        s2, a4, -1947
                  lui          s9, 104168
                  remw         s0, a3, ra
                  slli         s10, ra, 58
                  xor          s5, s3, a6
                  sltu         a4, s11, t3
                  and          tp, s2, s8
                  xor          t3, s2, s4
                  xor          s6, a3, gp
                  slliw        tp, sp, 0
                  remu         s11, a6, t0
                  slliw        a0, ra, 8
                  slli         s2, tp, 18
                  and          t0, s2, s2
                  remu         a4, s4, a6
                  srai         s7, t2, 25
                  remw         s10, s1, zero
                  divuw        a6, t4, tp
                  sll          a2, t3, a6
                  auipc        tp, 381019
                  slti         t0, t5, 714
                  srlw         s5, a3, s4
                  mulhu        t0, a7, tp
                  sub          s3, gp, a3
                  divu         s10, a0, a1
                  sub          s4, a3, t6
                  srl          s9, s1, s0
                  sltu         a5, t6, t0
                  sra          t6, a4, t0
                  addiw        ra, a6, -1832
                  mulh         s8, t6, s7
                  sltu         a5, a5, t2
                  divuw        s5, s2, t5
                  sraiw        gp, a3, 14
                  mulhu        s11, tp, t3
                  mul          s4, s3, a3
                  remu         a3, gp, s11
                  divw         t3, zero, t0
                  mulh         s0, t0, t6
                  sllw         s10, s10, a4
                  subw         s2, s1, t3
                  sraiw        a0, s10, 1
                  mulh         s11, t0, s10
                  rem          s9, s3, a7
                  sra          ra, a7, s10
                  srlw         t4, ra, s3
                  auipc        s4, 384303
                  rem          ra, sp, zero
                  subw         s8, s4, s8
                  auipc        sp, 447422
                  andi         ra, a2, -866
                  divw         a3, a6, a4
                  divw         s6, t0, a5
                  addiw        t6, t0, 1729
                  mulhsu       s5, s0, s9
                  xor          s2, t0, s8
                  xori         ra, t1, 791
                  andi         t6, s7, -1801
                  sub          s10, s9, s8
                  srlw         t1, t1, zero
                  and          gp, zero, a6
                  and          s9, tp, zero
                  sraiw        a2, a4, 25
                  slliw        a3, ra, 27
                  srlw         a0, t1, zero
                  sll          s1, gp, t3
                  or           a3, s6, zero
                  div          s0, s6, s6
                  mulh         s0, t2, s0
                  srliw        s1, a4, 27
                  remuw        s7, a1, t2
                  remu         a3, s0, s9
                  addi         s11, s1, 372
                  slt          s3, s11, t4
                  slli         a6, ra, 26
                  nop
                  divw         zero, s3, a4
                  mul          s1, s3, s10
                  xor          a6, s11, a5
                  sltu         t3, s0, s9
                  slt          t0, a7, s5
                  divuw        a4, t1, t0
                  addi         t4, t1, 1427
                  srai         t6, s8, 46
                  xori         a4, tp, -1525
                  mulh         s3, t6, s0
                  sll          a0, s1, a1
                  xori         a6, a2, 580
                  remw         a5, s3, t6
                  remuw        a6, s0, s0
                  srl          t0, s4, s5
                  sra          s2, s8, s8
                  sub          s5, a5, s10
                  sraiw        ra, zero, 29
                  lui          gp, 569470
                  or           s2, tp, a1
                  xor          s8, a2, t1
                  remw         t3, zero, s0
                  slti         s1, s1, -385
                  divu         s11, s2, a7
                  mulhu        s1, s6, t3
                  divuw        s10, a2, a1
                  remu         s2, a4, t0
                  mul          s7, a6, sp
                  addw         s11, s5, a5
                  sltiu        s1, s11, 710
                  sltu         a3, a0, sp
                  slliw        tp, zero, 31
                  add          s7, s1, t0
                  xori         a7, s0, -1309
                  sll          s4, a4, s4
                  div          t0, t1, ra
                  divw         s6, s8, zero
                  divu         s4, s9, s2
                  sll          s5, a5, s4
                  slti         s0, a5, 282
                  remu         s1, s7, a6
                  divu         tp, tp, a7
                  xori         s8, a0, 1908
                  divuw        a7, a2, a0
                  mul          s3, a6, a5
                  addi         s5, s0, 1376
                  mulhu        zero, s10, a4
                  ori          a7, t2, -856
                  or           s0, s4, a1
                  mulhsu       a4, tp, s11
                  mulw         a5, a3, s2
                  add          t6, a0, a7
                  subw         a0, t3, a7
                  srli         a5, a0, 44
                  mul          s0, s8, a5
                  mul          a7, s11, t1
                  remuw        a0, s1, s11
                  slti         a0, s9, 335
                  rem          s7, a5, s8
                  sra          s1, a4, tp
                  sraw         s1, sp, tp
                  addiw        zero, s3, 1868
                  slti         a5, s0, 76
                  sub          ra, s7, t2
                  nop
                  addw         a6, t0, t1
                  addw         t3, a2, t3
                  srl          s0, s5, t0
                  sraiw        a2, s9, 18
                  srlw         s10, a2, a1
                  lui          s8, 374273
                  addi         s1, t5, -792
                  subw         a4, a4, s7
                  add          s6, s8, a2
                  add          s8, a0, s10
                  remw         s7, s7, a1
                  sllw         gp, t2, gp
                  slti         t1, sp, -1699
                  srai         s2, zero, 4
                  slti         a3, s5, 1159
                  mulhu        s3, a4, a7
                  slli         s3, s5, 18
                  or           s1, ra, tp
                  div          a0, s1, s9
                  addi         a4, a1, 1367
                  rem          s5, s4, zero
                  subw         a0, t5, a2
                  srl          t3, s4, t1
                  srai         tp, a5, 2
                  auipc        a5, 256299
                  mulw         zero, t2, s11
                  addw         a6, t0, s5
                  mulhu        s7, s7, sp
                  lui          s2, 208071
                  addi         s0, s11, 1945
                  divu         t6, a0, t5
                  div          t3, s4, s7
                  sltiu        gp, s1, 2043
                  subw         s7, s6, s6
                  ori          s11, a4, 359
                  addiw        a2, a7, 1364
                  xor          s5, a4, gp
                  addiw        s5, t1, -144
                  sraw         s4, a3, tp
                  addi         s9, s7, -786
                  divw         a4, a6, a7
                  sraiw        a5, a4, 31
                  sub          t0, s9, a4
                  sllw         s4, s4, a5
                  auipc        s6, 668779
                  xori         a0, s5, -1875
                  sltiu        s3, t6, 1781
                  slliw        a3, t2, 17
                  addi         s7, a4, 643
                  srliw        a7, s0, 29
                  mulw         t0, a5, s6
                  srlw         s10, a2, a4
                  sllw         s6, zero, t3
                  remu         a0, gp, a0
                  srli         s3, gp, 51
                  ori          gp, t0, -1542
                  mul          sp, s11, gp
                  srlw         t4, zero, s4
                  mul          zero, s7, t1
                  and          s6, s7, t0
                  nop
                  srai         ra, s3, 32
                  slliw        t4, s1, 12
                  sraw         s11, s8, t1
                  remw         t1, a5, t6
                  addiw        a3, s3, -1792
                  lui          s1, 467522
                  mulw         s4, t3, t1
                  sltu         s0, t1, t1
                  sltiu        s8, s7, -1686
                  mulw         s11, s0, s0
                  divuw        s4, s11, a1
                  mul          s6, s10, gp
                  sll          a6, ra, t0
                  divuw        s1, a5, zero
                  srli         t6, t5, 38
                  sll          t4, s2, a1
                  div          s9, s3, s10
                  srai         s11, zero, 44
                  lui          a4, 611979
                  srliw        t4, zero, 12
                  subw         s2, s11, s7
                  slt          s10, s4, a6
                  addi         t3, t1, 1583
                  sra          s0, s4, s0
                  sub          a6, t2, a7
                  remu         t6, t3, tp
                  divu         ra, gp, t0
                  addi         s0, s5, -343
                  addw         s11, t6, s1
                  divuw        a2, a4, s9
                  mul          s0, tp, a7
                  div          s4, a6, t2
                  divuw        gp, s11, t3
                  slliw        t3, a6, 11
                  addw         a3, s5, t2
                  subw         t4, a7, a1
                  mulhsu       gp, s4, s0
                  sra          s6, t5, s2
                  srl          t4, s10, a2
                  slli         s2, s8, 35
                  sltu         tp, a1, t0
                  mulw         gp, zero, ra
                  remu         s0, s6, t6
                  sraiw        s3, a2, 27
                  subw         ra, s0, s5
                  srliw        tp, a1, 19
                  addi         s9, a6, -1397
                  mulw         s3, tp, a3
                  divw         s9, s0, t0
                  srl          s2, a2, s8
                  sraiw        s6, a0, 7
                  mulh         ra, s3, s7
                  mul          s8, t5, t1
                  sraw         s2, s2, t0
                  divw         t1, sp, s6
                  rem          a7, s8, t4
                  srl          a2, s0, s0
                  subw         t4, t4, s9
                  sllw         t1, a0, s3
                  mul          t6, t1, s2
                  rem          t0, t2, t5
                  srliw        tp, s4, 20
                  slliw        zero, t4, 27
                  mulhsu       a7, s6, tp
                  addi         s11, t5, 13
                  nop
                  lui          tp, 788659
                  lui          gp, 10882
                  nop
                  xori         a3, a1, -664
                  srli         s8, zero, 14
                  divuw        a0, s7, s2
                  auipc        s11, 83879
                  sllw         a4, t3, t1
                  andi         sp, t6, 38
                  sraw         s10, t0, s7
                  srlw         a5, t0, s5
                  divuw        s6, sp, a4
                  lui          s5, 1039669
                  mul          s6, t3, t4
                  rem          t1, s2, s1
                  and          s2, a1, a3
                  srl          s1, t0, a3
                  srai         sp, t5, 40
                  remw         s8, a0, t0
                  lui          a2, 74939
                  remu         zero, t5, sp
                  remw         gp, t1, s8
                  subw         t4, s9, t4
                  div          tp, tp, s0
                  divuw        t4, gp, s0
                  srl          s3, s0, s6
                  nop
                  slt          a0, a5, t0
                  divuw        sp, a4, t6
                  divu         t1, t1, s2
                  mulhu        ra, s3, a3
                  andi         s1, t6, -1040
                  mulhsu       s5, t1, s8
                  mulhsu       s5, gp, s10
                  addiw        s3, ra, -1266
                  srl          a2, a3, a7
                  sra          t4, ra, a7
                  sra          zero, a5, t0
                  sltiu        t0, s10, 2044
                  remu         zero, s10, ra
                  ori          t3, s0, 1158
                  sra          s10, t3, a1
                  remu         t4, s11, s8
                  remuw        s9, a5, a2
                  sra          t6, a1, s10
                  slli         zero, a3, 18
                  divw         s8, t5, s7
                  remuw        zero, t2, t4
                  mulhsu       s0, a1, s7
                  div          a7, s5, s11
                  sra          s6, s4, s9
                  divuw        s6, s0, s3
                  sraw         s2, s0, s8
                  mul          s9, a5, t3
                  or           s11, t6, s1
                  sraiw        s8, s6, 14
                  slliw        a3, s4, 21
                  sllw         a4, a7, s5
                  add          s1, a0, s7
                  auipc        a3, 454410
                  slli         s11, sp, 53
                  div          s8, zero, s6
                  mulhu        tp, sp, t3
                  addiw        s11, a4, -289
                  slli         a3, s4, 7
                  xori         ra, s1, 1584
                  sltiu        sp, sp, 1964
                  srlw         a5, s5, sp
                  sraiw        t0, s0, 11
                  addiw        a6, s11, -566
                  lui          sp, 871689
                  remu         gp, s7, t0
                  rem          s5, s2, s6
                  sra          s7, s1, a2
                  sra          s3, zero, s7
                  slliw        s3, zero, 24
                  nop
                  sllw         sp, s11, t3
                  subw         t1, s5, t3
                  remu         s1, s11, t4
                  srl          a0, a4, s8
                  srai         a0, s6, 15
                  sllw         tp, s9, gp
                  srai         s0, gp, 2
                  sll          s9, s7, a3
                  remw         a7, s3, zero
                  add          s1, s6, t5
                  sub          a5, s2, a1
                  sub          s6, a0, a3
                  remu         t1, gp, s1
                  remw         a2, s7, t0
                  divw         t6, a7, gp
                  andi         sp, s10, -352
                  rem          s1, s4, s7
                  sra          t4, sp, ra
                  slt          s2, a2, s2
                  remuw        a5, s9, s6
                  subw         s10, a6, t0
                  addiw        s0, a5, -1516
                  rem          s11, s8, a7
                  sra          s1, gp, a2
                  sub          a4, s2, s5
                  srliw        s11, a1, 28
                  mulhsu       a5, gp, s9
                  div          a7, a2, a2
                  subw         s2, s10, a0
                  remu         s7, t4, s0
                  sub          s8, t2, s3
                  sltu         s3, a6, s7
                  sllw         zero, s1, s6
                  remw         s2, gp, a7
                  xor          s4, zero, s2
                  xor          s11, t4, s4
                  sraw         t6, s10, s3
                  addi         s7, s6, -724
                  subw         s7, gp, t2
                  sub          s10, s2, t6
                  add          s1, t3, s3
                  slti         s8, s3, -1522
                  slliw        a5, a6, 31
                  nop
                  mul          s1, t3, ra
                  add          t3, gp, s11
                  lui          s5, 928878
                  srliw        s10, t5, 28
                  sllw         t4, a7, s9
                  addiw        zero, a3, 51
                  ori          s8, s7, -1712
                  auipc        s5, 312662
                  divu         s9, a0, s10
                  sll          s9, tp, t5
                  sra          zero, a7, a1
                  addi         a4, s3, -223
                  mulhu        s0, ra, s4
                  addiw        s1, sp, 1327
                  addw         s3, t6, t3
                  slti         sp, t3, -1776
                  xori         gp, a3, 755
                  srlw         s1, a0, t4
                  divuw        s2, t6, s10
                  mulw         s2, s2, t0
                  or           a2, zero, s9
                  srlw         t6, gp, s2
                  auipc        s4, 227481
                  sub          zero, s1, s4
                  srliw        zero, s5, 31
                  remw         a0, s10, s4
                  addi         t6, s9, 1669
                  and          tp, t2, s2
                  mulhu        t4, zero, ra
                  xori         a0, tp, -892
                  mul          zero, t3, s2
                  or           s1, s2, a1
                  andi         tp, gp, 11
                  or           s0, a0, t4
                  div          t3, a6, ra
                  srlw         sp, s5, s10
                  addw         t4, a4, s11
                  addi         s3, a5, -305
                  or           s2, t0, s5
                  mulhu        s11, t4, s2
                  slliw        a4, s2, 6
                  sll          t0, ra, t3
                  slliw        s7, a4, 0
                  mul          s5, s7, s10
                  mulhsu       zero, tp, s6
                  remw         sp, a1, s9
                  mulhsu       a3, t4, t0
                  rem          t6, a5, a5
                  div          t0, t2, t3
                  andi         t4, s8, -1369
                  divuw        a2, a1, s8
                  addi         s2, t4, 395
                  and          zero, a6, a1
                  subw         t0, s6, a7
                  sll          s7, a3, zero
                  remuw        s0, tp, s4
                  add          t4, tp, t3
                  rem          s9, t0, sp
                  sltu         a6, a1, zero
                  xor          a4, a5, t4
                  remu         s2, ra, gp
                  sllw         sp, t1, s11
                  addw         s11, s2, tp
                  sraw         s6, s5, t5
                  lui          t4, 624828
                  sll          s1, t6, s6
                  xori         a4, a1, -799
                  remuw        s2, t6, s7
                  mulh         gp, a5, t3
                  sraiw        s11, sp, 15
                  slt          gp, a0, t6
                  mulw         s8, t3, a5
                  sub          a3, s8, a4
                  slti         s2, gp, 547
                  sub          s6, ra, t1
                  sllw         a2, a1, t4
                  remw         a0, s3, s5
                  div          s3, s1, t5
                  slt          zero, a0, s4
                  addi         t6, s10, -1209
                  divw         s5, s11, tp
                  srlw         a3, tp, s10
                  and          s11, a7, a1
                  divw         s11, tp, a7
                  add          s8, a6, t4
                  divu         tp, s10, t6
                  sltiu        t4, t2, -136
                  sraw         gp, ra, a7
                  mulh         ra, t6, s8
                  srai         a4, t5, 42
                  slli         t0, s3, 17
                  srliw        s6, s0, 31
                  or           t1, gp, ra
                  addi         a6, gp, 893
                  addi         a5, s1, -1225
                  sllw         s2, s5, t1
                  sll          sp, a4, s10
                  slli         s2, a2, 46
                  xor          zero, s3, a7
                  mul          s0, t0, s3
                  mulhu        a3, s9, t6
                  divuw        s8, t6, a1
                  addi         a4, s7, 401
                  and          s0, t0, a3
                  srl          s0, a2, s5
                  xor          s3, t3, a0
                  addw         s8, s6, a2
                  sll          a6, t5, sp
                  andi         a4, t1, -264
                  lui          t3, 302882
                  sub          sp, sp, tp
                  divuw        tp, s8, a7
                  addw         t1, a0, a0
                  sra          a2, a3, a2
                  and          a6, s10, s2
                  slli         a3, a3, 62
                  sll          sp, a2, a6
                  or           s0, zero, ra
                  remuw        t4, a2, s5
                  divuw        t3, a3, tp
                  div          s8, gp, s4
                  sltu         tp, s10, s8
                  andi         a0, sp, -1689
                  remu         s11, t2, a2
                  srai         a0, s11, 2
                  or           s10, s11, t1
                  sltiu        t1, gp, 974
                  auipc        t3, 380795
                  srl          s4, t6, zero
                  sraw         t4, a2, sp
                  srai         sp, a1, 15
                  mulw         s5, s3, s9
                  sraw         tp, t2, t3
                  mulh         a5, a7, s2
                  remw         t1, a0, t5
                  xor          a6, s8, a6
                  addiw        a5, s4, -1336
                  addi         s3, t2, -1903
                  nop
                  addiw        s2, a3, 96
                  addiw        t4, s0, -1771
                  sraw         gp, a0, tp
                  addi         s7, s4, 748
                  lui          t6, 803623
                  subw         a6, a0, t4
                  ori          zero, t6, 215
                  addiw        s0, t4, -677
                  and          s0, s11, sp
                  slliw        t0, t2, 13
                  sllw         s9, a1, zero
                  slli         a4, t2, 18
                  andi         t3, s0, 1339
                  remw         t0, t6, a2
                  divw         a3, a6, s9
                  sraiw        s6, s3, 0
                  and          s6, t3, a2
                  lui          a5, 931852
                  addw         s1, s6, a2
                  sltu         t6, ra, a4
                  remu         s6, t5, t1
                  sra          ra, s11, s5
                  mul          sp, a3, t6
                  mulh         t4, s8, s9
                  divw         zero, a6, tp
                  mulhu        s1, s0, s7
                  slli         s7, s7, 52
                  xori         a3, sp, -864
                  and          gp, t2, t1
                  rem          t6, s6, t1
                  mul          a0, ra, t2
                  sub          s1, a0, s7
                  srliw        a5, s1, 24
                  sra          t1, gp, t3
                  andi         s1, s0, 1948
                  slti         s6, a3, 1083
                  remuw        t3, t1, t6
                  slt          a2, a6, ra
                  add          a7, gp, a6
                  remuw        a0, s2, gp
                  addiw        a5, t5, 625
                  div          s9, a3, tp
                  sllw         a3, t3, a1
                  or           s10, s7, ra
                  divuw        s7, zero, s6
                  slti         s2, s1, 456
                  srli         a7, t3, 9
                  slliw        sp, s3, 5
                  nop
                  remw         a6, tp, s1
                  srl          a2, a7, s5
                  sltu         t4, t6, s4
                  or           s10, sp, s5
                  mulw         s2, t5, s9
                  srl          s2, a6, a4
                  and          t0, s6, a7
                  mul          t1, s1, s9
                  srlw         s7, s9, a2
                  div          s5, s0, s6
                  mulh         t4, a7, t1
                  divuw        t3, t2, tp
                  add          s5, t5, a1
                  divuw        a7, a5, t5
                  add          t0, t5, a5
                  srlw         t1, s10, a5
                  sll          zero, s0, zero
                  subw         s2, a4, s4
                  srlw         ra, a1, s2
                  slt          s8, a2, s4
                  subw         s2, s1, a4
                  sra          s10, a5, ra
                  mulhsu       a7, tp, t4
                  div          s0, s4, t2
                  xor          a5, tp, s3
                  mulhsu       a5, t0, s1
                  sraw         sp, zero, a4
                  andi         a2, tp, 953
                  and          zero, a6, ra
                  andi         s5, a2, -964
                  addiw        t6, s11, 1922
                  sra          t4, t5, s7
                  div          a2, s3, a5
                  srl          tp, a6, tp
                  slt          t1, s2, t1
                  remw         a0, s11, t6
                  mulhsu       t3, gp, s8
                  sraiw        a3, a3, 6
                  mulw         ra, s8, t1
                  remu         s0, s0, zero
                  ori          s9, t0, 1946
                  ori          a6, s10, -1119
                  addi         t3, t0, -1497
                  srliw        s10, s6, 10
                  divu         s10, s3, a4
                  sll          tp, s0, s7
                  addi         t3, s6, -751
                  slti         s11, s9, 903
                  xor          gp, t2, a5
                  srliw        t4, tp, 16
                  divu         s7, gp, s4
                  xor          s0, s10, a5
                  sltiu        t4, a2, -412
                  sltu         t6, a0, s0
                  sub          s8, a5, t3
                  rem          ra, s10, a0
                  auipc        tp, 359547
                  remuw        sp, a7, t3
                  subw         s0, t5, s7
                  ori          s8, s5, -1840
                  div          s1, s10, s11
                  mul          s7, a7, ra
                  ori          s2, a5, 684
                  mulw         s0, a4, a2
                  mulw         t6, a5, s2
                  sltiu        a6, s2, 718
                  mulh         s8, s10, s4
                  slt          a3, a3, s2
                  divu         s11, s7, t6
                  sllw         sp, t6, s0
                  lui          gp, 602038
                  div          a6, s2, a0
                  sltu         t4, s10, s5
                  addiw        a0, s11, -1893
                  lui          a3, 770564
                  sll          s7, t0, sp
                  divu         t3, s11, zero
                  sll          a5, s7, a6
                  and          t1, t3, a2
                  sra          s2, a5, a5
                  slt          s9, s6, a5
                  rem          a4, t5, a5
                  nop
                  srl          a3, a2, a2
                  addi         t1, t2, 441
                  divu         tp, t2, a7
                  sraiw        a2, gp, 13
                  srli         s6, ra, 63
                  remw         tp, a6, t3
                  lui          a7, 174396
                  add          s7, t5, s1
                  or           a4, t4, s3
                  srl          s2, t4, a7
                  divu         s7, s6, s8
                  slli         a3, s5, 32
                  divuw        t1, a7, a5
                  div          t4, s0, s7
                  addiw        s8, sp, -765
                  srliw        s8, s1, 4
                  remu         a6, t0, t5
                  srlw         a2, ra, a0
                  mul          ra, a5, s9
                  mulhsu       t0, tp, a1
                  remu         a2, s5, t4
                  slt          ra, sp, s11
                  divuw        s4, ra, a2
                  srl          s3, s9, tp
                  slti         s6, s3, -459
                  addiw        s3, t3, -1376
                  sltu         a3, ra, t1
                  addi         a6, tp, 848
                  sllw         a2, tp, s0
                  srl          ra, s6, s4
                  addi         t1, tp, 1544
                  ori          s8, s9, 622
                  divu         s1, a5, a1
                  div          a4, a7, s1
                  sllw         s8, s1, a7
                  ori          ra, sp, -1785
                  mulhsu       gp, a5, s7
                  lui          zero, 164343
                  sub          tp, a7, s2
                  divu         ra, a2, gp
                  remu         s9, t4, a7
                  mulhu        s9, t3, t1
                  remuw        s0, s2, s5
                  remw         t0, s7, sp
                  sraw         s7, s2, a4
                  and          s3, t3, s2
                  srliw        a7, s5, 16
                  mulhsu       gp, t1, s5
                  sltu         a7, sp, t3
                  slti         s10, a7, 1061
                  or           t3, ra, t2
                  srlw         ra, s7, a4
                  andi         tp, s2, -464
                  divuw        s3, t4, s3
                  divu         t1, sp, s7
                  mulhu        t4, t5, s7
                  nop
                  add          a2, s1, gp
                  divu         s7, a7, a7
                  mul          a5, s0, t0
                  mulhu        ra, t3, s5
                  or           s4, a7, tp
                  srl          s4, a3, t1
                  divuw        a3, a3, s0
                  or           t0, s1, ra
                  divuw        a7, s8, a1
                  addw         t6, tp, a0
                  xor          s9, ra, a3
                  rem          s2, s0, t4
                  subw         s5, a2, s7
                  srai         a0, s11, 7
                  srl          s6, s10, s3
                  srl          t0, t4, s4
                  mulw         s9, s6, gp
                  subw         sp, a6, s6
                  addi         s7, s8, 677
                  slli         a4, s6, 29
                  sub          t0, gp, s2
                  add          gp, s3, sp
                  mulh         a5, s4, s10
                  div          s5, gp, tp
                  remu         s5, s8, a2
                  srlw         a3, s10, s11
                  slti         s3, s6, 960
                  srli         s1, s7, 25
                  slliw        zero, a7, 19
                  remw         s5, t4, s10
                  addw         s0, a2, s6
                  mulhsu       s8, s3, a5
                  sub          s4, t0, a7
                  ori          s11, s4, -793
                  divu         ra, s6, s0
                  sll          a3, tp, t2
                  mul          a4, t6, t6
                  mulh         a7, t2, s1
                  addi         t3, s3, 457
                  srli         a3, t5, 0
                  srl          a3, s11, a1
                  ori          t3, zero, -394
                  lui          s10, 57317
                  sltiu        s4, tp, 1328
                  sra          s2, s5, s11
                  slti         s8, t5, -576
                  sltu         s7, sp, t3
                  mulw         ra, t2, a3
                  divuw        a2, a4, a3
                  mulw         s6, t6, tp
                  rem          t0, s1, s11
                  sltiu        s8, a3, -294
                  addw         t0, s7, s3
                  addw         a3, sp, t5
                  or           t3, sp, tp
                  addi         a6, s11, -204
                  remu         t4, s6, s10
                  nop
                  sra          a6, t5, tp
                  ori          a0, s9, 2010
                  sra          zero, s11, t3
                  slliw        t1, s11, 12
                  addi         gp, s10, -300
                  auipc        tp, 525908
                  srli         s5, t3, 62
                  xori         s4, a3, 916
                  slt          s2, sp, s11
                  and          s2, a6, ra
                  divu         s8, s10, a5
                  remw         tp, a7, a1
                  lui          s1, 868217
                  addi         s1, a7, 0
                  li           a4, 0xffffffffffffffff #start riscv_int_numeric_corner_stream_2
                  li           gp, 0x2e5e8ae45b868313
                  li           s4, 0x8000000000000000
                  li           a6, 0x0
                  li           t6, 0x8000000000000000
                  li           a2, 0x787dcb9b0c94c127
                  li           a7, 0x8000000000000000
                  li           s5, 0x0
                  li           s0, 0xdb31ad62eae54fb5
                  li           s8, 0x0
                  remu         s8, s8, a2
                  addiw        a4, s0, -1837
                  nop
                  divw         s0, a2, a6
                  mulw         a4, s5, gp
                  mulhsu       a4, a7, s5
                  remw         a7, a2, a7
                  remw         a2, gp, t6
                  div          s4, s0, a4
                  nop
                  mulhsu       s0, s5, s0
                  mulhsu       gp, a4, t6
                  add          t6, s5, s8
                  lui          s0, 158990
                  nop
                  mulw         a2, a7, gp
                  div          s8, a4, a4
                  remuw        t6, a4, t6
                  lui          a7, 350450
                  div          a4, s0, a7
                  divw         a6, a2, s8
                  nop
                  nop
                  mulhu        t6, gp, gp #end riscv_int_numeric_corner_stream_2
                  srli         a3, s3, 43
                  xori         a6, sp, 1553
                  sraw         s3, s7, t3
                  sraw         s6, a2, s0
                  lui          s11, 570397
                  mul          t4, t4, t5
                  mul          a3, t1, a6
                  mulw         a2, gp, s9
                  slliw        sp, a7, 3
                  and          s3, ra, zero
                  slli         a5, a1, 41
                  sltiu        sp, s10, 1080
                  xor          zero, sp, s8
                  sllw         s11, s9, s4
                  srl          a7, t3, a0
                  rem          t0, a2, s1
                  add          a6, t2, s3
                  addi         a2, t5, -1528
                  rem          a0, t0, ra
                  sllw         a0, s11, a1
                  sltiu        gp, a3, 1511
                  div          t1, s5, a0
                  sra          s9, tp, a4
                  sraiw        ra, a6, 20
                  mul          t0, t1, t6
                  divuw        s9, a0, a3
                  sraw         s6, a1, a0
                  sltu         ra, gp, s1
                  ori          zero, t0, -343
                  lui          s7, 163842
                  divu         t1, s8, a5
                  slt          s11, t5, t5
                  add          zero, s8, s7
                  srai         a4, a7, 52
                  srli         s2, t5, 6
                  mulhu        s5, s0, s6
                  divw         t1, zero, s5
                  xor          t4, s11, a4
                  slliw        zero, a2, 25
                  mul          tp, s4, a4
                  remuw        s0, s11, zero
                  srl          s5, t4, t3
                  srli         a7, s10, 59
                  xori         gp, tp, 1677
                  div          gp, s5, s7
                  and          s7, s11, a3
                  mulw         a4, t2, s1
                  mulh         t6, a1, a2
                  andi         s5, t4, -827
                  xor          tp, s3, t5
                  mulw         a5, s8, t0
                  srlw         t4, tp, s8
                  slti         zero, a1, 1749
                  slliw        s6, s0, 20
                  mulw         t1, a5, t4
                  mulw         t3, s8, s7
                  div          tp, s0, sp
                  sraw         tp, s10, s5
                  sraw         s5, a2, t2
                  rem          s4, t2, t1
                  mul          a4, t5, s0
                  mul          s5, s5, gp
                  xori         s3, s11, 1995
                  sra          tp, s1, a5
                  sltu         a2, s6, s3
                  sllw         tp, a1, s11
                  rem          ra, s10, a3
                  sraiw        tp, s6, 28
                  mulw         sp, t5, t6
                  andi         sp, t6, 523
                  mul          s5, s11, t4
                  xor          a0, a4, t5
                  nop
                  divuw        ra, t6, a0
                  nop
                  srlw         a2, zero, a4
                  auipc        s11, 140320
                  divw         t1, t2, a2
                  remu         a3, t6, zero
                  slli         a2, a6, 2
                  sll          t4, s2, a7
                  srliw        s4, t0, 18
                  sra          s0, s11, a6
                  divw         s9, s10, s0
                  sltu         sp, s9, s11
                  srl          s11, gp, tp
                  xori         s10, s0, 125
                  srlw         a4, s5, s5
                  sraiw        a5, s10, 18
                  remw         gp, s5, a0
                  srli         s9, tp, 8
                  slliw        s7, sp, 12
                  or           a3, a0, t2
                  addw         tp, sp, a1
                  srlw         a5, a7, s3
                  li           s11, 0xffffffffffffffff #start riscv_int_numeric_corner_stream_17
                  li           s1, 0xfa41d068b007a461
                  li           a3, 0xffffffffffffffff
                  li           a4, 0xffffffffffffffff
                  li           s9, 0xbd48c93dfbf24899
                  li           t1, 0xffffffffffffffff
                  li           s4, 0x1b1a99e4418643
                  li           tp, 0xffffffffffffffff
                  li           s10, 0xf7294bb34f7c2ccc
                  li           s7, 0xffffffffffffffff
                  lui          s1, 381374
                  addw         s10, s1, s7
                  lui          s11, 978319
                  sub          a4, s1, s4
                  remu         a3, s4, tp
                  remu         a3, a4, a3
                  divu         s11, tp, s1
                  addiw        tp, s10, 200
                  auipc        a4, 455127
                  remuw        s4, s4, t1
                  remw         s4, s10, s10
                  divw         a3, a4, s1
                  nop
                  auipc        s4, 849924
                  auipc        s11, 234082
                  mulh         t1, a3, s4
                  addw         a4, t1, s1
                  mulw         tp, s4, t1
                  mulhsu       s10, s9, s11 #end riscv_int_numeric_corner_stream_17
                  subw         s0, s3, a7
                  addw         s7, s8, a2
                  sraw         sp, ra, t4
                  mulw         a7, s7, t4
                  rem          s6, s4, sp
                  divw         a0, s5, a5
                  divuw        s5, t3, s11
                  divu         sp, a2, s11
                  remw         s3, zero, s0
                  sraiw        gp, s5, 8
                  rem          s4, s11, s0
                  addi         a0, s5, 853
                  addw         t4, tp, t2
                  auipc        t3, 423165
                  addi         s11, s8, -338
                  mulhu        t6, s7, a6
                  ori          t0, tp, -604
                  srai         a3, ra, 33
                  remuw        t0, t0, a2
                  mulhsu       t0, s5, a0
                  mulhsu       s7, a3, a3
                  addw         tp, sp, s2
                  divw         tp, s9, s3
                  sub          s0, a4, s4
                  or           t4, s0, t2
                  addi         s0, sp, 758
                  sltiu        t1, s6, 1203
                  auipc        a3, 766825
                  nop
                  add          t6, t3, a3
                  or           s4, gp, s7
                  mulw         s2, s4, t1
                  slliw        s6, s8, 16
                  divw         s10, a5, s7
                  subw         s0, s1, t4
                  or           ra, a2, s9
                  xor          a3, s5, tp
                  divu         a5, t5, a7
                  add          sp, t6, gp
                  sraiw        s10, ra, 7
                  addw         sp, t2, a0
                  add          a4, sp, t6
                  srlw         gp, t6, gp
                  srl          t0, a4, t5
                  ori          sp, a1, -1165
                  srl          s2, t0, a1
                  addi         s8, s2, 2033
                  ori          a7, t3, 1610
                  slti         ra, t4, 1153
                  remw         t0, s8, a2
                  nop
                  remuw        a0, s3, t3
                  auipc        s10, 540844
                  slt          s3, a6, a5
                  sll          t0, t1, t2
                  sub          t3, s11, t1
                  addi         s4, s5, -1961
                  mulhu        sp, s10, t2
                  mul          s5, s1, s1
                  subw         zero, s11, gp
                  slti         s5, t6, -548
                  sub          a4, zero, a0
                  and          s9, s2, a3
                  sraw         a5, a4, s0
                  mulw         s7, s8, s0
                  remuw        gp, t3, t2
                  or           a0, s7, s6
                  srl          tp, zero, s8
                  sltu         s7, t5, a5
                  remw         s4, s0, s7
                  mul          gp, s0, s9
                  andi         tp, sp, 1903
                  slliw        t4, s6, 24
                  lui          s10, 534990
                  addw         s5, s11, t5
                  sllw         a0, s6, t0
                  nop
                  slt          s8, s4, a2
                  srli         t0, t4, 9
                  rem          s5, a7, a1
                  xor          s11, a3, a7
                  mulh         t6, t4, a6
                  mulhu        a7, zero, a0
                  add          zero, ra, s6
                  srl          s8, a2, gp
                  srlw         t3, s0, a7
                  addiw        tp, s8, 1306
                  sraiw        s2, t3, 11
                  slli         a4, a1, 39
                  remuw        t1, s2, t3
                  mulw         s8, a3, t3
                  remu         t3, s3, t4
                  divu         t6, a7, a4
                  slt          gp, t3, sp
                  mul          s3, s2, zero
                  mulhu        zero, a3, t0
                  and          t1, tp, a1
                  sllw         s6, s0, tp
                  sub          s7, s10, s6
                  addi         a5, s2, 1233
                  lui          ra, 276476
                  sraiw        a3, s9, 0
                  sra          s6, zero, t0
                  or           s7, a3, a5
                  mulhsu       sp, s8, a6
                  sltu         s10, s6, a5
                  and          s11, ra, a7
                  mulhu        s11, t0, zero
                  slli         s11, a3, 50
                  slliw        tp, s10, 7
                  srai         s4, s6, 57
                  divw         t6, ra, s9
                  xor          s10, s11, s7
                  divu         a0, s3, s8
                  remu         a0, t3, t3
                  remuw        gp, s3, s8
                  subw         s6, a5, sp
                  slti         s7, s3, 517
                  sraiw        s5, s1, 20
                  srlw         t4, s7, zero
                  sub          s5, sp, a6
                  slliw        s3, s3, 31
                  mulhsu       a2, s1, a5
                  addi         s9, s8, -985
                  srl          s2, t3, t3
                  and          a5, s4, a7
                  sllw         a6, a0, s11
                  mul          tp, t4, t5
                  div          a0, a1, s8
                  slti         s11, zero, 1025
                  remuw        sp, a0, sp
                  divuw        t0, a7, s8
                  or           s6, s1, ra
                  auipc        t1, 179163
                  auipc        s10, 259794
                  mul          sp, s5, a7
                  xori         tp, s9, 364
                  xor          gp, s2, s3
                  srlw         t6, a5, s2
                  srli         sp, s11, 60
                  addiw        t4, s10, 1129
                  addi         a2, s2, 1656
                  sub          a0, a6, s0
                  addiw        a0, s6, 963
                  slt          a3, ra, s2
                  subw         a6, zero, s0
                  remw         s0, s4, s0
                  addiw        ra, gp, -35
                  sraw         ra, a3, s8
                  sraiw        s9, t5, 30
                  slti         a3, a0, -1988
                  sub          ra, s0, s6
                  auipc        a0, 492290
                  sll          a2, s4, s4
                  lui          t1, 888158
                  xor          a5, s9, s8
                  mul          t0, a0, tp
                  mulh         a4, a5, a7
                  mulh         s11, t5, s10
                  slli         t3, sp, 44
                  sltu         s6, s2, s5
                  slt          a2, s7, s2
                  divuw        t1, zero, s3
                  subw         s2, s7, a7
                  slt          a7, a6, a6
                  andi         t1, gp, -1655
                  slti         a0, sp, -42
                  addw         t6, s4, s11
                  srlw         a0, sp, s11
                  xori         a4, zero, -1146
                  mulhu        s10, s1, s2
                  sltiu        t3, a6, -1974
                  xori         s11, s5, 1287
                  slliw        tp, s9, 15
                  remu         a4, a4, t6
                  sltu         s9, t1, t4
                  srliw        t4, s2, 19
                  mulhsu       t0, t0, s0
                  addi         t4, s2, -537
                  and          a5, s8, s8
                  sub          a0, t3, s3
                  or           s11, a6, t3
                  mul          a0, a0, gp
                  sraw         t3, s4, ra
                  sltiu        a4, t5, 369
                  remuw        tp, s10, a1
                  ori          a6, t0, 1823
                  mulhsu       s8, a4, s4
                  srlw         t3, a1, sp
                  div          t6, a6, s7
                  divu         zero, s11, s4
                  slti         a3, s4, -1323
                  sraw         a6, s6, s9
                  srl          a0, s7, s6
                  remuw        sp, a7, t5
                  slli         s3, s10, 55
                  add          s4, s0, sp
                  slt          a7, s4, s7
                  srl          t4, ra, t1
                  div          s11, t5, s3
                  sraiw        s7, s2, 18
                  slti         a6, a4, 1174
                  mul          zero, s11, a5
                  sraiw        s10, s10, 10
                  and          s0, s9, t0
                  auipc        s5, 171094
                  addi         tp, tp, 771
                  xori         a2, s7, 1540
                  srliw        s3, s1, 29
                  div          t1, t1, s2
                  slliw        s6, s6, 8
                  sraiw        s0, t5, 1
                  remuw        t0, s7, s10
                  sra          s1, t1, s7
                  addw         ra, s11, s5
                  srai         s10, s2, 16
                  mul          s5, a5, a5
                  sraiw        sp, s9, 21
                  sllw         s4, a4, a6
                  slliw        s9, s10, 6
                  slli         gp, gp, 5
                  ori          t1, a1, -419
                  sltiu        a2, a0, -276
                  xori         a3, a1, -419
                  div          s3, a7, a7
                  auipc        s7, 475891
                  sllw         t3, s10, ra
                  srliw        t6, s0, 0
                  srlw         t4, zero, s7
                  addiw        s0, t6, -732
                  mulw         s6, t3, a6
                  addiw        gp, zero, 1393
                  auipc        zero, 797920
                  mul          gp, s8, a0
                  mulh         a2, a1, s9
                  slli         a7, t0, 11
                  auipc        sp, 656920
                  mulhsu       a5, a6, t1
                  xor          sp, ra, s6
                  sra          t1, sp, a6
                  lui          zero, 932155
                  remu         a6, a0, a7
                  remuw        s9, s3, s0
                  sraiw        a7, t1, 6
                  sllw         a3, a2, s10
                  andi         a5, s0, 513
                  remu         t1, t1, s4
                  addw         s10, a0, s8
                  div          s0, tp, sp
                  sraw         s5, tp, s8
                  div          t4, a3, s4
                  xor          s5, s8, t6
                  xori         s1, t2, 914
                  sll          a7, t2, a4
                  slliw        zero, a3, 0
                  divu         t0, t5, zero
                  divuw        s3, s11, a0
                  addw         sp, t5, s1
                  and          a7, s11, t4
                  and          t6, ra, zero
                  remu         ra, a2, gp
                  xor          ra, s0, t3
                  slt          s8, s8, a3
                  slliw        a6, s3, 30
                  sltiu        s0, a0, -349
                  divuw        s7, a6, s1
                  srlw         s6, ra, a5
                  sub          s0, ra, s7
                  subw         t0, s9, s10
                  xori         ra, t5, -1230
                  add          t1, s10, a1
                  sll          t4, s10, s6
                  slt          sp, a1, s6
                  sltiu        ra, t6, 1987
                  sltu         gp, a7, s4
                  sraiw        s10, t2, 12
                  rem          s10, a2, tp
                  sll          s2, gp, sp
                  sltu         t4, t5, s5
                  and          t1, t0, a1
                  remuw        t6, gp, sp
                  divuw        t1, t3, s5
                  mulhsu       s6, t4, zero
                  sllw         s6, a6, a5
                  add          a3, s8, a7
                  xori         t6, t1, -919
                  addi         s10, s9, 462
                  remw         s3, a2, s5
                  subw         t3, s9, s2
                  div          s10, a6, s4
                  srai         t3, a4, 45
                  sra          s1, t2, t2
                  srai         s11, a0, 39
                  ori          t1, t4, 1339
                  srlw         s0, a1, s9
                  andi         s1, a3, -1250
                  div          a3, a0, s3
                  subw         t4, s4, s2
                  sltiu        s0, s6, 428
                  mulh         s1, a7, a5
                  subw         a5, s7, s0
                  mulh         a5, s3, s2
                  sll          s7, s3, t1
                  sll          s4, s3, s8
                  srai         t4, ra, 52
                  divuw        sp, t1, a6
                  sllw         s2, zero, s8
                  nop
                  mul          zero, s4, t6
                  slli         s5, s6, 1
                  xor          s7, s6, s5
                  mulhu        t6, s9, s9
                  addiw        s11, s4, 1783
                  mul          s0, a2, a0
                  add          s8, a7, s2
                  lui          sp, 253663
                  sub          t6, s3, sp
                  srl          s4, t4, s4
                  mulh         s3, a5, s0
                  sll          a0, s11, s8
                  sra          sp, a2, t2
                  mul          t3, a4, s10
                  remu         a5, a3, a2
                  addiw        a6, a2, 676
                  srl          s5, s4, a2
                  sltiu        a7, s3, -224
                  sllw         a7, a5, s1
                  sub          s4, t0, ra
                  sra          s0, s1, gp
                  sltiu        s5, s8, -606
                  mulh         s4, t2, a1
                  sra          s0, s2, t5
                  sll          s11, zero, zero
                  nop
                  mulw         gp, a5, s0
                  remw         s7, s5, tp
                  and          s7, gp, a0
                  mulhsu       s5, a6, gp
                  auipc        t6, 940311
                  sraiw        s0, t2, 5
                  and          s5, a1, s2
                  srl          s1, a3, a0
                  mul          s4, gp, zero
                  addiw        s4, gp, 1905
                  srliw        s1, t1, 23
                  slt          t4, s4, a1
                  remu         s3, s1, s4
                  sraiw        s8, t3, 27
                  divw         a0, t4, s3
                  addiw        ra, a7, 859
                  sub          s1, gp, s9
                  mulhsu       s7, s7, a4
                  srliw        s10, s7, 1
                  remu         s9, gp, t4
                  xor          s3, s3, s8
                  sll          zero, zero, tp
                  slli         s7, t0, 1
                  or           s1, t1, s10
                  srl          a0, s5, t1
                  addiw        tp, sp, -571
                  xor          s0, s3, s7
                  nop
                  addw         s5, s11, zero
                  remw         a6, gp, s3
                  slt          s6, s2, s10
                  sll          s7, s1, s8
                  mulh         a7, a1, t5
                  srliw        s8, sp, 22
                  divu         a0, s5, tp
                  xor          sp, t1, a1
                  and          t0, a2, s3
                  addi         t1, s1, -1469
                  xori         s6, sp, -1950
                  mulhu        sp, t5, s10
                  sub          s3, a0, s11
                  sub          t6, s7, t5
                  add          s10, gp, s6
                  divw         zero, a1, t0
                  remu         ra, a0, tp
                  srli         t3, s6, 58
                  divu         s8, s5, t3
                  xor          zero, t3, s10
                  rem          gp, a1, t6
                  addiw        a6, s3, 1030
                  sltiu        s1, t1, -834
                  sllw         t0, s9, sp
                  lui          a7, 133964
                  srl          s4, a5, s4
                  remw         a7, a4, a2
                  sraiw        s7, s4, 17
                  andi         t3, t1, 804
                  divu         s1, t5, s1
                  divw         s6, t2, t0
                  divu         a0, a5, a7
                  nop
                  srliw        a4, s9, 7
                  slli         s5, t3, 6
                  srli         sp, s4, 7
                  remuw        t4, t6, s6
                  mulh         a0, sp, s11
                  sll          t6, s5, s9
                  divuw        t3, sp, s4
                  xor          a3, zero, sp
                  remw         ra, t0, zero
                  sub          t6, a7, zero
                  xor          t4, t4, sp
                  remu         a7, t4, ra
                  or           s6, t3, t4
                  div          s5, t1, a7
                  slliw        a0, a1, 23
                  div          s1, t1, a4
                  slti         s6, a6, 1489
                  slti         s0, a6, 1843
                  sraiw        t1, a3, 12
                  divuw        tp, t5, a4
                  mulhu        s7, zero, s4
                  or           s0, zero, tp
                  sraiw        s10, a2, 19
                  sltu         s8, a0, a7
                  auipc        gp, 936514
                  srliw        s1, ra, 31
                  addi         t3, s10, -1645
                  sraw         s8, s5, s0
                  subw         t4, s1, a5
                  subw         s8, gp, a4
                  slti         s3, t2, -1728
                  andi         s6, t6, -1880
                  srliw        s3, s9, 23
                  sub          s0, s10, a3
                  slti         a7, t3, 1679
                  mulhsu       a7, a4, a3
                  remuw        a7, a1, s5
                  sra          sp, s1, a6
                  divw         t3, t5, s11
                  addi         s0, gp, -552
                  mulh         t4, s4, t3
                  divuw        s4, s2, t2
                  andi         s10, a3, -893
                  rem          s0, s0, t3
                  slt          a0, s8, ra
                  nop
                  nop
                  lui          s7, 843830
                  divuw        a4, s11, t0
                  srai         tp, s4, 62
                  sltu         t3, a7, ra
                  and          t0, s4, t3
                  mul          s8, s6, t0
                  divw         gp, s3, t0
                  remu         s9, sp, a5
                  divw         sp, s4, a2
                  sub          s0, a2, gp
                  sub          t1, t1, a2
                  mulhu        tp, s6, s9
                  addw         s10, s11, a3
                  rem          t3, s7, s3
                  auipc        s2, 244185
                  xor          a7, gp, s10
                  and          s0, s2, s2
                  sraw         tp, s1, s6
                  subw         s6, s5, t1
                  divu         a4, t4, t2
                  srli         a5, a4, 49
                  and          t0, t6, t4
                  srl          t4, s11, s11
                  andi         a0, t5, -1443
                  andi         t0, t3, -1894
                  mul          s8, s8, a3
                  mulhsu       s8, s3, zero
                  xori         s4, a3, 1607
                  mulhu        a6, s10, t3
                  lui          s9, 790521
                  divw         a0, s2, s5
                  add          s0, a2, s5
                  srliw        s3, tp, 19
                  ori          sp, a1, 1956
                  addw         tp, s2, a0
                  slli         t4, tp, 21
                  sllw         s1, a1, s6
                  remuw        a6, t2, t6
                  ori          s5, t2, -972
                  srl          tp, sp, s5
                  addi         ra, s4, -1878
                  addw         a2, s3, s8
                  sllw         t4, t0, a1
                  mulhsu       t1, gp, s6
                  divuw        s4, zero, a2
                  slt          s6, t0, a4
                  sub          zero, gp, sp
                  subw         s10, a0, t2
                  slti         s4, t5, -1957
                  sub          s1, ra, a5
                  sltiu        a3, a6, -1417
                  sraw         s3, s7, s3
                  slti         s5, s0, -1226
                  sltiu        zero, ra, -195
                  divu         gp, s1, s3
                  remuw        a4, s9, t5
                  slti         a5, s8, -1499
                  srlw         s2, a1, t5
                  addi         t6, a7, -1959
                  slti         s10, a2, 1783
                  mulh         s9, t4, a1
                  sltu         s3, t1, s11
                  ori          a0, s7, -562
                  srli         sp, t0, 13
                  ori          gp, t6, 1303
                  sraiw        tp, sp, 30
                  rem          s7, s1, ra
                  mulh         a6, a3, a2
                  lui          t3, 324638
                  lui          a6, 602196
                  and          t1, t1, s9
                  rem          s0, t2, s9
                  subw         a6, a1, a2
                  ori          t3, t4, 1532
                  andi         a6, s10, 943
                  addiw        s11, a6, -618
                  sllw         sp, a4, a6
                  sraiw        t3, a5, 13
                  sltu         t3, sp, t1
                  div          s10, s8, gp
                  addiw        ra, t1, -1515
                  divu         s6, sp, a5
                  rem          s6, a2, s11
                  sraiw        sp, sp, 9
                  div          s11, s2, t2
                  remw         a6, a7, t6
                  andi         t1, a7, 97
                  remuw        s2, a1, s7
                  sltiu        s6, s10, -1313
                  divuw        a3, s0, a3
                  addw         s9, t0, gp
                  rem          a2, a5, ra
                  add          tp, t0, a7
                  addiw        s1, s11, -26
                  sll          a3, zero, s8
                  divw         t6, a4, t1
                  slti         t4, zero, -949
                  sra          t6, t0, t0
                  srli         sp, gp, 48
                  sll          a5, s1, s9
                  addi         s6, a0, -585
                  sltu         s9, s7, t1
                  srliw        s2, s1, 29
                  mulhsu       t4, t2, s0
                  slliw        t4, t1, 19
                  slli         s10, s9, 2
                  slli         s3, s0, 56
                  xor          s9, ra, zero
                  mul          a4, a4, zero
                  srai         a6, a0, 61
                  ori          gp, s3, 478
                  sraiw        ra, s0, 17
                  srl          s11, a0, a6
                  sltiu        s3, s10, -1620
                  div          s10, s2, a5
                  nop
                  sraw         s6, t4, a2
                  sra          t1, t2, a4
                  divw         gp, s10, gp
                  or           a6, t5, s0
                  mulhsu       s8, a7, tp
                  sltiu        s9, a3, 1234
                  div          s0, gp, s10
                  add          s9, s8, a1
                  andi         t3, a5, 427
                  subw         t0, s0, t2
                  mulhsu       s2, s9, ra
                  mul          s5, t5, s0
                  and          s1, s0, a4
                  nop
                  slt          t6, t0, s9
                  divuw        sp, s8, t6
                  sltiu        s5, a4, 1459
                  srl          sp, s9, t4
                  div          t6, s7, s2
                  and          a0, t3, s8
                  lui          zero, 13122
                  divuw        a3, s2, gp
                  mulw         a4, t4, s11
                  remw         s4, a6, ra
                  remuw        s9, a4, s11
                  remu         sp, t5, a4
                  srai         s0, t0, 21
                  addw         a3, s0, s1
                  slliw        a5, a0, 1
                  remuw        s4, s6, s0
                  subw         s1, a0, s10
                  slli         s4, t4, 29
                  nop
                  ori          zero, s6, -1253
                  slti         ra, s2, -41
                  subw         s4, t0, s8
                  mul          a2, t5, s2
                  lui          s2, 264577
                  sraw         s4, a5, sp
                  sub          a5, a4, sp
                  mul          a4, t1, a5
                  sub          a3, s9, s7
                  mulh         a3, a7, s8
                  mulh         s11, s0, a3
                  remw         a3, ra, a5
                  divw         tp, s11, a0
                  sll          s6, s0, s3
                  nop
                  slliw        a7, t2, 15
                  divw         s1, t4, t2
                  divw         zero, a2, a0
                  remw         a4, a0, t5
                  sub          s7, a3, a1
                  remu         s7, a3, a4
                  sraiw        t6, t4, 9
                  addi         s11, s4, -1380
                  remu         a0, s0, s10
                  sltu         s6, t1, t1
                  subw         a7, s8, t3
                  slt          t1, t2, s7
                  sra          a3, t5, t4
                  addw         gp, t3, s7
                  divuw        s2, a7, s0
                  ori          s2, s3, 972
                  xor          a6, gp, a6
                  nop
                  subw         a3, gp, s10
                  srlw         s2, gp, s1
                  addw         a7, a4, s6
                  divw         gp, gp, s10
                  addw         s9, t6, t3
                  sraiw        a0, t0, 24
                  mulhu        a2, s0, s7
                  or           s0, t2, tp
                  addw         a4, s9, s5
                  sltu         s11, tp, a0
                  and          a5, sp, t2
                  sraiw        a2, a3, 19
                  auipc        tp, 533604
                  sraiw        tp, a7, 16
                  or           s8, a1, s2
                  sll          s8, a7, s7
                  addiw        s0, a3, -861
                  auipc        ra, 20933
                  divu         s7, s1, s3
                  sll          tp, s4, s6
                  sub          a6, sp, t0
                  addi         s10, t6, -1975
                  srliw        ra, s5, 16
                  divuw        sp, s4, tp
                  sub          a7, s0, sp
                  remu         zero, s8, s6
                  li           t1, 0x8000000000000000 #start riscv_int_numeric_corner_stream_12
                  li           s6, 0x0
                  li           s1, 0x8000000000000000
                  li           gp, 0x7044247bbbe20c6d
                  li           a0, 0xffffffffffffffff
                  li           t0, 0xffffffffffffffff
                  li           s10, 0x8000000000000000
                  li           s2, 0xffffffffffffffff
                  li           a7, 0x8000000000000000
                  li           sp, 0x8000000000000000
                  mulhu        s6, t1, s10
                  divw         s1, s10, gp
                  add          s10, sp, sp
                  auipc        t1, 647859
                  divu         s6, s1, a0
                  subw         a0, t1, s6
                  addiw        sp, s2, -1297
                  divw         t0, a0, a0
                  remu         a7, s2, a0
                  mulhu        gp, a7, s1
                  rem          a0, gp, s6
                  remuw        a7, t0, sp
                  divw         a7, s10, a7
                  rem          s1, a0, t0
                  addiw        s1, t1, 2043
                  addiw        s6, s2, -737
                  add          t0, s6, s1
                  mulw         sp, a0, sp
                  addiw        s2, s1, 1142
                  subw         t0, t1, gp
                  mulhsu       s6, a0, t0 #end riscv_int_numeric_corner_stream_12
                  mul          s9, tp, s4
                  sra          s8, s8, zero
                  remw         s4, t0, t6
                  srai         a6, s7, 2
                  srli         t1, a1, 6
                  subw         s9, s5, s6
                  mulh         zero, s2, t4
                  andi         a5, t4, 667
                  srai         a4, tp, 37
                  div          a6, a4, s3
                  sllw         t3, t4, s11
                  sll          a5, t4, a6
                  addw         a4, sp, gp
                  andi         t6, a2, -745
                  sub          a0, s8, sp
                  xori         tp, s7, -1146
                  addi         t3, a3, -1448
                  and          s10, s5, a1
                  divu         s10, s9, a1
                  nop
                  slti         s11, t5, -2047
                  lui          s5, 981081
                  mulhsu       zero, s10, s11
                  andi         s10, s11, -539
                  srl          zero, zero, s10
                  mulhu        s5, a0, t6
                  andi         t1, s0, 979
                  div          t3, a1, s1
                  addi         s0, s11, 453
                  sraw         s0, a1, t0
                  xori         sp, a2, -1423
                  andi         t3, a1, -1575
                  nop
                  srl          s10, t5, a4
                  divu         s5, t4, zero
                  sraiw        sp, a7, 23
                  srliw        s4, t4, 17
                  or           s9, s3, s2
                  remu         a7, t0, t3
                  srli         gp, zero, 47
                  sltiu        s6, a0, 199
                  divw         t6, s0, zero
                  divu         s9, t5, t0
                  and          s3, t1, ra
                  remw         s0, s2, s6
                  mulw         t3, t0, t0
                  sllw         a6, s4, s0
                  srli         s5, t4, 10
                  sraiw        a7, s9, 2
                  sllw         a6, a1, a5
                  slti         a6, s10, -1392
                  slt          s9, t1, t2
                  slli         s9, s3, 6
                  slli         tp, s11, 41
                  or           ra, a7, s11
                  srl          s3, s9, gp
                  srai         a7, s4, 1
                  sltiu        a4, s3, -1927
                  div          s4, a0, gp
                  div          a3, s4, t4
                  xor          s8, t4, t5
                  srli         zero, sp, 32
                  sltiu        s3, a1, -1848
                  sllw         t6, t2, ra
                  xori         s3, zero, -1520
                  mulh         s10, t5, tp
                  rem          a3, s3, t6
                  sub          s10, s3, a5
                  mulw         a7, t3, t0
                  xor          s10, t4, s6
                  sltu         a6, s6, a7
                  or           s2, s10, s5
                  mulhsu       ra, a2, s11
                  remw         sp, s5, s10
                  srli         s1, ra, 7
                  addw         s1, s9, t0
                  srli         tp, t5, 6
                  auipc        t6, 624592
                  lui          zero, 540315
                  srlw         t4, sp, s10
                  srai         zero, t1, 9
                  srl          a4, s9, s7
                  lui          sp, 662447
                  and          gp, zero, t6
                  srlw         t3, s8, s9
                  addiw        s10, t5, -103
                  remu         sp, s9, t1
                  slliw        a5, a2, 21
                  divuw        s8, a1, sp
                  remuw        a6, t3, s2
                  sll          s6, a6, a0
                  div          s11, t5, s7
                  addi         s10, t1, -1313
                  sll          s3, a0, t1
                  slliw        s1, zero, 21
                  div          s8, a7, s4
                  sll          s5, s4, a1
                  add          t3, t2, t1
                  slliw        s9, a6, 7
                  nop
                  sltiu        t3, a0, 474
                  sll          tp, t2, s6
                  sltu         t4, t4, t0
                  subw         s6, s2, s5
                  addw         a6, a4, a0
                  sltiu        a7, s4, 926
                  slt          s9, a2, t3
                  li           tp, 0x2f625bf98dd108cb #start riscv_int_numeric_corner_stream_4
                  li           a2, 0x8000000000000000
                  li           a6, 0x0
                  li           t4, 0x0
                  li           a3, 0x0
                  li           a0, 0x0
                  li           sp, 0x8000000000000000
                  li           s8, 0x8000000000000000
                  li           t3, 0x0
                  li           t6, 0xffffffffffffffff
                  remu         tp, tp, tp
                  addi         t3, a6, -1917
                  remu         t4, sp, a3
                  mulhsu       s8, a6, a0
                  sub          t4, sp, s8
                  mul          t4, t3, a2
                  divu         tp, tp, a3
                  addw         a2, a2, t6
                  lui          a2, 590228
                  add          a2, t3, t6
                  remw         a0, t4, a3
                  nop
                  mulh         a2, sp, t3
                  lui          tp, 986162
                  addw         tp, s8, t4
                  remu         t4, a0, a0
                  divu         s8, a2, tp
                  remuw        a2, a0, a2
                  remw         t4, a6, a3
                  mul          sp, a6, a3 #end riscv_int_numeric_corner_stream_4
                  or           s3, t2, ra
                  slli         a4, s8, 25
                  rem          a6, s0, s10
                  slli         a3, ra, 46
                  sltu         t3, s9, a1
                  divu         s4, s4, s4
                  addi         s1, gp, -983
                  slti         s8, s0, -395
                  sltu         a7, s4, a5
                  sltu         s4, a3, a1
                  ori          tp, t5, 643
                  srlw         sp, s3, t4
                  nop
                  slti         s2, s0, 290
                  mulw         gp, t1, a1
                  andi         ra, t2, 1090
                  lui          t6, 188955
                  srai         t4, t1, 9
                  srlw         s11, a2, s10
                  xor          s2, ra, tp
                  sraiw        gp, t5, 12
                  addi         a4, t1, 500
                  sltiu        tp, gp, 1540
                  mulh         s1, t5, a7
                  and          s2, a1, t2
                  srai         s4, s8, 29
                  remu         s3, zero, s2
                  slli         a4, gp, 26
                  remuw        s2, a7, s2
                  mul          a7, t2, s11
                  lui          a7, 551019
                  nop
                  srl          s4, zero, s5
                  xor          s10, t0, a0
                  addiw        s6, a7, -1735
                  addw         gp, a4, t6
                  rem          a5, s2, s1
                  srliw        s1, gp, 28
                  andi         tp, a7, 1033
                  lui          zero, 839014
                  addw         t6, s1, tp
                  slt          sp, s1, gp
                  srlw         a4, s3, s9
                  remw         s2, s10, s11
                  slti         s1, zero, 2031
                  srli         s3, t3, 15
                  divu         t3, a0, s1
                  remw         s11, t2, a3
                  srli         t0, a5, 25
                  div          s2, s6, s6
                  slli         s8, t3, 63
                  addi         s1, t4, 1047
                  andi         zero, s7, -1882
                  remw         s11, t3, a0
                  lui          t0, 277172
                  sltiu        a3, s5, -1731
                  sllw         s8, t4, sp
                  subw         s5, gp, a0
                  srliw        t6, s2, 22
                  mulh         s4, gp, a0
                  sub          s1, s6, a2
                  remuw        a2, s3, gp
                  divu         gp, s0, a3
                  divuw        s6, t3, s4
                  remu         a0, s0, t4
                  remw         s5, s5, t5
                  sll          s3, s7, t4
                  sltu         s5, a0, a6
                  divw         t1, t1, s9
                  xor          a3, a3, a4
                  addw         sp, ra, a3
                  nop
                  sraw         t4, s7, a5
                  subw         a6, s3, t2
                  and          a7, gp, gp
                  remw         a7, s6, s9
                  divw         s5, a7, s2
                  sub          s7, a0, a0
                  sltu         s3, s8, t6
                  srl          t3, t1, a5
                  slti         gp, s6, -1568
                  sllw         t4, s5, sp
                  lui          a4, 332376
                  addw         s3, s7, t1
                  sltiu        s6, s0, 880
                  remuw        a4, a7, s4
                  addiw        ra, s11, 1088
                  srli         a2, s10, 47
                  srl          a5, s4, s6
                  remu         s9, s10, sp
                  srlw         tp, a6, ra
                  ori          sp, s7, -2039
                  sltu         s10, s9, s7
                  sltiu        s11, s0, -394
                  slti         a2, t2, -827
                  sllw         ra, t2, s1
                  mulw         s6, ra, a0
                  nop
                  srli         s7, a7, 23
                  rem          s10, t4, s6
                  srai         s8, s3, 32
                  sltiu        a0, a3, -1313
                  mulhu        t6, s0, a3
                  nop
                  srlw         a0, a3, tp
                  remu         a2, gp, t4
                  div          s10, s11, t0
                  xori         a0, a5, -1107
                  sltu         s0, t6, tp
                  sraw         a7, gp, t3
                  mulh         t3, a1, s7
                  srlw         t1, tp, s8
                  rem          t1, s1, t1
                  subw         s1, a2, a4
                  sltu         a0, t3, tp
                  add          a3, zero, s1
                  slti         s1, a6, -1687
                  sub          tp, t4, a1
                  and          ra, s3, a6
                  addi         s6, gp, 1346
                  sltiu        a0, s4, 1914
                  slti         a4, sp, 440
                  sub          s4, t0, t6
                  remw         s11, t4, a6
                  divuw        t6, a7, t6
                  xori         a3, t4, 1658
                  sra          s11, a6, sp
                  srliw        t6, t3, 23
                  auipc        tp, 417897
                  sll          sp, s4, gp
                  srli         ra, s11, 21
                  mulw         tp, a7, zero
                  ori          s9, a0, -1892
                  divw         s0, a0, t4
                  subw         tp, s8, a3
                  div          s0, gp, t1
                  remw         a7, s10, a0
                  remu         s2, tp, s5
                  div          s0, t2, t2
                  srai         a7, a3, 24
                  slti         a2, t4, 1739
                  or           zero, ra, s4
                  addw         s11, a1, s10
                  srlw         t3, t0, s2
                  slliw        s0, ra, 0
                  slt          s8, t6, ra
                  add          s8, a2, a5
                  sra          ra, a6, s10
                  mulh         s8, s1, s8
                  andi         s9, s8, -681
                  srai         t0, a7, 59
                  mulhu        s8, a4, s4
                  div          s2, t6, a6
                  sra          s2, s6, t2
                  andi         a7, tp, 1852
                  slti         s1, a6, -955
                  srai         a3, t6, 2
                  srli         a3, t0, 46
                  divw         t6, a4, t4
                  remuw        s7, t5, s9
                  sll          s1, s1, s2
                  slti         t3, s11, 988
                  sltu         a4, a1, t3
                  add          ra, t1, s1
                  ori          t4, t4, 1342
                  sllw         a2, gp, s9
                  divw         t4, a6, s3
                  subw         s0, t4, s6
                  lui          s6, 262775
                  srl          zero, a1, a1
                  addw         s10, ra, a0
                  srl          s5, t2, sp
                  remu         s9, t0, s9
                  remuw        s11, t3, t1
                  xori         s1, s4, -1794
                  rem          tp, t1, s5
                  lui          s10, 223088
                  divw         s11, a7, s5
                  mul          a6, t5, t0
                  slti         a2, s3, 136
                  remu         t1, a6, s2
                  mulhsu       t3, s11, s1
                  andi         t4, a5, -1075
                  srl          a6, t3, zero
                  slti         a5, a4, -1736
                  mulw         s10, s10, s3
                  srai         s5, a4, 3
                  divuw        s8, t1, sp
                  subw         s0, a7, tp
                  addi         a0, s10, -907
                  mulw         t6, a4, s11
                  slli         s9, s9, 25
                  sraw         s6, tp, s9
                  srl          s7, t1, t2
                  sltu         a6, s8, a6
                  addiw        zero, s7, -1299
                  addiw        a5, s4, -780
                  divu         s7, s0, a4
                  slliw        s6, t1, 14
                  sraiw        s2, t5, 3
                  remu         s11, t2, t5
                  srlw         s7, t6, gp
                  add          s2, a4, zero
                  sraw         sp, t6, t6
                  rem          s10, a6, t2
                  remuw        gp, s4, s9
                  auipc        t4, 756540
                  remu         t4, s11, t3
                  remu         s3, a6, ra
                  add          s10, zero, s0
                  addi         s8, gp, -1868
                  mulh         s5, ra, a6
                  sltu         t4, a5, s5
                  remu         s7, t4, s7
                  sll          sp, t2, t6
                  addw         a7, ra, a0
                  add          a3, t2, t4
                  xor          s0, gp, s7
                  divuw        sp, a3, t0
                  slti         a5, zero, 433
                  auipc        s5, 664435
                  mulhu        s3, s4, zero
                  addi         t6, gp, 1794
                  xor          a2, a4, t2
                  subw         s5, s3, t3
                  slt          a4, t2, a1
                  rem          s7, a1, s11
                  sltu         t3, tp, s1
                  xori         a6, t0, -548
                  sltiu        s2, t6, -1690
                  srai         t6, s2, 23
                  addiw        a3, s1, 555
                  mulhsu       sp, s1, gp
                  sltiu        s4, s4, 759
                  slti         s6, a7, 1257
                  sllw         gp, s9, t0
                  or           s5, s8, t0
                  auipc        s0, 618013
                  srliw        s0, s6, 8
                  rem          a3, t0, a6
                  slliw        s5, s2, 29
                  remuw        a4, a7, zero
                  and          a2, s4, zero
                  addw         zero, zero, s4
                  remuw        t0, t6, t5
                  rem          s11, s2, t4
                  mulh         a3, s1, s4
                  srlw         a0, s8, s8
                  srliw        s6, s9, 31
                  rem          s6, a7, gp
                  divw         a6, t2, s1
                  mulhsu       a2, s5, s3
                  ori          s5, s1, -1336
                  nop
                  remu         a7, s3, s3
                  rem          t1, zero, s3
                  divuw        zero, s9, a7
                  ori          s7, a5, -1066
                  mulw         s11, a1, s0
                  auipc        a0, 72650
                  slliw        tp, s4, 21
                  andi         s2, s0, -1872
                  nop
                  slti         a2, s10, -1121
                  divu         t4, a3, sp
                  addw         s11, s7, t1
                  sra          a2, t4, t1
                  addw         s5, s7, a0
                  mulh         s7, gp, t6
                  addiw        s9, a4, 896
                  sra          a5, a7, t3
                  slt          s4, s3, t2
                  auipc        zero, 56341
                  and          t1, s7, t1
                  srai         ra, t5, 54
                  sraw         t1, t1, t2
                  or           s7, a7, t2
                  sltiu        a0, a0, 463
                  srl          a7, gp, ra
                  divu         ra, s1, a0
                  xori         ra, s7, -497
                  sraiw        s3, s5, 17
                  and          a7, s3, gp
                  add          t3, s10, t1
                  remu         s10, sp, s11
                  rem          sp, a2, s10
                  xor          a0, a2, gp
                  divuw        s5, t2, s10
                  or           ra, a1, t3
                  divuw        a0, a3, s7
                  xori         s5, s3, -1107
                  divw         a4, s11, a4
                  sub          sp, a2, tp
                  mulh         s6, s9, a0
                  mulhu        s2, t6, a2
                  divw         t4, a0, t4
                  divw         s2, s3, t2
                  add          a4, t0, s4
                  xori         s5, t4, 1218
                  xori         s8, t6, 1513
                  srai         s10, zero, 55
                  sll          zero, a5, zero
                  srliw        s8, a2, 16
                  divuw        gp, a5, sp
                  mulhsu       a2, s1, t1
                  srai         a3, a4, 22
                  slti         s5, s10, 1531
                  nop
                  auipc        t0, 160299
                  andi         a5, s5, 340
                  srai         s8, s8, 51
                  sraw         s7, t3, gp
                  sraiw        a2, t0, 2
                  mulh         s10, zero, s11
                  slti         a0, t1, -200
                  remw         s10, s7, a6
                  srai         tp, gp, 36
                  sllw         t1, s1, a7
                  remu         s1, t3, s4
                  divu         s3, a0, t4
                  sra          s9, t4, s1
                  srli         a2, s11, 5
                  addw         t0, s2, s10
                  srlw         t1, s8, s7
                  sltu         t1, s8, a3
                  sra          s4, s5, s3
                  and          s10, t0, s3
                  auipc        t0, 620220
                  nop
                  sllw         s11, a5, s3
                  nop
                  ori          ra, t5, -877
                  divw         zero, t2, a7
                  sll          t0, sp, s4
                  remuw        s5, s8, t4
                  addi         s3, a1, -1764
                  divu         a3, s8, s9
                  divuw        s3, t3, s1
                  subw         a4, a7, s4
                  and          s0, s9, s2
                  slt          a7, s6, s9
                  mulhu        a0, s7, sp
                  sllw         a3, t1, s5
                  sltiu        sp, t0, -1721
                  mul          a2, a6, a5
                  srlw         s3, t0, s6
                  subw         t0, s4, s7
                  mulhu        s8, s10, sp
                  addw         s10, a0, s9
                  rem          sp, s10, s7
                  slti         tp, s8, -899
                  remu         t1, a5, zero
                  addw         s11, a5, a3
                  subw         a0, t2, t4
                  sll          a6, s11, sp
                  add          a3, s1, s6
                  slt          a4, s9, s8
                  srliw        a4, a2, 29
                  xor          t1, a5, s0
                  rem          gp, a2, t5
                  addiw        sp, s7, 506
                  mulhsu       s11, t0, gp
                  sll          t3, zero, tp
                  mul          a7, gp, a7
                  sll          t6, sp, gp
                  or           s9, s6, a6
                  srlw         a3, a1, s8
                  ori          s5, s5, -948
                  sub          s10, t0, s8
                  srlw         a3, t5, zero
                  divuw        a6, a4, t4
                  sraiw        a4, ra, 5
                  or           s11, t0, gp
                  remw         a4, a0, s4
                  addw         a5, s0, tp
                  xori         t1, s9, -977
                  add          a6, a4, s8
                  srli         zero, sp, 9
                  sraiw        s5, s7, 23
                  xori         a3, s5, 1490
                  divw         a0, s1, a0
                  srliw        a6, t4, 1
                  ori          s11, a2, 213
                  lui          a7, 439244
                  slti         a4, s10, -1801
                  slliw        ra, zero, 1
                  addw         t4, gp, a2
                  srlw         s0, a0, s6
                  slt          sp, s3, s1
                  sltiu        a4, tp, 2014
                  srai         t0, ra, 37
                  nop
                  and          s2, s5, s4
                  sllw         s4, zero, a0
                  slli         s10, a1, 49
                  mul          a7, s10, gp
                  sll          s1, t5, s9
                  slli         t4, s6, 53
                  srlw         a6, t3, gp
                  addw         zero, s9, a1
                  sub          t3, s10, t3
                  lui          t0, 213364
                  srl          t4, s10, s2
                  srlw         s1, a7, s1
                  addi         ra, zero, 2016
                  remuw        s11, a1, s4
                  div          a2, t1, s8
                  add          s2, s10, s10
                  sra          tp, ra, sp
                  srai         a0, a5, 59
                  mulh         s2, sp, zero
                  xori         s5, t1, -1971
                  slli         sp, a2, 32
                  srliw        gp, a0, 0
                  addiw        s10, t1, -125
                  nop
                  srli         a7, t1, 28
                  remw         ra, a5, s5
                  and          s5, s6, zero
                  addi         s9, s10, -135
                  sra          sp, a7, s9
                  or           ra, s4, t1
                  auipc        s1, 813773
                  sll          s2, a7, gp
                  mulhu        t6, a0, t3
                  addi         a2, t0, -1242
                  or           t1, sp, a2
                  addiw        a4, s6, -29
                  srl          ra, s2, s8
                  div          t1, s1, a0
                  remu         s11, s3, s4
                  mul          t0, s2, tp
                  sraiw        s2, t0, 14
                  add          a0, a0, s5
                  divu         s2, ra, s7
                  andi         t3, a5, -1998
                  addiw        s7, a0, -970
                  mulhu        s8, s2, ra
                  srli         s0, sp, 61
                  andi         s0, s4, 1433
                  remu         s1, s3, ra
                  addiw        s7, s8, -882
                  sub          s11, a0, s3
                  slli         t4, t1, 13
                  sraw         s4, tp, a3
                  srl          s7, s4, a0
                  remw         s11, a5, ra
                  auipc        t1, 765898
                  addw         s7, sp, a2
                  srliw        a3, a0, 24
                  mulhsu       a5, t1, t1
                  addiw        a2, a2, 12
                  sllw         a4, a6, a1
                  ori          s2, a5, -1385
                  sub          a7, s10, t5
                  mulhu        t6, a0, s0
                  mulhu        a4, a6, a1
                  slti         s6, s1, -322
                  remuw        s4, a5, t6
                  xori         s6, t0, 518
                  srlw         a0, s5, gp
                  addiw        sp, a2, -439
                  remuw        s7, t2, s10
                  addw         tp, a2, s5
                  remuw        a6, s1, s2
                  sub          zero, a7, a2
                  nop
                  sraw         t4, t3, s5
                  addiw        s0, a5, 534
                  and          s7, tp, a5
                  mulhsu       gp, s9, a6
                  addi         s10, s4, -527
                  addi         s11, s9, -1339
                  remu         gp, zero, t1
                  mulw         s9, s7, a3
                  sllw         t3, a6, s0
                  sra          s4, s11, s0
                  div          a2, a5, ra
                  divw         t1, t3, s0
                  xor          t3, a5, t4
                  mulhu        a4, t6, a5
                  mulhsu       t3, s0, a1
                  sraiw        ra, sp, 11
                  xori         s6, s6, -1035
                  remuw        sp, zero, a0
                  srliw        s2, t6, 11
                  srliw        t0, s1, 2
                  div          s0, s4, zero
                  divu         s5, t5, s2
                  sraiw        a7, a0, 0
                  lui          t0, 709588
                  xori         ra, ra, -675
                  mulw         t1, a4, t5
                  mulh         gp, t4, t1
                  srli         s5, t3, 23
                  srl          s4, gp, zero
                  slli         zero, gp, 14
                  mulh         a5, t4, s6
                  remw         s5, s9, a1
                  mulhu        t4, t4, t2
                  sllw         s2, a1, sp
                  andi         s9, a7, -193
                  or           t4, s7, a3
                  sraw         a7, a4, a0
                  sraw         s5, t6, a1
                  slliw        t6, a0, 25
                  sra          a4, a0, t2
                  nop
                  or           s8, s8, a1
                  mulh         s5, a6, t4
                  subw         s4, s2, s5
                  mulh         t3, a2, a0
                  slti         zero, t6, -717
                  divuw        sp, gp, t4
                  lui          ra, 146695
                  addiw        t0, a6, -607
                  andi         s10, s11, 1108
                  sra          s3, t5, sp
                  sraiw        s9, a3, 12
                  addi         s2, a5, -998
                  sllw         a4, t2, t1
                  subw         s5, zero, ra
                  srai         t1, a4, 56
                  addiw        sp, a4, 428
                  remuw        s6, a2, s11
                  mulh         t6, a1, t0
                  mulw         tp, a3, sp
                  sub          s0, a0, a4
                  remuw        s1, a7, ra
                  subw         zero, ra, s9
                  slti         t6, a3, -84
                  sraiw        ra, s0, 20
                  add          a4, a3, t4
                  srai         zero, s6, 17
                  remuw        s2, s10, s0
                  divuw        a4, t0, t3
                  sub          a5, s1, gp
                  auipc        a6, 989098
                  and          a2, a0, t1
                  xori         ra, s3, -1235
                  srai         s6, t2, 39
                  slli         a3, sp, 26
                  nop
                  srl          ra, s10, a7
                  mul          s6, ra, s3
                  addiw        a4, s0, 516
                  addw         s5, t0, zero
                  sraiw        s0, s8, 21
                  sllw         a2, s1, t6
                  xori         a3, a0, 1410
                  remuw        s6, gp, s4
                  sraiw        s5, s3, 13
                  sltu         ra, s8, a0
                  ori          a6, sp, -1697
                  mulh         a4, t0, s1
                  andi         s8, t6, -1553
                  sltiu        s11, t3, -218
                  xor          s9, s1, t5
                  add          t0, a5, s8
                  mul          s6, s0, a2
                  slli         a5, a4, 45
                  subw         s0, a2, t6
                  and          a3, t2, s11
                  slliw        s11, t3, 22
                  divw         a6, s2, s6
                  remw         s11, s0, s11
                  mulhsu       gp, s8, a7
                  divuw        t3, s10, t4
                  srli         t4, zero, 38
                  add          t0, s7, t6
                  addi         a4, a0, -708
                  addiw        t0, t0, -170
                  addi         t1, t1, -530
                  addiw        s5, t2, 1505
                  srlw         s11, gp, s11
                  slt          a5, a4, s4
                  srai         s6, a7, 35
                  divw         a0, a3, a0
                  add          a7, tp, s3
                  rem          t3, t4, tp
                  remw         s4, a7, a5
                  addw         s2, s8, s6
                  remuw        s2, t6, s7
                  div          t0, s8, s9
                  andi         zero, t2, 752
                  slliw        a2, t6, 19
                  lui          a2, 292451
                  lui          s11, 802158
                  slli         a3, s11, 5
                  sll          a7, s5, s11
                  divw         zero, s11, a3
                  divw         s10, s6, s5
                  srli         a6, s9, 62
                  sra          a0, s10, a1
                  subw         s11, ra, s6
                  xori         s4, s1, 264
                  remw         a5, s4, s1
                  mulhu        s3, a5, tp
                  andi         tp, a0, 865
                  sra          s1, s5, tp
                  and          tp, s1, t0
                  mulhu        s0, t1, s7
                  auipc        a0, 350897
                  or           zero, s3, t2
                  slt          a3, s10, s10
                  srlw         s9, s9, zero
                  lui          t4, 915184
                  addi         s4, s3, 663
                  srl          t4, t1, s3
                  sraiw        tp, t4, 6
                  srlw         t3, a3, t3
                  slliw        a3, s10, 5
                  srli         t4, t1, 33
                  sraiw        s5, s11, 1
                  sub          a0, a4, s8
                  addw         s8, gp, a6
                  slli         zero, a1, 31
                  divuw        s4, t1, s9
                  sltu         a5, s8, s11
                  nop
                  sllw         s11, gp, t6
                  remu         t6, s8, s0
                  mulh         t6, s9, t1
                  remw         gp, zero, a3
                  subw         s7, t1, s8
                  srlw         s0, t2, a0
                  sll          a4, t0, t2
                  auipc        s3, 174677
                  slli         zero, s10, 23
                  remu         t6, s6, gp
                  sraiw        s10, s6, 11
                  xor          a7, a7, s5
                  andi         s2, a0, 1612
                  rem          s3, gp, t3
                  addw         s1, s8, a7
                  add          s9, s6, s6
                  divu         t1, a4, s8
                  srliw        a2, s5, 28
                  mulw         t3, s6, a6
                  add          s6, a1, a5
                  srlw         t6, tp, t3
                  mulh         t1, a5, s5
                  divw         s3, s7, a3
                  sraiw        s3, s7, 3
                  srl          sp, s10, s6
                  srl          s6, s11, t5
                  srli         s11, a1, 58
                  remw         s2, a0, s6
                  andi         s7, a3, 223
                  slli         a0, t3, 34
                  remw         s2, a6, a6
                  srai         t0, s4, 41
                  rem          a7, s9, s2
                  rem          t6, s9, s6
                  srli         s11, a4, 44
                  slt          s2, s2, s7
                  addiw        a5, t1, -187
                  xori         a5, a3, 1156
                  srliw        tp, sp, 28
                  mulhu        s10, s4, s4
                  sltiu        s6, s8, -1284
                  slt          s2, s0, t2
                  or           t3, s4, a5
                  slli         s11, s11, 35
                  srai         t4, t3, 0
                  addi         s8, a3, 559
                  addi         a0, a5, -559
                  andi         ra, tp, 805
                  auipc        a7, 657958
                  lui          s5, 567879
                  remuw        s11, a3, a3
                  lui          gp, 464451
                  mul          ra, s9, s5
                  sra          s0, a6, a0
                  srlw         a6, t6, s0
                  ori          s7, s1, 1428
                  remuw        zero, s1, tp
                  srl          t1, t1, t2
                  subw         t3, s8, ra
                  sll          a3, zero, t4
                  sraiw        s2, a5, 13
                  remu         zero, a0, s7
                  sra          tp, t2, s9
                  srlw         gp, sp, a1
                  srliw        zero, a0, 16
                  srl          s8, s1, a4
                  remw         s1, s8, a6
                  lui          s11, 416040
                  and          s3, t5, t2
                  div          t0, t2, t6
                  subw         s6, a7, t5
                  slti         s5, a5, -1317
                  sraiw        s10, a6, 6
                  xori         t6, s6, 683
                  div          t4, t3, t1
                  rem          s11, t0, a7
                  mulh         s0, tp, s9
                  mulhsu       s5, s9, ra
                  addw         t1, t1, tp
                  sraw         a4, a3, t6
                  mul          t3, a1, s4
                  divw         s0, s11, s11
                  slliw        s6, s11, 31
                  slliw        a3, gp, 22
                  ori          t6, a3, -295
                  divu         t3, tp, s11
                  sub          s0, s9, s0
                  addiw        a4, s3, 1189
                  mul          tp, a7, a1
                  addi         a3, a3, 1396
                  divu         s0, s4, a7
                  andi         t3, a2, -1658
                  and          gp, a1, ra
                  addw         a6, s4, s9
                  slti         s9, a4, 1598
                  mulh         zero, a1, gp
                  auipc        t1, 72134
                  sraiw        t3, s0, 4
                  srai         s8, a2, 44
                  slli         s6, t1, 25
                  andi         tp, a7, -1713
                  remu         a2, a0, s0
                  addw         t1, s8, ra
                  srli         a3, s5, 41
                  sraw         t0, t1, s6
                  sraiw        t1, s11, 15
                  or           a0, s0, t4
                  rem          s2, s2, s6
                  sltiu        t6, s1, 1753
                  auipc        tp, 806299
                  divw         s9, a5, t5
                  lui          t6, 801311
                  slti         tp, s8, 1634
                  srlw         t4, s4, t2
                  mulw         t3, s5, t6
                  slti         s5, a7, 1165
                  andi         gp, sp, -1178
                  mulw         t6, s5, a0
                  sraw         s5, a5, s8
                  divuw        s9, t1, tp
                  sra          s3, s1, sp
                  xor          zero, a7, t1
                  srlw         a7, s3, gp
                  srliw        s7, s7, 23
                  sltiu        a5, t1, 318
                  addiw        a0, a7, 1021
                  mulhsu       t6, sp, a6
                  sltiu        ra, s9, -698
                  slti         zero, a1, 1315
                  remw         s10, s1, a1
                  and          s7, t3, t4
                  sra          a6, a7, s2
                  addi         a4, s5, -2037
                  and          t3, sp, s4
                  mul          s0, zero, a0
                  sra          a5, s3, s10
                  nop
                  sllw         a2, zero, t5
                  xori         a3, t1, 578
                  srai         t3, s4, 26
                  remuw        s10, s1, s7
                  mulhu        gp, s11, a4
                  mulhsu       t0, a3, a2
                  mulh         s7, t2, t5
                  subw         a6, s3, s10
                  xor          s2, s9, s3
                  srlw         sp, t5, zero
                  rem          s1, a5, s0
                  slli         s7, a2, 56
                  mulh         a2, s0, a6
                  remu         a7, t0, t0
                  subw         s0, a4, t1
                  mulw         tp, gp, a7
                  divu         s2, a4, s7
                  sllw         a2, sp, s3
                  mul          t4, zero, t1
                  nop
                  add          a4, a7, t3
                  mulh         a7, s2, s1
                  sraiw        s8, s10, 21
                  add          s6, sp, s1
                  slliw        gp, t1, 21
                  divw         tp, a3, a4
                  slliw        a2, s9, 4
                  addiw        s6, a6, -1503
                  sraiw        a5, t0, 12
                  srl          a3, s4, s5
                  div          s2, s6, a3
                  addi         s7, a4, 1397
                  andi         a7, s10, 1675
                  divuw        s2, t6, t4
                  slli         t0, t4, 16
                  xor          s10, a1, a5
                  remu         a0, s0, s7
                  xori         s3, s2, -1320
                  srli         a6, t1, 23
                  srlw         t1, s6, t5
                  subw         s6, t4, t4
                  mulhu        a7, t0, s8
                  sltiu        s1, tp, 1300
                  slliw        t0, a6, 14
                  andi         tp, t6, -1049
                  sll          a4, t6, t2
                  slti         t0, s7, -1796
                  sltu         t6, a5, s11
                  addi         zero, t2, -2035
                  andi         gp, ra, -938
                  lui          s0, 65054
                  nop
                  sll          a3, t2, t4
                  add          s10, a2, zero
                  srai         t3, s6, 25
                  divw         zero, zero, s2
                  and          s3, tp, a6
                  mulh         s2, gp, t4
                  remuw        s7, t2, a3
                  srliw        s6, t5, 3
                  ori          a5, t1, 1376
                  mulh         zero, a5, s11
                  nop
                  sll          a3, s5, tp
                  srai         s0, tp, 47
                  mulh         a3, t4, a7
                  srai         a3, tp, 49
                  or           gp, s1, s6
                  sra          tp, t4, s9
                  mul          s11, s7, t4
                  mulw         tp, s5, s5
                  srl          ra, s11, t5
                  divw         s7, s0, s11
                  srli         s8, s6, 23
                  sra          a6, a2, t2
                  mulh         a0, t5, s9
                  remu         t0, a2, ra
                  srli         s6, s11, 49
                  mulhu        s5, s4, s10
                  divuw        s4, s10, s6
                  sra          a0, s6, t1
                  xor          s10, t5, a2
                  mulh         s7, a7, s0
                  mulhsu       s1, s1, gp
                  srlw         s11, t3, t1
                  ori          t0, a1, 1986
                  srli         t3, s3, 11
                  mulhsu       s9, s3, a5
                  sllw         a0, s9, a4
                  sltu         s9, t3, a4
                  or           tp, tp, t5
                  xori         a2, s3, 889
                  divw         s6, zero, t4
                  sra          a3, s7, gp
                  srliw        s1, a4, 15
                  and          s3, a0, t6
                  sra          s1, s6, gp
                  nop
                  and          s2, t5, s6
                  mulhu        a4, s2, a2
                  addi         zero, s2, 945
                  srliw        a5, t3, 20
                  sraiw        a5, t1, 21
                  mulw         s1, a4, s5
                  sltiu        t3, s8, -113
                  remu         tp, t5, t6
                  sll          s2, a4, ra
                  sub          tp, s5, a0
                  srai         t1, t3, 35
                  and          s1, t3, a1
                  sllw         a5, a0, t6
                  srliw        s9, t1, 27
                  addiw        a2, t4, 1462
                  sraw         s8, s1, s5
                  mulhsu       s9, t4, s3
                  sra          a7, gp, sp
                  remw         s5, a6, s10
                  and          s0, s0, a0
                  remu         s6, a3, sp
                  sub          tp, t6, a1
                  or           s4, a1, s6
                  slliw        s6, t2, 23
                  sraw         gp, s3, s7
                  sra          a4, s0, s5
                  add          sp, s9, t2
                  mulw         t6, a6, s6
                  rem          t1, s8, ra
                  addi         a0, zero, 97
                  sra          a2, tp, t2
                  srli         a7, sp, 40
                  addw         s10, t4, t3
                  sraiw        ra, s8, 0
                  srl          s11, a0, s3
                  remu         s3, a2, a3
                  mul          a7, s5, t3
                  divuw        s6, s9, a3
                  slt          s8, ra, t6
                  auipc        a4, 325336
                  sllw         s4, a3, a6
                  xor          a6, t0, a2
                  xori         sp, sp, 1151
                  rem          a0, a0, a0
                  srlw         t0, a4, zero
                  mul          t1, s1, s3
                  sltu         s1, a2, s10
                  mulh         gp, t3, s7
                  addiw        s2, s5, -2048
                  addw         t4, a1, a3
                  and          a5, a6, s3
                  addw         t3, a3, tp
                  srliw        a7, a4, 22
                  divw         s3, ra, s5
                  srai         s2, t0, 54
                  xor          a7, s0, t6
                  srai         s0, s0, 39
                  remw         zero, t6, a0
                  srliw        a4, a4, 17
                  divu         s11, s4, t1
                  addw         a5, s0, t3
                  andi         a7, s3, 900
                  mulw         s7, t0, s11
                  remw         a7, s0, a2
                  ori          s3, s0, -1760
                  lui          t1, 487576
                  remw         ra, s6, s8
                  addi         s9, t3, -654
                  or           a7, s2, s1
                  sllw         a7, s1, tp
                  sraiw        zero, a1, 0
                  addi         t0, a1, -1774
                  nop
                  mulh         gp, s4, s10
                  slliw        t3, s1, 23
                  nop
                  lui          a7, 272923
                  add          s4, a0, s3
                  divuw        a5, ra, zero
                  sub          a4, a5, s2
                  srliw        ra, s5, 3
                  srli         s10, t2, 56
                  mul          s3, a7, s4
                  andi         s11, a1, 977
                  sllw         s4, s1, t4
                  sltiu        a6, tp, 1956
                  remw         a4, sp, tp
                  andi         a0, a0, -1003
                  sraiw        s6, s5, 12
                  srlw         s2, t4, s10
                  slliw        ra, s6, 18
                  mulh         a5, s11, s8
                  remuw        t0, a1, s0
                  xor          s3, s5, gp
                  srli         a4, t0, 32
                  sub          a7, a3, t6
                  or           a7, s10, s3
                  slli         ra, s7, 36
                  ori          a4, t6, 1659
                  srl          a6, s8, s6
                  remuw        s9, s9, s3
                  srlw         s3, a5, s2
                  divw         zero, a6, zero
                  remw         sp, a0, s7
                  srli         s6, ra, 50
                  auipc        zero, 687039
                  andi         s1, a2, -1144
                  sub          s9, s9, t1
                  mulw         s6, s0, sp
                  add          t0, a0, t0
                  xor          s4, a4, s1
                  andi         t0, s0, -1401
                  addi         s4, gp, 763
                  sltu         t1, tp, s3
                  srlw         t3, s0, a4
                  remw         a4, s7, s3
                  srlw         a4, s0, t5
                  sltu         s9, a0, s4
                  subw         sp, s7, a1
                  sub          t0, tp, a2
                  andi         s6, a1, -837
                  div          zero, gp, a2
                  mulhsu       a5, s7, a7
                  rem          a5, s10, a2
                  add          a0, s3, t2
                  nop
                  auipc        s5, 97165
                  or           t1, s11, a4
                  sub          s3, t4, s10
                  slti         a7, s10, 1629
                  sll          s3, s2, s5
                  slti         tp, sp, 1926
                  auipc        gp, 650133
                  mulhu        s7, s2, t0
                  mul          a7, sp, s5
                  srlw         s0, s6, s0
                  mulh         a4, sp, s9
                  div          t1, a4, s11
                  addi         s8, s3, -1418
                  mulw         a6, tp, a2
                  slli         a0, s5, 61
                  sub          a0, s6, s10
                  srlw         zero, a0, t2
                  sllw         s3, a0, a6
                  sraiw        a7, t2, 2
                  sllw         s6, s10, s6
                  addiw        a0, t0, 1680
                  srliw        tp, gp, 7
                  srai         t4, a1, 5
                  mul          t4, t0, s4
                  sub          s0, s5, s6
                  rem          s5, ra, t0
                  divuw        s5, s10, t6
                  sra          s11, s4, a2
                  divu         a5, s2, t4
                  xor          a4, s6, ra
                  srliw        t1, s0, 10
                  mulh         t4, a3, s1
                  rem          a3, s4, a0
                  mulw         a5, a7, ra
                  div          zero, s0, t6
                  nop
                  div          s0, a3, a1
                  addiw        s2, s10, -965
                  mul          gp, t4, s3
                  mulh         s11, gp, tp
                  sltiu        sp, a6, -1958
                  mulhu        s5, a7, a2
                  lui          a6, 281859
                  sll          a3, ra, tp
                  srai         a2, gp, 53
                  srli         s5, s1, 35
                  slli         s10, s5, 34
                  ori          t1, s10, -882
                  srli         s0, t4, 60
                  srli         a3, t0, 54
                  xori         s10, a3, -328
                  addiw        a5, a2, -1492
                  mul          s0, t6, t3
                  mul          sp, t5, s4
                  subw         s11, t6, a3
                  andi         s6, ra, -834
                  divw         t6, t4, t2
                  or           t6, a4, a0
                  addiw        s11, s0, 431
                  xor          a4, s1, a3
                  andi         t6, a6, -1736
                  andi         t1, ra, 1622
                  add          ra, s6, s8
                  addw         s3, t3, ra
                  sraiw        s10, t5, 25
                  ori          s8, t1, -553
                  srli         s1, s6, 5
                  slliw        s9, a7, 16
                  slt          s2, a1, t0
                  divw         tp, s6, a5
                  addiw        a0, t4, -513
                  slli         s2, a1, 15
                  sraw         s11, a7, a0
                  slt          s1, t0, t3
                  slli         s11, a2, 21
                  addiw        sp, a4, 1995
                  and          t6, a6, s10
                  slti         a4, sp, 1957
                  slli         a0, a4, 49
                  addw         t1, a4, s7
                  auipc        s7, 688814
                  sub          t1, a0, t5
                  slli         sp, a4, 48
                  remu         s7, t6, s3
                  mulhu        s4, t1, zero
                  mulw         a3, a0, t4
                  remuw        s7, t2, zero
                  srlw         t4, t0, s7
                  addi         s11, s10, -1346
                  mulw         sp, a6, sp
                  slt          s0, s8, s3
                  sraiw        gp, a4, 4
                  mulhsu       s9, sp, tp
                  sll          s2, s7, a6
                  remu         t0, s8, s6
                  xori         t6, t2, 845
                  addiw        ra, a5, 212
                  remu         t3, a4, s10
                  mulw         a7, s8, t0
                  nop
                  sraw         a5, t4, t3
                  srai         t0, t5, 53
                  sltiu        gp, s0, -1852
                  lui          s6, 248461
                  slliw        t0, a4, 17
                  xor          s3, t5, t0
                  remu         t4, zero, s10
                  remw         t6, a1, s10
                  div          tp, a0, t5
                  srlw         s7, gp, s5
                  slti         zero, tp, 1546
                  and          tp, t4, a0
                  sraw         s3, zero, a3
                  sll          t3, a2, tp
                  divuw        s10, s2, a1
                  lui          t1, 243637
                  and          a3, t4, a5
                  nop
                  andi         gp, s10, 1596
                  sraw         s11, sp, sp
                  mulhu        s2, t1, s5
                  srliw        a6, s4, 20
                  ori          a2, t3, -849
                  ori          a7, gp, -748
                  nop
                  andi         s5, t6, 1133
                  sllw         zero, a7, t1
                  mul          s3, t0, s11
                  remu         t4, a6, a0
                  addi         a2, sp, 1611
                  srlw         s10, a0, s5
                  nop
                  auipc        a3, 765200
                  remw         ra, s2, s3
                  remw         a5, t6, s10
                  sll          s4, sp, s10
                  div          s2, s9, a6
                  sltiu        s0, s1, -761
                  sll          s9, t6, a4
                  or           a3, a6, t5
                  andi         tp, t2, -165
                  sltu         s11, a0, s3
                  mulhu        a6, s10, zero
                  slti         a3, s2, 1465
                  mulhu        s1, s3, s7
                  ori          sp, t1, -18
                  slti         sp, s5, 937
                  divu         a2, s8, t4
                  remuw        s8, t3, s10
                  nop
                  mul          t1, s1, a4
                  slti         s4, t5, 2004
                  srlw         s11, s7, s1
                  div          a5, a0, t1
                  nop
                  mulhu        t0, zero, gp
                  sraw         s3, t1, a1
                  andi         s2, a4, -598
                  srl          s9, s8, t4
                  lui          s5, 412167
                  slt          s3, t4, t2
                  xori         gp, sp, 30
                  srl          a3, s8, s0
                  slli         t3, a1, 2
                  nop
                  mul          s6, s7, t0
                  and          s6, t4, t3
                  divuw        a7, s2, a3
                  sraw         gp, s2, t6
                  addiw        s2, zero, -1512
                  divuw        s1, a2, s9
                  div          s11, a0, tp
                  sraw         s6, sp, a5
                  slli         s9, a3, 59
                  mulhsu       s8, s6, s3
                  add          s3, ra, t5
                  mulw         a3, a2, t4
                  xor          t4, a2, t3
                  addw         s6, s8, s10
                  divuw        s4, t2, a4
                  addw         t0, s11, s3
                  or           s8, s1, s10
                  andi         s3, s8, -1181
                  remw         a2, s9, t4
                  lui          t0, 91880
                  auipc        s5, 267013
                  remuw        a4, s8, zero
                  mulhu        a2, t4, a3
                  sraw         s10, s6, t5
                  addw         t0, t6, t5
                  add          tp, gp, s4
                  srl          s4, t1, s0
                  mulhsu       a0, a1, t4
                  addiw        t0, s3, 1403
                  rem          t1, s10, t3
                  xori         sp, s3, -1677
                  div          s11, zero, s6
                  sllw         s6, a6, s1
                  addiw        tp, t1, -948
                  rem          s5, t1, s2
                  auipc        s10, 304365
                  srl          t6, zero, t0
                  sraiw        a6, t6, 18
                  mulhu        gp, a3, a6
                  slt          s7, a4, a4
                  mulhu        gp, s4, a6
                  addiw        s4, s2, 1710
                  slt          s8, tp, s6
                  sllw         t1, t1, s7
                  subw         s5, s5, s4
                  remw         s10, s9, sp
                  div          a5, a3, a7
                  sraw         a3, a0, a0
                  mulw         a5, t0, gp
                  mul          a6, t0, s0
                  sraiw        a0, t1, 13
                  mulw         s0, s3, a2
                  srliw        t1, s10, 23
                  div          tp, a1, t4
                  slt          a0, tp, s11
                  div          s9, s2, t5
                  remuw        s9, sp, s3
                  srliw        s1, a4, 18
                  sltu         s2, s2, a3
                  subw         a2, a2, s9
                  sllw         s3, s5, a7
                  add          a6, zero, gp
                  lui          ra, 316072
                  srli         t1, s4, 49
                  mul          a4, t2, s0
                  slt          s10, sp, s11
                  sraw         a7, s6, s7
                  remu         s7, t5, t6
                  srliw        t3, t1, 12
                  mulw         t6, s2, s11
                  remu         t3, s4, gp
                  divu         a4, s11, s7
                  sraw         tp, s8, s4
                  subw         t1, t0, a6
                  remuw        t6, s11, a2
                  slti         a2, gp, -1710
                  divw         s5, a4, a5
                  slti         a7, t2, -2043
                  slt          a0, gp, gp
                  xori         s6, t2, 621
                  divuw        s7, a5, t3
                  nop
                  mul          t4, ra, t6
                  srli         zero, zero, 27
                  auipc        t6, 542309
                  sll          a0, zero, gp
                  rem          tp, a4, a6
                  slt          s8, s6, gp
                  slti         gp, t1, 736
                  nop
                  sltu         zero, s0, gp
                  subw         t1, s4, tp
                  ori          s3, t3, 802
                  add          a3, tp, t5
                  mul          a5, s6, s3
                  andi         a3, gp, 1000
                  remuw        t3, t3, gp
                  mulh         s0, a2, s11
                  andi         s7, a3, -196
                  nop
                  slliw        s2, s7, 12
                  mulhu        s5, t4, s9
                  slli         t3, s8, 19
                  divu         a6, s4, s9
                  sraw         t0, t3, a7
                  slli         t0, s3, 51
                  sraiw        tp, s10, 28
                  divuw        t4, s2, t4
                  or           s5, a4, t6
                  or           tp, s2, t0
                  nop
                  auipc        a3, 652082
                  xor          zero, a7, t2
                  remu         a6, a6, t0
                  srliw        a2, t5, 4
                  remuw        s6, s6, t4
                  slti         tp, t6, 290
                  add          t3, t2, t6
                  rem          s6, a1, s1
                  and          a0, a6, a1
                  nop
                  add          t4, s10, s11
                  lui          s11, 193764
                  ori          t0, sp, -230
                  sltu         s10, s5, tp
                  srl          s4, a7, s8
                  nop
                  addw         s4, t2, t5
                  sltu         t6, t4, s4
                  add          s7, a0, gp
                  subw         a5, zero, t6
                  remw         a4, s4, a4
                  addi         a5, t2, -1788
                  slliw        a7, s2, 10
                  sltu         t3, s11, a5
                  rem          s1, s1, s7
                  lui          t4, 238686
                  divw         s1, s6, a4
                  remw         tp, s7, s8
                  or           s2, a0, a7
                  remu         t6, t1, sp
                  mulhsu       a7, ra, t6
                  slti         a4, t4, 454
                  nop
                  sltiu        s10, t2, 1334
                  nop
                  slli         t6, s5, 50
                  addi         s1, t6, -627
                  div          s0, ra, a7
                  slliw        zero, t1, 14
                  rem          s9, ra, t1
                  mulh         t0, a5, a0
                  subw         s10, s11, t5
                  slt          a4, a2, s7
                  slliw        s8, t2, 28
                  slliw        s8, s6, 28
                  mulhu        s9, s5, t1
                  xor          s4, a1, t6
                  sraw         s1, s6, s11
                  and          s1, t4, a6
                  nop
                  sltu         s10, a5, gp
                  sltiu        a4, a0, -828
                  srai         s1, ra, 32
                  xor          a4, s4, t2
                  srlw         s4, zero, s1
                  addiw        s10, s1, -499
                  sraw         a5, s6, t3
                  addiw        a7, s1, 279
                  mulhu        a4, s2, t2
                  addiw        t6, t6, -1373
                  ori          t4, ra, 33
                  slli         gp, s5, 9
                  addiw        a6, sp, 196
                  srl          s7, a0, s4
                  rem          ra, a1, t0
                  srai         t0, s9, 34
                  xori         a0, a2, 1784
                  mulhu        s6, t3, s3
                  srliw        a7, ra, 31
                  srli         s2, s2, 59
                  srlw         s2, sp, zero
                  xor          s6, s9, t4
                  sra          a6, sp, s6
                  sub          t0, t0, t5
                  addiw        a4, t5, 1957
                  srli         a5, s6, 15
                  remu         s2, t4, t0
                  addi         s10, t1, -1161
                  addw         gp, a0, a2
                  mul          a0, zero, a1
                  slliw        t6, s2, 7
                  andi         a7, s0, 315
                  or           a5, a3, a7
                  or           s2, t0, s2
                  and          t3, t2, a0
                  xor          tp, s11, s5
                  mulhsu       sp, s4, tp
                  andi         s4, zero, -1503
                  divu         s6, t2, s0
                  sraw         s7, gp, t1
                  remw         t4, s5, a0
                  srl          s1, t0, a7
                  slli         gp, s3, 41
                  sraiw        t6, s10, 0
                  xor          t6, s10, s4
                  srl          a3, s4, s5
                  srai         t6, s11, 49
                  sub          ra, a5, t6
                  sraiw        t0, a7, 1
                  sll          s0, a7, t0
                  xori         s2, s5, 1114
                  divw         t1, s6, s10
                  sraiw        tp, zero, 13
                  mulw         s5, t1, s10
                  sltu         t1, a4, gp
                  auipc        t1, 432766
                  srlw         ra, s9, t4
                  sraiw        a4, sp, 22
                  sraw         t1, t1, s5
                  mulh         s3, t2, t3
                  slli         t0, gp, 3
                  remuw        a3, s6, t1
                  addi         s1, a5, -1985
                  add          s5, ra, t2
                  sltu         s1, a1, s10
                  and          sp, a7, s4
                  sll          a6, s3, ra
                  xori         gp, a0, -936
                  mul          sp, a2, s1
                  or           ra, s10, s9
                  sltu         a5, t0, s3
                  andi         a6, s5, -259
                  addiw        a5, t6, -1120
                  srliw        t0, s2, 2
                  slli         gp, ra, 24
                  remu         a2, gp, sp
                  remuw        sp, s10, s5
                  rem          t6, s1, tp
                  addiw        gp, sp, 36
                  divu         s5, a3, a3
                  remuw        t6, t3, t1
                  xori         tp, t0, 1167
                  ori          t6, t2, -92
                  addiw        s8, sp, -110
                  andi         s7, s9, 124
                  sltu         a7, a7, ra
                  sraw         a3, a1, s5
                  srlw         a4, s6, t3
                  remw         tp, a5, tp
                  addw         a6, zero, s11
                  andi         a7, t1, -1043
                  or           tp, s6, t6
                  sll          sp, a6, s4
                  srliw        s11, a3, 18
                  auipc        a5, 2090
                  mulhu        ra, ra, s3
                  srliw        t0, a7, 12
                  subw         ra, t6, t3
                  mulh         t1, s1, s8
                  sra          zero, a1, t0
                  slliw        a0, a0, 24
                  sll          t4, a7, t4
                  srli         t6, a7, 7
                  srli         ra, a1, 49
                  or           t0, s1, t1
                  remw         s9, t2, s11
                  add          s7, s10, a5
                  xori         s10, s7, -1899
                  mul          a6, t4, ra
                  addi         t1, sp, 973
                  auipc        tp, 16346
                  srlw         s7, t2, s11
                  div          t6, t4, a5
                  auipc        s8, 574258
                  addi         t3, s6, -382
                  and          s6, s0, s2
                  xor          t0, s11, a0
                  mul          t1, s8, t0
                  lui          ra, 747105
                  sllw         s3, t2, a4
                  addi         t0, a2, -561
                  divu         s8, a4, s0
                  srai         s6, s9, 45
                  remuw        t3, t6, s7
                  and          s4, t0, s5
                  andi         s1, t3, -1000
                  lui          s10, 454024
                  mul          s9, s9, t5
                  srli         zero, t3, 58
                  remuw        ra, s0, s4
                  sraiw        s7, zero, 14
                  or           t1, a4, s9
                  slt          s0, a3, s0
                  divu         s1, s4, s3
                  andi         a0, a0, -563
                  srlw         t3, t4, t1
                  srl          s8, a1, s5
                  srlw         ra, s7, tp
                  srai         gp, zero, 40
                  xori         t1, s3, 1135
                  slliw        s11, zero, 10
                  slti         t4, t0, -32
                  div          tp, zero, a2
                  srlw         a3, s9, gp
                  divw         s7, s8, tp
                  and          a3, s5, t1
                  mulw         a2, s8, sp
                  sub          sp, s0, a3
                  srlw         a6, zero, zero
                  subw         a3, t3, a1
                  remu         s3, s9, s9
                  lui          s5, 390858
                  sltu         sp, a4, s11
                  mulw         a5, s9, t1
                  mul          s6, zero, t5
                  and          t3, s3, s0
                  sltiu        s8, a4, 193
                  divw         s6, s4, a3
                  sltu         t0, s2, t3
                  addw         s7, a7, s9
                  mulw         s1, s10, t4
                  or           s2, s6, a0
                  auipc        s10, 864030
                  ori          s11, s5, 196
                  xori         zero, sp, 1271
                  srl          a4, s5, s5
                  srli         s8, t3, 43
                  lui          s8, 708584
                  divuw        a6, sp, s7
                  sllw         zero, a5, t1
                  slliw        a6, s6, 9
                  remw         s1, s4, t1
                  sltu         s3, a0, a4
                  addw         s11, a4, t4
                  subw         t6, t2, a2
                  and          t1, a2, t5
                  srai         s10, s1, 47
                  slt          a3, a6, t1
                  ori          a5, a6, 1370
                  srlw         a6, a3, zero
                  mulh         t3, s2, s11
                  sub          a3, t0, t2
                  remw         t3, a0, tp
                  remu         s0, s1, s1
                  sraw         a7, t4, ra
                  sraiw        a5, s7, 12
                  srl          s4, a6, s0
                  addw         s7, s0, s9
                  and          s6, s0, t1
                  sltu         sp, ra, s0
                  srai         s5, s11, 63
                  addi         s1, a6, 1694
                  srlw         t6, s8, t4
                  and          a4, tp, s1
                  mulw         t6, sp, s1
                  auipc        s1, 93399
                  remuw        a4, a6, s6
                  mulhsu       s2, a1, a4
                  remu         a7, s9, zero
                  remuw        t3, a5, s9
                  lui          s10, 733412
                  lui          t0, 342423
                  sltiu        s3, gp, -1981
                  addi         t0, s5, 184
                  xor          s1, s11, s0
                  remuw        s3, s6, s4
                  slli         s9, s9, 38
                  xor          s2, a7, t5
                  add          s3, s4, s10
                  auipc        s7, 650491
                  auipc        gp, 970004
                  sltu         a0, a3, t1
                  auipc        s8, 437296
                  lui          t6, 216925
                  remu         t3, t3, a6
                  lui          tp, 260846
                  sltu         s11, tp, s7
                  or           a0, s1, a4
                  nop
                  ori          s10, s10, 70
                  divuw        a5, a7, t4
                  slli         s11, t3, 48
                  srli         gp, t0, 46
                  mulhu        a0, s11, t2
                  sltiu        gp, s2, 778
                  remuw        a3, s2, s2
                  sll          a0, gp, a6
                  slt          a5, a4, s10
                  sra          a3, a7, gp
                  and          a6, s1, zero
                  sub          sp, a7, gp
                  div          t4, a4, a2
                  slt          s2, a6, s4
                  and          s3, s7, a0
                  mul          s3, s9, s0
                  add          sp, s7, sp
                  ori          t4, s10, -1258
                  add          ra, a6, s10
                  subw         a0, t1, s6
                  addiw        t1, sp, -1799
                  sraiw        t6, s5, 17
                  sltiu        s0, s4, -1205
                  divuw        s11, s0, s10
                  mulhu        ra, s4, t0
                  slti         a0, t5, 589
                  and          a7, a4, a7
                  sltiu        t0, t4, -827
                  slti         s1, a7, 914
                  slliw        s11, s0, 25
                  srliw        t4, a2, 9
                  addi         a7, s0, -1996
                  srliw        zero, t3, 5
                  lui          tp, 904924
                  sraw         s7, t2, t0
                  ori          zero, t2, -1527
                  sllw         s3, s1, a7
                  srlw         a0, a6, s7
                  mulhu        ra, s11, s8
                  srliw        a6, a3, 0
                  addiw        t4, s3, -1732
                  srlw         s11, t1, a1
                  nop
                  sltiu        s7, a2, 702
                  mul          t6, s5, ra
                  and          a6, a3, a3
                  add          s11, s0, t3
                  sra          t1, t2, a5
                  slt          t3, s7, s4
                  ori          t1, s2, 1453
                  sll          a2, s4, t4
                  srai         a6, a0, 7
                  slti         sp, sp, -1191
                  sltiu        t3, a7, -1003
                  sraiw        s6, a6, 7
                  mulw         tp, s3, s0
                  auipc        sp, 205421
                  sraiw        s0, s7, 2
                  slti         s0, a6, -795
                  or           a4, s4, t3
                  sraw         t6, s11, zero
                  add          s7, s7, a5
                  srai         gp, zero, 50
                  srlw         t6, t4, s3
                  slli         s11, s3, 18
                  srl          s4, tp, s3
                  remu         t6, sp, zero
                  mulhsu       t1, a6, s9
                  srlw         gp, t6, a3
                  mulw         s11, s10, s2
                  and          a4, a1, s11
                  remuw        s5, t5, a5
                  slli         a0, s8, 40
                  div          s8, s4, t3
                  srli         s8, a2, 0
                  auipc        sp, 330740
                  auipc        s9, 347199
                  divu         s5, a3, t6
                  sll          t3, gp, a6
                  lui          a3, 787547
                  addi         t3, a1, -586
                  sub          t4, t2, s4
                  lui          t1, 576004
                  add          a5, s11, s2
                  lui          a6, 468889
                  divw         s9, a7, s0
                  addw         a6, t6, s8
                  andi         tp, s6, -349
                  auipc        s4, 112188
                  subw         t1, a5, s8
                  addiw        s5, s10, 2032
                  divuw        s10, t6, a4
                  sltiu        a6, s5, -485
                  srai         s8, t5, 31
                  mulw         a7, a3, sp
                  srl          a6, zero, s4
                  subw         ra, s3, tp
                  remu         s10, sp, a4
                  sltu         a2, tp, t0
                  subw         a7, s11, a0
                  mulhsu       s7, s4, a0
                  remu         t0, gp, s8
                  addiw        s9, a4, -838
                  slti         sp, s3, 410
                  srliw        a2, a1, 26
                  addiw        s1, zero, 1239
                  remu         s7, a4, t5
                  sltiu        t0, s9, -1412
                  lui          a0, 581314
                  addw         s11, a7, sp
                  mulw         tp, s3, a5
                  sltiu        t6, s4, 1567
                  sraiw        tp, s8, 1
                  sll          s9, zero, sp
                  sraiw        s2, s2, 0
                  mulh         a7, a3, s8
                  sltiu        s0, zero, -276
                  srai         a5, s10, 33
                  sra          gp, s9, s10
                  sltiu        a4, s5, -1631
                  slli         s6, t4, 24
                  divuw        s5, t4, ra
                  divuw        a6, a2, a3
                  lui          a3, 432673
                  slliw        s6, a2, 21
                  div          a5, t5, a2
                  mulhu        a5, s8, a1
                  srli         s1, zero, 27
                  mulh         zero, tp, s3
                  srl          s2, t6, a2
                  slti         a2, a2, -1903
                  divu         a7, s4, s11
                  addiw        a4, t6, 874
                  sll          s9, zero, s4
                  andi         s4, a1, -313
                  and          tp, s8, a1
                  auipc        t4, 667493
                  nop
                  slli         t6, tp, 4
                  sra          a4, a5, a6
                  nop
                  srliw        ra, a4, 17
                  addw         s11, a3, zero
                  srlw         t1, sp, s3
                  add          s6, s3, s8
                  lui          sp, 112736
                  addw         a6, s11, s3
                  sraiw        t3, s0, 12
                  mulh         t6, s9, a6
                  or           a0, a5, sp
                  mulw         s3, s3, s2
                  andi         s11, ra, -1349
                  sll          s6, s0, a3
                  nop
                  srl          zero, s11, s2
                  remw         s5, s8, a2
                  mulhu        s3, s11, s7
                  srliw        t6, s10, 28
                  srai         gp, t4, 31
                  subw         s7, t1, ra
                  sltu         t6, s6, s0
                  and          t0, a5, s4
                  srai         a2, a3, 48
                  sub          a0, s1, s10
                  srlw         t0, s7, gp
                  subw         s3, t4, a6
                  lui          a4, 912951
                  mulh         a2, a2, s2
                  srli         tp, a7, 22
                  xori         t1, a5, 1400
                  or           s10, s4, s11
                  addw         t0, a1, t0
                  remu         a4, s5, s9
                  sll          sp, gp, t0
                  remw         t0, gp, sp
                  slti         s7, s3, -103
                  slti         a0, a1, -1740
                  auipc        t3, 643658
                  lui          s2, 769285
                  srlw         s10, a2, s7
                  div          s0, a3, a5
                  auipc        a4, 18628
                  addiw        zero, s11, 1528
                  andi         s8, t1, 1840
                  sub          a3, a5, gp
                  remuw        s11, t1, t6
                  addi         s4, ra, 778
                  div          t3, zero, t0
                  subw         gp, t6, t0
                  mulhu        a5, a1, s7
                  srai         a6, a5, 54
                  ori          a0, s5, 1832
                  srl          s4, a7, a0
                  remu         s3, s3, s5
                  sllw         t3, a7, t6
                  mul          s7, s8, s3
                  sltiu        s2, s3, 423
                  remu         s8, a5, s10
                  sltu         t0, s1, a4
                  rem          s6, s2, s1
                  sraiw        a3, a1, 7
                  srli         t6, t1, 60
                  andi         s2, t1, -826
                  sltiu        t3, s5, 42
                  lui          sp, 591041
                  slliw        s1, s9, 20
                  srlw         a3, tp, s2
                  sub          a0, s6, a0
                  addi         s6, a0, 632
                  nop
                  mul          s1, s3, s6
                  auipc        s1, 558265
                  xori         a7, s2, 1638
                  divu         ra, t1, s1
                  srlw         tp, s7, s4
                  remuw        t1, s7, zero
                  xori         a3, s9, 172
                  sllw         gp, zero, s4
                  mulhsu       t4, t0, t0
                  remuw        s4, s10, t4
                  divu         a0, a3, a1
                  nop
                  remw         s2, s7, s2
                  sub          a5, t4, s2
                  add          s4, a0, t4
                  sraiw        t6, t3, 27
                  slliw        tp, a5, 1
                  remu         zero, zero, ra
                  mulhu        gp, t4, s8
                  sraw         s11, sp, a0
                  add          s7, s6, s5
                  srliw        s10, t6, 10
                  slt          a3, t4, t4
                  or           a5, a6, a6
                  sltiu        a0, s8, -644
                  mulh         sp, sp, t1
                  sltu         a3, a0, a2
                  sraw         s4, s10, s7
                  addw         zero, a5, t0
                  slli         a6, zero, 19
                  mulh         s11, s1, s9
                  nop
                  remu         s1, a5, a4
                  remu         a5, s0, s8
                  xor          s9, t6, a7
                  mul          s8, a6, s0
                  lui          zero, 687470
                  mulhsu       s10, a2, t1
                  ori          s7, s3, 1275
                  addi         s7, a7, 63
                  srai         tp, t1, 29
                  addw         a5, s3, tp
                  rem          a4, t4, t5
                  add          s6, sp, s10
                  remu         s5, t6, gp
                  sraw         a7, t6, s8
                  srliw        s11, s4, 17
                  andi         s4, a1, 271
                  sll          a4, t2, t2
                  addw         s5, s0, s4
                  sub          t1, a7, s1
                  sltiu        s11, t0, 1702
                  srl          zero, t0, s6
                  ori          a6, s2, 257
                  lui          s5, 702097
                  sra          ra, s5, gp
                  slli         s5, a1, 24
                  auipc        s4, 765473
                  auipc        a0, 427431
                  divuw        ra, t1, s3
                  srli         ra, s8, 63
                  xori         s8, t6, 1938
                  nop
                  lui          s7, 245960
                  subw         t0, s5, s5
                  sltiu        s0, a0, -1431
                  mul          a6, t4, t1
                  sraiw        zero, s0, 21
                  sra          a5, s1, a4
                  divw         t1, s11, t5
                  slliw        s1, t6, 5
                  slti         a4, s1, 827
                  div          ra, gp, a7
                  auipc        s3, 941745
                  slliw        t0, s3, 15
                  sltiu        t3, a0, -201
                  sub          t6, s10, s6
                  slt          s11, s6, t1
                  auipc        s10, 1032724
                  mulw         ra, s5, s1
                  subw         t1, s6, s8
                  rem          s2, t0, a0
                  sraiw        s7, zero, 30
                  slti         t4, a0, 821
                  rem          s11, s5, ra
                  or           s2, s6, t5
                  lui          s3, 469673
                  lui          s8, 936116
                  srliw        s11, s3, 14
                  lui          s8, 66856
                  li           a2, 0xf2ee9018ed0a9abd #start riscv_int_numeric_corner_stream_5
                  li           s8, 0x0
                  li           s9, 0x8000000000000000
                  li           t3, 0x8000000000000000
                  li           s1, 0x0
                  li           a3, 0xffffffffffffffff
                  li           s0, 0x8000000000000000
                  li           t4, 0x0
                  li           s11, 0x0
                  li           a4, 0xf7d1199c665b884c
                  divw         s9, s9, s11
                  divw         a4, s8, s1
                  subw         t4, t3, s8
                  auipc        s0, 271668
                  divuw        s1, s11, a4
                  nop
                  div          s1, a3, s11
                  addi         a2, s1, -1135
                  subw         a4, t4, t3
                  divuw        s11, a4, s9
                  sub          t3, a3, a2
                  lui          a3, 333544
                  mul          s9, a2, t4
                  sub          s8, s11, s11
                  mul          a2, s11, s9
                  mulw         s1, s0, t3
                  divuw        s9, a2, t3
                  mul          s11, s9, t3
                  addw         t4, s0, t3
                  remw         t3, s1, s11
                  lui          t3, 356142
                  rem          s1, a2, t3
                  remu         s1, s0, s0
                  lui          t3, 95090
                  addiw        t3, a3, 898
                  nop
                  div          a3, a4, s11
                  remu         s8, t4, t3 #end riscv_int_numeric_corner_stream_5
                  sllw         s5, a5, t3
                  srai         s6, tp, 3
                  ori          s6, a3, -598
                  remu         s9, s7, a6
                  slt          s8, s0, t2
                  remu         gp, gp, s9
                  sra          s1, s4, a5
                  subw         gp, t3, s10
                  mulw         a6, t1, a4
                  sltiu        t0, a5, 1051
                  srai         zero, s7, 29
                  div          t1, ra, a3
                  divu         gp, t2, t6
                  mulw         a3, a6, s7
                  slti         s10, t5, -1715
                  andi         t1, gp, 813
                  lui          s1, 703680
                  slt          t4, tp, s3
                  slt          s9, s8, zero
                  or           s7, s0, t0
                  sraw         a3, s8, s6
                  ori          t6, t4, 1667
                  div          a6, s7, t0
                  addi         s9, s6, -2032
                  xori         ra, t1, 551
                  ori          s7, s8, -1363
                  mulhu        a0, s8, s7
                  sltu         s3, s4, s7
                  divu         s0, a4, sp
                  slt          ra, t2, zero
                  slt          sp, t6, s3
                  sub          ra, s3, t3
                  ori          a2, s11, 2046
                  mulhu        s3, t1, t0
                  xori         s1, s4, 776
                  slt          t1, s10, a4
                  xor          s0, gp, sp
                  addi         a3, gp, 195
                  mulhsu       a2, ra, a7
                  remu         a4, s8, s5
                  xori         a7, t5, -730
                  addw         t6, s0, ra
                  nop
                  mul          sp, a4, a6
                  addw         s1, gp, a7
                  sraiw        a3, a5, 8
                  sub          s0, s8, a4
                  srliw        gp, zero, 12
                  divw         s8, t6, a4
                  srli         t4, gp, 45
                  slliw        t6, gp, 30
                  or           s9, t1, s9
                  divuw        t0, s3, s5
                  mul          t6, t1, s4
                  nop
                  ori          tp, a4, 1959
                  sraw         s4, s10, s0
                  remu         tp, a2, a6
                  slti         s9, tp, -757
                  divw         s5, s6, t3
                  sll          a7, s4, s0
                  slli         s4, s5, 38
                  mul          s2, s5, a3
                  srlw         t6, zero, t2
                  addi         s5, a4, 914
                  srai         a3, s1, 54
                  sllw         s1, a0, s6
                  divuw        a3, s7, a6
                  mulhu        t0, s7, s4
                  or           a5, t1, a1
                  srliw        gp, s8, 26
                  remuw        a7, s2, s6
                  addw         t0, s10, t2
                  remuw        sp, s2, s7
                  sraw         s0, s8, sp
                  slli         s7, t6, 17
                  sltu         s3, a6, t1
                  slli         gp, t0, 5
                  slt          s4, a3, a3
                  srl          a4, s2, a5
                  remw         t1, s3, sp
                  or           t6, s11, ra
                  sltiu        a7, s3, -328
                  sraiw        ra, t0, 11
                  add          s10, s9, t6
                  srai         s4, a2, 13
                  srliw        t4, zero, 1
                  slti         s7, t2, 232
                  mulhu        a7, s9, a3
                  slti         s1, tp, 713
                  sltiu        ra, a0, 1145
                  addw         a2, zero, a1
                  mul          s7, t4, a3
                  mulhu        sp, a0, a1
                  srl          t4, a3, a6
                  srai         tp, t5, 59
                  remu         t3, s2, s3
                  sllw         t4, t5, a3
                  srl          a4, a3, t5
                  addi         t0, a2, 1393
                  slli         s11, s10, 7
                  or           s11, s10, a4
                  sltiu        s7, a7, 258
                  mul          s0, a5, a6
                  ori          s4, s2, -382
                  nop
                  remuw        s1, t4, s10
                  rem          gp, s1, t0
                  srliw        s11, s3, 31
                  subw         sp, t2, sp
                  sraw         t6, a4, s5
                  xori         s3, s11, -359
                  or           sp, t6, s5
                  divw         s0, s5, s0
                  addi         a6, a6, -1523
                  sll          s7, a1, s2
                  sltu         zero, a5, s11
                  addi         sp, a7, 1912
                  slt          t0, t4, a0
                  lui          a2, 858900
                  srli         s5, s11, 3
                  auipc        a5, 46971
                  slti         ra, tp, 1332
                  srai         a7, a2, 29
                  slli         s5, a5, 10
                  div          zero, sp, a4
                  sub          a0, s3, s3
                  remuw        a6, s11, s9
                  sltiu        s9, gp, 63
                  sraw         s0, a6, a0
                  sll          s10, t0, s10
                  slliw        a6, sp, 16
                  slliw        s11, a5, 11
                  sltu         gp, gp, a7
                  auipc        s1, 960593
                  andi         s0, t2, -1939
                  srliw        a4, s11, 23
                  slli         a5, s11, 32
                  rem          zero, t1, s10
                  remw         s0, a5, s11
                  xor          a3, a1, tp
                  srlw         s3, t2, a7
                  slti         t1, t1, 885
                  rem          s10, a3, ra
                  remu         t0, s10, a1
                  sllw         gp, s1, t1
                  addw         t4, s9, s3
                  mulhu        a6, a5, zero
                  mul          s8, a3, t0
                  srlw         a0, s7, a0
                  slli         a2, t2, 54
                  addi         sp, s8, 517
                  sllw         s1, a3, s10
                  rem          s3, ra, gp
                  slli         a5, t3, 51
                  divu         tp, t3, s9
                  mul          ra, t1, t3
                  add          t3, t6, a5
                  xori         t3, tp, 1730
                  li           s3, 0xffffffffffffffff #start riscv_int_numeric_corner_stream_10
                  li           s8, 0x0
                  li           s11, 0x9f263ac83b5019a4
                  li           a7, 0xffffffffffffffff
                  li           s10, 0x8000000000000000
                  li           s0, 0x6c56e3e27f91bf07
                  li           a3, 0x23d4eb0edde3d7fe
                  li           t1, 0x40b05505475ce934
                  li           s1, 0x8000000000000000
                  li           t0, 0x8000000000000000
                  mulh         s1, t1, t1
                  divu         s10, s8, a7
                  addiw        s11, s10, 279
                  remuw        s10, t0, s1
                  addi         a3, t0, -741
                  nop
                  mul          s10, a3, t1
                  remu         s1, t1, s3
                  remw         a7, s10, t0
                  mulh         a3, s11, s10
                  remuw        s3, s0, t1
                  divu         s8, a7, s3
                  divw         s11, s10, s3
                  addiw        t0, s8, 208
                  remw         a3, s3, t1
                  divw         a7, t0, s3
                  mulh         t1, s8, s3
                  addiw        a3, s3, -1585
                  addw         s3, t0, t0
                  add          a7, s11, s11
                  divuw        s3, s1, a7
                  divuw        s8, t1, s10
                  div          t0, s3, s8
                  mulhsu       t0, s11, s0
                  addiw        t1, s11, -291
                  mulhu        s0, s1, a3
                  mulw         s1, a3, s11
                  sub          s8, s10, s0
                  div          t1, a7, s3
                  remw         s11, a3, a7 #end riscv_int_numeric_corner_stream_10
                  srl          t4, a2, a7
                  sra          s5, s0, a0
                  div          gp, gp, t6
                  remu         s9, ra, s5
                  div          a0, s3, s3
                  sll          s4, sp, t2
                  ori          s9, t2, -841
                  srlw         s5, s10, s10
                  slti         tp, a7, -1821
                  subw         t4, s5, sp
                  nop
                  auipc        gp, 305901
                  sraw         t4, s5, s9
                  andi         a7, t0, 1096
                  slliw        s6, zero, 10
                  sraw         s1, a3, s11
                  sllw         s0, t3, t0
                  mulhsu       s5, s9, s3
                  sub          a7, t4, s1
                  srli         t3, a0, 12
                  sraiw        a7, sp, 16
                  add          t3, ra, s10
                  mulhsu       a6, a3, ra
                  remuw        a3, t1, a4
                  srl          a6, tp, s3
                  or           s2, t0, zero
                  srlw         s2, a5, a1
                  sltiu        t1, s8, -1737
                  sra          t3, zero, s3
                  rem          a0, a1, s6
                  mulhsu       a6, s10, s8
                  addw         s8, t4, a3
                  sltu         s5, t6, s1
                  and          zero, a6, t3
                  xori         t6, t1, -662
                  nop
                  mul          s6, gp, t5
                  srlw         a7, s8, t3
                  or           s0, a6, a7
                  and          s11, a3, s9
                  divw         tp, ra, a0
                  xor          t6, s6, a0
                  sub          a2, a3, ra
                  divw         t4, ra, s8
                  nop
                  subw         a4, a1, s7
                  mulh         s8, a5, a4
                  sltiu        a4, s8, -1142
                  sub          ra, t2, a0
                  auipc        s3, 143028
                  slti         s8, a6, -1967
                  sraw         s8, sp, s4
                  divu         s7, a6, sp
                  addi         s6, s0, -1866
                  mulhu        tp, a0, a3
                  divuw        s11, a4, s11
                  remuw        s5, a0, ra
                  sltiu        a2, t1, -1701
                  divuw        gp, s11, t1
                  lui          t6, 937435
                  add          s4, s1, zero
                  xor          s0, s5, t3
                  sraiw        a6, sp, 22
                  addiw        a0, t0, 722
                  xor          a0, s7, a5
                  mulh         a6, a5, s10
                  nop
                  sra          a3, gp, t0
                  auipc        s11, 464332
                  slt          t3, s11, s1
                  auipc        s0, 672009
                  divuw        a4, a4, ra
                  divu         s11, a5, a5
                  sltiu        a7, s7, -704
                  srliw        s8, t1, 14
                  addiw        a5, s0, -390
                  divuw        s0, s10, s8
                  ori          zero, s7, 2015
                  add          s0, t2, zero
                  srli         s4, a7, 37
                  srliw        s2, a0, 5
                  subw         sp, s9, t6
                  sub          s6, a6, s1
                  mulw         a3, gp, s3
                  andi         s7, s8, 1589
                  srli         sp, s0, 58
                  addw         s9, s8, s7
                  or           gp, s0, t1
                  rem          s10, gp, s5
                  srliw        s7, a7, 27
                  sllw         zero, zero, s7
                  remuw        a6, t6, s0
                  div          a0, s1, a3
                  slliw        gp, s8, 21
                  xori         tp, a2, -497
                  remu         s7, t0, sp
                  slti         ra, s0, 1739
                  addiw        sp, a0, -1047
                  ori          t6, s6, -1741
                  sltiu        a3, s5, 312
                  mulw         a3, ra, s7
                  addi         t3, s0, -106
                  addi         t6, a1, 814
                  and          s0, a5, tp
                  slli         t0, t2, 19
                  sub          a2, s0, s4
                  divw         a6, s5, s4
                  addw         s11, t3, s7
                  slli         a4, s10, 50
                  ori          gp, a0, -476
                  remw         t1, s5, s1
                  add          ra, a0, s5
                  sltiu        t6, gp, -1109
                  srli         a3, zero, 44
                  addw         a3, gp, t5
                  nop
                  sraiw        s9, s4, 7
                  ori          zero, t1, -1724
                  subw         a6, s10, s1
                  remu         s2, s5, a2
                  auipc        s2, 93933
                  srliw        a0, t2, 7
                  srliw        s9, s10, 13
                  srai         t1, s11, 47
                  sll          s3, a2, s9
                  div          gp, t2, s11
                  mulhsu       a4, a0, tp
                  subw         s11, ra, a4
                  sll          a7, s5, s11
                  mulhsu       t4, a5, t4
                  nop
                  divuw        a4, sp, gp
                  mulh         t4, a4, s7
                  sll          a2, s6, s11
                  srli         s9, a3, 10
                  srli         a3, a1, 58
                  sra          a3, t0, t0
                  mulw         t4, a2, s8
                  sltu         tp, s2, s3
                  srli         s7, t5, 61
                  sllw         a6, t3, t5
                  sllw         a2, a7, t4
                  divw         sp, s4, s10
                  mulhu        t4, a3, a2
                  srai         gp, tp, 49
                  div          t6, t0, a5
                  slliw        s11, s6, 17
                  mulhsu       a2, s0, a1
                  divw         zero, s4, s0
                  sltu         a7, a1, s9
                  sllw         t6, zero, a7
                  divw         s2, ra, a4
                  addw         s0, s11, s10
                  lui          s5, 523816
                  xori         s8, zero, 1438
                  sltiu        sp, t5, -830
                  sltiu        a2, s7, -1218
                  and          t0, gp, a0
                  or           t3, zero, a3
                  srliw        s9, t4, 19
                  ori          s3, s3, 458
                  sltiu        gp, s8, 1329
                  remw         a5, t4, s0
                  mulw         s2, a5, ra
                  addi         tp, a0, 60
                  slli         a6, t3, 19
                  div          ra, s3, a7
                  and          t3, s2, t2
                  slli         a4, t5, 49
                  subw         s7, a4, a4
                  slt          s6, s4, a0
                  slti         s1, a0, 642
                  srliw        a3, a3, 23
                  srai         t6, s9, 13
                  sub          a4, a7, tp
                  srl          a6, t6, s3
                  srliw        s1, s6, 17
                  slliw        a0, tp, 28
                  sltu         a7, t0, s10
                  srl          a3, zero, t5
                  srai         s10, t4, 42
                  sraiw        a3, t1, 8
                  srliw        ra, t6, 18
                  and          t6, s3, a1
                  srlw         t0, a7, gp
                  auipc        s4, 89564
                  addiw        s9, s2, 1401
                  remuw        t6, s0, s7
                  addi         s6, a2, -933
                  srl          s2, t3, s11
                  remuw        s0, s7, t1
                  sll          ra, a1, t6
                  sll          a7, ra, t5
                  srl          a4, t6, ra
                  srai         a5, s6, 1
                  divuw        t6, s8, s6
                  mulh         zero, sp, sp
                  sra          sp, a0, s2
                  xori         s10, s1, -91
                  sltu         sp, s5, s9
                  lui          ra, 40234
                  sub          t6, ra, s8
                  slli         s5, tp, 62
                  sub          s2, s10, s7
                  addi         a0, a0, -185
                  mulw         s0, a4, tp
                  remuw        a2, t1, s0
                  sraw         s2, t3, t0
                  slti         a0, a2, -1139
                  mulw         t1, s0, a1
                  srlw         s1, s8, ra
                  or           t0, gp, a7
                  sra          a6, s5, a1
                  auipc        ra, 268277
                  srliw        s11, t5, 1
                  sll          s3, a4, a1
                  and          ra, s10, s0
                  mulh         t4, t0, a0
                  mulhsu       a3, a6, sp
                  sltiu        s2, s7, 635
                  sraiw        a3, s6, 27
                  mulw         a3, tp, t0
                  mulh         ra, s6, gp
                  mulhsu       t3, gp, tp
                  auipc        s11, 456262
                  nop
                  srliw        t1, s2, 10
                  addi         t4, t5, -1208
                  and          a2, s4, ra
                  or           s3, s8, t1
                  subw         ra, s0, s2
                  remu         s11, s2, sp
                  nop
                  mulw         a7, t0, s8
                  remuw        t3, a5, a1
                  slti         t6, s1, -1060
                  sll          gp, s6, ra
                  remu         s2, t5, ra
                  slli         a2, a1, 25
                  mul          a7, s2, t6
                  sraiw        a2, s1, 3
                  sllw         sp, sp, a5
                  sub          t6, t0, a3
                  slti         s0, s5, -1102
                  or           a7, t2, s11
                  srai         s11, s6, 52
                  xor          ra, s10, a4
                  mulhsu       s7, t0, a3
                  slt          s7, s0, s0
                  nop
                  remuw        t6, a1, s4
                  or           a5, s2, a2
                  divu         a7, t1, s7
                  srli         s1, s3, 39
                  auipc        a6, 486007
                  ori          a7, gp, 736
                  remuw        s5, s0, s6
                  sraiw        a4, s4, 23
                  srlw         t0, s5, t2
                  slt          ra, a2, a5
                  sllw         t1, s6, t2
                  subw         s4, a0, s2
                  andi         a4, a2, -734
                  slti         gp, a3, 1156
                  and          ra, s0, a5
                  slti         s2, t0, -323
                  mulh         tp, t6, s1
                  div          s11, s0, tp
                  mulw         s10, s0, s0
                  slt          sp, s1, a6
                  ori          s5, s4, 1465
                  sraiw        s7, a7, 12
                  la x11, test_done
                  jalr x0, x11, 0
test_done:        
                  li gp, 1
                  ecall
write_tohost:     
                  sw gp, tohost, t5

_exit:            
                  j write_tohost

instr_end:        
                  nop

.section .data
.align 6; .global tohost; tohost: .dword 0;
.align 6; .global fromhost; fromhost: .dword 0;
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
                  addi x30, x30, -4
                  sd  x7, (x30)
                  add x7, x30, zero
                  addi x7, x7, -256
                  sd  x1, 8(x7)
                  sd  x2, 16(x7)
                  sd  x3, 24(x7)
                  sd  x4, 32(x7)
                  sd  x5, 40(x7)
                  sd  x6, 48(x7)
                  sd  x7, 56(x7)
                  sd  x8, 64(x7)
                  sd  x9, 72(x7)
                  sd  x10, 80(x7)
                  sd  x11, 88(x7)
                  sd  x12, 96(x7)
                  sd  x13, 104(x7)
                  sd  x14, 112(x7)
                  sd  x15, 120(x7)
                  sd  x16, 128(x7)
                  sd  x17, 136(x7)
                  sd  x18, 144(x7)
                  sd  x19, 152(x7)
                  sd  x20, 160(x7)
                  sd  x21, 168(x7)
                  sd  x22, 176(x7)
                  sd  x23, 184(x7)
                  sd  x24, 192(x7)
                  sd  x25, 200(x7)
                  sd  x26, 208(x7)
                  sd  x27, 216(x7)
                  sd  x28, 224(x7)
                  sd  x29, 232(x7)
                  sd  x30, 240(x7)
                  sd  x31, 248(x7)
                  add x30, x7, zero
                  csrr x9, 0x342 # MCAUSE
                  srli x9, x9, 0x3f
                  beqz x9, 1f
                  j mmode_intr_handler
                  1: la x11, test_done
                  jalr x0, x11, 0

mmode_intr_vector_2:
                  addi x30, x30, -4
                  sd  x7, (x30)
                  add x7, x30, zero
                  addi x7, x7, -256
                  sd  x1, 8(x7)
                  sd  x2, 16(x7)
                  sd  x3, 24(x7)
                  sd  x4, 32(x7)
                  sd  x5, 40(x7)
                  sd  x6, 48(x7)
                  sd  x7, 56(x7)
                  sd  x8, 64(x7)
                  sd  x9, 72(x7)
                  sd  x10, 80(x7)
                  sd  x11, 88(x7)
                  sd  x12, 96(x7)
                  sd  x13, 104(x7)
                  sd  x14, 112(x7)
                  sd  x15, 120(x7)
                  sd  x16, 128(x7)
                  sd  x17, 136(x7)
                  sd  x18, 144(x7)
                  sd  x19, 152(x7)
                  sd  x20, 160(x7)
                  sd  x21, 168(x7)
                  sd  x22, 176(x7)
                  sd  x23, 184(x7)
                  sd  x24, 192(x7)
                  sd  x25, 200(x7)
                  sd  x26, 208(x7)
                  sd  x27, 216(x7)
                  sd  x28, 224(x7)
                  sd  x29, 232(x7)
                  sd  x30, 240(x7)
                  sd  x31, 248(x7)
                  add x30, x7, zero
                  csrr x9, 0x342 # MCAUSE
                  srli x9, x9, 0x3f
                  beqz x9, 1f
                  j mmode_intr_handler
                  1: la x11, test_done
                  jalr x0, x11, 0

mmode_intr_vector_3:
                  addi x30, x30, -4
                  sd  x7, (x30)
                  add x7, x30, zero
                  addi x7, x7, -256
                  sd  x1, 8(x7)
                  sd  x2, 16(x7)
                  sd  x3, 24(x7)
                  sd  x4, 32(x7)
                  sd  x5, 40(x7)
                  sd  x6, 48(x7)
                  sd  x7, 56(x7)
                  sd  x8, 64(x7)
                  sd  x9, 72(x7)
                  sd  x10, 80(x7)
                  sd  x11, 88(x7)
                  sd  x12, 96(x7)
                  sd  x13, 104(x7)
                  sd  x14, 112(x7)
                  sd  x15, 120(x7)
                  sd  x16, 128(x7)
                  sd  x17, 136(x7)
                  sd  x18, 144(x7)
                  sd  x19, 152(x7)
                  sd  x20, 160(x7)
                  sd  x21, 168(x7)
                  sd  x22, 176(x7)
                  sd  x23, 184(x7)
                  sd  x24, 192(x7)
                  sd  x25, 200(x7)
                  sd  x26, 208(x7)
                  sd  x27, 216(x7)
                  sd  x28, 224(x7)
                  sd  x29, 232(x7)
                  sd  x30, 240(x7)
                  sd  x31, 248(x7)
                  add x30, x7, zero
                  csrr x9, 0x342 # MCAUSE
                  srli x9, x9, 0x3f
                  beqz x9, 1f
                  j mmode_intr_handler
                  1: la x11, test_done
                  jalr x0, x11, 0

mmode_intr_vector_4:
                  addi x30, x30, -4
                  sd  x7, (x30)
                  add x7, x30, zero
                  addi x7, x7, -256
                  sd  x1, 8(x7)
                  sd  x2, 16(x7)
                  sd  x3, 24(x7)
                  sd  x4, 32(x7)
                  sd  x5, 40(x7)
                  sd  x6, 48(x7)
                  sd  x7, 56(x7)
                  sd  x8, 64(x7)
                  sd  x9, 72(x7)
                  sd  x10, 80(x7)
                  sd  x11, 88(x7)
                  sd  x12, 96(x7)
                  sd  x13, 104(x7)
                  sd  x14, 112(x7)
                  sd  x15, 120(x7)
                  sd  x16, 128(x7)
                  sd  x17, 136(x7)
                  sd  x18, 144(x7)
                  sd  x19, 152(x7)
                  sd  x20, 160(x7)
                  sd  x21, 168(x7)
                  sd  x22, 176(x7)
                  sd  x23, 184(x7)
                  sd  x24, 192(x7)
                  sd  x25, 200(x7)
                  sd  x26, 208(x7)
                  sd  x27, 216(x7)
                  sd  x28, 224(x7)
                  sd  x29, 232(x7)
                  sd  x30, 240(x7)
                  sd  x31, 248(x7)
                  add x30, x7, zero
                  csrr x9, 0x342 # MCAUSE
                  srli x9, x9, 0x3f
                  beqz x9, 1f
                  j mmode_intr_handler
                  1: la x11, test_done
                  jalr x0, x11, 0

mmode_intr_vector_5:
                  addi x30, x30, -4
                  sd  x7, (x30)
                  add x7, x30, zero
                  addi x7, x7, -256
                  sd  x1, 8(x7)
                  sd  x2, 16(x7)
                  sd  x3, 24(x7)
                  sd  x4, 32(x7)
                  sd  x5, 40(x7)
                  sd  x6, 48(x7)
                  sd  x7, 56(x7)
                  sd  x8, 64(x7)
                  sd  x9, 72(x7)
                  sd  x10, 80(x7)
                  sd  x11, 88(x7)
                  sd  x12, 96(x7)
                  sd  x13, 104(x7)
                  sd  x14, 112(x7)
                  sd  x15, 120(x7)
                  sd  x16, 128(x7)
                  sd  x17, 136(x7)
                  sd  x18, 144(x7)
                  sd  x19, 152(x7)
                  sd  x20, 160(x7)
                  sd  x21, 168(x7)
                  sd  x22, 176(x7)
                  sd  x23, 184(x7)
                  sd  x24, 192(x7)
                  sd  x25, 200(x7)
                  sd  x26, 208(x7)
                  sd  x27, 216(x7)
                  sd  x28, 224(x7)
                  sd  x29, 232(x7)
                  sd  x30, 240(x7)
                  sd  x31, 248(x7)
                  add x30, x7, zero
                  csrr x9, 0x342 # MCAUSE
                  srli x9, x9, 0x3f
                  beqz x9, 1f
                  j mmode_intr_handler
                  1: la x11, test_done
                  jalr x0, x11, 0

mmode_intr_vector_6:
                  addi x30, x30, -4
                  sd  x7, (x30)
                  add x7, x30, zero
                  addi x7, x7, -256
                  sd  x1, 8(x7)
                  sd  x2, 16(x7)
                  sd  x3, 24(x7)
                  sd  x4, 32(x7)
                  sd  x5, 40(x7)
                  sd  x6, 48(x7)
                  sd  x7, 56(x7)
                  sd  x8, 64(x7)
                  sd  x9, 72(x7)
                  sd  x10, 80(x7)
                  sd  x11, 88(x7)
                  sd  x12, 96(x7)
                  sd  x13, 104(x7)
                  sd  x14, 112(x7)
                  sd  x15, 120(x7)
                  sd  x16, 128(x7)
                  sd  x17, 136(x7)
                  sd  x18, 144(x7)
                  sd  x19, 152(x7)
                  sd  x20, 160(x7)
                  sd  x21, 168(x7)
                  sd  x22, 176(x7)
                  sd  x23, 184(x7)
                  sd  x24, 192(x7)
                  sd  x25, 200(x7)
                  sd  x26, 208(x7)
                  sd  x27, 216(x7)
                  sd  x28, 224(x7)
                  sd  x29, 232(x7)
                  sd  x30, 240(x7)
                  sd  x31, 248(x7)
                  add x30, x7, zero
                  csrr x9, 0x342 # MCAUSE
                  srli x9, x9, 0x3f
                  beqz x9, 1f
                  j mmode_intr_handler
                  1: la x11, test_done
                  jalr x0, x11, 0

mmode_intr_vector_7:
                  addi x30, x30, -4
                  sd  x7, (x30)
                  add x7, x30, zero
                  addi x7, x7, -256
                  sd  x1, 8(x7)
                  sd  x2, 16(x7)
                  sd  x3, 24(x7)
                  sd  x4, 32(x7)
                  sd  x5, 40(x7)
                  sd  x6, 48(x7)
                  sd  x7, 56(x7)
                  sd  x8, 64(x7)
                  sd  x9, 72(x7)
                  sd  x10, 80(x7)
                  sd  x11, 88(x7)
                  sd  x12, 96(x7)
                  sd  x13, 104(x7)
                  sd  x14, 112(x7)
                  sd  x15, 120(x7)
                  sd  x16, 128(x7)
                  sd  x17, 136(x7)
                  sd  x18, 144(x7)
                  sd  x19, 152(x7)
                  sd  x20, 160(x7)
                  sd  x21, 168(x7)
                  sd  x22, 176(x7)
                  sd  x23, 184(x7)
                  sd  x24, 192(x7)
                  sd  x25, 200(x7)
                  sd  x26, 208(x7)
                  sd  x27, 216(x7)
                  sd  x28, 224(x7)
                  sd  x29, 232(x7)
                  sd  x30, 240(x7)
                  sd  x31, 248(x7)
                  add x30, x7, zero
                  csrr x9, 0x342 # MCAUSE
                  srli x9, x9, 0x3f
                  beqz x9, 1f
                  j mmode_intr_handler
                  1: la x11, test_done
                  jalr x0, x11, 0

mmode_intr_vector_8:
                  addi x30, x30, -4
                  sd  x7, (x30)
                  add x7, x30, zero
                  addi x7, x7, -256
                  sd  x1, 8(x7)
                  sd  x2, 16(x7)
                  sd  x3, 24(x7)
                  sd  x4, 32(x7)
                  sd  x5, 40(x7)
                  sd  x6, 48(x7)
                  sd  x7, 56(x7)
                  sd  x8, 64(x7)
                  sd  x9, 72(x7)
                  sd  x10, 80(x7)
                  sd  x11, 88(x7)
                  sd  x12, 96(x7)
                  sd  x13, 104(x7)
                  sd  x14, 112(x7)
                  sd  x15, 120(x7)
                  sd  x16, 128(x7)
                  sd  x17, 136(x7)
                  sd  x18, 144(x7)
                  sd  x19, 152(x7)
                  sd  x20, 160(x7)
                  sd  x21, 168(x7)
                  sd  x22, 176(x7)
                  sd  x23, 184(x7)
                  sd  x24, 192(x7)
                  sd  x25, 200(x7)
                  sd  x26, 208(x7)
                  sd  x27, 216(x7)
                  sd  x28, 224(x7)
                  sd  x29, 232(x7)
                  sd  x30, 240(x7)
                  sd  x31, 248(x7)
                  add x30, x7, zero
                  csrr x9, 0x342 # MCAUSE
                  srli x9, x9, 0x3f
                  beqz x9, 1f
                  j mmode_intr_handler
                  1: la x11, test_done
                  jalr x0, x11, 0

mmode_intr_vector_9:
                  addi x30, x30, -4
                  sd  x7, (x30)
                  add x7, x30, zero
                  addi x7, x7, -256
                  sd  x1, 8(x7)
                  sd  x2, 16(x7)
                  sd  x3, 24(x7)
                  sd  x4, 32(x7)
                  sd  x5, 40(x7)
                  sd  x6, 48(x7)
                  sd  x7, 56(x7)
                  sd  x8, 64(x7)
                  sd  x9, 72(x7)
                  sd  x10, 80(x7)
                  sd  x11, 88(x7)
                  sd  x12, 96(x7)
                  sd  x13, 104(x7)
                  sd  x14, 112(x7)
                  sd  x15, 120(x7)
                  sd  x16, 128(x7)
                  sd  x17, 136(x7)
                  sd  x18, 144(x7)
                  sd  x19, 152(x7)
                  sd  x20, 160(x7)
                  sd  x21, 168(x7)
                  sd  x22, 176(x7)
                  sd  x23, 184(x7)
                  sd  x24, 192(x7)
                  sd  x25, 200(x7)
                  sd  x26, 208(x7)
                  sd  x27, 216(x7)
                  sd  x28, 224(x7)
                  sd  x29, 232(x7)
                  sd  x30, 240(x7)
                  sd  x31, 248(x7)
                  add x30, x7, zero
                  csrr x9, 0x342 # MCAUSE
                  srli x9, x9, 0x3f
                  beqz x9, 1f
                  j mmode_intr_handler
                  1: la x11, test_done
                  jalr x0, x11, 0

mmode_intr_vector_10:
                  addi x30, x30, -4
                  sd  x7, (x30)
                  add x7, x30, zero
                  addi x7, x7, -256
                  sd  x1, 8(x7)
                  sd  x2, 16(x7)
                  sd  x3, 24(x7)
                  sd  x4, 32(x7)
                  sd  x5, 40(x7)
                  sd  x6, 48(x7)
                  sd  x7, 56(x7)
                  sd  x8, 64(x7)
                  sd  x9, 72(x7)
                  sd  x10, 80(x7)
                  sd  x11, 88(x7)
                  sd  x12, 96(x7)
                  sd  x13, 104(x7)
                  sd  x14, 112(x7)
                  sd  x15, 120(x7)
                  sd  x16, 128(x7)
                  sd  x17, 136(x7)
                  sd  x18, 144(x7)
                  sd  x19, 152(x7)
                  sd  x20, 160(x7)
                  sd  x21, 168(x7)
                  sd  x22, 176(x7)
                  sd  x23, 184(x7)
                  sd  x24, 192(x7)
                  sd  x25, 200(x7)
                  sd  x26, 208(x7)
                  sd  x27, 216(x7)
                  sd  x28, 224(x7)
                  sd  x29, 232(x7)
                  sd  x30, 240(x7)
                  sd  x31, 248(x7)
                  add x30, x7, zero
                  csrr x9, 0x342 # MCAUSE
                  srli x9, x9, 0x3f
                  beqz x9, 1f
                  j mmode_intr_handler
                  1: la x11, test_done
                  jalr x0, x11, 0

mmode_intr_vector_11:
                  addi x30, x30, -4
                  sd  x7, (x30)
                  add x7, x30, zero
                  addi x7, x7, -256
                  sd  x1, 8(x7)
                  sd  x2, 16(x7)
                  sd  x3, 24(x7)
                  sd  x4, 32(x7)
                  sd  x5, 40(x7)
                  sd  x6, 48(x7)
                  sd  x7, 56(x7)
                  sd  x8, 64(x7)
                  sd  x9, 72(x7)
                  sd  x10, 80(x7)
                  sd  x11, 88(x7)
                  sd  x12, 96(x7)
                  sd  x13, 104(x7)
                  sd  x14, 112(x7)
                  sd  x15, 120(x7)
                  sd  x16, 128(x7)
                  sd  x17, 136(x7)
                  sd  x18, 144(x7)
                  sd  x19, 152(x7)
                  sd  x20, 160(x7)
                  sd  x21, 168(x7)
                  sd  x22, 176(x7)
                  sd  x23, 184(x7)
                  sd  x24, 192(x7)
                  sd  x25, 200(x7)
                  sd  x26, 208(x7)
                  sd  x27, 216(x7)
                  sd  x28, 224(x7)
                  sd  x29, 232(x7)
                  sd  x30, 240(x7)
                  sd  x31, 248(x7)
                  add x30, x7, zero
                  csrr x9, 0x342 # MCAUSE
                  srli x9, x9, 0x3f
                  beqz x9, 1f
                  j mmode_intr_handler
                  1: la x11, test_done
                  jalr x0, x11, 0

mmode_intr_vector_12:
                  addi x30, x30, -4
                  sd  x7, (x30)
                  add x7, x30, zero
                  addi x7, x7, -256
                  sd  x1, 8(x7)
                  sd  x2, 16(x7)
                  sd  x3, 24(x7)
                  sd  x4, 32(x7)
                  sd  x5, 40(x7)
                  sd  x6, 48(x7)
                  sd  x7, 56(x7)
                  sd  x8, 64(x7)
                  sd  x9, 72(x7)
                  sd  x10, 80(x7)
                  sd  x11, 88(x7)
                  sd  x12, 96(x7)
                  sd  x13, 104(x7)
                  sd  x14, 112(x7)
                  sd  x15, 120(x7)
                  sd  x16, 128(x7)
                  sd  x17, 136(x7)
                  sd  x18, 144(x7)
                  sd  x19, 152(x7)
                  sd  x20, 160(x7)
                  sd  x21, 168(x7)
                  sd  x22, 176(x7)
                  sd  x23, 184(x7)
                  sd  x24, 192(x7)
                  sd  x25, 200(x7)
                  sd  x26, 208(x7)
                  sd  x27, 216(x7)
                  sd  x28, 224(x7)
                  sd  x29, 232(x7)
                  sd  x30, 240(x7)
                  sd  x31, 248(x7)
                  add x30, x7, zero
                  csrr x9, 0x342 # MCAUSE
                  srli x9, x9, 0x3f
                  beqz x9, 1f
                  j mmode_intr_handler
                  1: la x11, test_done
                  jalr x0, x11, 0

mmode_intr_vector_13:
                  addi x30, x30, -4
                  sd  x7, (x30)
                  add x7, x30, zero
                  addi x7, x7, -256
                  sd  x1, 8(x7)
                  sd  x2, 16(x7)
                  sd  x3, 24(x7)
                  sd  x4, 32(x7)
                  sd  x5, 40(x7)
                  sd  x6, 48(x7)
                  sd  x7, 56(x7)
                  sd  x8, 64(x7)
                  sd  x9, 72(x7)
                  sd  x10, 80(x7)
                  sd  x11, 88(x7)
                  sd  x12, 96(x7)
                  sd  x13, 104(x7)
                  sd  x14, 112(x7)
                  sd  x15, 120(x7)
                  sd  x16, 128(x7)
                  sd  x17, 136(x7)
                  sd  x18, 144(x7)
                  sd  x19, 152(x7)
                  sd  x20, 160(x7)
                  sd  x21, 168(x7)
                  sd  x22, 176(x7)
                  sd  x23, 184(x7)
                  sd  x24, 192(x7)
                  sd  x25, 200(x7)
                  sd  x26, 208(x7)
                  sd  x27, 216(x7)
                  sd  x28, 224(x7)
                  sd  x29, 232(x7)
                  sd  x30, 240(x7)
                  sd  x31, 248(x7)
                  add x30, x7, zero
                  csrr x9, 0x342 # MCAUSE
                  srli x9, x9, 0x3f
                  beqz x9, 1f
                  j mmode_intr_handler
                  1: la x11, test_done
                  jalr x0, x11, 0

mmode_intr_vector_14:
                  addi x30, x30, -4
                  sd  x7, (x30)
                  add x7, x30, zero
                  addi x7, x7, -256
                  sd  x1, 8(x7)
                  sd  x2, 16(x7)
                  sd  x3, 24(x7)
                  sd  x4, 32(x7)
                  sd  x5, 40(x7)
                  sd  x6, 48(x7)
                  sd  x7, 56(x7)
                  sd  x8, 64(x7)
                  sd  x9, 72(x7)
                  sd  x10, 80(x7)
                  sd  x11, 88(x7)
                  sd  x12, 96(x7)
                  sd  x13, 104(x7)
                  sd  x14, 112(x7)
                  sd  x15, 120(x7)
                  sd  x16, 128(x7)
                  sd  x17, 136(x7)
                  sd  x18, 144(x7)
                  sd  x19, 152(x7)
                  sd  x20, 160(x7)
                  sd  x21, 168(x7)
                  sd  x22, 176(x7)
                  sd  x23, 184(x7)
                  sd  x24, 192(x7)
                  sd  x25, 200(x7)
                  sd  x26, 208(x7)
                  sd  x27, 216(x7)
                  sd  x28, 224(x7)
                  sd  x29, 232(x7)
                  sd  x30, 240(x7)
                  sd  x31, 248(x7)
                  add x30, x7, zero
                  csrr x9, 0x342 # MCAUSE
                  srli x9, x9, 0x3f
                  beqz x9, 1f
                  j mmode_intr_handler
                  1: la x11, test_done
                  jalr x0, x11, 0

mmode_intr_vector_15:
                  addi x30, x30, -4
                  sd  x7, (x30)
                  add x7, x30, zero
                  addi x7, x7, -256
                  sd  x1, 8(x7)
                  sd  x2, 16(x7)
                  sd  x3, 24(x7)
                  sd  x4, 32(x7)
                  sd  x5, 40(x7)
                  sd  x6, 48(x7)
                  sd  x7, 56(x7)
                  sd  x8, 64(x7)
                  sd  x9, 72(x7)
                  sd  x10, 80(x7)
                  sd  x11, 88(x7)
                  sd  x12, 96(x7)
                  sd  x13, 104(x7)
                  sd  x14, 112(x7)
                  sd  x15, 120(x7)
                  sd  x16, 128(x7)
                  sd  x17, 136(x7)
                  sd  x18, 144(x7)
                  sd  x19, 152(x7)
                  sd  x20, 160(x7)
                  sd  x21, 168(x7)
                  sd  x22, 176(x7)
                  sd  x23, 184(x7)
                  sd  x24, 192(x7)
                  sd  x25, 200(x7)
                  sd  x26, 208(x7)
                  sd  x27, 216(x7)
                  sd  x28, 224(x7)
                  sd  x29, 232(x7)
                  sd  x30, 240(x7)
                  sd  x31, 248(x7)
                  add x30, x7, zero
                  csrr x9, 0x342 # MCAUSE
                  srli x9, x9, 0x3f
                  beqz x9, 1f
                  j mmode_intr_handler
                  1: la x11, test_done
                  jalr x0, x11, 0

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
                  addi x30, x30, -4
                  sd  x7, (x30)
                  add x7, x30, zero
                  addi x7, x7, -256
                  sd  x1, 8(x7)
                  sd  x2, 16(x7)
                  sd  x3, 24(x7)
                  sd  x4, 32(x7)
                  sd  x5, 40(x7)
                  sd  x6, 48(x7)
                  sd  x7, 56(x7)
                  sd  x8, 64(x7)
                  sd  x9, 72(x7)
                  sd  x10, 80(x7)
                  sd  x11, 88(x7)
                  sd  x12, 96(x7)
                  sd  x13, 104(x7)
                  sd  x14, 112(x7)
                  sd  x15, 120(x7)
                  sd  x16, 128(x7)
                  sd  x17, 136(x7)
                  sd  x18, 144(x7)
                  sd  x19, 152(x7)
                  sd  x20, 160(x7)
                  sd  x21, 168(x7)
                  sd  x22, 176(x7)
                  sd  x23, 184(x7)
                  sd  x24, 192(x7)
                  sd  x25, 200(x7)
                  sd  x26, 208(x7)
                  sd  x27, 216(x7)
                  sd  x28, 224(x7)
                  sd  x29, 232(x7)
                  sd  x30, 240(x7)
                  sd  x31, 248(x7)
                  add x30, x7, zero
                  csrr x9, 0x341 # MEPC
                  csrr x9, 0x342 # MCAUSE
                  li x19, 0x3 # BREAKPOINT
                  beq x9, x19, ebreak_handler
                  li x19, 0x8 # ECALL_UMODE
                  beq x9, x19, ecall_handler
                  li x19, 0x9 # ECALL_SMODE
                  beq x9, x19, ecall_handler
                  li x19, 0xb # ECALL_MMODE
                  beq x9, x19, ecall_handler
                  li x19, 0x1
                  beq x9, x19, instr_fault_handler
                  li x19, 0x5
                  beq x9, x19, load_fault_handler
                  li x19, 0x7
                  beq x9, x19, store_fault_handler
                  li x19, 0xc
                  beq x9, x19, pt_fault_handler
                  li x19, 0xd
                  beq x9, x19, pt_fault_handler
                  li x19, 0xf
                  beq x9, x19, pt_fault_handler
                  li x19, 0x2 # ILLEGAL_INSTRUCTION
                  beq x9, x19, illegal_instr_handler
                  csrr x19, 0x343 # MTVAL
                  1: la x11, test_done
                  jalr x1, x11, 0

ecall_handler:    
                  la x9, _start
                  sd x0, 0(x9)
                  sd x1, 8(x9)
                  sd x2, 16(x9)
                  sd x3, 24(x9)
                  sd x4, 32(x9)
                  sd x5, 40(x9)
                  sd x6, 48(x9)
                  sd x7, 56(x9)
                  sd x8, 64(x9)
                  sd x9, 72(x9)
                  sd x10, 80(x9)
                  sd x11, 88(x9)
                  sd x12, 96(x9)
                  sd x13, 104(x9)
                  sd x14, 112(x9)
                  sd x15, 120(x9)
                  sd x16, 128(x9)
                  sd x17, 136(x9)
                  sd x18, 144(x9)
                  sd x19, 152(x9)
                  sd x20, 160(x9)
                  sd x21, 168(x9)
                  sd x22, 176(x9)
                  sd x23, 184(x9)
                  sd x24, 192(x9)
                  sd x25, 200(x9)
                  sd x26, 208(x9)
                  sd x27, 216(x9)
                  sd x28, 224(x9)
                  sd x29, 232(x9)
                  sd x30, 240(x9)
                  sd x31, 248(x9)
                  la x11, write_tohost
                  jalr x0, x11, 0

instr_fault_handler:
                  add x7, x30, zero
                  ld  x1, 8(x7)
                  ld  x2, 16(x7)
                  ld  x3, 24(x7)
                  ld  x4, 32(x7)
                  ld  x5, 40(x7)
                  ld  x6, 48(x7)
                  ld  x7, 56(x7)
                  ld  x8, 64(x7)
                  ld  x9, 72(x7)
                  ld  x10, 80(x7)
                  ld  x11, 88(x7)
                  ld  x12, 96(x7)
                  ld  x13, 104(x7)
                  ld  x14, 112(x7)
                  ld  x15, 120(x7)
                  ld  x16, 128(x7)
                  ld  x17, 136(x7)
                  ld  x18, 144(x7)
                  ld  x19, 152(x7)
                  ld  x20, 160(x7)
                  ld  x21, 168(x7)
                  ld  x22, 176(x7)
                  ld  x23, 184(x7)
                  ld  x24, 192(x7)
                  ld  x25, 200(x7)
                  ld  x26, 208(x7)
                  ld  x27, 216(x7)
                  ld  x28, 224(x7)
                  ld  x29, 232(x7)
                  ld  x30, 240(x7)
                  ld  x31, 248(x7)
                  addi x7, x7, 256
                  add x30, x7, zero
                  ld  x7, (x30)
                  addi x30, x30, 4
                  mret

load_fault_handler:
                  add x7, x30, zero
                  ld  x1, 8(x7)
                  ld  x2, 16(x7)
                  ld  x3, 24(x7)
                  ld  x4, 32(x7)
                  ld  x5, 40(x7)
                  ld  x6, 48(x7)
                  ld  x7, 56(x7)
                  ld  x8, 64(x7)
                  ld  x9, 72(x7)
                  ld  x10, 80(x7)
                  ld  x11, 88(x7)
                  ld  x12, 96(x7)
                  ld  x13, 104(x7)
                  ld  x14, 112(x7)
                  ld  x15, 120(x7)
                  ld  x16, 128(x7)
                  ld  x17, 136(x7)
                  ld  x18, 144(x7)
                  ld  x19, 152(x7)
                  ld  x20, 160(x7)
                  ld  x21, 168(x7)
                  ld  x22, 176(x7)
                  ld  x23, 184(x7)
                  ld  x24, 192(x7)
                  ld  x25, 200(x7)
                  ld  x26, 208(x7)
                  ld  x27, 216(x7)
                  ld  x28, 224(x7)
                  ld  x29, 232(x7)
                  ld  x30, 240(x7)
                  ld  x31, 248(x7)
                  addi x7, x7, 256
                  add x30, x7, zero
                  ld  x7, (x30)
                  addi x30, x30, 4
                  mret

store_fault_handler:
                  add x7, x30, zero
                  ld  x1, 8(x7)
                  ld  x2, 16(x7)
                  ld  x3, 24(x7)
                  ld  x4, 32(x7)
                  ld  x5, 40(x7)
                  ld  x6, 48(x7)
                  ld  x7, 56(x7)
                  ld  x8, 64(x7)
                  ld  x9, 72(x7)
                  ld  x10, 80(x7)
                  ld  x11, 88(x7)
                  ld  x12, 96(x7)
                  ld  x13, 104(x7)
                  ld  x14, 112(x7)
                  ld  x15, 120(x7)
                  ld  x16, 128(x7)
                  ld  x17, 136(x7)
                  ld  x18, 144(x7)
                  ld  x19, 152(x7)
                  ld  x20, 160(x7)
                  ld  x21, 168(x7)
                  ld  x22, 176(x7)
                  ld  x23, 184(x7)
                  ld  x24, 192(x7)
                  ld  x25, 200(x7)
                  ld  x26, 208(x7)
                  ld  x27, 216(x7)
                  ld  x28, 224(x7)
                  ld  x29, 232(x7)
                  ld  x30, 240(x7)
                  ld  x31, 248(x7)
                  addi x7, x7, 256
                  add x30, x7, zero
                  ld  x7, (x30)
                  addi x30, x30, 4
                  mret

ebreak_handler:   
                  csrr  x9, 0x341
                  addi  x9, x9, 4
                  csrw  0x341, x9
                  add x7, x30, zero
                  ld  x1, 8(x7)
                  ld  x2, 16(x7)
                  ld  x3, 24(x7)
                  ld  x4, 32(x7)
                  ld  x5, 40(x7)
                  ld  x6, 48(x7)
                  ld  x7, 56(x7)
                  ld  x8, 64(x7)
                  ld  x9, 72(x7)
                  ld  x10, 80(x7)
                  ld  x11, 88(x7)
                  ld  x12, 96(x7)
                  ld  x13, 104(x7)
                  ld  x14, 112(x7)
                  ld  x15, 120(x7)
                  ld  x16, 128(x7)
                  ld  x17, 136(x7)
                  ld  x18, 144(x7)
                  ld  x19, 152(x7)
                  ld  x20, 160(x7)
                  ld  x21, 168(x7)
                  ld  x22, 176(x7)
                  ld  x23, 184(x7)
                  ld  x24, 192(x7)
                  ld  x25, 200(x7)
                  ld  x26, 208(x7)
                  ld  x27, 216(x7)
                  ld  x28, 224(x7)
                  ld  x29, 232(x7)
                  ld  x30, 240(x7)
                  ld  x31, 248(x7)
                  addi x7, x7, 256
                  add x30, x7, zero
                  ld  x7, (x30)
                  addi x30, x30, 4
                  mret

illegal_instr_handler:
                  csrr  x9, 0x341
                  addi  x9, x9, 4
                  csrw  0x341, x9
                  add x7, x30, zero
                  ld  x1, 8(x7)
                  ld  x2, 16(x7)
                  ld  x3, 24(x7)
                  ld  x4, 32(x7)
                  ld  x5, 40(x7)
                  ld  x6, 48(x7)
                  ld  x7, 56(x7)
                  ld  x8, 64(x7)
                  ld  x9, 72(x7)
                  ld  x10, 80(x7)
                  ld  x11, 88(x7)
                  ld  x12, 96(x7)
                  ld  x13, 104(x7)
                  ld  x14, 112(x7)
                  ld  x15, 120(x7)
                  ld  x16, 128(x7)
                  ld  x17, 136(x7)
                  ld  x18, 144(x7)
                  ld  x19, 152(x7)
                  ld  x20, 160(x7)
                  ld  x21, 168(x7)
                  ld  x22, 176(x7)
                  ld  x23, 184(x7)
                  ld  x24, 192(x7)
                  ld  x25, 200(x7)
                  ld  x26, 208(x7)
                  ld  x27, 216(x7)
                  ld  x28, 224(x7)
                  ld  x29, 232(x7)
                  ld  x30, 240(x7)
                  ld  x31, 248(x7)
                  addi x7, x7, 256
                  add x30, x7, zero
                  ld  x7, (x30)
                  addi x30, x30, 4
                  mret

pt_fault_handler: 
                  nop

.align 2
mmode_intr_handler:
                  csrr  x9, 0x300 # MSTATUS;
                  csrr  x9, 0x304 # MIE;
                  csrr  x9, 0x344 # MIP;
                  csrrc x9, 0x344, x9 # MIP;
                  add x7, x30, zero
                  ld  x1, 8(x7)
                  ld  x2, 16(x7)
                  ld  x3, 24(x7)
                  ld  x4, 32(x7)
                  ld  x5, 40(x7)
                  ld  x6, 48(x7)
                  ld  x7, 56(x7)
                  ld  x8, 64(x7)
                  ld  x9, 72(x7)
                  ld  x10, 80(x7)
                  ld  x11, 88(x7)
                  ld  x12, 96(x7)
                  ld  x13, 104(x7)
                  ld  x14, 112(x7)
                  ld  x15, 120(x7)
                  ld  x16, 128(x7)
                  ld  x17, 136(x7)
                  ld  x18, 144(x7)
                  ld  x19, 152(x7)
                  ld  x20, 160(x7)
                  ld  x21, 168(x7)
                  ld  x22, 176(x7)
                  ld  x23, 184(x7)
                  ld  x24, 192(x7)
                  ld  x25, 200(x7)
                  ld  x26, 208(x7)
                  ld  x27, 216(x7)
                  ld  x28, 224(x7)
                  ld  x29, 232(x7)
                  ld  x30, 240(x7)
                  ld  x31, 248(x7)
                  addi x7, x7, 256
                  add x30, x7, zero
                  ld  x7, (x30)
                  addi x30, x30, 4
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
