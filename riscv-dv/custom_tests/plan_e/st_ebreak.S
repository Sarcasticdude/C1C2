.section .text
.globl _start
_start:
    # Mirror silicon EXACTLY: sw 0x5a -> 0x2000001c then ebreak.
    # NO mtvec setup, NO fence, NO readback.
    li   t0, 0x20000000
    li   t1, 0x5a
    sw   t1, 0x1C(t0)
    ebreak
