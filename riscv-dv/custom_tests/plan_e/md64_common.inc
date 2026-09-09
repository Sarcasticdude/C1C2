# md64_common.inc — shared macros for the 64-bit memory-datapath tear suite.
# Convention (plan_e): gp (x3) = 1 => PASS (all bytes of every checked 64-bit
# value survived). gp = 0x200 | code  => FAIL at the given subtest code, so the
# residual map can see WHICH scenario tore. Result read from reg_file[03].
#
# The suite targets the silicon torn-upper-word 64-bit load/store corruption that
# BEHAVIORAL_DDR (lossless) hides but tb/l2_cache_data_ram_silmodel_sharp.sv
# injects (+SILICON_BRAM +SIL_ADDRTRANS / +SIL_COLFORCE). Every value is FULL
# 64-bit (pointer-like / walking / per-byte-unique) and compared with a full
# 64-bit bne so ANY byte-lane tear (esp. the high word) is caught.

# ---- M-mode entry / exit skeleton ----
.macro MD64_ENTRY
.section .text
.globl _start
_start:
    la      t0, md64_mtvec
    csrw    mtvec, t0
    li      t0, 0x1800
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    mret
main:
    li      sp, 0x80090000          # valid DRAM stack (below the 0x80100000 data area)
    li      gp, 0
.endm

.macro MD64_END
    li      gp, 1
    j       md64_done
md64_done:
    ecall
.align 2
md64_mtvec:
    j       md64_mtvec
.endm

# Fail with an encoded code (0..0xff). gp = 0x200 | code.
.macro FAILC code
    li      gp, (0x200 | \code)
    j       md64_done
.endm

# Compare 64-bit value in \rv against 64-bit immediate \exp; on mismatch FAILC.
# Uses \rt as scratch.
.macro CHK rv, exp, rt, code
    li      \rt, \exp
    bne     \rv, \rt, 9f
    j       8f
9:  FAILC \code
8:
.endm
