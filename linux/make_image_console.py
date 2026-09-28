#!/usr/bin/env python3
"""
make_image_console.py — build Image-console.bin from the stock Yocto Image.

Why this exists: the stock image's /etc/inittab runs getty on ttyS0, which this
kernel never registers (its console is hvc0), so init reports
`Id "S0" respawning too fast` and you never get a login prompt.

Why it patches IN PLACE rather than re-archiving the initramfs:
  * extracting the cpio as non-root loses the /dev device nodes;
  * only ~400 bytes of zero padding remain after the archive's TRAILER, far too
    little to append a second concatenated cpio (~1650 needed for an inittab entry).
So the inittab line is overwritten at IDENTICAL byte count, padded with a '#'
comment line, leaving every cpio header, offset and length untouched.

getty is pointed at /dev/console (not hvc0) because /etc/securetty lists
`console` but NOT `hvc0`, and `login` can refuse root on a non-secure tty.

Usage:  ./make_image_console.py <Image.stock> <out.bin>
"""
import struct, sys

START = 14744080          # __initramfs_start - 0xffffffff80000000
SIZE  = 18721280          # value of __initramfs_size
END   = START + SIZE

OLD = b"S0:12345:respawn:/usr/sbin/ttyrun ttyS0 /bin/start_getty 57600 ttyS0 vt102"
NEW = b"S0:12345:respawn:/sbin/getty 115200 console"


def main(src, dst):
    stock = open(src, 'rb').read()
    cpio = bytearray(stock[START:END])

    # walk the newc archive to find etc/inittab's data
    off, found = 0, None
    while off < len(cpio) - 110:
        if cpio[off:off + 6] != b'070701':
            off += 1
            continue
        h = cpio[off:off + 110].decode('ascii', 'replace')
        fsz, nsz = int(h[54:62], 16), int(h[94:102], 16)
        name = cpio[off + 110:off + 110 + nsz - 1].decode('ascii', 'replace')
        dstart = (off + 110 + nsz + 3) & ~3
        if name.endswith('etc/inittab'):
            found = (dstart, fsz)
            break
        off = (dstart + fsz + 3) & ~3
    if not found:
        sys.exit("etc/inittab not found in the initramfs")
    dstart, fsz = found

    data = cpio[dstart:dstart + fsz]
    if data.count(OLD) != 1:
        sys.exit("inittab getty line not found exactly once (image already patched?)")
    pad = len(OLD) - len(NEW) - 2
    line = NEW + b"\n#" + (b"#" * pad)
    assert len(line) == len(OLD), "replacement must be byte-identical in length"
    cpio[dstart:dstart + fsz] = data.replace(OLD, line, 1)

    img = stock[:START] + bytes(cpio) + stock[END:]

    # integrity checks — any failure here means do NOT boot the image
    assert len(img) == len(stock), "total image length changed"
    assert img[:START] == stock[:START], "head differs"
    assert img[END:] == stock[END:], "tail differs"
    size_field = struct.unpack('<Q', img[33465360:33465368])[0]
    assert size_field == SIZE, f"__initramfs_size clobbered: {size_field}"

    open(dst, 'wb').write(img)
    print(f"wrote {dst}  ({len(img)} B)")
    print(f"  __initramfs_size @33465360 = {size_field}  (correct)")
    print(f"  getty line: {NEW.decode()}")


if __name__ == '__main__':
    if len(sys.argv) != 3:
        sys.exit(__doc__)
    main(sys.argv[1], sys.argv[2])
