#!/usr/bin/env python3
# Board-2 load verification helper.
#   mode gen    : emit gdb 'dump binary memory' lines for the readback regions
#   mode verify : cmp each readback file against the exact source byte-range; PASS/FAIL
import sys, os

IMG = "/home/ali/yocto-riscv/concordia-boot/img"
DUMP = "/tmp/b2_verify"
FW   = (f"{IMG}/fw_jump.bin",              0x80000000)
# 2026-09-28: honour KERN_IMG, exactly as chunked_load_board2.sh does. This filename was
# HARDCODED, so verifying any non-default image compared DRAM against the wrong file and
# always reported LOAD_VERIFY_FAIL -- a false alarm that discredits a real safety net.
IMGF = (f"{IMG}/" + os.environ.get("KERN_IMG", "Image-initramfs-my-soc.bin"), 0x80200000)
DTB  = (f"{IMG}/my-soc-custom.dtb",        0x87F00000)

R = 512 * 1024          # Image sample region size
NREG = 16               # number of Image samples (incl. first + last)

def regions():
    """Return list of (tag, srcfile, src_off, load_addr, length)."""
    out = []
    # full fw_jump
    sz = os.path.getsize(FW[0]);  out.append(("fw", FW[0], 0, FW[1], sz))
    # full dtb
    sz = os.path.getsize(DTB[0]); out.append(("dtb", DTB[0], 0, DTB[1], sz))
    # dense Image samples
    S = os.path.getsize(IMGF[0]); base = IMGF[1]
    span = S - R
    for i in range(NREG):
        off = round(i * span / (NREG - 1))
        out.append((f"img{i:02d}", IMGF[0], off, base + off, R))
    return out

def main():
    mode = sys.argv[1]
    os.makedirs(DUMP, exist_ok=True)
    regs = regions()
    if mode == "gen":
        lines = []
        for tag, _src, _soff, addr, length in regs:
            lines.append(f"dump binary memory {DUMP}/{tag}.bin {hex(addr)} {hex(addr+length)}")
        sys.stdout.write("\n".join(lines) + "\n")
    elif mode == "verify":
        fails = 0
        for tag, src, soff, addr, length in regs:
            rb = f"{DUMP}/{tag}.bin"
            with open(src, "rb") as f:
                f.seek(soff); want = f.read(length)
            try:
                with open(rb, "rb") as f:
                    got = f.read()
            except FileNotFoundError:
                print(f"FAIL {tag}: readback file missing {rb}"); fails += 1; continue
            if got == want:
                print(f"OK   {tag}: {length}B @ {hex(addr)}")
            else:
                # locate first diff
                n = min(len(got), len(want)); d = -1
                for j in range(n):
                    if got[j] != want[j]:
                        d = j; break
                print(f"FAIL {tag}: {hex(addr)} len want={len(want)} got={len(got)} first_diff_off={d}")
                fails += 1
        print(f"VERIFY_RESULT: {'PASS' if fails == 0 else 'FAIL'} ({fails} region(s) bad)")
        sys.exit(1 if fails else 0)

if __name__ == "__main__":
    main()
