# std_tail_sb — odd-length (23) string copy ending in a single sb, into a fresh
# write-MISS line, evict to DRAM, refill, capture bytes 21,22,23,24.
# Mirrors a printk record whose final byte is '\n'. A "last-2-bytes-duplicated"
# silicon bug would put byte21/byte22 into byte23/byte24 (guard 0xEE).
.section .text
.globl _start
_start:
    la t0, mtvec_handler ; csrw mtvec, t0
    li t0, 0x1800 ; csrw mstatus, t0
    la t0, main ; csrw mepc, t0
    mret
main:
    li gp, 0
    li s0, 0x80100000
    li t1, 0 ; li t2, 64
sf: bge t1, t2, sfd
    add t3, s0, t1 ; addi t4, t1, 0xC0 ; sb t4, 0(t3) ; addi t1, t1, 1 ; j sf
sfd:
    li s1, 0x80160000
    li t6, 0xEE ; li t1, 23 ; li t2, 40
g:  bge t1, t2, gd
    add t3, s1, t1 ; sb t6, 0(t3) ; addi t1, t1, 1 ; j g
gd: fence rw, rw
    li t5, 0x55
    li t3, 0x80161000 ; sb t5, 0(t3)
    li t3, 0x80162000 ; sb t5, 0(t3)
    li t3, 0x80163000 ; sb t5, 0(t3)
    fence rw, rw
    # copy 23 bytes all by sb (odd, ends with sb at offset 22) - write MISS
    li t1, 0 ; li t2, 23
cb: bge t1, t2, cbd
    add t3, s0, t1 ; add t4, s1, t1 ; lb t6, 0(t3) ; sb t6, 0(t4) ; addi t1, t1, 1 ; j cb
cbd: fence rw, rw
    li t5, 0xAA
    li t3, 0x80161000 ; sb t5, 0(t3)
    li t3, 0x80162000 ; sb t5, 0(t3)
    li t3, 0x80163000 ; sb t5, 0(t3)
    li t3, 0x80164000 ; sb t5, 0(t3)
    fence rw, rw
    li t4, 0x80160015         # s1+21
    lbu s4, 0(t4)             # byte21 expect 0xD5
    lbu s5, 1(t4)             # byte22 expect 0xD6 (last copied)
    lbu s6, 2(t4)             # byte23 expect 0xEE (guard)
    lbu s7, 3(t4)             # byte24 expect 0xEE (guard)
    # verify full region 0..22 against source
    li t1, 0
cv: li t2, 23 ; bge t1, t2, cvd
    add t3, s0, t1 ; add t4, s1, t1
    lbu t5, 0(t3) ; lbu t6, 0(t4) ; bne t5, t6, done
    addi t1, t1, 1 ; j cv
cvd:
    li t2, 0xEE
    li t4, 0x80160017 ; lbu t6, 0(t4) ; bne t2, t6, done   # byte23 guard
    li gp, 1
done: ecall
.align 2
mtvec_handler: j mtvec_handler
