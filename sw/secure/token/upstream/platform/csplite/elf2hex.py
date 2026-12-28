#!/usr/bin/env python3
"""Extract one address window of an ELF as a word-per-line $readmemh file.

Usage: elf2hex.py <elf> <base> <size> <out.hex>
Little-endian 32-bit words, one per line, covering [base, base+size).
"""
import subprocess, sys, tempfile, os

def main():
    elf, base, size, out = sys.argv[1], int(sys.argv[2], 0), int(sys.argv[3], 0), sys.argv[4]
    mem = {}
    with tempfile.TemporaryDirectory() as d:
        vh = os.path.join(d, "img.vh")
        subprocess.run(["riscv32-unknown-elf-objcopy", "-O", "verilog", elf, vh], check=True)
        addr = 0
        for line in open(vh):
            line = line.strip()
            if not line:
                continue
            if line.startswith("@"):
                addr = int(line[1:], 16)
                continue
            for b in line.split():
                mem[addr] = int(b, 16)
                addr += 1
    with open(out, "w") as f:
        for a in range(base, base + size, 4):
            w = sum(mem.get(a + i, 0) << (8 * i) for i in range(4))
            f.write(f"{w:08X}\n")

if __name__ == "__main__":
    main()
