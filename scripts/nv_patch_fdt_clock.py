#!/usr/bin/env python3
"""nv_patch_fdt_clock.py — retarget the device tree EMBEDDED in an OpenSBI fw_jump image
(or a bare .dtb) from one core clock to another, in place, without rebuilding anything.

Concordia-2 DTBs carry the core clock as every peripheral `clock-frequency` and the
timebase as core/3. Both are 4-byte big-endian cells, so replacing the values changes
no offsets: the patched image is byte-identical except for those cells.

Only bytes inside an FDT blob (found by its 0xd00dfeed magic and `totalsize`) are
touched, and only inside its STRUCTURE block, so OpenSBI code that happens to contain
the same 32-bit pattern cannot be hit.

Usage (Nexys Video first boot, 100 MHz image -> 10.15625 MHz):
  python3 nv_patch_fdt_clock.py linux/fw_jump-100m.bin linux/fw_jump-10m.bin \
          --from-hz 100000000 --to-hz 10156250
Expect: 1 FDT, clock cells 7 -> patched 7, timebase 1 -> patched 1.
"""
import argparse, struct, sys, hashlib

FDT_MAGIC = 0xd00dfeed

def find_fdts(buf):
    i = 0
    while True:
        i = buf.find(struct.pack('>I', FDT_MAGIC), i)
        if i < 0:
            return
        if i + 40 <= len(buf):
            total, off_struct, off_strings, off_rsv, version, _, _, size_strings, size_struct = \
                struct.unpack_from('>IIIIIIIII', buf, i + 4)
            sane = (40 <= total <= len(buf) - i and version >= 16 and
                    off_struct + size_struct <= total and off_strings + size_strings <= total)
            if sane:
                yield i, total, off_struct, size_struct
                i += total
                continue
        i += 4

def patch_cells(buf, start, end, old, new):
    """Replace 4-byte-aligned big-endian `old` with `new` in buf[start:end]; return count."""
    o, n, cnt = struct.pack('>I', old), struct.pack('>I', new), 0
    for p in range(start, end - 3, 4):          # FDT struct block is 4-byte aligned
        if buf[p:p + 4] == o:
            buf[p:p + 4] = n
            cnt += 1
    return cnt

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('src'); ap.add_argument('dst')
    ap.add_argument('--from-hz', type=int, required=True, help='core clock in the source image')
    ap.add_argument('--to-hz',   type=int, required=True, help='new core clock')
    ap.add_argument('--tb-div',  type=int, default=3,  help='timebase = core / this (default 3)')
    ap.add_argument('--expect-clock-cells', type=int, default=6)
    a = ap.parse_args()

    buf = bytearray(open(a.src, 'rb').read())
    tb_from, tb_to = a.from_hz // a.tb_div, a.to_hz // a.tb_div
    fdts = list(find_fdts(buf))
    if len(fdts) != 1:
        sys.exit(f'*** expected exactly 1 FDT in {a.src}, found {len(fdts)} -- not patching')
    off, total, off_struct, size_struct = fdts[0]
    s0, s1 = off + off_struct, off + off_struct + size_struct
    print(f'FDT at 0x{off:x}, {total} bytes, struct block 0x{s0:x}..0x{s1:x}')
    print(f'  original FDT md5 {hashlib.md5(buf[off:off+total]).hexdigest()}')

    nc = patch_cells(buf, s0, s1, a.from_hz, a.to_hz)
    nt = patch_cells(buf, s0, s1, tb_from, tb_to)
    print(f'  clock-frequency {a.from_hz} -> {a.to_hz}: {nc} cells (expect {a.expect_clock_cells})')
    print(f'  timebase        {tb_from} -> {tb_to}: {nt} cells (expect 1)')
    if nc != a.expect_clock_cells or nt != 1:
        sys.exit('*** unexpected counts -- output NOT written')

    open(a.dst, 'wb').write(buf)
    print(f'wrote {a.dst} ({len(buf)} bytes, same size as source)')

if __name__ == '__main__':
    main()
