// =============================================================================
// apb_decoder.sv -- one APB4 master -> N APB4 slaves.
// docs/APB_PERIPHERAL_MIGRATION_PLAN.md §4.2.
//
// Slave i is selected when (paddr & MASK[i]) == BASE[i], the same style as
// wb_intercon's MATCH_ADDR / MATCH_MASK. A slave with MASK[i] == 0 is disabled
// (it never matches), so a slot can be reserved before it is wired up.
//
// An address that hits no slave is answered here, immediately: PREADY = 1,
// PSLVERR = 1, PRDATA = 0. The bridge turns that into SLVERR and the core takes
// an access fault, where the old Wishbone window simply hung.
// =============================================================================

module apb_decoder #(
    parameter int unsigned        N_SLV = 8,
    parameter logic [31:0]        BASE [N_SLV] = '{default: 32'h0},
    parameter logic [31:0]        MASK [N_SLV] = '{default: 32'h0}
)(
    // ---- from the bridge (APB master) ----
    input  logic              psel_i,
    input  logic [31:0]       paddr_i,
    output logic [31:0]       prdata_o,
    output logic              pready_o,
    output logic              pslverr_o,

    // ---- to the slaves; PADDR/PENABLE/PWRITE/PWDATA/PSTRB are broadcast ----
    output logic [N_SLV-1:0]  psel_o,
    input  logic [31:0]       prdata_i  [N_SLV],
    input  logic [N_SLV-1:0]  pready_i,
    input  logic [N_SLV-1:0]  pslverr_i
);

    logic [N_SLV-1:0] hit;

    always_comb begin
        for (int i = 0; i < N_SLV; i++)
            hit[i] = (MASK[i] != 32'h0) && ((paddr_i & MASK[i]) == BASE[i]);
    end

    assign psel_o = {N_SLV{psel_i}} & hit;

    always_comb begin
        prdata_o  = 32'h0;
        pready_o  = 1'b1;                  // hole: answer at once ...
        pslverr_o = psel_i;                // ... with an error
        for (int i = 0; i < N_SLV; i++) begin
            if (hit[i]) begin
                prdata_o  = prdata_i[i];
                pready_o  = pready_i[i];
                pslverr_o = pslverr_i[i];
            end
        end
    end

`ifndef SYNTHESIS
    // Overlapping windows would make two slaves answer one access.
    always_comb assert ($onehot0(hit) || !psel_i)
        else $error("apb_decoder: paddr %h hits more than one slave (%b)", paddr_i, hit);
`endif

endmodule
