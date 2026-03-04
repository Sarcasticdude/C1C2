// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vtb_top.h for the primary calling header

#include "Vtb_top__pch.h"
#include "Vtb_top_l2_cache_core_32_vipt.h"

VL_ATTR_COLD void Vtb_top_l2_cache_core_32_vipt___ctor_var_reset(Vtb_top_l2_cache_core_32_vipt* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+              Vtb_top_l2_cache_core_32_vipt___ctor_var_reset\n"); );
    // Body
    vlSelf->__PVT__clk_i = VL_RAND_RESET_I(1);
    vlSelf->__PVT__rst_i = VL_RAND_RESET_I(1);
    vlSelf->__PVT__flush_i = VL_RAND_RESET_I(1);
    vlSelf->__PVT__inport_addr_i = VL_RAND_RESET_I(32);
    vlSelf->__PVT__inport_paddr_i = VL_RAND_RESET_I(32);
    vlSelf->__PVT__SelHPTW = VL_RAND_RESET_I(1);
    vlSelf->__PVT__inport_data_wr_i = VL_RAND_RESET_I(32);
    vlSelf->__PVT__inport_rd_i = VL_RAND_RESET_I(1);
    vlSelf->__PVT__inport_wr_i = VL_RAND_RESET_I(4);
    vlSelf->__PVT__outport_accept_i = VL_RAND_RESET_I(1);
    vlSelf->__PVT__outport_ack_i = VL_RAND_RESET_I(1);
    vlSelf->__PVT__outport_error_i = VL_RAND_RESET_I(1);
    VL_RAND_RESET_W(256, vlSelf->__PVT__outport_read_data_i);
    vlSelf->__PVT__inport_data_rd_o = VL_RAND_RESET_I(32);
    vlSelf->__PVT__inport_accept_o = VL_RAND_RESET_I(1);
    vlSelf->__PVT__inport_ack_o = VL_RAND_RESET_I(1);
    vlSelf->__PVT__inport_error_o = VL_RAND_RESET_I(1);
    vlSelf->__PVT__outport_wr_o = VL_RAND_RESET_I(1);
    vlSelf->__PVT__outport_rd_o = VL_RAND_RESET_I(1);
    vlSelf->__PVT__outport_addr_o = VL_RAND_RESET_I(32);
    VL_RAND_RESET_W(256, vlSelf->__PVT__outport_write_data_o);
    VL_RAND_RESET_W(256, vlSelf->__PVT__data0_data_out_m_w);
    VL_RAND_RESET_W(256, vlSelf->__PVT__data1_data_out_m_w);
    VL_RAND_RESET_W(256, vlSelf->__PVT__data2_data_out_m_w);
    VL_RAND_RESET_W(256, vlSelf->__PVT__data3_data_out_m_w);
    vlSelf->__PVT__tag_hit_any_m_w = VL_RAND_RESET_I(1);
    vlSelf->__PVT__tag0_hit_m_w = VL_RAND_RESET_I(1);
    vlSelf->__PVT__tag1_hit_m_w = VL_RAND_RESET_I(1);
    vlSelf->__PVT__tag2_hit_m_w = VL_RAND_RESET_I(1);
    vlSelf->__PVT__tag3_hit_m_w = VL_RAND_RESET_I(1);
    vlSelf->__PVT__flush_addr_q = VL_RAND_RESET_I(7);
    vlSelf->__PVT__tag_addr_x_r = VL_RAND_RESET_I(7);
    vlSelf->__PVT__tag_addr_m_r = VL_RAND_RESET_I(7);
    vlSelf->__PVT__inport_addr_m_q = VL_RAND_RESET_I(32);
    vlSelf->__PVT__inport_data_m_q = VL_RAND_RESET_I(32);
    vlSelf->__PVT__inport_wr_m_q = VL_RAND_RESET_I(4);
    vlSelf->__PVT__inport_rd_m_q = VL_RAND_RESET_I(1);
    vlSelf->__PVT__inport_paddr_m_q = VL_RAND_RESET_I(32);
    vlSelf->__PVT__next_state_r = VL_RAND_RESET_I(4);
    vlSelf->__PVT__state_q = VL_RAND_RESET_I(4);
    vlSelf->__PVT__inport_accept_r = VL_RAND_RESET_I(1);
    vlSelf->__PVT__replace_way_q = VL_RAND_RESET_I(2);
    vlSelf->__PVT__evict_way_w = VL_RAND_RESET_I(1);
    vlSelf->__PVT__tag_dirty_any_m_w = VL_RAND_RESET_I(1);
    vlSelf->__PVT__flushing_q = VL_RAND_RESET_I(1);
    vlSelf->__PVT__tag_data_in_m_r = VL_RAND_RESET_I(22);
    vlSelf->__PVT__tag0_write_m_r = VL_RAND_RESET_I(1);
    vlSelf->__PVT__addr_hit_way0__Vstatic__tag_data = VL_RAND_RESET_I(22);
    vlSelf->__PVT__tag1_write_m_r = VL_RAND_RESET_I(1);
    vlSelf->__PVT__addr_hit_way1__Vstatic__tag_data = VL_RAND_RESET_I(22);
    vlSelf->__PVT__tag2_write_m_r = VL_RAND_RESET_I(1);
    vlSelf->__PVT__tag3_write_m_r = VL_RAND_RESET_I(1);
    vlSelf->__PVT__evict_way_r = VL_RAND_RESET_I(1);
    VL_RAND_RESET_W(256, vlSelf->__PVT__evict_data_r);
    vlSelf->__PVT__evict_addr_r = VL_RAND_RESET_I(27);
    vlSelf->__PVT__data_addr_x_r = VL_RAND_RESET_I(10);
    vlSelf->__PVT__data_addr_m_r = VL_RAND_RESET_I(10);
    vlSelf->__PVT__data_write_addr_q = VL_RAND_RESET_I(10);
    vlSelf->__PVT__data0_write_m_r = VL_RAND_RESET_I(32);
    VL_RAND_RESET_W(256, vlSelf->__PVT__data0_data_in_m_w);
    vlSelf->__PVT__data1_write_m_r = VL_RAND_RESET_I(32);
    vlSelf->__PVT__data2_write_m_r = VL_RAND_RESET_I(32);
    vlSelf->__PVT__data3_write_m_r = VL_RAND_RESET_I(32);
    vlSelf->__PVT__flush_last_q = VL_RAND_RESET_I(1);
    vlSelf->__PVT__data_sel_q = VL_RAND_RESET_I(3);
    vlSelf->__PVT__data_r = VL_RAND_RESET_I(32);
    VL_RAND_RESET_W(256, vlSelf->__PVT__data_wide_r);
    vlSelf->__PVT__inport_ack_r = VL_RAND_RESET_I(1);
    vlSelf->__PVT__pmem_rd_q = VL_RAND_RESET_I(1);
    vlSelf->__PVT__pmem_wr0_q = VL_RAND_RESET_I(1);
    vlSelf->__PVT__pmem_wr_q = VL_RAND_RESET_I(1);
    VL_RAND_RESET_W(256, vlSelf->__PVT__pmem_write_data_q);
    vlSelf->__PVT__error_q = VL_RAND_RESET_I(1);
    VL_RAND_RESET_W(80, vlSelf->__PVT__dbg_state);
    vlSelf->__PVT__stats_read_q = VL_RAND_RESET_I(32);
    vlSelf->__PVT__stats_write_q = VL_RAND_RESET_I(32);
    vlSelf->__PVT__stats_hit_q = VL_RAND_RESET_I(32);
    vlSelf->__PVT__stats_miss_q = VL_RAND_RESET_I(32);
    vlSelf->__PVT__stats_evict_q = VL_RAND_RESET_I(32);
    vlSelf->__PVT__stats_stalls_q = VL_RAND_RESET_I(32);
}
