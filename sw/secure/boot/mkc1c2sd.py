#!/usr/bin/env python3
"""SD card contents for the C1C2 two-stage secure boot.

  block 128        the FSBL image (sw/secure/token: make fsbl), up to 128 KB
  block 384        the signed manifest of what the application core runs (c2boot.h)
  elsewhere        those images themselves, wherever the manifest says

The blocks below the first partition (which starts at block 2048) are free on the
Concordia-2 boot card: the GPT ends at block 33 and stage 1 sits at 64 .. 127. A card
made for the ordinary SD boot therefore only needs the 133 KB written by --boot:

  mkc1c2sd.py --fsbl fsbl.cxb --image fw_jump.bin:2048:0x80000000 \\
              --image Image:3072:0x80200000 --image soc.dtb:84992:0x87F00000 \\
              --bootsign cx_bootsign --boot boot.img
  dd if=boot.img of=/dev/sdX bs=512 seek=128 conv=notrunc

An image is <file>:<first block>:<load address>; the manifest lists them in the order
given. The files are hashed as they are: the card must hold exactly these bytes.

--disk <blocks> --out <file> writes a whole small card instead (the images at their
blocks, a GPT signature so the simulation's card model accepts it), and --hex the same
as one byte per line for $readmemh.

--flip <byte offset> inverts one bit of the finished --disk image (refusal tests).
"""
import argparse, hashlib, os, struct, subprocess, sys, tempfile

BLK = 512
FSBL_LBA, MF_LBA = 128, 384
MF_MAGIC, MF_TYPE, MF_MAX = 0x464D3243, 3, 6
C2_ENTRY, C2_DTB = 0x80000000, 0x87F00000

ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
ap.add_argument("--fsbl", required=True)
ap.add_argument("--image", action="append", required=True, metavar="FILE:LBA:LOAD")
ap.add_argument("--bootsign", required=True, help="cx_bootsign (sw/secure/boot: make tools)")
ap.add_argument("--seed", default=os.path.join(os.path.dirname(os.path.abspath(__file__)),
                                               "../token/upstream/provision/dev/boot_seed.bin"),
                help="boot signing seed; default: the public development seed")
ap.add_argument("--secver", type=int, default=1, help="security version of the manifest")
ap.add_argument("--boot", help="write blocks 128 .. 391 (FSBL and manifest) to this file")
ap.add_argument("--disk", type=int, help="size in blocks of a whole card image")
ap.add_argument("--out", help="whole card image (with --disk)")
ap.add_argument("--hex", help="whole card image as $readmemh bytes (with --disk)")
ap.add_argument("--flip", type=lambda x: int(x, 0), help="invert bit 0 of this byte of the --disk image")
a = ap.parse_args()

fsbl = open(a.fsbl, "rb").read()
assert len(fsbl) <= (MF_LBA - FSBL_LBA) * BLK, "FSBL image larger than its 128 KB slot"
images = []
for spec in a.image:
    f, lba, load = spec.rsplit(":", 2)
    d = open(f, "rb").read()
    images.append((f, int(lba, 0), int(load, 0), d))
assert 1 <= len(images) <= MF_MAX, "1 .. %d images" % MF_MAX
for f, lba, load, d in images:
    assert load % BLK == 0, "%s: load address must be a multiple of 512" % f
    assert lba >= MF_LBA + 8, "%s: block %d is inside the boot area" % (f, lba)

mf = struct.pack("<IIII", MF_MAGIC, len(images), C2_ENTRY, C2_DTB)
for f, lba, load, d in images:
    mf += struct.pack("<IIII", lba, len(d), load, 0) + hashlib.sha256(d).digest()
with tempfile.TemporaryDirectory() as t:
    open(t + "/mf.bin", "wb").write(mf)
    subprocess.run([a.bootsign, "sign", a.seed, t + "/mf.bin", str(MF_TYPE), "0", "0", str(a.secver), t + "/mf.cxb"],
                   check=True, stdout=subprocess.DEVNULL)
    mfc = open(t + "/mf.cxb", "rb").read()
assert len(mfc) <= 8 * BLK

boot = bytearray((MF_LBA - FSBL_LBA + 8) * BLK)
boot[0:len(fsbl)] = fsbl
boot[(MF_LBA - FSBL_LBA) * BLK:(MF_LBA - FSBL_LBA) * BLK + len(mfc)] = mfc
if a.boot:
    open(a.boot, "wb").write(boot)
    print("%s: write at block %d (dd bs=512 seek=%d conv=notrunc)" % (a.boot, FSBL_LBA, FSBL_LBA))
if a.disk:
    disk = bytearray(a.disk * BLK)
    disk[BLK:BLK + 8] = b"EFI PART"
    disk[FSBL_LBA * BLK:FSBL_LBA * BLK + len(boot)] = boot
    for f, lba, load, d in images:
        assert (lba * BLK + len(d)) <= len(disk), "%s does not fit a %d block card" % (f, a.disk)
        disk[lba * BLK:lba * BLK + len(d)] = d
    if a.flip is not None:
        disk[a.flip] ^= 1
    if a.out:
        open(a.out, "wb").write(disk)
    if a.hex:
        open(a.hex, "w").write("\n".join("%02x" % b for b in disk) + "\n")
print("FSBL %d bytes at block %d, manifest (version %d) at block %d:" % (len(fsbl), FSBL_LBA, a.secver, MF_LBA))
for f, lba, load, d in images:
    print("  %-28s block %-7d %9d bytes -> 0x%08x  sha256 %s" % (os.path.basename(f), lba, len(d), load,
                                                              hashlib.sha256(d).hexdigest()[:16]))
