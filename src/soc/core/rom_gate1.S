# Gate 1 - boot ROM fetch path smoke test.
# Runs at the reset PC 0xFFFFF000. No memory constants, no strings.
    .section .text
    .option norvc
    .globl _start
_start:
    addi  x18, x0, 0x111        # marker 1: we fetched from ROM
    addi  x19, x0, 0x222        # marker 2: sequential fetch works
    lui   x20, 0x20000          # x20 = 0x20000000
    addi  x20, x20, 0x104       # x20 = RGPIO_OUT
    lui   x21, 0x8              # x21 = 0x8000 = 1<<15  -> LED15 on silicon
    sw    x21, 0(x20)           # store from ROM-fetched code
    addi  x22, x0, 0x333        # marker 3: survived the store
    ecall                       # TB terminates on ecall

# Build (from src/):
#   AS=/opt/riscv/bin/riscv64-unknown-linux-gnu-as
#   OC=/opt/riscv/bin/riscv64-unknown-linux-gnu-objcopy
#   $AS -march=rv64imac -mabi=lp64 -o /tmp/g1.o soc/core/rom_gate1.S
#   $OC -O binary /tmp/g1.o /tmp/g1.bin
#   python3 -c "import struct;d=open('/tmp/g1.bin','rb').read();open('soc/core/rom.mem','w').write('\n'.join('%08x'%struct.unpack_from('<I',d,i)[0] for i in range(0,len(d),4))+'\n')"
#
# rom.mem must be BARE hex (no 0x prefix) -- $readmemh treats 'x' as an unknown digit.
# .option norvc is required: the ROM is word-indexed (addr[11:2]), compressed
# instructions would misalign it.
#
# Result 2026-09-29: FAILED with an instruction access fault at 0xFFFFF000.
# See docs/BOOTROM_GATE1_RESULT.md -- the core does not read the boot ROM port.
