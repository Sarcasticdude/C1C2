// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vtb_top.h for the primary calling header

#include "Vtb_top__pch.h"
#include "Vtb_top_l2_cache_32.h"

VL_ATTR_COLD void Vtb_top_l2_cache_32___stl_sequent__TOP__tb_top__DUT__rv64imac_core_inst__u_icache__0(Vtb_top_l2_cache_32* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+            Vtb_top_l2_cache_32___stl_sequent__TOP__tb_top__DUT__rv64imac_core_inst__u_icache__0\n"); );
    // Init
    CData/*0:0*/ __PVT__outport_wvalid_o;
    __PVT__outport_wvalid_o = 0;
    // Body
    __PVT__outport_wvalid_o = vlSelf->__PVT__u_egress__DOT__write_active_q;
    vlSelf->__PVT__mem_out_accept_w = (2U != (IData)(vlSelf->__PVT__u_egress__DOT__u_req__DOT__count));
    vlSelf->__PVT__u_egress__DOT__req_valid_w = (0U 
                                                 != (IData)(vlSelf->__PVT__u_egress__DOT__u_req__DOT__count));
    vlSelf->__PVT__mem_out_ack_w = ((IData)(vlSelf->__PVT__u_egress__DOT__early_wr_ack_q) 
                                    | (IData)(vlSelf->__PVT__u_egress__DOT__read_done_q));
    vlSelf->u_egress__DOT____VdfgTmp_h50e08f67__0 = 
        ((IData)(vlSelf->__PVT__u_egress__DOT__write_active_q) 
         | (IData)(vlSelf->__PVT__u_egress__DOT__write_pending_q));
    vlSelf->u_egress__DOT____Vcellout__u_req__data_out_o[0U] 
        = vlSelf->__PVT__u_egress__DOT__u_req__DOT__ram
        [vlSelf->__PVT__u_egress__DOT__u_req__DOT__rd_ptr][0U];
    vlSelf->u_egress__DOT____Vcellout__u_req__data_out_o[1U] 
        = vlSelf->__PVT__u_egress__DOT__u_req__DOT__ram
        [vlSelf->__PVT__u_egress__DOT__u_req__DOT__rd_ptr][1U];
    vlSelf->u_egress__DOT____Vcellout__u_req__data_out_o[2U] 
        = vlSelf->__PVT__u_egress__DOT__u_req__DOT__ram
        [vlSelf->__PVT__u_egress__DOT__u_req__DOT__rd_ptr][2U];
    vlSelf->u_egress__DOT____Vcellout__u_req__data_out_o[3U] 
        = vlSelf->__PVT__u_egress__DOT__u_req__DOT__ram
        [vlSelf->__PVT__u_egress__DOT__u_req__DOT__rd_ptr][3U];
    vlSelf->u_egress__DOT____Vcellout__u_req__data_out_o[4U] 
        = vlSelf->__PVT__u_egress__DOT__u_req__DOT__ram
        [vlSelf->__PVT__u_egress__DOT__u_req__DOT__rd_ptr][4U];
    vlSelf->u_egress__DOT____Vcellout__u_req__data_out_o[5U] 
        = vlSelf->__PVT__u_egress__DOT__u_req__DOT__ram
        [vlSelf->__PVT__u_egress__DOT__u_req__DOT__rd_ptr][5U];
    vlSelf->u_egress__DOT____Vcellout__u_req__data_out_o[6U] 
        = vlSelf->__PVT__u_egress__DOT__u_req__DOT__ram
        [vlSelf->__PVT__u_egress__DOT__u_req__DOT__rd_ptr][6U];
    vlSelf->u_egress__DOT____Vcellout__u_req__data_out_o[7U] 
        = vlSelf->__PVT__u_egress__DOT__u_req__DOT__ram
        [vlSelf->__PVT__u_egress__DOT__u_req__DOT__rd_ptr][7U];
    vlSelf->u_egress__DOT____Vcellout__u_req__data_out_o[8U] 
        = vlSelf->__PVT__u_egress__DOT__u_req__DOT__ram
        [vlSelf->__PVT__u_egress__DOT__u_req__DOT__rd_ptr][8U];
    vlSelf->u_egress__DOT____Vcellout__u_req__data_out_o[9U] 
        = vlSelf->__PVT__u_egress__DOT__u_req__DOT__ram
        [vlSelf->__PVT__u_egress__DOT__u_req__DOT__rd_ptr][9U];
    vlSelf->__PVT__u_egress__DOT__read_block_w = ((IData)(vlSelf->u_egress__DOT____VdfgTmp_h50e08f67__0) 
                                                  & (vlSelf->__PVT__u_egress__DOT__write_addr_q 
                                                     == 
                                                     vlSelf->u_egress__DOT____Vcellout__u_req__data_out_o[0U]));
    vlSelf->__PVT__outport_arvalid_o = ((0U != (IData)(vlSelf->__PVT__u_egress__DOT__u_req__DOT__count)) 
                                        & ((~ ((IData)(vlSelf->__PVT__u_egress__DOT__read_active_q) 
                                               | ((IData)(vlSelf->__PVT__u_egress__DOT__read_done_q) 
                                                  | (IData)(vlSelf->__PVT__u_egress__DOT__read_block_w)))) 
                                           & vlSelf->u_egress__DOT____Vcellout__u_req__data_out_o[9U]));
}

VL_ATTR_COLD void Vtb_top_l2_cache_32___ctor_var_reset(Vtb_top_l2_cache_32* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+            Vtb_top_l2_cache_32___ctor_var_reset\n"); );
    // Body
    vlSelf->__PVT__clk_i = VL_RAND_RESET_I(1);
    vlSelf->__PVT__rst_i = VL_RAND_RESET_I(1);
    vlSelf->__PVT__dbg_mode_i = VL_RAND_RESET_I(1);
    vlSelf->__PVT__SelHPTW = VL_RAND_RESET_I(1);
    vlSelf->__PVT__inport_addr_i = VL_RAND_RESET_I(32);
    vlSelf->__PVT__inport_data_wr_i = VL_RAND_RESET_I(32);
    vlSelf->__PVT__inport_rd_i = VL_RAND_RESET_I(1);
    vlSelf->__PVT__inport_wr_i = VL_RAND_RESET_I(4);
    vlSelf->__PVT__inport_data_rd_o = VL_RAND_RESET_I(32);
    vlSelf->__PVT__inport_accept_o = VL_RAND_RESET_I(1);
    vlSelf->__PVT__inport_ack_o = VL_RAND_RESET_I(1);
    vlSelf->__PVT__inport_error_o = VL_RAND_RESET_I(1);
    vlSelf->__PVT__outport_awvalid_o = VL_RAND_RESET_I(1);
    vlSelf->__PVT__outport_awaddr_o = VL_RAND_RESET_I(32);
    vlSelf->__PVT__outport_awid_o = VL_RAND_RESET_I(4);
    vlSelf->__PVT__outport_awlen_o = VL_RAND_RESET_I(8);
    vlSelf->__PVT__outport_awburst_o = VL_RAND_RESET_I(2);
    vlSelf->__PVT__outport_wvalid_o = VL_RAND_RESET_I(1);
    vlSelf->__PVT__outport_wdata_o = VL_RAND_RESET_Q(64);
    vlSelf->__PVT__outport_wstrb_o = VL_RAND_RESET_I(8);
    vlSelf->__PVT__outport_wlast_o = VL_RAND_RESET_I(1);
    vlSelf->__PVT__outport_bready_o = VL_RAND_RESET_I(1);
    vlSelf->__PVT__outport_arvalid_o = VL_RAND_RESET_I(1);
    vlSelf->__PVT__outport_araddr_o = VL_RAND_RESET_I(32);
    vlSelf->__PVT__outport_arid_o = VL_RAND_RESET_I(4);
    vlSelf->__PVT__outport_arlen_o = VL_RAND_RESET_I(8);
    vlSelf->__PVT__outport_arburst_o = VL_RAND_RESET_I(2);
    vlSelf->__PVT__outport_rready_o = VL_RAND_RESET_I(1);
    vlSelf->__PVT__outport_awready_i = VL_RAND_RESET_I(1);
    vlSelf->__PVT__outport_wready_i = VL_RAND_RESET_I(1);
    vlSelf->__PVT__outport_bvalid_i = VL_RAND_RESET_I(1);
    vlSelf->__PVT__outport_bresp_i = VL_RAND_RESET_I(2);
    vlSelf->__PVT__outport_bid_i = VL_RAND_RESET_I(4);
    vlSelf->__PVT__outport_arready_i = VL_RAND_RESET_I(1);
    vlSelf->__PVT__outport_rvalid_i = VL_RAND_RESET_I(1);
    vlSelf->__PVT__outport_rdata_i = VL_RAND_RESET_Q(64);
    vlSelf->__PVT__outport_rresp_i = VL_RAND_RESET_I(2);
    vlSelf->__PVT__outport_rid_i = VL_RAND_RESET_I(4);
    vlSelf->__PVT__outport_rlast_i = VL_RAND_RESET_I(1);
    vlSelf->__PVT__mem_out_accept_w = VL_RAND_RESET_I(1);
    vlSelf->__PVT__mem_out_ack_w = VL_RAND_RESET_I(1);
    vlSelf->__PVT__dbg_mode_q = VL_RAND_RESET_I(1);
    vlSelf->__PVT__u_egress__DOT__req_valid_w = VL_RAND_RESET_I(1);
    vlSelf->__PVT__u_egress__DOT__req_accept_w = VL_RAND_RESET_I(1);
    VL_RAND_RESET_W(289, vlSelf->u_egress__DOT____Vcellout__u_req__data_out_o);
    vlSelf->u_egress__DOT____Vcellinp__u_req__push_i = VL_RAND_RESET_I(1);
    vlSelf->__PVT__u_egress__DOT__awvalid_q = VL_RAND_RESET_I(1);
    vlSelf->__PVT__u_egress__DOT__write_active_q = VL_RAND_RESET_I(1);
    vlSelf->__PVT__u_egress__DOT__write_beat_q = VL_RAND_RESET_I(2);
    vlSelf->__PVT__u_egress__DOT__write_pending_q = VL_RAND_RESET_I(1);
    vlSelf->__PVT__u_egress__DOT__write_addr_q = VL_RAND_RESET_I(32);
    VL_RAND_RESET_W(256, vlSelf->__PVT__u_egress__DOT__write_data_q);
    vlSelf->__PVT__u_egress__DOT__read_active_q = VL_RAND_RESET_I(1);
    vlSelf->__PVT__u_egress__DOT__read_beat_q = VL_RAND_RESET_I(2);
    VL_RAND_RESET_W(256, vlSelf->__PVT__u_egress__DOT__read_data_q);
    vlSelf->__PVT__u_egress__DOT__read_done_q = VL_RAND_RESET_I(1);
    vlSelf->__PVT__u_egress__DOT__read_error_q = VL_RAND_RESET_I(1);
    vlSelf->__PVT__u_egress__DOT__read_block_w = VL_RAND_RESET_I(1);
    vlSelf->__PVT__u_egress__DOT__early_wr_ack_q = VL_RAND_RESET_I(1);
    vlSelf->u_egress__DOT____VdfgTmp_h50e08f67__0 = 0;
    for (int __Vi0 = 0; __Vi0 < 2; ++__Vi0) {
        VL_RAND_RESET_W(289, vlSelf->__PVT__u_egress__DOT__u_req__DOT__ram[__Vi0]);
    }
    vlSelf->__PVT__u_egress__DOT__u_req__DOT__rd_ptr = VL_RAND_RESET_I(1);
    vlSelf->__PVT__u_egress__DOT__u_req__DOT__wr_ptr = VL_RAND_RESET_I(1);
    vlSelf->__PVT__u_egress__DOT__u_req__DOT__count = VL_RAND_RESET_I(2);
}
