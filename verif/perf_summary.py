#!/usr/bin/env python3
"""Summarise a perf_compare.sh run: cycles per region per model, speed-up against the first model,
and correctness gates (same retired-instruction count, same result lines, PMU conservation holds).

Usage: perf_summary.py <outdir> <model_ref> [<model> ...]
"""
import json
import re
import sys
from pathlib import Path

RESULT_RE = re.compile(r"crc|correct|fail|error|verif|bench-exit|checksum|result", re.I)
TIMING_RE = re.compile(r"ticks|time|iterations/sec|coremark 1\.0|must execute", re.I)


def result_lines(log):
    out = []
    for line in log.read_text(errors="replace").splitlines():
        if line.startswith("[UART]") and RESULT_RE.search(line) and not TIMING_RE.search(line):
            out.append(line.strip())
    return out


def main():
    out = Path(sys.argv[1])
    models = sys.argv[2:]
    ref = models[0]
    images = sorted(p.stem for p in (out / ref).glob("*.json"))
    hdr = f"{'image/region':34s}" + "".join(f"{m:>22s}" for m in models)
    print(hdr)
    print("-" * len(hdr))
    gates_ok = True
    totals = {m: [] for m in models}
    for img in images:
        data, res = {}, {}
        for m in models:
            j = out / m / f"{img}.json"
            if not j.exists():
                data[m] = None
                continue
            data[m] = json.loads(j.read_text())
            res[m] = result_lines(out / m / f"{img}.sim.log")
        if any(v is None for v in data.values()):
            print(f"{img:34s} MISSING in {[m for m, v in data.items() if v is None]}")
            gates_ok = False
            continue
        for region, r0 in data[ref]["regions"].items():
            if region == "null":
                continue
            row = f"{img + '/' + region:34s}"
            for m in models:
                r = data[m]["regions"].get(region)
                if r is None:
                    row += f"{'(no region)':>22s}"
                    gates_ok = False
                    continue
                sp = r0["mcycle"] / r["mcycle"] if r["mcycle"] else float("nan")
                row += f"{r['mcycle']:>12d} x{sp:7.4f} "
                if m != ref and r["minstret"] != r0["minstret"]:
                    row += "!INSTRET"
                    gates_ok = False
                totals[m].append(sp)
            print(row)
        for m in models:
            if data[m].get("conservation_fail"):
                print(f"  !! {img}: PMU conservation failed on {m}")
                gates_ok = False
            if res[m] != res[ref]:
                print(f"  !! {img}: result lines differ on {m}: {res[m]} vs {res[ref]}")
                gates_ok = False
    print()
    for m in models[1:]:
        sps = totals[m]
        if sps:
            geo = 1.0
            for s in sps:
                geo *= s
            geo **= 1.0 / len(sps)
            print(f"geomean speed-up {m} vs {ref}: x{geo:.4f} over {len(sps)} regions")
    print("GATES:", "PASS (same instret, same result lines, conservation holds)" if gates_ok else "FAIL")


if __name__ == "__main__":
    main()
