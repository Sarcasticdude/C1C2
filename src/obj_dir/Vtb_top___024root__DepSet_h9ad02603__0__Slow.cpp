// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vtb_top.h for the primary calling header

#include "Vtb_top__pch.h"
#include "Vtb_top___024root.h"

#ifdef VL_DEBUG
VL_ATTR_COLD void Vtb_top___024root___dump_triggers__stl(Vtb_top___024root* vlSelf);
#endif  // VL_DEBUG
VL_ATTR_COLD bool Vtb_top___024root___eval_phase__stl(Vtb_top___024root* vlSelf);

VL_ATTR_COLD void Vtb_top___024root___eval_settle(Vtb_top___024root* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb_top___024root___eval_settle\n"); );
    // Init
    IData/*31:0*/ __VstlIterCount;
    CData/*0:0*/ __VstlContinue;
    // Body
    __VstlIterCount = 0U;
    vlSelf->__VstlFirstIteration = 1U;
    __VstlContinue = 1U;
    while (__VstlContinue) {
        if (VL_UNLIKELY((0x64U < __VstlIterCount))) {
#ifdef VL_DEBUG
            Vtb_top___024root___dump_triggers__stl(vlSelf);
#endif
            VL_FATAL_MT("tb_top.sv", 41, "", "Settle region did not converge.");
        }
        __VstlIterCount = ((IData)(1U) + __VstlIterCount);
        __VstlContinue = 0U;
        if (Vtb_top___024root___eval_phase__stl(vlSelf)) {
            __VstlContinue = 1U;
        }
        vlSelf->__VstlFirstIteration = 0U;
    }
}

#ifdef VL_DEBUG
VL_ATTR_COLD void Vtb_top___024root___dump_triggers__stl(Vtb_top___024root* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb_top___024root___dump_triggers__stl\n"); );
    // Body
    if ((1U & (~ (IData)(vlSelf->__VstlTriggered.any())))) {
        VL_DBG_MSGF("         No triggers active\n");
    }
    if ((1ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 0 is active: Internal 'stl' trigger - first iteration\n");
    }
    if ((2ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 1 is active: @([hybrid] tb_top.DUT.plic_inst.core_i.gateway_id)\n");
    }
    if ((4ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 2 is active: @([hybrid] tb_top.DUT.wb_m2s_io_dat)\n");
    }
    if ((8ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 3 is active: @([hybrid] tb_top.DUT.plic_inst.core_i.gateway_priority)\n");
    }
    if ((0x10ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 4 is active: @([hybrid] tb_top.DUT.rv64imac_core_inst.forward_rd1_exe)\n");
    }
    if ((0x20ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 5 is active: @([hybrid] tb_top.DUT.rv64imac_core_inst.forward_rd2_exe)\n");
    }
    if ((0x40ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 6 is active: @([hybrid] tb_top.DUT.rv64imac_core_inst.__Vcellinp__u_icache__inport_rd_i)\n");
    }
    if ((0x80ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 7 is active: @([hybrid] tb_top.DUT.rv64imac_core_inst.data_path_inst.dmmu.pmachecker.SelRegions)\n");
    }
    if ((0x100ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 8 is active: @([hybrid] tb_top.DUT.rv64imac_core_inst.data_path_inst.immu.pmachecker.SelRegions)\n");
    }
    if ((0x200ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 9 is active: @([hybrid] tb_top.DUT.rv64imac_core_inst.data_path_inst.immu.tlb.tlb.tlbcam.PageTypeOr.genblk1.mid)\n");
    }
    if ((0x400ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 10 is active: @([hybrid] tb_top.DUT.rv64imac_core_inst.data_path_inst.immu.tlb.tlb.tlbcam.PageTypeOr.genblk1.mid or [hybrid] tb_top.DUT.rv64imac_core_inst.data_path_inst.immu.tlb.tlb.tlbram.PTEOr.genblk1.mid)\n");
    }
    if ((0x800ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 11 is active: @([hybrid] tb_top.DUT.rv64imac_core_inst.data_path_inst.dmmu.tlb.tlb.tlbcam.PageTypeOr.genblk1.mid)\n");
    }
    if ((0x1000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 12 is active: @([hybrid] tb_top.DUT.rv64imac_core_inst.data_path_inst.dmmu.tlb.tlb.tlbcam.PageTypeOr.genblk1.mid or [hybrid] tb_top.DUT.rv64imac_core_inst.data_path_inst.dmmu.tlb.tlb.tlbram.PTEOr.genblk1.mid)\n");
    }
    if ((0x2000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 13 is active: @([hybrid] tb_top.DUT.rv64imac_core_inst.data_path_inst.immu.tlb.tlb.tlbram.PTEOr.genblk1.mid)\n");
    }
    if ((0x4000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 14 is active: @([hybrid] tb_top.DUT.rv64imac_core_inst.data_path_inst.dmmu.tlb.tlb.tlbram.PTEOr.genblk1.mid)\n");
    }
    if ((0x8000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 15 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.mst_b_readies or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.mst_r_readies)\n");
    }
    if ((0x10000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 16 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gnt_nodes)\n");
    }
    if ((0x20000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 17 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gnt_nodes)\n");
    }
    if ((0x40000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 18 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.data_nodes)\n");
    }
    if ((0x80000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 19 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.index_nodes)\n");
    }
    if ((0x100000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 20 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.req_nodes)\n");
    }
    if ((0x200000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 21 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.data_nodes)\n");
    }
    if ((0x400000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 22 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.index_nodes)\n");
    }
    if ((0x800000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 23 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.req_nodes)\n");
    }
    if ((0x1000000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 24 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.index_nodes)\n");
    }
    if ((0x2000000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 25 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes)\n");
    }
    if ((0x4000000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 26 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.index_nodes)\n");
    }
    if ((0x8000000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 27 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes)\n");
    }
    if ((0x10000000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 28 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.index_nodes)\n");
    }
    if ((0x20000000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 29 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes)\n");
    }
    if ((0x40000000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 30 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.index_nodes)\n");
    }
    if ((0x80000000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 31 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes)\n");
    }
    if ((0x100000000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 32 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.mst_b_readies or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.mst_r_readies)\n");
    }
    if ((0x200000000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 33 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gnt_nodes)\n");
    }
    if ((0x400000000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 34 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gnt_nodes)\n");
    }
    if ((0x800000000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 35 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.data_nodes)\n");
    }
    if ((0x1000000000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 36 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.index_nodes)\n");
    }
    if ((0x2000000000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 37 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.req_nodes)\n");
    }
    if ((0x4000000000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 38 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.data_nodes)\n");
    }
    if ((0x8000000000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 39 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.index_nodes)\n");
    }
    if ((0x10000000000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 40 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.req_nodes)\n");
    }
    if ((0x20000000000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 41 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.index_nodes)\n");
    }
    if ((0x40000000000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 42 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes)\n");
    }
    if ((0x80000000000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 43 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.index_nodes)\n");
    }
    if ((0x100000000000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 44 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes)\n");
    }
    if ((0x200000000000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 45 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.index_nodes)\n");
    }
    if ((0x400000000000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 46 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes)\n");
    }
    if ((0x800000000000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 47 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.index_nodes)\n");
    }
    if ((0x1000000000000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 48 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes)\n");
    }
    if ((0x2000000000000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 49 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.mst_b_readies or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.mst_r_readies)\n");
    }
    if ((0x4000000000000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 50 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gnt_nodes)\n");
    }
    if ((0x8000000000000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 51 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gnt_nodes)\n");
    }
    if ((0x10000000000000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 52 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.data_nodes)\n");
    }
    if ((0x20000000000000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 53 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.index_nodes)\n");
    }
    if ((0x40000000000000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 54 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.req_nodes)\n");
    }
    if ((0x80000000000000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 55 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.data_nodes)\n");
    }
    if ((0x100000000000000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 56 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.index_nodes)\n");
    }
    if ((0x200000000000000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 57 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.req_nodes)\n");
    }
    if ((0x400000000000000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 58 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.index_nodes)\n");
    }
    if ((0x800000000000000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 59 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes)\n");
    }
    if ((0x1000000000000000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 60 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.index_nodes)\n");
    }
    if ((0x2000000000000000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 61 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes)\n");
    }
    if ((0x4000000000000000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 62 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.index_nodes)\n");
    }
    if ((0x8000000000000000ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 63 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes)\n");
    }
    if ((1ULL & vlSelf->__VstlTriggered.word(1U))) {
        VL_DBG_MSGF("         'stl' region trigger index 64 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.index_nodes)\n");
    }
    if ((2ULL & vlSelf->__VstlTriggered.word(1U))) {
        VL_DBG_MSGF("         'stl' region trigger index 65 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes)\n");
    }
    if ((4ULL & vlSelf->__VstlTriggered.word(1U))) {
        VL_DBG_MSGF("         'stl' region trigger index 66 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.req_nodes)\n");
    }
    if ((8ULL & vlSelf->__VstlTriggered.word(1U))) {
        VL_DBG_MSGF("         'stl' region trigger index 67 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.data_nodes)\n");
    }
    if ((0x10ULL & vlSelf->__VstlTriggered.word(1U))) {
        VL_DBG_MSGF("         'stl' region trigger index 68 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.index_nodes)\n");
    }
    if ((0x20ULL & vlSelf->__VstlTriggered.word(1U))) {
        VL_DBG_MSGF("         'stl' region trigger index 69 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gnt_nodes)\n");
    }
    if ((0x40ULL & vlSelf->__VstlTriggered.word(1U))) {
        VL_DBG_MSGF("         'stl' region trigger index 70 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gnt_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gnt_nodes)\n");
    }
    if ((0x80ULL & vlSelf->__VstlTriggered.word(1U))) {
        VL_DBG_MSGF("         'stl' region trigger index 71 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.index_nodes)\n");
    }
    if ((0x100ULL & vlSelf->__VstlTriggered.word(1U))) {
        VL_DBG_MSGF("         'stl' region trigger index 72 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.data_nodes)\n");
    }
    if ((0x200ULL & vlSelf->__VstlTriggered.word(1U))) {
        VL_DBG_MSGF("         'stl' region trigger index 73 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gnt_nodes)\n");
    }
    if ((0x400ULL & vlSelf->__VstlTriggered.word(1U))) {
        VL_DBG_MSGF("         'stl' region trigger index 74 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.req_nodes)\n");
    }
    if ((0x800ULL & vlSelf->__VstlTriggered.word(1U))) {
        VL_DBG_MSGF("         'stl' region trigger index 75 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.index_nodes)\n");
    }
    if ((0x1000ULL & vlSelf->__VstlTriggered.word(1U))) {
        VL_DBG_MSGF("         'stl' region trigger index 76 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes)\n");
    }
    if ((0x2000ULL & vlSelf->__VstlTriggered.word(1U))) {
        VL_DBG_MSGF("         'stl' region trigger index 77 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.index_nodes)\n");
    }
    if ((0x4000ULL & vlSelf->__VstlTriggered.word(1U))) {
        VL_DBG_MSGF("         'stl' region trigger index 78 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes)\n");
    }
    if ((0x8000ULL & vlSelf->__VstlTriggered.word(1U))) {
        VL_DBG_MSGF("         'stl' region trigger index 79 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.index_nodes)\n");
    }
    if ((0x10000ULL & vlSelf->__VstlTriggered.word(1U))) {
        VL_DBG_MSGF("         'stl' region trigger index 80 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes)\n");
    }
    if ((0x20000ULL & vlSelf->__VstlTriggered.word(1U))) {
        VL_DBG_MSGF("         'stl' region trigger index 81 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.index_nodes)\n");
    }
    if ((0x40000ULL & vlSelf->__VstlTriggered.word(1U))) {
        VL_DBG_MSGF("         'stl' region trigger index 82 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes)\n");
    }
    if ((0x80000ULL & vlSelf->__VstlTriggered.word(1U))) {
        VL_DBG_MSGF("         'stl' region trigger index 83 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.req_nodes)\n");
    }
    if ((0x100000ULL & vlSelf->__VstlTriggered.word(1U))) {
        VL_DBG_MSGF("         'stl' region trigger index 84 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.data_nodes)\n");
    }
    if ((0x200000ULL & vlSelf->__VstlTriggered.word(1U))) {
        VL_DBG_MSGF("         'stl' region trigger index 85 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.index_nodes)\n");
    }
    if ((0x400000ULL & vlSelf->__VstlTriggered.word(1U))) {
        VL_DBG_MSGF("         'stl' region trigger index 86 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gnt_nodes)\n");
    }
    if ((0x800000ULL & vlSelf->__VstlTriggered.word(1U))) {
        VL_DBG_MSGF("         'stl' region trigger index 87 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gnt_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gnt_nodes)\n");
    }
    if ((0x1000000ULL & vlSelf->__VstlTriggered.word(1U))) {
        VL_DBG_MSGF("         'stl' region trigger index 88 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.index_nodes)\n");
    }
    if ((0x2000000ULL & vlSelf->__VstlTriggered.word(1U))) {
        VL_DBG_MSGF("         'stl' region trigger index 89 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.data_nodes)\n");
    }
    if ((0x4000000ULL & vlSelf->__VstlTriggered.word(1U))) {
        VL_DBG_MSGF("         'stl' region trigger index 90 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gnt_nodes)\n");
    }
    if ((0x8000000ULL & vlSelf->__VstlTriggered.word(1U))) {
        VL_DBG_MSGF("         'stl' region trigger index 91 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.req_nodes)\n");
    }
    if ((0x10000000ULL & vlSelf->__VstlTriggered.word(1U))) {
        VL_DBG_MSGF("         'stl' region trigger index 92 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.index_nodes)\n");
    }
    if ((0x20000000ULL & vlSelf->__VstlTriggered.word(1U))) {
        VL_DBG_MSGF("         'stl' region trigger index 93 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes)\n");
    }
    if ((0x40000000ULL & vlSelf->__VstlTriggered.word(1U))) {
        VL_DBG_MSGF("         'stl' region trigger index 94 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.index_nodes)\n");
    }
    if ((0x80000000ULL & vlSelf->__VstlTriggered.word(1U))) {
        VL_DBG_MSGF("         'stl' region trigger index 95 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes)\n");
    }
    if ((0x100000000ULL & vlSelf->__VstlTriggered.word(1U))) {
        VL_DBG_MSGF("         'stl' region trigger index 96 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.index_nodes)\n");
    }
    if ((0x200000000ULL & vlSelf->__VstlTriggered.word(1U))) {
        VL_DBG_MSGF("         'stl' region trigger index 97 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes)\n");
    }
    if ((0x400000000ULL & vlSelf->__VstlTriggered.word(1U))) {
        VL_DBG_MSGF("         'stl' region trigger index 98 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.index_nodes)\n");
    }
    if ((0x800000000ULL & vlSelf->__VstlTriggered.word(1U))) {
        VL_DBG_MSGF("         'stl' region trigger index 99 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes)\n");
    }
}
#endif  // VL_DEBUG

VL_ATTR_COLD void Vtb_top___024root___eval_triggers__stl(Vtb_top___024root* vlSelf);
VL_ATTR_COLD void Vtb_top___024root___eval_stl(Vtb_top___024root* vlSelf);

VL_ATTR_COLD bool Vtb_top___024root___eval_phase__stl(Vtb_top___024root* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb_top___024root___eval_phase__stl\n"); );
    // Init
    CData/*0:0*/ __VstlExecute;
    // Body
    Vtb_top___024root___eval_triggers__stl(vlSelf);
    __VstlExecute = vlSelf->__VstlTriggered.any();
    if (__VstlExecute) {
        Vtb_top___024root___eval_stl(vlSelf);
    }
    return (__VstlExecute);
}

#ifdef VL_DEBUG
VL_ATTR_COLD void Vtb_top___024root___dump_triggers__act(Vtb_top___024root* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb_top___024root___dump_triggers__act\n"); );
    // Body
    if ((1U & (~ (IData)(vlSelf->__VactTriggered.any())))) {
        VL_DBG_MSGF("         No triggers active\n");
    }
    if ((1ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 0 is active: @([hybrid] tb_top.DUT.plic_inst.core_i.gateway_id)\n");
    }
    if ((2ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 1 is active: @([hybrid] tb_top.DUT.wb_m2s_io_dat)\n");
    }
    if ((4ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 2 is active: @([hybrid] tb_top.DUT.plic_inst.core_i.gateway_priority)\n");
    }
    if ((8ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 3 is active: @([hybrid] tb_top.DUT.rv64imac_core_inst.forward_rd1_exe)\n");
    }
    if ((0x10ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 4 is active: @([hybrid] tb_top.DUT.rv64imac_core_inst.forward_rd2_exe)\n");
    }
    if ((0x20ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 5 is active: @([hybrid] tb_top.DUT.rv64imac_core_inst.__Vcellinp__u_icache__inport_rd_i)\n");
    }
    if ((0x40ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 6 is active: @([hybrid] tb_top.DUT.rv64imac_core_inst.data_path_inst.dmmu.pmachecker.SelRegions)\n");
    }
    if ((0x80ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 7 is active: @([hybrid] tb_top.DUT.rv64imac_core_inst.data_path_inst.immu.pmachecker.SelRegions)\n");
    }
    if ((0x100ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 8 is active: @([hybrid] tb_top.DUT.rv64imac_core_inst.data_path_inst.immu.tlb.tlb.tlbcam.PageTypeOr.genblk1.mid)\n");
    }
    if ((0x200ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 9 is active: @([hybrid] tb_top.DUT.rv64imac_core_inst.data_path_inst.immu.tlb.tlb.tlbcam.PageTypeOr.genblk1.mid or [hybrid] tb_top.DUT.rv64imac_core_inst.data_path_inst.immu.tlb.tlb.tlbram.PTEOr.genblk1.mid)\n");
    }
    if ((0x400ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 10 is active: @([hybrid] tb_top.DUT.rv64imac_core_inst.data_path_inst.dmmu.tlb.tlb.tlbcam.PageTypeOr.genblk1.mid)\n");
    }
    if ((0x800ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 11 is active: @([hybrid] tb_top.DUT.rv64imac_core_inst.data_path_inst.dmmu.tlb.tlb.tlbcam.PageTypeOr.genblk1.mid or [hybrid] tb_top.DUT.rv64imac_core_inst.data_path_inst.dmmu.tlb.tlb.tlbram.PTEOr.genblk1.mid)\n");
    }
    if ((0x1000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 12 is active: @([hybrid] tb_top.DUT.rv64imac_core_inst.data_path_inst.immu.tlb.tlb.tlbram.PTEOr.genblk1.mid)\n");
    }
    if ((0x2000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 13 is active: @([hybrid] tb_top.DUT.rv64imac_core_inst.data_path_inst.dmmu.tlb.tlb.tlbram.PTEOr.genblk1.mid)\n");
    }
    if ((0x4000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 14 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.mst_b_readies or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.mst_r_readies)\n");
    }
    if ((0x8000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 15 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gnt_nodes)\n");
    }
    if ((0x10000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 16 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gnt_nodes)\n");
    }
    if ((0x20000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 17 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.data_nodes)\n");
    }
    if ((0x40000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 18 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.index_nodes)\n");
    }
    if ((0x80000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 19 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.req_nodes)\n");
    }
    if ((0x100000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 20 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.data_nodes)\n");
    }
    if ((0x200000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 21 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.index_nodes)\n");
    }
    if ((0x400000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 22 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.req_nodes)\n");
    }
    if ((0x800000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 23 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.index_nodes)\n");
    }
    if ((0x1000000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 24 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes)\n");
    }
    if ((0x2000000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 25 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.index_nodes)\n");
    }
    if ((0x4000000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 26 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes)\n");
    }
    if ((0x8000000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 27 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.index_nodes)\n");
    }
    if ((0x10000000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 28 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes)\n");
    }
    if ((0x20000000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 29 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.index_nodes)\n");
    }
    if ((0x40000000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 30 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes)\n");
    }
    if ((0x80000000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 31 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.mst_b_readies or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.mst_r_readies)\n");
    }
    if ((0x100000000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 32 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gnt_nodes)\n");
    }
    if ((0x200000000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 33 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gnt_nodes)\n");
    }
    if ((0x400000000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 34 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.data_nodes)\n");
    }
    if ((0x800000000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 35 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.index_nodes)\n");
    }
    if ((0x1000000000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 36 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.req_nodes)\n");
    }
    if ((0x2000000000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 37 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.data_nodes)\n");
    }
    if ((0x4000000000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 38 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.index_nodes)\n");
    }
    if ((0x8000000000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 39 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.req_nodes)\n");
    }
    if ((0x10000000000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 40 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.index_nodes)\n");
    }
    if ((0x20000000000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 41 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes)\n");
    }
    if ((0x40000000000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 42 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.index_nodes)\n");
    }
    if ((0x80000000000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 43 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes)\n");
    }
    if ((0x100000000000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 44 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.index_nodes)\n");
    }
    if ((0x200000000000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 45 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes)\n");
    }
    if ((0x400000000000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 46 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.index_nodes)\n");
    }
    if ((0x800000000000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 47 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes)\n");
    }
    if ((0x1000000000000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 48 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.mst_b_readies or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.mst_r_readies)\n");
    }
    if ((0x2000000000000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 49 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gnt_nodes)\n");
    }
    if ((0x4000000000000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 50 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gnt_nodes)\n");
    }
    if ((0x8000000000000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 51 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.data_nodes)\n");
    }
    if ((0x10000000000000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 52 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.index_nodes)\n");
    }
    if ((0x20000000000000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 53 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.req_nodes)\n");
    }
    if ((0x40000000000000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 54 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.data_nodes)\n");
    }
    if ((0x80000000000000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 55 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.index_nodes)\n");
    }
    if ((0x100000000000000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 56 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.req_nodes)\n");
    }
    if ((0x200000000000000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 57 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.index_nodes)\n");
    }
    if ((0x400000000000000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 58 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes)\n");
    }
    if ((0x800000000000000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 59 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.index_nodes)\n");
    }
    if ((0x1000000000000000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 60 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes)\n");
    }
    if ((0x2000000000000000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 61 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.index_nodes)\n");
    }
    if ((0x4000000000000000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 62 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes)\n");
    }
    if ((0x8000000000000000ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 63 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.index_nodes)\n");
    }
    if ((1ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 64 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes)\n");
    }
    if ((2ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 65 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.req_nodes)\n");
    }
    if ((4ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 66 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.data_nodes)\n");
    }
    if ((8ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 67 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.index_nodes)\n");
    }
    if ((0x10ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 68 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gnt_nodes)\n");
    }
    if ((0x20ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 69 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gnt_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gnt_nodes)\n");
    }
    if ((0x40ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 70 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.index_nodes)\n");
    }
    if ((0x80ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 71 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.data_nodes)\n");
    }
    if ((0x100ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 72 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gnt_nodes)\n");
    }
    if ((0x200ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 73 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.req_nodes)\n");
    }
    if ((0x400ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 74 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.index_nodes)\n");
    }
    if ((0x800ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 75 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes)\n");
    }
    if ((0x1000ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 76 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.index_nodes)\n");
    }
    if ((0x2000ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 77 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes)\n");
    }
    if ((0x4000ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 78 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.index_nodes)\n");
    }
    if ((0x8000ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 79 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes)\n");
    }
    if ((0x10000ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 80 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.index_nodes)\n");
    }
    if ((0x20000ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 81 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes)\n");
    }
    if ((0x40000ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 82 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.req_nodes)\n");
    }
    if ((0x80000ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 83 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.data_nodes)\n");
    }
    if ((0x100000ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 84 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.index_nodes)\n");
    }
    if ((0x200000ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 85 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gnt_nodes)\n");
    }
    if ((0x400000ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 86 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gnt_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gnt_nodes)\n");
    }
    if ((0x800000ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 87 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.index_nodes)\n");
    }
    if ((0x1000000ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 88 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.data_nodes)\n");
    }
    if ((0x2000000ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 89 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gnt_nodes)\n");
    }
    if ((0x4000000ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 90 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.req_nodes)\n");
    }
    if ((0x8000000ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 91 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.index_nodes)\n");
    }
    if ((0x10000000ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 92 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes)\n");
    }
    if ((0x20000000ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 93 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.index_nodes)\n");
    }
    if ((0x40000000ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 94 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes)\n");
    }
    if ((0x80000000ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 95 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.index_nodes)\n");
    }
    if ((0x100000000ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 96 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes)\n");
    }
    if ((0x200000000ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 97 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.index_nodes)\n");
    }
    if ((0x400000000ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 98 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes)\n");
    }
    if ((0x800000000ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 99 is active: @(posedge tb_top.CLK_PAD)\n");
    }
    if ((0x1000000000ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 100 is active: @(negedge tb_top.CLK_PAD or negedge tb_top.RESET_N_PAD)\n");
    }
    if ((0x2000000000ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 101 is active: @(posedge tb_top.CLK_PAD or negedge tb_top.RESET_N_PAD)\n");
    }
    if ((0x4000000000ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 102 is active: @(posedge tb_top.CLK_PAD or posedge tb_top.DUT.ptc_top_inst.cntr_rst)\n");
    }
    if ((0x8000000000ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 103 is active: @(posedge tb_top.CLK_PAD or negedge tb_top.DUT.__Vcellinp__rom_inst_reg__reset_n)\n");
    }
    if ((0x10000000000ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 104 is active: @(negedge tb_top.RESET_N_PAD or posedge tb_top.DUT.tck_i)\n");
    }
    if ((0x20000000000ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 105 is active: @(negedge tb_top.RESET_N_PAD or negedge tb_top.DUT.tck_i)\n");
    }
    if ((0x40000000000ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 106 is active: @(negedge tb_top.CLK_PAD)\n");
    }
    if ((0x80000000000ULL & vlSelf->__VactTriggered.word(1U))) {
        VL_DBG_MSGF("         'act' region trigger index 107 is active: @([true] __VdlySched.awaitingCurrentTime())\n");
    }
}
#endif  // VL_DEBUG

#ifdef VL_DEBUG
VL_ATTR_COLD void Vtb_top___024root___dump_triggers__nba(Vtb_top___024root* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb_top___024root___dump_triggers__nba\n"); );
    // Body
    if ((1U & (~ (IData)(vlSelf->__VnbaTriggered.any())))) {
        VL_DBG_MSGF("         No triggers active\n");
    }
    if ((1ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 0 is active: @([hybrid] tb_top.DUT.plic_inst.core_i.gateway_id)\n");
    }
    if ((2ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 1 is active: @([hybrid] tb_top.DUT.wb_m2s_io_dat)\n");
    }
    if ((4ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 2 is active: @([hybrid] tb_top.DUT.plic_inst.core_i.gateway_priority)\n");
    }
    if ((8ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 3 is active: @([hybrid] tb_top.DUT.rv64imac_core_inst.forward_rd1_exe)\n");
    }
    if ((0x10ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 4 is active: @([hybrid] tb_top.DUT.rv64imac_core_inst.forward_rd2_exe)\n");
    }
    if ((0x20ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 5 is active: @([hybrid] tb_top.DUT.rv64imac_core_inst.__Vcellinp__u_icache__inport_rd_i)\n");
    }
    if ((0x40ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 6 is active: @([hybrid] tb_top.DUT.rv64imac_core_inst.data_path_inst.dmmu.pmachecker.SelRegions)\n");
    }
    if ((0x80ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 7 is active: @([hybrid] tb_top.DUT.rv64imac_core_inst.data_path_inst.immu.pmachecker.SelRegions)\n");
    }
    if ((0x100ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 8 is active: @([hybrid] tb_top.DUT.rv64imac_core_inst.data_path_inst.immu.tlb.tlb.tlbcam.PageTypeOr.genblk1.mid)\n");
    }
    if ((0x200ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 9 is active: @([hybrid] tb_top.DUT.rv64imac_core_inst.data_path_inst.immu.tlb.tlb.tlbcam.PageTypeOr.genblk1.mid or [hybrid] tb_top.DUT.rv64imac_core_inst.data_path_inst.immu.tlb.tlb.tlbram.PTEOr.genblk1.mid)\n");
    }
    if ((0x400ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 10 is active: @([hybrid] tb_top.DUT.rv64imac_core_inst.data_path_inst.dmmu.tlb.tlb.tlbcam.PageTypeOr.genblk1.mid)\n");
    }
    if ((0x800ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 11 is active: @([hybrid] tb_top.DUT.rv64imac_core_inst.data_path_inst.dmmu.tlb.tlb.tlbcam.PageTypeOr.genblk1.mid or [hybrid] tb_top.DUT.rv64imac_core_inst.data_path_inst.dmmu.tlb.tlb.tlbram.PTEOr.genblk1.mid)\n");
    }
    if ((0x1000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 12 is active: @([hybrid] tb_top.DUT.rv64imac_core_inst.data_path_inst.immu.tlb.tlb.tlbram.PTEOr.genblk1.mid)\n");
    }
    if ((0x2000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 13 is active: @([hybrid] tb_top.DUT.rv64imac_core_inst.data_path_inst.dmmu.tlb.tlb.tlbram.PTEOr.genblk1.mid)\n");
    }
    if ((0x4000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 14 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.mst_b_readies or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.mst_r_readies)\n");
    }
    if ((0x8000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 15 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gnt_nodes)\n");
    }
    if ((0x10000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 16 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gnt_nodes)\n");
    }
    if ((0x20000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 17 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.data_nodes)\n");
    }
    if ((0x40000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 18 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.index_nodes)\n");
    }
    if ((0x80000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 19 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.req_nodes)\n");
    }
    if ((0x100000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 20 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.data_nodes)\n");
    }
    if ((0x200000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 21 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.index_nodes)\n");
    }
    if ((0x400000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 22 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.req_nodes)\n");
    }
    if ((0x800000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 23 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.index_nodes)\n");
    }
    if ((0x1000000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 24 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes)\n");
    }
    if ((0x2000000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 25 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.index_nodes)\n");
    }
    if ((0x4000000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 26 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes)\n");
    }
    if ((0x8000000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 27 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.index_nodes)\n");
    }
    if ((0x10000000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 28 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes)\n");
    }
    if ((0x20000000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 29 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.index_nodes)\n");
    }
    if ((0x40000000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 30 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[0].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes)\n");
    }
    if ((0x80000000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 31 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.mst_b_readies or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.mst_r_readies)\n");
    }
    if ((0x100000000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 32 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gnt_nodes)\n");
    }
    if ((0x200000000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 33 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gnt_nodes)\n");
    }
    if ((0x400000000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 34 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.data_nodes)\n");
    }
    if ((0x800000000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 35 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.index_nodes)\n");
    }
    if ((0x1000000000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 36 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.req_nodes)\n");
    }
    if ((0x2000000000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 37 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.data_nodes)\n");
    }
    if ((0x4000000000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 38 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.index_nodes)\n");
    }
    if ((0x8000000000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 39 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.req_nodes)\n");
    }
    if ((0x10000000000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 40 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.index_nodes)\n");
    }
    if ((0x20000000000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 41 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes)\n");
    }
    if ((0x40000000000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 42 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.index_nodes)\n");
    }
    if ((0x80000000000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 43 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes)\n");
    }
    if ((0x100000000000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 44 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.index_nodes)\n");
    }
    if ((0x200000000000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 45 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes)\n");
    }
    if ((0x400000000000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 46 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.index_nodes)\n");
    }
    if ((0x800000000000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 47 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[1].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes)\n");
    }
    if ((0x1000000000000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 48 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.mst_b_readies or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.mst_r_readies)\n");
    }
    if ((0x2000000000000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 49 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gnt_nodes)\n");
    }
    if ((0x4000000000000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 50 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gnt_nodes)\n");
    }
    if ((0x8000000000000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 51 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.data_nodes)\n");
    }
    if ((0x10000000000000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 52 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.index_nodes)\n");
    }
    if ((0x20000000000000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 53 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.req_nodes)\n");
    }
    if ((0x40000000000000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 54 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.data_nodes)\n");
    }
    if ((0x80000000000000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 55 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.index_nodes)\n");
    }
    if ((0x100000000000000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 56 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.req_nodes)\n");
    }
    if ((0x200000000000000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 57 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.index_nodes)\n");
    }
    if ((0x400000000000000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 58 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes)\n");
    }
    if ((0x800000000000000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 59 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.index_nodes)\n");
    }
    if ((0x1000000000000000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 60 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_b_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes)\n");
    }
    if ((0x2000000000000000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 61 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.index_nodes)\n");
    }
    if ((0x4000000000000000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 62 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes)\n");
    }
    if ((0x8000000000000000ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 63 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.index_nodes)\n");
    }
    if ((1ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 64 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_slv_port_demux[2].i_axi_demux.gen_demux.i_r_mux.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes)\n");
    }
    if ((2ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 65 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.req_nodes)\n");
    }
    if ((4ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 66 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.data_nodes)\n");
    }
    if ((8ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 67 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.index_nodes)\n");
    }
    if ((0x10ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 68 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gnt_nodes)\n");
    }
    if ((0x20ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 69 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gnt_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gnt_nodes)\n");
    }
    if ((0x40ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 70 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.index_nodes)\n");
    }
    if ((0x80ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 71 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.data_nodes)\n");
    }
    if ((0x100ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 72 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gnt_nodes)\n");
    }
    if ((0x200ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 73 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.req_nodes)\n");
    }
    if ((0x400ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 74 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.index_nodes)\n");
    }
    if ((0x800ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 75 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes)\n");
    }
    if ((0x1000ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 76 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.index_nodes)\n");
    }
    if ((0x2000ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 77 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes)\n");
    }
    if ((0x4000ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 78 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.index_nodes)\n");
    }
    if ((0x8000ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 79 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes)\n");
    }
    if ((0x10000ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 80 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.index_nodes)\n");
    }
    if ((0x20000ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 81 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[0].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes)\n");
    }
    if ((0x40000ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 82 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.req_nodes)\n");
    }
    if ((0x80000ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 83 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.data_nodes)\n");
    }
    if ((0x100000ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 84 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.index_nodes)\n");
    }
    if ((0x200000ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 85 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gnt_nodes)\n");
    }
    if ((0x400000ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 86 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gnt_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gnt_nodes)\n");
    }
    if ((0x800000ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 87 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.index_nodes)\n");
    }
    if ((0x1000000ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 88 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.data_nodes)\n");
    }
    if ((0x2000000ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 89 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gnt_nodes)\n");
    }
    if ((0x4000000ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 90 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.req_nodes)\n");
    }
    if ((0x8000000ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 91 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.index_nodes)\n");
    }
    if ((0x10000000ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 92 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes)\n");
    }
    if ((0x20000000ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 93 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.index_nodes)\n");
    }
    if ((0x40000000ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 94 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_aw_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes)\n");
    }
    if ((0x80000000ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 95 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.index_nodes)\n");
    }
    if ((0x100000000ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 96 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_upper.gen_lzc.sel_nodes)\n");
    }
    if ((0x200000000ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 97 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes or [hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.index_nodes)\n");
    }
    if ((0x400000000ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 98 is active: @([hybrid] tb_top.DUT.axi_intercon.axi_xbar.gen_mst_port_mux[1].i_axi_mux.gen_mux.i_ar_arbiter.gen_arbiter.gen_int_rr.gen_fair_arb.i_lzc_lower.gen_lzc.sel_nodes)\n");
    }
    if ((0x800000000ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 99 is active: @(posedge tb_top.CLK_PAD)\n");
    }
    if ((0x1000000000ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 100 is active: @(negedge tb_top.CLK_PAD or negedge tb_top.RESET_N_PAD)\n");
    }
    if ((0x2000000000ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 101 is active: @(posedge tb_top.CLK_PAD or negedge tb_top.RESET_N_PAD)\n");
    }
    if ((0x4000000000ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 102 is active: @(posedge tb_top.CLK_PAD or posedge tb_top.DUT.ptc_top_inst.cntr_rst)\n");
    }
    if ((0x8000000000ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 103 is active: @(posedge tb_top.CLK_PAD or negedge tb_top.DUT.__Vcellinp__rom_inst_reg__reset_n)\n");
    }
    if ((0x10000000000ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 104 is active: @(negedge tb_top.RESET_N_PAD or posedge tb_top.DUT.tck_i)\n");
    }
    if ((0x20000000000ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 105 is active: @(negedge tb_top.RESET_N_PAD or negedge tb_top.DUT.tck_i)\n");
    }
    if ((0x40000000000ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 106 is active: @(negedge tb_top.CLK_PAD)\n");
    }
    if ((0x80000000000ULL & vlSelf->__VnbaTriggered.word(1U))) {
        VL_DBG_MSGF("         'nba' region trigger index 107 is active: @([true] __VdlySched.awaitingCurrentTime())\n");
    }
}
#endif  // VL_DEBUG

VL_ATTR_COLD void Vtb_top___024root___ctor_var_reset(Vtb_top___024root* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb_top___024root___ctor_var_reset\n"); );
    // Body
    for (int __Vi0 = 0; __Vi0 < 8; ++__Vi0) {
        vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT____PVT__plic_inst__DOT__core_i__DOT__gateway_id__0[__Vi0] = VL_RAND_RESET_I(3);
    }
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT____PVT__wb_m2s_io_dat__0 = VL_RAND_RESET_Q(64);
    for (int __Vi0 = 0; __Vi0 < 8; ++__Vi0) {
        vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT____PVT__plic_inst__DOT__core_i__DOT__gateway_priority__0[__Vi0] = VL_RAND_RESET_I(3);
    }
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__rv64imac_core_inst____PVT__forward_rd1_exe__0 = VL_RAND_RESET_I(2);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__rv64imac_core_inst____PVT__forward_rd2_exe__0 = VL_RAND_RESET_I(2);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__rv64imac_core_inst____Vcellinp__u_icache__inport_rd_i__0 = VL_RAND_RESET_I(1);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst____PVT__dmmu__DOT__pmachecker__DOT__SelRegions__0 = VL_RAND_RESET_I(12);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst____PVT__immu__DOT__pmachecker__DOT__SelRegions__0 = VL_RAND_RESET_I(12);
    for (int __Vi0 = 0; __Vi0 < 31; ++__Vi0) {
        vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst____PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeOr__DOT__genblk1__DOT__mid__0[__Vi0] = VL_RAND_RESET_I(2);
    }
    for (int __Vi0 = 0; __Vi0 < 31; ++__Vi0) {
        vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram____PVT__PTEOr__DOT__genblk1__DOT__mid__0[__Vi0] = VL_RAND_RESET_Q(64);
    }
    for (int __Vi0 = 0; __Vi0 < 31; ++__Vi0) {
        vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst____PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeOr__DOT__genblk1__DOT__mid__0[__Vi0] = VL_RAND_RESET_I(2);
    }
    for (int __Vi0 = 0; __Vi0 < 31; ++__Vi0) {
        vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram____PVT__PTEOr__DOT__genblk1__DOT__mid__0[__Vi0] = VL_RAND_RESET_Q(64);
    }
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__mst_b_readies__0 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__mst_r_readies__0 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gnt_nodes__0 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gnt_nodes__0 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__data_nodes__0 = VL_RAND_RESET_I(21);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__index_nodes__0 = VL_RAND_RESET_I(6);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__req_nodes__0 = VL_RAND_RESET_I(3);
    VL_RAND_RESET_W(216, vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__data_nodes__0);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__index_nodes__0 = VL_RAND_RESET_I(6);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__req_nodes__0 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes__0 = VL_RAND_RESET_I(4);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes__0 = VL_RAND_RESET_I(8);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__sel_nodes__0 = VL_RAND_RESET_I(4);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes__0 = VL_RAND_RESET_I(8);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes__0 = VL_RAND_RESET_I(4);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes__0 = VL_RAND_RESET_I(8);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__sel_nodes__0 = VL_RAND_RESET_I(4);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes__0 = VL_RAND_RESET_I(8);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__mst_b_readies__0 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__mst_r_readies__0 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gnt_nodes__0 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gnt_nodes__0 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__data_nodes__0 = VL_RAND_RESET_I(21);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__index_nodes__0 = VL_RAND_RESET_I(6);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__req_nodes__0 = VL_RAND_RESET_I(3);
    VL_RAND_RESET_W(216, vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__data_nodes__0);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__index_nodes__0 = VL_RAND_RESET_I(6);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__req_nodes__0 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes__0 = VL_RAND_RESET_I(4);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes__0 = VL_RAND_RESET_I(8);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__sel_nodes__0 = VL_RAND_RESET_I(4);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes__0 = VL_RAND_RESET_I(8);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes__0 = VL_RAND_RESET_I(4);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes__0 = VL_RAND_RESET_I(8);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__sel_nodes__0 = VL_RAND_RESET_I(4);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes__0 = VL_RAND_RESET_I(8);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__mst_b_readies__0 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__mst_r_readies__0 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gnt_nodes__0 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gnt_nodes__0 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__data_nodes__0 = VL_RAND_RESET_I(21);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__index_nodes__0 = VL_RAND_RESET_I(6);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__req_nodes__0 = VL_RAND_RESET_I(3);
    VL_RAND_RESET_W(216, vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__data_nodes__0);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__index_nodes__0 = VL_RAND_RESET_I(6);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__req_nodes__0 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes__0 = VL_RAND_RESET_I(4);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes__0 = VL_RAND_RESET_I(8);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__sel_nodes__0 = VL_RAND_RESET_I(4);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes__0 = VL_RAND_RESET_I(8);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes__0 = VL_RAND_RESET_I(4);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes__0 = VL_RAND_RESET_I(8);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__sel_nodes__0 = VL_RAND_RESET_I(4);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes__0 = VL_RAND_RESET_I(8);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__req_nodes__0 = VL_RAND_RESET_I(3);
    VL_RAND_RESET_W(222, vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__data_nodes__0);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__index_nodes__0 = VL_RAND_RESET_I(6);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gnt_nodes__0 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gnt_nodes__0 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__index_nodes__0 = VL_RAND_RESET_I(6);
    VL_RAND_RESET_W(204, vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__data_nodes__0);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__req_nodes__0 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes__0 = VL_RAND_RESET_I(4);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes__0 = VL_RAND_RESET_I(8);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__sel_nodes__0 = VL_RAND_RESET_I(4);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes__0 = VL_RAND_RESET_I(8);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes__0 = VL_RAND_RESET_I(4);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes__0 = VL_RAND_RESET_I(8);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__sel_nodes__0 = VL_RAND_RESET_I(4);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes__0 = VL_RAND_RESET_I(8);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__req_nodes__0 = VL_RAND_RESET_I(3);
    VL_RAND_RESET_W(222, vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__data_nodes__0);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__index_nodes__0 = VL_RAND_RESET_I(6);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gnt_nodes__0 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gnt_nodes__0 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__index_nodes__0 = VL_RAND_RESET_I(6);
    VL_RAND_RESET_W(204, vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__data_nodes__0);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__req_nodes__0 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes__0 = VL_RAND_RESET_I(4);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes__0 = VL_RAND_RESET_I(8);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__sel_nodes__0 = VL_RAND_RESET_I(4);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes__0 = VL_RAND_RESET_I(8);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes__0 = VL_RAND_RESET_I(4);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes__0 = VL_RAND_RESET_I(8);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__sel_nodes__0 = VL_RAND_RESET_I(4);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes__0 = VL_RAND_RESET_I(8);
    vlSelf->__VstlDidInit = 0;
    for (int __Vi0 = 0; __Vi0 < 8; ++__Vi0) {
        vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT____PVT__plic_inst__DOT__core_i__DOT__gateway_id__1[__Vi0] = VL_RAND_RESET_I(3);
    }
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT____PVT__wb_m2s_io_dat__1 = VL_RAND_RESET_Q(64);
    for (int __Vi0 = 0; __Vi0 < 8; ++__Vi0) {
        vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT____PVT__plic_inst__DOT__core_i__DOT__gateway_priority__1[__Vi0] = VL_RAND_RESET_I(3);
    }
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__rv64imac_core_inst____PVT__forward_rd1_exe__1 = VL_RAND_RESET_I(2);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__rv64imac_core_inst____PVT__forward_rd2_exe__1 = VL_RAND_RESET_I(2);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__rv64imac_core_inst____Vcellinp__u_icache__inport_rd_i__1 = VL_RAND_RESET_I(1);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst____PVT__dmmu__DOT__pmachecker__DOT__SelRegions__1 = VL_RAND_RESET_I(12);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst____PVT__immu__DOT__pmachecker__DOT__SelRegions__1 = VL_RAND_RESET_I(12);
    for (int __Vi0 = 0; __Vi0 < 31; ++__Vi0) {
        vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst____PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeOr__DOT__genblk1__DOT__mid__1[__Vi0] = VL_RAND_RESET_I(2);
    }
    for (int __Vi0 = 0; __Vi0 < 31; ++__Vi0) {
        vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram____PVT__PTEOr__DOT__genblk1__DOT__mid__1[__Vi0] = VL_RAND_RESET_Q(64);
    }
    for (int __Vi0 = 0; __Vi0 < 31; ++__Vi0) {
        vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst____PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeOr__DOT__genblk1__DOT__mid__1[__Vi0] = VL_RAND_RESET_I(2);
    }
    for (int __Vi0 = 0; __Vi0 < 31; ++__Vi0) {
        vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram____PVT__PTEOr__DOT__genblk1__DOT__mid__1[__Vi0] = VL_RAND_RESET_Q(64);
    }
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__mst_b_readies__1 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__mst_r_readies__1 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gnt_nodes__1 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gnt_nodes__1 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__data_nodes__1 = VL_RAND_RESET_I(21);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__index_nodes__1 = VL_RAND_RESET_I(6);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__req_nodes__1 = VL_RAND_RESET_I(3);
    VL_RAND_RESET_W(216, vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__data_nodes__1);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__index_nodes__1 = VL_RAND_RESET_I(6);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__req_nodes__1 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes__1 = VL_RAND_RESET_I(4);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes__1 = VL_RAND_RESET_I(8);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__sel_nodes__1 = VL_RAND_RESET_I(4);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes__1 = VL_RAND_RESET_I(8);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes__1 = VL_RAND_RESET_I(4);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes__1 = VL_RAND_RESET_I(8);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__sel_nodes__1 = VL_RAND_RESET_I(4);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes__1 = VL_RAND_RESET_I(8);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__mst_b_readies__1 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__mst_r_readies__1 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gnt_nodes__1 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gnt_nodes__1 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__data_nodes__1 = VL_RAND_RESET_I(21);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__index_nodes__1 = VL_RAND_RESET_I(6);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__req_nodes__1 = VL_RAND_RESET_I(3);
    VL_RAND_RESET_W(216, vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__data_nodes__1);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__index_nodes__1 = VL_RAND_RESET_I(6);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__req_nodes__1 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes__1 = VL_RAND_RESET_I(4);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes__1 = VL_RAND_RESET_I(8);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__sel_nodes__1 = VL_RAND_RESET_I(4);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes__1 = VL_RAND_RESET_I(8);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes__1 = VL_RAND_RESET_I(4);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes__1 = VL_RAND_RESET_I(8);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__sel_nodes__1 = VL_RAND_RESET_I(4);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes__1 = VL_RAND_RESET_I(8);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__mst_b_readies__1 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__mst_r_readies__1 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gnt_nodes__1 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gnt_nodes__1 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__data_nodes__1 = VL_RAND_RESET_I(21);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__index_nodes__1 = VL_RAND_RESET_I(6);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__req_nodes__1 = VL_RAND_RESET_I(3);
    VL_RAND_RESET_W(216, vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__data_nodes__1);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__index_nodes__1 = VL_RAND_RESET_I(6);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__req_nodes__1 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes__1 = VL_RAND_RESET_I(4);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes__1 = VL_RAND_RESET_I(8);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__sel_nodes__1 = VL_RAND_RESET_I(4);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes__1 = VL_RAND_RESET_I(8);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes__1 = VL_RAND_RESET_I(4);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes__1 = VL_RAND_RESET_I(8);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__sel_nodes__1 = VL_RAND_RESET_I(4);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_slv_port_demux__BRA__2__KET____DOT__i_axi_demux____PVT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes__1 = VL_RAND_RESET_I(8);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__req_nodes__1 = VL_RAND_RESET_I(3);
    VL_RAND_RESET_W(222, vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__data_nodes__1);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__index_nodes__1 = VL_RAND_RESET_I(6);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gnt_nodes__1 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gnt_nodes__1 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__index_nodes__1 = VL_RAND_RESET_I(6);
    VL_RAND_RESET_W(204, vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__data_nodes__1);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__req_nodes__1 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes__1 = VL_RAND_RESET_I(4);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes__1 = VL_RAND_RESET_I(8);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__sel_nodes__1 = VL_RAND_RESET_I(4);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes__1 = VL_RAND_RESET_I(8);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes__1 = VL_RAND_RESET_I(4);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes__1 = VL_RAND_RESET_I(8);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__sel_nodes__1 = VL_RAND_RESET_I(4);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes__1 = VL_RAND_RESET_I(8);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__req_nodes__1 = VL_RAND_RESET_I(3);
    VL_RAND_RESET_W(222, vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__data_nodes__1);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__index_nodes__1 = VL_RAND_RESET_I(6);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gnt_nodes__1 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gnt_nodes__1 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__index_nodes__1 = VL_RAND_RESET_I(6);
    VL_RAND_RESET_W(204, vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__data_nodes__1);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__req_nodes__1 = VL_RAND_RESET_I(3);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes__1 = VL_RAND_RESET_I(4);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes__1 = VL_RAND_RESET_I(8);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__sel_nodes__1 = VL_RAND_RESET_I(4);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes__1 = VL_RAND_RESET_I(8);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__sel_nodes__1 = VL_RAND_RESET_I(4);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_upper__DOT__gen_lzc__DOT__index_nodes__1 = VL_RAND_RESET_I(8);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__sel_nodes__1 = VL_RAND_RESET_I(4);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT__axi_intercon__DOT__axi_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux____PVT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_fair_arb__DOT__i_lzc_lower__DOT__gen_lzc__DOT__index_nodes__1 = VL_RAND_RESET_I(8);
    vlSelf->__Vtrigprevexpr___TOP__tb_top____PVT__CLK_PAD__0 = VL_RAND_RESET_I(1);
    vlSelf->__Vtrigprevexpr___TOP__tb_top____PVT__RESET_N_PAD__0 = VL_RAND_RESET_I(1);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT____PVT__ptc_top_inst__DOT__cntr_rst__0 = VL_RAND_RESET_I(1);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT____Vcellinp__rom_inst_reg__reset_n__0 = VL_RAND_RESET_I(1);
    vlSelf->__Vtrigprevexpr___TOP__tb_top__DUT____PVT__tck_i__0 = VL_RAND_RESET_I(1);
    vlSelf->__VactDidInit = 0;
    for (int __Vi0 = 0; __Vi0 < 93; ++__Vi0) {
        vlSelf->__Vm_traceActivity[__Vi0] = 0;
    }
}
