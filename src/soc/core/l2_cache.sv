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
    // FENCEI_DCACHE_DRAIN (G8): a fence.i pulse from the core requests a full
    // dirty-line write-back of THIS (write-back) D-cache to DRAM, so the SEPARATE
    // I-cache master refills the freshly-written code from up-to-date DRAM instead
    // of a stale copy. ORs into the existing whole-cache flush FSM (same path the
    // debug-resume flush uses). Single-cycle level; the core gates the post-fence.i
    // refetch until the flush completes (store_settled_o high again). Inert when
    // the macro is off -> byte-identical.
    ,input           fencei_flush_i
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
    // HPTW_STORE_ORDER_FIX (Layer 1): L2-commit-settled barrier, threaded up to
    // data_path where it ANDs with lsu_store_drained for the sfence.vma stall.
    ,output          store_settled_o
    // Pass-through of the cache's data-coupled
    // internal read-hit ack (inport_ack_r), threaded up to data_path's HPTW glue
    // so the HPTW own-ack is derived from a signal that cannot skew relative to the
    // registered return data. See l2_cache_core_vipt.sv.
    ,output          inport_ack_internal_o
);

reg dbg_mode_q;

always @ (posedge clk_i )
if (rst_i)
    dbg_mode_q <= 1'b0;
else
    dbg_mode_q <= dbg_mode_i;

// G8: a fence.i request triggers the same whole-cache (dirty-writeback) flush the
// debug-resume edge uses. The flush FSM walks every set, evicts dirty lines to
// DRAM, then returns to STATE_LOOKUP — a true D$->DRAM drain barrier.
wire flush_w = (!dbg_mode_i & dbg_mode_q) | fencei_flush_i;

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
    ,.store_settled_o(store_settled_o)
    ,.inport_ack_internal_o(inport_ack_internal_o)
);

endmodule
