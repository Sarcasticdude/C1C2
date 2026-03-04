// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vtb_top.h for the primary calling header

#include "Vtb_top__pch.h"
#include "Vtb_top__Syms.h"
#include "Vtb_top_l2_cache_data_ram.h"

VL_INLINE_OPT void Vtb_top_l2_cache_data_ram___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data0_0__0(Vtb_top_l2_cache_data_ram* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vtb_top_l2_cache_data_ram___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data0_0__0\n"); );
    // Init
    SData/*10:0*/ __Vdlyvdim0__ram__v0;
    __Vdlyvdim0__ram__v0 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v0;
    __Vdlyvlsb__ram__v0 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v0;
    __Vdlyvval__ram__v0 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v0;
    __Vdlyvset__ram__v0 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v1;
    __Vdlyvdim0__ram__v1 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v1;
    __Vdlyvlsb__ram__v1 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v1;
    __Vdlyvval__ram__v1 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v1;
    __Vdlyvset__ram__v1 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v2;
    __Vdlyvdim0__ram__v2 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v2;
    __Vdlyvlsb__ram__v2 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v2;
    __Vdlyvval__ram__v2 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v2;
    __Vdlyvset__ram__v2 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v3;
    __Vdlyvdim0__ram__v3 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v3;
    __Vdlyvlsb__ram__v3 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v3;
    __Vdlyvval__ram__v3 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v3;
    __Vdlyvset__ram__v3 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v4;
    __Vdlyvdim0__ram__v4 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v4;
    __Vdlyvlsb__ram__v4 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v4;
    __Vdlyvval__ram__v4 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v4;
    __Vdlyvset__ram__v4 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v5;
    __Vdlyvdim0__ram__v5 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v5;
    __Vdlyvlsb__ram__v5 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v5;
    __Vdlyvval__ram__v5 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v5;
    __Vdlyvset__ram__v5 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v6;
    __Vdlyvdim0__ram__v6 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v6;
    __Vdlyvlsb__ram__v6 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v6;
    __Vdlyvval__ram__v6 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v6;
    __Vdlyvset__ram__v6 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v7;
    __Vdlyvdim0__ram__v7 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v7;
    __Vdlyvlsb__ram__v7 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v7;
    __Vdlyvval__ram__v7 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v7;
    __Vdlyvset__ram__v7 = 0;
    // Body
    __Vdlyvset__ram__v0 = 0U;
    __Vdlyvset__ram__v1 = 0U;
    __Vdlyvset__ram__v2 = 0U;
    __Vdlyvset__ram__v3 = 0U;
    __Vdlyvset__ram__v4 = 0U;
    __Vdlyvset__ram__v5 = 0U;
    __Vdlyvset__ram__v6 = 0U;
    __Vdlyvset__ram__v7 = 0U;
    if ((1U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_write_m_r)) {
        __Vdlyvval__ram__v0 = (0xffU & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[0U]);
        __Vdlyvset__ram__v0 = 1U;
        __Vdlyvlsb__ram__v0 = 0U;
        __Vdlyvdim0__ram__v0 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((2U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_write_m_r)) {
        __Vdlyvval__ram__v1 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[0U] 
                                        >> 8U));
        __Vdlyvset__ram__v1 = 1U;
        __Vdlyvlsb__ram__v1 = 8U;
        __Vdlyvdim0__ram__v1 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((4U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_write_m_r)) {
        __Vdlyvval__ram__v2 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[0U] 
                                        >> 0x10U));
        __Vdlyvset__ram__v2 = 1U;
        __Vdlyvlsb__ram__v2 = 0x10U;
        __Vdlyvdim0__ram__v2 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((8U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_write_m_r)) {
        __Vdlyvval__ram__v3 = (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[0U] 
                               >> 0x18U);
        __Vdlyvset__ram__v3 = 1U;
        __Vdlyvlsb__ram__v3 = 0x18U;
        __Vdlyvdim0__ram__v3 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x10U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_write_m_r)) {
        __Vdlyvval__ram__v4 = (0xffU & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[1U]);
        __Vdlyvset__ram__v4 = 1U;
        __Vdlyvlsb__ram__v4 = 0x20U;
        __Vdlyvdim0__ram__v4 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x20U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_write_m_r)) {
        __Vdlyvval__ram__v5 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[1U] 
                                        >> 8U));
        __Vdlyvset__ram__v5 = 1U;
        __Vdlyvlsb__ram__v5 = 0x28U;
        __Vdlyvdim0__ram__v5 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x40U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_write_m_r)) {
        __Vdlyvval__ram__v6 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[1U] 
                                        >> 0x10U));
        __Vdlyvset__ram__v6 = 1U;
        __Vdlyvlsb__ram__v6 = 0x30U;
        __Vdlyvdim0__ram__v6 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x80U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_write_m_r)) {
        __Vdlyvval__ram__v7 = (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[1U] 
                               >> 0x18U);
        __Vdlyvset__ram__v7 = 1U;
        __Vdlyvlsb__ram__v7 = 0x38U;
        __Vdlyvdim0__ram__v7 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    vlSelf->__PVT__ram_read1_q = vlSelf->ram[(0x7fU 
                                              & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                                 >> 3U))];
    vlSelf->__PVT__ram_read0_q = vlSelf->ram[(0x7fU 
                                              & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_x_r) 
                                                 >> 3U))];
    if (__Vdlyvset__ram__v0) {
        vlSelf->ram[__Vdlyvdim0__ram__v0] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v0))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v0]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v0)) 
                                                << (IData)(__Vdlyvlsb__ram__v0)));
    }
    if (__Vdlyvset__ram__v1) {
        vlSelf->ram[__Vdlyvdim0__ram__v1] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v1))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v1]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v1)) 
                                                << (IData)(__Vdlyvlsb__ram__v1)));
    }
    if (__Vdlyvset__ram__v2) {
        vlSelf->ram[__Vdlyvdim0__ram__v2] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v2))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v2]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v2)) 
                                                << (IData)(__Vdlyvlsb__ram__v2)));
    }
    if (__Vdlyvset__ram__v3) {
        vlSelf->ram[__Vdlyvdim0__ram__v3] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v3))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v3]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v3)) 
                                                << (IData)(__Vdlyvlsb__ram__v3)));
    }
    if (__Vdlyvset__ram__v4) {
        vlSelf->ram[__Vdlyvdim0__ram__v4] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v4))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v4]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v4)) 
                                                << (IData)(__Vdlyvlsb__ram__v4)));
    }
    if (__Vdlyvset__ram__v5) {
        vlSelf->ram[__Vdlyvdim0__ram__v5] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v5))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v5]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v5)) 
                                                << (IData)(__Vdlyvlsb__ram__v5)));
    }
    if (__Vdlyvset__ram__v6) {
        vlSelf->ram[__Vdlyvdim0__ram__v6] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v6))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v6]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v6)) 
                                                << (IData)(__Vdlyvlsb__ram__v6)));
    }
    if (__Vdlyvset__ram__v7) {
        vlSelf->ram[__Vdlyvdim0__ram__v7] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v7))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v7]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v7)) 
                                                << (IData)(__Vdlyvlsb__ram__v7)));
    }
}

VL_INLINE_OPT void Vtb_top_l2_cache_data_ram___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data0_1__0(Vtb_top_l2_cache_data_ram* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vtb_top_l2_cache_data_ram___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data0_1__0\n"); );
    // Init
    SData/*10:0*/ __Vdlyvdim0__ram__v0;
    __Vdlyvdim0__ram__v0 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v0;
    __Vdlyvlsb__ram__v0 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v0;
    __Vdlyvval__ram__v0 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v0;
    __Vdlyvset__ram__v0 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v1;
    __Vdlyvdim0__ram__v1 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v1;
    __Vdlyvlsb__ram__v1 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v1;
    __Vdlyvval__ram__v1 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v1;
    __Vdlyvset__ram__v1 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v2;
    __Vdlyvdim0__ram__v2 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v2;
    __Vdlyvlsb__ram__v2 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v2;
    __Vdlyvval__ram__v2 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v2;
    __Vdlyvset__ram__v2 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v3;
    __Vdlyvdim0__ram__v3 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v3;
    __Vdlyvlsb__ram__v3 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v3;
    __Vdlyvval__ram__v3 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v3;
    __Vdlyvset__ram__v3 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v4;
    __Vdlyvdim0__ram__v4 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v4;
    __Vdlyvlsb__ram__v4 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v4;
    __Vdlyvval__ram__v4 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v4;
    __Vdlyvset__ram__v4 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v5;
    __Vdlyvdim0__ram__v5 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v5;
    __Vdlyvlsb__ram__v5 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v5;
    __Vdlyvval__ram__v5 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v5;
    __Vdlyvset__ram__v5 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v6;
    __Vdlyvdim0__ram__v6 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v6;
    __Vdlyvlsb__ram__v6 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v6;
    __Vdlyvval__ram__v6 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v6;
    __Vdlyvset__ram__v6 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v7;
    __Vdlyvdim0__ram__v7 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v7;
    __Vdlyvlsb__ram__v7 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v7;
    __Vdlyvval__ram__v7 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v7;
    __Vdlyvset__ram__v7 = 0;
    // Body
    __Vdlyvset__ram__v0 = 0U;
    __Vdlyvset__ram__v1 = 0U;
    __Vdlyvset__ram__v2 = 0U;
    __Vdlyvset__ram__v3 = 0U;
    __Vdlyvset__ram__v4 = 0U;
    __Vdlyvset__ram__v5 = 0U;
    __Vdlyvset__ram__v6 = 0U;
    __Vdlyvset__ram__v7 = 0U;
    if ((0x100U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_write_m_r)) {
        __Vdlyvval__ram__v0 = (0xffU & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[2U]);
        __Vdlyvset__ram__v0 = 1U;
        __Vdlyvlsb__ram__v0 = 0U;
        __Vdlyvdim0__ram__v0 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x200U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_write_m_r)) {
        __Vdlyvval__ram__v1 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[2U] 
                                        >> 8U));
        __Vdlyvset__ram__v1 = 1U;
        __Vdlyvlsb__ram__v1 = 8U;
        __Vdlyvdim0__ram__v1 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x400U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_write_m_r)) {
        __Vdlyvval__ram__v2 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[2U] 
                                        >> 0x10U));
        __Vdlyvset__ram__v2 = 1U;
        __Vdlyvlsb__ram__v2 = 0x10U;
        __Vdlyvdim0__ram__v2 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x800U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_write_m_r)) {
        __Vdlyvval__ram__v3 = (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[2U] 
                               >> 0x18U);
        __Vdlyvset__ram__v3 = 1U;
        __Vdlyvlsb__ram__v3 = 0x18U;
        __Vdlyvdim0__ram__v3 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x1000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_write_m_r)) {
        __Vdlyvval__ram__v4 = (0xffU & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[3U]);
        __Vdlyvset__ram__v4 = 1U;
        __Vdlyvlsb__ram__v4 = 0x20U;
        __Vdlyvdim0__ram__v4 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x2000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_write_m_r)) {
        __Vdlyvval__ram__v5 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[3U] 
                                        >> 8U));
        __Vdlyvset__ram__v5 = 1U;
        __Vdlyvlsb__ram__v5 = 0x28U;
        __Vdlyvdim0__ram__v5 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x4000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_write_m_r)) {
        __Vdlyvval__ram__v6 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[3U] 
                                        >> 0x10U));
        __Vdlyvset__ram__v6 = 1U;
        __Vdlyvlsb__ram__v6 = 0x30U;
        __Vdlyvdim0__ram__v6 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x8000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_write_m_r)) {
        __Vdlyvval__ram__v7 = (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[3U] 
                               >> 0x18U);
        __Vdlyvset__ram__v7 = 1U;
        __Vdlyvlsb__ram__v7 = 0x38U;
        __Vdlyvdim0__ram__v7 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    vlSelf->__PVT__ram_read1_q = vlSelf->ram[(0x7fU 
                                              & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                                 >> 3U))];
    vlSelf->__PVT__ram_read0_q = vlSelf->ram[(0x7fU 
                                              & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_x_r) 
                                                 >> 3U))];
    if (__Vdlyvset__ram__v0) {
        vlSelf->ram[__Vdlyvdim0__ram__v0] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v0))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v0]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v0)) 
                                                << (IData)(__Vdlyvlsb__ram__v0)));
    }
    if (__Vdlyvset__ram__v1) {
        vlSelf->ram[__Vdlyvdim0__ram__v1] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v1))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v1]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v1)) 
                                                << (IData)(__Vdlyvlsb__ram__v1)));
    }
    if (__Vdlyvset__ram__v2) {
        vlSelf->ram[__Vdlyvdim0__ram__v2] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v2))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v2]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v2)) 
                                                << (IData)(__Vdlyvlsb__ram__v2)));
    }
    if (__Vdlyvset__ram__v3) {
        vlSelf->ram[__Vdlyvdim0__ram__v3] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v3))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v3]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v3)) 
                                                << (IData)(__Vdlyvlsb__ram__v3)));
    }
    if (__Vdlyvset__ram__v4) {
        vlSelf->ram[__Vdlyvdim0__ram__v4] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v4))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v4]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v4)) 
                                                << (IData)(__Vdlyvlsb__ram__v4)));
    }
    if (__Vdlyvset__ram__v5) {
        vlSelf->ram[__Vdlyvdim0__ram__v5] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v5))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v5]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v5)) 
                                                << (IData)(__Vdlyvlsb__ram__v5)));
    }
    if (__Vdlyvset__ram__v6) {
        vlSelf->ram[__Vdlyvdim0__ram__v6] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v6))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v6]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v6)) 
                                                << (IData)(__Vdlyvlsb__ram__v6)));
    }
    if (__Vdlyvset__ram__v7) {
        vlSelf->ram[__Vdlyvdim0__ram__v7] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v7))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v7]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v7)) 
                                                << (IData)(__Vdlyvlsb__ram__v7)));
    }
}

VL_INLINE_OPT void Vtb_top_l2_cache_data_ram___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data0_2__0(Vtb_top_l2_cache_data_ram* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vtb_top_l2_cache_data_ram___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data0_2__0\n"); );
    // Init
    SData/*10:0*/ __Vdlyvdim0__ram__v0;
    __Vdlyvdim0__ram__v0 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v0;
    __Vdlyvlsb__ram__v0 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v0;
    __Vdlyvval__ram__v0 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v0;
    __Vdlyvset__ram__v0 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v1;
    __Vdlyvdim0__ram__v1 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v1;
    __Vdlyvlsb__ram__v1 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v1;
    __Vdlyvval__ram__v1 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v1;
    __Vdlyvset__ram__v1 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v2;
    __Vdlyvdim0__ram__v2 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v2;
    __Vdlyvlsb__ram__v2 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v2;
    __Vdlyvval__ram__v2 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v2;
    __Vdlyvset__ram__v2 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v3;
    __Vdlyvdim0__ram__v3 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v3;
    __Vdlyvlsb__ram__v3 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v3;
    __Vdlyvval__ram__v3 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v3;
    __Vdlyvset__ram__v3 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v4;
    __Vdlyvdim0__ram__v4 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v4;
    __Vdlyvlsb__ram__v4 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v4;
    __Vdlyvval__ram__v4 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v4;
    __Vdlyvset__ram__v4 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v5;
    __Vdlyvdim0__ram__v5 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v5;
    __Vdlyvlsb__ram__v5 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v5;
    __Vdlyvval__ram__v5 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v5;
    __Vdlyvset__ram__v5 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v6;
    __Vdlyvdim0__ram__v6 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v6;
    __Vdlyvlsb__ram__v6 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v6;
    __Vdlyvval__ram__v6 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v6;
    __Vdlyvset__ram__v6 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v7;
    __Vdlyvdim0__ram__v7 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v7;
    __Vdlyvlsb__ram__v7 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v7;
    __Vdlyvval__ram__v7 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v7;
    __Vdlyvset__ram__v7 = 0;
    // Body
    __Vdlyvset__ram__v0 = 0U;
    __Vdlyvset__ram__v1 = 0U;
    __Vdlyvset__ram__v2 = 0U;
    __Vdlyvset__ram__v3 = 0U;
    __Vdlyvset__ram__v4 = 0U;
    __Vdlyvset__ram__v5 = 0U;
    __Vdlyvset__ram__v6 = 0U;
    __Vdlyvset__ram__v7 = 0U;
    if ((0x10000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_write_m_r)) {
        __Vdlyvval__ram__v0 = (0xffU & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[4U]);
        __Vdlyvset__ram__v0 = 1U;
        __Vdlyvlsb__ram__v0 = 0U;
        __Vdlyvdim0__ram__v0 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x20000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_write_m_r)) {
        __Vdlyvval__ram__v1 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[4U] 
                                        >> 8U));
        __Vdlyvset__ram__v1 = 1U;
        __Vdlyvlsb__ram__v1 = 8U;
        __Vdlyvdim0__ram__v1 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x40000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_write_m_r)) {
        __Vdlyvval__ram__v2 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[4U] 
                                        >> 0x10U));
        __Vdlyvset__ram__v2 = 1U;
        __Vdlyvlsb__ram__v2 = 0x10U;
        __Vdlyvdim0__ram__v2 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x80000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_write_m_r)) {
        __Vdlyvval__ram__v3 = (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[4U] 
                               >> 0x18U);
        __Vdlyvset__ram__v3 = 1U;
        __Vdlyvlsb__ram__v3 = 0x18U;
        __Vdlyvdim0__ram__v3 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x100000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_write_m_r)) {
        __Vdlyvval__ram__v4 = (0xffU & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[5U]);
        __Vdlyvset__ram__v4 = 1U;
        __Vdlyvlsb__ram__v4 = 0x20U;
        __Vdlyvdim0__ram__v4 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x200000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_write_m_r)) {
        __Vdlyvval__ram__v5 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[5U] 
                                        >> 8U));
        __Vdlyvset__ram__v5 = 1U;
        __Vdlyvlsb__ram__v5 = 0x28U;
        __Vdlyvdim0__ram__v5 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x400000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_write_m_r)) {
        __Vdlyvval__ram__v6 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[5U] 
                                        >> 0x10U));
        __Vdlyvset__ram__v6 = 1U;
        __Vdlyvlsb__ram__v6 = 0x30U;
        __Vdlyvdim0__ram__v6 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x800000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_write_m_r)) {
        __Vdlyvval__ram__v7 = (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[5U] 
                               >> 0x18U);
        __Vdlyvset__ram__v7 = 1U;
        __Vdlyvlsb__ram__v7 = 0x38U;
        __Vdlyvdim0__ram__v7 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    vlSelf->__PVT__ram_read1_q = vlSelf->ram[(0x7fU 
                                              & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                                 >> 3U))];
    vlSelf->__PVT__ram_read0_q = vlSelf->ram[(0x7fU 
                                              & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_x_r) 
                                                 >> 3U))];
    if (__Vdlyvset__ram__v0) {
        vlSelf->ram[__Vdlyvdim0__ram__v0] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v0))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v0]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v0)) 
                                                << (IData)(__Vdlyvlsb__ram__v0)));
    }
    if (__Vdlyvset__ram__v1) {
        vlSelf->ram[__Vdlyvdim0__ram__v1] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v1))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v1]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v1)) 
                                                << (IData)(__Vdlyvlsb__ram__v1)));
    }
    if (__Vdlyvset__ram__v2) {
        vlSelf->ram[__Vdlyvdim0__ram__v2] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v2))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v2]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v2)) 
                                                << (IData)(__Vdlyvlsb__ram__v2)));
    }
    if (__Vdlyvset__ram__v3) {
        vlSelf->ram[__Vdlyvdim0__ram__v3] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v3))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v3]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v3)) 
                                                << (IData)(__Vdlyvlsb__ram__v3)));
    }
    if (__Vdlyvset__ram__v4) {
        vlSelf->ram[__Vdlyvdim0__ram__v4] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v4))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v4]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v4)) 
                                                << (IData)(__Vdlyvlsb__ram__v4)));
    }
    if (__Vdlyvset__ram__v5) {
        vlSelf->ram[__Vdlyvdim0__ram__v5] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v5))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v5]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v5)) 
                                                << (IData)(__Vdlyvlsb__ram__v5)));
    }
    if (__Vdlyvset__ram__v6) {
        vlSelf->ram[__Vdlyvdim0__ram__v6] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v6))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v6]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v6)) 
                                                << (IData)(__Vdlyvlsb__ram__v6)));
    }
    if (__Vdlyvset__ram__v7) {
        vlSelf->ram[__Vdlyvdim0__ram__v7] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v7))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v7]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v7)) 
                                                << (IData)(__Vdlyvlsb__ram__v7)));
    }
}

VL_INLINE_OPT void Vtb_top_l2_cache_data_ram___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data0_3__0(Vtb_top_l2_cache_data_ram* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vtb_top_l2_cache_data_ram___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data0_3__0\n"); );
    // Init
    SData/*10:0*/ __Vdlyvdim0__ram__v0;
    __Vdlyvdim0__ram__v0 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v0;
    __Vdlyvlsb__ram__v0 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v0;
    __Vdlyvval__ram__v0 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v0;
    __Vdlyvset__ram__v0 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v1;
    __Vdlyvdim0__ram__v1 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v1;
    __Vdlyvlsb__ram__v1 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v1;
    __Vdlyvval__ram__v1 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v1;
    __Vdlyvset__ram__v1 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v2;
    __Vdlyvdim0__ram__v2 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v2;
    __Vdlyvlsb__ram__v2 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v2;
    __Vdlyvval__ram__v2 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v2;
    __Vdlyvset__ram__v2 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v3;
    __Vdlyvdim0__ram__v3 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v3;
    __Vdlyvlsb__ram__v3 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v3;
    __Vdlyvval__ram__v3 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v3;
    __Vdlyvset__ram__v3 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v4;
    __Vdlyvdim0__ram__v4 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v4;
    __Vdlyvlsb__ram__v4 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v4;
    __Vdlyvval__ram__v4 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v4;
    __Vdlyvset__ram__v4 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v5;
    __Vdlyvdim0__ram__v5 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v5;
    __Vdlyvlsb__ram__v5 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v5;
    __Vdlyvval__ram__v5 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v5;
    __Vdlyvset__ram__v5 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v6;
    __Vdlyvdim0__ram__v6 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v6;
    __Vdlyvlsb__ram__v6 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v6;
    __Vdlyvval__ram__v6 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v6;
    __Vdlyvset__ram__v6 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v7;
    __Vdlyvdim0__ram__v7 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v7;
    __Vdlyvlsb__ram__v7 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v7;
    __Vdlyvval__ram__v7 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v7;
    __Vdlyvset__ram__v7 = 0;
    // Body
    __Vdlyvset__ram__v0 = 0U;
    __Vdlyvset__ram__v1 = 0U;
    __Vdlyvset__ram__v2 = 0U;
    __Vdlyvset__ram__v3 = 0U;
    __Vdlyvset__ram__v4 = 0U;
    __Vdlyvset__ram__v5 = 0U;
    __Vdlyvset__ram__v6 = 0U;
    __Vdlyvset__ram__v7 = 0U;
    if ((0x1000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_write_m_r)) {
        __Vdlyvval__ram__v0 = (0xffU & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[6U]);
        __Vdlyvset__ram__v0 = 1U;
        __Vdlyvlsb__ram__v0 = 0U;
        __Vdlyvdim0__ram__v0 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x2000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_write_m_r)) {
        __Vdlyvval__ram__v1 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[6U] 
                                        >> 8U));
        __Vdlyvset__ram__v1 = 1U;
        __Vdlyvlsb__ram__v1 = 8U;
        __Vdlyvdim0__ram__v1 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x4000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_write_m_r)) {
        __Vdlyvval__ram__v2 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[6U] 
                                        >> 0x10U));
        __Vdlyvset__ram__v2 = 1U;
        __Vdlyvlsb__ram__v2 = 0x10U;
        __Vdlyvdim0__ram__v2 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x8000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_write_m_r)) {
        __Vdlyvval__ram__v3 = (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[6U] 
                               >> 0x18U);
        __Vdlyvset__ram__v3 = 1U;
        __Vdlyvlsb__ram__v3 = 0x18U;
        __Vdlyvdim0__ram__v3 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x10000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_write_m_r)) {
        __Vdlyvval__ram__v4 = (0xffU & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[7U]);
        __Vdlyvset__ram__v4 = 1U;
        __Vdlyvlsb__ram__v4 = 0x20U;
        __Vdlyvdim0__ram__v4 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x20000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_write_m_r)) {
        __Vdlyvval__ram__v5 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[7U] 
                                        >> 8U));
        __Vdlyvset__ram__v5 = 1U;
        __Vdlyvlsb__ram__v5 = 0x28U;
        __Vdlyvdim0__ram__v5 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x40000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_write_m_r)) {
        __Vdlyvval__ram__v6 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[7U] 
                                        >> 0x10U));
        __Vdlyvset__ram__v6 = 1U;
        __Vdlyvlsb__ram__v6 = 0x30U;
        __Vdlyvdim0__ram__v6 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_write_m_r 
         >> 0x1fU)) {
        __Vdlyvval__ram__v7 = (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[7U] 
                               >> 0x18U);
        __Vdlyvset__ram__v7 = 1U;
        __Vdlyvlsb__ram__v7 = 0x38U;
        __Vdlyvdim0__ram__v7 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    vlSelf->__PVT__ram_read1_q = vlSelf->ram[(0x7fU 
                                              & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                                 >> 3U))];
    vlSelf->__PVT__ram_read0_q = vlSelf->ram[(0x7fU 
                                              & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_x_r) 
                                                 >> 3U))];
    if (__Vdlyvset__ram__v0) {
        vlSelf->ram[__Vdlyvdim0__ram__v0] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v0))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v0]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v0)) 
                                                << (IData)(__Vdlyvlsb__ram__v0)));
    }
    if (__Vdlyvset__ram__v1) {
        vlSelf->ram[__Vdlyvdim0__ram__v1] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v1))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v1]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v1)) 
                                                << (IData)(__Vdlyvlsb__ram__v1)));
    }
    if (__Vdlyvset__ram__v2) {
        vlSelf->ram[__Vdlyvdim0__ram__v2] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v2))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v2]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v2)) 
                                                << (IData)(__Vdlyvlsb__ram__v2)));
    }
    if (__Vdlyvset__ram__v3) {
        vlSelf->ram[__Vdlyvdim0__ram__v3] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v3))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v3]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v3)) 
                                                << (IData)(__Vdlyvlsb__ram__v3)));
    }
    if (__Vdlyvset__ram__v4) {
        vlSelf->ram[__Vdlyvdim0__ram__v4] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v4))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v4]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v4)) 
                                                << (IData)(__Vdlyvlsb__ram__v4)));
    }
    if (__Vdlyvset__ram__v5) {
        vlSelf->ram[__Vdlyvdim0__ram__v5] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v5))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v5]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v5)) 
                                                << (IData)(__Vdlyvlsb__ram__v5)));
    }
    if (__Vdlyvset__ram__v6) {
        vlSelf->ram[__Vdlyvdim0__ram__v6] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v6))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v6]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v6)) 
                                                << (IData)(__Vdlyvlsb__ram__v6)));
    }
    if (__Vdlyvset__ram__v7) {
        vlSelf->ram[__Vdlyvdim0__ram__v7] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v7))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v7]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v7)) 
                                                << (IData)(__Vdlyvlsb__ram__v7)));
    }
}

VL_INLINE_OPT void Vtb_top_l2_cache_data_ram___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data1_0__0(Vtb_top_l2_cache_data_ram* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vtb_top_l2_cache_data_ram___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data1_0__0\n"); );
    // Init
    SData/*10:0*/ __Vdlyvdim0__ram__v0;
    __Vdlyvdim0__ram__v0 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v0;
    __Vdlyvlsb__ram__v0 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v0;
    __Vdlyvval__ram__v0 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v0;
    __Vdlyvset__ram__v0 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v1;
    __Vdlyvdim0__ram__v1 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v1;
    __Vdlyvlsb__ram__v1 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v1;
    __Vdlyvval__ram__v1 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v1;
    __Vdlyvset__ram__v1 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v2;
    __Vdlyvdim0__ram__v2 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v2;
    __Vdlyvlsb__ram__v2 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v2;
    __Vdlyvval__ram__v2 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v2;
    __Vdlyvset__ram__v2 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v3;
    __Vdlyvdim0__ram__v3 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v3;
    __Vdlyvlsb__ram__v3 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v3;
    __Vdlyvval__ram__v3 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v3;
    __Vdlyvset__ram__v3 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v4;
    __Vdlyvdim0__ram__v4 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v4;
    __Vdlyvlsb__ram__v4 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v4;
    __Vdlyvval__ram__v4 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v4;
    __Vdlyvset__ram__v4 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v5;
    __Vdlyvdim0__ram__v5 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v5;
    __Vdlyvlsb__ram__v5 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v5;
    __Vdlyvval__ram__v5 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v5;
    __Vdlyvset__ram__v5 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v6;
    __Vdlyvdim0__ram__v6 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v6;
    __Vdlyvlsb__ram__v6 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v6;
    __Vdlyvval__ram__v6 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v6;
    __Vdlyvset__ram__v6 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v7;
    __Vdlyvdim0__ram__v7 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v7;
    __Vdlyvlsb__ram__v7 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v7;
    __Vdlyvval__ram__v7 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v7;
    __Vdlyvset__ram__v7 = 0;
    // Body
    __Vdlyvset__ram__v0 = 0U;
    __Vdlyvset__ram__v1 = 0U;
    __Vdlyvset__ram__v2 = 0U;
    __Vdlyvset__ram__v3 = 0U;
    __Vdlyvset__ram__v4 = 0U;
    __Vdlyvset__ram__v5 = 0U;
    __Vdlyvset__ram__v6 = 0U;
    __Vdlyvset__ram__v7 = 0U;
    if ((1U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data1_write_m_r)) {
        __Vdlyvval__ram__v0 = (0xffU & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[0U]);
        __Vdlyvset__ram__v0 = 1U;
        __Vdlyvlsb__ram__v0 = 0U;
        __Vdlyvdim0__ram__v0 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((2U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data1_write_m_r)) {
        __Vdlyvval__ram__v1 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[0U] 
                                        >> 8U));
        __Vdlyvset__ram__v1 = 1U;
        __Vdlyvlsb__ram__v1 = 8U;
        __Vdlyvdim0__ram__v1 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((4U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data1_write_m_r)) {
        __Vdlyvval__ram__v2 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[0U] 
                                        >> 0x10U));
        __Vdlyvset__ram__v2 = 1U;
        __Vdlyvlsb__ram__v2 = 0x10U;
        __Vdlyvdim0__ram__v2 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((8U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data1_write_m_r)) {
        __Vdlyvval__ram__v3 = (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[0U] 
                               >> 0x18U);
        __Vdlyvset__ram__v3 = 1U;
        __Vdlyvlsb__ram__v3 = 0x18U;
        __Vdlyvdim0__ram__v3 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x10U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data1_write_m_r)) {
        __Vdlyvval__ram__v4 = (0xffU & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[1U]);
        __Vdlyvset__ram__v4 = 1U;
        __Vdlyvlsb__ram__v4 = 0x20U;
        __Vdlyvdim0__ram__v4 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x20U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data1_write_m_r)) {
        __Vdlyvval__ram__v5 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[1U] 
                                        >> 8U));
        __Vdlyvset__ram__v5 = 1U;
        __Vdlyvlsb__ram__v5 = 0x28U;
        __Vdlyvdim0__ram__v5 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x40U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data1_write_m_r)) {
        __Vdlyvval__ram__v6 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[1U] 
                                        >> 0x10U));
        __Vdlyvset__ram__v6 = 1U;
        __Vdlyvlsb__ram__v6 = 0x30U;
        __Vdlyvdim0__ram__v6 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x80U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data1_write_m_r)) {
        __Vdlyvval__ram__v7 = (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[1U] 
                               >> 0x18U);
        __Vdlyvset__ram__v7 = 1U;
        __Vdlyvlsb__ram__v7 = 0x38U;
        __Vdlyvdim0__ram__v7 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    vlSelf->__PVT__ram_read1_q = vlSelf->ram[(0x7fU 
                                              & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                                 >> 3U))];
    vlSelf->__PVT__ram_read0_q = vlSelf->ram[(0x7fU 
                                              & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_x_r) 
                                                 >> 3U))];
    if (__Vdlyvset__ram__v0) {
        vlSelf->ram[__Vdlyvdim0__ram__v0] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v0))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v0]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v0)) 
                                                << (IData)(__Vdlyvlsb__ram__v0)));
    }
    if (__Vdlyvset__ram__v1) {
        vlSelf->ram[__Vdlyvdim0__ram__v1] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v1))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v1]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v1)) 
                                                << (IData)(__Vdlyvlsb__ram__v1)));
    }
    if (__Vdlyvset__ram__v2) {
        vlSelf->ram[__Vdlyvdim0__ram__v2] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v2))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v2]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v2)) 
                                                << (IData)(__Vdlyvlsb__ram__v2)));
    }
    if (__Vdlyvset__ram__v3) {
        vlSelf->ram[__Vdlyvdim0__ram__v3] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v3))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v3]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v3)) 
                                                << (IData)(__Vdlyvlsb__ram__v3)));
    }
    if (__Vdlyvset__ram__v4) {
        vlSelf->ram[__Vdlyvdim0__ram__v4] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v4))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v4]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v4)) 
                                                << (IData)(__Vdlyvlsb__ram__v4)));
    }
    if (__Vdlyvset__ram__v5) {
        vlSelf->ram[__Vdlyvdim0__ram__v5] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v5))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v5]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v5)) 
                                                << (IData)(__Vdlyvlsb__ram__v5)));
    }
    if (__Vdlyvset__ram__v6) {
        vlSelf->ram[__Vdlyvdim0__ram__v6] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v6))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v6]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v6)) 
                                                << (IData)(__Vdlyvlsb__ram__v6)));
    }
    if (__Vdlyvset__ram__v7) {
        vlSelf->ram[__Vdlyvdim0__ram__v7] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v7))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v7]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v7)) 
                                                << (IData)(__Vdlyvlsb__ram__v7)));
    }
}

VL_INLINE_OPT void Vtb_top_l2_cache_data_ram___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data1_1__0(Vtb_top_l2_cache_data_ram* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vtb_top_l2_cache_data_ram___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data1_1__0\n"); );
    // Init
    SData/*10:0*/ __Vdlyvdim0__ram__v0;
    __Vdlyvdim0__ram__v0 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v0;
    __Vdlyvlsb__ram__v0 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v0;
    __Vdlyvval__ram__v0 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v0;
    __Vdlyvset__ram__v0 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v1;
    __Vdlyvdim0__ram__v1 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v1;
    __Vdlyvlsb__ram__v1 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v1;
    __Vdlyvval__ram__v1 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v1;
    __Vdlyvset__ram__v1 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v2;
    __Vdlyvdim0__ram__v2 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v2;
    __Vdlyvlsb__ram__v2 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v2;
    __Vdlyvval__ram__v2 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v2;
    __Vdlyvset__ram__v2 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v3;
    __Vdlyvdim0__ram__v3 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v3;
    __Vdlyvlsb__ram__v3 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v3;
    __Vdlyvval__ram__v3 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v3;
    __Vdlyvset__ram__v3 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v4;
    __Vdlyvdim0__ram__v4 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v4;
    __Vdlyvlsb__ram__v4 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v4;
    __Vdlyvval__ram__v4 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v4;
    __Vdlyvset__ram__v4 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v5;
    __Vdlyvdim0__ram__v5 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v5;
    __Vdlyvlsb__ram__v5 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v5;
    __Vdlyvval__ram__v5 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v5;
    __Vdlyvset__ram__v5 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v6;
    __Vdlyvdim0__ram__v6 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v6;
    __Vdlyvlsb__ram__v6 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v6;
    __Vdlyvval__ram__v6 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v6;
    __Vdlyvset__ram__v6 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v7;
    __Vdlyvdim0__ram__v7 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v7;
    __Vdlyvlsb__ram__v7 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v7;
    __Vdlyvval__ram__v7 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v7;
    __Vdlyvset__ram__v7 = 0;
    // Body
    __Vdlyvset__ram__v0 = 0U;
    __Vdlyvset__ram__v1 = 0U;
    __Vdlyvset__ram__v2 = 0U;
    __Vdlyvset__ram__v3 = 0U;
    __Vdlyvset__ram__v4 = 0U;
    __Vdlyvset__ram__v5 = 0U;
    __Vdlyvset__ram__v6 = 0U;
    __Vdlyvset__ram__v7 = 0U;
    if ((0x100U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data1_write_m_r)) {
        __Vdlyvval__ram__v0 = (0xffU & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[2U]);
        __Vdlyvset__ram__v0 = 1U;
        __Vdlyvlsb__ram__v0 = 0U;
        __Vdlyvdim0__ram__v0 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x200U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data1_write_m_r)) {
        __Vdlyvval__ram__v1 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[2U] 
                                        >> 8U));
        __Vdlyvset__ram__v1 = 1U;
        __Vdlyvlsb__ram__v1 = 8U;
        __Vdlyvdim0__ram__v1 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x400U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data1_write_m_r)) {
        __Vdlyvval__ram__v2 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[2U] 
                                        >> 0x10U));
        __Vdlyvset__ram__v2 = 1U;
        __Vdlyvlsb__ram__v2 = 0x10U;
        __Vdlyvdim0__ram__v2 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x800U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data1_write_m_r)) {
        __Vdlyvval__ram__v3 = (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[2U] 
                               >> 0x18U);
        __Vdlyvset__ram__v3 = 1U;
        __Vdlyvlsb__ram__v3 = 0x18U;
        __Vdlyvdim0__ram__v3 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x1000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data1_write_m_r)) {
        __Vdlyvval__ram__v4 = (0xffU & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[3U]);
        __Vdlyvset__ram__v4 = 1U;
        __Vdlyvlsb__ram__v4 = 0x20U;
        __Vdlyvdim0__ram__v4 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x2000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data1_write_m_r)) {
        __Vdlyvval__ram__v5 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[3U] 
                                        >> 8U));
        __Vdlyvset__ram__v5 = 1U;
        __Vdlyvlsb__ram__v5 = 0x28U;
        __Vdlyvdim0__ram__v5 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x4000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data1_write_m_r)) {
        __Vdlyvval__ram__v6 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[3U] 
                                        >> 0x10U));
        __Vdlyvset__ram__v6 = 1U;
        __Vdlyvlsb__ram__v6 = 0x30U;
        __Vdlyvdim0__ram__v6 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x8000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data1_write_m_r)) {
        __Vdlyvval__ram__v7 = (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[3U] 
                               >> 0x18U);
        __Vdlyvset__ram__v7 = 1U;
        __Vdlyvlsb__ram__v7 = 0x38U;
        __Vdlyvdim0__ram__v7 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    vlSelf->__PVT__ram_read1_q = vlSelf->ram[(0x7fU 
                                              & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                                 >> 3U))];
    vlSelf->__PVT__ram_read0_q = vlSelf->ram[(0x7fU 
                                              & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_x_r) 
                                                 >> 3U))];
    if (__Vdlyvset__ram__v0) {
        vlSelf->ram[__Vdlyvdim0__ram__v0] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v0))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v0]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v0)) 
                                                << (IData)(__Vdlyvlsb__ram__v0)));
    }
    if (__Vdlyvset__ram__v1) {
        vlSelf->ram[__Vdlyvdim0__ram__v1] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v1))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v1]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v1)) 
                                                << (IData)(__Vdlyvlsb__ram__v1)));
    }
    if (__Vdlyvset__ram__v2) {
        vlSelf->ram[__Vdlyvdim0__ram__v2] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v2))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v2]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v2)) 
                                                << (IData)(__Vdlyvlsb__ram__v2)));
    }
    if (__Vdlyvset__ram__v3) {
        vlSelf->ram[__Vdlyvdim0__ram__v3] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v3))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v3]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v3)) 
                                                << (IData)(__Vdlyvlsb__ram__v3)));
    }
    if (__Vdlyvset__ram__v4) {
        vlSelf->ram[__Vdlyvdim0__ram__v4] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v4))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v4]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v4)) 
                                                << (IData)(__Vdlyvlsb__ram__v4)));
    }
    if (__Vdlyvset__ram__v5) {
        vlSelf->ram[__Vdlyvdim0__ram__v5] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v5))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v5]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v5)) 
                                                << (IData)(__Vdlyvlsb__ram__v5)));
    }
    if (__Vdlyvset__ram__v6) {
        vlSelf->ram[__Vdlyvdim0__ram__v6] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v6))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v6]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v6)) 
                                                << (IData)(__Vdlyvlsb__ram__v6)));
    }
    if (__Vdlyvset__ram__v7) {
        vlSelf->ram[__Vdlyvdim0__ram__v7] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v7))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v7]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v7)) 
                                                << (IData)(__Vdlyvlsb__ram__v7)));
    }
}

VL_INLINE_OPT void Vtb_top_l2_cache_data_ram___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data1_2__0(Vtb_top_l2_cache_data_ram* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vtb_top_l2_cache_data_ram___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data1_2__0\n"); );
    // Init
    SData/*10:0*/ __Vdlyvdim0__ram__v0;
    __Vdlyvdim0__ram__v0 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v0;
    __Vdlyvlsb__ram__v0 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v0;
    __Vdlyvval__ram__v0 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v0;
    __Vdlyvset__ram__v0 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v1;
    __Vdlyvdim0__ram__v1 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v1;
    __Vdlyvlsb__ram__v1 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v1;
    __Vdlyvval__ram__v1 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v1;
    __Vdlyvset__ram__v1 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v2;
    __Vdlyvdim0__ram__v2 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v2;
    __Vdlyvlsb__ram__v2 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v2;
    __Vdlyvval__ram__v2 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v2;
    __Vdlyvset__ram__v2 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v3;
    __Vdlyvdim0__ram__v3 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v3;
    __Vdlyvlsb__ram__v3 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v3;
    __Vdlyvval__ram__v3 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v3;
    __Vdlyvset__ram__v3 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v4;
    __Vdlyvdim0__ram__v4 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v4;
    __Vdlyvlsb__ram__v4 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v4;
    __Vdlyvval__ram__v4 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v4;
    __Vdlyvset__ram__v4 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v5;
    __Vdlyvdim0__ram__v5 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v5;
    __Vdlyvlsb__ram__v5 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v5;
    __Vdlyvval__ram__v5 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v5;
    __Vdlyvset__ram__v5 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v6;
    __Vdlyvdim0__ram__v6 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v6;
    __Vdlyvlsb__ram__v6 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v6;
    __Vdlyvval__ram__v6 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v6;
    __Vdlyvset__ram__v6 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v7;
    __Vdlyvdim0__ram__v7 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v7;
    __Vdlyvlsb__ram__v7 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v7;
    __Vdlyvval__ram__v7 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v7;
    __Vdlyvset__ram__v7 = 0;
    // Body
    __Vdlyvset__ram__v0 = 0U;
    __Vdlyvset__ram__v1 = 0U;
    __Vdlyvset__ram__v2 = 0U;
    __Vdlyvset__ram__v3 = 0U;
    __Vdlyvset__ram__v4 = 0U;
    __Vdlyvset__ram__v5 = 0U;
    __Vdlyvset__ram__v6 = 0U;
    __Vdlyvset__ram__v7 = 0U;
    if ((0x10000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data1_write_m_r)) {
        __Vdlyvval__ram__v0 = (0xffU & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[4U]);
        __Vdlyvset__ram__v0 = 1U;
        __Vdlyvlsb__ram__v0 = 0U;
        __Vdlyvdim0__ram__v0 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x20000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data1_write_m_r)) {
        __Vdlyvval__ram__v1 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[4U] 
                                        >> 8U));
        __Vdlyvset__ram__v1 = 1U;
        __Vdlyvlsb__ram__v1 = 8U;
        __Vdlyvdim0__ram__v1 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x40000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data1_write_m_r)) {
        __Vdlyvval__ram__v2 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[4U] 
                                        >> 0x10U));
        __Vdlyvset__ram__v2 = 1U;
        __Vdlyvlsb__ram__v2 = 0x10U;
        __Vdlyvdim0__ram__v2 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x80000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data1_write_m_r)) {
        __Vdlyvval__ram__v3 = (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[4U] 
                               >> 0x18U);
        __Vdlyvset__ram__v3 = 1U;
        __Vdlyvlsb__ram__v3 = 0x18U;
        __Vdlyvdim0__ram__v3 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x100000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data1_write_m_r)) {
        __Vdlyvval__ram__v4 = (0xffU & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[5U]);
        __Vdlyvset__ram__v4 = 1U;
        __Vdlyvlsb__ram__v4 = 0x20U;
        __Vdlyvdim0__ram__v4 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x200000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data1_write_m_r)) {
        __Vdlyvval__ram__v5 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[5U] 
                                        >> 8U));
        __Vdlyvset__ram__v5 = 1U;
        __Vdlyvlsb__ram__v5 = 0x28U;
        __Vdlyvdim0__ram__v5 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x400000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data1_write_m_r)) {
        __Vdlyvval__ram__v6 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[5U] 
                                        >> 0x10U));
        __Vdlyvset__ram__v6 = 1U;
        __Vdlyvlsb__ram__v6 = 0x30U;
        __Vdlyvdim0__ram__v6 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x800000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data1_write_m_r)) {
        __Vdlyvval__ram__v7 = (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[5U] 
                               >> 0x18U);
        __Vdlyvset__ram__v7 = 1U;
        __Vdlyvlsb__ram__v7 = 0x38U;
        __Vdlyvdim0__ram__v7 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    vlSelf->__PVT__ram_read1_q = vlSelf->ram[(0x7fU 
                                              & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                                 >> 3U))];
    vlSelf->__PVT__ram_read0_q = vlSelf->ram[(0x7fU 
                                              & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_x_r) 
                                                 >> 3U))];
    if (__Vdlyvset__ram__v0) {
        vlSelf->ram[__Vdlyvdim0__ram__v0] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v0))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v0]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v0)) 
                                                << (IData)(__Vdlyvlsb__ram__v0)));
    }
    if (__Vdlyvset__ram__v1) {
        vlSelf->ram[__Vdlyvdim0__ram__v1] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v1))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v1]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v1)) 
                                                << (IData)(__Vdlyvlsb__ram__v1)));
    }
    if (__Vdlyvset__ram__v2) {
        vlSelf->ram[__Vdlyvdim0__ram__v2] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v2))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v2]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v2)) 
                                                << (IData)(__Vdlyvlsb__ram__v2)));
    }
    if (__Vdlyvset__ram__v3) {
        vlSelf->ram[__Vdlyvdim0__ram__v3] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v3))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v3]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v3)) 
                                                << (IData)(__Vdlyvlsb__ram__v3)));
    }
    if (__Vdlyvset__ram__v4) {
        vlSelf->ram[__Vdlyvdim0__ram__v4] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v4))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v4]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v4)) 
                                                << (IData)(__Vdlyvlsb__ram__v4)));
    }
    if (__Vdlyvset__ram__v5) {
        vlSelf->ram[__Vdlyvdim0__ram__v5] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v5))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v5]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v5)) 
                                                << (IData)(__Vdlyvlsb__ram__v5)));
    }
    if (__Vdlyvset__ram__v6) {
        vlSelf->ram[__Vdlyvdim0__ram__v6] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v6))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v6]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v6)) 
                                                << (IData)(__Vdlyvlsb__ram__v6)));
    }
    if (__Vdlyvset__ram__v7) {
        vlSelf->ram[__Vdlyvdim0__ram__v7] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v7))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v7]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v7)) 
                                                << (IData)(__Vdlyvlsb__ram__v7)));
    }
}

VL_INLINE_OPT void Vtb_top_l2_cache_data_ram___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data1_3__0(Vtb_top_l2_cache_data_ram* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vtb_top_l2_cache_data_ram___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data1_3__0\n"); );
    // Init
    SData/*10:0*/ __Vdlyvdim0__ram__v0;
    __Vdlyvdim0__ram__v0 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v0;
    __Vdlyvlsb__ram__v0 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v0;
    __Vdlyvval__ram__v0 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v0;
    __Vdlyvset__ram__v0 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v1;
    __Vdlyvdim0__ram__v1 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v1;
    __Vdlyvlsb__ram__v1 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v1;
    __Vdlyvval__ram__v1 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v1;
    __Vdlyvset__ram__v1 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v2;
    __Vdlyvdim0__ram__v2 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v2;
    __Vdlyvlsb__ram__v2 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v2;
    __Vdlyvval__ram__v2 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v2;
    __Vdlyvset__ram__v2 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v3;
    __Vdlyvdim0__ram__v3 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v3;
    __Vdlyvlsb__ram__v3 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v3;
    __Vdlyvval__ram__v3 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v3;
    __Vdlyvset__ram__v3 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v4;
    __Vdlyvdim0__ram__v4 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v4;
    __Vdlyvlsb__ram__v4 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v4;
    __Vdlyvval__ram__v4 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v4;
    __Vdlyvset__ram__v4 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v5;
    __Vdlyvdim0__ram__v5 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v5;
    __Vdlyvlsb__ram__v5 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v5;
    __Vdlyvval__ram__v5 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v5;
    __Vdlyvset__ram__v5 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v6;
    __Vdlyvdim0__ram__v6 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v6;
    __Vdlyvlsb__ram__v6 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v6;
    __Vdlyvval__ram__v6 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v6;
    __Vdlyvset__ram__v6 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v7;
    __Vdlyvdim0__ram__v7 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v7;
    __Vdlyvlsb__ram__v7 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v7;
    __Vdlyvval__ram__v7 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v7;
    __Vdlyvset__ram__v7 = 0;
    // Body
    __Vdlyvset__ram__v0 = 0U;
    __Vdlyvset__ram__v1 = 0U;
    __Vdlyvset__ram__v2 = 0U;
    __Vdlyvset__ram__v3 = 0U;
    __Vdlyvset__ram__v4 = 0U;
    __Vdlyvset__ram__v5 = 0U;
    __Vdlyvset__ram__v6 = 0U;
    __Vdlyvset__ram__v7 = 0U;
    if ((0x1000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data1_write_m_r)) {
        __Vdlyvval__ram__v0 = (0xffU & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[6U]);
        __Vdlyvset__ram__v0 = 1U;
        __Vdlyvlsb__ram__v0 = 0U;
        __Vdlyvdim0__ram__v0 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x2000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data1_write_m_r)) {
        __Vdlyvval__ram__v1 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[6U] 
                                        >> 8U));
        __Vdlyvset__ram__v1 = 1U;
        __Vdlyvlsb__ram__v1 = 8U;
        __Vdlyvdim0__ram__v1 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x4000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data1_write_m_r)) {
        __Vdlyvval__ram__v2 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[6U] 
                                        >> 0x10U));
        __Vdlyvset__ram__v2 = 1U;
        __Vdlyvlsb__ram__v2 = 0x10U;
        __Vdlyvdim0__ram__v2 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x8000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data1_write_m_r)) {
        __Vdlyvval__ram__v3 = (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[6U] 
                               >> 0x18U);
        __Vdlyvset__ram__v3 = 1U;
        __Vdlyvlsb__ram__v3 = 0x18U;
        __Vdlyvdim0__ram__v3 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x10000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data1_write_m_r)) {
        __Vdlyvval__ram__v4 = (0xffU & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[7U]);
        __Vdlyvset__ram__v4 = 1U;
        __Vdlyvlsb__ram__v4 = 0x20U;
        __Vdlyvdim0__ram__v4 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x20000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data1_write_m_r)) {
        __Vdlyvval__ram__v5 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[7U] 
                                        >> 8U));
        __Vdlyvset__ram__v5 = 1U;
        __Vdlyvlsb__ram__v5 = 0x28U;
        __Vdlyvdim0__ram__v5 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x40000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data1_write_m_r)) {
        __Vdlyvval__ram__v6 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[7U] 
                                        >> 0x10U));
        __Vdlyvset__ram__v6 = 1U;
        __Vdlyvlsb__ram__v6 = 0x30U;
        __Vdlyvdim0__ram__v6 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data1_write_m_r 
         >> 0x1fU)) {
        __Vdlyvval__ram__v7 = (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[7U] 
                               >> 0x18U);
        __Vdlyvset__ram__v7 = 1U;
        __Vdlyvlsb__ram__v7 = 0x38U;
        __Vdlyvdim0__ram__v7 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    vlSelf->__PVT__ram_read1_q = vlSelf->ram[(0x7fU 
                                              & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                                 >> 3U))];
    vlSelf->__PVT__ram_read0_q = vlSelf->ram[(0x7fU 
                                              & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_x_r) 
                                                 >> 3U))];
    if (__Vdlyvset__ram__v0) {
        vlSelf->ram[__Vdlyvdim0__ram__v0] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v0))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v0]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v0)) 
                                                << (IData)(__Vdlyvlsb__ram__v0)));
    }
    if (__Vdlyvset__ram__v1) {
        vlSelf->ram[__Vdlyvdim0__ram__v1] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v1))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v1]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v1)) 
                                                << (IData)(__Vdlyvlsb__ram__v1)));
    }
    if (__Vdlyvset__ram__v2) {
        vlSelf->ram[__Vdlyvdim0__ram__v2] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v2))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v2]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v2)) 
                                                << (IData)(__Vdlyvlsb__ram__v2)));
    }
    if (__Vdlyvset__ram__v3) {
        vlSelf->ram[__Vdlyvdim0__ram__v3] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v3))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v3]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v3)) 
                                                << (IData)(__Vdlyvlsb__ram__v3)));
    }
    if (__Vdlyvset__ram__v4) {
        vlSelf->ram[__Vdlyvdim0__ram__v4] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v4))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v4]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v4)) 
                                                << (IData)(__Vdlyvlsb__ram__v4)));
    }
    if (__Vdlyvset__ram__v5) {
        vlSelf->ram[__Vdlyvdim0__ram__v5] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v5))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v5]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v5)) 
                                                << (IData)(__Vdlyvlsb__ram__v5)));
    }
    if (__Vdlyvset__ram__v6) {
        vlSelf->ram[__Vdlyvdim0__ram__v6] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v6))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v6]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v6)) 
                                                << (IData)(__Vdlyvlsb__ram__v6)));
    }
    if (__Vdlyvset__ram__v7) {
        vlSelf->ram[__Vdlyvdim0__ram__v7] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v7))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v7]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v7)) 
                                                << (IData)(__Vdlyvlsb__ram__v7)));
    }
}

VL_INLINE_OPT void Vtb_top_l2_cache_data_ram___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data2_0__0(Vtb_top_l2_cache_data_ram* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vtb_top_l2_cache_data_ram___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data2_0__0\n"); );
    // Init
    SData/*10:0*/ __Vdlyvdim0__ram__v0;
    __Vdlyvdim0__ram__v0 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v0;
    __Vdlyvlsb__ram__v0 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v0;
    __Vdlyvval__ram__v0 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v0;
    __Vdlyvset__ram__v0 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v1;
    __Vdlyvdim0__ram__v1 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v1;
    __Vdlyvlsb__ram__v1 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v1;
    __Vdlyvval__ram__v1 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v1;
    __Vdlyvset__ram__v1 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v2;
    __Vdlyvdim0__ram__v2 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v2;
    __Vdlyvlsb__ram__v2 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v2;
    __Vdlyvval__ram__v2 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v2;
    __Vdlyvset__ram__v2 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v3;
    __Vdlyvdim0__ram__v3 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v3;
    __Vdlyvlsb__ram__v3 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v3;
    __Vdlyvval__ram__v3 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v3;
    __Vdlyvset__ram__v3 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v4;
    __Vdlyvdim0__ram__v4 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v4;
    __Vdlyvlsb__ram__v4 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v4;
    __Vdlyvval__ram__v4 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v4;
    __Vdlyvset__ram__v4 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v5;
    __Vdlyvdim0__ram__v5 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v5;
    __Vdlyvlsb__ram__v5 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v5;
    __Vdlyvval__ram__v5 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v5;
    __Vdlyvset__ram__v5 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v6;
    __Vdlyvdim0__ram__v6 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v6;
    __Vdlyvlsb__ram__v6 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v6;
    __Vdlyvval__ram__v6 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v6;
    __Vdlyvset__ram__v6 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v7;
    __Vdlyvdim0__ram__v7 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v7;
    __Vdlyvlsb__ram__v7 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v7;
    __Vdlyvval__ram__v7 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v7;
    __Vdlyvset__ram__v7 = 0;
    // Body
    __Vdlyvset__ram__v0 = 0U;
    __Vdlyvset__ram__v1 = 0U;
    __Vdlyvset__ram__v2 = 0U;
    __Vdlyvset__ram__v3 = 0U;
    __Vdlyvset__ram__v4 = 0U;
    __Vdlyvset__ram__v5 = 0U;
    __Vdlyvset__ram__v6 = 0U;
    __Vdlyvset__ram__v7 = 0U;
    if ((1U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data2_write_m_r)) {
        __Vdlyvval__ram__v0 = (0xffU & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[0U]);
        __Vdlyvset__ram__v0 = 1U;
        __Vdlyvlsb__ram__v0 = 0U;
        __Vdlyvdim0__ram__v0 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((2U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data2_write_m_r)) {
        __Vdlyvval__ram__v1 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[0U] 
                                        >> 8U));
        __Vdlyvset__ram__v1 = 1U;
        __Vdlyvlsb__ram__v1 = 8U;
        __Vdlyvdim0__ram__v1 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((4U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data2_write_m_r)) {
        __Vdlyvval__ram__v2 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[0U] 
                                        >> 0x10U));
        __Vdlyvset__ram__v2 = 1U;
        __Vdlyvlsb__ram__v2 = 0x10U;
        __Vdlyvdim0__ram__v2 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((8U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data2_write_m_r)) {
        __Vdlyvval__ram__v3 = (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[0U] 
                               >> 0x18U);
        __Vdlyvset__ram__v3 = 1U;
        __Vdlyvlsb__ram__v3 = 0x18U;
        __Vdlyvdim0__ram__v3 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x10U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data2_write_m_r)) {
        __Vdlyvval__ram__v4 = (0xffU & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[1U]);
        __Vdlyvset__ram__v4 = 1U;
        __Vdlyvlsb__ram__v4 = 0x20U;
        __Vdlyvdim0__ram__v4 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x20U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data2_write_m_r)) {
        __Vdlyvval__ram__v5 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[1U] 
                                        >> 8U));
        __Vdlyvset__ram__v5 = 1U;
        __Vdlyvlsb__ram__v5 = 0x28U;
        __Vdlyvdim0__ram__v5 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x40U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data2_write_m_r)) {
        __Vdlyvval__ram__v6 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[1U] 
                                        >> 0x10U));
        __Vdlyvset__ram__v6 = 1U;
        __Vdlyvlsb__ram__v6 = 0x30U;
        __Vdlyvdim0__ram__v6 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x80U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data2_write_m_r)) {
        __Vdlyvval__ram__v7 = (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[1U] 
                               >> 0x18U);
        __Vdlyvset__ram__v7 = 1U;
        __Vdlyvlsb__ram__v7 = 0x38U;
        __Vdlyvdim0__ram__v7 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    vlSelf->__PVT__ram_read1_q = vlSelf->ram[(0x7fU 
                                              & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                                 >> 3U))];
    vlSelf->__PVT__ram_read0_q = vlSelf->ram[(0x7fU 
                                              & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_x_r) 
                                                 >> 3U))];
    if (__Vdlyvset__ram__v0) {
        vlSelf->ram[__Vdlyvdim0__ram__v0] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v0))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v0]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v0)) 
                                                << (IData)(__Vdlyvlsb__ram__v0)));
    }
    if (__Vdlyvset__ram__v1) {
        vlSelf->ram[__Vdlyvdim0__ram__v1] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v1))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v1]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v1)) 
                                                << (IData)(__Vdlyvlsb__ram__v1)));
    }
    if (__Vdlyvset__ram__v2) {
        vlSelf->ram[__Vdlyvdim0__ram__v2] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v2))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v2]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v2)) 
                                                << (IData)(__Vdlyvlsb__ram__v2)));
    }
    if (__Vdlyvset__ram__v3) {
        vlSelf->ram[__Vdlyvdim0__ram__v3] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v3))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v3]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v3)) 
                                                << (IData)(__Vdlyvlsb__ram__v3)));
    }
    if (__Vdlyvset__ram__v4) {
        vlSelf->ram[__Vdlyvdim0__ram__v4] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v4))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v4]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v4)) 
                                                << (IData)(__Vdlyvlsb__ram__v4)));
    }
    if (__Vdlyvset__ram__v5) {
        vlSelf->ram[__Vdlyvdim0__ram__v5] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v5))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v5]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v5)) 
                                                << (IData)(__Vdlyvlsb__ram__v5)));
    }
    if (__Vdlyvset__ram__v6) {
        vlSelf->ram[__Vdlyvdim0__ram__v6] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v6))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v6]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v6)) 
                                                << (IData)(__Vdlyvlsb__ram__v6)));
    }
    if (__Vdlyvset__ram__v7) {
        vlSelf->ram[__Vdlyvdim0__ram__v7] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v7))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v7]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v7)) 
                                                << (IData)(__Vdlyvlsb__ram__v7)));
    }
}

VL_INLINE_OPT void Vtb_top_l2_cache_data_ram___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data2_1__0(Vtb_top_l2_cache_data_ram* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vtb_top_l2_cache_data_ram___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data2_1__0\n"); );
    // Init
    SData/*10:0*/ __Vdlyvdim0__ram__v0;
    __Vdlyvdim0__ram__v0 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v0;
    __Vdlyvlsb__ram__v0 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v0;
    __Vdlyvval__ram__v0 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v0;
    __Vdlyvset__ram__v0 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v1;
    __Vdlyvdim0__ram__v1 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v1;
    __Vdlyvlsb__ram__v1 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v1;
    __Vdlyvval__ram__v1 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v1;
    __Vdlyvset__ram__v1 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v2;
    __Vdlyvdim0__ram__v2 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v2;
    __Vdlyvlsb__ram__v2 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v2;
    __Vdlyvval__ram__v2 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v2;
    __Vdlyvset__ram__v2 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v3;
    __Vdlyvdim0__ram__v3 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v3;
    __Vdlyvlsb__ram__v3 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v3;
    __Vdlyvval__ram__v3 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v3;
    __Vdlyvset__ram__v3 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v4;
    __Vdlyvdim0__ram__v4 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v4;
    __Vdlyvlsb__ram__v4 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v4;
    __Vdlyvval__ram__v4 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v4;
    __Vdlyvset__ram__v4 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v5;
    __Vdlyvdim0__ram__v5 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v5;
    __Vdlyvlsb__ram__v5 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v5;
    __Vdlyvval__ram__v5 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v5;
    __Vdlyvset__ram__v5 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v6;
    __Vdlyvdim0__ram__v6 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v6;
    __Vdlyvlsb__ram__v6 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v6;
    __Vdlyvval__ram__v6 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v6;
    __Vdlyvset__ram__v6 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v7;
    __Vdlyvdim0__ram__v7 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v7;
    __Vdlyvlsb__ram__v7 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v7;
    __Vdlyvval__ram__v7 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v7;
    __Vdlyvset__ram__v7 = 0;
    // Body
    __Vdlyvset__ram__v0 = 0U;
    __Vdlyvset__ram__v1 = 0U;
    __Vdlyvset__ram__v2 = 0U;
    __Vdlyvset__ram__v3 = 0U;
    __Vdlyvset__ram__v4 = 0U;
    __Vdlyvset__ram__v5 = 0U;
    __Vdlyvset__ram__v6 = 0U;
    __Vdlyvset__ram__v7 = 0U;
    if ((0x100U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data2_write_m_r)) {
        __Vdlyvval__ram__v0 = (0xffU & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[2U]);
        __Vdlyvset__ram__v0 = 1U;
        __Vdlyvlsb__ram__v0 = 0U;
        __Vdlyvdim0__ram__v0 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x200U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data2_write_m_r)) {
        __Vdlyvval__ram__v1 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[2U] 
                                        >> 8U));
        __Vdlyvset__ram__v1 = 1U;
        __Vdlyvlsb__ram__v1 = 8U;
        __Vdlyvdim0__ram__v1 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x400U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data2_write_m_r)) {
        __Vdlyvval__ram__v2 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[2U] 
                                        >> 0x10U));
        __Vdlyvset__ram__v2 = 1U;
        __Vdlyvlsb__ram__v2 = 0x10U;
        __Vdlyvdim0__ram__v2 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x800U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data2_write_m_r)) {
        __Vdlyvval__ram__v3 = (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[2U] 
                               >> 0x18U);
        __Vdlyvset__ram__v3 = 1U;
        __Vdlyvlsb__ram__v3 = 0x18U;
        __Vdlyvdim0__ram__v3 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x1000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data2_write_m_r)) {
        __Vdlyvval__ram__v4 = (0xffU & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[3U]);
        __Vdlyvset__ram__v4 = 1U;
        __Vdlyvlsb__ram__v4 = 0x20U;
        __Vdlyvdim0__ram__v4 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x2000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data2_write_m_r)) {
        __Vdlyvval__ram__v5 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[3U] 
                                        >> 8U));
        __Vdlyvset__ram__v5 = 1U;
        __Vdlyvlsb__ram__v5 = 0x28U;
        __Vdlyvdim0__ram__v5 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x4000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data2_write_m_r)) {
        __Vdlyvval__ram__v6 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[3U] 
                                        >> 0x10U));
        __Vdlyvset__ram__v6 = 1U;
        __Vdlyvlsb__ram__v6 = 0x30U;
        __Vdlyvdim0__ram__v6 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x8000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data2_write_m_r)) {
        __Vdlyvval__ram__v7 = (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[3U] 
                               >> 0x18U);
        __Vdlyvset__ram__v7 = 1U;
        __Vdlyvlsb__ram__v7 = 0x38U;
        __Vdlyvdim0__ram__v7 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    vlSelf->__PVT__ram_read1_q = vlSelf->ram[(0x7fU 
                                              & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                                 >> 3U))];
    vlSelf->__PVT__ram_read0_q = vlSelf->ram[(0x7fU 
                                              & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_x_r) 
                                                 >> 3U))];
    if (__Vdlyvset__ram__v0) {
        vlSelf->ram[__Vdlyvdim0__ram__v0] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v0))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v0]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v0)) 
                                                << (IData)(__Vdlyvlsb__ram__v0)));
    }
    if (__Vdlyvset__ram__v1) {
        vlSelf->ram[__Vdlyvdim0__ram__v1] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v1))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v1]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v1)) 
                                                << (IData)(__Vdlyvlsb__ram__v1)));
    }
    if (__Vdlyvset__ram__v2) {
        vlSelf->ram[__Vdlyvdim0__ram__v2] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v2))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v2]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v2)) 
                                                << (IData)(__Vdlyvlsb__ram__v2)));
    }
    if (__Vdlyvset__ram__v3) {
        vlSelf->ram[__Vdlyvdim0__ram__v3] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v3))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v3]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v3)) 
                                                << (IData)(__Vdlyvlsb__ram__v3)));
    }
    if (__Vdlyvset__ram__v4) {
        vlSelf->ram[__Vdlyvdim0__ram__v4] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v4))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v4]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v4)) 
                                                << (IData)(__Vdlyvlsb__ram__v4)));
    }
    if (__Vdlyvset__ram__v5) {
        vlSelf->ram[__Vdlyvdim0__ram__v5] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v5))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v5]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v5)) 
                                                << (IData)(__Vdlyvlsb__ram__v5)));
    }
    if (__Vdlyvset__ram__v6) {
        vlSelf->ram[__Vdlyvdim0__ram__v6] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v6))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v6]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v6)) 
                                                << (IData)(__Vdlyvlsb__ram__v6)));
    }
    if (__Vdlyvset__ram__v7) {
        vlSelf->ram[__Vdlyvdim0__ram__v7] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v7))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v7]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v7)) 
                                                << (IData)(__Vdlyvlsb__ram__v7)));
    }
}

VL_INLINE_OPT void Vtb_top_l2_cache_data_ram___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data2_2__0(Vtb_top_l2_cache_data_ram* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vtb_top_l2_cache_data_ram___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data2_2__0\n"); );
    // Init
    SData/*10:0*/ __Vdlyvdim0__ram__v0;
    __Vdlyvdim0__ram__v0 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v0;
    __Vdlyvlsb__ram__v0 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v0;
    __Vdlyvval__ram__v0 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v0;
    __Vdlyvset__ram__v0 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v1;
    __Vdlyvdim0__ram__v1 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v1;
    __Vdlyvlsb__ram__v1 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v1;
    __Vdlyvval__ram__v1 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v1;
    __Vdlyvset__ram__v1 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v2;
    __Vdlyvdim0__ram__v2 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v2;
    __Vdlyvlsb__ram__v2 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v2;
    __Vdlyvval__ram__v2 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v2;
    __Vdlyvset__ram__v2 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v3;
    __Vdlyvdim0__ram__v3 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v3;
    __Vdlyvlsb__ram__v3 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v3;
    __Vdlyvval__ram__v3 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v3;
    __Vdlyvset__ram__v3 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v4;
    __Vdlyvdim0__ram__v4 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v4;
    __Vdlyvlsb__ram__v4 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v4;
    __Vdlyvval__ram__v4 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v4;
    __Vdlyvset__ram__v4 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v5;
    __Vdlyvdim0__ram__v5 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v5;
    __Vdlyvlsb__ram__v5 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v5;
    __Vdlyvval__ram__v5 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v5;
    __Vdlyvset__ram__v5 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v6;
    __Vdlyvdim0__ram__v6 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v6;
    __Vdlyvlsb__ram__v6 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v6;
    __Vdlyvval__ram__v6 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v6;
    __Vdlyvset__ram__v6 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v7;
    __Vdlyvdim0__ram__v7 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v7;
    __Vdlyvlsb__ram__v7 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v7;
    __Vdlyvval__ram__v7 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v7;
    __Vdlyvset__ram__v7 = 0;
    // Body
    __Vdlyvset__ram__v0 = 0U;
    __Vdlyvset__ram__v1 = 0U;
    __Vdlyvset__ram__v2 = 0U;
    __Vdlyvset__ram__v3 = 0U;
    __Vdlyvset__ram__v4 = 0U;
    __Vdlyvset__ram__v5 = 0U;
    __Vdlyvset__ram__v6 = 0U;
    __Vdlyvset__ram__v7 = 0U;
    if ((0x10000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data2_write_m_r)) {
        __Vdlyvval__ram__v0 = (0xffU & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[4U]);
        __Vdlyvset__ram__v0 = 1U;
        __Vdlyvlsb__ram__v0 = 0U;
        __Vdlyvdim0__ram__v0 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x20000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data2_write_m_r)) {
        __Vdlyvval__ram__v1 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[4U] 
                                        >> 8U));
        __Vdlyvset__ram__v1 = 1U;
        __Vdlyvlsb__ram__v1 = 8U;
        __Vdlyvdim0__ram__v1 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x40000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data2_write_m_r)) {
        __Vdlyvval__ram__v2 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[4U] 
                                        >> 0x10U));
        __Vdlyvset__ram__v2 = 1U;
        __Vdlyvlsb__ram__v2 = 0x10U;
        __Vdlyvdim0__ram__v2 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x80000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data2_write_m_r)) {
        __Vdlyvval__ram__v3 = (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[4U] 
                               >> 0x18U);
        __Vdlyvset__ram__v3 = 1U;
        __Vdlyvlsb__ram__v3 = 0x18U;
        __Vdlyvdim0__ram__v3 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x100000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data2_write_m_r)) {
        __Vdlyvval__ram__v4 = (0xffU & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[5U]);
        __Vdlyvset__ram__v4 = 1U;
        __Vdlyvlsb__ram__v4 = 0x20U;
        __Vdlyvdim0__ram__v4 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x200000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data2_write_m_r)) {
        __Vdlyvval__ram__v5 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[5U] 
                                        >> 8U));
        __Vdlyvset__ram__v5 = 1U;
        __Vdlyvlsb__ram__v5 = 0x28U;
        __Vdlyvdim0__ram__v5 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x400000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data2_write_m_r)) {
        __Vdlyvval__ram__v6 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[5U] 
                                        >> 0x10U));
        __Vdlyvset__ram__v6 = 1U;
        __Vdlyvlsb__ram__v6 = 0x30U;
        __Vdlyvdim0__ram__v6 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x800000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data2_write_m_r)) {
        __Vdlyvval__ram__v7 = (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[5U] 
                               >> 0x18U);
        __Vdlyvset__ram__v7 = 1U;
        __Vdlyvlsb__ram__v7 = 0x38U;
        __Vdlyvdim0__ram__v7 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    vlSelf->__PVT__ram_read1_q = vlSelf->ram[(0x7fU 
                                              & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                                 >> 3U))];
    vlSelf->__PVT__ram_read0_q = vlSelf->ram[(0x7fU 
                                              & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_x_r) 
                                                 >> 3U))];
    if (__Vdlyvset__ram__v0) {
        vlSelf->ram[__Vdlyvdim0__ram__v0] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v0))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v0]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v0)) 
                                                << (IData)(__Vdlyvlsb__ram__v0)));
    }
    if (__Vdlyvset__ram__v1) {
        vlSelf->ram[__Vdlyvdim0__ram__v1] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v1))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v1]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v1)) 
                                                << (IData)(__Vdlyvlsb__ram__v1)));
    }
    if (__Vdlyvset__ram__v2) {
        vlSelf->ram[__Vdlyvdim0__ram__v2] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v2))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v2]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v2)) 
                                                << (IData)(__Vdlyvlsb__ram__v2)));
    }
    if (__Vdlyvset__ram__v3) {
        vlSelf->ram[__Vdlyvdim0__ram__v3] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v3))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v3]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v3)) 
                                                << (IData)(__Vdlyvlsb__ram__v3)));
    }
    if (__Vdlyvset__ram__v4) {
        vlSelf->ram[__Vdlyvdim0__ram__v4] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v4))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v4]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v4)) 
                                                << (IData)(__Vdlyvlsb__ram__v4)));
    }
    if (__Vdlyvset__ram__v5) {
        vlSelf->ram[__Vdlyvdim0__ram__v5] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v5))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v5]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v5)) 
                                                << (IData)(__Vdlyvlsb__ram__v5)));
    }
    if (__Vdlyvset__ram__v6) {
        vlSelf->ram[__Vdlyvdim0__ram__v6] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v6))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v6]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v6)) 
                                                << (IData)(__Vdlyvlsb__ram__v6)));
    }
    if (__Vdlyvset__ram__v7) {
        vlSelf->ram[__Vdlyvdim0__ram__v7] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v7))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v7]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v7)) 
                                                << (IData)(__Vdlyvlsb__ram__v7)));
    }
}

VL_INLINE_OPT void Vtb_top_l2_cache_data_ram___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data2_3__0(Vtb_top_l2_cache_data_ram* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vtb_top_l2_cache_data_ram___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data2_3__0\n"); );
    // Init
    SData/*10:0*/ __Vdlyvdim0__ram__v0;
    __Vdlyvdim0__ram__v0 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v0;
    __Vdlyvlsb__ram__v0 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v0;
    __Vdlyvval__ram__v0 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v0;
    __Vdlyvset__ram__v0 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v1;
    __Vdlyvdim0__ram__v1 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v1;
    __Vdlyvlsb__ram__v1 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v1;
    __Vdlyvval__ram__v1 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v1;
    __Vdlyvset__ram__v1 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v2;
    __Vdlyvdim0__ram__v2 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v2;
    __Vdlyvlsb__ram__v2 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v2;
    __Vdlyvval__ram__v2 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v2;
    __Vdlyvset__ram__v2 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v3;
    __Vdlyvdim0__ram__v3 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v3;
    __Vdlyvlsb__ram__v3 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v3;
    __Vdlyvval__ram__v3 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v3;
    __Vdlyvset__ram__v3 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v4;
    __Vdlyvdim0__ram__v4 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v4;
    __Vdlyvlsb__ram__v4 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v4;
    __Vdlyvval__ram__v4 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v4;
    __Vdlyvset__ram__v4 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v5;
    __Vdlyvdim0__ram__v5 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v5;
    __Vdlyvlsb__ram__v5 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v5;
    __Vdlyvval__ram__v5 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v5;
    __Vdlyvset__ram__v5 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v6;
    __Vdlyvdim0__ram__v6 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v6;
    __Vdlyvlsb__ram__v6 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v6;
    __Vdlyvval__ram__v6 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v6;
    __Vdlyvset__ram__v6 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v7;
    __Vdlyvdim0__ram__v7 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v7;
    __Vdlyvlsb__ram__v7 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v7;
    __Vdlyvval__ram__v7 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v7;
    __Vdlyvset__ram__v7 = 0;
    // Body
    __Vdlyvset__ram__v0 = 0U;
    __Vdlyvset__ram__v1 = 0U;
    __Vdlyvset__ram__v2 = 0U;
    __Vdlyvset__ram__v3 = 0U;
    __Vdlyvset__ram__v4 = 0U;
    __Vdlyvset__ram__v5 = 0U;
    __Vdlyvset__ram__v6 = 0U;
    __Vdlyvset__ram__v7 = 0U;
    if ((0x1000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data2_write_m_r)) {
        __Vdlyvval__ram__v0 = (0xffU & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[6U]);
        __Vdlyvset__ram__v0 = 1U;
        __Vdlyvlsb__ram__v0 = 0U;
        __Vdlyvdim0__ram__v0 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x2000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data2_write_m_r)) {
        __Vdlyvval__ram__v1 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[6U] 
                                        >> 8U));
        __Vdlyvset__ram__v1 = 1U;
        __Vdlyvlsb__ram__v1 = 8U;
        __Vdlyvdim0__ram__v1 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x4000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data2_write_m_r)) {
        __Vdlyvval__ram__v2 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[6U] 
                                        >> 0x10U));
        __Vdlyvset__ram__v2 = 1U;
        __Vdlyvlsb__ram__v2 = 0x10U;
        __Vdlyvdim0__ram__v2 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x8000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data2_write_m_r)) {
        __Vdlyvval__ram__v3 = (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[6U] 
                               >> 0x18U);
        __Vdlyvset__ram__v3 = 1U;
        __Vdlyvlsb__ram__v3 = 0x18U;
        __Vdlyvdim0__ram__v3 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x10000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data2_write_m_r)) {
        __Vdlyvval__ram__v4 = (0xffU & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[7U]);
        __Vdlyvset__ram__v4 = 1U;
        __Vdlyvlsb__ram__v4 = 0x20U;
        __Vdlyvdim0__ram__v4 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x20000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data2_write_m_r)) {
        __Vdlyvval__ram__v5 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[7U] 
                                        >> 8U));
        __Vdlyvset__ram__v5 = 1U;
        __Vdlyvlsb__ram__v5 = 0x28U;
        __Vdlyvdim0__ram__v5 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x40000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data2_write_m_r)) {
        __Vdlyvval__ram__v6 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[7U] 
                                        >> 0x10U));
        __Vdlyvset__ram__v6 = 1U;
        __Vdlyvlsb__ram__v6 = 0x30U;
        __Vdlyvdim0__ram__v6 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data2_write_m_r 
         >> 0x1fU)) {
        __Vdlyvval__ram__v7 = (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[7U] 
                               >> 0x18U);
        __Vdlyvset__ram__v7 = 1U;
        __Vdlyvlsb__ram__v7 = 0x38U;
        __Vdlyvdim0__ram__v7 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    vlSelf->__PVT__ram_read1_q = vlSelf->ram[(0x7fU 
                                              & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                                 >> 3U))];
    vlSelf->__PVT__ram_read0_q = vlSelf->ram[(0x7fU 
                                              & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_x_r) 
                                                 >> 3U))];
    if (__Vdlyvset__ram__v0) {
        vlSelf->ram[__Vdlyvdim0__ram__v0] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v0))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v0]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v0)) 
                                                << (IData)(__Vdlyvlsb__ram__v0)));
    }
    if (__Vdlyvset__ram__v1) {
        vlSelf->ram[__Vdlyvdim0__ram__v1] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v1))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v1]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v1)) 
                                                << (IData)(__Vdlyvlsb__ram__v1)));
    }
    if (__Vdlyvset__ram__v2) {
        vlSelf->ram[__Vdlyvdim0__ram__v2] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v2))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v2]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v2)) 
                                                << (IData)(__Vdlyvlsb__ram__v2)));
    }
    if (__Vdlyvset__ram__v3) {
        vlSelf->ram[__Vdlyvdim0__ram__v3] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v3))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v3]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v3)) 
                                                << (IData)(__Vdlyvlsb__ram__v3)));
    }
    if (__Vdlyvset__ram__v4) {
        vlSelf->ram[__Vdlyvdim0__ram__v4] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v4))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v4]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v4)) 
                                                << (IData)(__Vdlyvlsb__ram__v4)));
    }
    if (__Vdlyvset__ram__v5) {
        vlSelf->ram[__Vdlyvdim0__ram__v5] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v5))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v5]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v5)) 
                                                << (IData)(__Vdlyvlsb__ram__v5)));
    }
    if (__Vdlyvset__ram__v6) {
        vlSelf->ram[__Vdlyvdim0__ram__v6] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v6))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v6]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v6)) 
                                                << (IData)(__Vdlyvlsb__ram__v6)));
    }
    if (__Vdlyvset__ram__v7) {
        vlSelf->ram[__Vdlyvdim0__ram__v7] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v7))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v7]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v7)) 
                                                << (IData)(__Vdlyvlsb__ram__v7)));
    }
}

VL_INLINE_OPT void Vtb_top_l2_cache_data_ram___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data3_0__0(Vtb_top_l2_cache_data_ram* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vtb_top_l2_cache_data_ram___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data3_0__0\n"); );
    // Init
    SData/*10:0*/ __Vdlyvdim0__ram__v0;
    __Vdlyvdim0__ram__v0 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v0;
    __Vdlyvlsb__ram__v0 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v0;
    __Vdlyvval__ram__v0 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v0;
    __Vdlyvset__ram__v0 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v1;
    __Vdlyvdim0__ram__v1 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v1;
    __Vdlyvlsb__ram__v1 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v1;
    __Vdlyvval__ram__v1 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v1;
    __Vdlyvset__ram__v1 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v2;
    __Vdlyvdim0__ram__v2 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v2;
    __Vdlyvlsb__ram__v2 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v2;
    __Vdlyvval__ram__v2 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v2;
    __Vdlyvset__ram__v2 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v3;
    __Vdlyvdim0__ram__v3 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v3;
    __Vdlyvlsb__ram__v3 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v3;
    __Vdlyvval__ram__v3 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v3;
    __Vdlyvset__ram__v3 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v4;
    __Vdlyvdim0__ram__v4 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v4;
    __Vdlyvlsb__ram__v4 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v4;
    __Vdlyvval__ram__v4 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v4;
    __Vdlyvset__ram__v4 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v5;
    __Vdlyvdim0__ram__v5 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v5;
    __Vdlyvlsb__ram__v5 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v5;
    __Vdlyvval__ram__v5 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v5;
    __Vdlyvset__ram__v5 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v6;
    __Vdlyvdim0__ram__v6 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v6;
    __Vdlyvlsb__ram__v6 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v6;
    __Vdlyvval__ram__v6 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v6;
    __Vdlyvset__ram__v6 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v7;
    __Vdlyvdim0__ram__v7 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v7;
    __Vdlyvlsb__ram__v7 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v7;
    __Vdlyvval__ram__v7 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v7;
    __Vdlyvset__ram__v7 = 0;
    // Body
    __Vdlyvset__ram__v0 = 0U;
    __Vdlyvset__ram__v1 = 0U;
    __Vdlyvset__ram__v2 = 0U;
    __Vdlyvset__ram__v3 = 0U;
    __Vdlyvset__ram__v4 = 0U;
    __Vdlyvset__ram__v5 = 0U;
    __Vdlyvset__ram__v6 = 0U;
    __Vdlyvset__ram__v7 = 0U;
    if ((1U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data3_write_m_r)) {
        __Vdlyvval__ram__v0 = (0xffU & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[0U]);
        __Vdlyvset__ram__v0 = 1U;
        __Vdlyvlsb__ram__v0 = 0U;
        __Vdlyvdim0__ram__v0 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((2U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data3_write_m_r)) {
        __Vdlyvval__ram__v1 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[0U] 
                                        >> 8U));
        __Vdlyvset__ram__v1 = 1U;
        __Vdlyvlsb__ram__v1 = 8U;
        __Vdlyvdim0__ram__v1 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((4U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data3_write_m_r)) {
        __Vdlyvval__ram__v2 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[0U] 
                                        >> 0x10U));
        __Vdlyvset__ram__v2 = 1U;
        __Vdlyvlsb__ram__v2 = 0x10U;
        __Vdlyvdim0__ram__v2 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((8U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data3_write_m_r)) {
        __Vdlyvval__ram__v3 = (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[0U] 
                               >> 0x18U);
        __Vdlyvset__ram__v3 = 1U;
        __Vdlyvlsb__ram__v3 = 0x18U;
        __Vdlyvdim0__ram__v3 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x10U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data3_write_m_r)) {
        __Vdlyvval__ram__v4 = (0xffU & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[1U]);
        __Vdlyvset__ram__v4 = 1U;
        __Vdlyvlsb__ram__v4 = 0x20U;
        __Vdlyvdim0__ram__v4 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x20U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data3_write_m_r)) {
        __Vdlyvval__ram__v5 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[1U] 
                                        >> 8U));
        __Vdlyvset__ram__v5 = 1U;
        __Vdlyvlsb__ram__v5 = 0x28U;
        __Vdlyvdim0__ram__v5 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x40U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data3_write_m_r)) {
        __Vdlyvval__ram__v6 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[1U] 
                                        >> 0x10U));
        __Vdlyvset__ram__v6 = 1U;
        __Vdlyvlsb__ram__v6 = 0x30U;
        __Vdlyvdim0__ram__v6 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x80U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data3_write_m_r)) {
        __Vdlyvval__ram__v7 = (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[1U] 
                               >> 0x18U);
        __Vdlyvset__ram__v7 = 1U;
        __Vdlyvlsb__ram__v7 = 0x38U;
        __Vdlyvdim0__ram__v7 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    vlSelf->__PVT__ram_read1_q = vlSelf->ram[(0x7fU 
                                              & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                                 >> 3U))];
    vlSelf->__PVT__ram_read0_q = vlSelf->ram[(0x7fU 
                                              & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_x_r) 
                                                 >> 3U))];
    if (__Vdlyvset__ram__v0) {
        vlSelf->ram[__Vdlyvdim0__ram__v0] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v0))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v0]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v0)) 
                                                << (IData)(__Vdlyvlsb__ram__v0)));
    }
    if (__Vdlyvset__ram__v1) {
        vlSelf->ram[__Vdlyvdim0__ram__v1] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v1))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v1]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v1)) 
                                                << (IData)(__Vdlyvlsb__ram__v1)));
    }
    if (__Vdlyvset__ram__v2) {
        vlSelf->ram[__Vdlyvdim0__ram__v2] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v2))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v2]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v2)) 
                                                << (IData)(__Vdlyvlsb__ram__v2)));
    }
    if (__Vdlyvset__ram__v3) {
        vlSelf->ram[__Vdlyvdim0__ram__v3] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v3))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v3]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v3)) 
                                                << (IData)(__Vdlyvlsb__ram__v3)));
    }
    if (__Vdlyvset__ram__v4) {
        vlSelf->ram[__Vdlyvdim0__ram__v4] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v4))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v4]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v4)) 
                                                << (IData)(__Vdlyvlsb__ram__v4)));
    }
    if (__Vdlyvset__ram__v5) {
        vlSelf->ram[__Vdlyvdim0__ram__v5] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v5))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v5]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v5)) 
                                                << (IData)(__Vdlyvlsb__ram__v5)));
    }
    if (__Vdlyvset__ram__v6) {
        vlSelf->ram[__Vdlyvdim0__ram__v6] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v6))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v6]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v6)) 
                                                << (IData)(__Vdlyvlsb__ram__v6)));
    }
    if (__Vdlyvset__ram__v7) {
        vlSelf->ram[__Vdlyvdim0__ram__v7] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v7))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v7]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v7)) 
                                                << (IData)(__Vdlyvlsb__ram__v7)));
    }
}

VL_INLINE_OPT void Vtb_top_l2_cache_data_ram___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data3_1__0(Vtb_top_l2_cache_data_ram* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vtb_top_l2_cache_data_ram___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data3_1__0\n"); );
    // Init
    SData/*10:0*/ __Vdlyvdim0__ram__v0;
    __Vdlyvdim0__ram__v0 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v0;
    __Vdlyvlsb__ram__v0 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v0;
    __Vdlyvval__ram__v0 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v0;
    __Vdlyvset__ram__v0 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v1;
    __Vdlyvdim0__ram__v1 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v1;
    __Vdlyvlsb__ram__v1 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v1;
    __Vdlyvval__ram__v1 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v1;
    __Vdlyvset__ram__v1 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v2;
    __Vdlyvdim0__ram__v2 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v2;
    __Vdlyvlsb__ram__v2 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v2;
    __Vdlyvval__ram__v2 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v2;
    __Vdlyvset__ram__v2 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v3;
    __Vdlyvdim0__ram__v3 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v3;
    __Vdlyvlsb__ram__v3 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v3;
    __Vdlyvval__ram__v3 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v3;
    __Vdlyvset__ram__v3 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v4;
    __Vdlyvdim0__ram__v4 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v4;
    __Vdlyvlsb__ram__v4 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v4;
    __Vdlyvval__ram__v4 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v4;
    __Vdlyvset__ram__v4 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v5;
    __Vdlyvdim0__ram__v5 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v5;
    __Vdlyvlsb__ram__v5 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v5;
    __Vdlyvval__ram__v5 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v5;
    __Vdlyvset__ram__v5 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v6;
    __Vdlyvdim0__ram__v6 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v6;
    __Vdlyvlsb__ram__v6 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v6;
    __Vdlyvval__ram__v6 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v6;
    __Vdlyvset__ram__v6 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v7;
    __Vdlyvdim0__ram__v7 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v7;
    __Vdlyvlsb__ram__v7 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v7;
    __Vdlyvval__ram__v7 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v7;
    __Vdlyvset__ram__v7 = 0;
    // Body
    __Vdlyvset__ram__v0 = 0U;
    __Vdlyvset__ram__v1 = 0U;
    __Vdlyvset__ram__v2 = 0U;
    __Vdlyvset__ram__v3 = 0U;
    __Vdlyvset__ram__v4 = 0U;
    __Vdlyvset__ram__v5 = 0U;
    __Vdlyvset__ram__v6 = 0U;
    __Vdlyvset__ram__v7 = 0U;
    if ((0x100U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data3_write_m_r)) {
        __Vdlyvval__ram__v0 = (0xffU & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[2U]);
        __Vdlyvset__ram__v0 = 1U;
        __Vdlyvlsb__ram__v0 = 0U;
        __Vdlyvdim0__ram__v0 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x200U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data3_write_m_r)) {
        __Vdlyvval__ram__v1 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[2U] 
                                        >> 8U));
        __Vdlyvset__ram__v1 = 1U;
        __Vdlyvlsb__ram__v1 = 8U;
        __Vdlyvdim0__ram__v1 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x400U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data3_write_m_r)) {
        __Vdlyvval__ram__v2 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[2U] 
                                        >> 0x10U));
        __Vdlyvset__ram__v2 = 1U;
        __Vdlyvlsb__ram__v2 = 0x10U;
        __Vdlyvdim0__ram__v2 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x800U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data3_write_m_r)) {
        __Vdlyvval__ram__v3 = (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[2U] 
                               >> 0x18U);
        __Vdlyvset__ram__v3 = 1U;
        __Vdlyvlsb__ram__v3 = 0x18U;
        __Vdlyvdim0__ram__v3 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x1000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data3_write_m_r)) {
        __Vdlyvval__ram__v4 = (0xffU & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[3U]);
        __Vdlyvset__ram__v4 = 1U;
        __Vdlyvlsb__ram__v4 = 0x20U;
        __Vdlyvdim0__ram__v4 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x2000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data3_write_m_r)) {
        __Vdlyvval__ram__v5 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[3U] 
                                        >> 8U));
        __Vdlyvset__ram__v5 = 1U;
        __Vdlyvlsb__ram__v5 = 0x28U;
        __Vdlyvdim0__ram__v5 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x4000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data3_write_m_r)) {
        __Vdlyvval__ram__v6 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[3U] 
                                        >> 0x10U));
        __Vdlyvset__ram__v6 = 1U;
        __Vdlyvlsb__ram__v6 = 0x30U;
        __Vdlyvdim0__ram__v6 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x8000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data3_write_m_r)) {
        __Vdlyvval__ram__v7 = (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[3U] 
                               >> 0x18U);
        __Vdlyvset__ram__v7 = 1U;
        __Vdlyvlsb__ram__v7 = 0x38U;
        __Vdlyvdim0__ram__v7 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    vlSelf->__PVT__ram_read1_q = vlSelf->ram[(0x7fU 
                                              & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                                 >> 3U))];
    vlSelf->__PVT__ram_read0_q = vlSelf->ram[(0x7fU 
                                              & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_x_r) 
                                                 >> 3U))];
    if (__Vdlyvset__ram__v0) {
        vlSelf->ram[__Vdlyvdim0__ram__v0] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v0))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v0]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v0)) 
                                                << (IData)(__Vdlyvlsb__ram__v0)));
    }
    if (__Vdlyvset__ram__v1) {
        vlSelf->ram[__Vdlyvdim0__ram__v1] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v1))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v1]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v1)) 
                                                << (IData)(__Vdlyvlsb__ram__v1)));
    }
    if (__Vdlyvset__ram__v2) {
        vlSelf->ram[__Vdlyvdim0__ram__v2] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v2))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v2]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v2)) 
                                                << (IData)(__Vdlyvlsb__ram__v2)));
    }
    if (__Vdlyvset__ram__v3) {
        vlSelf->ram[__Vdlyvdim0__ram__v3] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v3))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v3]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v3)) 
                                                << (IData)(__Vdlyvlsb__ram__v3)));
    }
    if (__Vdlyvset__ram__v4) {
        vlSelf->ram[__Vdlyvdim0__ram__v4] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v4))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v4]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v4)) 
                                                << (IData)(__Vdlyvlsb__ram__v4)));
    }
    if (__Vdlyvset__ram__v5) {
        vlSelf->ram[__Vdlyvdim0__ram__v5] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v5))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v5]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v5)) 
                                                << (IData)(__Vdlyvlsb__ram__v5)));
    }
    if (__Vdlyvset__ram__v6) {
        vlSelf->ram[__Vdlyvdim0__ram__v6] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v6))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v6]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v6)) 
                                                << (IData)(__Vdlyvlsb__ram__v6)));
    }
    if (__Vdlyvset__ram__v7) {
        vlSelf->ram[__Vdlyvdim0__ram__v7] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v7))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v7]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v7)) 
                                                << (IData)(__Vdlyvlsb__ram__v7)));
    }
}

VL_INLINE_OPT void Vtb_top_l2_cache_data_ram___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data3_2__0(Vtb_top_l2_cache_data_ram* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vtb_top_l2_cache_data_ram___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data3_2__0\n"); );
    // Init
    SData/*10:0*/ __Vdlyvdim0__ram__v0;
    __Vdlyvdim0__ram__v0 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v0;
    __Vdlyvlsb__ram__v0 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v0;
    __Vdlyvval__ram__v0 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v0;
    __Vdlyvset__ram__v0 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v1;
    __Vdlyvdim0__ram__v1 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v1;
    __Vdlyvlsb__ram__v1 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v1;
    __Vdlyvval__ram__v1 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v1;
    __Vdlyvset__ram__v1 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v2;
    __Vdlyvdim0__ram__v2 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v2;
    __Vdlyvlsb__ram__v2 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v2;
    __Vdlyvval__ram__v2 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v2;
    __Vdlyvset__ram__v2 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v3;
    __Vdlyvdim0__ram__v3 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v3;
    __Vdlyvlsb__ram__v3 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v3;
    __Vdlyvval__ram__v3 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v3;
    __Vdlyvset__ram__v3 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v4;
    __Vdlyvdim0__ram__v4 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v4;
    __Vdlyvlsb__ram__v4 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v4;
    __Vdlyvval__ram__v4 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v4;
    __Vdlyvset__ram__v4 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v5;
    __Vdlyvdim0__ram__v5 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v5;
    __Vdlyvlsb__ram__v5 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v5;
    __Vdlyvval__ram__v5 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v5;
    __Vdlyvset__ram__v5 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v6;
    __Vdlyvdim0__ram__v6 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v6;
    __Vdlyvlsb__ram__v6 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v6;
    __Vdlyvval__ram__v6 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v6;
    __Vdlyvset__ram__v6 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v7;
    __Vdlyvdim0__ram__v7 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v7;
    __Vdlyvlsb__ram__v7 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v7;
    __Vdlyvval__ram__v7 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v7;
    __Vdlyvset__ram__v7 = 0;
    // Body
    __Vdlyvset__ram__v0 = 0U;
    __Vdlyvset__ram__v1 = 0U;
    __Vdlyvset__ram__v2 = 0U;
    __Vdlyvset__ram__v3 = 0U;
    __Vdlyvset__ram__v4 = 0U;
    __Vdlyvset__ram__v5 = 0U;
    __Vdlyvset__ram__v6 = 0U;
    __Vdlyvset__ram__v7 = 0U;
    if ((0x10000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data3_write_m_r)) {
        __Vdlyvval__ram__v0 = (0xffU & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[4U]);
        __Vdlyvset__ram__v0 = 1U;
        __Vdlyvlsb__ram__v0 = 0U;
        __Vdlyvdim0__ram__v0 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x20000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data3_write_m_r)) {
        __Vdlyvval__ram__v1 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[4U] 
                                        >> 8U));
        __Vdlyvset__ram__v1 = 1U;
        __Vdlyvlsb__ram__v1 = 8U;
        __Vdlyvdim0__ram__v1 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x40000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data3_write_m_r)) {
        __Vdlyvval__ram__v2 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[4U] 
                                        >> 0x10U));
        __Vdlyvset__ram__v2 = 1U;
        __Vdlyvlsb__ram__v2 = 0x10U;
        __Vdlyvdim0__ram__v2 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x80000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data3_write_m_r)) {
        __Vdlyvval__ram__v3 = (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[4U] 
                               >> 0x18U);
        __Vdlyvset__ram__v3 = 1U;
        __Vdlyvlsb__ram__v3 = 0x18U;
        __Vdlyvdim0__ram__v3 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x100000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data3_write_m_r)) {
        __Vdlyvval__ram__v4 = (0xffU & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[5U]);
        __Vdlyvset__ram__v4 = 1U;
        __Vdlyvlsb__ram__v4 = 0x20U;
        __Vdlyvdim0__ram__v4 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x200000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data3_write_m_r)) {
        __Vdlyvval__ram__v5 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[5U] 
                                        >> 8U));
        __Vdlyvset__ram__v5 = 1U;
        __Vdlyvlsb__ram__v5 = 0x28U;
        __Vdlyvdim0__ram__v5 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x400000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data3_write_m_r)) {
        __Vdlyvval__ram__v6 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[5U] 
                                        >> 0x10U));
        __Vdlyvset__ram__v6 = 1U;
        __Vdlyvlsb__ram__v6 = 0x30U;
        __Vdlyvdim0__ram__v6 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x800000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data3_write_m_r)) {
        __Vdlyvval__ram__v7 = (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[5U] 
                               >> 0x18U);
        __Vdlyvset__ram__v7 = 1U;
        __Vdlyvlsb__ram__v7 = 0x38U;
        __Vdlyvdim0__ram__v7 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    vlSelf->__PVT__ram_read1_q = vlSelf->ram[(0x7fU 
                                              & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                                 >> 3U))];
    vlSelf->__PVT__ram_read0_q = vlSelf->ram[(0x7fU 
                                              & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_x_r) 
                                                 >> 3U))];
    if (__Vdlyvset__ram__v0) {
        vlSelf->ram[__Vdlyvdim0__ram__v0] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v0))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v0]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v0)) 
                                                << (IData)(__Vdlyvlsb__ram__v0)));
    }
    if (__Vdlyvset__ram__v1) {
        vlSelf->ram[__Vdlyvdim0__ram__v1] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v1))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v1]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v1)) 
                                                << (IData)(__Vdlyvlsb__ram__v1)));
    }
    if (__Vdlyvset__ram__v2) {
        vlSelf->ram[__Vdlyvdim0__ram__v2] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v2))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v2]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v2)) 
                                                << (IData)(__Vdlyvlsb__ram__v2)));
    }
    if (__Vdlyvset__ram__v3) {
        vlSelf->ram[__Vdlyvdim0__ram__v3] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v3))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v3]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v3)) 
                                                << (IData)(__Vdlyvlsb__ram__v3)));
    }
    if (__Vdlyvset__ram__v4) {
        vlSelf->ram[__Vdlyvdim0__ram__v4] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v4))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v4]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v4)) 
                                                << (IData)(__Vdlyvlsb__ram__v4)));
    }
    if (__Vdlyvset__ram__v5) {
        vlSelf->ram[__Vdlyvdim0__ram__v5] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v5))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v5]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v5)) 
                                                << (IData)(__Vdlyvlsb__ram__v5)));
    }
    if (__Vdlyvset__ram__v6) {
        vlSelf->ram[__Vdlyvdim0__ram__v6] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v6))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v6]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v6)) 
                                                << (IData)(__Vdlyvlsb__ram__v6)));
    }
    if (__Vdlyvset__ram__v7) {
        vlSelf->ram[__Vdlyvdim0__ram__v7] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v7))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v7]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v7)) 
                                                << (IData)(__Vdlyvlsb__ram__v7)));
    }
}

VL_INLINE_OPT void Vtb_top_l2_cache_data_ram___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data3_3__0(Vtb_top_l2_cache_data_ram* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vtb_top_l2_cache_data_ram___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data3_3__0\n"); );
    // Init
    SData/*10:0*/ __Vdlyvdim0__ram__v0;
    __Vdlyvdim0__ram__v0 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v0;
    __Vdlyvlsb__ram__v0 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v0;
    __Vdlyvval__ram__v0 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v0;
    __Vdlyvset__ram__v0 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v1;
    __Vdlyvdim0__ram__v1 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v1;
    __Vdlyvlsb__ram__v1 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v1;
    __Vdlyvval__ram__v1 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v1;
    __Vdlyvset__ram__v1 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v2;
    __Vdlyvdim0__ram__v2 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v2;
    __Vdlyvlsb__ram__v2 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v2;
    __Vdlyvval__ram__v2 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v2;
    __Vdlyvset__ram__v2 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v3;
    __Vdlyvdim0__ram__v3 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v3;
    __Vdlyvlsb__ram__v3 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v3;
    __Vdlyvval__ram__v3 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v3;
    __Vdlyvset__ram__v3 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v4;
    __Vdlyvdim0__ram__v4 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v4;
    __Vdlyvlsb__ram__v4 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v4;
    __Vdlyvval__ram__v4 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v4;
    __Vdlyvset__ram__v4 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v5;
    __Vdlyvdim0__ram__v5 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v5;
    __Vdlyvlsb__ram__v5 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v5;
    __Vdlyvval__ram__v5 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v5;
    __Vdlyvset__ram__v5 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v6;
    __Vdlyvdim0__ram__v6 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v6;
    __Vdlyvlsb__ram__v6 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v6;
    __Vdlyvval__ram__v6 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v6;
    __Vdlyvset__ram__v6 = 0;
    SData/*10:0*/ __Vdlyvdim0__ram__v7;
    __Vdlyvdim0__ram__v7 = 0;
    CData/*5:0*/ __Vdlyvlsb__ram__v7;
    __Vdlyvlsb__ram__v7 = 0;
    CData/*7:0*/ __Vdlyvval__ram__v7;
    __Vdlyvval__ram__v7 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v7;
    __Vdlyvset__ram__v7 = 0;
    // Body
    __Vdlyvset__ram__v0 = 0U;
    __Vdlyvset__ram__v1 = 0U;
    __Vdlyvset__ram__v2 = 0U;
    __Vdlyvset__ram__v3 = 0U;
    __Vdlyvset__ram__v4 = 0U;
    __Vdlyvset__ram__v5 = 0U;
    __Vdlyvset__ram__v6 = 0U;
    __Vdlyvset__ram__v7 = 0U;
    if ((0x1000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data3_write_m_r)) {
        __Vdlyvval__ram__v0 = (0xffU & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[6U]);
        __Vdlyvset__ram__v0 = 1U;
        __Vdlyvlsb__ram__v0 = 0U;
        __Vdlyvdim0__ram__v0 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x2000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data3_write_m_r)) {
        __Vdlyvval__ram__v1 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[6U] 
                                        >> 8U));
        __Vdlyvset__ram__v1 = 1U;
        __Vdlyvlsb__ram__v1 = 8U;
        __Vdlyvdim0__ram__v1 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x4000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data3_write_m_r)) {
        __Vdlyvval__ram__v2 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[6U] 
                                        >> 0x10U));
        __Vdlyvset__ram__v2 = 1U;
        __Vdlyvlsb__ram__v2 = 0x10U;
        __Vdlyvdim0__ram__v2 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x8000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data3_write_m_r)) {
        __Vdlyvval__ram__v3 = (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[6U] 
                               >> 0x18U);
        __Vdlyvset__ram__v3 = 1U;
        __Vdlyvlsb__ram__v3 = 0x18U;
        __Vdlyvdim0__ram__v3 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x10000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data3_write_m_r)) {
        __Vdlyvval__ram__v4 = (0xffU & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[7U]);
        __Vdlyvset__ram__v4 = 1U;
        __Vdlyvlsb__ram__v4 = 0x20U;
        __Vdlyvdim0__ram__v4 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x20000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data3_write_m_r)) {
        __Vdlyvval__ram__v5 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[7U] 
                                        >> 8U));
        __Vdlyvset__ram__v5 = 1U;
        __Vdlyvlsb__ram__v5 = 0x28U;
        __Vdlyvdim0__ram__v5 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((0x40000000U & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data3_write_m_r)) {
        __Vdlyvval__ram__v6 = (0xffU & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[7U] 
                                        >> 0x10U));
        __Vdlyvset__ram__v6 = 1U;
        __Vdlyvlsb__ram__v6 = 0x30U;
        __Vdlyvdim0__ram__v6 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    if ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data3_write_m_r 
         >> 0x1fU)) {
        __Vdlyvval__ram__v7 = (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data0_data_in_m_w[7U] 
                               >> 0x18U);
        __Vdlyvset__ram__v7 = 1U;
        __Vdlyvlsb__ram__v7 = 0x38U;
        __Vdlyvdim0__ram__v7 = (0x7fU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                         >> 3U));
    }
    vlSelf->__PVT__ram_read1_q = vlSelf->ram[(0x7fU 
                                              & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_m_r) 
                                                 >> 3U))];
    vlSelf->__PVT__ram_read0_q = vlSelf->ram[(0x7fU 
                                              & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__data_addr_x_r) 
                                                 >> 3U))];
    if (__Vdlyvset__ram__v0) {
        vlSelf->ram[__Vdlyvdim0__ram__v0] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v0))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v0]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v0)) 
                                                << (IData)(__Vdlyvlsb__ram__v0)));
    }
    if (__Vdlyvset__ram__v1) {
        vlSelf->ram[__Vdlyvdim0__ram__v1] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v1))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v1]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v1)) 
                                                << (IData)(__Vdlyvlsb__ram__v1)));
    }
    if (__Vdlyvset__ram__v2) {
        vlSelf->ram[__Vdlyvdim0__ram__v2] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v2))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v2]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v2)) 
                                                << (IData)(__Vdlyvlsb__ram__v2)));
    }
    if (__Vdlyvset__ram__v3) {
        vlSelf->ram[__Vdlyvdim0__ram__v3] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v3))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v3]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v3)) 
                                                << (IData)(__Vdlyvlsb__ram__v3)));
    }
    if (__Vdlyvset__ram__v4) {
        vlSelf->ram[__Vdlyvdim0__ram__v4] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v4))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v4]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v4)) 
                                                << (IData)(__Vdlyvlsb__ram__v4)));
    }
    if (__Vdlyvset__ram__v5) {
        vlSelf->ram[__Vdlyvdim0__ram__v5] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v5))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v5]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v5)) 
                                                << (IData)(__Vdlyvlsb__ram__v5)));
    }
    if (__Vdlyvset__ram__v6) {
        vlSelf->ram[__Vdlyvdim0__ram__v6] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v6))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v6]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v6)) 
                                                << (IData)(__Vdlyvlsb__ram__v6)));
    }
    if (__Vdlyvset__ram__v7) {
        vlSelf->ram[__Vdlyvdim0__ram__v7] = (((~ (0xffULL 
                                                  << (IData)(__Vdlyvlsb__ram__v7))) 
                                              & vlSelf->ram
                                              [__Vdlyvdim0__ram__v7]) 
                                             | ((QData)((IData)(__Vdlyvval__ram__v7)) 
                                                << (IData)(__Vdlyvlsb__ram__v7)));
    }
}
