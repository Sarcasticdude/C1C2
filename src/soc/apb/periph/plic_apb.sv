// =============================================================================
// plic_apb.sv -- native APB4 completer for the PLIC (APB4_NATIVE_PLAN.md N3).
// ChipXPRT in-house. Same structure and instance names as plic_top.sv (gateways `gw[i]`,
// `gateway_pending`, `core_i`; the TB probes DUT.plic_inst.core_i / .gateway_pending).
//  * zero wait states: PREADY = 1, SETUP + 1 ACCESS = 2 PCLK;
//  * a CLAIM read has a side effect (clears the pending bit), so the read strobe is qualified
//    with the COMPLETING cycle explicitly (psel & penable & ~pwrite & pready). It is one clock
//    per transfer; the SVA below fails if a read strobe is ever high two clocks in a row
//    (that would claim twice);
//  * PSTRB -> byte selects (as the Wishbone path); PSLVERR = 0 (apb_slot_port answers the
//    illegal accesses); PPROT unused here.
// =============================================================================
module plic_apb import plic_pkg::*; #(
  parameter int NUM_SOURCES_P  = plic_pkg::NUM_SOURCES,
  parameter int NUM_CONTEXTS_P = plic_pkg::NUM_CONTEXTS
)(
  input  logic                      pclk,
  input  logic                      rst,          // active high (wb_rst in soc_top)
  input  logic                      psel,
  input  logic                      penable,
  input  logic                      pwrite,
  input  logic [23:0]               paddr,
  input  logic [31:0]               pwdata,
  input  logic [3:0]                pstrb,
  output logic [31:0]               prdata,
  output logic                      pready,
  output logic                      pslverr,
  input  logic [NUM_SOURCES_P-1:0]  int_sources,
  output logic [NUM_CONTEXTS_P-1:0] irq_pending_vec
);
  assign pready  = 1'b1;
  assign pslverr = 1'b0;
  wire   access  = psel & penable & pready;     // the completing cycle
  wire   wr      = access &  pwrite;
  wire   rd      = access & ~pwrite;
  logic [31:0] rdata;
  assign prdata  = psel ? rdata : 32'h0;

  logic [NUM_SOURCES_P:1]     gateway_pending;
  logic [SOURCE_ID_WIDTH-1:0] complete_id;
  generate
    for (genvar i=1; i<=NUM_SOURCES_P; i++) begin: gw
      plic_gateway #(.ID(i)) gateway_i (
        .clk            (pclk),
        .rst_n          (!rst),
        .int_in         (int_sources[i-1]),
        .complete_id    (complete_id),
        .pending_to_plic(gateway_pending[i])
      );
    end
  endgenerate

  plic_core #(
    .NUM_SOURCES_P (NUM_SOURCES_P),
    .NUM_CONTEXTS_P(NUM_CONTEXTS_P)
  ) core_i (
    .clk            (pclk),
    .rst_n          (!rst),
    .wb_addr_i      (paddr),
    .wb_wdata_i     (pwdata),
    .wb_write_i     (wr),
    .wb_read_i      (rd),
    .wb_rdata_o     (rdata),
    .wb_sel_i       (pstrb),
    .gateway_pending(gateway_pending),
    .complete_id_o  (complete_id),
    .irq_o          (irq_pending_vec)
  );

`ifndef SYNTHESIS
  logic rd_q;
  always_ff @(posedge pclk) rd_q <= rst ? 1'b0 : rd;
  always_ff @(posedge pclk)
    if (!rst && rd && rd_q)
      $error("plic_apb: read strobe high two clocks in a row -- a claim would be taken twice");
`endif
endmodule
