# What the bench preloads at the application core's reset address for m4_secboot:
# fails at once. The secure boot must replace it before the core is released.
    .section .text.init
    .globl _start
_start:
    li   s4, 0xDEC0
    li   s5, 0xDEC0
    li   a0, 0xBAD
    ecall
1:  j    1b
