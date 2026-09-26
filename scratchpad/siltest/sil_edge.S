# sil_edge.S — SILICON directed test for the remaining instruction access fault.
#
# HYPOTHESIS UNDER TEST (axi_intercon.sv:278/689): DRAM is decoded only over
# 0x80000000-0x87FFFFFF, and every address outside it is routed to the IO/wishbone
# default port -- for the ifu master too -- and answered with an error. So a
# SPECULATIVE run-ahead instruction fetch that crosses the top of DRAM returns
# rresp!=0, and data_path.sv:1451 ORs that into af_if1_raw with NO compare against
# the PC the fault gets attached to => a spurious cause=1 on valid code.
#
# METHOD: put a short code block at the very TOP of DRAM ending in an unconditional
# jump at 0x87FFFFFC. The pipeline fetches past that jump before resolving it, so the
# next sequential fetch is 0x88000000 -- out of map. If the bug is live, a spurious
# instruction access fault is delivered on code that is perfectly valid.
#
# CONTROL (non-vacuity): the identical block runs mid-DRAM first, where no boundary is
# crossed. Control must report 0 faults, or the test proves nothing.
#
# Reports over UART: control fault count, edge fault count, mcause/mepc/mtval of the
# first fault, and witness CSRs 0xFC0/0xFC1/0xFC2 (in-band legal reads).
        .option norvc
        .section .text
        .globl _start

        .equ UART,      0x20000000      # regs are word-spaced: base + n*4
        .equ TOP_BLK,   0x87FFFFE0      # last 32 bytes of DRAM (one 32B line)
        .equ MID_BLK,   0x84000000      # control site, mid-DRAM
        .equ FC0, 0xFC0
        .equ FC1, 0xFC1
        .equ FC2, 0xFC2
        .equ FC3, 0xFC3
        .equ FC4, 0xFC4

_start:
        la      sp, _stack_top
        la      t0, m_handler
        csrw    mtvec, t0
        li      s11, 0                  # fault counter
        li      s10, 0                  # first mcause
        li      s9,  0                  # first mepc
        li      s8,  0                  # first mtval

        jal     uart_init
        la      a0, msg_banner
        jal     puts

        # ---------------- CONTROL: same block, mid-DRAM ----------------
        li      a0, MID_BLK
        jal     copy_block
        li      s11, 0
        li      a0, MID_BLK
        la      ra, ctl_back
        jr      a0
ctl_back:
        la      a0, msg_ctl
        jal     puts
        mv      a0, s11
        jal     puthex
        jal     newline

        # ---------------- POSITIVE CONTROL A: direct LOAD out of map ----------------
        # Proves the fabric errors on an out-of-map DATA access at all. Expect cause=5.
        li      s11, 0
        li      s10, 0
        li      s9,  0
        li      s8,  0
        li      t0, 0x88000000
        la      ra, pcA_back
        ld      t1, 0(t0)
pcA_back:
        la      a0, msg_pca
        jal     puts
        mv      a0, s11
        jal     puthex
        la      a0, msg_cause
        jal     puts
        mv      a0, s10
        jal     puthex
        jal     newline

        # ---------------- POSITIVE CONTROL B: direct JUMP out of map ----------------
        # A NON-speculative fetch at 0x88000000. Expect cause=1 (instruction access fault).
        # If this is 0, out-of-map FETCHES do not fault in this environment and the EDGE
        # probe below cannot discriminate anything -- the test would be vacuous.
        li      s11, 0
        li      s10, 0
        li      s9,  0
        li      s8,  0
        li      t0, 0x88000000
        la      ra, pcB_back
        jr      t0
pcB_back:
        la      a0, msg_pcb
        jal     puts
        mv      a0, s11
        jal     puthex
        la      a0, msg_cause
        jal     puts
        mv      a0, s10
        jal     puthex
        la      a0, msg_epc
        jal     puts
        mv      a0, s9
        jal     puthex
        jal     newline

        # ---------------- EDGE: block at the top of DRAM ----------------
        li      a0, TOP_BLK
        jal     copy_block
        li      s11, 0
        li      s10, 0
        li      s9,  0
        li      s8,  0
        li      a0, TOP_BLK
        la      ra, edge_back
        jr      a0
edge_back:
        la      a0, msg_edge
        jal     puts
        mv      a0, s11
        jal     puthex
        jal     newline

        la      a0, msg_cause
        jal     puts
        mv      a0, s10
        jal     puthex
        la      a0, msg_epc
        jal     puts
        mv      a0, s9
        jal     puthex
        la      a0, msg_tval
        jal     puts
        mv      a0, s8
        jal     puthex
        jal     newline

        # ---------------- witness CSRs ----------------
        la      a0, msg_fc0
        jal     puts
        csrr    a0, FC0
        jal     puthex
        jal     newline
#ifdef HAVE_WITNESS
        la      a0, msg_fc1
        jal     puts
        csrr    a0, FC1
        jal     puthex
        jal     newline
        la      a0, msg_fc2
        jal     puts
        csrr    a0, FC2
        jal     puthex
        jal     newline
        la      a0, msg_fc3
        jal     puts
        csrr    a0, FC3
        jal     puthex
        jal     newline
        la      a0, msg_fc4
        jal     puts
        csrr    a0, FC4
        jal     puthex
        jal     newline
#endif

        la      a0, msg_done
        jal     puts
hang:   j       hang

# copy the 32-byte probe block to a0
copy_block:
        mv      t3, a0
        la      t4, blk_start
        li      t5, 8                   # 8 words = 32 bytes
cb_l:   lw      t6, 0(t4)
        sw      t6, 0(t3)
        addi    t4, t4, 4
        addi    t3, t3, 4
        addi    t5, t5, -1
        bnez    t5, cb_l
        fence.i
        ret

# The probe block: 7 nops then an unconditional jump back through ra.
# Placed so the jump sits in the LAST 4 bytes of DRAM at the edge site, making the
# next sequential (speculative) fetch land at 0x88000000.
        .align 2
blk_start:
        nop
        nop
        nop
        nop
        nop
        nop
        nop
        jr      ra
blk_end:

m_handler:
        addi    s11, s11, 1
        bnez    s10, mh_skip
        csrr    s10, mcause
        csrr    s9,  mepc
        csrr    s8,  mtval
mh_skip:
        # resume at ra (the caller's return point) so a fault cannot run away
        csrw    mepc, ra
        mret

# ---------------- UART ----------------
uart_init:
        li      t0, UART
        sb      zero, 4(t0)             # IER = 0
        li      t1, 0x80
        sb      t1, 12(t0)              # LCR = baud latch
        li      t1, 0x0B
        sb      t1, 0(t0)               # divisor LSB = 11  (10,156,250 / (16*11) = 57,706)
        sb      zero, 4(t0)             # divisor MSB = 0
        li      t1, 0x03
        sb      t1, 12(t0)              # LCR = 8N1
        li      t1, 0x07
        sb      t1, 8(t0)               # FCR = enable+clear FIFOs
        ret

putc:                                   # a0 = char
        li      t0, UART
pc_w:   lbu     t1, 20(t0)              # LSR
        andi    t1, t1, 0x20            # THRE (bit 5) — MUST poll on silicon
        beqz    t1, pc_w
        sb      a0, 0(t0)
        ret

puts:                                    # a0 = asciz
        mv      t2, a0
ps_l:   lbu     a0, 0(t2)
        beqz    a0, ps_d
        addi    sp, sp, -16
        sd      t2, 0(sp)
        sd      ra, 8(sp)
        jal     putc
        ld      t2, 0(sp)
        ld      ra, 8(sp)
        addi    sp, sp, 16
        addi    t2, t2, 1
        j       ps_l
ps_d:   ret

puthex:                                  # a0 = value, prints 16 hex digits
        addi    sp, sp, -32
        sd      ra, 0(sp)
        sd      s0, 8(sp)
        sd      s1, 16(sp)
        mv      s0, a0
        li      s1, 60
ph_l:   srl     a0, s0, s1
        andi    a0, a0, 0xF
        li      t3, 10
        blt     a0, t3, ph_d
        addi    a0, a0, 'a' - 10
        j       ph_p
ph_d:   addi    a0, a0, '0'
ph_p:   jal     putc
        addi    s1, s1, -4
        bgez    s1, ph_l
        ld      ra, 0(sp)
        ld      s0, 8(sp)
        ld      s1, 16(sp)
        addi    sp, sp, 32
        ret

newline:
        addi    sp, sp, -16
        sd      ra, 0(sp)
        li      a0, '\r'
        jal     putc
        li      a0, '\n'
        jal     putc
        ld      ra, 0(sp)
        addi    sp, sp, 16
        ret

        .section .data
        .align 3
msg_banner: .asciz "\r\n[SILEDGE] DRAM-top speculative-fetch probe\r\n"
msg_ctl:    .asciz "CONTROL(mid-DRAM) faults="
msg_pca:    .asciz "POSCTL-A(load 0x88000000) faults="
msg_pcb:    .asciz "POSCTL-B(jump 0x88000000) faults="
msg_edge:   .asciz "EDGE(top-of-DRAM) faults="
msg_cause:  .asciz "  mcause="
msg_epc:    .asciz " mepc="
msg_tval:   .asciz " mtval="
msg_fc0:    .asciz "FC0(giveup)="
msg_fc1:    .asciz "FC1{pc,errline}="
msg_fc2:    .asciz "FC2{blocked,deliv}="
msg_fc3:    .asciz "FC3{low,dram}="
msg_fc4:    .asciz "FC4{terms}="
msg_done:   .asciz "[SILEDGE] DONE\r\n"
        .section .bss
        .align 4
        .space 4096
_stack_top:
