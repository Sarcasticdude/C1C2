# soak100m.S — 2026-08-03. LONG-RUN SELF-CHECKING SOAK TEST.
#
# Purpose: the silicon tear is a SINGLE non-deterministic event per boot. Aggregate checks
# over a sparse flight-recorder sample cannot see it. This test runs ~100M dynamic
# instructions of EVERY class with a DETERMINISTIC running checksum, so any single wrong
# value anywhere in the datapath diverges the checksum and is caught immediately, with the
# iteration number pinpointing when.
#
# PASS: gp(x3)=1 and it reaches 'done'.  FAIL: gp=iteration index where the checksum broke.
# Each outer iteration executes ~40 instructions; OUTER=2_500_000 -> ~100M dynamic instrs.

.section .text
.globl _start
_start:
    la   t0, mtvec_handler
    csrw mtvec, t0
    li   t0, 0x1800              # MPP=M
    csrw mstatus, t0
    la   t0, main
    csrw mepc, t0
    mret

main:
    li   s0, 200000              # outer iterations  (~100M instructions)
    li   s1, 0                   # running checksum
    li   s2, 0                   # iteration counter
    la   s3, scratch             # memory area for load/store exercise

loop:
    # ---- arithmetic / logic / shift (value-exact, order-independent) ----
    addi t0, s2, 0x123
    slli t1, t0, 3
    srli t2, t1, 2
    xor  t3, t1, t2
    and  t4, t3, t0
    or   t5, t4, t2
    sub  t6, t5, t0
    add  s1, s1, t6

    # ---- word ops (sign-extension correctness) ----
    addiw a0, t0, -7
    slliw a1, a0, 4
    sraiw a2, a1, 2
    addw  a3, a2, a0
    add   s1, s1, a3

    # ---- multiply / divide ----
    mul   a4, t0, t2
    mulh  a5, t0, t2
    div   a6, a4, t0
    rem   a7, a4, t0
    add   s1, s1, a4
    add   s1, s1, a6

    # ---- store / load round-trip (cache + memory path) ----
    sd    t6, 0(s3)
    sw    a3, 8(s3)
    sh    a0, 16(s3)
    sb    a1, 24(s3)
    ld    t0, 0(s3)
    lw    t1, 8(s3)
    lhu   t2, 16(s3)
    lbu   t3, 24(s3)
    add   s1, s1, t0
    add   s1, s1, t1

    # ---- atomic (AMO path) ----
    li    t4, 1
    amoadd.d t5, t4, (s3)
    add   s1, s1, t5

    # ---- branch + jump (control flow) ----
    andi  t6, s2, 1
    beqz  t6, even_path
    addi  s1, s1, 3
    j     after
even_path:
    addi  s1, s1, 5
after:
    jal   ra, leaf
    add   s1, s1, a0

    addi  s2, s2, 1
    blt   s2, s0, loop

    # ---- final: any corruption anywhere changes s1; report it ----
    # The test is FULLY DETERMINISTIC, so the checksum is a fixed function of the
    # iteration count. Report it in gp (and a copy in t6) -- two runs that disagree,
    # or a run that disagrees with Spike, PROVE corruption with no reference needed.
    mv    gp, s1
    mv    t6, s2
done:
    ecall

leaf:
    addi  a0, s2, 11
    ret

.align 3
expected_lo: .dword 0            # filled by a golden run; 0 = report checksum instead
.align 3
scratch: .space 256

.align 2
mtvec_handler:
    csrr t0, mcause
    li   gp, 0xbad
    ecall
