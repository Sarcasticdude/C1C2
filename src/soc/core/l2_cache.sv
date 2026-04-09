`timescale 1ns/1ps
module l2_cache
//-----------------------------------------------------------------
// Params
//-----------------------------------------------------------------
#(
     parameter AXI_ID           = 0
)
//-----------------------------------------------------------------
// Ports
//-----------------------------------------------------------------
(
    // Common
     input           clk_i
    ,input           rst_i
    ,input           dbg_mode_i
    ,input           SelHPTW
    // --- CORE INPORT (now exposed so CPU/Wishbone drives core directly)
    ,input  [ 31:0]  inport_addr_i
    ,input  [ 63:0]  inport_data_wr_i
    ,input           inport_rd_i
    ,input  [  7:0]  inport_wr_i

    ,output [ 63:0]  inport_data_rd_o
    ,output          inport_accept_o
    ,output          inport_ack_o
    ,output          inport_error_o

`ifdef USE_MIG_DDR2
    // --- CACHE CORE OUTPORT (256-bit wide, exposed for external l2_cache_outport)
    ,output          mem_out_wr_o
    ,output          mem_out_rd_o
    ,output [ 31:0]  mem_out_addr_o
    ,output [255:0]  mem_out_write_data_o
    ,input           mem_out_accept_i
    ,input           mem_out_ack_i
    ,input           mem_out_error_i
    ,input  [255:0]  mem_out_read_data_i
`else
    // --- OUTPORT: AXI master interface (l2_cache_outport inside this module)
    ,output          outport_awvalid_o
    ,output [ 31:0]  outport_awaddr_o
    ,output [  3:0]  outport_awid_o
    ,output [  7:0]  outport_awlen_o
    ,output [  1:0]  outport_awburst_o
    ,output          outport_wvalid_o
    ,output [ 63:0]  outport_wdata_o
    ,output [  7:0]  outport_wstrb_o
    ,output          outport_wlast_o
    ,output          outport_bready_o
    ,output          outport_arvalid_o
    ,output [ 31:0]  outport_araddr_o
    ,output [  3:0]  outport_arid_o
    ,output [  7:0]  outport_arlen_o
    ,output [  1:0]  outport_arburst_o
    ,output          outport_rready_o

    ,input           outport_awready_i
    ,input           outport_wready_i
    ,input           outport_bvalid_i
    ,input  [  1:0]  outport_bresp_i
    ,input  [  3:0]  outport_bid_i
    ,input           outport_arready_i
    ,input           outport_rvalid_i
    ,input  [ 63:0]  outport_rdata_i
    ,input  [  1:0]  outport_rresp_i
    ,input  [  3:0]  outport_rid_i
    ,input           outport_rlast_i
`endif
);

`ifndef USE_MIG_DDR2
// Internal wires between core <-> outport
wire          mem_out_wr_w;
wire          mem_out_rd_w;
wire [ 31:0]  mem_out_addr_w;
wire [255:0]  mem_out_write_data_w;
wire          mem_out_accept_w;
wire          mem_out_ack_w;
wire          mem_out_error_w;
wire [255:0]  mem_out_read_data_w;
`endif

reg dbg_mode_q;

always @ (posedge clk_i )
if (rst_i)
    dbg_mode_q <= 1'b0;
else
    dbg_mode_q <= dbg_mode_i;

wire flush_w = !dbg_mode_i & dbg_mode_q;

l2_cache_core_vipt
u_core
(
     .clk_i(clk_i)
    ,.rst_i(rst_i)

    ,.flush_i(flush_w)

    // Core inport - now hooked to top-level ports (driven by CPU)
    ,.SelHPTW (SelHPTW)
    ,.inport_paddr_i (inport_addr_i)
    ,.inport_addr_i(inport_addr_i)
    ,.inport_data_wr_i(inport_data_wr_i)
    ,.inport_rd_i(inport_rd_i)
    ,.inport_wr_i(inport_wr_i)
    ,.inport_data_rd_o(inport_data_rd_o)
    ,.inport_accept_o(inport_accept_o)
    ,.inport_ack_o(inport_ack_o)
    ,.inport_error_o(inport_error_o)

`ifdef USE_MIG_DDR2
    // Core outport - exposed at top level (l2_cache_outport instantiated externally)
    ,.outport_wr_o(mem_out_wr_o)
    ,.outport_rd_o(mem_out_rd_o)
    ,.outport_addr_o(mem_out_addr_o)
    ,.outport_write_data_o(mem_out_write_data_o)
    ,.outport_accept_i(mem_out_accept_i)
    ,.outport_ack_i(mem_out_ack_i)
    ,.outport_error_i(mem_out_error_i)
    ,.outport_read_data_i(mem_out_read_data_i)
`else
    // Core outport <-> local wires to connect to outport module
    ,.outport_wr_o(mem_out_wr_w)
    ,.outport_rd_o(mem_out_rd_w)
    ,.outport_addr_o(mem_out_addr_w)
    ,.outport_write_data_o(mem_out_write_data_w)
    ,.outport_accept_i(mem_out_accept_w)
    ,.outport_ack_i(mem_out_ack_w)
    ,.outport_error_i(mem_out_error_w)
    ,.outport_read_data_i(mem_out_read_data_w)
`endif
);

`ifndef USE_MIG_DDR2
l2_cache_outport
#(
     .AXI_ID(AXI_ID)
)
u_egress
(
     .clk_i(clk_i)
    ,.rst_i(rst_i)

    // Inport to outport handshake (connected to core)
    ,.inport_wr_i(mem_out_wr_w)
    ,.inport_rd_i(mem_out_rd_w)
    ,.inport_addr_i(mem_out_addr_w)
    ,.inport_write_data_i(mem_out_write_data_w)
    ,.inport_accept_o(mem_out_accept_w)
    ,.inport_ack_o(mem_out_ack_w)
    ,.inport_error_o(mem_out_error_w)
    ,.inport_read_data_o(mem_out_read_data_w)

    // AXI master outputs (top-level)
    ,.outport_awvalid_o(outport_awvalid_o)
    ,.outport_awaddr_o(outport_awaddr_o)
    ,.outport_awid_o(outport_awid_o)
    ,.outport_awlen_o(outport_awlen_o)
    ,.outport_awburst_o(outport_awburst_o)
    ,.outport_wvalid_o(outport_wvalid_o)
    ,.outport_wdata_o(outport_wdata_o)
    ,.outport_wstrb_o(outport_wstrb_o)
    ,.outport_wlast_o(outport_wlast_o)
    ,.outport_bready_o(outport_bready_o)
    ,.outport_arvalid_o(outport_arvalid_o)
    ,.outport_araddr_o(outport_araddr_o)
    ,.outport_arid_o(outport_arid_o)
    ,.outport_arlen_o(outport_arlen_o)
    ,.outport_arburst_o(outport_arburst_o)
    ,.outport_rready_o(outport_rready_o)

    // AXI master inputs (top-level)
    ,.outport_awready_i(outport_awready_i)
    ,.outport_wready_i(outport_wready_i)
    ,.outport_bvalid_i(outport_bvalid_i)
    ,.outport_bresp_i(outport_bresp_i)
    ,.outport_bid_i(outport_bid_i)
    ,.outport_arready_i(outport_arready_i)
    ,.outport_rvalid_i(outport_rvalid_i)
    ,.outport_rdata_i(outport_rdata_i)
    ,.outport_rresp_i(outport_rresp_i)
    ,.outport_rid_i(outport_rid_i)
    ,.outport_rlast_i(outport_rlast_i)
);
`endif

endmodule
