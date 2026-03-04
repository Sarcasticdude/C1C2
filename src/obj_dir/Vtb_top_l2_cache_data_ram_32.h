// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Vtb_top.h for the primary calling header

#ifndef VERILATED_VTB_TOP_L2_CACHE_DATA_RAM_32_H_
#define VERILATED_VTB_TOP_L2_CACHE_DATA_RAM_32_H_  // guard

#include "verilated.h"
#include "verilated_timing.h"


class Vtb_top__Syms;

class alignas(VL_CACHE_LINE_BYTES) Vtb_top_l2_cache_data_ram_32 final : public VerilatedModule {
  public:

    // DESIGN SPECIFIC STATE
    VL_IN8(__PVT__clk0_i,0,0);
    VL_IN8(__PVT__clk1_i,0,0);
    VL_IN8(__PVT__rst0_i,0,0);
    VL_IN8(__PVT__wr0_i,3,0);
    VL_IN8(__PVT__rst1_i,0,0);
    VL_IN8(__PVT__wr1_i,3,0);
    VL_IN16(__PVT__addr0_i,10,0);
    VL_IN16(__PVT__addr1_i,10,0);
    VL_IN(__PVT__data0_i,31,0);
    VL_IN(__PVT__data1_i,31,0);
    VL_OUT(__PVT__data0_o,31,0);
    VL_OUT(__PVT__data1_o,31,0);
    IData/*31:0*/ __PVT__ram_read0_q;
    IData/*31:0*/ __PVT__ram_read1_q;
    VlUnpacked<IData/*31:0*/, 2048> ram;

    // INTERNAL VARIABLES
    Vtb_top__Syms* const vlSymsp;

    // CONSTRUCTORS
    Vtb_top_l2_cache_data_ram_32(Vtb_top__Syms* symsp, const char* v__name);
    ~Vtb_top_l2_cache_data_ram_32();
    VL_UNCOPYABLE(Vtb_top_l2_cache_data_ram_32);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
};


#endif  // guard
