# CSR read/write test: write a pattern to each of several S/M CSRs, read it back and
# compare. x8 = 0xC0DE only if every readback matched (WARL bits masked where needed).
    .section .text
    .globl _start
_start:
    li   sp, 0x86000000
    li   s0, 0xC0DE                # optimistic PASS; cleared to FAIL on any mismatch
    # --- mscratch: fully writable 64-bit ---
    li   t0, 0x0123456789ABCDEF
    csrw mscratch, t0
    csrr t1, mscratch
    bne  t0, t1, fail
    # --- mtvec: direct mode, 4-byte aligned ---
    la   t0, handler
    csrw mtvec, t0
    csrr t1, mtvec
    bne  t0, t1, fail
    # --- sscratch (S-mode CSR accessed from M) ---
    li   t0, 0x00000000DEADBEEF
    csrw sscratch, t0
    csrr t1, sscratch
    bne  t0, t1, fail
    # --- csrrs / csrrc set and clear bits in mscratch ---
    li   t0, 0
    csrw mscratch, t0
    li   t0, 0x00000000000000F0
    csrrs x0, mscratch, t0         # set bits
    csrr  t1, mscratch
    bne   t0, t1, fail
    csrrc x0, mscratch, t0         # clear them again
    csrr  t1, mscratch
    bnez  t1, fail
    # --- csrrwi immediate form ---
    csrrwi x0, mscratch, 0x1F
    csrr  t1, mscratch
    li    t0, 0x1F
    bne   t0, t1, fail
    j    done
fail:
    li   s0, 0xBAD2
done:
    ebreak
1:  j 1b
    .align 2
handler:
    mret
