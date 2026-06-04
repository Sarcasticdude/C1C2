// Filelist for the standalone JTAG / RISC-V Debug TAP testbench (jtag_tb.sv).
// Compiles only the debug stack + core_dbg_fsm + the directed TB.
// Run via:  make -f verilator.mk jtag

// Packages (defines common_pkg + debug_pkg)
soc/debug/debug_pkg.sv

// Debug stack
soc/debug/dtm.sv
soc/debug/dm.sv
soc/debug/debug_top.sv

// Core-side debug FSM (halt/resume + dcsr/dpc)
soc/core/core_dbg_fsm.sv

// Testbench
tb/jtag_tb.sv
