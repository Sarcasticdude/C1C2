# perif_ptc_timer — directed PTC (Programmable Timer/Counter) test.
#
# PTC base = 0x20000400 (32-bit regs):
#   +0x00 RPTC_CNTR  current counter value
#   +0x04 RPTC_HRC   high reference
#   +0x08 RPTC_LRC   low reference / period (counter wraps to 0 on lrc_match)
#   +0x0C RPTC_CTRL  control: [0]EN [1]ECLK [2]NEC [3]OE [4]SINGLE [5]INTE
#                             [6]INT [7]CNTRRST [8]CAPTE
#
# RTL (ptc_top.v): RPTC_CNTR increments every wb_clk when
#   !stop && rptc_ctrl[EN] && !gate. With ECLK=0,NEC=0 and the gate input
#   tied off, gate=0. restart = (EN & cntr==lrc & !SINGLE) | CNTRRST, so a
#   large LRC keeps the counter from wrapping. SINGLE=0 → continuous count.
#
# Strategy: reset counter (CNTRRST), program a large LRC, enable EN-only,
# read CNTR (first), spin a short bounded delay, read CNTR (second), and
# require second > first (counter advanced). FAIL (j done, gp stays 0) on
# any mismatch; any trap → mtvec_handler infinite loop = FAIL.

.section .text
.globl _start
_start:
    la   t0, mtvec_handler
    csrw mtvec, t0
    li   t0, 0x1800
    csrw mstatus, t0
    la   t0, main
    csrw mepc, t0
    mret

main:
    # ---- TEST BODY ----
    li   t0, 0x20000400          # PTC base
    # register offsets
    # CNTR = 0(t0), HRC = 4(t0), LRC = 8(t0), CTRL = 12(t0)

    # 1) Reset the counter via CTRL.CNTRRST (bit 7 = 0x80); also clears EN.
    li   t1, 0x80
    sw   t1, 12(t0)              # RPTC_CTRL = CNTRRST

    # 2) Program HRC=0 and a large LRC so the counter does not wrap.
    sw   x0, 4(t0)               # RPTC_HRC = 0
    li   t2, 0x7FFFFFFF
    sw   t2, 8(t0)               # RPTC_LRC = 0x7FFFFFFF

    # 3) Enable counting: EN only (ECLK=0, NEC=0, SINGLE=0, OE=0).
    li   t1, 0x1
    sw   t1, 12(t0)              # RPTC_CTRL = EN

    # Verify CTRL read-back reflects EN (9-bit register, reads back 0x1).
    lwu  t3, 12(t0)
    li   t4, 0x1
    bne  t4, t3, done            # CTRL did not take EN → FAIL

    # 4) First counter sample.
    lwu  a0, 0(t0)               # a0 = CNTR (first read)

    # 5) Bounded delay loop (independent of MMIO latency).
    li   t5, 64                  # bounded iteration count
1:
    addi t5, t5, -1
    bnez t5, 1b

    # 6) Second counter sample.
    lwu  a1, 0(t0)               # a1 = CNTR (second read)

    # 7) Require second > first (counter advanced).
    #    Counter is 32-bit; values came in via lwu so they are zero-extended.
    #    Use unsigned compare; fall through to FAIL if NOT greater.
    bgeu a0, a1, done            # if first >= second → did not advance → FAIL

    # 8) Sanity: counter must be non-zero after counting (caught most stalls
    #    above, but guard the degenerate first==0 && second==0 case too).
    beqz a1, done                # second read still 0 → FAIL

    li   gp, 1                    # PASS: counter advanced
done:
    ecall

.align 2
mtvec_handler:
    j    mtvec_handler
