#!/bin/bash
# Proves the disk-image SD card model (model/sd_card_native_model.sv). Usage: run_card_model.sh <sim_disk.hex>
# Runs each case; "fastid" must END in the model's $fatal (identification clock too fast).
set -e
cd "$(dirname "$0")"
DISK=$(readlink -f "$1")
S=../../../src/soc
M=../model
verilator --binary --timing -j 8 -Wno-fatal -Wno-lint -Wno-style -Wno-TIMESCALEMOD -Wno-MULTIDRIVEN \
  --top-module tb_card_model -I$M --Mdir obj_cm \
  $S/dma/dma_lite_bridge.sv $S/sdcard/litesdcard_core.v $S/sdcard/sdcard_wrap.sv \
  $M/sd_common.v $M/sd_phy.v $M/sd_link.v $M/sd_card_native_model.sv tb_card_model.sv -o Vtbm > build_cm.log 2>&1 \
  || { tail -30 build_cm.log; exit 1; }
fail=0
run() { local c=$1; shift; ./obj_cm/Vtbm +sd_disk=$DISK +case=$c "$@" > cm_$c.log 2>&1 || true; }
for c in read:+sd_id_clock_check busy:+sd_acmd41_busy=5 crc:+sd_crc_flip_lba=1 powerup:+sd_powerup_us=3000 inquiry; do
  n=${c%%:*}; a=${c#*:}; [ "$a" = "$c" ] && a=""
  run $n $a
  if grep -q "TBM PASS" cm_$n.log; then echo "card-model $n PASS"; else echo "card-model $n FAIL"; fail=1; fi
done
run fastid +sd_id_clock_check
if grep -q "identification (max 400 kHz)" cm_fastid.log; then echo "card-model fastid PASS (caught)"; else echo "card-model fastid FAIL"; fail=1; fi
exit $fail
