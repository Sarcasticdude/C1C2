# ZICCLSM native-handling correctness (bare mode, CACHEABLE DRAM).
# Store a known 8-byte pattern, then do MISALIGNED cacheable loads (which with
# ZICCLSM=1 + cacheable => zicclsm_suppress=1 => NO trap, HW must return correct data).
# Verify each misaligned load returns the spec-correct value. gp=1 => all correct;
# gp=0x1N => subtest N returned wrong data; x28=got, x29=expected. Any TRAP => handler gp=2.
.section .text
.globl _start
_start:
    la   t0, mtvec_handler
    csrw mtvec, t0
    li   t0, -1
    csrw pmpaddr0, t0
    li   t0, 0x1F
    csrw pmpcfg0, t0
    li   gp, 0xBAD
    # base = 0x80004000 (DRAM, cacheable, well clear of code/pagetables)
    li   a0, 0x80004000
    li   t1, 0x8877665544332211
    sd   t1, 0(a0)               # mem[0x80004000] = 11 22 33 44 55 66 77 88 (LE)
    li   t1, 0xffeeddccbbaa9900
    sd   t1, 8(a0)               # mem[0x80004008] = 00 99 aa bb cc dd ee ff (LE)
    fence

    # subtest 1: LW at 0x80004001 (misaligned) => bytes[1..4] = 22 33 44 55 => 0x55443322
    li   s0, 0x11
    li   s1, 0x0000000055443322
    lw   t2, 1(a0)
    mv   x28, t2
    li   x29, 0x0000000055443322
    bne  t2, s1, bad

    # subtest 2: LD at 0x80004004 (misaligned) => bytes[4..11]=55 66 77 88 00 99 aa bb => 0xbbaa99887766554... 
    li   s0, 0x12
    li   s1, 0xbbaa998877665544
    ld   t2, 4(a0)
    mv   x28, t2
    li   x29, 0xbbaa998877665544
    bne  t2, s1, bad

    # subtest 3: LH at 0x80004003 (misaligned) => bytes[3..4]=44 55 => sign-ext 0x5544
    li   s0, 0x13
    li   s1, 0x0000000000005544
    lh   t2, 3(a0)
    mv   x28, t2
    li   x29, 0x0000000000005544
    bne  t2, s1, bad

    li   gp, 1                   # all misaligned cacheable loads returned correct data
1:  j 1b
bad:
    mv   gp, s0                  # gp = failing subtest id
2:  j 2b
.align 2
mtvec_handler:
    csrr x28, mcause
    csrr x29, mtval
    li   gp, 2                   # UNEXPECTED TRAP on a cacheable misaligned access
3:  j 3b
