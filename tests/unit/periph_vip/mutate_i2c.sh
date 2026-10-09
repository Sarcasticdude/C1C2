#!/usr/bin/env bash
# Mutation check of the I2C models (docs/PERIPHERAL_VERIFICATION.md §8a check 4).
set -uo pipefail
cd "$(dirname "$0")"
ROOT=../../..; VIP=$ROOT/src/tb/periph_vip
[ -f i2c_golden.txt ] || python3 $ROOT/scripts/vip_golden/i2c_golden.py > i2c_golden.txt
mkdir -p mut
declare -a M=(
 "mon|START and STOP swapped|s/if (scl \&\& scl_q \&\& sda_q \&\& !sda) begin              \/\/ START \/ Sr/if (scl \&\& scl_q \&\& !sda_q \&\& sda) begin/;s/end else if (scl \&\& scl_q \&\& !sda_q \&\& sda) begin     \/\/ STOP/end else if (scl \&\& scl_q \&\& sda_q \&\& !sda) begin/"
 "mon|samples on the falling edge|s/end else if (scl \&\& !scl_q) begin   /end else if (!scl \&\& scl_q) begin   /"
 "mon|ACK polarity inverted|s/ev_byte  <= sh\[7:0\]; ev_ack <= sda;/ev_byte  <= sh[7:0]; ev_ack <= !sda;/"
 "mon|direction not tracked|s/ev_rd    <= first ? 1'b0 : rd;/ev_rd    <= 1'b0;/"
 "vip|ACKs any address|s/ADR: if (sh\[7:1\] == ADDR) begin/ADR: if (1) begin/"
 "vip|read data LSB first|s/pull <= ~tx\[7 - nbit\];/pull <= ~tx[nbit];/"
 "vip|no pointer increment on write|s/WR:  begin mem\[ptr\] <= sh; ptr <= ptr + 8'd1;/WR:  begin mem[ptr] <= sh;/"
 "vip|does not release after master NACK|s/if (st == RD \&\& sda) st <= IGNORE;/if (0) st <= IGNORE;/"
)
caught=0; total=0
for m in "${M[@]}"; do
  IFS='|' read -r which name expr <<< "$m"; total=$((total+1))
  cp $VIP/i2c_bus_mon.sv mut/mon.sv; cp $VIP/i2c_slave_vip.sv mut/vip.sv
  sed -i "$expr" mut/$which.sv
  orig=$VIP/i2c_bus_mon.sv; [ $which = vip ] && orig=$VIP/i2c_slave_vip.sv
  if cmp -s mut/$which.sv $orig; then echo "  [$which] $name: MUTATION NOT APPLIED"; continue; fi
  rm -rf mut/obj
  verilator --binary --timing --timescale 1ns/1ps -Wno-fatal -Wno-lint -Wno-style -j 8 --top-module tb_i2c_vip \
      -Mdir mut/obj -o Vtb mut/mon.sv mut/vip.sv $VIP/oc_i2c_slave_model.v tb_i2c_vip.sv > mut/build.log 2>&1 || { echo "  [$which] $name: build failed"; continue; }
  out=$(timeout 300 ./mut/obj/Vtb +golden=i2c_golden.txt 2>&1); rc=$?
  if echo "$out" | grep -q "I2C_VIP: PASS"; then echo "  [$which] $name: SURVIVED (test too weak)"
  elif echo "$out" | grep -q "I2C_VIP ERROR"; then caught=$((caught+1)); echo "  [$which] $name: caught ($(echo "$out" | grep -m1 'I2C_VIP ERROR' | cut -c16-110))"
  else echo "  [$which] $name: INCONCLUSIVE (rc=$rc: hang/crash, no check fired) -- replace this mutant"; fi
done
echo "I2C mutants caught: $caught/$total"
[ $caught = $total ]
