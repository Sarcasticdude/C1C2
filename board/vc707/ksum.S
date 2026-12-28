// Checksum of the kernel image kept high in DDR (jtag_linux.sh KEEP=1 REUSE=1), computed by the
// core itself and left in a0 while it spins: a reprogrammed FPGA stops refreshing the DDR, so the
// kept image is only used again if this matches the file. sum = rotl1(sum + word), 64-bit words.
//   -DSRC= -DLEN= (bytes, a multiple of 8)
        .option norvc
        .globl _start
_start: lla     t0, params
        ld      t1, 0(t0)
        ld      t3, 8(t0)
        add     t3, t1, t3
        li      a0, 0
1:      ld      t4, 0(t1)
        add     a0, a0, t4
        slli    t5, a0, 1
        srli    a0, a0, 63
        or      a0, a0, t5
        addi    t1, t1, 8
        bltu    t1, t3, 1b
        li      a1, 0x600D
2:      j       2b
        .balign 8
params: .dword  SRC, LEN
