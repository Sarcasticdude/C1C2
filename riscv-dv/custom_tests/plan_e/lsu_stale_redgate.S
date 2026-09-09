# LSU stale-completion RED gate driver.
# Mechanism: an OLDER load to an unmapped address takes a LATE access-fault (SLVERR returns
# after the memory access), while a YOUNGER load to a slow DRAM line is dispatched out-of-order
# and stays in-flight. The older fault flushes the younger in-flight load (orphaned). Its late
# ack then fires lsu_complete into a rob_id the trap handler has recycled -> clobbers a sentinel.
# Looped many times to hit the timing window.
#
# Witnesses (in RTL, +define+LSU_STALE_ASSERT): [LSU_OVERLAP] must fire (precondition met);
# [LSU_STALE_ASSERT] fires on a guard-catchable stale completion. Architectural check: sentinels.
# gp=1 PASS (no sentinel clobber). gp=2 FAIL (a sentinel register was clobbered = RED).
.section .text
.globl _start
.equ UNMAPPED, 0x90000000      # above DRAM top (0x88000000) -> late access fault / SLVERR
.equ DRAMBUF,  0x80200000      # valid DRAM, strided to force cold misses (slow via SLOWDDR)
_start:
    la   t0, mtvec_handler
    csrw mtvec, t0
    li   t0, -1
    csrw pmpaddr0, t0
    li   t0, 0x1F
    csrw pmpcfg0, t0
    li   gp, 0xBAD
    li   s2, 2000                # iterations
    li   s3, UNMAPPED
    li   s4, DRAMBUF
    li   s11, 0                  # clobber-detected flag
main_loop:
    li   s5, 0x5A5A5A5A          # sentinels (must survive)
    li   s6, 0x6B6B6B6B
    li   s7, 0x7C7C7C7C
    li   s8, 0x8D8D8D8D
    # OLDER faulting load (late access fault) + YOUNGER slow load dispatched OOO
    ld   a2, 0(s3)               # [A] older: unmapped -> LATE access fault (flush source)
    ld   a5, 0(s4)               # [L] younger: slow DRAM line -> in-flight past A's fault
    ld   a6, 64(s4)              # another younger slow load (widen window)
    ld   a7, 128(s4)
    nop
    nop
recover:
    # verify sentinels were not clobbered by an orphaned load completion
    li   t2, 0x5A5A5A5A
    bne  s5, t2, clobber
    li   t2, 0x6B6B6B6B
    bne  s6, t2, clobber
    li   t2, 0x7C7C7C7C
    bne  s7, t2, clobber
    li   t2, 0x8D8D8D8D
    bne  s8, t2, clobber
    addi s4, s4, 256             # stride to force cold misses next iter
    li   t3, 0x80280000
    blt  s4, t3, skip_wrap
    li   s4, DRAMBUF
skip_wrap:
    addi s2, s2, -1
    bnez s2, main_loop
    # done: PASS unless a clobber was seen
    beqz s11, pass
    li   gp, 2
    j    done
pass:
    li   gp, 1
    j    done
clobber:
    li   s11, 1                  # record clobber, capture victim in a3
    mv   a3, s5
    j    recover_after_clobber
recover_after_clobber:
    # reload sentinels and continue (keep looping to gather more)
    addi s2, s2, -1
    bnez s2, main_loop
    li   gp, 2
    j    done
done:
    ecall
    .align 2
mtvec_handler:
    # handler: reallocate the just-flushed ROB slots with instructions that write registers,
    # so an orphaned load completion lands on a live slot. Advance mepc past the faulting load.
    li   t4, 0x11111111          # slot-recyclers (reg writers)
    li   t5, 0x22222222
    li   t6, 0x33333333
    li   s9, 0x44444444
    li   s10, 0x55555555
    csrr t1, mepc
    addi t1, t1, 4               # skip the 4-byte faulting ld
    csrw mepc, t1
    mret
