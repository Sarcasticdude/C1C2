#!/bin/bash
# build_fix3.sh — build + verify the xv6 bitstream (06_VIVADO_FPGA_GUIDE.md §5.5 guard pattern)
cd /home/ali/yocto_ACT/Concordia-2
source /opt/Xilinx/2018.2/VIV/Vivado/2018.2/settings64.sh
LOG=/home/ali/yocto_ACT/Concordia-2/src/out_fix3_build.log
ST=/home/ali/yocto_ACT/Concordia-2/src/out_fix3_status.log
echo "[build_fix3] start $(date '+%F %T')" > $ST

# ---- PRE-FLIGHT IMPLICIT-NET GATE (added 2026-09-19) ------------------------
# A net declared under one `ifdef nest but connected under another becomes an implicit
# 1-bit net when a define only the declaration needs is turned off. Vivado synthesises it
# SILENTLY and the normal sim build cannot see it (verilator.mk carries --Wno-IMPLICIT).
# This is how lsu_st_enq_rob_id_w became 1 bit and hung the core, and how rpd_y_w would
# have silently zeroed a counter in this very build. Baseline is 2 known-harmless hits.
if ! /home/ali/yocto_ACT/Concordia-2/check_implicit_nets.sh src/filelist_fx5.f 2 >> $ST 2>&1; then
  echo "[build_fix3] ABORT: new implicit 1-bit net under this define set" >> $ST
  cat $ST; exit 1
fi
# -----------------------------------------------------------------------------
# ---- PRE-FLIGHT DROPPED-CONNECTION GATE (added 2026-09-19) ------------------
# Port connections nested inside the wrong `ifdef vanish silently when that define is
# off: the net stays declared (so IMPLICIT is silent), is simply never driven (UNDRIVEN
# is silent too -- both verified), and Vivado says nothing. That is exactly how the
# STQ_ROBUST liveness interface was dropped by `ifdef ROBPOPDBG, making out_fix3 a clean
# build whose every store was judged dead. PINMISSING counts them: 14 connected, 20 dropped.
if ! /home/ali/yocto_ACT/Concordia-2/check_pins.sh src/filelist_fx5.f 14 >> $ST 2>&1; then
  echo "[build_fix3] ABORT: a port connection was dropped under this define set" >> $ST
  cat $ST; exit 1
fi
# -----------------------------------------------------------------------------
# ---- PRE-FLIGHT CSR GUARD (added 2026-09-17) --------------------------------
# The out_fix3 build shipped with ROBPOPDBG correctly defined but every CSR
# 0xde0-0xdf8 trapping ILLEGAL on silicon: the localparam/legal-read/read-mux
# arms were nested inside `ifdef DCWCNT`, and this wrap turns DCWCNT off, so the
# preprocessor deleted the whole read path. Lint could not see it (the RTL is
# valid either way). Assert on the PREPROCESSED text instead, before burning ~50
# minutes of Vivado.
PP=/tmp/stv_pp.$$.v
DEFS=$(awk '/^set ::[A-Z_0-9]+ +1$/{print "+define+"$2"=1"}' wrap_fix3.tcl | sed 's/:://' | tr '\n' ' ')
/mnt/storage/ali-tmp-work/verilator_build/bin/verilator -E -sv $DEFS \
   +incdir+src/soc/core +incdir+src/soc/core/shared src/soc/core/csr_file.sv > $PP 2>/dev/null
FAIL=""
for sym in ADDR_ORPHA ADDR_STQA ADDR_STCNT ADDR_SVQJ ADDR_SVQL ADDR_SVQG ADDR_RPDY; do
  [ "$(grep -c $sym $PP)" -ge 3 ] || FAIL="$FAIL $sym"
done
rm -f $PP
if [ -n "$FAIL" ]; then
  echo "[build_fix3] ABORT: CSR arms missing after preprocessing:$FAIL" > $ST
  echo "[build_fix3] (an ifdef nesting problem -- those CSRs would trap illegal on silicon)" >> $ST
  cat $ST; exit 1
fi
echo "[build_fix3] pre-flight CSR guard PASSED" >> $ST
# -----------------------------------------------------------------------------
vivado -mode batch -nojournal -nolog -notrace -source wrap_fix3.tcl > $LOG 2>&1
echo "[build_fix3] vivado rc=$? $(date '+%F %T')" >> $ST
W=wrap_fix3.tcl; MISS=""
for d in $(grep -oE '^set ::[A-Z_0-9]+\s+1\b' $W | awk '{print $2}' | sed 's/:://' \
          | grep -vE '^(HOLD_CLEAN_GATE|EXTRA_PLACE_PHYSOPT|ILA_BUILD)$'); do
  grep -aoE "verilog_define [A-Za-z_0-9=']*" $LOG | grep -q "^verilog_define $d=" || MISS="$MISS $d"
done
[ -n "$MISS" ] && echo "[build_fix3] DEFINE MISMATCH: missing$MISS" >> $ST
echo "[build_fix3] resolved defines: $(grep -aoE "verilog_define [A-Za-z_0-9=']*" $LOG | sort -u | wc -l)" >> $ST
# COMBINATIONAL-LOOP GUARD (2026-09-18): out_robust reached write_bitstream after 1h46m
# and died on DRC LUTLP-1 (33 LUTs). Verilator never flagged it -- verilator.mk carries
# --Wno-UNOPTFLAT, which suppresses exactly this class -- so lint, ACT 243/245 and forkstress
# all passed a design that cannot be synthesised. Report it loudly in the status file.
if grep -aqE "LUTLP-1|Combinatorial Loop Alert" $LOG; then
  echo "[build] COMBINATIONAL LOOP (DRC LUTLP-1) -- see build log" >> $ST
  grep -aoE "One net in the loop is [^.]*" $LOG | head -1 >> $ST
fi
BIT=src/out_fix3/soc_top_synth_wrapper_y2.bit
if [ -s "$BIT" ]; then
  echo "[build_fix3] BIT OK md5=$(md5sum $BIT | cut -c1-32)" >> $ST
  grep -aE 'Post Routing Timing Summary|HOLD_CLEAN_GATE_RESULT' $LOG | tail -2 >> $ST
else
  echo "[build_fix3] NO BITSTREAM" >> $ST
  grep -aiE '^ERROR|CRITICAL WARNING' $LOG | head -8 >> $ST
fi
