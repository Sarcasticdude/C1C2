#!/bin/bash
# Mutation check for the ifu_v2b formal harness: each mutant plants one bug in a copy of the RTL;
# the harness must catch it (BMC finds a failing trace). A surviving mutant marks a property gap.
# Usage: mutate.sh [depth]   (needs OSS CAD Suite: sby, yosys-slang, bitwuzla on PATH)
set -u
cd "$(dirname "$0")"
DEPTH=${1:-20}
RTL=../../../src/soc/core/ifu/ifu_v2b.sv
OUT=mutants; rm -rf $OUT; mkdir -p $OUT
# name # sed expression (applied to the RTL copy) # what the bug is   ('#' separates: no expression contains it)
MUTANTS=(
 "credit#s/    wire credit   = (int'(q_occ) + int'(c_v)) < DEPTH;/    wire credit   = (int'(q_occ) + int'(c_v)) <= DEPTH;/#queue credit off by one"
 "cursor_rvc#s/if (transfer) cursor <= t_pc_next;/if (transfer) cursor <= t_pc + 64'd4;/#cursor ignores compressed length"
 "straddle_off#s/T_STRADDLE: off <= 1'b1;/T_STRADDLE: off <= 1'b0;/#straddle forgets the used low parcel"
 "fva_step#s/if (commit) begin fva <= fva + 64'd4;/if (commit) begin fva <= fva + 64'd8;/#fetch address skips a word"
 "half_redirect#s/fva_half <= redir_target\[1\];/fva_half <= 1'b0;/#redirect to a half-word starts at the word"
 "fault_done#s/if (transfer & ((tk == T_FAULT_H) | (tk == T_FAULT_N))) fault_done <= 1'b1;/if (1'b0) fault_done <= 1'b1;/#keeps delivering after a fault"
 "xret_wait#s/ \& ~xret_wait_q \& ~fault_stop$/ \& ~fault_stop/#fetch before the xRET retires"
 "deliver_killed#s/    wire c_push   = c_done \& ~c_killed \& ~redirect_any;/    wire c_push   = c_done \& ~redirect_any;/#deliver a killed (stale-path) word"
 "commit_in_stall#s/ \& ~wk_valid \& ~icache_cstall \& ~inval_next/ \& ~wk_valid \& ~inval_next/#C replaced while the cache stalls (S7)"
 "abandon_on_kill#s/                if (redirect_any) begin c_killed <= 1'b1; c_fik <= c_fik | fenceiM; end/                if (redirect_any) c_v <= 1'b0;/#access abandoned on a redirect (S5)"
 "f2_redirect#s/else          inval_q <= inval_next;/else          inval_q <= ~redirect_any \& inval_next;/#F2 invalidate dropped under a redirect (Codex B1)"
 "no_f8_gate#s/    wire c_rw     = c_v \& ~c_pf \& ~c_pma; /    wire c_rw     = c_v; /#cache access for a non-executable translation (F8)"
)
run() {
  local name=$1 expr=$2 what=$3 d=$OUT/$1
  mkdir -p $d; sed "$expr" $RTL > $d/ifu_v2b.sv
  if cmp -s $RTL $d/ifu_v2b.sv; then echo "$name NOT-APPLIED ($what)"; return; fi
  sed -e "s|^../../../src/soc/core/ifu/ifu_v2b.sv|$PWD/$d/ifu_v2b.sv|" -e "s/^bmc: depth .*/bmc: depth $DEPTH/" \
      -e "s|^ifu_v2b_fv.sv|$PWD/ifu_v2b_fv.sv|" -e "s|^\.\./\.\./\.\./|$PWD/../../../|" ifu_v2b.sby > $d/m.sby
  (cd $d && sby -f m.sby bmc > sby.out 2>&1)
  if grep -q "DONE (FAIL" $d/sby.out; then
    echo "$name KILLED by $(grep -m1 -o 'failed assertion.*' $d/sby.out | sed 's/.* at //') ($what)"
  elif grep -q "DONE (PASS" $d/sby.out; then echo "$name SURVIVED ($what)"
  else echo "$name ERROR ($what): $(grep -m1 -i error $d/sby.out)"; fi
}
for m in "${MUTANTS[@]}"; do IFS='#' read -r n e w <<< "$m"; run "$n" "$e" "$w" & done; wait
