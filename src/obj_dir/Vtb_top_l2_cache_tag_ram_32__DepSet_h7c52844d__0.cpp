// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vtb_top.h for the primary calling header

#include "Vtb_top__pch.h"
#include "Vtb_top_l2_cache_tag_ram_32.h"

VL_INLINE_OPT void Vtb_top_l2_cache_tag_ram_32___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_tag0__1(Vtb_top_l2_cache_tag_ram_32* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                Vtb_top_l2_cache_tag_ram_32___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_tag0__1\n"); );
    // Body
    vlSelf->__PVT__data0_o = ((IData)(vlSelf->__PVT__data0_wr_q)
                               ? vlSelf->__PVT__data0_bypass_q
                               : vlSelf->__PVT__ram_read0_q);
}
