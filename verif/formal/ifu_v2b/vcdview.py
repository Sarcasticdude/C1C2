#!/usr/bin/env python3
"""Tiny VCD table printer for formal counterexamples: vcdview.py trace.vcd sig_substring..."""
import sys, re
path, want = sys.argv[1], sys.argv[2:]
ids, names, vals, rows, t = {}, {}, {}, [], None
scope = []
for line in open(path):
    w = line.split()
    if not w: continue
    if w[0] == '$scope': scope.append(w[2])
    elif w[0] == '$upscope': scope.pop()
    elif w[0] == '$var':
        full = '.'.join(scope[1:] + [w[4]])
        if any(full.endswith(x) for x in want): ids.setdefault(w[3], []).append(full)
    elif w[0].startswith('#'):
        if t is not None: rows.append((t, dict(vals)))
        t = int(w[0][1:])
    elif w[0][0] in '01xz' and len(w) == 1:
        if w[0][1:] in ids:
            for n in ids[w[0][1:]]: vals[n] = w[0][0]
    elif w[0][0] == 'b':
        if w[1] in ids:
            for n in ids[w[1]]: vals[n] = hex(int(w[0][1:].replace('x','0').replace('z','0'), 2))
rows.append((t, dict(vals)))
cols = sorted({n for _, v in rows for n in v})
for c in cols:
    print('%-40s' % c[-40:], ' '.join('%10s' % r[1].get(c, '-')[-10:] for r in rows))
