#!/usr/bin/env python3
"""
make_image_add.py -- add files to the initramfs built into a Concordia-2 kernel Image, in place.

Generic version of make_image_lmbench.py: instead of hard-coded offsets it FINDS the built-in
newc cpio (__initramfs_start) and its region size (__initramfs_size, located as the one 8-byte
little-endian word in the image that equals the region length, i.e. cpio + its zero padding).
Every other cpio entry is copied byte-for-byte (device nodes and modes survive without root);
the region is zero-padded back to the same size, so nothing else in the Image moves.

If the new files do not fit, pass --drop for files to remove (the board has no use for the
OpenSSH client tools until networking works: usr/bin/ssh.openssh usr/bin/scp.openssh
usr/libexec/sftp-server, ~1.4 MB, as make_image_lmbench.py does).

Usage:
  ./make_image_add.py <in Image> <out Image> --add usr/bin/nictest=sw/nictest/nictest [--add ...]
                      [--drop usr/bin/ssh.openssh --drop ...]
"""
import argparse, hashlib, struct, sys

def entries(buf, off):
    while True:
        if buf[off:off + 6] != b"070701":
            raise ValueError("bad cpio magic at 0x%x" % off)
        h = buf[off:off + 110].decode()
        mode, fsz, nsz = int(h[14:22], 16), int(h[54:62], 16), int(h[94:102], 16)
        name = buf[off + 110:off + 110 + nsz - 1].decode()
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

def find_initramfs(img, force_size=None):
    """Return (start, size, cpio_len, n_entries) of the built-in initramfs."""
    pos = 0
    while (pos := img.find(b"070701", pos)) >= 0:
        try:
            ents = list(entries(img, pos))
        except (ValueError, UnicodeDecodeError, IndexError):
            pos += 1
            continue
        if len(ents) < 20:                                  # a stray string, not a rootfs
            pos += 1
            continue
        cpio_len = ents[-1][5] - pos
        z = pos + cpio_len
        while z < len(img) and img[z] == 0:
            z += 1
        zmax = z - pos                                      # cpio + all the zeros after it
        if force_size:
            if not (cpio_len <= force_size <= zmax):
                sys.exit(f"*** --size {force_size} outside [{cpio_len}, {zmax}]")
            return pos, force_size, cpio_len, len(ents)
        # __initramfs_size lives in .init.ramfs.info, right after the region: the u64 at
        # start + V equals V (Image-console-noRSA.bin: start 14744080, V 18721280, word at
        # 33465360). Its low bytes can be 0, so it may sit inside the zero run -- search there.
        cands = []
        for v in range(cpio_len, zmax + 9):
            o = pos + v
            if o % 8 == 0 and o + 8 <= len(img) and struct.unpack_from("<Q", img, o)[0] == v:
                cands.append((o, v))
        if len(cands) != 1:
            sys.exit("*** cannot pin __initramfs_size (cpio %d B, zero run to %d B): candidates %s\n"
                     "    find it with: nm vmlinux | grep __initramfs_size, then pass --size <value>"
                     % (cpio_len, zmax, [(hex(o), v) for o, v in cands[:10]]))
        return pos, cands[0][1], cpio_len, len(ents)
    sys.exit("*** no built-in initramfs (newc cpio) found")

ap = argparse.ArgumentParser()
ap.add_argument("src"); ap.add_argument("dst")
ap.add_argument("--add", action="append", default=[], help="path/in/rootfs=local/file (mode 0755)")
ap.add_argument("--drop", action="append", default=[], help="path/in/rootfs to remove")
ap.add_argument("--size", type=int, help="__initramfs_size, if it cannot be found automatically")
a = ap.parse_args()

img = open(a.src, "rb").read()
START, SIZE, CPIO_LEN, NENT = find_initramfs(img, a.size)
size_off = START + SIZE
if struct.unpack_from("<Q", img, size_off)[0] != SIZE:
    sys.exit(f"*** no __initramfs_size word ({SIZE}) at 0x{size_off:x} -- nothing written")
print(f"initramfs at 0x{START:x}: {NENT} entries, cpio {CPIO_LEN} B, region {SIZE} B "
      f"(size word at 0x{size_off:x}), spare {SIZE - CPIO_LEN} B")

adds = []
for spec in a.add:
    path, local = spec.split("=", 1)
    adds.append((path.lstrip("/"), 0o100755, open(local, "rb").read()))
add_names = {p for p, _, _ in adds}

out, max_ino, dropped, replaced = bytearray(), 0, [], []
region = img[START:START + SIZE]
for off, name, mode, d, fsz, nxt in entries(region, 0):
    if name == "TRAILER!!!":
        break
    max_ino = max(max_ino, int(region[off + 6:off + 14], 16))
    if name in a.drop:
        dropped.append(name); continue
    if name in add_names:
        replaced.append(name); continue                      # re-adding: replace the old copy
    out += region[off:nxt]
missing = set(a.drop) - set(dropped)
if missing:
    sys.exit(f"*** --drop: not in the rootfs: {sorted(missing)} -- nothing written")
for i, (n, m, data) in enumerate(adds):
    out += newc(n, m, data, max_ino + 1 + i)
out += newc("TRAILER!!!", 0, b"", 0)
if len(out) > SIZE:
    sys.exit(f"*** does not fit: need {len(out)} B, region is {SIZE} B "
             f"(short by {len(out) - SIZE} B) -- drop something with --drop. Nothing written.")
newregion = bytes(out) + b"\0" * (SIZE - len(out))
new = img[:START] + newregion + img[START + SIZE:]
assert len(new) == len(img)
assert struct.unpack("<Q", new[size_off:size_off + 8])[0] == SIZE, "__initramfs_size clobbered"
names = [e[1] for e in entries(newregion, 0)]
assert all(p in names for p in add_names) and not (set(a.drop) & set(names))
open(a.dst, "wb").write(new)
for p, _, data in adds:
    print(f"  + /{p} ({len(data)} B){'  (replaced)' if p in replaced else ''}")
for p in dropped:
    print(f"  - /{p}")
print(f"wrote {a.dst} ({len(new)} B, md5 {hashlib.md5(new).hexdigest()}); spare {SIZE - len(out)} B")
