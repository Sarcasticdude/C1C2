// Copies the kernel image from where the debugger left it (high in DDR, outside Linux's memory)
// to its run address, then enters OpenSBI. Used by jtag_linux.sh KEEP=1: a kernel image that has
// run once cannot be started again, and loading 28 MB over JTAG takes 15 minutes; the copy takes
// about a second. Position independent, RV64I only.
//   -DSRC= -DDST= -DLEN= (bytes) -DENTRY= -DDTB=
        .option norvc
        .globl _start
_start: lla     t0, params
        ld      t1, 0(t0)
        ld      t2, 8(t0)
        ld      t3, 16(t0)
        add     t3, t1, t3
1:      ld      t4, 0(t1)
        sd      t4, 0(t2)
        addi    t1, t1, 8
        addi    t2, t2, 8
        bltu    t1, t3, 1b
        li      a0, 0
        ld      a1, 24(t0)
        ld      t5, 32(t0)
        jr      t5
        .balign 8
params: .dword  SRC, DST, LEN, DTB, ENTRY
