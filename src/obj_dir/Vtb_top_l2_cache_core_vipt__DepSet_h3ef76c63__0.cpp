// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vtb_top.h for the primary calling header

#include "Vtb_top__pch.h"
#include "Vtb_top_l2_cache_core_vipt.h"

VL_INLINE_OPT void Vtb_top_l2_cache_core_vipt___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__2(Vtb_top_l2_cache_core_vipt* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                Vtb_top_l2_cache_core_vipt___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__2\n"); );
    // Body
    vlSelf->__PVT__inport_ack_r = 0U;
    if ((3U == (IData)(vlSelf->__PVT__state_q))) {
        if ((((IData)(vlSelf->__PVT__inport_rd_m_q) 
              | (0U != (IData)(vlSelf->__PVT__inport_wr_m_q))) 
             & (IData)(vlSelf->__PVT__tag_hit_any_m_w))) {
            vlSelf->__PVT__inport_ack_r = 1U;
        }
    }
}
