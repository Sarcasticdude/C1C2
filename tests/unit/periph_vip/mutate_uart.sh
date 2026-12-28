#!/usr/bin/env bash
# Mutation check of the UART pin models (docs/PERIPHERAL_VERIFICATION.md §8a, check 4):
# every mutant is a classic UART modelling mistake; tb_uart_vip must FAIL on each one.
set -uo pipefail
cd "$(dirname "$0")"
ROOT=../../..; VIP=$ROOT/src/tb/periph_vip
[ -f uart_golden.txt ] || python3 $ROOT/scripts/vip_golden/uart_golden.py 1 > uart_golden.txt
mkdir -p mut
declare -a M=(
 "drv|MSB first|s/q.push_back(b\[i\]); q.push_back(b\[i\]);/q.push_back(b[nbits-1-i]); q.push_back(b[nbits-1-i]);/"
 "drv|odd/even parity swapped|s/else        par = lcr\[4\] ? (ones % 2 == 1) : (ones % 2 == 0);/else        par = lcr[4] ? (ones % 2 == 0) : (ones % 2 == 1);/"
 "drv|stick parity inverted|s/if (lcr\[5\]) par = ~lcr\[4\];/if (lcr[5]) par = lcr[4];/"
 "drv|1.5 stop bits sent as 2|s/if (nbits != 5) q.push_back(1'b1);/q.push_back(1'b1);/"
 "drv|one data bit short|s/int unsigned nbits = 5 + lcr\[1:0\];/int unsigned nbits = 4 + lcr[1:0];/"
 "drv|half bit 7*DL clocks|s/real h = 8.0 \* dl/real h = 7.0 * dl/"
 "drv|framing inject ignored|s/if (inject == 2) begin q.push_back(1'b0); q.push_back(1'b0); end/if (0) begin end/"
 "mon|samples at the edge, not mid-bit|s/wait_clk(bitc \/ 2 - 1);/wait_clk(0);/"
 "mon|parity error never reported|s/pe    <= lcr\[3\] \&\& !all_zero \&\& (par_got != par_exp);/pe    <= 1'b0;/"
 "mon|framing error inverted|s/fe    <= !stop;/fe    <= stop;/"
 "mon|break never detected|s/bi    <= all_zero;/bi    <= 1'b0;/"
 "mon|MSB first|s/s = line; d\[i\] = s; ones += s;/s = line; d[nbits-1-i] = s; ones += s;/"
)
caught=0; total=0
for m in "${M[@]}"; do
  IFS='|' read -r which name expr <<< "$m"; total=$((total+1))
  cp $VIP/uart_pin_drv.sv mut/drv.sv; cp $VIP/uart_pin_mon.sv mut/mon.sv
  f=mut/$which.sv; sed -i "$expr" $f
  if cmp -s $f $VIP/uart_pin_$( [ $which = drv ] && echo drv || echo mon ).sv; then
    echo "  [$which] $name: MUTATION NOT APPLIED"; continue; fi
  rm -rf mut/obj
  verilator --binary --timing --timescale 1ns/1ps -Wno-fatal -Wno-lint -Wno-style -j 8 --top-module tb_uart_vip \
      -Mdir mut/obj -o Vtb mut/drv.sv mut/mon.sv tb_uart_vip.sv > mut/build.log 2>&1 || { echo "  [$which] $name: build failed"; continue; }
  out=$(timeout 300 ./mut/obj/Vtb +golden=uart_golden.txt 2>&1); rc=$?
  if echo "$out" | grep -q "UART_VIP: PASS"; then echo "  [$which] $name: SURVIVED (test too weak)"
  elif echo "$out" | grep -q "UART_VIP ERROR"; then caught=$((caught+1)); echo "  [$which] $name: caught ($(echo "$out" | grep -m1 'UART_VIP ERROR' | cut -c16-110))"
  else echo "  [$which] $name: INCONCLUSIVE (rc=$rc: hang/crash, no check fired) -- replace this mutant"; fi
done
echo "UART mutants caught: $caught/$total"
[ $caught = $total ]
