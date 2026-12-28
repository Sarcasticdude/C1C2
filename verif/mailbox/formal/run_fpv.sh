#!/bin/bash
# Formal proofs of the mailbox (Synopsys VC Formal): the core alone, then the
# two-port wrapper. Every assertion must be proven and every cover reached.
#   FPVDIR=<dir>   run directory (default: <repo>/../build/mailbox_fpv)
set -u
HERE=$(cd "$(dirname "$0")" && pwd)
ROOT=$(cd "$HERE/../../.." && pwd)
B=${FPVDIR:-$(readlink -m "$ROOT/../build/mailbox_fpv")}
rc=0
for t in core axil; do
  mkdir -p "$B/$t" && cd "$B/$t" && rm -f fpv_results.txt
  vcf -f "$HERE/fpv_$t.tcl" -batch > vcf.log 2>&1
  [ -s fpv_results.txt ] || { echo "$t: no result"; grep -m5 -A4 -E 'Error|error' vcf.log; rc=1; continue; }
  [ -n "${LIST:-}" ] && grep -E '^\s+\[ *[0-9]+\]' fpv_results.txt
  ok=$(grep -cE '^\s+\[ *[0-9]+\] +(proven|covered)' fpv_results.txt)
  # "constrained" lines are the assumptions and the reset constant, not goals
  all=$(grep -E '^\s+\[ *[0-9]+\] ' fpv_results.txt | grep -cvE '\] +constrained')
  echo "$t: $ok of $all proven or covered"
  grep -E '^\s+\[ *[0-9]+\] ' fpv_results.txt | grep -vE '\] +(proven|covered|constrained)' | head -20
  [ "$ok" -gt 0 ] && [ "$ok" = "$all" ] || rc=1
done
exit $rc
