# irq_reexec.S — 2026-08-03. RED GATE for the interrupt-EPC re-execution bug.
#
# ROOT CAUSE (proven on silicon, dump ctw_dump_cmtonly_0803_0640):
#   csr_file.sv sets sepc/mepc = cinst_pc for BOTH exceptions and interrupts. Under
#   INT_BOUNDARY_GATE an interrupt is deferred to a COMMIT boundary, so the instruction
#   at cinst_pc has ALREADY RETIRED -> epc must be cinst_pc+4. Using cinst_pc makes the
#   handler's mret/sret RE-EXECUTE a committed instruction. NON-IDEMPOTENT instructions
#   (rd is also a source) are then corrupted.
#
# THIS TEST: a tight loop of self-referencing (non-idempotent) instructions while an
# M-mode timer interrupt fires continuously. The loop's result is exact and known.
#   PASS (gp=1): no instruction re-executed.
#   FAIL (gp=checksum): re-execution corrupted a register.
# The plain soak (soak100m.S) does NOT catch this because it never enables interrupts.

.section .text
.globl _start
_start:
    la   t0, mtvec_handler
    csrw mtvec, t0
    # arm a fast, repeating M-timer interrupt via CLINT (mtimecmp @ 0x20010000+0x4000)
    # CLINT mtimecmp is TWO 32-BIT Wishbone registers (lo @0x20014000, hi @0x20014004)
    # and RESETS TO ALL-ONES. A 64-bit `sd` does not decode -> the interrupt never fires.
    # Must write BOTH halves with 32-bit `sw`.
    li   t1, 0x20014000          # mtimecmp_lo
    li   t2, 200
    sw   t2, 0(t1)               # lo = 200
    sw   zero, 4(t1)             # hi = 0   <-- clears the all-ones reset value
    li   t0, 0x80               # MIE.MTIE
    csrs mie, t0
    li   t0, 0x8                # MSTATUS.MIE
    csrs mstatus, t0

    li   s0, 40000              # iterations
    li   s1, 0                  # accumulator (non-idempotent target)
    li   s2, 0                  # iteration counter
    li   s3, 3                  # constant addend
loop:
    # every one of these has rd ALSO as a source -> re-execution changes the result
    add  s1, s1, s3
    add  s1, s1, s3
    add  s1, s1, s3
    add  s1, s1, s3
    addi s2, s2, 1
    blt  s2, s0, loop

    # exact expected value: 4 adds of 3 per iteration
    li   t0, 40000
    li   t1, 12
    mul  t2, t0, t1             # 40000*12 = 480000
    beq  s1, t2, pass
    mv   gp, s1                 # FAIL: report the corrupted accumulator
    j    done
pass:
    li   gp, 1
done:
    li   t0, 0x8
    csrc mstatus, t0
    ecall

.align 2
mtvec_handler:
    # re-arm the timer and return. Any re-execution of the interrupted instruction
    # (the bug) silently corrupts s1, which the final compare detects.
    csrr t3, mcause
    li   t4, 0x8000000000000007  # M timer
    bne  t3, t4, skip
    li   t5, 0x2001bff8          # mtime_lo (32-bit)
    lw   t6, 0(t5)
    addi t6, t6, 200
    li   t5, 0x20014000
    sw   t6, 0(t5)               # re-arm mtimecmp_lo
    sw   zero, 4(t5)             # keep mtimecmp_hi = 0
skip:
    mret
