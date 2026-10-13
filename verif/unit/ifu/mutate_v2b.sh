#!/bin/bash
# Negative controls for the step-3 rules (FETCH_V2_SPEC §4.7): each mutant plants one rule violation in
# a copy of ifu_v2b; the real-cache unit testbench must catch it.   mutate_v2b.sh [seeds, default 4]
set -uo pipefail
. "$(dirname "$0")/../../env.sh"
N=${1:-4}; S=$REPO/src/soc/core; K=$S/cvw_cache; M=${UNIT_BUILD:-/tmp/claude-1000}/v2b_mut; mkdir -p $M
F="ahbcacheinterface binencoder buscachefsm cachefsm cacheLRU cache cacheway cvw_ahb_to_memout decoder flopenl flopenr flopen flop mux or_rows priorityonehot ram1p1rwbe ram1p1rwe subcachelineread swbytemask"
declare -A MUT=(
 [abandon_on_kill]="s/                if (redirect_any) begin c_killed <= 1'b1; c_fik <= c_fik | fenceiM; end/                if (redirect_any) c_v <= 1'b0;/"
 [no_f2_inval]='s/    wire inval_next = c_done \& ((c_killed \& c_fik) | c_err);/    wire inval_next = c_done \& (c_killed \& c_fik);/'
 [pmp_late]='s/    wire c_pmp_e  = c_first ? immu_pmp_af : c_pmp; /    wire c_pmp_e  = immu_pmp_af; /'
 [no_f8_gate]='s/    wire c_rw     = c_v \& ~c_pf \& ~c_pma; /    wire c_rw     = c_v; /'
 [f2_redirect]='s/        else          inval_q <= inval_next; /        else          inval_q <= ~redirect_any \& inval_next; /'
 [no_fencei_barrier]='s/    wire barrier = fenceiM | fencei_busy | sfencevmaM | satp_wr_mem;/    wire barrier = fenceiM | sfencevmaM | satp_wr_mem;/'
 [no_fik_inval]='s/    wire inval_next = c_done \& ((c_killed \& c_fik) | c_err);/    wire inval_next = c_done \& c_err;/'
 [halt_ignored]='s/    wire want     = core_running \& ~core_halted \& /    wire want     = core_running \& /'
 [commit_in_stall]='s/ \& ~wk_valid \& ~icache_cstall \& ~inval_next/ \& ~wk_valid \& ~inval_next/'
)
run() { local m=$1
  sed "${MUT[$m]}" $S/ifu/ifu_v2b.sv > $M/ifu_v2b_$m.sv
  if cmp -s $S/ifu/ifu_v2b.sv $M/ifu_v2b_$m.sv; then echo "$m: NOT APPLIED"; return; fi
  PATH=$VERILATOR_DIR:$PATH verilator --binary --timing --assert -j 4 -Wno-fatal -Wno-TIMESCALEMOD -Wno-WIDTH --top-module tb_ifu_v2b \
    $S/lib.sv $S/decompressor.sv $(for f in $F; do echo "$K/$f.sv"; done) $M/ifu_v2b_$m.sv "$VERIF/unit/ifu/tb_ifu_v2b.sv" \
    -o tb --Mdir $M/obj_$m > $M/$m.build.log 2>&1 || { echo "$m: BUILD FAIL"; return; }
  local k=0 first=""; for sd in $(seq 1 $N); do
    r=$($M/obj_$m/tb +seed=$sd +cycles=50000 +busrate=40 2>&1 | grep -aE "^PASS|Fatal|Error|ifu_v2b:" | head -1)
    echo "$r" | grep -q "^PASS" || k=$((k+1)); [ -z "$first" ] && first="$r"; done
  echo "$m: caught in $k/$N seeds  [$(echo "$first" | cut -c1-120)]"; }
for m in "${!MUT[@]}"; do run $m & done; wait
