# Spanning slliw placed at LINK TIME at offset 0xa80 (icache index 0x2a, matches silicon line 0x80bbea80).
# Bare mode (no sv39) — validates the harness + tests if the spanning fetch corrupts at this index.
#   gp=1 OK (a4=0xBABE0000) | gp=5 ILLEGAL(reproduced) | gp=2 wrongval | gp=4 other
.section .text
.globl _start
_start:
    la   t0, mtvec_handler
    csrw mtvec, t0
    li   a4, 0x0000babe
    li   gp, 0xBAD
    la   ra, report
    li   t0, 0x80000a80
    jr   t0
.org 0xa80
    c.nop                     # 0x80000a80
    slliw a4, a4, 0x10        # 0x80000a82  SPANNING 32-bit @ 2-byte-misaligned
    c.jr  ra                  # 0x80000a86
.org 0xb00
report:
    li   t3, 0xbabe0000
    bne  a4, t3, rwrong
    li   gp, 1
    j    done
rwrong:
    li   gp, 2
    j    done
.align 2
mtvec_handler:
    csrr t5, mcause
    li   t3, 2
    bne  t5, t3, mother
    li   gp, 5
    j    done
mother:
    li   gp, 4
    j    done
done:
    ecall
