// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vtb_top.h for the primary calling header

#include "Vtb_top__pch.h"
#include "Vtb_top_tb_top.h"

VL_INLINE_OPT void Vtb_top_tb_top___nba_sequent__TOP__tb_top__1(Vtb_top_tb_top* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+      Vtb_top_tb_top___nba_sequent__TOP__tb_top__1\n"); );
    // Body
    vlSelf->__PVT__tracer_inst__DOT__i = 0U;
}

VL_INLINE_OPT void Vtb_top_tb_top___nba_sequent__TOP__tb_top__2(Vtb_top_tb_top* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+      Vtb_top_tb_top___nba_sequent__TOP__tb_top__2\n"); );
    // Body
    vlSelf->__PVT__tracer_inst__DOT__cycle = ((IData)(vlSelf->__PVT__RESET_N_PAD)
                                               ? ((IData)(1U) 
                                                  + vlSelf->__PVT__tracer_inst__DOT__cycle)
                                               : 0U);
}
