#!/bin/bash
# C1C2 on the whole SoC, in the Concordia-2 simulation (src/tb/tb_mig_top.sv, Verilator):
# the application core runs the tests in tests/directed/c1c2 (PASS = ecall with
# a0 = 0x600D600D and s4 = 0, as for the other directed tests; s5 = which checks failed),
# the secure core the firmware of verif/secure/fw/tests named in <test>.fw (default mbxsvc;
# "token" = the PKCS#11 token of sw/secure/token; "secboot" = the two-stage secure boot:
# the boot ROM of sw/secure/boot in the secure core's ROM, its TCMs empty, and a simulated
# SD card with the signed FSBL, the signed manifest and the test itself as the application
# core's image, while a program that fails at once is preloaded at the reset address).
#   ./run_soc.sh [test ...]     default: every tests/directed/c1c2/*.bin
#   REBUILD=1                   rebuild the simulator (otherwise only when missing)
#   SECBOOT_FLIP=<byte>         secboot: invert one bit of the card image at this byte offset
#                               (the test must then end without an ecall: nothing may run)
#   SIMDIR=<dir>                default: <repo>/../build/c1c2_soc
#   VERILATOR_DIR=<bin dir>     Verilator 5.028, the version the Concordia-2 flow uses
set -eu
HERE=$(cd "$(dirname "$0")" && pwd)
ROOT=$(cd "$HERE/../.." && pwd)
B=${SIMDIR:-$(readlink -m "$ROOT/../build/c1c2_soc")}
VERILATOR_DIR=${VERILATOR_DIR:-/mnt/storage/ali-tmp-work/verilator_build/bin}
JOBS=${JOBS:-16}
FWB=$B/fw
mkdir -p "$FWB" "$B/obj"

# the simulator reads the secure core's images from $FWB when a run starts; the firmware of
# each test is copied there before its run
fw_for() { cat "$ROOT/tests/directed/c1c2/$1.fw" 2>/dev/null || echo mbxsvc; }
make -s -C "$ROOT/tests/directed/c1c2"

SIM=$B/obj/Vtb_mig_top
if [ -n "${REBUILD:-}" ] || [ ! -x "$SIM" ]; then
  echo "[run_soc] building the simulator ($(date '+%T'))"
  (cd "$ROOT/src" && PATH=$VERILATOR_DIR:$PATH verilator --binary --timing --assert -j "$JOBS" -Wno-fatal -O3 \
      --top-module tb_mig_top -f filelist_c1c2.f \
      "+define+C1V2_ROM_HEX=\"$FWB/c1_rom.hex\"" "+define+C1V2_IMEM_HEX=\"$FWB/c1_imem.hex\"" \
      "+define+C1V2_DMEM_HEX=\"$FWB/c1_dmem.hex\"" \
      -o Vtb_mig_top --Mdir "$B/obj" > "$B/build.log" 2>&1) \
    || { echo "[run_soc] BUILD FAILED, see $B/build.log"; grep -m12 -A6 '%Error' "$B/build.log"; exit 1; }
  echo "[run_soc] built ($(date '+%T')), $(grep -c '%Warning' "$B/build.log") warnings"
fi

TESTS=${*:-$(cd "$ROOT/tests/directed/c1c2" && ls m*.bin | sed 's/\.bin$//')}
rc=0
for t in $TESTS; do
  W=$B/run_$t; mkdir -p "$W"
  fw=$(fw_for "$t")
  preload=$ROOT/tests/directed/c1c2/$t.bin; extra=
  if [ "$fw" = token ]; then      # the PKCS#11 token, sw/secure/token (console divisor 1 for the bench)
    make -s -C "$ROOT/sw/secure/token" OUT="$B/fw_$fw" UART_DIV=1 > "$B/fw_$fw.log" 2>&1 \
      || { echo "$t: token firmware build failed, see $B/fw_$fw.log"; rc=1; continue; }
  elif [ "$fw" = secboot ]; then
    { make -s -C "$ROOT/sw/secure/boot" rom OUT="$B/fw_$fw" UART_DIV=1 ROM_UART_BOOT=0 EXTRA_CFLAGS=-DC1SD_SIM_FAST_ID &&
      make -s -C "$ROOT/sw/secure/token" fsbl OUT="$B/fw_$fw" UART_DIV=1 EXTRA_CFLAGS=-DC1SD_SIM_FAST_ID &&
      python3 -c "open('$W/second.bin','wb').write(bytes((i*7+3)&255 for i in range(700)))" &&
      python3 "$ROOT/sw/secure/boot/mkc1c2sd.py" --fsbl "$B/fw_$fw/fsbl.cxb" --bootsign "$B/fw_$fw/cx_bootsign" \
          --image "$ROOT/tests/directed/c1c2/$t.bin:400:0x80000000" --image "$W/second.bin:440:0x87F00000" \
          --disk 512 --hex "$W/sim_disk.hex" ${SECBOOT_FLIP:+--flip $SECBOOT_FLIP}; } > "$B/fw_$fw.log" 2>&1 \
      || { echo "$t: secure boot images failed to build, see $B/fw_$fw.log"; rc=1; continue; }
    preload=$ROOT/tests/directed/c1c2/secboot_decoy.bin
    extra="+sd_disk=$W/sim_disk.hex"
  else
    make -s -C "$ROOT/verif/secure/fw" TEST="$fw" OUT="$B/fw_$fw"
  fi
  cp "$B/fw_$fw"/c1_rom.hex "$B/fw_$fw"/c1_imem.hex "$B/fw_$fw"/c1_dmem.hex "$FWB/"
  # the testbench reads tb/*.hex relative to src/
  (cd "$ROOT/src" && timeout ${WALL:-3600} stdbuf -oL "$SIM" +verilator+error+limit+100000 \
      "+act_bin=$preload" +sim_timeout=${SIM_TIMEOUT:-200000000} $extra ${SIM_ARGS:-} \
      > "$W/sim.log" 2>&1) || true
  a0=$(grep -aoE 'reg_file\[0?10\] = 0x[0-9a-fA-F]+' "$W/sim.log" | tail -1 | sed 's/.*= //' || true)
  s4=$(grep -aoE 'reg_file\[0?20\] = 0x[0-9a-fA-F]+' "$W/sim.log" | tail -1 | sed 's/.*= //' || true)
  if ! grep -aq 'Test ECALL detected' "$W/sim.log"; then
    echo "$t: TIMEOUT, no ecall (see $W/sim.log)"; rc=1
  elif [ "$((a0))" = "$((0x600D600D))" ] && [ "$((s4))" = 0 ]; then
    echo "$t: PASS (secure core: $fw)"
  else
    s5=$(grep -aoE 'reg_file\[0?21\] = 0x[0-9a-fA-F]+' "$W/sim.log" | tail -1 | sed 's/.*= //' || true)
    echo "$t: FAIL a0=$a0 failed checks s4=$s4 map s5=$s5 (secure core: $fw; see $W/sim.log)"; rc=1
  fi
  grep -aE '^\[C1C2\]|\[UART\]' "$W/sim.log" | head -${LINES_SHOWN:-10}
done
exit $rc
