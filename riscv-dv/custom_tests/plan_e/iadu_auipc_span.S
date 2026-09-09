# STEP2 directed test for the IADU icache-index combinational loop (CVW_ICACHE).
# A 32-bit auipc placed at PC[1]=1 (prefixed by one c.nop) => WORD-SPANNING fetch,
# followed by a DEPENDENT lw a5,off(a5). If the spanning auipc is dropped/corrupted
# (the silicon fetch-loop failure), a5 keeps its sentinel (0) and the dependent lw
# reads the wrong address -> trap or wrong data.  M-mode, no paging (loop is
# paging-independent).  Pass convention (like span_sv39.S):
#   gp=1  auipc executed + dependent load correct  (fetch OK)
#   gp=5  auipc DROPPED  (a5 stale/sentinel -> load mismatch)   = RED / bug reproduced
#   gp=4  other trap (e.g. dependent lw faulted from sentinel base)
#   gp=BAD hang
.section .text
.globl _start
_start:
    la   t0, mtvec_handler
    csrw mtvec, t0
    li   t0, -1
    csrw pmpaddr0, t0
    li   t0, 0x1F
    csrw pmpcfg0, t0

    # place a known word at testdata
    li   t1, 0xdeadbeef
    la   t2, testdata
    sw   t1, 0(t2)
    fence

    li   gp, 0xBAD
    li   a5, 0                # SENTINEL: if auipc is dropped, a5 stays 0
    la   t0, span_region
    jr   t0

.org 0x800
.align 1
span_region:
    c.nop                     # 0x...800  (2 bytes, PC[1]=0)
1:  auipc a5, 0               # 0x...802  PC[1]=1 -> WORD-SPANNING 32-bit; a5 = this PC
    # testdata(.org 0x900) - auipc(0x802) = 0xFE ; DEPENDENT load off the auipc result
    lw    a5, 0xFE(a5)
    li    t3, 0xffffffffdeadbeef    # sign-extended lw of 0xdeadbeef
    bne   a5, t3, bug
    li    gp, 1               # auipc + dependent load correct
    ecall
bug:
    li    gp, 5               # auipc dropped: a5 stale -> wrong load
    ecall

.org 0x900
.align 3
testdata:                     # kept in .text, within +/-2KB of the auipc for lw imm
    .dword 0

.org 0xa00
.align 2
mtvec_handler:
    # any trap here means the dependent lw faulted from a bad base (auipc dropped)
    li    gp, 4
    ecall
