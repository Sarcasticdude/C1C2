// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vtb_top.h for the primary calling header

#include "Vtb_top__pch.h"
#include "Vtb_top_l2_cache_core_32_vipt.h"

VL_INLINE_OPT void Vtb_top_l2_cache_core_32_vipt___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__2(Vtb_top_l2_cache_core_32_vipt* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+              Vtb_top_l2_cache_core_32_vipt___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__2\n"); );
    // Body
    vlSelf->__PVT__data_wide_r[0U] = vlSelf->__PVT__data0_data_out_m_w[0U];
    vlSelf->__PVT__data_wide_r[1U] = vlSelf->__PVT__data0_data_out_m_w[1U];
    vlSelf->__PVT__data_wide_r[2U] = vlSelf->__PVT__data0_data_out_m_w[2U];
    vlSelf->__PVT__data_wide_r[3U] = vlSelf->__PVT__data0_data_out_m_w[3U];
    vlSelf->__PVT__data_wide_r[4U] = vlSelf->__PVT__data0_data_out_m_w[4U];
    vlSelf->__PVT__data_wide_r[5U] = vlSelf->__PVT__data0_data_out_m_w[5U];
    vlSelf->__PVT__data_wide_r[6U] = vlSelf->__PVT__data0_data_out_m_w[6U];
    vlSelf->__PVT__data_wide_r[7U] = vlSelf->__PVT__data0_data_out_m_w[7U];
    if (vlSelf->__PVT__tag0_hit_m_w) {
        vlSelf->__PVT__data_wide_r[0U] = vlSelf->__PVT__data0_data_out_m_w[0U];
        vlSelf->__PVT__data_wide_r[1U] = vlSelf->__PVT__data0_data_out_m_w[1U];
        vlSelf->__PVT__data_wide_r[2U] = vlSelf->__PVT__data0_data_out_m_w[2U];
        vlSelf->__PVT__data_wide_r[3U] = vlSelf->__PVT__data0_data_out_m_w[3U];
        vlSelf->__PVT__data_wide_r[4U] = vlSelf->__PVT__data0_data_out_m_w[4U];
        vlSelf->__PVT__data_wide_r[5U] = vlSelf->__PVT__data0_data_out_m_w[5U];
        vlSelf->__PVT__data_wide_r[6U] = vlSelf->__PVT__data0_data_out_m_w[6U];
        vlSelf->__PVT__data_wide_r[7U] = vlSelf->__PVT__data0_data_out_m_w[7U];
    } else if (vlSelf->__PVT__tag1_hit_m_w) {
        vlSelf->__PVT__data_wide_r[0U] = vlSelf->__PVT__data1_data_out_m_w[0U];
        vlSelf->__PVT__data_wide_r[1U] = vlSelf->__PVT__data1_data_out_m_w[1U];
        vlSelf->__PVT__data_wide_r[2U] = vlSelf->__PVT__data1_data_out_m_w[2U];
        vlSelf->__PVT__data_wide_r[3U] = vlSelf->__PVT__data1_data_out_m_w[3U];
        vlSelf->__PVT__data_wide_r[4U] = vlSelf->__PVT__data1_data_out_m_w[4U];
        vlSelf->__PVT__data_wide_r[5U] = vlSelf->__PVT__data1_data_out_m_w[5U];
        vlSelf->__PVT__data_wide_r[6U] = vlSelf->__PVT__data1_data_out_m_w[6U];
        vlSelf->__PVT__data_wide_r[7U] = vlSelf->__PVT__data1_data_out_m_w[7U];
    } else if (vlSelf->__PVT__tag2_hit_m_w) {
        vlSelf->__PVT__data_wide_r[0U] = vlSelf->__PVT__data2_data_out_m_w[0U];
        vlSelf->__PVT__data_wide_r[1U] = vlSelf->__PVT__data2_data_out_m_w[1U];
        vlSelf->__PVT__data_wide_r[2U] = vlSelf->__PVT__data2_data_out_m_w[2U];
        vlSelf->__PVT__data_wide_r[3U] = vlSelf->__PVT__data2_data_out_m_w[3U];
        vlSelf->__PVT__data_wide_r[4U] = vlSelf->__PVT__data2_data_out_m_w[4U];
        vlSelf->__PVT__data_wide_r[5U] = vlSelf->__PVT__data2_data_out_m_w[5U];
        vlSelf->__PVT__data_wide_r[6U] = vlSelf->__PVT__data2_data_out_m_w[6U];
        vlSelf->__PVT__data_wide_r[7U] = vlSelf->__PVT__data2_data_out_m_w[7U];
    } else if (vlSelf->__PVT__tag3_hit_m_w) {
        vlSelf->__PVT__data_wide_r[0U] = vlSelf->__PVT__data3_data_out_m_w[0U];
        vlSelf->__PVT__data_wide_r[1U] = vlSelf->__PVT__data3_data_out_m_w[1U];
        vlSelf->__PVT__data_wide_r[2U] = vlSelf->__PVT__data3_data_out_m_w[2U];
        vlSelf->__PVT__data_wide_r[3U] = vlSelf->__PVT__data3_data_out_m_w[3U];
        vlSelf->__PVT__data_wide_r[4U] = vlSelf->__PVT__data3_data_out_m_w[4U];
        vlSelf->__PVT__data_wide_r[5U] = vlSelf->__PVT__data3_data_out_m_w[5U];
        vlSelf->__PVT__data_wide_r[6U] = vlSelf->__PVT__data3_data_out_m_w[6U];
        vlSelf->__PVT__data_wide_r[7U] = vlSelf->__PVT__data3_data_out_m_w[7U];
    }
    vlSelf->__PVT__data_r = ((4U & (IData)(vlSelf->__PVT__data_sel_q))
                              ? ((2U & (IData)(vlSelf->__PVT__data_sel_q))
                                  ? ((1U & (IData)(vlSelf->__PVT__data_sel_q))
                                      ? vlSelf->__PVT__data_wide_r[7U]
                                      : vlSelf->__PVT__data_wide_r[6U])
                                  : ((1U & (IData)(vlSelf->__PVT__data_sel_q))
                                      ? vlSelf->__PVT__data_wide_r[5U]
                                      : vlSelf->__PVT__data_wide_r[4U]))
                              : ((2U & (IData)(vlSelf->__PVT__data_sel_q))
                                  ? ((1U & (IData)(vlSelf->__PVT__data_sel_q))
                                      ? vlSelf->__PVT__data_wide_r[3U]
                                      : vlSelf->__PVT__data_wide_r[2U])
                                  : ((1U & (IData)(vlSelf->__PVT__data_sel_q))
                                      ? vlSelf->__PVT__data_wide_r[1U]
                                      : vlSelf->__PVT__data_wide_r[0U])));
    vlSelf->__PVT__inport_ack_r = 0U;
    if ((3U == (IData)(vlSelf->__PVT__state_q))) {
        if ((((IData)(vlSelf->__PVT__inport_rd_m_q) 
              | (0U != (IData)(vlSelf->__PVT__inport_wr_m_q))) 
             & (IData)(vlSelf->__PVT__tag_hit_any_m_w))) {
            vlSelf->__PVT__inport_ack_r = 1U;
        }
    }
}
