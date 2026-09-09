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
`ifdef FENCEI_DCACHE_DRAIN
    // FENCEI_DCACHE_DRAIN (G8): a fence.i pulse from the core requests a full
    // dirty-line write-back of THIS (write-back) D-cache to DRAM, so the SEPARATE
    // I-cache master refills the freshly-written code from up-to-date DRAM instead
    // of a stale copy. ORs into the existing whole-cache flush FSM (same path the
    // debug-resume flush uses). Single-cycle level; the core gates the post-fence.i
    // refetch until the flush completes (store_settled_o high again). Inert when
    // the macro is off -> byte-identical.
    ,input           fencei_flush_i
`endif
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
`ifdef HPTW_STORE_ORDER_FIX
    // HPTW_STORE_ORDER_FIX (Layer 1): L2-commit-settled barrier, threaded up to
    // data_path where it ANDs with lsu_store_drained for the sfence.vma stall.
    ,output          store_settled_o
`endif
`ifdef HPTW_NATIVE_INTACK
    // HPTW_NATIVE_INTACK (2026-06-22): pass-through of the cache's data-coupled
    // internal read-hit ack (inport_ack_r), threaded up to data_path's HPTW glue
    // so the HPTW own-ack is derived from a signal that cannot skew relative to the
    // registered return data. See l2_cache_core_vipt.sv.
    ,output          inport_ack_internal_o
`endif
`ifdef STWCAP
    // STWCAP (2026-06-16): pass-through of the data-RAM write-port taps.
    ,output          dbg_dw_we_o
    ,output [31:0]   dbg_dw_strb_o
    ,output [15:0]   dbg_dw_addr_o
    ,output [ 3:0]   dbg_dw_state_o
    ,output [ 1:0]   dbg_dw_lane_o
    ,output [63:0]   dbg_dw_data_o
`endif
`ifdef L2LKDBG
    // L2LKDBG (2026-06-21): pass-through of the STATE_LOOKUP accept/escape taps.
    ,output [10:0]   dbg_lk_o
`endif
`ifdef DIAG_MEM
    // DIAG_MEM (2026-06-19): pass-through of the L2 data-RAM STORAGE + READ-OUT taps.
    ,output [63:0]   dbg_m_rdata_o
    ,output [63:0]   dbg_m_data_rd_o
    ,output [63:0]   dbg_m_wdata_o
    ,output [13:0]   dbg_m_raddr_o
    ,output [13:0]   dbg_m_waddr_o
    ,output [ 7:0]   dbg_m_wbe_o
    ,output          dbg_m_re_o
    ,output          dbg_m_we_o
    ,output          dbg_m_ack_o
    ,output          dbg_m_rd_rowtrans_o
    ,output [ 3:0]   dbg_m_data_rd_hi_o
    ,output          dbg_m_rd_drop_o
    ,output          dbg_m_rd_rowtrans_drop_o
    ,output [ 3:0]   dbg_m_wayhit_o
`endif
`ifdef DIAG_CONSUME
    // DIAG_CONSUME (2026-06-19): pass-through of the STAGE-1 consume tap (data_r).
    ,output [63:0]   dbg_c_data_r_o
`endif
);

reg dbg_mode_q;

always @ (posedge clk_i )
if (rst_i)
    dbg_mode_q <= 1'b0;
else
    dbg_mode_q <= dbg_mode_i;

`ifdef FENCEI_DCACHE_DRAIN
// G8: a fence.i request triggers the same whole-cache (dirty-writeback) flush the
// debug-resume edge uses. The flush FSM walks every set, evicts dirty lines to
// DRAM, then returns to STATE_LOOKUP — a true D$->DRAM drain barrier.
wire flush_w = (!dbg_mode_i & dbg_mode_q) | fencei_flush_i;
`else
wire flush_w = !dbg_mode_i & dbg_mode_q;
`endif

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
`ifdef HPTW_STORE_ORDER_FIX
    ,.store_settled_o(store_settled_o)
`endif
`ifdef HPTW_NATIVE_INTACK
    ,.inport_ack_internal_o(inport_ack_internal_o)
`endif
`ifdef STWCAP
    ,.dbg_dw_we_o(dbg_dw_we_o)
    ,.dbg_dw_strb_o(dbg_dw_strb_o)
    ,.dbg_dw_addr_o(dbg_dw_addr_o)
    ,.dbg_dw_state_o(dbg_dw_state_o)
    ,.dbg_dw_lane_o(dbg_dw_lane_o)
    ,.dbg_dw_data_o(dbg_dw_data_o)
`endif
`ifdef L2LKDBG
    ,.dbg_lk_o(dbg_lk_o)
`endif
`ifdef DIAG_MEM
    ,.dbg_m_rdata_o(dbg_m_rdata_o)
    ,.dbg_m_data_rd_o(dbg_m_data_rd_o)
    ,.dbg_m_wdata_o(dbg_m_wdata_o)
    ,.dbg_m_raddr_o(dbg_m_raddr_o)
    ,.dbg_m_waddr_o(dbg_m_waddr_o)
    ,.dbg_m_wbe_o(dbg_m_wbe_o)
    ,.dbg_m_re_o(dbg_m_re_o)
    ,.dbg_m_we_o(dbg_m_we_o)
    ,.dbg_m_ack_o(dbg_m_ack_o)
    ,.dbg_m_rd_rowtrans_o(dbg_m_rd_rowtrans_o)
    ,.dbg_m_data_rd_hi_o(dbg_m_data_rd_hi_o)
    ,.dbg_m_rd_drop_o(dbg_m_rd_drop_o)
    ,.dbg_m_rd_rowtrans_drop_o(dbg_m_rd_rowtrans_drop_o)
    ,.dbg_m_wayhit_o(dbg_m_wayhit_o)
`endif
`ifdef DIAG_CONSUME
    ,.dbg_c_data_r_o(dbg_c_data_r_o)
`endif
);

endmodule
