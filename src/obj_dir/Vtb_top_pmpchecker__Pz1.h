// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Vtb_top.h for the primary calling header

#ifndef VERILATED_VTB_TOP_PMPCHECKER__PZ1_H_
#define VERILATED_VTB_TOP_PMPCHECKER__PZ1_H_  // guard

#include "verilated.h"
#include "verilated_timing.h"


class Vtb_top__Syms;

class alignas(VL_CACHE_LINE_BYTES) Vtb_top_pmpchecker__Pz1 final : public VerilatedModule {
  public:

    // DESIGN SPECIFIC STATE
    // Anonymous structures to workaround compiler member-count bugs
    struct {
        VL_IN8(__PVT__EffectivePrivilegeModeW,1,0);
        VL_IN8(__PVT__ExecuteAccessF,0,0);
        VL_IN8(__PVT__WriteAccessM,0,0);
        VL_IN8(__PVT__ReadAccessM,0,0);
        VL_IN8(__PVT__Size,1,0);
        VL_IN8(__PVT__CMOpM,3,0);
        VL_OUT8(__PVT__PMPInstrAccessFaultF,0,0);
        VL_OUT8(__PVT__PMPLoadAccessFaultM,0,0);
        VL_OUT8(__PVT__PMPStoreAmoAccessFaultM,0,0);
        CData/*0:0*/ __PVT__EnforcePMP;
        CData/*2:0*/ __PVT__SizeBytesMinus1;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__62__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__61__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__60__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__59__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__58__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__57__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__56__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__55__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__54__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__53__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__52__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__51__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__50__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__49__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__48__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__47__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__46__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__45__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__44__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__43__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__42__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__41__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__40__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__39__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__38__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__37__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__36__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__35__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__34__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__33__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__32__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__31__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__30__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__29__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__28__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__27__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__26__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__25__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__24__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__23__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__22__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__21__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__20__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__19__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__18__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__17__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__16__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__15__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__14__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__13__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__12__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__11__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__10__KET____Match;
    };
    struct {
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__9__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__8__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__7__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__6__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__5__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__4__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__3__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__2__KET____Match;
        CData/*0:0*/ __Vcellout__pmp__DOT__pmpadrdecs__BRA__1__KET____Match;
        CData/*0:0*/ __Vcellinp__pmp__DOT__pmpadrdecs__BRA__0__KET____FirstMatch;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__63__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__62__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__61__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__60__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__59__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__58__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__57__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__56__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__55__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__54__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__53__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__52__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__51__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__50__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__49__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__48__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__47__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__46__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__45__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__44__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__43__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__42__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__41__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__40__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__39__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__38__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__37__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__36__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__35__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__34__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__33__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__32__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__31__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__30__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__29__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__28__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__27__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__26__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__25__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__24__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__23__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__22__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__21__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__20__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__19__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__18__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__17__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__16__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__15__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__14__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__13__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__12__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__11__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__10__KET____DOT__PAltPMPAdr;
    };
    struct {
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__9__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__8__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__7__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__6__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__5__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__4__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__3__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__2__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__1__KET____DOT__PAltPMPAdr;
        CData/*0:0*/ __PVT__pmp__DOT__pmpadrdecs__BRA__0__KET____DOT__TORMatch;
        CData/*7:0*/ __VdfgTmp_hbcc5f06b__0;
        CData/*6:0*/ __VdfgTmp_h846d8d0a__0;
        CData/*5:0*/ __VdfgTmp_h43f06599__0;
        CData/*4:0*/ __VdfgTmp_he189b1dc__0;
        CData/*3:0*/ __VdfgTmp_hf8b83c9a__0;
        CData/*2:0*/ __VdfgTmp_hf883207a__0;
        CData/*1:0*/ __VdfgTmp_haef7437d__0;
        SData/*15:0*/ __VdfgTmp_h651fd95b__0;
        SData/*14:0*/ __VdfgTmp_hd82e9ec6__0;
        SData/*13:0*/ __VdfgTmp_h5f418003__0;
        SData/*12:0*/ __VdfgTmp_h40cd224a__0;
        SData/*11:0*/ __VdfgTmp_h5447cabf__0;
        SData/*10:0*/ __VdfgTmp_h343f36b5__0;
        SData/*9:0*/ __VdfgTmp_h79585ed0__0;
        SData/*8:0*/ __VdfgTmp_ha817e880__0;
        IData/*31:0*/ __VdfgTmp_h897b7127__0;
        IData/*30:0*/ __VdfgTmp_h1f1dedfe__0;
        IData/*29:0*/ __VdfgTmp_h0689a8a4__0;
        IData/*28:0*/ __VdfgTmp_h4a92e49b__0;
        IData/*27:0*/ __VdfgTmp_h549a44d1__0;
        IData/*26:0*/ __VdfgTmp_hd68ab138__0;
        IData/*25:0*/ __VdfgTmp_hf6a5524b__0;
        IData/*24:0*/ __VdfgTmp_hfef2f435__0;
        IData/*23:0*/ __VdfgTmp_he4f35686__0;
        IData/*22:0*/ __VdfgTmp_h81ab132b__0;
        IData/*21:0*/ __VdfgTmp_h13931423__0;
        IData/*20:0*/ __VdfgTmp_hb1432c81__0;
        IData/*19:0*/ __VdfgTmp_h754d5fc7__0;
        IData/*18:0*/ __VdfgTmp_h1f573e9f__0;
        IData/*17:0*/ __VdfgTmp_h25a4df6b__0;
        IData/*16:0*/ __VdfgTmp_h10769ed5__0;
        VL_IN64(__PVT__PhysicalAddress,55,0);
        QData/*63:0*/ __PVT__FirstMatch;
        QData/*63:0*/ __PVT__L;
        QData/*63:0*/ __PVT__X;
        QData/*63:0*/ __PVT__W;
        QData/*63:0*/ __PVT__R;
        QData/*63:0*/ __PVT__PAgePMPAdr;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__63__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__62__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__61__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__60__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__59__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__58__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__57__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__56__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__55__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__54__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__53__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__52__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__51__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__50__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__49__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__48__KET____DOT____VdfgTmp_h9073bbe7__0;
    };
    struct {
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__47__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__46__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__45__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__44__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__43__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__42__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__41__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__40__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__39__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__38__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__37__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__36__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__35__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__34__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__33__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__32__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__31__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__30__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__29__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__28__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__27__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__26__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__25__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__24__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__23__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__22__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__21__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__20__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__19__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__18__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__17__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__16__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__15__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__14__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__13__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__12__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__11__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__10__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__9__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__8__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__7__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__6__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__5__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__4__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__3__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__2__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__1__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*53:0*/ pmp__DOT__pmpadrdecs__BRA__0__KET____DOT____VdfgTmp_h9073bbe7__0;
        QData/*61:0*/ __VdfgTmp_h69092ee2__0;
        QData/*60:0*/ __VdfgTmp_h1ce7ad31__0;
        QData/*59:0*/ __VdfgTmp_h8735f880__0;
        QData/*58:0*/ __VdfgTmp_hf8d2a73b__0;
        QData/*57:0*/ __VdfgTmp_hef298f53__0;
        QData/*56:0*/ __VdfgTmp_hefc67906__0;
        QData/*55:0*/ __VdfgTmp_h82e438c7__0;
        QData/*54:0*/ __VdfgTmp_h51984da7__0;
        QData/*53:0*/ __VdfgTmp_h0c9d4449__0;
        QData/*52:0*/ __VdfgTmp_h7add571f__0;
        QData/*51:0*/ __VdfgTmp_hbaac1b8c__0;
        QData/*50:0*/ __VdfgTmp_hbcb21ec2__0;
        QData/*49:0*/ __VdfgTmp_he9bf4e3f__0;
        QData/*48:0*/ __VdfgTmp_hee5a5e22__0;
        QData/*47:0*/ __VdfgTmp_h02ce7ee9__0;
        QData/*46:0*/ __VdfgTmp_hafa51730__0;
    };
    struct {
        QData/*45:0*/ __VdfgTmp_hf58f1aa0__0;
        QData/*44:0*/ __VdfgTmp_hd405e6f2__0;
        QData/*43:0*/ __VdfgTmp_h5b3d26e1__0;
        QData/*42:0*/ __VdfgTmp_h9126c07e__0;
        QData/*41:0*/ __VdfgTmp_h73d9ac5a__0;
        QData/*40:0*/ __VdfgTmp_h787da010__0;
        QData/*39:0*/ __VdfgTmp_haf397f58__0;
        QData/*38:0*/ __VdfgTmp_h76de30bc__0;
        QData/*37:0*/ __VdfgTmp_h201c7c00__0;
        QData/*36:0*/ __VdfgTmp_h25708ff7__0;
        QData/*35:0*/ __VdfgTmp_hc74dab77__0;
        QData/*34:0*/ __VdfgTmp_h626afd45__0;
        QData/*33:0*/ __VdfgTmp_hec3a37b2__0;
        QData/*32:0*/ __VdfgTmp_ha1d1fcb9__0;
        VL_IN8(__PVT__PMPCFG_ARRAY_REGW[64],7,0);
        VL_IN64(__PVT__PMPADDR_ARRAY_REGW[64],53,0);
    };

    // INTERNAL VARIABLES
    Vtb_top__Syms* const vlSymsp;

    // CONSTRUCTORS
    Vtb_top_pmpchecker__Pz1(Vtb_top__Syms* symsp, const char* v__name);
    ~Vtb_top_pmpchecker__Pz1();
    VL_UNCOPYABLE(Vtb_top_pmpchecker__Pz1);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
};


#endif  // guard
