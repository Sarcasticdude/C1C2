#!/usr/bin/env python3
"""Fetch coverage from Spike commit logs (the reference stream): what the programs actually exercised.

  fetchcov.py <spike.log>...      -> table of counts per bin (summed), and per-log RVC density

Bins: 16/32-bit retirements; 32-bit instructions starting at pc%4==2 (word straddle), at offset 30 of
a 32-byte line (line straddle), at offset 4094 of a 4 KiB page (page straddle); control transfers by
target alignment (taken: next pc != pc+len); fence.i; instructions executed at an address that held
a different encoding in the program image (self-modified code; image.bin next to the log).
Counting stops on entry to the trap handler (the mtvec value the program wrote): the final ecall,
i.e. the span the lock-step comparison covers.
"""
import os
import collections
import re
import sys

MTVEC = re.compile(r"c773_mtvec 0x([0-9a-f]+)")
SP = re.compile(r"core\s+\d+: \d 0x([0-9a-f]+) \(0x([0-9a-f]+)\)")
tot = collections.Counter()
for path in sys.argv[1:]:
    c = collections.Counter(); prev = None; tvec = None
    img_path = os.path.join(os.path.dirname(path), "image.bin")
    img = open(img_path, "rb").read() if os.path.exists(img_path) else b""
    for line in open(path, errors="replace"):
        mt = MTVEC.search(line)
        if mt:
            tvec = int(mt.group(1), 16)
        m = SP.match(line)
        if not m:
            continue
        pc, ins = int(m.group(1), 16), int(m.group(2), 16)
        if pc < 0x80000000:
            continue
        if pc == tvec:                      # entering the trap handler: the final ecall was taken
            break
        n = 2 if (ins & 3) != 3 else 4
        c["insn16" if n == 2 else "insn32"] += 1
        if n == 4:
            if pc % 4 == 2: c["32b_word_straddle"] += 1
            if pc % 32 == 30: c["32b_line_straddle"] += 1
            if pc % 4096 == 4094: c["32b_page_straddle"] += 1
        if ins == 0x0000100F: c["fence_i"] += 1
        o = pc - 0x80000000
        if img and o + n <= len(img) and int.from_bytes(img[o:o + n], "little") != ins:
            c["self_modified_exec"] += 1
        if prev is not None:
            ppc, pn = prev
            if pc != ppc + pn:
                c["taken_to_pc%%4==%d" % (pc % 4)] += 1
                c["taken_to_line_offset_%s" % ("30" if pc % 32 == 30 else "other")] += 1
        prev = (pc, n)
    tot.update(c)
    print("%-40s rvc %.2f  %s" % (path.split("/")[-2], c["insn16"] / max(1, c["insn16"] + c["insn32"]),
                                  " ".join("%s=%d" % kv for kv in sorted(c.items()) if not kv[0].startswith("insn"))))
print("TOTAL " + " ".join("%s=%d" % kv for kv in sorted(tot.items())))
