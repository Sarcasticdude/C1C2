#!/bin/bash
# Dropped-connection gate.  usage: ./check_pins.sh <sim-filelist> [baseline]
#
# An instantiation's port connections nested inside the WRONG `ifdef silently disappear
# when that define is off. The net stays declared, so it is not an implicit net and
# Verilator's IMPLICIT and UNDRIVEN checks both stay silent -- verified. Vivado says
# nothing either. The signal reads 0 and the logic it feeds is dead.
#
# This is exactly how the STQ_ROBUST liveness interface (rb_next_gen_o / rb_live_o /
# rb_live_id_i / rb_live_gen_i / rb_head_gen_o) and STALEDBG's rob_stcnt_o were dropped
# by `ifdef ROBPOPDBG: every carried gen read 0, every store was judged dead, 100% store
# loss and instant deadlock -- in a build that had already passed lint, ACT and forkstress
# under a DIFFERENT define set.
#
# PINMISSING counts them. Validated: 14 connected vs 20 with the interface re-nested.
# resolve the filelist BEFORE cd, or a relative arg resolves against src/ and
# silently yields an EMPTY define set -- which lints with no defines and reports
# phantom implicit nets (do_issue), aborting the build on a non-issue.
FL=$(readlink -f "${1:?sim filelist}"); BASE=${2:-14}
cd /home/ali/yocto_ACT/Concordia-2/src
V=/mnt/storage/ali-tmp-work/verilator_build/bin/verilator
D=$(grep -oE '^\+define\+[A-Z_0-9]+(=[0-9]+)?' $FL | tr '\n' ' ')
OUT=$($V --lint-only -sv --timing -f verilator.f $D --top-module tb_mig_top -Wno-fatal \
        -Wwarn-PINMISSING 2>&1 | grep -a PINMISSING)
N=$(echo "$OUT" | grep -ac PINMISSING)
echo "$OUT" | sed 's/^/  /' | head -30
echo "dropped-connection check: $N missing pins, baseline $BASE"
[ "$N" -le "$BASE" ]
