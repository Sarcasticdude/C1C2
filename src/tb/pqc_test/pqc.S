li x1 0x12340000
li x2 0x56780000
fqmul_k     x3 x1 x2
barret_red  x3 x1 x2
butterfly_k x3 x1 x2
fqmul_upper         x3 x1 x3
li x1 0x12340000
barret_red_k_upper  x3 x1 x3
li x1 0x12340000
butterfly_k_upper   x3 x1 x3
li x1 0x65745757
li x2 0xab734cff
fqmul_k     x3 x1 x2
barret_red  x3 x1 x2
butterfly_k x3 x1 x2
fqmul_upper         x3 x1 x3
barret_red_k_upper  x3 x1 x3
butterfly_k_upper   x3 x1 x3