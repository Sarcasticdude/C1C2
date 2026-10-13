#!/bin/bash
# Run the same benchmark images on several PREBUILT simulation models and compare cycles.
#
#   perf_compare.sh <outdir> <obj_dir_A> [<obj_dir_B> ...] -- <image.bin> [...]
#
# Never builds: each model must exist in src/<obj_dir> (build it with build_sim.sh, which records the
# configuration key in config.key). bench/host/run_sim.sh is not used because it rebuilds its model
# in place when sources are newer, which would silently replace a baseline model with current RTL.
# Per run: <outdir>/<model>/<image>.sim.log and .json (bench/host/parse_pmu.py), plus
# <outdir>/manifest.txt (model keys, image sha256, repo state) and <outdir>/summary.txt.
set -uo pipefail
. "$(dirname "$0")/env.sh"
OUT=$(mkdir -p "$1" && readlink -f "$1"); shift
MODELS=(); while [ $# -gt 0 ] && [ "$1" != "--" ]; do MODELS+=("$1"); shift; done; shift
IMAGES=("$@")
JOBS=${JOBS:-4}
{
  echo "date: $(date -Iseconds)"
  echo "repo: $(git -C "$REPO" rev-parse HEAD) dirty=$(git -C "$REPO" status --porcelain -- src | wc -l)"
  for m in "${MODELS[@]}"; do
    [ -x "$SIM_BUILD/$m/Vtb_mig_top" ] || { echo "missing model $m" >&2; exit 2; }
    echo "model: $m key=$(cat "$SIM_BUILD/$m/config.key" 2>/dev/null || echo none) built=$(stat -c %y "$SIM_BUILD/$m/Vtb_mig_top" | cut -c1-19)"
  done
  for i in "${IMAGES[@]}"; do echo "image: $(basename "$i" .bin) sha256=$(sha256sum "$i" | cut -c1-64)"; done
} > "$OUT/manifest.txt" || exit 2

one() {   # <model> <image>
  local m=$1 img; img=$(readlink -f "$2"); local n; n=$(basename "$img" .bin)
  mkdir -p "$OUT/$m"
  (cd "$REPO/src" && "$SIM_BUILD/$m/Vtb_mig_top" +act_bin="$img" +sim_timeout=${SIM_TIMEOUT:-8000000000} \
      > "$OUT/$m/$n.sim.log" 2>&1)
  python3 "$REPO/bench/host/parse_pmu.py" "$OUT/$m/$n.sim.log" --json "$OUT/$m/$n.json" > "$OUT/$m/$n.pmu.txt" 2>&1
}
export -f one; export OUT REPO
for m in "${MODELS[@]}"; do for i in "${IMAGES[@]}"; do echo "$m $i"; done; done |
  xargs -P "$JOBS" -n 2 bash -c 'one "$0" "$1"'
python3 "$(dirname "$0")/perf_summary.py" "$OUT" "${MODELS[@]}" > "$OUT/summary.txt"
cat "$OUT/summary.txt"
