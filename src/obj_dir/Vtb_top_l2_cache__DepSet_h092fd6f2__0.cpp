// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vtb_top.h for the primary calling header

#include "Vtb_top__pch.h"
#include "Vtb_top__Syms.h"
#include "Vtb_top_l2_cache.h"

VL_INLINE_OPT void Vtb_top_l2_cache___act_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__0(Vtb_top_l2_cache* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+              Vtb_top_l2_cache___act_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__0\n"); );
    // Body
    vlSelf->__PVT__u_egress__DOT__req_accept_w = ((1U 
                                                   & vlSelf->u_egress__DOT____Vcellout__u_req__data_out_o[9U])
                                                   ? 
                                                  ((IData)(vlSelf->__PVT__outport_arvalid_o) 
                                                   & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__slv_resp_o[2U] 
                                                      >> 0x12U))
                                                   : 
                                                  ((~ 
                                                    (vlSelf->u_egress__DOT____Vcellout__u_req__data_out_o[9U] 
                                                     | (IData)(vlSelf->u_egress__DOT____VdfgTmp_h50e08f67__0))) 
                                                   & (0U 
                                                      != (IData)(vlSelf->__PVT__u_egress__DOT__u_req__DOT__count))));
}

extern const VlWide<8>/*255:0*/ Vtb_top__ConstPool__CONST_h9e67c271_0;

VL_INLINE_OPT void Vtb_top_l2_cache___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__0(Vtb_top_l2_cache* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+              Vtb_top_l2_cache___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__0\n"); );
    // Init
    CData/*0:0*/ __Vdly__u_egress__DOT__write_active_q;
    __Vdly__u_egress__DOT__write_active_q = 0;
    CData/*1:0*/ __Vdly__u_egress__DOT__write_beat_q;
    __Vdly__u_egress__DOT__write_beat_q = 0;
    CData/*0:0*/ __Vdly__u_egress__DOT__awvalid_q;
    __Vdly__u_egress__DOT__awvalid_q = 0;
    CData/*0:0*/ __Vdly__u_egress__DOT__read_active_q;
    __Vdly__u_egress__DOT__read_active_q = 0;
    CData/*1:0*/ __Vdly__u_egress__DOT__read_beat_q;
    __Vdly__u_egress__DOT__read_beat_q = 0;
    CData/*1:0*/ __Vdly__u_egress__DOT__u_req__DOT__count;
    __Vdly__u_egress__DOT__u_req__DOT__count = 0;
    CData/*0:0*/ __Vdlyvdim0__u_egress__DOT__u_req__DOT__ram__v0;
    __Vdlyvdim0__u_egress__DOT__u_req__DOT__ram__v0 = 0;
    VlWide<10>/*288:0*/ __Vdlyvval__u_egress__DOT__u_req__DOT__ram__v0;
    VL_ZERO_W(289, __Vdlyvval__u_egress__DOT__u_req__DOT__ram__v0);
    CData/*0:0*/ __Vdlyvset__u_egress__DOT__u_req__DOT__ram__v0;
    __Vdlyvset__u_egress__DOT__u_req__DOT__ram__v0 = 0;
    // Body
    __Vdly__u_egress__DOT__read_beat_q = vlSelf->__PVT__u_egress__DOT__read_beat_q;
    __Vdly__u_egress__DOT__u_req__DOT__count = vlSelf->__PVT__u_egress__DOT__u_req__DOT__count;
    __Vdly__u_egress__DOT__write_beat_q = vlSelf->__PVT__u_egress__DOT__write_beat_q;
    __Vdly__u_egress__DOT__read_active_q = vlSelf->__PVT__u_egress__DOT__read_active_q;
    __Vdlyvset__u_egress__DOT__u_req__DOT__ram__v0 = 0U;
    __Vdly__u_egress__DOT__awvalid_q = vlSelf->__PVT__u_egress__DOT__awvalid_q;
    __Vdly__u_egress__DOT__write_active_q = vlSelf->__PVT__u_egress__DOT__write_active_q;
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if (vlSelf->__PVT__u_egress__DOT__read_active_q) {
            if (((IData)(vlSelf->__PVT__u_egress__DOT__read_active_q) 
                 & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__slv_resp_o[2U] 
                    >> 8U))) {
                __Vdly__u_egress__DOT__read_beat_q 
                    = (3U & ((IData)(1U) + (IData)(vlSelf->__PVT__u_egress__DOT__read_beat_q)));
            }
            if ((((IData)(vlSelf->__PVT__u_egress__DOT__read_active_q) 
                  & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__slv_resp_o[2U] 
                     >> 8U)) & (0U != (3U & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__slv_resp_o[0U] 
                                             >> 2U))))) {
                vlSelf->__PVT__u_egress__DOT__read_error_q = 1U;
            }
        } else {
            __Vdly__u_egress__DOT__read_beat_q = 0U;
            vlSelf->__PVT__u_egress__DOT__read_error_q = 0U;
        }
        if ((((IData)(vlSelf->u_egress__DOT____Vcellinp__u_req__push_i) 
              & (IData)(vlSelf->__PVT__mem_out_accept_w)) 
             & (~ ((IData)(vlSelf->__PVT__u_egress__DOT__req_accept_w) 
                   & (IData)(vlSelf->__PVT__u_egress__DOT__req_valid_w))))) {
            __Vdly__u_egress__DOT__u_req__DOT__count 
                = (3U & ((IData)(1U) + (IData)(vlSelf->__PVT__u_egress__DOT__u_req__DOT__count)));
        } else if (((~ ((IData)(vlSelf->u_egress__DOT____Vcellinp__u_req__push_i) 
                        & (IData)(vlSelf->__PVT__mem_out_accept_w))) 
                    & ((IData)(vlSelf->__PVT__u_egress__DOT__req_accept_w) 
                       & (IData)(vlSelf->__PVT__u_egress__DOT__req_valid_w)))) {
            __Vdly__u_egress__DOT__u_req__DOT__count 
                = (3U & ((IData)(vlSelf->__PVT__u_egress__DOT__u_req__DOT__count) 
                         - (IData)(1U)));
        }
        if (vlSelf->__PVT__u_egress__DOT__write_active_q) {
            if (((IData)(vlSelf->__PVT__u_egress__DOT__write_active_q) 
                 & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__slv_resp_o[2U] 
                    >> 0x11U))) {
                __Vdly__u_egress__DOT__write_beat_q 
                    = (3U & ((IData)(1U) + (IData)(vlSelf->__PVT__u_egress__DOT__write_beat_q)));
            }
        } else {
            __Vdly__u_egress__DOT__write_beat_q = 0U;
        }
        if (((IData)(vlSelf->__PVT__u_egress__DOT__req_accept_w) 
             & (0U != (IData)(vlSelf->__PVT__u_egress__DOT__u_req__DOT__count)))) {
            vlSelf->__PVT__u_egress__DOT__u_req__DOT__rd_ptr 
                = (1U & ((IData)(1U) + (IData)(vlSelf->__PVT__u_egress__DOT__u_req__DOT__rd_ptr)));
        }
        if (((((((0U != (IData)(vlSelf->__PVT__u_egress__DOT__u_req__DOT__count)) 
                 & vlSelf->u_egress__DOT____Vcellout__u_req__data_out_o[9U]) 
                & (~ (IData)(vlSelf->__PVT__u_egress__DOT__read_active_q))) 
               & (~ (IData)(vlSelf->__PVT__u_egress__DOT__read_done_q))) 
              & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__slv_resp_o[2U] 
                 >> 0x12U)) & (~ (IData)(vlSelf->__PVT__u_egress__DOT__read_block_w)))) {
            __Vdly__u_egress__DOT__read_active_q = 1U;
        } else if ((((IData)(vlSelf->__PVT__u_egress__DOT__read_active_q) 
                     & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__slv_resp_o[2U] 
                        >> 8U)) & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__slv_resp_o[0U] 
                                   >> 1U))) {
            __Vdly__u_egress__DOT__read_active_q = 0U;
        }
        if (((IData)(vlSelf->u_egress__DOT____Vcellinp__u_req__push_i) 
             & (2U != (IData)(vlSelf->__PVT__u_egress__DOT__u_req__DOT__count)))) {
            __Vdlyvval__u_egress__DOT__u_req__DOT__ram__v0[0U] 
                = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__outport_addr_o;
            __Vdlyvval__u_egress__DOT__u_req__DOT__ram__v0[1U] 
                = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__outport_write_data_o[0U];
            __Vdlyvval__u_egress__DOT__u_req__DOT__ram__v0[2U] 
                = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__outport_write_data_o[1U];
            __Vdlyvval__u_egress__DOT__u_req__DOT__ram__v0[3U] 
                = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__outport_write_data_o[2U];
            __Vdlyvval__u_egress__DOT__u_req__DOT__ram__v0[4U] 
                = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__outport_write_data_o[3U];
            __Vdlyvval__u_egress__DOT__u_req__DOT__ram__v0[5U] 
                = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__outport_write_data_o[4U];
            __Vdlyvval__u_egress__DOT__u_req__DOT__ram__v0[6U] 
                = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__outport_write_data_o[5U];
            __Vdlyvval__u_egress__DOT__u_req__DOT__ram__v0[7U] 
                = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__outport_write_data_o[6U];
            __Vdlyvval__u_egress__DOT__u_req__DOT__ram__v0[8U] 
                = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__outport_write_data_o[7U];
            __Vdlyvval__u_egress__DOT__u_req__DOT__ram__v0[9U] 
                = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__outport_rd_o;
            __Vdlyvset__u_egress__DOT__u_req__DOT__ram__v0 = 1U;
            __Vdlyvdim0__u_egress__DOT__u_req__DOT__ram__v0 
                = vlSelf->__PVT__u_egress__DOT__u_req__DOT__wr_ptr;
            vlSelf->__PVT__u_egress__DOT__u_req__DOT__wr_ptr 
                = (1U & ((IData)(1U) + (IData)(vlSelf->__PVT__u_egress__DOT__u_req__DOT__wr_ptr)));
        }
        if (((((0U != (IData)(vlSelf->__PVT__u_egress__DOT__u_req__DOT__count)) 
               & (~ vlSelf->u_egress__DOT____Vcellout__u_req__data_out_o[9U])) 
              & (~ (IData)(vlSelf->__PVT__u_egress__DOT__write_active_q))) 
             & (~ (IData)(vlSelf->__PVT__u_egress__DOT__write_pending_q)))) {
            __Vdly__u_egress__DOT__awvalid_q = 1U;
            __Vdly__u_egress__DOT__write_active_q = 1U;
            vlSelf->__PVT__u_egress__DOT__write_data_q[0U] 
                = vlSelf->u_egress__DOT____Vcellout__u_req__data_out_o[1U];
            vlSelf->__PVT__u_egress__DOT__write_data_q[1U] 
                = vlSelf->u_egress__DOT____Vcellout__u_req__data_out_o[2U];
            vlSelf->__PVT__u_egress__DOT__write_data_q[2U] 
                = vlSelf->u_egress__DOT____Vcellout__u_req__data_out_o[3U];
            vlSelf->__PVT__u_egress__DOT__write_data_q[3U] 
                = vlSelf->u_egress__DOT____Vcellout__u_req__data_out_o[4U];
            vlSelf->__PVT__u_egress__DOT__write_data_q[4U] 
                = vlSelf->u_egress__DOT____Vcellout__u_req__data_out_o[5U];
            vlSelf->__PVT__u_egress__DOT__write_data_q[5U] 
                = vlSelf->u_egress__DOT____Vcellout__u_req__data_out_o[6U];
            vlSelf->__PVT__u_egress__DOT__write_data_q[6U] 
                = vlSelf->u_egress__DOT____Vcellout__u_req__data_out_o[7U];
            vlSelf->__PVT__u_egress__DOT__write_data_q[7U] 
                = vlSelf->u_egress__DOT____Vcellout__u_req__data_out_o[8U];
            vlSelf->__PVT__u_egress__DOT__write_addr_q 
                = vlSelf->u_egress__DOT____Vcellout__u_req__data_out_o[0U];
        } else {
            if (((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__slv_resp_o[2U] 
                  >> 0x13U) & (IData)(vlSelf->__PVT__u_egress__DOT__awvalid_q))) {
                __Vdly__u_egress__DOT__awvalid_q = 0U;
            }
            if (((((IData)(vlSelf->__PVT__u_egress__DOT__write_active_q) 
                   & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__slv_resp_o[2U] 
                      >> 0x11U)) & (IData)(vlSelf->__PVT__outport_wvalid_o)) 
                 & (3U == (IData)(vlSelf->__PVT__u_egress__DOT__write_beat_q)))) {
                __Vdly__u_egress__DOT__write_active_q = 0U;
            }
        }
        if (((IData)(vlSelf->__PVT__u_egress__DOT__read_active_q) 
             & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__slv_resp_o[2U] 
                >> 8U))) {
            if ((2U & (IData)(vlSelf->__PVT__u_egress__DOT__read_beat_q))) {
                if ((1U & (IData)(vlSelf->__PVT__u_egress__DOT__read_beat_q))) {
                    vlSelf->__PVT__u_egress__DOT__read_data_q[6U] 
                        = (IData)((((QData)((IData)(
                                                    vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__slv_resp_o[2U])) 
                                    << 0x3cU) | (((QData)((IData)(
                                                                  vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__slv_resp_o[1U])) 
                                                  << 0x1cU) 
                                                 | ((QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__slv_resp_o[0U])) 
                                                    >> 4U))));
                    vlSelf->__PVT__u_egress__DOT__read_data_q[7U] 
                        = (IData)(((((QData)((IData)(
                                                     vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__slv_resp_o[2U])) 
                                     << 0x3cU) | (((QData)((IData)(
                                                                   vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__slv_resp_o[1U])) 
                                                   << 0x1cU) 
                                                  | ((QData)((IData)(
                                                                     vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__slv_resp_o[0U])) 
                                                     >> 4U))) 
                                   >> 0x20U));
                } else {
                    vlSelf->__PVT__u_egress__DOT__read_data_q[4U] 
                        = (IData)((((QData)((IData)(
                                                    vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__slv_resp_o[2U])) 
                                    << 0x3cU) | (((QData)((IData)(
                                                                  vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__slv_resp_o[1U])) 
                                                  << 0x1cU) 
                                                 | ((QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__slv_resp_o[0U])) 
                                                    >> 4U))));
                    vlSelf->__PVT__u_egress__DOT__read_data_q[5U] 
                        = (IData)(((((QData)((IData)(
                                                     vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__slv_resp_o[2U])) 
                                     << 0x3cU) | (((QData)((IData)(
                                                                   vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__slv_resp_o[1U])) 
                                                   << 0x1cU) 
                                                  | ((QData)((IData)(
                                                                     vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__slv_resp_o[0U])) 
                                                     >> 4U))) 
                                   >> 0x20U));
                }
            } else if ((1U & (IData)(vlSelf->__PVT__u_egress__DOT__read_beat_q))) {
                vlSelf->__PVT__u_egress__DOT__read_data_q[2U] 
                    = (IData)((((QData)((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__slv_resp_o[2U])) 
                                << 0x3cU) | (((QData)((IData)(
                                                              vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__slv_resp_o[1U])) 
                                              << 0x1cU) 
                                             | ((QData)((IData)(
                                                                vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__slv_resp_o[0U])) 
                                                >> 4U))));
                vlSelf->__PVT__u_egress__DOT__read_data_q[3U] 
                    = (IData)(((((QData)((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__slv_resp_o[2U])) 
                                 << 0x3cU) | (((QData)((IData)(
                                                               vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__slv_resp_o[1U])) 
                                               << 0x1cU) 
                                              | ((QData)((IData)(
                                                                 vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__slv_resp_o[0U])) 
                                                 >> 4U))) 
                               >> 0x20U));
            } else {
                vlSelf->__PVT__u_egress__DOT__read_data_q[0U] 
                    = (IData)((((QData)((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__slv_resp_o[2U])) 
                                << 0x3cU) | (((QData)((IData)(
                                                              vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__slv_resp_o[1U])) 
                                              << 0x1cU) 
                                             | ((QData)((IData)(
                                                                vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__slv_resp_o[0U])) 
                                                >> 4U))));
                vlSelf->__PVT__u_egress__DOT__read_data_q[1U] 
                    = (IData)(((((QData)((IData)(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__slv_resp_o[2U])) 
                                 << 0x3cU) | (((QData)((IData)(
                                                               vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__slv_resp_o[1U])) 
                                               << 0x1cU) 
                                              | ((QData)((IData)(
                                                                 vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__slv_resp_o[0U])) 
                                                 >> 4U))) 
                               >> 0x20U));
            }
        }
        if ((((IData)(vlSelf->__PVT__u_egress__DOT__write_active_q) 
              & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__slv_resp_o[2U] 
                 >> 0x11U)) & (3U == (IData)(vlSelf->__PVT__u_egress__DOT__write_beat_q)))) {
            vlSelf->__PVT__u_egress__DOT__write_pending_q = 1U;
        } else if ((0x10000U & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__slv_resp_o[2U])) {
            vlSelf->__PVT__u_egress__DOT__write_pending_q = 0U;
        }
        vlSelf->__PVT__dbg_mode_q = 0U;
        vlSelf->__PVT__u_egress__DOT__early_wr_ack_q 
            = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__outport_wr_o) 
               & (2U != (IData)(vlSelf->__PVT__u_egress__DOT__u_req__DOT__count)));
    } else {
        __Vdly__u_egress__DOT__read_beat_q = 0U;
        __Vdly__u_egress__DOT__u_req__DOT__count = 0U;
        __Vdly__u_egress__DOT__write_beat_q = 0U;
        vlSelf->__PVT__u_egress__DOT__u_req__DOT__rd_ptr = 0U;
        __Vdly__u_egress__DOT__read_active_q = 0U;
        vlSelf->__PVT__u_egress__DOT__u_req__DOT__wr_ptr = 0U;
        __Vdly__u_egress__DOT__awvalid_q = 0U;
        __Vdly__u_egress__DOT__write_active_q = 0U;
        vlSelf->__PVT__u_egress__DOT__read_data_q[0U] 
            = Vtb_top__ConstPool__CONST_h9e67c271_0[0U];
        vlSelf->__PVT__u_egress__DOT__read_data_q[1U] 
            = Vtb_top__ConstPool__CONST_h9e67c271_0[1U];
        vlSelf->__PVT__u_egress__DOT__read_data_q[2U] 
            = Vtb_top__ConstPool__CONST_h9e67c271_0[2U];
        vlSelf->__PVT__u_egress__DOT__read_data_q[3U] 
            = Vtb_top__ConstPool__CONST_h9e67c271_0[3U];
        vlSelf->__PVT__u_egress__DOT__read_data_q[4U] 
            = Vtb_top__ConstPool__CONST_h9e67c271_0[4U];
        vlSelf->__PVT__u_egress__DOT__read_data_q[5U] 
            = Vtb_top__ConstPool__CONST_h9e67c271_0[5U];
        vlSelf->__PVT__u_egress__DOT__read_data_q[6U] 
            = Vtb_top__ConstPool__CONST_h9e67c271_0[6U];
        vlSelf->__PVT__u_egress__DOT__read_data_q[7U] 
            = Vtb_top__ConstPool__CONST_h9e67c271_0[7U];
        vlSelf->__PVT__u_egress__DOT__write_data_q[0U] 
            = Vtb_top__ConstPool__CONST_h9e67c271_0[0U];
        vlSelf->__PVT__u_egress__DOT__write_data_q[1U] 
            = Vtb_top__ConstPool__CONST_h9e67c271_0[1U];
        vlSelf->__PVT__u_egress__DOT__write_data_q[2U] 
            = Vtb_top__ConstPool__CONST_h9e67c271_0[2U];
        vlSelf->__PVT__u_egress__DOT__write_data_q[3U] 
            = Vtb_top__ConstPool__CONST_h9e67c271_0[3U];
        vlSelf->__PVT__u_egress__DOT__write_data_q[4U] 
            = Vtb_top__ConstPool__CONST_h9e67c271_0[4U];
        vlSelf->__PVT__u_egress__DOT__write_data_q[5U] 
            = Vtb_top__ConstPool__CONST_h9e67c271_0[5U];
        vlSelf->__PVT__u_egress__DOT__write_data_q[6U] 
            = Vtb_top__ConstPool__CONST_h9e67c271_0[6U];
        vlSelf->__PVT__u_egress__DOT__write_data_q[7U] 
            = Vtb_top__ConstPool__CONST_h9e67c271_0[7U];
        vlSelf->__PVT__u_egress__DOT__write_addr_q = 0U;
        vlSelf->__PVT__u_egress__DOT__read_error_q = 0U;
        vlSelf->__PVT__u_egress__DOT__write_pending_q = 0U;
        vlSelf->__PVT__dbg_mode_q = 0U;
        vlSelf->__PVT__u_egress__DOT__early_wr_ack_q = 0U;
    }
    if (__Vdlyvset__u_egress__DOT__u_req__DOT__ram__v0) {
        vlSelf->__PVT__u_egress__DOT__u_req__DOT__ram[__Vdlyvdim0__u_egress__DOT__u_req__DOT__ram__v0][0U] 
            = __Vdlyvval__u_egress__DOT__u_req__DOT__ram__v0[0U];
        vlSelf->__PVT__u_egress__DOT__u_req__DOT__ram[__Vdlyvdim0__u_egress__DOT__u_req__DOT__ram__v0][1U] 
            = __Vdlyvval__u_egress__DOT__u_req__DOT__ram__v0[1U];
        vlSelf->__PVT__u_egress__DOT__u_req__DOT__ram[__Vdlyvdim0__u_egress__DOT__u_req__DOT__ram__v0][2U] 
            = __Vdlyvval__u_egress__DOT__u_req__DOT__ram__v0[2U];
        vlSelf->__PVT__u_egress__DOT__u_req__DOT__ram[__Vdlyvdim0__u_egress__DOT__u_req__DOT__ram__v0][3U] 
            = __Vdlyvval__u_egress__DOT__u_req__DOT__ram__v0[3U];
        vlSelf->__PVT__u_egress__DOT__u_req__DOT__ram[__Vdlyvdim0__u_egress__DOT__u_req__DOT__ram__v0][4U] 
            = __Vdlyvval__u_egress__DOT__u_req__DOT__ram__v0[4U];
        vlSelf->__PVT__u_egress__DOT__u_req__DOT__ram[__Vdlyvdim0__u_egress__DOT__u_req__DOT__ram__v0][5U] 
            = __Vdlyvval__u_egress__DOT__u_req__DOT__ram__v0[5U];
        vlSelf->__PVT__u_egress__DOT__u_req__DOT__ram[__Vdlyvdim0__u_egress__DOT__u_req__DOT__ram__v0][6U] 
            = __Vdlyvval__u_egress__DOT__u_req__DOT__ram__v0[6U];
        vlSelf->__PVT__u_egress__DOT__u_req__DOT__ram[__Vdlyvdim0__u_egress__DOT__u_req__DOT__ram__v0][7U] 
            = __Vdlyvval__u_egress__DOT__u_req__DOT__ram__v0[7U];
        vlSelf->__PVT__u_egress__DOT__u_req__DOT__ram[__Vdlyvdim0__u_egress__DOT__u_req__DOT__ram__v0][8U] 
            = __Vdlyvval__u_egress__DOT__u_req__DOT__ram__v0[8U];
        vlSelf->__PVT__u_egress__DOT__u_req__DOT__ram[__Vdlyvdim0__u_egress__DOT__u_req__DOT__ram__v0][9U] 
            = __Vdlyvval__u_egress__DOT__u_req__DOT__ram__v0[9U];
    }
    vlSelf->__PVT__u_egress__DOT__awvalid_q = __Vdly__u_egress__DOT__awvalid_q;
    vlSelf->__PVT__u_egress__DOT__read_beat_q = __Vdly__u_egress__DOT__read_beat_q;
    vlSelf->__PVT__u_egress__DOT__u_req__DOT__count 
        = __Vdly__u_egress__DOT__u_req__DOT__count;
    vlSelf->__PVT__u_egress__DOT__read_done_q = ((IData)(vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) 
                                                 & (((IData)(vlSelf->__PVT__u_egress__DOT__read_active_q) 
                                                     & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__slv_resp_o[2U] 
                                                        >> 8U)) 
                                                    & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__slv_resp_o[0U] 
                                                       >> 1U)));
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
    vlSelf->__PVT__mem_out_accept_w = (2U != (IData)(vlSelf->__PVT__u_egress__DOT__u_req__DOT__count));
    vlSelf->__PVT__u_egress__DOT__req_valid_w = (0U 
                                                 != (IData)(vlSelf->__PVT__u_egress__DOT__u_req__DOT__count));
    vlSelf->__PVT__u_egress__DOT__read_active_q = __Vdly__u_egress__DOT__read_active_q;
    vlSelf->__PVT__u_egress__DOT__write_beat_q = __Vdly__u_egress__DOT__write_beat_q;
    vlSelf->__PVT__u_egress__DOT__write_active_q = __Vdly__u_egress__DOT__write_active_q;
    vlSelf->__PVT__mem_out_ack_w = ((IData)(vlSelf->__PVT__u_egress__DOT__early_wr_ack_q) 
                                    | (IData)(vlSelf->__PVT__u_egress__DOT__read_done_q));
    vlSelf->__PVT__outport_wvalid_o = vlSelf->__PVT__u_egress__DOT__write_active_q;
    vlSelf->u_egress__DOT____VdfgTmp_h50e08f67__0 = 
        ((IData)(vlSelf->__PVT__u_egress__DOT__write_active_q) 
         | (IData)(vlSelf->__PVT__u_egress__DOT__write_pending_q));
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

VL_INLINE_OPT void Vtb_top_l2_cache___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__1(Vtb_top_l2_cache* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+              Vtb_top_l2_cache___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__1\n"); );
    // Body
    vlSelf->u_egress__DOT____Vcellinp__u_req__push_i 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__outport_rd_o) 
           | (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__outport_wr_o));
}
