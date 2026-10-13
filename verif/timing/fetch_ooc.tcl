## fetch_ooc.tcl - out-of-context synth + P&R of the fetch front end (ifu_v2b + cvw_icache_wrap PIPE=1)
## FETCH_V2_SPEC.md §4.5 timing gate. Vivado 2025.2, non-project batch mode, one run per invocation:
##   vivado -mode batch -source fetch_ooc.tcl -tclargs <period_ns> <variant a|b> <out_dir>
##   a = reg-to-reg only (no I/O delays); b = I/O budgeted (input/output delay = 50% of the period)
## Sources, include dirs, the define list and the synth options mirror run_synthesis_y2.tcl and the
## shipped bitstream's resolved define list (BITSTREAM_DEFINES.md, 115 defines; CVW_DATA_DOREG off).

##   (a 4th argument "reports" re-runs only the reports on <out_dir>/post_route.dcp)
if {[llength $argv] < 3} { error "usage: -tclargs <period_ns> <a|b> <out_dir> \[reports\]" }
lassign $argv PERIOD VARIANT OUT MODE
file mkdir $OUT
set HERE [file normalize [file dirname [info script]]]
set REPO [file normalize $HERE/../..]
set SRC  $REPO/src
set SOC  $SRC/soc
set PART xc7a100tcsg324-1
set_param general.maxThreads 8

if {$MODE ne "reports"} {
## ---- shipped bitstream define list (BITSTREAM_DEFINES.md "Complete resolved list (115)") ----
set DEFINES {
AMO_RMW_STALE_FIX=1 AMO_TRAP_KILL=1 ATOMIC_ACCESS_TYPE=1 ATOMIC_MISALIGN_AF=1 AXI_WAIT_NO_FORCE=1
BRAMCOLFIX=1 BSCAN_UPDATE_FIX=1 C2_BUSERR_ADDR=1 C2_BUSERR_DRAMONLY=1 C2_BUSERR_PCQUAL=1
C2_BUSERR_QUAL=1 C2_IAF_WITNESS=1 CDC_RDATA_SYNC_FIX=1 CLINT_WB64=1 CORE_CLK_MMCM=1
CORE_CLK_MMCM_FBBUF_OFF=1 COUNTEREN_TM=1 CSR_NONEXIST_READ_TRAP=1 CVW_ICACHE=1 DBG_AXI_MEM=1
DCACHE_B2B_STALL=1 DCACHE_WB2B_STALL=1 DFAULT_ATTRIB_FIX=1 DFAULT_DEFER_EPC=1 DFAULT_PRECISE=1
DFAULT_PRECISE2=1 DPRECHECK_AF_LATCH=1 DPRECHECK_FIX=1 EPC_INT_NEXT=1 FENCEI_DCACHE_DRAIN=1
FENCEI_ICACHE_INVAL=1 FENCEI_ICACHE_POSTDRAIN=1 FENCEI_L1_DRAIN=1 GIVEUP_DETECT=1
GIVEUP_FAULT_ALLPATHS=1 HALTREQ_FORCE=1 HPTWFIX=1 HPTW_FSMEDGE_FIX=1 HPTW_NATIVE_ACK=1
HPTW_NATIVE_INTACK=1 HPTW_STALE_ACK_FIX=1 HPTW_STORE_ORDER_FIX=1 HPTW_UC_SETTLE=1 ICACHE_B2B_STALL=1
ICLDRET_ACKLATCH=1 ICWAIT_REDIRECT_FIX=1 IDX_FIX=1 IFAULT_DELIVER_FIX=1 IFAULT_HOLD_REDIRECT_CLR=1
IMMU_MMODE_LIVE_PC=1 IMMU_PMP_TLBMISS_Q=1 INST_AF_ENABLE=1 INT_BOUNDARY_GATE=1 IWALK_EXACT=1
L2ACK_WDOG=1 L2_GIVEUP_FAULT=1 L2_OUTPORT_WDOG=1 L2_OUTPORT_WDOG_RETRIES=63 L2_POISON_NOINSTALL=1
L2_RDSEL_TXNALIGN=1 L2RD_SETTLE_ROWHOLD=1 L2RD_SETTLE_STALL=1 L2RD_SETTLE_STALL2=1 L2RD_SWAP_DEFER=1
L2WR_GIVEUP=1 LDALIGN_HIWORD_FIX=1 LDALIGN_LATCH=1 LDORPHAN_ROBID_SCOPE=1 LDRET_ACKLATCH=1
LSU_QUEUELESS=1 MEDELEG_18_19=1 MENVCFG_FIOM=1 MMIO_HPTW_WDOG=1 MSTATUS_WARL=1 PMPADDR_WARL_54=1
PMP_BARE_DATA_CHECK=1 PMP_DATA_FAULT_ENFORCE=1 PMP_LOCK_RULES=1 PTW_AF_ACCESS_TYPE=1 RDBLK_WPEND_TO=1
ROB_NO_RETIRE_EXC=1 ROB_STALE_EXC_FIX=1 RVC_RESERVED_TRAP=1 SATP_WRITE_REFETCH=1 SBEAT_FILL=1
SBEAT_LINECLR=1 SBEAT_RDWDOG=1 SBEAT_WRITE=1 SENVCFG_CSR=1 SFENCE_DRAIN_FIX=1 SPANFIX=1
SRET_MPRV_CLR=1 SRET_PRIV_FETCH=1 STDATFWFIX=1 STFWD_HIWORD_FIX=1 STFWD_LD_SETTLE=1 STFWD_STALL=1
STORE_FAULT_CANCEL=1 SYS_TW_TVM_TRAP=1 TVM_SATP_READ_TRAP=1 UC_BSKID=1 UC_FLUSH_AXI_SAFE=1
UC_FLUSH_COMMITSTORE_FIX=1 UC_RSKID=1 UC_WADDR_8B_FIX=1 USE_FPGA_JTAG=1 WB_SEL_WIDTH_FIX=1
WFI_U_ILLEGAL=1 WFI_WAIT=1 XRET_INT_POSTSTATE=1 XRET_PRIV_ILLEGAL=1 XRET_STALL_HOLD=1
Y2_DUAL_CLOCK=1 ZERO_INST_ILLEGAL=1 ZICNTR_M=1
}
foreach d $DEFINES { if {[string match CVW_DATA_DOREG* $d]} { error "CVW_DATA_DOREG must stay off (spec 4.5)" } }

set INCDIRS [list $SOC/AxiInterconnect/pulp-platform.org__axi_0.25.0/include $SOC/core/shared $SOC/core/rv64gc $SRC]

## ---- sources (same files run_synthesis_y2.tcl reads for these modules) ----
read_verilog -sv $SOC/core/lib.sv
foreach f {binencoder decoder mux or_rows priorityonehot} { read_verilog -sv $SOC/core/generic/$f.sv }
foreach f {flop flopen flopenl flopenr flopenrc flopr} { read_verilog -sv $SOC/core/generic/flop/$f.sv }
read_verilog -sv $SOC/core/decompressor.sv
read_verilog -sv $SOC/core/ifu/ifu_v2b.sv
foreach f {swbytemask ram1p1rwe ram1p1rwbe subcachelineread cacheLRU cachefsm cacheway cache
           buscachefsm ahbcacheinterface cvw_ahb_to_memout cvw_core_adapter cvw_icache_wrap} {
    read_verilog -sv $SOC/core/cvw_cache/$f.sv
}
read_verilog $SOC/core/l2_cache_outport_32.v
read_verilog -sv $HERE/fetch_ooc_top.sv

## ---- constraints ----
set XDC $OUT/fetch_ooc.xdc
set fh [open $XDC w]
puts $fh "create_clock -name clk -period $PERIOD \[get_ports clk\]"
if {$VARIANT eq "b"} {
    set D [expr {$PERIOD / 2.0}]
    puts $fh "set_input_delay  -clock clk $D \[get_ports -filter {DIRECTION == IN && NAME != clk}\]"
    puts $fh "set_output_delay -clock clk $D \[all_outputs\]"
}
close $fh
read_xdc -mode out_of_context $XDC

synth_design -top fetch_ooc_top -part $PART -mode out_of_context \
    -include_dirs $INCDIRS -verilog_define $DEFINES \
    -flatten_hierarchy rebuilt -directive default -retiming
write_checkpoint -force $OUT/post_synth.dcp
report_timing_summary -file $OUT/synth_timing_summary.rpt
report_utilization    -file $OUT/synth_util.rpt

opt_design
place_design
phys_opt_design
route_design
write_checkpoint -force $OUT/post_route.dcp
} else {
open_checkpoint $OUT/post_route.dcp
}

## ---- reports ----
report_timing_summary -max_paths 10 -file $OUT/timing_summary.rpt
report_timing -max_paths 10 -nworst 1 -sort_by slack -input_pins -file $OUT/worst10_full.rpt
report_utilization -file $OUT/util.rpt
report_utilization -hierarchical -file $OUT/util_hier.rpt
report_design_analysis -logic_level_distribution -logic_level_dist_paths 5000 -file $OUT/logic_levels.rpt
report_design_analysis -timing -max_paths 10 -file $OUT/design_analysis_timing.rpt

proc path_row {p} {
    set sp [get_property STARTPOINT_PIN $p]; set ep [get_property ENDPOINT_PIN $p]
    set sl [get_property SLACK $p]
    if {$sl eq ""} { set sl "unconstr" } else { set sl [format %.3f $sl] }
    format "%8s  %3s  %6.3f  %-60s -> %s" $sl [get_property LOGIC_LEVELS $p] \
        [get_property DATAPATH_DELAY $p] $sp $ep
}
set sf [open $OUT/summary.txt w]
set wp [get_timing_paths -max_paths 1 -setup]
set wh [get_timing_paths -max_paths 1 -hold]
set tns 0.0
foreach p [get_timing_paths -max_paths 100000 -nworst 1 -setup -slack_lesser_than 0] { set tns [expr {$tns + [get_property SLACK $p]}] }
puts $sf "period_ns $PERIOD variant $VARIANT"
puts $sf [format "WNS %.3f  TNS(endpoints) %.3f  WHS %.3f" [get_property SLACK $wp] $tns [get_property SLACK $wh]]
puts $sf "worst path logic levels [get_property LOGIC_LEVELS $wp]"
puts $sf "\n== 10 worst setup paths (unique endpoints): slack levels datapath start -> end"
foreach p [get_timing_paths -max_paths 10 -nworst 1 -setup] { puts $sf [path_row $p] }

## path classes (in variant a the I/O classes are unconstrained)
set seqs [all_registers]
puts $sf "\n== worst reg-to-reg paths (5)"
foreach p [get_timing_paths -quiet -from $seqs -to $seqs -max_paths 5 -nworst 1 -setup] { puts $sf [path_row $p] }
puts $sf "\n== worst input-to-reg paths (5)"
foreach p [get_timing_paths -quiet -from [all_inputs] -to $seqs -max_paths 5 -nworst 1 -setup] { puts $sf [path_row $p] }
puts $sf "\n== worst reg-to-output paths (5)"
foreach p [get_timing_paths -quiet -from $seqs -to [all_outputs] -max_paths 5 -nworst 1 -setup] { puts $sf [path_row $p] }
puts $sf "\n== worst input-to-output (combinational) paths (5)"
foreach p [get_timing_paths -quiet -from [all_inputs] -to [all_outputs] -max_paths 5 -nworst 1 -setup] { puts $sf [path_row $p] }
report_timing -from [all_inputs] -to $seqs -max_paths 3 -nworst 1 -input_pins -file $OUT/in_to_reg_full.rpt
report_timing -from $seqs -to [all_outputs] -max_paths 3 -nworst 1 -input_pins -file $OUT/reg_to_out_full.rpt
report_timing -from [all_inputs] -to [all_outputs] -max_paths 3 -nworst 1 -input_pins -file $OUT/in_to_out_full.rpt

## ifu_v2b stage registers (c_*, fva, q_*, inval_q) as endpoints
set stage [get_cells -hier -regexp -filter {IS_SEQUENTIAL && NAME =~ "ifu_inst/(c_|fva|q_|inval_q).*"}]
puts $sf "\n== ifu stage-register cells found: [llength $stage]"
set srcs [get_ports -quiet {immu_pmp_af immu_pma_af instr_page_fault_if ITLBMissF_o current_pc_if[*]}]
puts $sf "\n== paths from PMP/PMA/translation inputs to ifu stage registers (worst 10)"
if {$VARIANT eq "a"} { puts $sf "(variant a: input ports carry no delay, these paths are unconstrained)" }
foreach p [get_timing_paths -quiet -from $srcs -to $stage -max_paths 10 -nworst 1 -setup] { puts $sf [path_row $p] }
## The CacheStall net does not survive synthesis as a named net (-flatten_hierarchy rebuilt merges it into
## the cachefsm logic), so the I$ stall paths are found as (1) paths through the cache Hit nets (spec 4.5:
## "Hit -> CacheStall -> stage enable") and (2) any path that starts inside the I$ (u_icache/*).
set hit [get_nets -quiet {u_icache/u_cache/Hit u_icache/u_cache/cachefsm/Hit}]
puts $sf "\n== paths through the I\$ Hit nets ([llength $hit] nets) to ifu stage registers (worst 10)"
if {[llength $hit]} {
    foreach p [get_timing_paths -quiet -through $hit -to $stage -max_paths 10 -nworst 1 -setup] { puts $sf [path_row $p] }
    report_timing -through $hit -to $stage -max_paths 3 -nworst 1 -input_pins -file $OUT/hit_to_stage_full.rpt
}
set icregs [get_cells -quiet -hier -filter {IS_SEQUENTIAL && NAME =~ u_icache/*}]
puts $sf "\n== paths from any I\$ register/RAM to ifu stage registers (worst 10)"
foreach p [get_timing_paths -quiet -from $icregs -to $stage -max_paths 10 -nworst 1 -setup] { puts $sf [path_row $p] }
report_timing -from $icregs -to $stage -max_paths 3 -nworst 1 -input_pins -file $OUT/icache_to_stage_full.rpt
puts $sf "\n== worst path to ifu stage registers (any start)"
foreach p [get_timing_paths -quiet -to $stage -max_paths 5 -nworst 1 -setup] { puts $sf [path_row $p] }
report_timing -to $stage -max_paths 3 -nworst 1 -input_pins -file $OUT/to_stage_full.rpt
if {$VARIANT eq "b"} { report_timing -from $srcs -to $stage -max_paths 3 -nworst 1 -input_pins -file $OUT/pmp_to_stage_full.rpt }

set u [report_utilization -return_string]
foreach k {"Slice LUTs" "Slice Registers" "Block RAM Tile" "LUT as Memory"} {
    foreach line [split $u "\n"] { if {[string match "| $k*" $line]} { puts $sf $line; break } }
}
close $sf
puts "FETCH_OOC_DONE $PERIOD $VARIANT"
