

start:
#     li x1, 100
#     li x2, 200
#     li a0, 13
#     li a1, 11
#     li a2, 0 
#     li t0, 32

# mul_loop:
#     andi t1, a1, 1
#     beqz t1, skip_add
#     add a2, a2, a0 

# skip_add:
#     slli a0, a0, 1
#     srli a1, a1, 1

#     addi t0, t0, -1 
#     bnez t0, mul_loop


# li a0, 900
# li a1, 9 
# div a2, a0, a1  # a2  11
# add a2, a0, a1


li a0, 10
li a1, 9 
mul a2, a0, a1  # a2  90
add a2, a2, 10  # a2 100
 
 # store and then load from memory 
li   t0, 0x8004        # t0 = 0x0000000000008004
slli t0, t0, 16        # t0 = 0x0000000080040000

sw a2, 0(t0)
lw a3, 0(t0) # a3 = 100
nop
nop
nop
nop
nop
addi a4, a3, 10
sw a4, 4(t0) # a4 = 110
lw a5, 4(t0) # a5 = 110
lw a6, 0(t0) # a6 = 100

done:
    j done

nop
nop
nop
nop 
nop
nop
nop
nop
nop
nop
nop
nop