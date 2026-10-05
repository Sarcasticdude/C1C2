#!/usr/bin/env python3
"""Build a small SD disk image for the Verilator SD model.

Real card layout (SD_BOOT_PLAN.md section 8) puts the boot partition at LBA 2048
with the kernel 40 MB in. That is ~41 MB, which is hopeless to simulate: 32 KB
already took ~500 s of wall time. So the SIM image keeps the same *structure* --
real GPT, stage1.bin at LBA 64, three artifacts at fixed offsets in partition 1 --
but shrinks every size and moves the partition down to LBA 200.

Stage 1 reads the partition start FROM GPT, so it does not care that it moved.
The offsets inside the partition come from -DSIM_SMALL in stage1.c.

Output: sim_disk.hex, one hex byte per line, for $readmemh in sd_card_spi_model.sv
"""
import struct, sys, os

BLK = 512
NBLK = 256                      # 128 KB image
PART_FIRST, PART_LAST = 200, 255
STAGE1_LBA = 64                 # must match `li a1, 64` in rom_stage0.S

# offsets within the partition -- must match stage1.c under SIM_SMALL
SIM = {"opensbi": (0, 2), "kernel": (2, 2), "dtb": (4, 1)}

disk = bytearray(b"\x00" * (NBLK * BLK))

def put(lba, data):
    off = lba * BLK
    assert off + len(data) <= len(disk), "image too small for lba %d" % lba
    disk[off:off + len(data)] = data

# ---- GPT header at LBA 1 -------------------------------------------------
# Only the fields stage1.c reads: signature, partition_entries_lba (@72),
# num_entries (@80), entry_size (@84). CRC32s are left zero -- stage 1 does not
# check them (and neither does CVA6's loader).
h = bytearray(BLK)
h[0:8]   = b"EFI PART"
h[8:12]  = struct.pack("<I", 0x00010000)     # revision
h[12:16] = struct.pack("<I", 92)             # header size
h[72:80] = struct.pack("<Q", 2)              # entries at LBA 2
h[80:84] = struct.pack("<I", 4)              # 4 entries
h[84:88] = struct.pack("<I", 128)            # 128 bytes each
put(1, bytes(h))

# ---- partition entry 0 at LBA 2 -----------------------------------------
e = bytearray(BLK)
# type GUID / part GUID left zero: stage1.c matches by INDEX, not GUID (see
# BOOT_PART_INDEX and the comment explaining why).
e[32:40] = struct.pack("<Q", PART_FIRST)
e[40:48] = struct.pack("<Q", PART_LAST)
put(2, bytes(e))

# ---- stage 1 at LBA 64 ---------------------------------------------------
here = os.path.dirname(os.path.abspath(__file__))
s1 = open(os.path.join(here, "stage1.bin"), "rb").read()
assert len(s1) <= 64 * BLK, "stage1.bin exceeds the 32 KB stage 0 copies"
put(STAGE1_LBA, s1)

# ---- the three artifacts -------------------------------------------------
# "OpenSBI" is where stage 1 jumps (0x80000000), so it is a real marker program:
#     addi x29, x0, 0x6C5   -> marker "reached OpenSBI slot via stage 1"
#     ecall                 -> ends the sim through the TB hook
# addi rd=29, rs1=0, imm=0x6C5  ->  imm<<20 | rs1<<15 | funct3<<12 | rd<<7 | opcode
addi = (0x6C5 << 20) | (0 << 15) | (0 << 12) | (29 << 7) | 0x13
opensbi = struct.pack("<II", addi, 0x00000073)                 # addi ; ecall
put(PART_FIRST + SIM["opensbi"][0], opensbi)

# kernel / dtb: recognisable filler so a mis-ordered copy is visible in DRAM
put(PART_FIRST + SIM["kernel"][0],
    bytes((0x40 + (i & 0x3f)) for i in range(SIM["kernel"][1] * BLK)))
put(PART_FIRST + SIM["dtb"][0],
    bytes((0x80 + (i & 0x3f)) for i in range(SIM["dtb"][1] * BLK)))

out = os.path.join(here, "sim_disk.hex")
with open(out, "w") as f:
    f.write("\n".join("%02x" % b for b in disk) + "\n")
print("sim_disk.hex: %d blocks (%d KB)" % (NBLK, NBLK * BLK // 1024))
print("  GPT hdr   LBA 1     entries LBA 2, partition %d..%d" % (PART_FIRST, PART_LAST))
print("  stage1    LBA %d    %d bytes (%d blocks)" % (STAGE1_LBA, len(s1), (len(s1) + BLK - 1) // BLK))
for k, (o, c) in SIM.items():
    print("  %-9s LBA %d    %d block(s)" % (k, PART_FIRST + o, c))
print("  opensbi slot holds: addi x29,x0,0x6C5 ; ecall  (marker 0x6c5)")
