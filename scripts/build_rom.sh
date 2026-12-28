#!/bin/bash
# Build the boot ROM images (32-bit little-endian words, bare hex, one per line):
#   src/soc/core/rom.mem         <- rom_stage0.S         (SD card over SPI2)
#   src/soc/core/rom_native.mem  <- rom_stage0_native.S  (SD card native 4-bit, SDCARD_NATIVE)
#   src/soc/core/rom_native_sim.mem  same, fast identification clock: simulation only
#   src/soc/core/rom_jump.mem    <- rom_jump.S           (C1C2 secure boot: jump to what the secure core loaded)
# Extra arguments go to the native build, e.g. -DDIV_ID=510 for a 200 MHz core.
# Fails if an image exceeds the 1 KB ROM (256 words).
set -e
cd "$(dirname "$0")/../src/soc/core"
CC=${CC:-/opt/riscv/bin/riscv64-unknown-linux-gnu-gcc}
OC=${OC:-/opt/riscv/bin/riscv64-unknown-linux-gnu-objcopy}
T=$(mktemp -d)
build() {   # src out [cflags]
  local src=$1 out=$2; shift 2
  $CC -march=rv64imac_zicsr_zifencei -mabi=lp64 -nostdlib -c "$@" -o $T/r.o $src
  $OC -O binary -j .text $T/r.o $T/r.bin
  python3 -c "import struct,sys;d=open('$T/r.bin','rb').read();open('$out','w').write('\n'.join('%08x'%struct.unpack_from('<I',d,i)[0] for i in range(0,len(d),4))+'\n')"
  local n=$(wc -l < $out)
  echo "$out: $n / 256 words"
  [ $n -le 256 ] || { echo "*** $out does not fit the 1 KB boot ROM"; exit 1; }
}
build rom_stage0.S rom.mem
build rom_stage0_native.S rom_native.mem "$@"
# SIMULATION ONLY (never for a bitstream): identification at core_clk/8 instead of <= 400 kHz,
# so boot simulations finish in minutes. rom_native.mem itself is booted by sd_boot_native_real.
build rom_stage0_native.S rom_native_sim.mem -DDIV_ID=8
build rom_jump.S rom_jump.mem
rm -rf $T
