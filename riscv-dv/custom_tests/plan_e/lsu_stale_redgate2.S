# LSU stale-completion RED gate v2 — proven timer mechanics + cold DRAM loads.
# 32-bit CLINT access (this core's mtimer is 32-bit), MTIMECMP parked/re-armed, mepc routed.
# Cold DRAM strided loads (SLOWDDR-slowed) with a repeating M-timer IRQ mid-loop.
# [LSU_OVERLAP]>0 = precondition met (flush while load in-flight). [LSU_STALE_ASSERT]>0 or a
# clobbered sentinel = RED. OVERLAP>0 but STALE=0 & sentinels clean over many IRQs => defended.
# gp=1 clean, gp=2 clobber(RED), gp=3 no IRQ, gp=4 bad cause, gp=7 MTIP stuck.
.section .text
.globl _start
.equ MTIMECMP, 0x20014000
.equ MTIME,    0x2001BFF8
.equ DELTA,    60
.equ DRAMBASE, 0x80200000
.equ DRAMTOP,  0x80700000
_start:
    la   t0, mtvec_handler
    csrw mtvec, t0
    li   t0, -1
    csrw pmpaddr0, t0
    li   t0, 0x1F
    csrw pmpcfg0, t0
    li   gp, 0xBAD
    li   s0, 0                       # IRQ count
    li   s1, 0                       # clobber flag
    li   s3, DRAMBASE
    li   s4, 2048
    # park MTIMECMP=-1, spin until MTIP clears
    li   t0, MTIMECMP
    li   t1, -1
    sw   t1, 0(t0)
    sw   t1, 4(t0)
    li   t5, 1000
clr_spin:
    addi t5, t5, -1
    beqz t5, fail_mtip
    csrr t3, mip
    andi t4, t3, (1 << 7)
    bnez t4, clr_spin
    # enable MTIE + MIE
    li   t0, (1 << 7)
    csrw mie, t0
    csrsi mstatus, 0x8
    # arm timer
    li   t0, MTIMECMP
    sw   x0, 4(t0)
    li   t2, MTIME
    lwu  t3, 0(t2)
    addi t3, t3, DELTA
    li   t0, MTIMECMP
    sw   t3, 0(t0)
    li   s2, 20000
loop:
    li   s5, 0x5A5A5A5A5A5A5A5A       # sentinels (must survive)
    li   s6, 0x6B6B6B6B6B6B6B6B
    li   s7, 0x7C7C7C7C7C7C7C7C
    li   s8, 0x8D8D8D8D8D8D8D8D
    ld   a4, 0(s3)                    # cold DRAM loads (strided, SLOWDDR-slowed)
    ld   a5, 512(s3)
    ld   a6, 1024(s3)
    ld   a7, 1536(s3)
    li   t2, 0x5A5A5A5A5A5A5A5A
    bne  s5, t2, clobber
    li   t2, 0x6B6B6B6B6B6B6B6B
    bne  s6, t2, clobber
    li   t2, 0x7C7C7C7C7C7C7C7C
    bne  s7, t2, clobber
    li   t2, 0x8D8D8D8D8D8D8D8D
    bne  s8, t2, clobber
    add  s3, s3, s4
    li   t3, DRAMTOP
    blt  s3, t3, no_wrap
    li   s3, DRAMBASE
no_wrap:
    addi s2, s2, -1
    bnez s2, loop
    beqz s0, fail_noirq
    bnez s1, fail_clob
    li   gp, 1
    ecall
clobber:
    li   s1, 1
    mv   a3, s5
fail_clob:
    li   gp, 2
    ecall
fail_noirq:
    li   gp, 3
    ecall
fail_mtip:
    li   gp, 7
    ecall
    .align 2
mtvec_handler:
    csrr t0, mcause
    li   t1, 0x8000000000000007       # M-timer interrupt
    bne  t0, t1, fail_cause
    # clear MTIP + re-arm next fire (t-regs only; preserve s-regs used by the loop)
    li   t2, MTIMECMP
    li   t3, -1
    sw   t3, 0(t2)
    sw   t3, 4(t2)
    addi s0, s0, 1
    li   t2, MTIME
    lwu  t3, 0(t2)
    addi t3, t3, DELTA
    li   t0, MTIMECMP
    sw   x0, 4(t0)
    sw   t3, 0(t0)
    # route mepc to loop top (re-entrant; sidesteps cinst_pc=0 corner)
    la   t5, loop
    csrw mepc, t5
    mret
fail_cause:
    li   gp, 4
    ecall
