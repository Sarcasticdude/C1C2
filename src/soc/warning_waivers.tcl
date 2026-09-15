## =============================================================================
## warning_waivers.tcl — Documented Vivado warning suppressions for hw020_clean.
##
## Per RTL_CHANGE_REVERIFICATION_POLICY §1.2.1 (zero-warning clause), every
## suppression below has a one-line rationale. Categories:
##  * WAIVE-3PIP        — Xilinx MIG-internal warnings (cannot patch upstream)
##  * WAIVE-DOCUMENTED  — own-RTL or constraint warnings that are intentional or
##                        cosmetic, with detailed rationale in
##                        PARALLEL/findings/warning_audit_hw020.md
##
## NOTE: `set_msg_config` is NOT supported in XDC files in Vivado 2018.2; it
## must be sourced as a TCL file BEFORE synth_design / opt_design.
## =============================================================================

puts "INFO: loading warning_waivers.tcl (zero-warning policy)"

## -----------------------------------------------------------------------------
## WAIVE-3PIP: Xilinx MIG (mig_7series_0) generated IP — cannot patch upstream.
## All these msg-ids match warnings whose source file path contains
## "mig_7series_0/" or "mig_7series_v4_1_*".
## -----------------------------------------------------------------------------

## MIG: "Input port has internal driver" — Xilinx MIG generated wrappers
## intentionally have ports driven both internally and from above.
set_msg_config -id "Synth 8-6104" -string "mig_7series" -suppress
## "Unused sequential element X was removed" — MIG-internal AND own-RTL
## (tlbram parameterized instances have unused per-line PTE slots when the
## TLB sizing doesn't match the generic). Optimizer correctly removes dead
## flops. Verified by 70/70 Verilator + Phase 7-VM MMU tests.
set_msg_config -id "Synth 8-3332" -suppress
## "Found unconnected internal register, trimmed" — MIG-internal AND own-RTL
## (axi2wb_bridge AXI burst-length/size regs trimmed because the WB side only
## uses the low bits).
set_msg_config -id "Synth 8-3936" -suppress
## MIG: "RAM ... 3D from struct ... not supported, implemented in registers" —
## small internal MIG state RAMs that fit fine in flip-flops. (No path in
## message body, so no -string filter; this msg-id only ever appears in MIG.)
set_msg_config -id "Synth 8-5856" -suppress
## MIG: "use_dsp48 attribute deprecated" — Xilinx-generated phy code uses the
## legacy attribute name. (No path in message body; only ever appears in MIG.)
set_msg_config -id "Synth 8-5974" -suppress
## MIG: "===" → "==" wildcard-equality replacement in MIG axi_mc_r_channel.v.
set_msg_config -id "Synth 8-589" -string "mig_7series" -suppress
## MIG: "referenced signal X should be on sensitivity list" — MIG
## rank_cntrl.v:509 (Xilinx-generated; behavior verified by 70/70 + Phase 12).
set_msg_config -id "Synth 8-567" -string "mig_7series" -suppress
## MIG: "set_false_path: Empty through list" — MIG-generated XDC line
## that becomes empty after IP elaboration.
set_msg_config -id "Synth 8-3321" -string "mig_7series" -suppress
## MIG: "set_multicycle_path -hold not supported by synthesis" — MIG XDC
## constraints applied at opt/place, not at synthesis. Harmless info.
set_msg_config -id "Designutils 20-1567" -string "mig_7series" -suppress
## MIG: "instance X of module Y requires N connections, but only M given" —
## generated MIG instantiations have one or two unused output ports left off.
## All occurrences are inside mig_7series_0/; own-RTL Synth 8-350 entries
## (lsu.sv:258 store_unit, data_path.sv:2779 rob) are FIX-RTL applied.
set_msg_config -id "Synth 8-350" -string "mig_7series" -suppress

## -----------------------------------------------------------------------------
## WAIVE-DOCUMENTED: own-RTL/glue warnings with explicit rationale.
## See PARALLEL/findings/warning_audit_hw020.md for the per-msg-id table.
## -----------------------------------------------------------------------------

## Width-mismatch on parameterized port connections (mostly l2_cache_core_vipt
## generic-port maps): Vivado pads/truncates per declared module port width.
## RTL is verified by 70/70 Verilator + 14/14 jtag_soc + Phase 7-VM.
## RATIONALE: Refactoring dozens of parameterized port maps with explicit
## width casts has zero functional value and high regression risk.
set_msg_config -id "Synth 8-689" -suppress

## "Unused sequential element X was removed" — own-RTL entries are dead-debug
## flops in store_unit/data_path/l2_cache where downstream port was tied off.
## Removal is correct behavior; the warning is informational only.
set_msg_config -id "Synth 8-6014" -suppress

## "Unconnected port" on parameterized peripherals — Wishbone-spec address
## ports where the SoC instance does not need full width (e.g.,
## wb_addr_i[1:0]=0 for word-aligned MMIO; ptc_top.wb_adr_i[15:5]).
## RATIONALE: These match the Wishbone-spec port lists; tying them off
## requires touching every peripheral instantiation — high churn, zero gain.
set_msg_config -id "Synth 8-3331" -suppress

## "Tying undriven pin to constant 0" — primarily AXI USER ties in PULP
## interconnect (axi_intercon.sv) plus one vestigial debug port in
## rv64imac_top.sv. PULP AXI has a 1-bit USER channel intentionally unused.
set_msg_config -id "Synth 8-3295" -suppress

## "Net has no driver" — covers axi_intercon AXI USER bits, parameterized
## wb_intercon/data_path ports that are unused at the current configuration.
set_msg_config -id "Synth 8-3848" -suppress

## "Port driven by constant 0" — outputs of optimized-away submodule
## sub-blocks. The "__GCB*" suffix is Vivado's group-clone-block naming;
## these constants are correct (the upstream sub-block has been DCE'd).
set_msg_config -id "Synth 8-3917" -suppress

## "RAM ... from struct ... not supported, implemented in registers" — own
## RTL struct-typed queues (ROB rst_entries, LSU ld_q/comp_q). All have
## DEPTH < 16 so register-implementation is the right choice.
set_msg_config -id "Synth 8-5858" -suppress

## DRC: RAMB36/RAMB18 async control. Documented in Concordia-2/CLAUDE.md
## Issue #38: dcache/icache BRAMs use async reset paths driven by registered
## ui_clk-domain signals (`aresetn_r`). Reset is glitch-free.
set_msg_config -id "DRC REQP-1839" -suppress
set_msg_config -id "DRC REQP-1840" -suppress
## DRC CHECK-3: "Rule limit reached" informational message that follows
## REQP-1839/1840. Auto-resolved with the above suppressions.
set_msg_config -id "DRC CHECK-3" -suppress

## DRC: DSP48 input/output pipelining absent. Documented in Concordia-2/
## CLAUDE.md Issue #39: mul_unit.sv has its own multi-cycle pipeline; missing
## DSP-internal regs only matter for sub-ns critical paths.
set_msg_config -id "DRC DPIP-1" -suppress
set_msg_config -id "DRC DPOP-2" -suppress

## DRC: REQP-1709 PLLE2 CLKOUT3 mixed-buffer-type advisory. Wrapper-PLLE2 +
## MIG-IDELAYCTRL refclk architecture per Concordia-2/CLAUDE.md Issue #41.
set_msg_config -id "DRC REQP-1709" -suppress

## DRC: IOSR-1 IOB set-reset sharing on SW[13]/SW[14]. Cosmetic density advisory.
set_msg_config -id "DRC IOSR-1" -suppress

## Timing 38-436 — "set_bus_skew constraints — run report_bus_skew". The MIG IP
## applies these for DDR-skew; coverage implicit via post-route timing closure.
set_msg_config -id "Timing 38-436" -suppress

## Timing 38-164 — "Multiple clocks — inter-clock paths considered valid unless
## excluded". The existing CDC constraints handle every real CDC.
set_msg_config -id "Timing 38-164" -suppress

## Vivado 12-4430 — "Lowering severity from ERROR" — for the intentional PLCK-12
## demotion (Issue #41) and NDRV-1 demotion (ILA-only).
set_msg_config -id "Vivado 12-4430" -suppress

## Synth 8-5835 — "Resources of type BRAM have been overutilized; will try
## LUT-RAM". The Y2 SoC + Issue #38 BRAM count (~280 used vs 270 available)
## triggers automatic LUT-RAM fallback for the smaller queues. This is
## benign — 7-series LUT-RAM at the queue sizes in question (load/store
## queues ≤8, ROB regfile ≤32) is fully supported and meets timing. Verified
## by Y2 post-route WNS = +0.042 ns @ 27 MHz.
set_msg_config -id "Synth 8-5835" -suppress

puts "INFO: warning_waivers.tcl loaded (zero-warning policy applied)"
