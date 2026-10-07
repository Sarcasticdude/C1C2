// wbint.S - dirty-line WRITEBACK INTEGRITY sweep.
//
// Why: every earlier directed test fit inside the 16 KiB D-cache, so no line was
// ever evicted and written back to DRAM. The real failure is the opposite shape --
// the kernel writes 18 MB of initramfs (forcing every line out through L2 to DRAM),
// then userspace reads one word back COLD much later and gets a bad value.
//
// D-cache = 4 ways x 4096 B = 16 KiB, 64 B lines. A 512 KiB buffer is 32x capacity,
// so every line is guaranteed evicted and written back before it is re-read.
//
// Trick: store each address AT that address. A wrong value is then self-describing --
// it tells you which location the data actually came from.
//
// x18 stage    x19 dwords verified
// x20 addr of first mismatch   x21 value got   x22 mismatch count   x23 pass (1=ld,2=lw)
        .option norvc
        .section .text
        .globl _start
_start:
        li      x18, 0
        li      x19, 0
        li      x20, 0
        li      x21, 0
        li      x22, 0
        li      x23, 0

        li      a0, 0x81000000          // buffer base (clear of code @0x80000000)
        li      a1, 0x00080000          // 512 KiB = 32x the D-cache
        add     a2, a0, a1              // end

        // ---- fill: store each address at that address (8-byte stores, like memcpy)
        mv      t0, a0
fill:   sd      t0, 0(t0)
        addi    t0, t0, 8
        blt     t0, a2, fill
        fence
        li      x18, 1

        // ---- pass 1: verify with 8-byte loads (every line now cold in DRAM)
        li      x23, 1
        mv      t0, a0
ver1:   ld      t1, 0(t0)
        beq     t1, t0, v1ok
        addi    x22, x22, 1
        bnez    x20, v1ok
        mv      x20, t0                 // where
        mv      x21, t1                 // what we actually got
v1ok:   addi    x19, x19, 1
        addi    t0, t0, 8
        blt     t0, a2, ver1
        li      x18, 2

        // ---- pass 2: verify the LOW HALF with 4-byte loads (the ld.so access width)
        li      x23, 2
        mv      t0, a0
ver2:   lw      t1, 0(t0)               // low 32 bits of the stored address
        slli    t2, t0, 32
        srli    t2, t2, 32              // expected = addr & 0xffffffff
        slli    t1, t1, 32
        srli    t1, t1, 32              // zero-extend what we read
        beq     t1, t2, v2ok
        addi    x22, x22, 1
        bnez    x20, v2ok
        mv      x20, t0
        mv      x21, t1
v2ok:   addi    x19, x19, 1
        addi    t0, t0, 8
        blt     t0, a2, ver2

        li      x18, 7
spin:   j       spin
