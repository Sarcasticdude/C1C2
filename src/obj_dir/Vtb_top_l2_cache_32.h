// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Vtb_top.h for the primary calling header

#ifndef VERILATED_VTB_TOP_L2_CACHE_32_H_
#define VERILATED_VTB_TOP_L2_CACHE_32_H_  // guard

#include "verilated.h"
#include "verilated_timing.h"
class Vtb_top_l2_cache_core_32_vipt;


class Vtb_top__Syms;

class alignas(VL_CACHE_LINE_BYTES) Vtb_top_l2_cache_32 final : public VerilatedModule {
  public:
    // CELLS
    Vtb_top_l2_cache_core_32_vipt* u_core;

    // DESIGN SPECIFIC STATE
    VL_IN8(__PVT__clk_i,0,0);
    VL_IN8(__PVT__rst_i,0,0);
    VL_IN8(__PVT__dbg_mode_i,0,0);
    VL_IN8(__PVT__SelHPTW,0,0);
    VL_IN8(__PVT__inport_rd_i,0,0);
    VL_IN8(__PVT__inport_wr_i,3,0);
    VL_OUT8(__PVT__inport_accept_o,0,0);
    VL_OUT8(__PVT__inport_ack_o,0,0);
    VL_OUT8(__PVT__inport_error_o,0,0);
    VL_OUT8(__PVT__outport_awvalid_o,0,0);
    VL_OUT8(__PVT__outport_awid_o,3,0);
    VL_OUT8(__PVT__outport_awlen_o,7,0);
    VL_OUT8(__PVT__outport_awburst_o,1,0);
    VL_OUT8(__PVT__outport_wvalid_o,0,0);
    VL_OUT8(__PVT__outport_wstrb_o,7,0);
    VL_OUT8(__PVT__outport_wlast_o,0,0);
    VL_OUT8(__PVT__outport_bready_o,0,0);
    VL_OUT8(__PVT__outport_arvalid_o,0,0);
    VL_OUT8(__PVT__outport_arid_o,3,0);
    VL_OUT8(__PVT__outport_arlen_o,7,0);
    VL_OUT8(__PVT__outport_arburst_o,1,0);
    VL_OUT8(__PVT__outport_rready_o,0,0);
    VL_IN8(__PVT__outport_awready_i,0,0);
    VL_IN8(__PVT__outport_wready_i,0,0);
    VL_IN8(__PVT__outport_bvalid_i,0,0);
    VL_IN8(__PVT__outport_bresp_i,1,0);
    VL_IN8(__PVT__outport_bid_i,3,0);
    VL_IN8(__PVT__outport_arready_i,0,0);
    VL_IN8(__PVT__outport_rvalid_i,0,0);
    VL_IN8(__PVT__outport_rresp_i,1,0);
    VL_IN8(__PVT__outport_rid_i,3,0);
    VL_IN8(__PVT__outport_rlast_i,0,0);
    CData/*0:0*/ __PVT__mem_out_accept_w;
    CData/*0:0*/ __PVT__mem_out_ack_w;
    CData/*0:0*/ __PVT__dbg_mode_q;
    CData/*0:0*/ __PVT__u_egress__DOT__req_valid_w;
    CData/*0:0*/ __PVT__u_egress__DOT__req_accept_w;
    CData/*0:0*/ u_egress__DOT____Vcellinp__u_req__push_i;
    CData/*0:0*/ __PVT__u_egress__DOT__awvalid_q;
    CData/*0:0*/ __PVT__u_egress__DOT__write_active_q;
    CData/*1:0*/ __PVT__u_egress__DOT__write_beat_q;
    CData/*0:0*/ __PVT__u_egress__DOT__write_pending_q;
    CData/*0:0*/ __PVT__u_egress__DOT__read_active_q;
    CData/*1:0*/ __PVT__u_egress__DOT__read_beat_q;
    CData/*0:0*/ __PVT__u_egress__DOT__read_done_q;
    CData/*0:0*/ __PVT__u_egress__DOT__read_error_q;
    CData/*0:0*/ __PVT__u_egress__DOT__read_block_w;
    CData/*0:0*/ __PVT__u_egress__DOT__early_wr_ack_q;
    CData/*0:0*/ u_egress__DOT____VdfgTmp_h50e08f67__0;
    CData/*0:0*/ __PVT__u_egress__DOT__u_req__DOT__rd_ptr;
    CData/*0:0*/ __PVT__u_egress__DOT__u_req__DOT__wr_ptr;
    CData/*1:0*/ __PVT__u_egress__DOT__u_req__DOT__count;
    VL_IN(__PVT__inport_addr_i,31,0);
    VL_IN(__PVT__inport_data_wr_i,31,0);
    VL_OUT(__PVT__inport_data_rd_o,31,0);
    VL_OUT(__PVT__outport_awaddr_o,31,0);
    VL_OUT(__PVT__outport_araddr_o,31,0);
    VlWide<10>/*288:0*/ u_egress__DOT____Vcellout__u_req__data_out_o;
    IData/*31:0*/ __PVT__u_egress__DOT__write_addr_q;
    VlWide<8>/*255:0*/ __PVT__u_egress__DOT__write_data_q;
    VlWide<8>/*255:0*/ __PVT__u_egress__DOT__read_data_q;
    VL_OUT64(__PVT__outport_wdata_o,63,0);
    VL_IN64(__PVT__outport_rdata_i,63,0);
    VlUnpacked<VlWide<10>/*288:0*/, 2> __PVT__u_egress__DOT__u_req__DOT__ram;

    // INTERNAL VARIABLES
    Vtb_top__Syms* const vlSymsp;

    // CONSTRUCTORS
    Vtb_top_l2_cache_32(Vtb_top__Syms* symsp, const char* v__name);
    ~Vtb_top_l2_cache_32();
    VL_UNCOPYABLE(Vtb_top_l2_cache_32);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
};


#endif  // guard
