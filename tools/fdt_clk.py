# fdt_clk.py <in> <out> <fdt_offset> <core_Hz>: rescale core-clock-derived FDT cells (clock-frequency = f, timebase = f/3) in place, walking the FDT structure. fw_jump.bin embeds its FDT at offset 155648; a .dtb uses offset 0.
import struct, sys
OLD_CLK, NEW_CLK = 10156250, int(sys.argv[4]) if len(sys.argv) > 4 else 46428571
OLD_TB,  NEW_TB  = 3385417, NEW_CLK // 3
src, dst, off = sys.argv[1], sys.argv[2], int(sys.argv[3])
b = bytearray(open(src, 'rb').read())
magic, tot, ost, ostr, _, ver = struct.unpack_from('>6I', b, off)
assert magic == 0xd00dfeed, hex(magic)
def s(o): e = b.index(0, o); return b[o:e].decode()
p, path, hits = off + ost, [], []
while True:
    tok = struct.unpack_from('>I', b, p)[0]; p += 4
    if tok == 1: n = s(p); path.append(n or '/'); p += (len(n) + 4) & ~3
    elif tok == 2: path.pop()
    elif tok == 3:
        ln, no = struct.unpack_from('>II', b, p); p += 8
        name = s(off + ostr + no)
        if ln == 4:
            v = struct.unpack_from('>I', b, p)[0]
            new = None
            if name == 'timebase-frequency' and v == OLD_TB: new = NEW_TB
            elif name in ('clock-frequency', 'opencores,ip-clock-frequency') and v == OLD_CLK: new = NEW_CLK
            elif name in ('clock-frequency', 'timebase-frequency', 'opencores,ip-clock-frequency'):
                print(f"  kept  {'/'.join(path)[1:] or '/'}:{name} = {v}")
            if new is not None:
                struct.pack_into('>I', b, p, new); hits.append(name)
                print(f"  patch {'/'.join(path)[1:] or '/'}:{name} {v} -> {new}")
        p += (ln + 3) & ~3
    elif tok == 4: continue
    elif tok == 9: break
    else: raise SystemExit(f"bad token {tok}")
print(f"{len(hits)} cells patched ({hits.count('timebase-frequency')} timebase)")
open(dst, 'wb').write(b)
