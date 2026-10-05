#!/bin/bash
# Implicit-net gate.  usage: ./check_implicit_nets.sh <sim-filelist> [expected-count]
#
# A net DECLARED under one `ifdef nest but CONNECTED under another becomes an implicit
# 1-bit net when you turn off a define only the declaration needs. Vivado synthesises it
# SILENTLY (verified: probeB built rpd_y_w at 1 bit with zero Synth 8-992 lines) and the
# normal sim build cannot see it either, because verilator.mk carries --Wno-IMPLICIT.
# This is how lsu_st_enq_rob_id_w became 1 bit and hung the core.
#
# Re-enabling IMPLICIT for the exact define set catches the whole class. Validated: it
# reports data_path.sv:rpd_y_w the moment that declaration is re-nested inside ROBPOPDBG.
#
# Two pre-existing hits are expected (control_unit.sv misc_mem_id / load_hazard_id, both
# connected to genuinely 1-bit ports) -- hence the baseline count.
# resolve the filelist BEFORE cd, or a relative arg resolves against src/ and
# silently yields an EMPTY define set -- which lints with no defines and reports
# phantom implicit nets (do_issue), aborting the build on a non-issue.
FL=$(readlink -f "${1:?sim filelist}"); EXP=${2:-2}
cd /home/ali/yocto_ACT/Concordia-2/src
V=/mnt/storage/ali-tmp-work/verilator_build/bin/verilator
D=$(grep -oE '^\+define\+[A-Z_0-9]+(=[0-9]+)?' $FL | tr '\n' ' ')
OUT=$($V --lint-only -sv --timing -f verilator.f $D --top-module tb_mig_top -Wno-fatal \
        -Wwarn-IMPLICIT 2>&1 | grep -a IMPLICIT)
N=$(echo "$OUT" | grep -ac IMPLICIT)
echo "$OUT" | sed 's/^/  /'
echo "implicit-net check: $N found, $EXP expected"
[ "$N" -le "$EXP" ]
