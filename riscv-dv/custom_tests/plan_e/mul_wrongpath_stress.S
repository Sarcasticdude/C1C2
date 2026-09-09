# mul/div wrong-path stale-completion RED gate (M-mode). mul_unit.sv has NO flush port
# and flush_div_ omits branch redirect, so a wrong-path (mispredicted-branch) multiply/
# divide runs to completion and writes rob_entries[stale_rob_id].rd_data with NO dist/
# valid guard. If that slot was recycled to a live instruction, its result is clobbered
# with the stale arithmetic value -> the retiring register gets the wrong value.
#   gp=1 : victim regs always correct (no stale clobber reproduced)
#   gp=5 : a victim reg was clobbered by a stale wrong-path mul/div result (BUG reproduced)
#   gp=4 : a trap fired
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
    li   s2, 0x11117777      # mul operands (distinct product)
    li   s3, 0x33335555
    li   s10, 8000           # iterations
loop:
    li   t1, 1
    bnez t1, tgt             # ALWAYS taken -> mispredicts (predict not-taken) -> the
                             # fall-through mul/div start on the WRONG path and are flushed
    # ---- wrong path (flushed; these mul/div must NEVER architecturally write) ----
    mul  s5, s2, s3
    mul  s6, s2, s3
    div  s7, s2, s3
    mul  s8, s2, s3
    nop
    nop
tgt:
    # ---- correct path: recycle the just-flushed ROB slots with known li values ----
    li   s5, 0x1111
    li   s6, 0x2222
    li   s7, 0x3333
    li   s8, 0x4444
    # verify none were clobbered by a stale wrong-path completion
    li   t2, 0x1111
    bne  s5, t2, mism
    li   t2, 0x2222
    bne  s6, t2, mism
    li   t2, 0x3333
    bne  s7, t2, mism
    li   t2, 0x4444
    bne  s8, t2, mism
    addi s10, s10, -1
    bnez s10, loop
    li   gp, 1
    ecall
mism:
    mv   a3, s5              # capture for diagnosis
    li   gp, 5
    ecall
    .align 2
mtvec_handler:
    li   gp, 4
    ecall
