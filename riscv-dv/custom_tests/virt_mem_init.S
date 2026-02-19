.include "user_define.h"
.section .text
.globl _start
_start:           
                  .include "user_init.s"
                  csrr x5, 0xf14
                  li x6, 0
                  beq x5, x6, 0f

0: la x22, h0_start
jalr x0, x22, 0
h0_start:
                  li x30, 0x8000000000001105
                  csrw 0x301, x30
kernel_sp:        
                  la x19, kernel_stack_end

trap_vec_init:    
                  la x30, mtvec_handler
                  ori x30, x30, 1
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
                  li x0, 0xc
                  li x1, 0x234cd501
                  li x2, 0x80000000
                  li x3, 0x5
                  li x4, 0xb811ebd6
                  li x5, 0x334fde2b
                  li x6, 0x0
                  li x7, 0x0
                  li x8, 0xf6d28f91
                  li x9, 0xd
                  li x10, 0x80000000
                  li x11, 0xd9e5c63
                  li x12, 0x840e885a
                  li x13, 0x0
                  li x14, 0xf019f650
                  li x15, 0xf5c95384
                  li x16, 0x0
                  li x17, 0x0
                  li x18, 0xf371e381
                  li x20, 0x0
                  li x21, 0xb
                  li x22, 0x80000000
                  li x23, 0x80000000
                  li x24, 0x0
                  li x25, 0xf8b59210
                  li x26, 0xc9cc466b
                  li x27, 0xf
                  li x29, 0xbc16c8a3
                  li x30, 0xa
                  li x31, 0xfa68aa9b
                  la x28, user_stack_end
main:             
# ----------------------------------------------------------------
    # 1. PMP Setup (Essential for S-mode access)
    # ----------------------------------------------------------------
    li      t0, -1
    csrw    pmpaddr0, t0
    li      t0, 0x1F                # NAPOT + RWX
    csrw    pmpcfg0, t0

    # ----------------------------------------------------------------
    # 2. Setup Page Table (Identity Map)
    # ----------------------------------------------------------------
    
    # We place the Page Table 4KB after the DMEM Base
    li      s0, 0x80040000
    li      t1, 0x1000
    add     s0, s0, t1              # s0 = Page Table Physical Address (e.g., 0x08005000)

    # Clear the Page Table (4KB)
    li      t1, 4096
    mv      t2, s0
clear_loop:
    sd      zero, 0(t2)
    addi    t2, t2, 8
    addi    t1, t1, -8
    bnez    t1, clear_loop

    # --- CALCULATE PTE LOCATION (VPN[2]) ---
    # We need to find which 8-byte slot in the root table corresponds to 0x80040000.
    # Root Index = Virtual_Address >> 30
    li      t3, 0x80040000
    srli    t3, t3, 30              # t3 = Index (For 0x08004000, this becomes 0)
    
    # Calculate address of the PTE: Base + (Index * 8)
    slli    t4, t3, 3               # Index * 8
    add     t4, s0, t4              # t4 = Address of the PTE to write

    # --- CALCULATE PTE VALUE (Gigapage) ---
    # We are using a Gigapage, so the PPN must point to the 1GB aligned base.
    # For 0x08004000, the 1GB aligned base is 0x00000000.
    
    # Mask 0x80040000 to find the 1GB boundary (Keep top 2 bits of 32-bit addr)
    li      t5, 0xC0000000          # Mask for top 2 bits (1GB alignment)
    li      t2, 0x80040000
    and     t2, t2, t5              # t2 = 0x00000000 (Physical Base of Gigapage)

    # Shift PPN to position: (PA >> 12) << 10  ==> PA >> 2
    srli    t2, t2, 2               # t2 is now PPN << 10

    # Add flags (Leaf Gigapage: R/W/X all set)
    li      t5, (1 | 2 | 4 | 8 | 64 | 128)
    or      t2, t2, t5              # t2 = Final PTE Value

    # Write PTE to the Calculated Slot
    sd      t2, 0(t4)

    # ----------------------------------------------------------------
    # 3. Setup SATP
    # ----------------------------------------------------------------
    # PPN for SATP is the Physical PPN of the Root Table (s0)
    # satp.ppn = s0 >> 12
    srli    t0, s0, 12
    
    # Add Mode 8 (SV39)
    li      t1, 8
    slli    t1, t1, 60
    or      t0, t0, t1
    
    csrw    satp, t0
    # ----------------------------------------------------------------
    # 4. Switch to S-mode
    # ----------------------------------------------------------------
    # Setup mstatus to jump to Supervisor
    li      t0, 0x1800
    nop
    nop
    nop
    nop
    csrc    mstatus, t0
    li      t0, 0x0800
    nop
    nop
    nop
    nop
    csrs    mstatus, t0
    
    # Clear TVM bit so S-mode can manage satp later if needed
    li      t0, 0x00100000
    csrc    mstatus, t0

    # Setup return address
    la      t0, supervisor_entry
    csrw    mepc, t0

    mret
    supervisor_entry:
    # IF WE ARE HERE:
    # 1. Virtual Memory is ON (satp is active).
    # 2. We are in Supervisor Mode.
    # 3. Address translation worked (Identity map 0x8000xxxx -> 0x8000xxxx).
    
    nop
    nop
    
    # Visual Check: Write a "Success" magic number to a temporary register
    li      s1, 0xCAFEBABE


                  # li t0, 0xFFFFFFFF1c1e9fFF
                  # csrw    pmpcfg0, t0
                  #####################################################################
                  # 1. Clear PMP (if not locked yet)
                  #####################################################################
                  li      t0, 0
                  csrw    pmpcfg0, t0
                  csrw    pmpaddr0, t0
                  csrw    pmpaddr1, t0     # will be the TOR upper bound
              
                  #####################################################################
                  # 2. Create a TOR region: [0x00000000, 0x1000)
                  #####################################################################
              
                  # PMPADDR0 = 0 (lower bound for TOR)
                  li      t0, 0
                  csrw    pmpaddr0, t0
              
                  # PMPADDR1 = (0x1000 >> 2)
                  li      t0, (0x1000 >> 2)
                  csrw    pmpaddr1, t0
              
                  # PMPCFG0 entry 0 = TOR, R/W/X enabled, L=0 (for now)
                  # TOR=0b010, R=1 W=1 X=1 => 0b00011110 = 0x1E
                  li      t0, 0x1E
                  csrw    pmpcfg0, t0
              
                  #####################################################################
                  # 3. LOCK the region (set L bit)
                  #####################################################################
                  li      t0, 0x9E          # L | TOR | RWX
                  csrw    pmpcfg0, t0
              
                  #####################################################################
                  # 4. Attempt illegal writes: SHOULD BE IGNORED
                  #####################################################################
              
                  # Try to change config (should not change because L=1)
                  li      t1, 0x00
                  csrw    pmpcfg0, t1       # should be ignored
              
                  # Try to change PMPADDR0 lower bound (should be ignored)
                  li      t1, 0x12345
                  csrw    pmpaddr0, t1      # ignored
              
                  # Try to change PMPADDR1 upper bound (should be ignored)
                  li      t1, 0x22222
                  csrw    pmpaddr1, t1      # ignored
              
                  #####################################################################
                  # 5. Read back and verify PMPCFG0 and PMPADDR0/1
                  #####################################################################
              
                  csrr    t2, pmpcfg0
                  csrr    t3, pmpaddr0
                  csrr    t4, pmpaddr1
              
                  # t2 should still be 0x9E
                  # t3 should still be 0x0
                  # t4 should still be (0x1000 >> 2)

                  li           s2, 0x0 #start riscv_int_numeric_corner_stream_18
                  li           a7, 0x1066a283baa8b407
                  li           s1, 0xffffffffffffffff
                  li           gp, 0xffffffffffffffff
                  li           s0, 0xffffffffffffffff
                  li           a5, 0x8000000000000000
                  li           t6, 0x0
                  li           a3, 0x53659992c8299586
                  li           s4, 0x8000000000000000
                  li           a4, 0x3b9bbb63a70f3b3d
                  remu         a3, t6, a5
                  remuw        a4, a7, s4
                  addiw        a4, s1, 480
                  mulh         a5, gp, s1
                  mul          gp, s4, a5
                  rem          t6, s2, s4
                  auipc        s2, 993442
                  remuw        a5, a5, a5
                  div          a5, a3, t6
                  remw         t6, s4, a5
                  div          a5, s0, s0
                  divuw        s2, a4, t6
                  div          s4, a3, gp
                  remuw        a7, a7, gp
                  auipc        s2, 1042912
                  mulhu        s1, gp, s4
                  auipc        s4, 1031805
                  remw         gp, a5, s4
                  div          s1, s2, s2
                  add          t6, t6, t6
                  divw         a5, s0, a5
                  rem          a3, t6, t6
                  divu         s1, s4, a3
                  rem          a5, t6, a5
                  auipc        s1, 698231
                  divw         s4, a3, a7
                  auipc        s0, 981568
                  remu         t6, s1, t6 #end riscv_int_numeric_corner_stream_18
                  li           s5, 0x3a58834ef961723a #start riscv_int_numeric_corner_stream_11
                  li           t4, 0xffffffffffffffff
                  li           a4, 0x8000000000000000
                  li           a2, 0x8000000000000000
                  li           sp, 0xffffffffffffffff
                  li           ra, 0x8000000000000000
                  li           s4, 0x1597f1502891789
                  li           a5, 0x61f5ce4cf4e983cc
                  li           a6, 0xffffffffffffffff
                  li           t2, 0x8000000000000000
                  div          a5, sp, s5
                  mul          sp, a5, sp
                  lui          ra, 1011920
                  add          t2, a5, ra
                  mulhsu       a2, s4, t2
                  rem          sp, s4, a5
                  auipc        sp, 1046599
                  addw         t4, a5, s5
                  subw         a4, s5, t2
                  rem          sp, t2, t2
                  divu         ra, s5, s4
                  mulh         ra, a2, a2
                  lui          sp, 234581
                  mulh         a4, a5, ra
                  mulhsu       t2, sp, a5
                  subw         ra, sp, t4
                  remw         s4, t2, t4
                  auipc        s4, 755556
                  mulw         ra, t4, s4 #end riscv_int_numeric_corner_stream_11
                  li           a4, 0x37aef8077f960d37 #start riscv_int_numeric_corner_stream_19
                  li           s0, 0x8000000000000000
                  li           t1, 0xc6b809b06a7a1a5e
                  li           s2, 0x0
                  li           s9, 0xffffffffffffffff
                  li           s11, 0xffffffffffffffff
                  li           a6, 0x8000000000000000
                  li           a7, 0x0
                  li           s7, 0x0
                  li           t0, 0x8000000000000000
                  addiw        s2, s11, 26
                  subw         s9, a4, s0
                  divuw        s11, a7, a7
                  lui          s9, 967894
                  add          a6, s0, a6
                  mul          a6, t1, t1
                  rem          a6, s7, s7
                  add          a6, t0, s7
                  div          t0, s0, a6
                  mul          a4, a4, t1
                  rem          a4, s11, t1
                  lui          s11, 720654
                  mulhsu       s2, s2, t1
                  remuw        a4, t1, s7
                  remw         s0, s9, s7
                  remuw        t1, t0, s0
                  divuw        s9, a4, t0
                  addiw        a4, a4, -372
                  remw         t1, a6, a7 #end riscv_int_numeric_corner_stream_19
                  li           a0, 0x0 #start riscv_int_numeric_corner_stream_16
                  li           a7, 0x0
                  li           s2, 0xffffffffffffffff
                  li           a6, 0xffffffffffffffff
                  li           t6, 0xffffffffffffffff
                  li           s10, 0x6f6095e7cf9f1b15
                  li           s9, 0x0
                  li           t4, 0x15e469ee7e56a6b8
                  li           gp, 0x0
                  li           s1, 0xffffffffffffffff
                  addi         s10, s2, 1882
                  divuw        a6, s1, s1
                  remuw        s2, s10, a0
                  rem          s9, t4, gp
                  remuw        a7, s1, s2
                  auipc        gp, 499131
                  remu         t4, s10, a0
                  addw         s10, t6, a0
                  remuw        t6, t6, s9
                  addw         gp, a6, s1
                  remw         s10, s1, a6
                  mulh         s9, s10, s2
                  rem          t6, gp, s9
                  auipc        a6, 489501
                  remu         gp, s1, s2
                  mulhu        s9, t6, t6
                  mul          a0, a6, s10
                  divw         a7, a7, t6
                  divuw        a6, t4, t6
                  remw         s2, s2, a6
                  addiw        a6, a7, -436
                  lui          gp, 873579 #end riscv_int_numeric_corner_stream_16
                  li           t0, 0xffffffffffffffff #start riscv_int_numeric_corner_stream_5
                  li           t2, 0x0
                  li           ra, 0xffffffffffffffff
                  li           a4, 0xffffffffffffffff
                  li           a2, 0x0
                  li           a7, 0xffffffffffffffff
                  li           s4, 0xffffffffffffffff
                  li           s2, 0x8000000000000000
                  li           gp, 0x8000000000000000
                  li           t5, 0x892585484fb88f3d
                  remw         gp, s4, ra
                  mulhsu       t0, gp, s2
                  sub          ra, s2, t5
                  divw         t5, t5, gp
                  lui          t5, 964273
                  remuw        t2, t5, ra
                  remuw        t0, s4, a4
                  addw         t2, t5, t0
                  divu         t5, ra, t5
                  addw         a7, t2, a4
                  sub          t5, a2, gp
                  remuw        ra, a7, a2
                  mulhu        gp, a2, a2
                  rem          s4, ra, ra
                  divu         s4, a4, t2
                  remu         t2, gp, a2
                  divu         ra, t5, a7
                  mulh         a4, gp, a7
                  addi         a2, gp, -1556
                  addiw        t5, gp, 72
                  auipc        s4, 1046058
                  auipc        s2, 760714
                  div          t5, t2, t0
                  addw         t2, t2, t5
                  div          t2, t0, t2
                  lui          a4, 196125
                  div          s4, s2, gp
                  remuw        t0, gp, s2 #end riscv_int_numeric_corner_stream_5
                  li           t1, 0x23eec17a682d71ab #start riscv_int_numeric_corner_stream_12
                  li           t4, 0x8000000000000000
                  li           s11, 0x0
                  li           tp, 0x27b4bc2cff040d24
                  li           t2, 0xffffffffffffffff
                  li           s1, 0xe2a48fb696bc44e0
                  li           a7, 0x47db625779cdf644
                  li           s2, 0x1dfecb980e8de6d0
                  li           s9, 0x0
                  li           a1, 0x0
                  divw         t4, tp, a1
                  mulhsu       s11, t2, t2
                  divw         s11, s11, s11
                  remw         s2, t2, a1
                  divuw        a1, a7, tp
                  mulw         s9, a1, t4
                  div          s11, a7, s2
                  lui          t1, 586323
                  divuw        t4, t2, s11
                  lui          t1, 839387
                  sub          a1, t2, s2
                  mulh         s1, tp, a7
                  rem          s11, s9, s11
                  divu         t1, s9, s2
                  div          tp, t1, a1
                  mul          s1, s2, a1
                  sub          s11, a7, a1
                  rem          a1, tp, a7
                  subw         s11, t4, a1
                  divuw        t4, s11, t4
                  nop
                  addiw        s9, a1, -1187
                  divu         a7, tp, s11
                  divw         s1, s1, t4
                  divu         s9, s9, t2
                  mul          s2, tp, a1
                  addiw        a1, a1, -1906
                  divw         t1, s11, t2 #end riscv_int_numeric_corner_stream_12
                  li           s7, 0xafb352db66c6df05 #start riscv_int_numeric_corner_stream_6
                  li           s9, 0x8000000000000000
                  li           tp, 0x0
                  li           gp, 0xffffffffffffffff
                  li           a5, 0xffffffffffffffff
                  li           t2, 0x0
                  li           ra, 0x81752ddbb42560bc
                  li           a0, 0x16513e8cd4c91d07
                  li           s1, 0x0
                  li           t1, 0x0
                  remuw        s1, tp, tp
                  rem          t1, tp, t1
                  divuw        a5, gp, s1
                  nop
                  mulhsu       t2, tp, s9
                  lui          s1, 914814
                  add          tp, tp, gp
                  remuw        gp, s7, a5
                  remw         a5, s7, gp
                  remu         gp, s7, tp
                  mulhu        a5, s9, tp
                  mulhu        s9, tp, s9
                  lui          a5, 957002
                  sub          s7, tp, a5
                  remw         a0, tp, s1
                  subw         tp, tp, s7
                  addi         t2, a0, -840
                  divw         s9, tp, s9
                  remuw        tp, a0, a5
                  add          t2, ra, s7
                  mulhsu       s7, t2, t2
                  nop #end riscv_int_numeric_corner_stream_6
                  li           s1, 0xffffffffffffffff #start riscv_int_numeric_corner_stream_4
                  li           a4, 0x8000000000000000
                  li           t5, 0x8000000000000000
                  li           a6, 0x8000000000000000
                  li           t4, 0x4a2d18f72d874b99
                  li           a1, 0x8000000000000000
                  li           t2, 0xb0885ed6056b17f4
                  li           a5, 0x34625b3532211c28
                  li           t0, 0x0
                  li           ra, 0xffffffffffffffff
                  mulhsu       t4, t0, a4
                  nop
                  mul          a5, t5, a5
                  addw         t2, s1, t2
                  remu         t0, a1, t4
                  lui          t5, 550205
                  rem          t2, t0, a1
                  mulhu        ra, t0, t5
                  addi         s1, t4, 790
                  add          a4, t2, t2
                  mulhu        a1, t2, a4
                  mul          ra, a4, ra
                  auipc        a4, 1040874
                  remw         t2, a5, s1
                  mulh         t4, t0, s1
                  addi         t4, t0, 62
                  remw         a4, a1, a6 #end riscv_int_numeric_corner_stream_4
                  sllw         sp, gp, s1
                  addi         t0, a1, -1330
                  c.li         a3, 23
                  rem          t5, t1, a5
                  sra          ra, gp, a3
                  srliw        a4, t5, 26
                  c.sub        a1, a4
                  c.xor        a3, a3
                  lui          tp, 882109
                  c.andi       a4, 26
                  srli         s9, t2, 13
                  c.slli       s8, 23
                  subw         t0, s7, t6
                  c.addw       a3, s0
                  mulhu        a2, t2, a3
                  mulhsu       a4, t0, a6
                  srl          t5, ra, a0
                  c.xor        a5, a4
                  sllw         ra, s4, s3
                  mulw         s1, t1, gp
                  sub          a6, gp, a5
                  divu         a7, t0, s10
                  sltiu        a6, gp, -13
                  srliw        gp, t3, 4
                  srl          a7, s8, s0
                  xor          a7, s7, ra
                  mulh         ra, s2, t5
                  divu         a3, a0, a7
                  lui          a1, 1046187
                  srli         t4, a3, 40
                  c.xor        a1, s0
                  c.addi16sp   sp, 208
                  sltiu        a6, s0, 635
                  srliw        s11, s7, 28
                  or           a1, tp, s9
                  slt          t4, a3, a2
                  c.mv         s1, a7
                  c.mv         a3, a0
                  srl          s11, s9, t0
                  sra          a2, s7, a5
                  xor          s8, s3, s5
                  c.slli       s2, 10
                  srlw         s10, a1, a0
                  lui          a3, 651386
                  srliw        a1, tp, 10
                  c.or         a1, a5
                  remw         tp, t5, s10
                  c.addi16sp   sp, 16
                  c.andi       a2, -1
                  sllw         a6, s11, a5
                  addw         s8, t5, t5
                  c.and        s0, a2
                  divu         tp, a5, t4
                  c.addw       a0, a3
                  xori         s8, a0, -1670
                  c.or         a3, s1
                  srai         zero, a7, 30
                  mulhsu       s5, a0, gp
                  c.addiw      s5, -1
                  add          a7, s11, t3
                  and          t0, s10, a3
                  c.srli       a2, 15
                  srli         gp, s7, 41
                  slli         t0, tp, 3
                  mulhsu       a1, a1, t4
                  srl          t6, a4, a2
                  rem          a7, s7, s1
                  slti         sp, a2, -1764
                  remw         s10, a2, s1
                  remw         t5, s1, a6
                  and          s2, a4, a7
                  subw         s1, a7, s9
                  srai         a6, zero, 57
                  c.lui        s2, 15
                  mulhsu       t5, s3, t0
                  c.add        t5, a2
                  addiw        a5, a7, -1499
                  c.andi       s0, -1
                  srliw        t4, s10, 29
                  xori         a7, s10, 647
                  c.li         t0, -1
                  c.addi16sp   sp, 336
                  or           s9, a3, s11
                  remuw        gp, a5, gp
                  c.sub        s0, a4
                  c.slli       a7, 12
                  li           sp, 0xffffffffffffffff #start riscv_int_numeric_corner_stream_7
                  li           s4, 0x8000000000000000
                  li           a2, 0xffffffffffffffff
                  li           t0, 0x7be775ab7694f03b
                  li           s1, 0x0
                  li           s5, 0x8000000000000000
                  li           a1, 0x3488c0d316c80379
                  li           a4, 0xffffffffffffffff
                  li           a0, 0xffffffffffffffff
                  li           s2, 0xb6148252e337edbc
                  mulhsu       sp, s5, a4
                  lui          sp, 751348
                  remuw        a4, s2, sp
                  mulh         s2, a1, s1
                  div          a1, s5, sp
                  mulw         a1, a0, a1
                  auipc        a2, 1008463
                  remw         a4, s1, a0
                  remw         s1, a2, a1
                  mulhsu       a1, a4, s4
                  remu         a2, s2, a4
                  divw         s2, t0, s4
                  mulhsu       a2, s1, sp
                  divuw        s2, t0, s4
                  addiw        a0, a0, -752
                  divu         sp, a1, s2 #end riscv_int_numeric_corner_stream_7
                  sltiu        s10, zero, 1576
                  sltiu        s1, a0, 384
                  srl          a5, s7, a5
                  slt          s9, sp, s2
                  c.add        t4, a1
                  addiw        sp, gp, -428
                  divu         s5, a5, s10
                  remuw        a1, t4, t6
                  c.addiw      t6, -1
                  mulhu        t6, t6, t4
                  slti         t5, s9, 37
                  c.slli       a1, 28
                  subw         a7, t2, t2
                  c.mv         s0, s2
                  c.addiw      s1, -1
                  mul          t5, t2, t6
                  srlw         t6, a5, a5
                  mulw         t4, t2, a3
                  c.sub        a4, a0
                  c.xor        a3, s0
                  c.andi       s1, -1
                  sra          a7, a5, t1
                  srlw         zero, t0, s4
                  rem          a0, t4, s4
                  sltiu        t5, zero, -1554
                  c.srli       a3, 31
                  c.or         a5, s1
                  addiw        s2, s10, 1306
                  sltiu        ra, s7, -660
                  sra          tp, t1, a0
                  c.sub        s0, s0
                  c.nop
                  lui          zero, 523855
                  sltiu        t0, s10, -1822
                  srlw         s11, tp, s4
                  c.srai       a2, 29
                  srl          t0, s1, t4
                  c.addi       s5, -1
                  remu         zero, a5, s10
                  slliw        a4, t4, 25
                  addi         a4, s8, -789
                  c.slli       s5, 27
                  c.add        t0, s4
                  or           t0, t0, s10
                  addw         gp, t4, sp
                  mulh         t5, t4, t3
                  c.add        t4, t0
                  divw         zero, s2, ra
                  c.add        s9, s0
                  lui          gp, 1044633
                  addiw        t1, t4, -1421
                  auipc        gp, 971317
                  addi         zero, a3, -1968
                  slt          zero, s10, gp
                  sraw         t6, t3, tp
                  srai         zero, s0, 51
                  sub          a1, s6, a7
                  xori         s9, a6, 1327
                  c.slli       sp, 25
                  addiw        s8, s3, 758
                  ori          s4, s3, -994
                  mulh         a7, sp, t5
                  c.andi       a1, -1
                  slli         s5, a4, 11
                  sll          s2, s0, s7
                  mulhu        s11, a6, tp
                  divu         t5, a1, t4
                  sub          t5, t1, sp
                  sltiu        s10, s3, -1345
                  c.srli       a3, 10
                  mulhu        a2, a4, s9
                  rem          a4, s11, s9
                  mulhu        s1, t4, a6
                  auipc        s0, 653765
                  c.and        a1, a5
                  mul          a3, ra, t5
                  mulw         a4, s8, s6
                  auipc        a3, 915770
                  c.and        a1, a1
                  or           s7, zero, t5
                  c.subw       a0, a0
                  sllw         ra, s8, s6
                  divw         s5, s8, tp
                  c.addi4spn   a4, sp, 912
                  slt          tp, s1, s11
                  remw         zero, a1, s8
                  sllw         s4, t4, t4
                  slliw        s9, a2, 11
                  c.xor        a1, a3
                  c.or         s0, a3
                  sltiu        s1, s9, 1565
                  slti         s8, a1, 1194
                  c.srli       a5, 7
                  and          sp, gp, s0
                  c.addw       a5, a0
                  divu         sp, a5, a5
                  sltiu        a1, s0, 2031
                  nop
                  c.addi       s7, 12
                  c.or         s1, a4
                  sra          s10, s2, s7
                  mulhu        s11, zero, zero
                  srai         zero, t5, 11
                  ori          a7, s11, 1703
                  srai         s10, s2, 6
                  addi         t0, a7, 1287
                  divw         sp, s2, s0
                  lui          t5, 1033696
                  nop
                  sltu         a3, t3, sp
                  c.and        s1, s0
                  c.addi4spn   a4, sp, 400
                  c.subw       a4, a3
                  srlw         s7, s9, a5
                  c.subw       a4, a4
                  c.mv         a4, t3
                  c.lui        a7, 6
                  c.andi       s1, -1
                  rem          s4, t0, s9
                  c.and        a1, a3
                  sra          tp, a6, tp
                  c.addi       t2, 30
                  mulw         s2, t4, a4
                  addiw        a7, gp, -1842
                  sub          s4, t0, s11
                  xori         s10, s6, 1218
                  div          t0, a2, ra
                  xori         a7, zero, 147
                  c.add        s7, s7
                  c.addi4spn   a3, sp, 160
                  xor          a7, s0, a4
                  mulw         s2, t5, a4
                  c.subw       a5, s0
                  rem          s8, s9, s6
                  c.addiw      s7, 27
                  c.mv         sp, s2
                  subw         a4, ra, ra
                  c.sub        a4, a2
                  div          s11, s10, t3
                  c.slli       s1, 12
                  c.subw       a4, a5
                  xori         ra, s2, -1072
                  mulh         a5, t3, a2
                  xori         t2, t0, 935
                  c.addi4spn   a2, sp, 432
                  slliw        ra, s2, 19
                  subw         a0, sp, a4
                  remuw        t2, s1, a6
                  sltu         a5, s9, s0
                  sraw         s9, t1, s1
                  c.addi16sp   sp, -16
                  andi         t0, a1, -671
                  c.slli       t4, 8
                  mulhsu       sp, sp, s5
                  c.srai       a0, 31
                  c.nop
                  add          a2, s6, t0
                  c.nop
                  and          s7, a7, t3
                  lui          s5, 176153
                  slli         t5, s1, 62
                  c.andi       a3, -1
                  addi         s4, s5, 1873
                  srliw        t1, a2, 2
                  c.and        a0, a2
                  divw         s10, s1, a0
                  xor          tp, s4, t4
                  c.addi16sp   sp, 304
                  mul          s7, a1, a7
                  sltu         s7, a2, t3
                  c.addi16sp   sp, -16
                  mulhsu       a4, sp, a0
                  slli         t6, a7, 18
                  sraw         zero, a7, t1
                  auipc        t4, 977552
                  c.andi       a3, -1
                  c.mv         s11, s0
                  c.slli       sp, 11
                  c.lui        s9, 7
                  addi         s11, t3, 302
                  c.srai       a5, 30
                  c.xor        a1, a0
                  srai         t4, sp, 38
                  mulhu        s0, s5, s5
                  sllw         t0, s5, t4
                  sltu         t1, a2, a6
                  rem          gp, s0, a1
                  slli         t5, s0, 25
                  c.srai       a0, 22
                  c.mv         s1, a3
                  auipc        gp, 1025920
                  srliw        t2, s7, 27
                  c.addw       a5, a0
                  remuw        a3, s7, s10
                  c.srai       a4, 26
                  sraw         a3, s5, gp
                  sra          a1, a6, s7
                  sltu         ra, s7, gp
                  srliw        a5, t2, 19
                  sll          a3, ra, sp
                  remw         tp, a5, ra
                  addiw        t6, gp, 1552
                  sub          t5, s6, t6
                  srl          s9, s8, ra
                  c.addi4spn   s0, sp, 704
                  sltiu        a1, t1, 864
                  c.lui        a2, 18
                  ori          t6, t6, 1403
                  sllw         t0, a2, a7
                  lui          s9, 778004
                  c.subw       a0, a4
                  xori         a0, t0, -1485
                  c.addw       a1, s1
                  sltiu        s1, a0, 1583
                  mulw         a2, t2, tp
                  xori         a6, t4, 1002
                  sraw         t0, a7, t0
                  c.addi4spn   a3, sp, 560
                  slliw        a6, a7, 4
                  slt          a6, tp, s1
                  c.lui        gp, 20
                  sra          s8, t0, s2
                  mulw         s5, s8, sp
                  xori         s8, a7, 332
                  c.add        s7, a6
                  div          t6, t4, gp
                  remuw        s10, t3, t4
                  c.add        s1, a5
                  xori         t5, s4, -744
                  mulh         a1, a0, t3
                  srliw        t0, s1, 12
                  xor          ra, t1, s9
                  sraw         a1, s0, s6
                  c.li         a2, -1
                  slti         t0, s4, -1602
                  auipc        ra, 1036424
                  c.sub        a4, s1
                  c.xor        a1, a1
                  auipc        s4, 907341
                  xor          a5, s8, s4
                  mulhu        a7, s4, s11
                  mulhsu       t5, a5, t6
                  c.slli       s2, 2
                  div          t4, t3, s8
                  sltu         t2, a5, a5
                  divu         a2, s5, s9
                  mulhsu       a4, a0, a4
                  addi         s7, t6, 1711
                  auipc        a5, 876250
                  xor          a1, a7, s8
                  nop
                  li           s4, 0xffffffffffffffff #start riscv_int_numeric_corner_stream_3
                  li           tp, 0x0
                  li           a5, 0x440605bbef3dec57
                  li           s0, 0xffffffffffffffff
                  li           s5, 0x66bd4e057f7c8af6
                  li           a0, 0x0
                  li           s9, 0x8000000000000000
                  li           sp, 0x8000000000000000
                  li           t2, 0x3af9221dfc95172c
                  li           s8, 0x0
                  remu         tp, s0, s9
                  rem          a0, sp, s9
                  remuw        s8, s0, sp
                  rem          a5, s0, sp
                  mulw         a0, s0, sp
                  addw         a5, s8, a0
                  mulhsu       sp, a5, s0
                  addiw        a0, sp, 581
                  divuw        s5, s8, s9
                  add          t2, a0, sp
                  auipc        s9, 1046928
                  mulh         sp, a5, sp
                  divw         s0, a0, s8
                  addw         s8, s8, s8
                  sub          t2, t2, s8
                  subw         s0, s5, s5
                  addiw        t2, s9, 1818
                  rem          sp, s9, s9
                  sub          a0, sp, s4
                  remw         sp, t2, s5
                  div          s0, s4, s0
                  mulhsu       tp, s8, a5
                  lui          a5, 913447
                  divuw        s0, t2, sp
                  mul          tp, s4, s0
                  rem          s9, s9, a5
                  auipc        a5, 1046187
                  subw         tp, s8, s9 #end riscv_int_numeric_corner_stream_3
                  slt          a0, sp, s9
                  c.addi       s0, 29
                  c.and        a0, s0
                  ori          a0, t6, -321
                  divu         s8, s11, a7
                  srlw         a6, s3, a1
                  andi         s2, t4, -215
                  sltiu        a0, ra, -1666
                  c.add        s2, s1
                  srlw         t2, s7, s7
                  srl          ra, a6, tp
                  c.mv         s7, t3
                  slt          gp, s11, s11
                  c.and        a3, a0
                  ori          t1, s10, 184
                  remw         a6, t3, t3
                  c.nop
                  c.slli       a3, 16
                  ori          s2, a6, -27
                  sltu         a5, t0, s11
                  slli         sp, t1, 39
                  c.lui        s1, 17
                  srl          tp, s11, sp
                  nop
                  c.nop
                  andi         a2, s3, -591
                  c.srli       a0, 20
                  subw         s8, a3, t5
                  xor          s10, a4, s10
                  xor          s7, a7, a6
                  sraw         s4, s4, s6
                  nop
                  divu         ra, ra, s4
                  divu         t1, s4, s10
                  addiw        sp, ra, 990
                  c.and        a2, a5
                  c.addi       gp, 13
                  c.xor        a4, a0
                  slli         sp, t6, 48
                  divu         a3, a7, t3
                  c.addw       a2, a2
                  c.addi16sp   sp, 192
                  srlw         s10, s8, s0
                  sltu         gp, t6, ra
                  slli         s10, s5, 45
                  addi         a7, a2, 1879
                  auipc        a2, 927641
                  andi         s5, s8, 1750
                  addw         t2, s7, t3
                  mulhsu       s10, t0, s0
                  sraw         s0, ra, t2
                  slliw        t6, t2, 11
                  c.or         s1, a3
                  mulw         s1, a3, s10
                  xor          t4, zero, s4
                  remuw        s9, gp, t5
                  slt          a3, t5, ra
                  mul          sp, t0, t4
                  addiw        zero, t5, -1505
                  xori         s0, s1, 1456
                  remuw        s1, a5, sp
                  andi         t6, s9, -1640
                  divuw        a2, a3, gp
                  srli         a2, s6, 10
                  add          s0, zero, s2
                  c.mv         sp, s10
                  div          a5, s2, t5
                  c.lui        a2, 30
                  or           a1, a4, s4
                  c.mv         s7, s5
                  sra          s0, zero, s4
                  ori          a5, a6, -735
                  slti         a7, tp, -550
                  sraw         a3, t1, s3
                  remu         t4, tp, a1
                  mulh         s9, a6, t1
                  ori          s4, t2, 1295
                  div          t6, s4, a0
                  slliw        t1, s9, 2
                  c.add        a6, s8
                  slt          s0, s4, t5
                  c.sub        s1, a2
                  c.subw       s1, a3
                  c.add        a5, a2
                  subw         sp, s11, s7
                  c.and        a4, a2
                  slt          a4, t0, a2
                  remuw        t2, s11, a4
                  div          s7, a3, tp
                  ori          s9, a4, 1631
                  auipc        s0, 916817
                  slli         t6, a2, 10
                  auipc        zero, 726929
                  remuw        sp, t6, a0
                  xori         s10, s6, 148
                  sra          t6, tp, a2
                  c.or         a4, a1
                  c.sub        s0, s1
                  srlw         s11, gp, a3
                  sllw         t4, a5, s1
                  mulhsu       s5, s3, gp
                  sltu         t6, t4, s10
                  c.slli       a0, 4
                  c.subw       a1, a0
                  c.srli       a3, 10
                  ori          a2, ra, 666
                  srl          s4, t2, s9
                  div          s5, a2, t0
                  srliw        t0, a6, 18
                  divu         zero, gp, a5
                  addw         ra, s10, s9
                  srl          s8, a7, zero
                  srai         sp, t5, 50
                  c.addw       a4, a5
                  sraw         s11, s7, s4
                  div          t5, t1, s7
                  and          t4, s5, a1
                  c.addw       a4, s1
                  divuw        s4, t0, s9
                  sraw         t5, s8, t1
                  divw         a1, s11, s4
                  nop
                  mul          s2, zero, t1
                  c.subw       a1, s1
                  add          t2, s3, a7
                  addiw        a2, s2, 1640
                  mulhsu       s8, s5, t3
                  c.li         s11, 13
                  c.li         s11, -1
                  c.srai       a2, 12
                  slt          a0, a0, t4
                  slliw        a2, s5, 12
                  c.andi       s0, -1
                  srl          t6, tp, a4
                  srliw        a5, s0, 23
                  c.srai       s1, 21
                  addi         s10, t2, -351
                  sltiu        s0, a7, 2008
                  c.sub        a2, a0
                  auipc        zero, 1026320
                  remuw        t0, s1, t0
                  slti         t1, t2, -1631
                  divu         a5, s7, s0
                  addi         s10, s4, 1016
                  c.addw       a2, a3
                  addiw        t6, s4, -740
                  and          a2, sp, s5
                  c.and        a2, s0
                  rem          t0, t6, t5
                  sltu         s7, a1, a0
                  mulhsu       ra, a4, s6
                  subw         gp, t2, a5
                  c.addiw      a3, -1
                  c.addi16sp   sp, -16
                  c.nop
                  sraw         t0, s5, s1
                  c.srli       a2, 23
                  mulhu        a5, s4, s8
                  ori          s8, a7, 393
                  sltiu        s10, gp, -759
                  c.lui        a6, 23
                  addw         t5, a4, a5
                  subw         a6, t0, t5
                  c.add        a0, s10
                  c.sub        s1, s1
                  c.li         s5, -1
                  c.subw       s1, a3
                  c.addi16sp   sp, -16
                  mulh         s7, t5, zero
                  c.addw       a2, a2
                  c.xor        a3, s0
                  divuw        gp, zero, s7
                  slt          ra, s11, t0
                  divuw        t0, a1, ra
                  c.subw       a4, s1
                  rem          s10, s4, s2
                  c.add        a5, a5
                  sllw         s2, s10, a4
                  auipc        t0, 1040412
                  divw         s0, zero, zero
                  c.mv         s5, t6
                  srai         s2, a6, 16
                  sltu         s5, s9, sp
                  c.add        a5, t2
                  sraiw        t0, t0, 30
                  addiw        a0, s0, -285
                  srlw         s5, a1, a7
                  mulw         s4, zero, s9
                  c.andi       a3, 27
                  andi         t5, s10, -143
                  subw         a7, zero, t2
                  c.and        a4, s0
                  addi         s5, s0, 1294
                  div          s5, a5, gp
                  div          zero, s6, s10
                  c.slli       t0, 28
                  c.srai       s0, 28
                  auipc        s10, 719871
                  subw         a1, s5, s4
                  divw         s4, zero, tp
                  c.srli       a1, 28
                  c.xor        s0, s0
                  srl          s2, s3, s5
                  c.li         s0, 19
                  sltiu        s5, a7, -1590
                  mulhsu       a7, t5, a5
                  subw         gp, t0, t1
                  sltu         a1, a0, s11
                  c.lui        t2, 5
                  mul          t5, a4, a7
                  c.addi16sp   sp, -16
                  remw         a5, s0, t4
                  auipc        a7, 777361
                  c.subw       a3, s0
                  andi         t4, s5, -1061
                  addw         a7, a0, gp
                  and          a0, t1, zero
                  addw         tp, s10, ra
                  nop
                  mul          t4, s4, s0
                  lui          a3, 847982
                  div          s10, t0, s2
                  divw         gp, t6, s2
                  mulw         a4, a3, t5
                  slliw        s2, t1, 26
                  divw         s9, a5, s5
                  c.srli       a0, 13
                  auipc        sp, 1037075
                  slti         a6, s4, 1039
                  andi         a7, t1, -479
                  sll          t4, a4, t6
                  and          t0, t2, t3
                  div          s9, s8, ra
                  ori          s11, s3, 445
                  divu         a0, s6, s10
                  srlw         s10, t1, a3
                  mul          s7, s7, a1
                  c.srai       a2, 27
                  sraiw        t5, s1, 6
                  srl          a5, s6, s0
                  c.addi       s0, -1
                  add          s11, s1, a4
                  remu         t0, t0, a3
                  c.add        s4, s5
                  c.add        s8, a2
                  c.subw       a3, a5
                  c.slli       s8, 19
                  c.slli       a0, 23
                  divu         t4, s3, s8
                  addi         t1, s4, -1861
                  ori          a1, a3, 1908
                  sub          t2, a6, a2
                  srl          ra, s2, t3
                  c.mv         ra, s2
                  auipc        a0, 1046716
                  c.xor        a3, a5
                  c.addw       a4, a1
                  remw         t2, a1, s7
                  sraw         a2, a7, t6
                  addiw        gp, a0, 403
                  sra          s8, s1, s10
                  slti         ra, gp, -2037
                  sub          t6, ra, s4
                  sltu         ra, t1, s11
                  addw         a6, a4, a7
                  remu         s9, s2, tp
                  add          t4, a3, a3
                  div          sp, s0, t2
                  slti         s7, s5, -963
                  c.or         s1, a4
                  sll          s9, t4, a1
                  addiw        a7, t2, -1141
                  nop
                  sll          s11, a5, s10
                  slliw        zero, s0, 29
                  c.addi       tp, 17
                  slli         s4, a3, 31
                  c.mv         s4, a1
                  slliw        s1, s6, 6
                  slliw        sp, s1, 29
                  srli         tp, s4, 6
                  remu         a4, t2, t0
                  c.sub        a2, a1
                  ori          a0, s7, -1485
                  sltu         a6, s3, a3
                  c.subw       a5, a4
                  c.addi4spn   a0, sp, 368
                  slliw        a0, t3, 17
                  sub          sp, tp, sp
                  sraiw        s2, s9, 27
                  mulw         t6, tp, a0
                  sraw         s4, s9, s0
                  sraw         a6, a0, s2
                  c.or         s0, a4
                  slli         a3, tp, 2
                  remw         gp, s10, a7
                  and          ra, s7, a0
                  c.andi       a2, 28
                  c.nop
                  nop
                  mulw         t5, t2, t5
                  sllw         a5, ra, s2
                  c.and        a5, a3
                  c.subw       a1, a5
                  lui          s1, 473789
                  slti         t4, t5, -1486
                  c.srli       a2, 8
                  mulhu        t2, a4, t6
                  subw         a5, s3, ra
                  slliw        s7, s8, 6
                  c.lui        a0, 13
                  c.mv         s2, t3
                  sll          s2, s6, a6
                  addiw        t2, a1, -1906
                  c.addi       t6, -1
                  sra          a2, s11, a6
                  subw         a5, t4, a6
                  c.addi       tp, 20
                  xor          s8, a1, s0
                  mul          t0, s0, ra
                  divuw        a3, a0, s2
                  and          gp, a3, s1
                  srl          a5, t3, a7
                  div          a3, sp, t3
                  add          t4, s6, s4
                  andi         sp, gp, -1540
                  lui          t2, 261394
                  remuw        a2, a5, s6
                  slt          t5, s8, zero
                  c.nop
                  c.or         s1, a1
                  rem          a4, tp, t1
                  c.lui        s2, 28
                  divw         s10, a7, sp
                  slti         t2, t1, 45
                  slt          s7, gp, t3
                  sltu         s5, ra, t0
                  c.or         a4, a4
                  sll          s7, ra, s5
                  xori         s1, s7, 855
                  subw         s9, t6, a2
                  srlw         t0, s5, s6
                  slliw        s1, s2, 30
                  sraiw        gp, t0, 0
                  nop
                  sltiu        a4, a3, 1981
                  c.addw       a1, a0
                  mulh         a1, a4, s0
                  xori         s1, s1, -1791
                  c.andi       a4, 19
                  c.xor        s1, a4
                  srlw         sp, sp, s3
                  add          zero, s4, t2
                  slliw        sp, a1, 13
                  sll          t4, gp, s7
                  and          ra, s10, sp
                  c.srai       a4, 28
                  sraw         t2, a7, a1
                  c.nop
                  sltu         s1, s10, t4
                  c.or         a5, a2
                  srli         gp, s7, 61
                  nop
                  sraw         s5, tp, tp
                  c.andi       a0, -1
                  and          s2, gp, a1
                  sltu         s4, s9, s4
                  remu         s10, s0, s9
                  nop
                  c.lui        s8, 13
                  c.nop
                  addiw        s10, s1, -591
                  c.add        a5, gp
                  divuw        t2, s6, s10
                  c.addiw      s7, 26
                  c.and        a5, a0
                  c.addi       t4, -1
                  c.addi16sp   sp, -16
                  andi         a0, s11, 335
                  srai         t0, s4, 19
                  mulh         s11, s9, ra
                  xori         s1, s9, 1772
                  srl          a2, a5, s0
                  c.addw       a2, a3
                  c.or         a4, s0
                  addw         t2, a0, a4
                  and          t1, s10, s4
                  mulw         t5, s10, t2
                  addi         t1, zero, 1195
                  addi         s8, a5, 1196
                  xor          t1, t2, a1
                  auipc        a7, 910090
                  c.addi4spn   a5, sp, 800
                  mulw         a6, s9, a7
                  slt          t0, a2, t3
                  nop
                  sra          ra, t0, a2
                  srli         sp, a4, 17
                  divw         t2, a0, s1
                  slt          a1, s4, s6
                  lui          a1, 697250
                  c.addw       a0, a4
                  srli         s1, zero, 32
                  c.addi4spn   a1, sp, 656
                  c.addiw      a7, 2
                  c.or         a0, a1
                  xori         s7, a4, 865
                  divu         t4, a3, tp
                  remw         s11, a1, t5
                  addw         a0, t1, t5
                  mulw         t0, a7, s3
                  c.addi       s0, -1
                  remuw        s8, a2, t1
                  c.sub        a0, a5
                  c.addiw      t1, 2
                  srlw         zero, s11, a4
                  c.or         s0, a3
                  c.andi       a5, 2
                  sub          zero, a0, a3
                  c.addi4spn   a5, sp, 16
                  mulhsu       t2, t1, t2
                  mul          t2, t4, s3
                  c.addi       s5, 7
                  c.subw       a1, s0
                  c.addw       a1, a3
                  slli         s8, t2, 61
                  slti         tp, gp, -253
                  sllw         s0, a6, t1
                  auipc        t4, 63844
                  divuw        a5, t4, sp
                  divuw        a5, t1, s2
                  slti         s0, s5, -1644
                  divw         ra, s10, t3
                  sllw         t6, a2, t2
                  addw         ra, s5, s6
                  c.slli       t6, 11
                  addw         a6, a2, a4
                  sub          s10, t5, s4
                  c.lui        a2, 25
                  mulhu        t4, s6, gp
                  slliw        s11, t5, 11
                  c.addi16sp   sp, -16
                  div          s9, t2, s2
                  slli         s9, s11, 60
                  slti         a4, s3, 1656
                  c.or         a4, s1
                  c.li         s2, 21
                  slli         t4, s11, 40
                  addiw        t2, ra, -879
                  addw         t2, ra, a2
                  sltiu        s2, s5, -1452
                  addiw        a1, s2, 1505
                  c.subw       a1, s1
                  subw         t4, tp, zero
                  div          s9, tp, s3
                  and          t2, zero, sp
                  srlw         a2, t2, s0
                  c.nop
                  rem          s5, s7, ra
                  divuw        a5, a2, t3
                  slliw        s5, s11, 5
                  divu         a6, t5, a7
                  c.subw       a2, a2
                  srlw         sp, s4, s9
                  c.or         s1, a3
                  c.sub        a3, s1
                  c.addi       s1, 9
                  mul          s1, gp, gp
                  c.xor        a3, a1
                  andi         s2, a7, 470
                  c.slli       a4, 17
                  c.and        s1, a4
                  sra          a3, t6, a7
                  rem          a6, t5, a6
                  mulh         s7, s9, s1
                  mulhu        s11, s2, s8
                  c.or         s0, a0
                  sll          a7, s3, a5
                  c.li         t2, -1
                  c.addi16sp   sp, 384
                  sraiw        a6, t2, 14
                  c.li         sp, -1
                  rem          s11, t0, a3
                  slti         tp, t0, 1554
                  mulh         s5, t2, s0
                  divw         s4, a4, s3
                  slli         a3, s5, 35
                  slt          s1, a7, s9
                  mulh         ra, tp, t2
                  mulw         s0, a4, t3
                  divw         t2, a7, zero
                  c.addi       sp, -1
                  subw         ra, s5, a2
                  c.lui        ra, 10
                  c.addi16sp   sp, 144
                  c.mv         s0, s9
                  c.subw       s1, a1
                  slliw        ra, a1, 11
                  srl          ra, t1, s5
                  mulhu        s2, s4, s6
                  srliw        s5, s9, 25
                  div          zero, s0, s11
                  c.addi4spn   s0, sp, 1008
                  c.subw       a4, a0
                  sraiw        s9, s1, 27
                  c.slli       s9, 21
                  srai         s7, t1, 61
                  c.li         a1, -1
                  andi         s2, t1, -1547
                  srli         a2, a6, 46
                  c.srai       s0, 15
                  subw         ra, a7, a0
                  slliw        s11, a0, 24
                  rem          a0, t1, sp
                  divw         s7, s10, zero
                  c.subw       a4, a2
                  c.addi4spn   a1, sp, 288
                  addi         a4, s5, -663
                  c.li         s8, -1
                  srl          s10, a7, t4
                  srl          gp, t3, s11
                  auipc        t6, 719345
                  sraw         t4, s7, s10
                  mul          s0, s7, zero
                  sll          zero, s7, a7
                  c.add        a0, s3
                  lui          ra, 784908
                  or           s8, a0, ra
                  sll          a1, s0, a1
                  c.nop
                  c.li         s1, -1
                  c.addi16sp   sp, 48
                  divw         ra, s2, a2
                  sllw         tp, t6, s2
                  slliw        s4, s3, 1
                  addw         s5, gp, s8
                  c.addi       sp, -1
                  add          gp, t1, gp
                  divu         zero, gp, t6
                  sub          a3, t6, s1
                  addiw        t0, a4, 1536
                  slli         a0, s4, 29
                  sllw         t0, s6, s10
                  xori         t1, t1, -694
                  c.nop
                  xori         s8, a0, -180
                  auipc        a1, 507285
                  c.nop
                  auipc        t2, 722831
                  c.addiw      sp, -1
                  divu         tp, t5, s5
                  remw         s10, t5, s2
                  remuw        t1, a4, a5
                  xori         s10, a2, -753
                  c.andi       a3, -1
                  c.srli       a2, 7
                  sll          a1, a3, a1
                  lui          s2, 784565
                  mulhu        a5, a0, s3
                  sraw         tp, gp, tp
                  divuw        s2, a1, t3
                  srli         a6, t5, 19
                  c.srli       a0, 19
                  srlw         t0, a3, t2
                  remw         s0, s0, t0
                  c.slli       s10, 17
                  sltu         sp, tp, t6
                  rem          s10, s1, t0
                  sub          sp, s1, s6
                  c.slli       s4, 2
                  c.or         a4, a5
                  xori         t6, a4, -1485
                  add          a1, t3, a1
                  mulh         a6, s10, a2
                  auipc        t1, 938567
                  slt          a7, gp, s4
                  mul          s11, s3, t3
                  auipc        tp, 1000226
                  c.addiw      s7, -1
                  c.addw       a2, a2
                  or           s2, a0, ra
                  add          s11, t2, tp
                  or           s11, zero, a2
                  c.addi16sp   sp, -16
                  c.addi4spn   a3, sp, 576
                  sra          a5, zero, s10
                  slliw        s1, t1, 19
                  sraiw        a5, s2, 1
                  sllw         ra, a6, t4
                  rem          a4, s4, gp
                  c.andi       a0, -1
                  addi         s5, t3, -683
                  srl          s8, s8, t5
                  add          t4, s2, s11
                  c.srli       a1, 16
                  srliw        a0, t6, 8
                  srliw        t4, a6, 6
                  c.addi4spn   s0, sp, 608
                  slliw        t1, t2, 10
                  remuw        t2, a7, t6
                  srlw         s10, zero, s1
                  divu         t5, s6, s11
                  c.add        s0, s9
                  mulhsu       s11, a0, s6
                  div          a5, s10, sp
                  addi         a1, a5, 1773
                  srl          s11, a6, s9
                  slti         sp, t6, 2007
                  sub          t0, sp, s2
                  sra          s7, s6, a0
                  and          ra, t6, s6
                  and          s4, a7, tp
                  sra          t6, s3, s2
                  mulh         tp, a6, s6
                  srai         tp, a4, 53
                  auipc        s8, 1014168
                  c.andi       a3, 5
                  remu         zero, s6, t0
                  rem          a3, sp, s3
                  sraw         ra, s4, s3
                  sub          t0, s5, a4
                  sraiw        gp, a5, 31
                  srlw         s0, s7, tp
                  slli         sp, s2, 33
                  ori          s8, s8, 1099
                  lui          s1, 982894
                  remw         s5, s4, t2
                  c.add        t5, s10
                  addi         s9, t6, -1294
                  sraw         s11, s6, zero
                  c.addiw      s4, 19
                  mulh         zero, tp, a7
                  c.addi       s11, -1
                  mul          zero, s4, t6
                  sltiu        a5, a6, 777
                  c.addiw      a6, 24
                  sltu         s11, a3, t1
                  remw         ra, a0, t3
                  c.andi       a3, -1
                  mulh         a0, ra, s4
                  srliw        s5, t4, 25
                  sraw         s9, s2, a5
                  and          s11, a1, t4
                  mulh         s5, a4, t2
                  remuw        s0, s9, a4
                  srai         t4, s4, 3
                  addi         s8, a6, -1082
                  ori          s10, a5, -1243
                  sraw         s5, t5, s1
                  remu         a4, s6, s11
                  mulhu        a0, s4, s8
                  c.addiw      a5, 5
                  or           s8, a5, s5
                  slliw        a3, a7, 27
                  mulw         a7, a1, s9
                  c.addi16sp   sp, 480
                  slti         gp, s6, -1913
                  sra          t0, t5, s3
                  subw         gp, s8, t4
                  c.addi       s8, 26
                  c.andi       a5, 4
                  and          t6, a2, tp
                  c.addi       s4, -1
                  mulhsu       gp, s8, s5
                  remuw        s0, s7, t3
                  c.addi4spn   a5, sp, 976
                  addw         s10, s2, s8
                  sraiw        a4, s4, 18
                  srli         t4, s0, 40
                  addiw        a0, a3, -1543
                  c.addiw      a1, -1
                  c.xor        a4, a3
                  xor          a3, t5, a7
                  remw         s2, s8, a4
                  divw         tp, t5, t4
                  divw         sp, s5, s8
                  c.addi4spn   a3, sp, 816
                  lui          tp, 991694
                  or           s0, s1, s3
                  c.li         s7, -1
                  slliw        s4, ra, 1
                  divw         tp, s10, s7
                  srai         a7, gp, 35
                  srlw         s1, s7, s4
                  mulhu        zero, zero, s7
                  c.slli       gp, 21
                  srliw        s4, s10, 23
                  c.srai       a1, 16
                  srl          s4, gp, s9
                  sllw         t6, s1, a6
                  remuw        t6, sp, ra
                  c.srai       a0, 26
                  sraw         s11, ra, sp
                  srai         t4, s5, 17
                  andi         ra, s4, -1384
                  c.addi       s9, -1
                  remw         sp, s9, s10
                  subw         t4, ra, gp
                  sraiw        t0, zero, 1
                  c.subw       a3, a1
                  remuw        a1, a4, s5
                  srai         s10, a2, 1
                  mul          t0, t6, a1
                  and          t2, s6, s8
                  srai         a4, t2, 0
                  andi         a6, a0, -930
                  sltiu        t4, t3, -518
                  c.andi       a5, 25
                  c.subw       a5, a4
                  c.srai       a0, 1
                  slli         s9, a4, 18
                  divu         a2, s7, a3
                  sltu         a4, sp, t4
                  c.lui        tp, 14
                  rem          sp, sp, a6
                  srai         t1, t0, 60
                  slliw        t1, a6, 31
                  c.addiw      s2, 0
                  addiw        t2, s10, 1810
                  divuw        t4, a2, t3
                  sllw         t1, a7, sp
                  subw         s1, s6, gp
                  rem          a2, s9, s0
                  srli         t0, s5, 0
                  c.srli       a2, 13
                  c.addi4spn   a3, sp, 160
                  srlw         t5, a7, zero
                  and          a2, s4, a1
                  c.and        s1, a0
                  srai         a4, s6, 23
                  sra          s5, ra, s6
                  c.and        a1, a0
                  sra          s7, s1, t4
                  rem          a0, a5, s4
                  c.li         s1, -1
                  c.slli       t5, 1
                  srai         s9, ra, 38
                  c.or         s1, a5
                  c.addi16sp   sp, -16
                  divw         a5, a1, a3
                  slli         a5, t4, 58
                  c.subw       s1, a5
                  sll          t1, t6, s2
                  and          a3, zero, s3
                  c.andi       s1, 5
                  slti         t1, s4, -1163
                  divu         sp, t1, a3
                  sub          a0, t3, t4
                  mulw         gp, s4, s2
                  xor          a3, ra, a4
                  mul          s5, t0, s7
                  sub          t2, s7, t1
                  addi         s7, t1, 1506
                  srli         sp, a5, 49
                  c.addi4spn   s0, sp, 432
                  mulh         s11, sp, sp
                  srai         a2, s4, 45
                  sraiw        s4, ra, 12
                  sltiu        gp, a5, -1555
                  srliw        t5, s5, 3
                  divu         t0, a6, t6
                  c.nop
                  srl          a6, s7, s5
                  c.slli       a4, 28
                  and          s5, ra, a0
                  c.srli       a2, 5
                  and          a0, t6, t6
                  mulhsu       s7, s11, t0
                  c.addw       a4, a0
                  lui          t6, 116898
                  c.subw       a0, a5
                  c.andi       a2, 19
                  c.addi4spn   a4, sp, 752
                  sll          zero, s5, ra
                  mulh         tp, s3, sp
                  rem          t4, s9, zero
                  ori          t4, s11, 8
                  c.add        a1, t0
                  mulhu        t6, a1, s5
                  xori         s1, t0, -399
                  c.xor        a4, s1
                  mul          t4, s10, s4
                  sltu         zero, s2, sp
                  mulhsu       s8, t5, a4
                  mulh         s5, t2, t2
                  remu         t6, t4, s4
                  sllw         t5, s11, s8
                  xori         s1, s6, -1979
                  c.or         a1, a0
                  divu         a2, t3, a5
                  addw         s9, t3, s5
                  divuw        a7, t1, s6
                  andi         tp, t1, 1322
                  div          t0, a6, s3
                  c.and        a5, a4
                  c.addi       t5, -1
                  c.addi4spn   a2, sp, 432
                  srl          a5, a4, s2
                  addiw        a6, s11, -1298
                  slliw        t6, s5, 18
                  slt          s2, a0, t4
                  subw         a3, a3, s1
                  divw         gp, a2, s8
                  c.addi       a5, 13
                  and          s11, a6, s9
                  lui          s10, 455853
                  c.addiw      t0, 27
                  c.addi16sp   sp, -16
                  c.xor        s0, s0
                  divuw        gp, s11, tp
                  srlw         a5, t5, sp
                  rem          sp, a6, s7
                  c.or         a5, a0
                  slti         a5, s6, -722
                  srai         tp, s6, 27
                  c.or         a1, s1
                  rem          s5, s5, t5
                  srai         s5, sp, 36
                  sub          s5, s0, s10
                  remw         t5, s0, s10
                  sltiu        a2, s6, -1282
                  c.xor        a5, a4
                  divuw        t5, a5, t2
                  sll          s5, s5, s6
                  c.or         s0, a4
                  mulh         t1, t6, ra
                  sra          zero, s7, a1
                  addw         t0, gp, t3
                  remw         t2, ra, t2
                  c.lui        s10, 16
                  c.addi16sp   sp, -16
                  xor          s7, t6, s6
                  mulh         a7, a0, a7
                  div          s1, t3, s1
                  lui          a3, 1008640
                  slliw        t4, sp, 17
                  sra          a4, a2, zero
                  divw         a1, s10, a1
                  srai         s0, t2, 54
                  addi         a3, t3, -309
                  mulw         gp, t4, s0
                  mulhsu       a4, t3, s8
                  c.or         a3, a5
                  c.and        a3, s0
                  mulh         sp, ra, s5
                  sll          a4, s4, t5
                  slti         t6, gp, 1460
                  sraiw        sp, a6, 21
                  lui          a2, 776048
                  mulhu        a6, s4, s6
                  c.andi       a2, -1
                  remw         a1, s11, s9
                  slti         tp, ra, -953
                  subw         s11, a3, s6
                  sltu         t0, a5, t0
                  xori         tp, s10, -929
                  lui          ra, 646734
                  subw         s5, t3, s0
                  lui          s11, 864813
                  c.andi       a1, -1
                  c.srai       a2, 6
                  srl          a6, s7, sp
                  mulhu        s2, s5, t2
                  srl          a0, zero, a6
                  ori          s8, t2, 871
                  mul          s4, s4, t3
                  srl          tp, a6, s4
                  andi         a5, s2, 326
                  addw         s5, t5, t0
                  c.add        s11, s3
                  srlw         t2, s1, s0
                  srl          tp, s6, s5
                  sllw         a2, s3, a5
                  remuw        s8, s4, s3
                  divuw        a1, s0, s7
                  sraw         t6, s7, s8
                  c.addi       a5, 21
                  sraiw        t4, t4, 9
                  sltiu        s0, t3, 1481
                  c.addi       s8, -1
                  add          gp, s6, s1
                  c.xor        a0, a5
                  and          t1, a3, s10
                  xor          a5, a1, a6
                  c.srli       a1, 9
                  add          t4, gp, s11
                  srl          t2, a6, a6
                  c.xor        s0, a5
                  xor          s5, a2, s11
                  mulhsu       a1, s11, t1
                  sltiu        tp, s8, 955
                  subw         t2, s10, s4
                  c.srai       a4, 16
                  srliw        t4, t5, 20
                  remw         s10, s2, a4
                  addw         s7, t2, tp
                  c.addi       a7, 5
                  nop
                  c.addi16sp   sp, 384
                  c.xor        a0, a1
                  c.add        a0, a7
                  c.srli       a1, 14
                  c.mv         t1, t1
                  srl          s4, s0, t4
                  addw         gp, a7, a4
                  xor          a3, t5, sp
                  sub          zero, zero, a0
                  div          s10, t0, a0
                  remw         t6, s0, a2
                  c.addi4spn   a2, sp, 400
                  c.lui        s1, 20
                  sraw         t5, s8, s0
                  c.addiw      t2, 13
                  lui          sp, 1036295
                  or           gp, a3, a5
                  c.srli       a5, 27
                  remu         s8, a3, s10
                  srli         s11, gp, 17
                  slti         zero, a3, -470
                  divuw        s1, a1, a5
                  subw         t6, s3, a6
                  c.addi4spn   a5, sp, 288
                  sraw         a3, a2, t2
                  ori          s2, t6, 1712
                  c.or         s0, a1
                  ori          s9, t5, 729
                  c.add        s2, s1
                  mulhsu       t5, s9, s3
                  c.srli       a1, 28
                  srl          a6, t1, s8
                  mulh         s8, s9, s1
                  c.slli       a2, 19
                  slti         a1, a5, -1930
                  addiw        s8, s8, 1042
                  mulhsu       t6, a5, t0
                  rem          s7, zero, s5
                  c.srli       a1, 17
                  slt          s9, s11, s0
                  srli         ra, zero, 12
                  c.lui        s4, 13
                  c.srli       a5, 18
                  c.li         t6, 15
                  c.srli       a4, 5
                  c.addi16sp   sp, -16
                  c.addi4spn   a4, sp, 992
                  sltu         t2, t6, s2
                  addi         sp, s3, -1007
                  mulhu        s4, s5, zero
                  auipc        a5, 507615
                  slliw        s7, s3, 2
                  mulhu        s5, a3, s4
                  c.sub        a0, a2
                  mulw         ra, s7, s0
                  sra          s5, s0, s4
                  c.slli       s0, 22
                  c.srai       a4, 10
                  div          t2, ra, a6
                  auipc        a7, 783287
                  c.srli       a3, 10
                  c.andi       s0, 24
                  c.addi4spn   a2, sp, 864
                  srlw         t5, zero, s11
                  c.subw       a0, a3
                  c.andi       a2, -1
                  div          a1, a4, t3
                  slliw        s1, a1, 18
                  c.andi       a5, -1
                  srliw        a2, s6, 25
                  remu         a7, t3, t5
                  c.and        a0, a2
                  lui          t6, 507387
                  c.addi4spn   a4, sp, 16
                  andi         s5, a7, 1967
                  addiw        a4, t3, 2015
                  nop
                  sltu         a0, s2, gp
                  c.subw       s1, a0
                  c.addw       a2, a2
                  srai         t2, a2, 58
                  c.sub        a2, s0
                  lui          s2, 1008631
                  remuw        tp, gp, t1
                  c.srai       a5, 16
                  c.nop
                  mulhu        s5, a5, s3
                  slt          t5, zero, s7
                  lui          a4, 982660
                  sllw         tp, s5, t4
                  c.nop
                  srli         ra, t1, 33
                  c.nop
                  lui          t0, 628125
                  c.andi       a0, -1
                  nop
                  c.subw       a2, a0
                  mulhsu       s5, a6, ra
                  c.sub        a0, a3
                  lui          a1, 721472
                  sltiu        a6, sp, 664
                  remuw        t5, s2, s9
                  sraiw        a6, sp, 7
                  srlw         ra, zero, a3
                  c.lui        a3, 13
                  sltiu        a6, s8, 998
                  c.addi       s0, -1
                  sub          t5, sp, sp
                  c.nop
                  xori         ra, s3, -1099
                  div          a4, s9, s2
                  xori         a4, sp, 97
                  slt          a6, tp, s3
                  divu         gp, s4, a7
                  c.addi       gp, -1
                  srlw         s9, t1, a2
                  sltu         s11, a0, t4
                  sllw         s0, t6, s3
                  slt          s4, t3, s9
                  mulhsu       a1, t2, a7
                  sll          t1, s3, s3
                  sll          a2, gp, sp
                  c.lui        s0, 1
                  divuw        s1, t1, s8
                  srliw        a2, sp, 7
                  slliw        tp, a7, 9
                  andi         a1, s1, -1209
                  or           a7, sp, s0
                  divw         t2, s1, a6
                  mulhsu       a5, s7, s11
                  sraiw        s9, t0, 6
                  c.lui        s1, 1
                  add          t2, gp, s5
                  sllw         t4, s10, s5
                  sltu         s10, a4, t5
                  c.subw       a1, a0
                  subw         s4, a2, s1
                  auipc        s5, 521742
                  mul          t0, s9, a4
                  mulhsu       a1, a5, a4
                  remuw        s4, a0, a3
                  sra          t2, t0, t3
                  c.addi16sp   sp, 368
                  c.addi4spn   a1, sp, 736
                  c.addi       s0, -1
                  mul          s10, sp, s5
                  nop
                  lui          a3, 375430
                  srliw        t5, s9, 4
                  divw         t6, s0, t4
                  c.andi       s1, 8
                  divu         a7, a7, a3
                  addw         s4, s4, a5
                  lui          a0, 1006952
                  li           a7, 0xa17f91a300ceb4f #start riscv_int_numeric_corner_stream_1
                  li           t1, 0xadad261b358ef8e6
                  li           s2, 0x8000000000000000
                  li           a6, 0x67e057f2d33c5ac3
                  li           s9, 0xffffffffffffffff
                  li           a0, 0xffffffffffffffff
                  li           t5, 0x0
                  li           s8, 0xffffffffffffffff
                  li           t0, 0xc0d944d790def72e
                  li           a5, 0x0
                  mulh         t0, a6, t5
                  lui          s2, 369460
                  addi         s2, a0, 1896
                  remu         a0, a5, t1
                  remw         a5, a0, a5
                  lui          s9, 501796
                  mulhu        t0, t0, a5
                  remw         t0, t1, t5
                  subw         s8, a5, t5
                  lui          a5, 192033
                  subw         a6, a5, s2
                  mulh         a6, t5, t1
                  addi         a5, s8, -1520
                  remw         s8, s2, t5
                  addi         a5, t1, -941
                  divuw        s2, a0, a6
                  add          s2, a6, t1
                  rem          t5, a7, s2
                  auipc        a5, 941250
                  nop
                  sub          a0, t5, t1
                  divw         a0, a5, s9 #end riscv_int_numeric_corner_stream_1
                  c.addw       a4, a3
                  srlw         s1, s2, a5
                  or           t2, a0, s8
                  slliw        s8, s4, 30
                  ori          s1, t6, 408
                  divuw        a5, t4, s10
                  c.or         a0, a1
                  sra          s11, s3, t0
                  add          s1, s0, a6
                  or           a4, s0, s8
                  or           t1, ra, s7
                  srai         s11, a5, 24
                  remu         a3, s9, a3
                  mulhu        sp, s5, s1
                  c.addi4spn   s1, sp, 928
                  ori          s5, s10, -2010
                  mulhsu       s0, s10, tp
                  xori         gp, t4, 2027
                  sll          s0, s2, s1
                  subw         t2, s7, a6
                  c.andi       a4, 4
                  c.addiw      tp, 13
                  slt          s0, a0, s0
                  srl          t1, t4, s4
                  sllw         s1, s9, s5
                  divw         s4, s1, s3
                  c.addiw      a6, -1
                  remuw        t0, t6, a3
                  sraiw        s9, t0, 3
                  ori          s0, t1, -1146
                  c.xor        a2, a3
                  remuw        t6, tp, a0
                  c.andi       s0, -1
                  srai         sp, s7, 37
                  mulhsu       gp, s3, a5
                  rem          s7, a1, s10
                  slt          s9, t5, ra
                  mulhsu       s7, t4, s8
                  mul          s2, s5, t4
                  nop
                  div          s8, t5, t1
                  and          s8, s3, a1
                  addiw        zero, sp, -174
                  xor          t6, s8, t6
                  addw         a7, s5, s1
                  slt          a5, a6, a0
                  and          s7, a4, a7
                  slt          t1, a1, t3
                  divw         a7, a6, s9
                  sub          t4, s1, t0
                  xor          s0, a3, s3
                  addiw        s10, s7, 1819
                  mul          t1, zero, gp
                  auipc        a4, 193907
                  c.addw       a1, a5
                  srlw         a3, s3, s0
                  slti         t1, t4, -611
                  add          s7, s6, a4
                  add          a3, t2, t6
                  mulw         t5, t5, a0
                  divw         s8, s6, s7
                  divu         a6, t5, a6
                  c.addi16sp   sp, -16
                  sllw         s4, s5, a4
                  remw         a2, s11, s5
                  c.addiw      t5, 26
                  c.sub        s1, a5
                  remuw        s8, ra, s7
                  ori          a1, gp, 1032
                  divuw        t6, s0, a3
                  slt          s5, a1, a2
                  c.xor        a0, a1
                  sraiw        s9, s1, 20
                  nop
                  c.addiw      s0, -1
                  srliw        t1, a4, 26
                  c.mv         s0, gp
                  mulhu        s9, a4, t2
                  c.mv         s4, s4
                  sltiu        t4, s11, 1966
                  sll          t1, s3, a5
                  mulhsu       s7, a6, s4
                  c.subw       s1, a0
                  remu         s5, a7, a5
                  c.slli       s4, 22
                  sraw         a2, t2, a0
                  srlw         ra, s7, s1
                  addi         s0, tp, -762
                  sraw         s7, s1, s11
                  sraw         s8, a5, s8
                  slti         sp, sp, 1861
                  sraw         sp, s10, t0
                  c.addw       a4, a3
                  c.srli       a2, 24
                  remu         s10, a0, t0
                  or           a3, tp, a0
                  mul          s4, s0, gp
                  sub          tp, s7, a1
                  c.addi16sp   sp, -16
                  and          zero, a1, t4
                  sra          a3, s2, t5
                  c.andi       a0, 19
                  c.addi       t0, -1
                  sltiu        t2, a0, 1413
                  addw         a1, a1, a3
                  addiw        t4, s7, 915
                  divu         a7, sp, s8
                  divu         t5, t4, t0
                  sltiu        t6, a4, -937
                  addw         s2, t4, zero
                  andi         tp, t6, 2010
                  srlw         a2, a5, t4
                  c.addiw      a0, 13
                  slti         s2, zero, 1731
                  divw         a2, s11, t0
                  rem          sp, s9, a0
                  srai         a5, s9, 58
                  subw         a4, s0, t3
                  nop
                  sra          t6, s9, s5
                  addi         s5, s2, 1999
                  div          a1, s4, a1
                  subw         t1, a1, s9
                  mulh         a3, s5, s6
                  sllw         a1, t2, s8
                  rem          s2, a5, s5
                  c.sub        s1, a1
                  sll          t5, a2, s0
                  divu         t4, t4, a5
                  remu         a6, s3, a4
                  remw         tp, a1, a2
                  lui          a2, 80388
                  xor          s2, a0, t3
                  addiw        t4, s1, -1798
                  sraw         gp, s6, t4
                  lui          ra, 982596
                  sltiu        a5, tp, -1723
                  sll          a3, gp, s9
                  c.and        a1, a4
                  sllw         a2, s11, sp
                  c.srai       a1, 21
                  div          s0, s7, t6
                  slliw        t2, s4, 1
                  xori         s0, s2, -166
                  c.addi       gp, -1
                  xor          a4, a4, t4
                  c.addw       s0, a3
                  mulhu        a3, t0, gp
                  srai         sp, sp, 62
                  c.srai       s1, 10
                  auipc        tp, 531957
                  c.li         s4, 28
                  c.addi4spn   a2, sp, 752
                  subw         s0, s4, zero
                  remw         a5, t1, s3
                  srliw        s11, s3, 10
                  c.xor        a1, a2
                  c.nop
                  c.addi16sp   sp, 464
                  lui          a2, 195134
                  mul          s2, s2, a6
                  c.addi4spn   s1, sp, 816
                  sltiu        a3, sp, -2040
                  lui          a6, 917392
                  add          s0, t6, sp
                  sltiu        t2, s10, -210
                  c.lui        a4, 15
                  c.and        s0, a0
                  or           s11, s7, a3
                  lui          t1, 1015131
                  srli         t6, s8, 27
                  c.mv         a0, s11
                  sraiw        sp, t6, 4
                  c.mv         s2, a4
                  slli         s7, s4, 5
                  slliw        ra, s8, 27
                  addi         s0, t4, -1370
                  xori         t4, s9, 1284
                  xor          t1, s6, t0
                  div          a0, s0, zero
                  mul          t2, t2, sp
                  srl          s8, s10, zero
                  remw         s10, a6, s0
                  sltiu        zero, a7, -2024
                  remw         a1, t3, t3
                  sltu         a5, t6, ra
                  li           sp, 0xffffffffffffffff #start riscv_int_numeric_corner_stream_15
                  li           s11, 0x4871d1fe44af80b3
                  li           a0, 0xffffffffffffffff
                  li           a7, 0x8000000000000000
                  li           s2, 0x122c4d15d4375210
                  li           s4, 0x3c02df59f49d3216
                  li           gp, 0xc16cd9aa911e9a9
                  li           s7, 0xa92ccda6bcd654b5
                  li           s10, 0xffffffffffffffff
                  li           s5, 0xffffffffffffffff
                  remuw        s5, s7, s5
                  div          s10, a0, a7
                  mulh         s4, s11, s4
                  remw         gp, s4, a0
                  rem          s4, s7, a0
                  div          s5, s11, s7
                  mulhsu       s2, a7, sp
                  mul          s10, sp, s2
                  addw         a7, s7, s10
                  auipc        s2, 778379
                  mul          s4, s7, gp
                  mulw         s2, a0, sp
                  mulhu        s4, s4, gp
                  mul          s5, s4, s11
                  addi         s5, s2, 1877
                  rem          s2, gp, s2
                  mulh         s2, a7, s11
                  mulh         s10, s10, a0
                  auipc        a7, 916726 #end riscv_int_numeric_corner_stream_15
                  c.and        a2, a2
                  sraiw        a6, s7, 12
                  c.xor        a5, a1
                  remu         a6, t4, t4
                  c.or         a0, s1
                  c.andi       a0, 7
                  sra          a2, t5, s2
                  srliw        s10, s8, 4
                  c.or         s1, a3
                  rem          a1, a0, a2
                  sub          gp, ra, s3
                  srai         s11, a7, 9
                  c.addi       a2, -1
                  slt          a1, t0, tp
                  c.subw       s1, a4
                  sub          s4, s4, a7
                  c.xor        a1, a1
                  c.addi4spn   a0, sp, 400
                  srlw         a0, s6, a5
                  lui          t0, 261485
                  mulh         t0, s5, a5
                  and          a0, zero, sp
                  xor          t0, t0, t3
                  c.and        a4, a4
                  c.addi16sp   sp, -16
                  c.sub        a4, a1
                  mulh         a5, a2, t4
                  c.subw       a3, a0
                  srlw         s4, a0, t3
                  c.xor        s1, s1
                  sltu         s2, a3, sp
                  c.and        a5, a3
                  c.subw       a4, s0
                  addiw        a0, a3, -1219
                  mulhu        t1, t0, s9
                  mulh         t0, s4, gp
                  mulhsu       a1, s11, t5
                  and          ra, a0, a3
                  sraiw        a0, a6, 22
                  c.lui        t5, 29
                  c.xor        a0, a4
                  srlw         t2, s3, s3
                  add          s2, s9, a4
                  c.addiw      t2, -1
                  remw         ra, t6, s11
                  lui          sp, 387316
                  c.xor        s0, s1
                  rem          s4, t4, s4
                  mulhsu       t1, gp, s8
                  divu         sp, t3, s6
                  c.subw       a3, a3
                  srliw        s2, a6, 24
                  divu         s9, t4, tp
                  subw         a5, s6, ra
                  divuw        sp, t6, s1
                  slli         a6, s8, 32
                  c.xor        a0, s0
                  c.addi16sp   sp, -16
                  divu         a6, t0, a6
                  remw         a3, s4, t4
                  mul          a4, gp, t1
                  addi         a1, t5, 1743
                  slliw        s11, s4, 15
                  remu         s8, sp, s8
                  mulh         gp, s7, s4
                  srlw         a3, s11, s1
                  c.li         ra, -1
                  remw         zero, s0, a7
                  c.nop
                  rem          s7, s4, ra
                  c.sub        a3, a4
                  mulw         s8, s8, a3
                  andi         s7, t5, 222
                  c.subw       a1, a4
                  c.andi       a0, 0
                  mulh         s0, t6, s10
                  divu         s5, s4, t5
                  srliw        a1, t3, 25
                  lui          s8, 906715
                  mulh         tp, s7, t1
                  c.or         a4, a3
                  sltu         sp, s9, a2
                  addw         a2, s0, a6
                  auipc        a3, 980043
                  c.xor        a0, a5
                  remu         a6, a5, zero
                  mul          a7, s7, t6
                  mulw         t4, t4, s7
                  c.or         a3, a1
                  sllw         s1, a0, a1
                  c.srai       a5, 12
                  sra          s2, s5, t2
                  srl          gp, zero, a5
                  c.subw       s1, a4
                  c.nop
                  srli         s2, s5, 10
                  c.or         a5, a5
                  andi         a1, tp, -1207
                  c.li         s5, 9
                  mul          t2, t3, a1
                  mulhu        zero, gp, t3
                  srlw         s4, s0, a4
                  sraiw        sp, s6, 7
                  sraiw        s4, s1, 21
                  addiw        s9, zero, -1813
                  srl          t6, s7, a7
                  c.andi       a0, 19
                  xori         s9, t4, 498
                  sub          s8, t6, t2
                  xor          t2, t5, t0
                  divuw        s8, gp, gp
                  c.or         a0, a4
                  slli         s11, s0, 10
                  nop
                  c.addi16sp   sp, 320
                  c.addi16sp   sp, -16
                  mulhu        t2, a4, s7
                  addw         tp, a2, ra
                  mul          t5, tp, zero
                  divuw        tp, t3, a2
                  c.add        a4, t5
                  sraiw        a3, s4, 2
                  mul          tp, a3, t4
                  nop
                  sll          s10, s8, zero
                  slti         s2, t6, -1172
                  andi         s2, s6, -19
                  c.mv         a4, s3
                  remu         tp, s11, t5
                  remu         a6, a6, t0
                  slti         t5, t3, 852
                  addi         t1, a3, 545
                  srliw        s11, t0, 16
                  ori          ra, s5, 74
                  slt          t6, s8, tp
                  c.addw       s0, a1
                  xori         tp, sp, 159
                  divw         t1, sp, t5
                  sub          s7, t0, s8
                  remuw        a0, a3, s4
                  rem          a2, zero, a5
                  srli         tp, s9, 52
                  sraiw        a7, s2, 20
                  c.lui        gp, 28
                  add          s10, t1, t1
                  mulh         t4, t3, s6
                  c.mv         a6, s10
                  mulhu        t0, t5, s3
                  divu         a6, a3, sp
                  srliw        s4, t5, 29
                  sraw         a7, a6, ra
                  add          s11, t6, s0
                  srl          s7, a6, t1
                  c.nop
                  mulhsu       s4, s10, s9
                  c.xor        a4, a4
                  divuw        t6, a3, s8
                  mulh         s1, gp, s3
                  c.li         s9, 16
                  addi         s2, t6, -801
                  sltu         t0, t3, s6
                  rem          s8, s1, a6
                  c.addw       a5, a5
                  lui          gp, 260856
                  srai         tp, a0, 43
                  divuw        tp, a0, t5
                  mulhu        s4, a5, a0
                  c.addi4spn   a2, sp, 608
                  c.addiw      t2, -1
                  srli         s10, s8, 7
                  slliw        a2, ra, 17
                  rem          s9, t4, s3
                  c.addiw      t4, 13
                  sraw         s7, s6, s11
                  c.addi       tp, -1
                  c.addiw      t2, -1
                  c.mv         a3, s10
                  divuw        ra, ra, s1
                  c.xor        a1, a4
                  or           a0, t3, t6
                  nop
                  div          t4, s5, a7
                  srliw        t1, s8, 28
                  and          s9, t6, t5
                  c.slli       t4, 14
                  div          s7, t5, s2
                  c.addiw      s7, -1
                  div          gp, t5, t6
                  sltiu        a5, t3, 5
                  c.srai       a2, 5
                  c.srai       a1, 21
                  c.addi4spn   a2, sp, 496
                  slli         t4, a5, 16
                  slli         a0, s11, 27
                  sraw         a4, t0, a6
                  slti         t4, ra, -356
                  slti         a3, s5, -1143
                  andi         tp, s9, -1622
                  divw         zero, t1, tp
                  divuw        s8, a5, s6
                  slliw        tp, s1, 31
                  c.lui        s4, 2
                  andi         ra, s5, 1337
                  mulh         s0, a7, t2
                  c.sub        a1, a2
                  remu         a4, a5, a7
                  sltu         t0, t6, zero
                  sltu         s0, s3, t4
                  c.srli       s0, 4
                  mulw         s11, a6, tp
                  andi         a6, t1, -1095
                  c.addiw      ra, 7
                  sra          s2, s11, s0
                  ori          t2, s8, -373
                  div          a3, s11, t5
                  subw         s5, a7, s6
                  mulhsu       s11, a6, a4
                  nop
                  sltiu        s9, gp, -1301
                  or           tp, a1, s7
                  c.xor        s0, s0
                  mulh         s5, t5, a3
                  div          t1, tp, s3
                  sllw         a7, t5, tp
                  div          s1, s6, t5
                  slt          s9, a2, a2
                  rem          s9, s5, a6
                  mulhsu       s1, s9, s5
                  ori          a5, t5, -1346
                  addiw        t6, t6, -1754
                  c.sub        s1, a2
                  c.sub        a4, a5
                  c.li         t2, 12
                  c.sub        s0, a5
                  c.and        a0, a5
                  andi         s2, t5, -213
                  lui          ra, 913492
                  srai         a0, a2, 31
                  remuw        a5, s0, s4
                  srlw         a6, s11, a5
                  and          s10, gp, sp
                  rem          s10, a2, tp
                  c.xor        a2, s0
                  c.mv         t4, tp
                  c.subw       a0, s0
                  slli         a4, t5, 10
                  srai         t6, s0, 44
                  c.addw       s0, a1
                  divw         s11, t5, t3
                  divw         zero, s1, ra
                  c.andi       s0, 18
                  c.srai       a4, 23
                  c.nop
                  srai         a6, a4, 5
                  srliw        s8, s8, 5
                  c.slli       a2, 13
                  c.or         a2, a0
                  remuw        s11, tp, t4
                  sraiw        a0, s9, 31
                  c.addi16sp   sp, -16
                  add          sp, a3, s6
                  c.li         t6, 1
                  auipc        s1, 910093
                  sra          t6, t3, s8
                  addiw        s8, s0, 411
                  c.mv         t5, s6
                  srlw         s9, s2, t3
                  ori          s10, tp, -1200
                  srai         t5, t0, 43
                  c.srli       a3, 17
                  divu         t6, a3, t4
                  divuw        s11, zero, s4
                  c.li         sp, -1
                  srlw         s7, a5, s9
                  sub          t0, t2, t6
                  sllw         a3, s1, gp
                  mulw         s4, t0, s1
                  add          t5, a4, s9
                  c.slli       a7, 10
                  subw         sp, s4, t2
                  c.add        s4, s10
                  xor          a1, a0, s9
                  sraiw        t0, s1, 2
                  srlw         t6, a4, zero
                  div          a5, t6, gp
                  remuw        sp, t5, t4
                  c.andi       a1, 9
                  slti         s11, s8, 1247
                  slti         s1, t2, 1576
                  mulw         a4, a4, a0
                  c.xor        a1, a2
                  slliw        s9, gp, 18
                  c.srai       a5, 23
                  c.srli       a3, 5
                  c.nop
                  slliw        s7, t5, 28
                  c.srai       s0, 16
                  sraiw        s2, t0, 6
                  add          a1, s11, a7
                  srli         t2, t2, 55
                  lui          tp, 784743
                  c.addi       s11, -1
                  rem          t0, tp, s8
                  ori          s1, a7, 219
                  c.andi       a3, 4
                  c.addw       a5, s1
                  c.lui        s10, 17
                  c.or         a2, a3
                  xori         s11, t6, 2028
                  srli         s5, s8, 23
                  andi         s9, t1, -579
                  c.andi       a5, -1
                  xori         sp, sp, -930
                  nop
                  li           s11, 0x398012f14f3f2a91 #start riscv_int_numeric_corner_stream_2
                  li           t0, 0x2c84679f873b7ecf
                  li           s0, 0xffffffffffffffff
                  li           ra, 0x0
                  li           a3, 0x8000000000000000
                  li           t6, 0xffffffffffffffff
                  li           a5, 0xa2aa18413fe3d875
                  li           a7, 0x8000000000000000
                  li           t2, 0xffffffffffffffff
                  li           gp, 0x433c62a5f4456e8e
                  auipc        a5, 898527
                  sub          a7, a3, a3
                  nop
                  add          a7, t0, a7
                  subw         a7, t2, a7
                  mulhu        t0, t2, a3
                  divuw        t2, t2, s11
                  divu         ra, t0, t0
                  addiw        s0, ra, 1213
                  lui          t6, 996993
                  subw         s0, s11, ra
                  mulhu        t2, a7, t2
                  mul          a3, s0, gp
                  mulhsu       gp, ra, gp
                  addiw        t2, s11, -1618
                  mulhu        s11, t2, a5
                  remu         a3, t6, s11
                  lui          t0, 685118
                  add          gp, a3, t2
                  remuw        t0, t0, ra
                  addi         a3, ra, -2045
                  sub          ra, t0, gp
                  remu         a5, t6, a5
                  add          a7, t2, a7
                  sub          a7, s11, t2
                  auipc        s0, 1040320
                  divuw        a7, a7, t2 #end riscv_int_numeric_corner_stream_2
                  remuw        s10, a6, s5
                  c.addi16sp   sp, 160
                  sltiu        s10, a7, -247
                  divw         t2, s5, s6
                  slli         s9, s9, 19
                  c.lui        s7, 3
                  or           a7, tp, s1
                  c.or         s0, a5
                  sltiu        a5, s6, -602
                  c.addi16sp   sp, -16
                  slliw        s2, a0, 25
                  mulw         ra, sp, a3
                  c.slli       s1, 20
                  slliw        s2, t5, 0
                  sraw         gp, sp, s2
                  lui          a1, 259527
                  subw         s4, s6, t4
                  srlw         s9, s5, t6
                  mulw         t5, ra, s10
                  sllw         a0, zero, zero
                  sra          a7, s0, s1
                  c.mv         a6, a7
                  c.andi       s0, 1
                  c.addw       a4, s1
                  srlw         ra, a6, gp
                  subw         s0, t4, a3
                  c.or         a5, a5
                  slli         t2, a5, 60
                  c.mv         s11, s5
                  sllw         t6, t5, a6
                  sraiw        tp, s10, 18
                  remu         a1, t6, a4
                  mul          a4, s7, ra
                  srai         a5, a2, 6
                  add          s9, a4, a0
                  subw         s10, ra, t2
                  add          t6, t3, a6
                  lui          t2, 913573
                  and          tp, a1, s0
                  c.subw       a2, a1
                  slli         t4, t0, 8
                  srli         s1, s3, 56
                  c.lui        a3, 14
                  c.mv         sp, s5
                  srlw         s8, t5, t6
                  add          s10, a0, zero
                  slti         s1, ra, 1420
                  or           s2, t5, s10
                  c.srai       s0, 12
                  c.mv         s11, a1
                  slt          s0, t0, a7
                  c.andi       s0, -1
                  slliw        a3, gp, 0
                  c.nop
                  srl          s7, t1, gp
                  remuw        s11, t2, a2
                  slt          a3, s2, s4
                  sra          ra, s6, sp
                  c.xor        a1, a0
                  srai         zero, s2, 10
                  srli         s4, a1, 10
                  rem          t2, a4, zero
                  addi         a3, s7, -1965
                  divu         t6, s4, sp
                  c.nop
                  divw         t5, a4, s1
                  c.sub        a5, a4
                  remu         s10, s6, s7
                  xor          s11, s1, a3
                  subw         s7, tp, s11
                  divuw        s5, s3, s10
                  nop
                  c.xor        a2, a1
                  srl          zero, a3, a1
                  xor          s2, s3, s2
                  c.xor        a5, a4
                  xori         a5, ra, -760
                  c.addiw      t5, 25
                  andi         s4, s8, 780
                  remw         tp, s8, t5
                  c.addw       a3, a4
                  c.srli       a1, 17
                  auipc        s1, 350607
                  mulw         sp, t1, a5
                  sraiw        a5, s11, 12
                  c.mv         s11, s2
                  sraiw        a3, s5, 17
                  mulhsu       zero, s9, a7
                  c.addi       s11, -1
                  rem          s10, t5, t4
                  rem          ra, a0, a5
                  c.slli       t1, 21
                  rem          a3, sp, s6
                  sub          s1, gp, s8
                  xori         s7, s6, -624
                  or           gp, ra, s5
                  c.srli       a1, 8
                  divu         a1, s7, t3
                  subw         t6, a1, gp
                  srliw        s2, t3, 29
                  divu         s0, s4, a6
                  xori         a2, a4, -1044
                  sraiw        sp, s8, 14
                  div          s7, tp, s3
                  divu         a7, t3, t2
                  slliw        a7, a4, 31
                  c.addiw      s0, 26
                  remuw        t6, a1, a6
                  remu         sp, sp, zero
                  c.slli       a5, 26
                  c.lui        t0, 26
                  mulhu        ra, s7, s1
                  c.li         a4, -1
                  addw         s9, tp, s3
                  divuw        s7, a2, t6
                  c.addiw      s11, -1
                  sub          tp, s2, a1
                  auipc        t4, 906639
                  sraw         t6, t5, a5
                  srli         a6, a1, 61
                  add          t1, zero, s7
                  slliw        ra, t4, 15
                  sra          s0, s5, a7
                  add          t1, s4, t6
                  auipc        t2, 1038030
                  sra          s8, tp, s0
                  lui          s5, 485619
                  subw         zero, a0, a2
                  c.srai       a4, 24
                  li           s7, 0x8000000000000000 #start riscv_int_numeric_corner_stream_17
                  li           s5, 0xc86235afc9d950f9
                  li           t5, 0xffffffffffffffff
                  li           s4, 0x0
                  li           gp, 0x0
                  li           ra, 0xabc95332fae30ed1
                  li           s2, 0x0
                  li           s10, 0xffffffffffffffff
                  li           t0, 0x8000000000000000
                  li           t1, 0x0
                  mulh         s7, ra, s10
                  divw         t5, s5, t1
                  addiw        s2, s2, -1730
                  remw         t1, t0, gp
                  mulhsu       ra, s5, t5
                  divu         gp, ra, s5
                  add          ra, t0, t5
                  mul          gp, ra, t5
                  mulhu        t1, s5, t0
                  div          t5, ra, s4
                  remuw        t1, t1, t0
                  divu         ra, s4, s7
                  mulhsu       s10, t0, s7
                  remuw        t0, s10, s5
                  sub          s10, s10, s5
                  mulw         t0, s7, t5 #end riscv_int_numeric_corner_stream_17
                  sltiu        t1, t1, 1604
                  xor          gp, a6, a5
                  c.and        a0, a4
                  remw         t6, s10, s6
                  c.xor        a0, a5
                  addi         a4, s9, 1108
                  lui          a0, 1034771
                  c.and        a0, a4
                  slli         s10, a6, 8
                  div          s9, s4, a2
                  slt          zero, s5, a1
                  auipc        a6, 391426
                  remu         s11, a7, s10
                  c.slli       s0, 31
                  or           a5, zero, t4
                  divu         sp, t5, t1
                  add          sp, s2, t4
                  srai         t0, s2, 8
                  c.lui        s11, 22
                  c.xor        a3, a4
                  c.li         gp, -1
                  sraiw        t4, s3, 7
                  remw         t1, tp, tp
                  sltu         a6, s5, sp
                  sraiw        a5, s11, 27
                  slti         zero, t0, 363
                  nop
                  c.addw       a2, a2
                  srliw        a2, zero, 13
                  c.subw       a3, a4
                  mulhu        tp, a0, s0
                  srai         s8, s11, 5
                  c.li         a7, 13
                  addw         s8, s9, tp
                  c.xor        s1, a4
                  srliw        t4, a5, 3
                  mulh         s4, t4, t5
                  c.slli       s8, 6
                  mulh         a5, t0, t2
                  sraw         s0, s6, s3
                  slt          a2, s7, gp
                  srli         s10, a6, 36
                  c.nop
                  c.xor        a0, a1
                  divu         t1, gp, t4
                  mul          zero, t0, t1
                  mul          a4, gp, s5
                  rem          a1, t5, a2
                  sll          s0, a7, s6
                  c.and        a0, a4
                  divuw        t1, s11, s9
                  c.addi16sp   sp, 416
                  c.or         a0, a1
                  srli         s4, t1, 7
                  addw         gp, t6, s4
                  sll          a3, a5, s3
                  c.slli       s4, 6
                  sraw         s9, a1, s3
                  slli         t6, ra, 4
                  divw         zero, s7, s2
                  divu         t0, s3, s5
                  srl          s5, t3, t1
                  or           s4, sp, s10
                  sltu         s8, s3, a5
                  divw         t2, s9, a4
                  mul          s1, s0, zero
                  sll          t0, s9, gp
                  sraiw        tp, t2, 25
                  addiw        zero, s11, 282
                  sltu         t2, t2, s5
                  sub          tp, t2, a5
                  c.slli       a1, 3
                  remu         t1, a6, s0
                  c.addi4spn   a3, sp, 192
                  addw         s1, ra, s7
                  srli         a3, t5, 20
                  and          a1, a2, a0
                  andi         a2, t5, 121
                  sll          s0, t0, t6
                  add          s11, s0, t5
                  remw         s10, a6, gp
                  sra          s5, a7, tp
                  mul          s11, a4, a0
                  c.andi       s1, -1
                  divuw        t2, a3, gp
                  c.nop
                  c.or         a1, a0
                  andi         t2, s7, -238
                  li           a4, 0xffffffffffffffff #start riscv_int_numeric_corner_stream_13
                  li           t5, 0x8000000000000000
                  li           gp, 0xbb69374ae871cf7f
                  li           tp, 0xffffffffffffffff
                  li           t2, 0x8000000000000000
                  li           s8, 0xffffffffffffffff
                  li           a5, 0x35811cd754b2acdb
                  li           s9, 0x0
                  li           a7, 0x2d5709f859eb5be3
                  li           s10, 0x0
                  auipc        gp, 751158
                  mul          t2, a7, s8
                  addw         s9, a7, gp
                  addiw        a7, s9, 1350
                  auipc        t2, 916849
                  addw         a7, s10, t5
                  mulh         a4, a4, a5
                  remw         a4, a4, t5
                  remw         t2, a4, s8
                  divuw        t2, s8, gp
                  sub          a4, s9, gp
                  divuw        s9, s9, s10
                  div          s9, a4, t5
                  mulh         s9, s10, s8
                  addiw        s8, s10, 1594
                  rem          s8, t2, tp #end riscv_int_numeric_corner_stream_13
                  sraiw        s11, s5, 5
                  add          s8, s6, a3
                  sraw         s2, s8, s7
                  xori         a6, a2, 1442
                  divw         a4, gp, gp
                  c.and        a4, s0
                  and          s11, a5, t1
                  mulw         s11, a0, s0
                  divuw        s10, s9, s7
                  sll          s2, s0, t6
                  add          ra, s2, sp
                  c.subw       a3, a4
                  c.sub        a3, s1
                  c.lui        gp, 8
                  andi         a5, s8, 387
                  auipc        s10, 831178
                  nop
                  slti         s9, a1, 1043
                  slli         ra, s7, 6
                  slliw        gp, s4, 22
                  remw         a1, sp, s3
                  xori         s9, s1, 1344
                  remu         t4, s8, a0
                  sraw         s8, s4, s7
                  mulhu        s11, s0, s7
                  nop
                  c.add        t4, sp
                  c.srai       a2, 17
                  c.xor        a0, a4
                  srl          s10, s7, t4
                  slliw        a2, a1, 11
                  add          zero, s0, a5
                  c.li         s7, -1
                  addw         a7, t5, t2
                  c.xor        a4, s1
                  c.subw       s1, a3
                  andi         t2, s3, 1440
                  sltu         gp, s5, s2
                  div          s0, a3, a6
                  or           a5, s8, s4
                  subw         a5, s3, s3
                  c.andi       s0, -1
                  c.xor        a1, a0
                  lui          a1, 954736
                  or           a7, a3, s6
                  c.and        a1, a2
                  auipc        a4, 1045757
                  c.and        a4, a3
                  nop
                  sub          s11, a7, ra
                  ori          t2, s6, 62
                  c.subw       a2, a2
                  srli         s11, ra, 42
                  c.addi4spn   s1, sp, 176
                  c.li         sp, -1
                  srl          t1, zero, t5
                  divw         a7, t0, a4
                  xor          sp, s11, a2
                  c.and        a4, a1
                  srlw         t0, t3, s0
                  c.nop
                  slt          a5, tp, s10
                  c.srli       s0, 14
                  addi         s7, s6, 337
                  c.xor        s0, a0
                  mul          t6, s0, a7
                  xor          s2, t1, t2
                  addi         a4, a2, 326
                  c.srai       a5, 8
                  sraw         t4, s9, a7
                  xori         s1, s2, 490
                  divu         sp, a6, s4
                  mulhu        t6, s7, a5
                  sub          s0, s0, a3
                  rem          s1, s4, a2
                  mul          a7, s1, s1
                  auipc        a0, 1045821
                  xori         gp, s5, 1124
                  and          gp, s8, gp
                  or           s10, s4, a4
                  sraw         a1, sp, s11
                  divu         sp, s3, a5
                  rem          a2, t1, a2
                  and          t0, a1, t1
                  sltu         a5, a0, a2
                  remu         s9, a7, s2
                  c.lui        a2, 18
                  andi         ra, a6, -977
                  nop
                  c.addw       s1, a1
                  c.xor        s1, a3
                  mulhsu       t5, a6, s4
                  lui          t6, 1038459
                  c.addiw      s8, 14
                  c.addi       s1, 9
                  c.mv         s7, tp
                  sllw         gp, a6, a5
                  srl          s0, zero, t4
                  srai         t1, tp, 48
                  srli         a2, s3, 30
                  andi         a5, a1, -1
                  addw         a2, t2, ra
                  c.sub        a1, a3
                  slti         a2, s5, 849
                  subw         s7, s5, gp
                  subw         t6, s2, s8
                  c.addiw      a5, -1
                  ori          s7, a5, -613
                  c.srai       a0, 2
                  slt          t5, t4, s8
                  rem          s11, s11, s2
                  c.addi16sp   sp, 400
                  c.addi       s2, 7
                  mulh         t0, s2, t1
                  c.srli       a0, 10
                  c.addiw      s7, 24
                  c.and        s1, a5
                  and          zero, s3, s4
                  c.srli       a0, 2
                  slt          t4, a0, s8
                  slliw        s4, a2, 29
                  remuw        a7, s6, s11
                  remu         a2, t6, s0
                  c.addi16sp   sp, 208
                  xori         s7, a1, 1670
                  c.and        s0, a3
                  c.sub        s0, a1
                  c.subw       s0, a0
                  slli         s0, t1, 59
                  slliw        a6, s8, 13
                  addw         s0, sp, t1
                  slli         a6, t2, 1
                  c.sub        a0, a4
                  c.xor        a3, a4
                  lui          t0, 620479
                  sra          a4, a7, a7
                  c.mv         a1, t1
                  remuw        a4, sp, t6
                  c.mv         s11, t1
                  srli         ra, a1, 32
                  c.subw       a4, s0
                  slt          a2, a6, t5
                  auipc        tp, 587661
                  rem          s5, t3, t3
                  divu         t2, s4, s9
                  div          a4, tp, t6
                  addiw        zero, s9, 1347
                  slliw        t2, s10, 17
                  srliw        a3, t3, 23
                  rem          a6, a6, a1
                  srl          s4, s6, s7
                  c.andi       a4, -1
                  sraiw        s10, a0, 1
                  divw         t2, sp, t3
                  sltu         t1, s6, s2
                  c.add        gp, gp
                  divuw        ra, a3, s1
                  andi         t6, a2, -244
                  srl          zero, a3, a5
                  sraw         a5, a1, s0
                  c.sub        a5, s1
                  c.lui        s5, 19
                  sra          tp, a3, sp
                  c.mv         a1, t5
                  slliw        s7, s6, 18
                  addi         a3, a2, 845
                  c.and        a2, s1
                  subw         t1, t5, a3
                  c.addi       t5, -1
                  mulw         a7, t3, s9
                  srli         s1, a3, 48
                  andi         t6, s6, 179
                  sll          t0, s9, t4
                  add          s1, t6, a1
                  srliw        t4, a7, 4
                  remu         s5, t3, t6
                  divu         s10, s8, t1
                  mul          t1, gp, a2
                  srli         t1, s4, 24
                  rem          t0, t4, t3
                  div          s0, zero, a0
                  sltu         a5, a7, tp
                  c.or         a3, a1
                  addiw        t4, s11, 781
                  remw         s5, a4, t2
                  slli         t5, s4, 0
                  sltu         a6, a5, s5
                  srai         gp, sp, 1
                  slti         t1, a6, -937
                  sllw         t5, t6, tp
                  divw         s5, a4, a1
                  c.addi16sp   sp, -16
                  srai         s5, t5, 16
                  c.addi16sp   sp, -16
                  slt          a7, a0, s10
                  rem          s2, a6, s6
                  c.slli       a4, 31
                  mulh         s7, s9, s3
                  c.slli       sp, 22
                  c.or         a5, s0
                  nop
                  c.mv         a5, s4
                  sltiu        s8, a7, 1424
                  c.subw       a3, a5
                  c.lui        s10, 24
                  srliw        a3, a5, 7
                  li           s2, 0x0 #start riscv_int_numeric_corner_stream_0
                  li           s4, 0x760ec9e35a24d442
                  li           s7, 0x0
                  li           gp, 0x8000000000000000
                  li           s10, 0xffffffffffffffff
                  li           a5, 0x0
                  li           s1, 0xffffffffffffffff
                  li           s0, 0x8000000000000000
                  li           t4, 0x0
                  li           t2, 0x8000000000000000
                  lui          s4, 471207
                  div          t4, s2, t2
                  rem          gp, t4, s2
                  mulh         s2, s7, a5
                  remw         a5, s1, s1
                  mulw         gp, s10, s1
                  sub          a5, s1, t2
                  remw         gp, gp, t4
                  mulhsu       s1, s0, s0
                  mulhsu       gp, a5, s7
                  add          gp, s10, s2
                  addi         s0, s0, 930
                  subw         s2, s0, t2
                  mulhu        s4, t4, s7
                  mulw         t4, s1, gp
                  addw         s7, a5, t2
                  mulh         gp, t2, s4
                  div          s2, s1, s7
                  div          s10, s0, s7
                  subw         s7, t2, a5
                  remuw        s1, t4, s10
                  lui          a5, 665313 #end riscv_int_numeric_corner_stream_0
                  divu         tp, a2, a3
                  c.li         a3, 22
                  c.srli       s0, 8
                  c.addw       a5, a1
                  mulw         s8, t0, a7
                  divu         ra, a2, s0
                  sra          t6, t2, t1
                  c.andi       a0, -1
                  sltiu        a6, a7, -467
                  rem          t2, s9, s8
                  sll          s4, s7, s0
                  c.addw       a0, s1
                  mulh         gp, s8, t3
                  slli         a7, t0, 9
                  srlw         zero, t6, s7
                  remw         a2, a2, s10
                  mulh         sp, t5, s10
                  addw         t0, s6, zero
                  auipc        a4, 1047681
                  c.addw       a1, a0
                  c.addi       a0, 15
                  xor          a0, ra, t3
                  c.subw       a2, s1
                  c.xor        a4, a1
                  mulhsu       s4, s8, s4
                  c.xor        a3, s1
                  c.addi16sp   sp, -16
                  sraw         s4, s2, a5
                  ori          s11, a0, -1855
                  c.nop
                  sll          s4, s3, s0
                  divu         s0, t0, s0
                  and          s5, t0, s6
                  sraw         s1, s10, s4
                  c.addiw      s5, 14
                  srai         s2, t6, 29
                  c.mv         sp, a3
                  mulw         a5, tp, a4
                  nop
                  srai         s9, t4, 55
                  mulhu        t4, zero, s5
                  divw         a6, s3, s0
                  sraiw        a5, ra, 30
                  mulh         t1, s0, a7
                  srl          t5, s9, a2
                  slti         s8, ra, -428
                  rem          s8, t3, s1
                  ori          s8, t5, 233
                  c.or         s0, s0
                  c.add        a4, s9
                  remw         t0, s9, s10
                  addi         a6, tp, 1612
                  c.addiw      s11, 15
                  addiw        t2, a6, -1642
                  remuw        a4, s5, ra
                  srliw        s2, t4, 24
                  srlw         zero, s3, t1
                  c.xor        a1, a4
                  addw         s10, s1, a2
                  c.addw       a2, a4
                  c.srai       a0, 5
                  mulh         a0, s1, t0
                  c.addi4spn   a4, sp, 736
                  c.subw       a2, a0
                  c.add        a5, s3
                  addw         s9, s8, s0
                  slliw        s7, a4, 3
                  c.sub        a0, a0
                  and          t0, a2, ra
                  sraiw        tp, a0, 18
                  c.li         t1, 15
                  slti         a6, s9, -1136
                  sub          t6, t5, a0
                  c.addi       s5, -1
                  slti         s2, t0, 455
                  c.addi16sp   sp, -16
                  divw         t5, s10, s6
                  addw         s7, a7, s3
                  remuw        s10, t0, s6
                  subw         ra, t5, t2
                  sra          s7, s7, s1
                  c.xor        s1, a2
                  addi         a1, s9, -1258
                  addw         t6, s8, t4
                  sltu         ra, a0, sp
                  mul          a6, a3, t4
                  rem          s8, s11, s5
                  srai         t5, a4, 63
                  slli         a2, a3, 13
                  c.addw       a5, a0
                  srai         tp, ra, 51
                  remw         s0, s6, s5
                  c.addi       a3, -1
                  div          s11, s11, t3
                  c.li         a1, 24
                  andi         a2, gp, 1844
                  srliw        ra, gp, 17
                  c.srli       a2, 4
                  slt          gp, a5, t5
                  remuw        s9, gp, a4
                  xori         t2, t2, -1140
                  slli         a0, a0, 35
                  mulhu        ra, s1, a6
                  srlw         t4, s2, sp
                  c.lui        s8, 27
                  slti         a1, s6, -594
                  c.srai       a2, 18
                  slli         ra, s6, 0
                  and          zero, s4, t5
                  divuw        a1, ra, t4
                  srliw        s1, s5, 20
                  nop
                  or           t4, t6, t6
                  divu         a5, a1, s1
                  c.srai       a1, 28
                  srai         t1, ra, 50
                  or           a0, s6, s4
                  mul          a3, a6, s4
                  srliw        s10, s5, 21
                  sraw         t5, s6, a6
                  add          t4, sp, s7
                  c.and        a1, a4
                  c.addi16sp   sp, 80
                  c.addi16sp   sp, -16
                  c.andi       s1, 14
                  c.lui        s2, 15
                  slliw        a0, t1, 8
                  c.srai       s0, 23
                  mulhsu       s10, tp, a2
                  lui          sp, 249441
                  c.xor        s1, a5
                  ori          tp, s0, 2019
                  remuw        t2, a6, tp
                  slti         t6, s1, 1400
                  mulh         a6, a2, s11
                  c.slli       a2, 29
                  c.li         t5, 30
                  divw         s10, t0, a3
                  srli         t1, s6, 26
                  mulhu        ra, t0, s4
                  subw         ra, t2, s0
                  c.sub        s1, a2
                  c.mv         gp, a1
                  div          a0, ra, s5
                  subw         ra, a7, t4
                  srliw        tp, a3, 27
                  ori          sp, a4, 1616
                  or           gp, a6, t3
                  c.add        s4, s0
                  nop
                  c.addi4spn   a0, sp, 592
                  subw         a5, s11, t2
                  c.addi4spn   a2, sp, 624
                  c.addw       a0, a0
                  mulw         s0, s2, a5
                  divuw        tp, sp, t0
                  mulw         t2, t6, a4
                  remw         t5, t3, s4
                  xori         t2, s0, -828
                  sll          a0, tp, s8
                  c.addw       a0, s0
                  c.mv         s4, a1
                  c.li         s10, 1
                  slli         s0, sp, 45
                  c.addiw      a3, 25
                  mulh         s1, ra, s4
                  sltu         zero, t0, sp
                  c.xor        a3, a1
                  sub          s8, s4, t1
                  c.addiw      a5, -1
                  c.addi       t4, -1
                  rem          t2, a0, s7
                  auipc        s7, 765844
                  addw         s9, a5, tp
                  slli         s4, t3, 19
                  divuw        a1, s7, t1
                  c.addiw      a3, -1
                  sltu         s8, a7, s2
                  rem          a6, t6, t2
                  div          s9, s0, sp
                  nop
                  nop
                  remuw        t6, t2, s9
                  or           a1, a5, t0
                  c.and        a3, a3
                  c.or         a0, s1
                  divuw        t2, a5, s0
                  c.addi4spn   a1, sp, 416
                  slli         s8, a4, 31
                  and          a2, gp, s10
                  lui          a2, 383670
                  addiw        s5, s11, -193
                  c.nop
                  srliw        gp, s2, 6
                  auipc        s0, 900932
                  remu         s8, s0, gp
                  ori          s0, t5, 2033
                  c.sub        a1, a4
                  addi         ra, zero, -1664
                  xori         t4, a2, -472
                  slliw        a5, sp, 24
                  c.and        a4, a5
                  c.andi       a1, -1
                  slt          a2, t2, zero
                  srli         s10, tp, 56
                  c.srai       a3, 24
                  c.lui        s5, 9
                  sraw         s0, s8, s6
                  mulw         t1, s10, a5
                  sra          a7, t6, sp
                  c.addi       a1, -1
                  or           t2, ra, a0
                  srai         s0, t1, 20
                  sub          a6, a2, s11
                  c.addiw      s10, 3
                  c.srai       a5, 30
                  divw         s1, a2, a0
                  auipc        tp, 1015222
                  c.slli       s4, 29
                  slli         a7, a3, 29
                  divu         s7, t2, t1
                  c.srli       a0, 27
                  mulh         a7, a2, s8
                  c.addiw      a5, -1
                  c.andi       s0, 30
                  mulhu        a2, zero, t5
                  add          a0, s2, a6
                  remu         s11, t0, a2
                  mul          s4, a0, a4
                  c.add        a5, s7
                  sll          t1, a4, s5
                  mulhsu       tp, s0, t6
                  c.and        a4, a5
                  remu         a3, a4, a7
                  sltiu        sp, t4, -969
                  c.and        a4, a0
                  srli         s0, s10, 57
                  mulhu        s4, t2, t3
                  srlw         s11, tp, t5
                  add          gp, s4, a3
                  addiw        tp, s4, 570
                  srlw         s9, t5, t6
                  or           zero, ra, s10
                  sllw         s9, a7, s4
                  slti         s0, a6, -1270
                  c.add        t4, ra
                  slli         a1, s0, 17
                  c.andi       a3, 20
                  c.and        a0, a1
                  mulhu        s11, s5, s7
                  nop
                  sllw         sp, s4, ra
                  c.addi       ra, -1
                  addi         ra, s10, -277
                  addiw        a4, s0, 68
                  subw         sp, s0, s6
                  addiw        s8, t2, 747
                  c.and        a3, a5
                  c.and        a4, a1
                  auipc        t2, 980548
                  mulw         gp, ra, tp
                  sltiu        a5, s5, 666
                  slti         t4, s1, -1536
                  c.sub        a2, s0
                  c.subw       a5, a4
                  sltu         s1, a0, a5
                  remuw        s0, a2, a1
                  and          s2, a5, s4
                  c.li         ra, -1
                  xori         t2, s4, -903
                  subw         ra, s4, s5
                  sltiu        s11, t2, -195
                  srliw        t4, sp, 10
                  srai         t2, zero, 8
                  sltu         s1, s4, a5
                  slti         s9, t6, -1706
                  or           a7, tp, a7
                  c.srli       a3, 20
                  subw         a0, sp, s5
                  addiw        s11, a0, 811
                  divu         a3, a7, zero
                  slli         s9, s2, 62
                  addiw        gp, a4, -1107
                  c.or         a4, s1
                  mulw         a0, a6, a7
                  sltiu        sp, t6, -1316
                  srli         a2, s7, 45
                  divu         s0, t4, s7
                  sra          a6, a4, a1
                  c.addi4spn   a4, sp, 496
                  sraiw        sp, t1, 3
                  sub          s8, a0, a4
                  sra          tp, t2, a0
                  sra          a6, s2, a6
                  andi         t2, s8, 835
                  slt          a0, t5, s9
                  sll          s4, a2, s0
                  mulh         a2, t0, s4
                  c.srai       a2, 2
                  sltiu        zero, a6, 1024
                  sra          t6, a1, s8
                  divu         t6, zero, s9
                  andi         zero, a3, -685
                  xori         a6, s4, 1871
                  remu         a5, a1, s6
                  and          a3, s8, a0
                  nop
                  subw         s5, t0, t4
                  mulhu        a4, s3, a3
                  rem          a0, t4, tp
                  sra          s0, t6, s1
                  li           s7, 0x4525ef606c018f6f #start riscv_int_numeric_corner_stream_9
                  li           s11, 0xffffffffffffffff
                  li           a4, 0xffffffffffffffff
                  li           a3, 0xe2c44c261d662be7
                  li           tp, 0xffffffffffffffff
                  li           s4, 0x8000000000000000
                  li           a7, 0x44066c57d45af15c
                  li           a6, 0x72dcea2c88055a1a
                  li           t2, 0x8000000000000000
                  li           s0, 0x0
                  addw         s0, s4, a7
                  divu         a4, s4, a7
                  remw         tp, s11, t2
                  remuw        s4, s11, a4
                  mulhsu       t2, s0, s7
                  sub          a3, a3, s11
                  mulw         a3, a7, a6
                  mulh         a7, s11, a3
                  mulw         tp, tp, s0
                  mulhsu       a6, a3, a3
                  auipc        a4, 1043867
                  auipc        a7, 717273
                  mulh         s0, t2, s4
                  subw         tp, t2, t2
                  subw         s0, a4, a6
                  addi         s7, s0, -231
                  divw         a6, s7, s0
                  mul          a6, a7, s11
                  subw         a6, tp, t2
                  divw         s7, s0, a6
                  subw         s4, s7, t2
                  auipc        s11, 1004168
                  remu         a3, a7, s11 #end riscv_int_numeric_corner_stream_9
                  srai         a3, t5, 21
                  slliw        s4, t5, 2
                  sll          s0, s0, a3
                  c.sub        a1, s0
                  auipc        ra, 785959
                  or           s0, a6, s4
                  c.add        s7, a3
                  c.addi16sp   sp, 352
                  addi         a5, s4, -2
                  andi         a5, t0, 1006
                  sub          s2, a2, s4
                  subw         ra, zero, t6
                  c.li         s7, -1
                  div          tp, s10, s9
                  c.srli       a2, 17
                  rem          t2, s1, s9
                  ori          a7, t3, -867
                  mulhu        ra, s8, zero
                  sra          s9, a5, s0
                  sraiw        a0, s3, 20
                  c.xor        s1, a1
                  srai         a7, a5, 40
                  rem          t2, a4, a3
                  xor          a1, a1, t4
                  c.add        s9, t6
                  c.add        tp, a6
                  nop
                  c.xor        s0, a1
                  c.srli       a0, 21
                  slti         a0, zero, 1795
                  srli         a5, s3, 3
                  c.lui        a3, 30
                  srlw         s10, a1, s10
                  subw         a2, a5, gp
                  divw         zero, sp, s0
                  srlw         s11, s4, s5
                  remuw        t0, t1, t6
                  addiw        s10, s11, 1342
                  ori          a5, s9, -578
                  slliw        s10, s4, 3
                  divuw        t0, s9, a2
                  c.subw       a2, a0
                  andi         t0, a5, -709
                  srlw         s11, a6, ra
                  subw         sp, gp, a4
                  c.andi       a0, -1
                  mulhu        zero, s1, a1
                  auipc        s2, 900990
                  srai         a7, a4, 60
                  add          s10, t5, a1
                  ori          s2, s0, -1056
                  srl          tp, s4, s3
                  slliw        t1, s0, 5
                  slt          gp, t5, t1
                  c.add        a0, t0
                  sraw         a7, s9, s11
                  c.addi4spn   a2, sp, 448
                  c.srai       a4, 16
                  andi         a7, a2, -1759
                  slliw        gp, s9, 31
                  c.andi       a1, -1
                  c.subw       s0, s0
                  xor          a1, s2, s11
                  c.srai       a5, 28
                  auipc        s8, 1009860
                  sltiu        a7, ra, 1070
                  divu         t0, t3, s4
                  c.or         a5, a3
                  slt          s4, s8, s7
                  slti         tp, t4, 970
                  addiw        s10, s4, -1846
                  add          s2, a0, s6
                  or           s7, t3, a7
                  srai         a5, a1, 7
                  xor          a5, s9, s7
                  c.nop
                  srl          t2, s8, s5
                  addiw        s0, a0, 630
                  sra          a0, s2, t4
                  c.mv         t5, t0
                  sraw         a6, a1, s2
                  remu         t6, s5, a7
                  c.mv         a0, t2
                  c.slli       a4, 11
                  c.and        a4, a0
                  sltu         zero, a5, s3
                  remu         a0, s0, t1
                  srli         a5, zero, 38
                  mulhsu       s8, a1, a0
                  sllw         a4, a5, a6
                  andi         a4, s10, -509
                  c.li         a1, 2
                  c.addiw      a4, -1
                  divw         a5, t2, a6
                  c.and        a5, a3
                  andi         s4, a4, -147
                  slti         s8, a0, -1581
                  c.addiw      a4, -1
                  srliw        a0, s3, 13
                  auipc        tp, 982165
                  c.andi       s0, -1
                  mulh         t0, a1, a2
                  c.add        a5, s11
                  srli         t5, a5, 39
                  divw         t4, t4, a1
                  addi         s9, t4, -2001
                  sll          a3, s0, s10
                  c.addi16sp   sp, 256
                  c.slli       t6, 27
                  remw         sp, s7, tp
                  addi         s10, s9, 1492
                  c.srli       s0, 3
                  mulw         zero, s4, t2
                  c.add        t2, a6
                  rem          s10, t3, s0
                  c.lui        gp, 9
                  divw         sp, s1, s7
                  mulhsu       s0, s6, t0
                  sll          a5, s11, a7
                  mulh         a3, a0, a2
                  c.and        a4, a1
                  c.addi16sp   sp, 496
                  xori         t4, a6, -1329
                  lui          s5, 975709
                  add          s5, s7, s4
                  add          zero, gp, sp
                  xor          a6, t6, zero
                  srli         s5, s10, 59
                  sub          s4, a7, s9
                  sltu         gp, s5, t5
                  c.andi       a4, -1
                  c.or         a0, a3
                  sraw         s0, s0, a7
                  andi         s4, zero, -1989
                  c.andi       a3, -1
                  c.addw       a0, a5
                  andi         a0, gp, -899
                  slli         ra, s11, 7
                  subw         t0, s10, ra
                  subw         s11, a4, a7
                  c.addiw      s11, 31
                  divu         gp, s9, s11
                  srl          a4, a1, s2
                  remu         s8, a0, s2
                  c.addi4spn   a0, sp, 624
                  divw         s0, t1, t0
                  sltu         t1, s4, s1
                  c.srli       a2, 1
                  sub          s5, a7, s3
                  sll          t2, zero, a3
                  sll          s4, a0, tp
                  sltu         ra, a0, t3
                  addi         t4, s4, -1311
                  c.srli       a4, 3
                  lui          a6, 175866
                  c.srai       a3, 29
                  mul          a2, s2, s0
                  srliw        a7, a5, 26
                  mul          t1, a0, a1
                  xori         s7, s1, 1021
                  sltiu        a4, a2, -475
                  sltu         a3, t4, s7
                  srli         s2, a0, 0
                  subw         a1, a4, s9
                  mulw         tp, a5, tp
                  xori         a1, t6, -109
                  srai         sp, zero, 17
                  mulhsu       sp, a2, s1
                  slli         t5, s1, 61
                  or           a7, t1, a7
                  c.mv         t5, s1
                  divu         tp, a0, a5
                  srlw         s11, s7, s1
                  andi         s8, t0, -242
                  lui          s10, 538082
                  sll          t4, s5, a2
                  slli         s10, s8, 43
                  slti         a1, zero, -545
                  c.sub        a0, a2
                  c.andi       a1, -1
                  c.lui        s5, 11
                  li           a0, 0x8000000000000000 #start riscv_int_numeric_corner_stream_10
                  li           t6, 0x8000000000000000
                  li           s1, 0x8000000000000000
                  li           t5, 0xffffffffffffffff
                  li           s11, 0xec0f73b703b5b6e4
                  li           a6, 0x0
                  li           s9, 0x49f1d1ce15a05976
                  li           a5, 0x0
                  li           s4, 0xffffffffffffffff
                  li           t0, 0xc3e47b9dc975dfb1
                  rem          a0, t6, a6
                  add          s11, s4, a6
                  remu         s4, s11, t6
                  mulhu        a5, s1, t5
                  remw         a0, t5, s11
                  addiw        a5, a0, 919
                  subw         s9, a0, a6
                  addiw        s4, a5, -610
                  nop
                  divuw        t0, s11, a6
                  addw         a5, a6, a5
                  rem          a0, t6, a6
                  addw         t5, t5, a5
                  remu         t6, t5, s1
                  remw         s11, a0, a0
                  remu         t6, t6, s4
                  add          a0, s11, t5
                  mulhsu       t5, a6, a0
                  nop
                  addw         s11, t6, a5 #end riscv_int_numeric_corner_stream_10
                  subw         a6, t1, s9
                  sraw         s8, s9, a2
                  mulw         a2, s7, s2
                  c.srli       a0, 30
                  mulw         a1, a0, tp
                  srliw        s5, t0, 0
                  c.and        a5, a0
                  c.slli       a5, 10
                  c.or         a1, a0
                  remu         s8, s9, s5
                  c.addiw      s5, 26
                  sltu         a7, s4, s3
                  mulw         a5, s5, t6
                  srliw        s7, a6, 31
                  c.nop
                  c.srli       s1, 15
                  sllw         s11, s0, zero
                  and          a0, a0, a2
                  remu         a7, t0, ra
                  sraw         s1, sp, a5
                  mulw         a5, gp, t5
                  ori          s10, t0, -1956
                  remu         a3, s1, ra
                  srlw         t2, a0, s9
                  slli         s1, s10, 19
                  srl          a6, s6, a0
                  nop
                  slti         s8, sp, 821
                  xori         t5, a4, 712
                  sll          sp, a1, t0
                  sraiw        s7, a3, 27
                  c.srli       a0, 26
                  c.slli       t4, 30
                  c.andi       a4, -1
                  slti         t5, a0, 59
                  sraw         a5, s4, s11
                  c.addw       a3, s0
                  c.sub        a5, a2
                  divw         s1, s8, s4
                  ori          s9, s10, 1165
                  srli         a6, s9, 22
                  lui          s8, 995687
                  c.addi       gp, 20
                  srli         t0, tp, 33
                  div          ra, a4, t6
                  c.addw       s0, a2
                  xor          a2, a1, s7
                  c.addw       a3, a3
                  c.sub        a5, a2
                  c.addiw      t2, -1
                  rem          tp, a0, a1
                  addi         ra, a0, -1425
                  addi         s11, a3, -133
                  addiw        a5, s3, -234
                  sltu         a4, t6, s3
                  c.addi4spn   a5, sp, 752
                  mul          t5, a7, gp
                  andi         a0, s4, -2022
                  c.subw       a2, s1
                  addw         sp, t5, t4
                  nop
                  andi         a2, tp, -992
                  addi         s1, gp, -1674
                  sltu         s10, a5, gp
                  slti         s1, t5, 283
                  sub          t1, s9, s4
                  sraiw        s11, a5, 25
                  c.andi       a3, 0
                  slli         s11, ra, 7
                  subw         t1, s9, t6
                  sraiw        t6, a5, 6
                  xori         t5, s10, -1877
                  srli         t0, t0, 12
                  auipc        a5, 963668
                  c.or         s0, a5
                  c.addw       a5, s0
                  lui          a6, 1045422
                  xor          a4, a3, t0
                  mul          t6, a3, s0
                  slti         a3, s0, -1168
                  rem          a2, gp, s5
                  c.sub        s1, a5
                  c.subw       a2, a4
                  mulhsu       a6, a4, s2
                  srliw        a0, t3, 22
                  srlw         sp, t1, t0
                  mulhu        s9, t5, t0
                  c.sub        a0, s0
                  c.addi4spn   s0, sp, 848
                  remuw        a6, s1, t6
                  sll          s4, t1, s2
                  c.nop
                  c.addi       a4, -1
                  c.xor        a2, s1
                  c.and        a0, a2
                  slli         s8, s7, 61
                  c.and        a5, a2
                  divuw        s5, a1, s11
                  sltu         s7, s9, s4
                  c.addiw      s8, -1
                  mulh         t1, t6, sp
                  lui          a2, 638662
                  div          a3, t2, s5
                  c.sub        a1, a3
                  c.xor        a5, a3
                  remuw        tp, s10, s11
                  xori         t0, s1, -1811
                  div          zero, t3, t5
                  remw         a0, s1, a1
                  srliw        a1, a7, 27
                  c.li         sp, -1
                  c.lui        t6, 13
                  sra          t4, zero, a1
                  srliw        t4, tp, 26
                  c.srli       a5, 29
                  c.slli       gp, 30
                  remw         s10, s0, a1
                  srl          gp, s9, s11
                  mul          a4, t6, s4
                  slli         tp, t5, 39
                  andi         s1, t3, 1250
                  c.addiw      ra, -1
                  mul          s9, sp, a6
                  slli         s5, a5, 21
                  mulhsu       s9, a7, s1
                  addiw        t1, s3, 723
                  slli         zero, t3, 35
                  addw         t6, s0, s7
                  sltiu        s10, t2, 1132
                  c.lui        a6, 22
                  srliw        t2, s4, 7
                  srlw         gp, a6, sp
                  c.nop
                  sll          s9, gp, a6
                  sraw         s11, a2, a5
                  ori          a4, zero, 1507
                  srliw        s8, s7, 4
                  sltiu        sp, s10, -29
                  srliw        s5, s10, 8
                  srl          s11, a1, t6
                  sll          t6, t4, a4
                  sub          s0, sp, t3
                  subw         s8, s10, t1
                  c.andi       s1, 7
                  addi         a5, gp, -512
                  c.srli       a4, 25
                  c.mv         a7, s2
                  divw         t0, t2, a7
                  auipc        s7, 1007998
                  mulh         a2, t4, a0
                  remw         s0, a0, s9
                  auipc        a2, 644437
                  addw         a5, s1, t6
                  sraiw        a5, t5, 24
                  andi         a1, t1, -1992
                  srl          gp, a5, a0
                  c.xor        a0, a0
                  sub          a7, s2, a2
                  remuw        gp, a0, s1
                  sllw         t2, s9, sp
                  c.srli       a3, 7
                  sub          s1, t6, s7
                  sll          s7, a5, a0
                  mulw         sp, s4, gp
                  c.xor        a4, a5
                  c.and        a4, s1
                  sll          s4, t0, t1
                  add          s5, s4, t6
                  addw         t0, a2, s0
                  c.addi       t6, -1
                  subw         s4, a3, s1
                  srli         a2, ra, 22
                  ori          ra, a4, 1445
                  c.li         sp, 28
                  slt          s7, t6, s10
                  c.slli       t1, 26
                  rem          s7, s11, s5
                  sltu         t1, t2, a6
                  c.add        ra, s6
                  mul          gp, t5, t1
                  mul          sp, s5, s0
                  sra          t0, s4, s11
                  sllw         s8, s10, tp
                  c.addw       a0, a1
                  c.sub        a5, a3
                  addi         s10, a0, 1771
                  c.sub        a3, a0
                  c.addiw      t1, -1
                  c.slli       a1, 21
                  divw         tp, t3, gp
                  remuw        s11, s10, t3
                  c.li         a7, 9
                  c.addi16sp   sp, -16
                  mul          t5, t6, s11
                  remw         a0, s5, s3
                  xori         a3, t5, 1219
                  ori          s5, s11, 1923
                  sll          s9, a7, gp
                  mulhu        s2, s1, a0
                  c.addiw      s9, 25
                  c.srai       a2, 11
                  c.andi       a0, 21
                  c.addw       a2, a2
                  div          s9, a7, a2
                  auipc        t4, 1026989
                  and          a1, s9, sp
                  c.srai       a1, 20
                  addiw        a3, s9, -749
                  xor          s9, zero, t0
                  mulhsu       s11, s8, a5
                  c.slli       t4, 4
                  remw         a6, s0, t5
                  lui          s8, 515797
                  c.addiw      tp, 23
                  c.addw       s1, a1
                  add          s10, s8, t0
                  lui          a3, 1047141
                  c.addiw      t0, -1
                  slliw        t0, a4, 24
                  auipc        t5, 702630
                  mulh         s4, s1, s4
                  slliw        s8, t3, 30
                  mul          a4, s9, t1
                  divu         gp, s10, s3
                  sraiw        a0, a0, 19
                  div          zero, a7, s0
                  c.srai       s1, 15
                  addw         s1, s2, s8
                  addi         a0, a0, -1758
                  c.nop
                  mulhsu       s4, a6, s4
                  slt          a1, ra, s6
                  c.addi       a2, -1
                  sll          s9, s1, a3
                  srai         ra, zero, 49
                  divuw        s9, s7, gp
                  c.srai       a0, 12
                  divuw        a4, t3, a0
                  rem          t0, a3, s2
                  ori          t2, gp, 1044
                  divuw        a2, tp, s9
                  sltiu        s5, ra, 719
                  divw         a7, t0, a1
                  srai         s10, s11, 14
                  addw         a3, gp, t6
                  c.nop
                  c.nop
                  divw         t2, a2, s1
                  sllw         t1, a7, ra
                  slt          s4, s11, s11
                  subw         a1, s2, a1
                  c.and        a1, a0
                  c.addi16sp   sp, -16
                  c.lui        s7, 25
                  divuw        s5, a2, s7
                  slli         ra, t5, 4
                  c.addw       a5, s1
                  c.sub        a5, a0
                  auipc        sp, 506071
                  sltiu        a5, a3, 37
                  c.add        s1, tp
                  srliw        a7, a0, 11
                  c.srai       a4, 5
                  lui          s7, 1045852
                  div          s11, s1, tp
                  remw         a6, s7, t4
                  sllw         ra, t3, s0
                  sllw         a5, t3, zero
                  sraw         tp, a2, ra
                  sllw         zero, zero, t1
                  andi         gp, s11, -747
                  auipc        s0, 798947
                  addi         ra, a0, 1306
                  c.mv         a3, s2
                  c.srai       a1, 13
                  mulh         s7, s11, a2
                  c.subw       a5, a2
                  and          zero, s8, s2
                  c.slli       gp, 11
                  and          ra, t5, s6
                  nop
                  slti         tp, ra, 1037
                  sll          s9, s5, s3
                  andi         sp, a1, 664
                  mulhu        s8, a1, a7
                  xori         s0, t4, -898
                  srli         a5, t3, 16
                  c.addi4spn   a3, sp, 608
                  and          s9, a5, s2
                  sraiw        gp, a3, 21
                  sraw         zero, a1, s5
                  nop
                  sraiw        zero, s10, 27
                  mulw         t5, tp, s1
                  c.addiw      s0, 20
                  sllw         t1, s9, s2
                  add          s0, s6, s5
                  c.addiw      t1, 11
                  srai         a0, sp, 37
                  c.addi4spn   a4, sp, 928
                  c.addiw      s2, -1
                  divu         t6, gp, s7
                  remu         s4, a7, t2
                  or           s11, t0, a3
                  rem          a2, s1, s0
                  c.srai       a0, 10
                  c.subw       a2, a5
                  sraiw        zero, s6, 20
                  remu         t5, s0, a6
                  sraw         a1, s7, s2
                  auipc        s8, 874765
                  slt          a7, tp, a7
                  andi         a6, a6, 1621
                  xori         a5, sp, 1138
                  srlw         a0, a2, a0
                  mulhu        a0, a5, s3
                  c.lui        s11, 18
                  sll          s10, s10, gp
                  divu         s9, t2, t6
                  mul          s11, s10, s0
                  c.or         s0, a5
                  and          zero, s7, s5
                  c.sub        a4, a4
                  mulw         s1, t6, t2
                  srli         s2, t1, 35
                  c.addw       a4, a5
                  mulhsu       a4, a6, s3
                  ori          a0, t4, -1323
                  c.or         a4, a4
                  nop
                  c.xor        a5, a5
                  auipc        tp, 779292
                  srl          t0, s4, s7
                  c.sub        s0, a4
                  andi         s4, t2, -1600
                  remuw        a5, a7, t5
                  c.xor        a2, a1
                  sraw         s5, a1, s3
                  rem          t4, t5, t4
                  sra          s5, t2, tp
                  c.xor        a3, a3
                  remw         s1, tp, t2
                  divu         sp, a2, a4
                  divu         t0, t5, a1
                  div          a3, s2, ra
                  c.addi       s0, 25
                  c.sub        a5, s0
                  nop
                  srli         t6, t0, 30
                  c.addi16sp   sp, 368
                  c.nop
                  c.addi       a2, -1
                  c.add        s2, t5
                  subw         t1, s5, s3
                  slli         a0, t0, 6
                  c.and        a5, a2
                  c.xor        a2, a4
                  c.sub        a3, a3
                  c.slli       s9, 1
                  c.lui        ra, 4
                  addi         a2, s11, -583
                  xor          a4, sp, t5
                  addiw        s0, a4, 850
                  add          s1, a2, s7
                  divuw        t1, s11, a3
                  srliw        a7, a0, 15
                  srliw        sp, s6, 7
                  c.and        a3, a2
                  and          t4, a0, t3
                  c.srli       a5, 23
                  sub          t1, s7, a6
                  c.addi       t0, -1
                  divuw        t4, s5, a7
                  c.addi4spn   a1, sp, 832
                  srl          a7, t2, s4
                  c.li         sp, 7
                  add          s8, t1, s10
                  mul          a7, s5, s6
                  mulhsu       s5, s0, a7
                  c.slli       s0, 21
                  sra          s7, t1, a0
                  remu         s9, sp, s4
                  sllw         s8, s5, gp
                  c.lui        t6, 28
                  c.srai       a5, 12
                  c.nop
                  remw         s11, s7, a1
                  sraiw        a4, t3, 13
                  add          a0, s5, t3
                  addw         zero, t6, t3
                  subw         sp, s2, s1
                  srlw         t2, a2, s8
                  remu         tp, zero, t5
                  c.add        a4, a5
                  c.sub        a0, a4
                  c.mv         s7, s0
                  or           s11, s0, s1
                  c.mv         gp, tp
                  divw         s10, a7, ra
                  sll          zero, a7, s3
                  add          a0, sp, a0
                  c.srli       a2, 11
                  or           s7, a5, s9
                  c.addi4spn   a4, sp, 544
                  remw         s2, tp, sp
                  sll          t5, zero, t4
                  or           t6, s7, a2
                  sltiu        tp, a2, -790
                  add          s4, a3, t6
                  c.addw       a2, a3
                  c.addi4spn   s1, sp, 544
                  addi         t1, a1, 1238
                  addw         zero, s9, s3
                  and          t0, s9, ra
                  slliw        ra, a1, 4
                  srl          a2, zero, sp
                  c.sub        a4, a5
                  sub          s5, s5, sp
                  or           a0, t1, a7
                  slli         s7, t2, 9
                  addw         a4, s6, a2
                  remuw        t5, a4, a4
                  slli         s7, t3, 43
                  slti         s7, s4, 1898
                  c.add        a1, s4
                  c.subw       a5, a5
                  xor          s9, ra, s10
                  sltu         gp, s8, s0
                  c.sub        s1, a3
                  srl          t5, s8, a2
                  mul          ra, a5, sp
                  srliw        t2, sp, 8
                  slt          a6, t6, a1
                  c.xor        a5, a0
                  sllw         s4, s2, s8
                  nop
                  nop
                  c.slli       s4, 20
                  c.mv         ra, a2
                  divuw        s5, s8, t2
                  remw         a4, s11, s3
                  xori         s1, s2, -1639
                  c.addiw      s7, 4
                  andi         s5, t6, 1708
                  c.srai       a2, 18
                  ori          a0, t6, -1790
                  c.nop
                  auipc        a1, 1044604
                  or           t0, s4, s10
                  remuw        t2, s6, s3
                  sub          s2, a0, ra
                  lui          s1, 941780
                  srliw        a5, s3, 30
                  lui          sp, 975100
                  or           s8, s5, a4
                  mul          s5, t2, a3
                  ori          s7, s3, 639
                  c.andi       a2, 19
                  c.srai       a5, 27
                  andi         s2, s8, 951
                  c.subw       a3, s1
                  srl          t0, s4, s4
                  mulhsu       a2, ra, s3
                  c.lui        s0, 24
                  srli         t5, s9, 62
                  sll          s4, t0, s2
                  remu         a6, t1, a4
                  remw         sp, s6, s1
                  c.sub        s0, a0
                  addi         a7, a7, 39
                  c.mv         t1, s2
                  add          t4, t4, a6
                  c.or         a1, a3
                  slliw        a0, s5, 26
                  sll          s4, s7, s3
                  slt          s8, gp, t6
                  sra          s11, s0, s9
                  andi         ra, s0, 1377
                  add          a5, t4, s5
                  c.subw       a5, a2
                  sub          zero, a2, s8
                  srli         t1, zero, 58
                  mulw         s0, a3, s8
                  slli         s9, s5, 55
                  remu         a4, a6, t1
                  add          t2, a7, a2
                  sltiu        s5, t2, 113
                  srlw         zero, s7, t4
                  c.nop
                  divu         zero, s1, sp
                  c.li         s11, -1
                  sub          a3, t1, a1
                  addiw        a6, s7, -1459
                  c.sub        a4, a4
                  divuw        t0, s8, s0
                  subw         s5, s0, sp
                  remuw        s0, s7, zero
                  c.xor        s0, a4
                  c.or         a0, a1
                  mulw         a0, a2, a7
                  div          s10, gp, s2
                  divu         a2, s6, s9
                  and          sp, t5, t2
                  mul          t4, s8, t5
                  c.addi16sp   sp, -16
                  slli         s8, a0, 38
                  srai         s4, s0, 31
                  addw         a5, s8, t6
                  c.lui        t1, 27
                  andi         s4, s8, -501
                  sllw         t6, t3, t6
                  srai         s5, s3, 30
                  c.addiw      s2, 15
                  add          sp, s9, ra
                  xor          t5, t1, a6
                  sll          a4, sp, t3
                  c.or         s0, a1
                  div          a4, t4, s0
                  c.mv         s2, a0
                  sltiu        t1, ra, -631
                  sltiu        t1, t0, 1653
                  remuw        s11, sp, zero
                  ori          t5, a6, 1616
                  sraw         a4, s0, sp
                  slli         a3, ra, 42
                  sltu         s10, t1, s0
                  c.addiw      a2, 12
                  nop
                  remw         sp, a1, tp
                  divuw        t5, s6, ra
                  sltiu        ra, a0, -598
                  c.and        a0, a5
                  sllw         t2, t0, s1
                  mulw         gp, a7, t5
                  div          s1, tp, t5
                  add          a1, sp, a5
                  slli         a2, sp, 23
                  auipc        tp, 1013635
                  remw         zero, a5, t0
                  mul          s7, a5, s5
                  sraiw        s4, ra, 13
                  c.addi16sp   sp, 64
                  rem          s0, a2, tp
                  slt          a2, t0, a0
                  c.and        a5, a0
                  c.slli       t5, 3
                  remw         t5, gp, zero
                  sllw         a3, t3, t1
                  div          gp, t3, a0
                  sraw         t6, a3, s3
                  and          a6, s10, a1
                  and          a2, s4, t4
                  addiw        s1, tp, -1205
                  subw         t4, a7, t3
                  rem          a7, s7, a7
                  c.subw       a5, a5
                  add          a1, s6, s10
                  xori         t2, a6, 358
                  addiw        t6, s10, -2006
                  mul          zero, a7, s8
                  andi         t0, s0, -1024
                  srliw        s2, a0, 16
                  c.or         s1, a5
                  andi         gp, gp, -23
                  andi         s10, a3, 749
                  ori          s2, s6, -895
                  rem          t1, s2, sp
                  sra          a6, gp, ra
                  rem          tp, s5, a2
                  c.subw       a1, a2
                  c.andi       s1, 24
                  remw         s5, s2, t0
                  auipc        t4, 979760
                  c.mv         s8, s3
                  mulh         tp, t0, a7
                  sltu         s4, s6, t3
                  remu         a2, a3, zero
                  lui          s5, 934735
                  srli         ra, s9, 61
                  sraiw        a2, s3, 3
                  sllw         s1, zero, tp
                  sub          a5, s9, s11
                  slti         t4, zero, 712
                  mul          t2, t4, ra
                  c.slli       s8, 20
                  srl          a6, a3, a1
                  c.xor        s1, s1
                  sll          a7, sp, s5
                  divu         gp, t2, zero
                  c.addi       t6, 4
                  lui          sp, 523753
                  sraw         s8, s8, a6
                  subw         t6, gp, t6
                  c.srai       s1, 15
                  divuw        sp, s8, s5
                  addi         s0, s1, -1040
                  sra          s7, s4, s9
                  c.addi16sp   sp, -16
                  nop
                  c.addiw      s8, 12
                  addw         t4, t1, t5
                  remuw        a6, s3, s9
                  slti         s11, t5, 1573
                  mulh         a2, a5, zero
                  c.addi4spn   a3, sp, 960
                  slti         sp, t2, 1348
                  c.and        a5, a1
                  c.addiw      t4, -1
                  rem          s0, t1, a6
                  c.nop
                  c.sub        s1, s1
                  c.nop
                  divuw        a2, s11, s9
                  c.addi16sp   sp, -16
                  auipc        a3, 980054
                  c.addi       s5, 10
                  add          a7, zero, s7
                  or           sp, s1, ra
                  sltiu        a5, a7, -768
                  c.addw       a5, a0
                  sra          s8, gp, s2
                  add          s5, a1, s5
                  c.addi16sp   sp, -16
                  c.addiw      a7, -1
                  c.or         s0, a5
                  slli         a4, a0, 43
                  c.sub        a5, a1
                  lui          a3, 521771
                  addw         s4, sp, gp
                  srl          s8, a1, s0
                  divu         tp, t1, s11
                  divuw        a5, t5, s1
                  sltu         s8, ra, s7
                  div          s10, a0, s3
                  c.and        s1, a3
                  srl          s8, s3, s2
                  remw         s4, t3, a1
                  divw         s10, t2, s6
                  srai         t4, s8, 35
                  mul          s11, a0, t4
                  c.addi16sp   sp, 192
                  ori          a3, a2, -1134
                  c.slli       s2, 11
                  nop
                  srli         a7, a4, 52
                  mulhsu       s7, a4, a2
                  c.addi       s7, -1
                  addw         s7, s7, s3
                  srai         gp, zero, 3
                  remu         a3, s8, a2
                  c.addw       a4, a0
                  slt          ra, t0, t4
                  c.and        a0, a5
                  c.andi       a0, 6
                  c.xor        s1, s1
                  divuw        t0, s7, s1
                  c.or         a2, a2
                  addi         a5, s1, 440
                  remuw        a2, zero, tp
                  sllw         t5, a1, a1
                  c.addi4spn   s0, sp, 640
                  sra          s1, t5, s10
                  addiw        a5, s1, -461
                  c.and        a0, a0
                  and          s9, t2, a5
                  xori         gp, a4, -1246
                  sub          zero, s8, a1
                  srli         ra, s1, 57
                  sra          t2, s1, s2
                  slli         s7, a5, 57
                  sll          a3, ra, s9
                  c.add        ra, t5
                  c.nop
                  addi         s5, a4, 535
                  c.addi       t2, 2
                  nop
                  sraiw        sp, a4, 28
                  c.add        t1, s5
                  nop
                  sltiu        zero, s2, -1977
                  c.nop
                  addiw        s11, s1, 1930
                  remu         a7, s0, s0
                  srlw         tp, t3, s9
                  c.srai       a3, 30
                  sltiu        a1, tp, -1271
                  xori         s0, s9, 1122
                  sll          zero, a2, t5
                  addi         t5, t5, -1618
                  xor          s11, s1, t5
                  mulh         t2, a0, s3
                  sra          t2, ra, t1
                  c.srli       s0, 1
                  nop
                  sltiu        zero, s2, -962
                  c.li         a4, -1
                  nop
                  div          s4, a3, a4
                  c.srai       a4, 28
                  or           t4, sp, s3
                  c.nop
                  remu         a5, t1, s1
                  c.nop
                  mulh         t4, s3, a3
                  add          tp, s8, a6
                  c.addi4spn   a2, sp, 96
                  srlw         sp, s0, a2
                  andi         zero, a0, 7
                  remw         s7, s8, s8
                  sraiw        a5, zero, 2
                  sra          ra, tp, a0
                  divu         a6, s3, sp
                  rem          t2, t6, s9
                  c.addw       a0, a2
                  c.addiw      s4, -1
                  subw         a1, t5, a6
                  c.lui        s7, 4
                  auipc        a7, 749588
                  c.srli       a1, 16
                  c.mv         t5, s10
                  remw         t1, s2, gp
                  sraw         zero, s11, a2
                  slliw        t2, s1, 28
                  nop
                  srli         a3, s3, 14
                  c.add        s1, a5
                  c.addw       s1, a5
                  slli         s5, s4, 56
                  c.and        a4, a4
                  andi         s7, s9, -378
                  mulhu        tp, t0, t0
                  addi         a0, t5, 559
                  div          t4, a3, s7
                  andi         s9, a3, 213
                  div          a7, a2, a2
                  srliw        t1, tp, 13
                  c.or         a3, a5
                  xori         zero, s4, -1799
                  slt          s11, s6, s6
                  mulhsu       s4, t5, s11
                  mulw         s8, zero, sp
                  c.srai       s0, 2
                  c.srai       s1, 29
                  c.mv         a7, s1
                  divuw        a5, t0, a0
                  srlw         zero, a0, ra
                  lui          t0, 917499
                  mulhsu       s11, s10, tp
                  mul          t6, gp, sp
                  c.addi4spn   s0, sp, 576
                  subw         sp, t2, s8
                  sra          s1, a5, s4
                  sltu         s5, s9, a1
                  c.addi       t0, -1
                  addiw        s7, s9, -1531
                  srli         s1, t0, 47
                  divw         t4, a7, s0
                  rem          a6, t3, a7
                  mul          zero, t3, s3
                  srli         t4, t1, 62
                  c.andi       a5, 29
                  mulhu        s5, s0, t3
                  srli         gp, a3, 16
                  sraiw        s11, ra, 7
                  divu         t0, s11, a0
                  mulw         t2, a0, s0
                  subw         t0, t3, s0
                  c.addiw      s7, -1
                  auipc        tp, 972269
                  srli         a5, a4, 58
                  or           s5, t1, s10
                  subw         t2, tp, tp
                  c.xor        a5, a4
                  subw         s1, tp, a4
                  divw         a1, s3, a4
                  c.slli       a3, 24
                  c.or         s0, a4
                  c.mv         t1, s4
                  c.nop
                  sllw         t5, a3, zero
                  divuw        s0, s0, t6
                  sltiu        ra, s8, -534
                  divuw        t5, a3, a0
                  addw         zero, s9, a2
                  c.andi       a3, 0
                  remw         t1, sp, s11
                  lui          a0, 978481
                  mul          t6, a3, t0
                  sraw         a7, s0, t1
                  rem          a2, a2, tp
                  mulh         sp, s5, s8
                  c.subw       s1, a5
                  sllw         a2, s11, sp
                  c.andi       a2, 16
                  addw         s0, s10, t1
                  c.add        t6, s5
                  remu         t0, t2, tp
                  c.nop
                  c.addi4spn   a0, sp, 384
                  c.mv         s5, s3
                  andi         s1, ra, -1126
                  c.srai       a0, 16
                  c.slli       s2, 30
                  sraiw        a2, t4, 11
                  srai         a7, gp, 46
                  slliw        gp, t0, 3
                  sra          t4, t1, a6
                  or           tp, t1, t5
                  rem          a2, t4, t4
                  remu         ra, s1, tp
                  rem          s2, s8, s3
                  divu         s2, zero, s10
                  c.or         s0, a0
                  mulh         a1, a3, s9
                  mulw         s8, a6, zero
                  c.and        a4, a1
                  mulh         a5, a5, t5
                  mulw         s7, s5, t0
                  srai         a3, t5, 39
                  c.addiw      s0, -1
                  srliw        gp, s4, 15
                  addw         ra, s6, a4
                  c.srai       a1, 14
                  remuw        t4, t1, t4
                  and          t2, a2, a0
                  slli         a4, a4, 17
                  c.addi16sp   sp, -16
                  c.nop
                  remuw        s4, s1, a0
                  or           gp, a3, s9
                  slli         sp, s7, 12
                  mulhu        s8, a7, a4
                  c.addi16sp   sp, 96
                  mulhsu       s0, a0, s6
                  srliw        s8, ra, 30
                  divuw        zero, a3, a0
                  sltu         s10, t0, a7
                  subw         a7, gp, gp
                  mulh         t6, zero, t4
                  rem          a5, gp, zero
                  c.slli       a2, 1
                  c.srai       a4, 1
                  slliw        a5, s4, 14
                  addi         t4, a5, 1641
                  sllw         s1, t6, s1
                  slli         s1, t5, 33
                  sltiu        s11, s10, 1105
                  sltu         sp, ra, a5
                  srlw         ra, gp, gp
                  c.sub        a1, a5
                  c.srli       a0, 6
                  slt          t5, t6, s7
                  remw         a6, sp, s11
                  sraw         s11, a7, s4
                  divuw        t4, a0, sp
                  divu         t2, t2, s0
                  remuw        a0, t6, s5
                  remu         t0, s8, sp
                  mulhu        ra, t6, a2
                  andi         s5, s3, 1887
                  c.add        t2, t2
                  srli         t4, s9, 21
                  mulw         a5, a1, s10
                  srli         s11, sp, 50
                  mulw         tp, s1, t2
                  nop
                  lui          tp, 653383
                  sltiu        s10, gp, 225
                  and          s7, a5, a6
                  andi         a5, s8, 59
                  remuw        ra, s2, a3
                  div          a0, t1, a3
                  slt          tp, gp, s9
                  nop
                  xori         s0, t3, -858
                  divw         s8, a3, s0
                  c.or         a0, a5
                  srai         a6, tp, 10
                  addw         a3, s5, t3
                  ori          a3, s6, 1865
                  srlw         s11, a5, s3
                  sraw         zero, zero, s2
                  rem          a4, a5, a5
                  addw         t0, s9, ra
                  c.lui        a3, 3
                  srliw        gp, s11, 29
                  xor          s0, sp, sp
                  divu         s8, t6, s1
                  c.add        a5, t5
                  or           sp, s1, a2
                  srai         s4, t3, 53
                  divu         a2, a2, t6
                  sll          t5, s11, zero
                  mulw         s7, a6, t1
                  nop
                  addi         s0, a2, -1004
                  or           a5, sp, ra
                  sraiw        s5, a0, 6
                  sltiu        t1, a5, 764
                  c.mv         t4, s11
                  sllw         sp, a2, s0
                  srli         a2, s8, 49
                  c.addiw      t2, -1
                  nop
                  c.or         a3, a5
                  sllw         s8, s5, s7
                  c.li         t5, -1
                  sub          a3, s8, t2
                  mulw         s4, t0, s11
                  or           t6, a1, s5
                  remu         a2, a7, a3
                  c.addiw      a1, 14
                  xori         tp, s6, -1202
                  sltiu        t2, s8, -1569
                  c.srli       s0, 18
                  ori          a6, s7, -1774
                  divuw        s7, a0, sp
                  slliw        sp, a7, 7
                  ori          a4, a0, 1872
                  sraiw        zero, sp, 2
                  c.sub        a4, a1
                  sltu         sp, tp, t4
                  divuw        s2, t2, s8
                  c.nop
                  sraw         t0, t2, s1
                  c.addi4spn   a4, sp, 192
                  c.and        s0, a0
                  srlw         t6, s8, ra
                  lui          t4, 485202
                  remuw        t6, sp, s4
                  srai         a5, sp, 39
                  c.add        s10, s2
                  srl          a0, s10, s0
                  slt          s5, a7, t3
                  c.addi16sp   sp, -16
                  c.andi       a4, -1
                  c.xor        s1, a2
                  c.srli       a4, 26
                  and          ra, s1, s8
                  srliw        a5, s8, 22
                  srai         s11, a2, 42
                  addiw        a3, t2, 94
                  subw         t1, a2, t4
                  c.addi16sp   sp, -16
                  or           s4, s10, a2
                  c.and        a2, a2
                  c.addw       s0, a5
                  mulw         s4, t4, s2
                  mulhu        s2, s9, s1
                  srlw         a3, a4, t2
                  srlw         s1, sp, s11
                  c.sub        a3, a1
                  c.addi       sp, 23
                  add          zero, a3, s5
                  c.add        s0, a7
                  xori         a0, s2, -29
                  c.srli       a2, 29
                  c.li         s10, -1
                  sltiu        t0, s11, 1218
                  srli         t5, ra, 46
                  c.addw       s0, a4
                  sraiw        s7, s7, 25
                  nop
                  lui          s4, 449346
                  srlw         t6, sp, s3
                  c.andi       a0, 0
                  addw         s10, a6, s1
                  c.nop
                  remw         s5, s6, s2
                  sltiu        t5, a1, 101
                  sltiu        a1, t1, -414
                  nop
                  slti         t4, a5, -1571
                  andi         t5, s4, -399
                  addi         s0, t4, 1981
                  sraiw        s10, s4, 1
                  srlw         t6, a3, s8
                  divu         s5, t4, s11
                  srli         s11, t6, 61
                  mulhsu       t4, a7, s3
                  sra          s8, s3, s11
                  divw         a1, sp, zero
                  c.add        s8, t4
                  sllw         s10, t6, t6
                  c.addi       a4, -1
                  sraiw        s1, s3, 15
                  c.lui        t1, 27
                  addw         s8, zero, t4
                  c.addi       s9, 19
                  c.srai       a2, 6
                  srl          a0, t5, s6
                  srlw         t6, a7, s3
                  slt          s0, ra, a2
                  c.addiw      s10, -1
                  srl          s4, s7, gp
                  mulh         a4, t5, a1
                  sub          zero, a4, a6
                  nop
                  andi         s5, t5, -811
                  or           s1, t3, a7
                  sllw         a3, s2, s9
                  or           s2, zero, tp
                  c.andi       a3, -1
                  sraiw        s1, s0, 14
                  sltu         s10, s6, s6
                  c.addi       a5, -1
                  sllw         s2, s7, gp
                  sllw         s1, s10, a6
                  or           s0, s7, t4
                  c.srai       a0, 17
                  srl          t2, s6, ra
                  srl          s9, s0, s9
                  sraw         ra, a5, a4
                  mulhsu       s4, s9, tp
                  divuw        a5, s2, gp
                  subw         s8, t5, s0
                  lui          a0, 194197
                  mulh         a2, s10, t5
                  subw         s11, s6, s6
                  slti         s9, s6, -1473
                  srliw        a7, s9, 31
                  lui          s11, 813981
                  sra          a2, tp, t4
                  slti         t0, t6, 505
                  slti         a7, s0, 1013
                  add          s10, s9, s8
                  srliw        a3, t5, 12
                  mulhu        ra, s3, t2
                  ori          a6, s2, -742
                  c.addi16sp   sp, 80
                  or           a1, a4, s11
                  sll          a3, t5, a5
                  sraw         a7, zero, a4
                  sllw         a0, gp, s7
                  c.li         t5, 7
                  auipc        t2, 500461
                  and          a4, s6, sp
                  c.xor        a5, a2
                  c.andi       a1, -1
                  remu         tp, s8, t6
                  sllw         t4, a4, s9
                  slti         t1, s6, -78
                  sra          s8, s4, s1
                  ori          s10, ra, 1595
                  sra          t5, s2, s5
                  addw         a6, t2, s0
                  or           a3, t3, s10
                  andi         a7, ra, 1136
                  c.addi16sp   sp, -16
                  srlw         s11, s0, t5
                  srliw        s11, zero, 13
                  c.xor        s0, a1
                  or           s0, t4, a4
                  sra          t4, s5, s6
                  c.and        a3, a3
                  sll          s2, tp, t2
                  nop
                  c.addw       s1, s1
                  slt          s1, s11, a1
                  c.subw       a1, a4
                  div          a3, t1, t1
                  slti         a5, t4, 1804
                  lui          gp, 913806
                  lui          a7, 970313
                  andi         t6, a5, -1179
                  xori         sp, a5, -1313
                  and          s5, a3, s5
                  c.mv         s10, sp
                  and          s4, tp, a6
                  srai         t5, s7, 28
                  or           s1, t6, s8
                  srl          a1, s9, a3
                  ori          t1, s6, 859
                  divw         s8, a3, t0
                  c.lui        a1, 30
                  c.addi16sp   sp, -16
                  lui          zero, 1041424
                  slti         t0, s4, 337
                  c.sub        a2, a3
                  mul          a4, s1, s1
                  c.lui        s10, 24
                  add          a3, tp, tp
                  andi         a1, a0, -1081
                  addi         gp, zero, -11
                  c.subw       s0, a4
                  c.addi4spn   a4, sp, 384
                  andi         zero, s3, 1823
                  divu         t1, gp, t3
                  andi         s4, t3, -1481
                  divuw        zero, t4, t3
                  c.lui        s11, 30
                  srli         a2, t4, 40
                  c.subw       a4, a3
                  c.addi16sp   sp, 64
                  or           sp, s4, t1
                  divu         s2, a0, t3
                  mulhsu       a7, zero, s0
                  c.nop
                  mul          t0, s1, a7
                  add          s5, tp, t0
                  sraw         s8, s10, s9
                  c.addiw      s2, -1
                  sraw         a5, a0, s1
                  c.addw       a4, a2
                  andi         a6, t6, 1491
                  c.and        a2, s0
                  slt          s7, t6, a2
                  or           s7, t3, s5
                  subw         s9, s1, a0
                  c.subw       a0, a3
                  srl          ra, s3, zero
                  mulw         a3, a1, a3
                  srliw        ra, t5, 31
                  sll          s4, t5, a0
                  srli         s9, s1, 12
                  and          s7, a6, s7
                  divw         s7, s8, a7
                  mul          t1, a0, s9
                  slliw        a1, s11, 9
                  sraiw        a0, t5, 28
                  addiw        gp, gp, 867
                  divu         t1, a3, s8
                  sltiu        a0, a6, -1397
                  or           s5, t0, t6
                  c.xor        a1, s1
                  or           a7, t1, gp
                  c.sub        a5, a3
                  c.addi       s0, -1
                  sltu         t2, a6, t3
                  srlw         gp, a6, t4
                  rem          sp, ra, s7
                  c.addiw      s9, -1
                  sltu         sp, s6, a6
                  c.add        a5, a5
                  c.lui        a5, 5
                  divuw        s5, a5, t1
                  sllw         a0, a2, ra
                  xor          s9, t1, a7
                  mulw         a5, a3, a3
                  addw         a5, s9, s7
                  srli         s1, t1, 6
                  c.addi16sp   sp, -16
                  mulh         zero, a0, a4
                  sub          s4, zero, a6
                  c.srli       a2, 20
                  sraw         tp, s11, t5
                  nop
                  c.or         a0, a1
                  srli         a2, s11, 59
                  c.sub        a3, s0
                  srl          t5, a4, gp
                  c.andi       s0, -1
                  xor          tp, t5, t1
                  addi         s5, gp, -1932
                  addi         s4, s4, 403
                  mulw         t1, s1, s7
                  slt          s9, s9, zero
                  sll          t6, t5, a5
                  c.andi       a4, -1
                  lui          s5, 487867
                  c.addw       a1, s0
                  subw         s0, s11, a3
                  ori          a2, t2, 155
                  c.subw       a1, a4
                  c.nop
                  subw         s8, t6, sp
                  c.srli       a5, 2
                  srli         tp, a5, 58
                  sra          t4, tp, s6
                  sraw         t0, a5, t0
                  slliw        a5, a4, 17
                  addw         a4, s7, t5
                  divu         zero, s4, ra
                  mulhsu       a5, a1, t4
                  c.addw       a0, a5
                  addw         a1, s2, a2
                  srliw        t5, a7, 6
                  divw         gp, t3, s6
                  andi         t0, s11, 133
                  remuw        a6, a1, t6
                  srai         s10, t2, 9
                  remuw        gp, a5, a5
                  sllw         a2, a2, s1
                  sub          s4, t2, s11
                  andi         sp, ra, 48
                  c.li         a4, -1
                  c.li         gp, 21
                  divuw        s11, t2, t0
                  remuw        s8, t3, a4
                  c.add        s11, a0
                  c.and        a2, a5
                  c.addw       s0, a3
                  sllw         t6, t5, t0
                  mulhu        a1, s11, s9
                  add          t4, a2, t2
                  slliw        t2, t4, 27
                  c.or         a5, a3
                  mulw         t1, s1, a3
                  c.sub        a0, a1
                  c.addw       a0, a1
                  c.addw       a3, a3
                  c.lui        tp, 19
                  addw         a0, a7, t2
                  remw         s9, zero, s4
                  and          s11, s8, a6
                  mulhu        t1, s5, t5
                  mulw         s9, s11, t0
                  mulw         zero, a1, sp
                  srliw        a5, tp, 29
                  slli         s11, s10, 15
                  c.addiw      s2, 11
                  slti         t5, s0, -160
                  c.addi16sp   sp, 448
                  sub          a7, t6, s8
                  sraiw        a7, a0, 3
                  ori          s1, ra, 905
                  and          a2, a4, a1
                  remuw        zero, s11, gp
                  sll          t0, ra, s5
                  slt          ra, a6, s3
                  sraw         t0, zero, s6
                  remuw        s4, a2, a7
                  c.add        t6, t6
                  c.andi       a1, 0
                  c.mv         gp, a5
                  lui          s4, 259317
                  slliw        a4, s10, 2
                  sll          a3, s5, s9
                  srl          a4, s9, t0
                  srl          zero, s11, s2
                  c.lui        s8, 31
                  mulhsu       t5, a4, a2
                  slli         s7, a4, 10
                  srai         ra, t6, 48
                  slliw        a1, s3, 30
                  addi         a7, a5, -1809
                  c.or         a4, a4
                  srlw         t1, t3, s8
                  nop
                  sra          s9, s0, a2
                  divw         s0, s6, s3
                  sra          t1, s6, ra
                  c.addi4spn   a0, sp, 304
                  sllw         s2, s1, t0
                  remuw        s4, sp, t0
                  srlw         s2, gp, s11
                  c.addiw      a4, -1
                  sub          t1, zero, a2
                  divw         t0, s6, zero
                  sll          s11, s0, s8
                  addw         t0, t6, s10
                  c.mv         t1, s6
                  remu         a7, s9, s11
                  c.addi       s4, -1
                  c.or         a3, a0
                  sraw         s10, a0, t2
                  mul          s0, a6, t6
                  sllw         a2, a5, a4
                  andi         a7, t2, 1857
                  slli         a6, s0, 35
                  c.sub        a2, s1
                  srlw         a1, a5, s7
                  mulhsu       a2, s4, s10
                  c.andi       s1, -1
                  mulhsu       s2, a2, s2
                  slliw        s4, zero, 31
                  divuw        a0, s0, tp
                  nop
                  c.li         gp, -1
                  sllw         t1, t5, t4
                  slli         a3, s6, 53
                  xor          a3, a2, sp
                  mulhu        s8, s0, a1
                  c.sub        a1, a5
                  c.nop
                  slt          s2, a5, t3
                  sltiu        s9, s9, 1886
                  sltiu        s1, t0, 1814
                  c.srli       s1, 24
                  c.addw       a1, a5
                  divu         s1, a4, t2
                  sub          s2, a1, s4
                  c.or         a3, a1
                  c.addw       a3, a4
                  div          s10, s1, s3
                  sraw         t1, s3, t4
                  remw         a7, gp, gp
                  sub          s10, a4, s1
                  add          a6, s3, s11
                  c.sub        a3, a0
                  remu         a0, s1, s2
                  c.addi4spn   a5, sp, 672
                  remu         t6, t2, tp
                  addi         ra, a2, 1302
                  ori          s0, a4, 215
                  divuw        ra, ra, a0
                  slliw        a3, a5, 16
                  sltu         s5, s5, t6
                  or           s7, s2, t3
                  c.addw       s0, s1
                  subw         tp, s10, a0
                  srli         s10, t3, 59
                  c.srai       s1, 2
                  sltu         s8, s2, s9
                  srl          t2, t0, t4
                  remuw        a6, a0, t4
                  c.and        a3, a0
                  sltiu        s2, s8, 1812
                  and          a0, ra, gp
                  remw         a5, a4, s5
                  remu         s4, s9, t0
                  or           a2, gp, t6
                  or           t4, ra, t5
                  c.srli       a5, 7
                  srli         t4, s11, 47
                  c.andi       s1, 9
                  srai         t0, t3, 43
                  c.and        a0, a4
                  mulhu        s4, t2, t2
                  sraw         s1, s1, a6
                  srlw         t1, s1, s1
                  or           s10, ra, tp
                  c.slli       s0, 14
                  mulhsu       t2, s11, a4
                  c.or         a5, a4
                  c.xor        a0, a0
                  remu         a1, sp, s4
                  sltiu        s1, t2, -1751
                  addi         a3, t1, -1474
                  divw         s2, a5, zero
                  srai         a1, gp, 35
                  c.or         a4, a3
                  c.andi       s0, 24
                  sltiu        s5, zero, -335
                  sraw         s1, a4, tp
                  add          a3, s9, s1
                  addiw        a6, s11, -727
                  c.srai       a2, 25
                  lui          s11, 910941
                  andi         a7, s5, 1752
                  c.addi4spn   a5, sp, 1008
                  divw         ra, s1, s9
                  remuw        ra, a3, s7
                  c.srai       a5, 29
                  c.li         t0, -1
                  c.addi16sp   sp, 288
                  c.srai       a3, 31
                  ori          s4, s5, -1483
                  srlw         t1, s8, t4
                  rem          t2, t6, sp
                  c.mv         s8, s7
                  rem          a6, a3, a3
                  c.nop
                  remu         s8, s6, s7
                  andi         a7, a0, 1664
                  remuw        zero, a3, a5
                  c.addiw      a0, -1
                  div          a2, a7, t5
                  srlw         a4, a6, gp
                  addiw        a3, t5, -681
                  slliw        s4, t2, 20
                  c.sub        a4, a5
                  ori          s4, s1, -1253
                  srli         t1, zero, 41
                  srai         t6, ra, 63
                  c.slli       s11, 20
                  c.slli       s2, 29
                  divw         s1, zero, tp
                  and          a4, s1, tp
                  addiw        t5, s2, -1328
                  nop
                  add          s1, tp, t4
                  and          a6, t6, tp
                  addw         a4, s5, tp
                  mulw         a1, ra, a1
                  div          t1, s7, s4
                  mulh         s11, sp, t0
                  sllw         zero, t1, s6
                  c.add        s10, t3
                  slli         sp, s5, 33
                  auipc        a0, 419395
                  addw         sp, t6, tp
                  srl          s8, a6, t6
                  c.mv         s5, a4
                  xor          t1, t6, a4
                  srl          a5, s11, t6
                  xor          s9, gp, t3
                  slt          a6, a6, gp
                  ori          a6, s3, 753
                  c.or         a5, s0
                  c.addiw      t4, -1
                  remuw        a4, t0, t1
                  c.or         s1, s0
                  c.addi16sp   sp, 368
                  srl          sp, s3, s0
                  mulhu        a3, s5, s0
                  slt          s1, zero, s10
                  mulhu        a1, t1, a7
                  c.nop
                  addi         a0, s5, 759
                  sraiw        s0, s1, 21
                  sub          gp, s9, gp
                  subw         s1, t3, t6
                  c.sub        s1, a2
                  slli         a0, a3, 23
                  c.add        a7, s11
                  rem          a7, zero, s10
                  subw         a7, t3, a2
                  c.mv         a5, a2
                  c.slli       s5, 26
                  addiw        s1, s11, -904
                  addi         s9, gp, -346
                  srl          t5, t6, ra
                  c.sub        a4, a0
                  c.mv         s7, a0
                  c.li         s10, -1
                  sll          s5, s5, s10
                  remuw        s8, a2, s2
                  c.or         a0, a2
                  srl          t4, t6, zero
                  srlw         gp, s5, s0
                  mulw         a4, zero, a2
                  add          a4, a2, s2
                  addi         s2, s1, -816
                  c.andi       a4, 16
                  addw         t6, sp, tp
                  add          t5, a3, s6
                  subw         gp, s0, t5
                  lui          gp, 518852
                  srl          a4, a7, t1
                  c.mv         s5, t3
                  mulhu        ra, a6, t1
                  c.sub        a2, a0
                  subw         a4, s6, t6
                  divuw        s7, s4, s0
                  mulhsu       s2, a7, a1
                  c.li         s11, 1
                  srliw        a6, s5, 19
                  mul          s11, t0, gp
                  c.addiw      t0, 16
                  sllw         a6, s2, s0
                  c.srai       a1, 12
                  c.li         s1, 16
                  c.li         a7, 29
                  c.andi       a5, 16
                  mulw         t5, s6, a2
                  c.mv         t1, s9
                  and          gp, a7, tp
                  c.li         t6, -1
                  c.lui        t4, 30
                  divuw        zero, s2, s5
                  or           s7, s2, a5
                  lui          a5, 784880
                  c.andi       s0, -1
                  slliw        zero, a2, 28
                  slliw        s5, t1, 16
                  c.or         a3, s0
                  mulhsu       ra, a6, s3
                  c.addiw      ra, -1
                  c.li         s4, 27
                  sllw         a4, zero, a3
                  sltiu        s4, a2, -1815
                  sub          s10, t2, s3
                  remuw        gp, a4, t1
                  subw         a3, a0, s3
                  c.nop
                  remw         a3, t4, t1
                  c.subw       s1, s0
                  addw         s0, gp, s11
                  c.srli       a1, 7
                  divu         t1, sp, s10
                  c.sub        a4, a1
                  addi         a7, a5, -520
                  remu         a2, s8, s3
                  c.srli       s0, 23
                  divw         s2, t0, s3
                  sltiu        s11, a2, -1487
                  c.add        a6, s5
                  srli         s10, t2, 9
                  or           a0, tp, s0
                  c.srai       a0, 18
                  c.subw       a1, a5
                  remu         t5, s11, t3
                  rem          s8, ra, t3
                  sraiw        s0, a6, 13
                  remw         s1, s5, s3
                  remuw        s7, s1, t2
                  srliw        t5, a7, 26
                  c.lui        s1, 12
                  lui          s9, 1046611
                  mulh         a1, a0, s7
                  divu         s9, s4, t6
                  sll          a3, a4, a3
                  slt          a1, ra, t6
                  slliw        s9, s9, 21
                  xor          a6, s9, t0
                  sraw         s9, s8, s5
                  c.srai       s1, 25
                  mul          t4, s6, s0
                  remu         s11, s10, s10
                  c.srai       a3, 24
                  c.and        s1, s0
                  divw         a0, sp, a5
                  div          s4, t0, t0
                  auipc        s9, 1044163
                  srli         s4, sp, 38
                  andi         a7, a7, -482
                  c.xor        a3, s0
                  addiw        a3, t0, 1967
                  slliw        s4, t1, 23
                  divw         tp, a5, s5
                  c.mv         a3, s7
                  xori         a7, s9, 1031
                  divuw        s11, s5, t0
                  c.add        ra, a1
                  xori         t2, s8, 1404
                  mul          t6, s3, t0
                  c.andi       s0, 31
                  c.srli       a3, 2
                  remuw        t2, t6, gp
                  mulh         t5, t4, a7
                  slli         t0, a5, 20
                  c.and        a1, s0
                  sltiu        a1, a5, -139
                  addw         s10, s11, s10
                  c.and        a2, a4
                  srliw        s10, s7, 7
                  slti         a4, s9, 943
                  addw         sp, ra, s4
                  c.lui        a5, 8
                  slt          t0, s9, s4
                  c.add        s2, t2
                  mulw         zero, t3, a2
                  c.addiw      t5, -1
                  li           s0, 0xffffffffffffffff #start riscv_int_numeric_corner_stream_14
                  li           s5, 0x0
                  li           s7, 0x0
                  li           s1, 0xffffffffffffffff
                  li           t5, 0xffffffffffffffff
                  li           a0, 0x6c7298a63a4a08be
                  li           s4, 0x8000000000000000
                  li           a3, 0x0
                  li           ra, 0x8000000000000000
                  li           s8, 0x8000000000000000
                  mulh         ra, s0, a3
                  add          a3, a3, s4
                  divw         ra, s8, s8
                  addi         ra, s1, 159
                  mulhu        s5, s7, s8
                  addw         s7, s8, ra
                  remw         s0, a3, s0
                  add          s1, a3, t5
                  divw         s1, s4, ra
                  divw         t5, t5, s1
                  addi         s8, ra, 688
                  sub          s1, s5, s7
                  remw         s1, a0, a0
                  mulw         ra, s4, ra
                  auipc        ra, 848523
                  mulhsu       s8, a0, s0
                  div          s5, a3, a3
                  remu         a3, s5, a0
                  divu         s7, a0, t5
                  remw         t5, s0, ra
                  sub          s5, s4, s4
                  divu         ra, t5, s1
                  divw         s4, s0, a0
                  add          a0, s0, s7
                  remu         s7, a3, a3
                  mulh         s8, a0, s4
                  divuw        s8, s1, s0
                  mulh         t5, s5, ra #end riscv_int_numeric_corner_stream_14
                  c.xor        a3, a5
                  sllw         sp, a5, t5
                  sltiu        a5, a0, -1435
                  c.addi4spn   a0, sp, 336
                  nop
                  c.xor        a2, a0
                  mulhu        a7, a0, s7
                  c.lui        t5, 27
                  c.addi16sp   sp, 240
                  slt          sp, s11, a7
                  nop
                  sll          tp, s0, t0
                  subw         t6, t6, zero
                  c.or         a5, a5
                  c.srli       a0, 5
                  srliw        t4, s4, 6
                  lui          a2, 1046449
                  slliw        s10, s3, 30
                  xori         a0, a0, 644
                  c.slli       a5, 24
                  c.addw       a3, a0
                  andi         s5, a2, -129
                  nop
                  slt          t5, a2, s4
                  c.lui        gp, 7
                  c.srli       s0, 16
                  mulhsu       zero, s3, a7
                  xor          s7, a4, a2
                  subw         t1, s7, a5
                  remu         gp, s7, tp
                  mulh         a7, s4, ra
                  sll          a6, t0, a0
                  lui          a6, 523524
                  mul          s5, s3, ra
                  mul          a7, t6, gp
                  srliw        t4, a2, 6
                  divu         t5, t4, a6
                  addiw        s10, gp, -1033
                  c.lui        a4, 15
                  remu         s11, s1, s0
                  slt          zero, s6, t6
                  srl          s0, t4, sp
                  slli         sp, sp, 47
                  addw         s8, a0, t0
                  sub          a7, s11, t0
                  srl          sp, s3, s7
                  and          s1, s11, s6
                  c.addiw      sp, -1
                  c.mv         s0, a0
                  c.addi16sp   sp, -16
                  c.addw       a1, a3
                  c.nop
                  mulhsu       a5, s10, s0
                  c.mv         a7, s5
                  srliw        sp, s1, 7
                  srli         s9, s7, 11
                  divuw        s7, s2, s0
                  c.subw       s1, a1
                  remu         t0, a1, s2
                  c.addi       s2, 15
                  sub          s2, a3, a7
                  div          gp, s1, a4
                  remw         t0, t4, s0
                  and          a5, t0, t4
                  c.addi4spn   a5, sp, 384
                  addw         sp, a4, a5
                  srliw        t5, t4, 10
                  sll          t0, t4, s0
                  c.lui        a4, 30
                  addw         a2, t6, s11
                  sltiu        s2, s8, -155
                  mulw         t6, s3, a6
                  mulh         t4, s7, a0
                  srli         t4, s2, 45
                  slliw        ra, a3, 10
                  remu         gp, s10, a2
                  sra          t5, s8, s2
                  c.addw       a0, a5
                  c.srai       a2, 13
                  c.and        a2, a5
                  c.addi       t2, 21
                  c.slli       s1, 26
                  and          ra, t0, a5
                  sra          s0, a2, a4
                  divu         a3, a7, a7
                  srliw        t2, t3, 3
                  sllw         s7, a2, zero
                  add          s11, s9, gp
                  rem          a1, s1, a4
                  sraiw        a6, t6, 16
                  c.addiw      a2, -1
                  lui          t4, 750181
                  subw         a4, s11, tp
                  div          s7, s1, a6
                  rem          s8, t6, a7
                  ori          s9, tp, 1648
                  c.addi16sp   sp, 464
                  auipc        a3, 522712
                  c.or         s1, s1
                  div          s0, t0, s2
                  remw         a1, a6, s11
                  c.addi16sp   sp, -16
                  slt          s4, s2, s9
                  mulhsu       s0, a4, s5
                  divu         a5, t0, s7
                  c.mv         t2, t2
                  c.li         gp, -1
                  c.srai       a1, 11
                  subw         a0, t1, s6
                  auipc        a7, 1046285
                  nop
                  srai         zero, t4, 22
                  ori          t0, s1, 1020
                  addw         t5, a3, s8
                  sraw         t6, t4, a5
                  ori          sp, s7, -1208
                  divu         a6, a0, s11
                  sraiw        t2, s11, 5
                  sub          gp, a0, tp
                  andi         a2, a3, 1551
                  rem          a6, a0, t3
                  c.mv         a2, s9
                  auipc        s4, 1044920
                  xor          ra, zero, t5
                  sllw         t2, a1, s7
                  remuw        t4, a1, a4
                  remu         s9, s8, zero
                  c.nop
                  slti         a4, ra, -1292
                  nop
                  andi         tp, s9, 1205
                  remuw        a2, a7, tp
                  c.nop
                  mulhsu       s11, s9, s10
                  addiw        s9, a0, 1462
                  div          s11, s9, sp
                  addiw        s0, s7, -351
                  c.addiw      a2, 1
                  sltu         a7, s1, s5
                  slliw        t0, s6, 7
                  addw         sp, s0, s0
                  c.addiw      s10, -1
                  divuw        a3, tp, s1
                  lui          s5, 489025
                  nop
                  addiw        a3, s2, 1578
                  mulh         t2, a4, t5
                  c.addi16sp   sp, -16
                  sllw         s9, s1, s4
                  slliw        s5, a7, 29
                  c.or         s0, a3
                  c.lui        a0, 1
                  add          sp, a5, t3
                  c.srai       s0, 20
                  srliw        t6, t4, 28
                  c.or         s1, a0
                  srai         tp, t1, 57
                  srl          s9, sp, t5
                  srlw         s10, gp, ra
                  srl          t4, sp, s0
                  mulh         t4, a0, s6
                  remuw        t0, t1, a4
                  sub          a0, t3, t2
                  xor          s10, a0, a6
                  div          a4, zero, t0
                  mulw         s9, t4, sp
                  remuw        t0, a3, s8
                  sll          a4, t5, s7
                  slliw        tp, s0, 19
                  c.nop
                  c.mv         a5, a0
                  srli         s7, t5, 3
                  sra          a1, a1, a3
                  sltu         s7, t1, a6
                  mul          t6, a5, gp
                  c.addi       s0, -1
                  mulh         a6, s0, t2
                  c.srai       s1, 30
                  srli         t2, t5, 1
                  and          t5, t5, s2
                  sll          t5, a6, s1
                  divw         a0, s5, tp
                  sll          a7, a4, a5
                  addi         t2, s9, -904
                  sltu         t4, sp, t6
                  addi         s1, a7, 347
                  lui          t6, 889598
                  sllw         ra, t0, t2
                  c.slli       gp, 9
                  sraiw        s5, a2, 2
                  and          tp, a3, a7
                  srai         t4, a4, 23
                  divu         t6, tp, a0
                  divu         a0, s6, s7
                  sll          a1, t5, zero
                  c.and        s0, a0
                  subw         s9, t5, a7
                  c.srai       a3, 24
                  sraw         a5, t6, sp
                  slt          s10, t4, t5
                  mulhu        ra, t0, a5
                  c.xor        a0, a1
                  add          sp, a3, s4
                  c.addi16sp   sp, -16
                  c.addi       s2, -1
                  slt          s2, a6, t1
                  sll          a7, s2, a3
                  remw         s0, zero, tp
                  mulw         gp, s1, a1
                  divw         a2, tp, a0
                  srai         a3, a3, 20
                  sltu         s7, s4, s1
                  sra          zero, a4, s1
                  c.li         gp, 10
                  lui          tp, 194457
                  xori         a2, s0, 176
                  srlw         t5, s4, s0
                  srai         s8, s1, 31
                  auipc        ra, 507772
                  sltiu        s0, t5, -1519
                  xor          a7, ra, s3
                  divu         a5, t4, a2
                  subw         s9, t4, s10
                  divu         t0, tp, s11
                  remuw        a1, zero, sp
                  c.mv         s2, a4
                  remw         s4, t0, s8
                  mulhsu       s5, a7, gp
                  c.nop
                  c.add        t1, a0
                  addw         a3, a2, s2
                  xor          ra, s7, t6
                  c.addi4spn   a2, sp, 224
                  remuw        a3, s4, t4
                  ori          s5, a1, 128
                  c.xor        a3, s1
                  c.lui        s2, 8
                  srl          a2, s1, s4
                  sub          s8, t4, t1
                  srliw        s2, tp, 5
                  slt          s8, s4, t2
                  mulw         t6, a2, s0
                  remw         a1, a6, a1
                  c.addi16sp   sp, 144
                  sltiu        t0, s2, -383
                  sllw         a7, a6, s5
                  mulh         zero, s6, s3
                  sltu         a4, s7, t3
                  c.or         a5, a3
                  c.addiw      tp, 1
                  mulh         s0, sp, s1
                  remuw        s4, a6, s5
                  xori         sp, s0, -625
                  ori          s7, t3, 742
                  subw         t2, t2, s1
                  remuw        s2, s5, s3
                  mulw         t1, s8, s0
                  sltiu        a2, s8, -1292
                  sra          s10, gp, t3
                  ori          t4, a5, 607
                  or           t4, s9, t0
                  divw         t2, a6, tp
                  addw         s7, t4, a1
                  div          a6, a7, s2
                  sraiw        a3, s7, 20
                  srai         gp, s3, 34
                  mulhu        zero, t0, s4
                  or           s0, s8, t1
                  rem          s7, s4, s1
                  c.slli       s5, 19
                  slti         t0, s0, -1944
                  subw         gp, s0, t4
                  mulhsu       s0, a6, t4
                  sltiu        s5, a4, -742
                  remu         a5, sp, t3
                  c.mv         s7, s4
                  sltiu        tp, s3, 413
                  mulw         t4, t6, gp
                  c.and        a2, a5
                  c.subw       a3, a0
                  mulh         s10, a5, s4
                  slliw        a5, s6, 0
                  slti         s4, s6, -330
                  remw         s8, s8, s7
                  slti         a7, s9, 1646
                  slt          a6, s6, s2
                  sltiu        s2, t0, 19
                  rem          t1, t6, a4
                  c.srli       s0, 22
                  xori         t5, s8, 14
                  srai         a4, s10, 37
                  c.nop
                  c.andi       a1, -1
                  c.srli       s1, 28
                  subw         a3, t2, sp
                  sub          s8, sp, a3
                  c.lui        tp, 18
                  and          ra, s1, zero
                  c.srli       a2, 15
                  c.addi       t2, 3
                  srli         s2, a6, 9
                  remuw        s9, t0, t2
                  c.xor        a4, a2
                  remw         t6, t0, ra
                  auipc        sp, 1004337
                  c.addi       s1, 8
                  c.slli       s4, 6
                  divuw        a7, s5, t2
                  srli         a0, a1, 7
                  sub          a0, t6, s11
                  li           t1, 0xffffffffffffffff #start riscv_int_numeric_corner_stream_8
                  li           a1, 0x0
                  li           a0, 0xffffffffffffffff
                  li           t6, 0x8000000000000000
                  li           a3, 0x2785b10c52c29f0a
                  li           ra, 0x8000000000000000
                  li           s7, 0xffffffffffffffff
                  li           a7, 0x8000000000000000
                  li           t0, 0xaed5d39ba17e4902
                  li           s9, 0xffffffffffffffff
                  mulh         t1, a0, a3
                  remu         a0, t0, t6
                  auipc        a7, 984212
                  lui          a0, 752251
                  auipc        s7, 1038814
                  mulhu        ra, a3, t6
                  add          s7, s7, t0
                  addiw        a7, a7, 1575
                  rem          a0, t6, s9
                  mulh         t6, a0, a7
                  mul          t0, t1, s9
                  rem          t6, a1, ra
                  lui          s9, 987768
                  sub          a0, s7, t0
                  divu         t1, a7, s7
                  divw         t6, t1, t6
                  mulhu        a0, s9, t6
                  mulhu        a7, t6, a7
                  addi         a3, a1, 375
                  remu         a0, t0, t6
                  divu         s7, t6, a3
                  mulw         s9, a0, ra
                  mulw         t1, a7, a3
                  addw         a7, ra, t0
                  nop
                  div          s7, ra, a0
                  lui          t6, 1037767
                  mulw         ra, t1, t1
                  subw         t0, a1, s7
                  rem          ra, a3, a7 #end riscv_int_numeric_corner_stream_8
                  divu         s0, s7, a4
                  srai         s1, a4, 31
                  rem          s10, s3, t0
                  c.lui        s5, 14
                  c.andi       a2, -1
                  c.add        a4, s9
                  c.mv         a7, t4
                  slliw        ra, t5, 26
                  c.li         a4, 7
                  slti         a6, s0, -755
                  c.addw       s1, a2
                  c.mv         a3, s4
                  srlw         zero, t2, t3
                  c.xor        a0, a3
                  c.xor        a3, s0
                  c.slli       gp, 16
                  c.addi16sp   sp, 432
                  nop
                  rem          a7, s1, s11
                  c.subw       s1, a5
                  c.addiw      t2, 20
                  sltu         a4, a6, s9
                  sraw         a4, zero, s4
                  c.or         s1, a5
                  sraiw        a7, s10, 31
                  c.or         a4, a4
                  c.andi       a2, 1
                  c.addi4spn   a1, sp, 400
                  c.addw       a4, s0
                  mul          t1, sp, a5
                  c.xor        s0, a1
                  c.andi       a0, -1
                  sra          s9, a4, gp
                  sraiw        a1, t5, 26
                  slliw        a4, s6, 5
                  c.xor        a3, s1
                  sll          a3, a0, s2
                  sll          s7, t6, sp
                  sraiw        s11, a7, 23
                  ori          a5, ra, -1995
                  c.addw       s1, s0
                  srai         ra, zero, 32
                  addw         a7, s4, s1
                  lui          s9, 775715
                  c.add        a5, t2
                  srai         t1, s2, 23
                  c.add        s1, a2
                  c.srli       s1, 5
                  remw         s7, s8, a0
                  c.li         t6, -1
                  c.or         s1, a5
                  addi         s11, a0, -1895
                  auipc        a3, 907600
                  mulw         a3, t5, gp
                  or           t0, t3, s1
                  srai         tp, t3, 62
                  remw         a1, s11, s10
                  c.andi       s0, 10
                  slliw        a5, tp, 0
                  divw         s2, a3, t2
                  c.and        a4, s0
                  srai         s4, s11, 53
                  sra          a5, a5, zero
                  sltu         s0, s5, s10
                  nop
                  divu         t6, s3, a2
                  slli         s11, s0, 57
                  c.addi       t0, 29
                  sra          s5, t5, a7
                  xori         s11, s6, -1409
                  c.addi4spn   s1, sp, 608
                  nop
                  srliw        tp, zero, 15
                  andi         tp, s0, -1336
                  c.andi       a2, 9
                  xor          s2, sp, s8
                  mulhu        s10, a4, t6
                  c.addiw      s1, -1
                  divuw        s5, t5, t0
                  remu         t1, s8, ra
                  remuw        t5, s8, zero
                  srli         zero, s10, 35
                  mulw         s8, t1, a0
                  divu         zero, a0, a3
                  sub          a6, s3, zero
                  xori         gp, s0, -1170
                  divuw        s2, t4, t5
                  srl          a1, a1, t3
                  subw         t0, s1, sp
                  srli         s9, a4, 1
                  c.addi16sp   sp, 96
                  c.add        a6, a2
                  c.subw       s1, a2
                  and          a4, a5, a1
                  divu         tp, t3, a5
                  sraiw        t5, a2, 31
                  sltu         t6, s4, t5
                  addiw        a0, gp, -1443
                  divuw        s2, s8, s8
                  c.srai       a1, 18
                  divuw        s2, t6, s2
                  c.or         a4, a0
                  sraw         ra, s3, a7
                  c.addi4spn   a0, sp, 896
                  c.srai       s1, 7
                  c.nop
                  sraiw        a5, s5, 4
                  c.and        a2, a5
                  c.addi16sp   sp, -16
                  addiw        s10, t3, -601
                  addi         sp, t5, -133
                  sltu         s8, a7, gp
                  c.srli       a5, 28
                  c.nop
                  slti         t5, gp, 642
                  sub          a2, t0, s10
                  sraw         s1, a5, a7
                  c.li         s9, 10
                  lui          tp, 939237
                  divw         a7, a1, s9
                  c.addi       s10, 4
                  mulhsu       s10, s2, a0
                  c.or         a5, a1
                  mul          a6, t0, t0
                  remu         a0, zero, a7
                  lui          t5, 654425
                  sraw         t4, s4, a3
                  c.addi4spn   s1, sp, 16
                  mulh         s7, s2, s8
                  addiw        s0, gp, -669
                  remu         zero, s8, t2
                  sraiw        a0, s6, 18
                  c.add        a7, s3
                  c.addi       s4, -1
                  or           t5, s11, s7
                  andi         s8, s2, -1295
                  c.addw       s0, a2
                  c.addiw      tp, 2
                  slt          s11, t2, a4
                  slli         s4, s8, 36
                  slliw        s5, a1, 12
                  srliw        zero, s6, 20
                  c.nop
                  c.addi4spn   s0, sp, 624
                  srlw         t4, s11, s11
                  subw         t6, tp, t3
                  or           s8, a3, s5
                  c.sub        s0, a5
                  addiw        sp, sp, -1332
                  c.xor        a4, a0
                  remuw        t0, s8, a7
                  ori          s4, t5, 675
                  addiw        tp, s4, 246
                  c.addi       a7, -1
                  mul          s8, s1, s8
                  srl          s1, a1, a6
                  srl          a0, s11, a6
                  c.sub        a0, a4
                  sllw         a7, s4, a2
                  c.sub        a5, a3
                  add          s10, s8, s1
                  slli         t6, a4, 49
                  c.li         sp, -1
                  addiw        s1, t6, -1970
                  mulh         s10, ra, s6
                  nop
                  sll          a0, s7, a1
                  divw         ra, zero, t0
                  slli         s4, a5, 22
                  sraw         a1, a1, s4
                  sltu         s8, a7, sp
                  c.sub        a5, a1
                  addw         gp, t6, a0
                  c.add        a5, ra
                  c.addi4spn   a1, sp, 112
                  sraiw        a3, a7, 16
                  auipc        s7, 1036567
                  srli         a7, a1, 63
                  sltiu        t0, t4, -1496
                  c.and        s1, s1
                  c.lui        a4, 30
                  divw         s10, s4, tp
                  sltu         t6, a5, t1
                  sraw         a5, a0, s4
                  c.addw       a5, a3
                  slli         a5, a6, 30
                  and          a7, a2, a2
                  sltu         a3, s10, a1
                  div          a3, s9, a5
                  c.addi       a3, 26
                  divu         s1, s9, s1
                  slli         a1, t6, 27
                  divu         a4, s3, s7
                  sltiu        s1, a5, -1654
                  c.addi16sp   sp, 80
                  c.subw       s1, a2
                  c.or         s0, s1
                  divuw        a0, t6, a1
                  c.addi16sp   sp, -16
                  sllw         s7, s4, a1
                  srliw        a7, gp, 3
                  c.li         a7, 28
                  srli         a7, t0, 24
                  c.nop
                  and          s2, a5, t4
                  c.andi       s1, 30
                  c.sub        a1, a4
                  addi         s4, s6, -1935
                  remuw        a3, t1, s10
                  mulw         s11, tp, s7
                  divuw        t2, zero, s3
                  divw         s7, s11, a1
                  sra          s2, s3, gp
                  c.mv         a2, a0
                  slli         t2, s4, 44
                  sra          a7, s9, s0
                  slliw        a4, s5, 10
                  div          ra, t4, a0
                  slti         a1, t2, 1248
                  subw         a2, s7, s1
                  c.addi       s4, -1
                  rem          a0, t2, a1
                  srl          s8, t0, tp
                  subw         s1, s9, s10
                  xori         sp, a1, -69
                  slli         s10, s3, 32
                  slli         gp, s0, 58
                  addiw        t4, a0, -663
                  and          a3, a5, s9
                  c.addi16sp   sp, -16
                  c.and        a5, a5
                  remw         s11, a1, a1
                  add          t5, a2, s4
                  c.lui        a6, 6
                  srliw        s10, a0, 15
                  sra          ra, s2, s5
                  slti         s2, a1, 856
                  and          s1, s2, t5
                  c.subw       s1, a5
                  slti         gp, s11, -1969
                  c.andi       s0, -1
                  addiw        a2, a1, 1775
                  c.xor        a1, a4
                  xor          t4, t6, a4
                  divuw        ra, s10, a0
                  subw         a4, a2, sp
                  subw         tp, s11, a0
                  srliw        t6, s8, 24
                  mulhsu       tp, t1, s5
                  sra          a2, a1, a5
                  c.addi16sp   sp, 256
                  sllw         a3, s1, t5
                  c.addi4spn   a3, sp, 752
                  c.li         a3, -1
                  div          ra, a5, a3
                  c.nop
                  c.addiw      t5, 19
                  c.srai       a2, 23
                  c.nop
                  c.srli       a5, 9
                  xor          a4, t0, t6
                  mulhu        a0, a3, s0
                  remuw        t0, s1, s3
                  rem          zero, a7, s9
                  and          a6, s8, a0
                  xori         s1, tp, -506
                  c.addi4spn   a4, sp, 448
                  div          t4, s4, a4
                  rem          t6, s9, t0
                  slti         a1, a6, -249
                  divw         t5, sp, ra
                  slti         sp, a1, 544
                  slt          s8, s1, s1
                  c.lui        t2, 7
                  srli         tp, s11, 51
                  c.and        a5, s1
                  sraiw        ra, ra, 21
                  sll          a0, a5, s7
                  andi         s7, ra, 498
                  c.andi       a0, 6
                  mulhu        t4, s3, t6
                  nop
                  and          s11, a1, a3
                  sllw         s11, tp, s0
                  or           s0, gp, a7
                  srliw        a5, a2, 18
                  addiw        s11, tp, -1643
                  and          t4, s3, s3
                  c.slli       t2, 3
                  mulh         ra, a5, t5
                  c.slli       s5, 12
                  c.lui        s2, 4
                  c.addi       a1, 2
                  c.addi       a5, 11
                  mulhsu       a1, t0, s4
                  c.and        a2, a2
                  slti         s1, s10, 1269
                  remu         a2, t5, gp
                  addiw        s8, s9, 539
                  sltu         a6, s4, s11
                  c.addi16sp   sp, -16
                  sllw         ra, a0, s1
                  sll          a1, zero, s11
                  xor          a5, s2, s2
                  remu         t5, a2, s3
                  c.slli       a1, 10
                  c.nop
                  rem          t2, s9, t0
                  slti         t1, gp, -491
                  xor          s8, a4, sp
                  divw         s11, s2, t6
                  sra          s1, s5, gp
                  add          s2, ra, a6
                  div          s11, t6, s6
                  c.and        s0, a0
                  c.li         sp, 5
                  auipc        s0, 1045515
                  sltiu        a1, t3, 703
                  mulhu        s11, t3, t3
                  and          tp, tp, a5
                  xori         t2, a0, 1039
                  mul          gp, t5, a6
                  sraiw        a4, s6, 11
                  and          s4, s4, zero
                  mulh         t1, a2, s0
                  sllw         t6, s11, s5
                  add          sp, gp, a2
                  sltu         a5, a1, t6
                  lui          t4, 512129
                  subw         t0, s5, a0
                  sraw         a1, s7, a1
                  nop
                  slti         a7, a2, -1036
                  c.nop
                  auipc        s11, 818376
                  c.slli       s4, 3
                  slli         s7, s7, 9
                  sra          s4, s7, t6
                  addiw        a6, a3, -1114
                  c.mv         a4, a0
                  divuw        sp, a2, s1
                  lui          s9, 780624
                  c.addw       s1, a4
                  c.or         a5, a4
                  divu         a6, a2, t5
                  sltu         s11, t6, ra
                  mulw         s10, t4, a2
                  c.addi       a4, -1
                  xori         s9, s8, -757
                  c.add        s0, t3
                  xor          s2, t4, t1
                  sraiw        s8, s8, 24
                  la x22, test_done
                  jalr x0, x22, 0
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
                  addi x19, x19, -4
                  sd  x28, (x19)
                  add x28, x19, zero
                  addi x28, x28, -256
                  sd  x1, 8(x28)
                  sd  x2, 16(x28)
                  sd  x3, 24(x28)
                  sd  x4, 32(x28)
                  sd  x5, 40(x28)
                  sd  x6, 48(x28)
                  sd  x7, 56(x28)
                  sd  x8, 64(x28)
                  sd  x9, 72(x28)
                  sd  x10, 80(x28)
                  sd  x11, 88(x28)
                  sd  x12, 96(x28)
                  sd  x13, 104(x28)
                  sd  x14, 112(x28)
                  sd  x15, 120(x28)
                  sd  x16, 128(x28)
                  sd  x17, 136(x28)
                  sd  x18, 144(x28)
                  sd  x19, 152(x28)
                  sd  x20, 160(x28)
                  sd  x21, 168(x28)
                  sd  x22, 176(x28)
                  sd  x23, 184(x28)
                  sd  x24, 192(x28)
                  sd  x25, 200(x28)
                  sd  x26, 208(x28)
                  sd  x27, 216(x28)
                  sd  x28, 224(x28)
                  sd  x29, 232(x28)
                  sd  x30, 240(x28)
                  sd  x31, 248(x28)
                  add x19, x28, zero
                  csrr x30, 0x342 # MCAUSE
                  srli x30, x30, 0x3f
                  beqz x30, 1f
                  j mmode_intr_handler
                  1: la x22, test_done
                  jalr x0, x22, 0

mmode_intr_vector_2:
                  addi x19, x19, -4
                  sd  x28, (x19)
                  add x28, x19, zero
                  addi x28, x28, -256
                  sd  x1, 8(x28)
                  sd  x2, 16(x28)
                  sd  x3, 24(x28)
                  sd  x4, 32(x28)
                  sd  x5, 40(x28)
                  sd  x6, 48(x28)
                  sd  x7, 56(x28)
                  sd  x8, 64(x28)
                  sd  x9, 72(x28)
                  sd  x10, 80(x28)
                  sd  x11, 88(x28)
                  sd  x12, 96(x28)
                  sd  x13, 104(x28)
                  sd  x14, 112(x28)
                  sd  x15, 120(x28)
                  sd  x16, 128(x28)
                  sd  x17, 136(x28)
                  sd  x18, 144(x28)
                  sd  x19, 152(x28)
                  sd  x20, 160(x28)
                  sd  x21, 168(x28)
                  sd  x22, 176(x28)
                  sd  x23, 184(x28)
                  sd  x24, 192(x28)
                  sd  x25, 200(x28)
                  sd  x26, 208(x28)
                  sd  x27, 216(x28)
                  sd  x28, 224(x28)
                  sd  x29, 232(x28)
                  sd  x30, 240(x28)
                  sd  x31, 248(x28)
                  add x19, x28, zero
                  csrr x30, 0x342 # MCAUSE
                  srli x30, x30, 0x3f
                  beqz x30, 1f
                  j mmode_intr_handler
                  1: la x22, test_done
                  jalr x0, x22, 0

mmode_intr_vector_3:
                  addi x19, x19, -4
                  sd  x28, (x19)
                  add x28, x19, zero
                  addi x28, x28, -256
                  sd  x1, 8(x28)
                  sd  x2, 16(x28)
                  sd  x3, 24(x28)
                  sd  x4, 32(x28)
                  sd  x5, 40(x28)
                  sd  x6, 48(x28)
                  sd  x7, 56(x28)
                  sd  x8, 64(x28)
                  sd  x9, 72(x28)
                  sd  x10, 80(x28)
                  sd  x11, 88(x28)
                  sd  x12, 96(x28)
                  sd  x13, 104(x28)
                  sd  x14, 112(x28)
                  sd  x15, 120(x28)
                  sd  x16, 128(x28)
                  sd  x17, 136(x28)
                  sd  x18, 144(x28)
                  sd  x19, 152(x28)
                  sd  x20, 160(x28)
                  sd  x21, 168(x28)
                  sd  x22, 176(x28)
                  sd  x23, 184(x28)
                  sd  x24, 192(x28)
                  sd  x25, 200(x28)
                  sd  x26, 208(x28)
                  sd  x27, 216(x28)
                  sd  x28, 224(x28)
                  sd  x29, 232(x28)
                  sd  x30, 240(x28)
                  sd  x31, 248(x28)
                  add x19, x28, zero
                  csrr x30, 0x342 # MCAUSE
                  srli x30, x30, 0x3f
                  beqz x30, 1f
                  j mmode_intr_handler
                  1: la x22, test_done
                  jalr x0, x22, 0

mmode_intr_vector_4:
                  addi x19, x19, -4
                  sd  x28, (x19)
                  add x28, x19, zero
                  addi x28, x28, -256
                  sd  x1, 8(x28)
                  sd  x2, 16(x28)
                  sd  x3, 24(x28)
                  sd  x4, 32(x28)
                  sd  x5, 40(x28)
                  sd  x6, 48(x28)
                  sd  x7, 56(x28)
                  sd  x8, 64(x28)
                  sd  x9, 72(x28)
                  sd  x10, 80(x28)
                  sd  x11, 88(x28)
                  sd  x12, 96(x28)
                  sd  x13, 104(x28)
                  sd  x14, 112(x28)
                  sd  x15, 120(x28)
                  sd  x16, 128(x28)
                  sd  x17, 136(x28)
                  sd  x18, 144(x28)
                  sd  x19, 152(x28)
                  sd  x20, 160(x28)
                  sd  x21, 168(x28)
                  sd  x22, 176(x28)
                  sd  x23, 184(x28)
                  sd  x24, 192(x28)
                  sd  x25, 200(x28)
                  sd  x26, 208(x28)
                  sd  x27, 216(x28)
                  sd  x28, 224(x28)
                  sd  x29, 232(x28)
                  sd  x30, 240(x28)
                  sd  x31, 248(x28)
                  add x19, x28, zero
                  csrr x30, 0x342 # MCAUSE
                  srli x30, x30, 0x3f
                  beqz x30, 1f
                  j mmode_intr_handler
                  1: la x22, test_done
                  jalr x0, x22, 0

mmode_intr_vector_5:
                  addi x19, x19, -4
                  sd  x28, (x19)
                  add x28, x19, zero
                  addi x28, x28, -256
                  sd  x1, 8(x28)
                  sd  x2, 16(x28)
                  sd  x3, 24(x28)
                  sd  x4, 32(x28)
                  sd  x5, 40(x28)
                  sd  x6, 48(x28)
                  sd  x7, 56(x28)
                  sd  x8, 64(x28)
                  sd  x9, 72(x28)
                  sd  x10, 80(x28)
                  sd  x11, 88(x28)
                  sd  x12, 96(x28)
                  sd  x13, 104(x28)
                  sd  x14, 112(x28)
                  sd  x15, 120(x28)
                  sd  x16, 128(x28)
                  sd  x17, 136(x28)
                  sd  x18, 144(x28)
                  sd  x19, 152(x28)
                  sd  x20, 160(x28)
                  sd  x21, 168(x28)
                  sd  x22, 176(x28)
                  sd  x23, 184(x28)
                  sd  x24, 192(x28)
                  sd  x25, 200(x28)
                  sd  x26, 208(x28)
                  sd  x27, 216(x28)
                  sd  x28, 224(x28)
                  sd  x29, 232(x28)
                  sd  x30, 240(x28)
                  sd  x31, 248(x28)
                  add x19, x28, zero
                  csrr x30, 0x342 # MCAUSE
                  srli x30, x30, 0x3f
                  beqz x30, 1f
                  j mmode_intr_handler
                  1: la x22, test_done
                  jalr x0, x22, 0

mmode_intr_vector_6:
                  addi x19, x19, -4
                  sd  x28, (x19)
                  add x28, x19, zero
                  addi x28, x28, -256
                  sd  x1, 8(x28)
                  sd  x2, 16(x28)
                  sd  x3, 24(x28)
                  sd  x4, 32(x28)
                  sd  x5, 40(x28)
                  sd  x6, 48(x28)
                  sd  x7, 56(x28)
                  sd  x8, 64(x28)
                  sd  x9, 72(x28)
                  sd  x10, 80(x28)
                  sd  x11, 88(x28)
                  sd  x12, 96(x28)
                  sd  x13, 104(x28)
                  sd  x14, 112(x28)
                  sd  x15, 120(x28)
                  sd  x16, 128(x28)
                  sd  x17, 136(x28)
                  sd  x18, 144(x28)
                  sd  x19, 152(x28)
                  sd  x20, 160(x28)
                  sd  x21, 168(x28)
                  sd  x22, 176(x28)
                  sd  x23, 184(x28)
                  sd  x24, 192(x28)
                  sd  x25, 200(x28)
                  sd  x26, 208(x28)
                  sd  x27, 216(x28)
                  sd  x28, 224(x28)
                  sd  x29, 232(x28)
                  sd  x30, 240(x28)
                  sd  x31, 248(x28)
                  add x19, x28, zero
                  csrr x30, 0x342 # MCAUSE
                  srli x30, x30, 0x3f
                  beqz x30, 1f
                  j mmode_intr_handler
                  1: la x22, test_done
                  jalr x0, x22, 0

mmode_intr_vector_7:
                  addi x19, x19, -4
                  sd  x28, (x19)
                  add x28, x19, zero
                  addi x28, x28, -256
                  sd  x1, 8(x28)
                  sd  x2, 16(x28)
                  sd  x3, 24(x28)
                  sd  x4, 32(x28)
                  sd  x5, 40(x28)
                  sd  x6, 48(x28)
                  sd  x7, 56(x28)
                  sd  x8, 64(x28)
                  sd  x9, 72(x28)
                  sd  x10, 80(x28)
                  sd  x11, 88(x28)
                  sd  x12, 96(x28)
                  sd  x13, 104(x28)
                  sd  x14, 112(x28)
                  sd  x15, 120(x28)
                  sd  x16, 128(x28)
                  sd  x17, 136(x28)
                  sd  x18, 144(x28)
                  sd  x19, 152(x28)
                  sd  x20, 160(x28)
                  sd  x21, 168(x28)
                  sd  x22, 176(x28)
                  sd  x23, 184(x28)
                  sd  x24, 192(x28)
                  sd  x25, 200(x28)
                  sd  x26, 208(x28)
                  sd  x27, 216(x28)
                  sd  x28, 224(x28)
                  sd  x29, 232(x28)
                  sd  x30, 240(x28)
                  sd  x31, 248(x28)
                  add x19, x28, zero
                  csrr x30, 0x342 # MCAUSE
                  srli x30, x30, 0x3f
                  beqz x30, 1f
                  j mmode_intr_handler
                  1: la x22, test_done
                  jalr x0, x22, 0

mmode_intr_vector_8:
                  addi x19, x19, -4
                  sd  x28, (x19)
                  add x28, x19, zero
                  addi x28, x28, -256
                  sd  x1, 8(x28)
                  sd  x2, 16(x28)
                  sd  x3, 24(x28)
                  sd  x4, 32(x28)
                  sd  x5, 40(x28)
                  sd  x6, 48(x28)
                  sd  x7, 56(x28)
                  sd  x8, 64(x28)
                  sd  x9, 72(x28)
                  sd  x10, 80(x28)
                  sd  x11, 88(x28)
                  sd  x12, 96(x28)
                  sd  x13, 104(x28)
                  sd  x14, 112(x28)
                  sd  x15, 120(x28)
                  sd  x16, 128(x28)
                  sd  x17, 136(x28)
                  sd  x18, 144(x28)
                  sd  x19, 152(x28)
                  sd  x20, 160(x28)
                  sd  x21, 168(x28)
                  sd  x22, 176(x28)
                  sd  x23, 184(x28)
                  sd  x24, 192(x28)
                  sd  x25, 200(x28)
                  sd  x26, 208(x28)
                  sd  x27, 216(x28)
                  sd  x28, 224(x28)
                  sd  x29, 232(x28)
                  sd  x30, 240(x28)
                  sd  x31, 248(x28)
                  add x19, x28, zero
                  csrr x30, 0x342 # MCAUSE
                  srli x30, x30, 0x3f
                  beqz x30, 1f
                  j mmode_intr_handler
                  1: la x22, test_done
                  jalr x0, x22, 0

mmode_intr_vector_9:
                  addi x19, x19, -4
                  sd  x28, (x19)
                  add x28, x19, zero
                  addi x28, x28, -256
                  sd  x1, 8(x28)
                  sd  x2, 16(x28)
                  sd  x3, 24(x28)
                  sd  x4, 32(x28)
                  sd  x5, 40(x28)
                  sd  x6, 48(x28)
                  sd  x7, 56(x28)
                  sd  x8, 64(x28)
                  sd  x9, 72(x28)
                  sd  x10, 80(x28)
                  sd  x11, 88(x28)
                  sd  x12, 96(x28)
                  sd  x13, 104(x28)
                  sd  x14, 112(x28)
                  sd  x15, 120(x28)
                  sd  x16, 128(x28)
                  sd  x17, 136(x28)
                  sd  x18, 144(x28)
                  sd  x19, 152(x28)
                  sd  x20, 160(x28)
                  sd  x21, 168(x28)
                  sd  x22, 176(x28)
                  sd  x23, 184(x28)
                  sd  x24, 192(x28)
                  sd  x25, 200(x28)
                  sd  x26, 208(x28)
                  sd  x27, 216(x28)
                  sd  x28, 224(x28)
                  sd  x29, 232(x28)
                  sd  x30, 240(x28)
                  sd  x31, 248(x28)
                  add x19, x28, zero
                  csrr x30, 0x342 # MCAUSE
                  srli x30, x30, 0x3f
                  beqz x30, 1f
                  j mmode_intr_handler
                  1: la x22, test_done
                  jalr x0, x22, 0

mmode_intr_vector_10:
                  addi x19, x19, -4
                  sd  x28, (x19)
                  add x28, x19, zero
                  addi x28, x28, -256
                  sd  x1, 8(x28)
                  sd  x2, 16(x28)
                  sd  x3, 24(x28)
                  sd  x4, 32(x28)
                  sd  x5, 40(x28)
                  sd  x6, 48(x28)
                  sd  x7, 56(x28)
                  sd  x8, 64(x28)
                  sd  x9, 72(x28)
                  sd  x10, 80(x28)
                  sd  x11, 88(x28)
                  sd  x12, 96(x28)
                  sd  x13, 104(x28)
                  sd  x14, 112(x28)
                  sd  x15, 120(x28)
                  sd  x16, 128(x28)
                  sd  x17, 136(x28)
                  sd  x18, 144(x28)
                  sd  x19, 152(x28)
                  sd  x20, 160(x28)
                  sd  x21, 168(x28)
                  sd  x22, 176(x28)
                  sd  x23, 184(x28)
                  sd  x24, 192(x28)
                  sd  x25, 200(x28)
                  sd  x26, 208(x28)
                  sd  x27, 216(x28)
                  sd  x28, 224(x28)
                  sd  x29, 232(x28)
                  sd  x30, 240(x28)
                  sd  x31, 248(x28)
                  add x19, x28, zero
                  csrr x30, 0x342 # MCAUSE
                  srli x30, x30, 0x3f
                  beqz x30, 1f
                  j mmode_intr_handler
                  1: la x22, test_done
                  jalr x0, x22, 0

mmode_intr_vector_11:
                  addi x19, x19, -4
                  sd  x28, (x19)
                  add x28, x19, zero
                  addi x28, x28, -256
                  sd  x1, 8(x28)
                  sd  x2, 16(x28)
                  sd  x3, 24(x28)
                  sd  x4, 32(x28)
                  sd  x5, 40(x28)
                  sd  x6, 48(x28)
                  sd  x7, 56(x28)
                  sd  x8, 64(x28)
                  sd  x9, 72(x28)
                  sd  x10, 80(x28)
                  sd  x11, 88(x28)
                  sd  x12, 96(x28)
                  sd  x13, 104(x28)
                  sd  x14, 112(x28)
                  sd  x15, 120(x28)
                  sd  x16, 128(x28)
                  sd  x17, 136(x28)
                  sd  x18, 144(x28)
                  sd  x19, 152(x28)
                  sd  x20, 160(x28)
                  sd  x21, 168(x28)
                  sd  x22, 176(x28)
                  sd  x23, 184(x28)
                  sd  x24, 192(x28)
                  sd  x25, 200(x28)
                  sd  x26, 208(x28)
                  sd  x27, 216(x28)
                  sd  x28, 224(x28)
                  sd  x29, 232(x28)
                  sd  x30, 240(x28)
                  sd  x31, 248(x28)
                  add x19, x28, zero
                  csrr x30, 0x342 # MCAUSE
                  srli x30, x30, 0x3f
                  beqz x30, 1f
                  j mmode_intr_handler
                  1: la x22, test_done
                  jalr x0, x22, 0

mmode_intr_vector_12:
                  addi x19, x19, -4
                  sd  x28, (x19)
                  add x28, x19, zero
                  addi x28, x28, -256
                  sd  x1, 8(x28)
                  sd  x2, 16(x28)
                  sd  x3, 24(x28)
                  sd  x4, 32(x28)
                  sd  x5, 40(x28)
                  sd  x6, 48(x28)
                  sd  x7, 56(x28)
                  sd  x8, 64(x28)
                  sd  x9, 72(x28)
                  sd  x10, 80(x28)
                  sd  x11, 88(x28)
                  sd  x12, 96(x28)
                  sd  x13, 104(x28)
                  sd  x14, 112(x28)
                  sd  x15, 120(x28)
                  sd  x16, 128(x28)
                  sd  x17, 136(x28)
                  sd  x18, 144(x28)
                  sd  x19, 152(x28)
                  sd  x20, 160(x28)
                  sd  x21, 168(x28)
                  sd  x22, 176(x28)
                  sd  x23, 184(x28)
                  sd  x24, 192(x28)
                  sd  x25, 200(x28)
                  sd  x26, 208(x28)
                  sd  x27, 216(x28)
                  sd  x28, 224(x28)
                  sd  x29, 232(x28)
                  sd  x30, 240(x28)
                  sd  x31, 248(x28)
                  add x19, x28, zero
                  csrr x30, 0x342 # MCAUSE
                  srli x30, x30, 0x3f
                  beqz x30, 1f
                  j mmode_intr_handler
                  1: la x22, test_done
                  jalr x0, x22, 0

mmode_intr_vector_13:
                  addi x19, x19, -4
                  sd  x28, (x19)
                  add x28, x19, zero
                  addi x28, x28, -256
                  sd  x1, 8(x28)
                  sd  x2, 16(x28)
                  sd  x3, 24(x28)
                  sd  x4, 32(x28)
                  sd  x5, 40(x28)
                  sd  x6, 48(x28)
                  sd  x7, 56(x28)
                  sd  x8, 64(x28)
                  sd  x9, 72(x28)
                  sd  x10, 80(x28)
                  sd  x11, 88(x28)
                  sd  x12, 96(x28)
                  sd  x13, 104(x28)
                  sd  x14, 112(x28)
                  sd  x15, 120(x28)
                  sd  x16, 128(x28)
                  sd  x17, 136(x28)
                  sd  x18, 144(x28)
                  sd  x19, 152(x28)
                  sd  x20, 160(x28)
                  sd  x21, 168(x28)
                  sd  x22, 176(x28)
                  sd  x23, 184(x28)
                  sd  x24, 192(x28)
                  sd  x25, 200(x28)
                  sd  x26, 208(x28)
                  sd  x27, 216(x28)
                  sd  x28, 224(x28)
                  sd  x29, 232(x28)
                  sd  x30, 240(x28)
                  sd  x31, 248(x28)
                  add x19, x28, zero
                  csrr x30, 0x342 # MCAUSE
                  srli x30, x30, 0x3f
                  beqz x30, 1f
                  j mmode_intr_handler
                  1: la x22, test_done
                  jalr x0, x22, 0

mmode_intr_vector_14:
                  addi x19, x19, -4
                  sd  x28, (x19)
                  add x28, x19, zero
                  addi x28, x28, -256
                  sd  x1, 8(x28)
                  sd  x2, 16(x28)
                  sd  x3, 24(x28)
                  sd  x4, 32(x28)
                  sd  x5, 40(x28)
                  sd  x6, 48(x28)
                  sd  x7, 56(x28)
                  sd  x8, 64(x28)
                  sd  x9, 72(x28)
                  sd  x10, 80(x28)
                  sd  x11, 88(x28)
                  sd  x12, 96(x28)
                  sd  x13, 104(x28)
                  sd  x14, 112(x28)
                  sd  x15, 120(x28)
                  sd  x16, 128(x28)
                  sd  x17, 136(x28)
                  sd  x18, 144(x28)
                  sd  x19, 152(x28)
                  sd  x20, 160(x28)
                  sd  x21, 168(x28)
                  sd  x22, 176(x28)
                  sd  x23, 184(x28)
                  sd  x24, 192(x28)
                  sd  x25, 200(x28)
                  sd  x26, 208(x28)
                  sd  x27, 216(x28)
                  sd  x28, 224(x28)
                  sd  x29, 232(x28)
                  sd  x30, 240(x28)
                  sd  x31, 248(x28)
                  add x19, x28, zero
                  csrr x30, 0x342 # MCAUSE
                  srli x30, x30, 0x3f
                  beqz x30, 1f
                  j mmode_intr_handler
                  1: la x22, test_done
                  jalr x0, x22, 0

mmode_intr_vector_15:
                  addi x19, x19, -4
                  sd  x28, (x19)
                  add x28, x19, zero
                  addi x28, x28, -256
                  sd  x1, 8(x28)
                  sd  x2, 16(x28)
                  sd  x3, 24(x28)
                  sd  x4, 32(x28)
                  sd  x5, 40(x28)
                  sd  x6, 48(x28)
                  sd  x7, 56(x28)
                  sd  x8, 64(x28)
                  sd  x9, 72(x28)
                  sd  x10, 80(x28)
                  sd  x11, 88(x28)
                  sd  x12, 96(x28)
                  sd  x13, 104(x28)
                  sd  x14, 112(x28)
                  sd  x15, 120(x28)
                  sd  x16, 128(x28)
                  sd  x17, 136(x28)
                  sd  x18, 144(x28)
                  sd  x19, 152(x28)
                  sd  x20, 160(x28)
                  sd  x21, 168(x28)
                  sd  x22, 176(x28)
                  sd  x23, 184(x28)
                  sd  x24, 192(x28)
                  sd  x25, 200(x28)
                  sd  x26, 208(x28)
                  sd  x27, 216(x28)
                  sd  x28, 224(x28)
                  sd  x29, 232(x28)
                  sd  x30, 240(x28)
                  sd  x31, 248(x28)
                  add x19, x28, zero
                  csrr x30, 0x342 # MCAUSE
                  srli x30, x30, 0x3f
                  beqz x30, 1f
                  j mmode_intr_handler
                  1: la x22, test_done
                  jalr x0, x22, 0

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
                  addi x19, x19, -4
                  sd  x28, (x19)
                  add x28, x19, zero
                  addi x28, x28, -256
                  sd  x1, 8(x28)
                  sd  x2, 16(x28)
                  sd  x3, 24(x28)
                  sd  x4, 32(x28)
                  sd  x5, 40(x28)
                  sd  x6, 48(x28)
                  sd  x7, 56(x28)
                  sd  x8, 64(x28)
                  sd  x9, 72(x28)
                  sd  x10, 80(x28)
                  sd  x11, 88(x28)
                  sd  x12, 96(x28)
                  sd  x13, 104(x28)
                  sd  x14, 112(x28)
                  sd  x15, 120(x28)
                  sd  x16, 128(x28)
                  sd  x17, 136(x28)
                  sd  x18, 144(x28)
                  sd  x19, 152(x28)
                  sd  x20, 160(x28)
                  sd  x21, 168(x28)
                  sd  x22, 176(x28)
                  sd  x23, 184(x28)
                  sd  x24, 192(x28)
                  sd  x25, 200(x28)
                  sd  x26, 208(x28)
                  sd  x27, 216(x28)
                  sd  x28, 224(x28)
                  sd  x29, 232(x28)
                  sd  x30, 240(x28)
                  sd  x31, 248(x28)
                  add x19, x28, zero
                  csrr x30, 0x341 # MEPC
                  csrr x30, 0x342 # MCAUSE
                  li x17, 0x3 # BREAKPOINT
                  beq x30, x17, ebreak_handler
                  li x17, 0x8 # ECALL_UMODE
                  beq x30, x17, ecall_handler
                  li x17, 0x9 # ECALL_SMODE
                  beq x30, x17, ecall_handler
                  li x17, 0xb # ECALL_MMODE
                  beq x30, x17, ecall_handler
                  li x17, 0x1
                  beq x30, x17, instr_fault_handler
                  li x17, 0x5
                  beq x30, x17, load_fault_handler
                  li x17, 0x7
                  beq x30, x17, store_fault_handler
                  li x17, 0xc
                  beq x30, x17, pt_fault_handler
                  li x17, 0xd
                  beq x30, x17, pt_fault_handler
                  li x17, 0xf
                  beq x30, x17, pt_fault_handler
                  li x17, 0x2 # ILLEGAL_INSTRUCTION
                  beq x30, x17, illegal_instr_handler
                  csrr x17, 0x343 # MTVAL
                  1: la x22, test_done
                  jalr x1, x22, 0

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
                  la x22, write_tohost
                  jalr x0, x22, 0

instr_fault_handler:
                  add x28, x19, zero
                  ld  x1, 8(x28)
                  ld  x2, 16(x28)
                  ld  x3, 24(x28)
                  ld  x4, 32(x28)
                  ld  x5, 40(x28)
                  ld  x6, 48(x28)
                  ld  x7, 56(x28)
                  ld  x8, 64(x28)
                  ld  x9, 72(x28)
                  ld  x10, 80(x28)
                  ld  x11, 88(x28)
                  ld  x12, 96(x28)
                  ld  x13, 104(x28)
                  ld  x14, 112(x28)
                  ld  x15, 120(x28)
                  ld  x16, 128(x28)
                  ld  x17, 136(x28)
                  ld  x18, 144(x28)
                  ld  x19, 152(x28)
                  ld  x20, 160(x28)
                  ld  x21, 168(x28)
                  ld  x22, 176(x28)
                  ld  x23, 184(x28)
                  ld  x24, 192(x28)
                  ld  x25, 200(x28)
                  ld  x26, 208(x28)
                  ld  x27, 216(x28)
                  ld  x28, 224(x28)
                  ld  x29, 232(x28)
                  ld  x30, 240(x28)
                  ld  x31, 248(x28)
                  addi x28, x28, 256
                  add x19, x28, zero
                  ld  x28, (x19)
                  addi x19, x19, 4
                  mret

load_fault_handler:
                  add x28, x19, zero
                  ld  x1, 8(x28)
                  ld  x2, 16(x28)
                  ld  x3, 24(x28)
                  ld  x4, 32(x28)
                  ld  x5, 40(x28)
                  ld  x6, 48(x28)
                  ld  x7, 56(x28)
                  ld  x8, 64(x28)
                  ld  x9, 72(x28)
                  ld  x10, 80(x28)
                  ld  x11, 88(x28)
                  ld  x12, 96(x28)
                  ld  x13, 104(x28)
                  ld  x14, 112(x28)
                  ld  x15, 120(x28)
                  ld  x16, 128(x28)
                  ld  x17, 136(x28)
                  ld  x18, 144(x28)
                  ld  x19, 152(x28)
                  ld  x20, 160(x28)
                  ld  x21, 168(x28)
                  ld  x22, 176(x28)
                  ld  x23, 184(x28)
                  ld  x24, 192(x28)
                  ld  x25, 200(x28)
                  ld  x26, 208(x28)
                  ld  x27, 216(x28)
                  ld  x28, 224(x28)
                  ld  x29, 232(x28)
                  ld  x30, 240(x28)
                  ld  x31, 248(x28)
                  addi x28, x28, 256
                  add x19, x28, zero
                  ld  x28, (x19)
                  addi x19, x19, 4
                  mret

store_fault_handler:
                  add x28, x19, zero
                  ld  x1, 8(x28)
                  ld  x2, 16(x28)
                  ld  x3, 24(x28)
                  ld  x4, 32(x28)
                  ld  x5, 40(x28)
                  ld  x6, 48(x28)
                  ld  x7, 56(x28)
                  ld  x8, 64(x28)
                  ld  x9, 72(x28)
                  ld  x10, 80(x28)
                  ld  x11, 88(x28)
                  ld  x12, 96(x28)
                  ld  x13, 104(x28)
                  ld  x14, 112(x28)
                  ld  x15, 120(x28)
                  ld  x16, 128(x28)
                  ld  x17, 136(x28)
                  ld  x18, 144(x28)
                  ld  x19, 152(x28)
                  ld  x20, 160(x28)
                  ld  x21, 168(x28)
                  ld  x22, 176(x28)
                  ld  x23, 184(x28)
                  ld  x24, 192(x28)
                  ld  x25, 200(x28)
                  ld  x26, 208(x28)
                  ld  x27, 216(x28)
                  ld  x28, 224(x28)
                  ld  x29, 232(x28)
                  ld  x30, 240(x28)
                  ld  x31, 248(x28)
                  addi x28, x28, 256
                  add x19, x28, zero
                  ld  x28, (x19)
                  addi x19, x19, 4
                  mret

ebreak_handler:   
                  csrr  x30, 0x341
                  addi  x30, x30, 4
                  csrw  0x341, x30
                  add x28, x19, zero
                  ld  x1, 8(x28)
                  ld  x2, 16(x28)
                  ld  x3, 24(x28)
                  ld  x4, 32(x28)
                  ld  x5, 40(x28)
                  ld  x6, 48(x28)
                  ld  x7, 56(x28)
                  ld  x8, 64(x28)
                  ld  x9, 72(x28)
                  ld  x10, 80(x28)
                  ld  x11, 88(x28)
                  ld  x12, 96(x28)
                  ld  x13, 104(x28)
                  ld  x14, 112(x28)
                  ld  x15, 120(x28)
                  ld  x16, 128(x28)
                  ld  x17, 136(x28)
                  ld  x18, 144(x28)
                  ld  x19, 152(x28)
                  ld  x20, 160(x28)
                  ld  x21, 168(x28)
                  ld  x22, 176(x28)
                  ld  x23, 184(x28)
                  ld  x24, 192(x28)
                  ld  x25, 200(x28)
                  ld  x26, 208(x28)
                  ld  x27, 216(x28)
                  ld  x28, 224(x28)
                  ld  x29, 232(x28)
                  ld  x30, 240(x28)
                  ld  x31, 248(x28)
                  addi x28, x28, 256
                  add x19, x28, zero
                  ld  x28, (x19)
                  addi x19, x19, 4
                  mret

illegal_instr_handler:
                  csrr  x30, 0x341
                  addi  x30, x30, 4
                  csrw  0x341, x30
                  add x28, x19, zero
                  ld  x1, 8(x28)
                  ld  x2, 16(x28)
                  ld  x3, 24(x28)
                  ld  x4, 32(x28)
                  ld  x5, 40(x28)
                  ld  x6, 48(x28)
                  ld  x7, 56(x28)
                  ld  x8, 64(x28)
                  ld  x9, 72(x28)
                  ld  x10, 80(x28)
                  ld  x11, 88(x28)
                  ld  x12, 96(x28)
                  ld  x13, 104(x28)
                  ld  x14, 112(x28)
                  ld  x15, 120(x28)
                  ld  x16, 128(x28)
                  ld  x17, 136(x28)
                  ld  x18, 144(x28)
                  ld  x19, 152(x28)
                  ld  x20, 160(x28)
                  ld  x21, 168(x28)
                  ld  x22, 176(x28)
                  ld  x23, 184(x28)
                  ld  x24, 192(x28)
                  ld  x25, 200(x28)
                  ld  x26, 208(x28)
                  ld  x27, 216(x28)
                  ld  x28, 224(x28)
                  ld  x29, 232(x28)
                  ld  x30, 240(x28)
                  ld  x31, 248(x28)
                  addi x28, x28, 256
                  add x19, x28, zero
                  ld  x28, (x19)
                  addi x19, x19, 4
                  mret

pt_fault_handler: 
                  nop

.align 2
mmode_intr_handler:
                  csrr  x30, 0x300 # MSTATUS;
                  csrr  x30, 0x304 # MIE;
                  csrr  x30, 0x344 # MIP;
                  csrrc x30, 0x344, x30 # MIP;
                  add x28, x19, zero
                  ld  x1, 8(x28)
                  ld  x2, 16(x28)
                  ld  x3, 24(x28)
                  ld  x4, 32(x28)
                  ld  x5, 40(x28)
                  ld  x6, 48(x28)
                  ld  x7, 56(x28)
                  ld  x8, 64(x28)
                  ld  x9, 72(x28)
                  ld  x10, 80(x28)
                  ld  x11, 88(x28)
                  ld  x12, 96(x28)
                  ld  x13, 104(x28)
                  ld  x14, 112(x28)
                  ld  x15, 120(x28)
                  ld  x16, 128(x28)
                  ld  x17, 136(x28)
                  ld  x18, 144(x28)
                  ld  x19, 152(x28)
                  ld  x20, 160(x28)
                  ld  x21, 168(x28)
                  ld  x22, 176(x28)
                  ld  x23, 184(x28)
                  ld  x24, 192(x28)
                  ld  x25, 200(x28)
                  ld  x26, 208(x28)
                  ld  x27, 216(x28)
                  ld  x28, 224(x28)
                  ld  x29, 232(x28)
                  ld  x30, 240(x28)
                  ld  x31, 248(x28)
                  addi x28, x28, 256
                  add x19, x28, zero
                  ld  x28, (x19)
                  addi x19, x19, 4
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
