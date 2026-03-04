// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vtb_top.h for the primary calling header

#include "Vtb_top__pch.h"
#include "Vtb_top_tlbcamline__Pz1_K34_S9.h"

VL_ATTR_COLD void Vtb_top_tlbcamline__Pz1_K34_S9___ctor_var_reset(Vtb_top_tlbcamline__Pz1_K34_S9* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                    Vtb_top_tlbcamline__Pz1_K34_S9___ctor_var_reset\n"); );
    // Body
    vlSelf->__PVT__clk = VL_RAND_RESET_I(1);
    vlSelf->__PVT__reset = VL_RAND_RESET_I(1);
    vlSelf->__PVT__VPN = VL_RAND_RESET_Q(36);
    vlSelf->__PVT__SATP_ASID = VL_RAND_RESET_I(16);
    vlSelf->__PVT__SV39Mode = VL_RAND_RESET_I(1);
    vlSelf->__PVT__WriteEnable = VL_RAND_RESET_I(1);
    vlSelf->__PVT__PTE_G = VL_RAND_RESET_I(1);
    vlSelf->__PVT__PTE_NAPOT = VL_RAND_RESET_I(1);
    vlSelf->__PVT__PageTypeWriteVal = VL_RAND_RESET_I(2);
    vlSelf->__PVT__TLBFlush = VL_RAND_RESET_I(1);
    vlSelf->__PVT__PageTypeRead = VL_RAND_RESET_I(2);
    vlSelf->__PVT__Match = VL_RAND_RESET_I(1);
    vlSelf->__PVT__Valid = VL_RAND_RESET_I(1);
    vlSelf->__PVT__Key = VL_RAND_RESET_Q(52);
    vlSelf->__PVT__PageType = VL_RAND_RESET_I(2);
}
