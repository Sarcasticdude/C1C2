// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vtb_top.h for the primary calling header

#include "Vtb_top__pch.h"
#include "Vtb_top__Syms.h"
#include "Vtb_top_l2_cache_tag_ram.h"

VL_INLINE_OPT void Vtb_top_l2_cache_tag_ram___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_tag0__0(Vtb_top_l2_cache_tag_ram* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vtb_top_l2_cache_tag_ram___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_tag0__0\n"); );
    // Init
    SData/*10:0*/ __Vdlyvdim0__ram__v0;
    __Vdlyvdim0__ram__v0 = 0;
    IData/*21:0*/ __Vdlyvval__ram__v0;
    __Vdlyvval__ram__v0 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v0;
    __Vdlyvset__ram__v0 = 0;
    // Body
    __Vdlyvset__ram__v0 = 0U;
    if (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__tag0_write_m_r) {
        __Vdlyvval__ram__v0 = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__tag_data_in_m_r;
        __Vdlyvset__ram__v0 = 1U;
        __Vdlyvdim0__ram__v0 = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__tag_addr_m_r;
    }
    vlSelf->__PVT__data0_bypass_q = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__tag_data_in_m_r;
    vlSelf->__PVT__ram_read0_q = vlSelf->ram[vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__tag_addr_x_r];
    vlSelf->__PVT__data0_wr_q = ((IData)(vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) 
                                 & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__tag0_write_m_r) 
                                    & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__tag_addr_m_r) 
                                       == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__tag_addr_x_r))));
    if (__Vdlyvset__ram__v0) {
        vlSelf->ram[__Vdlyvdim0__ram__v0] = __Vdlyvval__ram__v0;
    }
    vlSelf->__PVT__data0_o = ((IData)(vlSelf->__PVT__data0_wr_q)
                               ? vlSelf->__PVT__data0_bypass_q
                               : vlSelf->__PVT__ram_read0_q);
}

VL_INLINE_OPT void Vtb_top_l2_cache_tag_ram___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_tag1__0(Vtb_top_l2_cache_tag_ram* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vtb_top_l2_cache_tag_ram___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_tag1__0\n"); );
    // Init
    SData/*10:0*/ __Vdlyvdim0__ram__v0;
    __Vdlyvdim0__ram__v0 = 0;
    IData/*21:0*/ __Vdlyvval__ram__v0;
    __Vdlyvval__ram__v0 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v0;
    __Vdlyvset__ram__v0 = 0;
    // Body
    __Vdlyvset__ram__v0 = 0U;
    if (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__tag1_write_m_r) {
        __Vdlyvval__ram__v0 = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__tag_data_in_m_r;
        __Vdlyvset__ram__v0 = 1U;
        __Vdlyvdim0__ram__v0 = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__tag_addr_m_r;
    }
    vlSelf->__PVT__data0_bypass_q = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__tag_data_in_m_r;
    vlSelf->__PVT__ram_read0_q = vlSelf->ram[vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__tag_addr_x_r];
    vlSelf->__PVT__data0_wr_q = ((IData)(vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) 
                                 & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__tag1_write_m_r) 
                                    & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__tag_addr_m_r) 
                                       == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__tag_addr_x_r))));
    if (__Vdlyvset__ram__v0) {
        vlSelf->ram[__Vdlyvdim0__ram__v0] = __Vdlyvval__ram__v0;
    }
    vlSelf->__PVT__data0_o = ((IData)(vlSelf->__PVT__data0_wr_q)
                               ? vlSelf->__PVT__data0_bypass_q
                               : vlSelf->__PVT__ram_read0_q);
}

VL_INLINE_OPT void Vtb_top_l2_cache_tag_ram___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_tag2__0(Vtb_top_l2_cache_tag_ram* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vtb_top_l2_cache_tag_ram___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_tag2__0\n"); );
    // Init
    SData/*10:0*/ __Vdlyvdim0__ram__v0;
    __Vdlyvdim0__ram__v0 = 0;
    IData/*21:0*/ __Vdlyvval__ram__v0;
    __Vdlyvval__ram__v0 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v0;
    __Vdlyvset__ram__v0 = 0;
    // Body
    __Vdlyvset__ram__v0 = 0U;
    if (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__tag2_write_m_r) {
        __Vdlyvval__ram__v0 = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__tag_data_in_m_r;
        __Vdlyvset__ram__v0 = 1U;
        __Vdlyvdim0__ram__v0 = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__tag_addr_m_r;
    }
    vlSelf->__PVT__data0_bypass_q = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__tag_data_in_m_r;
    vlSelf->__PVT__ram_read0_q = vlSelf->ram[vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__tag_addr_x_r];
    vlSelf->__PVT__data0_wr_q = ((IData)(vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) 
                                 & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__tag2_write_m_r) 
                                    & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__tag_addr_m_r) 
                                       == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__tag_addr_x_r))));
    if (__Vdlyvset__ram__v0) {
        vlSelf->ram[__Vdlyvdim0__ram__v0] = __Vdlyvval__ram__v0;
    }
    vlSelf->__PVT__data0_o = ((IData)(vlSelf->__PVT__data0_wr_q)
                               ? vlSelf->__PVT__data0_bypass_q
                               : vlSelf->__PVT__ram_read0_q);
}

VL_INLINE_OPT void Vtb_top_l2_cache_tag_ram___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_tag3__0(Vtb_top_l2_cache_tag_ram* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vtb_top_l2_cache_tag_ram___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_tag3__0\n"); );
    // Init
    SData/*10:0*/ __Vdlyvdim0__ram__v0;
    __Vdlyvdim0__ram__v0 = 0;
    IData/*21:0*/ __Vdlyvval__ram__v0;
    __Vdlyvval__ram__v0 = 0;
    CData/*0:0*/ __Vdlyvset__ram__v0;
    __Vdlyvset__ram__v0 = 0;
    // Body
    __Vdlyvset__ram__v0 = 0U;
    if (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__tag3_write_m_r) {
        __Vdlyvval__ram__v0 = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__tag_data_in_m_r;
        __Vdlyvset__ram__v0 = 1U;
        __Vdlyvdim0__ram__v0 = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__tag_addr_m_r;
    }
    vlSelf->__PVT__data0_bypass_q = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__tag_data_in_m_r;
    vlSelf->__PVT__ram_read0_q = vlSelf->ram[vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__tag_addr_x_r];
    vlSelf->__PVT__data0_wr_q = ((IData)(vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) 
                                 & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__tag3_write_m_r) 
                                    & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__tag_addr_m_r) 
                                       == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__tag_addr_x_r))));
    if (__Vdlyvset__ram__v0) {
        vlSelf->ram[__Vdlyvdim0__ram__v0] = __Vdlyvval__ram__v0;
    }
    vlSelf->__PVT__data0_o = ((IData)(vlSelf->__PVT__data0_wr_q)
                               ? vlSelf->__PVT__data0_bypass_q
                               : vlSelf->__PVT__ram_read0_q);
}
