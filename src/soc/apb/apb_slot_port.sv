// =============================================================================
// apb_slot_port.sv -- one per APB slot, between apb_decoder and the slot's front end
// (docs/apb4_native/PHASE0_PREP_PLAN.md §3, §4, §5.1). Front-end independent: the same port
// sits in front of the Wishbone debug path (apb2wb_classic) and of a native APB4 completer.
//
//  * Rule filter (apb_err_pkg::check). ERR_MODE:
//      0 off; 1 shadow: the device sees every access as today, an illegal one is only logged
//      ([APB_ERR_SHADOW] in simulation); 2 enforce: an illegal access never reaches the device
//      (PSEL withheld, so no state changes) and is answered here with PREADY=1, PSLVERR=1,
//      PRDATA=0 (IHI 0024D §3.4).
//  * PRDATA/PREADY/PSLVERR are driven only while PSEL is high (AND-OR-mux ready) and
//    PSLVERR only in the ACCESS cycle.
//  * cls_o: the rule class of an access this port rejects (enforce mode), else 0; read by
//    apb_err_cap (BL-01) to label the captured error.
// =============================================================================
module apb_slot_port #(
    parameter apb_err_pkg::slot_kind_e KIND = apb_err_pkg::K_UART,
    parameter int unsigned ERR_MODE   = 2,
`ifndef SYNTHESIS              // C1C2: no string type in Vivado 2018.2 synthesis; used in messages only
    parameter string       NAME       = "slot",
`endif
    parameter bit          PROT_CHECK = 1'b0
)(
    input  logic        clk,
    // decoder side
    input  logic        psel_i,
    input  logic        penable,
    input  logic        pwrite,
    /* verilator lint_off UNUSEDSIGNAL */  // [31:24]: the slot itself is apb_decoder's decode
    input  logic [31:0] paddr,
    /* verilator lint_on UNUSEDSIGNAL */
    input  logic [3:0]  pstrb,
    input  logic [2:0]  pprot,
    output logic [31:0] prdata_o,
    output logic        pready_o,
    output logic        pslverr_o,
    output logic [2:0]  cls_o,         // rule class when this port answers with an error, else 0
    // device side
    output logic        psel_o,
    input  logic [31:0] prdata_i,
    input  logic        pready_i,
    input  logic        pslverr_i
);
    import apb_err_pkg::*;
    err_e cls;
    assign cls = check(KIND, paddr[23:0], pwrite, pstrb, pprot, PROT_CHECK);
    wire  bad     = (cls != E_NONE);
    wire  enforce = (ERR_MODE == 2) && bad;

    assign psel_o    = psel_i & ~enforce;
    assign pready_o  = psel_i & (enforce ? 1'b1 : pready_i);
    assign pslverr_o = psel_i & penable & (enforce ? 1'b1 : pslverr_i);
    assign prdata_o  = (psel_i & ~enforce) ? prdata_i : 32'h0;
    assign cls_o     = enforce ? cls : E_NONE;     // for apb_err_cap (BL-01)

`ifndef SYNTHESIS
    // One line per illegal transfer, in its completing cycle.
    always_ff @(posedge clk)
        if (ERR_MODE != 0 && psel_i && penable && pready_o && bad)
            $display("[%s] t=%0t slot=%s off=%06h %s strb=%b prot=%b class=C%0d",
                     enforce ? "APB_ERR" : "APB_ERR_SHADOW", $time, NAME, paddr[23:0],
                     pwrite ? "W" : "R", pstrb, pprot, int'(cls));
`endif
endmodule
