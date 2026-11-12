#!/usr/bin/env python3
"""Set a 32-bit FDT property (by name) in place, in a .dtb or in OpenSBI's embedded FDT."""
import argparse, struct, sys
def find_fdt(buf):
    i = 0
    while (i := buf.find(b'\xd0\x0d\xfe\xed', i)) >= 0:
        if i + 40 <= len(buf):
            total, o_st, o_str, _, ver, _, _, s_str, s_st = struct.unpack_from('>IIIIIIIII', buf, i + 4)
            if 40 <= total <= len(buf) - i and ver >= 16 and o_st + s_st <= total and o_str + s_str <= total:
                return i, o_st, s_st, o_str
        i += 4
    sys.exit('*** no FDT found')
ap = argparse.ArgumentParser()
ap.add_argument('src'); ap.add_argument('dst'); ap.add_argument('--prop', required=True)
ap.add_argument('--from', dest='old', type=lambda x: int(x, 0), required=True)
ap.add_argument('--to', dest='new', type=lambda x: int(x, 0), required=True)
ap.add_argument('--expect', type=int, required=True)
a = ap.parse_args()
buf = bytearray(open(a.src, 'rb').read())
off, o_st, s_st, o_str = find_fdt(buf)
st, strs = off + o_st, off + o_str
name_at = lambda n: bytes(buf[strs + n: buf.index(b'\0', strs + n)]).decode()
p, end, hits = st, st + s_st, []
while p < end:
    tok = struct.unpack_from('>I', buf, p)[0]; p += 4
    if tok == 1: z = buf.index(b'\0', p); p = (z + 4) & ~3
    elif tok == 3:
        ln, no = struct.unpack_from('>II', buf, p); p += 8
        if name_at(no) == a.prop and ln == 4 and struct.unpack_from('>I', buf, p)[0] == a.old: hits.append(p)
        p = (p + ln + 3) & ~3
    elif tok in (2, 4): pass
    elif tok == 9: break
    else: sys.exit(f'*** bad FDT token 0x{tok:x}')
print(f'FDT at 0x{off:x}; {a.prop} = {a.old}: {len(hits)} found (expect {a.expect})')
if len(hits) != a.expect: sys.exit('*** unexpected count -- output NOT written')
for h in hits: struct.pack_into('>I', buf, h, a.new)
open(a.dst, 'wb').write(buf)
print(f'  -> {a.new}; wrote {a.dst} ({len(buf)} bytes, same size)')
