// Filelist for the onboard-JTAG (BSCAN) front-end test (jtag_bscan_tb.sv).
// Compiled with +define+USE_FPGA_JTAG so debug_top selects bscan_tap.sv.
// BSCANE2 is the sim-only stub (tb/bscane2_stub.sv), not the Xilinx unisim.
// Run via:  make -f verilator.mk jtag_bscan

soc/debug/debug_pkg.sv

// DM + BSCAN front-end (debug_top picks bscan_tap under USE_FPGA_JTAG)
soc/debug/dm.sv
soc/debug/debug_top.sv
soc/debug/bscan_tap.sv

// Core-side debug FSM (halt/resume + dcsr/dpc)
soc/core/core_dbg_fsm.sv

// Sim-only BSCANE2 model + testbench
tb/bscane2_stub.sv
tb/jtag_bscan_tb.sv
