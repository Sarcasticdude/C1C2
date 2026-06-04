// ============================================================================
// bscane2_stub.sv — sim-only behavioral model of the Xilinx BSCANE2 primitive
// ----------------------------------------------------------------------------
// The real BSCANE2 unisim cannot be elaborated by Verilator. This stub provides
// just enough behavior to verify bscan_tap.sv: it decodes which USER chain is active
// and presents the standard CAPTURE/SHIFT/UPDATE/SEL/TCK/DRCK/TDI signals that
// bscan_tap consumes. All scan stimulus comes from the testbench top
// (jtag_bscan_tb) via hierarchical references to its jbus_* drive signals, so
// the stub matches BSCANE2's exact port signature (no extra ports) and needs no
// edits to bscan_tap.sv. TDO (the bit the user logic drives back) is sampled by
// the testbench directly from bscan_tap's shift registers.
//
// NOT for synthesis — FPGA builds use the real BSCANE2. Compiled only into the
// jtag_bscan Verilator target.
// ============================================================================
`default_nettype none
module BSCANE2 #(
    parameter         JTAG_CHAIN          = 1,
    parameter         DISABLE_JTAG        = "FALSE"
) (
    output wire CAPTURE,
    output wire DRCK,
    output wire RESET,
    output wire RUNTEST,
    output wire SEL,
    output wire SHIFT,
    output wire TCK,
    output wire TDI,
    output wire TMS,
    input  wire TDO,
    output wire UPDATE
);
    // Active when the TB has selected this USER chain.
    wire sel = (jtag_bscan_tb.jbus_sel == JTAG_CHAIN);

    assign SEL     = sel;
    assign CAPTURE = sel & jtag_bscan_tb.jbus_capture;
    assign SHIFT   = sel & jtag_bscan_tb.jbus_shift;
    assign UPDATE  = sel & jtag_bscan_tb.jbus_update;
    assign TCK     = jtag_bscan_tb.jbus_tck;
    // DRCK is the data-register clock: TCK gated to this chain during cap/shift.
    assign DRCK    = jtag_bscan_tb.jbus_tck & sel &
                     (jtag_bscan_tb.jbus_capture | jtag_bscan_tb.jbus_shift);
    assign TDI     = jtag_bscan_tb.jbus_tdi;
    assign RESET   = 1'b0;
    assign RUNTEST = 1'b0;
    assign TMS     = 1'b0;
    // TDO is an input here (user logic drives it); the TB reads it from the
    // bscan_tap shift registers directly, so nothing to do with it.
endmodule
`default_nettype wire
