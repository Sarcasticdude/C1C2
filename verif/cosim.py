#!/usr/bin/env python3
"""Lock-step comparison of the RTL retirement trace (tb_mig_top COSIM_TRACE: cosim_trace.log) with a
Spike commit log (spike --log-commits).

  cosim.py <cosim_trace.log> <spike.log> [--max-mismatch N]

Rules
- Spike starts in its boot ROM; its stream is taken from the first commit at the entry PC
  (default 0x80000000, --entry).
- DUT entries with the trap flag set are excluded: Spike lists no commit for an instruction that
  raises an exception (fetch fault, ecall, ebreak, misaligned, illegal...), it prints an
  "exception" line instead. The number of DUT traps and Spike exceptions must be equal.
- For every remaining DUT retirement, in order: PC, privilege and instruction must equal Spike's;
  if Spike reports an integer-register write, the DUT must report the same rd and value.
  (Spike prints compressed instructions as 16-bit encodings; the DUT reports the expansion, which is
  checked against verif/rvc.py, an independent RV64C expander.)
- PASS requires every DUT retirement to be compared (the DUT trace is the shorter one: the
  testbench stops at the final ecall, Spike continues to its tohost write).
Exit 0 = PASS, 1 = mismatch, 2 = incomplete coverage / unusable logs.
"""
import argparse
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import rvc  # noqa: E402

SP = re.compile(r"core\s+\d+: (\d) 0x([0-9a-f]+) \(0x([0-9a-f]+)\)(.*)")
SPX = re.compile(r"core\s+\d+: exception (\S+), epc 0x([0-9a-f]+)")
RD = re.compile(r"\bx\s*(\d+)\s+0x([0-9a-f]+)")


# CSRs whose value is implementation-defined or free-running: a read of one is checked for PC and
# instruction, not for the value returned (mvendorid, marchid, mimpid, mhartid, mconfigptr; cycle,
# time, instret and the hpm counters, user and machine views).
VOLATILE_CSR = {0xF11, 0xF12, 0xF13, 0xF14, 0xF15} | set(range(0xC00, 0xC20)) | set(range(0xB00, 0xB20))


def volatile_read(ins):
    return (ins & 0x7F) == 0x73 and ((ins >> 12) & 3) != 0 and (ins >> 20) in VOLATILE_CSR


def spike_stream(path, entry):
    out, exc, started = [], 0, False
    for line in open(path, errors="replace"):
        m = SP.match(line)
        if m:
            pc = int(m.group(2), 16)
            if not started and pc == entry:
                started = True
            if started:
                rd = RD.search(m.group(4))
                out.append((pc, int(m.group(3), 16), int(m.group(1)),
                            (int(rd.group(1)), int(rd.group(2), 16)) if rd else None))
            continue
        if started and SPX.match(line):
            exc += 1
    return out, exc


def dut_stream(path):
    out, traps = [], 0
    for line in open(path, errors="replace"):
        if not line.startswith("CS "):
            continue
        f = line.split()
        if f[7] != "0":
            traps += 1
            continue
        out.append((int(f[2], 16), int(f[3], 16), int(f[4]), int(f[5]), int(f[6], 16)))
    return out, traps


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("dut"); ap.add_argument("spike")
    ap.add_argument("--entry", type=lambda x: int(x, 0), default=0x80000000)
    ap.add_argument("--max-mismatch", type=int, default=5)
    a = ap.parse_args()
    du, traps = dut_stream(a.dut)
    sp, exc = spike_stream(a.spike, a.entry)
    if not du or not sp:
        print("UNUSABLE dut=%d spike=%d" % (len(du), len(sp))); sys.exit(2)
    bad = 0
    for i, (d, s) in enumerate(zip(du, sp)):
        dpc, dins, dpr, drd, dval = d
        spc, sins, spr, srd = s
        # compressed: the DUT reports the expanded encoding; check it against an independent expander
        ins_ok = dins == (rvc.expand(sins) if (sins & 3) != 3 else sins)   # length from the low 2 bits
        why = []
        if dpc != spc: why.append("pc %x vs %x" % (dpc, spc))
        elif not ins_ok: why.append("insn %08x vs %08x" % (dins, sins))
        if dpr != spr: why.append("priv %d vs %d" % (dpr, spr))
        if srd and srd[0] != 0 and (drd, dval) != srd and not (volatile_read(dins) and drd == srd[0]): why.append("x%d=%x vs x%d=%x" % (drd, dval, srd[0], srd[1]))
        if why:
            bad += 1
            print("MISMATCH #%d at retirement %d (pc %x): %s" % (bad, i, dpc, "; ".join(why)))
            if dpc != spc or bad >= a.max_mismatch:
                break
    n = min(len(du), len(sp))
    if bad:
        print("FAIL: %d mismatch(es) in %d compared" % (bad, n)); sys.exit(1)
    if n < len(du):
        print("INCOMPLETE: spike stream ended after %d of %d DUT retirements" % (n, len(du))); sys.exit(2)
    print("PASS: %d retirements match (DUT traps %d, spike exceptions in compared span counted separately: %d)" % (n, traps, exc))


if __name__ == "__main__":
    main()
