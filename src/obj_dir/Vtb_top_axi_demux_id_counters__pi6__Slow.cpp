// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vtb_top.h for the primary calling header

#include "Vtb_top__pch.h"
#include "Vtb_top__Syms.h"
#include "Vtb_top_axi_demux_id_counters__pi6.h"

void Vtb_top_axi_demux_id_counters__pi6___ctor_var_reset(Vtb_top_axi_demux_id_counters__pi6* vlSelf);

Vtb_top_axi_demux_id_counters__pi6::Vtb_top_axi_demux_id_counters__pi6(Vtb_top__Syms* symsp, const char* v__name)
    : VerilatedModule{v__name}
    , vlSymsp{symsp}
 {
    // Reset structure values
    Vtb_top_axi_demux_id_counters__pi6___ctor_var_reset(this);
}

void Vtb_top_axi_demux_id_counters__pi6::__Vconfigure(bool first) {
    if (false && first) {}  // Prevent unused
}

Vtb_top_axi_demux_id_counters__pi6::~Vtb_top_axi_demux_id_counters__pi6() {
}
