# Plan E: `time` CSR (0xC01) / rdtime in S-mode — zicntr time counter.
#
# Linux udelay() spins on `csrrs a5, time, zero` (rdtime) from S-mode. Before
# the fix, csr_file.sv did NOT decode 0xC01 → `non_existent` → the read raised
# illegal-instruction, trapping to M-mode (OpenSBI emulation, which hangs on
# this SoC). After the fix, 0xC01 returns the live 64-bit CLINT mtime and the
# read is legal in S-mode (no trap).
#
# This test:
#   _start (M-mode): set mtvec, MPP=S, mepc=main, mret → enter S-mode.
#   main   (S-mode): read time once (t1), spin some cycles, read time again
#                    (t2). PASS requires:
#                      - no illegal-instruction trap fired (handler sets gp=4)
#                      - t2 > t1  (mtime advanced — proves it's the live CLINT
#                        counter, not a constant)
#
# Result in gp (x3): gp=1 PASS.
#   gp=4 : rdtime trapped (illegal-instruction) — the BEFORE-fix behavior.
#   gp=2 : time did not advance (t2 <= t1).

.section .text
.globl _start
_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    # PMP entry 0: allow S-mode full access to all memory. Without this,
    # the S-mode instruction fetch right after mret faults with cause=1
    # (instruction access fault) — M-mode has implicit access but S/U do not.
    li      t0, -1
    csrw    pmpaddr0, t0
    li      t0, 0x1F                # NAPOT, RWX
    csrw    pmpcfg0, t0
    # MPP = S (0b01 << 11 = 0x800); MPIE not needed (no IRQs).
    li      t0, 0x800
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    # Sentinel: if anything traps as illegal-instruction, gp ends at 4.
    li      gp, 4
    mret

main:
    # --- first rdtime in S-mode (uses the time pseudo-op = csrrs rd,0xC01,x0) ---
    rdtime  t1                    # t1 = time[63:0]

    # burn a few hundred cycles so mtime ticks at least once
    li      t2, 400
1:  addi    t2, t2, -1
    bnez    t2, 1b

    # --- second rdtime ---
    rdtime  t3                    # t3 = time after the delay

    # mtime must be monotonically advancing: t3 > t1
    bgeu    t1, t3, fail_noadvance # if t1 >= t3 → did not advance → fail

    # also sanity: a non-zero read (mtime should be running from reset)
    # (not strictly required, but catches a stuck-at-0 wire)
    li      gp, 1                  # PASS
    j       done

fail_noadvance:
    li      gp, 2
    j       done

done:
    ecall

.align 2
mtvec_handler:
    # Any unexpected trap (illegal-instruction on rdtime in the BEFORE-fix RTL)
    # lands here. gp is still 4 (set in _start) → test reports FAIL with the
    # distinct illegal-instruction code.
    j       done2
done2:
    ecall
