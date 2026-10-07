// int_epc_rvc.S -- is the epc of an INTERRUPT correct after a COMPRESSED instruction?
//
// Concordia defers interrupts to a commit boundary (INT_BOUNDARY_GATE), so the
// instruction at cinst_pc has already retired and epc must be its NEXT PC.
// csr_file.sv computed that as `cinst_pc + 4`, which is 2 bytes too far whenever the
// retiring instruction was COMPRESSED -- so mret/sret skipped the following
// instruction entirely.  The ROB now carries a compression-aware pc+2/pc+4 per entry
// (rob.sv seq_next_pc) and epc uses that.
//
// Detection: a straight chain of N identical `c.addi x21,1`.  Every c.addi is 2 bytes,
// so pc+4 lands on another c.addi boundary -- a wrong epc SKIPS exactly one increment
// per interrupt and is silent in every other way.  x21 != N is therefore a direct
// measurement of the defect, with no trap/PMP/privilege confound.
//
// Non-vacuity: the handler counts interrupts whose epc lies INSIDE the chain (x22).
// A run with x22 == 0 proves nothing and is reported as such.
//
// x18 stage(99=end)  x20 ERRORS  x21 increments landed (must be N)  x22 in-chain traps
// x24 first in-chain epc  x26 total traps  x27 N
        .section .text
        .globl _start
        .option norvc
_start:
        li      x18, 1
        li      x20, 0
        li      x21, 0
        li      x22, 0
        li      x24, 0
        li      x26, 0
        la      t0, m_handler
        csrw    mtvec, t0
        li      t0, -1                  // PMP: NAPOT over everything, X+W+R
        csrw    pmpaddr0, t0
        li      t0, 0x1F
        csrw    pmpcfg0, t0

        la      x28, chain_start        // chain bounds, for the in-chain epc test
        la      x29, chain_end

        // arm the machine timer to fire inside the chain
        li      x30, 0x2001BFF8         // MTIME
        li      x31, 0x20014000         // MTIMECMP
        ld      t0, 0(x30)
        addi    t0, t0, 20              // fire soon
        sd      t0, 0(x31)

        li      t0, 0x80                // mie.MTIE
        csrw    mie, t0
        li      t0, 0x8                 // mstatus.MIE
        csrs    mstatus, t0

        li      x18, 2
        li      x27, 400                // N -- must match the .rept below
        .balign 4
chain_start:
        .option rvc
        .rept   400
        c.addi  x21, 1                  // 2 bytes each; let the assembler encode it
        .endr
        .option norvc
chain_end:
        .balign 4

        li      x18, 3
        // disarm so the report is not disturbed
        li      t0, 0
        csrw    mie, t0
        li      t0, -1
        sd      t0, 0(x31)

        // x21 must equal N exactly
        beq     x21, x27, ie_ok
        addi    x20, x20, 1
ie_ok:
        li      x18, 99
        ecall

// ---------- M-mode trap handler ----------
        .balign 4
m_handler:
        addi    x26, x26, 1
        csrr    t0, mepc
        // was this interrupt taken inside the chain?
        blt     t0, x28, mh_out
        bge     t0, x29, mh_out
        addi    x22, x22, 1
        bnez    x24, mh_out
        mv      x24, t0                 // record the first in-chain epc
mh_out:
        // push mtimecmp far out so the interrupt deasserts, then re-arm for another shot
        ld      t1, 0(x30)
        addi    t1, t1, 40
        sd      t1, 0(x31)
        li      t1, 0x1800              // re-arm MPP=M
        csrs    mstatus, t1
        mret                            // epc is NOT modified -- that is the measurement
