// =============================================================================
// apb_checker.sv -- APB4 protocol assertions (plan §8.1). Bindable; no outputs.
// Bound to the bridge's APB port and to each decoder output in simulation. PENABLE is
// broadcast, so at a decoder output connect .penable(penable && psel_o[i]).
//   bind axi_apb_bridge apb_checker #(.NAME("bridge")) u_chk (.*);
// Enable with --assert (Verilator) or -assert svaext (VCS).
// =============================================================================

module apb_checker #(
    parameter string NAME = "apb"
)(
    input logic        clk,
    input logic        rst,
    input logic        psel,
    input logic        penable,
    input logic        pwrite,
    input logic [31:0] paddr,
    input logic [31:0] pwdata,
    input logic [3:0]  pstrb,
    input logic [2:0]  pprot,
    input logic        pready,
    input logic        pslverr,
    input logic        abort = 1'b0     // axi_apb_bridge watchdog gave up on this transfer
);
`ifndef SYNTHESIS
    wire [71:0] ctl = {pwrite, paddr, pwdata, pstrb, pprot};
    // A watchdog abort ends a transfer without PREADY on purpose; skip the cycle
    // it fires and the one after.
    logic abort_q;
    always_ff @(posedge clk) abort_q <= abort;
    wire  off = rst || abort || abort_q;

    // SETUP is always followed by ACCESS.
    a_setup_access: assert property (@(posedge clk) disable iff (off)
        psel && !penable |=> psel && penable)
        else $error("[%s] SETUP not followed by ACCESS", NAME);
    // Control is stable from SETUP into ACCESS ...
    a_setup_stable: assert property (@(posedge clk) disable iff (off)
        psel && !penable |=> $stable(ctl))
        else $error("[%s] control changed SETUP->ACCESS", NAME);
    // ... and through every wait state.
    a_wait_stable: assert property (@(posedge clk) disable iff (off)
        psel && penable && !pready |=> psel && penable && $stable(ctl))
        else $error("[%s] control/psel/penable changed during a wait state", NAME);
    // One transfer per access: PENABLE falls after PREADY.
    a_one_xfer: assert property (@(posedge clk) disable iff (off)
        psel && penable && pready |=> !penable)
        else $error("[%s] PENABLE held after PREADY", NAME);
    a_no_en_without_sel: assert property (@(posedge clk) disable iff (off)
        !psel |-> !penable)
        else $error("[%s] PENABLE without PSEL", NAME);
    a_slverr_in_access: assert property (@(posedge clk) disable iff (off)
        psel && penable && pslverr |-> pready)
        else $error("[%s] PSLVERR without PREADY", NAME);
    a_known: assert property (@(posedge clk) disable iff (off)
        !$isunknown({psel, penable}) && (!psel || !$isunknown(ctl)))
        else $error("[%s] X on APB control", NAME);
`endif
endmodule
