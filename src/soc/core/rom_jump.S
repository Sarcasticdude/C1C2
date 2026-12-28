# Application core boot ROM of the C1C2 secure boot (C1C2_JUMP_ROM).
#
# The secure core loads OpenSBI, the kernel and the device tree into DDR from the
# SD card and checks them against a signed manifest while this core is in reset
# (sw/secure/boot/c2boot.c). When it is released there is nothing left to load:
# enter OpenSBI as stage 1 does, a0 = hart id, a1 = device tree.
# The two addresses are C2_ENTRY and C2_DTB_ADDR of sw/secure/boot/c2boot.h; the
# secure core refuses a manifest made for other ones.
    .section .text
    .globl _start
_start:
    li   a0, 0
    li   a1, 0x87F00000
    li   t0, 0x80000000
    jr   t0
1:  j    1b
