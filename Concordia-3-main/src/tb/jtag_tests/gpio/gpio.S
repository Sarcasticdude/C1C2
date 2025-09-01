#define GPIO_BASE_ADDR 0x20000100

start:


li a0, 0
li a1, 0x7FFFFFFF 
again:
    addi a0, a0, 1
    call delay 
    blt a0, a1 ,again 

stop:
    j stop

delay:
    li t0, 0
    li t1, 1000000
wait:
    addi t0, t0, 1
    blt t0, t1, wait
    ret    









