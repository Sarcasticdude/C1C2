// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vtb_top.h for the primary calling header

#include "Vtb_top__pch.h"
#include "Vtb_top_l2_cache_data_ram.h"

VL_ATTR_COLD void Vtb_top_l2_cache_data_ram___ctor_var_reset(Vtb_top_l2_cache_data_ram* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vtb_top_l2_cache_data_ram___ctor_var_reset\n"); );
    // Body
    vlSelf->__PVT__clk0_i = VL_RAND_RESET_I(1);
    vlSelf->__PVT__rst0_i = VL_RAND_RESET_I(1);
    vlSelf->__PVT__addr0_i = VL_RAND_RESET_I(11);
    vlSelf->__PVT__data0_i = VL_RAND_RESET_Q(64);
    vlSelf->__PVT__wr0_i = VL_RAND_RESET_I(8);
    vlSelf->__PVT__clk1_i = VL_RAND_RESET_I(1);
    vlSelf->__PVT__rst1_i = VL_RAND_RESET_I(1);
    vlSelf->__PVT__addr1_i = VL_RAND_RESET_I(11);
    vlSelf->__PVT__data1_i = VL_RAND_RESET_Q(64);
    vlSelf->__PVT__wr1_i = VL_RAND_RESET_I(8);
    vlSelf->__PVT__data0_o = VL_RAND_RESET_Q(64);
    vlSelf->__PVT__data1_o = VL_RAND_RESET_Q(64);
    for (int __Vi0 = 0; __Vi0 < 2048; ++__Vi0) {
        vlSelf->ram[__Vi0] = VL_RAND_RESET_Q(64);
    }
    vlSelf->__PVT__ram_read0_q = VL_RAND_RESET_Q(64);
    vlSelf->__PVT__ram_read1_q = VL_RAND_RESET_Q(64);
}
