// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vtb_top.h for the primary calling header

#include "Vtb_top__pch.h"
#include "Vtb_top_soc_top__Pz1_D1000_I4000.h"

VL_INLINE_OPT void Vtb_top_soc_top__Pz1_D1000_I4000___eval_initial__TOP__tb_top__DUT(Vtb_top_soc_top__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+        Vtb_top_soc_top__Pz1_D1000_I4000___eval_initial__TOP__tb_top__DUT\n"); );
    // Body
    vlSelf->__PVT__axi_intercon__DOT__masters_req[2U] 
        = (0x7fU & vlSelf->__PVT__axi_intercon__DOT__masters_req[2U]);
    vlSelf->__PVT__axi_intercon__DOT__masters_req[3U] = 0U;
    vlSelf->__PVT__axi_intercon__DOT__masters_req[4U] 
        = (0xfffe0000U & vlSelf->__PVT__axi_intercon__DOT__masters_req[4U]);
    vlSelf->__PVT__axi_intercon__DOT__masters_req[0xdU] 
        = (0x1fffffU & vlSelf->__PVT__axi_intercon__DOT__masters_req[0xdU]);
    vlSelf->__PVT__axi_intercon__DOT__masters_req[0xeU] = 0U;
    vlSelf->__PVT__axi_intercon__DOT__masters_req[0xfU] 
        = (0x400000U | (0xff000000U & vlSelf->__PVT__axi_intercon__DOT__masters_req[0xfU]));
    vlSelf->__PVT__axi_intercon__DOT__masters_req[0xfU] 
        = (0x1ffffffU & vlSelf->__PVT__axi_intercon__DOT__masters_req[0xfU]);
    vlSelf->__PVT__axi_intercon__DOT__masters_req[0x10U] = 0U;
    vlSelf->__PVT__axi_intercon__DOT__masters_req[0x11U] = 0U;
    vlSelf->__PVT__axi_intercon__DOT__masters_req[0x12U] 
        = (0xfffffff8U & vlSelf->__PVT__axi_intercon__DOT__masters_req[0x12U]);
    vlSelf->__PVT__axi_intercon__DOT__masters_req[0x12U] 
        = (0xfU & vlSelf->__PVT__axi_intercon__DOT__masters_req[0x12U]);
    vlSelf->__PVT__axi_intercon__DOT__masters_req[0x13U] = 0U;
    vlSelf->__PVT__axi_intercon__DOT__masters_req[0x14U] = 0U;
    vlSelf->__PVT__axi_intercon__DOT__slaves_resp[0U] 
        = (0xeU | (1U & vlSelf->__PVT__axi_intercon__DOT__slaves_resp[0U]));
    vlSelf->__PVT__axi_intercon__DOT__slaves_resp[1U] = 0U;
    vlSelf->__PVT__axi_intercon__DOT__slaves_resp[2U] 
        = (0xfffff800U & vlSelf->__PVT__axi_intercon__DOT__slaves_resp[2U]);
    vlSelf->__PVT__axi_intercon__DOT__slaves_resp[2U] 
        = (0xe03000U | (0xff000fffU & vlSelf->__PVT__axi_intercon__DOT__slaves_resp[2U]));
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_priority[0U] = 0U;
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_id[0U] = 0U;
    VL_READMEM_N(true, 32, 256, 0, std::string{"rom.mem"}
                 ,  &(vlSelf->__PVT__rom_instance__DOT__rom)
                 , 0, ~0ULL);
}

VL_INLINE_OPT void Vtb_top_soc_top__Pz1_D1000_I4000___act_sequent__TOP__tb_top__DUT__1(Vtb_top_soc_top__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+        Vtb_top_soc_top__Pz1_D1000_I4000___act_sequent__TOP__tb_top__DUT__1\n"); );
    // Body
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_o[1U] 
        = (vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_i
           [1U] > vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_priority
           [0U]);
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_o[2U] 
        = (vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_i
           [2U] > vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_priority
           [1U]);
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_o[3U] 
        = (vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_i
           [3U] > vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_priority
           [2U]);
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_o[4U] 
        = (vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_i
           [4U] > vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_priority
           [3U]);
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_o[5U] 
        = (vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_i
           [5U] > vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_priority
           [4U]);
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_o[6U] 
        = (vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_i
           [6U] > vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_priority
           [5U]);
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_o[7U] 
        = (vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_i
           [7U] > vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_priority
           [6U]);
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_priority[1U] 
        = (vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_o
           [1U] ? vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_and_o
           [1U] : vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_priority
           [0U]);
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_priority[2U] 
        = (vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_o
           [2U] ? vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_and_o
           [2U] : vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_priority
           [1U]);
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_priority[3U] 
        = (vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_o
           [3U] ? vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_and_o
           [3U] : vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_priority
           [2U]);
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_priority[4U] 
        = (vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_o
           [4U] ? vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_and_o
           [4U] : vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_priority
           [3U]);
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_priority[5U] 
        = (vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_o
           [5U] ? vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_and_o
           [5U] : vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_priority
           [4U]);
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_priority[6U] 
        = (vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_o
           [6U] ? vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_and_o
           [6U] : vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_priority
           [5U]);
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_priority[7U] 
        = (vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_o
           [7U] ? vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_and_o
           [7U] : vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_priority
           [6U]);
}

VL_INLINE_OPT void Vtb_top_soc_top__Pz1_D1000_I4000___act_comb__TOP__tb_top__DUT__0(Vtb_top_soc_top__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+        Vtb_top_soc_top__Pz1_D1000_I4000___act_comb__TOP__tb_top__DUT__0\n"); );
    // Body
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_id[1U] 
        = (vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_o
           [1U] ? 1U : (7U & vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_id
                        [0U]));
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_id[2U] 
        = (vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_o
           [2U] ? 2U : (7U & vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_id
                        [1U]));
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_id[3U] 
        = (vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_o
           [3U] ? 3U : (7U & vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_id
                        [2U]));
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_id[4U] 
        = (vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_o
           [4U] ? 4U : (7U & vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_id
                        [3U]));
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_id[5U] 
        = (vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_o
           [5U] ? 5U : (7U & vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_id
                        [4U]));
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_id[6U] 
        = (vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_o
           [6U] ? 6U : (7U & vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_id
                        [5U]));
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_id[7U] 
        = (vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_comparator_o
           [7U] ? 7U : (7U & vlSelf->__PVT__plic_inst__DOT__core_i__DOT__gateway_id
                        [6U]));
}

extern const VlUnpacked<CData/*0:0*/, 64> Vtb_top__ConstPool__TABLE_he28595f8_0;
extern const VlUnpacked<CData/*1:0*/, 64> Vtb_top__ConstPool__TABLE_hbe2502f5_0;
extern const VlUnpacked<CData/*1:0*/, 64> Vtb_top__ConstPool__TABLE_h97f972b4_0;
extern const VlUnpacked<CData/*1:0*/, 64> Vtb_top__ConstPool__TABLE_h02b03b54_0;
extern const VlUnpacked<CData/*1:0*/, 64> Vtb_top__ConstPool__TABLE_h35db5b2c_0;
extern const VlUnpacked<CData/*1:0*/, 64> Vtb_top__ConstPool__TABLE_hfaa0c5f4_0;
extern const VlUnpacked<CData/*1:0*/, 64> Vtb_top__ConstPool__TABLE_h6d619583_0;
extern const VlUnpacked<CData/*1:0*/, 64> Vtb_top__ConstPool__TABLE_haa7dae2e_0;

VL_INLINE_OPT void Vtb_top_soc_top__Pz1_D1000_I4000___act_comb__TOP__tb_top__DUT__4(Vtb_top_soc_top__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+        Vtb_top_soc_top__Pz1_D1000_I4000___act_comb__TOP__tb_top__DUT__4\n"); );
    // Init
    CData/*5:0*/ __Vtableidx4;
    __Vtableidx4 = 0;
    CData/*5:0*/ __Vtableidx5;
    __Vtableidx5 = 0;
    CData/*5:0*/ __Vtableidx6;
    __Vtableidx6 = 0;
    CData/*5:0*/ __Vtableidx7;
    __Vtableidx7 = 0;
    CData/*5:0*/ __Vtableidx8;
    __Vtableidx8 = 0;
    CData/*5:0*/ __Vtableidx9;
    __Vtableidx9 = 0;
    CData/*5:0*/ __Vtableidx10;
    __Vtableidx10 = 0;
    // Body
    vlSelf->__PVT__wb_m2s_io_dat = (vlSelf->__PVT__wb_m2s_io_dat 
                                    << (0x3fU & ((VL_SHIFTL_III(6,6,32, 
                                                                (7U 
                                                                 & vlSelf->__PVT__wb_m2s_io_adr), 3U) 
                                                  & (- (IData)(
                                                               (1U 
                                                                & ((IData)(1U) 
                                                                   << (IData)(vlSelf->wishbone_master__DOT__store_alignment_unit__DOT____Vcellinp__store_type_decoder__in_)))))) 
                                                 | ((VL_SHIFTL_III(6,6,32, 
                                                                   (3U 
                                                                    & (vlSelf->__PVT__wb_m2s_io_adr 
                                                                       >> 1U)), 4U) 
                                                     & (- (IData)(
                                                                  (1U 
                                                                   & (((IData)(1U) 
                                                                       << (IData)(vlSelf->wishbone_master__DOT__store_alignment_unit__DOT____Vcellinp__store_type_decoder__in_)) 
                                                                      >> 1U))))) 
                                                    | (VL_SHIFTL_III(6,6,32, 
                                                                     (1U 
                                                                      & (vlSelf->__PVT__wb_m2s_io_adr 
                                                                         >> 2U)), 5U) 
                                                       & (- (IData)(
                                                                    (1U 
                                                                     & (((IData)(1U) 
                                                                         << (IData)(vlSelf->wishbone_master__DOT__store_alignment_unit__DOT____Vcellinp__store_type_decoder__in_)) 
                                                                        >> 2U)))))))));
    vlSelf->__PVT__plic_inst__DOT__core_i__DOT__complete_id 
        = (((1U & (~ ((IData)(vlSelf->__PVT__plic_inst__DOT__wb_read) 
                      & (0x200004U == (0xfffffcU & vlSelf->__PVT__wb_m2s_io_adr))))) 
            && ((IData)(vlSelf->__PVT__plic_inst__DOT__wb_write) 
                & (0x200004U == (0xfffffcU & vlSelf->__PVT__wb_m2s_io_adr))))
            ? (7U & (IData)(vlSelf->__PVT__wb_m2s_io_dat))
            : 0U);
    __Vtableidx4 = (((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__complete_id) 
                     << 3U) | (((IData)(vlSelf->__PVT__plic_inst__DOT__gw__BRA__1__KET____DOT__gateway_i__DOT__sync_int_2) 
                                << 2U) | (IData)(vlSelf->__PVT__plic_inst__DOT__gw__BRA__1__KET____DOT__gateway_i__DOT__state)));
    vlSelf->plic_inst__DOT____Vcellout__gw__BRA__1__KET____DOT__gateway_i__pending_to_plic 
        = Vtb_top__ConstPool__TABLE_he28595f8_0[__Vtableidx4];
    vlSelf->__PVT__plic_inst__DOT__gw__BRA__1__KET____DOT__gateway_i__DOT__next_state 
        = Vtb_top__ConstPool__TABLE_hbe2502f5_0[__Vtableidx4];
    __Vtableidx5 = (((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__complete_id) 
                     << 3U) | (((IData)(vlSelf->__PVT__plic_inst__DOT__gw__BRA__2__KET____DOT__gateway_i__DOT__sync_int_2) 
                                << 2U) | (IData)(vlSelf->__PVT__plic_inst__DOT__gw__BRA__2__KET____DOT__gateway_i__DOT__state)));
    vlSelf->plic_inst__DOT____Vcellout__gw__BRA__2__KET____DOT__gateway_i__pending_to_plic 
        = Vtb_top__ConstPool__TABLE_he28595f8_0[__Vtableidx5];
    vlSelf->__PVT__plic_inst__DOT__gw__BRA__2__KET____DOT__gateway_i__DOT__next_state 
        = Vtb_top__ConstPool__TABLE_h97f972b4_0[__Vtableidx5];
    __Vtableidx6 = (((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__complete_id) 
                     << 3U) | (((IData)(vlSelf->__PVT__plic_inst__DOT__gw__BRA__3__KET____DOT__gateway_i__DOT__sync_int_2) 
                                << 2U) | (IData)(vlSelf->__PVT__plic_inst__DOT__gw__BRA__3__KET____DOT__gateway_i__DOT__state)));
    vlSelf->plic_inst__DOT____Vcellout__gw__BRA__3__KET____DOT__gateway_i__pending_to_plic 
        = Vtb_top__ConstPool__TABLE_he28595f8_0[__Vtableidx6];
    vlSelf->__PVT__plic_inst__DOT__gw__BRA__3__KET____DOT__gateway_i__DOT__next_state 
        = Vtb_top__ConstPool__TABLE_h02b03b54_0[__Vtableidx6];
    __Vtableidx7 = (((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__complete_id) 
                     << 3U) | (((IData)(vlSelf->__PVT__plic_inst__DOT__gw__BRA__4__KET____DOT__gateway_i__DOT__sync_int_2) 
                                << 2U) | (IData)(vlSelf->__PVT__plic_inst__DOT__gw__BRA__4__KET____DOT__gateway_i__DOT__state)));
    vlSelf->plic_inst__DOT____Vcellout__gw__BRA__4__KET____DOT__gateway_i__pending_to_plic 
        = Vtb_top__ConstPool__TABLE_he28595f8_0[__Vtableidx7];
    vlSelf->__PVT__plic_inst__DOT__gw__BRA__4__KET____DOT__gateway_i__DOT__next_state 
        = Vtb_top__ConstPool__TABLE_h35db5b2c_0[__Vtableidx7];
    __Vtableidx8 = (((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__complete_id) 
                     << 3U) | (((IData)(vlSelf->__PVT__plic_inst__DOT__gw__BRA__5__KET____DOT__gateway_i__DOT__sync_int_2) 
                                << 2U) | (IData)(vlSelf->__PVT__plic_inst__DOT__gw__BRA__5__KET____DOT__gateway_i__DOT__state)));
    vlSelf->plic_inst__DOT____Vcellout__gw__BRA__5__KET____DOT__gateway_i__pending_to_plic 
        = Vtb_top__ConstPool__TABLE_he28595f8_0[__Vtableidx8];
    vlSelf->__PVT__plic_inst__DOT__gw__BRA__5__KET____DOT__gateway_i__DOT__next_state 
        = Vtb_top__ConstPool__TABLE_hfaa0c5f4_0[__Vtableidx8];
    __Vtableidx9 = (((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__complete_id) 
                     << 3U) | (((IData)(vlSelf->__PVT__plic_inst__DOT__gw__BRA__6__KET____DOT__gateway_i__DOT__sync_int_2) 
                                << 2U) | (IData)(vlSelf->__PVT__plic_inst__DOT__gw__BRA__6__KET____DOT__gateway_i__DOT__state)));
    vlSelf->plic_inst__DOT____Vcellout__gw__BRA__6__KET____DOT__gateway_i__pending_to_plic 
        = Vtb_top__ConstPool__TABLE_he28595f8_0[__Vtableidx9];
    vlSelf->__PVT__plic_inst__DOT__gw__BRA__6__KET____DOT__gateway_i__DOT__next_state 
        = Vtb_top__ConstPool__TABLE_h6d619583_0[__Vtableidx9];
    __Vtableidx10 = (((IData)(vlSelf->__PVT__plic_inst__DOT__core_i__DOT__complete_id) 
                      << 3U) | (((IData)(vlSelf->__PVT__plic_inst__DOT__gw__BRA__7__KET____DOT__gateway_i__DOT__sync_int_2) 
                                 << 2U) | (IData)(vlSelf->__PVT__plic_inst__DOT__gw__BRA__7__KET____DOT__gateway_i__DOT__state)));
    vlSelf->plic_inst__DOT____Vcellout__gw__BRA__7__KET____DOT__gateway_i__pending_to_plic 
        = Vtb_top__ConstPool__TABLE_he28595f8_0[__Vtableidx10];
    vlSelf->__PVT__plic_inst__DOT__gw__BRA__7__KET____DOT__gateway_i__DOT__next_state 
        = Vtb_top__ConstPool__TABLE_haa7dae2e_0[__Vtableidx10];
    vlSelf->__PVT__plic_inst__DOT__gateway_pending 
        = (((IData)(vlSelf->plic_inst__DOT____Vcellout__gw__BRA__7__KET____DOT__gateway_i__pending_to_plic) 
            << 6U) | (((IData)(vlSelf->plic_inst__DOT____Vcellout__gw__BRA__6__KET____DOT__gateway_i__pending_to_plic) 
                       << 5U) | (((IData)(vlSelf->plic_inst__DOT____Vcellout__gw__BRA__5__KET____DOT__gateway_i__pending_to_plic) 
                                  << 4U) | (((IData)(vlSelf->plic_inst__DOT____Vcellout__gw__BRA__4__KET____DOT__gateway_i__pending_to_plic) 
                                             << 3U) 
                                            | (((IData)(vlSelf->plic_inst__DOT____Vcellout__gw__BRA__3__KET____DOT__gateway_i__pending_to_plic) 
                                                << 2U) 
                                               | (((IData)(vlSelf->plic_inst__DOT____Vcellout__gw__BRA__2__KET____DOT__gateway_i__pending_to_plic) 
                                                   << 1U) 
                                                  | (IData)(vlSelf->plic_inst__DOT____Vcellout__gw__BRA__1__KET____DOT__gateway_i__pending_to_plic)))))));
}

VL_INLINE_OPT void Vtb_top_soc_top__Pz1_D1000_I4000___nba_sequent__TOP__tb_top__DUT__8(Vtb_top_soc_top__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+        Vtb_top_soc_top__Pz1_D1000_I4000___nba_sequent__TOP__tb_top__DUT__8\n"); );
    // Body
    vlSelf->__PVT__timer_irq = ((((QData)((IData)(vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtime_hi)) 
                                  << 0x20U) | (QData)((IData)(vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtime_lo))) 
                                >= (((QData)((IData)(vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtimecmp_hi)) 
                                     << 0x20U) | (QData)((IData)(vlSelf->__PVT__clint_inst__DOT__clint_inst__DOT__mtimecmp_lo))));
    vlSelf->__PVT__wb_intercon0__DOT__wb_mux_io__DOT__wbm_err 
        = ((~ (IData)(vlSelf->__PVT__ptc_top_inst__DOT__cntr_rst)) 
           & ((IData)(vlSelf->__PVT__wb_m2s_io_cyc) 
              & (~ (IData)((0U != (IData)(vlSelf->__PVT__wb_intercon0__DOT__wb_mux_io__DOT__match))))));
}

VL_INLINE_OPT void Vtb_top_soc_top__Pz1_D1000_I4000___nba_comb__TOP__tb_top__DUT__2(Vtb_top_soc_top__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+        Vtb_top_soc_top__Pz1_D1000_I4000___nba_comb__TOP__tb_top__DUT__2\n"); );
    // Body
    if (vlSelf->__PVT__sel_boot_rom_ff) {
        if (vlSelf->__PVT__sel_boot_rom_ff) {
            vlSelf->__PVT__inst = vlSelf->__PVT__rom_inst_reg__DOT__n_bit_reg;
        }
    } else {
        vlSelf->__PVT__inst = ((0U != vlSelf->__PVT__imem_addr2_ff)
                                ? (IData)((vlSelf->__PVT__wb_s2m_imem_dat 
                                           >> 0x20U))
                                : (IData)(vlSelf->__PVT__wb_s2m_imem_dat));
    }
}

VL_INLINE_OPT void Vtb_top_soc_top__Pz1_D1000_I4000___nba_sequent__TOP__tb_top__DUT__11(Vtb_top_soc_top__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+        Vtb_top_soc_top__Pz1_D1000_I4000___nba_sequent__TOP__tb_top__DUT__11\n"); );
    // Body
    vlSelf->__PVT__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg 
        = vlSelf->__Vdly__debug_top_inst__DOT__dtm_inst__DOT__dmi_reg;
}

VL_INLINE_OPT void Vtb_top_soc_top__Pz1_D1000_I4000___nba_comb__TOP__tb_top__DUT__16(Vtb_top_soc_top__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+        Vtb_top_soc_top__Pz1_D1000_I4000___nba_comb__TOP__tb_top__DUT__16\n"); );
    // Body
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
