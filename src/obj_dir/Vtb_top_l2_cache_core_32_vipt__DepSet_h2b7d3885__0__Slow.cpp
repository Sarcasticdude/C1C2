// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vtb_top.h for the primary calling header

#include "Vtb_top__pch.h"
#include "Vtb_top__Syms.h"
#include "Vtb_top_l2_cache_core_32_vipt.h"

extern const VlUnpacked<VlWide<3>/*79:0*/, 16> Vtb_top__ConstPool__TABLE_h331a08e2_0;

VL_ATTR_COLD void Vtb_top_l2_cache_core_32_vipt___stl_sequent__TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__0(Vtb_top_l2_cache_core_32_vipt* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+              Vtb_top_l2_cache_core_32_vipt___stl_sequent__TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__0\n"); );
    // Init
    CData/*3:0*/ __Vtableidx1;
    __Vtableidx1 = 0;
    // Body
    if ((6U == (IData)(vlSelf->__PVT__state_q))) {
        vlSelf->__PVT__data0_data_in_m_w[0U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.__PVT__u_egress__DOT__read_data_q[0U];
        vlSelf->__PVT__data0_data_in_m_w[1U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.__PVT__u_egress__DOT__read_data_q[1U];
        vlSelf->__PVT__data0_data_in_m_w[2U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.__PVT__u_egress__DOT__read_data_q[2U];
        vlSelf->__PVT__data0_data_in_m_w[3U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.__PVT__u_egress__DOT__read_data_q[3U];
        vlSelf->__PVT__data0_data_in_m_w[4U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.__PVT__u_egress__DOT__read_data_q[4U];
        vlSelf->__PVT__data0_data_in_m_w[5U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.__PVT__u_egress__DOT__read_data_q[5U];
        vlSelf->__PVT__data0_data_in_m_w[6U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.__PVT__u_egress__DOT__read_data_q[6U];
        vlSelf->__PVT__data0_data_in_m_w[7U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.__PVT__u_egress__DOT__read_data_q[7U];
    } else {
        vlSelf->__PVT__data0_data_in_m_w[0U] = vlSelf->__PVT__inport_data_m_q;
        vlSelf->__PVT__data0_data_in_m_w[1U] = vlSelf->__PVT__inport_data_m_q;
        vlSelf->__PVT__data0_data_in_m_w[2U] = vlSelf->__PVT__inport_data_m_q;
        vlSelf->__PVT__data0_data_in_m_w[3U] = vlSelf->__PVT__inport_data_m_q;
        vlSelf->__PVT__data0_data_in_m_w[4U] = vlSelf->__PVT__inport_data_m_q;
        vlSelf->__PVT__data0_data_in_m_w[5U] = vlSelf->__PVT__inport_data_m_q;
        vlSelf->__PVT__data0_data_in_m_w[6U] = vlSelf->__PVT__inport_data_m_q;
        vlSelf->__PVT__data0_data_in_m_w[7U] = vlSelf->__PVT__inport_data_m_q;
    }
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
    vlSelf->__PVT__data0_data_out_m_w[0U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data0_0.__PVT__ram_read0_q;
    vlSelf->__PVT__data0_data_out_m_w[1U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data0_1.__PVT__ram_read0_q;
    vlSelf->__PVT__data0_data_out_m_w[2U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data0_2.__PVT__ram_read0_q;
    vlSelf->__PVT__data0_data_out_m_w[3U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data0_3.__PVT__ram_read0_q;
    vlSelf->__PVT__data0_data_out_m_w[4U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data0_4.__PVT__ram_read0_q;
    vlSelf->__PVT__data0_data_out_m_w[5U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data0_5.__PVT__ram_read0_q;
    vlSelf->__PVT__data0_data_out_m_w[6U] = (IData)(
                                                    (((QData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data0_7.__PVT__ram_read0_q)) 
                                                      << 0x20U) 
                                                     | (QData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data0_6.__PVT__ram_read0_q))));
    vlSelf->__PVT__data0_data_out_m_w[7U] = (IData)(
                                                    ((((QData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data0_7.__PVT__ram_read0_q)) 
                                                       << 0x20U) 
                                                      | (QData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data0_6.__PVT__ram_read0_q))) 
                                                     >> 0x20U));
    vlSelf->__PVT__data1_data_out_m_w[0U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data1_0.__PVT__ram_read0_q;
    vlSelf->__PVT__data1_data_out_m_w[1U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data1_1.__PVT__ram_read0_q;
    vlSelf->__PVT__data1_data_out_m_w[2U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data1_2.__PVT__ram_read0_q;
    vlSelf->__PVT__data1_data_out_m_w[3U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data1_3.__PVT__ram_read0_q;
    vlSelf->__PVT__data1_data_out_m_w[4U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data1_4.__PVT__ram_read0_q;
    vlSelf->__PVT__data1_data_out_m_w[5U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data1_5.__PVT__ram_read0_q;
    vlSelf->__PVT__data1_data_out_m_w[6U] = (IData)(
                                                    (((QData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data1_7.__PVT__ram_read0_q)) 
                                                      << 0x20U) 
                                                     | (QData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data1_6.__PVT__ram_read0_q))));
    vlSelf->__PVT__data1_data_out_m_w[7U] = (IData)(
                                                    ((((QData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data1_7.__PVT__ram_read0_q)) 
                                                       << 0x20U) 
                                                      | (QData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data1_6.__PVT__ram_read0_q))) 
                                                     >> 0x20U));
    vlSelf->__PVT__data2_data_out_m_w[0U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data2_0.__PVT__ram_read0_q;
    vlSelf->__PVT__data2_data_out_m_w[1U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data2_1.__PVT__ram_read0_q;
    vlSelf->__PVT__data2_data_out_m_w[2U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data2_2.__PVT__ram_read0_q;
    vlSelf->__PVT__data2_data_out_m_w[3U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data2_3.__PVT__ram_read0_q;
    vlSelf->__PVT__data2_data_out_m_w[4U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data2_4.__PVT__ram_read0_q;
    vlSelf->__PVT__data2_data_out_m_w[5U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data2_5.__PVT__ram_read0_q;
    vlSelf->__PVT__data2_data_out_m_w[6U] = (IData)(
                                                    (((QData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data2_7.__PVT__ram_read0_q)) 
                                                      << 0x20U) 
                                                     | (QData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data2_6.__PVT__ram_read0_q))));
    vlSelf->__PVT__data2_data_out_m_w[7U] = (IData)(
                                                    ((((QData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data2_7.__PVT__ram_read0_q)) 
                                                       << 0x20U) 
                                                      | (QData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data2_6.__PVT__ram_read0_q))) 
                                                     >> 0x20U));
    vlSelf->__PVT__data3_data_out_m_w[0U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data3_0.__PVT__ram_read0_q;
    vlSelf->__PVT__data3_data_out_m_w[1U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data3_1.__PVT__ram_read0_q;
    vlSelf->__PVT__data3_data_out_m_w[2U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data3_2.__PVT__ram_read0_q;
    vlSelf->__PVT__data3_data_out_m_w[3U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data3_3.__PVT__ram_read0_q;
    vlSelf->__PVT__data3_data_out_m_w[4U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data3_4.__PVT__ram_read0_q;
    vlSelf->__PVT__data3_data_out_m_w[5U] = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data3_5.__PVT__ram_read0_q;
    vlSelf->__PVT__data3_data_out_m_w[6U] = (IData)(
                                                    (((QData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data3_7.__PVT__ram_read0_q)) 
                                                      << 0x20U) 
                                                     | (QData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data3_6.__PVT__ram_read0_q))));
    vlSelf->__PVT__data3_data_out_m_w[7U] = (IData)(
                                                    ((((QData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data3_7.__PVT__ram_read0_q)) 
                                                       << 0x20U) 
                                                      | (QData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data3_6.__PVT__ram_read0_q))) 
                                                     >> 0x20U));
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
        } else {
            vlSelf->__PVT__evict_data_r[0U] = vlSelf->__PVT__data2_data_out_m_w[0U];
            vlSelf->__PVT__evict_data_r[1U] = vlSelf->__PVT__data2_data_out_m_w[1U];
            vlSelf->__PVT__evict_data_r[2U] = vlSelf->__PVT__data2_data_out_m_w[2U];
            vlSelf->__PVT__evict_data_r[3U] = vlSelf->__PVT__data2_data_out_m_w[3U];
            vlSelf->__PVT__evict_data_r[4U] = vlSelf->__PVT__data2_data_out_m_w[4U];
            vlSelf->__PVT__evict_data_r[5U] = vlSelf->__PVT__data2_data_out_m_w[5U];
            vlSelf->__PVT__evict_data_r[6U] = vlSelf->__PVT__data2_data_out_m_w[6U];
            vlSelf->__PVT__evict_data_r[7U] = vlSelf->__PVT__data2_data_out_m_w[7U];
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
    } else {
        vlSelf->__PVT__evict_data_r[0U] = vlSelf->__PVT__data0_data_out_m_w[0U];
        vlSelf->__PVT__evict_data_r[1U] = vlSelf->__PVT__data0_data_out_m_w[1U];
        vlSelf->__PVT__evict_data_r[2U] = vlSelf->__PVT__data0_data_out_m_w[2U];
        vlSelf->__PVT__evict_data_r[3U] = vlSelf->__PVT__data0_data_out_m_w[3U];
        vlSelf->__PVT__evict_data_r[4U] = vlSelf->__PVT__data0_data_out_m_w[4U];
        vlSelf->__PVT__evict_data_r[5U] = vlSelf->__PVT__data0_data_out_m_w[5U];
        vlSelf->__PVT__evict_data_r[6U] = vlSelf->__PVT__data0_data_out_m_w[6U];
        vlSelf->__PVT__evict_data_r[7U] = vlSelf->__PVT__data0_data_out_m_w[7U];
    }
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
}

VL_ATTR_COLD void Vtb_top_l2_cache_core_32_vipt___stl_sequent__TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__1(Vtb_top_l2_cache_core_32_vipt* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+              Vtb_top_l2_cache_core_32_vipt___stl_sequent__TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__1\n"); );
    // Init
    CData/*0:0*/ __VdfgExtracted_h444a7009__0;
    __VdfgExtracted_h444a7009__0 = 0;
    CData/*0:0*/ __VdfgExtracted_h1396f726__0;
    __VdfgExtracted_h1396f726__0 = 0;
    CData/*0:0*/ __VdfgExtracted_h79699eeb__0;
    __VdfgExtracted_h79699eeb__0 = 0;
    CData/*0:0*/ __VdfgExtracted_h19ba3d14__0;
    __VdfgExtracted_h19ba3d14__0 = 0;
    // Body
    vlSelf->__PVT__tag_addr_m_r = (0x7fU & (((IData)(vlSelf->__PVT__flushing_q) 
                                             | (0U 
                                                == (IData)(vlSelf->__PVT__state_q)))
                                             ? (IData)(vlSelf->__PVT__flush_addr_q)
                                             : ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__icache_use_vipt)
                                                 ? 
                                                (vlSelf->__PVT__inport_addr_m_q 
                                                 >> 5U)
                                                 : 
                                                (vlSelf->__PVT__inport_paddr_m_q 
                                                 >> 5U))));
    __VdfgExtracted_h444a7009__0 = (IData)((0x300000U 
                                            == (0x300000U 
                                                & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_tag0.__PVT__data0_o)));
    vlSelf->__PVT__tag0_hit_m_w = ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_tag0.__PVT__data0_o 
                                    >> 0x15U) & ((0xfffffU 
                                                  & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_tag0.__PVT__data0_o) 
                                                 == 
                                                 (vlSelf->__PVT__inport_paddr_m_q 
                                                  >> 0xcU)));
    __VdfgExtracted_h1396f726__0 = (IData)((0x300000U 
                                            == (0x300000U 
                                                & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_tag1.__PVT__data0_o)));
    vlSelf->__PVT__tag1_hit_m_w = ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_tag1.__PVT__data0_o 
                                    >> 0x15U) & ((0xfffffU 
                                                  & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_tag1.__PVT__data0_o) 
                                                 == 
                                                 (vlSelf->__PVT__inport_paddr_m_q 
                                                  >> 0xcU)));
    __VdfgExtracted_h79699eeb__0 = (IData)((0x300000U 
                                            == (0x300000U 
                                                & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_tag2.__PVT__data0_o)));
    vlSelf->__PVT__tag2_hit_m_w = ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_tag2.__PVT__data0_o 
                                    >> 0x15U) & ((0xfffffU 
                                                  & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_tag2.__PVT__data0_o) 
                                                 == 
                                                 (vlSelf->__PVT__inport_paddr_m_q 
                                                  >> 0xcU)));
    __VdfgExtracted_h19ba3d14__0 = (IData)((0x300000U 
                                            == (0x300000U 
                                                & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_tag3.__PVT__data0_o)));
    if ((2U & (IData)(vlSelf->__PVT__replace_way_q))) {
        if ((1U & (IData)(vlSelf->__PVT__replace_way_q))) {
            vlSelf->__PVT__evict_addr_r = ((IData)(vlSelf->__PVT__flushing_q)
                                            ? ((0x7ffff80U 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_tag3.__PVT__data0_o 
                                                   << 7U)) 
                                               | (IData)(vlSelf->__PVT__flush_addr_q))
                                            : ((0x7ffff80U 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_tag3.__PVT__data0_o 
                                                   << 7U)) 
                                               | (0x7fU 
                                                  & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__icache_use_vipt)
                                                      ? 
                                                     (vlSelf->__PVT__inport_addr_m_q 
                                                      >> 5U)
                                                      : 
                                                     (vlSelf->__PVT__inport_paddr_m_q 
                                                      >> 5U)))));
            vlSelf->__PVT__evict_way_r = __VdfgExtracted_h19ba3d14__0;
        } else {
            vlSelf->__PVT__evict_addr_r = ((IData)(vlSelf->__PVT__flushing_q)
                                            ? ((0x7ffff80U 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_tag2.__PVT__data0_o 
                                                   << 7U)) 
                                               | (IData)(vlSelf->__PVT__flush_addr_q))
                                            : ((0x7ffff80U 
                                                & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_tag2.__PVT__data0_o 
                                                   << 7U)) 
                                               | (0x7fU 
                                                  & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__icache_use_vipt)
                                                      ? 
                                                     (vlSelf->__PVT__inport_addr_m_q 
                                                      >> 5U)
                                                      : 
                                                     (vlSelf->__PVT__inport_paddr_m_q 
                                                      >> 5U)))));
            vlSelf->__PVT__evict_way_r = __VdfgExtracted_h79699eeb__0;
        }
    } else if ((1U & (IData)(vlSelf->__PVT__replace_way_q))) {
        vlSelf->__PVT__evict_addr_r = ((IData)(vlSelf->__PVT__flushing_q)
                                        ? ((0x7ffff80U 
                                            & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_tag1.__PVT__data0_o 
                                               << 7U)) 
                                           | (IData)(vlSelf->__PVT__flush_addr_q))
                                        : ((0x7ffff80U 
                                            & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_tag1.__PVT__data0_o 
                                               << 7U)) 
                                           | (0x7fU 
                                              & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__icache_use_vipt)
                                                  ? 
                                                 (vlSelf->__PVT__inport_addr_m_q 
                                                  >> 5U)
                                                  : 
                                                 (vlSelf->__PVT__inport_paddr_m_q 
                                                  >> 5U)))));
        vlSelf->__PVT__evict_way_r = __VdfgExtracted_h1396f726__0;
    } else {
        vlSelf->__PVT__evict_addr_r = ((IData)(vlSelf->__PVT__flushing_q)
                                        ? ((0x7ffff80U 
                                            & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_tag0.__PVT__data0_o 
                                               << 7U)) 
                                           | (IData)(vlSelf->__PVT__flush_addr_q))
                                        : ((0x7ffff80U 
                                            & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_tag0.__PVT__data0_o 
                                               << 7U)) 
                                           | (0x7fU 
                                              & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__icache_use_vipt)
                                                  ? 
                                                 (vlSelf->__PVT__inport_addr_m_q 
                                                  >> 5U)
                                                  : 
                                                 (vlSelf->__PVT__inport_paddr_m_q 
                                                  >> 5U)))));
        vlSelf->__PVT__evict_way_r = __VdfgExtracted_h444a7009__0;
    }
    vlSelf->__PVT__tag3_hit_m_w = ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_tag3.__PVT__data0_o 
                                    >> 0x15U) & ((0xfffffU 
                                                  & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_tag3.__PVT__data0_o) 
                                                 == 
                                                 (vlSelf->__PVT__inport_paddr_m_q 
                                                  >> 0xcU)));
    vlSelf->__PVT__data0_write_m_r = 0U;
    vlSelf->__PVT__data1_write_m_r = 0U;
    vlSelf->__PVT__data2_write_m_r = 0U;
    vlSelf->__PVT__tag_dirty_any_m_w = ((IData)(__VdfgExtracted_h444a7009__0) 
                                        | ((IData)(__VdfgExtracted_h1396f726__0) 
                                           | ((IData)(__VdfgExtracted_h79699eeb__0) 
                                              | (IData)(__VdfgExtracted_h19ba3d14__0))));
    vlSelf->__PVT__data3_write_m_r = 0U;
    if ((6U == (IData)(vlSelf->__PVT__state_q))) {
        vlSelf->__PVT__data0_write_m_r = (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.__PVT__mem_out_ack_w) 
                                           & (0U == (IData)(vlSelf->__PVT__replace_way_q)))
                                           ? 0xffffffffU
                                           : 0U);
        vlSelf->__PVT__data1_write_m_r = (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.__PVT__mem_out_ack_w) 
                                           & (1U == (IData)(vlSelf->__PVT__replace_way_q)))
                                           ? 0xffffffffU
                                           : 0U);
        vlSelf->__PVT__data2_write_m_r = (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.__PVT__mem_out_ack_w) 
                                           & (2U == (IData)(vlSelf->__PVT__replace_way_q)))
                                           ? 0xffffffffU
                                           : 0U);
        vlSelf->__PVT__data3_write_m_r = (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.__PVT__mem_out_ack_w) 
                                           & (3U == (IData)(vlSelf->__PVT__replace_way_q)))
                                           ? 0xffffffffU
                                           : 0U);
    } else if (((5U == (IData)(vlSelf->__PVT__state_q)) 
                | (3U == (IData)(vlSelf->__PVT__state_q)))) {
        if ((4U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__icache_use_vipt)
                    ? (vlSelf->__PVT__inport_addr_m_q 
                       >> 2U) : (vlSelf->__PVT__inport_paddr_m_q 
                                 >> 2U)))) {
            if ((2U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__icache_use_vipt)
                        ? (vlSelf->__PVT__inport_addr_m_q 
                           >> 2U) : (vlSelf->__PVT__inport_paddr_m_q 
                                     >> 2U)))) {
                if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__icache_use_vipt)
                            ? (vlSelf->__PVT__inport_addr_m_q 
                               >> 2U) : (vlSelf->__PVT__inport_paddr_m_q 
                                         >> 2U)))) {
                    vlSelf->__PVT__data0_write_m_r 
                        = ((0xfffffffU & vlSelf->__PVT__data0_write_m_r) 
                           | (((IData)(vlSelf->__PVT__inport_wr_m_q) 
                               & (- (IData)((IData)(vlSelf->__PVT__tag0_hit_m_w)))) 
                              << 0x1cU));
                    vlSelf->__PVT__data1_write_m_r 
                        = ((0xfffffffU & vlSelf->__PVT__data1_write_m_r) 
                           | (((IData)(vlSelf->__PVT__inport_wr_m_q) 
                               & (- (IData)((IData)(vlSelf->__PVT__tag1_hit_m_w)))) 
                              << 0x1cU));
                    vlSelf->__PVT__data2_write_m_r 
                        = ((0xfffffffU & vlSelf->__PVT__data2_write_m_r) 
                           | (((IData)(vlSelf->__PVT__inport_wr_m_q) 
                               & (- (IData)((IData)(vlSelf->__PVT__tag2_hit_m_w)))) 
                              << 0x1cU));
                    vlSelf->__PVT__data3_write_m_r 
                        = ((0xfffffffU & vlSelf->__PVT__data3_write_m_r) 
                           | (((IData)(vlSelf->__PVT__inport_wr_m_q) 
                               & (- (IData)((IData)(vlSelf->__PVT__tag3_hit_m_w)))) 
                              << 0x1cU));
                } else {
                    vlSelf->__PVT__data0_write_m_r 
                        = ((0xf0ffffffU & vlSelf->__PVT__data0_write_m_r) 
                           | (((IData)(vlSelf->__PVT__inport_wr_m_q) 
                               & (- (IData)((IData)(vlSelf->__PVT__tag0_hit_m_w)))) 
                              << 0x18U));
                    vlSelf->__PVT__data1_write_m_r 
                        = ((0xf0ffffffU & vlSelf->__PVT__data1_write_m_r) 
                           | (((IData)(vlSelf->__PVT__inport_wr_m_q) 
                               & (- (IData)((IData)(vlSelf->__PVT__tag1_hit_m_w)))) 
                              << 0x18U));
                    vlSelf->__PVT__data2_write_m_r 
                        = ((0xf0ffffffU & vlSelf->__PVT__data2_write_m_r) 
                           | (((IData)(vlSelf->__PVT__inport_wr_m_q) 
                               & (- (IData)((IData)(vlSelf->__PVT__tag2_hit_m_w)))) 
                              << 0x18U));
                    vlSelf->__PVT__data3_write_m_r 
                        = ((0xf0ffffffU & vlSelf->__PVT__data3_write_m_r) 
                           | (((IData)(vlSelf->__PVT__inport_wr_m_q) 
                               & (- (IData)((IData)(vlSelf->__PVT__tag3_hit_m_w)))) 
                              << 0x18U));
                }
            } else if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__icache_use_vipt)
                               ? (vlSelf->__PVT__inport_addr_m_q 
                                  >> 2U) : (vlSelf->__PVT__inport_paddr_m_q 
                                            >> 2U)))) {
                vlSelf->__PVT__data0_write_m_r = ((0xff0fffffU 
                                                   & vlSelf->__PVT__data0_write_m_r) 
                                                  | (((IData)(vlSelf->__PVT__inport_wr_m_q) 
                                                      & (- (IData)((IData)(vlSelf->__PVT__tag0_hit_m_w)))) 
                                                     << 0x14U));
                vlSelf->__PVT__data1_write_m_r = ((0xff0fffffU 
                                                   & vlSelf->__PVT__data1_write_m_r) 
                                                  | (((IData)(vlSelf->__PVT__inport_wr_m_q) 
                                                      & (- (IData)((IData)(vlSelf->__PVT__tag1_hit_m_w)))) 
                                                     << 0x14U));
                vlSelf->__PVT__data2_write_m_r = ((0xff0fffffU 
                                                   & vlSelf->__PVT__data2_write_m_r) 
                                                  | (((IData)(vlSelf->__PVT__inport_wr_m_q) 
                                                      & (- (IData)((IData)(vlSelf->__PVT__tag2_hit_m_w)))) 
                                                     << 0x14U));
                vlSelf->__PVT__data3_write_m_r = ((0xff0fffffU 
                                                   & vlSelf->__PVT__data3_write_m_r) 
                                                  | (((IData)(vlSelf->__PVT__inport_wr_m_q) 
                                                      & (- (IData)((IData)(vlSelf->__PVT__tag3_hit_m_w)))) 
                                                     << 0x14U));
            } else {
                vlSelf->__PVT__data0_write_m_r = ((0xfff0ffffU 
                                                   & vlSelf->__PVT__data0_write_m_r) 
                                                  | (((IData)(vlSelf->__PVT__inport_wr_m_q) 
                                                      & (- (IData)((IData)(vlSelf->__PVT__tag0_hit_m_w)))) 
                                                     << 0x10U));
                vlSelf->__PVT__data1_write_m_r = ((0xfff0ffffU 
                                                   & vlSelf->__PVT__data1_write_m_r) 
                                                  | (((IData)(vlSelf->__PVT__inport_wr_m_q) 
                                                      & (- (IData)((IData)(vlSelf->__PVT__tag1_hit_m_w)))) 
                                                     << 0x10U));
                vlSelf->__PVT__data2_write_m_r = ((0xfff0ffffU 
                                                   & vlSelf->__PVT__data2_write_m_r) 
                                                  | (((IData)(vlSelf->__PVT__inport_wr_m_q) 
                                                      & (- (IData)((IData)(vlSelf->__PVT__tag2_hit_m_w)))) 
                                                     << 0x10U));
                vlSelf->__PVT__data3_write_m_r = ((0xfff0ffffU 
                                                   & vlSelf->__PVT__data3_write_m_r) 
                                                  | (((IData)(vlSelf->__PVT__inport_wr_m_q) 
                                                      & (- (IData)((IData)(vlSelf->__PVT__tag3_hit_m_w)))) 
                                                     << 0x10U));
            }
        } else if ((2U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__icache_use_vipt)
                           ? (vlSelf->__PVT__inport_addr_m_q 
                              >> 2U) : (vlSelf->__PVT__inport_paddr_m_q 
                                        >> 2U)))) {
            if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__icache_use_vipt)
                        ? (vlSelf->__PVT__inport_addr_m_q 
                           >> 2U) : (vlSelf->__PVT__inport_paddr_m_q 
                                     >> 2U)))) {
                vlSelf->__PVT__data0_write_m_r = ((0xffff0fffU 
                                                   & vlSelf->__PVT__data0_write_m_r) 
                                                  | (((IData)(vlSelf->__PVT__inport_wr_m_q) 
                                                      & (- (IData)((IData)(vlSelf->__PVT__tag0_hit_m_w)))) 
                                                     << 0xcU));
                vlSelf->__PVT__data1_write_m_r = ((0xffff0fffU 
                                                   & vlSelf->__PVT__data1_write_m_r) 
                                                  | (((IData)(vlSelf->__PVT__inport_wr_m_q) 
                                                      & (- (IData)((IData)(vlSelf->__PVT__tag1_hit_m_w)))) 
                                                     << 0xcU));
                vlSelf->__PVT__data2_write_m_r = ((0xffff0fffU 
                                                   & vlSelf->__PVT__data2_write_m_r) 
                                                  | (((IData)(vlSelf->__PVT__inport_wr_m_q) 
                                                      & (- (IData)((IData)(vlSelf->__PVT__tag2_hit_m_w)))) 
                                                     << 0xcU));
                vlSelf->__PVT__data3_write_m_r = ((0xffff0fffU 
                                                   & vlSelf->__PVT__data3_write_m_r) 
                                                  | (((IData)(vlSelf->__PVT__inport_wr_m_q) 
                                                      & (- (IData)((IData)(vlSelf->__PVT__tag3_hit_m_w)))) 
                                                     << 0xcU));
            } else {
                vlSelf->__PVT__data0_write_m_r = ((0xfffff0ffU 
                                                   & vlSelf->__PVT__data0_write_m_r) 
                                                  | (((IData)(vlSelf->__PVT__inport_wr_m_q) 
                                                      & (- (IData)((IData)(vlSelf->__PVT__tag0_hit_m_w)))) 
                                                     << 8U));
                vlSelf->__PVT__data1_write_m_r = ((0xfffff0ffU 
                                                   & vlSelf->__PVT__data1_write_m_r) 
                                                  | (((IData)(vlSelf->__PVT__inport_wr_m_q) 
                                                      & (- (IData)((IData)(vlSelf->__PVT__tag1_hit_m_w)))) 
                                                     << 8U));
                vlSelf->__PVT__data2_write_m_r = ((0xfffff0ffU 
                                                   & vlSelf->__PVT__data2_write_m_r) 
                                                  | (((IData)(vlSelf->__PVT__inport_wr_m_q) 
                                                      & (- (IData)((IData)(vlSelf->__PVT__tag2_hit_m_w)))) 
                                                     << 8U));
                vlSelf->__PVT__data3_write_m_r = ((0xfffff0ffU 
                                                   & vlSelf->__PVT__data3_write_m_r) 
                                                  | (((IData)(vlSelf->__PVT__inport_wr_m_q) 
                                                      & (- (IData)((IData)(vlSelf->__PVT__tag3_hit_m_w)))) 
                                                     << 8U));
            }
        } else if ((1U & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__icache_use_vipt)
                           ? (vlSelf->__PVT__inport_addr_m_q 
                              >> 2U) : (vlSelf->__PVT__inport_paddr_m_q 
                                        >> 2U)))) {
            vlSelf->__PVT__data0_write_m_r = ((0xffffff0fU 
                                               & vlSelf->__PVT__data0_write_m_r) 
                                              | (((IData)(vlSelf->__PVT__inport_wr_m_q) 
                                                  & (- (IData)((IData)(vlSelf->__PVT__tag0_hit_m_w)))) 
                                                 << 4U));
            vlSelf->__PVT__data1_write_m_r = ((0xffffff0fU 
                                               & vlSelf->__PVT__data1_write_m_r) 
                                              | (((IData)(vlSelf->__PVT__inport_wr_m_q) 
                                                  & (- (IData)((IData)(vlSelf->__PVT__tag1_hit_m_w)))) 
                                                 << 4U));
            vlSelf->__PVT__data2_write_m_r = ((0xffffff0fU 
                                               & vlSelf->__PVT__data2_write_m_r) 
                                              | (((IData)(vlSelf->__PVT__inport_wr_m_q) 
                                                  & (- (IData)((IData)(vlSelf->__PVT__tag2_hit_m_w)))) 
                                                 << 4U));
            vlSelf->__PVT__data3_write_m_r = ((0xffffff0fU 
                                               & vlSelf->__PVT__data3_write_m_r) 
                                              | (((IData)(vlSelf->__PVT__inport_wr_m_q) 
                                                  & (- (IData)((IData)(vlSelf->__PVT__tag3_hit_m_w)))) 
                                                 << 4U));
        } else {
            vlSelf->__PVT__data0_write_m_r = ((0xfffffff0U 
                                               & vlSelf->__PVT__data0_write_m_r) 
                                              | ((IData)(vlSelf->__PVT__inport_wr_m_q) 
                                                 & (- (IData)((IData)(vlSelf->__PVT__tag0_hit_m_w)))));
            vlSelf->__PVT__data1_write_m_r = ((0xfffffff0U 
                                               & vlSelf->__PVT__data1_write_m_r) 
                                              | ((IData)(vlSelf->__PVT__inport_wr_m_q) 
                                                 & (- (IData)((IData)(vlSelf->__PVT__tag1_hit_m_w)))));
            vlSelf->__PVT__data2_write_m_r = ((0xfffffff0U 
                                               & vlSelf->__PVT__data2_write_m_r) 
                                              | ((IData)(vlSelf->__PVT__inport_wr_m_q) 
                                                 & (- (IData)((IData)(vlSelf->__PVT__tag2_hit_m_w)))));
            vlSelf->__PVT__data3_write_m_r = ((0xfffffff0U 
                                               & vlSelf->__PVT__data3_write_m_r) 
                                              | ((IData)(vlSelf->__PVT__inport_wr_m_q) 
                                                 & (- (IData)((IData)(vlSelf->__PVT__tag3_hit_m_w)))));
        }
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
    vlSelf->__PVT__data_r = ((4U & (IData)(vlSelf->__PVT__data_sel_q))
                              ? ((2U & (IData)(vlSelf->__PVT__data_sel_q))
                                  ? ((1U & (IData)(vlSelf->__PVT__data_sel_q))
                                      ? vlSelf->__PVT__data_wide_r[7U]
                                      : vlSelf->__PVT__data_wide_r[6U])
                                  : ((1U & (IData)(vlSelf->__PVT__data_sel_q))
                                      ? vlSelf->__PVT__data_wide_r[5U]
                                      : vlSelf->__PVT__data_wide_r[4U]))
                              : ((2U & (IData)(vlSelf->__PVT__data_sel_q))
                                  ? ((1U & (IData)(vlSelf->__PVT__data_sel_q))
                                      ? vlSelf->__PVT__data_wide_r[3U]
                                      : vlSelf->__PVT__data_wide_r[2U])
                                  : ((1U & (IData)(vlSelf->__PVT__data_sel_q))
                                      ? vlSelf->__PVT__data_wide_r[1U]
                                      : vlSelf->__PVT__data_wide_r[0U])));
    vlSelf->__PVT__tag_hit_any_m_w = ((IData)(vlSelf->__PVT__tag0_hit_m_w) 
                                      | ((IData)(vlSelf->__PVT__tag1_hit_m_w) 
                                         | ((IData)(vlSelf->__PVT__tag2_hit_m_w) 
                                            | (IData)(vlSelf->__PVT__tag3_hit_m_w))));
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
                & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.__PVT__mem_out_ack_w))) {
        vlSelf->__PVT__tag0_write_m_r = (0U == (IData)(vlSelf->__PVT__replace_way_q));
        vlSelf->__PVT__tag1_write_m_r = (1U == (IData)(vlSelf->__PVT__replace_way_q));
        vlSelf->__PVT__tag2_write_m_r = (2U == (IData)(vlSelf->__PVT__replace_way_q));
        vlSelf->__PVT__tag3_write_m_r = (3U == (IData)(vlSelf->__PVT__replace_way_q));
    } else if ((6U == (IData)(vlSelf->__PVT__state_q))) {
        vlSelf->__PVT__tag0_write_m_r = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.__PVT__mem_out_ack_w) 
                                         & (0U == (IData)(vlSelf->__PVT__replace_way_q)));
        vlSelf->__PVT__tag1_write_m_r = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.__PVT__mem_out_ack_w) 
                                         & (1U == (IData)(vlSelf->__PVT__replace_way_q)));
        vlSelf->__PVT__tag2_write_m_r = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.__PVT__mem_out_ack_w) 
                                         & (2U == (IData)(vlSelf->__PVT__replace_way_q)));
        vlSelf->__PVT__tag3_write_m_r = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.__PVT__mem_out_ack_w) 
                                         & (3U == (IData)(vlSelf->__PVT__replace_way_q)));
    }
    vlSelf->__PVT__evict_way_w = (((~ (IData)(vlSelf->__PVT__tag_hit_any_m_w)) 
                                   | (IData)(vlSelf->__PVT__flushing_q)) 
                                  & (IData)(vlSelf->__PVT__evict_way_r));
    vlSelf->__PVT__inport_ack_r = 0U;
    if ((3U == (IData)(vlSelf->__PVT__state_q))) {
        if ((((IData)(vlSelf->__PVT__inport_rd_m_q) 
              | (0U != (IData)(vlSelf->__PVT__inport_wr_m_q))) 
             & (IData)(vlSelf->__PVT__tag_hit_any_m_w))) {
            vlSelf->__PVT__inport_ack_r = 1U;
        }
    }
    vlSelf->__PVT__outport_wr_o = (((7U == (IData)(vlSelf->__PVT__state_q)) 
                                    & (IData)(vlSelf->__PVT__evict_way_w)) 
                                   | (IData)(vlSelf->__PVT__pmem_wr_q));
    vlSelf->__PVT__next_state_r = vlSelf->__PVT__state_q;
    if ((8U & (IData)(vlSelf->__PVT__state_q))) {
        if ((1U & (~ ((IData)(vlSelf->__PVT__state_q) 
                      >> 2U)))) {
            if ((1U & (~ ((IData)(vlSelf->__PVT__state_q) 
                          >> 1U)))) {
                if ((1U & (~ (IData)(vlSelf->__PVT__state_q)))) {
                    if (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.__PVT__mem_out_ack_w) 
                         & (IData)(vlSelf->__PVT__flushing_q))) {
                        vlSelf->__PVT__next_state_r = 1U;
                    } else if (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.__PVT__mem_out_ack_w) {
                        vlSelf->__PVT__next_state_r = 6U;
                    }
                }
            }
        }
    } else if ((4U & (IData)(vlSelf->__PVT__state_q))) {
        if ((2U & (IData)(vlSelf->__PVT__state_q))) {
            if ((1U & (IData)(vlSelf->__PVT__state_q))) {
                if ((2U != (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.__PVT__u_egress__DOT__u_req__DOT__count))) {
                    vlSelf->__PVT__next_state_r = 8U;
                }
            } else if (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.__PVT__mem_out_ack_w) {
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
            } else if (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.__PVT__dbg_mode_q) {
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
    vlSelf->__PVT__outport_addr_o = ((IData)(vlSelf->__PVT__outport_rd_o)
                                      ? (0xffffffe0U 
                                         & vlSelf->__PVT__inport_addr_m_q)
                                      : (vlSelf->__PVT__evict_addr_r 
                                         << 5U));
}
