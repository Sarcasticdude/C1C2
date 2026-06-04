#!/usr/bin/env bash
# ============================================================================
# run_bscan_sweep.sh — onboard-JTAG (USE_FPGA_JTAG) bitstream build, parallel
# implementation-directive sweep ("use max cores").
#
#   1. Synthesize ONCE  (run_synthesis_y2.tcl, ONBOARD_JTAG=1 -> synth dcp).
#   2. Fan out N implementation strategies in parallel from that synth dcp,
#      each Vivado run capped at 8 threads (the 2018.2 limit), each writing to
#      its own sweep/<strat>/ dir + a DONE file with WNS/WHS.
#   3. Take the FIRST strategy that closes timing (WNS>=0 && WHS>=0) and built
#      a bitstream; copy it to the canonical path and stop the rest.
#      If none close, fall back to the best-WNS strategy that produced a bit.
#
# Detached background driver — safe to run with run_in_background.
# ============================================================================
set -u
PROJ=/mnt/storage/hammad/Concordia-2_imac_cdc
OUT=$PROJ/src/vivado_synth_output_a7100t
SWEEP=$OUT/sweep
LOGS=$PROJ/bscan_build_logs
TOP=soc_top_synth_wrapper
CANON=$OUT/${TOP}_y2.bit
VIVADO=$(command -v vivado)

mkdir -p "$LOGS" "$SWEEP"
cd "$PROJ"

echo "[sweep] $(date) — synthesis (ONBOARD_JTAG=1) starting"
rm -rf "$SWEEP"/*
"$VIVADO" -mode batch -nojournal -log "$LOGS/sweep_synth.log" \
          -source run_synthesis_y2.tcl > "$LOGS/sweep_synth.console" 2>&1
if [ ! -f "$OUT/${TOP}_synth.dcp" ]; then
    echo "[sweep] SYNTH FAILED — see $LOGS/sweep_synth.console"; exit 1
fi
echo "[sweep] $(date) — synthesis done; launching parallel impl strategies"

# strat   opt              place    physopt           route    postphysopt
STRATS=(
  "known_good RuntimeOptimized Default AggressiveExplore Default AggressiveExplore"
  "explore    Explore          Explore AggressiveExplore Explore none"
  "balanced   RuntimeOptimized Default Explore           Default none"
  "fast       RuntimeOptimized Default none              Default none"
)

for s in "${STRATS[@]}"; do
    set -- $s
    name=$1
    echo "[sweep] launching strategy: $name ($2 $3 $4 $5 $6)"
    setsid "$VIVADO" -mode batch -nojournal -log "$LOGS/sweep_${name}.log" \
           -source run_impl_y2_sweep.tcl \
           -tclargs "$name" "$2" "$3" "$4" "$5" "$6" \
           > "$LOGS/sweep_${name}.console" 2>&1 &
done

names=(known_good explore balanced fast)
winner=""
DEADLINE=$(( $(date +%s) + 180*60 ))   # 3-hour cap

while :; do
    sleep 30
    done_cnt=0
    for n in "${names[@]}"; do
        d="$SWEEP/$n/DONE"
        [ -f "$d" ] && done_cnt=$((done_cnt+1)) || continue
        read -r wns whs bitok < "$d"
        pass=$(awk -v w="$wns" -v h="$whs" -v b="$bitok" \
               'BEGIN{print (w+0>=0 && h+0>=0 && b==1) ? "1":"0"}')
        if [ "$pass" = "1" ]; then winner="$n"; break; fi
    done
    [ -n "$winner" ] && break
    running=$(pgrep -fc "run_impl_y2_sweep.tcl" || echo 0)
    if [ "$done_cnt" -ge "${#names[@]}" ] || [ "$running" -eq 0 ]; then break; fi
    if [ "$(date +%s)" -ge "$DEADLINE" ]; then echo "[sweep] TIMEOUT"; break; fi
done

# Stop any still-running strategies.
pkill -9 -f "run_impl_y2_sweep.tcl" 2>/dev/null || true
sleep 2

if [ -z "$winner" ]; then
    # No clean close — pick best WNS among strategies that produced a bit.
    best=""; bestw="-9999"
    for n in "${names[@]}"; do
        d="$SWEEP/$n/DONE"; [ -f "$d" ] || continue
        read -r wns whs bitok < "$d"
        [ "$bitok" = "1" ] || continue
        better=$(awk -v a="$wns" -v b="$bestw" 'BEGIN{print (a+0>b+0)?"1":"0"}')
        [ "$better" = "1" ] && { best="$n"; bestw="$wns"; }
    done
    if [ -n "$best" ]; then
        winner="$best"
        echo "[sweep] no strategy met timing; best WNS=$bestw -> '$winner' (REVIEW timing before HW use)"
    else
        echo "[sweep] FAILED — no strategy produced a bitstream. See $LOGS/sweep_*.console"; exit 2
    fi
fi

cp -f "$SWEEP/$winner/${TOP}.bit" "$CANON"
read -r wns whs bitok < "$SWEEP/$winner/DONE"
echo "============================================================"
echo "[sweep] WINNER: $winner   WNS=$wns ns  WHS=$whs ns"
echo "[sweep] bitstream -> $CANON"
echo "[sweep] reports   -> $SWEEP/$winner/{timing_summary,drc}.rpt"
echo "[sweep] $(date) — done"
echo "============================================================"
