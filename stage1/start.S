# Stage 1 entry. Reached by `jr` from rom_stage0.S with no stack and no
# guarantees about register state, so set up sp before touching C.
#
# Stack sits at 0x80180000 growing DOWN: above stage 1's own 32 KB image at
# 0x80100000, and below the kernel slot at 0x80200000, so it collides with
# neither. ~480 KB of headroom, far more than this program needs.
    .option norvc
    .section .text.init
    .globl _start
_start:
    li    sp, 0x80180000
    # .bss is not cleared: stage 1 has none that matters (the only large object
    # is `blk`, fully written before it is read). Kept explicit so nobody assumes
    # a C runtime ran.
    call  stage1_main
hang:
    wfi
    j     hang
