.text
    .globl _start
_start:
    lui  x10, 0x40020
    slli x10, x10, 1
    ld   x11, 0(x10)        
    ld   x12, 40(x10)       
    add  x13, x11, x12      
    sw   x13, 48(x10)