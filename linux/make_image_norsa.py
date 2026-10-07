#!/usr/bin/env python3
"""
make_image_norsa.py — build Image-console-noRSA.bin from Image-console.bin.

Why: the rootfs is an initramfs (RAM), so sshd's init script
(/usr/libexec/openssh/sshd_check_keys) regenerates its host keys on EVERY boot.
With no HostKey line set, sshd -G lists the defaults rsa+ecdsa+ed25519, and the
RSA key is a random prime search: 14-67 min at 10 MHz, different every boot.
ECDSA + Ed25519 together take ~0.7 min.

Change: enable the ECDSA and Ed25519 HostKey lines in /etc/ssh/sshd_config and
leave RSA commented, so only those two keys are generated and offered. Patched
IN PLACE at identical byte count (same reasons as make_image_console.py): the
'#' is dropped and a trailing space added, which sshd strips.

Usage:  ./make_image_norsa.py <Image-console.bin> <out.bin>
"""
import hashlib, struct, sys

START = 14744080          # __initramfs_start - 0xffffffff80000000
SIZE  = 18721280          # value of __initramfs_size
END   = START + SIZE
SRC_MD5 = "0ba0a41d2483e71c01d110e6d6069cea"    # Image-console.bin (linux/MANIFEST.md5)

EDITS = [(b"#HostKey /etc/ssh/ssh_host_ecdsa_key\n",   b"HostKey /etc/ssh/ssh_host_ecdsa_key \n"),
         (b"#HostKey /etc/ssh/ssh_host_ed25519_key\n", b"HostKey /etc/ssh/ssh_host_ed25519_key \n")]


def find(cpio, path):
    """(data offset, size) of `path` in a newc archive."""
    off = 0
    while off < len(cpio) - 110:
        if cpio[off:off + 6] != b'070701':
            off += 1
            continue
        h = cpio[off:off + 110].decode('ascii', 'replace')
        fsz, nsz = int(h[54:62], 16), int(h[94:102], 16)
        name = cpio[off + 110:off + 110 + nsz - 1].decode('ascii', 'replace')
        dstart = (off + 110 + nsz + 3) & ~3
        if name == path or name == "./" + path:
            return dstart, fsz
        if name == "TRAILER!!!":
            break
        off = (dstart + fsz + 3) & ~3
    sys.exit("%s not found in the initramfs" % path)


def main(src, dst):
    stock = open(src, 'rb').read()
    if hashlib.md5(stock).hexdigest() != SRC_MD5:
        sys.exit("input is not Image-console.bin (md5 %s)" % hashlib.md5(stock).hexdigest())
    cpio = bytearray(stock[START:END])
    dstart, fsz = find(cpio, "etc/ssh/sshd_config")
    data = bytes(cpio[dstart:dstart + fsz])
    for old, new in EDITS:
        assert len(old) == len(new), "replacement must be byte-identical in length"
        if data.count(old) != 1:
            sys.exit("sshd_config line not found exactly once: %r" % old)
        data = data.replace(old, new, 1)
    assert b"#HostKey /etc/ssh/ssh_host_rsa_key\n" in data, "RSA line must stay commented"
    cpio[dstart:dstart + fsz] = data

    img = stock[:START] + bytes(cpio) + stock[END:]

    # integrity checks — any failure here means do NOT boot the image
    assert len(img) == len(stock), "total image length changed"
    assert img[:START] == stock[:START], "head differs"
    assert img[END:] == stock[END:], "tail differs"
    diff = [i for i in range(START + dstart, START + dstart + fsz) if img[i] != stock[i]]
    assert img[:START + dstart] == stock[:START + dstart] and \
        img[START + dstart + fsz:] == stock[START + dstart + fsz:], "bytes outside sshd_config changed"
    size_field = struct.unpack('<Q', img[33465360:33465368])[0]
    assert size_field == SIZE, f"__initramfs_size clobbered: {size_field}"

    open(dst, 'wb').write(img)
    print(f"wrote {dst}  ({len(img)} B, md5 {hashlib.md5(img).hexdigest()})")
    print(f"  __initramfs_size @33465360 = {size_field}  (correct)")
    print(f"  {len(diff)} bytes changed, all inside /etc/ssh/sshd_config")
    for l in data.splitlines():
        if b"HostKey /etc/ssh" in l:
            print("  sshd_config:", l.decode())


if __name__ == '__main__':
    if len(sys.argv) != 3:
        sys.exit(__doc__)
    main(sys.argv[1], sys.argv[2])
