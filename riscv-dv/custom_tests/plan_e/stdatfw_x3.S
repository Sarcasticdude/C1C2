# X3 directed repro for the EXE->MEM store-data forwarding drop of a *w
# sign-extended high word on a BACK-TO-BACK store.
#
# Expected (correct) value of the addiw producer:
#   t0 = 0x...82853af7 sign-extended to 0xffffffff82853af7
#
# Three cases, all storing to DRAM (0x80001000) then loading back:
#   CASE A (control): full 64-bit value via `li` (no *w producer) -> sd -> ld
#   CASE B (control): addiw producer with a 4-nop GAP before the sd  -> ld
#   CASE C (the bug): addiw producer BACK-TO-BACK with the sd        -> ld
#
# gp result:
#   gp=1  : all three loaded 0xffffffff82853af7  (PASS, no RTL hole)
#   gp=0xA: CASE A wrong
#   gp=0xB: CASE B wrong
#   gp=0xC: CASE C wrong (the silicon-pinned failing case -> RTL hole if seen here)
.section .text
.globl _start
_start:
    la   t0, mtvec_handler
    csrw mtvec, t0

    # Golden expected value 0xffffffff82853af7 in s11 for comparison
    li   s11, 0xffffffff82853af7

    # DRAM scratch pointer
    li   t3, 0x80001000

    # ---- CASE A: full li (no *w producer), sd back-to-back, ld ----
    li   t0, 0xffffffff82853af7
    sd   t0, 0(t3)
    ld   t4, 0(t3)
    bne  t4, s11, fail_A

    # ---- CASE B: addiw producer with a GAP before sd ----
    # Build a value whose addiw result is 0xffffffff82853af7.
    # 0x82853af7 = 0x82853000 + 0xaf7 ; choose base = 0x82854000 and imm=-1289 (0xAF7-0x1000)
    # Simpler: base in t0 = 0x82854000, addiw t0,t0,-1289 -> 0x82853af7 sign-extended.
    li   t0, 0x82854000
    addiw t0, t0, -1289
    nop
    nop
    nop
    nop
    sd   t0, 8(t3)
    ld   t4, 8(t3)
    bne  t4, s11, fail_B

    # ---- CASE C: addiw producer BACK-TO-BACK with sd (the pinned bug) ----
    li   t0, 0x82854000
    addiw t0, t0, -1289
    sd   t0, 16(t3)
    ld   t4, 16(t3)
    bne  t4, s11, fail_C

    li   gp, 1
    j    done
fail_A:
    li   gp, 0xA
    j    done
fail_B:
    li   gp, 0xB
    j    done
fail_C:
    li   gp, 0xC
    j    done
done:
    ecall
    j    done
.align 2
mtvec_handler:
    # Only an UNEXPECTED trap (not the test-end ecall) should mark failure.
    # The test-end ecall is detected by the TB (ecall_mem) before this runs,
    # but guard anyway: an mcause==11 (ecall) leaves gp as set by the test.
    csrr t5, mcause
    li   t6, 11
    beq  t5, t6, hang
    li   gp, 0xDEAD
hang:
    j    hang
