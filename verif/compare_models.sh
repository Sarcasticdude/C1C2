#!/bin/bash
# Cycle-identity check between two Verilator models (refactor gate).
#   compare_models.sh <outdir> <objA> <objB> <image.bin>...
# For each image: run both with +pmu_dump (per-cycle PMU dump, needs PMU_CYCLE_DUMP builds) and
# compare the dumps byte for byte, plus the simulation end time and the register dump.
set -uo pipefail
. "$(dirname "$0")/env.sh"
mkdir -p "${1:?outdir}"; OUT=$(readlink -f "$1"); A=$2; B=$3; shift 3
one() { img=$(readlink -f "$1"); n=$(basename "${img%.bin}")
  for m in "$A" "$B"; do d=$OUT/$n/$m; mkdir -p "$d"
    (cd "$d" && "$SIM_BUILD/$m/Vtb_mig_top" +act_bin="$img" +sim_timeout=${SIM_TIMEOUT:-8000000000} +pmu_dump=$d/dump > sim.log 2>&1); done
  da=$OUT/$n/$A; db=$OUT/$n/$B
  t_a=$(grep -a "finish at" "$da/sim.log" | tail -1 | awk '{print $5}'); t_b=$(grep -a "finish at" "$db/sim.log" | tail -1 | awk '{print $5}')
  r_a=$(grep -a "^reg_file" "$da/sim.log" | md5sum | cut -c1-8); r_b=$(grep -a "^reg_file" "$db/sim.log" | md5sum | cut -c1-8)
  if cmp -s "$da/dump" "$db/dump" && [ "$t_a" = "$t_b" ] && [ "$r_a" = "$r_b" ]; then
    echo "$n IDENTICAL dump=$(wc -l < "$da/dump")lines end=$t_a"
  else echo "$n DIFFERENT dump_cmp=$(cmp "$da/dump" "$db/dump" 2>&1 | head -1) end=$t_a/$t_b regs=$r_a/$r_b"; fi; }
export -f one; export OUT A B REPO
printf '%s\n' "$@" | xargs -P "$JOBS" -I{} bash -c 'one {}' | sort | tee "$OUT/summary.txt"
