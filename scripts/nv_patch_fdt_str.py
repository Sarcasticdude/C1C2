#!/usr/bin/env python3
"""nv_patch_fdt_str.py — replace a STRING property in place (same byte length, NUL-padded),
in a bare .dtb or in the FDT embedded in an OpenSBI fw_jump image. Nothing moves, so the
OpenSBI copy can be patched exactly like the standalone DTB.

  --node   path suffix that must match the node (e.g. serial@20000000, chosen)
  --prop   property name (e.g. status, bootargs)
  --old    the current string (must match exactly, before the first NUL)
  --new    the new string; must fit in the property's existing length (padding NULs count)

  python3 scripts/nv_patch_fdt_str.py in.dtb out.dtb --node serial@20000000 --prop status --old disabled --new okay
"""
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
ap.add_argument('src'); ap.add_argument('dst')
ap.add_argument('--node', required=True); ap.add_argument('--prop', required=True)
ap.add_argument('--old', required=True); ap.add_argument('--new', required=True)
a = ap.parse_args()

buf = bytearray(open(a.src, 'rb').read())
off, o_st, s_st, o_str = find_fdt(buf)
st, strs = off + o_st, off + o_str
name_at = lambda n: bytes(buf[strs + n: buf.index(b'\0', strs + n)]).decode()

p, end, path, hits = st, st + s_st, [], []
while p < end:
    tok = struct.unpack_from('>I', buf, p)[0]; p += 4
    if tok == 1:
        z = buf.index(b'\0', p); path.append(bytes(buf[p:z]).decode()); p = (z + 4) & ~3
    elif tok == 2:
        path.pop()
    elif tok == 3:
        ln, no = struct.unpack_from('>II', buf, p); p += 8
        if path and path[-1] == a.node and name_at(no) == a.prop:
            val = bytes(buf[p:p + ln])
            cur = val.split(b'\0', 1)[0].decode(errors='replace')
            print(f'found /{"/".join(path[1:])}:{a.prop} = "{cur}" ({ln} bytes)')
            if cur == a.old:
                hits.append((p, ln))
        p = (p + ln + 3) & ~3
    elif tok == 4: pass
    elif tok == 9: break
    else: sys.exit(f'*** bad FDT token 0x{tok:x}')

if len(hits) != 1:
    sys.exit(f'*** expected exactly 1 {a.node}:{a.prop} == "{a.old}", found {len(hits)} -- output NOT written')
pos, ln = hits[0]
new = a.new.encode()
if len(new) + 1 > ln:
    sys.exit(f'*** "{a.new}" needs {len(new) + 1} bytes, the property has {ln} -- output NOT written')
buf[pos:pos + ln] = new + b'\0' * (ln - len(new))
open(a.dst, 'wb').write(buf)
print(f'  -> "{a.new}" (+{ln - len(new) - 1} NUL padding); wrote {a.dst} ({len(buf)} bytes, same size)')
