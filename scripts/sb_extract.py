#!/usr/bin/env python3
"""Extract a test's scoreboard INTENT (section .sb_intent, tests/directed/perif/sb_intent.h)
from its ELF into the text file the TB scoreboard loads (+sb_intent=<file>).
docs/PERIPHERAL_VERIFICATION.md §2.1.

  sb_extract.py <test.elf> <out.sbi>        (writes nothing if the ELF has no .sb_intent)

.sbi format (one record per line, all numbers hex except where noted):
  STREAMS <n>
  S <idx> <periph> <dir> <lcr> <flags> <dl> <count>
  B <idx> <k> <byte> <inject>
"""
import os
import struct
import subprocess
import sys
import tempfile

CROSS = os.environ.get("CROSS", "/opt/riscv/bin/riscv64-unknown-linux-gnu-")


def section_bytes(elf):
    with tempfile.TemporaryDirectory() as d:
        out = os.path.join(d, "s.bin")
        r = subprocess.run([CROSS + "objcopy", "-O", "binary", "--only-section=.sb_intent", elf, out],
                           capture_output=True, text=True)
        if r.returncode != 0:
            raise SystemExit("objcopy failed: " + r.stderr)
        return open(out, "rb").read() if os.path.exists(out) else b""


def parse(raw):
    if len(raw) < 8:
        return None
    magic, n = struct.unpack_from("<II", raw, 0)
    if magic != 0x4E494253:
        raise SystemExit("bad .sb_intent magic %08x" % magic)
    streams = []
    for i in range(n):
        periph, dirn, lcr, flags, dl, count, doff, ioff = struct.unpack_from("<BBBBHHII", raw, 8 + 16 * i)
        if doff + count > len(raw) or (ioff and ioff + count > len(raw)):
            raise SystemExit("stream %d points outside the section" % i)
        data = raw[doff:doff + count]
        inj = raw[ioff:ioff + count] if ioff else bytes(count)
        streams.append(dict(periph=periph, dir=dirn, lcr=lcr, flags=flags, dl=dl, data=data, inj=inj))
    return streams


def main():
    elf, out = sys.argv[1], sys.argv[2]
    streams = parse(section_bytes(elf))
    if streams is None:
        if os.path.exists(out):
            os.remove(out)
        return
    lines = ["STREAMS %x" % len(streams)]
    for i, s in enumerate(streams):
        lines.append("S %x %x %x %x %x %x %x" % (i, s["periph"], s["dir"], s["lcr"], s["flags"],
                                                 s["dl"], len(s["data"])))
        for k, (b, j) in enumerate(zip(s["data"], s["inj"])):
            lines.append("B %x %x %x %x" % (i, k, b, j))
    open(out, "w").write("\n".join(lines) + "\n")


if __name__ == "__main__":
    main()
