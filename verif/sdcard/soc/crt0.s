# Start-up for the C tests in this folder (lower-case .s so the Makefile's *.S rule skips it).
    .section .text.init
    .globl _start
_start:
    li   sp, 0x80100000
    li   s4, 0
    call main
1:  j    1b
