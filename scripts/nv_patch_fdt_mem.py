#!/usr/bin/env python3
"""nv_patch_fdt_mem.py — change the size in the FDT's memory@80000000 `reg`, in place, in a
bare .dtb or in the FDT embedded in an OpenSBI fw_jump image.

The reg is 4 big-endian cells <0x0 0x80000000 0x0 SIZE>; only SIZE changes, so no offsets
move. The 16-byte pattern must occur exactly once inside the FDT structure block.

  python3 scripts/nv_patch_fdt_mem.py linux/my-soc-50m.dtb linux/my-soc-50m-512m.dtb
  python3 scripts/nv_patch_fdt_mem.py linux/fw_jump-50m.bin linux/fw_jump-50m-512m.bin
"""
import argparse, struct, sys

def find_fdt(buf):
    i = 0
    while (i := buf.find(b'\xd0\x0d\xfe\xed', i)) >= 0:
        if i + 40 <= len(buf):
            total, off_struct, _, _, version, _, _, _, size_struct = struct.unpack_from('>IIIIIIIII', buf, i + 4)
            if 40 <= total <= len(buf) - i and version >= 16 and off_struct + size_struct <= total:
                return i, off_struct, size_struct
        i += 4
    sys.exit('*** no FDT found')

ap = argparse.ArgumentParser()
ap.add_argument('src'); ap.add_argument('dst')
ap.add_argument('--base', type=lambda x: int(x, 0), default=0x80000000)
ap.add_argument('--from-size', type=lambda x: int(x, 0), default=0x08000000)
ap.add_argument('--to-size',   type=lambda x: int(x, 0), default=0x20000000)
a = ap.parse_args()

buf = bytearray(open(a.src, 'rb').read())
off, os_, ss = find_fdt(buf)
s0, s1 = off + os_, off + os_ + ss
old = struct.pack('>IIII', 0, a.base, 0, a.from_size)
hits = [p for p in range(s0, s1 - 15, 4) if buf[p:p + 16] == old]
print(f'FDT at 0x{off:x}; memory reg <0 0x{a.base:x} 0 0x{a.from_size:x}> found {len(hits)}x')
if len(hits) != 1:
    sys.exit('*** expected exactly 1 -- output NOT written')
buf[hits[0] + 12:hits[0] + 16] = struct.pack('>I', a.to_size)
open(a.dst, 'wb').write(buf)
print(f'  -> size 0x{a.to_size:x} ({a.to_size >> 20} MB); wrote {a.dst} ({len(buf)} bytes, same size)')
