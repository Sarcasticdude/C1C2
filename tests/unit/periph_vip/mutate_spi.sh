#!/usr/bin/env bash
# Mutation check of the SPI models (docs/PERIPHERAL_VERIFICATION.md §8a check 4).
set -uo pipefail
cd "$(dirname "$0")"
ROOT=../../..; VIP=$ROOT/src/tb/periph_vip
[ -f spi_golden.txt ] || python3 $ROOT/scripts/vip_golden/spi_golden.py > spi_golden.txt
mkdir -p mut
declare -a M=(
 "mon|latch on the wrong edge|s/wire latch_rise = (mode\[1\] == mode\[0\]);/wire latch_rise = (mode[1] != mode[0]);/"
 "mon|LSB first|s/mosi_b <= {sh_o\[6:0\], mosi};/mosi_b <= {mosi, sh_o[0], sh_o[1], sh_o[2], sh_o[3], sh_o[4], sh_o[5], sh_o[6]};/"
 "mon|period not measured|s/if (cyc - last_latch > per_max) per_max <= cyc - last_latch;/if (0) per_max <= 0;/"
 "mdl|launch on the latch edge|s/wire launch_rise = (mode\[1\] != mode\[0\]);/wire launch_rise = (mode[1] == mode[0]);/"
 "mdl|CPHA=0 bit 7 not presented first|s/if (mode\[0\] == 1'b0) begin pat = cur\[7\]; k = 1; end/if (0) begin end/"
 "mdl|loop is not a wire|s/assign miso = loop ? mosi : pat;/assign miso = loop ? ~mosi : pat;/"
 "mon|slave select ignored|s/if ((en \&\& !en_q) || ss_n) nbit <= 0;/if (en \&\& !en_q) nbit <= 0;/;s/if (en \&\& !ss_n \&\& sck != sck_q/if (en \&\& sck != sck_q/"
 "mdl|slave select ignored everywhere|s/wait (en \&\& !ss_n);/wait (en);/;s/while (en \&\& !ss_n) begin/while (en) begin/;s/if (!en || ss_n) break;/if (!en) break;/"
)
caught=0; total=0
for m in "${M[@]}"; do
  IFS='|' read -r which name expr <<< "$m"; total=$((total+1))
  cp $VIP/spi_pin_mon.sv mut/mon.sv; cp $VIP/spi_miso_model.sv mut/mdl.sv
  sed -i "$expr" mut/$which.sv
  orig=$VIP/spi_pin_mon.sv; [ $which = mdl ] && orig=$VIP/spi_miso_model.sv
  if cmp -s mut/$which.sv $orig; then echo "  [$which] $name: MUTATION NOT APPLIED"; continue; fi
  rm -rf mut/obj
  verilator --binary --timing --timescale 1ns/1ps -Wno-fatal -Wno-lint -Wno-style -j 8 --top-module tb_spi_vip \
      -Mdir mut/obj -o Vtb mut/mon.sv mut/mdl.sv tb_spi_vip.sv > mut/build.log 2>&1 || { echo "  [$which] $name: build failed"; continue; }
  out=$(timeout 300 ./mut/obj/Vtb +golden=spi_golden.txt 2>&1); rc=$?
  if echo "$out" | grep -q "SPI_VIP: PASS"; then echo "  [$which] $name: SURVIVED (test too weak)"
  elif echo "$out" | grep -q "SPI_VIP ERROR"; then caught=$((caught+1)); echo "  [$which] $name: caught ($(echo "$out" | grep -m1 'SPI_VIP ERROR' | cut -c16-110))"
  else echo "  [$which] $name: INCONCLUSIVE (rc=$rc: hang/crash, no check fired) -- replace this mutant"; fi
done
echo "SPI mutants caught: $caught/$total"
[ $caught = $total ]
