// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vtb_top.h for the primary calling header

#include "Vtb_top__pch.h"
#include "Vtb_top__Syms.h"
#include "Vtb_top_l2_cache_core_vipt.h"

bool Vtb_top_l2_cache_core_vipt::addr_hit_way0(uint32_t addr) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                Vtb_top_l2_cache_core_vipt::addr_hit_way0\n"); );
    VL_OUT8(addr_hit_way0__Vfuncrtn,0,0);
    // Body
    this->__PVT__addr_hit_way0__Vstatic__tag_data = 
        vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_tag0.ram
        [(0x7fU & (addr >> 5U))];
    addr_hit_way0__Vfuncrtn = ((this->__PVT__addr_hit_way0__Vstatic__tag_data 
                                >> 0x15U) & ((0xfffffU 
                                              & this->__PVT__addr_hit_way0__Vstatic__tag_data) 
                                             == (addr 
                                                 >> 0xcU)));
    // Final
    return (addr_hit_way0__Vfuncrtn);
}

bool Vtb_top_l2_cache_core_vipt::addr_hit_way1(uint32_t addr) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                Vtb_top_l2_cache_core_vipt::addr_hit_way1\n"); );
    VL_OUT8(addr_hit_way1__Vfuncrtn,0,0);
    // Body
    this->__PVT__addr_hit_way1__Vstatic__tag_data = 
        vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_tag1.ram
        [(0x7fU & (addr >> 5U))];
    addr_hit_way1__Vfuncrtn = ((this->__PVT__addr_hit_way1__Vstatic__tag_data 
                                >> 0x15U) & ((0xfffffU 
                                              & this->__PVT__addr_hit_way1__Vstatic__tag_data) 
                                             == (addr 
                                                 >> 0xcU)));
    // Final
    return (addr_hit_way1__Vfuncrtn);
}

uint32_t Vtb_top_l2_cache_core_vipt::data_way0(uint32_t addr) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                Vtb_top_l2_cache_core_vipt::data_way0\n"); );
    VL_OUT(data_way0__Vfuncrtn,31,0);
    // Body
    data_way0__Vfuncrtn = ((8U & addr) ? ((4U & addr)
                                           ? (IData)(
                                                     vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data0_3.ram
                                                     [
                                                     (0x7fU 
                                                      & (addr 
                                                         >> 5U))])
                                           : (IData)(
                                                     vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data0_2.ram
                                                     [
                                                     (0x7fU 
                                                      & (addr 
                                                         >> 5U))]))
                            : ((4U & addr) ? (IData)(
                                                     vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data0_1.ram
                                                     [
                                                     (0x7fU 
                                                      & (addr 
                                                         >> 5U))])
                                : (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data0_0.ram
                                          [(0x7fU & 
                                            (addr >> 5U))])));
    // Final
    return (data_way0__Vfuncrtn);
}

uint32_t Vtb_top_l2_cache_core_vipt::data_way1(uint32_t addr) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                Vtb_top_l2_cache_core_vipt::data_way1\n"); );
    VL_OUT(data_way1__Vfuncrtn,31,0);
    // Body
    data_way1__Vfuncrtn = ((8U & addr) ? ((4U & addr)
                                           ? (IData)(
                                                     vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data1_3.ram
                                                     [
                                                     (0x7fU 
                                                      & (addr 
                                                         >> 5U))])
                                           : (IData)(
                                                     vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data1_2.ram
                                                     [
                                                     (0x7fU 
                                                      & (addr 
                                                         >> 5U))]))
                            : ((4U & addr) ? (IData)(
                                                     vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data1_1.ram
                                                     [
                                                     (0x7fU 
                                                      & (addr 
                                                         >> 5U))])
                                : (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data1_0.ram
                                          [(0x7fU & 
                                            (addr >> 5U))])));
    // Final
    return (data_way1__Vfuncrtn);
}

VL_INLINE_OPT void Vtb_top_l2_cache_core_vipt___act_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__0(Vtb_top_l2_cache_core_vipt* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                Vtb_top_l2_cache_core_vipt___act_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__0\n"); );
    // Body
    vlSelf->__PVT__tag_addr_x_r = (0x7fU & (((3U == (IData)(vlSelf->__PVT__state_q)) 
                                             & (3U 
                                                == (IData)(vlSelf->__PVT__next_state_r)))
                                             ? ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dcache_mode_pipt)
                                                 ? (IData)(
                                                           (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dcache_addr_muxed 
                                                            >> 5U))
                                                 : (IData)(
                                                           (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dcache_addr_muxed 
                                                            >> 5U)))
                                             : ((IData)(vlSelf->__PVT__flushing_q)
                                                 ? (IData)(vlSelf->__PVT__flush_addr_q)
                                                 : 
                                                ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dcache_mode_pipt)
                                                  ? 
                                                 (vlSelf->__PVT__inport_paddr_m_q 
                                                  >> 5U)
                                                  : 
                                                 (vlSelf->__PVT__inport_addr_m_q 
                                                  >> 5U)))));
    vlSelf->__PVT__inport_accept_r = 0U;
    if ((3U == (IData)(vlSelf->__PVT__state_q))) {
        vlSelf->__PVT__inport_accept_r = (1U & ((~ 
                                                 (((IData)(vlSelf->__PVT__inport_rd_m_q) 
                                                   | (0U 
                                                      != (IData)(vlSelf->__PVT__inport_wr_m_q))) 
                                                  & (~ (IData)(vlSelf->__PVT__tag_hit_any_m_w)))) 
                                                & (~ 
                                                   (((0U 
                                                      != (IData)(vlSelf->__PVT__inport_wr_m_q)) 
                                                     & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dcache_rd_gated)) 
                                                    & ((0x1fffffffU 
                                                        & (IData)(
                                                                  (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dcache_addr_muxed 
                                                                   >> 3U))) 
                                                       == 
                                                       (vlSelf->__PVT__inport_addr_m_q 
                                                        >> 3U))))));
    }
    if (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dcache_mode_pipt) {
        vlSelf->__PVT__data_addr_x_r = (0x3ffU & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dcache_addr_muxed 
                                                          >> 2U)));
        vlSelf->__PVT__data_addr_m_r = (0x3ffU & (vlSelf->__PVT__inport_paddr_m_q 
                                                  >> 2U));
    } else {
        vlSelf->__PVT__data_addr_x_r = (0x3ffU & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dcache_addr_muxed 
                                                          >> 2U)));
        vlSelf->__PVT__data_addr_m_r = (0x3ffU & (vlSelf->__PVT__inport_addr_m_q 
                                                  >> 2U));
    }
    if (((6U == (IData)(vlSelf->__PVT__state_q)) | 
         (7U == (IData)(vlSelf->__PVT__state_q)))) {
        vlSelf->__PVT__data_addr_x_r = vlSelf->__PVT__data_write_addr_q;
        vlSelf->__PVT__data_addr_m_r = vlSelf->__PVT__data_addr_x_r;
    } else if (((2U == (IData)(vlSelf->__PVT__state_q)) 
                | (0U == (IData)(vlSelf->__PVT__state_q)))) {
        vlSelf->__PVT__data_addr_x_r = ((IData)(vlSelf->__PVT__flush_addr_q) 
                                        << 3U);
        vlSelf->__PVT__data_addr_m_r = vlSelf->__PVT__data_addr_x_r;
    } else if (((7U != (IData)(vlSelf->__PVT__state_q)) 
                & (7U == (IData)(vlSelf->__PVT__next_state_r)))) {
        vlSelf->__PVT__data_addr_x_r = (0x3f8U & (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dcache_mode_pipt)
                                                    ? 
                                                   (vlSelf->__PVT__inport_paddr_m_q 
                                                    >> 5U)
                                                    : 
                                                   (vlSelf->__PVT__inport_addr_m_q 
                                                    >> 5U)) 
                                                  << 3U));
        vlSelf->__PVT__data_addr_m_r = vlSelf->__PVT__data_addr_x_r;
    } else if ((4U == (IData)(vlSelf->__PVT__state_q))) {
        vlSelf->__PVT__data_addr_x_r = (0x3ffU & (vlSelf->__PVT__inport_addr_m_q 
                                                  >> 2U));
    } else {
        vlSelf->__PVT__data_addr_m_r = (0x3ffU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dcache_mode_pipt)
                                                   ? 
                                                  (vlSelf->__PVT__inport_paddr_m_q 
                                                   >> 2U)
                                                   : 
                                                  (vlSelf->__PVT__inport_addr_m_q 
                                                   >> 2U)));
    }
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
    vlSelf->__PVT__data_r = ((4U & (IData)(vlSelf->__PVT__data_addr_x_r))
                              ? ((2U & (IData)(vlSelf->__PVT__data_addr_x_r))
                                  ? (((QData)((IData)(
                                                      vlSelf->__PVT__data_wide_r[7U])) 
                                      << 0x20U) | (QData)((IData)(
                                                                  vlSelf->__PVT__data_wide_r[6U])))
                                  : (((QData)((IData)(
                                                      vlSelf->__PVT__data_wide_r[5U])) 
                                      << 0x20U) | (QData)((IData)(
                                                                  vlSelf->__PVT__data_wide_r[4U]))))
                              : ((2U & (IData)(vlSelf->__PVT__data_addr_x_r))
                                  ? (((QData)((IData)(
                                                      vlSelf->__PVT__data_wide_r[3U])) 
                                      << 0x20U) | (QData)((IData)(
                                                                  vlSelf->__PVT__data_wide_r[2U])))
                                  : (((QData)((IData)(
                                                      vlSelf->__PVT__data_wide_r[1U])) 
                                      << 0x20U) | (QData)((IData)(
                                                                  vlSelf->__PVT__data_wide_r[0U])))));
}

extern const VlWide<8>/*255:0*/ Vtb_top__ConstPool__CONST_h9e67c271_0;
extern const VlUnpacked<VlWide<3>/*79:0*/, 16> Vtb_top__ConstPool__TABLE_h331a08e2_0;

VL_INLINE_OPT void Vtb_top_l2_cache_core_vipt___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__0(Vtb_top_l2_cache_core_vipt* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                Vtb_top_l2_cache_core_vipt___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__0\n"); );
    // Init
    CData/*0:0*/ __VdfgExtracted_h444a7009__1;
    __VdfgExtracted_h444a7009__1 = 0;
    CData/*0:0*/ __VdfgExtracted_h1396f726__1;
    __VdfgExtracted_h1396f726__1 = 0;
    CData/*0:0*/ __VdfgExtracted_h79699eeb__1;
    __VdfgExtracted_h79699eeb__1 = 0;
    CData/*0:0*/ __VdfgExtracted_h19ba3d14__1;
    __VdfgExtracted_h19ba3d14__1 = 0;
    CData/*3:0*/ __Vtableidx1;
    __Vtableidx1 = 0;
    SData/*9:0*/ __Vdly__data_write_addr_q;
    __Vdly__data_write_addr_q = 0;
    CData/*6:0*/ __Vdly__flush_addr_q;
    __Vdly__flush_addr_q = 0;
    CData/*1:0*/ __Vdly__replace_way_q;
    __Vdly__replace_way_q = 0;
    // Body
    __Vdly__flush_addr_q = vlSelf->__PVT__flush_addr_q;
    __Vdly__replace_way_q = vlSelf->__PVT__replace_way_q;
    __Vdly__data_write_addr_q = vlSelf->__PVT__data_write_addr_q;
    vlSelf->__PVT__data0_data_out_m_w[0U] = (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data0_0.__PVT__ram_read0_q);
    vlSelf->__PVT__data0_data_out_m_w[1U] = (IData)(
                                                    (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data0_0.__PVT__ram_read0_q 
                                                     >> 0x20U));
    vlSelf->__PVT__data0_data_out_m_w[2U] = (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data0_1.__PVT__ram_read0_q);
    vlSelf->__PVT__data0_data_out_m_w[3U] = (IData)(
                                                    (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data0_1.__PVT__ram_read0_q 
                                                     >> 0x20U));
    vlSelf->__PVT__data0_data_out_m_w[4U] = (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data0_2.__PVT__ram_read0_q);
    vlSelf->__PVT__data0_data_out_m_w[5U] = (IData)(
                                                    (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data0_2.__PVT__ram_read0_q 
                                                     >> 0x20U));
    vlSelf->__PVT__data0_data_out_m_w[6U] = (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data0_3.__PVT__ram_read0_q);
    vlSelf->__PVT__data0_data_out_m_w[7U] = (IData)(
                                                    (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data0_3.__PVT__ram_read0_q 
                                                     >> 0x20U));
    vlSelf->__PVT__data1_data_out_m_w[0U] = (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data1_0.__PVT__ram_read0_q);
    vlSelf->__PVT__data1_data_out_m_w[1U] = (IData)(
                                                    (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data1_0.__PVT__ram_read0_q 
                                                     >> 0x20U));
    vlSelf->__PVT__data1_data_out_m_w[2U] = (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data1_1.__PVT__ram_read0_q);
    vlSelf->__PVT__data1_data_out_m_w[3U] = (IData)(
                                                    (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data1_1.__PVT__ram_read0_q 
                                                     >> 0x20U));
    vlSelf->__PVT__data1_data_out_m_w[4U] = (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data1_2.__PVT__ram_read0_q);
    vlSelf->__PVT__data1_data_out_m_w[5U] = (IData)(
                                                    (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data1_2.__PVT__ram_read0_q 
                                                     >> 0x20U));
    vlSelf->__PVT__data1_data_out_m_w[6U] = (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data1_3.__PVT__ram_read0_q);
    vlSelf->__PVT__data1_data_out_m_w[7U] = (IData)(
                                                    (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data1_3.__PVT__ram_read0_q 
                                                     >> 0x20U));
    vlSelf->__PVT__data2_data_out_m_w[0U] = (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data2_0.__PVT__ram_read0_q);
    vlSelf->__PVT__data2_data_out_m_w[1U] = (IData)(
                                                    (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data2_0.__PVT__ram_read0_q 
                                                     >> 0x20U));
    vlSelf->__PVT__data2_data_out_m_w[2U] = (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data2_1.__PVT__ram_read0_q);
    vlSelf->__PVT__data2_data_out_m_w[3U] = (IData)(
                                                    (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data2_1.__PVT__ram_read0_q 
                                                     >> 0x20U));
    vlSelf->__PVT__data2_data_out_m_w[4U] = (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data2_2.__PVT__ram_read0_q);
    vlSelf->__PVT__data2_data_out_m_w[5U] = (IData)(
                                                    (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data2_2.__PVT__ram_read0_q 
                                                     >> 0x20U));
    vlSelf->__PVT__data2_data_out_m_w[6U] = (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data2_3.__PVT__ram_read0_q);
    vlSelf->__PVT__data2_data_out_m_w[7U] = (IData)(
                                                    (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data2_3.__PVT__ram_read0_q 
                                                     >> 0x20U));
    vlSelf->__PVT__data3_data_out_m_w[0U] = (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data3_0.__PVT__ram_read0_q);
    vlSelf->__PVT__data3_data_out_m_w[1U] = (IData)(
                                                    (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data3_0.__PVT__ram_read0_q 
                                                     >> 0x20U));
    vlSelf->__PVT__data3_data_out_m_w[2U] = (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data3_1.__PVT__ram_read0_q);
    vlSelf->__PVT__data3_data_out_m_w[3U] = (IData)(
                                                    (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data3_1.__PVT__ram_read0_q 
                                                     >> 0x20U));
    vlSelf->__PVT__data3_data_out_m_w[4U] = (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data3_2.__PVT__ram_read0_q);
    vlSelf->__PVT__data3_data_out_m_w[5U] = (IData)(
                                                    (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data3_2.__PVT__ram_read0_q 
                                                     >> 0x20U));
    vlSelf->__PVT__data3_data_out_m_w[6U] = (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data3_3.__PVT__ram_read0_q);
    vlSelf->__PVT__data3_data_out_m_w[7U] = (IData)(
                                                    (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_data3_3.__PVT__ram_read0_q 
                                                     >> 0x20U));
    __VdfgExtracted_h444a7009__1 = (IData)((0x300000U 
                                            == (0x300000U 
                                                & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_tag0.__PVT__data0_o)));
    __VdfgExtracted_h1396f726__1 = (IData)((0x300000U 
                                            == (0x300000U 
                                                & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_tag1.__PVT__data0_o)));
    __VdfgExtracted_h79699eeb__1 = (IData)((0x300000U 
                                            == (0x300000U 
                                                & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_tag2.__PVT__data0_o)));
    __VdfgExtracted_h19ba3d14__1 = (IData)((0x300000U 
                                            == (0x300000U 
                                                & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_tag3.__PVT__data0_o)));
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if (((0U != (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dcache_wr_gated)) 
             & (IData)(vlSelf->__PVT__inport_accept_r))) {
            vlSelf->__PVT__stats_write_q = ((IData)(1U) 
                                            + vlSelf->__PVT__stats_write_q);
        }
        if (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dcache_rd_gated) 
             & (IData)(vlSelf->__PVT__inport_accept_r))) {
            vlSelf->__PVT__stats_read_q = ((IData)(1U) 
                                           + vlSelf->__PVT__stats_read_q);
        }
        if ((3U != (IData)(vlSelf->__PVT__state_q))) {
            vlSelf->__PVT__stats_stalls_q = ((IData)(1U) 
                                             + vlSelf->__PVT__stats_stalls_q);
        }
        if (((7U == (IData)(vlSelf->__PVT__state_q)) 
             & (8U == (IData)(vlSelf->__PVT__next_state_r)))) {
            vlSelf->__PVT__stats_evict_q = ((IData)(1U) 
                                            + vlSelf->__PVT__stats_evict_q);
        }
        if (((0U == (IData)(vlSelf->__PVT__state_q)) 
             | ((2U == (IData)(vlSelf->__PVT__state_q)) 
                & (1U == (IData)(vlSelf->__PVT__next_state_r))))) {
            __Vdly__flush_addr_q = (0x7fU & ((IData)(1U) 
                                             + (IData)(vlSelf->__PVT__flush_addr_q)));
        } else if ((3U == (IData)(vlSelf->__PVT__state_q))) {
            __Vdly__flush_addr_q = 0U;
        }
        if ((((3U == (IData)(vlSelf->__PVT__state_q)) 
              & ((IData)(vlSelf->__PVT__inport_rd_m_q) 
                 | (0U != (IData)(vlSelf->__PVT__inport_wr_m_q)))) 
             & (IData)(vlSelf->__PVT__tag_hit_any_m_w))) {
            vlSelf->__PVT__stats_hit_q = ((IData)(1U) 
                                          + vlSelf->__PVT__stats_hit_q);
        }
        if (((5U == (IData)(vlSelf->__PVT__state_q)) 
             | (4U == (IData)(vlSelf->__PVT__state_q)))) {
            __Vdly__replace_way_q = (3U & ((IData)(1U) 
                                           + (IData)(vlSelf->__PVT__replace_way_q)));
        } else if (((((IData)(vlSelf->__PVT__flushing_q) 
                      & (IData)(vlSelf->__PVT__tag_dirty_any_m_w)) 
                     & (~ (IData)(vlSelf->__PVT__evict_way_w))) 
                    & (1U != (IData)(vlSelf->__PVT__state_q)))) {
            __Vdly__replace_way_q = (3U & ((IData)(1U) 
                                           + (IData)(vlSelf->__PVT__replace_way_q)));
        } else if (((8U == (IData)(vlSelf->__PVT__state_q)) 
                    & (1U == (IData)(vlSelf->__PVT__next_state_r)))) {
            __Vdly__replace_way_q = 0U;
        } else if (((2U == (IData)(vlSelf->__PVT__state_q)) 
                    & (3U == (IData)(vlSelf->__PVT__next_state_r)))) {
            __Vdly__replace_way_q = 0U;
        } else if (((3U == (IData)(vlSelf->__PVT__state_q)) 
                    & (1U == (IData)(vlSelf->__PVT__next_state_r)))) {
            __Vdly__replace_way_q = 0U;
        }
        if ((((IData)(vlSelf->__PVT__outport_rd_o) 
              | (IData)(vlSelf->__PVT__outport_wr_o)) 
             & (2U != (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__u_req__DOT__count)))) {
            vlSelf->__PVT__stats_miss_q = ((IData)(1U) 
                                           + vlSelf->__PVT__stats_miss_q);
        }
        if (((6U != (IData)(vlSelf->__PVT__state_q)) 
             & (6U == (IData)(vlSelf->__PVT__next_state_r)))) {
            __Vdly__data_write_addr_q = (0x3ffU & (vlSelf->__PVT__outport_addr_o 
                                                   >> 2U));
        } else if (((7U != (IData)(vlSelf->__PVT__state_q)) 
                    & (7U == (IData)(vlSelf->__PVT__next_state_r)))) {
            __Vdly__data_write_addr_q = (0x3ffU & ((IData)(1U) 
                                                   + (IData)(vlSelf->__PVT__data_addr_m_r)));
        } else if (((6U == (IData)(vlSelf->__PVT__state_q)) 
                    & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__mem_out_ack_w))) {
            __Vdly__data_write_addr_q = (0x3ffU & ((IData)(1U) 
                                                   + (IData)(vlSelf->__PVT__data_write_addr_q)));
        } else if (((7U == (IData)(vlSelf->__PVT__state_q)) 
                    & (2U != (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__u_req__DOT__count)))) {
            __Vdly__data_write_addr_q = (0x3ffU & ((IData)(1U) 
                                                   + (IData)(vlSelf->__PVT__data_write_addr_q)));
        }
        if (vlSelf->__PVT__inport_accept_r) {
            vlSelf->__PVT__inport_data_m_q = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__mem_wdata_mem;
            vlSelf->__PVT__inport_addr_m_q = (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dcache_addr_muxed);
            vlSelf->__PVT__inport_paddr_m_q = (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dcache_addr_muxed);
            vlSelf->__PVT__inport_rd_m_q = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dcache_rd_gated;
            vlSelf->__PVT__inport_wr_m_q = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dcache_wr_gated;
        } else if (vlSelf->__PVT__inport_ack_r) {
            vlSelf->__PVT__inport_data_m_q = 0ULL;
            vlSelf->__PVT__inport_addr_m_q = 0U;
            vlSelf->__PVT__inport_paddr_m_q = 0U;
            vlSelf->__PVT__inport_rd_m_q = 0U;
            vlSelf->__PVT__inport_wr_m_q = 0U;
        }
        if ((3U == (IData)(vlSelf->__PVT__state_q))) {
            vlSelf->__PVT__flush_last_q = 0U;
        } else if ((0x7fU == (IData)(vlSelf->__PVT__flush_addr_q))) {
            vlSelf->__PVT__flush_last_q = 1U;
        }
        if ((2U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__u_req__DOT__count))) {
            vlSelf->__PVT__pmem_write_data_q[0U] = 
                vlSelf->__PVT__outport_write_data_o[0U];
            vlSelf->__PVT__pmem_write_data_q[1U] = 
                vlSelf->__PVT__outport_write_data_o[1U];
            vlSelf->__PVT__pmem_write_data_q[2U] = 
                vlSelf->__PVT__outport_write_data_o[2U];
            vlSelf->__PVT__pmem_write_data_q[3U] = 
                vlSelf->__PVT__outport_write_data_o[3U];
            vlSelf->__PVT__pmem_write_data_q[4U] = 
                vlSelf->__PVT__outport_write_data_o[4U];
            vlSelf->__PVT__pmem_write_data_q[5U] = 
                vlSelf->__PVT__outport_write_data_o[5U];
            vlSelf->__PVT__pmem_write_data_q[6U] = 
                vlSelf->__PVT__outport_write_data_o[6U];
            vlSelf->__PVT__pmem_write_data_q[7U] = 
                vlSelf->__PVT__outport_write_data_o[7U];
        }
        if (((IData)(vlSelf->__PVT__outport_wr_o) & 
             (2U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__u_req__DOT__count)))) {
            vlSelf->__PVT__pmem_wr_q = vlSelf->__PVT__outport_wr_o;
        } else if ((2U != (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__u_req__DOT__count))) {
            vlSelf->__PVT__pmem_wr_q = 0U;
        }
        if (vlSelf->__PVT__outport_rd_o) {
            vlSelf->__PVT__pmem_rd_q = (2U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__u_req__DOT__count));
        }
        if (((7U != (IData)(vlSelf->__PVT__state_q)) 
             & (7U == (IData)(vlSelf->__PVT__next_state_r)))) {
            vlSelf->__PVT__pmem_wr0_q = 1U;
        } else if ((2U != (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__u_req__DOT__count))) {
            vlSelf->__PVT__pmem_wr0_q = 0U;
        }
        if (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__mem_out_ack_w) 
             & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__read_done_q) 
                & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__read_error_q)))) {
            vlSelf->__PVT__error_q = 1U;
        } else if (vlSelf->__PVT__inport_ack_r) {
            vlSelf->__PVT__error_q = 0U;
        }
        if (((3U == (IData)(vlSelf->__PVT__state_q)) 
             & (1U == (IData)(vlSelf->__PVT__next_state_r)))) {
            vlSelf->__PVT__flushing_q = 1U;
        } else if (((2U == (IData)(vlSelf->__PVT__state_q)) 
                    & (3U == (IData)(vlSelf->__PVT__next_state_r)))) {
            vlSelf->__PVT__flushing_q = 0U;
        }
        vlSelf->__PVT__state_q = vlSelf->__PVT__next_state_r;
    } else {
        vlSelf->__PVT__stats_write_q = 0U;
        vlSelf->__PVT__stats_read_q = 0U;
        vlSelf->__PVT__stats_stalls_q = 0U;
        vlSelf->__PVT__stats_evict_q = 0U;
        __Vdly__flush_addr_q = 0U;
        vlSelf->__PVT__stats_hit_q = 0U;
        __Vdly__replace_way_q = 0U;
        vlSelf->__PVT__stats_miss_q = 0U;
        __Vdly__data_write_addr_q = 0U;
        vlSelf->__PVT__inport_data_m_q = 0ULL;
        vlSelf->__PVT__inport_addr_m_q = 0U;
        vlSelf->__PVT__flush_last_q = 0U;
        vlSelf->__PVT__pmem_write_data_q[0U] = Vtb_top__ConstPool__CONST_h9e67c271_0[0U];
        vlSelf->__PVT__pmem_write_data_q[1U] = Vtb_top__ConstPool__CONST_h9e67c271_0[1U];
        vlSelf->__PVT__pmem_write_data_q[2U] = Vtb_top__ConstPool__CONST_h9e67c271_0[2U];
        vlSelf->__PVT__pmem_write_data_q[3U] = Vtb_top__ConstPool__CONST_h9e67c271_0[3U];
        vlSelf->__PVT__pmem_write_data_q[4U] = Vtb_top__ConstPool__CONST_h9e67c271_0[4U];
        vlSelf->__PVT__pmem_write_data_q[5U] = Vtb_top__ConstPool__CONST_h9e67c271_0[5U];
        vlSelf->__PVT__pmem_write_data_q[6U] = Vtb_top__ConstPool__CONST_h9e67c271_0[6U];
        vlSelf->__PVT__pmem_write_data_q[7U] = Vtb_top__ConstPool__CONST_h9e67c271_0[7U];
        vlSelf->__PVT__pmem_wr_q = 0U;
        vlSelf->__PVT__pmem_rd_q = 0U;
        vlSelf->__PVT__pmem_wr0_q = 0U;
        vlSelf->__PVT__error_q = 0U;
        vlSelf->__PVT__inport_rd_m_q = 0U;
        vlSelf->__PVT__inport_wr_m_q = 0U;
        vlSelf->__PVT__flushing_q = 0U;
        vlSelf->__PVT__state_q = 0U;
    }
    vlSelf->__PVT__tag_dirty_any_m_w = ((IData)(__VdfgExtracted_h444a7009__1) 
                                        | ((IData)(__VdfgExtracted_h1396f726__1) 
                                           | ((IData)(__VdfgExtracted_h79699eeb__1) 
                                              | (IData)(__VdfgExtracted_h19ba3d14__1))));
    vlSelf->__PVT__replace_way_q = __Vdly__replace_way_q;
    vlSelf->__PVT__data_write_addr_q = __Vdly__data_write_addr_q;
    vlSelf->__PVT__flush_addr_q = __Vdly__flush_addr_q;
    if ((2U & (IData)(vlSelf->__PVT__replace_way_q))) {
        if ((1U & (IData)(vlSelf->__PVT__replace_way_q))) {
            vlSelf->__PVT__evict_data_r[0U] = vlSelf->__PVT__data3_data_out_m_w[0U];
            vlSelf->__PVT__evict_data_r[1U] = vlSelf->__PVT__data3_data_out_m_w[1U];
            vlSelf->__PVT__evict_data_r[2U] = vlSelf->__PVT__data3_data_out_m_w[2U];
            vlSelf->__PVT__evict_data_r[3U] = vlSelf->__PVT__data3_data_out_m_w[3U];
            vlSelf->__PVT__evict_data_r[4U] = vlSelf->__PVT__data3_data_out_m_w[4U];
            vlSelf->__PVT__evict_data_r[5U] = vlSelf->__PVT__data3_data_out_m_w[5U];
            vlSelf->__PVT__evict_data_r[6U] = vlSelf->__PVT__data3_data_out_m_w[6U];
            vlSelf->__PVT__evict_data_r[7U] = vlSelf->__PVT__data3_data_out_m_w[7U];
            vlSelf->__PVT__evict_way_r = __VdfgExtracted_h19ba3d14__1;
        } else {
            vlSelf->__PVT__evict_data_r[0U] = vlSelf->__PVT__data2_data_out_m_w[0U];
            vlSelf->__PVT__evict_data_r[1U] = vlSelf->__PVT__data2_data_out_m_w[1U];
            vlSelf->__PVT__evict_data_r[2U] = vlSelf->__PVT__data2_data_out_m_w[2U];
            vlSelf->__PVT__evict_data_r[3U] = vlSelf->__PVT__data2_data_out_m_w[3U];
            vlSelf->__PVT__evict_data_r[4U] = vlSelf->__PVT__data2_data_out_m_w[4U];
            vlSelf->__PVT__evict_data_r[5U] = vlSelf->__PVT__data2_data_out_m_w[5U];
            vlSelf->__PVT__evict_data_r[6U] = vlSelf->__PVT__data2_data_out_m_w[6U];
            vlSelf->__PVT__evict_data_r[7U] = vlSelf->__PVT__data2_data_out_m_w[7U];
            vlSelf->__PVT__evict_way_r = __VdfgExtracted_h79699eeb__1;
        }
    } else if ((1U & (IData)(vlSelf->__PVT__replace_way_q))) {
        vlSelf->__PVT__evict_data_r[0U] = vlSelf->__PVT__data1_data_out_m_w[0U];
        vlSelf->__PVT__evict_data_r[1U] = vlSelf->__PVT__data1_data_out_m_w[1U];
        vlSelf->__PVT__evict_data_r[2U] = vlSelf->__PVT__data1_data_out_m_w[2U];
        vlSelf->__PVT__evict_data_r[3U] = vlSelf->__PVT__data1_data_out_m_w[3U];
        vlSelf->__PVT__evict_data_r[4U] = vlSelf->__PVT__data1_data_out_m_w[4U];
        vlSelf->__PVT__evict_data_r[5U] = vlSelf->__PVT__data1_data_out_m_w[5U];
        vlSelf->__PVT__evict_data_r[6U] = vlSelf->__PVT__data1_data_out_m_w[6U];
        vlSelf->__PVT__evict_data_r[7U] = vlSelf->__PVT__data1_data_out_m_w[7U];
        vlSelf->__PVT__evict_way_r = __VdfgExtracted_h1396f726__1;
    } else {
        vlSelf->__PVT__evict_data_r[0U] = vlSelf->__PVT__data0_data_out_m_w[0U];
        vlSelf->__PVT__evict_data_r[1U] = vlSelf->__PVT__data0_data_out_m_w[1U];
        vlSelf->__PVT__evict_data_r[2U] = vlSelf->__PVT__data0_data_out_m_w[2U];
        vlSelf->__PVT__evict_data_r[3U] = vlSelf->__PVT__data0_data_out_m_w[3U];
        vlSelf->__PVT__evict_data_r[4U] = vlSelf->__PVT__data0_data_out_m_w[4U];
        vlSelf->__PVT__evict_data_r[5U] = vlSelf->__PVT__data0_data_out_m_w[5U];
        vlSelf->__PVT__evict_data_r[6U] = vlSelf->__PVT__data0_data_out_m_w[6U];
        vlSelf->__PVT__evict_data_r[7U] = vlSelf->__PVT__data0_data_out_m_w[7U];
        vlSelf->__PVT__evict_way_r = __VdfgExtracted_h444a7009__1;
    }
    vlSelf->__PVT__tag0_hit_m_w = ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_tag0.__PVT__data0_o 
                                    >> 0x15U) & ((0xfffffU 
                                                  & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_tag0.__PVT__data0_o) 
                                                 == 
                                                 (vlSelf->__PVT__inport_paddr_m_q 
                                                  >> 0xcU)));
    vlSelf->__PVT__tag1_hit_m_w = ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_tag1.__PVT__data0_o 
                                    >> 0x15U) & ((0xfffffU 
                                                  & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_tag1.__PVT__data0_o) 
                                                 == 
                                                 (vlSelf->__PVT__inport_paddr_m_q 
                                                  >> 0xcU)));
    vlSelf->__PVT__tag2_hit_m_w = ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_tag2.__PVT__data0_o 
                                    >> 0x15U) & ((0xfffffU 
                                                  & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_tag2.__PVT__data0_o) 
                                                 == 
                                                 (vlSelf->__PVT__inport_paddr_m_q 
                                                  >> 0xcU)));
    vlSelf->__PVT__tag3_hit_m_w = ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_tag3.__PVT__data0_o 
                                    >> 0x15U) & ((0xfffffU 
                                                  & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_tag3.__PVT__data0_o) 
                                                 == 
                                                 (vlSelf->__PVT__inport_paddr_m_q 
                                                  >> 0xcU)));
    vlSelf->__PVT__tag_hit_any_m_w = ((IData)(vlSelf->__PVT__tag0_hit_m_w) 
                                      | ((IData)(vlSelf->__PVT__tag1_hit_m_w) 
                                         | ((IData)(vlSelf->__PVT__tag2_hit_m_w) 
                                            | (IData)(vlSelf->__PVT__tag3_hit_m_w))));
    vlSelf->__PVT__evict_way_w = (((~ (IData)(vlSelf->__PVT__tag_hit_any_m_w)) 
                                   | (IData)(vlSelf->__PVT__flushing_q)) 
                                  & (IData)(vlSelf->__PVT__evict_way_r));
    vlSelf->__PVT__tag_data_in_m_r = 0U;
    if ((((2U == (IData)(vlSelf->__PVT__state_q)) | 
          (0U == (IData)(vlSelf->__PVT__state_q))) 
         | (IData)(vlSelf->__PVT__flushing_q))) {
        vlSelf->__PVT__tag_data_in_m_r = 0U;
    } else if ((6U == (IData)(vlSelf->__PVT__state_q))) {
        vlSelf->__PVT__tag_data_in_m_r = (0x200000U 
                                          | (vlSelf->__PVT__inport_paddr_m_q 
                                             >> 0xcU));
    } else if ((8U == (IData)(vlSelf->__PVT__state_q))) {
        vlSelf->__PVT__tag_data_in_m_r = (0x200000U 
                                          | (vlSelf->__PVT__inport_paddr_m_q 
                                             >> 0xcU));
    } else if (((5U == (IData)(vlSelf->__PVT__state_q)) 
                | ((3U == (IData)(vlSelf->__PVT__state_q)) 
                   & (0U != (IData)(vlSelf->__PVT__inport_wr_m_q))))) {
        vlSelf->__PVT__tag_data_in_m_r = (0x300000U 
                                          | (vlSelf->__PVT__inport_paddr_m_q 
                                             >> 0xcU));
    }
    __Vtableidx1 = vlSelf->__PVT__state_q;
    vlSelf->__PVT__dbg_state[0U] = Vtb_top__ConstPool__TABLE_h331a08e2_0
        [__Vtableidx1][0U];
    vlSelf->__PVT__dbg_state[1U] = Vtb_top__ConstPool__TABLE_h331a08e2_0
        [__Vtableidx1][1U];
    vlSelf->__PVT__dbg_state[2U] = Vtb_top__ConstPool__TABLE_h331a08e2_0
        [__Vtableidx1][2U];
}

VL_INLINE_OPT void Vtb_top_l2_cache_core_vipt___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__1(Vtb_top_l2_cache_core_vipt* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                Vtb_top_l2_cache_core_vipt___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__1\n"); );
    // Body
    if (vlSelf->__PVT__pmem_wr_q) {
        vlSelf->__PVT__outport_write_data_o[0U] = vlSelf->__PVT__pmem_write_data_q[0U];
        vlSelf->__PVT__outport_write_data_o[1U] = vlSelf->__PVT__pmem_write_data_q[1U];
        vlSelf->__PVT__outport_write_data_o[2U] = vlSelf->__PVT__pmem_write_data_q[2U];
        vlSelf->__PVT__outport_write_data_o[3U] = vlSelf->__PVT__pmem_write_data_q[3U];
        vlSelf->__PVT__outport_write_data_o[4U] = vlSelf->__PVT__pmem_write_data_q[4U];
        vlSelf->__PVT__outport_write_data_o[5U] = vlSelf->__PVT__pmem_write_data_q[5U];
        vlSelf->__PVT__outport_write_data_o[6U] = vlSelf->__PVT__pmem_write_data_q[6U];
        vlSelf->__PVT__outport_write_data_o[7U] = vlSelf->__PVT__pmem_write_data_q[7U];
    } else {
        vlSelf->__PVT__outport_write_data_o[0U] = vlSelf->__PVT__evict_data_r[0U];
        vlSelf->__PVT__outport_write_data_o[1U] = vlSelf->__PVT__evict_data_r[1U];
        vlSelf->__PVT__outport_write_data_o[2U] = vlSelf->__PVT__evict_data_r[2U];
        vlSelf->__PVT__outport_write_data_o[3U] = vlSelf->__PVT__evict_data_r[3U];
        vlSelf->__PVT__outport_write_data_o[4U] = vlSelf->__PVT__evict_data_r[4U];
        vlSelf->__PVT__outport_write_data_o[5U] = vlSelf->__PVT__evict_data_r[5U];
        vlSelf->__PVT__outport_write_data_o[6U] = vlSelf->__PVT__evict_data_r[6U];
        vlSelf->__PVT__outport_write_data_o[7U] = vlSelf->__PVT__evict_data_r[7U];
    }
    vlSelf->__PVT__outport_wr_o = (((7U == (IData)(vlSelf->__PVT__state_q)) 
                                    & (IData)(vlSelf->__PVT__evict_way_w)) 
                                   | (IData)(vlSelf->__PVT__pmem_wr_q));
    if ((6U == (IData)(vlSelf->__PVT__state_q))) {
        vlSelf->__PVT__data0_data_in_m_w[0U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__read_data_q[0U];
        vlSelf->__PVT__data0_data_in_m_w[1U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__read_data_q[1U];
        vlSelf->__PVT__data0_data_in_m_w[2U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__read_data_q[2U];
        vlSelf->__PVT__data0_data_in_m_w[3U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__read_data_q[3U];
        vlSelf->__PVT__data0_data_in_m_w[4U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__read_data_q[4U];
        vlSelf->__PVT__data0_data_in_m_w[5U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__read_data_q[5U];
        vlSelf->__PVT__data0_data_in_m_w[6U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__read_data_q[6U];
        vlSelf->__PVT__data0_data_in_m_w[7U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__read_data_q[7U];
    } else {
        vlSelf->__PVT__data0_data_in_m_w[0U] = (IData)(vlSelf->__PVT__inport_data_m_q);
        vlSelf->__PVT__data0_data_in_m_w[1U] = (IData)(
                                                       (vlSelf->__PVT__inport_data_m_q 
                                                        >> 0x20U));
        vlSelf->__PVT__data0_data_in_m_w[2U] = (IData)(vlSelf->__PVT__inport_data_m_q);
        vlSelf->__PVT__data0_data_in_m_w[3U] = (IData)(
                                                       (vlSelf->__PVT__inport_data_m_q 
                                                        >> 0x20U));
        vlSelf->__PVT__data0_data_in_m_w[4U] = (IData)(vlSelf->__PVT__inport_data_m_q);
        vlSelf->__PVT__data0_data_in_m_w[5U] = (IData)(
                                                       (vlSelf->__PVT__inport_data_m_q 
                                                        >> 0x20U));
        vlSelf->__PVT__data0_data_in_m_w[6U] = (IData)(vlSelf->__PVT__inport_data_m_q);
        vlSelf->__PVT__data0_data_in_m_w[7U] = (IData)(
                                                       (vlSelf->__PVT__inport_data_m_q 
                                                        >> 0x20U));
    }
    vlSelf->__PVT__tag0_write_m_r = 0U;
    vlSelf->__PVT__tag1_write_m_r = 0U;
    vlSelf->__PVT__tag2_write_m_r = 0U;
    vlSelf->__PVT__tag3_write_m_r = 0U;
    if ((0U == (IData)(vlSelf->__PVT__state_q))) {
        vlSelf->__PVT__tag0_write_m_r = 1U;
        vlSelf->__PVT__tag1_write_m_r = 1U;
        vlSelf->__PVT__tag2_write_m_r = 1U;
        vlSelf->__PVT__tag3_write_m_r = 1U;
    } else if ((2U == (IData)(vlSelf->__PVT__state_q))) {
        vlSelf->__PVT__tag0_write_m_r = (1U & (~ (IData)(vlSelf->__PVT__tag_dirty_any_m_w)));
        vlSelf->__PVT__tag1_write_m_r = (1U & (~ (IData)(vlSelf->__PVT__tag_dirty_any_m_w)));
        vlSelf->__PVT__tag2_write_m_r = (1U & (~ (IData)(vlSelf->__PVT__tag_dirty_any_m_w)));
        vlSelf->__PVT__tag3_write_m_r = (1U & (~ (IData)(vlSelf->__PVT__tag_dirty_any_m_w)));
    } else if (((3U == (IData)(vlSelf->__PVT__state_q)) 
                & (0U != (IData)(vlSelf->__PVT__inport_wr_m_q)))) {
        vlSelf->__PVT__tag0_write_m_r = vlSelf->__PVT__tag0_hit_m_w;
        vlSelf->__PVT__tag1_write_m_r = vlSelf->__PVT__tag1_hit_m_w;
        vlSelf->__PVT__tag2_write_m_r = vlSelf->__PVT__tag2_hit_m_w;
        vlSelf->__PVT__tag3_write_m_r = vlSelf->__PVT__tag3_hit_m_w;
    } else if ((5U == (IData)(vlSelf->__PVT__state_q))) {
        vlSelf->__PVT__tag0_write_m_r = (0U == (IData)(vlSelf->__PVT__replace_way_q));
        vlSelf->__PVT__tag1_write_m_r = (1U == (IData)(vlSelf->__PVT__replace_way_q));
        vlSelf->__PVT__tag2_write_m_r = (2U == (IData)(vlSelf->__PVT__replace_way_q));
        vlSelf->__PVT__tag3_write_m_r = (3U == (IData)(vlSelf->__PVT__replace_way_q));
    } else if (((8U == (IData)(vlSelf->__PVT__state_q)) 
                & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__mem_out_ack_w))) {
        vlSelf->__PVT__tag0_write_m_r = (0U == (IData)(vlSelf->__PVT__replace_way_q));
        vlSelf->__PVT__tag1_write_m_r = (1U == (IData)(vlSelf->__PVT__replace_way_q));
        vlSelf->__PVT__tag2_write_m_r = (2U == (IData)(vlSelf->__PVT__replace_way_q));
        vlSelf->__PVT__tag3_write_m_r = (3U == (IData)(vlSelf->__PVT__replace_way_q));
    } else if ((6U == (IData)(vlSelf->__PVT__state_q))) {
        vlSelf->__PVT__tag0_write_m_r = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__mem_out_ack_w) 
                                         & (0U == (IData)(vlSelf->__PVT__replace_way_q)));
        vlSelf->__PVT__tag1_write_m_r = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__mem_out_ack_w) 
                                         & (1U == (IData)(vlSelf->__PVT__replace_way_q)));
        vlSelf->__PVT__tag2_write_m_r = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__mem_out_ack_w) 
                                         & (2U == (IData)(vlSelf->__PVT__replace_way_q)));
        vlSelf->__PVT__tag3_write_m_r = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__mem_out_ack_w) 
                                         & (3U == (IData)(vlSelf->__PVT__replace_way_q)));
    }
    vlSelf->__PVT__next_state_r = vlSelf->__PVT__state_q;
    if ((8U & (IData)(vlSelf->__PVT__state_q))) {
        if ((1U & (~ ((IData)(vlSelf->__PVT__state_q) 
                      >> 2U)))) {
            if ((1U & (~ ((IData)(vlSelf->__PVT__state_q) 
                          >> 1U)))) {
                if ((1U & (~ (IData)(vlSelf->__PVT__state_q)))) {
                    if (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__mem_out_ack_w) 
                         & (IData)(vlSelf->__PVT__flushing_q))) {
                        vlSelf->__PVT__next_state_r = 1U;
                    } else if (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__mem_out_ack_w) {
                        vlSelf->__PVT__next_state_r = 6U;
                    }
                }
            }
        }
    } else if ((4U & (IData)(vlSelf->__PVT__state_q))) {
        if ((2U & (IData)(vlSelf->__PVT__state_q))) {
            if ((1U & (IData)(vlSelf->__PVT__state_q))) {
                if ((2U != (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__u_egress__DOT__u_req__DOT__count))) {
                    vlSelf->__PVT__next_state_r = 8U;
                }
            } else if (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__mem_out_ack_w) {
                vlSelf->__PVT__next_state_r = ((0U 
                                                != (IData)(vlSelf->__PVT__inport_wr_m_q))
                                                ? 5U
                                                : 4U);
            }
        } else {
            vlSelf->__PVT__next_state_r = 3U;
        }
    } else if ((2U & (IData)(vlSelf->__PVT__state_q))) {
        if ((1U & (IData)(vlSelf->__PVT__state_q))) {
            if ((((IData)(vlSelf->__PVT__inport_rd_m_q) 
                  | (0U != (IData)(vlSelf->__PVT__inport_wr_m_q))) 
                 & (~ (IData)(vlSelf->__PVT__tag_hit_any_m_w)))) {
                vlSelf->__PVT__next_state_r = ((IData)(vlSelf->__PVT__evict_way_w)
                                                ? 7U
                                                : 6U);
            } else if (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__dbg_mode_q) {
                vlSelf->__PVT__next_state_r = 1U;
            }
        } else if (vlSelf->__PVT__tag_dirty_any_m_w) {
            if (vlSelf->__PVT__evict_way_w) {
                vlSelf->__PVT__next_state_r = 7U;
            }
        } else {
            vlSelf->__PVT__next_state_r = ((IData)(vlSelf->__PVT__flush_last_q)
                                            ? 3U : 1U);
        }
    } else if ((1U & (IData)(vlSelf->__PVT__state_q))) {
        vlSelf->__PVT__next_state_r = 2U;
    } else if (vlSelf->__PVT__flush_last_q) {
        vlSelf->__PVT__next_state_r = 3U;
    }
    vlSelf->__PVT__outport_rd_o = (((6U != (IData)(vlSelf->__PVT__state_q)) 
                                    & (6U == (IData)(vlSelf->__PVT__next_state_r))) 
                                   | (IData)(vlSelf->__PVT__pmem_rd_q));
}

VL_INLINE_OPT void Vtb_top_l2_cache_core_vipt___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__0(Vtb_top_l2_cache_core_vipt* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+                Vtb_top_l2_cache_core_vipt___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__0\n"); );
    // Body
    vlSelf->__PVT__tag_addr_m_r = (0x7fU & (((IData)(vlSelf->__PVT__flushing_q) 
                                             | (0U 
                                                == (IData)(vlSelf->__PVT__state_q)))
                                             ? (IData)(vlSelf->__PVT__flush_addr_q)
                                             : ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dcache_mode_pipt)
                                                 ? 
                                                (vlSelf->__PVT__inport_paddr_m_q 
                                                 >> 5U)
                                                 : 
                                                (vlSelf->__PVT__inport_addr_m_q 
                                                 >> 5U))));
    vlSelf->__PVT__data0_write_m_r = 0U;
    vlSelf->__PVT__data1_write_m_r = 0U;
    vlSelf->__PVT__data2_write_m_r = 0U;
    vlSelf->__PVT__data3_write_m_r = 0U;
    if ((6U == (IData)(vlSelf->__PVT__state_q))) {
        vlSelf->__PVT__data0_write_m_r = (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__mem_out_ack_w) 
                                           & (0U == (IData)(vlSelf->__PVT__replace_way_q)))
                                           ? 0xffffffffU
                                           : 0U);
        vlSelf->__PVT__data1_write_m_r = (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__mem_out_ack_w) 
                                           & (1U == (IData)(vlSelf->__PVT__replace_way_q)))
                                           ? 0xffffffffU
                                           : 0U);
        vlSelf->__PVT__data2_write_m_r = (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__mem_out_ack_w) 
                                           & (2U == (IData)(vlSelf->__PVT__replace_way_q)))
                                           ? 0xffffffffU
                                           : 0U);
        vlSelf->__PVT__data3_write_m_r = (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst.__PVT__mem_out_ack_w) 
                                           & (3U == (IData)(vlSelf->__PVT__replace_way_q)))
                                           ? 0xffffffffU
                                           : 0U);
    } else if (((5U == (IData)(vlSelf->__PVT__state_q)) 
                | (3U == (IData)(vlSelf->__PVT__state_q)))) {
        if ((2U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dcache_mode_pipt)
                    ? (vlSelf->__PVT__inport_paddr_m_q 
                       >> 3U) : (vlSelf->__PVT__inport_addr_m_q 
                                 >> 3U)))) {
            if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dcache_mode_pipt)
                        ? (vlSelf->__PVT__inport_paddr_m_q 
                           >> 3U) : (vlSelf->__PVT__inport_addr_m_q 
                                     >> 3U)))) {
                vlSelf->__PVT__data0_write_m_r = ((0xffffffU 
                                                   & vlSelf->__PVT__data0_write_m_r) 
                                                  | (((IData)(vlSelf->__PVT__inport_wr_m_q) 
                                                      & (- (IData)((IData)(vlSelf->__PVT__tag0_hit_m_w)))) 
                                                     << 0x18U));
                vlSelf->__PVT__data1_write_m_r = ((0xffffffU 
                                                   & vlSelf->__PVT__data1_write_m_r) 
                                                  | (((IData)(vlSelf->__PVT__inport_wr_m_q) 
                                                      & (- (IData)((IData)(vlSelf->__PVT__tag1_hit_m_w)))) 
                                                     << 0x18U));
                vlSelf->__PVT__data2_write_m_r = ((0xffffffU 
                                                   & vlSelf->__PVT__data2_write_m_r) 
                                                  | (((IData)(vlSelf->__PVT__inport_wr_m_q) 
                                                      & (- (IData)((IData)(vlSelf->__PVT__tag2_hit_m_w)))) 
                                                     << 0x18U));
                vlSelf->__PVT__data3_write_m_r = ((0xffffffU 
                                                   & vlSelf->__PVT__data3_write_m_r) 
                                                  | (((IData)(vlSelf->__PVT__inport_wr_m_q) 
                                                      & (- (IData)((IData)(vlSelf->__PVT__tag3_hit_m_w)))) 
                                                     << 0x18U));
            } else {
                vlSelf->__PVT__data0_write_m_r = ((0xff00ffffU 
                                                   & vlSelf->__PVT__data0_write_m_r) 
                                                  | (((IData)(vlSelf->__PVT__inport_wr_m_q) 
                                                      & (- (IData)((IData)(vlSelf->__PVT__tag0_hit_m_w)))) 
                                                     << 0x10U));
                vlSelf->__PVT__data1_write_m_r = ((0xff00ffffU 
                                                   & vlSelf->__PVT__data1_write_m_r) 
                                                  | (((IData)(vlSelf->__PVT__inport_wr_m_q) 
                                                      & (- (IData)((IData)(vlSelf->__PVT__tag1_hit_m_w)))) 
                                                     << 0x10U));
                vlSelf->__PVT__data2_write_m_r = ((0xff00ffffU 
                                                   & vlSelf->__PVT__data2_write_m_r) 
                                                  | (((IData)(vlSelf->__PVT__inport_wr_m_q) 
                                                      & (- (IData)((IData)(vlSelf->__PVT__tag2_hit_m_w)))) 
                                                     << 0x10U));
                vlSelf->__PVT__data3_write_m_r = ((0xff00ffffU 
                                                   & vlSelf->__PVT__data3_write_m_r) 
                                                  | (((IData)(vlSelf->__PVT__inport_wr_m_q) 
                                                      & (- (IData)((IData)(vlSelf->__PVT__tag3_hit_m_w)))) 
                                                     << 0x10U));
            }
        } else if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dcache_mode_pipt)
                           ? (vlSelf->__PVT__inport_paddr_m_q 
                              >> 3U) : (vlSelf->__PVT__inport_addr_m_q 
                                        >> 3U)))) {
            vlSelf->__PVT__data0_write_m_r = ((0xffff00ffU 
                                               & vlSelf->__PVT__data0_write_m_r) 
                                              | (((IData)(vlSelf->__PVT__inport_wr_m_q) 
                                                  & (- (IData)((IData)(vlSelf->__PVT__tag0_hit_m_w)))) 
                                                 << 8U));
            vlSelf->__PVT__data1_write_m_r = ((0xffff00ffU 
                                               & vlSelf->__PVT__data1_write_m_r) 
                                              | (((IData)(vlSelf->__PVT__inport_wr_m_q) 
                                                  & (- (IData)((IData)(vlSelf->__PVT__tag1_hit_m_w)))) 
                                                 << 8U));
            vlSelf->__PVT__data2_write_m_r = ((0xffff00ffU 
                                               & vlSelf->__PVT__data2_write_m_r) 
                                              | (((IData)(vlSelf->__PVT__inport_wr_m_q) 
                                                  & (- (IData)((IData)(vlSelf->__PVT__tag2_hit_m_w)))) 
                                                 << 8U));
            vlSelf->__PVT__data3_write_m_r = ((0xffff00ffU 
                                               & vlSelf->__PVT__data3_write_m_r) 
                                              | (((IData)(vlSelf->__PVT__inport_wr_m_q) 
                                                  & (- (IData)((IData)(vlSelf->__PVT__tag3_hit_m_w)))) 
                                                 << 8U));
        } else {
            vlSelf->__PVT__data0_write_m_r = ((0xffffff00U 
                                               & vlSelf->__PVT__data0_write_m_r) 
                                              | ((IData)(vlSelf->__PVT__inport_wr_m_q) 
                                                 & (- (IData)((IData)(vlSelf->__PVT__tag0_hit_m_w)))));
            vlSelf->__PVT__data1_write_m_r = ((0xffffff00U 
                                               & vlSelf->__PVT__data1_write_m_r) 
                                              | ((IData)(vlSelf->__PVT__inport_wr_m_q) 
                                                 & (- (IData)((IData)(vlSelf->__PVT__tag1_hit_m_w)))));
            vlSelf->__PVT__data2_write_m_r = ((0xffffff00U 
                                               & vlSelf->__PVT__data2_write_m_r) 
                                              | ((IData)(vlSelf->__PVT__inport_wr_m_q) 
                                                 & (- (IData)((IData)(vlSelf->__PVT__tag2_hit_m_w)))));
            vlSelf->__PVT__data3_write_m_r = ((0xffffff00U 
                                               & vlSelf->__PVT__data3_write_m_r) 
                                              | ((IData)(vlSelf->__PVT__inport_wr_m_q) 
                                                 & (- (IData)((IData)(vlSelf->__PVT__tag3_hit_m_w)))));
        }
    }
    vlSelf->__PVT__evict_addr_r = ((2U & (IData)(vlSelf->__PVT__replace_way_q))
                                    ? ((1U & (IData)(vlSelf->__PVT__replace_way_q))
                                        ? ((IData)(vlSelf->__PVT__flushing_q)
                                            ? ((0x7ffff80U 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_tag3.__PVT__data0_o 
                                                   << 7U)) 
                                               | (IData)(vlSelf->__PVT__flush_addr_q))
                                            : ((0x7ffff80U 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_tag3.__PVT__data0_o 
                                                   << 7U)) 
                                               | (0x7fU 
                                                  & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dcache_mode_pipt)
                                                      ? 
                                                     (vlSelf->__PVT__inport_paddr_m_q 
                                                      >> 5U)
                                                      : 
                                                     (vlSelf->__PVT__inport_addr_m_q 
                                                      >> 5U)))))
                                        : ((IData)(vlSelf->__PVT__flushing_q)
                                            ? ((0x7ffff80U 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_tag2.__PVT__data0_o 
                                                   << 7U)) 
                                               | (IData)(vlSelf->__PVT__flush_addr_q))
                                            : ((0x7ffff80U 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_tag2.__PVT__data0_o 
                                                   << 7U)) 
                                               | (0x7fU 
                                                  & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dcache_mode_pipt)
                                                      ? 
                                                     (vlSelf->__PVT__inport_paddr_m_q 
                                                      >> 5U)
                                                      : 
                                                     (vlSelf->__PVT__inport_addr_m_q 
                                                      >> 5U))))))
                                    : ((1U & (IData)(vlSelf->__PVT__replace_way_q))
                                        ? ((IData)(vlSelf->__PVT__flushing_q)
                                            ? ((0x7ffff80U 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_tag1.__PVT__data0_o 
                                                   << 7U)) 
                                               | (IData)(vlSelf->__PVT__flush_addr_q))
                                            : ((0x7ffff80U 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_tag1.__PVT__data0_o 
                                                   << 7U)) 
                                               | (0x7fU 
                                                  & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dcache_mode_pipt)
                                                      ? 
                                                     (vlSelf->__PVT__inport_paddr_m_q 
                                                      >> 5U)
                                                      : 
                                                     (vlSelf->__PVT__inport_addr_m_q 
                                                      >> 5U)))))
                                        : ((IData)(vlSelf->__PVT__flushing_q)
                                            ? ((0x7ffff80U 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_tag0.__PVT__data0_o 
                                                   << 7U)) 
                                               | (IData)(vlSelf->__PVT__flush_addr_q))
                                            : ((0x7ffff80U 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core__u_tag0.__PVT__data0_o 
                                                   << 7U)) 
                                               | (0x7fU 
                                                  & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__PVT__dcache_mode_pipt)
                                                      ? 
                                                     (vlSelf->__PVT__inport_paddr_m_q 
                                                      >> 5U)
                                                      : 
                                                     (vlSelf->__PVT__inport_addr_m_q 
                                                      >> 5U)))))));
    vlSelf->__PVT__outport_addr_o = ((IData)(vlSelf->__PVT__outport_rd_o)
                                      ? (0xffffffe0U 
                                         & vlSelf->__PVT__inport_addr_m_q)
                                      : (vlSelf->__PVT__evict_addr_r 
                                         << 5U));
}
