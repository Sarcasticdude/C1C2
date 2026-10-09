#!/bin/bash
# run_lmbench.sh <tag>=<bitstream> [<tag>=<bitstream> ...]
#   For each bitstream: program + SD-boot + log in (boot_sd.sh LOGIN=1), type `lmb`, wait for
#   LMB_DONE, and write lmbench_<time>/<tag>.csv (kind,size,op,value). Needs the card's kernel
#   slot to hold linux/Image-console-noRSA-lmb.bin (make_image_lmbench.py) and 10 MHz images.
#   LMB_LIMIT_MIN (default 90): give up waiting for LMB_DONE after this many minutes.
set -u
ROOT=$(cd "$(dirname "$0")/.." && pwd); cd "$ROOT"
OUT=$ROOT/lmbench_$(date +%Y%m%d_%H%M%S); mkdir -p "$OUT"
for arg in "$@"; do
    tag=${arg%%=*}; bit=${arg#*=}
    echo "=== $tag: $bit"
    LOGIN=1 scripts/boot_sd.sh "$bit" "$OUT/$tag" || { echo "$tag: boot failed"; continue; }
    LOG=$OUT/$tag/console.log
    sleep 5; SLOW=0.25 board/axku5/slowtype.sh "lmb"
    t0=$(date +%s)
    until grep -aq "| LMB_DONE" "$LOG"; do
        [ $(( ($(date +%s) - t0) / 60 )) -ge "${LMB_LIMIT_MIN:-90}" ] && { echo "$tag: no LMB_DONE"; break; }
        sleep 15
    done
    python3 - "$LOG" "$OUT/$tag.csv" <<'PY'
import re, sys
rows = ["kind,size_mb,op,value"]
for l in open(sys.argv[1], errors="replace", newline="").read().split("\n"):
    m = re.search(r"\| BW (\S+) (\S+) ([0-9.]+) ([0-9.]+)", l)
    if m: rows.append("bw_MBps,%s,%s,%s" % (m.group(3), m.group(2), m.group(4)))
    m = re.search(r"\| LAT ([0-9.]+) ([0-9.]+)\s*$", l)
    if m: rows.append("lat_ns,%s,ld,%s" % (m.group(1), m.group(2)))
open(sys.argv[2], "w").write("\n".join(rows) + "\n")
print("%s: %d results" % (sys.argv[2], len(rows) - 1))
PY
done
echo "results: $OUT"
