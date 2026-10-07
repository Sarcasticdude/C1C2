#!/usr/bin/env python3
"""Lock-step compare Concordia-2's per-retire trace against Spike.

DUT   (COSIM_TRACE): CS <seq> <pc> <insn> <priv> <rd> <rd_value>
Spike (-l --log-commits): core   0: <priv> 0x<pc> (0x<insn>) [x<rd> 0x<val>] [mem ...]

Spike runs its own bootrom first, so comparison starts at the first DUT PC.
Reports the FIRST divergence, which is what makes this useful: a dropped register write shows up
on the very instruction where it happens instead of thousands of instructions later.
"""
import re, sys, os

def compressed_pair(dut_insn, ref_insn):
    """Concordia's RVFI reports the DECOMPRESSED instruction; Spike reports the raw 16-bit
    halfword. Both are legitimate RVFI conventions, so a mismatch where Spike's word is
    compressed (low 2 bits != 2'b11) is a format difference, not a divergence. Measured on the
    first run: dut 0x00000013 (nop) vs spike 0x00000001 (c.nop) at the same PC."""
    return (ref_insn & 0x3) != 0x3 and ref_insn <= 0xFFFF

SPIKE = re.compile(r"^core\s+\d+:\s+(\d)\s+0x([0-9a-f]+)\s+\(0x([0-9a-f]+)\)(.*)$")
RD    = re.compile(r"\bx(\d+)\s+0x([0-9a-f]+)")

SAIL_I  = re.compile(r"^\[(\d+)\]\s+\[([MSU])\]:\s+0x([0-9A-Fa-f]+)\s+\(0x([0-9A-Fa-f]+)\)")
SAIL_RD = re.compile(r"^x(\d+)\s+<-\s+0x([0-9A-Fa-f]+)")
PRIV = {"M": 3, "S": 1, "U": 0}

def load_sail(path, start_pc):
    """Sail (--trace-instr --trace-gpr) emits, per instruction:
         [seq] [priv]: 0xPC (0xINSN) disasm   symbol+off
       optionally followed by one or more:
         xN <- 0xVALUE
       Sail is the golden model the ACT flow is already configured against (sail.json, and 263
       matching reference signatures), and unlike Spike it starts directly at the ELF entry and
       honours --inst-limit. Spike, with the same ELFs, ran ~11 instructions and fell to PC 0."""
    out = []
    for ln in open(path, errors="replace"):
        ln = ln.rstrip()
        m = SAIL_I.match(ln)
        if m:
            out.append(dict(pc=int(m.group(3), 16), insn=int(m.group(4), 16),
                            priv=PRIV[m.group(2)], rd=None, val=None))
            continue
        r = SAIL_RD.match(ln)
        if r and out:
            # first GPR write for this instruction wins (rd); later ones are CSR side effects
            if out[-1]["rd"] is None:
                out[-1]["rd"]  = int(r.group(1))
                out[-1]["val"] = int(r.group(2), 16)
    if start_pc is not None:
        for i, e in enumerate(out):
            if e["pc"] == start_pc:
                return out[i:]
        return []
    return out

def load_spike(path, start_pc):
    out, started = [], False
    for ln in open(path, errors="replace"):
        m = SPIKE.match(ln.strip())
        if not m:
            continue
        priv, pc, insn, rest = m.group(1), int(m.group(2), 16), int(m.group(3), 16), m.group(4)
        if not started:
            if pc != start_pc:
                continue
            started = True
        r = RD.search(rest)
        out.append(dict(pc=pc, insn=insn, priv=int(priv),
                        rd=int(r.group(1)) if r else None,
                        val=int(r.group(2), 16) if r else None))
    return out

def load_dut(path):
    """Load the DUT retire stream, dropping only FETCH-faulted entries.

    rvfi_valid is deliberately asserted for an excepting ROB head as well (data_path.sv
    RVFI_RETIRE_FIX), so an instruction whose register write was destroyed still shows up --
    that is what made the ROB stamp defect visible, and it is worth keeping.

    Sail is not uniform about trapped instructions, and the distinction is what matters:
      * FETCH fault (cause 0 misaligned / 1 access / 12 page): no instruction was ever
        fetched, so Sail emits NOTHING for it.  The DUT does -> drop it here.
      * EXECUTION fault (e.g. cause 6, misaligned store): the instruction was fetched and
        decoded, so Sail DOES list it.  Keep it.

    Measured on c2_rand_instr_s_0: Sail has no step for the fetch fault at 0x1ee, but it
    does list the misaligned `sd` at 0x80001002 as step [201].  Dropping both desynchronised
    the stream by one in the other direction; dropping neither desynchronised it at the
    fetch fault.

    CS field layout: CS seq pc insn priv rd rd_value [trap [cause]].  Traces written before
    the trap/cause fields existed have 6 fields and still parse -- they simply cannot filter.
    """
    FETCH_FAULT_CAUSES = {0, 1, 12}
    out, dropped = [], []
    for ln in open(path, errors="replace"):
        f = ln.split()
        if len(f) >= 7 and f[0] == "CS":
            if len(f) >= 9 and f[7] != "0" and int(f[8]) in FETCH_FAULT_CAUSES:
                dropped.append((int(f[2], 16), int(f[8])))
                continue
            out.append(dict(pc=int(f[2], 16), insn=int(f[3], 16), priv=int(f[4]),
                            rd=int(f[5]), val=int(f[6], 16)))
    if dropped:
        # stderr, not stdout: stdout line 1 is the VERDICT and callers read it with head -1.
        import sys as _s
        d = ", ".join(f"{pc:#x}(cause {c})" for pc, c in dropped[:4])
        print(f"# dropped {len(dropped)} fetch-faulted DUT entries: {d}", file=_s.stderr)
    return out

def main(dut_path, ref_path):
    dut = load_dut(dut_path)
    if not dut:
        print("FAIL: DUT trace empty"); return 2
    ref = (load_sail if ref_path.endswith(".sail") else load_spike)(ref_path, dut[0]["pc"])
    if not ref:
        print(f"FAIL: no reference records at DUT start PC {dut[0]['pc']:#x}"); return 2
    n = min(len(dut), len(ref))
    # COVERAGE GUARD (2026-09-25): without this a TRUNCATED reference reads as a pass. Measured:
    # a Spike run that fell to PC 0 after 11 instructions produced "MATCH: 11 retired instructions
    # agree (dut=53079)" for 20 ACT tests -- vacuous, and I reported it as success. Never again:
    # a comparison that covers less than COVER of the DUT's retires is TRUNCATED, not a match.
    # The DUT keeps retiring after the test ends: RVMODEL_HALT_PASS spins in
    #   self_loop_pass: j self_loop_pass
    # until the TB observes tohost, which adds ~500k identical retires. Sail exits at tohost.
    # So len(dut) >> len(ref) is EXPECTED and is not truncation. Truncation is specifically
    # "Sail was cut off by --inst-limit", which the caller passes as REF_LIMIT.
    limit = int(os.environ.get("REF_LIMIT", "0"))
    if limit and len(ref) >= limit - 2:
        # The reference being cut off only matters if it cut the comparison short of the DUT's
        # own stream. If every DUT retire was compared and agreed, there is nothing further in
        # the DUT to check and Sail simply kept spinning in the test's halt loop -- that is a
        # PASS, not a truncation. Measured on the directed suite: 62 of 70 tests landed in this
        # case (e.g. asid compared 344458 of dut=344458), and reporting them all as TRUNCATED
        # hid 7.8M successfully verified retires behind a scary word.
        if n >= len(dut):
            print(f"MATCH: all {n} DUT retires agree (reference ran on past the DUT's end, "
                  f"cut at its {limit}-instruction limit)")
            return 0
        print(f"TRUNCATED: reference hit its instruction limit ({len(ref)} >= {limit}) BEFORE "
              f"the DUT finished; compared {n} of dut={len(dut)} "
              f"({len(dut)-n} DUT retires unchecked) - NOT a pass")
        return 3
    # Trim the DUT's TERMINAL loop before judging coverage. RVMODEL_HALT_PASS ends with
    #   self_loop_pass: j self_loop_pass
    # so the DUT keeps retiring the same PC until the TB sees tohost -- measured ~500k extra
    # records on a ~5k-instruction test. Those are not work and must not count toward coverage,
    # but the REAL portion must be fully covered or the comparison is vacuous (the earlier Spike
    # run covered 11 of 53079 and read as a pass).
    real = len(dut)
    if len(dut) > 200:
        tail_pc, run = dut[-1]["pc"], 0
        for i in range(len(dut) - 1, -1, -1):
            if dut[i]["pc"] == tail_pc:
                run += 1
            else:
                break
        if run > 50:
            real = len(dut) - run + 1     # keep one instance of the halt loop
    if n < int(real * 0.95):
        print(f"TRUNCATED: compared {n} but the DUT did {real} real instructions "
              f"(dut={len(dut)} incl. halt loop, ref={len(ref)}) - NOT a pass")
        return 3
    for i in range(n):
        d, r = dut[i], ref[i]
        why = None
        if d["pc"] != r["pc"]:
            why = f"PC  dut={d['pc']:#x} spike={r['pc']:#x}"
        elif d["insn"] != r["insn"] and not compressed_pair(d["insn"], r["insn"]):
            why = f"INSN dut={d['insn']:#010x} spike={r['insn']:#010x}"
        # compare the register write only when Spike recorded one to a non-zero reg
        elif r["rd"] not in (None, 0) and d["rd"] == r["rd"] and d["val"] != r["val"]:
            why = f"x{r['rd']} dut={d['val']:#018x} spike={r['val']:#018x}"
        elif r["rd"] not in (None, 0) and d["rd"] != r["rd"]:
            why = f"RD  dut=x{d['rd']} spike=x{r['rd']}"
        if why:
            print(f"DIVERGE at retire #{i+1}: {why}")
            lo = max(0, i - 3)
            for k in range(lo, min(n, i + 2)):
                mark = ">>" if k == i else "  "
                print(f"  {mark} #{k+1} dut pc={dut[k]['pc']:#011x} insn={dut[k]['insn']:#010x} x{dut[k]['rd']}={dut[k]['val']:#018x}")
                print(f"     {' '*len(str(k+1))} ref pc={ref[k]['pc']:#011x} insn={ref[k]['insn']:#010x} "
                      + (f"x{ref[k]['rd']}={ref[k]['val']:#018x}" if ref[k]['rd'] is not None else "(no rd)"))
            return 1
    # coverage is measured against the REFERENCE (the real test length), not the DUT's
    # halt-loop-inflated count
    print(f"MATCH: {n} retired instructions agree (ref={len(ref)} dut={len(dut)}, "
          f"ref-coverage={100.0*n/len(ref):.1f}%)")
    return 0

if __name__ == "__main__":
    sys.exit(main(sys.argv[1], sys.argv[2]))
