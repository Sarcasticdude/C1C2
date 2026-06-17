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

    // --- CACHE CORE OUTPORT (256-bit wide; external l2_cache_outport in
    //     data_path.sv converts to AXI bursts, regardless of USE_MIG_DDR2)
    ,output          mem_out_wr_o
    ,output          mem_out_rd_o
    ,output [ 31:0]  mem_out_addr_o
    ,output [255:0]  mem_out_write_data_o
    ,input           mem_out_accept_i
    ,input           mem_out_ack_i
    ,input           mem_out_error_i
    ,input  [255:0]  mem_out_read_data_i
`ifdef STWCAP
    // STWCAP (2026-06-16): pass-through of the data-RAM write-port taps.
    ,output          dbg_dw_we_o
    ,output [31:0]   dbg_dw_strb_o
    ,output [15:0]   dbg_dw_addr_o
    ,output [ 3:0]   dbg_dw_state_o
    ,output [ 1:0]   dbg_dw_lane_o
    ,output [63:0]   dbg_dw_data_o
`endif
);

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

    // Core outport - exposed at top level (l2_cache_outport instantiated externally
    // in data_path.sv for both USE_MIG_DDR2 and non-MIG flows)
    ,.outport_wr_o(mem_out_wr_o)
    ,.outport_rd_o(mem_out_rd_o)
    ,.outport_addr_o(mem_out_addr_o)
    ,.outport_write_data_o(mem_out_write_data_o)
    ,.outport_accept_i(mem_out_accept_i)
    ,.outport_ack_i(mem_out_ack_i)
    ,.outport_error_i(mem_out_error_i)
    ,.outport_read_data_i(mem_out_read_data_i)
`ifdef STWCAP
    ,.dbg_dw_we_o(dbg_dw_we_o)
    ,.dbg_dw_strb_o(dbg_dw_strb_o)
    ,.dbg_dw_addr_o(dbg_dw_addr_o)
    ,.dbg_dw_state_o(dbg_dw_state_o)
    ,.dbg_dw_lane_o(dbg_dw_lane_o)
    ,.dbg_dw_data_o(dbg_dw_data_o)
`endif
);

endmodule
