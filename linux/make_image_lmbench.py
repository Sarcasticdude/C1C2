#!/usr/bin/env python3
"""
make_image_lmbench.py — Image-console-noRSA-lmb.bin: the no-RSA kernel with lmbench's memory
benchmarks in its initramfs.

The initramfs is a newc cpio filling the kernel's __initramfs region with only ~400 B spare,
so room is made by DROPPING the SSH client tools (the board has no network): ssh, scp,
sftp-server (1.38 MB). Added: /usr/bin/lat_mem_rd, /usr/bin/bw_mem (static, from
tests/benchmarks/lmbench/build.sh) and /usr/bin/lmb, the run script. The archive is rewritten
entry by entry (headers of every other entry copied byte-for-byte, so device nodes and modes
survive without root), then zero-padded to the same region size.

Run on the board:  lmb   (prints LMB_START ... LMB_DONE; results are "BW ..." / "LAT ..." lines)

Usage:  ./make_image_lmbench.py <Image-console-noRSA.bin> <lmbench out dir> <out.bin>
"""
import hashlib, struct, sys

START = 14744080          # __initramfs_start - 0xffffffff80000000
SIZE  = 18721280          # value of __initramfs_size
END   = START + SIZE
SRC_MD5 = "a2d75a12465bd3ef4a86f9ad1d434f50"     # Image-console-noRSA.bin
DROP = {"usr/bin/ssh.openssh", "usr/bin/scp.openssh", "usr/libexec/sftp-server"}

# lmbench calibrates its timer and loop overhead at start-up, which takes minutes at 10 MHz:
# ENOUGH (us per measurement) and TIMING_O / LOOP_O skip it.
LMB = b"""#!/bin/sh
# lmbench memory benchmarks (Concordia-2): bandwidth at 8 KB (D$-resident), 64 KB and 1 MB,
# then load latency (pointer chase, stride 64) from 512 B to 1 MB.
export ENOUGH=${ENOUGH:-500000} TIMING_O=0 LOOP_O=0
echo LMB_START
for s in 8k 64k 1m; do
  for w in rd wr rdwr cp frd fwr bzero bcopy; do
    echo "BW $s $w $(bw_mem -N 1 $s $w 2>&1)"
  done
done
lat_mem_rd -N 1 1 64 2>&1 | sed 's/^/LAT /'
echo LMB_DONE
"""


def entries(cpio):
    """Yield (header_off, name, mode, data_off, data_len, next_off) for every newc entry."""
    off = 0
    while True:
        assert cpio[off:off + 6] == b"070701", "bad cpio magic at %d" % off
        h = cpio[off:off + 110].decode()
        mode, fsz, nsz = int(h[14:22], 16), int(h[54:62], 16), int(h[94:102], 16)
        name = cpio[off + 110:off + 110 + nsz - 1].decode()
        d = (off + 110 + nsz + 3) & ~3
        nxt = (d + fsz + 3) & ~3
        yield off, name, mode, d, fsz, nxt
        if name == "TRAILER!!!":
            return
        off = nxt


def newc(name, mode, data, ino):
    nb = name.encode() + b"\0"
    hdr = "070701" + "".join("%08X" % v for v in
          (ino, mode, 0, 0, 1, 0x5A000000, len(data), 0, 0, 0, 0, len(nb), 0))
    rec = hdr.encode() + nb
    rec += b"\0" * ((4 - len(rec) % 4) % 4)
    rec += data
    rec += b"\0" * ((4 - len(rec) % 4) % 4)
    return rec


def main(src, bindir, dst):
    img = open(src, "rb").read()
    if hashlib.md5(img).hexdigest() != SRC_MD5:
        sys.exit("input is not Image-console-noRSA.bin")
    cpio = img[START:END]
    out, max_ino, dropped = bytearray(), 0, []
    for off, name, mode, d, fsz, nxt in entries(cpio):
        if name == "TRAILER!!!":
            break
        max_ino = max(max_ino, int(cpio[off + 6:off + 14], 16))
        if name in DROP:
            dropped.append(name); continue
        out += cpio[off:nxt]                      # untouched entry, byte for byte
    assert sorted(dropped) == sorted(DROP), "missing %s" % (DROP - set(dropped))
    adds = [("usr/bin/lat_mem_rd", 0o100755, open(bindir + "/lat_mem_rd", "rb").read()),
            ("usr/bin/bw_mem",     0o100755, open(bindir + "/bw_mem", "rb").read()),
            ("usr/bin/lmb",        0o100755, LMB)]
    for i, (n, m, data) in enumerate(adds):
        out += newc(n, m, data, max_ino + 1 + i)
    out += newc("TRAILER!!!", 0, b"", 0)
    if len(out) > SIZE:
        sys.exit("does not fit: %d > %d" % (len(out), SIZE))
    region = bytes(out) + b"\0" * (SIZE - len(out))
    new = img[:START] + region + img[END:]
    assert len(new) == len(img) and new[:START] == img[:START] and new[END:] == img[END:]
    size_field = struct.unpack("<Q", new[33465360:33465368])[0]
    assert size_field == SIZE, "__initramfs_size clobbered"
    names = [e[1] for e in entries(region)]
    assert all(a[0] in names for a in adds) and not (DROP & set(names))
    open(dst, "wb").write(new)
    print("wrote %s (%d B, md5 %s); cpio %d B, spare %d B" %
          (dst, len(new), hashlib.md5(new).hexdigest(), len(out), SIZE - len(out)))


if __name__ == "__main__":
    if len(sys.argv) != 4:
        sys.exit(__doc__)
    main(*sys.argv[1:])
