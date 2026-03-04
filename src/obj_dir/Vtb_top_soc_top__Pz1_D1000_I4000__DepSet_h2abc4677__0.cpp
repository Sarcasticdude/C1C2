// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vtb_top.h for the primary calling header

#include "Vtb_top__pch.h"
#include "Vtb_top__Syms.h"
#include "Vtb_top_soc_top__Pz1_D1000_I4000.h"

VL_INLINE_OPT void Vtb_top_soc_top__Pz1_D1000_I4000___act_sequent__TOP__tb_top__DUT__0(Vtb_top_soc_top__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+        Vtb_top_soc_top__Pz1_D1000_I4000___act_sequent__TOP__tb_top__DUT__0\n"); );
    // Body
    vlSelf->__Vcellinp__rom_inst_reg__reset_n = ((~ 
                                                  (vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__dmcontrol 
                                                   >> 1U)) 
                                                 & (IData)(vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD));
    vlSelf->__PVT__ptc_top_inst__DOT__cntr_rst = (1U 
                                                  & ((~ (IData)(vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD)) 
                                                     | (vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__dmcontrol 
                                                        >> 1U)));
}

VL_INLINE_OPT void Vtb_top_soc_top__Pz1_D1000_I4000___act_sequent__TOP__tb_top__DUT__2(Vtb_top_soc_top__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+        Vtb_top_soc_top__Pz1_D1000_I4000___act_sequent__TOP__tb_top__DUT__2\n"); );
    // Init
    CData/*0:0*/ axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT____VdfgExtracted_h470b38be__0;
    axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT____VdfgExtracted_h470b38be__0 = 0;
    // Body
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__r_busy_d 
        = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__r_busy_q;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__r_busy_load = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__r_cnt_en = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__r_cnt_clear = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__b_fifo_pop = 0U;
    if ((0U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__b_fifo_pop 
            = (1U & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xfU] 
                     >> 0x16U));
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__r_fifo_pop = 0U;
    if (vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__r_busy_q) {
        if ((0x40000U & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xdU])) {
            if ((0U == (0xffU & (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_counter__DOT__i_counter__DOT__counter_q)))) {
                vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__r_busy_d = 0U;
                vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__r_busy_load = 1U;
                vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__r_cnt_clear = 1U;
                vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__r_fifo_pop = 1U;
            }
            vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__r_cnt_en = 1U;
        }
    } else if ((0U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__r_busy_d = 1U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__r_busy_load = 1U;
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__r_fifo_push 
        = ((4U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q)) 
           & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xdU] 
              >> 0x13U));
    axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT____VdfgExtracted_h470b38be__0 
        = (IData)((0x2800000U == (0x2800000U & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xfU])));
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__w_fifo_push 
        = ((4U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q)) 
           & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0x12U] 
              >> 2U));
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_counter__DOT__i_counter__DOT__counter_d 
        = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_counter__DOT__i_counter__DOT__counter_q;
    if (vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__r_cnt_clear) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_counter__DOT__i_counter__DOT__counter_d = 0U;
    } else if (vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__r_cnt_load) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_counter__DOT__i_counter__DOT__counter_d 
            = (0xffU & (IData)(vlSelf->axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT____Vcellout__i_r_fifo__data_o));
    } else if (vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__r_cnt_en) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_counter__DOT__i_counter__DOT__counter_d 
            = (0x1ffU & ((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_counter__DOT__i_counter__DOT__counter_q) 
                         - (IData)(1U)));
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__read_pointer_n 
        = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__read_pointer_q;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__read_pointer_n 
        = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__read_pointer_q;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__gate_clock = 1U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__write_pointer_n 
        = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__write_pointer_q;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_n 
        = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q;
    if (((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__r_fifo_pop) 
         & (0U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q)))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__read_pointer_n 
            = (3U & ((IData)(1U) + (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__read_pointer_q)));
    }
    if (((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__r_fifo_push) 
         & (4U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q)))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__gate_clock = 0U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__write_pointer_n 
            = (3U & ((IData)(1U) + (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__write_pointer_q)));
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_n 
            = (7U & ((IData)(1U) + (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q)));
    }
    if (((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__r_fifo_pop) 
         & (0U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q)))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_n 
            = (7U & ((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q) 
                     - (IData)(1U)));
    }
    if (((((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__r_fifo_push) 
           & (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__r_fifo_pop)) 
          & (4U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q))) 
         & (0U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q)))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_n 
            = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q;
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__mem_n 
        = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__mem_q;
    if (((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__r_fifo_push) 
         & (4U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q)))) {
        vlSelf->axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT____Vlvbound_h9a272c82__0 
            = ((0xf00U & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xfU] 
                          >> 0xaU)) | (0xffU & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xeU] 
                                                >> 0xaU)));
        if ((0x2fU >= (0x3fU & ((IData)(0xcU) * (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__write_pointer_q))))) {
            vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__mem_n 
                = (((~ (0xfffULL << (0x3fU & ((IData)(0xcU) 
                                              * (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__write_pointer_q))))) 
                    & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__mem_n) 
                   | (0xffffffffffffULL & ((QData)((IData)(vlSelf->axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT____Vlvbound_h9a272c82__0)) 
                                           << (0x3fU 
                                               & ((IData)(0xcU) 
                                                  * (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__write_pointer_q))))));
        }
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__gate_clock = 1U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__mem_n 
        = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__mem_q;
    vlSelf->axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT____Vcellout__i_w_fifo__data_o 
        = (0xfU & ((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__mem_q) 
                   >> (0xfU & VL_SHIFTL_III(4,32,32, (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__read_pointer_q), 2U))));
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__w_fifo_empty 
        = ((~ (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__w_fifo_push)) 
           & (0U == (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q)));
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__w_fifo_pop = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__b_fifo_push = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
        = (0xdffffU & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]);
    if (((~ (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__w_fifo_empty)) 
         & (2U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q)))) {
        if (axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT____VdfgExtracted_h470b38be__0) {
            vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__w_fifo_pop = 1U;
            vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__b_fifo_push = 1U;
        }
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
            = (0x20000U | vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]);
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__write_pointer_n 
        = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__write_pointer_q;
    if (((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__w_fifo_push) 
         & (4U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q)))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__gate_clock = 0U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__mem_n 
            = (((~ ((IData)(0xfU) << (0xfU & VL_SHIFTL_III(4,32,32, (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__write_pointer_q), 2U)))) 
                & (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__mem_n)) 
               | (0xffffU & ((0xfU & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0x14U] 
                                      >> 7U)) << (0xfU 
                                                  & VL_SHIFTL_III(4,32,32, (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__write_pointer_q), 2U)))));
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__write_pointer_n 
            = (3U & ((IData)(1U) + (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__write_pointer_q)));
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_n 
            = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_n 
            = (7U & ((IData)(1U) + (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q)));
    } else {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_n 
            = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q;
    }
    if (((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__w_fifo_pop) 
         & (~ (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__w_fifo_empty)))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_n 
            = (7U & ((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q) 
                     - (IData)(1U)));
    }
    if (((((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__w_fifo_push) 
           & (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__w_fifo_pop)) 
          & (4U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q))) 
         & (~ (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__w_fifo_empty)))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_n 
            = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q;
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__read_pointer_n 
        = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__read_pointer_q;
    if (((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__w_fifo_pop) 
         & (~ (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__w_fifo_empty)))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__read_pointer_n 
            = (3U & ((IData)(1U) + (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__read_pointer_q)));
    }
    if (((0U == (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q)) 
         & (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__w_fifo_push))) {
        vlSelf->axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT____Vcellout__i_w_fifo__data_o 
            = (0xfU & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0x14U] 
                       >> 7U));
        if (vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__w_fifo_pop) {
            vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__write_pointer_n 
                = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__write_pointer_q;
            vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_n 
                = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q;
            vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__read_pointer_n 
                = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__read_pointer_q;
        }
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__gate_clock = 1U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__write_pointer_n 
        = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__write_pointer_q;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_n 
        = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q;
    if (((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__b_fifo_pop) 
         & (0U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q)))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__read_pointer_n 
            = (1U & ((IData)(1U) + (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__read_pointer_q)));
    }
    if (((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__b_fifo_push) 
         & (2U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q)))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__gate_clock = 0U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__write_pointer_n 
            = (1U & ((IData)(1U) + (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__write_pointer_q)));
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_n 
            = (3U & ((IData)(1U) + (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q)));
    }
    if (((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__b_fifo_pop) 
         & (0U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q)))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_n 
            = (3U & ((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q) 
                     - (IData)(1U)));
    }
    if (((((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__b_fifo_push) 
           & (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__b_fifo_pop)) 
          & (2U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q))) 
         & (0U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q)))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_n 
            = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q;
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__mem_n 
        = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__mem_q;
    if (((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__b_fifo_push) 
         & (2U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q)))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__mem_n 
            = (((~ ((IData)(0xfU) << (7U & VL_SHIFTL_III(3,32,32, (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__write_pointer_q), 2U)))) 
                & (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__mem_n)) 
               | (0xffU & ((IData)(vlSelf->axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT____Vcellout__i_w_fifo__data_o) 
                           << (7U & VL_SHIFTL_III(3,32,32, (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__write_pointer_q), 2U)))));
    }
}

VL_INLINE_OPT void Vtb_top_soc_top__Pz1_D1000_I4000___act_sequent__TOP__tb_top__DUT__3(Vtb_top_soc_top__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+        Vtb_top_soc_top__Pz1_D1000_I4000___act_sequent__TOP__tb_top__DUT__3\n"); );
    // Init
    CData/*0:0*/ axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT____VdfgExtracted_h470b38be__0;
    axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT____VdfgExtracted_h470b38be__0 = 0;
    // Body
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__r_busy_d 
        = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__r_busy_q;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__r_busy_load = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__r_cnt_en = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__r_cnt_clear = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__b_fifo_pop = 0U;
    if ((0U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__b_fifo_pop 
            = (1U & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xfU] 
                     >> 0x16U));
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__r_fifo_pop = 0U;
    if (vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__r_busy_q) {
        if ((0x40000U & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xdU])) {
            if ((0U == (0xffU & (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_counter__DOT__i_counter__DOT__counter_q)))) {
                vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__r_busy_d = 0U;
                vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__r_busy_load = 1U;
                vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__r_cnt_clear = 1U;
                vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__r_fifo_pop = 1U;
            }
            vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__r_cnt_en = 1U;
        }
    } else if ((0U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__r_busy_d = 1U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__r_busy_load = 1U;
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__r_fifo_push 
        = ((4U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q)) 
           & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xdU] 
              >> 0x13U));
    axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT____VdfgExtracted_h470b38be__0 
        = (IData)((0x2800000U == (0x2800000U & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xfU])));
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__w_fifo_push 
        = ((4U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q)) 
           & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0x12U] 
              >> 2U));
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_counter__DOT__i_counter__DOT__counter_d 
        = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_counter__DOT__i_counter__DOT__counter_q;
    if (vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__r_cnt_clear) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_counter__DOT__i_counter__DOT__counter_d = 0U;
    } else if (vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__r_cnt_load) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_counter__DOT__i_counter__DOT__counter_d 
            = (0xffU & (IData)(vlSelf->axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT____Vcellout__i_r_fifo__data_o));
    } else if (vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__r_cnt_en) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_counter__DOT__i_counter__DOT__counter_d 
            = (0x1ffU & ((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_counter__DOT__i_counter__DOT__counter_q) 
                         - (IData)(1U)));
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__read_pointer_n 
        = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__read_pointer_q;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__read_pointer_n 
        = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__read_pointer_q;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__gate_clock = 1U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__write_pointer_n 
        = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__write_pointer_q;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_n 
        = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q;
    if (((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__r_fifo_pop) 
         & (0U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q)))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__read_pointer_n 
            = (3U & ((IData)(1U) + (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__read_pointer_q)));
    }
    if (((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__r_fifo_push) 
         & (4U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q)))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__gate_clock = 0U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__write_pointer_n 
            = (3U & ((IData)(1U) + (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__write_pointer_q)));
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_n 
            = (7U & ((IData)(1U) + (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q)));
    }
    if (((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__r_fifo_pop) 
         & (0U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q)))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_n 
            = (7U & ((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q) 
                     - (IData)(1U)));
    }
    if (((((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__r_fifo_push) 
           & (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__r_fifo_pop)) 
          & (4U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q))) 
         & (0U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q)))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_n 
            = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q;
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__mem_n 
        = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__mem_q;
    if (((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__r_fifo_push) 
         & (4U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q)))) {
        vlSelf->axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT____Vlvbound_h9a272c82__0 
            = ((0xf00U & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xfU] 
                          >> 0xaU)) | (0xffU & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xeU] 
                                                >> 0xaU)));
        if ((0x2fU >= (0x3fU & ((IData)(0xcU) * (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__write_pointer_q))))) {
            vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__mem_n 
                = (((~ (0xfffULL << (0x3fU & ((IData)(0xcU) 
                                              * (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__write_pointer_q))))) 
                    & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__mem_n) 
                   | (0xffffffffffffULL & ((QData)((IData)(vlSelf->axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT____Vlvbound_h9a272c82__0)) 
                                           << (0x3fU 
                                               & ((IData)(0xcU) 
                                                  * (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__write_pointer_q))))));
        }
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__gate_clock = 1U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__mem_n 
        = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__mem_q;
    vlSelf->axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT____Vcellout__i_w_fifo__data_o 
        = (0xfU & ((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__mem_q) 
                   >> (0xfU & VL_SHIFTL_III(4,32,32, (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__read_pointer_q), 2U))));
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__w_fifo_empty 
        = ((~ (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__w_fifo_push)) 
           & (0U == (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q)));
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__w_fifo_pop = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__b_fifo_push = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
        = (0xdffffU & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]);
    if (((~ (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__w_fifo_empty)) 
         & (2U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q)))) {
        if (axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT____VdfgExtracted_h470b38be__0) {
            vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__w_fifo_pop = 1U;
            vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__b_fifo_push = 1U;
        }
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
            = (0x20000U | vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]);
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__write_pointer_n 
        = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__write_pointer_q;
    if (((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__w_fifo_push) 
         & (4U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q)))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__gate_clock = 0U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__mem_n 
            = (((~ ((IData)(0xfU) << (0xfU & VL_SHIFTL_III(4,32,32, (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__write_pointer_q), 2U)))) 
                & (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__mem_n)) 
               | (0xffffU & ((0xfU & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0x14U] 
                                      >> 7U)) << (0xfU 
                                                  & VL_SHIFTL_III(4,32,32, (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__write_pointer_q), 2U)))));
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__write_pointer_n 
            = (3U & ((IData)(1U) + (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__write_pointer_q)));
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_n 
            = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_n 
            = (7U & ((IData)(1U) + (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q)));
    } else {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_n 
            = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q;
    }
    if (((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__w_fifo_pop) 
         & (~ (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__w_fifo_empty)))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_n 
            = (7U & ((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q) 
                     - (IData)(1U)));
    }
    if (((((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__w_fifo_push) 
           & (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__w_fifo_pop)) 
          & (4U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q))) 
         & (~ (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__w_fifo_empty)))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_n 
            = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q;
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__read_pointer_n 
        = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__read_pointer_q;
    if (((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__w_fifo_pop) 
         & (~ (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__w_fifo_empty)))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__read_pointer_n 
            = (3U & ((IData)(1U) + (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__read_pointer_q)));
    }
    if (((0U == (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q)) 
         & (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__w_fifo_push))) {
        vlSelf->axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT____Vcellout__i_w_fifo__data_o 
            = (0xfU & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0x14U] 
                       >> 7U));
        if (vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__w_fifo_pop) {
            vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__write_pointer_n 
                = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__write_pointer_q;
            vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_n 
                = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q;
            vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__read_pointer_n 
                = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__read_pointer_q;
        }
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__gate_clock = 1U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__write_pointer_n 
        = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__write_pointer_q;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_n 
        = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q;
    if (((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__b_fifo_pop) 
         & (0U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q)))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__read_pointer_n 
            = (1U & ((IData)(1U) + (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__read_pointer_q)));
    }
    if (((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__b_fifo_push) 
         & (2U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q)))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__gate_clock = 0U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__write_pointer_n 
            = (1U & ((IData)(1U) + (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__write_pointer_q)));
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_n 
            = (3U & ((IData)(1U) + (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q)));
    }
    if (((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__b_fifo_pop) 
         & (0U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q)))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_n 
            = (3U & ((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q) 
                     - (IData)(1U)));
    }
    if (((((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__b_fifo_push) 
           & (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__b_fifo_pop)) 
          & (2U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q))) 
         & (0U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q)))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_n 
            = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q;
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__mem_n 
        = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__mem_q;
    if (((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__b_fifo_push) 
         & (2U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q)))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__mem_n 
            = (((~ ((IData)(0xfU) << (7U & VL_SHIFTL_III(3,32,32, (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__write_pointer_q), 2U)))) 
                & (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__mem_n)) 
               | (0xffU & ((IData)(vlSelf->axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT____Vcellout__i_w_fifo__data_o) 
                           << (7U & VL_SHIFTL_III(3,32,32, (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__write_pointer_q), 2U)))));
    }
}

VL_INLINE_OPT void Vtb_top_soc_top__Pz1_D1000_I4000___act_sequent__TOP__tb_top__DUT__4(Vtb_top_soc_top__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+        Vtb_top_soc_top__Pz1_D1000_I4000___act_sequent__TOP__tb_top__DUT__4\n"); );
    // Init
    CData/*0:0*/ axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT____VdfgExtracted_h470b38be__0;
    axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT____VdfgExtracted_h470b38be__0 = 0;
    // Body
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__r_busy_d 
        = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__r_busy_q;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__r_busy_load = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__r_cnt_en = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__r_cnt_clear = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__b_fifo_pop = 0U;
    if ((0U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__b_fifo_pop 
            = (1U & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xfU] 
                     >> 0x16U));
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__r_fifo_pop = 0U;
    if (vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__r_busy_q) {
        if ((0x40000U & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xdU])) {
            if ((0U == (0xffU & (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_counter__DOT__i_counter__DOT__counter_q)))) {
                vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__r_busy_d = 0U;
                vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__r_busy_load = 1U;
                vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__r_cnt_clear = 1U;
                vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__r_fifo_pop = 1U;
            }
            vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__r_cnt_en = 1U;
        }
    } else if ((0U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__r_busy_d = 1U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__r_busy_load = 1U;
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__r_fifo_push 
        = ((4U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q)) 
           & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xdU] 
              >> 0x13U));
    axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT____VdfgExtracted_h470b38be__0 
        = (IData)((0x2800000U == (0x2800000U & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xfU])));
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__w_fifo_push 
        = ((4U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q)) 
           & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0x12U] 
              >> 2U));
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_counter__DOT__i_counter__DOT__counter_d 
        = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_counter__DOT__i_counter__DOT__counter_q;
    if (vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__r_cnt_clear) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_counter__DOT__i_counter__DOT__counter_d = 0U;
    } else if (vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__r_cnt_load) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_counter__DOT__i_counter__DOT__counter_d 
            = (0xffU & (IData)(vlSelf->axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT____Vcellout__i_r_fifo__data_o));
    } else if (vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__r_cnt_en) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_counter__DOT__i_counter__DOT__counter_d 
            = (0x1ffU & ((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_counter__DOT__i_counter__DOT__counter_q) 
                         - (IData)(1U)));
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__read_pointer_n 
        = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__read_pointer_q;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__read_pointer_n 
        = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__read_pointer_q;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__gate_clock = 1U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__write_pointer_n 
        = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__write_pointer_q;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_n 
        = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q;
    if (((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__r_fifo_pop) 
         & (0U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q)))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__read_pointer_n 
            = (3U & ((IData)(1U) + (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__read_pointer_q)));
    }
    if (((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__r_fifo_push) 
         & (4U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q)))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__gate_clock = 0U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__write_pointer_n 
            = (3U & ((IData)(1U) + (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__write_pointer_q)));
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_n 
            = (7U & ((IData)(1U) + (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q)));
    }
    if (((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__r_fifo_pop) 
         & (0U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q)))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_n 
            = (7U & ((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q) 
                     - (IData)(1U)));
    }
    if (((((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__r_fifo_push) 
           & (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__r_fifo_pop)) 
          & (4U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q))) 
         & (0U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q)))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_n 
            = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q;
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__mem_n 
        = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__mem_q;
    if (((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__r_fifo_push) 
         & (4U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q)))) {
        vlSelf->axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT____Vlvbound_h9a272c82__0 
            = ((0xf00U & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xfU] 
                          >> 0xaU)) | (0xffU & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xeU] 
                                                >> 0xaU)));
        if ((0x2fU >= (0x3fU & ((IData)(0xcU) * (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__write_pointer_q))))) {
            vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__mem_n 
                = (((~ (0xfffULL << (0x3fU & ((IData)(0xcU) 
                                              * (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__write_pointer_q))))) 
                    & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__mem_n) 
                   | (0xffffffffffffULL & ((QData)((IData)(vlSelf->axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT____Vlvbound_h9a272c82__0)) 
                                           << (0x3fU 
                                               & ((IData)(0xcU) 
                                                  * (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__write_pointer_q))))));
        }
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__gate_clock = 1U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__mem_n 
        = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__mem_q;
    vlSelf->axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT____Vcellout__i_w_fifo__data_o 
        = (0xfU & ((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__mem_q) 
                   >> (0xfU & VL_SHIFTL_III(4,32,32, (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__read_pointer_q), 2U))));
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__w_fifo_empty 
        = ((~ (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__w_fifo_push)) 
           & (0U == (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q)));
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__w_fifo_pop = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__b_fifo_push = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
        = (0xdffffU & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]);
    if (((~ (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__w_fifo_empty)) 
         & (2U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q)))) {
        if (axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT____VdfgExtracted_h470b38be__0) {
            vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__w_fifo_pop = 1U;
            vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__b_fifo_push = 1U;
        }
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
            = (0x20000U | vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]);
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__write_pointer_n 
        = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__write_pointer_q;
    if (((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__w_fifo_push) 
         & (4U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q)))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__gate_clock = 0U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__mem_n 
            = (((~ ((IData)(0xfU) << (0xfU & VL_SHIFTL_III(4,32,32, (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__write_pointer_q), 2U)))) 
                & (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__mem_n)) 
               | (0xffffU & ((0xfU & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0x14U] 
                                      >> 7U)) << (0xfU 
                                                  & VL_SHIFTL_III(4,32,32, (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__write_pointer_q), 2U)))));
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__write_pointer_n 
            = (3U & ((IData)(1U) + (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__write_pointer_q)));
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_n 
            = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_n 
            = (7U & ((IData)(1U) + (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q)));
    } else {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_n 
            = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q;
    }
    if (((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__w_fifo_pop) 
         & (~ (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__w_fifo_empty)))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_n 
            = (7U & ((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q) 
                     - (IData)(1U)));
    }
    if (((((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__w_fifo_push) 
           & (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__w_fifo_pop)) 
          & (4U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q))) 
         & (~ (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__w_fifo_empty)))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_n 
            = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q;
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__read_pointer_n 
        = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__read_pointer_q;
    if (((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__w_fifo_pop) 
         & (~ (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__w_fifo_empty)))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__read_pointer_n 
            = (3U & ((IData)(1U) + (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__read_pointer_q)));
    }
    if (((0U == (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q)) 
         & (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__w_fifo_push))) {
        vlSelf->axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT____Vcellout__i_w_fifo__data_o 
            = (0xfU & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0x14U] 
                       >> 7U));
        if (vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__w_fifo_pop) {
            vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__write_pointer_n 
                = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__write_pointer_q;
            vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_n 
                = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q;
            vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__read_pointer_n 
                = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__read_pointer_q;
        }
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__gate_clock = 1U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__write_pointer_n 
        = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__write_pointer_q;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_n 
        = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q;
    if (((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__b_fifo_pop) 
         & (0U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q)))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__read_pointer_n 
            = (1U & ((IData)(1U) + (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__read_pointer_q)));
    }
    if (((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__b_fifo_push) 
         & (2U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q)))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__gate_clock = 0U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__write_pointer_n 
            = (1U & ((IData)(1U) + (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__write_pointer_q)));
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_n 
            = (3U & ((IData)(1U) + (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q)));
    }
    if (((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__b_fifo_pop) 
         & (0U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q)))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_n 
            = (3U & ((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q) 
                     - (IData)(1U)));
    }
    if (((((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__b_fifo_push) 
           & (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__b_fifo_pop)) 
          & (2U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q))) 
         & (0U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q)))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_n 
            = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q;
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__mem_n 
        = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__mem_q;
    if (((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__b_fifo_push) 
         & (2U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q)))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__mem_n 
            = (((~ ((IData)(0xfU) << (7U & VL_SHIFTL_III(3,32,32, (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__write_pointer_q), 2U)))) 
                & (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__mem_n)) 
               | (0xffU & ((IData)(vlSelf->axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT____Vcellout__i_w_fifo__data_o) 
                           << (7U & VL_SHIFTL_III(3,32,32, (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__write_pointer_q), 2U)))));
    }
}

VL_INLINE_OPT void Vtb_top_soc_top__Pz1_D1000_I4000___act_comb__TOP__tb_top__DUT__1(Vtb_top_soc_top__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+        Vtb_top_soc_top__Pz1_D1000_I4000___act_comb__TOP__tb_top__DUT__1\n"); );
    // Body
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[0U] 
        = vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0U];
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[1U] 
        = vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[1U];
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[2U] 
        = vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[2U];
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[3U] 
        = vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[3U];
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[4U] 
        = vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[4U];
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[5U] 
        = vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[5U];
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[6U] 
        = ((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0U] 
            << 0x19U) | (0x1ffffffU & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[6U]));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[7U] 
        = ((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0U] 
            >> 7U) | (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[1U] 
                      << 0x19U));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[8U] 
        = ((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[1U] 
            >> 7U) | (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[2U] 
                      << 0x19U));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[9U] 
        = ((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[2U] 
            >> 7U) | (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[3U] 
                      << 0x19U));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[0xaU] 
        = ((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[3U] 
            >> 7U) | (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[4U] 
                      << 0x19U));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[0xbU] 
        = ((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[4U] 
            >> 7U) | (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[5U] 
                      << 0x19U));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[0xcU] 
        = ((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[5U] 
            >> 7U) | (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[6U] 
                      << 0x19U));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[0xdU] 
        = ((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0U] 
            << 0x12U) | (0x3ffffU & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[6U] 
                                     >> 7U)));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[0xeU] 
        = ((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0U] 
            >> 0xeU) | (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[1U] 
                        << 0x12U));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[0xfU] 
        = ((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[1U] 
            >> 0xeU) | (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[2U] 
                        << 0x12U));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[0x10U] 
        = ((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[2U] 
            >> 0xeU) | (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[3U] 
                        << 0x12U));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[0x11U] 
        = ((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[3U] 
            >> 0xeU) | (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[4U] 
                        << 0x12U));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[0x12U] 
        = ((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[4U] 
            >> 0xeU) | (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[5U] 
                        << 0x12U));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[0x13U] 
        = ((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[5U] 
            >> 0xeU) | (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[6U] 
                        << 0x12U));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__slv_reqs_i[0x14U] 
        = (0x7ffU & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[6U] 
                     >> 0xeU));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__slv_reqs_i[0U] 
        = ((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[7U] 
            << 7U) | (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[6U] 
                      >> 0x19U));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__slv_reqs_i[1U] 
        = ((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[8U] 
            << 7U) | (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[7U] 
                      >> 0x19U));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__slv_reqs_i[2U] 
        = ((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[9U] 
            << 7U) | (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[8U] 
                      >> 0x19U));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__slv_reqs_i[3U] 
        = ((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xaU] 
            << 7U) | (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[9U] 
                      >> 0x19U));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__slv_reqs_i[4U] 
        = ((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xbU] 
            << 7U) | (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xaU] 
                      >> 0x19U));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__slv_reqs_i[5U] 
        = ((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xcU] 
            << 7U) | (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xbU] 
                      >> 0x19U));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__slv_reqs_i[6U] 
        = ((0xfe000000U & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[6U]) 
           | (0x1ffffffU & ((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xdU] 
                             << 7U) | (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xcU] 
                                       >> 0x19U))));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__slv_reqs_i[7U] 
        = ((0x1ffffffU & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[7U]) 
           | (0xfe000000U & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[7U]));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__slv_reqs_i[8U] 
        = ((0x1ffffffU & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[8U]) 
           | (0xfe000000U & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[8U]));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__slv_reqs_i[9U] 
        = ((0x1ffffffU & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[9U]) 
           | (0xfe000000U & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[9U]));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__slv_reqs_i[0xaU] 
        = ((0x1ffffffU & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xaU]) 
           | (0xfe000000U & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xaU]));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__slv_reqs_i[0xbU] 
        = ((0x1ffffffU & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xbU]) 
           | (0xfe000000U & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xbU]));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__slv_reqs_i[0xcU] 
        = ((0x1ffffffU & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xcU]) 
           | (0xfe000000U & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xcU]));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__slv_reqs_i[0xdU] 
        = (((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[7U] 
             << 0x19U) | (0x1fc0000U & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[6U] 
                                        >> 7U))) | 
           (0x3ffffU & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xdU]));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__slv_reqs_i[0xeU] 
        = ((0x3ffffU & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[7U] 
                        >> 7U)) | ((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[8U] 
                                    << 0x19U) | (0x1fc0000U 
                                                 & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[7U] 
                                                    >> 7U))));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__slv_reqs_i[0xfU] 
        = ((0x3ffffU & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[8U] 
                        >> 7U)) | ((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[9U] 
                                    << 0x19U) | (0x1fc0000U 
                                                 & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[8U] 
                                                    >> 7U))));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__slv_reqs_i[0x10U] 
        = ((0x3ffffU & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[9U] 
                        >> 7U)) | ((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xaU] 
                                    << 0x19U) | (0x1fc0000U 
                                                 & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[9U] 
                                                    >> 7U))));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__slv_reqs_i[0x11U] 
        = ((0x3ffffU & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xaU] 
                        >> 7U)) | ((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xbU] 
                                    << 0x19U) | (0x1fc0000U 
                                                 & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xaU] 
                                                    >> 7U))));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__slv_reqs_i[0x12U] 
        = ((0x3ffffU & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xbU] 
                        >> 7U)) | ((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xcU] 
                                    << 0x19U) | (0x1fc0000U 
                                                 & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xbU] 
                                                    >> 7U))));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__slv_reqs_i[0x13U] 
        = ((0x3ffffU & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xcU] 
                        >> 7U)) | (0xfffc0000U & ((
                                                   vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xdU] 
                                                   << 0x19U) 
                                                  | (0x1fc0000U 
                                                     & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xcU] 
                                                        >> 7U)))));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__slv_reqs_i[0x14U] 
        = (0x7ffU & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux.__PVT__mst_reqs_o[0xdU] 
                     >> 7U));
}

extern const VlUnpacked<CData/*1:0*/, 512> Vtb_top__ConstPool__TABLE_ha220d4f0_0;

VL_INLINE_OPT void Vtb_top_soc_top__Pz1_D1000_I4000___act_comb__TOP__tb_top__DUT__2(Vtb_top_soc_top__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+        Vtb_top_soc_top__Pz1_D1000_I4000___act_comb__TOP__tb_top__DUT__2\n"); );
    // Init
    SData/*8:0*/ __Vtableidx1;
    __Vtableidx1 = 0;
    // Body
    vlSelf->__PVT__axi_mem_slave_inst__DOT__do_write_w 
        = (IData)(((1U == (IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__wr_state_q)) 
                   & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[2U] 
                      >> 7U)));
    __Vtableidx1 = ((0x100U & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[2U] 
                               << 2U)) | (((IData)(vlSelf->__PVT__ram_bvalid) 
                                           << 7U) | 
                                          ((0x40U & 
                                            (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[2U] 
                                             >> 3U)) 
                                           | (((1U 
                                                == (IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__wr_state_q)) 
                                               << 5U) 
                                              | ((0x10U 
                                                  & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[2U] 
                                                     >> 3U)) 
                                                 | (((0U 
                                                      == (IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__wr_state_q)) 
                                                     << 3U) 
                                                    | ((4U 
                                                        & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[4U] 
                                                           >> 0x10U)) 
                                                       | (IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__wr_state_q))))))));
    vlSelf->__PVT__axi_mem_slave_inst__DOT__wr_state_next 
        = Vtb_top__ConstPool__TABLE_ha220d4f0_0[__Vtableidx1];
}

VL_INLINE_OPT void Vtb_top_soc_top__Pz1_D1000_I4000___act_comb__TOP__tb_top__DUT__3(Vtb_top_soc_top__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+        Vtb_top_soc_top__Pz1_D1000_I4000___act_comb__TOP__tb_top__DUT__3\n"); );
    // Init
    CData/*0:0*/ spi1__DOT____VdfgTmp_h05a03d49__0;
    spi1__DOT____VdfgTmp_h05a03d49__0 = 0;
    CData/*0:0*/ spi2__DOT____VdfgTmp_h05a03d49__0;
    spi2__DOT____VdfgTmp_h05a03d49__0 = 0;
    CData/*3:0*/ __Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__Vfuncout;
    __Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__Vfuncout = 0;
    SData/*10:0*/ __Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__in_;
    __Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__in_ = 0;
    // Body
    vlSelf->__PVT__wishbone_master__DOT__is_internal_mem 
        = (((0x80008000U <= (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellout__dmmu__PhysicalAddress)) 
            & (0x8000bfffU >= (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellout__dmmu__PhysicalAddress))) 
           | ((0x80000000U <= (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellout__dmmu__PhysicalAddress)) 
              & (0x80007fffU >= (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellout__dmmu__PhysicalAddress))));
    if (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__core_halted) {
        vlSelf->__PVT__wb_m2s_io_adr = vlSelf->__PVT__dbg_am_ad;
        vlSelf->__PVT__wb_m2s_io_cyc = (1U & (IData)(vlSelf->__Vcellout__debug_top_inst__am_en_o));
    } else {
        vlSelf->__PVT__wb_m2s_io_adr = (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellout__dmmu__PhysicalAddress);
        vlSelf->__PVT__wb_m2s_io_cyc = (1U & ((IData)(
                                                      (0U 
                                                       != (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_rw))) 
                                              & (~ (IData)(vlSelf->__PVT__wishbone_master__DOT__is_internal_mem))));
    }
    vlSelf->__PVT__wishbone_master__DOT__store_alignment_unit__DOT__wsel_temp 
        = (0xffU & ((((IData)(1U) << (7U & vlSelf->__PVT__wb_m2s_io_adr)) 
                     & (- (IData)((1U & ((IData)(1U) 
                                         << (IData)(vlSelf->wishbone_master__DOT__store_alignment_unit__DOT____Vcellinp__store_type_decoder__in_)))))) 
                    | ((((0x80U & (((IData)(1U) << 
                                    (3U & (vlSelf->__PVT__wb_m2s_io_adr 
                                           >> 1U))) 
                                   << 4U)) | ((0x60U 
                                               & (((IData)(1U) 
                                                   << 
                                                   (3U 
                                                    & (vlSelf->__PVT__wb_m2s_io_adr 
                                                       >> 1U))) 
                                                  << 3U)) 
                                              | ((0x18U 
                                                  & (((IData)(1U) 
                                                      << 
                                                      (3U 
                                                       & (vlSelf->__PVT__wb_m2s_io_adr 
                                                          >> 1U))) 
                                                     << 2U)) 
                                                 | ((6U 
                                                     & (((IData)(1U) 
                                                         << 
                                                         (3U 
                                                          & (vlSelf->__PVT__wb_m2s_io_adr 
                                                             >> 1U))) 
                                                        << 1U)) 
                                                    | (1U 
                                                       & ((IData)(1U) 
                                                          << 
                                                          (3U 
                                                           & (vlSelf->__PVT__wb_m2s_io_adr 
                                                              >> 1U)))))))) 
                        & (- (IData)((1U & (((IData)(1U) 
                                             << (IData)(vlSelf->wishbone_master__DOT__store_alignment_unit__DOT____Vcellinp__store_type_decoder__in_)) 
                                            >> 1U))))) 
                       | ((((0x80U & (((IData)(1U) 
                                       << (1U & (vlSelf->__PVT__wb_m2s_io_adr 
                                                 >> 2U))) 
                                      << 6U)) | ((0x40U 
                                                  & (((IData)(1U) 
                                                      << 
                                                      (1U 
                                                       & (vlSelf->__PVT__wb_m2s_io_adr 
                                                          >> 2U))) 
                                                     << 5U)) 
                                                 | ((0x20U 
                                                     & (((IData)(1U) 
                                                         << 
                                                         (1U 
                                                          & (vlSelf->__PVT__wb_m2s_io_adr 
                                                             >> 2U))) 
                                                        << 4U)) 
                                                    | ((0x18U 
                                                        & (((IData)(1U) 
                                                            << 
                                                            (1U 
                                                             & (vlSelf->__PVT__wb_m2s_io_adr 
                                                                >> 2U))) 
                                                           << 3U)) 
                                                       | (7U 
                                                          & (- (IData)(
                                                                       (1U 
                                                                        & ((IData)(1U) 
                                                                           << 
                                                                           (1U 
                                                                            & (vlSelf->__PVT__wb_m2s_io_adr 
                                                                               >> 2U))))))))))) 
                           & (- (IData)((1U & (((IData)(1U) 
                                                << (IData)(vlSelf->wishbone_master__DOT__store_alignment_unit__DOT____Vcellinp__store_type_decoder__in_)) 
                                               >> 2U))))) 
                          | (- (IData)((1U & (((IData)(1U) 
                                               << (IData)(vlSelf->wishbone_master__DOT__store_alignment_unit__DOT____Vcellinp__store_type_decoder__in_)) 
                                              >> 3U))))))));
    vlSelf->__Vcellout__ptc_top_inst__wb_dat_o = ((1U 
                                                   == 
                                                   (7U 
                                                    & (vlSelf->__PVT__wb_m2s_io_adr 
                                                       >> 2U)))
                                                   ? vlSelf->__PVT__ptc_top_inst__DOT__rptc_hrc
                                                   : 
                                                  ((2U 
                                                    == 
                                                    (7U 
                                                     & (vlSelf->__PVT__wb_m2s_io_adr 
                                                        >> 2U)))
                                                    ? vlSelf->__PVT__ptc_top_inst__DOT__rptc_lrc
                                                    : 
                                                   ((3U 
                                                     == 
                                                     (7U 
                                                      & (vlSelf->__PVT__wb_m2s_io_adr 
                                                         >> 2U)))
                                                     ? (IData)(vlSelf->__PVT__ptc_top_inst__DOT__rptc_ctrl)
                                                     : vlSelf->__PVT__ptc_top_inst__DOT__rptc_cntr)));
    vlSelf->__PVT__wb_intercon0__DOT__wb_mux_io__DOT__match 
        = (((0x20000200U == (0xffffff80U & vlSelf->__PVT__wb_m2s_io_adr)) 
            << 0xaU) | (((0x20000280U == (0xffffff80U 
                                          & vlSelf->__PVT__wb_m2s_io_adr)) 
                         << 9U) | (((0x80008000U == 
                                     (0xffffc000U & vlSelf->__PVT__wb_m2s_io_adr)) 
                                    << 8U) | (((0x80000000U 
                                                == 
                                                (0xffff8000U 
                                                 & vlSelf->__PVT__wb_m2s_io_adr)) 
                                               << 7U) 
                                              | (((0x20000100U 
                                                   == 
                                                   (0xffffff00U 
                                                    & vlSelf->__PVT__wb_m2s_io_adr)) 
                                                  << 6U) 
                                                 | (((0x20000300U 
                                                      == 
                                                      (0xffffff00U 
                                                       & vlSelf->__PVT__wb_m2s_io_adr)) 
                                                     << 5U) 
                                                    | (((0x20000000U 
                                                         == 
                                                         (0xffffff80U 
                                                          & vlSelf->__PVT__wb_m2s_io_adr)) 
                                                        << 4U) 
                                                       | (((0x20000080U 
                                                            == 
                                                            (0xffffff80U 
                                                             & vlSelf->__PVT__wb_m2s_io_adr)) 
                                                           << 3U) 
                                                          | (((0x20000c00U 
                                                               == 
                                                               (0xffffff00U 
                                                                & vlSelf->__PVT__wb_m2s_io_adr)) 
                                                              << 2U) 
                                                             | (((0x20000400U 
                                                                  == 
                                                                  (0xffffff00U 
                                                                   & vlSelf->__PVT__wb_m2s_io_adr)) 
                                                                 << 1U) 
                                                                | (0x21000000U 
                                                                   == 
                                                                   (0xff000000U 
                                                                    & vlSelf->__PVT__wb_m2s_io_adr))))))))))));
    vlSelf->__PVT__wb_m2s_io_sel = ((IData)(vlSelf->__PVT__wishbone_master__DOT__store_alignment_unit__DOT__wsel_temp) 
                                    & (- (IData)((1U 
                                                  & ((IData)(vlSelf->__Vcellout__debug_top_inst__am_wr_o) 
                                                     | (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_rw))))));
    __Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__in_ 
        = vlSelf->__PVT__wb_intercon0__DOT__wb_mux_io__DOT__match;
    __Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__Vfuncout = 0U;
    if ((0x400U & (IData)(__Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__in_))) {
        __Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__Vfuncout = 0xaU;
    }
    if ((0x200U & (IData)(__Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__in_))) {
        __Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__Vfuncout = 9U;
    }
    if ((0x100U & (IData)(__Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__in_))) {
        __Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__Vfuncout = 8U;
    }
    if ((0x80U & (IData)(__Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__in_))) {
        __Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__Vfuncout = 7U;
    }
    if ((0x40U & (IData)(__Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__in_))) {
        __Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__Vfuncout = 6U;
    }
    if ((0x20U & (IData)(__Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__in_))) {
        __Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__Vfuncout = 5U;
    }
    if ((0x10U & (IData)(__Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__in_))) {
        __Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__Vfuncout = 4U;
    }
    if ((8U & (IData)(__Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__in_))) {
        __Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__Vfuncout = 3U;
    }
    if ((4U & (IData)(__Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__in_))) {
        __Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__Vfuncout = 2U;
    }
    if ((2U & (IData)(__Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__in_))) {
        __Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__Vfuncout = 1U;
    }
    if ((1U & (IData)(__Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__in_))) {
        __Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__Vfuncout = 0U;
    }
    vlSelf->__PVT__wb_intercon0__DOT__wb_mux_io__DOT__slave_sel 
        = __Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__Vfuncout;
    vlSelf->wb_intercon0__DOT____Vcellout__wb_mux_io__wbs_stb_o 
        = ((IData)(vlSelf->__PVT__wb_intercon0__DOT__wb_mux_io__DOT__match) 
           & (- (IData)((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__core_halted)
                                ? (IData)(vlSelf->__Vcellout__debug_top_inst__am_en_o)
                                : ((IData)((0U != (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_rw))) 
                                   & (~ (IData)(vlSelf->__PVT__wishbone_master__DOT__is_internal_mem))))))));
    vlSelf->__PVT__gpio_module__DOT__wb_acc = ((IData)(vlSelf->__PVT__wb_m2s_io_cyc) 
                                               & ((IData)(vlSelf->wb_intercon0__DOT____Vcellout__wb_mux_io__wbs_stb_o) 
                                                  >> 6U));
    vlSelf->__PVT__spi1__DOT__wb_acc = ((IData)(vlSelf->__PVT__wb_m2s_io_cyc) 
                                        & ((IData)(vlSelf->wb_intercon0__DOT____Vcellout__wb_mux_io__wbs_stb_o) 
                                           >> 0xaU));
    vlSelf->__PVT__spi2__DOT__wb_acc = ((IData)(vlSelf->__PVT__wb_m2s_io_cyc) 
                                        & ((IData)(vlSelf->wb_intercon0__DOT____Vcellout__wb_mux_io__wbs_stb_o) 
                                           >> 9U));
    vlSelf->ptc_top_inst__DOT____VdfgTmp_h61526ae5__0 
        = ((IData)(vlSelf->__PVT__wb_m2s_io_cyc) & 
           ((IData)(vlSelf->wb_intercon0__DOT____Vcellout__wb_mux_io__wbs_stb_o) 
            >> 1U));
    vlSelf->__PVT__plic_inst__DOT__wb_acc = ((IData)(vlSelf->__PVT__wb_m2s_io_cyc) 
                                             & (IData)(vlSelf->wb_intercon0__DOT____Vcellout__wb_mux_io__wbs_stb_o));
    vlSelf->__PVT__gpio_module__DOT__gpio_write = ((IData)(vlSelf->__PVT__gpio_module__DOT__wb_acc) 
                                                   & (IData)(vlSelf->__PVT__wb_m2s_io_we));
    vlSelf->__PVT__spi1__DOT__wb_wr = ((IData)(vlSelf->__PVT__spi1__DOT__wb_acc) 
                                       & (IData)(vlSelf->__PVT__wb_m2s_io_we));
    spi1__DOT____VdfgTmp_h05a03d49__0 = ((IData)(vlSelf->__PVT__spi1__DOT__wb_acc) 
                                         & (IData)(
                                                   ((8U 
                                                     == 
                                                     (0x1cU 
                                                      & vlSelf->__PVT__wb_m2s_io_adr)) 
                                                    & (IData)(vlSelf->__PVT__wb_s2m_spi_flash_ack))));
    vlSelf->__PVT__spi2__DOT__wb_wr = ((IData)(vlSelf->__PVT__spi2__DOT__wb_acc) 
                                       & (IData)(vlSelf->__PVT__wb_m2s_io_we));
    spi2__DOT____VdfgTmp_h05a03d49__0 = ((IData)(vlSelf->__PVT__spi2__DOT__wb_acc) 
                                         & (IData)(
                                                   ((8U 
                                                     == 
                                                     (0x1cU 
                                                      & vlSelf->__PVT__wb_m2s_io_adr)) 
                                                    & (IData)(vlSelf->__PVT__wb_s2m_spi_ack))));
    vlSelf->__PVT__wb_s2m_io_ack = (0U != ((((IData)(vlSelf->__PVT__wb_s2m_spi_flash_ack) 
                                             << 0xaU) 
                                            | (((IData)(vlSelf->__PVT__wb_s2m_spi_ack) 
                                                << 9U) 
                                               | (((IData)(vlSelf->__PVT__wb_s2m_imem_ack) 
                                                   << 7U) 
                                                  | (((IData)(vlSelf->__PVT__wb_s2m_gpio_ack) 
                                                      << 6U) 
                                                     | (((IData)(vlSelf->__PVT__wb_s2m_i2c_ack) 
                                                         << 5U) 
                                                        | (((IData)(vlSymsp->TOP__tb_top__DUT__uart16550_0.__PVT__wb_ack_o) 
                                                            << 4U) 
                                                           | (((IData)(vlSymsp->TOP__tb_top__DUT__uart16550_1.__PVT__wb_ack_o) 
                                                               << 3U) 
                                                              | ((0xfffffffcU 
                                                                  & (((IData)(vlSelf->__PVT__wb_m2s_io_cyc) 
                                                                      << 2U) 
                                                                     & (IData)(vlSelf->wb_intercon0__DOT____Vcellout__wb_mux_io__wbs_stb_o))) 
                                                                 | (((IData)(vlSelf->ptc_top_inst__DOT____VdfgTmp_h61526ae5__0) 
                                                                     << 1U) 
                                                                    | (IData)(vlSelf->__PVT__plic_inst__DOT__wb_acc)))))))))) 
                                           & (IData)(vlSelf->__PVT__wb_intercon0__DOT__wb_mux_io__DOT__match)));
    vlSelf->__PVT__plic_inst__DOT__wb_write = ((IData)(vlSelf->__PVT__plic_inst__DOT__wb_acc) 
                                               & (IData)(vlSelf->__PVT__wb_m2s_io_we));
    vlSelf->__PVT__plic_inst__DOT__wb_read = ((~ (IData)(vlSelf->__PVT__wb_m2s_io_we)) 
                                              & (IData)(vlSelf->__PVT__plic_inst__DOT__wb_acc));
    vlSelf->__PVT__spi1__DOT__wr_spsr = ((IData)(vlSelf->__PVT__spi1__DOT__wb_wr) 
                                         & (4U == (0x1cU 
                                                   & vlSelf->__PVT__wb_m2s_io_adr)));
    vlSelf->__PVT__spi1__DOT__wfwe = ((IData)(spi1__DOT____VdfgTmp_h05a03d49__0) 
                                      & (IData)(vlSelf->__PVT__wb_m2s_io_we));
    vlSelf->__PVT__spi1__DOT__rfre = ((~ (IData)(vlSelf->__PVT__wb_m2s_io_we)) 
                                      & (IData)(spi1__DOT____VdfgTmp_h05a03d49__0));
    vlSelf->__PVT__spi2__DOT__wr_spsr = ((IData)(vlSelf->__PVT__spi2__DOT__wb_wr) 
                                         & (4U == (0x1cU 
                                                   & vlSelf->__PVT__wb_m2s_io_adr)));
    vlSelf->__PVT__spi2__DOT__wfwe = ((IData)(spi2__DOT____VdfgTmp_h05a03d49__0) 
                                      & (IData)(vlSelf->__PVT__wb_m2s_io_we));
    vlSelf->__PVT__spi2__DOT__rfre = ((~ (IData)(vlSelf->__PVT__wb_m2s_io_we)) 
                                      & (IData)(spi2__DOT____VdfgTmp_h05a03d49__0));
    vlSelf->__Vcellinp__debug_top_inst__am_done_i = 
        ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__core_halted) 
         & ((IData)(vlSelf->__PVT__wb_s2m_io_ack) | (IData)(vlSelf->__PVT__wb_intercon0__DOT__wb_mux_io__DOT__wbm_err)));
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__claim_sig 
        = ((IData)(vlSelf->__PVT__plic_inst__DOT__wb_read) 
           & (0x200004U == (0xfffffcU & vlSelf->__PVT__wb_m2s_io_adr)));
    vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__nstate 
        = ((0U == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__pstate))
            ? ((((IData)(vlSelf->__PVT__debug_top_inst__DOT__dmi_wr_sync) 
                 & (0x5c00000000ULL == (0x1fc00000000ULL 
                                        & vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg))) 
                | (((IData)(vlSelf->__PVT__debug_top_inst__DOT__dmi_rd_sync) 
                    | (IData)(vlSelf->__PVT__debug_top_inst__DOT__dmi_wr_sync)) 
                   & ((vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__abstractauto 
                       & (0x1000000000ULL == (0x1fc00000000ULL 
                                              & vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg))) 
                      | ((vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__abstractauto 
                          >> 1U) & (0x1400000000ULL 
                                    == (0x1fc00000000ULL 
                                        & vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg))))))
                ? 1U : 0U) : ((1U == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__pstate))
                               ? (((2U == (vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__command 
                                           >> 0x18U)) 
                                   & (~ (IData)(vlSelf->__Vcellinp__debug_top_inst__am_done_i)))
                                   ? 1U : 2U) : ((2U 
                                                  == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__pstate))
                                                  ? 
                                                 (((IData)(vlSelf->__PVT__debug_top_inst__DOT__dmi_wr_sync) 
                                                   & (~ 
                                                      (vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__command 
                                                       >> 0x13U)))
                                                   ? 2U
                                                   : 0U)
                                                  : 0U)));
}

VL_INLINE_OPT void Vtb_top_soc_top__Pz1_D1000_I4000___act_comb__TOP__tb_top__DUT__5(Vtb_top_soc_top__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+        Vtb_top_soc_top__Pz1_D1000_I4000___act_comb__TOP__tb_top__DUT__5\n"); );
    // Init
    VlWide<22>/*703:0*/ __Vtemp_10;
    // Body
    vlSelf->__Vcellout__plic_inst__wb_dat_o = 0U;
    if (vlSelf->__PVT__plic_inst__DOT__wb_read) {
        if ((0x20U > (0x3fffffU & (vlSelf->__PVT__wb_m2s_io_adr 
                                   >> 2U)))) {
            vlSelf->__Vcellout__plic_inst__wb_dat_o 
                = ((6U >= (7U & ((vlSelf->__PVT__wb_m2s_io_adr 
                                  >> 2U) - (IData)(1U))))
                    ? vlSelf->__PVT__plic_inst__DOT__core_i__DOT__priority_o
                   [(7U & ((vlSelf->__PVT__wb_m2s_io_adr 
                            >> 2U) - (IData)(1U)))]
                    : 0U);
        } else if ((0x400U == (0x3fffffU & (vlSelf->__PVT__wb_m2s_io_adr 
                                            >> 2U)))) {
            vlSelf->__Vcellout__plic_inst__wb_dat_o 
                = (IData)((QData)((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg)));
        } else if ((0x800U == (0x3fffffU & (vlSelf->__PVT__wb_m2s_io_adr 
                                            >> 2U)))) {
            vlSelf->__Vcellout__plic_inst__wb_dat_o 
                = (IData)((QData)((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__en_reg)));
        } else if ((0x80000U == (0x3fffffU & (vlSelf->__PVT__wb_m2s_io_adr 
                                              >> 2U)))) {
            vlSelf->__Vcellout__plic_inst__wb_dat_o 
                = vlSelf->__PVT__plic_inst__DOT__core_i__DOT__thr_reg;
        } else if ((0x80001U == (0x3fffffU & (vlSelf->__PVT__wb_m2s_io_adr 
                                              >> 2U)))) {
            vlSelf->__Vcellout__plic_inst__wb_dat_o 
                = vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_id
                [7U];
        }
    }
    __Vtemp_10[0U] = (IData)((QData)((IData)(vlSelf->__Vcellout__plic_inst__wb_dat_o)));
    __Vtemp_10[1U] = (IData)(((QData)((IData)(vlSelf->__Vcellout__plic_inst__wb_dat_o)) 
                              >> 0x20U));
    __Vtemp_10[2U] = (IData)((QData)((IData)(vlSelf->__Vcellout__ptc_top_inst__wb_dat_o)));
    __Vtemp_10[3U] = (IData)(((QData)((IData)(vlSelf->__Vcellout__ptc_top_inst__wb_dat_o)) 
                              >> 0x20U));
    __Vtemp_10[4U] = (IData)((QData)((IData)(((0x20000c00U 
                                               == vlSelf->__PVT__wb_m2s_io_adr)
                                               ? vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtimecmp_lo
                                               : ((0x20000c04U 
                                                   == vlSelf->__PVT__wb_m2s_io_adr)
                                                   ? vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtimecmp_hi
                                                   : 
                                                  ((0x20000c08U 
                                                    == vlSelf->__PVT__wb_m2s_io_adr)
                                                    ? vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtime_lo
                                                    : 
                                                   ((0x20000c0cU 
                                                     == vlSelf->__PVT__wb_m2s_io_adr)
                                                     ? vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtime_hi
                                                     : 
                                                    ((0x20000c10U 
                                                      == vlSelf->__PVT__wb_m2s_io_adr)
                                                      ? vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__msip
                                                      : 0U))))))));
    __Vtemp_10[5U] = (IData)(((QData)((IData)(((0x20000c00U 
                                                == vlSelf->__PVT__wb_m2s_io_adr)
                                                ? vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtimecmp_lo
                                                : (
                                                   (0x20000c04U 
                                                    == vlSelf->__PVT__wb_m2s_io_adr)
                                                    ? vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtimecmp_hi
                                                    : 
                                                   ((0x20000c08U 
                                                     == vlSelf->__PVT__wb_m2s_io_adr)
                                                     ? vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtime_lo
                                                     : 
                                                    ((0x20000c0cU 
                                                      == vlSelf->__PVT__wb_m2s_io_adr)
                                                      ? vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtime_hi
                                                      : 
                                                     ((0x20000c10U 
                                                       == vlSelf->__PVT__wb_m2s_io_adr)
                                                       ? vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__msip
                                                       : 0U))))))) 
                              >> 0x20U));
    __Vtemp_10[6U] = (IData)((QData)((IData)(vlSymsp->TOP__tb_top__DUT__uart16550_1.__PVT__wb_dat_o)));
    __Vtemp_10[7U] = (IData)(((QData)((IData)(vlSymsp->TOP__tb_top__DUT__uart16550_1.__PVT__wb_dat_o)) 
                              >> 0x20U));
    __Vtemp_10[8U] = (IData)((QData)((IData)(vlSymsp->TOP__tb_top__DUT__uart16550_0.__PVT__wb_dat_o)));
    __Vtemp_10[9U] = (IData)(((QData)((IData)(vlSymsp->TOP__tb_top__DUT__uart16550_0.__PVT__wb_dat_o)) 
                              >> 0x20U));
    __Vtemp_10[0xaU] = (IData)((QData)((IData)(vlSelf->__Vcellout__i2c_master_inst__wb_dat_o)));
    __Vtemp_10[0xbU] = (IData)(((QData)((IData)(vlSelf->__Vcellout__i2c_master_inst__wb_dat_o)) 
                                >> 0x20U));
    __Vtemp_10[0xcU] = (IData)((QData)((IData)(((1U 
                                                 & ((IData)(1U) 
                                                    << 
                                                    (7U 
                                                     & (vlSelf->__PVT__wb_m2s_io_adr 
                                                        >> 2U))))
                                                 ? vlSelf->__PVT__gpio_module__DOT__sync1
                                                 : 
                                                ((2U 
                                                  & ((IData)(1U) 
                                                     << 
                                                     (7U 
                                                      & (vlSelf->__PVT__wb_m2s_io_adr 
                                                         >> 2U))))
                                                  ? vlSelf->__PVT__gpio_module__DOT__rgpio_out
                                                  : 
                                                 ((4U 
                                                   & ((IData)(1U) 
                                                      << 
                                                      (7U 
                                                       & (vlSelf->__PVT__wb_m2s_io_adr 
                                                          >> 2U))))
                                                   ? vlSelf->__PVT__gpio_module__DOT__rgpio_oe
                                                   : 
                                                  ((0x10U 
                                                    & ((IData)(1U) 
                                                       << 
                                                       (7U 
                                                        & (vlSelf->__PVT__wb_m2s_io_adr 
                                                           >> 2U))))
                                                    ? vlSelf->__PVT__gpio_module__DOT__rgpio_ie
                                                    : 
                                                   ((0x20U 
                                                     & ((IData)(1U) 
                                                        << 
                                                        (7U 
                                                         & (vlSelf->__PVT__wb_m2s_io_adr 
                                                            >> 2U))))
                                                     ? vlSelf->__PVT__gpio_module__DOT__rgpio_is
                                                     : (IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg)))))))));
    __Vtemp_10[0xdU] = (IData)(((QData)((IData)(((1U 
                                                  & ((IData)(1U) 
                                                     << 
                                                     (7U 
                                                      & (vlSelf->__PVT__wb_m2s_io_adr 
                                                         >> 2U))))
                                                  ? vlSelf->__PVT__gpio_module__DOT__sync1
                                                  : 
                                                 ((2U 
                                                   & ((IData)(1U) 
                                                      << 
                                                      (7U 
                                                       & (vlSelf->__PVT__wb_m2s_io_adr 
                                                          >> 2U))))
                                                   ? vlSelf->__PVT__gpio_module__DOT__rgpio_out
                                                   : 
                                                  ((4U 
                                                    & ((IData)(1U) 
                                                       << 
                                                       (7U 
                                                        & (vlSelf->__PVT__wb_m2s_io_adr 
                                                           >> 2U))))
                                                    ? vlSelf->__PVT__gpio_module__DOT__rgpio_oe
                                                    : 
                                                   ((0x10U 
                                                     & ((IData)(1U) 
                                                        << 
                                                        (7U 
                                                         & (vlSelf->__PVT__wb_m2s_io_adr 
                                                            >> 2U))))
                                                     ? vlSelf->__PVT__gpio_module__DOT__rgpio_ie
                                                     : 
                                                    ((0x20U 
                                                      & ((IData)(1U) 
                                                         << 
                                                         (7U 
                                                          & (vlSelf->__PVT__wb_m2s_io_adr 
                                                             >> 2U))))
                                                      ? vlSelf->__PVT__gpio_module__DOT__rgpio_is
                                                      : (IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg)))))))) 
                                >> 0x20U));
    __Vtemp_10[0xeU] = (IData)(vlSelf->__PVT__wb_s2m_imem_dat);
    __Vtemp_10[0xfU] = (IData)((vlSelf->__PVT__wb_s2m_imem_dat 
                                >> 0x20U));
    __Vtemp_10[0x10U] = (IData)(vlSelf->__PVT__wb_s2m_dmem_dat);
    __Vtemp_10[0x11U] = (IData)((vlSelf->__PVT__wb_s2m_dmem_dat 
                                 >> 0x20U));
    __Vtemp_10[0x12U] = (IData)((QData)((IData)(vlSelf->__PVT__spi_rdt_2)));
    __Vtemp_10[0x13U] = (IData)(((QData)((IData)(vlSelf->__PVT__spi_rdt_2)) 
                                 >> 0x20U));
    __Vtemp_10[0x14U] = (IData)((QData)((IData)(vlSelf->__PVT__spi_rdt)));
    __Vtemp_10[0x15U] = (IData)(((QData)((IData)(vlSelf->__PVT__spi_rdt)) 
                                 >> 0x20U));
    vlSelf->__PVT__wb_s2m_io_dat = ((0x2bfU >= (0x3ffU 
                                                & VL_SHIFTL_III(10,10,32, (IData)(vlSelf->__PVT__wb_intercon0__DOT__wb_mux_io__DOT__slave_sel), 6U)))
                                     ? (((QData)((IData)(
                                                         __Vtemp_10[
                                                         (((IData)(0x3fU) 
                                                           + 
                                                           (0x3ffU 
                                                            & VL_SHIFTL_III(10,10,32, (IData)(vlSelf->__PVT__wb_intercon0__DOT__wb_mux_io__DOT__slave_sel), 6U))) 
                                                          >> 5U)])) 
                                         << ((0U == 
                                              (0x1fU 
                                               & VL_SHIFTL_III(10,10,32, (IData)(vlSelf->__PVT__wb_intercon0__DOT__wb_mux_io__DOT__slave_sel), 6U)))
                                              ? 0x20U
                                              : ((IData)(0x40U) 
                                                 - 
                                                 (0x1fU 
                                                  & VL_SHIFTL_III(10,10,32, (IData)(vlSelf->__PVT__wb_intercon0__DOT__wb_mux_io__DOT__slave_sel), 6U))))) 
                                        | (((0U == 
                                             (0x1fU 
                                              & VL_SHIFTL_III(10,10,32, (IData)(vlSelf->__PVT__wb_intercon0__DOT__wb_mux_io__DOT__slave_sel), 6U)))
                                             ? 0ULL
                                             : ((QData)((IData)(
                                                                __Vtemp_10[
                                                                (((IData)(0x1fU) 
                                                                  + 
                                                                  (0x3ffU 
                                                                   & VL_SHIFTL_III(10,10,32, (IData)(vlSelf->__PVT__wb_intercon0__DOT__wb_mux_io__DOT__slave_sel), 6U))) 
                                                                 >> 5U)])) 
                                                << 
                                                ((IData)(0x20U) 
                                                 - 
                                                 (0x1fU 
                                                  & VL_SHIFTL_III(10,10,32, (IData)(vlSelf->__PVT__wb_intercon0__DOT__wb_mux_io__DOT__slave_sel), 6U))))) 
                                           | ((QData)((IData)(
                                                              __Vtemp_10[
                                                              (0x1fU 
                                                               & (VL_SHIFTL_III(10,10,32, (IData)(vlSelf->__PVT__wb_intercon0__DOT__wb_mux_io__DOT__slave_sel), 6U) 
                                                                  >> 5U))])) 
                                              >> (0x1fU 
                                                  & VL_SHIFTL_III(10,10,32, (IData)(vlSelf->__PVT__wb_intercon0__DOT__wb_mux_io__DOT__slave_sel), 6U)))))
                                     : 0ULL);
    if (((((((((0U == (7U & vlSelf->__PVT__wb_m2s_io_adr)) 
               | (1U == (7U & vlSelf->__PVT__wb_m2s_io_adr))) 
              | (2U == (7U & vlSelf->__PVT__wb_m2s_io_adr))) 
             | (3U == (7U & vlSelf->__PVT__wb_m2s_io_adr))) 
            | (4U == (7U & vlSelf->__PVT__wb_m2s_io_adr))) 
           | (5U == (7U & vlSelf->__PVT__wb_m2s_io_adr))) 
          | (6U == (7U & vlSelf->__PVT__wb_m2s_io_adr))) 
         | (7U == (7U & vlSelf->__PVT__wb_m2s_io_adr)))) {
        vlSelf->__PVT__wishbone_master__DOT__load_alignment_unit__DOT__selected_byte 
            = (0xffU & ((0U == (7U & vlSelf->__PVT__wb_m2s_io_adr))
                         ? (IData)(vlSelf->__PVT__wb_s2m_io_dat)
                         : ((1U == (7U & vlSelf->__PVT__wb_m2s_io_adr))
                             ? (IData)((vlSelf->__PVT__wb_s2m_io_dat 
                                        >> 8U)) : (
                                                   (2U 
                                                    == 
                                                    (7U 
                                                     & vlSelf->__PVT__wb_m2s_io_adr))
                                                    ? (IData)(
                                                              (vlSelf->__PVT__wb_s2m_io_dat 
                                                               >> 0x10U))
                                                    : 
                                                   ((3U 
                                                     == 
                                                     (7U 
                                                      & vlSelf->__PVT__wb_m2s_io_adr))
                                                     ? (IData)(
                                                               (vlSelf->__PVT__wb_s2m_io_dat 
                                                                >> 0x18U))
                                                     : 
                                                    ((4U 
                                                      == 
                                                      (7U 
                                                       & vlSelf->__PVT__wb_m2s_io_adr))
                                                      ? (IData)(
                                                                (vlSelf->__PVT__wb_s2m_io_dat 
                                                                 >> 0x20U))
                                                      : 
                                                     ((5U 
                                                       == 
                                                       (7U 
                                                        & vlSelf->__PVT__wb_m2s_io_adr))
                                                       ? (IData)(
                                                                 (vlSelf->__PVT__wb_s2m_io_dat 
                                                                  >> 0x28U))
                                                       : 
                                                      ((6U 
                                                        == 
                                                        (7U 
                                                         & vlSelf->__PVT__wb_m2s_io_adr))
                                                        ? (IData)(
                                                                  (vlSelf->__PVT__wb_s2m_io_dat 
                                                                   >> 0x30U))
                                                        : (IData)(
                                                                  (vlSelf->__PVT__wb_s2m_io_dat 
                                                                   >> 0x38U))))))))));
    }
    if ((0U == (3U & (vlSelf->__PVT__wb_m2s_io_adr 
                      >> 1U)))) {
        vlSelf->__PVT__wishbone_master__DOT__load_alignment_unit__DOT__selected_half 
            = (0xffffU & (IData)(vlSelf->__PVT__wb_s2m_io_dat));
    } else if ((1U == (3U & (vlSelf->__PVT__wb_m2s_io_adr 
                             >> 1U)))) {
        vlSelf->__PVT__wishbone_master__DOT__load_alignment_unit__DOT__selected_half 
            = (0xffffU & (IData)((vlSelf->__PVT__wb_s2m_io_dat 
                                  >> 0x10U)));
    } else if ((2U == (3U & (vlSelf->__PVT__wb_m2s_io_adr 
                             >> 1U)))) {
        vlSelf->__PVT__wishbone_master__DOT__load_alignment_unit__DOT__selected_half 
            = (0xffffU & (IData)((vlSelf->__PVT__wb_s2m_io_dat 
                                  >> 0x20U)));
    } else if ((3U == (3U & (vlSelf->__PVT__wb_m2s_io_adr 
                             >> 1U)))) {
        vlSelf->__PVT__wishbone_master__DOT__load_alignment_unit__DOT__selected_half 
            = (0xffffU & (IData)((vlSelf->__PVT__wb_s2m_io_dat 
                                  >> 0x30U)));
    }
    if ((4U & vlSelf->__PVT__wb_m2s_io_adr)) {
        if ((4U & vlSelf->__PVT__wb_m2s_io_adr)) {
            vlSelf->__PVT__wishbone_master__DOT__load_alignment_unit__DOT__selected_word 
                = (IData)((vlSelf->__PVT__wb_s2m_io_dat 
                           >> 0x20U));
        }
    } else {
        vlSelf->__PVT__wishbone_master__DOT__load_alignment_unit__DOT__selected_word 
            = (IData)(vlSelf->__PVT__wb_s2m_io_dat);
    }
    if ((4U & (IData)(vlSelf->wishbone_master__DOT____Vcellinp__load_alignment_unit__fun3))) {
        if ((4U & (IData)(vlSelf->wishbone_master__DOT____Vcellinp__load_alignment_unit__fun3))) {
            vlSelf->wishbone_master__DOT__load_alignment_unit__DOT____Vcellout__sign_extension_mux__out_ = 0ULL;
            vlSelf->wishbone_master__DOT__load_alignment_unit__DOT____Vcellout__sign_extension_mux_half_word__out_ = 0ULL;
            vlSelf->wishbone_master__DOT__load_alignment_unit__DOT____Vcellout__sign_extension_mux_word__out_ = 0U;
        }
    } else {
        vlSelf->wishbone_master__DOT__load_alignment_unit__DOT____Vcellout__sign_extension_mux__out_ 
            = (0xffffffffffffffULL & (- (QData)((IData)(
                                                        (1U 
                                                         & ((IData)(vlSelf->__PVT__wishbone_master__DOT__load_alignment_unit__DOT__selected_byte) 
                                                            >> 7U))))));
        vlSelf->wishbone_master__DOT__load_alignment_unit__DOT____Vcellout__sign_extension_mux_half_word__out_ 
            = (0xffffffffffffULL & (- (QData)((IData)(
                                                      (1U 
                                                       & ((IData)(vlSelf->__PVT__wishbone_master__DOT__load_alignment_unit__DOT__selected_half) 
                                                          >> 0xfU))))));
        vlSelf->wishbone_master__DOT__load_alignment_unit__DOT____Vcellout__sign_extension_mux_word__out_ 
            = (- (IData)((vlSelf->__PVT__wishbone_master__DOT__load_alignment_unit__DOT__selected_word 
                          >> 0x1fU)));
    }
    if ((0U == (3U & (IData)(vlSelf->wishbone_master__DOT____Vcellinp__load_alignment_unit__fun3)))) {
        vlSelf->__PVT__mem_rdata_mem = ((vlSelf->wishbone_master__DOT__load_alignment_unit__DOT____Vcellout__sign_extension_mux__out_ 
                                         << 8U) | (QData)((IData)(vlSelf->__PVT__wishbone_master__DOT__load_alignment_unit__DOT__selected_byte)));
    } else if ((1U == (3U & (IData)(vlSelf->wishbone_master__DOT____Vcellinp__load_alignment_unit__fun3)))) {
        vlSelf->__PVT__mem_rdata_mem = ((vlSelf->wishbone_master__DOT__load_alignment_unit__DOT____Vcellout__sign_extension_mux_half_word__out_ 
                                         << 0x10U) 
                                        | (QData)((IData)(vlSelf->__PVT__wishbone_master__DOT__load_alignment_unit__DOT__selected_half)));
    } else if ((2U == (3U & (IData)(vlSelf->wishbone_master__DOT____Vcellinp__load_alignment_unit__fun3)))) {
        vlSelf->__PVT__mem_rdata_mem = (((QData)((IData)(vlSelf->wishbone_master__DOT__load_alignment_unit__DOT____Vcellout__sign_extension_mux_word__out_)) 
                                         << 0x20U) 
                                        | (QData)((IData)(vlSelf->__PVT__wishbone_master__DOT__load_alignment_unit__DOT__selected_word)));
    } else if ((3U == (3U & (IData)(vlSelf->wishbone_master__DOT____Vcellinp__load_alignment_unit__fun3)))) {
        vlSelf->__PVT__mem_rdata_mem = vlSelf->__PVT__wb_s2m_io_dat;
    }
}

VL_INLINE_OPT void Vtb_top_soc_top__Pz1_D1000_I4000___act_comb__TOP__tb_top__DUT__6(Vtb_top_soc_top__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+        Vtb_top_soc_top__Pz1_D1000_I4000___act_comb__TOP__tb_top__DUT__6\n"); );
    // Body
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux__mst_resps_i[0U] 
        = ((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__slv_resps_o[6U] 
            << 0x18U) | (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__slv_resps_o[5U] 
                         >> 8U));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux__mst_resps_i[1U] 
        = ((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__slv_resps_o[7U] 
            << 0x18U) | (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__slv_resps_o[6U] 
                         >> 8U));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux__mst_resps_i[2U] 
        = ((0xfff00000U & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__slv_resps_o[5U] 
                           << 0xcU)) | (0xfffffU & 
                                        (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__slv_resps_o[7U] 
                                         >> 8U)));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux__mst_resps_i[3U] 
        = (((0xff000U & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__slv_resps_o[6U] 
                         << 0xcU)) | (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__slv_resps_o[5U] 
                                      >> 0x14U)) | 
           (0xfff00000U & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__slv_resps_o[6U] 
                           << 0xcU)));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux__mst_resps_i[4U] 
        = (((0xff000U & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__slv_resps_o[7U] 
                         << 0xcU)) | (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__slv_resps_o[6U] 
                                      >> 0x14U)) | 
           (0xfff00000U & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__slv_resps_o[7U] 
                           << 0xcU)));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux__mst_resps_i[5U] 
        = ((vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[0U] 
            << 8U) | (0xffU & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__slv_resps_o[7U] 
                               >> 0x14U)));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux__mst_resps_i[6U] 
        = ((vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[0U] 
            >> 0x18U) | (vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[1U] 
                         << 8U));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux__mst_resps_i[7U] 
        = ((vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[1U] 
            >> 0x18U) | (vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
                         << 8U));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__mst_resps_i[0U] 
        = vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__slv_resps_o[0U];
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__mst_resps_i[1U] 
        = vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__slv_resps_o[1U];
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__mst_resps_i[2U] 
        = ((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__slv_resps_o[0U] 
            << 0x14U) | (0xfffffU & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__slv_resps_o[2U]));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__mst_resps_i[3U] 
        = ((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__slv_resps_o[0U] 
            >> 0xcU) | (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__slv_resps_o[1U] 
                        << 0x14U));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__mst_resps_i[4U] 
        = ((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__slv_resps_o[1U] 
            >> 0xcU) | (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__slv_resps_o[2U] 
                        << 0x14U));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__mst_resps_i[5U] 
        = ((vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[0U] 
            << 8U) | (0xffU & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__slv_resps_o[2U] 
                               >> 0xcU)));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__mst_resps_i[6U] 
        = ((vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[0U] 
            >> 0x18U) | (vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[1U] 
                         << 8U));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__mst_resps_i[7U] 
        = ((vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[1U] 
            >> 0x18U) | (vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
                         << 8U));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux__mst_resps_i[0U] 
        = ((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__slv_resps_o[3U] 
            << 0xcU) | (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__slv_resps_o[2U] 
                        >> 0x14U));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux__mst_resps_i[1U] 
        = ((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__slv_resps_o[4U] 
            << 0xcU) | (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__slv_resps_o[3U] 
                        >> 0x14U));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux__mst_resps_i[2U] 
        = ((0xfff00000U & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__slv_resps_o[2U]) 
           | (0xfffffU & ((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__slv_resps_o[5U] 
                           << 0xcU) | (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux.__PVT__slv_resps_o[4U] 
                                       >> 0x14U))));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux__mst_resps_i[3U] 
        = ((0xfffffU & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__slv_resps_o[3U]) 
           | (0xfff00000U & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__slv_resps_o[3U]));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux__mst_resps_i[4U] 
        = ((0xfffffU & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__slv_resps_o[4U]) 
           | (0xfff00000U & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__slv_resps_o[4U]));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux__mst_resps_i[5U] 
        = ((vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[0U] 
            << 8U) | (0xffU & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__slv_resps_o[5U]));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux__mst_resps_i[6U] 
        = ((vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[0U] 
            >> 0x18U) | (vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[1U] 
                         << 8U));
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellinp__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux__mst_resps_i[7U] 
        = ((vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[1U] 
            >> 0x18U) | (vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
                         << 8U));
}

VL_INLINE_OPT void Vtb_top_soc_top__Pz1_D1000_I4000___nba_sequent__TOP__tb_top__DUT__0(Vtb_top_soc_top__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+        Vtb_top_soc_top__Pz1_D1000_I4000___nba_sequent__TOP__tb_top__DUT__0\n"); );
    // Init
    CData/*7:0*/ __Vdly__axi_mem_slave_inst__DOT__wr_beat_cnt_q;
    __Vdly__axi_mem_slave_inst__DOT__wr_beat_cnt_q = 0;
    IData/*31:0*/ __Vdly__axi_mem_slave_inst__DOT__wr_curr_addr_q;
    __Vdly__axi_mem_slave_inst__DOT__wr_curr_addr_q = 0;
    SData/*15:0*/ __Vdlyvdim0__axi_mem_slave_inst__DOT__mem__v0;
    __Vdlyvdim0__axi_mem_slave_inst__DOT__mem__v0 = 0;
    CData/*7:0*/ __Vdlyvval__axi_mem_slave_inst__DOT__mem__v0;
    __Vdlyvval__axi_mem_slave_inst__DOT__mem__v0 = 0;
    CData/*0:0*/ __Vdlyvset__axi_mem_slave_inst__DOT__mem__v0;
    __Vdlyvset__axi_mem_slave_inst__DOT__mem__v0 = 0;
    SData/*15:0*/ __Vdlyvdim0__axi_mem_slave_inst__DOT__mem__v1;
    __Vdlyvdim0__axi_mem_slave_inst__DOT__mem__v1 = 0;
    CData/*7:0*/ __Vdlyvval__axi_mem_slave_inst__DOT__mem__v1;
    __Vdlyvval__axi_mem_slave_inst__DOT__mem__v1 = 0;
    CData/*0:0*/ __Vdlyvset__axi_mem_slave_inst__DOT__mem__v1;
    __Vdlyvset__axi_mem_slave_inst__DOT__mem__v1 = 0;
    SData/*15:0*/ __Vdlyvdim0__axi_mem_slave_inst__DOT__mem__v2;
    __Vdlyvdim0__axi_mem_slave_inst__DOT__mem__v2 = 0;
    CData/*7:0*/ __Vdlyvval__axi_mem_slave_inst__DOT__mem__v2;
    __Vdlyvval__axi_mem_slave_inst__DOT__mem__v2 = 0;
    CData/*0:0*/ __Vdlyvset__axi_mem_slave_inst__DOT__mem__v2;
    __Vdlyvset__axi_mem_slave_inst__DOT__mem__v2 = 0;
    SData/*15:0*/ __Vdlyvdim0__axi_mem_slave_inst__DOT__mem__v3;
    __Vdlyvdim0__axi_mem_slave_inst__DOT__mem__v3 = 0;
    CData/*7:0*/ __Vdlyvval__axi_mem_slave_inst__DOT__mem__v3;
    __Vdlyvval__axi_mem_slave_inst__DOT__mem__v3 = 0;
    CData/*0:0*/ __Vdlyvset__axi_mem_slave_inst__DOT__mem__v3;
    __Vdlyvset__axi_mem_slave_inst__DOT__mem__v3 = 0;
    SData/*15:0*/ __Vdlyvdim0__axi_mem_slave_inst__DOT__mem__v4;
    __Vdlyvdim0__axi_mem_slave_inst__DOT__mem__v4 = 0;
    CData/*7:0*/ __Vdlyvval__axi_mem_slave_inst__DOT__mem__v4;
    __Vdlyvval__axi_mem_slave_inst__DOT__mem__v4 = 0;
    CData/*0:0*/ __Vdlyvset__axi_mem_slave_inst__DOT__mem__v4;
    __Vdlyvset__axi_mem_slave_inst__DOT__mem__v4 = 0;
    SData/*15:0*/ __Vdlyvdim0__axi_mem_slave_inst__DOT__mem__v5;
    __Vdlyvdim0__axi_mem_slave_inst__DOT__mem__v5 = 0;
    CData/*7:0*/ __Vdlyvval__axi_mem_slave_inst__DOT__mem__v5;
    __Vdlyvval__axi_mem_slave_inst__DOT__mem__v5 = 0;
    CData/*0:0*/ __Vdlyvset__axi_mem_slave_inst__DOT__mem__v5;
    __Vdlyvset__axi_mem_slave_inst__DOT__mem__v5 = 0;
    SData/*15:0*/ __Vdlyvdim0__axi_mem_slave_inst__DOT__mem__v6;
    __Vdlyvdim0__axi_mem_slave_inst__DOT__mem__v6 = 0;
    CData/*7:0*/ __Vdlyvval__axi_mem_slave_inst__DOT__mem__v6;
    __Vdlyvval__axi_mem_slave_inst__DOT__mem__v6 = 0;
    CData/*0:0*/ __Vdlyvset__axi_mem_slave_inst__DOT__mem__v6;
    __Vdlyvset__axi_mem_slave_inst__DOT__mem__v6 = 0;
    SData/*15:0*/ __Vdlyvdim0__axi_mem_slave_inst__DOT__mem__v7;
    __Vdlyvdim0__axi_mem_slave_inst__DOT__mem__v7 = 0;
    CData/*7:0*/ __Vdlyvval__axi_mem_slave_inst__DOT__mem__v7;
    __Vdlyvval__axi_mem_slave_inst__DOT__mem__v7 = 0;
    CData/*0:0*/ __Vdlyvset__axi_mem_slave_inst__DOT__mem__v7;
    __Vdlyvset__axi_mem_slave_inst__DOT__mem__v7 = 0;
    CData/*0:0*/ __Vdly__ram_bvalid;
    __Vdly__ram_bvalid = 0;
    CData/*1:0*/ __Vdly__axi_mem_slave_inst__DOT__rd_state_q;
    __Vdly__axi_mem_slave_inst__DOT__rd_state_q = 0;
    CData/*7:0*/ __Vdly__axi_mem_slave_inst__DOT__arlen_q;
    __Vdly__axi_mem_slave_inst__DOT__arlen_q = 0;
    CData/*7:0*/ __Vdly__axi_mem_slave_inst__DOT__rd_beat_cnt_q;
    __Vdly__axi_mem_slave_inst__DOT__rd_beat_cnt_q = 0;
    IData/*31:0*/ __Vdly__axi_mem_slave_inst__DOT__rd_curr_addr_q;
    __Vdly__axi_mem_slave_inst__DOT__rd_curr_addr_q = 0;
    CData/*0:0*/ __Vdly__ram_rvalid;
    __Vdly__ram_rvalid = 0;
    // Body
    __Vdly__axi_mem_slave_inst__DOT__wr_curr_addr_q 
        = vlSelf->__PVT__axi_mem_slave_inst__DOT__wr_curr_addr_q;
    __Vdly__axi_mem_slave_inst__DOT__wr_beat_cnt_q 
        = vlSelf->__PVT__axi_mem_slave_inst__DOT__wr_beat_cnt_q;
    __Vdly__ram_bvalid = vlSelf->__PVT__ram_bvalid;
    __Vdly__axi_mem_slave_inst__DOT__rd_beat_cnt_q 
        = vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_cnt_q;
    __Vdly__axi_mem_slave_inst__DOT__arlen_q = vlSelf->__PVT__axi_mem_slave_inst__DOT__arlen_q;
    __Vdly__ram_rvalid = vlSelf->__PVT__ram_rvalid;
    __Vdly__axi_mem_slave_inst__DOT__rd_state_q = vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_state_q;
    __Vdly__axi_mem_slave_inst__DOT__rd_curr_addr_q 
        = vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_curr_addr_q;
    if (VL_UNLIKELY((((~ (IData)(vlSelf->__PVT__ptc_top_inst__DOT__cntr_rst)) 
                      & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[0U] 
                         >> 1U)) & (0U == (IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_state_q))))) {
        VL_WRITEF("[AXI_MEM] t=%0t READ_REQ addr=%x len=%0# id=%0# | mem[0]=%x mem[1]=%x mem[2]=%x mem[3]=%x\n",
                  64,VL_TIME_UNITED_Q(1000),-9,32,vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[1U],
                  8,(vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[0U] 
                     >> 0x18U),6,(0x3fU & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[2U]),
                  8,vlSelf->__PVT__axi_mem_slave_inst__DOT__mem
                  [(0xffffU & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[1U])],
                  8,vlSelf->__PVT__axi_mem_slave_inst__DOT__mem
                  [(0xffffU & ((IData)(1U) + vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[1U]))],
                  8,vlSelf->__PVT__axi_mem_slave_inst__DOT__mem
                  [(0xffffU & ((IData)(2U) + vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[1U]))],
                  8,vlSelf->__PVT__axi_mem_slave_inst__DOT__mem
                  [(0xffffU & ((IData)(3U) + vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[1U]))]);
    }
    if (VL_UNLIKELY((((~ (IData)(vlSelf->__PVT__ptc_top_inst__DOT__cntr_rst)) 
                      & (IData)(vlSelf->__PVT__ram_rvalid)) 
                     & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[0U]))) {
        VL_WRITEF("[AXI_MEM] t=%0t READ_DATA addr=%x data=%x beat=%0# last=%b\n",
                  64,VL_TIME_UNITED_Q(1000),-9,32,vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_curr_addr_q,
                  64,vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data,
                  8,(IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_cnt_q),
                  1,vlSelf->__PVT__ram_rlast);
    }
    if (VL_UNLIKELY(((IData)(vlSelf->__PVT__ram_rvalid) 
                     & (~ vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[0U])))) {
        VL_WRITEF("[%0t][axi_mem_slave] WARNING: rvalid high but rready low - potential stall\n",
                  64,VL_TIME_UNITED_Q(1000),-9);
    }
    if (VL_UNLIKELY(((IData)(vlSelf->__PVT__ram_bvalid) 
                     & (~ (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[2U] 
                           >> 6U))))) {
        VL_WRITEF("[%0t][axi_mem_slave] WARNING: bvalid high but bready low - potential stall\n",
                  64,VL_TIME_UNITED_Q(1000),-9);
    }
    __Vdlyvset__axi_mem_slave_inst__DOT__mem__v0 = 0U;
    __Vdlyvset__axi_mem_slave_inst__DOT__mem__v1 = 0U;
    __Vdlyvset__axi_mem_slave_inst__DOT__mem__v2 = 0U;
    __Vdlyvset__axi_mem_slave_inst__DOT__mem__v3 = 0U;
    __Vdlyvset__axi_mem_slave_inst__DOT__mem__v4 = 0U;
    __Vdlyvset__axi_mem_slave_inst__DOT__mem__v5 = 0U;
    __Vdlyvset__axi_mem_slave_inst__DOT__mem__v6 = 0U;
    __Vdlyvset__axi_mem_slave_inst__DOT__mem__v7 = 0U;
    if (vlSelf->__PVT__axi_mem_slave_inst__DOT__do_write_w) {
        vlSelf->__PVT__axi_mem_slave_inst__DOT__unnamedblk1__DOT__b = 8U;
        if ((0x400U & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[2U])) {
            __Vdlyvval__axi_mem_slave_inst__DOT__mem__v0 
                = (0xffU & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[2U] 
                            >> 0x12U));
            __Vdlyvset__axi_mem_slave_inst__DOT__mem__v0 = 1U;
            __Vdlyvdim0__axi_mem_slave_inst__DOT__mem__v0 
                = (0xffffU & vlSelf->__PVT__axi_mem_slave_inst__DOT__wr_curr_addr_q);
        }
        if ((0x800U & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[2U])) {
            __Vdlyvval__axi_mem_slave_inst__DOT__mem__v1 
                = (0xffU & ((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[3U] 
                             << 6U) | (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[2U] 
                                       >> 0x1aU)));
            __Vdlyvset__axi_mem_slave_inst__DOT__mem__v1 = 1U;
            __Vdlyvdim0__axi_mem_slave_inst__DOT__mem__v1 
                = (0xffffU & ((IData)(1U) + vlSelf->__PVT__axi_mem_slave_inst__DOT__wr_curr_addr_q));
        }
        if ((0x1000U & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[2U])) {
            __Vdlyvval__axi_mem_slave_inst__DOT__mem__v2 
                = (0xffU & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[3U] 
                            >> 2U));
            __Vdlyvset__axi_mem_slave_inst__DOT__mem__v2 = 1U;
            __Vdlyvdim0__axi_mem_slave_inst__DOT__mem__v2 
                = (0xffffU & ((IData)(2U) + vlSelf->__PVT__axi_mem_slave_inst__DOT__wr_curr_addr_q));
        }
        if ((0x2000U & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[2U])) {
            __Vdlyvval__axi_mem_slave_inst__DOT__mem__v3 
                = (0xffU & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[3U] 
                            >> 0xaU));
            __Vdlyvset__axi_mem_slave_inst__DOT__mem__v3 = 1U;
            __Vdlyvdim0__axi_mem_slave_inst__DOT__mem__v3 
                = (0xffffU & ((IData)(3U) + vlSelf->__PVT__axi_mem_slave_inst__DOT__wr_curr_addr_q));
        }
        if ((0x4000U & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[2U])) {
            __Vdlyvval__axi_mem_slave_inst__DOT__mem__v4 
                = (0xffU & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[3U] 
                            >> 0x12U));
            __Vdlyvset__axi_mem_slave_inst__DOT__mem__v4 = 1U;
            __Vdlyvdim0__axi_mem_slave_inst__DOT__mem__v4 
                = (0xffffU & ((IData)(4U) + vlSelf->__PVT__axi_mem_slave_inst__DOT__wr_curr_addr_q));
        }
        if ((0x8000U & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[2U])) {
            __Vdlyvval__axi_mem_slave_inst__DOT__mem__v5 
                = (0xffU & ((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[4U] 
                             << 6U) | (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[3U] 
                                       >> 0x1aU)));
            __Vdlyvset__axi_mem_slave_inst__DOT__mem__v5 = 1U;
            __Vdlyvdim0__axi_mem_slave_inst__DOT__mem__v5 
                = (0xffffU & ((IData)(5U) + vlSelf->__PVT__axi_mem_slave_inst__DOT__wr_curr_addr_q));
        }
        if ((0x10000U & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[2U])) {
            __Vdlyvval__axi_mem_slave_inst__DOT__mem__v6 
                = (0xffU & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[4U] 
                            >> 2U));
            __Vdlyvset__axi_mem_slave_inst__DOT__mem__v6 = 1U;
            __Vdlyvdim0__axi_mem_slave_inst__DOT__mem__v6 
                = (0xffffU & ((IData)(6U) + vlSelf->__PVT__axi_mem_slave_inst__DOT__wr_curr_addr_q));
        }
        if ((0x20000U & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[2U])) {
            __Vdlyvval__axi_mem_slave_inst__DOT__mem__v7 
                = (0xffU & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[4U] 
                            >> 0xaU));
            __Vdlyvset__axi_mem_slave_inst__DOT__mem__v7 = 1U;
            __Vdlyvdim0__axi_mem_slave_inst__DOT__mem__v7 
                = (0xffffU & ((IData)(7U) + vlSelf->__PVT__axi_mem_slave_inst__DOT__wr_curr_addr_q));
        }
    }
    vlSelf->__PVT__wb_s2m_i2c_ack = (((IData)(vlSelf->__PVT__wb_m2s_io_cyc) 
                                      & ((IData)(vlSelf->wb_intercon0__DOT____Vcellout__wb_mux_io__wbs_stb_o) 
                                         >> 5U)) & 
                                     (~ (IData)(vlSelf->__PVT__wb_s2m_i2c_ack)));
    if (vlSelf->__PVT__ptc_top_inst__DOT__cntr_rst) {
        __Vdly__axi_mem_slave_inst__DOT__wr_beat_cnt_q = 0U;
        __Vdly__axi_mem_slave_inst__DOT__wr_curr_addr_q = 0U;
        __Vdly__ram_bvalid = 0U;
        vlSelf->__PVT__axi_mem_slave_inst__DOT__awburst_q = 0U;
        vlSelf->__PVT__axi_mem_slave_inst__DOT__awlen_q = 0U;
        vlSelf->__PVT__axi_mem_slave_inst__DOT__awaddr_q = 0U;
        vlSelf->__PVT__ram_bresp = 0U;
        vlSelf->__PVT__ram_bid = 0U;
        __Vdly__axi_mem_slave_inst__DOT__rd_state_q = 0U;
        vlSelf->__PVT__axi_mem_slave_inst__DOT__araddr_q = 0U;
        vlSelf->__PVT__axi_mem_slave_inst__DOT__arid_q = 0U;
        __Vdly__axi_mem_slave_inst__DOT__arlen_q = 0U;
        __Vdly__axi_mem_slave_inst__DOT__rd_beat_cnt_q = 0U;
        __Vdly__axi_mem_slave_inst__DOT__rd_curr_addr_q = 0U;
        __Vdly__ram_rvalid = 0U;
        vlSelf->__PVT__ram_rid = 0U;
        vlSelf->__PVT__ram_rlast = 0U;
        vlSelf->__PVT__ram_rresp = 0U;
        vlSelf->__PVT__axi_mem_slave_inst__DOT__awid_q = 0U;
        vlSelf->__PVT__axi_mem_slave_inst__DOT__wr_state_q = 0U;
    } else {
        if (((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[4U] 
              >> 0x12U) & (0U == (IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__wr_state_q)))) {
            __Vdly__axi_mem_slave_inst__DOT__wr_beat_cnt_q = 0U;
            __Vdly__axi_mem_slave_inst__DOT__wr_curr_addr_q 
                = ((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[6U] 
                    << 9U) | (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[5U] 
                              >> 0x17U));
        }
        if (((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[2U] 
              >> 7U) & (1U == (IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__wr_state_q)))) {
            __Vdly__axi_mem_slave_inst__DOT__wr_beat_cnt_q 
                = (0xffU & ((IData)(1U) + (IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__wr_beat_cnt_q)));
            __Vdly__axi_mem_slave_inst__DOT__wr_curr_addr_q 
                = ((IData)(8U) + vlSelf->__PVT__axi_mem_slave_inst__DOT__wr_curr_addr_q);
        }
        if ((IData)(((1U == (IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__wr_state_q)) 
                     & (0x280U == (0x280U & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[2U]))))) {
            __Vdly__ram_bvalid = 1U;
            vlSelf->__PVT__ram_bresp = 0U;
            vlSelf->__PVT__ram_bid = vlSelf->__PVT__axi_mem_slave_inst__DOT__awid_q;
        } else if (((IData)(vlSelf->__PVT__ram_bvalid) 
                    & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[2U] 
                       >> 6U))) {
            __Vdly__ram_bvalid = 0U;
        }
        if (((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[4U] 
              >> 0x12U) & (0U == (IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__wr_state_q)))) {
            vlSelf->__PVT__axi_mem_slave_inst__DOT__awburst_q 
                = (3U & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[5U] 
                         >> 0xaU));
            vlSelf->__PVT__axi_mem_slave_inst__DOT__awlen_q 
                = (0xffU & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[5U] 
                            >> 0xfU));
            vlSelf->__PVT__axi_mem_slave_inst__DOT__awaddr_q 
                = ((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[6U] 
                    << 9U) | (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[5U] 
                              >> 0x17U));
            vlSelf->__PVT__axi_mem_slave_inst__DOT__awid_q 
                = (0x3fU & (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[6U] 
                            >> 0x17U));
        }
        if ((0U == (IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_state_q))) {
            if (((vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[0U] 
                  >> 1U) & (IData)(vlSelf->__PVT__ram_arready))) {
                vlSelf->__PVT__axi_mem_slave_inst__DOT__araddr_q 
                    = vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[1U];
                vlSelf->__PVT__axi_mem_slave_inst__DOT__arid_q 
                    = (0x3fU & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[2U]);
                __Vdly__axi_mem_slave_inst__DOT__arlen_q 
                    = (vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[0U] 
                       >> 0x18U);
                __Vdly__axi_mem_slave_inst__DOT__rd_beat_cnt_q = 0U;
                __Vdly__axi_mem_slave_inst__DOT__rd_curr_addr_q 
                    = vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[1U];
                __Vdly__axi_mem_slave_inst__DOT__rd_state_q = 1U;
                __Vdly__ram_rvalid = 1U;
                vlSelf->__PVT__ram_rid = (0x3fU & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[2U]);
                vlSelf->__PVT__ram_rresp = 0U;
                vlSelf->__PVT__ram_rlast = (0U == (
                                                   vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[0U] 
                                                   >> 0x18U));
            }
        } else if ((1U == (IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_state_q))) {
            if (((IData)(vlSelf->__PVT__ram_rvalid) 
                 & vlSymsp->TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux.__PVT__mst_req_o[0U])) {
                if (((IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_cnt_q) 
                     == (IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__arlen_q))) {
                    __Vdly__ram_rvalid = 0U;
                    vlSelf->__PVT__ram_rlast = 0U;
                    __Vdly__axi_mem_slave_inst__DOT__rd_state_q = 0U;
                } else {
                    __Vdly__axi_mem_slave_inst__DOT__rd_beat_cnt_q 
                        = (0xffU & ((IData)(1U) + (IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_cnt_q)));
                    __Vdly__axi_mem_slave_inst__DOT__rd_curr_addr_q 
                        = ((IData)(8U) + vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_curr_addr_q);
                    vlSelf->__PVT__ram_rlast = (((IData)(1U) 
                                                 + (IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_cnt_q)) 
                                                == (IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__arlen_q));
                }
            }
        }
        vlSelf->__PVT__axi_mem_slave_inst__DOT__wr_state_q 
            = vlSelf->__PVT__axi_mem_slave_inst__DOT__wr_state_next;
    }
    vlSelf->__Vcellout__i2c_master_inst__wb_dat_o = 
        (0xffU & ((0x10U & vlSelf->__PVT__wb_m2s_io_adr)
                   ? ((8U & vlSelf->__PVT__wb_m2s_io_adr)
                       ? ((4U & vlSelf->__PVT__wb_m2s_io_adr)
                           ? 0U : (IData)(vlSelf->__PVT__i2c_master_inst__DOT__cr))
                       : ((4U & vlSelf->__PVT__wb_m2s_io_adr)
                           ? (IData)(vlSelf->__PVT__i2c_master_inst__DOT__txr)
                           : (((IData)(vlSelf->__PVT__i2c_master_inst__DOT__rxack) 
                               << 7U) | (((IData)(vlSelf->__PVT__i2c_master_inst__DOT__i2c_busy) 
                                          << 6U) | 
                                         (((IData)(vlSelf->__PVT__i2c_master_inst__DOT__al) 
                                           << 5U) | 
                                          (((IData)(vlSelf->__PVT__i2c_master_inst__DOT__tip) 
                                            << 1U) 
                                           | (IData)(vlSelf->__PVT__i2c_master_inst__DOT__irq_flag)))))))
                   : ((8U & vlSelf->__PVT__wb_m2s_io_adr)
                       ? ((4U & vlSelf->__PVT__wb_m2s_io_adr)
                           ? (IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__sr)
                           : (IData)(vlSelf->__PVT__i2c_master_inst__DOT__ctr))
                       : ((4U & vlSelf->__PVT__wb_m2s_io_adr)
                           ? ((IData)(vlSelf->__PVT__i2c_master_inst__DOT__prer) 
                              >> 8U) : (IData)(vlSelf->__PVT__i2c_master_inst__DOT__prer)))));
    vlSelf->__PVT__axi_mem_slave_inst__DOT__wr_beat_cnt_q 
        = __Vdly__axi_mem_slave_inst__DOT__wr_beat_cnt_q;
    vlSelf->__PVT__ram_bvalid = __Vdly__ram_bvalid;
    vlSelf->__PVT__axi_mem_slave_inst__DOT__wr_curr_addr_q 
        = __Vdly__axi_mem_slave_inst__DOT__wr_curr_addr_q;
    if (__Vdlyvset__axi_mem_slave_inst__DOT__mem__v0) {
        vlSelf->__PVT__axi_mem_slave_inst__DOT__mem[__Vdlyvdim0__axi_mem_slave_inst__DOT__mem__v0] 
            = __Vdlyvval__axi_mem_slave_inst__DOT__mem__v0;
    }
    if (__Vdlyvset__axi_mem_slave_inst__DOT__mem__v1) {
        vlSelf->__PVT__axi_mem_slave_inst__DOT__mem[__Vdlyvdim0__axi_mem_slave_inst__DOT__mem__v1] 
            = __Vdlyvval__axi_mem_slave_inst__DOT__mem__v1;
    }
    if (__Vdlyvset__axi_mem_slave_inst__DOT__mem__v2) {
        vlSelf->__PVT__axi_mem_slave_inst__DOT__mem[__Vdlyvdim0__axi_mem_slave_inst__DOT__mem__v2] 
            = __Vdlyvval__axi_mem_slave_inst__DOT__mem__v2;
    }
    if (__Vdlyvset__axi_mem_slave_inst__DOT__mem__v3) {
        vlSelf->__PVT__axi_mem_slave_inst__DOT__mem[__Vdlyvdim0__axi_mem_slave_inst__DOT__mem__v3] 
            = __Vdlyvval__axi_mem_slave_inst__DOT__mem__v3;
    }
    if (__Vdlyvset__axi_mem_slave_inst__DOT__mem__v4) {
        vlSelf->__PVT__axi_mem_slave_inst__DOT__mem[__Vdlyvdim0__axi_mem_slave_inst__DOT__mem__v4] 
            = __Vdlyvval__axi_mem_slave_inst__DOT__mem__v4;
    }
    if (__Vdlyvset__axi_mem_slave_inst__DOT__mem__v5) {
        vlSelf->__PVT__axi_mem_slave_inst__DOT__mem[__Vdlyvdim0__axi_mem_slave_inst__DOT__mem__v5] 
            = __Vdlyvval__axi_mem_slave_inst__DOT__mem__v5;
    }
    if (__Vdlyvset__axi_mem_slave_inst__DOT__mem__v6) {
        vlSelf->__PVT__axi_mem_slave_inst__DOT__mem[__Vdlyvdim0__axi_mem_slave_inst__DOT__mem__v6] 
            = __Vdlyvval__axi_mem_slave_inst__DOT__mem__v6;
    }
    if (__Vdlyvset__axi_mem_slave_inst__DOT__mem__v7) {
        vlSelf->__PVT__axi_mem_slave_inst__DOT__mem[__Vdlyvdim0__axi_mem_slave_inst__DOT__mem__v7] 
            = __Vdlyvval__axi_mem_slave_inst__DOT__mem__v7;
    }
    vlSelf->__PVT__axi_mem_slave_inst__DOT__arlen_q 
        = __Vdly__axi_mem_slave_inst__DOT__arlen_q;
    vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_cnt_q 
        = __Vdly__axi_mem_slave_inst__DOT__rd_beat_cnt_q;
    vlSelf->__PVT__ram_rvalid = __Vdly__ram_rvalid;
    vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_state_q 
        = __Vdly__axi_mem_slave_inst__DOT__rd_state_q;
    vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_curr_addr_q 
        = __Vdly__axi_mem_slave_inst__DOT__rd_curr_addr_q;
    vlSelf->__PVT__ram_arready = (0U == (IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_state_q));
    vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data 
        = ((0xffffffffffffff00ULL & vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data) 
           | (IData)((IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__mem
                             [(0xffffU & vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_curr_addr_q)])));
    vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data 
        = ((0xffffffffffff00ffULL & vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data) 
           | ((QData)((IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__mem
                              [(0xffffU & ((IData)(1U) 
                                           + vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_curr_addr_q))])) 
              << 8U));
    vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data 
        = ((0xffffffffff00ffffULL & vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data) 
           | ((QData)((IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__mem
                              [(0xffffU & ((IData)(2U) 
                                           + vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_curr_addr_q))])) 
              << 0x10U));
    vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data 
        = ((0xffffffff00ffffffULL & vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data) 
           | ((QData)((IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__mem
                              [(0xffffU & ((IData)(3U) 
                                           + vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_curr_addr_q))])) 
              << 0x18U));
    vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data 
        = ((0xffffff00ffffffffULL & vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data) 
           | ((QData)((IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__mem
                              [(0xffffU & ((IData)(4U) 
                                           + vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_curr_addr_q))])) 
              << 0x20U));
    vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data 
        = ((0xffff00ffffffffffULL & vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data) 
           | ((QData)((IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__mem
                              [(0xffffU & ((IData)(5U) 
                                           + vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_curr_addr_q))])) 
              << 0x28U));
    vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data 
        = ((0xff00ffffffffffffULL & vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data) 
           | ((QData)((IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__mem
                              [(0xffffU & ((IData)(6U) 
                                           + vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_curr_addr_q))])) 
              << 0x30U));
    vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data 
        = ((0xffffffffffffffULL & vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data) 
           | ((QData)((IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__mem
                              [(0xffffU & ((IData)(7U) 
                                           + vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_curr_addr_q))])) 
              << 0x38U));
    vlSelf->__PVT__axi_intercon__DOT__slaves_resp[2U] 
        = ((0x1ffffffU & vlSelf->__PVT__axi_intercon__DOT__slaves_resp[2U]) 
           | (((IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data) 
               << 0x1cU) | (((IData)(vlSelf->__PVT__ram_rresp) 
                             << 0x1aU) | ((IData)(vlSelf->__PVT__ram_rlast) 
                                          << 0x19U))));
    vlSelf->__PVT__axi_intercon__DOT__slaves_resp[3U] 
        = (((0x1ffffffU & ((IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data) 
                           >> 4U)) | ((0x1ffffffU & 
                                       ((IData)(vlSelf->__PVT__ram_rresp) 
                                        >> 6U)) | ((IData)(vlSelf->__PVT__ram_rlast) 
                                                   >> 7U))) 
           | ((0xe000000U & ((IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data) 
                             >> 4U)) | ((IData)((vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data 
                                                 >> 0x20U)) 
                                        << 0x1cU)));
    vlSelf->__PVT__axi_intercon__DOT__slaves_resp[4U] 
        = ((0x1ffffffU & ((IData)((vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data 
                                   >> 0x20U)) >> 4U)) 
           | (((IData)(vlSelf->__PVT__ram_rid) << 0x1cU) 
              | (0xe000000U & ((IData)((vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_beat_data 
                                        >> 0x20U)) 
                               >> 4U))));
    vlSelf->__PVT__axi_intercon__DOT__slaves_resp[5U] 
        = ((0xfff8U & vlSelf->__PVT__axi_intercon__DOT__slaves_resp[5U]) 
           | (0xffffU & ((0x1fffffcU & ((IData)(vlSelf->__PVT__ram_rvalid) 
                                        << 2U)) | (0x1ffffffU 
                                                   & ((IData)(vlSelf->__PVT__ram_rid) 
                                                      >> 4U)))));
    vlSelf->__PVT__axi_intercon__DOT__slaves_resp[5U] 
        = ((0xfU & vlSelf->__PVT__axi_intercon__DOT__slaves_resp[5U]) 
           | (0xfff0U & (((0U == (IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__wr_state_q)) 
                          << 0xfU) | (((0U == (IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__rd_state_q)) 
                                       << 0xeU) | (
                                                   ((1U 
                                                     == (IData)(vlSelf->__PVT__axi_mem_slave_inst__DOT__wr_state_q)) 
                                                    << 0xdU) 
                                                   | (((IData)(vlSelf->__PVT__ram_bvalid) 
                                                       << 0xcU) 
                                                      | (((IData)(vlSelf->__PVT__ram_bid) 
                                                          << 6U) 
                                                         | ((IData)(vlSelf->__PVT__ram_bresp) 
                                                            << 4U))))))));
}

VL_INLINE_OPT void Vtb_top_soc_top__Pz1_D1000_I4000___nba_sequent__TOP__tb_top__DUT__1(Vtb_top_soc_top__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+        Vtb_top_soc_top__Pz1_D1000_I4000___nba_sequent__TOP__tb_top__DUT__1\n"); );
    // Init
    CData/*0:0*/ spi1__DOT__wfifo__DOT____VdfgTmp_hbf3f7ff0__0;
    spi1__DOT__wfifo__DOT____VdfgTmp_hbf3f7ff0__0 = 0;
    CData/*0:0*/ spi2__DOT__wfifo__DOT____VdfgTmp_hbf3f7ff0__0;
    spi2__DOT__wfifo__DOT____VdfgTmp_hbf3f7ff0__0 = 0;
    IData/*31:0*/ __Vdly__ptc_top_inst__DOT__rptc_cntr;
    __Vdly__ptc_top_inst__DOT__rptc_cntr = 0;
    CData/*0:0*/ __Vdly__spi1__DOT__spif;
    __Vdly__spi1__DOT__spif = 0;
    CData/*0:0*/ __Vdly__spi1__DOT__wcol;
    __Vdly__spi1__DOT__wcol = 0;
    SData/*11:0*/ __Vdly__spi1__DOT__clkcnt;
    __Vdly__spi1__DOT__clkcnt = 0;
    CData/*1:0*/ __Vdly__spi1__DOT__state;
    __Vdly__spi1__DOT__state = 0;
    CData/*2:0*/ __Vdly__spi1__DOT__bcnt;
    __Vdly__spi1__DOT__bcnt = 0;
    CData/*7:0*/ __Vdly__spi1__DOT__treg;
    __Vdly__spi1__DOT__treg = 0;
    CData/*0:0*/ __Vdly__spi1__DOT__wfre;
    __Vdly__spi1__DOT__wfre = 0;
    CData/*0:0*/ __Vdly__o_flash_sclk;
    __Vdly__o_flash_sclk = 0;
    CData/*1:0*/ __Vdly__spi1__DOT__tcnt;
    __Vdly__spi1__DOT__tcnt = 0;
    CData/*0:0*/ __Vdly__spi2__DOT__spif;
    __Vdly__spi2__DOT__spif = 0;
    CData/*0:0*/ __Vdly__spi2__DOT__wcol;
    __Vdly__spi2__DOT__wcol = 0;
    SData/*11:0*/ __Vdly__spi2__DOT__clkcnt;
    __Vdly__spi2__DOT__clkcnt = 0;
    CData/*1:0*/ __Vdly__spi2__DOT__state;
    __Vdly__spi2__DOT__state = 0;
    CData/*2:0*/ __Vdly__spi2__DOT__bcnt;
    __Vdly__spi2__DOT__bcnt = 0;
    CData/*7:0*/ __Vdly__spi2__DOT__treg;
    __Vdly__spi2__DOT__treg = 0;
    CData/*0:0*/ __Vdly__spi2__DOT__wfre;
    __Vdly__spi2__DOT__wfre = 0;
    CData/*0:0*/ __Vdly__o_sclk;
    __Vdly__o_sclk = 0;
    CData/*1:0*/ __Vdly__spi2__DOT__tcnt;
    __Vdly__spi2__DOT__tcnt = 0;
    IData/*31:0*/ __Vdly__gpio_module__DOT__rgpio_is;
    __Vdly__gpio_module__DOT__rgpio_is = 0;
    IData/*31:0*/ __Vdly__clint_inst__DOT__clint_inst__DOT__mtime_lo;
    __Vdly__clint_inst__DOT__clint_inst__DOT__mtime_lo = 0;
    IData/*31:0*/ __Vdly__clint_inst__DOT__clint_inst__DOT__mtime_hi;
    __Vdly__clint_inst__DOT__clint_inst__DOT__mtime_hi = 0;
    SData/*8:0*/ __Vdly__ptc_top_inst__DOT__rptc_ctrl;
    __Vdly__ptc_top_inst__DOT__rptc_ctrl = 0;
    CData/*0:0*/ __Vdlyvset__spi1__DOT__rfifo__DOT__mem__v0;
    __Vdlyvset__spi1__DOT__rfifo__DOT__mem__v0 = 0;
    CData/*1:0*/ __Vdlyvdim0__spi1__DOT__rfifo__DOT__mem__v4;
    __Vdlyvdim0__spi1__DOT__rfifo__DOT__mem__v4 = 0;
    CData/*7:0*/ __Vdlyvval__spi1__DOT__rfifo__DOT__mem__v4;
    __Vdlyvval__spi1__DOT__rfifo__DOT__mem__v4 = 0;
    CData/*0:0*/ __Vdlyvset__spi1__DOT__rfifo__DOT__mem__v4;
    __Vdlyvset__spi1__DOT__rfifo__DOT__mem__v4 = 0;
    CData/*0:0*/ __Vdlyvset__spi1__DOT__wfifo__DOT__mem__v0;
    __Vdlyvset__spi1__DOT__wfifo__DOT__mem__v0 = 0;
    CData/*1:0*/ __Vdlyvdim0__spi1__DOT__wfifo__DOT__mem__v4;
    __Vdlyvdim0__spi1__DOT__wfifo__DOT__mem__v4 = 0;
    CData/*7:0*/ __Vdlyvval__spi1__DOT__wfifo__DOT__mem__v4;
    __Vdlyvval__spi1__DOT__wfifo__DOT__mem__v4 = 0;
    CData/*0:0*/ __Vdlyvset__spi1__DOT__wfifo__DOT__mem__v4;
    __Vdlyvset__spi1__DOT__wfifo__DOT__mem__v4 = 0;
    CData/*0:0*/ __Vdlyvset__spi2__DOT__rfifo__DOT__mem__v0;
    __Vdlyvset__spi2__DOT__rfifo__DOT__mem__v0 = 0;
    CData/*1:0*/ __Vdlyvdim0__spi2__DOT__rfifo__DOT__mem__v4;
    __Vdlyvdim0__spi2__DOT__rfifo__DOT__mem__v4 = 0;
    CData/*7:0*/ __Vdlyvval__spi2__DOT__rfifo__DOT__mem__v4;
    __Vdlyvval__spi2__DOT__rfifo__DOT__mem__v4 = 0;
    CData/*0:0*/ __Vdlyvset__spi2__DOT__rfifo__DOT__mem__v4;
    __Vdlyvset__spi2__DOT__rfifo__DOT__mem__v4 = 0;
    CData/*0:0*/ __Vdlyvset__spi2__DOT__wfifo__DOT__mem__v0;
    __Vdlyvset__spi2__DOT__wfifo__DOT__mem__v0 = 0;
    CData/*1:0*/ __Vdlyvdim0__spi2__DOT__wfifo__DOT__mem__v4;
    __Vdlyvdim0__spi2__DOT__wfifo__DOT__mem__v4 = 0;
    CData/*7:0*/ __Vdlyvval__spi2__DOT__wfifo__DOT__mem__v4;
    __Vdlyvval__spi2__DOT__wfifo__DOT__mem__v4 = 0;
    CData/*0:0*/ __Vdlyvset__spi2__DOT__wfifo__DOT__mem__v4;
    __Vdlyvset__spi2__DOT__wfifo__DOT__mem__v4 = 0;
    CData/*0:0*/ __Vdlyvset__plic_inst__DOT__core_i__DOT__priority_o__v0;
    __Vdlyvset__plic_inst__DOT__core_i__DOT__priority_o__v0 = 0;
    CData/*2:0*/ __Vdlyvdim0__plic_inst__DOT__core_i__DOT__priority_o__v7;
    __Vdlyvdim0__plic_inst__DOT__core_i__DOT__priority_o__v7 = 0;
    CData/*2:0*/ __Vdlyvval__plic_inst__DOT__core_i__DOT__priority_o__v7;
    __Vdlyvval__plic_inst__DOT__core_i__DOT__priority_o__v7 = 0;
    CData/*0:0*/ __Vdlyvset__plic_inst__DOT__core_i__DOT__priority_o__v7;
    __Vdlyvset__plic_inst__DOT__core_i__DOT__priority_o__v7 = 0;
    // Body
    __Vdly__spi2__DOT__clkcnt = vlSelf->__PVT__spi2__DOT__clkcnt;
    __Vdly__spi1__DOT__clkcnt = vlSelf->__PVT__spi1__DOT__clkcnt;
    __Vdly__spi2__DOT__wcol = vlSelf->__PVT__spi2__DOT__wcol;
    __Vdly__spi1__DOT__wcol = vlSelf->__PVT__spi1__DOT__wcol;
    __Vdly__ptc_top_inst__DOT__rptc_cntr = vlSelf->__PVT__ptc_top_inst__DOT__rptc_cntr;
    __Vdlyvset__spi2__DOT__wfifo__DOT__mem__v0 = 0U;
    __Vdlyvset__spi2__DOT__wfifo__DOT__mem__v4 = 0U;
    __Vdlyvset__spi1__DOT__wfifo__DOT__mem__v0 = 0U;
    __Vdlyvset__spi1__DOT__wfifo__DOT__mem__v4 = 0U;
    __Vdly__ptc_top_inst__DOT__rptc_ctrl = vlSelf->__PVT__ptc_top_inst__DOT__rptc_ctrl;
    __Vdly__spi2__DOT__wfre = vlSelf->__PVT__spi2__DOT__wfre;
    __Vdly__spi2__DOT__bcnt = vlSelf->__PVT__spi2__DOT__bcnt;
    __Vdly__spi2__DOT__state = vlSelf->__PVT__spi2__DOT__state;
    __Vdly__spi1__DOT__wfre = vlSelf->__PVT__spi1__DOT__wfre;
    __Vdly__spi1__DOT__bcnt = vlSelf->__PVT__spi1__DOT__bcnt;
    __Vdly__spi1__DOT__state = vlSelf->__PVT__spi1__DOT__state;
    __Vdly__o_sclk = vlSelf->__PVT__o_sclk;
    __Vdly__spi2__DOT__treg = vlSelf->__PVT__spi2__DOT__treg;
    __Vdly__o_flash_sclk = vlSelf->__PVT__o_flash_sclk;
    __Vdly__spi1__DOT__treg = vlSelf->__PVT__spi1__DOT__treg;
    __Vdly__spi2__DOT__spif = vlSelf->__PVT__spi2__DOT__spif;
    __Vdly__spi1__DOT__spif = vlSelf->__PVT__spi1__DOT__spif;
    __Vdly__clint_inst__DOT__clint_inst__DOT__mtime_hi 
        = vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtime_hi;
    __Vdly__clint_inst__DOT__clint_inst__DOT__mtime_lo 
        = vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtime_lo;
    __Vdly__spi2__DOT__tcnt = vlSelf->__PVT__spi2__DOT__tcnt;
    __Vdly__spi1__DOT__tcnt = vlSelf->__PVT__spi1__DOT__tcnt;
    __Vdly__gpio_module__DOT__rgpio_is = vlSelf->__PVT__gpio_module__DOT__rgpio_is;
    __Vdlyvset__spi2__DOT__rfifo__DOT__mem__v0 = 0U;
    __Vdlyvset__spi2__DOT__rfifo__DOT__mem__v4 = 0U;
    __Vdlyvset__spi1__DOT__rfifo__DOT__mem__v0 = 0U;
    __Vdlyvset__spi1__DOT__rfifo__DOT__mem__v4 = 0U;
    __Vdlyvset__plic_inst__DOT__core_i__DOT__priority_o__v0 = 0U;
    __Vdlyvset__plic_inst__DOT__core_i__DOT__priority_o__v7 = 0U;
    if ((1U & (~ (IData)(vlSelf->__PVT__ptc_top_inst__DOT__cntr_rst)))) {
        vlSelf->__PVT__plic_inst__DOT__core_i__DOT__unnamedblk3__DOT__i = 8U;
    }
    vlSelf->__PVT__wb_s2m_gpio_ack = ((~ (IData)(vlSelf->__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                      & ((IData)(vlSelf->__PVT__gpio_module__DOT__wb_acc) 
                                         & (~ (IData)(vlSelf->__PVT__wb_s2m_gpio_ack))));
    vlSelf->__PVT__wb_s2m_spi_ack = ((~ (IData)(vlSelf->__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                     & ((IData)(vlSelf->__PVT__spi2__DOT__wb_acc) 
                                        & (~ (IData)(vlSelf->__PVT__wb_s2m_spi_ack))));
    vlSelf->__PVT__wb_s2m_spi_flash_ack = ((~ (IData)(vlSelf->__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                           & ((IData)(vlSelf->__PVT__spi1__DOT__wb_acc) 
                                              & (~ (IData)(vlSelf->__PVT__wb_s2m_spi_flash_ack))));
    __Vdly__spi2__DOT__wcol = ((~ (IData)(vlSelf->__PVT__ptc_top_inst__DOT__cntr_rst)) 
                               & (((IData)(vlSelf->__PVT__spi2__DOT__spcr) 
                                   >> 6U) & ((((IData)(vlSelf->__PVT__spi2__DOT__wfwe) 
                                               & (IData)(vlSelf->__PVT__spi2__DOT__wffull)) 
                                              | (IData)(vlSelf->__PVT__spi2__DOT__wcol)) 
                                             & (~ ((IData)(vlSelf->__PVT__spi2__DOT__wr_spsr) 
                                                   & (IData)(
                                                             (vlSelf->__PVT__wb_m2s_io_dat 
                                                              >> 6U)))))));
    __Vdly__spi1__DOT__wcol = ((~ (IData)(vlSelf->__PVT__ptc_top_inst__DOT__cntr_rst)) 
                               & (((IData)(vlSelf->__PVT__spi1__DOT__spcr) 
                                   >> 6U) & ((((IData)(vlSelf->__PVT__spi1__DOT__wfwe) 
                                               & (IData)(vlSelf->__PVT__spi1__DOT__wffull)) 
                                              | (IData)(vlSelf->__PVT__spi1__DOT__wcol)) 
                                             & (~ ((IData)(vlSelf->__PVT__spi1__DOT__wr_spsr) 
                                                   & (IData)(
                                                             (vlSelf->__PVT__wb_m2s_io_dat 
                                                              >> 6U)))))));
    __Vdly__spi2__DOT__spif = ((~ (IData)(vlSelf->__PVT__ptc_top_inst__DOT__cntr_rst)) 
                               & (((IData)(vlSelf->__PVT__spi2__DOT__spcr) 
                                   >> 6U) & ((((~ (IData)(
                                                          (0U 
                                                           != (IData)(vlSelf->__PVT__spi2__DOT__tcnt)))) 
                                               & (IData)(vlSelf->__PVT__spi2__DOT__rfwe)) 
                                              | (IData)(vlSelf->__PVT__spi2__DOT__spif)) 
                                             & (~ ((IData)(vlSelf->__PVT__spi2__DOT__wr_spsr) 
                                                   & (IData)(
                                                             (vlSelf->__PVT__wb_m2s_io_dat 
                                                              >> 7U)))))));
    __Vdly__spi1__DOT__spif = ((~ (IData)(vlSelf->__PVT__ptc_top_inst__DOT__cntr_rst)) 
                               & (((IData)(vlSelf->__PVT__spi1__DOT__spcr) 
                                   >> 6U) & ((((~ (IData)(
                                                          (0U 
                                                           != (IData)(vlSelf->__PVT__spi1__DOT__tcnt)))) 
                                               & (IData)(vlSelf->__PVT__spi1__DOT__rfwe)) 
                                              | (IData)(vlSelf->__PVT__spi1__DOT__spif)) 
                                             & (~ ((IData)(vlSelf->__PVT__spi1__DOT__wr_spsr) 
                                                   & (IData)(
                                                             (vlSelf->__PVT__wb_m2s_io_dat 
                                                              >> 7U)))))));
    vlSelf->__PVT__plic_inst__DOT__gw__BRA__3__KET____DOT__gateway_i__DOT__sync_int_2 
        = ((1U & (~ (IData)(vlSelf->__PVT__ptc_top_inst__DOT__cntr_rst))) 
           && (IData)(vlSelf->__PVT__plic_inst__DOT__gw__BRA__3__KET____DOT__gateway_i__DOT__sync_int_1));
    vlSelf->__PVT__plic_inst__DOT__gw__BRA__1__KET____DOT__gateway_i__DOT__sync_int_2 
        = ((1U & (~ (IData)(vlSelf->__PVT__ptc_top_inst__DOT__cntr_rst))) 
           && (IData)(vlSelf->__PVT__plic_inst__DOT__gw__BRA__1__KET____DOT__gateway_i__DOT__sync_int_1));
    vlSelf->__PVT__plic_inst__DOT__gw__BRA__7__KET____DOT__gateway_i__DOT__sync_int_2 
        = ((1U & (~ (IData)(vlSelf->__PVT__ptc_top_inst__DOT__cntr_rst))) 
           && (IData)(vlSelf->__PVT__plic_inst__DOT__gw__BRA__7__KET____DOT__gateway_i__DOT__sync_int_1));
    vlSelf->__PVT__plic_inst__DOT__gw__BRA__6__KET____DOT__gateway_i__DOT__sync_int_2 
        = ((1U & (~ (IData)(vlSelf->__PVT__ptc_top_inst__DOT__cntr_rst))) 
           && (IData)(vlSelf->__PVT__plic_inst__DOT__gw__BRA__6__KET____DOT__gateway_i__DOT__sync_int_1));
    vlSelf->__PVT__plic_inst__DOT__gw__BRA__5__KET____DOT__gateway_i__DOT__sync_int_2 
        = ((1U & (~ (IData)(vlSelf->__PVT__ptc_top_inst__DOT__cntr_rst))) 
           && (IData)(vlSelf->__PVT__plic_inst__DOT__gw__BRA__5__KET____DOT__gateway_i__DOT__sync_int_1));
    vlSelf->__PVT__plic_inst__DOT__gw__BRA__4__KET____DOT__gateway_i__DOT__sync_int_2 
        = ((1U & (~ (IData)(vlSelf->__PVT__ptc_top_inst__DOT__cntr_rst))) 
           && (IData)(vlSelf->__PVT__plic_inst__DOT__gw__BRA__4__KET____DOT__gateway_i__DOT__sync_int_1));
    vlSelf->__PVT__plic_inst__DOT__gw__BRA__2__KET____DOT__gateway_i__DOT__sync_int_2 
        = ((1U & (~ (IData)(vlSelf->__PVT__ptc_top_inst__DOT__cntr_rst))) 
           && (IData)(vlSelf->__PVT__plic_inst__DOT__gw__BRA__2__KET____DOT__gateway_i__DOT__sync_int_1));
    if (vlSelf->__PVT__ptc_top_inst__DOT__cntr_rst) {
        vlSelf->__PVT__spi1__DOT__rfifo__DOT__unnamedblk1__DOT__i = 4U;
        vlSelf->__PVT__spi1__DOT__wfifo__DOT__unnamedblk1__DOT__i = 4U;
        vlSelf->__PVT__spi2__DOT__rfifo__DOT__unnamedblk1__DOT__i = 4U;
        vlSelf->__PVT__spi2__DOT__wfifo__DOT__unnamedblk1__DOT__i = 4U;
        vlSelf->__PVT__plic_inst__DOT__core_i__DOT__unnamedblk1__DOT__i = 8U;
        vlSelf->__PVT__plic_inst__DOT__core_i__DOT__unnamedblk2__DOT__i = 8U;
        __Vdly__spi2__DOT__clkcnt = 0U;
        __Vdly__spi1__DOT__clkcnt = 0U;
        __Vdly__ptc_top_inst__DOT__rptc_cntr = 0U;
        __Vdlyvset__spi2__DOT__wfifo__DOT__mem__v0 = 1U;
        __Vdlyvset__spi1__DOT__wfifo__DOT__mem__v0 = 1U;
        __Vdly__ptc_top_inst__DOT__rptc_ctrl = 0U;
        __Vdly__clint_inst__DOT__clint_inst__DOT__mtime_lo = 0U;
        __Vdly__clint_inst__DOT__clint_inst__DOT__mtime_hi = 0U;
        vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtime_lo 
            = __Vdly__clint_inst__DOT__clint_inst__DOT__mtime_lo;
        vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtime_hi 
            = __Vdly__clint_inst__DOT__clint_inst__DOT__mtime_hi;
        __Vdly__spi2__DOT__tcnt = 0U;
        vlSelf->__PVT__spi2__DOT__tcnt = __Vdly__spi2__DOT__tcnt;
        __Vdly__spi1__DOT__tcnt = 0U;
        vlSelf->__PVT__spi1__DOT__tcnt = __Vdly__spi1__DOT__tcnt;
        __Vdly__gpio_module__DOT__rgpio_is = 0U;
        vlSelf->__PVT__gpio_module__DOT__rgpio_is = __Vdly__gpio_module__DOT__rgpio_is;
        __Vdlyvset__spi2__DOT__rfifo__DOT__mem__v0 = 1U;
        __Vdlyvset__spi1__DOT__rfifo__DOT__mem__v0 = 1U;
        __Vdlyvset__plic_inst__DOT__core_i__DOT__priority_o__v0 = 1U;
    } else {
        __Vdly__spi2__DOT__clkcnt = (0xfffU & ((((IData)(vlSelf->__PVT__spi2__DOT__spcr) 
                                                 >> 6U) 
                                                & ((0U 
                                                    != (IData)(vlSelf->__PVT__spi2__DOT__clkcnt)) 
                                                   & (0U 
                                                      != (IData)(vlSelf->__PVT__spi2__DOT__state))))
                                                ? ((IData)(vlSelf->__PVT__spi2__DOT__clkcnt) 
                                                   - (IData)(1U))
                                                : (
                                                   (8U 
                                                    & (IData)(vlSelf->__PVT__spi2__DOT__espr))
                                                    ? 
                                                   ((4U 
                                                     & (IData)(vlSelf->__PVT__spi2__DOT__espr))
                                                     ? 0xfffU
                                                     : 
                                                    ((2U 
                                                      & (IData)(vlSelf->__PVT__spi2__DOT__espr))
                                                      ? 
                                                     ((1U 
                                                       & (IData)(vlSelf->__PVT__spi2__DOT__espr))
                                                       ? 0x7ffU
                                                       : 0x3ffU)
                                                      : 
                                                     ((1U 
                                                       & (IData)(vlSelf->__PVT__spi2__DOT__espr))
                                                       ? 0x1ffU
                                                       : 0xffU)))
                                                    : 
                                                   ((4U 
                                                     & (IData)(vlSelf->__PVT__spi2__DOT__espr))
                                                     ? 
                                                    ((2U 
                                                      & (IData)(vlSelf->__PVT__spi2__DOT__espr))
                                                      ? 
                                                     ((1U 
                                                       & (IData)(vlSelf->__PVT__spi2__DOT__espr))
                                                       ? 0x7fU
                                                       : 0x3fU)
                                                      : 
                                                     ((1U 
                                                       & (IData)(vlSelf->__PVT__spi2__DOT__espr))
                                                       ? 7U
                                                       : 0x1fU))
                                                     : 
                                                    ((2U 
                                                      & (IData)(vlSelf->__PVT__spi2__DOT__espr))
                                                      ? 
                                                     ((1U 
                                                       & (IData)(vlSelf->__PVT__spi2__DOT__espr))
                                                       ? 0xfU
                                                       : 3U)
                                                      : 
                                                     ((1U 
                                                       & (IData)(vlSelf->__PVT__spi2__DOT__espr))
                                                       ? 1U
                                                       : 0U))))));
        __Vdly__spi1__DOT__clkcnt = (0xfffU & ((((IData)(vlSelf->__PVT__spi1__DOT__spcr) 
                                                 >> 6U) 
                                                & ((0U 
                                                    != (IData)(vlSelf->__PVT__spi1__DOT__clkcnt)) 
                                                   & (0U 
                                                      != (IData)(vlSelf->__PVT__spi1__DOT__state))))
                                                ? ((IData)(vlSelf->__PVT__spi1__DOT__clkcnt) 
                                                   - (IData)(1U))
                                                : (
                                                   (8U 
                                                    & (IData)(vlSelf->__PVT__spi1__DOT__espr))
                                                    ? 
                                                   ((4U 
                                                     & (IData)(vlSelf->__PVT__spi1__DOT__espr))
                                                     ? 0xfffU
                                                     : 
                                                    ((2U 
                                                      & (IData)(vlSelf->__PVT__spi1__DOT__espr))
                                                      ? 
                                                     ((1U 
                                                       & (IData)(vlSelf->__PVT__spi1__DOT__espr))
                                                       ? 0x7ffU
                                                       : 0x3ffU)
                                                      : 
                                                     ((1U 
                                                       & (IData)(vlSelf->__PVT__spi1__DOT__espr))
                                                       ? 0x1ffU
                                                       : 0xffU)))
                                                    : 
                                                   ((4U 
                                                     & (IData)(vlSelf->__PVT__spi1__DOT__espr))
                                                     ? 
                                                    ((2U 
                                                      & (IData)(vlSelf->__PVT__spi1__DOT__espr))
                                                      ? 
                                                     ((1U 
                                                       & (IData)(vlSelf->__PVT__spi1__DOT__espr))
                                                       ? 0x7fU
                                                       : 0x3fU)
                                                      : 
                                                     ((1U 
                                                       & (IData)(vlSelf->__PVT__spi1__DOT__espr))
                                                       ? 7U
                                                       : 0x1fU))
                                                     : 
                                                    ((2U 
                                                      & (IData)(vlSelf->__PVT__spi1__DOT__espr))
                                                      ? 
                                                     ((1U 
                                                       & (IData)(vlSelf->__PVT__spi1__DOT__espr))
                                                       ? 0xfU
                                                       : 3U)
                                                      : 
                                                     ((1U 
                                                       & (IData)(vlSelf->__PVT__spi1__DOT__espr))
                                                       ? 1U
                                                       : 0U))))));
        if ((((IData)(vlSelf->ptc_top_inst__DOT____VdfgTmp_h61526ae5__0) 
              & (0U == (0x1cU & vlSelf->__PVT__wb_m2s_io_adr))) 
             & (IData)(vlSelf->__PVT__wb_m2s_io_we))) {
            __Vdly__ptc_top_inst__DOT__rptc_cntr = (IData)(vlSelf->__PVT__wb_m2s_io_dat);
        } else if (vlSelf->__PVT__ptc_top_inst__DOT__restart) {
            __Vdly__ptc_top_inst__DOT__rptc_cntr = 0U;
        } else if ((1U & (((~ ((IData)(vlSelf->__PVT__ptc_top_inst__DOT__lrc_match) 
                               & ((IData)(vlSelf->__PVT__ptc_top_inst__DOT__rptc_ctrl) 
                                  >> 4U))) & (IData)(vlSelf->__PVT__ptc_top_inst__DOT__rptc_ctrl)) 
                          & (~ (IData)((4U == (6U & (IData)(vlSelf->__PVT__ptc_top_inst__DOT__rptc_ctrl)))))))) {
            __Vdly__ptc_top_inst__DOT__rptc_cntr = 
                ((IData)(1U) + vlSelf->__PVT__ptc_top_inst__DOT__rptc_cntr);
        }
        if (vlSelf->__PVT__spi2__DOT__wfwe) {
            __Vdlyvval__spi2__DOT__wfifo__DOT__mem__v4 
                = (0xffU & (IData)(vlSelf->__PVT__wb_m2s_io_dat));
            __Vdlyvset__spi2__DOT__wfifo__DOT__mem__v4 = 1U;
            __Vdlyvdim0__spi2__DOT__wfifo__DOT__mem__v4 
                = vlSelf->__PVT__spi2__DOT__wfifo__DOT__wp;
        }
        if (vlSelf->__PVT__spi1__DOT__wfwe) {
            __Vdlyvval__spi1__DOT__wfifo__DOT__mem__v4 
                = (0xffU & (IData)(vlSelf->__PVT__wb_m2s_io_dat));
            __Vdlyvset__spi1__DOT__wfifo__DOT__mem__v4 = 1U;
            __Vdlyvdim0__spi1__DOT__wfifo__DOT__mem__v4 
                = vlSelf->__PVT__spi1__DOT__wfifo__DOT__wp;
        }
        if ((((IData)(vlSelf->ptc_top_inst__DOT____VdfgTmp_h61526ae5__0) 
              & (0xcU == (0x1cU & vlSelf->__PVT__wb_m2s_io_adr))) 
             & (IData)(vlSelf->__PVT__wb_m2s_io_we))) {
            __Vdly__ptc_top_inst__DOT__rptc_ctrl = 
                (0x1ffU & (IData)(vlSelf->__PVT__wb_m2s_io_dat));
        } else if ((0x20U & (IData)(vlSelf->__PVT__ptc_top_inst__DOT__rptc_ctrl))) {
            __Vdly__ptc_top_inst__DOT__rptc_ctrl = 
                ((0x1bfU & (IData)(__Vdly__ptc_top_inst__DOT__rptc_ctrl)) 
                 | (0x40U & ((0xffffffc0U & (IData)(vlSelf->__PVT__ptc_top_inst__DOT__rptc_ctrl)) 
                             | ((IData)(vlSelf->__PVT__ptc_top_inst__DOT__int_ptc) 
                                << 6U))));
        }
        if ((((IData)(vlSelf->__PVT__wb_m2s_io_cyc) 
              & ((IData)(vlSelf->wb_intercon0__DOT____Vcellout__wb_mux_io__wbs_stb_o) 
                 >> 2U)) & (IData)(vlSelf->__PVT__wb_m2s_io_we))) {
            if ((0x20000c00U != vlSelf->__PVT__wb_m2s_io_adr)) {
                if ((0x20000c04U != vlSelf->__PVT__wb_m2s_io_adr)) {
                    if ((0x20000c08U == vlSelf->__PVT__wb_m2s_io_adr)) {
                        if ((1U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                            __Vdly__clint_inst__DOT__clint_inst__DOT__mtime_lo 
                                = ((0xffffff00U & __Vdly__clint_inst__DOT__clint_inst__DOT__mtime_lo) 
                                   | (0xffU & (IData)(vlSelf->__PVT__wb_m2s_io_dat)));
                        }
                        if ((2U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                            __Vdly__clint_inst__DOT__clint_inst__DOT__mtime_lo 
                                = ((0xffff00ffU & __Vdly__clint_inst__DOT__clint_inst__DOT__mtime_lo) 
                                   | (0xff00U & ((IData)(
                                                         (vlSelf->__PVT__wb_m2s_io_dat 
                                                          >> 8U)) 
                                                 << 8U)));
                        }
                        if ((4U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                            __Vdly__clint_inst__DOT__clint_inst__DOT__mtime_lo 
                                = ((0xff00ffffU & __Vdly__clint_inst__DOT__clint_inst__DOT__mtime_lo) 
                                   | (0xff0000U & ((IData)(
                                                           (vlSelf->__PVT__wb_m2s_io_dat 
                                                            >> 0x10U)) 
                                                   << 0x10U)));
                        }
                        if ((8U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                            __Vdly__clint_inst__DOT__clint_inst__DOT__mtime_lo 
                                = ((0xffffffU & __Vdly__clint_inst__DOT__clint_inst__DOT__mtime_lo) 
                                   | ((IData)((vlSelf->__PVT__wb_m2s_io_dat 
                                               >> 0x18U)) 
                                      << 0x18U));
                        }
                    } else if ((0x20000c0cU == vlSelf->__PVT__wb_m2s_io_adr)) {
                        if ((1U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                            __Vdly__clint_inst__DOT__clint_inst__DOT__mtime_hi 
                                = ((0xffffff00U & __Vdly__clint_inst__DOT__clint_inst__DOT__mtime_hi) 
                                   | (0xffU & (IData)(vlSelf->__PVT__wb_m2s_io_dat)));
                        }
                        if ((2U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                            __Vdly__clint_inst__DOT__clint_inst__DOT__mtime_hi 
                                = ((0xffff00ffU & __Vdly__clint_inst__DOT__clint_inst__DOT__mtime_hi) 
                                   | (0xff00U & ((IData)(
                                                         (vlSelf->__PVT__wb_m2s_io_dat 
                                                          >> 8U)) 
                                                 << 8U)));
                        }
                        if ((4U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                            __Vdly__clint_inst__DOT__clint_inst__DOT__mtime_hi 
                                = ((0xff00ffffU & __Vdly__clint_inst__DOT__clint_inst__DOT__mtime_hi) 
                                   | (0xff0000U & ((IData)(
                                                           (vlSelf->__PVT__wb_m2s_io_dat 
                                                            >> 0x10U)) 
                                                   << 0x10U)));
                        }
                        if ((8U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                            __Vdly__clint_inst__DOT__clint_inst__DOT__mtime_hi 
                                = ((0xffffffU & __Vdly__clint_inst__DOT__clint_inst__DOT__mtime_hi) 
                                   | ((IData)((vlSelf->__PVT__wb_m2s_io_dat 
                                               >> 0x18U)) 
                                      << 0x18U));
                        }
                    }
                }
            }
        } else if ((1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__core_halted)))) {
            if ((0xffffffffU == vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtime_lo)) {
                __Vdly__clint_inst__DOT__clint_inst__DOT__mtime_hi 
                    = ((IData)(1U) + vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtime_hi);
                __Vdly__clint_inst__DOT__clint_inst__DOT__mtime_lo = 0U;
            } else {
                __Vdly__clint_inst__DOT__clint_inst__DOT__mtime_lo 
                    = ((IData)(1U) + vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtime_lo);
            }
        }
        vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtime_lo 
            = __Vdly__clint_inst__DOT__clint_inst__DOT__mtime_lo;
        vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtime_hi 
            = __Vdly__clint_inst__DOT__clint_inst__DOT__mtime_hi;
        if ((0x40U & (IData)(vlSelf->__PVT__spi2__DOT__spcr))) {
            if (vlSelf->__PVT__spi2__DOT__rfwe) {
                __Vdly__spi2__DOT__tcnt = (3U & ((0U 
                                                  != (IData)(vlSelf->__PVT__spi2__DOT__tcnt))
                                                  ? 
                                                 ((IData)(vlSelf->__PVT__spi2__DOT__tcnt) 
                                                  - (IData)(1U))
                                                  : 
                                                 ((IData)(vlSelf->__PVT__spi2__DOT__sper) 
                                                  >> 6U)));
            }
        } else {
            __Vdly__spi2__DOT__tcnt = (3U & ((IData)(vlSelf->__PVT__spi2__DOT__sper) 
                                             >> 6U));
        }
        vlSelf->__PVT__spi2__DOT__tcnt = __Vdly__spi2__DOT__tcnt;
        if ((0x40U & (IData)(vlSelf->__PVT__spi1__DOT__spcr))) {
            if (vlSelf->__PVT__spi1__DOT__rfwe) {
                __Vdly__spi1__DOT__tcnt = (3U & ((0U 
                                                  != (IData)(vlSelf->__PVT__spi1__DOT__tcnt))
                                                  ? 
                                                 ((IData)(vlSelf->__PVT__spi1__DOT__tcnt) 
                                                  - (IData)(1U))
                                                  : 
                                                 ((IData)(vlSelf->__PVT__spi1__DOT__sper) 
                                                  >> 6U)));
            }
        } else {
            __Vdly__spi1__DOT__tcnt = (3U & ((IData)(vlSelf->__PVT__spi1__DOT__sper) 
                                             >> 6U));
        }
        vlSelf->__PVT__spi1__DOT__tcnt = __Vdly__spi1__DOT__tcnt;
        if ((0x20U & ((IData)(1U) << (7U & (vlSelf->__PVT__wb_m2s_io_adr 
                                            >> 2U))))) {
            if ((1U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                __Vdly__gpio_module__DOT__rgpio_is 
                    = ((0xffffff00U & __Vdly__gpio_module__DOT__rgpio_is) 
                       | (0xffU & (vlSelf->__PVT__gpio_module__DOT__rgpio_is 
                                   & (~ (IData)(vlSelf->__PVT__wb_m2s_io_dat)))));
            }
            if ((2U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                __Vdly__gpio_module__DOT__rgpio_is 
                    = ((0xffff00ffU & __Vdly__gpio_module__DOT__rgpio_is) 
                       | (0xff00U & (vlSelf->__PVT__gpio_module__DOT__rgpio_is 
                                     & ((~ (IData)(
                                                   (vlSelf->__PVT__wb_m2s_io_dat 
                                                    >> 8U))) 
                                        << 8U))));
            }
            if ((4U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                __Vdly__gpio_module__DOT__rgpio_is 
                    = ((0xff00ffffU & __Vdly__gpio_module__DOT__rgpio_is) 
                       | (0xff0000U & (vlSelf->__PVT__gpio_module__DOT__rgpio_is 
                                       & ((~ (IData)(
                                                     (vlSelf->__PVT__wb_m2s_io_dat 
                                                      >> 0x10U))) 
                                          << 0x10U))));
            }
            if ((8U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                __Vdly__gpio_module__DOT__rgpio_is 
                    = ((0xffffffU & __Vdly__gpio_module__DOT__rgpio_is) 
                       | (0xff000000U & (vlSelf->__PVT__gpio_module__DOT__rgpio_is 
                                         & ((~ (IData)(
                                                       (vlSelf->__PVT__wb_m2s_io_dat 
                                                        >> 0x18U))) 
                                            << 0x18U))));
            }
        } else {
            __Vdly__gpio_module__DOT__rgpio_is = (vlSelf->__PVT__gpio_module__DOT__rgpio_is 
                                                  | (vlSelf->__PVT__gpio_module__DOT__rgpio_oe 
                                                     & (vlSelf->__PVT__gpio_module__DOT__rgpio_ie 
                                                        & (vlSelf->__PVT__gpio_module__DOT__prev_sync 
                                                           ^ vlSelf->__PVT__gpio_module__DOT__sync1))));
        }
        vlSelf->__PVT__gpio_module__DOT__rgpio_is = __Vdly__gpio_module__DOT__rgpio_is;
        if (vlSelf->__PVT__spi2__DOT__rfwe) {
            __Vdlyvval__spi2__DOT__rfifo__DOT__mem__v4 
                = vlSelf->__PVT__spi2__DOT__treg;
            __Vdlyvset__spi2__DOT__rfifo__DOT__mem__v4 = 1U;
            __Vdlyvdim0__spi2__DOT__rfifo__DOT__mem__v4 
                = vlSelf->__PVT__spi2__DOT__rfifo__DOT__wp;
        }
        if (vlSelf->__PVT__spi1__DOT__rfwe) {
            __Vdlyvval__spi1__DOT__rfifo__DOT__mem__v4 
                = vlSelf->__PVT__spi1__DOT__treg;
            __Vdlyvset__spi1__DOT__rfifo__DOT__mem__v4 = 1U;
            __Vdlyvdim0__spi1__DOT__rfifo__DOT__mem__v4 
                = vlSelf->__PVT__spi1__DOT__rfifo__DOT__wp;
        }
        if (((IData)(vlSelf->__PVT__plic_inst__DOT__wb_write) 
             & (0U == (0xffffe0U & vlSelf->__PVT__wb_m2s_io_adr)))) {
            if ((1U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                vlSelf->plic_inst__DOT__core_i__DOT____Vlvbound_h87a80084__0 
                    = (7U & (IData)(vlSelf->__PVT__wb_m2s_io_dat));
                if ((6U >= (7U & ((vlSelf->__PVT__wb_m2s_io_adr 
                                   >> 2U) - (IData)(1U))))) {
                    __Vdlyvval__plic_inst__DOT__core_i__DOT__priority_o__v7 
                        = vlSelf->plic_inst__DOT__core_i__DOT____Vlvbound_h87a80084__0;
                    __Vdlyvset__plic_inst__DOT__core_i__DOT__priority_o__v7 = 1U;
                    __Vdlyvdim0__plic_inst__DOT__core_i__DOT__priority_o__v7 
                        = (7U & ((vlSelf->__PVT__wb_m2s_io_adr 
                                  >> 2U) - (IData)(1U)));
                }
            }
        }
    }
    if (__Vdlyvset__plic_inst__DOT__core_i__DOT__priority_o__v0) {
        vlSelf->__PVT__plic_inst__DOT__core_i__DOT__priority_o[0U] = 0U;
        vlSelf->__PVT__plic_inst__DOT__core_i__DOT__priority_o[1U] = 0U;
        vlSelf->__PVT__plic_inst__DOT__core_i__DOT__priority_o[2U] = 0U;
        vlSelf->__PVT__plic_inst__DOT__core_i__DOT__priority_o[3U] = 0U;
        vlSelf->__PVT__plic_inst__DOT__core_i__DOT__priority_o[4U] = 0U;
        vlSelf->__PVT__plic_inst__DOT__core_i__DOT__priority_o[5U] = 0U;
        vlSelf->__PVT__plic_inst__DOT__core_i__DOT__priority_o[6U] = 0U;
    }
    if (__Vdlyvset__plic_inst__DOT__core_i__DOT__priority_o__v7) {
        vlSelf->__PVT__plic_inst__DOT__core_i__DOT__priority_o[__Vdlyvdim0__plic_inst__DOT__core_i__DOT__priority_o__v7] 
            = __Vdlyvval__plic_inst__DOT__core_i__DOT__priority_o__v7;
    }
    if (vlSelf->__PVT__ptc_top_inst__DOT__cntr_rst) {
        vlSelf->__PVT__pwm_pad_o = 0U;
        vlSelf->__PVT__plic_inst__DOT__gw__BRA__7__KET____DOT__gateway_i__DOT__state = 0U;
        vlSelf->__PVT__plic_inst__DOT__gw__BRA__6__KET____DOT__gateway_i__DOT__state = 0U;
        vlSelf->__PVT__plic_inst__DOT__gw__BRA__5__KET____DOT__gateway_i__DOT__state = 0U;
        vlSelf->__PVT__plic_inst__DOT__gw__BRA__4__KET____DOT__gateway_i__DOT__state = 0U;
        vlSelf->__PVT__plic_inst__DOT__gw__BRA__3__KET____DOT__gateway_i__DOT__state = 0U;
        vlSelf->__PVT__plic_inst__DOT__gw__BRA__2__KET____DOT__gateway_i__DOT__state = 0U;
        vlSelf->__PVT__plic_inst__DOT__gw__BRA__1__KET____DOT__gateway_i__DOT__state = 0U;
        vlSelf->__PVT__gpio_module__DOT__rgpio_out = 0U;
        vlSelf->__PVT__gpio_module__DOT__io_sel_reg = 0x7fffU;
        vlSelf->__PVT__plic_inst__DOT__core_i__DOT__thr_reg = 0U;
        vlSelf->__PVT__ptc_top_inst__DOT__rptc_hrc = 0U;
        vlSelf->__PVT__ptc_top_inst__DOT__rptc_lrc = 0U;
        vlSelf->__PVT__ptc_top_inst__DOT__rptc_cntr 
            = __Vdly__ptc_top_inst__DOT__rptc_cntr;
        vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtimecmp_hi = 0U;
        vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtimecmp_lo = 0U;
        vlSelf->__PVT__spi2__DOT__wfifo__DOT__gb = 0U;
        vlSelf->__PVT__spi1__DOT__wfifo__DOT__gb = 0U;
        vlSelf->__PVT__spi_rdt_2 = 0U;
    } else {
        if (vlSelf->__PVT__ptc_top_inst__DOT__lrc_match) {
            vlSelf->__PVT__pwm_pad_o = 0U;
        } else if (vlSelf->__PVT__ptc_top_inst__DOT__hrc_match) {
            vlSelf->__PVT__pwm_pad_o = 1U;
        }
        vlSelf->__PVT__plic_inst__DOT__gw__BRA__7__KET____DOT__gateway_i__DOT__state 
            = vlSelf->__PVT__plic_inst__DOT__gw__BRA__7__KET____DOT__gateway_i__DOT__next_state;
        vlSelf->__PVT__plic_inst__DOT__gw__BRA__6__KET____DOT__gateway_i__DOT__state 
            = vlSelf->__PVT__plic_inst__DOT__gw__BRA__6__KET____DOT__gateway_i__DOT__next_state;
        vlSelf->__PVT__plic_inst__DOT__gw__BRA__5__KET____DOT__gateway_i__DOT__state 
            = vlSelf->__PVT__plic_inst__DOT__gw__BRA__5__KET____DOT__gateway_i__DOT__next_state;
        vlSelf->__PVT__plic_inst__DOT__gw__BRA__4__KET____DOT__gateway_i__DOT__state 
            = vlSelf->__PVT__plic_inst__DOT__gw__BRA__4__KET____DOT__gateway_i__DOT__next_state;
        vlSelf->__PVT__plic_inst__DOT__gw__BRA__3__KET____DOT__gateway_i__DOT__state 
            = vlSelf->__PVT__plic_inst__DOT__gw__BRA__3__KET____DOT__gateway_i__DOT__next_state;
        vlSelf->__PVT__plic_inst__DOT__gw__BRA__2__KET____DOT__gateway_i__DOT__state 
            = vlSelf->__PVT__plic_inst__DOT__gw__BRA__2__KET____DOT__gateway_i__DOT__next_state;
        vlSelf->__PVT__plic_inst__DOT__gw__BRA__1__KET____DOT__gateway_i__DOT__state 
            = vlSelf->__PVT__plic_inst__DOT__gw__BRA__1__KET____DOT__gateway_i__DOT__next_state;
        if (vlSelf->__PVT__gpio_module__DOT__gpio_write) {
            if ((2U & ((IData)(1U) << (7U & (vlSelf->__PVT__wb_m2s_io_adr 
                                             >> 2U))))) {
                if ((1U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                    vlSelf->__PVT__gpio_module__DOT__rgpio_out 
                        = ((0xffffff00U & vlSelf->__PVT__gpio_module__DOT__rgpio_out) 
                           | (0xffU & (IData)(vlSelf->__PVT__wb_m2s_io_dat)));
                }
                if ((2U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                    vlSelf->__PVT__gpio_module__DOT__rgpio_out 
                        = ((0xffff00ffU & vlSelf->__PVT__gpio_module__DOT__rgpio_out) 
                           | (0xff00U & ((IData)((vlSelf->__PVT__wb_m2s_io_dat 
                                                  >> 8U)) 
                                         << 8U)));
                }
                if ((4U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                    vlSelf->__PVT__gpio_module__DOT__rgpio_out 
                        = ((0xff00ffffU & vlSelf->__PVT__gpio_module__DOT__rgpio_out) 
                           | (0xff0000U & ((IData)(
                                                   (vlSelf->__PVT__wb_m2s_io_dat 
                                                    >> 0x10U)) 
                                           << 0x10U)));
                }
                if ((8U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                    vlSelf->__PVT__gpio_module__DOT__rgpio_out 
                        = ((0xffffffU & vlSelf->__PVT__gpio_module__DOT__rgpio_out) 
                           | ((IData)((vlSelf->__PVT__wb_m2s_io_dat 
                                       >> 0x18U)) << 0x18U));
                }
            }
            if ((1U & (~ (0x7fU & (((IData)(1U) << 
                                    (7U & (vlSelf->__PVT__wb_m2s_io_adr 
                                           >> 2U))) 
                                   >> 1U))))) {
                if ((1U & (~ (0x3fU & (((IData)(1U) 
                                        << (7U & (vlSelf->__PVT__wb_m2s_io_adr 
                                                  >> 2U))) 
                                       >> 2U))))) {
                    if ((8U & ((IData)(1U) << (7U & 
                                               (vlSelf->__PVT__wb_m2s_io_adr 
                                                >> 2U))))) {
                        if ((2U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                            vlSelf->__PVT__gpio_module__DOT__io_sel_reg 
                                = ((0x7f00U & (IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg)) 
                                   | (0xffU & (IData)(vlSelf->__PVT__wb_m2s_io_dat)));
                        }
                        if ((4U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                            vlSelf->__PVT__gpio_module__DOT__io_sel_reg 
                                = ((0xffU & (IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg)) 
                                   | (0x7f00U & ((IData)(
                                                         (vlSelf->__PVT__wb_m2s_io_dat 
                                                          >> 8U)) 
                                                 << 8U)));
                        }
                    }
                }
            }
        }
        if (((IData)(vlSelf->__PVT__plic_inst__DOT__wb_write) 
             & (0x200000U == (0xfffffcU & vlSelf->__PVT__wb_m2s_io_adr)))) {
            if ((1U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                vlSelf->__PVT__plic_inst__DOT__core_i__DOT__thr_reg 
                    = ((0xffffff00U & vlSelf->__PVT__plic_inst__DOT__core_i__DOT__thr_reg) 
                       | (0xffU & (IData)(vlSelf->__PVT__wb_m2s_io_dat)));
            }
            if ((2U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                vlSelf->__PVT__plic_inst__DOT__core_i__DOT__thr_reg 
                    = ((0xffff00ffU & vlSelf->__PVT__plic_inst__DOT__core_i__DOT__thr_reg) 
                       | (0xff00U & ((IData)((vlSelf->__PVT__wb_m2s_io_dat 
                                              >> 8U)) 
                                     << 8U)));
            }
            if ((4U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                vlSelf->__PVT__plic_inst__DOT__core_i__DOT__thr_reg 
                    = ((0xff00ffffU & vlSelf->__PVT__plic_inst__DOT__core_i__DOT__thr_reg) 
                       | (0xff0000U & ((IData)((vlSelf->__PVT__wb_m2s_io_dat 
                                                >> 0x10U)) 
                                       << 0x10U)));
            }
            if ((8U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                vlSelf->__PVT__plic_inst__DOT__core_i__DOT__thr_reg 
                    = ((0xffffffU & vlSelf->__PVT__plic_inst__DOT__core_i__DOT__thr_reg) 
                       | ((IData)((vlSelf->__PVT__wb_m2s_io_dat 
                                   >> 0x18U)) << 0x18U));
            }
        }
        if ((((IData)(vlSelf->ptc_top_inst__DOT____VdfgTmp_h61526ae5__0) 
              & (4U == (0x1cU & vlSelf->__PVT__wb_m2s_io_adr))) 
             & (IData)(vlSelf->__PVT__wb_m2s_io_we))) {
            vlSelf->__PVT__ptc_top_inst__DOT__rptc_hrc 
                = (IData)(vlSelf->__PVT__wb_m2s_io_dat);
        } else if ((0x100U & (IData)(vlSelf->__PVT__ptc_top_inst__DOT__rptc_ctrl))) {
            vlSelf->__PVT__ptc_top_inst__DOT__rptc_hrc 
                = vlSelf->__PVT__ptc_top_inst__DOT__rptc_cntr;
        }
        if ((((IData)(vlSelf->ptc_top_inst__DOT____VdfgTmp_h61526ae5__0) 
              & (8U == (0x1cU & vlSelf->__PVT__wb_m2s_io_adr))) 
             & (IData)(vlSelf->__PVT__wb_m2s_io_we))) {
            vlSelf->__PVT__ptc_top_inst__DOT__rptc_lrc 
                = (IData)(vlSelf->__PVT__wb_m2s_io_dat);
        } else if ((0x100U & (IData)(vlSelf->__PVT__ptc_top_inst__DOT__rptc_ctrl))) {
            vlSelf->__PVT__ptc_top_inst__DOT__rptc_lrc 
                = vlSelf->__PVT__ptc_top_inst__DOT__rptc_cntr;
        }
        vlSelf->__PVT__ptc_top_inst__DOT__rptc_cntr 
            = __Vdly__ptc_top_inst__DOT__rptc_cntr;
        if ((((IData)(vlSelf->__PVT__wb_m2s_io_cyc) 
              & ((IData)(vlSelf->wb_intercon0__DOT____Vcellout__wb_mux_io__wbs_stb_o) 
                 >> 2U)) & (IData)(vlSelf->__PVT__wb_m2s_io_we))) {
            if ((0x20000c00U != vlSelf->__PVT__wb_m2s_io_adr)) {
                if ((0x20000c04U == vlSelf->__PVT__wb_m2s_io_adr)) {
                    if ((1U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                        vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtimecmp_hi 
                            = ((0xffffff00U & vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtimecmp_hi) 
                               | (0xffU & (IData)(vlSelf->__PVT__wb_m2s_io_dat)));
                    }
                    if ((2U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                        vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtimecmp_hi 
                            = ((0xffff00ffU & vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtimecmp_hi) 
                               | (0xff00U & ((IData)(
                                                     (vlSelf->__PVT__wb_m2s_io_dat 
                                                      >> 8U)) 
                                             << 8U)));
                    }
                    if ((4U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                        vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtimecmp_hi 
                            = ((0xff00ffffU & vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtimecmp_hi) 
                               | (0xff0000U & ((IData)(
                                                       (vlSelf->__PVT__wb_m2s_io_dat 
                                                        >> 0x10U)) 
                                               << 0x10U)));
                    }
                    if ((8U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                        vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtimecmp_hi 
                            = ((0xffffffU & vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtimecmp_hi) 
                               | ((IData)((vlSelf->__PVT__wb_m2s_io_dat 
                                           >> 0x18U)) 
                                  << 0x18U));
                    }
                }
            }
            if ((0x20000c00U == vlSelf->__PVT__wb_m2s_io_adr)) {
                if ((1U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                    vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtimecmp_lo 
                        = ((0xffffff00U & vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtimecmp_lo) 
                           | (0xffU & (IData)(vlSelf->__PVT__wb_m2s_io_dat)));
                }
                if ((2U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                    vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtimecmp_lo 
                        = ((0xffff00ffU & vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtimecmp_lo) 
                           | (0xff00U & ((IData)((vlSelf->__PVT__wb_m2s_io_dat 
                                                  >> 8U)) 
                                         << 8U)));
                }
                if ((4U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                    vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtimecmp_lo 
                        = ((0xff00ffffU & vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtimecmp_lo) 
                           | (0xff0000U & ((IData)(
                                                   (vlSelf->__PVT__wb_m2s_io_dat 
                                                    >> 0x10U)) 
                                           << 0x10U)));
                }
                if ((8U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                    vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtimecmp_lo 
                        = ((0xffffffU & vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtimecmp_lo) 
                           | ((IData)((vlSelf->__PVT__wb_m2s_io_dat 
                                       >> 0x18U)) << 0x18U));
                }
            }
        }
        if ((0x40U & (IData)(vlSelf->__PVT__spi2__DOT__spcr))) {
            if ((((3U & ((IData)(1U) + (IData)(vlSelf->__PVT__spi2__DOT__wfifo__DOT__wp))) 
                  == (IData)(vlSelf->__PVT__spi2__DOT__wfifo__DOT__rp)) 
                 & (IData)(vlSelf->__PVT__spi2__DOT__wfwe))) {
                vlSelf->__PVT__spi2__DOT__wfifo__DOT__gb = 1U;
            } else if (vlSelf->__PVT__spi2__DOT__wfre) {
                vlSelf->__PVT__spi2__DOT__wfifo__DOT__gb = 0U;
            }
        } else {
            vlSelf->__PVT__spi2__DOT__wfifo__DOT__gb = 0U;
        }
        if ((0x40U & (IData)(vlSelf->__PVT__spi1__DOT__spcr))) {
            if ((((3U & ((IData)(1U) + (IData)(vlSelf->__PVT__spi1__DOT__wfifo__DOT__wp))) 
                  == (IData)(vlSelf->__PVT__spi1__DOT__wfifo__DOT__rp)) 
                 & (IData)(vlSelf->__PVT__spi1__DOT__wfwe))) {
                vlSelf->__PVT__spi1__DOT__wfifo__DOT__gb = 1U;
            } else if (vlSelf->__PVT__spi1__DOT__wfre) {
                vlSelf->__PVT__spi1__DOT__wfifo__DOT__gb = 0U;
            }
        } else {
            vlSelf->__PVT__spi1__DOT__wfifo__DOT__gb = 0U;
        }
        vlSelf->__PVT__spi_rdt_2 = ((0x10U & vlSelf->__PVT__wb_m2s_io_adr)
                                     ? ((8U & vlSelf->__PVT__wb_m2s_io_adr)
                                         ? 0U : ((4U 
                                                  & vlSelf->__PVT__wb_m2s_io_adr)
                                                  ? 0U
                                                  : (IData)(vlSelf->__PVT__spi2__DOT__ss_r)))
                                     : ((8U & vlSelf->__PVT__wb_m2s_io_adr)
                                         ? ((4U & vlSelf->__PVT__wb_m2s_io_adr)
                                             ? (IData)(vlSelf->__PVT__spi2__DOT__sper)
                                             : vlSelf->__PVT__spi2__DOT__rfifo__DOT__mem
                                            [vlSelf->__PVT__spi2__DOT__rfifo__DOT__rp])
                                         : ((4U & vlSelf->__PVT__wb_m2s_io_adr)
                                             ? (((IData)(vlSelf->__PVT__spi2__DOT__spif) 
                                                 << 7U) 
                                                | (((IData)(vlSelf->__PVT__spi2__DOT__wcol) 
                                                    << 6U) 
                                                   | (((IData)(vlSelf->__PVT__spi2__DOT__wffull) 
                                                       << 3U) 
                                                      | (((IData)(vlSelf->__PVT__spi2__DOT__wfempty) 
                                                          << 2U) 
                                                         | ((((IData)(vlSelf->spi2__DOT__rfifo__DOT____VdfgTmp_hbf3f7ff0__0) 
                                                              & (IData)(vlSelf->__PVT__spi2__DOT__rfifo__DOT__gb)) 
                                                             << 1U) 
                                                            | ((~ (IData)(vlSelf->__PVT__spi2__DOT__rfifo__DOT__gb)) 
                                                               & (IData)(vlSelf->spi2__DOT__rfifo__DOT____VdfgTmp_hbf3f7ff0__0)))))))
                                             : (IData)(vlSelf->__PVT__spi2__DOT__spcr))));
    }
    vlSelf->__PVT__spi2__DOT__wcol = __Vdly__spi2__DOT__wcol;
    if (__Vdlyvset__spi2__DOT__rfifo__DOT__mem__v0) {
        vlSelf->__PVT__spi2__DOT__rfifo__DOT__mem[0U] = 0U;
        vlSelf->__PVT__spi2__DOT__rfifo__DOT__mem[1U] = 0U;
        vlSelf->__PVT__spi2__DOT__rfifo__DOT__mem[2U] = 0U;
        vlSelf->__PVT__spi2__DOT__rfifo__DOT__mem[3U] = 0U;
    }
    if (__Vdlyvset__spi2__DOT__rfifo__DOT__mem__v4) {
        vlSelf->__PVT__spi2__DOT__rfifo__DOT__mem[__Vdlyvdim0__spi2__DOT__rfifo__DOT__mem__v4] 
            = __Vdlyvval__spi2__DOT__rfifo__DOT__mem__v4;
    }
    vlSelf->__PVT__spi_rdt = ((IData)(vlSelf->__PVT__ptc_top_inst__DOT__cntr_rst)
                               ? 0U : ((0x10U & vlSelf->__PVT__wb_m2s_io_adr)
                                        ? ((8U & vlSelf->__PVT__wb_m2s_io_adr)
                                            ? 0U : 
                                           ((4U & vlSelf->__PVT__wb_m2s_io_adr)
                                             ? 0U : (IData)(vlSelf->__PVT__spi1__DOT__ss_r)))
                                        : ((8U & vlSelf->__PVT__wb_m2s_io_adr)
                                            ? ((4U 
                                                & vlSelf->__PVT__wb_m2s_io_adr)
                                                ? (IData)(vlSelf->__PVT__spi1__DOT__sper)
                                                : vlSelf->__PVT__spi1__DOT__rfifo__DOT__mem
                                               [vlSelf->__PVT__spi1__DOT__rfifo__DOT__rp])
                                            : ((4U 
                                                & vlSelf->__PVT__wb_m2s_io_adr)
                                                ? (
                                                   ((IData)(vlSelf->__PVT__spi1__DOT__spif) 
                                                    << 7U) 
                                                   | (((IData)(vlSelf->__PVT__spi1__DOT__wcol) 
                                                       << 6U) 
                                                      | (((IData)(vlSelf->__PVT__spi1__DOT__wffull) 
                                                          << 3U) 
                                                         | (((IData)(vlSelf->__PVT__spi1__DOT__wfempty) 
                                                             << 2U) 
                                                            | ((((IData)(vlSelf->spi1__DOT__rfifo__DOT____VdfgTmp_hbf3f7ff0__0) 
                                                                 & (IData)(vlSelf->__PVT__spi1__DOT__rfifo__DOT__gb)) 
                                                                << 1U) 
                                                               | ((~ (IData)(vlSelf->__PVT__spi1__DOT__rfifo__DOT__gb)) 
                                                                  & (IData)(vlSelf->spi1__DOT__rfifo__DOT____VdfgTmp_hbf3f7ff0__0)))))))
                                                : (IData)(vlSelf->__PVT__spi1__DOT__spcr)))));
    vlSelf->__PVT__spi1__DOT__wcol = __Vdly__spi1__DOT__wcol;
    if (__Vdlyvset__spi1__DOT__rfifo__DOT__mem__v0) {
        vlSelf->__PVT__spi1__DOT__rfifo__DOT__mem[0U] = 0U;
        vlSelf->__PVT__spi1__DOT__rfifo__DOT__mem[1U] = 0U;
        vlSelf->__PVT__spi1__DOT__rfifo__DOT__mem[2U] = 0U;
        vlSelf->__PVT__spi1__DOT__rfifo__DOT__mem[3U] = 0U;
    }
    if (__Vdlyvset__spi1__DOT__rfifo__DOT__mem__v4) {
        vlSelf->__PVT__spi1__DOT__rfifo__DOT__mem[__Vdlyvdim0__spi1__DOT__rfifo__DOT__mem__v4] 
            = __Vdlyvval__spi1__DOT__rfifo__DOT__mem__v4;
    }
    vlSelf->__PVT__ptc_top_inst__DOT__int_ptc = ((~ (IData)(vlSelf->__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                                 & (IData)(vlSelf->__PVT__ptc_top_inst__DOT__int_match));
    vlSelf->__PVT__plic_inst__DOT__gw__BRA__3__KET____DOT__gateway_i__DOT__sync_int_1 
        = ((1U & (~ (IData)(vlSelf->__PVT__ptc_top_inst__DOT__cntr_rst))) 
           && (IData)(vlSelf->plic_inst__DOT____Vcellinp__gw__BRA__3__KET____DOT__gateway_i__int_in));
    vlSelf->__PVT__plic_inst__DOT__gw__BRA__1__KET____DOT__gateway_i__DOT__sync_int_1 
        = ((1U & (~ (IData)(vlSelf->__PVT__ptc_top_inst__DOT__cntr_rst))) 
           && (1U & ((IData)(vlSelf->__PVT__ptc_top_inst__DOT__rptc_ctrl) 
                     >> 6U)));
    vlSelf->__PVT__plic_inst__DOT__gw__BRA__7__KET____DOT__gateway_i__DOT__sync_int_1 
        = ((1U & (~ (IData)(vlSelf->__PVT__ptc_top_inst__DOT__cntr_rst))) 
           && (IData)(vlSymsp->TOP__tb_top__DUT__uart16550_1.__PVT__int_o));
    vlSelf->__PVT__plic_inst__DOT__gw__BRA__6__KET____DOT__gateway_i__DOT__sync_int_1 
        = ((1U & (~ (IData)(vlSelf->__PVT__ptc_top_inst__DOT__cntr_rst))) 
           && (IData)(vlSymsp->TOP__tb_top__DUT__uart16550_0.__PVT__int_o));
    vlSelf->__PVT__plic_inst__DOT__gw__BRA__5__KET____DOT__gateway_i__DOT__sync_int_1 
        = ((1U & (~ (IData)(vlSelf->__PVT__ptc_top_inst__DOT__cntr_rst))) 
           && (IData)(vlSelf->__PVT__spi_flash_irq));
    vlSelf->__PVT__plic_inst__DOT__gw__BRA__4__KET____DOT__gateway_i__DOT__sync_int_1 
        = ((1U & (~ (IData)(vlSelf->__PVT__ptc_top_inst__DOT__cntr_rst))) 
           && (IData)(vlSelf->__PVT__spi2_irq));
    vlSelf->__PVT__plic_inst__DOT__gw__BRA__2__KET____DOT__gateway_i__DOT__sync_int_1 
        = ((1U & (~ (IData)(vlSelf->__PVT__ptc_top_inst__DOT__cntr_rst))) 
           && (IData)(vlSelf->__PVT__i2c_irq));
    if (vlSelf->__PVT__ptc_top_inst__DOT__cntr_rst) {
        vlSelf->__PVT__plic_inst__DOT__core_i__DOT__en_reg = 0U;
        vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg = 0U;
    } else {
        vlSelf->__PVT__plic_inst__DOT__core_i__DOT__en_reg 
            = (0xfeU & (IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__en_reg));
        if (((IData)(vlSelf->__PVT__plic_inst__DOT__wb_write) 
             & (0x2000U == (0xfffffcU & vlSelf->__PVT__wb_m2s_io_adr)))) {
            if ((1U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                vlSelf->__PVT__plic_inst__DOT__core_i__DOT__en_reg 
                    = ((1U & (IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__en_reg)) 
                       | (0xfeU & ((IData)((vlSelf->__PVT__wb_m2s_io_dat 
                                            >> 1U)) 
                                   << 1U)));
            }
        }
        vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg 
            = (0xfeU & (IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg));
        if ((1U & (IData)(vlSelf->__PVT__plic_inst__DOT__gateway_pending))) {
            vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg 
                = (2U | (IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg));
        } else if (((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__claim_sig) 
                    & (1U == vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_id
                       [7U]))) {
            vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg 
                = (0xfdU & (IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg));
        }
        if ((2U & (IData)(vlSelf->__PVT__plic_inst__DOT__gateway_pending))) {
            vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg 
                = (4U | (IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg));
        } else if (((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__claim_sig) 
                    & (2U == vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_id
                       [7U]))) {
            vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg 
                = (0xfbU & (IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg));
        }
        if ((4U & (IData)(vlSelf->__PVT__plic_inst__DOT__gateway_pending))) {
            vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg 
                = (8U | (IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg));
        } else if (((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__claim_sig) 
                    & (3U == vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_id
                       [7U]))) {
            vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg 
                = (0xf7U & (IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg));
        }
        if ((8U & (IData)(vlSelf->__PVT__plic_inst__DOT__gateway_pending))) {
            vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg 
                = (0x10U | (IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg));
        } else if (((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__claim_sig) 
                    & (4U == vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_id
                       [7U]))) {
            vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg 
                = (0xefU & (IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg));
        }
        if ((0x10U & (IData)(vlSelf->__PVT__plic_inst__DOT__gateway_pending))) {
            vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg 
                = (0x20U | (IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg));
        } else if (((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__claim_sig) 
                    & (5U == vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_id
                       [7U]))) {
            vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg 
                = (0xdfU & (IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg));
        }
        if ((0x20U & (IData)(vlSelf->__PVT__plic_inst__DOT__gateway_pending))) {
            vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg 
                = (0x40U | (IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg));
        } else if (((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__claim_sig) 
                    & (6U == vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_id
                       [7U]))) {
            vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg 
                = (0xbfU & (IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg));
        }
        if ((0x40U & (IData)(vlSelf->__PVT__plic_inst__DOT__gateway_pending))) {
            vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg 
                = (0x80U | (IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg));
        } else if (((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__claim_sig) 
                    & (7U == vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_id
                       [7U]))) {
            vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg 
                = (0x7fU & (IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg));
        }
    }
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_and_o[1U] 
        = ((- (IData)((1U & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg) 
                             >> 1U)))) & vlSelf->__PVT__plic_inst__DOT__core_i__DOT__priority_o
           [0U]);
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_and_o[2U] 
        = ((- (IData)((1U & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg) 
                             >> 2U)))) & vlSelf->__PVT__plic_inst__DOT__core_i__DOT__priority_o
           [1U]);
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_and_o[3U] 
        = ((- (IData)((1U & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg) 
                             >> 3U)))) & vlSelf->__PVT__plic_inst__DOT__core_i__DOT__priority_o
           [2U]);
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_and_o[4U] 
        = ((- (IData)((1U & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg) 
                             >> 4U)))) & vlSelf->__PVT__plic_inst__DOT__core_i__DOT__priority_o
           [3U]);
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_and_o[5U] 
        = ((- (IData)((1U & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg) 
                             >> 5U)))) & vlSelf->__PVT__plic_inst__DOT__core_i__DOT__priority_o
           [4U]);
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_and_o[6U] 
        = ((- (IData)((1U & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg) 
                             >> 6U)))) & vlSelf->__PVT__plic_inst__DOT__core_i__DOT__priority_o
           [5U]);
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_and_o[7U] 
        = ((- (IData)((1U & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg) 
                             >> 7U)))) & vlSelf->__PVT__plic_inst__DOT__core_i__DOT__priority_o
           [6U]);
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_i[1U] 
        = ((- (IData)((1U & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__en_reg) 
                             >> 1U)))) & ((- (IData)(
                                                     (1U 
                                                      & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg) 
                                                         >> 1U)))) 
                                          & vlSelf->__PVT__plic_inst__DOT__core_i__DOT__priority_o
                                          [0U]));
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_i[2U] 
        = ((- (IData)((1U & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__en_reg) 
                             >> 2U)))) & ((- (IData)(
                                                     (1U 
                                                      & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg) 
                                                         >> 2U)))) 
                                          & vlSelf->__PVT__plic_inst__DOT__core_i__DOT__priority_o
                                          [1U]));
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_i[3U] 
        = ((- (IData)((1U & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__en_reg) 
                             >> 3U)))) & ((- (IData)(
                                                     (1U 
                                                      & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg) 
                                                         >> 3U)))) 
                                          & vlSelf->__PVT__plic_inst__DOT__core_i__DOT__priority_o
                                          [2U]));
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_i[4U] 
        = ((- (IData)((1U & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__en_reg) 
                             >> 4U)))) & ((- (IData)(
                                                     (1U 
                                                      & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg) 
                                                         >> 4U)))) 
                                          & vlSelf->__PVT__plic_inst__DOT__core_i__DOT__priority_o
                                          [3U]));
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_i[5U] 
        = ((- (IData)((1U & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__en_reg) 
                             >> 5U)))) & ((- (IData)(
                                                     (1U 
                                                      & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg) 
                                                         >> 5U)))) 
                                          & vlSelf->__PVT__plic_inst__DOT__core_i__DOT__priority_o
                                          [4U]));
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_i[6U] 
        = ((- (IData)((1U & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__en_reg) 
                             >> 6U)))) & ((- (IData)(
                                                     (1U 
                                                      & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg) 
                                                         >> 6U)))) 
                                          & vlSelf->__PVT__plic_inst__DOT__core_i__DOT__priority_o
                                          [5U]));
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_i[7U] 
        = ((- (IData)((1U & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__en_reg) 
                             >> 7U)))) & ((- (IData)(
                                                     (1U 
                                                      & ((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__ip_reg) 
                                                         >> 7U)))) 
                                          & vlSelf->__PVT__plic_inst__DOT__core_i__DOT__priority_o
                                          [6U]));
    vlSelf->__PVT__ptc_top_inst__DOT__rptc_ctrl = __Vdly__ptc_top_inst__DOT__rptc_ctrl;
    if (vlSelf->__PVT__ptc_top_inst__DOT__cntr_rst) {
        vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__msip = 0U;
        vlSelf->__PVT__gpio_module__DOT__prev_sync = 0U;
        vlSelf->__PVT__gpio_module__DOT__rgpio_oe = 0xffffffffU;
        vlSelf->__PVT__gpio_module__DOT__rgpio_ie = 0U;
    } else {
        if ((((IData)(vlSelf->__PVT__wb_m2s_io_cyc) 
              & ((IData)(vlSelf->wb_intercon0__DOT____Vcellout__wb_mux_io__wbs_stb_o) 
                 >> 2U)) & (IData)(vlSelf->__PVT__wb_m2s_io_we))) {
            if ((0x20000c00U != vlSelf->__PVT__wb_m2s_io_adr)) {
                if ((0x20000c04U != vlSelf->__PVT__wb_m2s_io_adr)) {
                    if ((0x20000c08U != vlSelf->__PVT__wb_m2s_io_adr)) {
                        if ((0x20000c0cU != vlSelf->__PVT__wb_m2s_io_adr)) {
                            if ((0x20000c10U == vlSelf->__PVT__wb_m2s_io_adr)) {
                                if ((1U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                                    vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__msip 
                                        = ((0xffffff00U 
                                            & vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__msip) 
                                           | (0xffU 
                                              & (IData)(vlSelf->__PVT__wb_m2s_io_dat)));
                                }
                                if ((2U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                                    vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__msip 
                                        = ((0xffff00ffU 
                                            & vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__msip) 
                                           | (0xff00U 
                                              & ((IData)(
                                                         (vlSelf->__PVT__wb_m2s_io_dat 
                                                          >> 8U)) 
                                                 << 8U)));
                                }
                                if ((4U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                                    vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__msip 
                                        = ((0xff00ffffU 
                                            & vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__msip) 
                                           | (0xff0000U 
                                              & ((IData)(
                                                         (vlSelf->__PVT__wb_m2s_io_dat 
                                                          >> 0x10U)) 
                                                 << 0x10U)));
                                }
                                if ((8U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                                    vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__msip 
                                        = ((0xffffffU 
                                            & vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__msip) 
                                           | ((IData)(
                                                      (vlSelf->__PVT__wb_m2s_io_dat 
                                                       >> 0x18U)) 
                                              << 0x18U));
                                }
                            }
                        }
                    }
                }
            }
        }
        vlSelf->__PVT__gpio_module__DOT__prev_sync 
            = vlSelf->__PVT__gpio_module__DOT__sync1;
        if (vlSelf->__PVT__gpio_module__DOT__gpio_write) {
            if ((1U & (~ (0x7fU & (((IData)(1U) << 
                                    (7U & (vlSelf->__PVT__wb_m2s_io_adr 
                                           >> 2U))) 
                                   >> 1U))))) {
                if ((4U & ((IData)(1U) << (7U & (vlSelf->__PVT__wb_m2s_io_adr 
                                                 >> 2U))))) {
                    if ((1U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                        vlSelf->__PVT__gpio_module__DOT__rgpio_oe 
                            = ((0xffffff00U & vlSelf->__PVT__gpio_module__DOT__rgpio_oe) 
                               | (0xffU & (IData)(vlSelf->__PVT__wb_m2s_io_dat)));
                    }
                    if ((2U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                        vlSelf->__PVT__gpio_module__DOT__rgpio_oe 
                            = ((0xffff00ffU & vlSelf->__PVT__gpio_module__DOT__rgpio_oe) 
                               | (0xff00U & ((IData)(
                                                     (vlSelf->__PVT__wb_m2s_io_dat 
                                                      >> 8U)) 
                                             << 8U)));
                    }
                    if ((4U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                        vlSelf->__PVT__gpio_module__DOT__rgpio_oe 
                            = ((0xff00ffffU & vlSelf->__PVT__gpio_module__DOT__rgpio_oe) 
                               | (0xff0000U & ((IData)(
                                                       (vlSelf->__PVT__wb_m2s_io_dat 
                                                        >> 0x10U)) 
                                               << 0x10U)));
                    }
                    if ((8U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                        vlSelf->__PVT__gpio_module__DOT__rgpio_oe 
                            = ((0xffffffU & vlSelf->__PVT__gpio_module__DOT__rgpio_oe) 
                               | ((IData)((vlSelf->__PVT__wb_m2s_io_dat 
                                           >> 0x18U)) 
                                  << 0x18U));
                    }
                }
                if ((1U & (~ (0x3fU & (((IData)(1U) 
                                        << (7U & (vlSelf->__PVT__wb_m2s_io_adr 
                                                  >> 2U))) 
                                       >> 2U))))) {
                    if ((1U & (~ (0x1fU & (((IData)(1U) 
                                            << (7U 
                                                & (vlSelf->__PVT__wb_m2s_io_adr 
                                                   >> 2U))) 
                                           >> 3U))))) {
                        if ((0x10U & ((IData)(1U) << 
                                      (7U & (vlSelf->__PVT__wb_m2s_io_adr 
                                             >> 2U))))) {
                            if ((1U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                                vlSelf->__PVT__gpio_module__DOT__rgpio_ie 
                                    = ((0xffffff00U 
                                        & vlSelf->__PVT__gpio_module__DOT__rgpio_ie) 
                                       | (0xffU & (IData)(vlSelf->__PVT__wb_m2s_io_dat)));
                            }
                            if ((2U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                                vlSelf->__PVT__gpio_module__DOT__rgpio_ie 
                                    = ((0xffff00ffU 
                                        & vlSelf->__PVT__gpio_module__DOT__rgpio_ie) 
                                       | (0xff00U & 
                                          ((IData)(
                                                   (vlSelf->__PVT__wb_m2s_io_dat 
                                                    >> 8U)) 
                                           << 8U)));
                            }
                            if ((4U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                                vlSelf->__PVT__gpio_module__DOT__rgpio_ie 
                                    = ((0xff00ffffU 
                                        & vlSelf->__PVT__gpio_module__DOT__rgpio_ie) 
                                       | (0xff0000U 
                                          & ((IData)(
                                                     (vlSelf->__PVT__wb_m2s_io_dat 
                                                      >> 0x10U)) 
                                             << 0x10U)));
                            }
                            if ((8U & (IData)(vlSelf->__PVT__wb_m2s_io_sel))) {
                                vlSelf->__PVT__gpio_module__DOT__rgpio_ie 
                                    = ((0xffffffU & vlSelf->__PVT__gpio_module__DOT__rgpio_ie) 
                                       | ((IData)((vlSelf->__PVT__wb_m2s_io_dat 
                                                   >> 0x18U)) 
                                          << 0x18U));
                            }
                        }
                    }
                }
            }
        }
    }
    vlSelf->plic_inst__DOT____Vcellinp__gw__BRA__3__KET____DOT__gateway_i__int_in 
        = (0U != (vlSelf->__PVT__gpio_module__DOT__rgpio_ie 
                  & vlSelf->__PVT__gpio_module__DOT__rgpio_is));
    vlSelf->__PVT__ptc_top_inst__DOT__hrc_match = ((IData)(vlSelf->__PVT__ptc_top_inst__DOT__rptc_ctrl) 
                                                   & (vlSelf->__PVT__ptc_top_inst__DOT__rptc_cntr 
                                                      == vlSelf->__PVT__ptc_top_inst__DOT__rptc_hrc));
    vlSelf->__PVT__ptc_top_inst__DOT__lrc_match = ((IData)(vlSelf->__PVT__ptc_top_inst__DOT__rptc_ctrl) 
                                                   & (vlSelf->__PVT__ptc_top_inst__DOT__rptc_cntr 
                                                      == vlSelf->__PVT__ptc_top_inst__DOT__rptc_lrc));
    vlSelf->__PVT__spi_flash_irq = ((~ (IData)(vlSelf->__PVT__ptc_top_inst__DOT__cntr_rst)) 
                                    & ((IData)(vlSelf->__PVT__spi1__DOT__spif) 
                                       & ((IData)(vlSelf->__PVT__spi1__DOT__spcr) 
                                          >> 7U)));
    vlSelf->__PVT__spi2_irq = ((~ (IData)(vlSelf->__PVT__ptc_top_inst__DOT__cntr_rst)) 
                               & ((IData)(vlSelf->__PVT__spi2__DOT__spif) 
                                  & ((IData)(vlSelf->__PVT__spi2__DOT__spcr) 
                                     >> 7U)));
    if (vlSelf->__PVT__ptc_top_inst__DOT__cntr_rst) {
        vlSelf->__PVT__spi2__DOT__wfifo__DOT__wp = 0U;
        vlSelf->__PVT__spi1__DOT__wfifo__DOT__wp = 0U;
        vlSelf->__PVT__spi2__DOT__sper = 0U;
        vlSelf->__PVT__spi2__DOT__ss_r = 0U;
        vlSelf->__PVT__spi2__DOT__rfifo__DOT__gb = 0U;
        vlSelf->__PVT__spi1__DOT__sper = 0U;
        vlSelf->__PVT__spi1__DOT__ss_r = 0U;
        vlSelf->__PVT__spi1__DOT__rfifo__DOT__gb = 0U;
        vlSelf->__PVT__gpio_module__DOT__sync1 = 0U;
        vlSelf->__PVT__spi2__DOT__rfifo__DOT__rp = 0U;
        vlSelf->__PVT__spi2__DOT__rfifo__DOT__wp = 0U;
        vlSelf->__PVT__spi1__DOT__rfifo__DOT__rp = 0U;
        vlSelf->__PVT__spi1__DOT__rfifo__DOT__wp = 0U;
        vlSelf->__PVT__gpio_module__DOT__sync0 = 0U;
        __Vdly__spi2__DOT__state = 0U;
        __Vdly__spi2__DOT__bcnt = 0U;
        __Vdly__spi2__DOT__treg = 0U;
        __Vdly__spi2__DOT__wfre = 0U;
        vlSelf->__PVT__spi2__DOT__rfwe = 0U;
        __Vdly__o_sclk = 0U;
        __Vdly__spi1__DOT__state = 0U;
        __Vdly__spi1__DOT__bcnt = 0U;
        __Vdly__spi1__DOT__treg = 0U;
        __Vdly__spi1__DOT__wfre = 0U;
        vlSelf->__PVT__spi1__DOT__rfwe = 0U;
        __Vdly__o_flash_sclk = 0U;
        vlSelf->__PVT__spi2__DOT__wfifo__DOT__rp = 0U;
        vlSelf->__PVT__spi1__DOT__wfifo__DOT__rp = 0U;
        vlSelf->__PVT__spi2__DOT__spcr = 0x10U;
        vlSelf->__PVT__spi1__DOT__spcr = 0x10U;
    } else {
        if ((0x40U & (IData)(vlSelf->__PVT__spi2__DOT__spcr))) {
            if (vlSelf->__PVT__spi2__DOT__wfwe) {
                vlSelf->__PVT__spi2__DOT__wfifo__DOT__wp 
                    = vlSelf->__PVT__spi2__DOT__wfifo__DOT__wp_p1;
            }
            if ((((3U & ((IData)(1U) + (IData)(vlSelf->__PVT__spi2__DOT__rfifo__DOT__wp))) 
                  == (IData)(vlSelf->__PVT__spi2__DOT__rfifo__DOT__rp)) 
                 & (IData)(vlSelf->__PVT__spi2__DOT__rfwe))) {
                vlSelf->__PVT__spi2__DOT__rfifo__DOT__gb = 1U;
            } else if (vlSelf->__PVT__spi2__DOT__rfre) {
                vlSelf->__PVT__spi2__DOT__rfifo__DOT__gb = 0U;
            }
            if (vlSelf->__PVT__spi2__DOT__rfre) {
                vlSelf->__PVT__spi2__DOT__rfifo__DOT__rp 
                    = vlSelf->__PVT__spi2__DOT__rfifo__DOT__rp_p1;
            }
            if (vlSelf->__PVT__spi2__DOT__rfwe) {
                vlSelf->__PVT__spi2__DOT__rfifo__DOT__wp 
                    = vlSelf->__PVT__spi2__DOT__rfifo__DOT__wp_p1;
            }
            __Vdly__spi2__DOT__wfre = 0U;
            vlSelf->__PVT__spi2__DOT__rfwe = 0U;
            if ((2U & (IData)(vlSelf->__PVT__spi2__DOT__state))) {
                if ((1U & (IData)(vlSelf->__PVT__spi2__DOT__state))) {
                    if ((1U & (~ (IData)((0U != (IData)(vlSelf->__PVT__spi2__DOT__clkcnt)))))) {
                        __Vdly__spi2__DOT__treg = (
                                                   (0xfeU 
                                                    & ((IData)(vlSelf->__PVT__spi2__DOT__treg) 
                                                       << 1U)) 
                                                   | (1U 
                                                      & (vlSymsp->TOP__tb_top.__PVT__i_gpio 
                                                         >> 1U)));
                        __Vdly__spi2__DOT__bcnt = (7U 
                                                   & ((IData)(vlSelf->__PVT__spi2__DOT__bcnt) 
                                                      - (IData)(1U)));
                        if ((0U != (IData)(vlSelf->__PVT__spi2__DOT__bcnt))) {
                            __Vdly__o_sclk = (1U & 
                                              (~ (IData)(vlSelf->__PVT__o_sclk)));
                            __Vdly__spi2__DOT__state = 1U;
                        } else {
                            __Vdly__spi2__DOT__state = 0U;
                            __Vdly__o_sclk = (1U & 
                                              ((IData)(vlSelf->__PVT__spi2__DOT__spcr) 
                                               >> 3U));
                            vlSelf->__PVT__spi2__DOT__rfwe = 1U;
                        }
                    }
                } else {
                    __Vdly__spi2__DOT__state = 0U;
                }
            } else if ((1U & (IData)(vlSelf->__PVT__spi2__DOT__state))) {
                if ((1U & (~ (IData)((0U != (IData)(vlSelf->__PVT__spi2__DOT__clkcnt)))))) {
                    __Vdly__o_sclk = (1U & (~ (IData)(vlSelf->__PVT__o_sclk)));
                    __Vdly__spi2__DOT__state = 3U;
                }
            } else {
                __Vdly__o_sclk = (1U & ((IData)(vlSelf->__PVT__spi2__DOT__spcr) 
                                        >> 3U));
                __Vdly__spi2__DOT__bcnt = 7U;
                __Vdly__spi2__DOT__treg = vlSelf->__PVT__spi2__DOT__wfifo__DOT__mem
                    [vlSelf->__PVT__spi2__DOT__wfifo__DOT__rp];
                if ((1U & (~ (IData)(vlSelf->__PVT__spi2__DOT__wfempty)))) {
                    if ((4U & (IData)(vlSelf->__PVT__spi2__DOT__spcr))) {
                        __Vdly__o_sclk = (1U & (~ (IData)(vlSelf->__PVT__o_sclk)));
                    }
                    __Vdly__spi2__DOT__wfre = 1U;
                    __Vdly__spi2__DOT__state = 1U;
                }
            }
            if (vlSelf->__PVT__spi2__DOT__wfre) {
                vlSelf->__PVT__spi2__DOT__wfifo__DOT__rp 
                    = vlSelf->__PVT__spi2__DOT__wfifo__DOT__rp_p1;
            }
        } else {
            vlSelf->__PVT__spi2__DOT__wfifo__DOT__wp = 0U;
            vlSelf->__PVT__spi2__DOT__rfifo__DOT__gb = 0U;
            vlSelf->__PVT__spi2__DOT__rfifo__DOT__rp = 0U;
            vlSelf->__PVT__spi2__DOT__rfifo__DOT__wp = 0U;
            __Vdly__o_sclk = 0U;
            __Vdly__spi2__DOT__state = 0U;
            __Vdly__spi2__DOT__bcnt = 0U;
            __Vdly__spi2__DOT__treg = 0U;
            __Vdly__spi2__DOT__wfre = 0U;
            vlSelf->__PVT__spi2__DOT__rfwe = 0U;
            vlSelf->__PVT__spi2__DOT__wfifo__DOT__rp = 0U;
        }
        if ((0x40U & (IData)(vlSelf->__PVT__spi1__DOT__spcr))) {
            if (vlSelf->__PVT__spi1__DOT__wfwe) {
                vlSelf->__PVT__spi1__DOT__wfifo__DOT__wp 
                    = vlSelf->__PVT__spi1__DOT__wfifo__DOT__wp_p1;
            }
            if ((((3U & ((IData)(1U) + (IData)(vlSelf->__PVT__spi1__DOT__rfifo__DOT__wp))) 
                  == (IData)(vlSelf->__PVT__spi1__DOT__rfifo__DOT__rp)) 
                 & (IData)(vlSelf->__PVT__spi1__DOT__rfwe))) {
                vlSelf->__PVT__spi1__DOT__rfifo__DOT__gb = 1U;
            } else if (vlSelf->__PVT__spi1__DOT__rfre) {
                vlSelf->__PVT__spi1__DOT__rfifo__DOT__gb = 0U;
            }
            if (vlSelf->__PVT__spi1__DOT__rfre) {
                vlSelf->__PVT__spi1__DOT__rfifo__DOT__rp 
                    = vlSelf->__PVT__spi1__DOT__rfifo__DOT__rp_p1;
            }
            if (vlSelf->__PVT__spi1__DOT__rfwe) {
                vlSelf->__PVT__spi1__DOT__rfifo__DOT__wp 
                    = vlSelf->__PVT__spi1__DOT__rfifo__DOT__wp_p1;
            }
            __Vdly__spi1__DOT__wfre = 0U;
            vlSelf->__PVT__spi1__DOT__rfwe = 0U;
            if ((2U & (IData)(vlSelf->__PVT__spi1__DOT__state))) {
                if ((1U & (IData)(vlSelf->__PVT__spi1__DOT__state))) {
                    if ((1U & (~ (IData)((0U != (IData)(vlSelf->__PVT__spi1__DOT__clkcnt)))))) {
                        __Vdly__spi1__DOT__treg = (
                                                   (0xfeU 
                                                    & ((IData)(vlSelf->__PVT__spi1__DOT__treg) 
                                                       << 1U)) 
                                                   | (1U 
                                                      & (vlSymsp->TOP__tb_top.__PVT__i_gpio 
                                                         >> 9U)));
                        __Vdly__spi1__DOT__bcnt = (7U 
                                                   & ((IData)(vlSelf->__PVT__spi1__DOT__bcnt) 
                                                      - (IData)(1U)));
                        if ((0U != (IData)(vlSelf->__PVT__spi1__DOT__bcnt))) {
                            __Vdly__o_flash_sclk = 
                                (1U & (~ (IData)(vlSelf->__PVT__o_flash_sclk)));
                            __Vdly__spi1__DOT__state = 1U;
                        } else {
                            __Vdly__spi1__DOT__state = 0U;
                            __Vdly__o_flash_sclk = 
                                (1U & ((IData)(vlSelf->__PVT__spi1__DOT__spcr) 
                                       >> 3U));
                            vlSelf->__PVT__spi1__DOT__rfwe = 1U;
                        }
                    }
                } else {
                    __Vdly__spi1__DOT__state = 0U;
                }
            } else if ((1U & (IData)(vlSelf->__PVT__spi1__DOT__state))) {
                if ((1U & (~ (IData)((0U != (IData)(vlSelf->__PVT__spi1__DOT__clkcnt)))))) {
                    __Vdly__o_flash_sclk = (1U & (~ (IData)(vlSelf->__PVT__o_flash_sclk)));
                    __Vdly__spi1__DOT__state = 3U;
                }
            } else {
                __Vdly__o_flash_sclk = (1U & ((IData)(vlSelf->__PVT__spi1__DOT__spcr) 
                                              >> 3U));
                __Vdly__spi1__DOT__bcnt = 7U;
                __Vdly__spi1__DOT__treg = vlSelf->__PVT__spi1__DOT__wfifo__DOT__mem
                    [vlSelf->__PVT__spi1__DOT__wfifo__DOT__rp];
                if ((1U & (~ (IData)(vlSelf->__PVT__spi1__DOT__wfempty)))) {
                    if ((4U & (IData)(vlSelf->__PVT__spi1__DOT__spcr))) {
                        __Vdly__o_flash_sclk = (1U 
                                                & (~ (IData)(vlSelf->__PVT__o_flash_sclk)));
                    }
                    __Vdly__spi1__DOT__wfre = 1U;
                    __Vdly__spi1__DOT__state = 1U;
                }
            }
            if (vlSelf->__PVT__spi1__DOT__wfre) {
                vlSelf->__PVT__spi1__DOT__wfifo__DOT__rp 
                    = vlSelf->__PVT__spi1__DOT__wfifo__DOT__rp_p1;
            }
        } else {
            vlSelf->__PVT__spi1__DOT__wfifo__DOT__wp = 0U;
            vlSelf->__PVT__spi1__DOT__rfifo__DOT__gb = 0U;
            vlSelf->__PVT__spi1__DOT__rfifo__DOT__rp = 0U;
            vlSelf->__PVT__spi1__DOT__rfifo__DOT__wp = 0U;
            __Vdly__o_flash_sclk = 0U;
            __Vdly__spi1__DOT__state = 0U;
            __Vdly__spi1__DOT__bcnt = 0U;
            __Vdly__spi1__DOT__treg = 0U;
            __Vdly__spi1__DOT__wfre = 0U;
            vlSelf->__PVT__spi1__DOT__rfwe = 0U;
            vlSelf->__PVT__spi1__DOT__wfifo__DOT__rp = 0U;
        }
        if (vlSelf->__PVT__spi2__DOT__wb_wr) {
            if ((3U == (7U & (vlSelf->__PVT__wb_m2s_io_adr 
                              >> 2U)))) {
                vlSelf->__PVT__spi2__DOT__sper = (0xffU 
                                                  & (IData)(vlSelf->__PVT__wb_m2s_io_dat));
            }
            if ((4U == (7U & (vlSelf->__PVT__wb_m2s_io_adr 
                              >> 2U)))) {
                vlSelf->__PVT__spi2__DOT__ss_r = (3U 
                                                  & (IData)(vlSelf->__PVT__wb_m2s_io_dat));
            }
            if ((0U == (7U & (vlSelf->__PVT__wb_m2s_io_adr 
                              >> 2U)))) {
                vlSelf->__PVT__spi2__DOT__spcr = (0xffU 
                                                  & (0x10U 
                                                     | (IData)(vlSelf->__PVT__wb_m2s_io_dat)));
            }
        }
        if (vlSelf->__PVT__spi1__DOT__wb_wr) {
            if ((3U == (7U & (vlSelf->__PVT__wb_m2s_io_adr 
                              >> 2U)))) {
                vlSelf->__PVT__spi1__DOT__sper = (0xffU 
                                                  & (IData)(vlSelf->__PVT__wb_m2s_io_dat));
            }
            if ((4U == (7U & (vlSelf->__PVT__wb_m2s_io_adr 
                              >> 2U)))) {
                vlSelf->__PVT__spi1__DOT__ss_r = (3U 
                                                  & (IData)(vlSelf->__PVT__wb_m2s_io_dat));
            }
            if ((0U == (7U & (vlSelf->__PVT__wb_m2s_io_adr 
                              >> 2U)))) {
                vlSelf->__PVT__spi1__DOT__spcr = (0xffU 
                                                  & (0x10U 
                                                     | (IData)(vlSelf->__PVT__wb_m2s_io_dat)));
            }
        }
        vlSelf->__PVT__gpio_module__DOT__sync1 = vlSelf->__PVT__gpio_module__DOT__sync0;
        vlSelf->__PVT__gpio_module__DOT__sync0 = vlSymsp->TOP__tb_top.__PVT__i_gpio;
    }
    vlSelf->__PVT__spi2__DOT__wfifo__DOT__wp_p1 = (3U 
                                                   & ((IData)(1U) 
                                                      + (IData)(vlSelf->__PVT__spi2__DOT__wfifo__DOT__wp)));
    vlSelf->__PVT__spi1__DOT__wfifo__DOT__wp_p1 = (3U 
                                                   & ((IData)(1U) 
                                                      + (IData)(vlSelf->__PVT__spi1__DOT__wfifo__DOT__wp)));
    vlSelf->__PVT__ptc_top_inst__DOT__restart = (1U 
                                                 & (((~ 
                                                      ((IData)(vlSelf->__PVT__ptc_top_inst__DOT__rptc_ctrl) 
                                                       >> 4U)) 
                                                     & (IData)(vlSelf->__PVT__ptc_top_inst__DOT__lrc_match)) 
                                                    | ((IData)(vlSelf->__PVT__ptc_top_inst__DOT__rptc_ctrl) 
                                                       >> 7U)));
    vlSelf->__PVT__ptc_top_inst__DOT__int_match = (
                                                   ((IData)(vlSelf->__PVT__ptc_top_inst__DOT__lrc_match) 
                                                    | (IData)(vlSelf->__PVT__ptc_top_inst__DOT__hrc_match)) 
                                                   & ((IData)(vlSelf->__PVT__ptc_top_inst__DOT__rptc_ctrl) 
                                                      >> 5U));
    vlSelf->__PVT__spi1__DOT__spif = __Vdly__spi1__DOT__spif;
    vlSelf->__PVT__spi2__DOT__spif = __Vdly__spi2__DOT__spif;
    vlSelf->__PVT__spi2__DOT__rfifo__DOT__rp_p1 = (3U 
                                                   & ((IData)(1U) 
                                                      + (IData)(vlSelf->__PVT__spi2__DOT__rfifo__DOT__rp)));
    vlSelf->__PVT__spi2__DOT__rfifo__DOT__wp_p1 = (3U 
                                                   & ((IData)(1U) 
                                                      + (IData)(vlSelf->__PVT__spi2__DOT__rfifo__DOT__wp)));
    vlSelf->spi2__DOT__rfifo__DOT____VdfgTmp_hbf3f7ff0__0 
        = ((IData)(vlSelf->__PVT__spi2__DOT__rfifo__DOT__rp) 
           == (IData)(vlSelf->__PVT__spi2__DOT__rfifo__DOT__wp));
    vlSelf->__PVT__spi1__DOT__rfifo__DOT__rp_p1 = (3U 
                                                   & ((IData)(1U) 
                                                      + (IData)(vlSelf->__PVT__spi1__DOT__rfifo__DOT__rp)));
    vlSelf->__PVT__spi1__DOT__rfifo__DOT__wp_p1 = (3U 
                                                   & ((IData)(1U) 
                                                      + (IData)(vlSelf->__PVT__spi1__DOT__rfifo__DOT__wp)));
    vlSelf->spi1__DOT__rfifo__DOT____VdfgTmp_hbf3f7ff0__0 
        = ((IData)(vlSelf->__PVT__spi1__DOT__rfifo__DOT__rp) 
           == (IData)(vlSelf->__PVT__spi1__DOT__rfifo__DOT__wp));
    vlSelf->__PVT__spi2__DOT__bcnt = __Vdly__spi2__DOT__bcnt;
    vlSelf->__PVT__spi2__DOT__state = __Vdly__spi2__DOT__state;
    vlSelf->__PVT__spi2__DOT__clkcnt = __Vdly__spi2__DOT__clkcnt;
    if (__Vdlyvset__spi2__DOT__wfifo__DOT__mem__v0) {
        vlSelf->__PVT__spi2__DOT__wfifo__DOT__mem[0U] = 0U;
        vlSelf->__PVT__spi2__DOT__wfifo__DOT__mem[1U] = 0U;
        vlSelf->__PVT__spi2__DOT__wfifo__DOT__mem[2U] = 0U;
        vlSelf->__PVT__spi2__DOT__wfifo__DOT__mem[3U] = 0U;
    }
    if (__Vdlyvset__spi2__DOT__wfifo__DOT__mem__v4) {
        vlSelf->__PVT__spi2__DOT__wfifo__DOT__mem[__Vdlyvdim0__spi2__DOT__wfifo__DOT__mem__v4] 
            = __Vdlyvval__spi2__DOT__wfifo__DOT__mem__v4;
    }
    vlSelf->__PVT__o_sclk = __Vdly__o_sclk;
    vlSelf->__PVT__spi2__DOT__treg = __Vdly__spi2__DOT__treg;
    vlSelf->__PVT__spi1__DOT__bcnt = __Vdly__spi1__DOT__bcnt;
    vlSelf->__PVT__spi1__DOT__state = __Vdly__spi1__DOT__state;
    vlSelf->__PVT__spi1__DOT__clkcnt = __Vdly__spi1__DOT__clkcnt;
    if (__Vdlyvset__spi1__DOT__wfifo__DOT__mem__v0) {
        vlSelf->__PVT__spi1__DOT__wfifo__DOT__mem[0U] = 0U;
        vlSelf->__PVT__spi1__DOT__wfifo__DOT__mem[1U] = 0U;
        vlSelf->__PVT__spi1__DOT__wfifo__DOT__mem[2U] = 0U;
        vlSelf->__PVT__spi1__DOT__wfifo__DOT__mem[3U] = 0U;
    }
    if (__Vdlyvset__spi1__DOT__wfifo__DOT__mem__v4) {
        vlSelf->__PVT__spi1__DOT__wfifo__DOT__mem[__Vdlyvdim0__spi1__DOT__wfifo__DOT__mem__v4] 
            = __Vdlyvval__spi1__DOT__wfifo__DOT__mem__v4;
    }
    vlSelf->__PVT__o_flash_sclk = __Vdly__o_flash_sclk;
    vlSelf->__PVT__spi1__DOT__treg = __Vdly__spi1__DOT__treg;
    vlSelf->__PVT__o_gpio = ((0xffff8000U & vlSelf->__PVT__gpio_module__DOT__rgpio_out) 
                             | ((((1U & (~ ((IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg) 
                                            >> 0xeU))) 
                                  && (1U & (vlSelf->__PVT__gpio_module__DOT__rgpio_out 
                                            >> 0xeU))) 
                                 << 0xeU) | ((((1U 
                                                & (~ 
                                                   ((IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg) 
                                                    >> 0xdU))) 
                                               && (1U 
                                                   & (vlSelf->__PVT__gpio_module__DOT__rgpio_out 
                                                      >> 0xdU))) 
                                              << 0xdU) 
                                             | ((0x1000U 
                                                 & (((0x1000U 
                                                      & (IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg))
                                                      ? 
                                                     (~ 
                                                      ((IData)(vlSelf->__PVT__spi1__DOT__ss_r) 
                                                       >> 1U))
                                                      : 
                                                     (vlSelf->__PVT__gpio_module__DOT__rgpio_out 
                                                      >> 0xcU)) 
                                                    << 0xcU)) 
                                                | ((0x800U 
                                                    & (((0x800U 
                                                         & (IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg))
                                                         ? 
                                                        (~ (IData)(vlSelf->__PVT__spi1__DOT__ss_r))
                                                         : 
                                                        (vlSelf->__PVT__gpio_module__DOT__rgpio_out 
                                                         >> 0xbU)) 
                                                       << 0xbU)) 
                                                   | ((0x400U 
                                                       & (((0x400U 
                                                            & (IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg))
                                                            ? (IData)(vlSelf->__PVT__o_flash_sclk)
                                                            : 
                                                           (vlSelf->__PVT__gpio_module__DOT__rgpio_out 
                                                            >> 0xaU)) 
                                                          << 0xaU)) 
                                                      | ((0x200U 
                                                          & vlSelf->__PVT__gpio_module__DOT__rgpio_out) 
                                                         | ((0x100U 
                                                             & (((0x100U 
                                                                  & (IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg))
                                                                  ? 
                                                                 ((IData)(vlSelf->__PVT__spi1__DOT__treg) 
                                                                  >> 7U)
                                                                  : 
                                                                 (vlSelf->__PVT__gpio_module__DOT__rgpio_out 
                                                                  >> 8U)) 
                                                                << 8U)) 
                                                            | ((0x80U 
                                                                & vlSelf->__PVT__gpio_module__DOT__rgpio_out) 
                                                               | ((0x40U 
                                                                   & (((0x40U 
                                                                        & (IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg))
                                                                        ? 
                                                                       (((IData)(vlSymsp->TOP__tb_top__DUT__uart16550_1.__PVT__regs__DOT__mcr) 
                                                                         >> 4U) 
                                                                        | (IData)(vlSymsp->TOP__tb_top__DUT__uart16550_1.__PVT__regs__DOT__serial_out))
                                                                        : 
                                                                       (vlSelf->__PVT__gpio_module__DOT__rgpio_out 
                                                                        >> 6U)) 
                                                                      << 6U)) 
                                                                  | ((0x20U 
                                                                      & (((0x20U 
                                                                           & (IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg))
                                                                           ? (IData)(vlSelf->__PVT__pwm_pad_o)
                                                                           : 
                                                                          (vlSelf->__PVT__gpio_module__DOT__rgpio_out 
                                                                           >> 5U)) 
                                                                         << 5U)) 
                                                                     | ((0x10U 
                                                                         & (((0x10U 
                                                                              & (IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg))
                                                                              ? 
                                                                             (~ 
                                                                              ((IData)(vlSelf->__PVT__spi2__DOT__ss_r) 
                                                                               >> 1U))
                                                                              : 
                                                                             (vlSelf->__PVT__gpio_module__DOT__rgpio_out 
                                                                              >> 4U)) 
                                                                            << 4U)) 
                                                                        | ((8U 
                                                                            & (((8U 
                                                                                & (IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg))
                                                                                 ? 
                                                                                (~ (IData)(vlSelf->__PVT__spi2__DOT__ss_r))
                                                                                 : 
                                                                                (vlSelf->__PVT__gpio_module__DOT__rgpio_out 
                                                                                >> 3U)) 
                                                                               << 3U)) 
                                                                           | ((4U 
                                                                               & (((4U 
                                                                                & (IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg))
                                                                                 ? (IData)(vlSelf->__PVT__o_sclk)
                                                                                 : 
                                                                                (vlSelf->__PVT__gpio_module__DOT__rgpio_out 
                                                                                >> 2U)) 
                                                                                << 2U)) 
                                                                              | ((2U 
                                                                                & vlSelf->__PVT__gpio_module__DOT__rgpio_out) 
                                                                                | (1U 
                                                                                & ((1U 
                                                                                & (IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg))
                                                                                 ? 
                                                                                ((IData)(vlSelf->__PVT__spi2__DOT__treg) 
                                                                                >> 7U)
                                                                                 : vlSelf->__PVT__gpio_module__DOT__rgpio_out)))))))))))))))));
    vlSelf->__PVT__spi2__DOT__wfre = __Vdly__spi2__DOT__wfre;
    vlSelf->__PVT__spi1__DOT__wfre = __Vdly__spi1__DOT__wfre;
    vlSelf->__PVT__spi2__DOT__wfifo__DOT__rp_p1 = (3U 
                                                   & ((IData)(1U) 
                                                      + (IData)(vlSelf->__PVT__spi2__DOT__wfifo__DOT__rp)));
    spi2__DOT__wfifo__DOT____VdfgTmp_hbf3f7ff0__0 = 
        ((IData)(vlSelf->__PVT__spi2__DOT__wfifo__DOT__rp) 
         == (IData)(vlSelf->__PVT__spi2__DOT__wfifo__DOT__wp));
    vlSelf->__PVT__spi1__DOT__wfifo__DOT__rp_p1 = (3U 
                                                   & ((IData)(1U) 
                                                      + (IData)(vlSelf->__PVT__spi1__DOT__wfifo__DOT__rp)));
    spi1__DOT__wfifo__DOT____VdfgTmp_hbf3f7ff0__0 = 
        ((IData)(vlSelf->__PVT__spi1__DOT__wfifo__DOT__rp) 
         == (IData)(vlSelf->__PVT__spi1__DOT__wfifo__DOT__wp));
    vlSelf->__PVT__spi2__DOT__wfempty = ((~ (IData)(vlSelf->__PVT__spi2__DOT__wfifo__DOT__gb)) 
                                         & (IData)(spi2__DOT__wfifo__DOT____VdfgTmp_hbf3f7ff0__0));
    vlSelf->__PVT__spi2__DOT__wffull = ((IData)(spi2__DOT__wfifo__DOT____VdfgTmp_hbf3f7ff0__0) 
                                        & (IData)(vlSelf->__PVT__spi2__DOT__wfifo__DOT__gb));
    vlSelf->__PVT__spi1__DOT__wfempty = ((~ (IData)(vlSelf->__PVT__spi1__DOT__wfifo__DOT__gb)) 
                                         & (IData)(spi1__DOT__wfifo__DOT____VdfgTmp_hbf3f7ff0__0));
    vlSelf->__PVT__spi1__DOT__wffull = ((IData)(spi1__DOT__wfifo__DOT____VdfgTmp_hbf3f7ff0__0) 
                                        & (IData)(vlSelf->__PVT__spi1__DOT__wfifo__DOT__gb));
    vlSelf->__PVT__spi2__DOT__espr = ((0xcU & ((IData)(vlSelf->__PVT__spi2__DOT__sper) 
                                               << 2U)) 
                                      | (3U & (IData)(vlSelf->__PVT__spi2__DOT__spcr)));
    vlSelf->__PVT__spi1__DOT__espr = ((0xcU & ((IData)(vlSelf->__PVT__spi1__DOT__sper) 
                                               << 2U)) 
                                      | (3U & (IData)(vlSelf->__PVT__spi1__DOT__spcr)));
}

extern const VlUnpacked<CData/*0:0*/, 512> Vtb_top__ConstPool__TABLE_hac00c817_0;
extern const VlUnpacked<CData/*0:0*/, 512> Vtb_top__ConstPool__TABLE_hde9c4232_0;
extern const VlUnpacked<CData/*0:0*/, 512> Vtb_top__ConstPool__TABLE_h7369ca70_0;
extern const VlUnpacked<CData/*0:0*/, 512> Vtb_top__ConstPool__TABLE_h93899e0f_0;

VL_INLINE_OPT void Vtb_top_soc_top__Pz1_D1000_I4000___nba_sequent__TOP__tb_top__DUT__2(Vtb_top_soc_top__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+        Vtb_top_soc_top__Pz1_D1000_I4000___nba_sequent__TOP__tb_top__DUT__2\n"); );
    // Init
    SData/*8:0*/ __Vtableidx2;
    __Vtableidx2 = 0;
    CData/*7:0*/ __Vdly__i2c_master_inst__DOT__cr;
    __Vdly__i2c_master_inst__DOT__cr = 0;
    CData/*0:0*/ __Vdly__i2c_master_inst__DOT__irq_flag;
    __Vdly__i2c_master_inst__DOT__irq_flag = 0;
    CData/*7:0*/ __Vdly__i2c_master_inst__DOT__byte_controller__DOT__sr;
    __Vdly__i2c_master_inst__DOT__byte_controller__DOT__sr = 0;
    CData/*2:0*/ __Vdly__i2c_master_inst__DOT__byte_controller__DOT__dcnt;
    __Vdly__i2c_master_inst__DOT__byte_controller__DOT__dcnt = 0;
    CData/*3:0*/ __Vdly__i2c_master_inst__DOT__byte_controller__DOT__core_cmd;
    __Vdly__i2c_master_inst__DOT__byte_controller__DOT__core_cmd = 0;
    CData/*0:0*/ __Vdly__i2c_master_inst__DOT__byte_controller__DOT__core_txd;
    __Vdly__i2c_master_inst__DOT__byte_controller__DOT__core_txd = 0;
    CData/*4:0*/ __Vdly__i2c_master_inst__DOT__byte_controller__DOT__c_state;
    __Vdly__i2c_master_inst__DOT__byte_controller__DOT__c_state = 0;
    CData/*0:0*/ __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__slave_wait;
    __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__slave_wait = 0;
    SData/*15:0*/ __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__cnt;
    __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__cnt = 0;
    CData/*1:0*/ __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__cSCL;
    __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__cSCL = 0;
    CData/*1:0*/ __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__cSDA;
    __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__cSDA = 0;
    CData/*2:0*/ __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__fSCL;
    __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__fSCL = 0;
    CData/*2:0*/ __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__fSDA;
    __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__fSDA = 0;
    IData/*17:0*/ __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state;
    __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state = 0;
    CData/*0:0*/ __Vdly__o_scl_oen;
    __Vdly__o_scl_oen = 0;
    CData/*0:0*/ __Vdly__o_sda_oen;
    __Vdly__o_sda_oen = 0;
    CData/*0:0*/ __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sda_chk;
    __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sda_chk = 0;
    // Body
    __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__cSDA 
        = vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__cSDA;
    __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__cSCL 
        = vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__cSCL;
    __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__fSDA 
        = vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__fSDA;
    __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__fSCL 
        = vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__fSCL;
    __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__slave_wait 
        = vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__slave_wait;
    vlSelf->__Vdly__debug_top_inst__DOT__dm_inst__DOT__abstractcs 
        = vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__abstractcs;
    __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__cnt 
        = vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__cnt;
    __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sda_chk 
        = vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sda_chk;
    __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state 
        = vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state;
    __Vdly__o_sda_oen = vlSelf->__PVT__o_sda_oen;
    __Vdly__o_scl_oen = vlSelf->__PVT__o_scl_oen;
    vlSelf->__Vdly__debug_top_inst__DOT__dm_inst__DOT__data1 
        = vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__data1;
    vlSelf->__Vdly__debug_top_inst__DOT__dm_inst__DOT__command 
        = vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__command;
    __Vdly__i2c_master_inst__DOT__byte_controller__DOT__c_state 
        = vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__c_state;
    __Vdly__i2c_master_inst__DOT__byte_controller__DOT__core_txd 
        = vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__core_txd;
    __Vdly__i2c_master_inst__DOT__byte_controller__DOT__core_cmd 
        = vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__core_cmd;
    __Vdly__i2c_master_inst__DOT__irq_flag = vlSelf->__PVT__i2c_master_inst__DOT__irq_flag;
    __Vdly__i2c_master_inst__DOT__cr = vlSelf->__PVT__i2c_master_inst__DOT__cr;
    __Vdly__i2c_master_inst__DOT__byte_controller__DOT__dcnt 
        = vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__dcnt;
    __Vdly__i2c_master_inst__DOT__byte_controller__DOT__sr 
        = vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__sr;
    __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__slave_wait 
        = ((IData)(vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD) 
           & ((((IData)(vlSelf->__PVT__o_scl_oen) & 
                (~ (IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__dscl_oen))) 
               & (~ (IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sSCL))) 
              | ((IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__slave_wait) 
                 & (~ (IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sSCL)))));
    vlSelf->__Vdly__debug_top_inst__DOT__dm_inst__DOT__abstractcs 
        = ((0xffffefffU & vlSelf->__Vdly__debug_top_inst__DOT__dm_inst__DOT__abstractcs) 
           | (((IData)(vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD) 
               & (IData)(vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__busy)) 
              << 0xcU));
    vlSelf->__PVT__i2c_master_inst__DOT__i2c_busy = 
        ((IData)(vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD) 
         & (((IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sta_condition) 
             | (IData)(vlSelf->__PVT__i2c_master_inst__DOT__i2c_busy)) 
            & (~ (IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sto_condition))));
    vlSelf->__PVT__i2c_master_inst__DOT__al = ((IData)(vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD) 
                                               && ((IData)(vlSelf->__PVT__i2c_master_inst__DOT__i2c_al) 
                                                   | ((IData)(vlSelf->__PVT__i2c_master_inst__DOT__al) 
                                                      & (~ 
                                                         ((IData)(vlSelf->__PVT__i2c_master_inst__DOT__cr) 
                                                          >> 7U)))));
    __Vdly__i2c_master_inst__DOT__irq_flag = ((IData)(vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD) 
                                              && ((((IData)(vlSelf->__PVT__i2c_master_inst__DOT__done) 
                                                    | (IData)(vlSelf->__PVT__i2c_master_inst__DOT__i2c_al)) 
                                                   | (IData)(vlSelf->__PVT__i2c_master_inst__DOT__irq_flag)) 
                                                  & (~ (IData)(vlSelf->__PVT__i2c_master_inst__DOT__cr))));
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__write_pointer_q 
        = ((IData)(vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD) 
           && (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__write_pointer_n));
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__write_pointer_q 
        = ((IData)(vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD) 
           && (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__write_pointer_n));
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__write_pointer_q 
        = ((IData)(vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD) 
           && (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__write_pointer_n));
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__read_pointer_q 
        = ((IData)(vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD) 
           && (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__read_pointer_n));
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__read_pointer_q 
        = ((IData)(vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD) 
           && (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__read_pointer_n));
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__read_pointer_q 
        = ((IData)(vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD) 
           && (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__read_pointer_n));
    vlSelf->__PVT__sel_boot_rom_ff = ((IData)(vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD) 
                                      & (0xfffff000ULL 
                                         == (0xfffff000ULL 
                                             & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellout__immu__PhysicalAddress)));
    vlSelf->__PVT__i2c_master_inst__DOT__tip = ((IData)(vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD) 
                                                && (IData)(
                                                           (0U 
                                                            != 
                                                            (0x30U 
                                                             & (IData)(vlSelf->__PVT__i2c_master_inst__DOT__cr)))));
    vlSelf->__PVT__i2c_master_inst__DOT__rxack = ((IData)(vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD) 
                                                  && (IData)(vlSelf->__PVT__i2c_master_inst__DOT__irxack));
    if (vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD) {
        vlSelf->__PVT__i2c_irq = ((IData)(vlSelf->__PVT__i2c_master_inst__DOT__irq_flag) 
                                  & ((IData)(vlSelf->__PVT__i2c_master_inst__DOT__ctr) 
                                     >> 6U));
        if (vlSelf->__PVT__i2c_master_inst__DOT__wb_wacc) {
            if ((1U & (~ (vlSelf->__PVT__wb_m2s_io_adr 
                          >> 4U)))) {
                if ((8U & vlSelf->__PVT__wb_m2s_io_adr)) {
                    if ((1U & (~ (vlSelf->__PVT__wb_m2s_io_adr 
                                  >> 2U)))) {
                        vlSelf->__PVT__i2c_master_inst__DOT__dummy = 1U;
                    }
                }
            }
        }
        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__cSDA 
            = ((2U & ((IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__cSDA) 
                      << 1U)) | (1U & (vlSymsp->TOP__tb_top.__PVT__i_gpio 
                                       >> 0xeU)));
        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__cSCL 
            = ((2U & ((IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__cSCL) 
                      << 1U)) | (1U & (vlSymsp->TOP__tb_top.__PVT__i_gpio 
                                       >> 0xdU)));
        if ((1U & (~ (IData)((0U != (IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__filter_cnt)))))) {
            __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__fSDA 
                = ((6U & ((IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__fSDA) 
                          << 1U)) | (1U & ((IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__cSDA) 
                                           >> 1U)));
            __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__fSCL 
                = ((6U & ((IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__fSCL) 
                          << 1U)) | (1U & ((IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__cSCL) 
                                           >> 1U)));
        }
        vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__cSDA 
            = __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__cSDA;
        vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__cSCL 
            = __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__cSCL;
        vlSelf->__PVT__i2c_master_inst__DOT__irq_flag 
            = __Vdly__i2c_master_inst__DOT__irq_flag;
        vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__dscl_oen 
            = vlSelf->__PVT__o_scl_oen;
    } else {
        vlSelf->__PVT__i2c_irq = 0U;
        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__cSDA = 0U;
        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__cSCL = 0U;
        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__fSDA = 7U;
        vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__cSDA 
            = __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__cSDA;
        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__fSCL = 7U;
        vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__cSCL 
            = __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__cSCL;
        vlSelf->__PVT__i2c_master_inst__DOT__irq_flag 
            = __Vdly__i2c_master_inst__DOT__irq_flag;
        vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__dscl_oen = 0U;
    }
    vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sta_condition 
        = ((IData)(vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD) 
           && (((~ (IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sSDA)) 
                & (IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__dSDA)) 
               & (IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sSCL)));
    if (vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD) {
        vlSelf->__PVT__debug_top_inst__DOT__dmi_to_dm_sync_inst__DOT__wren 
            = ((6U & ((IData)(vlSelf->__PVT__debug_top_inst__DOT__dmi_to_dm_sync_inst__DOT__wren) 
                      << 1U)) | ((5U == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__pstate)) 
                                 & (2U == (3U & (IData)(vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg)))));
        vlSelf->__PVT__debug_top_inst__DOT__dmi_to_dm_sync_inst__DOT__rden 
            = ((6U & ((IData)(vlSelf->__PVT__debug_top_inst__DOT__dmi_to_dm_sync_inst__DOT__rden) 
                      << 1U)) | ((5U == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__pstate)) 
                                 & (1U == (3U & (IData)(vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg)))));
        if ((((~ (vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__abstractcs 
                  >> 0xcU)) & (IData)(vlSelf->__PVT__debug_top_inst__DOT__dmi_wr_sync)) 
             & (0x5800000000ULL == (0x1fc00000000ULL 
                                    & vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg)))) {
            vlSelf->__Vdly__debug_top_inst__DOT__dm_inst__DOT__abstractcs 
                = ((0xfffff8ffU & vlSelf->__Vdly__debug_top_inst__DOT__dm_inst__DOT__abstractcs) 
                   | (0x700U & (((~ (IData)((vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg 
                                             >> 0xaU))) 
                                 << 8U) & vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__abstractcs)));
        } else if (((IData)((0x1000U == (0x1700U & vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__abstractcs))) 
                    & (((IData)(vlSelf->__PVT__debug_top_inst__DOT__dmi_wr_sync) 
                        & ((0x16U == (0x7fU & (IData)(
                                                      (vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg 
                                                       >> 0x22U)))) 
                           | ((0x17U == (0x7fU & (IData)(
                                                         (vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg 
                                                          >> 0x22U)))) 
                              | ((4U == (0x7fU & (IData)(
                                                         (vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg 
                                                          >> 0x22U)))) 
                                 | ((5U == (0x7fU & (IData)(
                                                            (vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg 
                                                             >> 0x22U)))) 
                                    | (0x18U == (0x7fU 
                                                 & (IData)(
                                                           (vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg 
                                                            >> 0x22U))))))))) 
                       | ((IData)(vlSelf->__PVT__debug_top_inst__DOT__dmi_rd_sync) 
                          & ((4U == (0x7fU & (IData)(
                                                     (vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg 
                                                      >> 0x22U)))) 
                             | (5U == (0x7fU & (IData)(
                                                       (vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg 
                                                        >> 0x22U))))))))) {
            vlSelf->__Vdly__debug_top_inst__DOT__dm_inst__DOT__abstractcs 
                = (0x100U | (0xfffff8ffU & vlSelf->__Vdly__debug_top_inst__DOT__dm_inst__DOT__abstractcs));
        } else if (((IData)(vlSelf->__Vcellout__debug_top_inst__ar_en_o) 
                    & (2U != (7U & (vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__command 
                                    >> 0x14U))))) {
            vlSelf->__Vdly__debug_top_inst__DOT__dm_inst__DOT__abstractcs 
                = (0x200U | (0xfffff8ffU & vlSelf->__Vdly__debug_top_inst__DOT__dm_inst__DOT__abstractcs));
        }
        vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__filter_cnt 
            = ((0x80U & (IData)(vlSelf->__PVT__i2c_master_inst__DOT__ctr))
                ? (0x3fffU & ((0U != (IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__filter_cnt))
                               ? ((IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__filter_cnt) 
                                  - (IData)(1U)) : 
                              ((IData)(vlSelf->__PVT__i2c_master_inst__DOT__prer) 
                               >> 2U))) : 0U);
        if ((((~ (vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__abstractcs 
                  >> 0xcU)) & (IData)(vlSelf->__PVT__debug_top_inst__DOT__dmi_wr_sync)) 
             & (0x1400000000ULL == (0x1fc00000000ULL 
                                    & vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg)))) {
            vlSelf->__Vdly__debug_top_inst__DOT__dm_inst__DOT__data1 
                = (IData)((vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg 
                           >> 2U));
        } else if ((IData)(((2U == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__pstate)) 
                            & (0x2080000U == (0xff080000U 
                                              & vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__command))))) {
            if ((1U == (7U & (vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__command 
                              >> 0x14U)))) {
                vlSelf->__Vdly__debug_top_inst__DOT__dm_inst__DOT__data1 
                    = ((IData)(2U) + vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__data1);
            } else if ((2U == (7U & (vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__command 
                                     >> 0x14U)))) {
                vlSelf->__Vdly__debug_top_inst__DOT__dm_inst__DOT__data1 
                    = ((IData)(4U) + vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__data1);
            }
        }
        if ((((~ (vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__abstractcs 
                  >> 0xcU)) & (IData)(vlSelf->__PVT__debug_top_inst__DOT__dmi_wr_sync)) 
             & (0x5c00000000ULL == (0x1fc00000000ULL 
                                    & vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg)))) {
            vlSelf->__Vdly__debug_top_inst__DOT__dm_inst__DOT__command 
                = (IData)((vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg 
                           >> 2U));
        } else if ((((2U == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__pstate)) 
                     & (IData)(vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__aapostincrement)) 
                    & (0U == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__cmdtype)))) {
            if ((2U == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__aasize))) {
                vlSelf->__Vdly__debug_top_inst__DOT__dm_inst__DOT__command 
                    = ((0xffff0000U & vlSelf->__Vdly__debug_top_inst__DOT__dm_inst__DOT__command) 
                       | (0xffffU & ((IData)(1U) + vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__command)));
            }
        }
        if (vlSelf->__PVT__i2c_master_inst__DOT__wb_wacc) {
            if ((IData)((((IData)(vlSelf->__PVT__i2c_master_inst__DOT__ctr) 
                          >> 7U) & (0x10U == (0x1cU 
                                              & vlSelf->__PVT__wb_m2s_io_adr))))) {
                __Vdly__i2c_master_inst__DOT__cr = 
                    (0xffU & (IData)(vlSelf->__PVT__wb_m2s_io_dat));
            }
        } else {
            if (((IData)(vlSelf->__PVT__i2c_master_inst__DOT__done) 
                 | (IData)(vlSelf->__PVT__i2c_master_inst__DOT__i2c_al))) {
                __Vdly__i2c_master_inst__DOT__cr = 
                    (0xfU & (IData)(__Vdly__i2c_master_inst__DOT__cr));
            }
            __Vdly__i2c_master_inst__DOT__cr = (0xf8U 
                                                & (IData)(__Vdly__i2c_master_inst__DOT__cr));
        }
        if (vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__ld) {
            __Vdly__i2c_master_inst__DOT__byte_controller__DOT__dcnt = 7U;
            __Vdly__i2c_master_inst__DOT__byte_controller__DOT__sr 
                = vlSelf->__PVT__i2c_master_inst__DOT__txr;
        } else if (vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__shift) {
            __Vdly__i2c_master_inst__DOT__byte_controller__DOT__dcnt 
                = (7U & ((IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__dcnt) 
                         - (IData)(1U)));
            __Vdly__i2c_master_inst__DOT__byte_controller__DOT__sr 
                = ((0xfeU & ((IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__sr) 
                             << 1U)) | (IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__core_rxd));
        }
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__write_pointer_q 
            = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__write_pointer_n;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__write_pointer_q 
            = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__write_pointer_n;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__write_pointer_q 
            = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__write_pointer_n;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__write_pointer_q 
            = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__write_pointer_n;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__write_pointer_q 
            = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__write_pointer_n;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__write_pointer_q 
            = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__write_pointer_n;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__read_pointer_q 
            = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__read_pointer_n;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__read_pointer_q 
            = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__read_pointer_n;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__read_pointer_q 
            = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__read_pointer_n;
        if ((1U & (~ (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__gate_clock)))) {
            vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__mem_q 
                = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__mem_n;
        }
        if ((1U & (~ (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__gate_clock)))) {
            vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__mem_q 
                = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__mem_n;
        }
        if ((1U & (~ (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__gate_clock)))) {
            vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__mem_q 
                = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__mem_n;
        }
        if ((1U & (~ (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__gate_clock)))) {
            vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__mem_q 
                = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__mem_n;
        }
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__read_pointer_q 
            = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__read_pointer_n;
        if ((1U & (~ (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__gate_clock)))) {
            vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__mem_q 
                = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__mem_n;
        }
    } else {
        vlSelf->__PVT__debug_top_inst__DOT__dmi_to_dm_sync_inst__DOT__wren = 0U;
        vlSelf->__PVT__debug_top_inst__DOT__dmi_to_dm_sync_inst__DOT__rden = 0U;
        vlSelf->__Vdly__debug_top_inst__DOT__dm_inst__DOT__abstractcs 
            = (0xfffff8ffU & vlSelf->__Vdly__debug_top_inst__DOT__dm_inst__DOT__abstractcs);
        vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__filter_cnt = 0U;
        vlSelf->__Vdly__debug_top_inst__DOT__dm_inst__DOT__data1 = 0U;
        vlSelf->__Vdly__debug_top_inst__DOT__dm_inst__DOT__command = 0U;
        __Vdly__i2c_master_inst__DOT__cr = 0U;
        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__dcnt = 0U;
        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__sr = 0U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__write_pointer_q = 0U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__write_pointer_q = 0U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__write_pointer_q = 0U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__write_pointer_q = 0U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__write_pointer_q = 0U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__write_pointer_q = 0U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__read_pointer_q = 0U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__read_pointer_q = 0U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__read_pointer_q = 0U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__mem_q = 0U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__mem_q = 0U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__mem_q = 0U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__mem_q = 0U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__read_pointer_q = 0U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__mem_q = 0ULL;
    }
    vlSelf->axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT____Vcellout__i_r_fifo__data_o 
        = ((0x2fU >= (0x3fU & ((IData)(0xcU) * (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__read_pointer_q))))
            ? (0xfffU & (IData)((vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__mem_q 
                                 >> (0x3fU & ((IData)(0xcU) 
                                              * (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__read_pointer_q))))))
            : 0U);
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__r_cnt_load = 0U;
    if (vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_counter__DOT__i_counter__DOT__counter_q 
            = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_counter__DOT__i_counter__DOT__counter_d;
        if (vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__r_busy_load) {
            vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__r_busy_q 
                = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__r_busy_d;
        }
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q 
            = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_n;
    } else {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_counter__DOT__i_counter__DOT__counter_q = 0U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__r_busy_q = 0U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q = 0U;
    }
    if ((1U & (~ (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__r_busy_q)))) {
        if ((0U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q))) {
            vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__r_cnt_load = 1U;
        }
    }
    if (vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD) {
        if ((1U & (~ (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__gate_clock)))) {
            vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__mem_q 
                = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__mem_n;
        }
        if ((1U & (~ (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__gate_clock)))) {
            vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__mem_q 
                = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__mem_n;
        }
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__read_pointer_q 
            = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__read_pointer_n;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__read_pointer_q 
            = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__read_pointer_n;
        if ((1U & (~ (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__gate_clock)))) {
            vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__mem_q 
                = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__mem_n;
        }
    } else {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__mem_q = 0U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__mem_q = 0U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__read_pointer_q = 0U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__read_pointer_q = 0U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__mem_q = 0ULL;
    }
    vlSelf->axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT____Vcellout__i_r_fifo__data_o 
        = ((0x2fU >= (0x3fU & ((IData)(0xcU) * (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__read_pointer_q))))
            ? (0xfffU & (IData)((vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__mem_q 
                                 >> (0x3fU & ((IData)(0xcU) 
                                              * (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__read_pointer_q))))))
            : 0U);
    if (vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD) {
        if ((1U & (~ (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__gate_clock)))) {
            vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__mem_q 
                = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__mem_n;
        }
    } else {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__mem_q = 0ULL;
    }
    vlSelf->axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT____Vcellout__i_r_fifo__data_o 
        = ((0x2fU >= (0x3fU & ((IData)(0xcU) * (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__read_pointer_q))))
            ? (0xfffU & (IData)((vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__mem_q 
                                 >> (0x3fU & ((IData)(0xcU) 
                                              * (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__read_pointer_q))))))
            : 0U);
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__r_cnt_load = 0U;
    if (vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_counter__DOT__i_counter__DOT__counter_q 
            = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_counter__DOT__i_counter__DOT__counter_d;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_counter__DOT__i_counter__DOT__counter_q 
            = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_counter__DOT__i_counter__DOT__counter_d;
        if (vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__r_busy_load) {
            vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__r_busy_q 
                = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__r_busy_d;
        }
        if (vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__r_busy_load) {
            vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__r_busy_q 
                = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__r_busy_d;
        }
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q 
            = vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_n;
    } else {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_counter__DOT__i_counter__DOT__counter_q = 0U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_counter__DOT__i_counter__DOT__counter_q = 0U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__r_busy_q = 0U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__r_busy_q = 0U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q = 0U;
    }
    if ((1U & (~ (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__r_busy_q)))) {
        if ((0U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q))) {
            vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__r_cnt_load = 1U;
        }
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__r_cnt_load = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q 
        = ((IData)(vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD)
            ? (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_n)
            : 0U);
    if ((1U & (~ (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__r_busy_q)))) {
        if ((0U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q))) {
            vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__r_cnt_load = 1U;
        }
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
        = (0xf01ffU & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]);
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
        = ((0xe03ffU & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]) 
           | (0xffc00U & (0xc00U | (0xf000U & (((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__mem_q) 
                                                >> 
                                                (7U 
                                                 & VL_SHIFTL_III(3,32,32, (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__read_pointer_q), 2U))) 
                                               << 0xcU)))));
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q 
        = ((IData)(vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD)
            ? (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_n)
            : 0U);
    if ((0U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
            = (0x10000U | vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]);
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
        = (0xf01ffU & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]);
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
        = ((0xe03ffU & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]) 
           | (0xffc00U & (0xc00U | (0xf000U & (((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__mem_q) 
                                                >> 
                                                (7U 
                                                 & VL_SHIFTL_III(3,32,32, (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__read_pointer_q), 2U))) 
                                               << 0xcU)))));
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q 
        = ((IData)(vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD)
            ? (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_n)
            : 0U);
    if ((0U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
            = (0x10000U | vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]);
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
        = (0xf01ffU & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]);
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
        = ((0xe03ffU & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]) 
           | (0xffc00U & (0xc00U | (0xf000U & (((IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__mem_q) 
                                                >> 
                                                (7U 
                                                 & VL_SHIFTL_III(3,32,32, (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__read_pointer_q), 2U))) 
                                               << 0xcU)))));
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q 
        = ((IData)(vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD)
            ? (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_n)
            : 0U);
    if ((0U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
            = (0x10000U | vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]);
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q 
        = ((IData)(vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD)
            ? (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_n)
            : 0U);
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
        = ((0x3ffffU & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]) 
           | (0xc0000U & (((4U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q)) 
                           << 0x13U) | ((4U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q)) 
                                        << 0x12U))));
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q 
        = ((IData)(vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD)
            ? (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_n)
            : 0U);
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
        = ((0x3ffffU & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]) 
           | (0xc0000U & (((4U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q)) 
                           << 0x13U) | ((4U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q)) 
                                        << 0x12U))));
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q 
        = ((IData)(vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD)
            ? (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_n)
            : 0U);
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
        = ((0x3ffffU & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]) 
           | (0xc0000U & (((4U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q)) 
                           << 0x13U) | ((4U != (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q)) 
                                        << 0x12U))));
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[0U] = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[1U] = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
        = (0xfff00U & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]);
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[0U] 
        = (0xadcab1ecU | (3U & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[0U]));
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[1U] = 0xa11ab1ebU;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
        = ((0xffe00U & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]) 
           | (0xfffffU & (0xcU | (0xf0U & ((IData)(vlSelf->axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT____Vcellout__i_r_fifo__data_o) 
                                           >> 4U)))));
    if (vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__r_busy_q) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
            = (0x100U | vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]);
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[0U] 
            = ((0xfffffffdU & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__err_resp[0U]) 
               | ((0U == (0xffU & (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_err_slv__DOT__i_r_counter__DOT__i_counter__DOT__counter_q))) 
                  << 1U));
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[0U] = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[1U] = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
        = (0xfff00U & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]);
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[0U] 
        = (0xadcab1ecU | (3U & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[0U]));
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[1U] = 0xa11ab1ebU;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
        = ((0xffe00U & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]) 
           | (0xfffffU & (0xcU | (0xf0U & ((IData)(vlSelf->axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT____Vcellout__i_r_fifo__data_o) 
                                           >> 4U)))));
    if (vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__r_busy_q) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
            = (0x100U | vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]);
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[0U] 
            = ((0xfffffffdU & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__err_resp[0U]) 
               | ((0U == (0xffU & (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_counter__DOT__i_counter__DOT__counter_q))) 
                  << 1U));
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[0U] = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[1U] = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
        = (0xfff00U & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]);
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[0U] 
        = (0xadcab1ecU | (3U & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[0U]));
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[1U] = 0xa11ab1ebU;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
        = ((0xffe00U & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]) 
           | (0xfffffU & (0xcU | (0xf0U & ((IData)(vlSelf->axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT____Vcellout__i_r_fifo__data_o) 
                                           >> 4U)))));
    if (vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__r_busy_q) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[2U] 
            = (0x100U | vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[2U]);
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[0U] 
            = ((0xfffffffdU & vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__err_resp[0U]) 
               | ((0U == (0xffU & (IData)(vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_counter__DOT__i_counter__DOT__counter_q))) 
                  << 1U));
    }
    if (vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD) {
        vlSelf->__PVT__imem_addr2_ff = (1U & (IData)(
                                                     ((((0xfffffU 
                                                         == 
                                                         (0xfffffU 
                                                          & (IData)(
                                                                    (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellout__immu__PhysicalAddress 
                                                                     >> 0xcU)))) 
                                                        | (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__core_halted))
                                                        ? (QData)((IData)(vlSelf->__PVT__wb_m2s_io_adr))
                                                        : vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellout__immu__PhysicalAddress) 
                                                      >> 2U)));
        vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__pstate 
            = vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__nstate;
        if (vlSelf->__PVT__i2c_master_inst__DOT__wb_wacc) {
            if ((1U & (~ (vlSelf->__PVT__wb_m2s_io_adr 
                          >> 4U)))) {
                if ((8U & vlSelf->__PVT__wb_m2s_io_adr)) {
                    if ((4U & vlSelf->__PVT__wb_m2s_io_adr)) {
                        vlSelf->__PVT__i2c_master_inst__DOT__txr 
                            = (0xffU & (IData)(vlSelf->__PVT__wb_m2s_io_dat));
                    }
                }
            }
        }
        if (vlSelf->__PVT__i2c_master_inst__DOT__i2c_al) {
            __Vdly__i2c_master_inst__DOT__byte_controller__DOT__core_cmd = 0U;
            __Vdly__i2c_master_inst__DOT__byte_controller__DOT__core_txd = 0U;
            vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__shift = 0U;
            vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__ld = 0U;
            vlSelf->__PVT__i2c_master_inst__DOT__done = 0U;
            __Vdly__i2c_master_inst__DOT__byte_controller__DOT__c_state = 0U;
            vlSelf->__PVT__i2c_master_inst__DOT__irxack = 0U;
        } else {
            __Vdly__i2c_master_inst__DOT__byte_controller__DOT__core_txd 
                = (1U & ((IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__sr) 
                         >> 7U));
            vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__shift = 0U;
            vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__ld = 0U;
            vlSelf->__PVT__i2c_master_inst__DOT__done = 0U;
            if ((0U == (IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__c_state))) {
                if (vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__go) {
                    if ((0x80U & (IData)(vlSelf->__PVT__i2c_master_inst__DOT__cr))) {
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__c_state = 1U;
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__core_cmd = 1U;
                    } else if ((0x20U & (IData)(vlSelf->__PVT__i2c_master_inst__DOT__cr))) {
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__c_state = 2U;
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__core_cmd = 8U;
                    } else if ((0x10U & (IData)(vlSelf->__PVT__i2c_master_inst__DOT__cr))) {
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__c_state = 4U;
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__core_cmd = 4U;
                    } else {
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__c_state = 0x10U;
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__core_cmd = 2U;
                    }
                    vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__ld = 1U;
                }
            } else if ((1U == (IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__c_state))) {
                if (vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__core_ack) {
                    if ((0x20U & (IData)(vlSelf->__PVT__i2c_master_inst__DOT__cr))) {
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__c_state = 2U;
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__core_cmd = 8U;
                    } else {
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__c_state = 4U;
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__core_cmd = 4U;
                    }
                    vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__ld = 1U;
                }
            } else if ((4U == (IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__c_state))) {
                if (vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__core_ack) {
                    if ((0U != (IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__dcnt))) {
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__c_state = 4U;
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__core_cmd = 4U;
                        vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__shift = 1U;
                    } else {
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__c_state = 8U;
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__core_cmd = 8U;
                    }
                }
            } else if ((2U == (IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__c_state))) {
                if (vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__core_ack) {
                    if ((0U != (IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__dcnt))) {
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__c_state = 2U;
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__core_cmd = 8U;
                    } else {
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__c_state = 8U;
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__core_cmd = 4U;
                    }
                    vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__shift = 1U;
                    __Vdly__i2c_master_inst__DOT__byte_controller__DOT__core_txd 
                        = (1U & ((IData)(vlSelf->__PVT__i2c_master_inst__DOT__cr) 
                                 >> 3U));
                }
            } else if ((8U == (IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__c_state))) {
                if (vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__core_ack) {
                    if ((0x40U & (IData)(vlSelf->__PVT__i2c_master_inst__DOT__cr))) {
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__c_state = 0x10U;
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__core_cmd = 2U;
                    } else {
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__c_state = 0U;
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__core_cmd = 0U;
                        vlSelf->__PVT__i2c_master_inst__DOT__done = 1U;
                    }
                    vlSelf->__PVT__i2c_master_inst__DOT__irxack 
                        = vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__core_rxd;
                    __Vdly__i2c_master_inst__DOT__byte_controller__DOT__core_txd = 1U;
                } else {
                    __Vdly__i2c_master_inst__DOT__byte_controller__DOT__core_txd 
                        = (1U & ((IData)(vlSelf->__PVT__i2c_master_inst__DOT__cr) 
                                 >> 3U));
                }
            } else if ((0x10U == (IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__c_state))) {
                if (vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__core_ack) {
                    __Vdly__i2c_master_inst__DOT__byte_controller__DOT__c_state = 0U;
                    __Vdly__i2c_master_inst__DOT__byte_controller__DOT__core_cmd = 0U;
                    vlSelf->__PVT__i2c_master_inst__DOT__done = 1U;
                }
            }
        }
    } else {
        vlSelf->__PVT__imem_addr2_ff = 0U;
        vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__pstate = 0U;
        vlSelf->__PVT__i2c_master_inst__DOT__txr = 0U;
        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__core_cmd = 0U;
        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__core_txd = 0U;
        vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__shift = 0U;
        vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__ld = 0U;
        vlSelf->__PVT__i2c_master_inst__DOT__done = 0U;
        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__c_state = 0U;
        vlSelf->__PVT__i2c_master_inst__DOT__irxack = 0U;
    }
    vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__c_state 
        = __Vdly__i2c_master_inst__DOT__byte_controller__DOT__c_state;
    vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__dcnt 
        = __Vdly__i2c_master_inst__DOT__byte_controller__DOT__dcnt;
    vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__sr 
        = __Vdly__i2c_master_inst__DOT__byte_controller__DOT__sr;
    vlSelf->__PVT__i2c_master_inst__DOT__cr = __Vdly__i2c_master_inst__DOT__cr;
    vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__busy 
        = ((0U != (IData)(vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__pstate)) 
           && (1U == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__pstate)));
    vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__go 
        = ((~ (IData)(vlSelf->__PVT__i2c_master_inst__DOT__done)) 
           & (0U != (0x70U & (IData)(vlSelf->__PVT__i2c_master_inst__DOT__cr))));
    if (vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD) {
        if (((IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sSCL) 
             & (~ (IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__dSCL)))) {
            vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__core_rxd 
                = vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sSDA;
        }
        if (vlSelf->__PVT__i2c_master_inst__DOT__i2c_al) {
            __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state = 0U;
            vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__core_ack = 0U;
            __Vdly__o_scl_oen = 1U;
            __Vdly__o_sda_oen = 1U;
            __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sda_chk = 0U;
        } else {
            vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__core_ack = 0U;
            if (vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__clk_en) {
                if (((((((((0U == vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state) 
                           | (1U == vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state)) 
                          | (2U == vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state)) 
                         | (4U == vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state)) 
                        | (8U == vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state)) 
                       | (0x10U == vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state)) 
                      | (0x20U == vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state)) 
                     | (0x40U == vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state))) {
                    if ((0U == vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state)) {
                        __Vdly__o_scl_oen = vlSelf->__PVT__o_scl_oen;
                        __Vdly__o_sda_oen = vlSelf->__PVT__o_sda_oen;
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state 
                            = ((8U & (IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__core_cmd))
                                ? ((4U & (IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__core_cmd))
                                    ? 0U : ((2U & (IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__core_cmd))
                                             ? 0U : 
                                            ((1U & (IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__core_cmd))
                                              ? 0U : 0x200U)))
                                : ((4U & (IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__core_cmd))
                                    ? ((2U & (IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__core_cmd))
                                        ? 0U : ((1U 
                                                 & (IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__core_cmd))
                                                 ? 0U
                                                 : 0x2000U))
                                    : ((2U & (IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__core_cmd))
                                        ? ((1U & (IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__core_cmd))
                                            ? 0U : 0x20U)
                                        : ((1U & (IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__core_cmd))
                                            ? 1U : 0U))));
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sda_chk = 0U;
                    } else if ((1U == vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state)) {
                        __Vdly__o_scl_oen = vlSelf->__PVT__o_scl_oen;
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state = 2U;
                        __Vdly__o_sda_oen = 1U;
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sda_chk = 0U;
                    } else if ((2U == vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state)) {
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state = 4U;
                        __Vdly__o_scl_oen = 1U;
                        __Vdly__o_sda_oen = 1U;
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sda_chk = 0U;
                    } else if ((4U == vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state)) {
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state = 8U;
                        __Vdly__o_scl_oen = 1U;
                        __Vdly__o_sda_oen = 0U;
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sda_chk = 0U;
                    } else if ((8U == vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state)) {
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state = 0x10U;
                        __Vdly__o_scl_oen = 1U;
                        __Vdly__o_sda_oen = 0U;
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sda_chk = 0U;
                    } else if ((0x10U == vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state)) {
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state = 0U;
                        vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__core_ack = 1U;
                        __Vdly__o_scl_oen = 0U;
                        __Vdly__o_sda_oen = 0U;
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sda_chk = 0U;
                    } else if ((0x20U == vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state)) {
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state = 0x40U;
                        __Vdly__o_scl_oen = 0U;
                        __Vdly__o_sda_oen = 0U;
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sda_chk = 0U;
                    } else {
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state = 0x80U;
                        __Vdly__o_scl_oen = 1U;
                        __Vdly__o_sda_oen = 0U;
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sda_chk = 0U;
                    }
                } else if (((((((((0x80U == vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state) 
                                  | (0x100U == vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state)) 
                                 | (0x200U == vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state)) 
                                | (0x400U == vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state)) 
                               | (0x800U == vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state)) 
                              | (0x1000U == vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state)) 
                             | (0x2000U == vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state)) 
                            | (0x4000U == vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state))) {
                    if ((0x80U == vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state)) {
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state = 0x100U;
                        __Vdly__o_scl_oen = 1U;
                        __Vdly__o_sda_oen = 0U;
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sda_chk = 0U;
                    } else if ((0x100U == vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state)) {
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state = 0U;
                        vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__core_ack = 1U;
                        __Vdly__o_scl_oen = 1U;
                        __Vdly__o_sda_oen = 1U;
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sda_chk = 0U;
                    } else if ((0x200U == vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state)) {
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state = 0x400U;
                        __Vdly__o_scl_oen = 0U;
                        __Vdly__o_sda_oen = 1U;
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sda_chk = 0U;
                    } else if ((0x400U == vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state)) {
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state = 0x800U;
                        __Vdly__o_scl_oen = 1U;
                        __Vdly__o_sda_oen = 1U;
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sda_chk = 0U;
                    } else if ((0x800U == vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state)) {
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state = 0x1000U;
                        __Vdly__o_scl_oen = 1U;
                        __Vdly__o_sda_oen = 1U;
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sda_chk = 0U;
                    } else if ((0x1000U == vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state)) {
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state = 0U;
                        vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__core_ack = 1U;
                        __Vdly__o_scl_oen = 0U;
                        __Vdly__o_sda_oen = 1U;
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sda_chk = 0U;
                    } else if ((0x2000U == vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state)) {
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state = 0x4000U;
                        __Vdly__o_scl_oen = 0U;
                        __Vdly__o_sda_oen = vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__core_txd;
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sda_chk = 0U;
                    } else {
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state = 0x8000U;
                        __Vdly__o_scl_oen = 1U;
                        __Vdly__o_sda_oen = vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__core_txd;
                        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sda_chk = 0U;
                    }
                } else if ((0x8000U == vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state)) {
                    __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state = 0x10000U;
                    __Vdly__o_scl_oen = 1U;
                    __Vdly__o_sda_oen = vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__core_txd;
                    __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sda_chk = 1U;
                } else if ((0x10000U == vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state)) {
                    __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state = 0U;
                    vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__core_ack = 1U;
                    __Vdly__o_scl_oen = 0U;
                    __Vdly__o_sda_oen = vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__core_txd;
                    __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sda_chk = 0U;
                }
            }
        }
        vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__core_txd 
            = __Vdly__i2c_master_inst__DOT__byte_controller__DOT__core_txd;
        vlSelf->__PVT__i2c_master_inst__DOT__i2c_al 
            = ((((IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sda_chk) 
                 & (~ (IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sSDA))) 
                & (IData)(vlSelf->__PVT__o_sda_oen)) 
               | (((0U != vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state) 
                   & (IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sto_condition)) 
                  & (~ (IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__cmd_stop))));
        if (vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__clk_en) {
            vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__cmd_stop 
                = (2U == (IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__core_cmd));
        }
        if ((1U & (((~ (IData)((0U != (IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__cnt)))) 
                    | (~ ((IData)(vlSelf->__PVT__i2c_master_inst__DOT__ctr) 
                          >> 7U))) | ((IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__dSCL) 
                                      & ((~ (IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sSCL)) 
                                         & (IData)(vlSelf->__PVT__o_scl_oen)))))) {
            __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__cnt 
                = vlSelf->__PVT__i2c_master_inst__DOT__prer;
            vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__clk_en = 1U;
        } else if (vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__slave_wait) {
            __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__cnt 
                = vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__cnt;
            vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__clk_en = 0U;
        } else {
            __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__cnt 
                = (0xffffU & ((IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__cnt) 
                              - (IData)(1U)));
            vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__clk_en = 0U;
        }
        if (vlSelf->__PVT__i2c_master_inst__DOT__wb_wacc) {
            if ((1U & (~ (vlSelf->__PVT__wb_m2s_io_adr 
                          >> 4U)))) {
                if ((1U & (~ (vlSelf->__PVT__wb_m2s_io_adr 
                              >> 3U)))) {
                    vlSelf->__PVT__i2c_master_inst__DOT__prer 
                        = ((4U & vlSelf->__PVT__wb_m2s_io_adr)
                            ? ((0xffU & (IData)(vlSelf->__PVT__i2c_master_inst__DOT__prer)) 
                               | (0xff00U & ((IData)(vlSelf->__PVT__wb_m2s_io_dat) 
                                             << 8U)))
                            : ((0xff00U & (IData)(vlSelf->__PVT__i2c_master_inst__DOT__prer)) 
                               | (0xffU & (IData)(vlSelf->__PVT__wb_m2s_io_dat))));
                }
                if ((8U & vlSelf->__PVT__wb_m2s_io_adr)) {
                    if ((1U & (~ (vlSelf->__PVT__wb_m2s_io_adr 
                                  >> 2U)))) {
                        vlSelf->__PVT__i2c_master_inst__DOT__ctr 
                            = (0xffU & (IData)(vlSelf->__PVT__wb_m2s_io_dat));
                    }
                }
            }
        }
    } else {
        vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__core_rxd = 0U;
        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state = 0U;
        vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__core_ack = 0U;
        __Vdly__o_scl_oen = 1U;
        __Vdly__o_sda_oen = 1U;
        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sda_chk = 0U;
        vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__core_txd 
            = __Vdly__i2c_master_inst__DOT__byte_controller__DOT__core_txd;
        vlSelf->__PVT__i2c_master_inst__DOT__i2c_al = 0U;
        vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__cmd_stop = 0U;
        __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__cnt = 0U;
        vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__clk_en = 1U;
        vlSelf->__PVT__i2c_master_inst__DOT__prer = 0xffffU;
        vlSelf->__PVT__i2c_master_inst__DOT__ctr = 0U;
    }
    vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sda_chk 
        = __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sda_chk;
    vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state 
        = __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__c_state;
    vlSelf->__PVT__o_sda_oen = __Vdly__o_sda_oen;
    vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sto_condition 
        = ((IData)(vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD) 
           && (((IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sSDA) 
                & (~ (IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__dSDA))) 
               & (IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sSCL)));
    vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__core_cmd 
        = __Vdly__i2c_master_inst__DOT__byte_controller__DOT__core_cmd;
    vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__cnt 
        = __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__cnt;
    vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__slave_wait 
        = __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__slave_wait;
    vlSelf->__PVT__o_scl_oen = __Vdly__o_scl_oen;
    __Vtableidx2 = (((IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sSDA) 
                     << 8U) | (((IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sSCL) 
                                << 7U) | (((IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__fSDA) 
                                           << 4U) | 
                                          (((IData)(vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__fSCL) 
                                            << 1U) 
                                           | (IData)(vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD)))));
    vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sSCL 
        = Vtb_top__ConstPool__TABLE_hac00c817_0[__Vtableidx2];
    vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__sSDA 
        = Vtb_top__ConstPool__TABLE_hde9c4232_0[__Vtableidx2];
    vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__dSCL 
        = Vtb_top__ConstPool__TABLE_h7369ca70_0[__Vtableidx2];
    vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__dSDA 
        = Vtb_top__ConstPool__TABLE_h93899e0f_0[__Vtableidx2];
    vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__fSDA 
        = __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__fSDA;
    vlSelf->__PVT__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__fSCL 
        = __Vdly__i2c_master_inst__DOT__byte_controller__DOT__bit_controller__DOT__fSCL;
}

VL_INLINE_OPT void Vtb_top_soc_top__Pz1_D1000_I4000___nba_sequent__TOP__tb_top__DUT__3(Vtb_top_soc_top__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+        Vtb_top_soc_top__Pz1_D1000_I4000___nba_sequent__TOP__tb_top__DUT__3\n"); );
    // Body
    vlSelf->__Vdly__debug_top_inst__DOT__dtm_inst__DOT__instruction_reg 
        = vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__instruction_reg;
    vlSelf->__Vdly__debug_top_inst__DOT__dtm_inst__DOT__dtmcs_reg 
        = vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dtmcs_reg;
    vlSelf->__Vdly__debug_top_inst__DOT__dtm_inst__DOT__idcode_reg 
        = vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__idcode_reg;
    vlSelf->__Vdly__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg 
        = vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg;
    if (vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD) {
        if ((0xfU == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__pstate))) {
            vlSelf->__Vdly__debug_top_inst__DOT__dtm_inst__DOT__instruction_reg = 0U;
            vlSelf->__Vdly__debug_top_inst__DOT__dtm_inst__DOT__dtmcs_reg = 0x71U;
            vlSelf->__Vdly__debug_top_inst__DOT__dtm_inst__DOT__idcode_reg = 0x10e31913U;
            vlSelf->__Vdly__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg = 0ULL;
        } else {
            if ((0xeU == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__pstate))) {
                vlSelf->__Vdly__debug_top_inst__DOT__dtm_inst__DOT__instruction_reg = 5U;
            } else if ((0xaU == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__pstate))) {
                vlSelf->__Vdly__debug_top_inst__DOT__dtm_inst__DOT__instruction_reg 
                    = (((IData)(vlSymsp->TOP__tb_top.__PVT__I_TDI_PAD) 
                        << 4U) | (0xfU & ((IData)(vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__instruction_reg) 
                                          >> 1U)));
            }
            if (((0x10U == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__instruction_reg_q)) 
                 & (6U == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__pstate)))) {
                vlSelf->__Vdly__debug_top_inst__DOT__dtm_inst__DOT__dtmcs_reg 
                    = (0x71U | (0xfffffc00U & vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dtmcs_reg));
            } else if (((0x10U == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__instruction_reg_q)) 
                        & (2U == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__pstate)))) {
                vlSelf->__Vdly__debug_top_inst__DOT__dtm_inst__DOT__dtmcs_reg 
                    = (((IData)(vlSymsp->TOP__tb_top.__PVT__I_TDI_PAD) 
                        << 0x1fU) | (vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dtmcs_reg 
                                     >> 1U));
            }
            if (((1U == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__instruction_reg_q)) 
                 & (6U == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__pstate)))) {
                vlSelf->__Vdly__debug_top_inst__DOT__dtm_inst__DOT__idcode_reg = 0x10e31913U;
            } else if (((1U == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__instruction_reg_q)) 
                        & (2U == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__pstate)))) {
                vlSelf->__Vdly__debug_top_inst__DOT__dtm_inst__DOT__idcode_reg 
                    = (((IData)(vlSymsp->TOP__tb_top.__PVT__I_TDI_PAD) 
                        << 0x1fU) | (vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__idcode_reg 
                                     >> 1U));
            }
            if (((0x11U == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__instruction_reg_q)) 
                 & (6U == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__pstate)))) {
                vlSelf->__Vdly__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg 
                    = (((QData)((IData)((0x7fU & (IData)(
                                                         (vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg 
                                                          >> 0x22U))))) 
                        << 0x22U) | ((QData)((IData)(vlSelf->__PVT__debug_top_inst__DOT__dmi_di)) 
                                     << 2U));
            } else if (((0x11U == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__instruction_reg_q)) 
                        & (2U == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__pstate)))) {
                vlSelf->__Vdly__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg 
                    = (((QData)((IData)(vlSymsp->TOP__tb_top.__PVT__I_TDI_PAD)) 
                        << 0x28U) | (0xffffffffffULL 
                                     & (vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg 
                                        >> 1U)));
            }
        }
    } else {
        vlSelf->__Vdly__debug_top_inst__DOT__dtm_inst__DOT__instruction_reg = 0U;
        vlSelf->__Vdly__debug_top_inst__DOT__dtm_inst__DOT__dtmcs_reg = 0x71U;
        vlSelf->__Vdly__debug_top_inst__DOT__dtm_inst__DOT__idcode_reg = 0x10e31913U;
        vlSelf->__Vdly__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg = 0ULL;
    }
}

VL_INLINE_OPT void Vtb_top_soc_top__Pz1_D1000_I4000___nba_sequent__TOP__tb_top__DUT__4(Vtb_top_soc_top__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+        Vtb_top_soc_top__Pz1_D1000_I4000___nba_sequent__TOP__tb_top__DUT__4\n"); );
    // Body
    if (vlSelf->__Vcellinp__rom_inst_reg__reset_n) {
        if (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__if_id_reg_en) {
            vlSelf->__PVT__rom_inst_reg__DOT__n_bit_reg 
                = vlSelf->__PVT__rom_instance__DOT__rom
                [(0xffU & (IData)((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellout__immu__PhysicalAddress 
                                   >> 2U)))];
        }
    } else {
        vlSelf->__PVT__rom_inst_reg__DOT__n_bit_reg = 0U;
    }
}

VL_INLINE_OPT void Vtb_top_soc_top__Pz1_D1000_I4000___nba_sequent__TOP__tb_top__DUT__5(Vtb_top_soc_top__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+        Vtb_top_soc_top__Pz1_D1000_I4000___nba_sequent__TOP__tb_top__DUT__5\n"); );
    // Body
    vlSelf->__PVT__tdo_o = ((IData)(vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD) 
                            && (1U & ((0xaU == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__pstate))
                                       ? (IData)(vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__instruction_reg)
                                       : ((1U == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__instruction_reg_q))
                                           ? vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__idcode_reg
                                           : ((0x10U 
                                               == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__instruction_reg_q))
                                               ? vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dtmcs_reg
                                               : ((0x11U 
                                                   == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__instruction_reg_q))
                                                   ? (IData)(vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg)
                                                   : (IData)(vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__bypass_reg)))))));
}

VL_INLINE_OPT void Vtb_top_soc_top__Pz1_D1000_I4000___nba_comb__TOP__tb_top__DUT__1(Vtb_top_soc_top__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+        Vtb_top_soc_top__Pz1_D1000_I4000___nba_comb__TOP__tb_top__DUT__1\n"); );
    // Body
    vlSelf->__Vcellinp__plic_inst__int_sources = (((IData)(vlSymsp->TOP__tb_top__DUT__uart16550_1.__PVT__int_o) 
                                                   << 6U) 
                                                  | (((IData)(vlSymsp->TOP__tb_top__DUT__uart16550_0.__PVT__int_o) 
                                                      << 5U) 
                                                     | (((IData)(vlSelf->__PVT__spi_flash_irq) 
                                                         << 4U) 
                                                        | (((IData)(vlSelf->__PVT__spi2_irq) 
                                                            << 3U) 
                                                           | (((IData)(vlSelf->plic_inst__DOT____Vcellinp__gw__BRA__3__KET____DOT__gateway_i__int_in) 
                                                               << 2U) 
                                                              | (((IData)(vlSelf->__PVT__i2c_irq) 
                                                                  << 1U) 
                                                                 | (1U 
                                                                    & ((IData)(vlSelf->__PVT__ptc_top_inst__DOT__rptc_ctrl) 
                                                                       >> 6U))))))));
    vlSelf->__PVT__en_gpio = ((0xffff8000U & vlSelf->__PVT__gpio_module__DOT__rgpio_oe) 
                              | ((0x4000U & (((0x4000U 
                                               & (IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg))
                                               ? (IData)(vlSelf->__PVT__o_sda_oen)
                                               : (vlSelf->__PVT__gpio_module__DOT__rgpio_oe 
                                                  >> 0xeU)) 
                                             << 0xeU)) 
                                 | ((0x2000U & (((0x2000U 
                                                  & (IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg))
                                                  ? (IData)(vlSelf->__PVT__o_scl_oen)
                                                  : 
                                                 (vlSelf->__PVT__gpio_module__DOT__rgpio_oe 
                                                  >> 0xdU)) 
                                                << 0xdU)) 
                                    | ((0x1000U & (
                                                   ((~ 
                                                     ((IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg) 
                                                      >> 0xcU)) 
                                                    << 0xcU) 
                                                   & vlSelf->__PVT__gpio_module__DOT__rgpio_oe)) 
                                       | ((0x800U & 
                                           (((~ ((IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg) 
                                                 >> 0xbU)) 
                                             << 0xbU) 
                                            & vlSelf->__PVT__gpio_module__DOT__rgpio_oe)) 
                                          | ((0x400U 
                                              & (((~ 
                                                   ((IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg) 
                                                    >> 0xaU)) 
                                                  << 0xaU) 
                                                 & vlSelf->__PVT__gpio_module__DOT__rgpio_oe)) 
                                             | ((0x200U 
                                                 & ((IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg) 
                                                    | vlSelf->__PVT__gpio_module__DOT__rgpio_oe)) 
                                                | ((0x100U 
                                                    & (((~ 
                                                         ((IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg) 
                                                          >> 8U)) 
                                                        << 8U) 
                                                       & vlSelf->__PVT__gpio_module__DOT__rgpio_oe)) 
                                                   | ((0x80U 
                                                       & ((IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg) 
                                                          | vlSelf->__PVT__gpio_module__DOT__rgpio_oe)) 
                                                      | ((0x40U 
                                                          & (((~ 
                                                               ((IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg) 
                                                                >> 6U)) 
                                                              << 6U) 
                                                             & vlSelf->__PVT__gpio_module__DOT__rgpio_oe)) 
                                                         | ((0x20U 
                                                             & (((0x20U 
                                                                  & (IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg))
                                                                  ? 
                                                                 ((IData)(vlSelf->__PVT__ptc_top_inst__DOT__rptc_ctrl) 
                                                                  >> 3U)
                                                                  : 
                                                                 (vlSelf->__PVT__gpio_module__DOT__rgpio_oe 
                                                                  >> 5U)) 
                                                                << 5U)) 
                                                            | ((0x10U 
                                                                & (((~ 
                                                                     ((IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg) 
                                                                      >> 4U)) 
                                                                    << 4U) 
                                                                   & vlSelf->__PVT__gpio_module__DOT__rgpio_oe)) 
                                                               | ((8U 
                                                                   & (((~ 
                                                                        ((IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg) 
                                                                         >> 3U)) 
                                                                       << 3U) 
                                                                      & vlSelf->__PVT__gpio_module__DOT__rgpio_oe)) 
                                                                  | ((4U 
                                                                      & (((~ 
                                                                           ((IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg) 
                                                                            >> 2U)) 
                                                                          << 2U) 
                                                                         & vlSelf->__PVT__gpio_module__DOT__rgpio_oe)) 
                                                                     | ((2U 
                                                                         & ((IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg) 
                                                                            | vlSelf->__PVT__gpio_module__DOT__rgpio_oe)) 
                                                                        | (1U 
                                                                           & ((~ (IData)(vlSelf->__PVT__gpio_module__DOT__io_sel_reg)) 
                                                                              & vlSelf->__PVT__gpio_module__DOT__rgpio_oe)))))))))))))))));
}

VL_INLINE_OPT void Vtb_top_soc_top__Pz1_D1000_I4000___nba_sequent__TOP__tb_top__DUT__6(Vtb_top_soc_top__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+        Vtb_top_soc_top__Pz1_D1000_I4000___nba_sequent__TOP__tb_top__DUT__6\n"); );
    // Init
    VlWide<3>/*95:0*/ __Vtemp_5;
    // Body
    vlSelf->__PVT__axi_intercon__DOT__masters_req[0U] 
        = ((7U & vlSelf->__PVT__axi_intercon__DOT__masters_req[0U]) 
           | ((IData)((0x6d0000ULL | ((QData)((IData)(
                                                      vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.u_egress__DOT____Vcellout__u_req__data_out_o[0U])) 
                                      << 0x1dU))) << 3U));
    vlSelf->__PVT__axi_intercon__DOT__masters_req[1U] 
        = (((IData)((0x6d0000ULL | ((QData)((IData)(
                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.u_egress__DOT____Vcellout__u_req__data_out_o[0U])) 
                                    << 0x1dU))) >> 0x1dU) 
           | ((IData)(((0x6d0000ULL | ((QData)((IData)(
                                                       vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.u_egress__DOT____Vcellout__u_req__data_out_o[0U])) 
                                       << 0x1dU)) >> 0x20U)) 
              << 3U));
    vlSelf->__PVT__axi_intercon__DOT__masters_req[2U] 
        = ((0xffffffc0U & vlSelf->__PVT__axi_intercon__DOT__masters_req[2U]) 
           | ((IData)(((0x6d0000ULL | ((QData)((IData)(
                                                       vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.u_egress__DOT____Vcellout__u_req__data_out_o[0U])) 
                                       << 0x1dU)) >> 0x20U)) 
              >> 0x1dU));
    vlSelf->__PVT__axi_intercon__DOT__masters_req[0xbU] 
        = ((0x7ffU & vlSelf->__PVT__axi_intercon__DOT__masters_req[0xbU]) 
           | ((IData)((0x18000000ULL | (QData)((IData)(
                                                       (0x400000U 
                                                        | (((IData)(vlSelf->__PVT__dcache_axi_awsize_o) 
                                                            << 0x18U) 
                                                           | (((IData)(vlSelf->__PVT__dcache_axi_awlock_o) 
                                                               << 0x15U) 
                                                              | (((IData)(vlSelf->__PVT__dcache_axi_awcache_o) 
                                                                  << 0x11U) 
                                                                 | ((IData)(vlSelf->__PVT__dcache_axi_awprot_o) 
                                                                    << 0xeU))))))))) 
              << 0xbU));
    vlSelf->__PVT__axi_intercon__DOT__masters_req[0xcU] 
        = (((IData)((0x18000000ULL | (QData)((IData)(
                                                     (0x400000U 
                                                      | (((IData)(vlSelf->__PVT__dcache_axi_awsize_o) 
                                                          << 0x18U) 
                                                         | (((IData)(vlSelf->__PVT__dcache_axi_awlock_o) 
                                                             << 0x15U) 
                                                            | (((IData)(vlSelf->__PVT__dcache_axi_awcache_o) 
                                                                << 0x11U) 
                                                               | ((IData)(vlSelf->__PVT__dcache_axi_awprot_o) 
                                                                  << 0xeU))))))))) 
            >> 0x15U) | ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_addr_q 
                          << 0xeU) | ((IData)(((0x18000000ULL 
                                                | (QData)((IData)(
                                                                  (0x400000U 
                                                                   | (((IData)(vlSelf->__PVT__dcache_axi_awsize_o) 
                                                                       << 0x18U) 
                                                                      | (((IData)(vlSelf->__PVT__dcache_axi_awlock_o) 
                                                                          << 0x15U) 
                                                                         | (((IData)(vlSelf->__PVT__dcache_axi_awcache_o) 
                                                                             << 0x11U) 
                                                                            | ((IData)(vlSelf->__PVT__dcache_axi_awprot_o) 
                                                                               << 0xeU)))))))) 
                                               >> 0x20U)) 
                                      << 0xbU)));
    vlSelf->__PVT__axi_intercon__DOT__masters_req[0xdU] 
        = (0x40000U | ((0xfff00000U & vlSelf->__PVT__axi_intercon__DOT__masters_req[0xdU]) 
                       | (((0x7ffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_addr_q 
                                      >> 0x12U)) | 
                           ((IData)(((0x18000000ULL 
                                      | (QData)((IData)(
                                                        (0x400000U 
                                                         | (((IData)(vlSelf->__PVT__dcache_axi_awsize_o) 
                                                             << 0x18U) 
                                                            | (((IData)(vlSelf->__PVT__dcache_axi_awlock_o) 
                                                                << 0x15U) 
                                                               | (((IData)(vlSelf->__PVT__dcache_axi_awcache_o) 
                                                                   << 0x11U) 
                                                                  | ((IData)(vlSelf->__PVT__dcache_axi_awprot_o) 
                                                                     << 0xeU)))))))) 
                                     >> 0x20U)) >> 0x15U)) 
                          | (0x3800U & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_addr_q 
                                        >> 0x12U)))));
    __Vtemp_5[1U] = (((IData)(((2U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_beat_q))
                                ? ((1U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_beat_q))
                                    ? (((QData)((IData)(
                                                        vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[7U])) 
                                        << 0x20U) | (QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[6U])))
                                    : (((QData)((IData)(
                                                        vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[5U])) 
                                        << 0x20U) | (QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[4U]))))
                                : ((1U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_beat_q))
                                    ? (((QData)((IData)(
                                                        vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[3U])) 
                                        << 0x20U) | (QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[2U])))
                                    : (((QData)((IData)(
                                                        vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[1U])) 
                                        << 0x20U) | (QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[0U])))))) 
                      >> 0x17U) | ((IData)((((2U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_beat_q))
                                              ? ((1U 
                                                  & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_beat_q))
                                                  ? 
                                                 (((QData)((IData)(
                                                                   vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[7U])) 
                                                   << 0x20U) 
                                                  | (QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[6U])))
                                                  : 
                                                 (((QData)((IData)(
                                                                   vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[5U])) 
                                                   << 0x20U) 
                                                  | (QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[4U]))))
                                              : ((1U 
                                                  & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_beat_q))
                                                  ? 
                                                 (((QData)((IData)(
                                                                   vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[3U])) 
                                                   << 0x20U) 
                                                  | (QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[2U])))
                                                  : 
                                                 (((QData)((IData)(
                                                                   vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[1U])) 
                                                   << 0x20U) 
                                                  | (QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[0U]))))) 
                                            >> 0x20U)) 
                                   << 9U));
    vlSelf->__PVT__axi_intercon__DOT__masters_req[9U] 
        = (0x1feU | (((IData)(((2U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_beat_q))
                                ? ((1U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_beat_q))
                                    ? (((QData)((IData)(
                                                        vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[7U])) 
                                        << 0x20U) | (QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[6U])))
                                    : (((QData)((IData)(
                                                        vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[5U])) 
                                        << 0x20U) | (QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[4U]))))
                                : ((1U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_beat_q))
                                    ? (((QData)((IData)(
                                                        vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[3U])) 
                                        << 0x20U) | (QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[2U])))
                                    : (((QData)((IData)(
                                                        vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[1U])) 
                                        << 0x20U) | (QData)((IData)(
                                                                    vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[0U])))))) 
                      << 9U) | (3U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_beat_q))));
    vlSelf->__PVT__axi_intercon__DOT__masters_req[0xaU] 
        = __Vtemp_5[1U];
    vlSelf->__PVT__axi_intercon__DOT__masters_req[0xbU] 
        = ((0xfffffc00U & vlSelf->__PVT__axi_intercon__DOT__masters_req[0xbU]) 
           | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__awvalid_q) 
               << 9U) | ((IData)((((2U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_beat_q))
                                    ? ((1U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_beat_q))
                                        ? (((QData)((IData)(
                                                            vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[7U])) 
                                            << 0x20U) 
                                           | (QData)((IData)(
                                                             vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[6U])))
                                        : (((QData)((IData)(
                                                            vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[5U])) 
                                            << 0x20U) 
                                           | (QData)((IData)(
                                                             vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[4U]))))
                                    : ((1U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_beat_q))
                                        ? (((QData)((IData)(
                                                            vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[3U])) 
                                            << 0x20U) 
                                           | (QData)((IData)(
                                                             vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[2U])))
                                        : (((QData)((IData)(
                                                            vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[1U])) 
                                            << 0x20U) 
                                           | (QData)((IData)(
                                                             vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_data_q[0U]))))) 
                                  >> 0x20U)) >> 0x17U)));
    vlSelf->__PVT__axi_intercon__DOT__masters_req[6U] 
        = ((0xfffffffU & vlSelf->__PVT__axi_intercon__DOT__masters_req[6U]) 
           | ((IData)((((QData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.u_egress__DOT____Vcellout__u_req__data_out_o[0U])) 
                        << 0x1dU) | (QData)((IData)(
                                                    (0x610000U 
                                                     | (((IData)(vlSelf->__PVT__dcache_axi_arsize_o) 
                                                         << 0x12U) 
                                                        | (((IData)(vlSelf->__PVT__dcache_axi_arlock_o) 
                                                            << 0xfU) 
                                                           | (((IData)(vlSelf->__PVT__dcache_axi_arcache_o) 
                                                               << 0xbU) 
                                                              | ((IData)(vlSelf->__PVT__dcache_axi_arprot_o) 
                                                                 << 8U))))))))) 
              << 0x1cU));
    vlSelf->__PVT__axi_intercon__DOT__masters_req[7U] 
        = (((IData)((((QData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.u_egress__DOT____Vcellout__u_req__data_out_o[0U])) 
                      << 0x1dU) | (QData)((IData)((0x610000U 
                                                   | (((IData)(vlSelf->__PVT__dcache_axi_arsize_o) 
                                                       << 0x12U) 
                                                      | (((IData)(vlSelf->__PVT__dcache_axi_arlock_o) 
                                                          << 0xfU) 
                                                         | (((IData)(vlSelf->__PVT__dcache_axi_arcache_o) 
                                                             << 0xbU) 
                                                            | ((IData)(vlSelf->__PVT__dcache_axi_arprot_o) 
                                                               << 8U))))))))) 
            >> 4U) | ((IData)(((((QData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.u_egress__DOT____Vcellout__u_req__data_out_o[0U])) 
                                 << 0x1dU) | (QData)((IData)(
                                                             (0x610000U 
                                                              | (((IData)(vlSelf->__PVT__dcache_axi_arsize_o) 
                                                                  << 0x12U) 
                                                                 | (((IData)(vlSelf->__PVT__dcache_axi_arlock_o) 
                                                                     << 0xfU) 
                                                                    | (((IData)(vlSelf->__PVT__dcache_axi_arcache_o) 
                                                                        << 0xbU) 
                                                                       | ((IData)(vlSelf->__PVT__dcache_axi_arprot_o) 
                                                                          << 8U)))))))) 
                               >> 0x20U)) << 0x1cU));
    vlSelf->__PVT__axi_intercon__DOT__masters_req[8U] 
        = (0x20000000U | ((0x80000000U & vlSelf->__PVT__axi_intercon__DOT__masters_req[8U]) 
                          | (((IData)(((((QData)((IData)(
                                                         vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.u_egress__DOT____Vcellout__u_req__data_out_o[0U])) 
                                         << 0x1dU) 
                                        | (QData)((IData)(
                                                          (0x610000U 
                                                           | (((IData)(vlSelf->__PVT__dcache_axi_arsize_o) 
                                                               << 0x12U) 
                                                              | (((IData)(vlSelf->__PVT__dcache_axi_arlock_o) 
                                                                  << 0xfU) 
                                                                 | (((IData)(vlSelf->__PVT__dcache_axi_arcache_o) 
                                                                     << 0xbU) 
                                                                    | ((IData)(vlSelf->__PVT__dcache_axi_arprot_o) 
                                                                       << 8U)))))))) 
                                       >> 0x20U)) >> 4U) 
                             | ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__write_active_q) 
                                << 0x1eU))));
    vlSelf->__PVT__axi_intercon__DOT__masters_req[0U] 
        = (1U | ((0xfffffffcU & vlSelf->__PVT__axi_intercon__DOT__masters_req[0U]) 
                 | ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.__PVT__outport_arvalid_o) 
                    << 1U)));
    vlSelf->__PVT__axi_intercon__DOT__masters_req[4U] 
        = (0x3ffffU & vlSelf->__PVT__axi_intercon__DOT__masters_req[4U]);
    vlSelf->__PVT__axi_intercon__DOT__masters_req[5U] = 0U;
    vlSelf->__PVT__axi_intercon__DOT__masters_req[6U] 
        = (0x2000000U | ((0xf8000000U & vlSelf->__PVT__axi_intercon__DOT__masters_req[6U]) 
                         | ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__outport_arvalid_o) 
                            << 0x1aU)));
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_aw_decode__DOT__matched_rules = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__dec_aw_valid = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__dec_aw_error = 1U;
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellout__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_aw_decode__idx_o = 0U;
    if (((0x80000000U <= ((vlSelf->__PVT__axi_intercon__DOT__masters_req[6U] 
                           << 0xbU) | (vlSelf->__PVT__axi_intercon__DOT__masters_req[5U] 
                                       >> 0x15U))) 
         & (0x8000c000U > ((vlSelf->__PVT__axi_intercon__DOT__masters_req[6U] 
                            << 0xbU) | (vlSelf->__PVT__axi_intercon__DOT__masters_req[5U] 
                                        >> 0x15U))))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_aw_decode__DOT__matched_rules = 1U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__dec_aw_valid = 1U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__dec_aw_error = 0U;
        vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellout__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_aw_decode__idx_o = 1U;
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_ar_decode__DOT__matched_rules = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__dec_ar_valid = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__dec_ar_error = 1U;
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellout__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_ar_decode__idx_o = 0U;
    if (((0x80000000U <= vlSelf->__PVT__axi_intercon__DOT__masters_req[1U]) 
         & (0x8000c000U > vlSelf->__PVT__axi_intercon__DOT__masters_req[1U]))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_ar_decode__DOT__matched_rules = 1U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__dec_ar_valid = 1U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__dec_ar_error = 0U;
        vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellout__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_ar_decode__idx_o = 1U;
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_aw_decode__DOT__matched_rules = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__dec_aw_valid = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__dec_aw_error = 1U;
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellout__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_aw_decode__idx_o = 0U;
    if (((0x80000000U <= ((vlSelf->__PVT__axi_intercon__DOT__masters_req[0xdU] 
                           << 0x12U) | (vlSelf->__PVT__axi_intercon__DOT__masters_req[0xcU] 
                                        >> 0xeU))) 
         & (0x8000c000U > ((vlSelf->__PVT__axi_intercon__DOT__masters_req[0xdU] 
                            << 0x12U) | (vlSelf->__PVT__axi_intercon__DOT__masters_req[0xcU] 
                                         >> 0xeU))))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_aw_decode__DOT__matched_rules = 1U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__dec_aw_valid = 1U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__dec_aw_error = 0U;
        vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellout__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_aw_decode__idx_o = 1U;
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_ar_decode__DOT__matched_rules = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__dec_ar_valid = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__dec_ar_error = 1U;
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellout__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_ar_decode__idx_o = 0U;
    if (((0x80000000U <= ((vlSelf->__PVT__axi_intercon__DOT__masters_req[8U] 
                           << 7U) | (vlSelf->__PVT__axi_intercon__DOT__masters_req[7U] 
                                     >> 0x19U))) & 
         (0x8000c000U > ((vlSelf->__PVT__axi_intercon__DOT__masters_req[8U] 
                          << 7U) | (vlSelf->__PVT__axi_intercon__DOT__masters_req[7U] 
                                    >> 0x19U))))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_ar_decode__DOT__matched_rules = 1U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__dec_ar_valid = 1U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__dec_ar_error = 0U;
        vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellout__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_ar_decode__idx_o = 1U;
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_aw_decode__DOT__matched_rules = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__dec_aw_valid = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__dec_aw_error = 1U;
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellout__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_aw_decode__idx_o = 0U;
    if (((0x80000000U <= ((vlSelf->__PVT__axi_intercon__DOT__masters_req[0x14U] 
                           << 0x19U) | (vlSelf->__PVT__axi_intercon__DOT__masters_req[0x13U] 
                                        >> 7U))) & 
         (0x8000c000U > ((vlSelf->__PVT__axi_intercon__DOT__masters_req[0x14U] 
                          << 0x19U) | (vlSelf->__PVT__axi_intercon__DOT__masters_req[0x13U] 
                                       >> 7U))))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_aw_decode__DOT__matched_rules = 1U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__dec_aw_valid = 1U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__dec_aw_error = 0U;
        vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellout__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_aw_decode__idx_o = 1U;
    }
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_ar_decode__DOT__matched_rules = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__dec_ar_valid = 0U;
    vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__dec_ar_error = 1U;
    vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellout__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_ar_decode__idx_o = 0U;
    if (((0x80000000U <= ((vlSelf->__PVT__axi_intercon__DOT__masters_req[0xfU] 
                           << 0xeU) | (vlSelf->__PVT__axi_intercon__DOT__masters_req[0xeU] 
                                       >> 0x12U))) 
         & (0x8000c000U > ((vlSelf->__PVT__axi_intercon__DOT__masters_req[0xfU] 
                            << 0xeU) | (vlSelf->__PVT__axi_intercon__DOT__masters_req[0xeU] 
                                        >> 0x12U))))) {
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_ar_decode__DOT__matched_rules = 1U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__dec_ar_valid = 1U;
        vlSelf->__PVT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__dec_ar_error = 0U;
        vlSelf->axi_intercon__DOT__axi_xbar__DOT____Vcellout__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_ar_decode__idx_o = 1U;
    }
}

VL_INLINE_OPT void Vtb_top_soc_top__Pz1_D1000_I4000___nba_sequent__TOP__tb_top__DUT__7(Vtb_top_soc_top__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+        Vtb_top_soc_top__Pz1_D1000_I4000___nba_sequent__TOP__tb_top__DUT__7\n"); );
    // Body
    if (vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD) {
        if (vlSelf->__PVT__debug_top_inst__DOT__dmi_rd_sync) {
            vlSelf->__PVT__debug_top_inst__DOT__dmi_di 
                = ((1U & (IData)((vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg 
                                  >> 0x28U))) ? 0U : 
                   ((1U & (IData)((vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg 
                                   >> 0x27U))) ? 0U
                     : ((1U & (IData)((vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg 
                                       >> 0x26U))) ? 
                        ((1U & (IData)((vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg 
                                        >> 0x25U)))
                          ? ((1U & (IData)((vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg 
                                            >> 0x24U)))
                              ? 0U : ((1U & (IData)(
                                                    (vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg 
                                                     >> 0x23U)))
                                       ? 0U : ((1U 
                                                & (IData)(
                                                          (vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg 
                                                           >> 0x22U)))
                                                ? 0U
                                                : (3U 
                                                   & vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__abstractauto))))
                          : ((1U & (IData)((vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg 
                                            >> 0x24U)))
                              ? ((1U & (IData)((vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg 
                                                >> 0x23U)))
                                  ? ((1U & (IData)(
                                                   (vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg 
                                                    >> 0x22U)))
                                      ? vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__command
                                      : (1U | (0x1700U 
                                               & vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__abstractcs)))
                                  : 0U) : ((1U & (IData)(
                                                         (vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg 
                                                          >> 0x23U)))
                                            ? 0U : 
                                           ((1U & (IData)(
                                                          (vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg 
                                                           >> 0x22U)))
                                             ? (0x82U 
                                                | (0xf0f00U 
                                                   & vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__dmstatus))
                                             : (0xd0000003U 
                                                & vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__dmcontrol)))))
                         : ((1U & (IData)((vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg 
                                           >> 0x25U)))
                             ? 0U : ((1U & (IData)(
                                                   (vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg 
                                                    >> 0x24U)))
                                      ? ((1U & (IData)(
                                                       (vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg 
                                                        >> 0x23U)))
                                          ? 0U : ((1U 
                                                   & (IData)(
                                                             (vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg 
                                                              >> 0x22U)))
                                                   ? vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__data1
                                                   : vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__data0))
                                      : 0U)))));
        }
        if ((((~ (vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__abstractcs 
                  >> 0xcU)) & (IData)(vlSelf->__PVT__debug_top_inst__DOT__dmi_wr_sync)) 
             & (0x6000000000ULL == (0x1fc00000000ULL 
                                    & vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg)))) {
            vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__abstractauto 
                = ((0xfffffffcU & vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__abstractauto) 
                   | (3U & (IData)((vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg 
                                    >> 2U))));
        }
        if ((2U & vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__dmcontrol)) {
            vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__dmstatus 
                = (0xc0000U | vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__dmstatus);
        } else if ((0x10000000U & vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__dmcontrol)) {
            vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__dmstatus 
                = (0xfff3ffffU & vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__dmstatus);
        }
        vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__dmstatus 
            = ((0xfffcffffU & vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__dmstatus) 
               | (0x30000U & ((- (IData)((2U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__u_core_dbg_fsm__DOT__pstate)))) 
                              << 0x10U)));
        vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__dmstatus 
            = ((0xfffff0ffU & vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__dmstatus) 
               | ((0xc00U & ((- (IData)((0U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__u_core_dbg_fsm__DOT__pstate)))) 
                             << 0xaU)) | (0x300U & 
                                          ((- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__core_halted))) 
                                           << 8U))));
        if ((((~ (vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__abstractcs 
                  >> 0xcU)) & (IData)(vlSelf->__PVT__debug_top_inst__DOT__dmi_wr_sync)) 
             & (0x1000000000ULL == (0x1fc00000000ULL 
                                    & vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg)))) {
            vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__data0 
                = (IData)((vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg 
                           >> 2U));
        } else if (vlSelf->__Vcellout__debug_top_inst__ar_en_o) {
            vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__data0 
                = (IData)(((0x1000U > (IData)(vlSelf->__PVT__dbg_ar_ad))
                            ? ((0x7b0U == (IData)(vlSelf->__PVT__dbg_ar_ad))
                                ? (0x40000000ULL | (QData)((IData)(
                                                                   (3U 
                                                                    | ((0x8000U 
                                                                        & ((IData)(
                                                                                (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__u_core_dbg_fsm__DOT__dcsr 
                                                                                >> 0xfU)) 
                                                                           << 0xfU)) 
                                                                       | ((0x3e00U 
                                                                           & ((IData)(
                                                                                (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__u_core_dbg_fsm__DOT__dcsr 
                                                                                >> 9U)) 
                                                                              << 9U)) 
                                                                          | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__u_core_dbg_fsm__DOT__debug_cause) 
                                                                              << 6U) 
                                                                             | ((0x10U 
                                                                                & ((IData)(
                                                                                (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__u_core_dbg_fsm__DOT__dcsr 
                                                                                >> 4U)) 
                                                                                << 4U)) 
                                                                                | (4U 
                                                                                & ((IData)(
                                                                                (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__u_core_dbg_fsm__DOT__dcsr 
                                                                                >> 2U)) 
                                                                                << 2U))))))))))
                                : ((0x7b1U == (IData)(vlSelf->__PVT__dbg_ar_ad))
                                    ? vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__u_core_dbg_fsm__DOT__dpc
                                    : vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__csr_rdata_mem))
                            : vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dbg_gpr_rdata));
        } else if (vlSelf->__Vcellinp__debug_top_inst__am_done_i) {
            vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__data0 
                = (IData)(vlSelf->__PVT__mem_rdata_mem);
        }
    } else {
        vlSelf->__PVT__debug_top_inst__DOT__dmi_di = 0U;
        vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__abstractauto 
            = (0xfffffffcU & vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__abstractauto);
        vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__dmstatus 
            = (0xfff0ffffU & vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__dmstatus);
        vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__dmstatus 
            = (0xfffff0ffU & vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__dmstatus);
        vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__data0 = 0U;
    }
    vlSelf->__PVT__debug_top_inst__DOT__dmi_rd_sync 
        = (IData)((2U == (6U & (IData)(vlSelf->__PVT__debug_top_inst__DOT__dmi_to_dm_sync_inst__DOT__rden))));
    vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__data1 
        = vlSelf->__Vdly__debug_top_inst__DOT__dm_inst__DOT__data1;
    vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__command 
        = vlSelf->__Vdly__debug_top_inst__DOT__dm_inst__DOT__command;
    if ((0U == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__pstate))) {
        vlSelf->__PVT__dbg_am_ad = 0U;
        vlSelf->__PVT__dbg_am_st = 0U;
        vlSelf->__Vcellout__debug_top_inst__am_do_o = 0U;
    } else if ((1U == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__pstate))) {
        vlSelf->__PVT__dbg_am_ad = vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__data1;
        vlSelf->__PVT__dbg_am_st = (7U & (vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__command 
                                          >> 0x14U));
        vlSelf->__Vcellout__debug_top_inst__am_do_o 
            = vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__data0;
    } else {
        vlSelf->__PVT__dbg_am_ad = 0U;
        vlSelf->__PVT__dbg_am_st = 0U;
        vlSelf->__Vcellout__debug_top_inst__am_do_o = 0U;
    }
    vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__aasize 
        = (7U & (vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__command 
                 >> 0x14U));
    vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__aapostincrement 
        = (1U & (vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__command 
                 >> 0x13U));
    vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__cmdtype 
        = (vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__command 
           >> 0x18U);
    vlSelf->__Vcellout__debug_top_inst__am_wr_o = (
                                                   (0U 
                                                    != (IData)(vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__pstate)) 
                                                   && ((1U 
                                                        == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__pstate)) 
                                                       && (1U 
                                                           & (vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__command 
                                                              >> 0x10U))));
    vlSelf->__Vcellout__debug_top_inst__am_en_o = (
                                                   (0U 
                                                    != (IData)(vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__pstate)) 
                                                   && ((1U 
                                                        == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__pstate)) 
                                                       && (2U 
                                                           == 
                                                           (vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__command 
                                                            >> 0x18U))));
    vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__abstractcs 
        = vlSelf->__Vdly__debug_top_inst__DOT__dm_inst__DOT__abstractcs;
}

extern const VlUnpacked<CData/*3:0*/, 32> Vtb_top__ConstPool__TABLE_hbed6915f_0;

VL_INLINE_OPT void Vtb_top_soc_top__Pz1_D1000_I4000___nba_sequent__TOP__tb_top__DUT__9(Vtb_top_soc_top__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+        Vtb_top_soc_top__Pz1_D1000_I4000___nba_sequent__TOP__tb_top__DUT__9\n"); );
    // Init
    CData/*4:0*/ __Vtableidx3;
    __Vtableidx3 = 0;
    // Body
    vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__idcode_reg 
        = vlSelf->__Vdly__debug_top_inst__DOT__dtm_inst__DOT__idcode_reg;
    vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dtmcs_reg 
        = vlSelf->__Vdly__debug_top_inst__DOT__dtm_inst__DOT__dtmcs_reg;
    if (vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD) {
        if ((0xfU == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__pstate))) {
            vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__bypass_reg = 0U;
            vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__instruction_reg_q = 1U;
        } else {
            if (((IData)(vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__bypass_sel) 
                 & (6U == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__pstate)))) {
                vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__bypass_reg = 0U;
            } else if (((IData)(vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__bypass_sel) 
                        & (2U == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__pstate)))) {
                vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__bypass_reg 
                    = vlSymsp->TOP__tb_top.__PVT__I_TDI_PAD;
            }
            if ((0xdU == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__pstate))) {
                vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__instruction_reg_q 
                    = vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__instruction_reg;
            }
        }
        vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__pstate 
            = vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__nstate;
    } else {
        vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__bypass_reg = 0U;
        vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__instruction_reg_q = 1U;
        vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__pstate = 0xfU;
    }
    vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__instruction_reg 
        = vlSelf->__Vdly__debug_top_inst__DOT__dtm_inst__DOT__instruction_reg;
    vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__bypass_sel 
        = ((0x1fU == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__instruction_reg_q)) 
           | (0U == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__instruction_reg_q)));
    __Vtableidx3 = (((IData)(vlSymsp->TOP__tb_top.__PVT__I_TMS_PAD) 
                     << 4U) | (IData)(vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__pstate));
    vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__nstate 
        = Vtb_top__ConstPool__TABLE_hbed6915f_0[__Vtableidx3];
}

VL_INLINE_OPT void Vtb_top_soc_top__Pz1_D1000_I4000___nba_sequent__TOP__tb_top__DUT__10(Vtb_top_soc_top__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+        Vtb_top_soc_top__Pz1_D1000_I4000___nba_sequent__TOP__tb_top__DUT__10\n"); );
    // Body
    if ((0U == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__pstate))) {
        vlSelf->__Vcellout__debug_top_inst__ar_do_o = 0U;
        vlSelf->__PVT__dbg_ar_ad = 0U;
    } else if ((1U == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__pstate))) {
        vlSelf->__Vcellout__debug_top_inst__ar_do_o 
            = vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__data0;
        vlSelf->__PVT__dbg_ar_ad = (0xffffU & vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__command);
    } else {
        vlSelf->__Vcellout__debug_top_inst__ar_do_o = 0U;
        vlSelf->__PVT__dbg_ar_ad = 0U;
    }
    vlSelf->__Vcellout__debug_top_inst__ar_wr_o = (
                                                   (0U 
                                                    != (IData)(vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__pstate)) 
                                                   && ((1U 
                                                        == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__pstate)) 
                                                       && (IData)(
                                                                  (0x30000U 
                                                                   == 
                                                                   (0x30000U 
                                                                    & vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__command)))));
    vlSelf->__Vcellout__debug_top_inst__ar_en_o = (
                                                   (0U 
                                                    != (IData)(vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__pstate)) 
                                                   && ((1U 
                                                        == (IData)(vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__pstate)) 
                                                       && (IData)(
                                                                  (0x20000U 
                                                                   == 
                                                                   (0xff020000U 
                                                                    & vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__command)))));
    if (vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD) {
        if (((IData)(vlSelf->__PVT__debug_top_inst__DOT__dmi_wr_sync) 
             & (0x4000000000ULL == (0x1fc00000000ULL 
                                    & vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg)))) {
            vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__dmcontrol 
                = ((0x3fffffffU & vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__dmcontrol) 
                   | ((IData)((vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg 
                               >> 0x20U)) << 0x1eU));
            vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__dmcontrol 
                = ((0xefffffffU & vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__dmcontrol) 
                   | (0x10000000U & ((IData)((vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg 
                                              >> 0x1eU)) 
                                     << 0x1cU)));
            vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__dmcontrol 
                = ((0xfffffffcU & vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__dmcontrol) 
                   | (3U & (IData)((vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg 
                                    >> 2U))));
        }
    } else {
        vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__dmcontrol 
            = (0x3fffffffU & vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__dmcontrol);
        vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__dmcontrol 
            = (0xefffffffU & vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__dmcontrol);
        vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__dmcontrol 
            = (0xfffffffcU & vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__dmcontrol);
    }
    vlSelf->__PVT__debug_top_inst__DOT__dmi_wr_sync 
        = (IData)((2U == (6U & (IData)(vlSelf->__PVT__debug_top_inst__DOT__dmi_to_dm_sync_inst__DOT__wren))));
}

VL_INLINE_OPT void Vtb_top_soc_top__Pz1_D1000_I4000___nba_comb__TOP__tb_top__DUT__9(Vtb_top_soc_top__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+        Vtb_top_soc_top__Pz1_D1000_I4000___nba_comb__TOP__tb_top__DUT__9\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__core_halted) {
        vlSelf->wishbone_master__DOT____Vcellinp__load_alignment_unit__fun3 
            = vlSelf->__PVT__dbg_am_st;
        vlSelf->wishbone_master__DOT__store_alignment_unit__DOT____Vcellinp__store_type_decoder__in_ 
            = (3U & (3U & (IData)(vlSelf->__PVT__dbg_am_st)));
    } else {
        vlSelf->wishbone_master__DOT____Vcellinp__load_alignment_unit__fun3 
            = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__mem_op_mem;
        vlSelf->wishbone_master__DOT__store_alignment_unit__DOT____Vcellinp__store_type_decoder__in_ 
            = (3U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__mem_op_mem));
    }
}

VL_INLINE_OPT void Vtb_top_soc_top__Pz1_D1000_I4000___nba_comb__TOP__tb_top__DUT__10(Vtb_top_soc_top__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+        Vtb_top_soc_top__Pz1_D1000_I4000___nba_comb__TOP__tb_top__DUT__10\n"); );
    // Body
    vlSelf->__PVT__ptc_top_inst__DOT__cntr_rst = (1U 
                                                  & ((~ (IData)(vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD)) 
                                                     | (vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__dmcontrol 
                                                        >> 1U)));
    vlSelf->__Vcellinp__rom_inst_reg__reset_n = ((~ 
                                                  (vlSelf->__PVT__debug_top_inst__DOT__dm_inst__DOT__dmcontrol 
                                                   >> 1U)) 
                                                 & (IData)(vlSymsp->TOP__tb_top.__PVT__RESET_N_PAD));
}

VL_INLINE_OPT void Vtb_top_soc_top__Pz1_D1000_I4000___nba_comb__TOP__tb_top__DUT__12(Vtb_top_soc_top__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+        Vtb_top_soc_top__Pz1_D1000_I4000___nba_comb__TOP__tb_top__DUT__12\n"); );
    // Body
    vlSelf->__PVT__wb_m2s_io_we = (1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__core_halted)
                                          ? (IData)(vlSelf->__Vcellout__debug_top_inst__am_wr_o)
                                          : (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_rw)));
    vlSelf->__PVT__i2c_master_inst__DOT__wb_wacc = 
        ((IData)(vlSelf->__PVT__wb_s2m_i2c_ack) & (IData)(vlSelf->__PVT__wb_m2s_io_we));
}

VL_INLINE_OPT void Vtb_top_soc_top__Pz1_D1000_I4000___nba_comb__TOP__tb_top__DUT__13(Vtb_top_soc_top__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+        Vtb_top_soc_top__Pz1_D1000_I4000___nba_comb__TOP__tb_top__DUT__13\n"); );
    // Init
    CData/*0:0*/ spi1__DOT____VdfgTmp_h05a03d49__0;
    spi1__DOT____VdfgTmp_h05a03d49__0 = 0;
    CData/*0:0*/ spi2__DOT____VdfgTmp_h05a03d49__0;
    spi2__DOT____VdfgTmp_h05a03d49__0 = 0;
    CData/*3:0*/ __Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__Vfuncout;
    __Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__Vfuncout = 0;
    SData/*10:0*/ __Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__in_;
    __Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__in_ = 0;
    // Body
    vlSelf->__PVT__wishbone_master__DOT__is_internal_mem 
        = (((0x80008000U <= (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellout__dmmu__PhysicalAddress)) 
            & (0x8000bfffU >= (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellout__dmmu__PhysicalAddress))) 
           | ((0x80000000U <= (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellout__dmmu__PhysicalAddress)) 
              & (0x80007fffU >= (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellout__dmmu__PhysicalAddress))));
    if (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__core_halted) {
        vlSelf->__PVT__wb_m2s_io_adr = vlSelf->__PVT__dbg_am_ad;
        vlSelf->__PVT__wb_m2s_io_cyc = (1U & (IData)(vlSelf->__Vcellout__debug_top_inst__am_en_o));
    } else {
        vlSelf->__PVT__wb_m2s_io_adr = (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellout__dmmu__PhysicalAddress);
        vlSelf->__PVT__wb_m2s_io_cyc = (1U & ((IData)(
                                                      (0U 
                                                       != (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_rw))) 
                                              & (~ (IData)(vlSelf->__PVT__wishbone_master__DOT__is_internal_mem))));
    }
    vlSelf->__PVT__wishbone_master__DOT__store_alignment_unit__DOT__wsel_temp 
        = (0xffU & ((((IData)(1U) << (7U & vlSelf->__PVT__wb_m2s_io_adr)) 
                     & (- (IData)((1U & ((IData)(1U) 
                                         << (IData)(vlSelf->wishbone_master__DOT__store_alignment_unit__DOT____Vcellinp__store_type_decoder__in_)))))) 
                    | ((((0x80U & (((IData)(1U) << 
                                    (3U & (vlSelf->__PVT__wb_m2s_io_adr 
                                           >> 1U))) 
                                   << 4U)) | ((0x60U 
                                               & (((IData)(1U) 
                                                   << 
                                                   (3U 
                                                    & (vlSelf->__PVT__wb_m2s_io_adr 
                                                       >> 1U))) 
                                                  << 3U)) 
                                              | ((0x18U 
                                                  & (((IData)(1U) 
                                                      << 
                                                      (3U 
                                                       & (vlSelf->__PVT__wb_m2s_io_adr 
                                                          >> 1U))) 
                                                     << 2U)) 
                                                 | ((6U 
                                                     & (((IData)(1U) 
                                                         << 
                                                         (3U 
                                                          & (vlSelf->__PVT__wb_m2s_io_adr 
                                                             >> 1U))) 
                                                        << 1U)) 
                                                    | (1U 
                                                       & ((IData)(1U) 
                                                          << 
                                                          (3U 
                                                           & (vlSelf->__PVT__wb_m2s_io_adr 
                                                              >> 1U)))))))) 
                        & (- (IData)((1U & (((IData)(1U) 
                                             << (IData)(vlSelf->wishbone_master__DOT__store_alignment_unit__DOT____Vcellinp__store_type_decoder__in_)) 
                                            >> 1U))))) 
                       | ((((0x80U & (((IData)(1U) 
                                       << (1U & (vlSelf->__PVT__wb_m2s_io_adr 
                                                 >> 2U))) 
                                      << 6U)) | ((0x40U 
                                                  & (((IData)(1U) 
                                                      << 
                                                      (1U 
                                                       & (vlSelf->__PVT__wb_m2s_io_adr 
                                                          >> 2U))) 
                                                     << 5U)) 
                                                 | ((0x20U 
                                                     & (((IData)(1U) 
                                                         << 
                                                         (1U 
                                                          & (vlSelf->__PVT__wb_m2s_io_adr 
                                                             >> 2U))) 
                                                        << 4U)) 
                                                    | ((0x18U 
                                                        & (((IData)(1U) 
                                                            << 
                                                            (1U 
                                                             & (vlSelf->__PVT__wb_m2s_io_adr 
                                                                >> 2U))) 
                                                           << 3U)) 
                                                       | (7U 
                                                          & (- (IData)(
                                                                       (1U 
                                                                        & ((IData)(1U) 
                                                                           << 
                                                                           (1U 
                                                                            & (vlSelf->__PVT__wb_m2s_io_adr 
                                                                               >> 2U))))))))))) 
                           & (- (IData)((1U & (((IData)(1U) 
                                                << (IData)(vlSelf->wishbone_master__DOT__store_alignment_unit__DOT____Vcellinp__store_type_decoder__in_)) 
                                               >> 2U))))) 
                          | (- (IData)((1U & (((IData)(1U) 
                                               << (IData)(vlSelf->wishbone_master__DOT__store_alignment_unit__DOT____Vcellinp__store_type_decoder__in_)) 
                                              >> 3U))))))));
    vlSelf->__Vcellout__ptc_top_inst__wb_dat_o = ((1U 
                                                   == 
                                                   (7U 
                                                    & (vlSelf->__PVT__wb_m2s_io_adr 
                                                       >> 2U)))
                                                   ? vlSelf->__PVT__ptc_top_inst__DOT__rptc_hrc
                                                   : 
                                                  ((2U 
                                                    == 
                                                    (7U 
                                                     & (vlSelf->__PVT__wb_m2s_io_adr 
                                                        >> 2U)))
                                                    ? vlSelf->__PVT__ptc_top_inst__DOT__rptc_lrc
                                                    : 
                                                   ((3U 
                                                     == 
                                                     (7U 
                                                      & (vlSelf->__PVT__wb_m2s_io_adr 
                                                         >> 2U)))
                                                     ? (IData)(vlSelf->__PVT__ptc_top_inst__DOT__rptc_ctrl)
                                                     : vlSelf->__PVT__ptc_top_inst__DOT__rptc_cntr)));
    vlSelf->__PVT__wb_intercon0__DOT__wb_mux_io__DOT__match 
        = (((0x20000200U == (0xffffff80U & vlSelf->__PVT__wb_m2s_io_adr)) 
            << 0xaU) | (((0x20000280U == (0xffffff80U 
                                          & vlSelf->__PVT__wb_m2s_io_adr)) 
                         << 9U) | (((0x80008000U == 
                                     (0xffffc000U & vlSelf->__PVT__wb_m2s_io_adr)) 
                                    << 8U) | (((0x80000000U 
                                                == 
                                                (0xffff8000U 
                                                 & vlSelf->__PVT__wb_m2s_io_adr)) 
                                               << 7U) 
                                              | (((0x20000100U 
                                                   == 
                                                   (0xffffff00U 
                                                    & vlSelf->__PVT__wb_m2s_io_adr)) 
                                                  << 6U) 
                                                 | (((0x20000300U 
                                                      == 
                                                      (0xffffff00U 
                                                       & vlSelf->__PVT__wb_m2s_io_adr)) 
                                                     << 5U) 
                                                    | (((0x20000000U 
                                                         == 
                                                         (0xffffff80U 
                                                          & vlSelf->__PVT__wb_m2s_io_adr)) 
                                                        << 4U) 
                                                       | (((0x20000080U 
                                                            == 
                                                            (0xffffff80U 
                                                             & vlSelf->__PVT__wb_m2s_io_adr)) 
                                                           << 3U) 
                                                          | (((0x20000c00U 
                                                               == 
                                                               (0xffffff00U 
                                                                & vlSelf->__PVT__wb_m2s_io_adr)) 
                                                              << 2U) 
                                                             | (((0x20000400U 
                                                                  == 
                                                                  (0xffffff00U 
                                                                   & vlSelf->__PVT__wb_m2s_io_adr)) 
                                                                 << 1U) 
                                                                | (0x21000000U 
                                                                   == 
                                                                   (0xff000000U 
                                                                    & vlSelf->__PVT__wb_m2s_io_adr))))))))))));
    vlSelf->__PVT__wb_m2s_io_sel = ((IData)(vlSelf->__PVT__wishbone_master__DOT__store_alignment_unit__DOT__wsel_temp) 
                                    & (- (IData)((1U 
                                                  & ((IData)(vlSelf->__Vcellout__debug_top_inst__am_wr_o) 
                                                     | (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_rw))))));
    __Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__in_ 
        = vlSelf->__PVT__wb_intercon0__DOT__wb_mux_io__DOT__match;
    __Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__Vfuncout = 0U;
    if ((0x400U & (IData)(__Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__in_))) {
        __Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__Vfuncout = 0xaU;
    }
    if ((0x200U & (IData)(__Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__in_))) {
        __Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__Vfuncout = 9U;
    }
    if ((0x100U & (IData)(__Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__in_))) {
        __Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__Vfuncout = 8U;
    }
    if ((0x80U & (IData)(__Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__in_))) {
        __Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__Vfuncout = 7U;
    }
    if ((0x40U & (IData)(__Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__in_))) {
        __Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__Vfuncout = 6U;
    }
    if ((0x20U & (IData)(__Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__in_))) {
        __Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__Vfuncout = 5U;
    }
    if ((0x10U & (IData)(__Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__in_))) {
        __Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__Vfuncout = 4U;
    }
    if ((8U & (IData)(__Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__in_))) {
        __Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__Vfuncout = 3U;
    }
    if ((4U & (IData)(__Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__in_))) {
        __Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__Vfuncout = 2U;
    }
    if ((2U & (IData)(__Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__in_))) {
        __Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__Vfuncout = 1U;
    }
    if ((1U & (IData)(__Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__in_))) {
        __Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__Vfuncout = 0U;
    }
    vlSelf->__PVT__wb_intercon0__DOT__wb_mux_io__DOT__slave_sel 
        = __Vfunc_wb_intercon0__DOT__wb_mux_io__DOT__ff1__0__Vfuncout;
    vlSelf->wb_intercon0__DOT____Vcellout__wb_mux_io__wbs_stb_o 
        = ((IData)(vlSelf->__PVT__wb_intercon0__DOT__wb_mux_io__DOT__match) 
           & (- (IData)((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__core_halted)
                                ? (IData)(vlSelf->__Vcellout__debug_top_inst__am_en_o)
                                : ((IData)((0U != (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__hptw_muxed_rw))) 
                                   & (~ (IData)(vlSelf->__PVT__wishbone_master__DOT__is_internal_mem))))))));
    vlSelf->__PVT__gpio_module__DOT__wb_acc = ((IData)(vlSelf->__PVT__wb_m2s_io_cyc) 
                                               & ((IData)(vlSelf->wb_intercon0__DOT____Vcellout__wb_mux_io__wbs_stb_o) 
                                                  >> 6U));
    vlSelf->__PVT__spi1__DOT__wb_acc = ((IData)(vlSelf->__PVT__wb_m2s_io_cyc) 
                                        & ((IData)(vlSelf->wb_intercon0__DOT____Vcellout__wb_mux_io__wbs_stb_o) 
                                           >> 0xaU));
    vlSelf->__PVT__spi2__DOT__wb_acc = ((IData)(vlSelf->__PVT__wb_m2s_io_cyc) 
                                        & ((IData)(vlSelf->wb_intercon0__DOT____Vcellout__wb_mux_io__wbs_stb_o) 
                                           >> 9U));
    vlSelf->ptc_top_inst__DOT____VdfgTmp_h61526ae5__0 
        = ((IData)(vlSelf->__PVT__wb_m2s_io_cyc) & 
           ((IData)(vlSelf->wb_intercon0__DOT____Vcellout__wb_mux_io__wbs_stb_o) 
            >> 1U));
    vlSelf->__PVT__plic_inst__DOT__wb_acc = ((IData)(vlSelf->__PVT__wb_m2s_io_cyc) 
                                             & (IData)(vlSelf->wb_intercon0__DOT____Vcellout__wb_mux_io__wbs_stb_o));
    vlSelf->__PVT__gpio_module__DOT__gpio_write = ((IData)(vlSelf->__PVT__gpio_module__DOT__wb_acc) 
                                                   & (IData)(vlSelf->__PVT__wb_m2s_io_we));
    vlSelf->__PVT__spi1__DOT__wb_wr = ((IData)(vlSelf->__PVT__spi1__DOT__wb_acc) 
                                       & (IData)(vlSelf->__PVT__wb_m2s_io_we));
    spi1__DOT____VdfgTmp_h05a03d49__0 = ((IData)(vlSelf->__PVT__spi1__DOT__wb_acc) 
                                         & (IData)(
                                                   ((8U 
                                                     == 
                                                     (0x1cU 
                                                      & vlSelf->__PVT__wb_m2s_io_adr)) 
                                                    & (IData)(vlSelf->__PVT__wb_s2m_spi_flash_ack))));
    vlSelf->__PVT__spi2__DOT__wb_wr = ((IData)(vlSelf->__PVT__spi2__DOT__wb_acc) 
                                       & (IData)(vlSelf->__PVT__wb_m2s_io_we));
    spi2__DOT____VdfgTmp_h05a03d49__0 = ((IData)(vlSelf->__PVT__spi2__DOT__wb_acc) 
                                         & (IData)(
                                                   ((8U 
                                                     == 
                                                     (0x1cU 
                                                      & vlSelf->__PVT__wb_m2s_io_adr)) 
                                                    & (IData)(vlSelf->__PVT__wb_s2m_spi_ack))));
    vlSelf->__PVT__wb_s2m_io_ack = (0U != ((((IData)(vlSelf->__PVT__wb_s2m_spi_flash_ack) 
                                             << 0xaU) 
                                            | (((IData)(vlSelf->__PVT__wb_s2m_spi_ack) 
                                                << 9U) 
                                               | (((IData)(vlSelf->__PVT__wb_s2m_imem_ack) 
                                                   << 7U) 
                                                  | (((IData)(vlSelf->__PVT__wb_s2m_gpio_ack) 
                                                      << 6U) 
                                                     | (((IData)(vlSelf->__PVT__wb_s2m_i2c_ack) 
                                                         << 5U) 
                                                        | (((IData)(vlSymsp->TOP__tb_top__DUT__uart16550_0.__PVT__wb_ack_o) 
                                                            << 4U) 
                                                           | (((IData)(vlSymsp->TOP__tb_top__DUT__uart16550_1.__PVT__wb_ack_o) 
                                                               << 3U) 
                                                              | ((0xfffffffcU 
                                                                  & (((IData)(vlSelf->__PVT__wb_m2s_io_cyc) 
                                                                      << 2U) 
                                                                     & (IData)(vlSelf->wb_intercon0__DOT____Vcellout__wb_mux_io__wbs_stb_o))) 
                                                                 | (((IData)(vlSelf->ptc_top_inst__DOT____VdfgTmp_h61526ae5__0) 
                                                                     << 1U) 
                                                                    | (IData)(vlSelf->__PVT__plic_inst__DOT__wb_acc)))))))))) 
                                           & (IData)(vlSelf->__PVT__wb_intercon0__DOT__wb_mux_io__DOT__match)));
    vlSelf->__PVT__plic_inst__DOT__wb_write = ((IData)(vlSelf->__PVT__plic_inst__DOT__wb_acc) 
                                               & (IData)(vlSelf->__PVT__wb_m2s_io_we));
    vlSelf->__PVT__plic_inst__DOT__wb_read = ((~ (IData)(vlSelf->__PVT__wb_m2s_io_we)) 
                                              & (IData)(vlSelf->__PVT__plic_inst__DOT__wb_acc));
    vlSelf->__PVT__spi1__DOT__wr_spsr = ((IData)(vlSelf->__PVT__spi1__DOT__wb_wr) 
                                         & (4U == (0x1cU 
                                                   & vlSelf->__PVT__wb_m2s_io_adr)));
    vlSelf->__PVT__spi1__DOT__wfwe = ((IData)(spi1__DOT____VdfgTmp_h05a03d49__0) 
                                      & (IData)(vlSelf->__PVT__wb_m2s_io_we));
    vlSelf->__PVT__spi1__DOT__rfre = ((~ (IData)(vlSelf->__PVT__wb_m2s_io_we)) 
                                      & (IData)(spi1__DOT____VdfgTmp_h05a03d49__0));
    vlSelf->__PVT__spi2__DOT__wr_spsr = ((IData)(vlSelf->__PVT__spi2__DOT__wb_wr) 
                                         & (4U == (0x1cU 
                                                   & vlSelf->__PVT__wb_m2s_io_adr)));
    vlSelf->__PVT__spi2__DOT__wfwe = ((IData)(spi2__DOT____VdfgTmp_h05a03d49__0) 
                                      & (IData)(vlSelf->__PVT__wb_m2s_io_we));
    vlSelf->__PVT__spi2__DOT__rfre = ((~ (IData)(vlSelf->__PVT__wb_m2s_io_we)) 
                                      & (IData)(spi2__DOT____VdfgTmp_h05a03d49__0));
    vlSelf->__Vcellinp__debug_top_inst__am_done_i = 
        ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__core_halted) 
         & ((IData)(vlSelf->__PVT__wb_s2m_io_ack) | (IData)(vlSelf->__PVT__wb_intercon0__DOT__wb_mux_io__DOT__wbm_err)));
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__claim_sig 
        = ((IData)(vlSelf->__PVT__plic_inst__DOT__wb_read) 
           & (0x200004U == (0xfffffcU & vlSelf->__PVT__wb_m2s_io_adr)));
}
