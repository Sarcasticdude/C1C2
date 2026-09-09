# dram_amo — exercise RV64 A-extension (.w ops + LR/SC) on a DDR doubleword.
# PASS (gp=1) iff every AMO/LR/SC return value and every memory readback matches.
# Test region: 0x80100000 (above .text@0x80000000 and .data@0x80020000).

.section .text
.globl _start
_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    mret

main:
    li      s2, 0x80100000          # test address (DDR)

    # ---- init mem to 0x100 via sw ----
    li      t0, 0x100
    sw      t0, 0(s2)
    lw      t1, 0(s2)               # readback
    li      t2, 0x100
    bne     t2, t1, done            # init failed -> FAIL

    # ---- amoadd.w: add 0x10 ; old = 0x100 ; mem -> 0x110 ----
    li      a0, 0x10
    amoadd.w a1, a0, (s2)           # a1 = old value
    li      t2, 0x100
    bne     t2, a1, done            # amoadd return mismatch
    lw      t1, 0(s2)
    li      t2, 0x110
    bne     t2, t1, done            # mem after amoadd mismatch

    # ---- amoswap.w: swap 0xABCD ; old = 0x110 ; mem -> 0xABCD ----
    li      a0, 0xABCD
    amoswap.w a1, a0, (s2)
    li      t2, 0x110
    bne     t2, a1, done            # amoswap return mismatch
    lw      t1, 0(s2)
    li      t2, 0xABCD
    bne     t2, t1, done            # mem after amoswap mismatch

    # ---- amoor.w: or 0x0F00 ; old = 0xABCD ; mem -> 0xABCD | 0x0F00 = 0xAFCD ----
    li      a0, 0x0F00
    amoor.w a1, a0, (s2)
    li      t2, 0xABCD
    bne     t2, a1, done            # amoor return mismatch
    lw      t1, 0(s2)
    li      t2, 0xAFCD
    bne     t2, t1, done            # mem after amoor mismatch

    # ---- amoand.w: and 0x00FF ; old = 0xAFCD ; mem -> 0xAFCD & 0x00FF = 0x00CD ----
    li      a0, 0x00FF
    amoand.w a1, a0, (s2)
    li      t2, 0xAFCD
    bne     t2, a1, done            # amoand return mismatch
    lw      t1, 0(s2)
    li      t2, 0x00CD
    bne     t2, t1, done            # mem after amoand mismatch

    # ---- amoxor.w: xor 0x00FF ; old = 0x00CD ; mem -> 0x00CD ^ 0x00FF = 0x0032 ----
    li      a0, 0x00FF
    amoxor.w a1, a0, (s2)
    li      t2, 0x00CD
    bne     t2, a1, done            # amoxor return mismatch
    lw      t1, 0(s2)
    li      t2, 0x0032
    bne     t2, t1, done            # mem after amoxor mismatch

    # ---- lr.w / sc.w: load reserved, store-conditional a new value ----
    lr.w    a2, (s2)                # a2 = current value (0x0032)
    li      t2, 0x0032
    bne     t2, a2, done            # lr.w returned wrong value
    li      a3, 0x55AA              # value to store
    sc.w    a4, a3, (s2)            # a4 = 0 on success
    bnez    a4, done                # sc.w failed -> FAIL
    lw      t1, 0(s2)
    li      t2, 0x55AA
    bne     t2, t1, done            # mem after sc.w mismatch

    li      gp, 1                   # all checks passed -> PASS
    j       done

done:
    ecall

.align 2
mtvec_handler:
    j       mtvec_handler
