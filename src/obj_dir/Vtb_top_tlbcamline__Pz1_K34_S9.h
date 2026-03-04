// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Vtb_top.h for the primary calling header

#ifndef VERILATED_VTB_TOP_TLBCAMLINE__PZ1_K34_S9_H_
#define VERILATED_VTB_TOP_TLBCAMLINE__PZ1_K34_S9_H_  // guard

#include "verilated.h"
#include "verilated_timing.h"


class Vtb_top__Syms;

class alignas(VL_CACHE_LINE_BYTES) Vtb_top_tlbcamline__Pz1_K34_S9 final : public VerilatedModule {
  public:

    // DESIGN SPECIFIC STATE
    VL_IN8(__PVT__clk,0,0);
    VL_IN8(__PVT__reset,0,0);
    VL_IN8(__PVT__SV39Mode,0,0);
    VL_IN8(__PVT__WriteEnable,0,0);
    VL_IN8(__PVT__PTE_G,0,0);
    VL_IN8(__PVT__PTE_NAPOT,0,0);
    VL_IN8(__PVT__PageTypeWriteVal,1,0);
    VL_IN8(__PVT__TLBFlush,0,0);
    VL_OUT8(__PVT__PageTypeRead,1,0);
    VL_OUT8(__PVT__Match,0,0);
    CData/*0:0*/ __PVT__Valid;
    CData/*1:0*/ __PVT__PageType;
    VL_IN16(__PVT__SATP_ASID,15,0);
    VL_IN64(__PVT__VPN,35,0);
    QData/*51:0*/ __PVT__Key;

    // INTERNAL VARIABLES
    Vtb_top__Syms* const vlSymsp;

    // CONSTRUCTORS
    Vtb_top_tlbcamline__Pz1_K34_S9(Vtb_top__Syms* symsp, const char* v__name);
    ~Vtb_top_tlbcamline__Pz1_K34_S9();
    VL_UNCOPYABLE(Vtb_top_tlbcamline__Pz1_K34_S9);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
};


#endif  // guard
