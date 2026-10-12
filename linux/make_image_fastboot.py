#!/usr/bin/env python3
"""
make_image_fastboot.py — Image-console-fast.bin: Image-console-noRSA-lmb.bin (no-RSA kernel +
lmbench) with the boot-time work a lab board does not need removed from its initramfs:

  - udev's ~256 s wait for "crng init done" (no HW RNG; Linux credits interrupt entropy at 1 bit/s):
    etc/rcS.d/S01credit-entropy runs /usr/sbin/credit_entropy first, which mixes 64 FIXED bytes
    into the kernel pool and credits 512 bits (RNDADDENTROPY). NOT SECURE -- lab use only.
    (The DTB route does not work here: OpenSBI fw_jump copies its EMBEDDED FDT over the card's DTB.)
  - SSH: etc/rc5.d/S09sshd (host-key generation ~70 s + sshd start) and /usr/sbin/sshd dropped.
  - networking: etc/rc5.d/S01networking dropped (no NIC; it fails after ~16 s).

The archive is rewritten entry by entry (headers of every other entry copied byte-for-byte, so
device nodes and modes survive without root), then zero-padded to the same region size.
Expect "credit-entropy: kernel RNG seeded" and an early "random: crng init done" on the console.

Usage:  ./make_image_fastboot.py <Image-console-noRSA-lmb.bin> <credit_entropy binary> <out.bin>
"""
import hashlib, struct, sys

START = 14744080          # __initramfs_start - 0xffffffff80000000
SIZE  = 18721280          # value of __initramfs_size
END   = START + SIZE
SRC_MD5 = "379df2da07eeaf0b01b4210031d13b09"     # Image-console-noRSA-lmb.bin
DROP = {"etc/rc5.d/S09sshd", "etc/rc5.d/S01networking", "usr/sbin/sshd"}

CREDIT_SH = b"""#!/bin/sh
# credit-entropy: initialise the kernel RNG before udev (lab board, no HW RNG). NOT SECURE.
/usr/sbin/credit_entropy && echo "credit-entropy: kernel RNG seeded" || echo "credit-entropy: FAILED"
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


def main(src, helper, dst):
    img = open(src, "rb").read()
    if hashlib.md5(img).hexdigest() != SRC_MD5:
        sys.exit("input is not Image-console-noRSA-lmb.bin")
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
    adds = [("usr/sbin/credit_entropy",         0o100755, open(helper, "rb").read()),
            ("etc/init.d/credit-entropy",       0o100755, CREDIT_SH),
            ("etc/rcS.d/S01credit-entropy",     0o120777, b"../init.d/credit-entropy")]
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
