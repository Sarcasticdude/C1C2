.section .text
.globl main
main:

    li t0, 0x80040000     # t0 = base address of memory
    li t1, 5              # t1 = value to be added atomically
    li t2, 10

    sw zero, 0(t0)        # *0x80040000 = 0
                          # memory[0x80040000] = 0

    amoadd.w t2, t1, (t0) # atomic: t2 = memory[t0]; memory[t0] += t1
                          # Expected: t2 = 0; memory[0x80040000] = 5

    li t3, 10
    amoadd.w t4, t3, (t0) # atomic: t4 = memory[t0]; memory[t0] += t3
                          # Expected: t4 = 5; memory[0x80040000] = 15
    amoadd.w t4, t3, (t0) # atomic: t4 = memory[t0]; memory[t0] += t3
                          # Expected: t4 = 15; memory[0x80040000] = 25
    amoadd.w t4, t3, (t0) # atomic: t4 = memory[t0]; memory[t0] += t3
                          # Expected: t4 = 20; memory[0x80040000] = 35
    amoadd.w t4, t3, (t0) # atomic: t4 = memory[t0]; memory[t0] += t3
                          # Expected: t4 = 35; memory[0x80040000] = 45
    amoadd.w t4, t3, (t0) # atomic: t4 = memory[t0]; memory[t0] += t3
                          # Expected: t4 = 55; memory[0x80040000] = 55


    # Halt here to examine registers/memory manually via JTAG
    ebreak
