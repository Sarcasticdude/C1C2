// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Vtb_top.h for the primary calling header

#ifndef VERILATED_VTB_TOP_TLBRAM__PZ1_T20_H_
#define VERILATED_VTB_TOP_TLBRAM__PZ1_T20_H_  // guard

#include "verilated.h"
#include "verilated_timing.h"


class Vtb_top__Syms;

class alignas(VL_CACHE_LINE_BYTES) Vtb_top_tlbram__Pz1_T20 final : public VerilatedModule {
  public:

    // DESIGN SPECIFIC STATE
    // Anonymous structures to workaround compiler member-count bugs
    struct {
        VL_IN8(__PVT__clk,0,0);
        VL_IN8(__PVT__reset,0,0);
        VL_OUT16(__PVT__PTEAccessBits,11,0);
        VL_IN(__PVT__Matches,31,0);
        VL_IN(__PVT__WriteEnables,31,0);
        VL_OUT(__PVT__PTE_Gs,31,0);
        VL_OUT(__PVT__PTE_NAPOTs,31,0);
        VL_IN64(__PVT__PTE,63,0);
        VL_OUT64(__PVT__PPN,43,0);
        QData/*63:0*/ __PVT__tlbramline__BRA__31__KET____DOT__line;
        QData/*57:0*/ __PVT__tlbramline__BRA__31__KET____DOT__genblk1__DOT__ptereg;
        QData/*63:0*/ __PVT__tlbramline__BRA__30__KET____DOT__line;
        QData/*57:0*/ __PVT__tlbramline__BRA__30__KET____DOT__genblk1__DOT__ptereg;
        QData/*63:0*/ __PVT__tlbramline__BRA__29__KET____DOT__line;
        QData/*57:0*/ __PVT__tlbramline__BRA__29__KET____DOT__genblk1__DOT__ptereg;
        QData/*63:0*/ __PVT__tlbramline__BRA__28__KET____DOT__line;
        QData/*57:0*/ __PVT__tlbramline__BRA__28__KET____DOT__genblk1__DOT__ptereg;
        QData/*63:0*/ __PVT__tlbramline__BRA__27__KET____DOT__line;
        QData/*57:0*/ __PVT__tlbramline__BRA__27__KET____DOT__genblk1__DOT__ptereg;
        QData/*63:0*/ __PVT__tlbramline__BRA__26__KET____DOT__line;
        QData/*57:0*/ __PVT__tlbramline__BRA__26__KET____DOT__genblk1__DOT__ptereg;
        QData/*63:0*/ __PVT__tlbramline__BRA__25__KET____DOT__line;
        QData/*57:0*/ __PVT__tlbramline__BRA__25__KET____DOT__genblk1__DOT__ptereg;
        QData/*63:0*/ __PVT__tlbramline__BRA__24__KET____DOT__line;
        QData/*57:0*/ __PVT__tlbramline__BRA__24__KET____DOT__genblk1__DOT__ptereg;
        QData/*63:0*/ __PVT__tlbramline__BRA__23__KET____DOT__line;
        QData/*57:0*/ __PVT__tlbramline__BRA__23__KET____DOT__genblk1__DOT__ptereg;
        QData/*63:0*/ __PVT__tlbramline__BRA__22__KET____DOT__line;
        QData/*57:0*/ __PVT__tlbramline__BRA__22__KET____DOT__genblk1__DOT__ptereg;
        QData/*63:0*/ __PVT__tlbramline__BRA__21__KET____DOT__line;
        QData/*57:0*/ __PVT__tlbramline__BRA__21__KET____DOT__genblk1__DOT__ptereg;
        QData/*63:0*/ __PVT__tlbramline__BRA__20__KET____DOT__line;
        QData/*57:0*/ __PVT__tlbramline__BRA__20__KET____DOT__genblk1__DOT__ptereg;
        QData/*63:0*/ __PVT__tlbramline__BRA__19__KET____DOT__line;
        QData/*57:0*/ __PVT__tlbramline__BRA__19__KET____DOT__genblk1__DOT__ptereg;
        QData/*63:0*/ __PVT__tlbramline__BRA__18__KET____DOT__line;
        QData/*57:0*/ __PVT__tlbramline__BRA__18__KET____DOT__genblk1__DOT__ptereg;
        QData/*63:0*/ __PVT__tlbramline__BRA__17__KET____DOT__line;
        QData/*57:0*/ __PVT__tlbramline__BRA__17__KET____DOT__genblk1__DOT__ptereg;
        QData/*63:0*/ __PVT__tlbramline__BRA__16__KET____DOT__line;
        QData/*57:0*/ __PVT__tlbramline__BRA__16__KET____DOT__genblk1__DOT__ptereg;
        QData/*63:0*/ __PVT__tlbramline__BRA__15__KET____DOT__line;
        QData/*57:0*/ __PVT__tlbramline__BRA__15__KET____DOT__genblk1__DOT__ptereg;
        QData/*63:0*/ __PVT__tlbramline__BRA__14__KET____DOT__line;
        QData/*57:0*/ __PVT__tlbramline__BRA__14__KET____DOT__genblk1__DOT__ptereg;
        QData/*63:0*/ __PVT__tlbramline__BRA__13__KET____DOT__line;
        QData/*57:0*/ __PVT__tlbramline__BRA__13__KET____DOT__genblk1__DOT__ptereg;
        QData/*63:0*/ __PVT__tlbramline__BRA__12__KET____DOT__line;
        QData/*57:0*/ __PVT__tlbramline__BRA__12__KET____DOT__genblk1__DOT__ptereg;
        QData/*63:0*/ __PVT__tlbramline__BRA__11__KET____DOT__line;
        QData/*57:0*/ __PVT__tlbramline__BRA__11__KET____DOT__genblk1__DOT__ptereg;
        QData/*63:0*/ __PVT__tlbramline__BRA__10__KET____DOT__line;
        QData/*57:0*/ __PVT__tlbramline__BRA__10__KET____DOT__genblk1__DOT__ptereg;
        QData/*63:0*/ __PVT__tlbramline__BRA__9__KET____DOT__line;
        QData/*57:0*/ __PVT__tlbramline__BRA__9__KET____DOT__genblk1__DOT__ptereg;
        QData/*63:0*/ __PVT__tlbramline__BRA__8__KET____DOT__line;
        QData/*57:0*/ __PVT__tlbramline__BRA__8__KET____DOT__genblk1__DOT__ptereg;
        QData/*63:0*/ __PVT__tlbramline__BRA__7__KET____DOT__line;
        QData/*57:0*/ __PVT__tlbramline__BRA__7__KET____DOT__genblk1__DOT__ptereg;
        QData/*63:0*/ __PVT__tlbramline__BRA__6__KET____DOT__line;
        QData/*57:0*/ __PVT__tlbramline__BRA__6__KET____DOT__genblk1__DOT__ptereg;
        QData/*63:0*/ __PVT__tlbramline__BRA__5__KET____DOT__line;
        QData/*57:0*/ __PVT__tlbramline__BRA__5__KET____DOT__genblk1__DOT__ptereg;
        QData/*63:0*/ __PVT__tlbramline__BRA__4__KET____DOT__line;
    };
    struct {
        QData/*57:0*/ __PVT__tlbramline__BRA__4__KET____DOT__genblk1__DOT__ptereg;
        QData/*63:0*/ __PVT__tlbramline__BRA__3__KET____DOT__line;
        QData/*57:0*/ __PVT__tlbramline__BRA__3__KET____DOT__genblk1__DOT__ptereg;
        QData/*63:0*/ __PVT__tlbramline__BRA__2__KET____DOT__line;
        QData/*57:0*/ __PVT__tlbramline__BRA__2__KET____DOT__genblk1__DOT__ptereg;
        QData/*63:0*/ __PVT__tlbramline__BRA__1__KET____DOT__line;
        QData/*57:0*/ __PVT__tlbramline__BRA__1__KET____DOT__genblk1__DOT__ptereg;
        QData/*63:0*/ __PVT__tlbramline__BRA__0__KET____DOT__line;
        QData/*57:0*/ __PVT__tlbramline__BRA__0__KET____DOT__genblk1__DOT__ptereg;
        QData/*57:0*/ tlbramline__BRA__0__KET____DOT____Vcellinp__genblk1__DOT__pteflop____pinNumber4;
        VlUnpacked<QData/*63:0*/, 32> __PVT__RamRead;
        VlUnpacked<QData/*63:0*/, 31> __PVT__PTEOr__DOT__genblk1__DOT__mid;
    };

    // INTERNAL VARIABLES
    Vtb_top__Syms* const vlSymsp;

    // CONSTRUCTORS
    Vtb_top_tlbram__Pz1_T20(Vtb_top__Syms* symsp, const char* v__name);
    ~Vtb_top_tlbram__Pz1_T20();
    VL_UNCOPYABLE(Vtb_top_tlbram__Pz1_T20);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
};


#endif  // guard
