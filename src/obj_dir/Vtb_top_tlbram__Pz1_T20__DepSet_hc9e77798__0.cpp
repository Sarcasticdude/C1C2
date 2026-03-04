// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vtb_top.h for the primary calling header

#include "Vtb_top__pch.h"
#include "Vtb_top_tlbram__Pz1_T20.h"

VL_INLINE_OPT void Vtb_top_tlbram__Pz1_T20___act_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram__0(Vtb_top_tlbram__Pz1_T20* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vtb_top_tlbram__Pz1_T20___act_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram__0\n"); );
    // Body
    vlSelf->__PVT__PTEAccessBits = ((0xf00U & ((IData)(
                                                       (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
                                                        [0x1eU] 
                                                        >> 0x3cU)) 
                                               << 8U)) 
                                    | (0xffU & (IData)(
                                                       vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
                                                       [0x1eU])));
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[1U] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0U] | vlSelf->__PVT__RamRead[2U]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[2U] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [1U] | vlSelf->__PVT__RamRead[3U]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[3U] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [2U] | vlSelf->__PVT__RamRead[4U]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[4U] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [3U] | vlSelf->__PVT__RamRead[5U]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[5U] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [4U] | vlSelf->__PVT__RamRead[6U]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[6U] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [5U] | vlSelf->__PVT__RamRead[7U]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[7U] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [6U] | vlSelf->__PVT__RamRead[8U]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[8U] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [7U] | vlSelf->__PVT__RamRead[9U]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[9U] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [8U] | vlSelf->__PVT__RamRead[0xaU]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0xaU] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [9U] | vlSelf->__PVT__RamRead[0xbU]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0xbU] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0xaU] | vlSelf->__PVT__RamRead[0xcU]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0xcU] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0xbU] | vlSelf->__PVT__RamRead[0xdU]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0xdU] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0xcU] | vlSelf->__PVT__RamRead[0xeU]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0xeU] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0xdU] | vlSelf->__PVT__RamRead[0xfU]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0xfU] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0xeU] | vlSelf->__PVT__RamRead[0x10U]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0x10U] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0xfU] | vlSelf->__PVT__RamRead[0x11U]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0x11U] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0x10U] | vlSelf->__PVT__RamRead[0x12U]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0x12U] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0x11U] | vlSelf->__PVT__RamRead[0x13U]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0x13U] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0x12U] | vlSelf->__PVT__RamRead[0x14U]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0x14U] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0x13U] | vlSelf->__PVT__RamRead[0x15U]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0x15U] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0x14U] | vlSelf->__PVT__RamRead[0x16U]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0x16U] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0x15U] | vlSelf->__PVT__RamRead[0x17U]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0x17U] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0x16U] | vlSelf->__PVT__RamRead[0x18U]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0x18U] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0x17U] | vlSelf->__PVT__RamRead[0x19U]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0x19U] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0x18U] | vlSelf->__PVT__RamRead[0x1aU]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0x1aU] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0x19U] | vlSelf->__PVT__RamRead[0x1bU]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0x1bU] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0x1aU] | vlSelf->__PVT__RamRead[0x1cU]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0x1cU] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0x1bU] | vlSelf->__PVT__RamRead[0x1dU]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0x1dU] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0x1cU] | vlSelf->__PVT__RamRead[0x1eU]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0x1eU] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0x1dU] | vlSelf->__PVT__RamRead[0x1fU]);
}

VL_INLINE_OPT void Vtb_top_tlbram__Pz1_T20___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram__1(Vtb_top_tlbram__Pz1_T20* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vtb_top_tlbram__Pz1_T20___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram__1\n"); );
    // Body
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[1U] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0U] | vlSelf->__PVT__RamRead[2U]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[2U] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [1U] | vlSelf->__PVT__RamRead[3U]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[3U] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [2U] | vlSelf->__PVT__RamRead[4U]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[4U] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [3U] | vlSelf->__PVT__RamRead[5U]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[5U] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [4U] | vlSelf->__PVT__RamRead[6U]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[6U] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [5U] | vlSelf->__PVT__RamRead[7U]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[7U] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [6U] | vlSelf->__PVT__RamRead[8U]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[8U] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [7U] | vlSelf->__PVT__RamRead[9U]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[9U] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [8U] | vlSelf->__PVT__RamRead[0xaU]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0xaU] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [9U] | vlSelf->__PVT__RamRead[0xbU]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0xbU] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0xaU] | vlSelf->__PVT__RamRead[0xcU]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0xcU] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0xbU] | vlSelf->__PVT__RamRead[0xdU]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0xdU] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0xcU] | vlSelf->__PVT__RamRead[0xeU]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0xeU] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0xdU] | vlSelf->__PVT__RamRead[0xfU]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0xfU] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0xeU] | vlSelf->__PVT__RamRead[0x10U]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0x10U] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0xfU] | vlSelf->__PVT__RamRead[0x11U]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0x11U] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0x10U] | vlSelf->__PVT__RamRead[0x12U]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0x12U] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0x11U] | vlSelf->__PVT__RamRead[0x13U]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0x13U] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0x12U] | vlSelf->__PVT__RamRead[0x14U]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0x14U] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0x13U] | vlSelf->__PVT__RamRead[0x15U]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0x15U] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0x14U] | vlSelf->__PVT__RamRead[0x16U]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0x16U] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0x15U] | vlSelf->__PVT__RamRead[0x17U]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0x17U] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0x16U] | vlSelf->__PVT__RamRead[0x18U]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0x18U] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0x17U] | vlSelf->__PVT__RamRead[0x19U]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0x19U] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0x18U] | vlSelf->__PVT__RamRead[0x1aU]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0x1aU] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0x19U] | vlSelf->__PVT__RamRead[0x1bU]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0x1bU] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0x1aU] | vlSelf->__PVT__RamRead[0x1cU]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0x1cU] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0x1bU] | vlSelf->__PVT__RamRead[0x1dU]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0x1dU] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0x1cU] | vlSelf->__PVT__RamRead[0x1eU]);
    vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid[0x1eU] 
        = (vlSelf->__PVT__PTEOr__DOT__genblk1__DOT__mid
           [0x1dU] | vlSelf->__PVT__RamRead[0x1fU]);
}
