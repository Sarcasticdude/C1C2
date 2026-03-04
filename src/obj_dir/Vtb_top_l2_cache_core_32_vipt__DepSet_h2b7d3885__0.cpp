// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vtb_top.h for the primary calling header

#include "Vtb_top__pch.h"
#include "Vtb_top__Syms.h"
#include "Vtb_top_l2_cache_core_32_vipt.h"

bool Vtb_top_l2_cache_core_32_vipt::addr_hit_way0(uint32_t addr) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Vtb_top_l2_cache_core_32_vipt::addr_hit_way0\n"); );
    VL_OUT8(addr_hit_way0__Vfuncrtn,0,0);
    // Body
    this->__PVT__addr_hit_way0__Vstatic__tag_data = 
        vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_tag0.ram
        [(0x7fU & (addr >> 5U))];
    addr_hit_way0__Vfuncrtn = ((this->__PVT__addr_hit_way0__Vstatic__tag_data 
                                >> 0x15U) & ((0xfffffU 
                                              & this->__PVT__addr_hit_way0__Vstatic__tag_data) 
                                             == (addr 
                                                 >> 0xcU)));
    // Final
    return (addr_hit_way0__Vfuncrtn);
}

bool Vtb_top_l2_cache_core_32_vipt::addr_hit_way1(uint32_t addr) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Vtb_top_l2_cache_core_32_vipt::addr_hit_way1\n"); );
    VL_OUT8(addr_hit_way1__Vfuncrtn,0,0);
    // Body
    this->__PVT__addr_hit_way1__Vstatic__tag_data = 
        vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_tag1.ram
        [(0x7fU & (addr >> 5U))];
    addr_hit_way1__Vfuncrtn = ((this->__PVT__addr_hit_way1__Vstatic__tag_data 
                                >> 0x15U) & ((0xfffffU 
                                              & this->__PVT__addr_hit_way1__Vstatic__tag_data) 
                                             == (addr 
                                                 >> 0xcU)));
    // Final
    return (addr_hit_way1__Vfuncrtn);
}

uint32_t Vtb_top_l2_cache_core_32_vipt::data_way0(uint32_t addr) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Vtb_top_l2_cache_core_32_vipt::data_way0\n"); );
    VL_OUT(data_way0__Vfuncrtn,31,0);
    // Body
    data_way0__Vfuncrtn = ((0x10U & addr) ? ((8U & addr)
                                              ? ((4U 
                                                  & addr)
                                                  ? 
                                                 vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data0_7.ram
                                                 [(0x7fU 
                                                   & (addr 
                                                      >> 5U))]
                                                  : 
                                                 vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data0_6.ram
                                                 [(0x7fU 
                                                   & (addr 
                                                      >> 5U))])
                                              : ((4U 
                                                  & addr)
                                                  ? 
                                                 vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data0_5.ram
                                                 [(0x7fU 
                                                   & (addr 
                                                      >> 5U))]
                                                  : 
                                                 vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data0_4.ram
                                                 [(0x7fU 
                                                   & (addr 
                                                      >> 5U))]))
                            : ((8U & addr) ? ((4U & addr)
                                               ? vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data0_3.ram
                                              [(0x7fU 
                                                & (addr 
                                                   >> 5U))]
                                               : vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data0_2.ram
                                              [(0x7fU 
                                                & (addr 
                                                   >> 5U))])
                                : ((4U & addr) ? vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data0_1.ram
                                   [(0x7fU & (addr 
                                              >> 5U))]
                                    : vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data0_0.ram
                                   [(0x7fU & (addr 
                                              >> 5U))])));
    // Final
    return (data_way0__Vfuncrtn);
}

uint32_t Vtb_top_l2_cache_core_32_vipt::data_way1(uint32_t addr) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Vtb_top_l2_cache_core_32_vipt::data_way1\n"); );
    VL_OUT(data_way1__Vfuncrtn,31,0);
    // Body
    data_way1__Vfuncrtn = ((0x10U & addr) ? ((8U & addr)
                                              ? ((4U 
                                                  & addr)
                                                  ? 
                                                 vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data1_7.ram
                                                 [(0x7fU 
                                                   & (addr 
                                                      >> 5U))]
                                                  : 
                                                 vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data1_6.ram
                                                 [(0x7fU 
                                                   & (addr 
                                                      >> 5U))])
                                              : ((4U 
                                                  & addr)
                                                  ? 
                                                 vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data1_5.ram
                                                 [(0x7fU 
                                                   & (addr 
                                                      >> 5U))]
                                                  : 
                                                 vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data1_4.ram
                                                 [(0x7fU 
                                                   & (addr 
                                                      >> 5U))]))
                            : ((8U & addr) ? ((4U & addr)
                                               ? vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data1_3.ram
                                              [(0x7fU 
                                                & (addr 
                                                   >> 5U))]
                                               : vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data1_2.ram
                                              [(0x7fU 
                                                & (addr 
                                                   >> 5U))])
                                : ((4U & addr) ? vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data1_1.ram
                                   [(0x7fU & (addr 
                                              >> 5U))]
                                    : vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_data1_0.ram
                                   [(0x7fU & (addr 
                                              >> 5U))])));
    // Final
    return (data_way1__Vfuncrtn);
}

VL_INLINE_OPT void Vtb_top_l2_cache_core_32_vipt___act_comb__TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__0(Vtb_top_l2_cache_core_32_vipt* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+              Vtb_top_l2_cache_core_32_vipt___act_comb__TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__0\n"); );
    // Body
    vlSelf->__PVT__tag_addr_x_r = (0x7fU & (((3U == (IData)(vlSelf->__PVT__state_q)) 
                                             & (3U 
                                                == (IData)(vlSelf->__PVT__next_state_r)))
                                             ? ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__icache_use_vipt)
                                                 ? (IData)(
                                                           (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellout__immu__PhysicalAddress 
                                                            >> 5U))
                                                 : (IData)(
                                                           (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellout__immu__PhysicalAddress 
                                                            >> 5U)))
                                             : ((IData)(vlSelf->__PVT__flushing_q)
                                                 ? (IData)(vlSelf->__PVT__flush_addr_q)
                                                 : 
                                                ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__icache_use_vipt)
                                                  ? 
                                                 (vlSelf->__PVT__inport_addr_m_q 
                                                  >> 5U)
                                                  : 
                                                 (vlSelf->__PVT__inport_paddr_m_q 
                                                  >> 5U)))));
    if (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__icache_use_vipt) {
        vlSelf->__PVT__data_addr_x_r = (0x3ffU & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellout__immu__PhysicalAddress 
                                                          >> 2U)));
        vlSelf->__PVT__data_addr_m_r = (0x3ffU & (vlSelf->__PVT__inport_addr_m_q 
                                                  >> 2U));
    } else {
        vlSelf->__PVT__data_addr_x_r = (0x3ffU & (IData)(
                                                         (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellout__immu__PhysicalAddress 
                                                          >> 2U)));
        vlSelf->__PVT__data_addr_m_r = (0x3ffU & (vlSelf->__PVT__inport_paddr_m_q 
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
        vlSelf->__PVT__data_addr_x_r = (0x3f8U & (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__icache_use_vipt)
                                                    ? 
                                                   (vlSelf->__PVT__inport_addr_m_q 
                                                    >> 5U)
                                                    : 
                                                   (vlSelf->__PVT__inport_paddr_m_q 
                                                    >> 5U)) 
                                                  << 3U));
        vlSelf->__PVT__data_addr_m_r = vlSelf->__PVT__data_addr_x_r;
    } else if ((4U == (IData)(vlSelf->__PVT__state_q))) {
        vlSelf->__PVT__data_addr_x_r = (0x3ffU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__icache_use_vipt)
                                                   ? 
                                                  (vlSelf->__PVT__inport_addr_m_q 
                                                   >> 2U)
                                                   : 
                                                  (vlSelf->__PVT__inport_paddr_m_q 
                                                   >> 2U)));
    } else {
        vlSelf->__PVT__data_addr_m_r = (0x3ffU & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__icache_use_vipt)
                                                   ? 
                                                  (vlSelf->__PVT__inport_addr_m_q 
                                                   >> 2U)
                                                   : 
                                                  (vlSelf->__PVT__inport_paddr_m_q 
                                                   >> 2U)));
    }
}

VL_INLINE_OPT void Vtb_top_l2_cache_core_32_vipt___act_comb__TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__1(Vtb_top_l2_cache_core_32_vipt* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+              Vtb_top_l2_cache_core_32_vipt___act_comb__TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__1\n"); );
    // Body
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
                                                     & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__Vcellinp__u_icache__inport_rd_i)) 
                                                    & ((0x3fffffffU 
                                                        & (IData)(
                                                                  (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellout__immu__PhysicalAddress 
                                                                   >> 2U))) 
                                                       == 
                                                       (vlSelf->__PVT__inport_addr_m_q 
                                                        >> 2U))))));
    }
}

extern const VlWide<8>/*255:0*/ Vtb_top__ConstPool__CONST_h9e67c271_0;
extern const VlUnpacked<VlWide<3>/*79:0*/, 16> Vtb_top__ConstPool__TABLE_h331a08e2_0;

VL_INLINE_OPT void Vtb_top_l2_cache_core_32_vipt___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__0(Vtb_top_l2_cache_core_32_vipt* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+              Vtb_top_l2_cache_core_32_vipt___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__0\n"); );
    // Init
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
    __Vdly__data_write_addr_q = vlSelf->__PVT__data_write_addr_q;
    __Vdly__replace_way_q = vlSelf->__PVT__replace_way_q;
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if (VL_UNLIKELY(((IData)(vlSelf->__PVT__state_q) 
                         != (IData)(vlSelf->__PVT__next_state_r)))) {
            VL_WRITEF("[ICACHE_CORE] t=%0t STATE %0# -> %0# | addr_m=%x paddr_m=%x rd_m=%b wr_m=%b replace_way=%0#\n",
                      64,VL_TIME_UNITED_Q(1000),-9,
                      4,(IData)(vlSelf->__PVT__state_q),
                      4,vlSelf->__PVT__next_state_r,
                      32,vlSelf->__PVT__inport_addr_m_q,
                      32,vlSelf->__PVT__inport_paddr_m_q,
                      1,(IData)(vlSelf->__PVT__inport_rd_m_q),
                      4,vlSelf->__PVT__inport_wr_m_q,
                      2,(IData)(vlSelf->__PVT__replace_way_q));
        }
        if (VL_UNLIKELY(((6U == (IData)(vlSelf->__PVT__state_q)) 
                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.__PVT__mem_out_ack_w)))) {
            VL_WRITEF("[ICACHE_CORE] t=%0t REFILL_ACK way=%0# | pmem_data=%x | data_in0=%x\n[ICACHE_CORE] t=%0t REFILL_ACK wr0=%x wr1=%x wr2=%x wr3=%x | addr_m=%x addr_x=%x wr_addr_q=%x\n",
                      64,VL_TIME_UNITED_Q(1000),-9,
                      2,(IData)(vlSelf->__PVT__replace_way_q),
                      256,vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.__PVT__u_egress__DOT__read_data_q.data(),
                      256,vlSelf->__PVT__data0_data_in_m_w.data(),
                      64,VL_TIME_UNITED_Q(1000),-9,
                      32,vlSelf->__PVT__data0_write_m_r,
                      32,vlSelf->__PVT__data1_write_m_r,
                      32,vlSelf->__PVT__data2_write_m_r,
                      32,vlSelf->__PVT__data3_write_m_r,
                      10,(IData)(vlSelf->__PVT__data_addr_m_r),
                      10,vlSelf->__PVT__data_addr_x_r,
                      10,(IData)(vlSelf->__PVT__data_write_addr_q));
        }
        if (VL_UNLIKELY((4U == (IData)(vlSelf->__PVT__state_q)))) {
            VL_WRITEF("[ICACHE_CORE] t=%0t STATE_READ addr_x=%x addr_x_93=%x | NextSet_m=%x data_sel_next=%0#\n",
                      64,VL_TIME_UNITED_Q(1000),-9,
                      10,(IData)(vlSelf->__PVT__data_addr_x_r),
                      7,(0x7fU & ((IData)(vlSelf->__PVT__data_addr_x_r) 
                                  >> 3U)),12,(0xfffU 
                                              & vlSelf->__PVT__inport_addr_m_q),
                      3,(7U & (IData)(vlSelf->__PVT__data_addr_x_r)));
        }
        if (VL_UNLIKELY(((3U == (IData)(vlSelf->__PVT__state_q)) 
                         & ((IData)(vlSelf->__PVT__inport_rd_m_q) 
                            | (0U != (IData)(vlSelf->__PVT__inport_wr_m_q)))))) {
            VL_WRITEF("[ICACHE_CORE] t=%0t LOOKUP rd=%b hit_any=%b hit0=%b hit1=%b hit2=%b hit3=%b | sel=%0# data_r=%x ack=%b | tag_cmp=%x\n[ICACHE_CORE] t=%0t LOOKUP tag0_valid=%b tag0_addr=%x | tag1_valid=%b tag1_addr=%x | tag2_valid=%b tag2_addr=%x | tag3_valid=%b tag3_addr=%x\n[ICACHE_CORE] t=%0t LOOKUP wide0=%x wide1=%x wide2=%x wide3=%x\n",
                      64,VL_TIME_UNITED_Q(1000),-9,
                      1,(IData)(vlSelf->__PVT__inport_rd_m_q),
                      1,vlSelf->__PVT__tag_hit_any_m_w,
                      1,(IData)(vlSelf->__PVT__tag0_hit_m_w),
                      1,vlSelf->__PVT__tag1_hit_m_w,
                      1,(IData)(vlSelf->__PVT__tag2_hit_m_w),
                      1,vlSelf->__PVT__tag3_hit_m_w,
                      3,(IData)(vlSelf->__PVT__data_sel_q),
                      32,vlSelf->__PVT__data_r,1,(IData)(vlSelf->__PVT__inport_ack_r),
                      20,(vlSelf->__PVT__inport_paddr_m_q 
                          >> 0xcU),64,VL_TIME_UNITED_Q(1000),
                      -9,1,(1U & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_tag0.__PVT__data0_o 
                                  >> 0x15U)),20,(0xfffffU 
                                                 & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_tag0.__PVT__data0_o),
                      1,(1U & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_tag1.__PVT__data0_o 
                               >> 0x15U)),20,(0xfffffU 
                                              & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_tag1.__PVT__data0_o),
                      1,(1U & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_tag2.__PVT__data0_o 
                               >> 0x15U)),20,(0xfffffU 
                                              & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_tag2.__PVT__data0_o),
                      1,(1U & (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_tag3.__PVT__data0_o 
                               >> 0x15U)),20,(0xfffffU 
                                              & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_tag3.__PVT__data0_o),
                      64,VL_TIME_UNITED_Q(1000),-9,
                      256,vlSelf->__PVT__data0_data_out_m_w.data(),
                      256,vlSelf->__PVT__data1_data_out_m_w.data(),
                      256,vlSelf->__PVT__data2_data_out_m_w.data(),
                      256,vlSelf->__PVT__data3_data_out_m_w.data());
        }
        if (VL_UNLIKELY(((IData)(vlSelf->__PVT__inport_accept_r) 
                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__Vcellinp__u_icache__inport_rd_i)))) {
            VL_WRITEF("[ICACHE_CORE] t=%0t ACCEPT addr=%x rd=%b\n",
                      64,VL_TIME_UNITED_Q(1000),-9,
                      32,(IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellout__immu__PhysicalAddress),
                      1,vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__Vcellinp__u_icache__inport_rd_i);
        }
    }
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__Vcellinp__u_icache__inport_rd_i) 
             & (IData)(vlSelf->__PVT__inport_accept_r))) {
            vlSelf->__PVT__stats_read_q = ((IData)(1U) 
                                           + vlSelf->__PVT__stats_read_q);
        }
        if ((((IData)(vlSelf->__PVT__outport_rd_o) 
              | (IData)(vlSelf->__PVT__outport_wr_o)) 
             & (2U != (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.__PVT__u_egress__DOT__u_req__DOT__count)))) {
            vlSelf->__PVT__stats_miss_q = ((IData)(1U) 
                                           + vlSelf->__PVT__stats_miss_q);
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
        if (((6U != (IData)(vlSelf->__PVT__state_q)) 
             & (6U == (IData)(vlSelf->__PVT__next_state_r)))) {
            __Vdly__data_write_addr_q = (0x3ffU & (vlSelf->__PVT__outport_addr_o 
                                                   >> 2U));
        } else if (((7U != (IData)(vlSelf->__PVT__state_q)) 
                    & (7U == (IData)(vlSelf->__PVT__next_state_r)))) {
            __Vdly__data_write_addr_q = (0x3ffU & ((IData)(1U) 
                                                   + (IData)(vlSelf->__PVT__data_addr_m_r)));
        } else if (((6U == (IData)(vlSelf->__PVT__state_q)) 
                    & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.__PVT__mem_out_ack_w))) {
            __Vdly__data_write_addr_q = (0x3ffU & ((IData)(1U) 
                                                   + (IData)(vlSelf->__PVT__data_write_addr_q)));
        } else if (((7U == (IData)(vlSelf->__PVT__state_q)) 
                    & (2U != (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.__PVT__u_egress__DOT__u_req__DOT__count)))) {
            __Vdly__data_write_addr_q = (0x3ffU & ((IData)(1U) 
                                                   + (IData)(vlSelf->__PVT__data_write_addr_q)));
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
        if ((((3U == (IData)(vlSelf->__PVT__state_q)) 
              & ((IData)(vlSelf->__PVT__inport_rd_m_q) 
                 | (0U != (IData)(vlSelf->__PVT__inport_wr_m_q)))) 
             & (IData)(vlSelf->__PVT__tag_hit_any_m_w))) {
            vlSelf->__PVT__stats_hit_q = ((IData)(1U) 
                                          + vlSelf->__PVT__stats_hit_q);
        }
        if ((2U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.__PVT__u_egress__DOT__u_req__DOT__count))) {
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
             (2U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.__PVT__u_egress__DOT__u_req__DOT__count)))) {
            vlSelf->__PVT__pmem_wr_q = vlSelf->__PVT__outport_wr_o;
        } else if ((2U != (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.__PVT__u_egress__DOT__u_req__DOT__count))) {
            vlSelf->__PVT__pmem_wr_q = 0U;
        }
        if (vlSelf->__PVT__outport_rd_o) {
            vlSelf->__PVT__pmem_rd_q = (2U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.__PVT__u_egress__DOT__u_req__DOT__count));
        }
        if (vlSelf->__PVT__inport_accept_r) {
            vlSelf->__PVT__inport_data_m_q = 0U;
            vlSelf->__PVT__inport_addr_m_q = (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellout__immu__PhysicalAddress);
            vlSelf->__PVT__inport_paddr_m_q = (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst.__Vcellout__immu__PhysicalAddress);
            vlSelf->__PVT__inport_rd_m_q = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__Vcellinp__u_icache__inport_rd_i;
            vlSelf->__PVT__inport_wr_m_q = 0U;
        } else if (vlSelf->__PVT__inport_ack_r) {
            vlSelf->__PVT__inport_data_m_q = 0U;
            vlSelf->__PVT__inport_addr_m_q = 0U;
            vlSelf->__PVT__inport_paddr_m_q = 0U;
            vlSelf->__PVT__inport_rd_m_q = 0U;
            vlSelf->__PVT__inport_wr_m_q = 0U;
        }
        if (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.__PVT__mem_out_ack_w) 
             & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.__PVT__u_egress__DOT__read_done_q) 
                & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.__PVT__u_egress__DOT__read_error_q)))) {
            vlSelf->__PVT__error_q = 1U;
        } else if (vlSelf->__PVT__inport_ack_r) {
            vlSelf->__PVT__error_q = 0U;
        }
        if ((3U == (IData)(vlSelf->__PVT__state_q))) {
            vlSelf->__PVT__flush_last_q = 0U;
        } else if ((0x7fU == (IData)(vlSelf->__PVT__flush_addr_q))) {
            vlSelf->__PVT__flush_last_q = 1U;
        }
        if (((7U != (IData)(vlSelf->__PVT__state_q)) 
             & (7U == (IData)(vlSelf->__PVT__next_state_r)))) {
            vlSelf->__PVT__pmem_wr0_q = 1U;
        } else if ((2U != (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache.__PVT__u_egress__DOT__u_req__DOT__count))) {
            vlSelf->__PVT__pmem_wr0_q = 0U;
        }
        vlSelf->__PVT__data_sel_q = (7U & (IData)(vlSelf->__PVT__data_addr_x_r));
        if (((3U == (IData)(vlSelf->__PVT__state_q)) 
             & (1U == (IData)(vlSelf->__PVT__next_state_r)))) {
            vlSelf->__PVT__flushing_q = 1U;
        } else if (((2U == (IData)(vlSelf->__PVT__state_q)) 
                    & (3U == (IData)(vlSelf->__PVT__next_state_r)))) {
            vlSelf->__PVT__flushing_q = 0U;
        }
        vlSelf->__PVT__state_q = vlSelf->__PVT__next_state_r;
    } else {
        vlSelf->__PVT__stats_read_q = 0U;
        vlSelf->__PVT__stats_miss_q = 0U;
        vlSelf->__PVT__stats_stalls_q = 0U;
        vlSelf->__PVT__stats_evict_q = 0U;
        __Vdly__flush_addr_q = 0U;
        __Vdly__data_write_addr_q = 0U;
        __Vdly__replace_way_q = 0U;
        vlSelf->__PVT__stats_hit_q = 0U;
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
        vlSelf->__PVT__inport_data_m_q = 0U;
        vlSelf->__PVT__error_q = 0U;
        vlSelf->__PVT__flush_last_q = 0U;
        vlSelf->__PVT__pmem_wr0_q = 0U;
        vlSelf->__PVT__inport_addr_m_q = 0U;
        vlSelf->__PVT__data_sel_q = 0U;
        vlSelf->__PVT__inport_paddr_m_q = 0U;
        vlSelf->__PVT__flushing_q = 0U;
        vlSelf->__PVT__inport_rd_m_q = 0U;
        vlSelf->__PVT__inport_wr_m_q = 0U;
        vlSelf->__PVT__state_q = 0U;
    }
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
    if ((1U & (~ (IData)(vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n)))) {
        vlSelf->__PVT__stats_write_q = 0U;
    }
    vlSelf->__PVT__data_write_addr_q = __Vdly__data_write_addr_q;
    vlSelf->__PVT__replace_way_q = __Vdly__replace_way_q;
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

VL_INLINE_OPT void Vtb_top_l2_cache_core_32_vipt___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__1(Vtb_top_l2_cache_core_32_vipt* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+              Vtb_top_l2_cache_core_32_vipt___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__1\n"); );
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
    vlSelf->__PVT__tag3_hit_m_w = ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_tag3.__PVT__data0_o 
                                    >> 0x15U) & ((0xfffffU 
                                                  & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__u_tag3.__PVT__data0_o) 
                                                 == 
                                                 (vlSelf->__PVT__inport_paddr_m_q 
                                                  >> 0xcU)));
    vlSelf->__PVT__evict_way_r = ((2U & (IData)(vlSelf->__PVT__replace_way_q))
                                   ? ((1U & (IData)(vlSelf->__PVT__replace_way_q))
                                       ? (IData)(__VdfgExtracted_h19ba3d14__0)
                                       : (IData)(__VdfgExtracted_h79699eeb__0))
                                   : ((1U & (IData)(vlSelf->__PVT__replace_way_q))
                                       ? (IData)(__VdfgExtracted_h1396f726__0)
                                       : (IData)(__VdfgExtracted_h444a7009__0)));
    vlSelf->__PVT__tag_dirty_any_m_w = ((IData)(__VdfgExtracted_h444a7009__0) 
                                        | ((IData)(__VdfgExtracted_h1396f726__0) 
                                           | ((IData)(__VdfgExtracted_h79699eeb__0) 
                                              | (IData)(__VdfgExtracted_h19ba3d14__0))));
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
}

VL_INLINE_OPT void Vtb_top_l2_cache_core_32_vipt___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__0(Vtb_top_l2_cache_core_32_vipt* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+              Vtb_top_l2_cache_core_32_vipt___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__u_icache__u_core__0\n"); );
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
    vlSelf->__PVT__data0_write_m_r = 0U;
    vlSelf->__PVT__data1_write_m_r = 0U;
    vlSelf->__PVT__data2_write_m_r = 0U;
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
    vlSelf->__PVT__evict_addr_r = ((2U & (IData)(vlSelf->__PVT__replace_way_q))
                                    ? ((1U & (IData)(vlSelf->__PVT__replace_way_q))
                                        ? ((IData)(vlSelf->__PVT__flushing_q)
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
                                                      >> 5U)))))
                                        : ((IData)(vlSelf->__PVT__flushing_q)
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
                                                      >> 5U))))))
                                    : ((1U & (IData)(vlSelf->__PVT__replace_way_q))
                                        ? ((IData)(vlSelf->__PVT__flushing_q)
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
                                                      >> 5U)))))
                                        : ((IData)(vlSelf->__PVT__flushing_q)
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
                                                      >> 5U)))))));
    vlSelf->__PVT__outport_addr_o = ((IData)(vlSelf->__PVT__outport_rd_o)
                                      ? (0xffffffe0U 
                                         & vlSelf->__PVT__inport_addr_m_q)
                                      : (vlSelf->__PVT__evict_addr_r 
                                         << 5U));
}
