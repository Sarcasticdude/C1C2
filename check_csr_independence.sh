#!/bin/bash
# CSR INDEPENDENCE CHECK (2026-09-18)
# Debug-CSR groups were nested inside unrelated defines, so turning one off silently
# deleted another's CSRs and they trapped ILLEGAL on silicon. Twice:
#   ORPH/RPD (0xde0-0xdf8) were inside DCWCNT
#   STQ_ACCT (0xdc8-0xdca) were inside MSTATUS_WARL > LDWATCH
# Lint cannot see this (the RTL is valid either way) -- only the preprocessor can.
cd /home/ali/yocto_ACT/Concordia-2/src
V=/mnt/storage/ali-tmp-work/verilator_build/bin/verilator
I="+incdir+soc/core +incdir+soc/core/shared soc/core/csr_file.sv"
T=$(mktemp); FAIL=0
probe(){ $V -E -sv $@ $I 2>/dev/null > $T; }
count(){ grep -c "$1" $T; }
# each group ON with everything else OFF -> its CSRs must still be present
for spec in "STQ_ACCT:ADDR_STQA" "LDWATCH:ADDR_LDWDATA" "DCWCNT:ADDR_DCWA" \
            "STQ_ORPHDBG:ADDR_ORPHA" "ROBPOPDBG:ADDR_RPDA"; do
  d=${spec%%:*}; sym=${spec##*:}
  extra=""; [ "$d" = "ROBPOPDBG" ] && extra="+define+STQ_ORPHDBG=1 +define+STQ_ACCT=1"
  [ "$d" = "STQ_ORPHDBG" ] && extra="+define+STQ_ACCT=1"
  probe +define+$d=1 $extra
  n=$(count $sym)
  if [ "$n" -lt 1 ]; then echo "FAIL: $d alone does not produce $sym"; FAIL=1
  else echo "ok:   $d alone -> $sym present ($n)"; fi
done
rm -f $T
[ $FAIL -eq 0 ] && echo "CSR INDEPENDENCE OK" || { echo "CSR INDEPENDENCE BROKEN"; exit 1; }
