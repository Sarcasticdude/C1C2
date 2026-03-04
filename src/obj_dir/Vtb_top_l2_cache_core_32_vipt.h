// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Vtb_top.h for the primary calling header

#ifndef VERILATED_VTB_TOP_L2_CACHE_CORE_32_VIPT_H_
#define VERILATED_VTB_TOP_L2_CACHE_CORE_32_VIPT_H_  // guard

#include "verilated.h"
#include "verilated_timing.h"
class Vtb_top_l2_cache_data_ram_32;
class Vtb_top_l2_cache_tag_ram_32;


class Vtb_top__Syms;

class alignas(VL_CACHE_LINE_BYTES) Vtb_top_l2_cache_core_32_vipt final : public VerilatedModule {
  public:
    // CELLS
    Vtb_top_l2_cache_tag_ram_32* u_tag0;
    Vtb_top_l2_cache_tag_ram_32* u_tag1;
    Vtb_top_l2_cache_tag_ram_32* u_tag2;
    Vtb_top_l2_cache_tag_ram_32* u_tag3;
    Vtb_top_l2_cache_data_ram_32* u_data0_0;
    Vtb_top_l2_cache_data_ram_32* u_data0_1;
    Vtb_top_l2_cache_data_ram_32* u_data0_2;
    Vtb_top_l2_cache_data_ram_32* u_data0_3;
    Vtb_top_l2_cache_data_ram_32* u_data0_4;
    Vtb_top_l2_cache_data_ram_32* u_data0_5;
    Vtb_top_l2_cache_data_ram_32* u_data0_6;
    Vtb_top_l2_cache_data_ram_32* u_data0_7;
    Vtb_top_l2_cache_data_ram_32* u_data1_0;
    Vtb_top_l2_cache_data_ram_32* u_data1_1;
    Vtb_top_l2_cache_data_ram_32* u_data1_2;
    Vtb_top_l2_cache_data_ram_32* u_data1_3;
    Vtb_top_l2_cache_data_ram_32* u_data1_4;
    Vtb_top_l2_cache_data_ram_32* u_data1_5;
    Vtb_top_l2_cache_data_ram_32* u_data1_6;
    Vtb_top_l2_cache_data_ram_32* u_data1_7;
    Vtb_top_l2_cache_data_ram_32* u_data2_0;
    Vtb_top_l2_cache_data_ram_32* u_data2_1;
    Vtb_top_l2_cache_data_ram_32* u_data2_2;
    Vtb_top_l2_cache_data_ram_32* u_data2_3;
    Vtb_top_l2_cache_data_ram_32* u_data2_4;
    Vtb_top_l2_cache_data_ram_32* u_data2_5;
    Vtb_top_l2_cache_data_ram_32* u_data2_6;
    Vtb_top_l2_cache_data_ram_32* u_data2_7;
    Vtb_top_l2_cache_data_ram_32* u_data3_0;
    Vtb_top_l2_cache_data_ram_32* u_data3_1;
    Vtb_top_l2_cache_data_ram_32* u_data3_2;
    Vtb_top_l2_cache_data_ram_32* u_data3_3;
    Vtb_top_l2_cache_data_ram_32* u_data3_4;
    Vtb_top_l2_cache_data_ram_32* u_data3_5;
    Vtb_top_l2_cache_data_ram_32* u_data3_6;
    Vtb_top_l2_cache_data_ram_32* u_data3_7;

    // DESIGN SPECIFIC STATE
    // Anonymous structures to workaround compiler member-count bugs
    struct {
        VL_IN8(__PVT__clk_i,0,0);
        VL_IN8(__PVT__rst_i,0,0);
        VL_IN8(__PVT__flush_i,0,0);
        VL_IN8(__PVT__SelHPTW,0,0);
        VL_IN8(__PVT__inport_rd_i,0,0);
        VL_IN8(__PVT__inport_wr_i,3,0);
        VL_IN8(__PVT__outport_accept_i,0,0);
        VL_IN8(__PVT__outport_ack_i,0,0);
        VL_IN8(__PVT__outport_error_i,0,0);
        VL_OUT8(__PVT__inport_accept_o,0,0);
        VL_OUT8(__PVT__inport_ack_o,0,0);
        VL_OUT8(__PVT__inport_error_o,0,0);
        VL_OUT8(__PVT__outport_wr_o,0,0);
        VL_OUT8(__PVT__outport_rd_o,0,0);
        CData/*0:0*/ __PVT__tag_hit_any_m_w;
        CData/*0:0*/ __PVT__tag0_hit_m_w;
        CData/*0:0*/ __PVT__tag1_hit_m_w;
        CData/*0:0*/ __PVT__tag2_hit_m_w;
        CData/*0:0*/ __PVT__tag3_hit_m_w;
        CData/*6:0*/ __PVT__flush_addr_q;
        CData/*6:0*/ __PVT__tag_addr_x_r;
        CData/*6:0*/ __PVT__tag_addr_m_r;
        CData/*3:0*/ __PVT__inport_wr_m_q;
        CData/*0:0*/ __PVT__inport_rd_m_q;
        CData/*3:0*/ __PVT__next_state_r;
        CData/*3:0*/ __PVT__state_q;
        CData/*0:0*/ __PVT__inport_accept_r;
        CData/*1:0*/ __PVT__replace_way_q;
        CData/*0:0*/ __PVT__evict_way_w;
        CData/*0:0*/ __PVT__tag_dirty_any_m_w;
        CData/*0:0*/ __PVT__flushing_q;
        CData/*0:0*/ __PVT__tag0_write_m_r;
        CData/*0:0*/ __PVT__tag1_write_m_r;
        CData/*0:0*/ __PVT__tag2_write_m_r;
        CData/*0:0*/ __PVT__tag3_write_m_r;
        CData/*0:0*/ __PVT__evict_way_r;
        CData/*0:0*/ __PVT__flush_last_q;
        CData/*2:0*/ __PVT__data_sel_q;
        CData/*0:0*/ __PVT__inport_ack_r;
        CData/*0:0*/ __PVT__pmem_rd_q;
        CData/*0:0*/ __PVT__pmem_wr0_q;
        CData/*0:0*/ __PVT__pmem_wr_q;
        CData/*0:0*/ __PVT__error_q;
        SData/*9:0*/ __PVT__data_addr_x_r;
        SData/*9:0*/ __PVT__data_addr_m_r;
        SData/*9:0*/ __PVT__data_write_addr_q;
        VL_IN(__PVT__inport_addr_i,31,0);
        VL_IN(__PVT__inport_paddr_i,31,0);
        VL_IN(__PVT__inport_data_wr_i,31,0);
        VL_INW(__PVT__outport_read_data_i,255,0,8);
        VL_OUT(__PVT__inport_data_rd_o,31,0);
        VL_OUT(__PVT__outport_addr_o,31,0);
        VL_OUTW(__PVT__outport_write_data_o,255,0,8);
        VlWide<8>/*255:0*/ __PVT__data0_data_out_m_w;
        VlWide<8>/*255:0*/ __PVT__data1_data_out_m_w;
        VlWide<8>/*255:0*/ __PVT__data2_data_out_m_w;
        VlWide<8>/*255:0*/ __PVT__data3_data_out_m_w;
        IData/*31:0*/ __PVT__inport_addr_m_q;
        IData/*31:0*/ __PVT__inport_data_m_q;
        IData/*31:0*/ __PVT__inport_paddr_m_q;
        IData/*21:0*/ __PVT__tag_data_in_m_r;
        IData/*21:0*/ __PVT__addr_hit_way0__Vstatic__tag_data;
        IData/*21:0*/ __PVT__addr_hit_way1__Vstatic__tag_data;
        VlWide<8>/*255:0*/ __PVT__evict_data_r;
    };
    struct {
        IData/*26:0*/ __PVT__evict_addr_r;
        IData/*31:0*/ __PVT__data0_write_m_r;
        VlWide<8>/*255:0*/ __PVT__data0_data_in_m_w;
        IData/*31:0*/ __PVT__data1_write_m_r;
        IData/*31:0*/ __PVT__data2_write_m_r;
        IData/*31:0*/ __PVT__data3_write_m_r;
        IData/*31:0*/ __PVT__data_r;
        VlWide<8>/*255:0*/ __PVT__data_wide_r;
        VlWide<8>/*255:0*/ __PVT__pmem_write_data_q;
        VlWide<3>/*79:0*/ __PVT__dbg_state;
        IData/*31:0*/ __PVT__stats_read_q;
        IData/*31:0*/ __PVT__stats_write_q;
        IData/*31:0*/ __PVT__stats_hit_q;
        IData/*31:0*/ __PVT__stats_miss_q;
        IData/*31:0*/ __PVT__stats_evict_q;
        IData/*31:0*/ __PVT__stats_stalls_q;
    };

    // INTERNAL VARIABLES
    Vtb_top__Syms* const vlSymsp;

    // CONSTRUCTORS
    Vtb_top_l2_cache_core_32_vipt(Vtb_top__Syms* symsp, const char* v__name);
    ~Vtb_top_l2_cache_core_32_vipt();
    VL_UNCOPYABLE(Vtb_top_l2_cache_core_32_vipt);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
    bool addr_hit_way0(uint32_t addr);
    bool addr_hit_way1(uint32_t addr);
    uint32_t data_way0(uint32_t addr);
    uint32_t data_way1(uint32_t addr);
};


#endif  // guard
