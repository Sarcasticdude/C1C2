// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vtb_top.h for the primary calling header

#include "Vtb_top__pch.h"
#include "Vtb_top__Syms.h"
#include "Vtb_top_data_path__Pz1_D1000_I4000.h"

VL_INLINE_OPT void Vtb_top_data_path__Pz1_D1000_I4000___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__0(Vtb_top_data_path__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+            Vtb_top_data_path__Pz1_D1000_I4000___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__0\n"); );
    // Body
    vlSelf->__PVT__csr_file_inst__DOT__msip = (1U & 
                                               ((~ (IData)(
                                                           (vlSelf->__PVT__csr_file_inst__DOT__mideleg_reg 
                                                            >> 1U))) 
                                                & vlSymsp->TOP__tb_top__DUT.__PVT__clint_inst__DOT__clint_inst__DOT__msip));
    vlSelf->__PVT__csr_file_inst__DOT__ssip = (1U & 
                                               ((IData)(vlSelf->__PVT__csr_file_inst__DOT__mip_SSIP) 
                                                | (vlSymsp->TOP__tb_top__DUT.__PVT__clint_inst__DOT__clint_inst__DOT__msip 
                                                   & (IData)(
                                                             (vlSelf->__PVT__csr_file_inst__DOT__mideleg_reg 
                                                              >> 1U)))));
    vlSelf->__PVT__csr_file_inst__DOT__mip_reg = (QData)((IData)(
                                                                 (((IData)(vlSelf->__PVT__csr_file_inst__DOT__irq_m_ext_ff) 
                                                                   << 0xbU) 
                                                                  | (((IData)(vlSelf->__PVT__csr_file_inst__DOT__seip) 
                                                                      << 9U) 
                                                                     | (((IData)(vlSelf->__PVT__csr_file_inst__DOT__irq_m_timer_ff) 
                                                                         << 7U) 
                                                                        | (((IData)(vlSelf->__PVT__csr_file_inst__DOT__irq_s_timer_ff) 
                                                                            << 5U) 
                                                                           | (((IData)(vlSelf->__PVT__csr_file_inst__DOT__msip) 
                                                                               << 3U) 
                                                                              | ((IData)(vlSelf->__PVT__csr_file_inst__DOT__ssip) 
                                                                                << 1U))))))));
}

VL_INLINE_OPT void Vtb_top_data_path__Pz1_D1000_I4000___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__1(Vtb_top_data_path__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+            Vtb_top_data_path__Pz1_D1000_I4000___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__1\n"); );
    // Body
    vlSelf->__PVT__hptw_bus_stall_input = (1U & ((~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__inport_ack_r)) 
                                                 | (IData)(vlSelf->__PVT__core_req_pending)));
}

extern const VlWide<16>/*511:0*/ Vtb_top__ConstPool__CONST_h93e1b771_0;
extern const VlWide<18>/*575:0*/ Vtb_top__ConstPool__CONST_heb1a2550_0;
extern const VlWide<14>/*447:0*/ Vtb_top__ConstPool__CONST_h3fc1f02b_0;
extern const VlUnpacked<CData/*7:0*/, 32> Vtb_top__ConstPool__TABLE_habb939b6_0;

VL_INLINE_OPT void Vtb_top_data_path__Pz1_D1000_I4000___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__2(Vtb_top_data_path__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+            Vtb_top_data_path__Pz1_D1000_I4000___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__2\n"); );
    // Init
    QData/*32:0*/ mul_inst__DOT____VdfgExtracted_hea0b23a4__0;
    mul_inst__DOT____VdfgExtracted_hea0b23a4__0 = 0;
    CData/*4:0*/ __Vtableidx3;
    __Vtableidx3 = 0;
    VlWide<3>/*95:0*/ __Vtemp_20;
    VlWide<3>/*95:0*/ __Vtemp_21;
    VlWide<3>/*95:0*/ __Vtemp_22;
    VlWide<3>/*95:0*/ __Vtemp_28;
    // Body
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        if (vlSelf->__PVT__if1_if2_clr) {
            vlSelf->__PVT__if1_if2_reg__DOT__n_bit_reg = 0ULL;
        } else if (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__if_id_reg_en) {
            vlSelf->__PVT__if1_if2_reg__DOT__n_bit_reg 
                = vlSelf->__Vcellinp__if1_if2_reg__data_i;
        }
        if ((((IData)(vlSelf->__PVT__trap) | ((IData)(vlSelf->__PVT__trap_ret_mem) 
                                              | (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__controller_inst__DOT__branch_hazard))) 
             | ((~ ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT__pipeline_controller_inst__DOT____VdfgTmp_h6ad72675__0) 
                    | ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__controller_inst__DOT__pipeline_controller_inst__DOT__load_hazard_) 
                       | ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__controller_inst__DOT__mul_hazard) 
                          | ((IData)(vlSelf->__PVT__lsu_stall) 
                             | ((IData)(vlSelf->__PVT__atomic_unit_stall) 
                                | ((~ ((IData)(vlSelf->__PVT__trap) 
                                       | ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__controller_inst__DOT__branch_hazard) 
                                          | (IData)(vlSelf->__PVT__trap_ret_mem)))) 
                                   & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__icache_stall)))))))) 
                & (0U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__u_core_dbg_fsm__DOT__pstate))))) {
            vlSelf->__PVT__PC_inst__DOT__n_bit_reg 
                = vlSelf->__PVT__next_pc_if1;
        }
        if (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__mem_wb_reg_clr) {
            vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0U] 
                = Vtb_top__ConstPool__CONST_h93e1b771_0[0U];
            vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[1U] 
                = Vtb_top__ConstPool__CONST_h93e1b771_0[1U];
            vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[2U] 
                = Vtb_top__ConstPool__CONST_h93e1b771_0[2U];
            vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[3U] 
                = Vtb_top__ConstPool__CONST_h93e1b771_0[3U];
            vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[4U] 
                = Vtb_top__ConstPool__CONST_h93e1b771_0[4U];
            vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[5U] 
                = Vtb_top__ConstPool__CONST_h93e1b771_0[5U];
            vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[6U] 
                = Vtb_top__ConstPool__CONST_h93e1b771_0[6U];
            vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[7U] 
                = Vtb_top__ConstPool__CONST_h93e1b771_0[7U];
            vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[8U] 
                = Vtb_top__ConstPool__CONST_h93e1b771_0[8U];
            vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[9U] 
                = Vtb_top__ConstPool__CONST_h93e1b771_0[9U];
            vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0xaU] 
                = Vtb_top__ConstPool__CONST_h93e1b771_0[0xaU];
            vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0xbU] 
                = Vtb_top__ConstPool__CONST_h93e1b771_0[0xbU];
            vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0xcU] 
                = Vtb_top__ConstPool__CONST_h93e1b771_0[0xcU];
            vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0xdU] 
                = Vtb_top__ConstPool__CONST_h93e1b771_0[0xdU];
            vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0xeU] 
                = Vtb_top__ConstPool__CONST_h93e1b771_0[0xeU];
            vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0xfU] 
                = Vtb_top__ConstPool__CONST_h93e1b771_0[0xfU];
        } else if (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__mem_wb_reg_en) {
            vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0U] 
                = (IData)(vlSelf->__Vcellout__dmmu__PhysicalAddress);
            vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[1U] 
                = (IData)((vlSelf->__Vcellout__dmmu__PhysicalAddress 
                           >> 0x20U));
            vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[2U] 
                = (IData)(vlSelf->__PVT__mem_wdata_mem);
            vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[3U] 
                = (IData)((vlSelf->__PVT__mem_wdata_mem 
                           >> 0x20U));
            vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[4U] 
                = (IData)((((QData)((IData)(vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[4U])) 
                            << 0x3bU) | (((QData)((IData)(
                                                          vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[3U])) 
                                          << 0x1bU) 
                                         | ((QData)((IData)(
                                                            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[2U])) 
                                            >> 5U))));
            vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[5U] 
                = (IData)(((((QData)((IData)(vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[4U])) 
                             << 0x3bU) | (((QData)((IData)(
                                                           vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[3U])) 
                                           << 0x1bU) 
                                          | ((QData)((IData)(
                                                             vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[2U])) 
                                             >> 5U))) 
                           >> 0x20U));
            vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[6U] 
                = (IData)((((QData)((IData)(vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU])) 
                            << 0x2fU) | (((QData)((IData)(
                                                          vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xbU])) 
                                          << 0xfU) 
                                         | ((QData)((IData)(
                                                            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xaU])) 
                                            >> 0x11U))));
            vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[7U] 
                = (IData)(((((QData)((IData)(vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU])) 
                             << 0x2fU) | (((QData)((IData)(
                                                           vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xbU])) 
                                           << 0xfU) 
                                          | ((QData)((IData)(
                                                             vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xaU])) 
                                             >> 0x11U))) 
                           >> 0x20U));
            vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[8U] 
                = (IData)((((QData)((IData)(vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[6U])) 
                            << 0x2fU) | (((QData)((IData)(
                                                          vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[5U])) 
                                          << 0xfU) 
                                         | ((QData)((IData)(
                                                            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[4U])) 
                                            >> 0x11U))));
            vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[9U] 
                = (IData)(((((QData)((IData)(vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[6U])) 
                             << 0x2fU) | (((QData)((IData)(
                                                           vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[5U])) 
                                           << 0xfU) 
                                          | ((QData)((IData)(
                                                             vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[4U])) 
                                             >> 0x11U))) 
                           >> 0x20U));
            vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0xaU] 
                = ((0xfffffc00U & ((vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                    << 0x1cU) | (0xffffc00U 
                                                 & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0U] 
                                                    >> 4U)))) 
                   | ((0x3e0U & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0U] 
                                 << 5U)) | (0x1fU & 
                                            ((vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xdU] 
                                              << 2U) 
                                             | (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU] 
                                                >> 0x1eU)))));
            vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0xbU] 
                = (((IData)(vlSymsp->TOP__tb_top__DUT.__PVT__mem_rdata_mem) 
                    << 0x1bU) | ((0x7f00000U & ((vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[2U] 
                                                 << 0x16U) 
                                                | (0x300000U 
                                                   & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                                      >> 0xaU)))) 
                                 | ((0x80000U & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                                 >> 9U)) 
                                    | ((0x40000U & 
                                        (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                         >> 0xbU)) 
                                       | ((0x20000U 
                                           & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                              << 1U)) 
                                          | ((0x10000U 
                                              & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                                 >> 3U)) 
                                             | (((IData)(vlSelf->__PVT__mul_rd) 
                                                 << 0xbU) 
                                                | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__controller_inst__DOT__branch_hazard) 
                                                    << 0xaU) 
                                                   | (0x3ffU 
                                                      & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                                         >> 4U))))))))));
            vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0xcU] 
                = (((IData)(vlSymsp->TOP__tb_top__DUT.__PVT__mem_rdata_mem) 
                    >> 5U) | ((IData)((vlSymsp->TOP__tb_top__DUT.__PVT__mem_rdata_mem 
                                       >> 0x20U)) << 0x1bU));
            vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0xdU] 
                = (((IData)((vlSymsp->TOP__tb_top__DUT.__PVT__mem_rdata_mem 
                             >> 0x20U)) >> 5U) | ((IData)(vlSelf->__PVT__result_mem) 
                                                  << 0x1bU));
            vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0xeU] 
                = (((IData)(vlSelf->__PVT__result_mem) 
                    >> 5U) | ((IData)((vlSelf->__PVT__result_mem 
                                       >> 0x20U)) << 0x1bU));
            vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0xfU] 
                = ((0xf8000000U & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU] 
                                   << 2U)) | ((IData)(
                                                      (vlSelf->__PVT__result_mem 
                                                       >> 0x20U)) 
                                              >> 5U));
        }
        if (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__if_id_reg_clr) 
             | ((IData)(vlSelf->__PVT__if2_id_flush_active) 
                | (IData)(vlSelf->__PVT__if_id_reg_clr_ff_inst__DOT__n_bit_reg)))) {
            vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] = 0U;
            vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[1U] = 0U;
            vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[2U] = 0U;
            vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[3U] = 0U;
            vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[4U] = 0U;
            vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[5U] = 0U;
        } else if (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__if_id_reg_en) {
            vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                = ((vlSelf->__PVT__inst_if2_uncomp 
                    << 3U) | (((IData)((0U != vlSelf->__PVT__inst_if2_uncomp)) 
                               << 2U) | (((((9U != (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)) 
                                            & (IData)(vlSelf->hptw__DOT____Vcellout__HPTWAccesFaultReg____pinNumber4)) 
                                           | (((IData)(vlSelf->__PVT__immu__DOT__Translate) 
                                               & (IData)(vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__CAMHit)) 
                                              & ((IData)(vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcontrol__DOT__PrePageFault) 
                                                 | ((~ 
                                                     ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits) 
                                                      >> 3U)) 
                                                    | (IData)(
                                                              (4U 
                                                               == 
                                                               (6U 
                                                                & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits)))))))) 
                                          << 1U) | 
                                         (1U & (((9U 
                                                  != (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)) 
                                                 & ((IData)(vlSelf->hptw__DOT____Vcellout__HPTWAccesFaultReg____pinNumber4) 
                                                    >> 3U)) 
                                                | ((~ (IData)(vlSelf->__PVT__ITLBMissF_o)) 
                                                   & ((IData)(vlSelf->__PVT__immu__DOT__pmachecker__DOT__SelRegions) 
                                                      | (((3U 
                                                           != (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)) 
                                                          | (0U 
                                                             != 
                                                             (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__pmp__DOT__pmpchecker.__PVT__L 
                                                              & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__pmp__DOT__pmpchecker.__PVT__FirstMatch))) 
                                                         & (~ (IData)(
                                                                      (0U 
                                                                       != 
                                                                       (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__pmp__DOT__pmpchecker.__PVT__X 
                                                                        & vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__pmp__DOT__pmpchecker.__PVT__FirstMatch))))))))))));
            vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[1U] 
                = ((vlSelf->__PVT__inst_if2_uncomp 
                    >> 0x1dU) | ((IData)(((IData)(vlSelf->__PVT__is_comp_if2)
                                           ? (2ULL 
                                              + vlSelf->__PVT__corrected_pc_if2)
                                           : (4ULL 
                                              + vlSelf->__PVT__corrected_pc_if2))) 
                                 << 3U));
            vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[2U] 
                = (((IData)(((IData)(vlSelf->__PVT__is_comp_if2)
                              ? (2ULL + vlSelf->__PVT__corrected_pc_if2)
                              : (4ULL + vlSelf->__PVT__corrected_pc_if2))) 
                    >> 0x1dU) | ((IData)((((IData)(vlSelf->__PVT__is_comp_if2)
                                            ? (2ULL 
                                               + vlSelf->__PVT__corrected_pc_if2)
                                            : (4ULL 
                                               + vlSelf->__PVT__corrected_pc_if2)) 
                                          >> 0x20U)) 
                                 << 3U));
            vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[3U] 
                = (((IData)((((IData)(vlSelf->__PVT__is_comp_if2)
                               ? (2ULL + vlSelf->__PVT__corrected_pc_if2)
                               : (4ULL + vlSelf->__PVT__corrected_pc_if2)) 
                             >> 0x20U)) >> 0x1dU) | 
                   ((IData)(vlSelf->__PVT__corrected_pc_if2) 
                    << 3U));
            vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[4U] 
                = (((IData)(vlSelf->__PVT__corrected_pc_if2) 
                    >> 0x1dU) | ((IData)((vlSelf->__PVT__corrected_pc_if2 
                                          >> 0x20U)) 
                                 << 3U));
            vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[5U] 
                = ((IData)((vlSelf->__PVT__corrected_pc_if2 
                            >> 0x20U)) >> 0x1dU);
        }
        if ((((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__exe_mem_reg_clr) 
              & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__mem_wb_reg_en)) 
             | ((IData)((0U != (0x300U & vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[1U]))) 
                & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__exe_mem_reg_en)))) {
            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0U] 
                = Vtb_top__ConstPool__CONST_heb1a2550_0[0U];
            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                = Vtb_top__ConstPool__CONST_heb1a2550_0[1U];
            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[2U] 
                = Vtb_top__ConstPool__CONST_heb1a2550_0[2U];
            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[3U] 
                = Vtb_top__ConstPool__CONST_heb1a2550_0[3U];
            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[4U] 
                = Vtb_top__ConstPool__CONST_heb1a2550_0[4U];
            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[5U] 
                = Vtb_top__ConstPool__CONST_heb1a2550_0[5U];
            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[6U] 
                = Vtb_top__ConstPool__CONST_heb1a2550_0[6U];
            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[7U] 
                = Vtb_top__ConstPool__CONST_heb1a2550_0[7U];
            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[8U] 
                = Vtb_top__ConstPool__CONST_heb1a2550_0[8U];
            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[9U] 
                = Vtb_top__ConstPool__CONST_heb1a2550_0[9U];
            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xaU] 
                = Vtb_top__ConstPool__CONST_heb1a2550_0[0xaU];
            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xbU] 
                = Vtb_top__ConstPool__CONST_heb1a2550_0[0xbU];
            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU] 
                = Vtb_top__ConstPool__CONST_heb1a2550_0[0xcU];
            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xdU] 
                = Vtb_top__ConstPool__CONST_heb1a2550_0[0xdU];
            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xeU] 
                = Vtb_top__ConstPool__CONST_heb1a2550_0[0xeU];
            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xfU] 
                = Vtb_top__ConstPool__CONST_heb1a2550_0[0xfU];
            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0x10U] 
                = Vtb_top__ConstPool__CONST_heb1a2550_0[0x10U];
            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0x11U] 
                = Vtb_top__ConstPool__CONST_heb1a2550_0[0x11U];
        } else if (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__exe_mem_reg_en) {
            __Vtemp_20[0U] = (IData)(vlSelf->__PVT__jump_base_pc_exe);
            __Vtemp_20[1U] = (IData)((vlSelf->__PVT__jump_base_pc_exe 
                                      >> 0x20U));
            __Vtemp_20[2U] = 0U;
            __Vtemp_21[0U] = (IData)((((QData)((IData)(
                                                       vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[4U])) 
                                       << 0x34U) | 
                                      (((QData)((IData)(
                                                        vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[3U])) 
                                        << 0x14U) | 
                                       ((QData)((IData)(
                                                        vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[2U])) 
                                        >> 0xcU))));
            __Vtemp_21[1U] = (IData)(((((QData)((IData)(
                                                        vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[4U])) 
                                        << 0x34U) | 
                                       (((QData)((IData)(
                                                         vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[3U])) 
                                         << 0x14U) 
                                        | ((QData)((IData)(
                                                           vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[2U])) 
                                           >> 0xcU))) 
                                      >> 0x20U));
            __Vtemp_21[2U] = 0U;
            VL_ADD_W(3, __Vtemp_22, __Vtemp_20, __Vtemp_21);
            __Vtemp_28[0U] = (IData)((((QData)((IData)(
                                                       (3U 
                                                        & (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[1U] 
                                                           >> 0x13U)))) 
                                       << 0x39U) | 
                                      (((QData)((IData)(
                                                        (0ULL 
                                                         == vlSelf->__PVT__alu_result_exe))) 
                                        << 0x38U) | 
                                       (((QData)((IData)(
                                                         (0x1fU 
                                                          & (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[1U] 
                                                             >> 0xaU)))) 
                                         << 0x33U) 
                                        | (((QData)((IData)(
                                                            (0x1fU 
                                                             & (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[1U] 
                                                                >> 3U)))) 
                                            << 0x2eU) 
                                           | (((QData)((IData)(
                                                               ((vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[1U] 
                                                                 << 0x1eU) 
                                                                | (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0U] 
                                                                   >> 2U)))) 
                                               << 0xeU) 
                                              | (QData)((IData)(
                                                                ((0x3f80U 
                                                                  & (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[9U] 
                                                                     << 5U)) 
                                                                 | ((0x60U 
                                                                     & (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0U] 
                                                                        << 5U)) 
                                                                    | (0x1fU 
                                                                       & (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[9U] 
                                                                          >> 0x16U))))))))))));
            __Vtemp_28[1U] = ((0xf8000000U & (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[1U] 
                                              << 5U)) 
                              | (IData)(((((QData)((IData)(
                                                           (3U 
                                                            & (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[1U] 
                                                               >> 0x13U)))) 
                                           << 0x39U) 
                                          | (((QData)((IData)(
                                                              (0ULL 
                                                               == vlSelf->__PVT__alu_result_exe))) 
                                              << 0x38U) 
                                             | (((QData)((IData)(
                                                                 (0x1fU 
                                                                  & (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[1U] 
                                                                     >> 0xaU)))) 
                                                 << 0x33U) 
                                                | (((QData)((IData)(
                                                                    (0x1fU 
                                                                     & (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[1U] 
                                                                        >> 3U)))) 
                                                    << 0x2eU) 
                                                   | (((QData)((IData)(
                                                                       ((vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[1U] 
                                                                         << 0x1eU) 
                                                                        | (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0U] 
                                                                           >> 2U)))) 
                                                       << 0xeU) 
                                                      | (QData)((IData)(
                                                                        ((0x3f80U 
                                                                          & (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[9U] 
                                                                             << 5U)) 
                                                                         | ((0x60U 
                                                                             & (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0U] 
                                                                                << 5U)) 
                                                                            | (0x1fU 
                                                                               & (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[9U] 
                                                                                >> 0x16U))))))))))) 
                                         >> 0x20U)));
            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0U] 
                = __Vtemp_28[0U];
            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                = __Vtemp_28[1U];
            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[2U] 
                = (((IData)((((QData)((IData)(vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xdU])) 
                              << 0x25U) | (((QData)((IData)(
                                                            vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xcU])) 
                                            << 5U) 
                                           | ((QData)((IData)(
                                                              vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xbU])) 
                                              >> 0x1bU)))) 
                    << 5U) | (0x7ffffffU & (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[1U] 
                                            >> 0x1bU)));
            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[3U] 
                = (((IData)((((QData)((IData)(vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xdU])) 
                              << 0x25U) | (((QData)((IData)(
                                                            vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xcU])) 
                                            << 5U) 
                                           | ((QData)((IData)(
                                                              vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xbU])) 
                                              >> 0x1bU)))) 
                    >> 0x1bU) | ((IData)(((((QData)((IData)(
                                                            vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xdU])) 
                                            << 0x25U) 
                                           | (((QData)((IData)(
                                                               vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xcU])) 
                                               << 5U) 
                                              | ((QData)((IData)(
                                                                 vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xbU])) 
                                                 >> 0x1bU))) 
                                          >> 0x20U)) 
                                 << 5U));
            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[4U] 
                = (((IData)((((QData)((IData)(vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[8U])) 
                              << 0x34U) | (((QData)((IData)(
                                                            vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[7U])) 
                                            << 0x14U) 
                                           | ((QData)((IData)(
                                                              vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[6U])) 
                                              >> 0xcU)))) 
                    << 0x11U) | ((0x1ffe0U & (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[2U] 
                                              << 5U)) 
                                 | ((IData)(((((QData)((IData)(
                                                               vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xdU])) 
                                               << 0x25U) 
                                              | (((QData)((IData)(
                                                                  vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xcU])) 
                                                  << 5U) 
                                                 | ((QData)((IData)(
                                                                    vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xbU])) 
                                                    >> 0x1bU))) 
                                             >> 0x20U)) 
                                    >> 0x1bU)));
            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[5U] 
                = (((IData)((((QData)((IData)(vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[8U])) 
                              << 0x34U) | (((QData)((IData)(
                                                            vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[7U])) 
                                            << 0x14U) 
                                           | ((QData)((IData)(
                                                              vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[6U])) 
                                              >> 0xcU)))) 
                    >> 0xfU) | ((IData)(((((QData)((IData)(
                                                           vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[8U])) 
                                           << 0x34U) 
                                          | (((QData)((IData)(
                                                              vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[7U])) 
                                              << 0x14U) 
                                             | ((QData)((IData)(
                                                                vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[6U])) 
                                                >> 0xcU))) 
                                         >> 0x20U)) 
                                << 0x11U));
            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[6U] 
                = (((IData)(((((QData)((IData)(vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[8U])) 
                               << 0x34U) | (((QData)((IData)(
                                                             vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[7U])) 
                                             << 0x14U) 
                                            | ((QData)((IData)(
                                                               vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[6U])) 
                                               >> 0xcU))) 
                             >> 0x20U)) >> 0xfU) | 
                   ((IData)(vlSelf->__PVT__alu_result_exe) 
                    << 0x11U));
            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[7U] 
                = (((IData)(vlSelf->__PVT__alu_result_exe) 
                    >> 0xfU) | ((IData)((vlSelf->__PVT__alu_result_exe 
                                         >> 0x20U)) 
                                << 0x11U));
            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[8U] 
                = (((IData)((vlSelf->__PVT__alu_result_exe 
                             >> 0x20U)) >> 0xfU) | 
                   (0xfffe0000U & (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[2U] 
                                   << 5U)));
            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[9U] 
                = (((0x1ffe0U & (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[3U] 
                                 << 5U)) | (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[2U] 
                                            >> 0x1bU)) 
                   | (0xfffe0000U & (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[3U] 
                                     << 5U)));
            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xaU] 
                = (((0x1ffe0U & (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[4U] 
                                 << 5U)) | (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[3U] 
                                            >> 0x1bU)) 
                   | (0xfffe0000U & (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[4U] 
                                     << 5U)));
            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xbU] 
                = (((0x1ffe0U & (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[5U] 
                                 << 5U)) | (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[4U] 
                                            >> 0x1bU)) 
                   | (0xfffe0000U & (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[5U] 
                                     << 5U)));
            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU] 
                = ((0xffc00000U & (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[9U] 
                                   << 0xdU)) | ((0x3e0000U 
                                                 & (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[8U] 
                                                    >> 2U)) 
                                                | ((0x1ffe0U 
                                                    & (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[6U] 
                                                       << 5U)) 
                                                   | (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[5U] 
                                                      >> 0x1bU))));
            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xdU] 
                = (((IData)((0xfffffffffffffffeULL 
                             & (((QData)((IData)(__Vtemp_22[1U])) 
                                 << 0x20U) | (0xfffffffffffffffeULL 
                                              & (QData)((IData)(
                                                                __Vtemp_22[0U])))))) 
                    << 3U) | (7U & (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[9U] 
                                    >> 0x13U)));
            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xeU] 
                = (((IData)((0xfffffffffffffffeULL 
                             & (((QData)((IData)(__Vtemp_22[1U])) 
                                 << 0x20U) | (0xfffffffffffffffeULL 
                                              & (QData)((IData)(
                                                                __Vtemp_22[0U])))))) 
                    >> 0x1dU) | ((IData)(((0xfffffffffffffffeULL 
                                           & (((QData)((IData)(
                                                               __Vtemp_22[1U])) 
                                               << 0x20U) 
                                              | (0xfffffffffffffffeULL 
                                                 & (QData)((IData)(
                                                                   __Vtemp_22[0U]))))) 
                                          >> 0x20U)) 
                                 << 3U));
            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xfU] 
                = (((IData)(((0xfffffffffffffffeULL 
                              & (((QData)((IData)(__Vtemp_22[1U])) 
                                  << 0x20U) | (0xfffffffffffffffeULL 
                                               & (QData)((IData)(
                                                                 __Vtemp_22[0U]))))) 
                             >> 0x20U)) >> 0x1dU) | 
                   ((IData)((((QData)((IData)(vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xbU])) 
                              << 0x25U) | (((QData)((IData)(
                                                            vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xaU])) 
                                            << 5U) 
                                           | ((QData)((IData)(
                                                              vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[9U])) 
                                              >> 0x1bU)))) 
                    << 3U));
            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0x10U] 
                = (((IData)((((QData)((IData)(vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xbU])) 
                              << 0x25U) | (((QData)((IData)(
                                                            vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xaU])) 
                                            << 5U) 
                                           | ((QData)((IData)(
                                                              vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[9U])) 
                                              >> 0x1bU)))) 
                    >> 0x1dU) | ((IData)(((((QData)((IData)(
                                                            vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xbU])) 
                                            << 0x25U) 
                                           | (((QData)((IData)(
                                                               vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xaU])) 
                                               << 5U) 
                                              | ((QData)((IData)(
                                                                 vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[9U])) 
                                                 >> 0x1bU))) 
                                          >> 0x20U)) 
                                 << 3U));
            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0x11U] 
                = ((IData)(((((QData)((IData)(vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xbU])) 
                              << 0x25U) | (((QData)((IData)(
                                                            vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xaU])) 
                                            << 5U) 
                                           | ((QData)((IData)(
                                                              vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[9U])) 
                                              >> 0x1bU))) 
                            >> 0x20U)) >> 0x1dU);
        }
        if (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__if_id_reg_clr) {
            vlSelf->__PVT__if2_id_flush_active = 1U;
        } else if (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__if_id_reg_en) {
            vlSelf->__PVT__if2_id_flush_active = 0U;
        }
        if (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__id_exe_reg_clr) {
            vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0U] 
                = Vtb_top__ConstPool__CONST_h3fc1f02b_0[0U];
            vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[1U] 
                = Vtb_top__ConstPool__CONST_h3fc1f02b_0[1U];
            vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[2U] 
                = Vtb_top__ConstPool__CONST_h3fc1f02b_0[2U];
            vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[3U] 
                = Vtb_top__ConstPool__CONST_h3fc1f02b_0[3U];
            vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[4U] 
                = Vtb_top__ConstPool__CONST_h3fc1f02b_0[4U];
            vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[5U] 
                = Vtb_top__ConstPool__CONST_h3fc1f02b_0[5U];
            vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[6U] 
                = Vtb_top__ConstPool__CONST_h3fc1f02b_0[6U];
            vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[7U] 
                = Vtb_top__ConstPool__CONST_h3fc1f02b_0[7U];
            vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[8U] 
                = Vtb_top__ConstPool__CONST_h3fc1f02b_0[8U];
            vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[9U] 
                = Vtb_top__ConstPool__CONST_h3fc1f02b_0[9U];
            vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xaU] 
                = Vtb_top__ConstPool__CONST_h3fc1f02b_0[0xaU];
            vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xbU] 
                = Vtb_top__ConstPool__CONST_h3fc1f02b_0[0xbU];
            vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xcU] 
                = Vtb_top__ConstPool__CONST_h3fc1f02b_0[0xcU];
            vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xdU] 
                = Vtb_top__ConstPool__CONST_h3fc1f02b_0[0xdU];
        } else if (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__id_exe_reg_en) {
            vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0U] 
                = vlSelf->__Vcellinp__id_exe_reg__data_i[0U];
            vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[1U] 
                = vlSelf->__Vcellinp__id_exe_reg__data_i[1U];
            vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[2U] 
                = vlSelf->__Vcellinp__id_exe_reg__data_i[2U];
            vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[3U] 
                = vlSelf->__Vcellinp__id_exe_reg__data_i[3U];
            vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[4U] 
                = vlSelf->__Vcellinp__id_exe_reg__data_i[4U];
            vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[5U] 
                = vlSelf->__Vcellinp__id_exe_reg__data_i[5U];
            vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[6U] 
                = vlSelf->__Vcellinp__id_exe_reg__data_i[6U];
            vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[7U] 
                = vlSelf->__Vcellinp__id_exe_reg__data_i[7U];
            vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[8U] 
                = vlSelf->__Vcellinp__id_exe_reg__data_i[8U];
            vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[9U] 
                = vlSelf->__Vcellinp__id_exe_reg__data_i[9U];
            vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xaU] 
                = vlSelf->__Vcellinp__id_exe_reg__data_i[0xaU];
            vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xbU] 
                = vlSelf->__Vcellinp__id_exe_reg__data_i[0xbU];
            vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xcU] 
                = vlSelf->__Vcellinp__id_exe_reg__data_i[0xcU];
            vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xdU] 
                = vlSelf->__Vcellinp__id_exe_reg__data_i[0xdU];
        }
    } else {
        vlSelf->__PVT__if1_if2_reg__DOT__n_bit_reg = 0ULL;
        vlSelf->__PVT__PC_inst__DOT__n_bit_reg = 0x80000000ULL;
        vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0U] 
            = Vtb_top__ConstPool__CONST_h93e1b771_0[0U];
        vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[1U] 
            = Vtb_top__ConstPool__CONST_h93e1b771_0[1U];
        vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[2U] 
            = Vtb_top__ConstPool__CONST_h93e1b771_0[2U];
        vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[3U] 
            = Vtb_top__ConstPool__CONST_h93e1b771_0[3U];
        vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[4U] 
            = Vtb_top__ConstPool__CONST_h93e1b771_0[4U];
        vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[5U] 
            = Vtb_top__ConstPool__CONST_h93e1b771_0[5U];
        vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[6U] 
            = Vtb_top__ConstPool__CONST_h93e1b771_0[6U];
        vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[7U] 
            = Vtb_top__ConstPool__CONST_h93e1b771_0[7U];
        vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[8U] 
            = Vtb_top__ConstPool__CONST_h93e1b771_0[8U];
        vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[9U] 
            = Vtb_top__ConstPool__CONST_h93e1b771_0[9U];
        vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0xaU] 
            = Vtb_top__ConstPool__CONST_h93e1b771_0[0xaU];
        vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0xbU] 
            = Vtb_top__ConstPool__CONST_h93e1b771_0[0xbU];
        vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0xcU] 
            = Vtb_top__ConstPool__CONST_h93e1b771_0[0xcU];
        vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0xdU] 
            = Vtb_top__ConstPool__CONST_h93e1b771_0[0xdU];
        vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0xeU] 
            = Vtb_top__ConstPool__CONST_h93e1b771_0[0xeU];
        vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0xfU] 
            = Vtb_top__ConstPool__CONST_h93e1b771_0[0xfU];
        vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] = 0U;
        vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[1U] = 0U;
        vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[2U] = 0U;
        vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[3U] = 0U;
        vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[4U] = 0U;
        vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[5U] = 0U;
        vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0U] 
            = Vtb_top__ConstPool__CONST_heb1a2550_0[0U];
        vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
            = Vtb_top__ConstPool__CONST_heb1a2550_0[1U];
        vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[2U] 
            = Vtb_top__ConstPool__CONST_heb1a2550_0[2U];
        vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[3U] 
            = Vtb_top__ConstPool__CONST_heb1a2550_0[3U];
        vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[4U] 
            = Vtb_top__ConstPool__CONST_heb1a2550_0[4U];
        vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[5U] 
            = Vtb_top__ConstPool__CONST_heb1a2550_0[5U];
        vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[6U] 
            = Vtb_top__ConstPool__CONST_heb1a2550_0[6U];
        vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[7U] 
            = Vtb_top__ConstPool__CONST_heb1a2550_0[7U];
        vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[8U] 
            = Vtb_top__ConstPool__CONST_heb1a2550_0[8U];
        vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[9U] 
            = Vtb_top__ConstPool__CONST_heb1a2550_0[9U];
        vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xaU] 
            = Vtb_top__ConstPool__CONST_heb1a2550_0[0xaU];
        vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xbU] 
            = Vtb_top__ConstPool__CONST_heb1a2550_0[0xbU];
        vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU] 
            = Vtb_top__ConstPool__CONST_heb1a2550_0[0xcU];
        vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xdU] 
            = Vtb_top__ConstPool__CONST_heb1a2550_0[0xdU];
        vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xeU] 
            = Vtb_top__ConstPool__CONST_heb1a2550_0[0xeU];
        vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xfU] 
            = Vtb_top__ConstPool__CONST_heb1a2550_0[0xfU];
        vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0x10U] 
            = Vtb_top__ConstPool__CONST_heb1a2550_0[0x10U];
        vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0x11U] 
            = Vtb_top__ConstPool__CONST_heb1a2550_0[0x11U];
        vlSelf->__PVT__if2_id_flush_active = 0U;
        vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0U] 
            = Vtb_top__ConstPool__CONST_h3fc1f02b_0[0U];
        vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[1U] 
            = Vtb_top__ConstPool__CONST_h3fc1f02b_0[1U];
        vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[2U] 
            = Vtb_top__ConstPool__CONST_h3fc1f02b_0[2U];
        vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[3U] 
            = Vtb_top__ConstPool__CONST_h3fc1f02b_0[3U];
        vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[4U] 
            = Vtb_top__ConstPool__CONST_h3fc1f02b_0[4U];
        vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[5U] 
            = Vtb_top__ConstPool__CONST_h3fc1f02b_0[5U];
        vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[6U] 
            = Vtb_top__ConstPool__CONST_h3fc1f02b_0[6U];
        vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[7U] 
            = Vtb_top__ConstPool__CONST_h3fc1f02b_0[7U];
        vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[8U] 
            = Vtb_top__ConstPool__CONST_h3fc1f02b_0[8U];
        vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[9U] 
            = Vtb_top__ConstPool__CONST_h3fc1f02b_0[9U];
        vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xaU] 
            = Vtb_top__ConstPool__CONST_h3fc1f02b_0[0xaU];
        vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xbU] 
            = Vtb_top__ConstPool__CONST_h3fc1f02b_0[0xbU];
        vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xcU] 
            = Vtb_top__ConstPool__CONST_h3fc1f02b_0[0xcU];
        vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xdU] 
            = Vtb_top__ConstPool__CONST_h3fc1f02b_0[0xdU];
    }
    vlSelf->__PVT__mul_rd = 0U;
    if (vlSelf->__PVT__mul_inst__DOT__valid_ff3) {
        vlSelf->__PVT__mul_rd = vlSelf->__PVT__mul_inst__DOT__rd_ff3;
    } else if (((IData)(vlSelf->__PVT__mul_inst__DOT__valid_ff2) 
                & (IData)(vlSelf->__PVT__mul_inst__DOT__is_word_ff2))) {
        vlSelf->__PVT__mul_rd = vlSelf->__PVT__mul_rd_stage4;
    } else if (((IData)(vlSelf->__PVT__mul_inst__DOT__valid_ff1) 
                & (IData)(vlSelf->__PVT__mul_inst__DOT__is_word_ff1))) {
        vlSelf->__PVT__mul_rd = vlSelf->__PVT__mul_rd_stage3;
    } else if (((IData)(vlSelf->__PVT__mul_inst__DOT__valid_ff) 
                & (IData)(vlSelf->__PVT__mul_inst__DOT__is_word_ff))) {
        vlSelf->__PVT__mul_rd = vlSelf->__PVT__mul_rd_stage2;
    }
    vlSelf->__Vcellout__csr_file_inst__priv_lvl = vlSelf->__Vdly____Vcellout__csr_file_inst__priv_lvl;
    vlSelf->__PVT__corrected_pc_if2 = ((0U == (IData)(vlSelf->__PVT__iadu_inst__DOT__state))
                                        ? vlSelf->__PVT__if1_if2_reg__DOT__n_bit_reg
                                        : ((1U == (IData)(vlSelf->__PVT__iadu_inst__DOT__state))
                                            ? ((1U 
                                                & (IData)(
                                                          (vlSelf->__PVT__if1_if2_reg__DOT__n_bit_reg 
                                                           >> 1U)))
                                                ? (vlSelf->__PVT__if1_if2_reg__DOT__n_bit_reg 
                                                   - 4ULL)
                                                : (vlSelf->__PVT__if1_if2_reg__DOT__n_bit_reg 
                                                   - 2ULL))
                                            : ((2U 
                                                == (IData)(vlSelf->__PVT__iadu_inst__DOT__state))
                                                ? (vlSelf->__PVT__if1_if2_reg__DOT__n_bit_reg 
                                                   - 2ULL)
                                                : 0ULL)));
    if (vlSelf->__PVT__iadu_inst__DOT__flushed_sticky) {
        vlSelf->__PVT__corrected_pc_if2 = vlSelf->__PVT__if1_if2_reg__DOT__n_bit_reg;
    }
    vlSelf->__PVT__iadu_inst__DOT__its_a_jump = ((4ULL 
                                                  + vlSelf->__PVT__if1_if2_reg__DOT__n_bit_reg) 
                                                 != vlSelf->__PVT__PC_inst__DOT__n_bit_reg);
    vlSelf->__PVT__if_id_reg_clr_ff_inst__DOT__n_bit_reg 
        = ((IData)(vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) 
           && (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__if_id_reg_clr));
    vlSelf->__PVT__immu__DOT__Translate = ((3U != (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)) 
                                           & (0U != 
                                              (0xfU 
                                               & (IData)(
                                                         (vlSelf->__PVT__csr_file_inst__DOT__satp_reg 
                                                          >> 0x3cU)))));
    vlSelf->__PVT__dmmu__DOT__EffectivePrivilegeModeW 
        = (3U & ((1U & (IData)((vlSelf->__PVT__csr_file_inst__DOT__mstatus_reg 
                                >> 0x11U))) ? (IData)(
                                                      (vlSelf->__PVT__csr_file_inst__DOT__mstatus_reg 
                                                       >> 0xbU))
                  : (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)));
    vlSelf->csr_file_inst__DOT____VdfgTmp_hf69412ca__0 
        = ((0U == (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)) 
           | ((1U == (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)) 
              & (IData)((vlSelf->__PVT__csr_file_inst__DOT__mstatus_reg 
                         >> 1U))));
    vlSelf->csr_file_inst__DOT____VdfgTmp_h1eae88ad__0 
        = (1U & ((3U != (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)) 
                 | (IData)((vlSelf->__PVT__csr_file_inst__DOT__mstatus_reg 
                            >> 3U))));
    vlSelf->__PVT__csr_file_inst__DOT__valid_s_timer_S 
        = ((IData)(vlSelf->csr_file_inst__DOT____VdfgTmp_hf69412ca__0) 
           & ((IData)((vlSelf->__PVT__csr_file_inst__DOT__mideleg_reg 
                       >> 5U)) & ((IData)((vlSelf->__PVT__csr_file_inst__DOT__mie_reg 
                                           >> 5U)) 
                                  & (IData)(vlSelf->__PVT__csr_file_inst__DOT__irq_s_timer_ff))));
    vlSelf->__PVT__csr_file_inst__DOT__valid_s_ext_S 
        = ((IData)(vlSelf->csr_file_inst__DOT____VdfgTmp_hf69412ca__0) 
           & ((IData)((vlSelf->__PVT__csr_file_inst__DOT__mideleg_reg 
                       >> 9U)) & ((IData)((vlSelf->__PVT__csr_file_inst__DOT__mie_reg 
                                           >> 9U)) 
                                  & (IData)(vlSelf->__PVT__csr_file_inst__DOT__seip))));
    vlSelf->__PVT__csr_file_inst__DOT__valid_m_timer_M 
        = ((IData)((vlSelf->__PVT__csr_file_inst__DOT__mie_reg 
                    >> 7U)) & ((IData)(vlSelf->__PVT__csr_file_inst__DOT__irq_m_timer_ff) 
                               & (IData)(vlSelf->csr_file_inst__DOT____VdfgTmp_h1eae88ad__0)));
    vlSelf->__PVT__csr_file_inst__DOT__valid_m_ext_M 
        = ((IData)((vlSelf->__PVT__csr_file_inst__DOT__mie_reg 
                    >> 0xbU)) & ((IData)(vlSelf->__PVT__csr_file_inst__DOT__irq_m_ext_ff) 
                                 & (IData)(vlSelf->csr_file_inst__DOT____VdfgTmp_h1eae88ad__0)));
    vlSelf->__PVT__csr_file_inst__DOT__valid_s_ext_M 
        = ((~ (IData)((vlSelf->__PVT__csr_file_inst__DOT__mideleg_reg 
                       >> 9U))) & ((IData)((vlSelf->__PVT__csr_file_inst__DOT__mie_reg 
                                            >> 9U)) 
                                   & ((IData)(vlSelf->__PVT__csr_file_inst__DOT__seip) 
                                      & (IData)(vlSelf->csr_file_inst__DOT____VdfgTmp_h1eae88ad__0))));
    vlSelf->__PVT__csr_file_inst__DOT__valid_s_timer_M 
        = ((~ (IData)((vlSelf->__PVT__csr_file_inst__DOT__mideleg_reg 
                       >> 5U))) & ((IData)((vlSelf->__PVT__csr_file_inst__DOT__mie_reg 
                                            >> 5U)) 
                                   & ((IData)(vlSelf->__PVT__csr_file_inst__DOT__irq_s_timer_ff) 
                                      & (IData)(vlSelf->csr_file_inst__DOT____VdfgTmp_h1eae88ad__0))));
    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__do_commit_move 
        = ((IData)(vlSelf->__PVT__commit_store) & (
                                                   (8U 
                                                    != (IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_count)) 
                                                   & ((0U 
                                                       != (IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_count)) 
                                                      | (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                                         >> 0x1dU))));
    if (((vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0xbU] 
          >> 0x14U) & (((vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0xfU] 
                         >> 0x1bU) == (0x1fU & ((vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xdU] 
                                                 << 2U) 
                                                | (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU] 
                                                   >> 0x1eU)))) 
                       & (0U != (vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0xfU] 
                                 >> 0x1bU))))) {
        if (((vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0xbU] 
              >> 0x14U) & (((vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0xfU] 
                             >> 0x1bU) == (0x1fU & 
                                           ((vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xdU] 
                                             << 2U) 
                                            | (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU] 
                                               >> 0x1eU)))) 
                           & (0U != (vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0xfU] 
                                     >> 0x1bU))))) {
            vlSelf->__PVT__mem_wdata_frw_mem_tmp = 
                (((QData)((IData)(vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0xfU])) 
                  << 0x25U) | (((QData)((IData)(vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0xeU])) 
                                << 5U) | ((QData)((IData)(
                                                          vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0xdU])) 
                                          >> 0x1bU)));
        }
    } else {
        vlSelf->__PVT__mem_wdata_frw_mem_tmp = (((QData)((IData)(
                                                                 vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU])) 
                                                 << 0x2fU) 
                                                | (((QData)((IData)(
                                                                    vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xbU])) 
                                                    << 0xfU) 
                                                   | ((QData)((IData)(
                                                                      vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xaU])) 
                                                      >> 0x11U)));
    }
    vlSelf->__PVT__rvfi_pc_wdata = ((0x400U & vlSelf->__PVT__mem_wb_reg__DOT__n_bit_reg[0xbU])
                                     ? vlSelf->__PVT__PC_inst__DOT__n_bit_reg
                                     : (((QData)((IData)(
                                                         vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[4U])) 
                                         << 0x3bU) 
                                        | (((QData)((IData)(
                                                            vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[3U])) 
                                            << 0x1bU) 
                                           | ((QData)((IData)(
                                                              vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[2U])) 
                                              >> 5U))));
    vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__do_enq 
        = ((vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
            >> 0x1cU) & ((8U != (IData)(vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__count)) 
                         & (~ ((IData)(vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__last_enq_valid) 
                               & ((IData)(vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__last_enq_rob_id) 
                                  == (0x3fU & ((vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[2U] 
                                                << 1U) 
                                               | (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                                  >> 0x1fU))))))));
    vlSelf->__PVT__alu_to_reg_mem = (1U & (~ (IData)(
                                                     (0U 
                                                      != 
                                                      (0x6800000U 
                                                       & vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U])))));
    vlSelf->__PVT__lsu_stall = (((8U == (IData)(vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__count)) 
                                 & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                    >> 0x1cU)) | ((8U 
                                                   == (IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_count)) 
                                                  & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                                     >> 0x1dU)));
    vlSelf->__PVT__mem_addr = ((0x80000U & vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U])
                                ? (((QData)((IData)(
                                                    vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[6U])) 
                                    << 0x2fU) | (((QData)((IData)(
                                                                  vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[5U])) 
                                                  << 0xfU) 
                                                 | ((QData)((IData)(
                                                                    vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[4U])) 
                                                    >> 0x11U)))
                                : (((QData)((IData)(
                                                    vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[8U])) 
                                    << 0x2fU) | (((QData)((IData)(
                                                                  vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[7U])) 
                                                  << 0xfU) 
                                                 | ((QData)((IData)(
                                                                    vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[6U])) 
                                                    >> 0x11U))));
    vlSelf->__PVT__trap_ret_mem = (IData)((0U != (0x300000U 
                                                  & vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U])));
    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__do_enq 
        = ((vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
            >> 0x1dU) & ((8U != (IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_count)) 
                         & (~ (((0U == (IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_count)) 
                                & (IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__do_commit_move)) 
                               | ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__last_enq_valid) 
                                  & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__last_enq_rob_id) 
                                     == (0x3fU & ((
                                                   vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[2U] 
                                                   << 1U) 
                                                  | (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                                     >> 0x1fU)))))))));
    vlSelf->__PVT__load_hazard = ((((0x1fU & (vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                              [0U][4U] 
                                              >> 0xcU)) 
                                    == (0x1fU & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                 >> 0x12U))) 
                                   & ((0U != (0x1fU 
                                              & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                 >> 0x12U))) 
                                      & vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                      [0U][0U])) | 
                                  ((((0x1fU & (vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                               [0U][4U] 
                                               >> 0xcU)) 
                                     == (0x1fU & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                  >> 0x17U))) 
                                    & ((0U != (0x1fU 
                                               & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                  >> 0x17U))) 
                                       & vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                       [0U][0U])) | 
                                   ((((0x1fU & (vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                [1U][4U] 
                                                >> 0xcU)) 
                                      == (0x1fU & (
                                                   vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                   >> 0x12U))) 
                                     & ((0U != (0x1fU 
                                                & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                   >> 0x12U))) 
                                        & vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                        [1U][0U])) 
                                    | ((((0x1fU & (
                                                   vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                   [1U][4U] 
                                                   >> 0xcU)) 
                                         == (0x1fU 
                                             & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                >> 0x17U))) 
                                        & ((0U != (0x1fU 
                                                   & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                      >> 0x17U))) 
                                           & vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                           [1U][0U])) 
                                       | ((((0x1fU 
                                             & (vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                [2U][4U] 
                                                >> 0xcU)) 
                                            == (0x1fU 
                                                & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                   >> 0x12U))) 
                                           & ((0U != 
                                               (0x1fU 
                                                & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                   >> 0x12U))) 
                                              & vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                              [2U][0U])) 
                                          | ((((0x1fU 
                                                & (vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                   [2U][4U] 
                                                   >> 0xcU)) 
                                               == (0x1fU 
                                                   & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                      >> 0x17U))) 
                                              & ((0U 
                                                  != 
                                                  (0x1fU 
                                                   & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                      >> 0x17U))) 
                                                 & vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                 [2U][0U])) 
                                             | ((((0x1fU 
                                                   & (vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                      [3U][4U] 
                                                      >> 0xcU)) 
                                                  == 
                                                  (0x1fU 
                                                   & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                      >> 0x12U))) 
                                                 & ((0U 
                                                     != 
                                                     (0x1fU 
                                                      & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                         >> 0x12U))) 
                                                    & vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                    [3U][0U])) 
                                                | ((((0x1fU 
                                                      & (vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                         [3U][4U] 
                                                         >> 0xcU)) 
                                                     == 
                                                     (0x1fU 
                                                      & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                         >> 0x17U))) 
                                                    & ((0U 
                                                        != 
                                                        (0x1fU 
                                                         & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                            >> 0x17U))) 
                                                       & vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                       [3U][0U])) 
                                                   | ((((0x1fU 
                                                         & (vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                            [4U][4U] 
                                                            >> 0xcU)) 
                                                        == 
                                                        (0x1fU 
                                                         & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                            >> 0x12U))) 
                                                       & ((0U 
                                                           != 
                                                           (0x1fU 
                                                            & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                               >> 0x12U))) 
                                                          & vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                          [4U][0U])) 
                                                      | ((((0x1fU 
                                                            & (vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                               [4U][4U] 
                                                               >> 0xcU)) 
                                                           == 
                                                           (0x1fU 
                                                            & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                               >> 0x17U))) 
                                                          & ((0U 
                                                              != 
                                                              (0x1fU 
                                                               & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                  >> 0x17U))) 
                                                             & vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                             [4U][0U])) 
                                                         | ((((0x1fU 
                                                               & (vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                                  [5U][4U] 
                                                                  >> 0xcU)) 
                                                              == 
                                                              (0x1fU 
                                                               & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                  >> 0x12U))) 
                                                             & ((0U 
                                                                 != 
                                                                 (0x1fU 
                                                                  & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                     >> 0x12U))) 
                                                                & vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                                [5U][0U])) 
                                                            | ((((0x1fU 
                                                                  & (vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                                     [5U][4U] 
                                                                     >> 0xcU)) 
                                                                 == 
                                                                 (0x1fU 
                                                                  & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                     >> 0x17U))) 
                                                                & ((0U 
                                                                    != 
                                                                    (0x1fU 
                                                                     & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                        >> 0x17U))) 
                                                                   & vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                                   [5U][0U])) 
                                                               | ((((0x1fU 
                                                                     & (vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                                        [6U][4U] 
                                                                        >> 0xcU)) 
                                                                    == 
                                                                    (0x1fU 
                                                                     & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                        >> 0x12U))) 
                                                                   & ((0U 
                                                                       != 
                                                                       (0x1fU 
                                                                        & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                           >> 0x12U))) 
                                                                      & vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                                      [6U][0U])) 
                                                                  | ((((0x1fU 
                                                                        & (vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                                           [6U][4U] 
                                                                           >> 0xcU)) 
                                                                       == 
                                                                       (0x1fU 
                                                                        & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                           >> 0x17U))) 
                                                                      & ((0U 
                                                                          != 
                                                                          (0x1fU 
                                                                           & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                              >> 0x17U))) 
                                                                         & vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                                         [6U][0U])) 
                                                                     | ((((0x1fU 
                                                                           & (vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                                              [7U][4U] 
                                                                              >> 0xcU)) 
                                                                          == 
                                                                          (0x1fU 
                                                                           & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                              >> 0x12U))) 
                                                                         & ((0U 
                                                                             != 
                                                                             (0x1fU 
                                                                              & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                                >> 0x12U))) 
                                                                            & vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                                            [7U][0U])) 
                                                                        | ((((0x1fU 
                                                                              & (vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                                                [7U][4U] 
                                                                                >> 0xcU)) 
                                                                             == 
                                                                             (0x1fU 
                                                                              & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                                >> 0x17U))) 
                                                                            & ((0U 
                                                                                != 
                                                                                (0x1fU 
                                                                                & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                                >> 0x17U))) 
                                                                               & vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__ld_q
                                                                               [7U][0U])) 
                                                                           | ((((0x1fU 
                                                                                & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU] 
                                                                                >> 0x19U)) 
                                                                                == 
                                                                                (0x1fU 
                                                                                & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                                >> 0x12U))) 
                                                                               & ((0U 
                                                                                != 
                                                                                (0x1fU 
                                                                                & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                                >> 0x12U))) 
                                                                                & (IData)(vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__do_enq))) 
                                                                              | (((0x1fU 
                                                                                & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU] 
                                                                                >> 0x19U)) 
                                                                                == 
                                                                                (0x1fU 
                                                                                & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                                >> 0x17U))) 
                                                                                & ((0U 
                                                                                != 
                                                                                (0x1fU 
                                                                                & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                                >> 0x17U))) 
                                                                                & (IData)(vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__do_enq))))))))))))))))))));
    __Vtableidx3 = ((0x1cU & ((IData)(vlSelf->__PVT__mem_addr) 
                              << 2U)) | (3U & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU] 
                                               >> 0x16U)));
    vlSelf->__PVT__lsu_inst__DOT__ld_bsel = Vtb_top__ConstPool__TABLE_habb939b6_0
        [__Vtableidx3];
    vlSelf->__PVT__lsu_inst__DOT__store_alignment_unit__DOT__wsel_temp 
        = (0xffU & ((((IData)(1U) << (7U & (IData)(vlSelf->__PVT__mem_addr))) 
                     & (- (IData)((1U & ((IData)(1U) 
                                         << (3U & (
                                                   vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU] 
                                                   >> 0x16U))))))) 
                    | ((((0x80U & (((IData)(1U) << 
                                    (3U & (IData)((vlSelf->__PVT__mem_addr 
                                                   >> 1U)))) 
                                   << 4U)) | ((0x60U 
                                               & (((IData)(1U) 
                                                   << 
                                                   (3U 
                                                    & (IData)(
                                                              (vlSelf->__PVT__mem_addr 
                                                               >> 1U)))) 
                                                  << 3U)) 
                                              | ((0x18U 
                                                  & (((IData)(1U) 
                                                      << 
                                                      (3U 
                                                       & (IData)(
                                                                 (vlSelf->__PVT__mem_addr 
                                                                  >> 1U)))) 
                                                     << 2U)) 
                                                 | ((6U 
                                                     & (((IData)(1U) 
                                                         << 
                                                         (3U 
                                                          & (IData)(
                                                                    (vlSelf->__PVT__mem_addr 
                                                                     >> 1U)))) 
                                                        << 1U)) 
                                                    | (1U 
                                                       & ((IData)(1U) 
                                                          << 
                                                          (3U 
                                                           & (IData)(
                                                                     (vlSelf->__PVT__mem_addr 
                                                                      >> 1U))))))))) 
                        & (- (IData)((1U & (((IData)(1U) 
                                             << (3U 
                                                 & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU] 
                                                    >> 0x16U))) 
                                            >> 1U))))) 
                       | ((((0x80U & (((IData)(1U) 
                                       << (1U & (IData)(
                                                        (vlSelf->__PVT__mem_addr 
                                                         >> 2U)))) 
                                      << 6U)) | ((0x40U 
                                                  & (((IData)(1U) 
                                                      << 
                                                      (1U 
                                                       & (IData)(
                                                                 (vlSelf->__PVT__mem_addr 
                                                                  >> 2U)))) 
                                                     << 5U)) 
                                                 | ((0x20U 
                                                     & (((IData)(1U) 
                                                         << 
                                                         (1U 
                                                          & (IData)(
                                                                    (vlSelf->__PVT__mem_addr 
                                                                     >> 2U)))) 
                                                        << 4U)) 
                                                    | ((0x18U 
                                                        & (((IData)(1U) 
                                                            << 
                                                            (1U 
                                                             & (IData)(
                                                                       (vlSelf->__PVT__mem_addr 
                                                                        >> 2U)))) 
                                                           << 3U)) 
                                                       | (7U 
                                                          & (- (IData)(
                                                                       (1U 
                                                                        & ((IData)(1U) 
                                                                           << 
                                                                           (1U 
                                                                            & (IData)(
                                                                                (vlSelf->__PVT__mem_addr 
                                                                                >> 2U)))))))))))) 
                           & (- (IData)((1U & (((IData)(1U) 
                                                << 
                                                (3U 
                                                 & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU] 
                                                    >> 0x16U))) 
                                               >> 2U))))) 
                          | (- (IData)((1U & (((IData)(1U) 
                                               << (3U 
                                                   & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU] 
                                                      >> 0x16U))) 
                                              >> 3U))))))));
    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__fwd_bsel_comp 
        = (0xffU & (((- (IData)((((0x1fffffffffffffffULL 
                                   & (((QData)((IData)(
                                                       vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                       [0U][4U])) 
                                       << 0x31U) | 
                                      (((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                        [0U][3U])) 
                                        << 0x11U) | 
                                       ((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                        [0U][2U])) 
                                        >> 0xfU)))) 
                                  == (vlSelf->__PVT__mem_addr 
                                      >> 3U)) & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                 [0U][0U]))) & ((vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                 [0U][0U] 
                                                 << 0x1cU) 
                                                | (vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                   [0U][0U] 
                                                   >> 4U))) 
                    | (((- (IData)((((0x1fffffffffffffffULL 
                                      & (((QData)((IData)(
                                                          vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                          [1U][4U])) 
                                          << 0x31U) 
                                         | (((QData)((IData)(
                                                             vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                             [1U][3U])) 
                                             << 0x11U) 
                                            | ((QData)((IData)(
                                                               vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                               [1U][2U])) 
                                               >> 0xfU)))) 
                                     == (vlSelf->__PVT__mem_addr 
                                         >> 3U)) & 
                                    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                    [1U][0U]))) & (
                                                   (vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                    [1U][0U] 
                                                    << 0x1cU) 
                                                   | (vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                      [1U][0U] 
                                                      >> 4U))) 
                       | (((- (IData)((((0x1fffffffffffffffULL 
                                         & (((QData)((IData)(
                                                             vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                             [2U][4U])) 
                                             << 0x31U) 
                                            | (((QData)((IData)(
                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                                [2U][3U])) 
                                                << 0x11U) 
                                               | ((QData)((IData)(
                                                                  vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                                  [2U][2U])) 
                                                  >> 0xfU)))) 
                                        == (vlSelf->__PVT__mem_addr 
                                            >> 3U)) 
                                       & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                       [2U][0U]))) 
                           & ((vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                               [2U][0U] << 0x1cU) | 
                              (vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                               [2U][0U] >> 4U))) | 
                          (((- (IData)((((0x1fffffffffffffffULL 
                                          & (((QData)((IData)(
                                                              vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                              [3U][4U])) 
                                              << 0x31U) 
                                             | (((QData)((IData)(
                                                                 vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                                 [3U][3U])) 
                                                 << 0x11U) 
                                                | ((QData)((IData)(
                                                                   vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                                   [3U][2U])) 
                                                   >> 0xfU)))) 
                                         == (vlSelf->__PVT__mem_addr 
                                             >> 3U)) 
                                        & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                        [3U][0U]))) 
                            & ((vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                [3U][0U] << 0x1cU) 
                               | (vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                  [3U][0U] >> 4U))) 
                           | (((- (IData)((((0x1fffffffffffffffULL 
                                             & (((QData)((IData)(
                                                                 vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                                 [4U][4U])) 
                                                 << 0x31U) 
                                                | (((QData)((IData)(
                                                                    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                                    [4U][3U])) 
                                                    << 0x11U) 
                                                   | ((QData)((IData)(
                                                                      vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                                      [4U][2U])) 
                                                      >> 0xfU)))) 
                                            == (vlSelf->__PVT__mem_addr 
                                                >> 3U)) 
                                           & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                           [4U][0U]))) 
                               & ((vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                   [4U][0U] << 0x1cU) 
                                  | (vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                     [4U][0U] >> 4U))) 
                              | (((- (IData)((((0x1fffffffffffffffULL 
                                                & (((QData)((IData)(
                                                                    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                                    [5U][4U])) 
                                                    << 0x31U) 
                                                   | (((QData)((IData)(
                                                                       vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                                       [5U][3U])) 
                                                       << 0x11U) 
                                                      | ((QData)((IData)(
                                                                         vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                                         [5U][2U])) 
                                                         >> 0xfU)))) 
                                               == (vlSelf->__PVT__mem_addr 
                                                   >> 3U)) 
                                              & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                              [5U][0U]))) 
                                  & ((vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                      [5U][0U] << 0x1cU) 
                                     | (vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                        [5U][0U] >> 4U))) 
                                 | (((- (IData)((((0x1fffffffffffffffULL 
                                                   & (((QData)((IData)(
                                                                       vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                                       [6U][4U])) 
                                                       << 0x31U) 
                                                      | (((QData)((IData)(
                                                                          vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                                          [6U][3U])) 
                                                          << 0x11U) 
                                                         | ((QData)((IData)(
                                                                            vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                                            [6U][2U])) 
                                                            >> 0xfU)))) 
                                                  == 
                                                  (vlSelf->__PVT__mem_addr 
                                                   >> 3U)) 
                                                 & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                 [6U][0U]))) 
                                     & ((vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                         [6U][0U] << 0x1cU) 
                                        | (vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                           [6U][0U] 
                                           >> 4U))) 
                                    | ((- (IData)((
                                                   ((0x1fffffffffffffffULL 
                                                     & (((QData)((IData)(
                                                                         vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                                         [7U][4U])) 
                                                         << 0x31U) 
                                                        | (((QData)((IData)(
                                                                            vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                                            [7U][3U])) 
                                                            << 0x11U) 
                                                           | ((QData)((IData)(
                                                                              vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                                              [7U][2U])) 
                                                              >> 0xfU)))) 
                                                    == 
                                                    (vlSelf->__PVT__mem_addr 
                                                     >> 3U)) 
                                                   & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                   [7U][0U]))) 
                                       & ((vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                           [7U][0U] 
                                           << 0x1cU) 
                                          | (vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                             [7U][0U] 
                                             >> 4U)))))))))));
    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_addr_match[0U] 
        = (((0x1fffffffffffffffULL & (((QData)((IData)(
                                                       vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                       [0U][4U])) 
                                       << 0x31U) | 
                                      (((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                        [0U][3U])) 
                                        << 0x11U) | 
                                       ((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                        [0U][2U])) 
                                        >> 0xfU)))) 
            == (vlSelf->__PVT__mem_addr >> 3U)) & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
           [0U][0U]);
    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_addr_match[1U] 
        = (((0x1fffffffffffffffULL & (((QData)((IData)(
                                                       vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                       [1U][4U])) 
                                       << 0x31U) | 
                                      (((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                        [1U][3U])) 
                                        << 0x11U) | 
                                       ((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                        [1U][2U])) 
                                        >> 0xfU)))) 
            == (vlSelf->__PVT__mem_addr >> 3U)) & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
           [1U][0U]);
    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_addr_match[2U] 
        = (((0x1fffffffffffffffULL & (((QData)((IData)(
                                                       vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                       [2U][4U])) 
                                       << 0x31U) | 
                                      (((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                        [2U][3U])) 
                                        << 0x11U) | 
                                       ((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                        [2U][2U])) 
                                        >> 0xfU)))) 
            == (vlSelf->__PVT__mem_addr >> 3U)) & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
           [2U][0U]);
    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_addr_match[3U] 
        = (((0x1fffffffffffffffULL & (((QData)((IData)(
                                                       vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                       [3U][4U])) 
                                       << 0x31U) | 
                                      (((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                        [3U][3U])) 
                                        << 0x11U) | 
                                       ((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                        [3U][2U])) 
                                        >> 0xfU)))) 
            == (vlSelf->__PVT__mem_addr >> 3U)) & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
           [3U][0U]);
    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_addr_match[4U] 
        = (((0x1fffffffffffffffULL & (((QData)((IData)(
                                                       vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                       [4U][4U])) 
                                       << 0x31U) | 
                                      (((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                        [4U][3U])) 
                                        << 0x11U) | 
                                       ((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                        [4U][2U])) 
                                        >> 0xfU)))) 
            == (vlSelf->__PVT__mem_addr >> 3U)) & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
           [4U][0U]);
    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_addr_match[5U] 
        = (((0x1fffffffffffffffULL & (((QData)((IData)(
                                                       vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                       [5U][4U])) 
                                       << 0x31U) | 
                                      (((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                        [5U][3U])) 
                                        << 0x11U) | 
                                       ((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                        [5U][2U])) 
                                        >> 0xfU)))) 
            == (vlSelf->__PVT__mem_addr >> 3U)) & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
           [5U][0U]);
    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_addr_match[6U] 
        = (((0x1fffffffffffffffULL & (((QData)((IData)(
                                                       vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                       [6U][4U])) 
                                       << 0x31U) | 
                                      (((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                        [6U][3U])) 
                                        << 0x11U) | 
                                       ((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                        [6U][2U])) 
                                        >> 0xfU)))) 
            == (vlSelf->__PVT__mem_addr >> 3U)) & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
           [6U][0U]);
    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_addr_match[7U] 
        = (((0x1fffffffffffffffULL & (((QData)((IData)(
                                                       vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                       [7U][4U])) 
                                       << 0x31U) | 
                                      (((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                        [7U][3U])) 
                                        << 0x11U) | 
                                       ((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
                                                        [7U][2U])) 
                                        >> 0xfU)))) 
            == (vlSelf->__PVT__mem_addr >> 3U)) & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_q
           [7U][0U]);
    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_addr_match[0U] 
        = (((0x1fffffffffffffffULL & (((QData)((IData)(
                                                       vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                       [0U][4U])) 
                                       << 0x31U) | 
                                      (((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                        [0U][3U])) 
                                        << 0x11U) | 
                                       ((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                        [0U][2U])) 
                                        >> 0xfU)))) 
            == (vlSelf->__PVT__mem_addr >> 3U)) & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
           [0U][0U]);
    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_addr_match[1U] 
        = (((0x1fffffffffffffffULL & (((QData)((IData)(
                                                       vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                       [1U][4U])) 
                                       << 0x31U) | 
                                      (((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                        [1U][3U])) 
                                        << 0x11U) | 
                                       ((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                        [1U][2U])) 
                                        >> 0xfU)))) 
            == (vlSelf->__PVT__mem_addr >> 3U)) & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
           [1U][0U]);
    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_addr_match[2U] 
        = (((0x1fffffffffffffffULL & (((QData)((IData)(
                                                       vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                       [2U][4U])) 
                                       << 0x31U) | 
                                      (((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                        [2U][3U])) 
                                        << 0x11U) | 
                                       ((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                        [2U][2U])) 
                                        >> 0xfU)))) 
            == (vlSelf->__PVT__mem_addr >> 3U)) & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
           [2U][0U]);
    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_addr_match[3U] 
        = (((0x1fffffffffffffffULL & (((QData)((IData)(
                                                       vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                       [3U][4U])) 
                                       << 0x31U) | 
                                      (((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                        [3U][3U])) 
                                        << 0x11U) | 
                                       ((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                        [3U][2U])) 
                                        >> 0xfU)))) 
            == (vlSelf->__PVT__mem_addr >> 3U)) & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
           [3U][0U]);
    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_addr_match[4U] 
        = (((0x1fffffffffffffffULL & (((QData)((IData)(
                                                       vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                       [4U][4U])) 
                                       << 0x31U) | 
                                      (((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                        [4U][3U])) 
                                        << 0x11U) | 
                                       ((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                        [4U][2U])) 
                                        >> 0xfU)))) 
            == (vlSelf->__PVT__mem_addr >> 3U)) & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
           [4U][0U]);
    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_addr_match[5U] 
        = (((0x1fffffffffffffffULL & (((QData)((IData)(
                                                       vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                       [5U][4U])) 
                                       << 0x31U) | 
                                      (((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                        [5U][3U])) 
                                        << 0x11U) | 
                                       ((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                        [5U][2U])) 
                                        >> 0xfU)))) 
            == (vlSelf->__PVT__mem_addr >> 3U)) & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
           [5U][0U]);
    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_addr_match[6U] 
        = (((0x1fffffffffffffffULL & (((QData)((IData)(
                                                       vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                       [6U][4U])) 
                                       << 0x31U) | 
                                      (((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                        [6U][3U])) 
                                        << 0x11U) | 
                                       ((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                        [6U][2U])) 
                                        >> 0xfU)))) 
            == (vlSelf->__PVT__mem_addr >> 3U)) & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
           [6U][0U]);
    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_addr_match[7U] 
        = (((0x1fffffffffffffffULL & (((QData)((IData)(
                                                       vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                       [7U][4U])) 
                                       << 0x31U) | 
                                      (((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                        [7U][3U])) 
                                        << 0x11U) | 
                                       ((QData)((IData)(
                                                        vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                        [7U][2U])) 
                                        >> 0xfU)))) 
            == (vlSelf->__PVT__mem_addr >> 3U)) & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
           [7U][0U]);
    vlSelf->__PVT__jalr_exe = (IData)((0x100000U == 
                                       (0x120000U & 
                                        vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[1U])));
    mul_inst__DOT____VdfgExtracted_hea0b23a4__0 = (
                                                   ((QData)((IData)(
                                                                    (1U 
                                                                     & (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[8U] 
                                                                        >> 0xbU)))) 
                                                    << 0x20U) 
                                                   | (QData)((IData)(
                                                                     ((vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[8U] 
                                                                       << 0x14U) 
                                                                      | (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[7U] 
                                                                         >> 0xcU)))));
    if ((0x800U & vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[9U])) {
        vlSelf->__PVT__mul_inst__DOT__b_hi_ext = (QData)((IData)(
                                                                 ((vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[6U] 
                                                                   << 0x14U) 
                                                                  | (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[5U] 
                                                                     >> 0xcU))));
        vlSelf->__PVT__mul_inst__DOT__a_hi_ext = (QData)((IData)(
                                                                 ((vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[8U] 
                                                                   << 0x14U) 
                                                                  | (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[7U] 
                                                                     >> 0xcU))));
    } else if ((0x400U & vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[9U])) {
        if ((0x200U & vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[9U])) {
            vlSelf->__PVT__mul_inst__DOT__b_hi_ext 
                = (QData)((IData)(((vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[6U] 
                                    << 0x14U) | (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[5U] 
                                                 >> 0xcU))));
            vlSelf->__PVT__mul_inst__DOT__a_hi_ext 
                = (QData)((IData)(((vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[8U] 
                                    << 0x14U) | (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[7U] 
                                                 >> 0xcU))));
        } else {
            vlSelf->__PVT__mul_inst__DOT__b_hi_ext 
                = (QData)((IData)(((vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[6U] 
                                    << 0x14U) | (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[5U] 
                                                 >> 0xcU))));
            vlSelf->__PVT__mul_inst__DOT__a_hi_ext 
                = mul_inst__DOT____VdfgExtracted_hea0b23a4__0;
        }
    } else {
        vlSelf->__PVT__mul_inst__DOT__b_hi_ext = (((QData)((IData)(
                                                                   (1U 
                                                                    & (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[6U] 
                                                                       >> 0xbU)))) 
                                                   << 0x20U) 
                                                  | (QData)((IData)(
                                                                    ((vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[6U] 
                                                                      << 0x14U) 
                                                                     | (vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[5U] 
                                                                        >> 0xcU)))));
        vlSelf->__PVT__mul_inst__DOT__a_hi_ext = mul_inst__DOT____VdfgExtracted_hea0b23a4__0;
    }
    if ((0x200000U & vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[1U])) {
        if ((0x200000U & vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[1U])) {
            vlSelf->__PVT__alu_op2_exe = (((QData)((IData)(
                                                           vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[4U])) 
                                           << 0x34U) 
                                          | (((QData)((IData)(
                                                              vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[3U])) 
                                              << 0x14U) 
                                             | ((QData)((IData)(
                                                                vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[2U])) 
                                                >> 0xcU)));
        }
    } else {
        vlSelf->__PVT__alu_op2_exe = (((QData)((IData)(
                                                       vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[6U])) 
                                       << 0x34U) | 
                                      (((QData)((IData)(
                                                        vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[5U])) 
                                        << 0x14U) | 
                                       ((QData)((IData)(
                                                        vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[4U])) 
                                        >> 0xcU)));
    }
    if ((0x40000U & vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[1U])) {
        if ((0x40000U & vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[1U])) {
            vlSelf->__PVT__alu_op1_exe = (((QData)((IData)(
                                                           vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xdU])) 
                                           << 0x25U) 
                                          | (((QData)((IData)(
                                                              vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xcU])) 
                                              << 5U) 
                                             | ((QData)((IData)(
                                                                vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xbU])) 
                                                >> 0x1bU)));
        }
    } else {
        vlSelf->__PVT__alu_op1_exe = (((QData)((IData)(
                                                       vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[8U])) 
                                       << 0x34U) | 
                                      (((QData)((IData)(
                                                        vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[7U])) 
                                        << 0x14U) | 
                                       ((QData)((IData)(
                                                        vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[6U])) 
                                        >> 0xcU)));
    }
    vlSelf->__PVT__lsu_inst__DOT__st_bsel = ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_alignment_unit__DOT__wsel_temp) 
                                             & (- (IData)(
                                                          (1U 
                                                           & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                                              >> 0x1dU)))));
    vlSelf->__PVT__lsu_inst__DOT__fwd_bsel = (0xffU 
                                              & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__fwd_bsel_comp) 
                                                 | (((- (IData)(
                                                                (((0x1fffffffffffffffULL 
                                                                   & (((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [0U][4U])) 
                                                                       << 0x31U) 
                                                                      | (((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [0U][3U])) 
                                                                          << 0x11U) 
                                                                         | ((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [0U][2U])) 
                                                                            >> 0xfU)))) 
                                                                  == 
                                                                  (vlSelf->__PVT__mem_addr 
                                                                   >> 3U)) 
                                                                 & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                 [0U][0U]))) 
                                                     & ((vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                         [0U][0U] 
                                                         << 0x1cU) 
                                                        | (vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                           [0U][0U] 
                                                           >> 4U))) 
                                                    | (((- (IData)(
                                                                   (((0x1fffffffffffffffULL 
                                                                      & (((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [1U][4U])) 
                                                                          << 0x31U) 
                                                                         | (((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [1U][3U])) 
                                                                             << 0x11U) 
                                                                            | ((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [1U][2U])) 
                                                                               >> 0xfU)))) 
                                                                     == 
                                                                     (vlSelf->__PVT__mem_addr 
                                                                      >> 3U)) 
                                                                    & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                    [1U][0U]))) 
                                                        & ((vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                            [1U][0U] 
                                                            << 0x1cU) 
                                                           | (vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                              [1U][0U] 
                                                              >> 4U))) 
                                                       | (((- (IData)(
                                                                      (((0x1fffffffffffffffULL 
                                                                         & (((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [2U][4U])) 
                                                                             << 0x31U) 
                                                                            | (((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [2U][3U])) 
                                                                                << 0x11U) 
                                                                               | ((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [2U][2U])) 
                                                                                >> 0xfU)))) 
                                                                        == 
                                                                        (vlSelf->__PVT__mem_addr 
                                                                         >> 3U)) 
                                                                       & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                       [2U][0U]))) 
                                                           & ((vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                               [2U][0U] 
                                                               << 0x1cU) 
                                                              | (vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                 [2U][0U] 
                                                                 >> 4U))) 
                                                          | (((- (IData)(
                                                                         (((0x1fffffffffffffffULL 
                                                                            & (((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [3U][4U])) 
                                                                                << 0x31U) 
                                                                               | (((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [3U][3U])) 
                                                                                << 0x11U) 
                                                                                | ((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [3U][2U])) 
                                                                                >> 0xfU)))) 
                                                                           == 
                                                                           (vlSelf->__PVT__mem_addr 
                                                                            >> 3U)) 
                                                                          & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                          [3U][0U]))) 
                                                              & ((vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                  [3U][0U] 
                                                                  << 0x1cU) 
                                                                 | (vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                    [3U][0U] 
                                                                    >> 4U))) 
                                                             | (((- (IData)(
                                                                            (((0x1fffffffffffffffULL 
                                                                               & (((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [4U][4U])) 
                                                                                << 0x31U) 
                                                                                | (((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [4U][3U])) 
                                                                                << 0x11U) 
                                                                                | ((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [4U][2U])) 
                                                                                >> 0xfU)))) 
                                                                              == 
                                                                              (vlSelf->__PVT__mem_addr 
                                                                               >> 3U)) 
                                                                             & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                             [4U][0U]))) 
                                                                 & ((vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                     [4U][0U] 
                                                                     << 0x1cU) 
                                                                    | (vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                       [4U][0U] 
                                                                       >> 4U))) 
                                                                | (((- (IData)(
                                                                               (((0x1fffffffffffffffULL 
                                                                                & (((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [5U][4U])) 
                                                                                << 0x31U) 
                                                                                | (((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [5U][3U])) 
                                                                                << 0x11U) 
                                                                                | ((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [5U][2U])) 
                                                                                >> 0xfU)))) 
                                                                                == 
                                                                                (vlSelf->__PVT__mem_addr 
                                                                                >> 3U)) 
                                                                                & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [5U][0U]))) 
                                                                    & ((vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                        [5U][0U] 
                                                                        << 0x1cU) 
                                                                       | (vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                          [5U][0U] 
                                                                          >> 4U))) 
                                                                   | (((- (IData)(
                                                                                (((0x1fffffffffffffffULL 
                                                                                & (((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [6U][4U])) 
                                                                                << 0x31U) 
                                                                                | (((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [6U][3U])) 
                                                                                << 0x11U) 
                                                                                | ((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [6U][2U])) 
                                                                                >> 0xfU)))) 
                                                                                == 
                                                                                (vlSelf->__PVT__mem_addr 
                                                                                >> 3U)) 
                                                                                & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [6U][0U]))) 
                                                                       & ((vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                           [6U][0U] 
                                                                           << 0x1cU) 
                                                                          | (vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                             [6U][0U] 
                                                                             >> 4U))) 
                                                                      | ((- (IData)(
                                                                                (((0x1fffffffffffffffULL 
                                                                                & (((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [7U][4U])) 
                                                                                << 0x31U) 
                                                                                | (((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [7U][3U])) 
                                                                                << 0x11U) 
                                                                                | ((QData)((IData)(
                                                                                vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [7U][2U])) 
                                                                                >> 0xfU)))) 
                                                                                == 
                                                                                (vlSelf->__PVT__mem_addr 
                                                                                >> 3U)) 
                                                                                & vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                                [7U][0U]))) 
                                                                         & ((vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                             [7U][0U] 
                                                                             << 0x1cU) 
                                                                            | (vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                                                               [7U][0U] 
                                                                               >> 4U))))))))))));
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67e3ef6__0 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_addr_match
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(1U)))];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67dce87__0 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_addr_match
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(2U)))];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha68b5c81__0 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_addr_match
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(3U)))];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha6a64010__0 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_addr_match
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(4U)))];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha6a657ff__0 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_addr_match
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(5U)))];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67de00e__0 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_addr_match
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(6U)))];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha68be8d7__0 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_addr_match
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comp_tail_ptr) 
                - (IData)(7U)))];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8ed05__0 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_addr_match
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(1U)))];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8dd12__0 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_addr_match
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(2U)))];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db9b35c__0 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_addr_match
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(3U)))];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8d85e5b7__0 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_addr_match
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(4U)))];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8d85543a__0 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_addr_match
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(5U)))];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8858d__0 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_addr_match
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(6U)))];
    vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db97de2__0 
        = vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_addr_match
        [(7U & ((IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_tail_ptr) 
                - (IData)(7U)))];
    if (vlSelf->__PVT__jalr_exe) {
        if (vlSelf->__PVT__jalr_exe) {
            vlSelf->__PVT__jump_base_pc_exe = (((QData)((IData)(
                                                                vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[8U])) 
                                                << 0x34U) 
                                               | (((QData)((IData)(
                                                                   vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[7U])) 
                                                   << 0x14U) 
                                                  | ((QData)((IData)(
                                                                     vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[6U])) 
                                                     >> 0xcU)));
        }
    } else {
        vlSelf->__PVT__jump_base_pc_exe = (((QData)((IData)(
                                                            vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xdU])) 
                                            << 0x25U) 
                                           | (((QData)((IData)(
                                                               vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xcU])) 
                                               << 5U) 
                                              | ((QData)((IData)(
                                                                 vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[0xbU])) 
                                                 >> 0x1bU)));
    }
    vlSelf->__PVT__alu_inst__DOT__zip_o = 0U;
    vlSelf->__PVT__alu_inst__DOT__zip_o = ((0xfffffff8U 
                                            & vlSelf->__PVT__alu_inst__DOT__zip_o) 
                                           | ((4U & 
                                               ((IData)(
                                                        (vlSelf->__PVT__alu_op1_exe 
                                                         >> 1U)) 
                                                << 2U)) 
                                              | ((2U 
                                                  & ((IData)(
                                                             (vlSelf->__PVT__alu_op1_exe 
                                                              >> 0x10U)) 
                                                     << 1U)) 
                                                 | (1U 
                                                    & (IData)(vlSelf->__PVT__alu_op1_exe)))));
    vlSelf->__PVT__alu_inst__DOT__zip_o = ((0xffffffc7U 
                                            & vlSelf->__PVT__alu_inst__DOT__zip_o) 
                                           | ((0x20U 
                                               & ((IData)(
                                                          (vlSelf->__PVT__alu_op1_exe 
                                                           >> 0x12U)) 
                                                  << 5U)) 
                                              | ((0x10U 
                                                  & ((IData)(
                                                             (vlSelf->__PVT__alu_op1_exe 
                                                              >> 2U)) 
                                                     << 4U)) 
                                                 | (8U 
                                                    & ((IData)(
                                                               (vlSelf->__PVT__alu_op1_exe 
                                                                >> 0x11U)) 
                                                       << 3U)))));
    vlSelf->__PVT__alu_inst__DOT__zip_o = ((0xfffffe3fU 
                                            & vlSelf->__PVT__alu_inst__DOT__zip_o) 
                                           | ((0x100U 
                                               & ((IData)(
                                                          (vlSelf->__PVT__alu_op1_exe 
                                                           >> 4U)) 
                                                  << 8U)) 
                                              | ((0x80U 
                                                  & ((IData)(
                                                             (vlSelf->__PVT__alu_op1_exe 
                                                              >> 0x13U)) 
                                                     << 7U)) 
                                                 | (0x40U 
                                                    & ((IData)(
                                                               (vlSelf->__PVT__alu_op1_exe 
                                                                >> 3U)) 
                                                       << 6U)))));
    vlSelf->__PVT__alu_inst__DOT__zip_o = ((0xfffff1ffU 
                                            & vlSelf->__PVT__alu_inst__DOT__zip_o) 
                                           | ((0x800U 
                                               & ((IData)(
                                                          (vlSelf->__PVT__alu_op1_exe 
                                                           >> 0x15U)) 
                                                  << 0xbU)) 
                                              | ((0x400U 
                                                  & ((IData)(
                                                             (vlSelf->__PVT__alu_op1_exe 
                                                              >> 5U)) 
                                                     << 0xaU)) 
                                                 | (0x200U 
                                                    & ((IData)(
                                                               (vlSelf->__PVT__alu_op1_exe 
                                                                >> 0x14U)) 
                                                       << 9U)))));
    vlSelf->__PVT__alu_inst__DOT__zip_o = ((0xffff8fffU 
                                            & vlSelf->__PVT__alu_inst__DOT__zip_o) 
                                           | ((0x4000U 
                                               & ((IData)(
                                                          (vlSelf->__PVT__alu_op1_exe 
                                                           >> 7U)) 
                                                  << 0xeU)) 
                                              | ((0x2000U 
                                                  & ((IData)(
                                                             (vlSelf->__PVT__alu_op1_exe 
                                                              >> 0x16U)) 
                                                     << 0xdU)) 
                                                 | (0x1000U 
                                                    & ((IData)(
                                                               (vlSelf->__PVT__alu_op1_exe 
                                                                >> 6U)) 
                                                       << 0xcU)))));
    vlSelf->__PVT__alu_inst__DOT__zip_o = ((0xfffc7fffU 
                                            & vlSelf->__PVT__alu_inst__DOT__zip_o) 
                                           | ((0x20000U 
                                               & ((IData)(
                                                          (vlSelf->__PVT__alu_op1_exe 
                                                           >> 0x18U)) 
                                                  << 0x11U)) 
                                              | ((0x10000U 
                                                  & ((IData)(
                                                             (vlSelf->__PVT__alu_op1_exe 
                                                              >> 8U)) 
                                                     << 0x10U)) 
                                                 | (0x8000U 
                                                    & ((IData)(
                                                               (vlSelf->__PVT__alu_op1_exe 
                                                                >> 0x17U)) 
                                                       << 0xfU)))));
    vlSelf->__PVT__alu_inst__DOT__zip_o = ((0xffe3ffffU 
                                            & vlSelf->__PVT__alu_inst__DOT__zip_o) 
                                           | ((0x100000U 
                                               & ((IData)(
                                                          (vlSelf->__PVT__alu_op1_exe 
                                                           >> 0xaU)) 
                                                  << 0x14U)) 
                                              | ((0x80000U 
                                                  & ((IData)(
                                                             (vlSelf->__PVT__alu_op1_exe 
                                                              >> 0x19U)) 
                                                     << 0x13U)) 
                                                 | (0x40000U 
                                                    & ((IData)(
                                                               (vlSelf->__PVT__alu_op1_exe 
                                                                >> 9U)) 
                                                       << 0x12U)))));
    vlSelf->__PVT__alu_inst__DOT__zip_o = ((0xff1fffffU 
                                            & vlSelf->__PVT__alu_inst__DOT__zip_o) 
                                           | ((0x800000U 
                                               & ((IData)(
                                                          (vlSelf->__PVT__alu_op1_exe 
                                                           >> 0x1bU)) 
                                                  << 0x17U)) 
                                              | ((0x400000U 
                                                  & ((IData)(
                                                             (vlSelf->__PVT__alu_op1_exe 
                                                              >> 0xbU)) 
                                                     << 0x16U)) 
                                                 | (0x200000U 
                                                    & ((IData)(
                                                               (vlSelf->__PVT__alu_op1_exe 
                                                                >> 0x1aU)) 
                                                       << 0x15U)))));
    vlSelf->__PVT__alu_inst__DOT__zip_o = ((0xf8ffffffU 
                                            & vlSelf->__PVT__alu_inst__DOT__zip_o) 
                                           | ((0x4000000U 
                                               & ((IData)(
                                                          (vlSelf->__PVT__alu_op1_exe 
                                                           >> 0xdU)) 
                                                  << 0x1aU)) 
                                              | ((0x2000000U 
                                                  & ((IData)(
                                                             (vlSelf->__PVT__alu_op1_exe 
                                                              >> 0x1cU)) 
                                                     << 0x19U)) 
                                                 | (0x1000000U 
                                                    & ((IData)(
                                                               (vlSelf->__PVT__alu_op1_exe 
                                                                >> 0xcU)) 
                                                       << 0x18U)))));
    vlSelf->__PVT__alu_inst__DOT__zip_o = ((0xc7ffffffU 
                                            & vlSelf->__PVT__alu_inst__DOT__zip_o) 
                                           | ((0x20000000U 
                                               & ((IData)(
                                                          (vlSelf->__PVT__alu_op1_exe 
                                                           >> 0x1eU)) 
                                                  << 0x1dU)) 
                                              | ((0x10000000U 
                                                  & ((IData)(
                                                             (vlSelf->__PVT__alu_op1_exe 
                                                              >> 0xeU)) 
                                                     << 0x1cU)) 
                                                 | (0x8000000U 
                                                    & ((IData)(
                                                               (vlSelf->__PVT__alu_op1_exe 
                                                                >> 0x1dU)) 
                                                       << 0x1bU)))));
    vlSelf->__PVT__alu_inst__DOT__zip_o = ((0x3fffffffU 
                                            & vlSelf->__PVT__alu_inst__DOT__zip_o) 
                                           | (((IData)(
                                                       (vlSelf->__PVT__alu_op1_exe 
                                                        >> 0x1fU)) 
                                               << 0x1fU) 
                                              | (0x40000000U 
                                                 & ((IData)(
                                                            (vlSelf->__PVT__alu_op1_exe 
                                                             >> 0xfU)) 
                                                    << 0x1eU))));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = 0U;
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xfffffffeU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (1U 
                                                & (IData)(vlSelf->__PVT__alu_op1_exe)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xfffeffffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x10000U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 1U)) 
                                                   << 0x10U)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xfffffffdU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (2U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 2U)) 
                                                   << 1U)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xfffdffffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x20000U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 3U)) 
                                                   << 0x11U)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xfffffffbU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (4U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 4U)) 
                                                   << 2U)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xfffbffffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x40000U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 5U)) 
                                                   << 0x12U)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xfffffff7U 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (8U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 6U)) 
                                                   << 3U)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xfff7ffffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x80000U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 7U)) 
                                                   << 0x13U)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xffffffefU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x10U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 8U)) 
                                                   << 4U)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xffefffffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x100000U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 9U)) 
                                                   << 0x14U)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xffffffdfU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x20U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0xaU)) 
                                                   << 5U)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xffdfffffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x200000U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0xbU)) 
                                                   << 0x15U)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xffffffbfU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x40U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0xcU)) 
                                                   << 6U)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xffbfffffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x400000U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0xdU)) 
                                                   << 0x16U)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xffffff7fU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x80U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0xeU)) 
                                                   << 7U)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xff7fffffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x800000U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0xfU)) 
                                                   << 0x17U)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xfffffeffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x100U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0x10U)) 
                                                   << 8U)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xfeffffffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x1000000U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0x11U)) 
                                                   << 0x18U)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xfffffdffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x200U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0x12U)) 
                                                   << 9U)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xfdffffffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x2000000U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0x13U)) 
                                                   << 0x19U)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xfffffbffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x400U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0x14U)) 
                                                   << 0xaU)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xfbffffffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x4000000U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0x15U)) 
                                                   << 0x1aU)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xfffff7ffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x800U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0x16U)) 
                                                   << 0xbU)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xf7ffffffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x8000000U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0x17U)) 
                                                   << 0x1bU)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xffffefffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x1000U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0x18U)) 
                                                   << 0xcU)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xefffffffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x10000000U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0x19U)) 
                                                   << 0x1cU)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xffffdfffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x2000U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0x1aU)) 
                                                   << 0xdU)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xdfffffffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x20000000U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0x1bU)) 
                                                   << 0x1dU)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xffffbfffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x4000U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0x1cU)) 
                                                   << 0xeU)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xbfffffffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x40000000U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0x1dU)) 
                                                   << 0x1eU)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0xffff7fffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | (0x8000U 
                                                & ((IData)(
                                                           (vlSelf->__PVT__alu_op1_exe 
                                                            >> 0x1eU)) 
                                                   << 0xfU)));
    vlSelf->__PVT__alu_inst__DOT__unzip_o = ((0x7fffffffU 
                                              & vlSelf->__PVT__alu_inst__DOT__unzip_o) 
                                             | ((IData)(
                                                        (vlSelf->__PVT__alu_op1_exe 
                                                         >> 0x1fU)) 
                                                << 0x1fU));
    vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product = 0ULL;
    if ((1U & (IData)(vlSelf->__PVT__alu_op2_exe))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ (QData)((IData)(vlSelf->__PVT__alu_op1_exe)));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 1U)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 1U));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 2U)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 2U));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 3U)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 3U));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 4U)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 4U));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 5U)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 5U));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 6U)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 6U));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 7U)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 7U));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 8U)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 8U));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 9U)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 9U));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0xaU)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0xaU));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0xbU)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0xbU));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0xcU)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0xcU));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0xdU)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0xdU));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0xeU)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0xeU));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0xfU)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0xfU));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0x10U)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0x10U));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0x11U)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0x11U));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0x12U)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0x12U));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0x13U)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0x13U));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0x14U)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0x14U));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0x15U)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0x15U));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0x16U)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0x16U));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0x17U)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0x17U));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0x18U)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0x18U));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0x19U)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0x19U));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0x1aU)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0x1aU));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0x1bU)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0x1bU));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0x1cU)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0x1cU));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0x1dU)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0x1dU));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0x1eU)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0x1eU));
    }
    if ((1U & (IData)((vlSelf->__PVT__alu_op2_exe >> 0x1fU)))) {
        vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
            = (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
               ^ VL_SHIFTL_QQI(64,64,32, (QData)((IData)(vlSelf->__PVT__alu_op1_exe)), 0x1fU));
    }
    vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__result = 0U;
    vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index 
        = (0xfU & (IData)(vlSelf->__PVT__alu_op2_exe));
    if ((8U > (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index))) {
        vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__result 
            = ((0xfffffff0U & vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__result) 
               | (0xfU & (IData)((vlSelf->__PVT__alu_op1_exe 
                                  >> (0x1fU & VL_SHIFTL_III(5,32,32, (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index), 2U))))));
    }
    vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index 
        = (0xfU & (IData)((vlSelf->__PVT__alu_op2_exe 
                           >> 4U)));
    if ((8U > (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index))) {
        vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__result 
            = ((0xffffff0fU & vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__result) 
               | (0xf0U & ((IData)((vlSelf->__PVT__alu_op1_exe 
                                    >> (0x1fU & VL_SHIFTL_III(5,32,32, (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index), 2U)))) 
                           << 4U)));
    }
    vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index 
        = (0xfU & (IData)((vlSelf->__PVT__alu_op2_exe 
                           >> 8U)));
    if ((8U > (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index))) {
        vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__result 
            = ((0xfffff0ffU & vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__result) 
               | (0xf00U & ((IData)((vlSelf->__PVT__alu_op1_exe 
                                     >> (0x1fU & VL_SHIFTL_III(5,32,32, (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index), 2U)))) 
                            << 8U)));
    }
    vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index 
        = (0xfU & (IData)((vlSelf->__PVT__alu_op2_exe 
                           >> 0xcU)));
    if ((8U > (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index))) {
        vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__result 
            = ((0xffff0fffU & vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__result) 
               | (0xf000U & ((IData)((vlSelf->__PVT__alu_op1_exe 
                                      >> (0x1fU & VL_SHIFTL_III(5,32,32, (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index), 2U)))) 
                             << 0xcU)));
    }
    vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index 
        = (0xfU & (IData)((vlSelf->__PVT__alu_op2_exe 
                           >> 0x10U)));
    if ((8U > (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index))) {
        vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__result 
            = ((0xfff0ffffU & vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__result) 
               | (0xf0000U & ((IData)((vlSelf->__PVT__alu_op1_exe 
                                       >> (0x1fU & 
                                           VL_SHIFTL_III(5,32,32, (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index), 2U)))) 
                              << 0x10U)));
    }
    vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index 
        = (0xfU & (IData)((vlSelf->__PVT__alu_op2_exe 
                           >> 0x14U)));
    if ((8U > (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index))) {
        vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__result 
            = ((0xff0fffffU & vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__result) 
               | (0xf00000U & ((IData)((vlSelf->__PVT__alu_op1_exe 
                                        >> (0x1fU & 
                                            VL_SHIFTL_III(5,32,32, (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index), 2U)))) 
                               << 0x14U)));
    }
    vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index 
        = (0xfU & (IData)((vlSelf->__PVT__alu_op2_exe 
                           >> 0x18U)));
    if ((8U > (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index))) {
        vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__result 
            = ((0xf0ffffffU & vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__result) 
               | (0xf000000U & ((IData)((vlSelf->__PVT__alu_op1_exe 
                                         >> (0x1fU 
                                             & VL_SHIFTL_III(5,32,32, (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index), 2U)))) 
                                << 0x18U)));
    }
    vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index 
        = (0xfU & (IData)((vlSelf->__PVT__alu_op2_exe 
                           >> 0x1cU)));
    if ((8U > (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index))) {
        vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__result 
            = ((0xfffffffU & vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__result) 
               | ((IData)((vlSelf->__PVT__alu_op1_exe 
                           >> (0x1fU & VL_SHIFTL_III(5,32,32, (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__index), 2U)))) 
                  << 0x1cU));
    }
    vlSelf->__PVT__alu_inst__DOT__xperm4_o = vlSelf->__PVT__alu_inst__DOT__u_xperm4__DOT__result;
    vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__result = 0U;
    vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__index 
        = (0xffU & (IData)(vlSelf->__PVT__alu_op2_exe));
    if ((4U > (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__index))) {
        vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__result 
            = ((0xffffff00U & vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__result) 
               | (0xffU & (IData)((vlSelf->__PVT__alu_op1_exe 
                                   >> (0x1fU & VL_SHIFTL_III(5,32,32, (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__index), 3U))))));
    }
    vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__index 
        = (0xffU & (IData)((vlSelf->__PVT__alu_op2_exe 
                            >> 8U)));
    if ((4U > (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__index))) {
        vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__result 
            = ((0xffff00ffU & vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__result) 
               | (0xff00U & ((IData)((vlSelf->__PVT__alu_op1_exe 
                                      >> (0x1fU & VL_SHIFTL_III(5,32,32, (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__index), 3U)))) 
                             << 8U)));
    }
    vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__index 
        = (0xffU & (IData)((vlSelf->__PVT__alu_op2_exe 
                            >> 0x10U)));
    if ((4U > (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__index))) {
        vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__result 
            = ((0xff00ffffU & vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__result) 
               | (0xff0000U & ((IData)((vlSelf->__PVT__alu_op1_exe 
                                        >> (0x1fU & 
                                            VL_SHIFTL_III(5,32,32, (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__index), 3U)))) 
                               << 0x10U)));
    }
    vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__index 
        = (0xffU & (IData)((vlSelf->__PVT__alu_op2_exe 
                            >> 0x18U)));
    if ((4U > (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__index))) {
        vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__result 
            = ((0xffffffU & vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__result) 
               | ((IData)((vlSelf->__PVT__alu_op1_exe 
                           >> (0x1fU & VL_SHIFTL_III(5,32,32, (IData)(vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__index), 3U)))) 
                  << 0x18U));
    }
    vlSelf->__PVT__alu_inst__DOT__xperm8_o = vlSelf->__PVT__alu_inst__DOT__u_xperm8__DOT__result;
    vlSelf->__PVT__alu_inst__DOT__brev8_o = ((([&]() {
                    vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__0__b 
                        = (0xffU & (IData)((vlSelf->__PVT__alu_op1_exe 
                                            >> 0x18U)));
                    vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__0__Vfuncout 
                        = ((0xf8U & (IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__0__Vfuncout)) 
                           | ((4U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__0__b) 
                                     >> 3U)) | ((2U 
                                                 & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__0__b) 
                                                    >> 5U)) 
                                                | (1U 
                                                   & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__0__b) 
                                                      >> 7U)))));
                    vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__0__Vfuncout 
                        = ((0xc7U & (IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__0__Vfuncout)) 
                           | ((0x20U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__0__b) 
                                        << 3U)) | (
                                                   (0x10U 
                                                    & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__0__b) 
                                                       << 1U)) 
                                                   | (8U 
                                                      & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__0__b) 
                                                         >> 1U)))));
                    vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__0__Vfuncout 
                        = ((0x3fU & (IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__0__Vfuncout)) 
                           | ((0x80U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__0__b) 
                                        << 7U)) | (0x40U 
                                                   & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__0__b) 
                                                      << 5U))));
                }(), (IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__0__Vfuncout)) 
                                              << 0x18U) 
                                             | ((([&]() {
                        vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__1__b 
                            = (0xffU & (IData)((vlSelf->__PVT__alu_op1_exe 
                                                >> 0x10U)));
                        vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__1__Vfuncout 
                            = ((0xf8U & (IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__1__Vfuncout)) 
                               | ((4U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__1__b) 
                                         >> 3U)) | 
                                  ((2U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__1__b) 
                                          >> 5U)) | 
                                   (1U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__1__b) 
                                          >> 7U)))));
                        vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__1__Vfuncout 
                            = ((0xc7U & (IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__1__Vfuncout)) 
                               | ((0x20U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__1__b) 
                                            << 3U)) 
                                  | ((0x10U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__1__b) 
                                               << 1U)) 
                                     | (8U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__1__b) 
                                              >> 1U)))));
                        vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__1__Vfuncout 
                            = ((0x3fU & (IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__1__Vfuncout)) 
                               | ((0x80U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__1__b) 
                                            << 7U)) 
                                  | (0x40U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__1__b) 
                                              << 5U))));
                    }(), (IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__1__Vfuncout)) 
                                                 << 0x10U) 
                                                | ((([&]() {
                            vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__2__b 
                                = (0xffU & (IData)(
                                                   (vlSelf->__PVT__alu_op1_exe 
                                                    >> 8U)));
                            vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__2__Vfuncout 
                                = ((0xf8U & (IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__2__Vfuncout)) 
                                   | ((4U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__2__b) 
                                             >> 3U)) 
                                      | ((2U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__2__b) 
                                                >> 5U)) 
                                         | (1U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__2__b) 
                                                  >> 7U)))));
                            vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__2__Vfuncout 
                                = ((0xc7U & (IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__2__Vfuncout)) 
                                   | ((0x20U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__2__b) 
                                                << 3U)) 
                                      | ((0x10U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__2__b) 
                                                   << 1U)) 
                                         | (8U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__2__b) 
                                                  >> 1U)))));
                            vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__2__Vfuncout 
                                = ((0x3fU & (IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__2__Vfuncout)) 
                                   | ((0x80U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__2__b) 
                                                << 7U)) 
                                      | (0x40U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__2__b) 
                                                  << 5U))));
                        }(), (IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__2__Vfuncout)) 
                                                    << 8U) 
                                                   | ([&]() {
                        vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__3__b 
                            = (0xffU & (IData)(vlSelf->__PVT__alu_op1_exe));
                        vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__3__Vfuncout 
                            = ((0xf8U & (IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__3__Vfuncout)) 
                               | ((4U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__3__b) 
                                         >> 3U)) | 
                                  ((2U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__3__b) 
                                          >> 5U)) | 
                                   (1U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__3__b) 
                                          >> 7U)))));
                        vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__3__Vfuncout 
                            = ((0xc7U & (IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__3__Vfuncout)) 
                               | ((0x20U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__3__b) 
                                            << 3U)) 
                                  | ((0x10U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__3__b) 
                                               << 1U)) 
                                     | (8U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__3__b) 
                                              >> 1U)))));
                        vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__3__Vfuncout 
                            = ((0x3fU & (IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__3__Vfuncout)) 
                               | ((0x80U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__3__b) 
                                            << 7U)) 
                                  | (0x40U & ((IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__3__b) 
                                              << 5U))));
                        vlSelf->__PVT__alu_inst__DOT__u_brev8__DOT__reverse8__Vstatic__j = 8U;
                    }(), (IData)(vlSelf->__Vfunc_alu_inst__DOT__u_brev8__DOT__reverse8__3__Vfuncout)))));
    vlSelf->__PVT__lsu_inst__DOT__st_fwd_data = (((QData)((IData)(
                                                                  (0xffU 
                                                                   & ((0x80U 
                                                                       & (IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__fwd_bsel_comp))
                                                                       ? 
                                                                      (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67e3ef6__0) 
                                                                        & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[0U] 
                                                                           >> 0xbU))
                                                                        ? 
                                                                       ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[2U] 
                                                                         << 0x1cU) 
                                                                        | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[2U] 
                                                                           >> 4U))
                                                                        : 
                                                                       (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67dce87__0) 
                                                                         & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[0U] 
                                                                            >> 0xbU))
                                                                         ? 
                                                                        ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[2U] 
                                                                          << 0x1cU) 
                                                                         | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[2U] 
                                                                            >> 4U))
                                                                         : 
                                                                        (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha68b5c81__0) 
                                                                          & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[0U] 
                                                                             >> 0xbU))
                                                                          ? 
                                                                         ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[2U] 
                                                                           << 0x1cU) 
                                                                          | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[2U] 
                                                                             >> 4U))
                                                                          : 
                                                                         (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha6a64010__0) 
                                                                           & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[0U] 
                                                                              >> 0xbU))
                                                                           ? 
                                                                          ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[2U] 
                                                                            << 0x1cU) 
                                                                           | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[2U] 
                                                                              >> 4U))
                                                                           : 
                                                                          (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha6a657ff__0) 
                                                                            & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[0U] 
                                                                               >> 0xbU))
                                                                            ? 
                                                                           ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[2U] 
                                                                             << 0x1cU) 
                                                                            | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[2U] 
                                                                               >> 4U))
                                                                            : 
                                                                           (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67de00e__0) 
                                                                             & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[0U] 
                                                                                >> 0xbU))
                                                                             ? 
                                                                            ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[2U] 
                                                                              << 0x1cU) 
                                                                             | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[2U] 
                                                                                >> 4U))
                                                                             : 
                                                                            (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha68be8d7__0) 
                                                                              & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[0U] 
                                                                                >> 0xbU))
                                                                              ? 
                                                                             ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[2U] 
                                                                               << 0x1cU) 
                                                                              | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[2U] 
                                                                                >> 4U))
                                                                              : 
                                                                             ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h4fa4d658__0[2U] 
                                                                               << 0x1cU) 
                                                                              | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h4fa4d658__0[2U] 
                                                                                >> 4U)))))))))
                                                                       : 
                                                                      (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8ed05__0) 
                                                                        & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[0U] 
                                                                           >> 0xbU))
                                                                        ? 
                                                                       ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[2U] 
                                                                         << 0x1cU) 
                                                                        | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[2U] 
                                                                           >> 4U))
                                                                        : 
                                                                       (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8dd12__0) 
                                                                         & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[0U] 
                                                                            >> 0xbU))
                                                                         ? 
                                                                        ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[2U] 
                                                                          << 0x1cU) 
                                                                         | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[2U] 
                                                                            >> 4U))
                                                                         : 
                                                                        (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db9b35c__0) 
                                                                          & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[0U] 
                                                                             >> 0xbU))
                                                                          ? 
                                                                         ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[2U] 
                                                                           << 0x1cU) 
                                                                          | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[2U] 
                                                                             >> 4U))
                                                                          : 
                                                                         (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8d85e5b7__0) 
                                                                           & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[0U] 
                                                                              >> 0xbU))
                                                                           ? 
                                                                          ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[2U] 
                                                                            << 0x1cU) 
                                                                           | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[2U] 
                                                                              >> 4U))
                                                                           : 
                                                                          (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8d85543a__0) 
                                                                            & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[0U] 
                                                                               >> 0xbU))
                                                                            ? 
                                                                           ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[2U] 
                                                                             << 0x1cU) 
                                                                            | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[2U] 
                                                                               >> 4U))
                                                                            : 
                                                                           (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8858d__0) 
                                                                             & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[0U] 
                                                                                >> 0xbU))
                                                                             ? 
                                                                            ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[2U] 
                                                                              << 0x1cU) 
                                                                             | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[2U] 
                                                                                >> 4U))
                                                                             : 
                                                                            (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db97de2__0) 
                                                                              & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[0U] 
                                                                                >> 0xbU))
                                                                              ? 
                                                                             ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[2U] 
                                                                               << 0x1cU) 
                                                                              | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[2U] 
                                                                                >> 4U))
                                                                              : 
                                                                             ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_hc0bc03f1__0[2U] 
                                                                               << 0x1cU) 
                                                                              | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_hc0bc03f1__0[2U] 
                                                                                >> 4U))))))))))))) 
                                                  << 0x38U) 
                                                 | (((QData)((IData)(
                                                                     (0xffU 
                                                                      & ((0x40U 
                                                                          & (IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__fwd_bsel_comp))
                                                                          ? 
                                                                         (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67e3ef6__0) 
                                                                           & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[0U] 
                                                                              >> 0xaU))
                                                                           ? 
                                                                          ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[2U] 
                                                                            << 4U) 
                                                                           | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[1U] 
                                                                              >> 0x1cU))
                                                                           : 
                                                                          (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67dce87__0) 
                                                                            & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[0U] 
                                                                               >> 0xaU))
                                                                            ? 
                                                                           ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[2U] 
                                                                             << 4U) 
                                                                            | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[1U] 
                                                                               >> 0x1cU))
                                                                            : 
                                                                           (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha68b5c81__0) 
                                                                             & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[0U] 
                                                                                >> 0xaU))
                                                                             ? 
                                                                            ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[2U] 
                                                                              << 4U) 
                                                                             | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[1U] 
                                                                                >> 0x1cU))
                                                                             : 
                                                                            (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha6a64010__0) 
                                                                              & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[0U] 
                                                                                >> 0xaU))
                                                                              ? 
                                                                             ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[2U] 
                                                                               << 4U) 
                                                                              | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[1U] 
                                                                                >> 0x1cU))
                                                                              : 
                                                                             (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha6a657ff__0) 
                                                                               & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[0U] 
                                                                                >> 0xaU))
                                                                               ? 
                                                                              ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[2U] 
                                                                                << 4U) 
                                                                               | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[1U] 
                                                                                >> 0x1cU))
                                                                               : 
                                                                              (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67de00e__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[0U] 
                                                                                >> 0xaU))
                                                                                ? 
                                                                               ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[2U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[1U] 
                                                                                >> 0x1cU))
                                                                                : 
                                                                               (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha68be8d7__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[0U] 
                                                                                >> 0xaU))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[2U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[1U] 
                                                                                >> 0x1cU))
                                                                                 : 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h4fa4d658__0[2U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h4fa4d658__0[1U] 
                                                                                >> 0x1cU)))))))))
                                                                          : 
                                                                         (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8ed05__0) 
                                                                           & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[0U] 
                                                                              >> 0xaU))
                                                                           ? 
                                                                          ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[2U] 
                                                                            << 4U) 
                                                                           | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[1U] 
                                                                              >> 0x1cU))
                                                                           : 
                                                                          (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8dd12__0) 
                                                                            & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[0U] 
                                                                               >> 0xaU))
                                                                            ? 
                                                                           ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[2U] 
                                                                             << 4U) 
                                                                            | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[1U] 
                                                                               >> 0x1cU))
                                                                            : 
                                                                           (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db9b35c__0) 
                                                                             & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[0U] 
                                                                                >> 0xaU))
                                                                             ? 
                                                                            ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[2U] 
                                                                              << 4U) 
                                                                             | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[1U] 
                                                                                >> 0x1cU))
                                                                             : 
                                                                            (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8d85e5b7__0) 
                                                                              & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[0U] 
                                                                                >> 0xaU))
                                                                              ? 
                                                                             ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[2U] 
                                                                               << 4U) 
                                                                              | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[1U] 
                                                                                >> 0x1cU))
                                                                              : 
                                                                             (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8d85543a__0) 
                                                                               & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[0U] 
                                                                                >> 0xaU))
                                                                               ? 
                                                                              ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[2U] 
                                                                                << 4U) 
                                                                               | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[1U] 
                                                                                >> 0x1cU))
                                                                               : 
                                                                              (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8858d__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[0U] 
                                                                                >> 0xaU))
                                                                                ? 
                                                                               ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[2U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[1U] 
                                                                                >> 0x1cU))
                                                                                : 
                                                                               (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db97de2__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[0U] 
                                                                                >> 0xaU))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[2U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[1U] 
                                                                                >> 0x1cU))
                                                                                 : 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_hc0bc03f1__0[2U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_hc0bc03f1__0[1U] 
                                                                                >> 0x1cU))))))))))))) 
                                                     << 0x30U) 
                                                    | (((QData)((IData)(
                                                                        (0xffU 
                                                                         & ((0x20U 
                                                                             & (IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__fwd_bsel_comp))
                                                                             ? 
                                                                            (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67e3ef6__0) 
                                                                              & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[0U] 
                                                                                >> 9U))
                                                                              ? 
                                                                             ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[1U] 
                                                                               << 0xcU) 
                                                                              | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[1U] 
                                                                                >> 0x14U))
                                                                              : 
                                                                             (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67dce87__0) 
                                                                               & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[0U] 
                                                                                >> 9U))
                                                                               ? 
                                                                              ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[1U] 
                                                                                << 0xcU) 
                                                                               | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[1U] 
                                                                                >> 0x14U))
                                                                               : 
                                                                              (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha68b5c81__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[0U] 
                                                                                >> 9U))
                                                                                ? 
                                                                               ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[1U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[1U] 
                                                                                >> 0x14U))
                                                                                : 
                                                                               (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha6a64010__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[0U] 
                                                                                >> 9U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[1U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[1U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha6a657ff__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[0U] 
                                                                                >> 9U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[1U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[1U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67de00e__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[0U] 
                                                                                >> 9U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[1U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[1U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha68be8d7__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[0U] 
                                                                                >> 9U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[1U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[1U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h4fa4d658__0[1U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h4fa4d658__0[1U] 
                                                                                >> 0x14U)))))))))
                                                                             : 
                                                                            (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8ed05__0) 
                                                                              & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[0U] 
                                                                                >> 9U))
                                                                              ? 
                                                                             ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[1U] 
                                                                               << 0xcU) 
                                                                              | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[1U] 
                                                                                >> 0x14U))
                                                                              : 
                                                                             (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8dd12__0) 
                                                                               & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[0U] 
                                                                                >> 9U))
                                                                               ? 
                                                                              ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[1U] 
                                                                                << 0xcU) 
                                                                               | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[1U] 
                                                                                >> 0x14U))
                                                                               : 
                                                                              (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db9b35c__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[0U] 
                                                                                >> 9U))
                                                                                ? 
                                                                               ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[1U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[1U] 
                                                                                >> 0x14U))
                                                                                : 
                                                                               (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8d85e5b7__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[0U] 
                                                                                >> 9U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[1U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[1U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8d85543a__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[0U] 
                                                                                >> 9U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[1U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[1U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8858d__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[0U] 
                                                                                >> 9U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[1U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[1U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db97de2__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[0U] 
                                                                                >> 9U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[1U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[1U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_hc0bc03f1__0[1U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_hc0bc03f1__0[1U] 
                                                                                >> 0x14U))))))))))))) 
                                                        << 0x28U) 
                                                       | (((QData)((IData)(
                                                                           (0xffU 
                                                                            & ((0x10U 
                                                                                & (IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__fwd_bsel_comp))
                                                                                ? 
                                                                               (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67e3ef6__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[0U] 
                                                                                >> 8U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[1U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[1U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67dce87__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[0U] 
                                                                                >> 8U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[1U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[1U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha68b5c81__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[0U] 
                                                                                >> 8U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[1U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[1U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha6a64010__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[0U] 
                                                                                >> 8U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[1U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[1U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha6a657ff__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[0U] 
                                                                                >> 8U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[1U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[1U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67de00e__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[0U] 
                                                                                >> 8U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[1U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[1U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha68be8d7__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[0U] 
                                                                                >> 8U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[1U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[1U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h4fa4d658__0[1U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h4fa4d658__0[1U] 
                                                                                >> 0xcU)))))))))
                                                                                : 
                                                                               (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8ed05__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[0U] 
                                                                                >> 8U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[1U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[1U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8dd12__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[0U] 
                                                                                >> 8U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[1U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[1U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db9b35c__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[0U] 
                                                                                >> 8U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[1U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[1U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8d85e5b7__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[0U] 
                                                                                >> 8U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[1U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[1U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8d85543a__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[0U] 
                                                                                >> 8U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[1U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[1U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8858d__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[0U] 
                                                                                >> 8U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[1U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[1U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db97de2__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[0U] 
                                                                                >> 8U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[1U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[1U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_hc0bc03f1__0[1U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_hc0bc03f1__0[1U] 
                                                                                >> 0xcU))))))))))))) 
                                                           << 0x20U) 
                                                          | (QData)((IData)(
                                                                            ((((8U 
                                                                                & (IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__fwd_bsel_comp))
                                                                                ? 
                                                                               (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67e3ef6__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[0U] 
                                                                                >> 7U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[1U] 
                                                                                << 0x1cU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[1U] 
                                                                                >> 4U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67dce87__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[0U] 
                                                                                >> 7U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[1U] 
                                                                                << 0x1cU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[1U] 
                                                                                >> 4U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha68b5c81__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[0U] 
                                                                                >> 7U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[1U] 
                                                                                << 0x1cU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[1U] 
                                                                                >> 4U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha6a64010__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[0U] 
                                                                                >> 7U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[1U] 
                                                                                << 0x1cU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[1U] 
                                                                                >> 4U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha6a657ff__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[0U] 
                                                                                >> 7U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[1U] 
                                                                                << 0x1cU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[1U] 
                                                                                >> 4U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67de00e__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[0U] 
                                                                                >> 7U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[1U] 
                                                                                << 0x1cU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[1U] 
                                                                                >> 4U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha68be8d7__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[0U] 
                                                                                >> 7U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[1U] 
                                                                                << 0x1cU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[1U] 
                                                                                >> 4U))
                                                                                 : 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h4fa4d658__0[1U] 
                                                                                << 0x1cU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h4fa4d658__0[1U] 
                                                                                >> 4U)))))))))
                                                                                : 
                                                                               (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8ed05__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[0U] 
                                                                                >> 7U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[1U] 
                                                                                << 0x1cU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[1U] 
                                                                                >> 4U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8dd12__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[0U] 
                                                                                >> 7U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[1U] 
                                                                                << 0x1cU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[1U] 
                                                                                >> 4U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db9b35c__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[0U] 
                                                                                >> 7U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[1U] 
                                                                                << 0x1cU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[1U] 
                                                                                >> 4U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8d85e5b7__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[0U] 
                                                                                >> 7U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[1U] 
                                                                                << 0x1cU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[1U] 
                                                                                >> 4U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8d85543a__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[0U] 
                                                                                >> 7U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[1U] 
                                                                                << 0x1cU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[1U] 
                                                                                >> 4U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8858d__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[0U] 
                                                                                >> 7U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[1U] 
                                                                                << 0x1cU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[1U] 
                                                                                >> 4U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db97de2__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[0U] 
                                                                                >> 7U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[1U] 
                                                                                << 0x1cU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[1U] 
                                                                                >> 4U))
                                                                                 : 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_hc0bc03f1__0[1U] 
                                                                                << 0x1cU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_hc0bc03f1__0[1U] 
                                                                                >> 4U)))))))))) 
                                                                              << 0x18U) 
                                                                             | ((0xff0000U 
                                                                                & (((4U 
                                                                                & (IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__fwd_bsel_comp))
                                                                                 ? 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67e3ef6__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[0U] 
                                                                                >> 6U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[1U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[0U] 
                                                                                >> 0x1cU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67dce87__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[0U] 
                                                                                >> 6U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[1U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[0U] 
                                                                                >> 0x1cU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha68b5c81__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[0U] 
                                                                                >> 6U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[1U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[0U] 
                                                                                >> 0x1cU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha6a64010__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[0U] 
                                                                                >> 6U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[1U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[0U] 
                                                                                >> 0x1cU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha6a657ff__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[0U] 
                                                                                >> 6U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[1U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[0U] 
                                                                                >> 0x1cU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67de00e__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[0U] 
                                                                                >> 6U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[1U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[0U] 
                                                                                >> 0x1cU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha68be8d7__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[0U] 
                                                                                >> 6U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[1U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[0U] 
                                                                                >> 0x1cU))
                                                                                 : 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h4fa4d658__0[1U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h4fa4d658__0[0U] 
                                                                                >> 0x1cU)))))))))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8ed05__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[0U] 
                                                                                >> 6U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[1U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[0U] 
                                                                                >> 0x1cU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8dd12__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[0U] 
                                                                                >> 6U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[1U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[0U] 
                                                                                >> 0x1cU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db9b35c__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[0U] 
                                                                                >> 6U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[1U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[0U] 
                                                                                >> 0x1cU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8d85e5b7__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[0U] 
                                                                                >> 6U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[1U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[0U] 
                                                                                >> 0x1cU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8d85543a__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[0U] 
                                                                                >> 6U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[1U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[0U] 
                                                                                >> 0x1cU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8858d__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[0U] 
                                                                                >> 6U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[1U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[0U] 
                                                                                >> 0x1cU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db97de2__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[0U] 
                                                                                >> 6U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[1U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[0U] 
                                                                                >> 0x1cU))
                                                                                 : 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_hc0bc03f1__0[1U] 
                                                                                << 4U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_hc0bc03f1__0[0U] 
                                                                                >> 0x1cU)))))))))) 
                                                                                << 0x10U)) 
                                                                                | ((0xff00U 
                                                                                & (((2U 
                                                                                & (IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__fwd_bsel_comp))
                                                                                 ? 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67e3ef6__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[0U] 
                                                                                >> 5U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[0U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[0U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67dce87__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[0U] 
                                                                                >> 5U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[0U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[0U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha68b5c81__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[0U] 
                                                                                >> 5U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[0U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[0U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha6a64010__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[0U] 
                                                                                >> 5U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[0U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[0U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha6a657ff__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[0U] 
                                                                                >> 5U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[0U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[0U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67de00e__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[0U] 
                                                                                >> 5U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[0U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[0U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha68be8d7__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[0U] 
                                                                                >> 5U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[0U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[0U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h4fa4d658__0[0U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h4fa4d658__0[0U] 
                                                                                >> 0x14U)))))))))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8ed05__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[0U] 
                                                                                >> 5U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[0U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[0U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8dd12__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[0U] 
                                                                                >> 5U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[0U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[0U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db9b35c__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[0U] 
                                                                                >> 5U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[0U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[0U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8d85e5b7__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[0U] 
                                                                                >> 5U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[0U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[0U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8d85543a__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[0U] 
                                                                                >> 5U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[0U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[0U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8858d__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[0U] 
                                                                                >> 5U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[0U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[0U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db97de2__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[0U] 
                                                                                >> 5U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[0U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[0U] 
                                                                                >> 0x14U))
                                                                                 : 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_hc0bc03f1__0[0U] 
                                                                                << 0xcU) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_hc0bc03f1__0[0U] 
                                                                                >> 0x14U)))))))))) 
                                                                                << 8U)) 
                                                                                | (0xffU 
                                                                                & ((1U 
                                                                                & (IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__fwd_bsel_comp))
                                                                                 ? 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67e3ef6__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[0U] 
                                                                                >> 4U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[0U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5c9c96__0[0U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67dce87__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[0U] 
                                                                                >> 4U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[0U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ccca7__0[0U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha68b5c81__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[0U] 
                                                                                >> 4U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[0U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a53bea1__0[0U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha6a64010__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[0U] 
                                                                                >> 4U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[0U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a874b30__0[0U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha6a657ff__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[0U] 
                                                                                >> 4U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[0U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a84b59f__0[0U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha67de00e__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[0U] 
                                                                                >> 4U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[0U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a5ceb2e__0[0U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_ha68be8d7__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[0U] 
                                                                                >> 4U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[0U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h2a52d2f7__0[0U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h4fa4d658__0[0U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h4fa4d658__0[0U] 
                                                                                >> 0xcU)))))))))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8ed05__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[0U] 
                                                                                >> 4U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[0U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3284d0__0[0U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8dd12__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[0U] 
                                                                                >> 4U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[0U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e3154c1__0[0U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db9b35c__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[0U] 
                                                                                >> 4U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[0U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e33bf07__0[0U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8d85e5b7__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[0U] 
                                                                                >> 4U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[0U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec78d6e__0[0U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8d85543a__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[0U] 
                                                                                >> 4U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[0U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3ec6ddd9__0[0U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db8858d__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[0U] 
                                                                                >> 4U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[0U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32ad48__0[0U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                (((IData)(vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h8db97de2__0) 
                                                                                & (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[0U] 
                                                                                >> 4U))
                                                                                 ? 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[0U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_h3e32f5b1__0[0U] 
                                                                                >> 0xcU))
                                                                                 : 
                                                                                ((vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_hc0bc03f1__0[0U] 
                                                                                << 0x14U) 
                                                                                | (vlSelf->lsu_inst__DOT__store_unit_inst__DOT____VdfgTmp_hc0bc03f1__0[0U] 
                                                                                >> 0xcU))))))))))))))))))));
}

VL_INLINE_OPT void Vtb_top_data_path__Pz1_D1000_I4000___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__3(Vtb_top_data_path__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+            Vtb_top_data_path__Pz1_D1000_I4000___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__3\n"); );
    // Body
    vlSelf->__VdfgTmp_h735a3b33__0 = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__r_type_id) 
                                      & ((~ (IData)(
                                                    (0U 
                                                     != 
                                                     (0x3fU 
                                                      & ((vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[1U] 
                                                          << 3U) 
                                                         | (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                            >> 0x1dU)))))) 
                                         & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                            >> 0x1cU)));
    vlSelf->__VdfgTmp_h6828d721__0 = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__sys_inst_id) 
                                      & (0U == (0x38000U 
                                                & vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U])));
    vlSelf->__PVT__csr_inst_id = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__sys_inst_id) 
                                  & (0U != (7U & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                  >> 0xfU))));
    vlSelf->__PVT__imm_gen_inst__DOT__u_type = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__auipc_id) 
                                                | (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__lui_id));
    if ((4U & vlSelf->__PVT__id_exe_reg__DOT__n_bit_reg[1U])) {
        if ((0U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))) {
            vlSelf->__PVT__alu_inst__DOT__alu_result_w 
                = ((IData)(vlSelf->__PVT__alu_op1_exe) 
                   + (IData)(vlSelf->__PVT__alu_op2_exe));
        } else if ((0x100U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))) {
            vlSelf->__PVT__alu_inst__DOT__alu_result_w 
                = ((IData)(vlSelf->__PVT__alu_op1_exe) 
                   - (IData)(vlSelf->__PVT__alu_op2_exe));
        } else if ((1U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))) {
            vlSelf->__PVT__alu_inst__DOT__alu_result_w 
                = ((IData)(vlSelf->__PVT__alu_op1_exe) 
                   << (0x1fU & (IData)(vlSelf->__PVT__alu_op2_exe)));
        } else if ((5U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))) {
            vlSelf->__PVT__alu_inst__DOT__alu_result_w 
                = ((IData)(vlSelf->__PVT__alu_op1_exe) 
                   >> (0x1fU & (IData)(vlSelf->__PVT__alu_op2_exe)));
        } else if ((0x105U == (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))) {
            vlSelf->__PVT__alu_inst__DOT__alu_result_w 
                = VL_SHIFTRS_III(32,32,5, (IData)(vlSelf->__PVT__alu_op1_exe), 
                                 (0x1fU & (IData)(vlSelf->__PVT__alu_op2_exe)));
        }
        vlSelf->__PVT__alu_result_exe = (((QData)((IData)(
                                                          (- (IData)(
                                                                     (vlSelf->__PVT__alu_inst__DOT__alu_result_w 
                                                                      >> 0x1fU))))) 
                                          << 0x20U) 
                                         | (QData)((IData)(vlSelf->__PVT__alu_inst__DOT__alu_result_w)));
    } else {
        vlSelf->__PVT__alu_result_exe = ((0x200U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                          ? 0ULL : 
                                         ((0x100U & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                           ? ((0x80U 
                                               & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                               ? ((0x40U 
                                                   & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                   ? 0ULL
                                                   : 
                                                  ((0x20U 
                                                    & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                    ? 
                                                   ((0x10U 
                                                     & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                     ? 0ULL
                                                     : 
                                                    ((8U 
                                                      & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                      ? 0ULL
                                                      : 
                                                     ((4U 
                                                       & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                       ? 
                                                      ((2U 
                                                        & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                        ? 
                                                       ((1U 
                                                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                         ? 0ULL
                                                         : (QData)((IData)(vlSelf->__PVT__alu_inst__DOT__brev8_o)))
                                                        : 
                                                       ((1U 
                                                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                         ? (QData)((IData)(
                                                                           (((IData)(vlSelf->__PVT__alu_op1_exe) 
                                                                             << 0x18U) 
                                                                            | ((0xff0000U 
                                                                                & ((IData)(
                                                                                (vlSelf->__PVT__alu_op1_exe 
                                                                                >> 8U)) 
                                                                                << 0x10U)) 
                                                                               | ((0xff00U 
                                                                                & ((IData)(
                                                                                (vlSelf->__PVT__alu_op1_exe 
                                                                                >> 0x10U)) 
                                                                                << 8U)) 
                                                                                | (0xffU 
                                                                                & (IData)(
                                                                                (vlSelf->__PVT__alu_op1_exe 
                                                                                >> 0x18U))))))))
                                                         : 0ULL))
                                                       : 0ULL)))
                                                    : 
                                                   ((0x10U 
                                                     & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                     ? 0ULL
                                                     : 
                                                    ((8U 
                                                      & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                      ? 0ULL
                                                      : 
                                                     ((4U 
                                                       & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                       ? 
                                                      ((2U 
                                                        & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                        ? 0ULL
                                                        : 
                                                       ((1U 
                                                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                         ? 
                                                        ((vlSelf->__PVT__alu_op1_exe 
                                                          >> 
                                                          (0x3fU 
                                                           & (IData)(vlSelf->__PVT__alu_op2_exe))) 
                                                         | VL_SHIFTL_QQI(64,64,32, vlSelf->__PVT__alu_op1_exe, 
                                                                         ((IData)(0x40U) 
                                                                          - 
                                                                          (0x3fU 
                                                                           & (IData)(vlSelf->__PVT__alu_op2_exe)))))
                                                         : 0ULL))
                                                       : 
                                                      ((2U 
                                                        & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                        ? 0ULL
                                                        : 
                                                       ((1U 
                                                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                         ? 
                                                        ((vlSelf->__PVT__alu_op1_exe 
                                                          << 
                                                          (0x3fU 
                                                           & (IData)(vlSelf->__PVT__alu_op2_exe))) 
                                                         | VL_SHIFTR_QQI(64,64,32, vlSelf->__PVT__alu_op1_exe, 
                                                                         ((IData)(0x40U) 
                                                                          - 
                                                                          (0x3fU 
                                                                           & (IData)(vlSelf->__PVT__alu_op2_exe)))))
                                                         : 0ULL)))))))
                                               : ((0x40U 
                                                   & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                   ? 0ULL
                                                   : 
                                                  ((0x20U 
                                                    & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                    ? 0ULL
                                                    : 
                                                   ((0x10U 
                                                     & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                     ? 0ULL
                                                     : 
                                                    ((8U 
                                                      & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                      ? 0ULL
                                                      : 
                                                     ((4U 
                                                       & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                       ? 
                                                      ((2U 
                                                        & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                        ? 
                                                       ((1U 
                                                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                         ? 
                                                        (vlSelf->__PVT__alu_op1_exe 
                                                         & (~ vlSelf->__PVT__alu_op2_exe))
                                                         : 
                                                        (vlSelf->__PVT__alu_op1_exe 
                                                         | (~ vlSelf->__PVT__alu_op2_exe)))
                                                        : 
                                                       ((1U 
                                                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                         ? 
                                                        VL_SHIFTRS_QQI(64,64,6, vlSelf->__PVT__alu_op1_exe, 
                                                                       (0x3fU 
                                                                        & (IData)(vlSelf->__PVT__alu_op2_exe)))
                                                         : 
                                                        ((~ vlSelf->__PVT__alu_op1_exe) 
                                                         ^ vlSelf->__PVT__alu_op2_exe)))
                                                       : 
                                                      ((2U 
                                                        & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                        ? 0ULL
                                                        : 
                                                       ((1U 
                                                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                         ? 0ULL
                                                         : 
                                                        (vlSelf->__PVT__alu_op1_exe 
                                                         - vlSelf->__PVT__alu_op2_exe)))))))))
                                           : ((0x80U 
                                               & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                               ? ((0x40U 
                                                   & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                   ? 0ULL
                                                   : 
                                                  ((0x20U 
                                                    & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                    ? 
                                                   ((0x10U 
                                                     & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                     ? 0ULL
                                                     : 
                                                    ((8U 
                                                      & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                      ? 0ULL
                                                      : 
                                                     ((4U 
                                                       & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                       ? 
                                                      ((2U 
                                                        & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                        ? 0ULL
                                                        : 
                                                       ((1U 
                                                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                         ? 0ULL
                                                         : (QData)((IData)(vlSelf->__PVT__alu_inst__DOT__xperm8_o))))
                                                       : 
                                                      ((2U 
                                                        & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                        ? 
                                                       ((1U 
                                                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                         ? 0ULL
                                                         : (QData)((IData)(vlSelf->__PVT__alu_inst__DOT__xperm4_o)))
                                                        : 0ULL))))
                                                    : 0ULL))
                                               : ((0x40U 
                                                   & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                   ? 0ULL
                                                   : 
                                                  ((0x20U 
                                                    & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                    ? 
                                                   ((0x10U 
                                                     & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                     ? 0ULL
                                                     : 
                                                    ((8U 
                                                      & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                      ? 
                                                     ((4U 
                                                       & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                       ? 0ULL
                                                       : 
                                                      ((2U 
                                                        & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                        ? 
                                                       ((1U 
                                                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                         ? (QData)((IData)(
                                                                           (vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product 
                                                                            >> 0x20U)))
                                                         : 0ULL)
                                                        : 
                                                       ((1U 
                                                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                         ? (QData)((IData)(vlSelf->__PVT__alu_inst__DOT__u_clmul__DOT__product))
                                                         : 0ULL)))
                                                      : 
                                                     ((4U 
                                                       & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                       ? 
                                                      ((2U 
                                                        & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                        ? 
                                                       ((1U 
                                                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                         ? (QData)((IData)(
                                                                           ((0xff00U 
                                                                             & ((IData)(vlSelf->__PVT__alu_op2_exe) 
                                                                                << 8U)) 
                                                                            | (0xffU 
                                                                               & (IData)(vlSelf->__PVT__alu_op1_exe)))))
                                                         : 0ULL)
                                                        : 
                                                       ((1U 
                                                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                         ? (QData)((IData)(vlSelf->__PVT__alu_inst__DOT__unzip_o))
                                                         : (QData)((IData)(
                                                                           (((IData)(vlSelf->__PVT__alu_op2_exe) 
                                                                             << 0x10U) 
                                                                            | (0xffffU 
                                                                               & (IData)(vlSelf->__PVT__alu_op1_exe)))))))
                                                       : 
                                                      ((2U 
                                                        & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                        ? 0ULL
                                                        : 
                                                       ((1U 
                                                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                         ? (QData)((IData)(vlSelf->__PVT__alu_inst__DOT__zip_o))
                                                         : 0ULL)))))
                                                    : 
                                                   ((0x10U 
                                                     & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                     ? 0ULL
                                                     : 
                                                    ((8U 
                                                      & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                      ? 0ULL
                                                      : 
                                                     ((4U 
                                                       & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                       ? 
                                                      ((2U 
                                                        & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                        ? 
                                                       ((1U 
                                                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                         ? 
                                                        (vlSelf->__PVT__alu_op1_exe 
                                                         & vlSelf->__PVT__alu_op2_exe)
                                                         : 
                                                        (vlSelf->__PVT__alu_op1_exe 
                                                         | vlSelf->__PVT__alu_op2_exe))
                                                        : 
                                                       ((1U 
                                                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                         ? 
                                                        (vlSelf->__PVT__alu_op1_exe 
                                                         >> 
                                                         (0x3fU 
                                                          & (IData)(vlSelf->__PVT__alu_op2_exe)))
                                                         : 
                                                        (vlSelf->__PVT__alu_op1_exe 
                                                         ^ vlSelf->__PVT__alu_op2_exe)))
                                                       : 
                                                      ((2U 
                                                        & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                        ? 
                                                       ((1U 
                                                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                         ? (QData)((IData)(
                                                                           (vlSelf->__PVT__alu_op1_exe 
                                                                            < vlSelf->__PVT__alu_op2_exe)))
                                                         : 
                                                        (VL_LTS_IQQ(64, vlSelf->__PVT__alu_op1_exe, vlSelf->__PVT__alu_op2_exe)
                                                          ? 1ULL
                                                          : 0ULL))
                                                        : 
                                                       ((1U 
                                                         & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.controller_inst__DOT____Vcellout__alu_controller_inst__alu_ctrl))
                                                         ? 
                                                        (vlSelf->__PVT__alu_op1_exe 
                                                         << 
                                                         (0x3fU 
                                                          & (IData)(vlSelf->__PVT__alu_op2_exe)))
                                                         : 
                                                        (vlSelf->__PVT__alu_op1_exe 
                                                         + vlSelf->__PVT__alu_op2_exe)))))))))));
    }
    vlSelf->__PVT__flush_rst = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__controller_inst__DOT__branch_hazard) 
                                | (IData)(vlSelf->__PVT__trap_ret_mem));
    vlSelf->__Vcellinp__csr_file_inst__csr_cmd = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__core_halted)
                                                   ? 1U
                                                   : 
                                                  (3U 
                                                   & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU] 
                                                      >> 0x16U)));
    if (vlSelf->__PVT__imm_gen_inst__DOT__u_type) {
        if (vlSelf->__PVT__imm_gen_inst__DOT__u_type) {
            vlSelf->imm_gen_inst__DOT____Vcellout__imm_30_to_20_mux__out_ 
                = (0x7ffU & ((vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[1U] 
                              << 9U) | (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                        >> 0x17U)));
        }
    } else {
        vlSelf->imm_gen_inst__DOT____Vcellout__imm_30_to_20_mux__out_ 
            = (0x7ffU & (- (IData)((1U & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[1U] 
                                          >> 2U)))));
    }
    vlSelf->__PVT__imm_gen_inst__DOT__i_type = (1U 
                                                & (~ 
                                                   ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__jal_id) 
                                                    | ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__branch_id) 
                                                       | ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__mem_write_id) 
                                                          | (IData)(vlSelf->__PVT__imm_gen_inst__DOT__u_type))))));
    vlSelf->imm_gen_inst__DOT____Vcellinp__imm_19_to_12_mux__sel 
        = ((IData)(vlSelf->__PVT__imm_gen_inst__DOT__u_type) 
           | (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__jal_id));
    if (vlSelf->imm_gen_inst__DOT____Vcellinp__imm_19_to_12_mux__sel) {
        if (vlSelf->imm_gen_inst__DOT____Vcellinp__imm_19_to_12_mux__sel) {
            vlSelf->imm_gen_inst__DOT____Vcellout__imm_19_to_12_mux__out_ 
                = (0xffU & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                            >> 0xfU));
        }
    } else {
        vlSelf->imm_gen_inst__DOT____Vcellout__imm_19_to_12_mux__out_ 
            = (0xffU & (- (IData)((1U & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[1U] 
                                         >> 2U)))));
    }
    vlSelf->__PVT__imm_id = ((IData)(vlSelf->__PVT__csr_inst_id)
                              ? (QData)((IData)((0x1fU 
                                                 & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                    >> 0x12U))))
                              : (((QData)((IData)((- (IData)(
                                                             (1U 
                                                              & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[1U] 
                                                                 >> 2U)))))) 
                                  << 0x20U) | (QData)((IData)(
                                                              ((0x80000000U 
                                                                & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[1U] 
                                                                   << 0x1dU)) 
                                                               | (((IData)(vlSelf->imm_gen_inst__DOT____Vcellout__imm_30_to_20_mux__out_) 
                                                                   << 0x14U) 
                                                                  | (((IData)(vlSelf->imm_gen_inst__DOT____Vcellout__imm_19_to_12_mux__out_) 
                                                                      << 0xcU) 
                                                                     | (((0xff800U 
                                                                          & ((vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                              >> 0xcU) 
                                                                             & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__jal_id) 
                                                                                << 0xbU))) 
                                                                         | (0xfffff800U 
                                                                            & (((vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                                << 1U) 
                                                                                & ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__branch_id) 
                                                                                << 0xbU)) 
                                                                               | ((vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[1U] 
                                                                                << 9U) 
                                                                                & (((IData)(vlSelf->__PVT__imm_gen_inst__DOT__i_type) 
                                                                                | (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__mem_write_id)) 
                                                                                << 0xbU))))) 
                                                                        | ((0x7e0U 
                                                                            & (((~ 
                                                                                (- (IData)((IData)(vlSelf->__PVT__imm_gen_inst__DOT__u_type)))) 
                                                                                << 5U) 
                                                                               & ((vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[1U] 
                                                                                << 9U) 
                                                                                | (0x1e0U 
                                                                                & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                                >> 0x17U))))) 
                                                                           | ((0x1eU 
                                                                               & (((~ 
                                                                                (- (IData)((IData)(vlSelf->__PVT__imm_gen_inst__DOT__u_type)))) 
                                                                                << 1U) 
                                                                                & ((((vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                                << 0x16U) 
                                                                                | (0x3ffffeU 
                                                                                & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                                >> 0xaU))) 
                                                                                & ((- (IData)(
                                                                                ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__branch_id) 
                                                                                | (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__mem_write_id)))) 
                                                                                << 1U)) 
                                                                                | (((vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                                << 9U) 
                                                                                | (0x1feU 
                                                                                & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                                >> 0x17U))) 
                                                                                & ((- (IData)(
                                                                                ((IData)(vlSelf->__PVT__imm_gen_inst__DOT__i_type) 
                                                                                | (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__jal_id)))) 
                                                                                << 1U))))) 
                                                                              | (((IData)(vlSelf->__PVT__imm_gen_inst__DOT__i_type) 
                                                                                & (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                                >> 0x17U)) 
                                                                                | ((vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                                                                >> 0xaU) 
                                                                                & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__mem_write_id)))))))))))));
}

VL_INLINE_OPT void Vtb_top_data_path__Pz1_D1000_I4000___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__4(Vtb_top_data_path__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+            Vtb_top_data_path__Pz1_D1000_I4000___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__4\n"); );
    // Body
    vlSelf->__VdfgTmp_h83806094__0 = ((IData)(vlSymsp->TOP__tb_top__DUT.__Vcellout__debug_top_inst__ar_en_o) 
                                      & (IData)(vlSymsp->TOP__tb_top__DUT.__Vcellout__debug_top_inst__ar_wr_o));
}

extern const VlUnpacked<CData/*1:0*/, 64> Vtb_top__ConstPool__TABLE_hb5c9b9e8_0;

VL_INLINE_OPT void Vtb_top_data_path__Pz1_D1000_I4000___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__5(Vtb_top_data_path__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+            Vtb_top_data_path__Pz1_D1000_I4000___nba_sequent__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__5\n"); );
    // Init
    CData/*5:0*/ __Vtableidx2;
    __Vtableidx2 = 0;
    // Body
    vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6 
        = ((1U & ((~ (IData)(vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n)) 
                  | (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__mem_wb_reg_clr)))
            ? 9U : (IData)(vlSelf->__PVT__hptw__DOT__NextWalkerState));
    if (vlSymsp->TOP__tb_top__DUT.__Vcellinp__rom_inst_reg__reset_n) {
        vlSelf->hptw__DOT____Vcellout__HPTWAccesFaultReg____pinNumber4 
            = ((((IData)(vlSelf->hptw__DOT____VdfgTmp_h605e0905__0) 
                 & (IData)(vlSelf->hptw__DOT____VdfgTmp_h99cc5571__0)) 
                << 5U) | ((((IData)(vlSelf->hptw__DOT____VdfgTmp_h605e0905__0) 
                            & (IData)(vlSelf->__PVT__core_mem_write)) 
                           << 4U) | ((((~ (IData)(vlSelf->__PVT__hptw__DOT__DTLBWalk)) 
                                       & (IData)(vlSelf->__PVT__hptw__DOT__LSUAccessFaultM)) 
                                      << 3U) | ((((IData)(vlSelf->hptw__DOT____VdfgTmp_ha8693ddc__0) 
                                                  & (IData)(vlSelf->hptw__DOT____VdfgTmp_h99cc5571__0)) 
                                                 << 2U) 
                                                | ((((IData)(vlSelf->hptw__DOT____VdfgTmp_ha8693ddc__0) 
                                                     & (IData)(vlSelf->__PVT__core_mem_write)) 
                                                    << 1U) 
                                                   | ((~ (IData)(vlSelf->__PVT__hptw__DOT__DTLBWalk)) 
                                                      & (IData)(vlSelf->__PVT__hptw__DOT__PBMTOrDAUFaultM)))))));
        if (vlSelf->__PVT__hptw__DOT__StartWalk) {
            vlSelf->__PVT__hptw__DOT__DTLBWalk = vlSelf->__PVT__DTLBMissOrUpdateDAM;
        }
    } else {
        vlSelf->hptw__DOT____Vcellout__HPTWAccesFaultReg____pinNumber4 = 0U;
        vlSelf->__PVT__hptw__DOT__DTLBWalk = 0U;
    }
    vlSelf->__PVT__hptw__DOT__PBMTOrDAUFaultM = ((IData)(vlSelf->__PVT__hptw__DOT__ValidNonLeafPTE) 
                                                 & (IData)(
                                                           (0ULL 
                                                            != 
                                                            (0x60000000000000d0ULL 
                                                             & vlSelf->__PVT__PTE))));
    __Vtableidx2 = (((IData)(vlSelf->__PVT__PageType) 
                     << 4U) | (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6));
    vlSelf->__PVT__hptw__DOT__NextPageType = Vtb_top__ConstPool__TABLE_hb5c9b9e8_0
        [__Vtableidx2];
    vlSelf->hptw__DOT____VdfgTmp_hccdf6906__0 = ((7U 
                                                  == (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)) 
                                                 | ((5U 
                                                     == (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)) 
                                                    | ((3U 
                                                        == (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)) 
                                                       | (1U 
                                                          == (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)))));
    vlSelf->hptw__DOT____VdfgTmp_ha8693ddc__0 = ((IData)(vlSelf->__PVT__hptw__DOT__PBMTOrDAUFaultM) 
                                                 & (IData)(vlSelf->__PVT__hptw__DOT__DTLBWalk));
}

VL_INLINE_OPT void Vtb_top_data_path__Pz1_D1000_I4000___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__4(Vtb_top_data_path__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+            Vtb_top_data_path__Pz1_D1000_I4000___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__4\n"); );
    // Body
    if (vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__core_halted) {
        vlSelf->__Vcellinp__csr_file_inst__csr_wdata 
            = (QData)((IData)(vlSymsp->TOP__tb_top__DUT.__Vcellout__debug_top_inst__ar_do_o));
        vlSelf->__Vcellinp__reg_file_inst__waddr = 
            (0x1fU & (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__dbg_ar_ad));
        vlSelf->__Vcellinp__reg_file_inst__raddr1 = 
            (0x1fU & (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__dbg_ar_ad));
        vlSelf->__Vcellinp__csr_file_inst__csr_addr 
            = (0xfffU & (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__dbg_ar_ad));
        vlSelf->__Vcellinp__csr_file_inst__csr_en = 
            (1U & ((IData)(vlSelf->__VdfgTmp_h83806094__0) 
                   & (0x1000U > (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__dbg_ar_ad))));
    } else {
        vlSelf->__Vcellinp__csr_file_inst__csr_wdata 
            = ((0x1000000U & vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU])
                ? (((QData)((IData)(vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xaU])) 
                    << 0x2fU) | (((QData)((IData)(vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[9U])) 
                                  << 0xfU) | ((QData)((IData)(
                                                              vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[8U])) 
                                              >> 0x11U)))
                : (((QData)((IData)(vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[6U])) 
                    << 0x2fU) | (((QData)((IData)(vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[5U])) 
                                  << 0xfU) | ((QData)((IData)(
                                                              vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[4U])) 
                                              >> 0x11U))));
        vlSelf->__Vcellinp__reg_file_inst__waddr = 
            (0x1fU & (IData)(vlSelf->__PVT__commit_rd));
        vlSelf->__Vcellinp__reg_file_inst__raddr1 = 
            (0x1fU & ((vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                       << 0xeU) | (vlSelf->__PVT__if_id_reg__DOT__n_bit_reg[0U] 
                                   >> 0x12U)));
        vlSelf->__Vcellinp__csr_file_inst__csr_addr 
            = (0xfffU & ((vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[4U] 
                          << 0x1bU) | (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[4U] 
                                       >> 5U)));
        vlSelf->__Vcellinp__csr_file_inst__csr_en = 
            (1U & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                   >> 0x16U));
    }
    vlSelf->__PVT__csr_file_inst__DOT__non_existent 
        = (1U & (~ ((0x300U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                    | ((0x304U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                       | ((0x305U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                          | ((0x340U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                             | ((0x341U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                | ((0x342U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                   | ((0x343U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                      | ((0x344U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                         | ((0x301U 
                                             == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                            | ((0x302U 
                                                == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                               | ((0x303U 
                                                   == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                  | ((0x100U 
                                                      == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                     | ((0x104U 
                                                         == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                        | ((0x105U 
                                                            == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                           | ((0x140U 
                                                               == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                              | ((0x141U 
                                                                  == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                                 | ((0x142U 
                                                                     == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                                    | ((0x143U 
                                                                        == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                                       | ((0x144U 
                                                                           == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                                          | ((0x180U 
                                                                              == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                                             | ((0xf11U 
                                                                                == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                                                | ((0xf12U 
                                                                                == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                                                | ((0xf13U 
                                                                                == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                                                | ((0xf14U 
                                                                                == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                                                | ((0xf15U 
                                                                                == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                                                | ((0x3a0U 
                                                                                == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                                                | ((0x3a2U 
                                                                                == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                                                | ((0x3a4U 
                                                                                == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                                                | ((0x3a6U 
                                                                                == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                                                | ((0x3a8U 
                                                                                == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                                                | ((0x3aaU 
                                                                                == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                                                | ((0x3acU 
                                                                                == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                                                | ((0x3aeU 
                                                                                == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                                                | ((0x3b0U 
                                                                                <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                                                & (0x3f0U 
                                                                                > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))))))))))))))))))))))))))))))))))))));
    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_locked = 0U;
    if ((0x80U & vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
         [(0x3fU & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                    - (IData)(0x30U)))])) {
        vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_locked = 1U;
    } else if ((0x3fU > (0x3fU & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                  - (IData)(0x30U))))) {
        if (((vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
              [(0x3fU & ((IData)(1U) + ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                        - (IData)(0x30U))))] 
              >> 7U) & (1U == (3U & (vlSelf->__PVT__csr_file_inst__DOT__PMPnCFG
                                     [(0x3fU & ((IData)(1U) 
                                                + ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                   - (IData)(0x30U))))] 
                                     >> 3U))))) {
            vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_locked = 1U;
        }
    }
    if (((((((((0x3a0U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
               | (0x3a2U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))) 
              | (0x3a4U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))) 
             | (0x3a6U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))) 
            | (0x3a8U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))) 
           | (0x3aaU == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))) 
          | (0x3acU == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))) 
         | (0x3aeU == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))) {
        if ((0x3a0U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))) {
            vlSelf->__PVT__csr_file_inst__DOT__target_pmp_mask 
                = vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
                [0U];
            vlSelf->__PVT__csr_file_inst__DOT__target_pmp_old_val 
                = vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                [0U];
        } else if ((0x3a2U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))) {
            vlSelf->__PVT__csr_file_inst__DOT__target_pmp_mask 
                = vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
                [1U];
            vlSelf->__PVT__csr_file_inst__DOT__target_pmp_old_val 
                = vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                [1U];
        } else if ((0x3a4U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))) {
            vlSelf->__PVT__csr_file_inst__DOT__target_pmp_mask 
                = vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
                [2U];
            vlSelf->__PVT__csr_file_inst__DOT__target_pmp_old_val 
                = vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                [2U];
        } else if ((0x3a6U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))) {
            vlSelf->__PVT__csr_file_inst__DOT__target_pmp_mask 
                = vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
                [3U];
            vlSelf->__PVT__csr_file_inst__DOT__target_pmp_old_val 
                = vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                [3U];
        } else if ((0x3a8U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))) {
            vlSelf->__PVT__csr_file_inst__DOT__target_pmp_mask 
                = vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
                [4U];
            vlSelf->__PVT__csr_file_inst__DOT__target_pmp_old_val 
                = vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                [4U];
        } else if ((0x3aaU == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))) {
            vlSelf->__PVT__csr_file_inst__DOT__target_pmp_mask 
                = vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
                [5U];
            vlSelf->__PVT__csr_file_inst__DOT__target_pmp_old_val 
                = vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                [5U];
        } else if ((0x3acU == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))) {
            vlSelf->__PVT__csr_file_inst__DOT__target_pmp_mask 
                = vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
                [6U];
            vlSelf->__PVT__csr_file_inst__DOT__target_pmp_old_val 
                = vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                [6U];
        } else {
            vlSelf->__PVT__csr_file_inst__DOT__target_pmp_mask 
                = vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_wr_mask
                [7U];
            vlSelf->__PVT__csr_file_inst__DOT__target_pmp_old_val 
                = vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                [7U];
        }
    } else {
        vlSelf->__PVT__csr_file_inst__DOT__target_pmp_mask = 0ULL;
        vlSelf->__PVT__csr_file_inst__DOT__target_pmp_old_val = 0ULL;
    }
    vlSelf->__PVT__csr_file_inst__DOT__illegal_decode = 0U;
    if ((0x800000U & vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U])) {
        if ((0x200U & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))) {
            if ((0x100U & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))) {
                if ((3U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl))) {
                    vlSelf->__PVT__csr_file_inst__DOT__illegal_decode = 1U;
                }
            } else {
                vlSelf->__PVT__csr_file_inst__DOT__illegal_decode = 1U;
            }
        } else if ((0x100U & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))) {
            if ((1U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl))) {
                vlSelf->__PVT__csr_file_inst__DOT__illegal_decode = 1U;
            }
        }
    }
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__intended_write 
        = ((1U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_cmd))
            ? vlSelf->__Vcellinp__csr_file_inst__csr_wdata
            : ((2U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_cmd))
                ? (vlSelf->__PVT__csr_file_inst__DOT__target_pmp_old_val 
                   | vlSelf->__Vcellinp__csr_file_inst__csr_wdata)
                : ((3U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_cmd))
                    ? (vlSelf->__PVT__csr_file_inst__DOT__target_pmp_old_val 
                       & (~ vlSelf->__Vcellinp__csr_file_inst__csr_wdata))
                    : vlSelf->__PVT__csr_file_inst__DOT__target_pmp_old_val)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte 
        = (0xffU & (IData)(vlSelf->__PVT__csr_file_inst__DOT__target_pmp_old_val));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__new_byte 
        = (0xffU & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__intended_write));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte 
        = (0xffU & (IData)(vlSelf->__PVT__csr_file_inst__DOT__target_pmp_mask));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
        = (((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte) 
            & (~ (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte))) 
           | ((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__new_byte) 
              & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte)));
    if ((2U == (3U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)))) {
        vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
            = (0xfdU & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte));
    }
    if ((2U == (3U & ((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte) 
                      >> 3U)))) {
        vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
            = ((0xe7U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)) 
               | (0x18U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte)));
    }
    vlSelf->__PVT__csr_file_inst__DOT__next_pmp_val 
        = ((0xffffffffffffff00ULL & vlSelf->__PVT__csr_file_inst__DOT__next_pmp_val) 
           | (IData)((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__target_pmp_old_val 
                            >> 8U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__new_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__intended_write 
                            >> 8U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__target_pmp_mask 
                            >> 8U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
        = (((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte) 
            & (~ (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte))) 
           | ((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__new_byte) 
              & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte)));
    if ((2U == (3U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)))) {
        vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
            = (0xfdU & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte));
    }
    if ((2U == (3U & ((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte) 
                      >> 3U)))) {
        vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
            = ((0xe7U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)) 
               | (0x18U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte)));
    }
    vlSelf->__PVT__csr_file_inst__DOT__next_pmp_val 
        = ((0xffffffffffff00ffULL & vlSelf->__PVT__csr_file_inst__DOT__next_pmp_val) 
           | ((QData)((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)) 
              << 8U));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__target_pmp_old_val 
                            >> 0x10U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__new_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__intended_write 
                            >> 0x10U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__target_pmp_mask 
                            >> 0x10U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
        = (((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte) 
            & (~ (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte))) 
           | ((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__new_byte) 
              & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte)));
    if ((2U == (3U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)))) {
        vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
            = (0xfdU & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte));
    }
    if ((2U == (3U & ((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte) 
                      >> 3U)))) {
        vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
            = ((0xe7U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)) 
               | (0x18U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte)));
    }
    vlSelf->__PVT__csr_file_inst__DOT__next_pmp_val 
        = ((0xffffffffff00ffffULL & vlSelf->__PVT__csr_file_inst__DOT__next_pmp_val) 
           | ((QData)((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)) 
              << 0x10U));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__target_pmp_old_val 
                            >> 0x18U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__new_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__intended_write 
                            >> 0x18U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__target_pmp_mask 
                            >> 0x18U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
        = (((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte) 
            & (~ (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte))) 
           | ((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__new_byte) 
              & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte)));
    if ((2U == (3U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)))) {
        vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
            = (0xfdU & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte));
    }
    if ((2U == (3U & ((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte) 
                      >> 3U)))) {
        vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
            = ((0xe7U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)) 
               | (0x18U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte)));
    }
    vlSelf->__PVT__csr_file_inst__DOT__next_pmp_val 
        = ((0xffffffff00ffffffULL & vlSelf->__PVT__csr_file_inst__DOT__next_pmp_val) 
           | ((QData)((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)) 
              << 0x18U));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__target_pmp_old_val 
                            >> 0x20U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__new_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__intended_write 
                            >> 0x20U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__target_pmp_mask 
                            >> 0x20U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
        = (((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte) 
            & (~ (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte))) 
           | ((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__new_byte) 
              & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte)));
    if ((2U == (3U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)))) {
        vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
            = (0xfdU & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte));
    }
    if ((2U == (3U & ((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte) 
                      >> 3U)))) {
        vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
            = ((0xe7U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)) 
               | (0x18U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte)));
    }
    vlSelf->__PVT__csr_file_inst__DOT__next_pmp_val 
        = ((0xffffff00ffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__next_pmp_val) 
           | ((QData)((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)) 
              << 0x20U));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__target_pmp_old_val 
                            >> 0x28U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__new_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__intended_write 
                            >> 0x28U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__target_pmp_mask 
                            >> 0x28U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
        = (((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte) 
            & (~ (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte))) 
           | ((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__new_byte) 
              & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte)));
    if ((2U == (3U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)))) {
        vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
            = (0xfdU & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte));
    }
    if ((2U == (3U & ((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte) 
                      >> 3U)))) {
        vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
            = ((0xe7U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)) 
               | (0x18U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte)));
    }
    vlSelf->__PVT__csr_file_inst__DOT__next_pmp_val 
        = ((0xffff00ffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__next_pmp_val) 
           | ((QData)((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)) 
              << 0x28U));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__target_pmp_old_val 
                            >> 0x30U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__new_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__intended_write 
                            >> 0x30U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__target_pmp_mask 
                            >> 0x30U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
        = (((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte) 
            & (~ (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte))) 
           | ((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__new_byte) 
              & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte)));
    if ((2U == (3U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)))) {
        vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
            = (0xfdU & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte));
    }
    if ((2U == (3U & ((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte) 
                      >> 3U)))) {
        vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
            = ((0xe7U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)) 
               | (0x18U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte)));
    }
    vlSelf->__PVT__csr_file_inst__DOT__next_pmp_val 
        = ((0xff00ffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__next_pmp_val) 
           | ((QData)((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)) 
              << 0x30U));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__target_pmp_old_val 
                            >> 0x38U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__new_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__intended_write 
                            >> 0x38U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte 
        = (0xffU & (IData)((vlSelf->__PVT__csr_file_inst__DOT__target_pmp_mask 
                            >> 0x38U)));
    vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
        = (((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte) 
            & (~ (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte))) 
           | ((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__new_byte) 
              & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__mask_byte)));
    if ((2U == (3U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)))) {
        vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
            = (0xfdU & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte));
    }
    if ((2U == (3U & ((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte) 
                      >> 3U)))) {
        vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte 
            = ((0xe7U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)) 
               | (0x18U & (IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__old_byte)));
    }
    vlSelf->__PVT__csr_file_inst__DOT__next_pmp_val 
        = ((0xffffffffffffffULL & vlSelf->__PVT__csr_file_inst__DOT__next_pmp_val) 
           | ((QData)((IData)(vlSelf->__PVT__csr_file_inst__DOT__legalizer_inst__DOT__unnamedblk1__DOT__unnamedblk2__DOT__result_byte)) 
              << 0x38U));
}

extern const VlUnpacked<CData/*4:0*/, 256> Vtb_top__ConstPool__TABLE_hce6a9c2e_0;

VL_INLINE_OPT void Vtb_top_data_path__Pz1_D1000_I4000___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__5(Vtb_top_data_path__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+            Vtb_top_data_path__Pz1_D1000_I4000___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__5\n"); );
    // Init
    CData/*7:0*/ __Vtableidx6;
    __Vtableidx6 = 0;
    // Body
    vlSelf->__Vcellinp__csr_file_inst__trap_mret = 
        ((~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__dont_trap)) 
         & (IData)(vlSelf->__PVT__commit_trap_mret));
    vlSelf->__Vcellinp__csr_file_inst__trap_sret = 
        ((~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__dont_trap)) 
         & (IData)(vlSelf->__PVT__commit_trap_sret));
    vlSelf->__PVT__csr_file_inst__DOT__illegal_exec = 0U;
    if (vlSelf->__Vcellinp__csr_file_inst__csr_en) {
        if ((((((((((((((((((((((((0x340U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                  & (3U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl))) 
                                 | ((0x140U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                    & (1U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)))) 
                                | ((0x180U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                   & ((0U == (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)) 
                                      | ((1U == (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)) 
                                         & (IData)(
                                                   (vlSelf->__PVT__csr_file_inst__DOT__mstatus_reg 
                                                    >> 0x14U)))))) 
                               | ((0x302U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                  & (3U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)))) 
                              | ((0x303U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                 & (3U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)))) 
                             | ((0x344U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                & (3U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)))) 
                            | ((0x144U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                               & (1U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)))) 
                           | ((0x305U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                              & (3U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)))) 
                          | ((0x105U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                             & (1U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)))) 
                         | ((0x341U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                            & (3U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)))) 
                        | ((0x141U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                           & (1U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)))) 
                       | ((0x343U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                          & (3U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)))) 
                      | ((0x143U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                         & (1U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)))) 
                     | ((0x342U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                        & (3U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)))) 
                    | ((0x142U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                       & (1U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)))) 
                   | ((0x300U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                      & (3U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)))) 
                  | ((0x100U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                     & (1U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)))) 
                 | ((0x304U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                    & (3U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)))) 
                | ((0x104U == (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                   & (1U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)))) 
               | ((IData)(vlSelf->__Vcellinp__csr_file_inst__trap_mret) 
                  & (3U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)))) 
              | ((IData)(vlSelf->__Vcellinp__csr_file_inst__trap_sret) 
                 & (1U > (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)))) 
             | ((IData)(vlSelf->__Vcellinp__csr_file_inst__trap_sret) 
                & ((1U == (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)) 
                   & (IData)((vlSelf->__PVT__csr_file_inst__DOT__mstatus_reg 
                              >> 0x16U)))))) {
            vlSelf->__PVT__csr_file_inst__DOT__illegal_exec = 1U;
        }
    }
    vlSelf->__PVT__illegal_inst_mem = (1U & ((vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                              >> 0x11U) 
                                             | ((vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                                 >> 0x17U) 
                                                & ((IData)(vlSelf->__PVT__csr_file_inst__DOT__illegal_decode) 
                                                   | (IData)(vlSelf->__PVT__csr_file_inst__DOT__illegal_exec)))));
    __Vtableidx6 = ((0x1fff80U & (((3U == (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)) 
                                   << 7U) & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                             >> 0xbU))) 
                    | ((0xfffc0U & (((1U == (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)) 
                                     << 6U) & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                               >> 0xcU))) 
                       | ((0x7ffe0U & (((0U == (IData)(vlSelf->__Vcellout__csr_file_inst__priv_lvl)) 
                                        << 5U) & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                                  >> 0xdU))) 
                          | ((0x10U & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                       >> 0xbU)) | 
                             (((IData)(vlSelf->__PVT__illegal_inst_mem) 
                               << 3U) | ((4U & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0U] 
                                                >> 4U)) 
                                         | ((2U & (
                                                   vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0U] 
                                                   >> 4U)) 
                                            | (1U & 
                                               (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[2U] 
                                                >> 5U)))))))));
    vlSelf->__Vcellout__exception_encoder_inst__exception_code_o 
        = Vtb_top__ConstPool__TABLE_hce6a9c2e_0[__Vtableidx6];
    vlSelf->__PVT__exception_mem = (1U & ((vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[2U] 
                                           >> 5U) | (IData)(
                                                            (((0U 
                                                               != 
                                                               (0x60U 
                                                                & vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0U])) 
                                                              | (0U 
                                                                 != 
                                                                 (0x48000U 
                                                                  & vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U]))) 
                                                             | (IData)(vlSelf->__PVT__illegal_inst_mem)))));
}

VL_INLINE_OPT void Vtb_top_data_path__Pz1_D1000_I4000___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__6(Vtb_top_data_path__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+            Vtb_top_data_path__Pz1_D1000_I4000___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__6\n"); );
    // Body
    vlSelf->__PVT__csr_file_inst__DOT__csrdata = ((0x800U 
                                                   & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                   ? 
                                                  (((0x3b0U 
                                                     <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                    & (0x3f0U 
                                                       > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                    ? 
                                                   vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                   [
                                                   (0x3fU 
                                                    & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                       - (IData)(0x30U)))]
                                                    : 0ULL)
                                                   : 
                                                  ((0x400U 
                                                    & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                    ? 
                                                   (((0x3b0U 
                                                      <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                     & (0x3f0U 
                                                        > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                     ? 
                                                    vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                    [
                                                    (0x3fU 
                                                     & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                        - (IData)(0x30U)))]
                                                     : 0ULL)
                                                    : 
                                                   ((0x200U 
                                                     & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                     ? 
                                                    ((0x100U 
                                                      & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                      ? 
                                                     ((0x80U 
                                                       & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                       ? 
                                                      ((0x40U 
                                                        & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                        ? 
                                                       (((0x3b0U 
                                                          <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                         & (0x3f0U 
                                                            > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                         ? 
                                                        vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                        [
                                                        (0x3fU 
                                                         & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                            - (IData)(0x30U)))]
                                                         : 0ULL)
                                                        : 
                                                       ((0x20U 
                                                         & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                         ? 
                                                        ((0x10U 
                                                          & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                          ? 
                                                         (((0x3b0U 
                                                            <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                           & (0x3f0U 
                                                              > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                           ? 
                                                          vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                          [
                                                          (0x3fU 
                                                           & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                              - (IData)(0x30U)))]
                                                           : 0ULL)
                                                          : 
                                                         ((8U 
                                                           & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                           ? 
                                                          ((4U 
                                                            & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                            ? 
                                                           ((2U 
                                                             & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                             ? 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? 
                                                             (((0x3b0U 
                                                                <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                               & (0x3f0U 
                                                                  > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                               ? 
                                                              vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                              [
                                                              (0x3fU 
                                                               & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                  - (IData)(0x30U)))]
                                                               : 0ULL)
                                                              : 
                                                             vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                                                             [7U])
                                                             : 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? 
                                                             (((0x3b0U 
                                                                <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                               & (0x3f0U 
                                                                  > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                               ? 
                                                              vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                              [
                                                              (0x3fU 
                                                               & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                  - (IData)(0x30U)))]
                                                               : 0ULL)
                                                              : 
                                                             vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                                                             [6U]))
                                                            : 
                                                           ((2U 
                                                             & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                             ? 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? 
                                                             (((0x3b0U 
                                                                <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                               & (0x3f0U 
                                                                  > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                               ? 
                                                              vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                              [
                                                              (0x3fU 
                                                               & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                  - (IData)(0x30U)))]
                                                               : 0ULL)
                                                              : 
                                                             vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                                                             [5U])
                                                             : 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? 
                                                             (((0x3b0U 
                                                                <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                               & (0x3f0U 
                                                                  > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                               ? 
                                                              vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                              [
                                                              (0x3fU 
                                                               & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                  - (IData)(0x30U)))]
                                                               : 0ULL)
                                                              : 
                                                             vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                                                             [4U])))
                                                           : 
                                                          ((4U 
                                                            & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                            ? 
                                                           ((2U 
                                                             & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                             ? 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? 
                                                             (((0x3b0U 
                                                                <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                               & (0x3f0U 
                                                                  > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                               ? 
                                                              vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                              [
                                                              (0x3fU 
                                                               & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                  - (IData)(0x30U)))]
                                                               : 0ULL)
                                                              : 
                                                             vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                                                             [3U])
                                                             : 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? 
                                                             (((0x3b0U 
                                                                <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                               & (0x3f0U 
                                                                  > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                               ? 
                                                              vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                              [
                                                              (0x3fU 
                                                               & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                  - (IData)(0x30U)))]
                                                               : 0ULL)
                                                              : 
                                                             vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                                                             [2U]))
                                                            : 
                                                           ((2U 
                                                             & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                             ? 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? 
                                                             (((0x3b0U 
                                                                <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                               & (0x3f0U 
                                                                  > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                               ? 
                                                              vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                              [
                                                              (0x3fU 
                                                               & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                  - (IData)(0x30U)))]
                                                               : 0ULL)
                                                              : 
                                                             vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                                                             [1U])
                                                             : 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? 
                                                             (((0x3b0U 
                                                                <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                               & (0x3f0U 
                                                                  > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                               ? 
                                                              vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                              [
                                                              (0x3fU 
                                                               & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                  - (IData)(0x30U)))]
                                                               : 0ULL)
                                                              : 
                                                             vlSelf->__PVT__csr_file_inst__DOT__pmpcfg_reg
                                                             [0U])))))
                                                         : 
                                                        (((0x3b0U 
                                                           <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                          & (0x3f0U 
                                                             > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                          ? 
                                                         vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                         [
                                                         (0x3fU 
                                                          & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                             - (IData)(0x30U)))]
                                                          : 0ULL)))
                                                       : 
                                                      ((0x40U 
                                                        & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                        ? 
                                                       ((0x20U 
                                                         & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                         ? 
                                                        (((0x3b0U 
                                                           <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                          & (0x3f0U 
                                                             > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                          ? 
                                                         vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                         [
                                                         (0x3fU 
                                                          & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                             - (IData)(0x30U)))]
                                                          : 0ULL)
                                                         : 
                                                        ((0x10U 
                                                          & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                          ? 
                                                         (((0x3b0U 
                                                            <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                           & (0x3f0U 
                                                              > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                           ? 
                                                          vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                          [
                                                          (0x3fU 
                                                           & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                              - (IData)(0x30U)))]
                                                           : 0ULL)
                                                          : 
                                                         ((8U 
                                                           & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                           ? 
                                                          (((0x3b0U 
                                                             <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                            & (0x3f0U 
                                                               > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                            ? 
                                                           vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                           [
                                                           (0x3fU 
                                                            & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                               - (IData)(0x30U)))]
                                                            : 0ULL)
                                                           : 
                                                          ((4U 
                                                            & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                            ? 
                                                           ((2U 
                                                             & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                             ? 
                                                            (((0x3b0U 
                                                               <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                              & (0x3f0U 
                                                                 > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                              ? 
                                                             vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                             [
                                                             (0x3fU 
                                                              & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                 - (IData)(0x30U)))]
                                                              : 0ULL)
                                                             : 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? 
                                                             (((0x3b0U 
                                                                <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                               & (0x3f0U 
                                                                  > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                               ? 
                                                              vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                              [
                                                              (0x3fU 
                                                               & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                  - (IData)(0x30U)))]
                                                               : 0ULL)
                                                              : vlSelf->__PVT__csr_file_inst__DOT__mip_reg))
                                                            : 
                                                           ((2U 
                                                             & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                             ? 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? vlSelf->__PVT__csr_file_inst__DOT__mtval_reg
                                                              : vlSelf->__PVT__csr_file_inst__DOT__mcause_reg)
                                                             : 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? vlSelf->__PVT__csr_file_inst__DOT__mepc_reg
                                                              : vlSelf->__PVT__csr_file_inst__DOT__mscratch_reg))))))
                                                        : 
                                                       ((0x20U 
                                                         & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                         ? 
                                                        (((0x3b0U 
                                                           <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                          & (0x3f0U 
                                                             > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                          ? 
                                                         vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                         [
                                                         (0x3fU 
                                                          & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                             - (IData)(0x30U)))]
                                                          : 0ULL)
                                                         : 
                                                        ((0x10U 
                                                          & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                          ? 
                                                         ((8U 
                                                           & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                           ? 
                                                          ((4U 
                                                            & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                            ? 
                                                           (((0x3b0U 
                                                              <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                             & (0x3f0U 
                                                                > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                             ? 
                                                            vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                            [
                                                            (0x3fU 
                                                             & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                - (IData)(0x30U)))]
                                                             : 0ULL)
                                                            : 
                                                           ((2U 
                                                             & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                             ? 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? 
                                                             (((0x3b0U 
                                                                <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                               & (0x3f0U 
                                                                  > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                               ? 
                                                              vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                              [
                                                              (0x3fU 
                                                               & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                  - (IData)(0x30U)))]
                                                               : 0ULL)
                                                              : vlSelf->__PVT__csr_file_inst__DOT__menvcfg_reg)
                                                             : 
                                                            (((0x3b0U 
                                                               <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                              & (0x3f0U 
                                                                 > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                              ? 
                                                             vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                             [
                                                             (0x3fU 
                                                              & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                 - (IData)(0x30U)))]
                                                              : 0ULL)))
                                                           : 
                                                          (((0x3b0U 
                                                             <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                            & (0x3f0U 
                                                               > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                            ? 
                                                           vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                           [
                                                           (0x3fU 
                                                            & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                               - (IData)(0x30U)))]
                                                            : 0ULL))
                                                          : 
                                                         ((8U 
                                                           & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                           ? 
                                                          (((0x3b0U 
                                                             <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                            & (0x3f0U 
                                                               > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                            ? 
                                                           vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                           [
                                                           (0x3fU 
                                                            & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                               - (IData)(0x30U)))]
                                                            : 0ULL)
                                                           : 
                                                          ((4U 
                                                            & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                            ? 
                                                           ((2U 
                                                             & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                             ? 
                                                            (((0x3b0U 
                                                               <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                              & (0x3f0U 
                                                                 > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                              ? 
                                                             vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                             [
                                                             (0x3fU 
                                                              & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                 - (IData)(0x30U)))]
                                                              : 0ULL)
                                                             : 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? vlSelf->__PVT__csr_file_inst__DOT__mtvec_reg
                                                              : vlSelf->__PVT__csr_file_inst__DOT__mie_reg))
                                                            : 
                                                           ((2U 
                                                             & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                             ? 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? vlSelf->__PVT__csr_file_inst__DOT__mideleg_reg
                                                              : vlSelf->__PVT__csr_file_inst__DOT__medeleg_reg)
                                                             : 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? 0x8000000000001105ULL
                                                              : vlSelf->__PVT__csr_file_inst__DOT__mstatus_reg))))))))
                                                      : 
                                                     (((0x3b0U 
                                                        <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                       & (0x3f0U 
                                                          > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                       ? 
                                                      vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                      [
                                                      (0x3fU 
                                                       & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                          - (IData)(0x30U)))]
                                                       : 0ULL))
                                                     : 
                                                    ((0x100U 
                                                      & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                      ? 
                                                     ((0x80U 
                                                       & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                       ? 
                                                      ((0x40U 
                                                        & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                        ? 
                                                       (((0x3b0U 
                                                          <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                         & (0x3f0U 
                                                            > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                         ? 
                                                        vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                        [
                                                        (0x3fU 
                                                         & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                            - (IData)(0x30U)))]
                                                         : 0ULL)
                                                        : 
                                                       ((0x20U 
                                                         & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                         ? 
                                                        (((0x3b0U 
                                                           <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                          & (0x3f0U 
                                                             > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                          ? 
                                                         vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                         [
                                                         (0x3fU 
                                                          & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                             - (IData)(0x30U)))]
                                                          : 0ULL)
                                                         : 
                                                        ((0x10U 
                                                          & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                          ? 
                                                         (((0x3b0U 
                                                            <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                           & (0x3f0U 
                                                              > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                           ? 
                                                          vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                          [
                                                          (0x3fU 
                                                           & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                              - (IData)(0x30U)))]
                                                           : 0ULL)
                                                          : 
                                                         ((8U 
                                                           & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                           ? 
                                                          (((0x3b0U 
                                                             <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                            & (0x3f0U 
                                                               > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                            ? 
                                                           vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                           [
                                                           (0x3fU 
                                                            & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                               - (IData)(0x30U)))]
                                                            : 0ULL)
                                                           : 
                                                          ((4U 
                                                            & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                            ? 
                                                           (((0x3b0U 
                                                              <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                             & (0x3f0U 
                                                                > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                             ? 
                                                            vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                            [
                                                            (0x3fU 
                                                             & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                - (IData)(0x30U)))]
                                                             : 0ULL)
                                                            : 
                                                           ((2U 
                                                             & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                             ? 
                                                            (((0x3b0U 
                                                               <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                              & (0x3f0U 
                                                                 > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                              ? 
                                                             vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                             [
                                                             (0x3fU 
                                                              & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                 - (IData)(0x30U)))]
                                                              : 0ULL)
                                                             : 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? 
                                                             (((0x3b0U 
                                                                <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                               & (0x3f0U 
                                                                  > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                               ? 
                                                              vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                              [
                                                              (0x3fU 
                                                               & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                  - (IData)(0x30U)))]
                                                               : 0ULL)
                                                              : vlSelf->__PVT__csr_file_inst__DOT__satp_reg)))))))
                                                       : 
                                                      ((0x40U 
                                                        & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                        ? 
                                                       ((0x20U 
                                                         & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                         ? 
                                                        (((0x3b0U 
                                                           <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                          & (0x3f0U 
                                                             > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                          ? 
                                                         vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                         [
                                                         (0x3fU 
                                                          & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                             - (IData)(0x30U)))]
                                                          : 0ULL)
                                                         : 
                                                        ((0x10U 
                                                          & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                          ? 
                                                         (((0x3b0U 
                                                            <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                           & (0x3f0U 
                                                              > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                           ? 
                                                          vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                          [
                                                          (0x3fU 
                                                           & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                              - (IData)(0x30U)))]
                                                           : 0ULL)
                                                          : 
                                                         ((8U 
                                                           & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                           ? 
                                                          (((0x3b0U 
                                                             <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                            & (0x3f0U 
                                                               > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                            ? 
                                                           vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                           [
                                                           (0x3fU 
                                                            & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                               - (IData)(0x30U)))]
                                                            : 0ULL)
                                                           : 
                                                          ((4U 
                                                            & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                            ? 
                                                           ((2U 
                                                             & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                             ? 
                                                            (((0x3b0U 
                                                               <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                              & (0x3f0U 
                                                                 > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                              ? 
                                                             vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                             [
                                                             (0x3fU 
                                                              & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                 - (IData)(0x30U)))]
                                                              : 0ULL)
                                                             : 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? 
                                                             (((0x3b0U 
                                                                <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                               & (0x3f0U 
                                                                  > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                               ? 
                                                              vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                              [
                                                              (0x3fU 
                                                               & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                  - (IData)(0x30U)))]
                                                               : 0ULL)
                                                              : 
                                                             (0x222ULL 
                                                              & (vlSelf->__PVT__csr_file_inst__DOT__mip_reg 
                                                                 & vlSelf->__PVT__csr_file_inst__DOT__mideleg_reg))))
                                                            : 
                                                           ((2U 
                                                             & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                             ? 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? vlSelf->__PVT__csr_file_inst__DOT__stval_reg
                                                              : vlSelf->__PVT__csr_file_inst__DOT__scause_reg)
                                                             : 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? vlSelf->__PVT__csr_file_inst__DOT__sepc_reg
                                                              : vlSelf->__PVT__csr_file_inst__DOT__sscratch_reg))))))
                                                        : 
                                                       ((0x20U 
                                                         & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                         ? 
                                                        (((0x3b0U 
                                                           <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                          & (0x3f0U 
                                                             > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                          ? 
                                                         vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                         [
                                                         (0x3fU 
                                                          & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                             - (IData)(0x30U)))]
                                                          : 0ULL)
                                                         : 
                                                        ((0x10U 
                                                          & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                          ? 
                                                         (((0x3b0U 
                                                            <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                           & (0x3f0U 
                                                              > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                           ? 
                                                          vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                          [
                                                          (0x3fU 
                                                           & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                              - (IData)(0x30U)))]
                                                           : 0ULL)
                                                          : 
                                                         ((8U 
                                                           & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                           ? 
                                                          (((0x3b0U 
                                                             <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                            & (0x3f0U 
                                                               > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                            ? 
                                                           vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                           [
                                                           (0x3fU 
                                                            & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                               - (IData)(0x30U)))]
                                                            : 0ULL)
                                                           : 
                                                          ((4U 
                                                            & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                            ? 
                                                           ((2U 
                                                             & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                             ? 
                                                            (((0x3b0U 
                                                               <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                              & (0x3f0U 
                                                                 > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                              ? 
                                                             vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                             [
                                                             (0x3fU 
                                                              & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                 - (IData)(0x30U)))]
                                                              : 0ULL)
                                                             : 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? vlSelf->__PVT__csr_file_inst__DOT__stvec_reg
                                                              : 
                                                             (0x222ULL 
                                                              & (vlSelf->__PVT__csr_file_inst__DOT__mie_reg 
                                                                 & vlSelf->__PVT__csr_file_inst__DOT__mideleg_reg))))
                                                            : 
                                                           ((2U 
                                                             & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                             ? 
                                                            (((0x3b0U 
                                                               <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                              & (0x3f0U 
                                                                 > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                              ? 
                                                             vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                             [
                                                             (0x3fU 
                                                              & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                 - (IData)(0x30U)))]
                                                              : 0ULL)
                                                             : 
                                                            ((1U 
                                                              & (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr))
                                                              ? 
                                                             (((0x3b0U 
                                                                <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                               & (0x3f0U 
                                                                  > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                               ? 
                                                              vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                              [
                                                              (0x3fU 
                                                               & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                                  - (IData)(0x30U)))]
                                                               : 0ULL)
                                                              : 
                                                             (0x122ULL 
                                                              & vlSelf->__PVT__csr_file_inst__DOT__mstatus_reg)))))))))
                                                      : 
                                                     (((0x3b0U 
                                                        <= (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)) 
                                                       & (0x3f0U 
                                                          > (IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr)))
                                                       ? 
                                                      vlSelf->__PVT__csr_file_inst__DOT__pmpaddr_read_view
                                                      [
                                                      (0x3fU 
                                                       & ((IData)(vlSelf->__Vcellinp__csr_file_inst__csr_addr) 
                                                          - (IData)(0x30U)))]
                                                       : 0ULL)))));
    vlSelf->__PVT__csr_rdata_mem = ((IData)(vlSelf->__PVT__csr_file_inst__DOT__illegal_decode)
                                     ? 0ULL : vlSelf->__PVT__csr_file_inst__DOT__csrdata);
    vlSelf->__PVT__trap = ((~ (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__dont_trap)) 
                           & ((IData)(vlSelf->__PVT__csr_file_inst__DOT__valid_s_soft_S) 
                              | ((IData)(vlSelf->__PVT__csr_file_inst__DOT__valid_s_timer_S) 
                                 | ((IData)(vlSelf->__PVT__csr_file_inst__DOT__valid_s_ext_S) 
                                    | ((IData)(vlSelf->__PVT__csr_file_inst__DOT__valid_m_soft_M) 
                                       | ((IData)(vlSelf->__PVT__csr_file_inst__DOT__valid_m_timer_M) 
                                          | ((IData)(vlSelf->__PVT__csr_file_inst__DOT__valid_m_ext_M) 
                                             | ((IData)(vlSelf->__PVT__csr_file_inst__DOT__valid_s_ext_M) 
                                                | ((IData)(vlSelf->__PVT__csr_file_inst__DOT__valid_s_soft_M) 
                                                   | ((IData)(vlSelf->__PVT__csr_file_inst__DOT__valid_s_timer_M) 
                                                      | (IData)(vlSelf->__PVT__commit_exception)))))))))));
    vlSelf->__PVT__result_mem = ((0x80000U & vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U])
                                  ? 0ULL : (((((QData)((IData)(
                                                               vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[8U])) 
                                               << 0x2fU) 
                                              | (((QData)((IData)(
                                                                  vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[7U])) 
                                                  << 0xfU) 
                                                 | ((QData)((IData)(
                                                                    vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[6U])) 
                                                    >> 0x11U))) 
                                             & (- (QData)((IData)(vlSelf->__PVT__alu_to_reg_mem)))) 
                                            | (((((QData)((IData)(
                                                                  vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0x11U])) 
                                                  << 0x3dU) 
                                                 | (((QData)((IData)(
                                                                     vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0x10U])) 
                                                     << 0x1dU) 
                                                    | ((QData)((IData)(
                                                                       vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xfU])) 
                                                       >> 3U))) 
                                                & (- (QData)((IData)(
                                                                     (1U 
                                                                      & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                                                         >> 0x1aU)))))) 
                                               | (((((QData)((IData)(
                                                                     vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xaU])) 
                                                     << 0x2fU) 
                                                    | (((QData)((IData)(
                                                                        vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[9U])) 
                                                        << 0xfU) 
                                                       | ((QData)((IData)(
                                                                          vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[8U])) 
                                                          >> 0x11U))) 
                                                   & (- (QData)((IData)(
                                                                        (1U 
                                                                         & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                                                            >> 0x19U)))))) 
                                                  | (vlSelf->__PVT__csr_rdata_mem 
                                                     & (- (QData)((IData)(
                                                                          (1U 
                                                                           & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U] 
                                                                              >> 0x17U))))))))));
    vlSelf->__PVT__flush_div_ = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__core_halted) 
                                 | (IData)(vlSelf->__PVT__trap));
    vlSelf->__PVT__if1_if2_clr = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__core_halted) 
                                  | ((IData)(vlSelf->__PVT__trap) 
                                     | ((IData)(vlSelf->__PVT__trap_ret_mem) 
                                        | (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__dbg_ret))));
}

extern const VlUnpacked<CData/*0:0*/, 16> Vtb_top__ConstPool__TABLE_h824d7ecf_0;

VL_INLINE_OPT void Vtb_top_data_path__Pz1_D1000_I4000___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__7(Vtb_top_data_path__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+            Vtb_top_data_path__Pz1_D1000_I4000___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__7\n"); );
    // Init
    CData/*0:0*/ hptw__DOT____VdfgTmp_h5d786508__0;
    hptw__DOT____VdfgTmp_h5d786508__0 = 0;
    CData/*3:0*/ __Vtableidx1;
    __Vtableidx1 = 0;
    // Body
    vlSelf->__PVT__hptw_muxed_rw = ((9U != (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6))
                                     ? (((IData)(vlSelf->hptw__DOT____VdfgTmp_hccdf6906__0) 
                                         << 1U) | (0xaU 
                                                   == (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)))
                                     : (((IData)(vlSelf->__PVT__core_mem_read) 
                                         << 1U) | (IData)(vlSelf->__PVT__core_mem_write)));
    vlSelf->__PVT__hptw__DOT__hptwwrites__DOT__SetDirty 
        = ((~ (IData)((vlSelf->__PVT__PTE >> 7U))) 
           & ((IData)(vlSelf->__PVT__core_mem_write) 
              & (IData)(vlSelf->__PVT__hptw__DOT__DTLBWalk)));
    vlSelf->__PVT__dmmu__DOT__ReadNoAmoAccessM = (IData)(
                                                         (2U 
                                                          == (IData)(vlSelf->__PVT__hptw_muxed_rw)));
    vlSelf->__PVT__hptw_req_active = (IData)((0U != (IData)(vlSelf->__PVT__hptw_muxed_rw)));
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcontrol__DOT__PreUpdateDA 
        = (1U & ((~ ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits) 
                     >> 6U)) | ((~ ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits) 
                                    >> 7U)) & (IData)(vlSelf->__PVT__hptw_muxed_rw))));
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcontrol__DOT__TLBAccess 
        = (IData)((0U != (IData)(vlSelf->__PVT__hptw_muxed_rw)));
    vlSelf->__PVT__hptw__DOT__hptwwrites__DOT__AccessedPTE 
        = ((0xffffffffffffff00ULL & vlSelf->__PVT__PTE) 
           | (QData)((IData)((0x40U | ((0x80U & (((IData)(vlSelf->__PVT__hptw__DOT__hptwwrites__DOT__SetDirty) 
                                                  | (IData)(
                                                            (vlSelf->__PVT__PTE 
                                                             >> 7U))) 
                                                 << 7U)) 
                                       | (0x3fU & (IData)(vlSelf->__PVT__PTE)))))));
    vlSelf->__PVT__hptw__DOT__HPTWUpdateDA = ((((~ (IData)(
                                                           (4ULL 
                                                            == 
                                                            (6ULL 
                                                             & vlSelf->__PVT__PTE)))) 
                                                & (IData)(vlSelf->__PVT__PTE)) 
                                               & (IData)(vlSelf->__PVT__hptw__DOT__LeafPTE)) 
                                              & (((~ (IData)(
                                                             (vlSelf->__PVT__PTE 
                                                              >> 6U))) 
                                                  | (IData)(vlSelf->__PVT__hptw__DOT__hptwwrites__DOT__SetDirty)) 
                                                 & ((~ 
                                                     ((((~ (IData)(
                                                                   (vlSelf->__PVT__PTE 
                                                                    >> 4U))) 
                                                        & (0U 
                                                           == (IData)(vlSelf->__PVT__hptw__DOT__hptwwrites__DOT__EffectivePrivilegeMode))) 
                                                       | ((1U 
                                                           == (IData)(vlSelf->__PVT__hptw__DOT__hptwwrites__DOT__EffectivePrivilegeMode)) 
                                                          & ((IData)(
                                                                     (vlSelf->__PVT__PTE 
                                                                      >> 4U)) 
                                                             & ((~ (IData)(
                                                                           (vlSelf->__PVT__csr_file_inst__DOT__mstatus_reg 
                                                                            >> 0x12U))) 
                                                                & (IData)(vlSelf->__PVT__hptw__DOT__DTLBWalk))))) 
                                                      | (((IData)(vlSelf->__PVT__hptw__DOT__DTLBWalk)
                                                           ? 
                                                          (((IData)(vlSelf->__PVT__core_mem_read) 
                                                            & ((~ (IData)(
                                                                          (vlSelf->__PVT__PTE 
                                                                           >> 1U))) 
                                                               & ((~ (IData)(
                                                                             (vlSelf->__PVT__csr_file_inst__DOT__mstatus_reg 
                                                                              >> 0x13U))) 
                                                                  | (~ (IData)(
                                                                               (vlSelf->__PVT__PTE 
                                                                                >> 3U)))))) 
                                                           | ((~ (IData)(
                                                                         (vlSelf->__PVT__PTE 
                                                                          >> 2U))) 
                                                              & (IData)(vlSelf->__PVT__core_mem_write)))
                                                           : 
                                                          (~ (IData)(
                                                                     (vlSelf->__PVT__PTE 
                                                                      >> 3U)))) 
                                                         | ((IData)(vlSelf->__PVT__hptw__DOT__hptwwrites__DOT__UpperBitsUnequalD) 
                                                            | ((~ (IData)(vlSelf->__PVT__PTE)) 
                                                               | (((4U 
                                                                    == (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)) 
                                                                   & (0U 
                                                                      != 
                                                                      (0x7ffffffU 
                                                                       & (IData)(
                                                                                (vlSelf->__PVT__PTE 
                                                                                >> 0xaU))))) 
                                                                  | (((2U 
                                                                       == (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)) 
                                                                      & (0U 
                                                                         != 
                                                                         (0x3ffffU 
                                                                          & (IData)(
                                                                                (vlSelf->__PVT__PTE 
                                                                                >> 0xaU))))) 
                                                                     | ((0U 
                                                                         == (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)) 
                                                                        & (0U 
                                                                           != 
                                                                           (0x1ffU 
                                                                            & (IData)(
                                                                                (vlSelf->__PVT__PTE 
                                                                                >> 0xaU)))))))))))) 
                                                    & (IData)(
                                                              (vlSelf->__PVT__csr_file_inst__DOT__menvcfg_reg 
                                                               >> 0x3dU)))));
    if ((2U & (IData)(vlSelf->__PVT__state_q))) {
        vlSelf->__PVT__dummy_ack = ((1U & (~ (IData)(vlSelf->__PVT__state_q))) 
                                    && (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dcache_inst__u_core.__PVT__inport_ack_r));
    } else if ((1U & (~ (IData)(vlSelf->__PVT__state_q)))) {
        if (vlSelf->__PVT__hptw_req_active) {
            vlSelf->__PVT__dummy_ack = 0U;
        }
    }
    vlSelf->__VdfgTmp_hee5a6bb2__0 = ((IData)(vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcontrol__DOT__TLBAccess) 
                                      & (5U >> (3U 
                                                & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU] 
                                                   >> 0x16U))));
    vlSelf->__VdfgTmp_hee684131__0 = ((IData)(vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcontrol__DOT__TLBAccess) 
                                      & (4U >> (3U 
                                                & (vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xcU] 
                                                   >> 0x16U))));
    vlSelf->__PVT__hptw__DOT__UpdatePTE = ((8U == (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)) 
                                           & (IData)(vlSelf->__PVT__hptw__DOT__HPTWUpdateDA));
    hptw__DOT____VdfgTmp_h5d786508__0 = ((~ (IData)(vlSelf->__PVT__hptw__DOT__HPTWUpdateDA)) 
                                         & (8U == (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)));
    vlSelf->__Vcellinp__lsu_inst__mem_ack_mem_i = (
                                                   (9U 
                                                    == (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)) 
                                                   & (IData)(vlSelf->__PVT__dummy_ack));
    __Vtableidx1 = (((IData)(vlSelf->__PVT__hptw_req_active) 
                     << 3U) | (((IData)(vlSelf->__PVT__dummy_ack) 
                                << 2U) | (IData)(vlSelf->__PVT__state_q)));
    vlSelf->__PVT__hptw_pipeline_stall = Vtb_top__ConstPool__TABLE_h824d7ecf_0
        [__Vtableidx1];
    vlSelf->__PVT__ITLBWriteF = ((~ (IData)(vlSelf->__PVT__hptw__DOT__DTLBWalk)) 
                                 & (IData)(hptw__DOT____VdfgTmp_h5d786508__0));
    vlSelf->__PVT__DTLBWriteM = ((IData)(hptw__DOT____VdfgTmp_h5d786508__0) 
                                 & (IData)(vlSelf->__PVT__hptw__DOT__DTLBWalk));
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
        = (vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__WriteLines 
           & (- (IData)((IData)(vlSelf->__PVT__ITLBWriteF))));
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__WriteEnables 
        = (vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__WriteLines 
           & (- (IData)((IData)(vlSelf->__PVT__DTLBWriteM))));
}

VL_INLINE_OPT void Vtb_top_data_path__Pz1_D1000_I4000___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__8(Vtb_top_data_path__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+            Vtb_top_data_path__Pz1_D1000_I4000___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__8\n"); );
    // Init
    CData/*0:0*/ iadu_inst__DOT____VdfgExtracted_h5bf48766__0;
    iadu_inst__DOT____VdfgExtracted_h5bf48766__0 = 0;
    VlWide<3>/*95:0*/ __Vtemp_2;
    VlWide<3>/*95:0*/ __Vtemp_3;
    VlWide<3>/*95:0*/ __Vtemp_4;
    VlWide<3>/*95:0*/ __Vtemp_5;
    // Body
    vlSelf->__PVT__inst_if2 = ((IData)(vlSelf->__PVT__if_id_reg_en_ff_inst__DOT__n_bit_reg)
                                ? vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__inst_if
                                : vlSelf->__PVT__if2_reg__DOT__n_bit_reg);
    iadu_inst__DOT____VdfgExtracted_h5bf48766__0 = 
        ((~ (IData)(vlSelf->__PVT__iadu_inst__DOT__its_a_jump)) 
         & (3U != (3U & (vlSelf->__PVT__inst_if2 >> 0x10U))));
    vlSelf->__PVT__iadu_inst__DOT__decomp_in = (0xffffU 
                                                & vlSelf->__PVT__inst_if2);
    vlSelf->__PVT__prv_fetch_busy = 0U;
    vlSelf->__PVT__iadu_inst__DOT__decomp_out = 0U;
    if ((0U == (IData)(vlSelf->__PVT__iadu_inst__DOT__state))) {
        if ((1U & (IData)((vlSelf->__PVT__if1_if2_reg__DOT__n_bit_reg 
                           >> 1U)))) {
            vlSelf->__PVT__iadu_inst__DOT__decomp_in 
                = (vlSelf->__PVT__inst_if2 >> 0x10U);
        }
    } else {
        vlSelf->__PVT__iadu_inst__DOT__decomp_in = 
            ((1U == (IData)(vlSelf->__PVT__iadu_inst__DOT__state))
              ? 0U : ((2U == (IData)(vlSelf->__PVT__iadu_inst__DOT__state))
                       ? (vlSelf->__PVT__iadu_inst__DOT__inst_reg__DOT__n_bit_reg 
                          >> 0x10U) : 0U));
    }
    if (((((((((0U == ((0x1cU & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                 >> 0xbU)) | (3U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in)))) 
               | (8U == ((0x1cU & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                   >> 0xbU)) | (3U 
                                                & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))))) 
              | (0xcU == ((0x1cU & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                    >> 0xbU)) | (3U 
                                                 & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))))) 
             | (0x18U == ((0x1cU & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                    >> 0xbU)) | (3U 
                                                 & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))))) 
            | (0x1cU == ((0x1cU & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                   >> 0xbU)) | (3U 
                                                & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))))) 
           | (1U == ((0x1cU & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                               >> 0xbU)) | (3U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))))) 
          | (5U == ((0x1cU & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                              >> 0xbU)) | (3U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))))) 
         | (9U == ((0x1cU & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                             >> 0xbU)) | (3U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in)))))) {
        if ((0U == ((0x1cU & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                              >> 0xbU)) | (3U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))))) {
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = (0x13U | (0xffffff80U & vlSelf->__PVT__iadu_inst__DOT__decomp_out));
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = (0x400U | ((0xffff807fU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                             | (0x380U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                          << 5U))));
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = (0x10000U | (0xfff07fffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out));
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = ((0xfffffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                   | ((0x3c000000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                      << 0x13U)) | 
                      ((0x3000000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                      << 0xdU)) | (
                                                   (0x800000U 
                                                    & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                       << 0x12U)) 
                                                   | (0x400000U 
                                                      & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                         << 0x10U))))));
        } else if ((8U == ((0x1cU & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                     >> 0xbU)) | (3U 
                                                  & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))))) {
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = (3U | (0xffffff80U & vlSelf->__PVT__iadu_inst__DOT__decomp_out));
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = (0x2400U | ((0xffff807fU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                              | (0x380U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                           << 5U))));
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = (0x40000U | ((0xfff07fffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                               | (0x38000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                              << 8U))));
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = ((0xfffffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                   | ((0x4000000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                     << 0x15U)) | (
                                                   (0x3800000U 
                                                    & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                       << 0xdU)) 
                                                   | (0x400000U 
                                                      & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                         << 0x10U)))));
        } else if ((0xcU == ((0x1cU & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                       >> 0xbU)) | 
                             (3U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))))) {
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = (3U | (0xffffff80U & vlSelf->__PVT__iadu_inst__DOT__decomp_out));
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = (0x3400U | ((0xffff807fU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                              | (0x380U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                           << 5U))));
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = (0x40000U | ((0xfff07fffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                               | (0x38000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                              << 8U))));
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = ((0xfffffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                   | ((0xc000000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                     << 0x15U)) | (0x3800000U 
                                                   & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                      << 0xdU))));
        } else if ((0x18U == ((0x1cU & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                        >> 0xbU)) | 
                              (3U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))))) {
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = (0x23U | (0xffffff80U & vlSelf->__PVT__iadu_inst__DOT__decomp_out));
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = ((0xfffff07fU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                   | ((0xc00U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in)) 
                      | (0x200U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                   << 3U))));
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = (0x42000U | ((0xfff00fffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                               | (0x38000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                              << 8U))));
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = (0x800000U | ((0xfe0fffffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                                | (0x700000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                << 0x12U))));
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = ((0x1ffffffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                   | ((0x4000000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                     << 0x15U)) | (0x2000000U 
                                                   & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                      << 0xdU))));
        } else if ((0x1cU == ((0x1cU & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                        >> 0xbU)) | 
                              (3U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))))) {
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = (0x23U | (0xffffff80U & vlSelf->__PVT__iadu_inst__DOT__decomp_out));
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = (0x3000U | ((0xffff807fU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                              | (0xc00U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))));
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = (0x840000U | ((0xfe007fffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                                | ((0x700000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                 << 0x12U)) 
                                   | (0x38000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                  << 8U)))));
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = ((0x1ffffffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                   | ((0xc000000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                     << 0x15U)) | (0x2000000U 
                                                   & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                      << 0xdU))));
        } else if ((1U == ((0x1cU & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                     >> 0xbU)) | (3U 
                                                  & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))))) {
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = (0x13U | ((0xffff8000U & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                            | (0xf80U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))));
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = ((0xfff07fffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                   | (0xf8000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                  << 8U)));
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = ((0xfffffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                   | (((- (IData)((1U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                         >> 0xcU)))) 
                       << 0x1aU) | ((0x2000000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                   << 0xdU)) 
                                    | (0x1f00000U & 
                                       ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                        << 0x12U)))));
        } else if ((5U == ((0x1cU & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                     >> 0xbU)) | (3U 
                                                  & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))))) {
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = (0x1bU | ((0xffff8000U & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                            | (0xf80U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))));
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = ((0xfff07fffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                   | (0xf8000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                  << 8U)));
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = ((0xfffffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                   | (((- (IData)((1U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                         >> 0xcU)))) 
                       << 0x1aU) | ((0x2000000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                   << 0xdU)) 
                                    | (0x1f00000U & 
                                       ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                        << 0x12U)))));
        } else {
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = (0x13U | ((0xffff8000U & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                            | (0xf80U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))));
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = (0xfff07fffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out);
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = ((0xfffffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                   | (((- (IData)((1U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                         >> 0xcU)))) 
                       << 0x1aU) | ((0x2000000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                   << 0xdU)) 
                                    | (0x1f00000U & 
                                       ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                        << 0x12U)))));
        }
    } else if (((((((((0xdU == ((0x1cU & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                          >> 0xbU)) 
                                | (3U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in)))) 
                      | (0x11U == ((0x1cU & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                             >> 0xbU)) 
                                   | (3U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))))) 
                     | (0x15U == ((0x1cU & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                            >> 0xbU)) 
                                  | (3U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))))) 
                    | (0x19U == ((0x1cU & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                           >> 0xbU)) 
                                 | (3U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))))) 
                   | (0x1dU == ((0x1cU & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                          >> 0xbU)) 
                                | (3U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))))) 
                  | (2U == ((0x1cU & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                      >> 0xbU)) | (3U 
                                                   & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))))) 
                 | (0xaU == ((0x1cU & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                       >> 0xbU)) | 
                             (3U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))))) 
                | (0xeU == ((0x1cU & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                      >> 0xbU)) | (3U 
                                                   & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in)))))) {
        if ((0xdU == ((0x1cU & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                >> 0xbU)) | (3U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))))) {
            if ((2U == (0x1fU & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                 >> 7U)))) {
                vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                    = (0x10113U | (0xfff00000U & vlSelf->__PVT__iadu_inst__DOT__decomp_out));
                vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                    = ((0xfffffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                       | (((- (IData)((1U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                             >> 0xcU)))) 
                           << 0x1dU) | ((0x18000000U 
                                         & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                            << 0x18U)) 
                                        | ((0x4000000U 
                                            & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                               << 0x15U)) 
                                           | ((0x2000000U 
                                               & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                  << 0x17U)) 
                                              | (0x1000000U 
                                                 & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                    << 0x12U)))))));
            } else {
                vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                    = (0x37U | ((0xfffff000U & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                                | (0xf80U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))));
                vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                    = ((0xfffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                       | (((- (IData)((1U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                             >> 0xcU)))) 
                           << 0x12U) | ((0x20000U & 
                                         ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                          << 5U)) | 
                                        (0x1f000U & 
                                         ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                          << 0xaU)))));
            }
        } else if ((0x11U == ((0x1cU & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                        >> 0xbU)) | 
                              (3U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))))) {
            if ((0x800U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))) {
                if ((0x400U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))) {
                    if ((0x40U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))) {
                        if ((0x20U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))) {
                            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                                = (0x33U | (0xffffff80U 
                                            & vlSelf->__PVT__iadu_inst__DOT__decomp_out));
                            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                                = (0x7400U | ((0xffff807fU 
                                               & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                                              | (0x380U 
                                                 & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))));
                            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                                = (0x40000U | ((0xfff07fffU 
                                                & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                                               | (0x38000U 
                                                  & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                     << 8U))));
                            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                                = (0x800000U | ((0xfffffU 
                                                 & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                                                | (0x700000U 
                                                   & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                      << 0x12U))));
                        } else {
                            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                                = (0x33U | (0xffffff80U 
                                            & vlSelf->__PVT__iadu_inst__DOT__decomp_out));
                            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                                = (0x6400U | ((0xffff807fU 
                                               & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                                              | (0x380U 
                                                 & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))));
                            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                                = (0x40000U | ((0xfff07fffU 
                                                & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                                               | (0x38000U 
                                                  & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                     << 8U))));
                            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                                = (0x800000U | ((0xfffffU 
                                                 & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                                                | (0x700000U 
                                                   & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                      << 0x12U))));
                        }
                    } else if ((0x20U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))) {
                        if ((0x1000U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))) {
                            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                                = (0x3bU | (0xffffff80U 
                                            & vlSelf->__PVT__iadu_inst__DOT__decomp_out));
                            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                                = (0x400U | ((0xffff807fU 
                                              & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                                             | (0x380U 
                                                & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))));
                            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                                = (0x40000U | ((0xfff07fffU 
                                                & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                                               | (0x38000U 
                                                  & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                     << 8U))));
                            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                                = (0x800000U | ((0xfffffU 
                                                 & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                                                | (0x700000U 
                                                   & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                      << 0x12U))));
                        } else {
                            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                                = (0x33U | (0xffffff80U 
                                            & vlSelf->__PVT__iadu_inst__DOT__decomp_out));
                            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                                = (0x4400U | ((0xffff807fU 
                                               & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                                              | (0x380U 
                                                 & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))));
                            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                                = (0x40000U | ((0xfff07fffU 
                                                & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                                               | (0x38000U 
                                                  & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                     << 8U))));
                            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                                = (0x800000U | ((0xfffffU 
                                                 & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                                                | (0x700000U 
                                                   & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                      << 0x12U))));
                        }
                    } else if ((0x1000U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))) {
                        vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                            = (0x3bU | (0xffffff80U 
                                        & vlSelf->__PVT__iadu_inst__DOT__decomp_out));
                        vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                            = (0x400U | ((0xffff807fU 
                                          & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                                         | (0x380U 
                                            & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))));
                        vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                            = (0x40000U | ((0xfff07fffU 
                                            & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                                           | (0x38000U 
                                              & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                 << 8U))));
                        vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                            = (0x40800000U | ((0xfffffU 
                                               & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                                              | (0x700000U 
                                                 & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                    << 0x12U))));
                    } else {
                        vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                            = (0x33U | (0xffffff80U 
                                        & vlSelf->__PVT__iadu_inst__DOT__decomp_out));
                        vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                            = (0x400U | ((0xffff807fU 
                                          & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                                         | (0x380U 
                                            & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))));
                        vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                            = (0x40000U | ((0xfff07fffU 
                                            & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                                           | (0x38000U 
                                              & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                 << 8U))));
                        vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                            = (0x40800000U | ((0xfffffU 
                                               & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                                              | (0x700000U 
                                                 & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                    << 0x12U))));
                    }
                } else {
                    vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                        = (0x13U | (0xffffff80U & vlSelf->__PVT__iadu_inst__DOT__decomp_out));
                    vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                        = (0x7400U | ((0xffff807fU 
                                       & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                                      | (0x380U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))));
                    vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                        = (0x40000U | ((0xfff07fffU 
                                        & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                                       | (0x38000U 
                                          & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                             << 8U))));
                    vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                        = ((0xfffffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                           | (((- (IData)((1U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                 >> 0xcU)))) 
                               << 0x1aU) | ((0x2000000U 
                                             & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                << 0xdU)) 
                                            | (0x1f00000U 
                                               & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                  << 0x12U)))));
                }
            } else if ((0x400U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))) {
                vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                    = (0x13U | (0xffffff80U & vlSelf->__PVT__iadu_inst__DOT__decomp_out));
                vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                    = (0x5400U | ((0xffff807fU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                                  | (0x380U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))));
                vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                    = (0x40000U | ((0xfff07fffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                                   | (0x38000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                  << 8U))));
                vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                    = (0x40000000U | ((0xfffffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                                      | ((0x2000000U 
                                          & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                             << 0xdU)) 
                                         | (0x1f00000U 
                                            & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                               << 0x12U)))));
            } else {
                vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                    = (0x13U | (0xffffff80U & vlSelf->__PVT__iadu_inst__DOT__decomp_out));
                vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                    = (0x5400U | ((0xffff807fU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                                  | (0x380U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))));
                vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                    = (0x40000U | ((0xfff07fffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                                   | (0x38000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                  << 8U))));
                vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                    = ((0xfffffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                       | ((0x2000000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                         << 0xdU)) 
                          | (0x1f00000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                           << 0x12U))));
            }
        } else if ((0x15U == ((0x1cU & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                        >> 0xbU)) | 
                              (3U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))))) {
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = (0x6fU | ((0xfff00000U & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                            | (0xff000U & ((- (IData)(
                                                      (1U 
                                                       & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                          >> 0xcU)))) 
                                           << 0xcU))));
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = ((0xffefffffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                   | (0x100000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                   << 8U)));
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = ((0x801fffffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                   | ((0x40000000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                      << 0x16U)) | 
                      ((0x30000000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                       << 0x13U)) | 
                       ((0x8000000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                       << 0x15U)) | 
                        ((0x4000000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                        << 0x13U)) 
                         | ((0x2000000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                           << 0x17U)) 
                            | ((0x1000000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                              << 0xdU)) 
                               | (0xe00000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                               << 0x12U)))))))));
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = ((0x7fffffffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                   | (0x80000000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                     << 0x13U)));
        } else if ((0x19U == ((0x1cU & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                        >> 0xbU)) | 
                              (3U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))))) {
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = (0x63U | (0xffffff80U & vlSelf->__PVT__iadu_inst__DOT__decomp_out));
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = ((0xfffff07fU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                   | ((0xc00U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in)) 
                      | ((0x300U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                    << 5U)) | (0x80U 
                                               & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                  >> 5U)))));
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = (0xffff8fffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out);
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = (0x40000U | ((0xfe007fffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                               | (0x38000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                              << 8U))));
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = ((0x1ffffffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                   | (((- (IData)((1U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                         >> 0xcU)))) 
                       << 0x1dU) | ((0x10000000U & 
                                     ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                      << 0x10U)) | 
                                    ((0xc000000U & 
                                      ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                       << 0x15U)) | 
                                     (0x2000000U & 
                                      ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                       << 0x17U))))));
        } else if ((0x1dU == ((0x1cU & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                        >> 0xbU)) | 
                              (3U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))))) {
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = (0x63U | (0xffffff80U & vlSelf->__PVT__iadu_inst__DOT__decomp_out));
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = ((0xfffff07fU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                   | ((0xc00U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in)) 
                      | ((0x300U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                    << 5U)) | (0x80U 
                                               & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                  >> 5U)))));
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = (0x1000U | (0xffff8fffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out));
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = (0x40000U | ((0xfe007fffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                               | (0x38000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                              << 8U))));
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = ((0x1ffffffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                   | (((- (IData)((1U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                         >> 0xcU)))) 
                       << 0x1dU) | ((0x10000000U & 
                                     ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                      << 0x10U)) | 
                                    ((0xc000000U & 
                                      ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                       << 0x15U)) | 
                                     (0x2000000U & 
                                      ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                       << 0x17U))))));
        } else if ((2U == ((0x1cU & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                     >> 0xbU)) | (3U 
                                                  & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))))) {
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = (0x1013U | ((0xffff8000U & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                              | (0xf80U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))));
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = ((0xfff07fffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                   | (0xf8000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                  << 8U)));
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = ((0xfffffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                   | ((0x2000000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                     << 0xdU)) | (0x1f00000U 
                                                  & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                     << 0x12U))));
        } else if ((0xaU == ((0x1cU & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                       >> 0xbU)) | 
                             (3U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))))) {
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = (0x2003U | ((0xffff8000U & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                              | (0xf80U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))));
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = (0x10000U | (0xfff07fffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out));
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = ((0xfffffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                   | ((0xc000000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                     << 0x18U)) | (
                                                   (0x2000000U 
                                                    & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                       << 0xdU)) 
                                                   | (0x1c00000U 
                                                      & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                         << 0x12U)))));
        } else {
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = (0x3003U | ((0xffff8000U & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                              | (0xf80U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))));
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = (0x10000U | (0xfff07fffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out));
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = ((0xfffffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                   | ((0x1c000000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                      << 0x18U)) | 
                      ((0x2000000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                      << 0xdU)) | (0x1800000U 
                                                   & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                      << 0x12U)))));
        }
    } else if ((0x12U == ((0x1cU & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                    >> 0xbU)) | (3U 
                                                 & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))))) {
        if ((0x1000U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))) {
            if ((0x1000U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))) {
                if ((0U == (0x1fU & (((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                      >> 7U) | ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                >> 2U))))) {
                    vlSelf->__PVT__iadu_inst__DOT__decomp_out = 0x100073U;
                } else if ((0U == (0x1fU & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                            >> 2U)))) {
                    vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                        = (0xe7U | (0xf8000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                << 8U)));
                } else {
                    vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                        = (0x33U | ((0xffff8000U & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                                    | (0xf80U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))));
                    vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                        = ((0x7fffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                           | ((0x1f00000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                             << 0x12U)) 
                              | (0xf8000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                             << 8U))));
                }
            }
        } else if ((0U == (0x1fU & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                    >> 2U)))) {
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = (0x67U | (0xf8000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                        << 8U)));
        } else {
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = (0x33U | ((0xffff8000U & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                            | (0xf80U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))));
            vlSelf->__PVT__iadu_inst__DOT__decomp_out 
                = ((0x7fffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                   | (0x1f00000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                    << 0x12U)));
        }
    } else if ((0x1aU == ((0x1cU & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                    >> 0xbU)) | (3U 
                                                 & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))))) {
        vlSelf->__PVT__iadu_inst__DOT__decomp_out = 
            (0x23U | (0xffffff80U & vlSelf->__PVT__iadu_inst__DOT__decomp_out));
        vlSelf->__PVT__iadu_inst__DOT__decomp_out = 
            (0x2000U | ((0xffff807fU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                        | (0xe00U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))));
        vlSelf->__PVT__iadu_inst__DOT__decomp_out = 
            (0x10000U | ((0xfe007fffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                         | (0x1f00000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                          << 0x12U))));
        vlSelf->__PVT__iadu_inst__DOT__decomp_out = 
            ((0x1ffffffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
             | ((0xc000000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                               << 0x13U)) | (0x2000000U 
                                             & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                << 0xdU))));
    } else if ((0x1eU == ((0x1cU & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                    >> 0xbU)) | (3U 
                                                 & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))))) {
        vlSelf->__PVT__iadu_inst__DOT__decomp_out = 
            (0x23U | (0xffffff80U & vlSelf->__PVT__iadu_inst__DOT__decomp_out));
        vlSelf->__PVT__iadu_inst__DOT__decomp_out = 
            (0x10000U | (0xfff07fffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out));
        vlSelf->__PVT__iadu_inst__DOT__decomp_out = 
            (0x3000U | ((0xffff807fU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
                        | (0xc00U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))));
        vlSelf->__PVT__iadu_inst__DOT__decomp_out = 
            ((0xfe0fffffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
             | (0x1f00000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                              << 0x12U)));
        vlSelf->__PVT__iadu_inst__DOT__decomp_out = 
            ((0x1ffffffU & vlSelf->__PVT__iadu_inst__DOT__decomp_out) 
             | ((0x1c000000U & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                << 0x13U)) | (0x2000000U 
                                              & ((IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in) 
                                                 << 0xdU))));
    }
    vlSelf->iadu_inst__DOT____VdfgExtracted_hf29198e5__0 
        = ((0U != (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in)) 
           & (3U != (3U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in))));
    vlSelf->__PVT__hold_pc = 0U;
    if ((0U == (IData)(vlSelf->__PVT__iadu_inst__DOT__state))) {
        vlSelf->__PVT__iadu_inst__DOT__next_state = 
            ((IData)(vlSelf->__PVT__iadu_inst__DOT__its_a_jump)
              ? 0U : ((1U & (IData)((vlSelf->__PVT__if1_if2_reg__DOT__n_bit_reg 
                                     >> 1U))) ? ((3U 
                                                  != 
                                                  (3U 
                                                   & (vlSelf->__PVT__inst_if2 
                                                      >> 0x10U)))
                                                  ? 0U
                                                  : 1U)
                       : ((IData)(vlSelf->iadu_inst__DOT____VdfgExtracted_hf29198e5__0)
                           ? ((3U != (3U & (vlSelf->__PVT__inst_if2 
                                            >> 0x10U)))
                               ? 2U : 1U) : 0U)));
        if ((1U & (~ (IData)((vlSelf->__PVT__if1_if2_reg__DOT__n_bit_reg 
                              >> 1U))))) {
            if (vlSelf->iadu_inst__DOT____VdfgExtracted_hf29198e5__0) {
                vlSelf->__PVT__hold_pc = iadu_inst__DOT____VdfgExtracted_h5bf48766__0;
            }
        }
        vlSelf->__PVT__increment_pc_by_2 = 0U;
        if ((1U & (IData)((vlSelf->__PVT__if1_if2_reg__DOT__n_bit_reg 
                           >> 1U)))) {
            if ((3U == (3U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in)))) {
                vlSelf->__PVT__prv_fetch_busy = 1U;
            }
            if ((3U != (3U & (IData)(vlSelf->__PVT__iadu_inst__DOT__decomp_in)))) {
                vlSelf->__PVT__is_comp_if2 = 1U;
                vlSelf->__PVT__inst_if2_uncomp = vlSelf->__PVT__iadu_inst__DOT__decomp_out;
                vlSelf->__PVT__increment_pc_by_2 = 1U;
            } else {
                vlSelf->__PVT__is_comp_if2 = 0U;
                vlSelf->__PVT__inst_if2_uncomp = 0U;
            }
        } else if (vlSelf->iadu_inst__DOT____VdfgExtracted_hf29198e5__0) {
            vlSelf->__PVT__is_comp_if2 = 1U;
            vlSelf->__PVT__inst_if2_uncomp = vlSelf->__PVT__iadu_inst__DOT__decomp_out;
            vlSelf->__PVT__increment_pc_by_2 = 0U;
        } else {
            vlSelf->__PVT__is_comp_if2 = 0U;
            vlSelf->__PVT__inst_if2_uncomp = vlSelf->__PVT__inst_if2;
        }
    } else {
        vlSelf->__PVT__is_comp_if2 = ((1U != (IData)(vlSelf->__PVT__iadu_inst__DOT__state)) 
                                      && (2U == (IData)(vlSelf->__PVT__iadu_inst__DOT__state)));
        vlSelf->__PVT__hold_pc = ((1U == (IData)(vlSelf->__PVT__iadu_inst__DOT__state)) 
                                  && (IData)(iadu_inst__DOT____VdfgExtracted_h5bf48766__0));
        vlSelf->__PVT__increment_pc_by_2 = 0U;
        if ((1U == (IData)(vlSelf->__PVT__iadu_inst__DOT__state))) {
            vlSelf->__PVT__iadu_inst__DOT__next_state 
                = ((IData)(vlSelf->__PVT__iadu_inst__DOT__its_a_jump)
                    ? 0U : ((3U != (3U & (vlSelf->__PVT__inst_if2 
                                          >> 0x10U)))
                             ? 2U : 1U));
            vlSelf->__PVT__inst_if2_uncomp = ((vlSelf->__PVT__inst_if2 
                                               << 0x10U) 
                                              | (vlSelf->__PVT__iadu_inst__DOT__inst_reg__DOT__n_bit_reg 
                                                 >> 0x10U));
            vlSelf->__PVT__increment_pc_by_2 = (1U 
                                                & (IData)(
                                                          (vlSelf->__PVT__if1_if2_reg__DOT__n_bit_reg 
                                                           >> 1U)));
        } else {
            vlSelf->__PVT__iadu_inst__DOT__next_state = 0U;
            if ((2U == (IData)(vlSelf->__PVT__iadu_inst__DOT__state))) {
                vlSelf->__PVT__inst_if2_uncomp = vlSelf->__PVT__iadu_inst__DOT__decomp_out;
                vlSelf->__PVT__increment_pc_by_2 = 0U;
            } else {
                vlSelf->__PVT__inst_if2_uncomp = 0U;
            }
        }
    }
    if (vlSelf->__PVT__iadu_inst__DOT__flushed_sticky) {
        vlSelf->__PVT__prv_fetch_busy = 0U;
        vlSelf->__PVT__is_comp_if2 = 0U;
        vlSelf->__PVT__inst_if2_uncomp = 0U;
        vlSelf->__PVT__hold_pc = 0U;
        vlSelf->__PVT__increment_pc_by_2 = 0U;
    }
    vlSelf->__Vcellinp__if1_if2_reg__data_i = ((IData)(vlSelf->__PVT__increment_pc_by_2)
                                                ? (vlSelf->__PVT__PC_inst__DOT__n_bit_reg 
                                                   - 2ULL)
                                                : vlSelf->__PVT__PC_inst__DOT__n_bit_reg);
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcontrol__DOT__vm64check__DOT__genblk1__DOT__eq_63_47 
        = (1U & ((~ (IData)((0U != (0x1ffffU & (IData)(
                                                       (vlSelf->__Vcellinp__if1_if2_reg__data_i 
                                                        >> 0x2fU)))))) 
                 | (0x1ffffU == (0x1ffffU & (IData)(
                                                    (vlSelf->__Vcellinp__if1_if2_reg__data_i 
                                                     >> 0x2fU))))));
    __Vtemp_2[0U] = (IData)((0xfffffffffffffffcULL 
                             & vlSelf->__PVT__tvec));
    __Vtemp_2[1U] = (IData)(((0xfffffffffffffffcULL 
                              & vlSelf->__PVT__tvec) 
                             >> 0x20U));
    __Vtemp_2[2U] = 0U;
    __Vtemp_3[0U] = vlSelf->__PVT__trap_cause;
    __Vtemp_3[1U] = 0U;
    __Vtemp_3[2U] = 0U;
    VL_SHIFTL_WWI(65,65,32, __Vtemp_4, __Vtemp_3, 2U);
    VL_ADD_W(3, __Vtemp_5, __Vtemp_2, __Vtemp_4);
    vlSelf->__PVT__next_pc_if1 = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__dbg_ret)
                                   ? vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__u_core_dbg_fsm__DOT__dpc
                                   : ((IData)(vlSelf->__PVT__trap)
                                       ? (((QData)((IData)(
                                                           (((~ (IData)(vlSelf->__PVT__exception_mem)) 
                                                             & (1U 
                                                                == 
                                                                (3U 
                                                                 & (IData)(vlSelf->__PVT__tvec))))
                                                             ? 
                                                            __Vtemp_5[1U]
                                                             : (IData)(
                                                                       ((0xfffffffffffffffcULL 
                                                                         & vlSelf->__PVT__tvec) 
                                                                        >> 0x20U))))) 
                                           << 0x20U) 
                                          | (QData)((IData)(
                                                            (((~ (IData)(vlSelf->__PVT__exception_mem)) 
                                                              & (1U 
                                                                 == 
                                                                 (3U 
                                                                  & (IData)(vlSelf->__PVT__tvec))))
                                                              ? 
                                                             __Vtemp_5[0U]
                                                              : (IData)(
                                                                        (0xfffffffffffffffcULL 
                                                                         & vlSelf->__PVT__tvec))))))
                                       : ((IData)(vlSelf->__PVT__trap_ret_mem)
                                           ? ((0x200000U 
                                               & vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[1U])
                                               ? vlSelf->__PVT__csr_file_inst__DOT__mepc_reg
                                               : vlSelf->__PVT__csr_file_inst__DOT__sepc_reg)
                                           : ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst.__PVT__controller_inst__DOT__branch_hazard)
                                               ? (((QData)((IData)(
                                                                   vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xfU])) 
                                                   << 0x3dU) 
                                                  | (((QData)((IData)(
                                                                      vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xeU])) 
                                                      << 0x1dU) 
                                                     | ((QData)((IData)(
                                                                        vlSelf->__PVT__exe_mem_reg__DOT__n_bit_reg[0xdU])) 
                                                        >> 3U)))
                                               : ((IData)(vlSelf->__PVT__hold_pc)
                                                   ? vlSelf->__Vcellinp__if1_if2_reg__data_i
                                                   : 
                                                  (4ULL 
                                                   + vlSelf->__Vcellinp__if1_if2_reg__data_i))))));
    vlSelf->__PVT__hptw__DOT__TranslationVAdr = ((IData)(vlSelf->__PVT__hptw__DOT__DTLBWalk)
                                                  ? vlSelf->hptw__DOT____Vcellinp__vadrmux____pinNumber2
                                                  : vlSelf->__Vcellinp__if1_if2_reg__data_i);
    vlSelf->__PVT__hptw__DOT__hptwwrites__DOT__vm64check__DOT__genblk1__DOT__eq_63_47 
        = (1U & ((~ (IData)((0U != (0x1ffffU & (IData)(
                                                       (vlSelf->__PVT__hptw__DOT__TranslationVAdr 
                                                        >> 0x2fU)))))) 
                 | (0x1ffffU == (0x1ffffU & (IData)(
                                                    (vlSelf->__PVT__hptw__DOT__TranslationVAdr 
                                                     >> 0x2fU))))));
    vlSelf->__PVT__hptw__DOT__HPTWReadAdr = ((0xfffffffffff000ULL 
                                              & ((((6U 
                                                    == (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)) 
                                                   | ((7U 
                                                       == (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)) 
                                                      | ((9U 
                                                          != 
                                                          (0xfU 
                                                           & (IData)(
                                                                     (vlSelf->__PVT__csr_file_inst__DOT__satp_reg 
                                                                      >> 0x3cU)))) 
                                                         & ((4U 
                                                             == (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)) 
                                                            | (5U 
                                                               == (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6))))))
                                                   ? vlSelf->__PVT__csr_file_inst__DOT__satp_reg
                                                   : 
                                                  (vlSelf->__PVT__PTE 
                                                   >> 0xaU)) 
                                                 << 0xcU)) 
                                             | (QData)((IData)(
                                                               (0xff8U 
                                                                & (((8U 
                                                                     & (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6))
                                                                     ? (IData)(
                                                                               (vlSelf->__PVT__hptw__DOT__TranslationVAdr 
                                                                                >> 0xcU))
                                                                     : 
                                                                    ((4U 
                                                                      & (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6))
                                                                      ? 
                                                                     ((2U 
                                                                       & (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6))
                                                                       ? (IData)(
                                                                                (vlSelf->__PVT__hptw__DOT__TranslationVAdr 
                                                                                >> 0x27U))
                                                                       : (IData)(
                                                                                (vlSelf->__PVT__hptw__DOT__TranslationVAdr 
                                                                                >> 0x1eU)))
                                                                      : 
                                                                     ((2U 
                                                                       & (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6))
                                                                       ? (IData)(
                                                                                (vlSelf->__PVT__hptw__DOT__TranslationVAdr 
                                                                                >> 0x15U))
                                                                       : (IData)(
                                                                                (vlSelf->__PVT__hptw__DOT__TranslationVAdr 
                                                                                >> 0xcU))))) 
                                                                   << 3U)))));
    if (((~ ((IData)(vlSelf->__PVT__DTLBWriteM) | (IData)(vlSelf->__PVT__ITLBWriteF))) 
         & (9U != (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)))) {
        vlSelf->__PVT__hptw_muxed_addr[0U] = (IData)(
                                                     (((IData)(vlSelf->__PVT__hptw__DOT__UpdatePTE) 
                                                       | (0xaU 
                                                          == (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)))
                                                       ? vlSelf->__PVT__hptw__DOT__hptwwrites__DOT__HPTWWriteAdr
                                                       : vlSelf->__PVT__hptw__DOT__HPTWReadAdr));
        vlSelf->__PVT__hptw_muxed_addr[1U] = (IData)(
                                                     ((((IData)(vlSelf->__PVT__hptw__DOT__UpdatePTE) 
                                                        | (0xaU 
                                                           == (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)))
                                                        ? vlSelf->__PVT__hptw__DOT__hptwwrites__DOT__HPTWWriteAdr
                                                        : vlSelf->__PVT__hptw__DOT__HPTWReadAdr) 
                                                      >> 0x20U));
    } else {
        vlSelf->__PVT__hptw_muxed_addr[0U] = (IData)(vlSelf->hptw__DOT____Vcellinp__vadrmux____pinNumber2);
        vlSelf->__PVT__hptw_muxed_addr[1U] = (IData)(
                                                     (vlSelf->hptw__DOT____Vcellinp__vadrmux____pinNumber2 
                                                      >> 0x20U));
    }
    vlSelf->__PVT__hptw_muxed_addr[2U] = 0U;
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcontrol__DOT__vm64check__DOT__genblk1__DOT__eq_63_47 
        = (1U & ((~ (IData)((0U != (vlSelf->__PVT__hptw_muxed_addr[1U] 
                                    >> 0xfU)))) | (0x1ffffU 
                                                   == 
                                                   (vlSelf->__PVT__hptw_muxed_addr[1U] 
                                                    >> 0xfU))));
}

VL_INLINE_OPT void Vtb_top_data_path__Pz1_D1000_I4000___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__9(Vtb_top_data_path__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+            Vtb_top_data_path__Pz1_D1000_I4000___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__9\n"); );
    // Body
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0x1fU] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__31__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__31__KET__.__PVT__Match))));
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0x1eU] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__30__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__30__KET__.__PVT__Match))));
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0x1dU] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__29__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__29__KET__.__PVT__Match))));
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0x1cU] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__28__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__28__KET__.__PVT__Match))));
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0x1bU] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__27__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__27__KET__.__PVT__Match))));
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0x1aU] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__26__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__26__KET__.__PVT__Match))));
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0x19U] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__25__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__25__KET__.__PVT__Match))));
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0x18U] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__24__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__24__KET__.__PVT__Match))));
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0x17U] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__23__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__23__KET__.__PVT__Match))));
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0x16U] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__22__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__22__KET__.__PVT__Match))));
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0x15U] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__21__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__21__KET__.__PVT__Match))));
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0x14U] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__20__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__20__KET__.__PVT__Match))));
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0x13U] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__19__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__19__KET__.__PVT__Match))));
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0x12U] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__18__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__18__KET__.__PVT__Match))));
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0x11U] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__17__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__17__KET__.__PVT__Match))));
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0x10U] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__16__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__16__KET__.__PVT__Match))));
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0xfU] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__15__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__15__KET__.__PVT__Match))));
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0xeU] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__14__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__14__KET__.__PVT__Match))));
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0xdU] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__13__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__13__KET__.__PVT__Match))));
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0xcU] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__12__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__12__KET__.__PVT__Match))));
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0xbU] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__11__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__11__KET__.__PVT__Match))));
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0xaU] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__10__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__10__KET__.__PVT__Match))));
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[9U] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__9__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__9__KET__.__PVT__Match))));
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[8U] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__8__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__8__KET__.__PVT__Match))));
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[7U] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__7__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__7__KET__.__PVT__Match))));
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[6U] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__6__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__6__KET__.__PVT__Match))));
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[5U] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__5__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__5__KET__.__PVT__Match))));
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[4U] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__4__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__4__KET__.__PVT__Match))));
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[3U] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__3__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__3__KET__.__PVT__Match))));
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[2U] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__2__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__2__KET__.__PVT__Match))));
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[1U] 
        = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__1__KET__.__PVT__PageTypeRead;
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__Matches 
        = (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__31__KET__.__PVT__Match) 
            << 0x1fU) | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__30__KET__.__PVT__Match) 
                          << 0x1eU) | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__29__KET__.__PVT__Match) 
                                        << 0x1dU) | 
                                       (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__28__KET__.__PVT__Match) 
                                         << 0x1cU) 
                                        | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__27__KET__.__PVT__Match) 
                                            << 0x1bU) 
                                           | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__26__KET__.__PVT__Match) 
                                               << 0x1aU) 
                                              | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__25__KET__.__PVT__Match) 
                                                  << 0x19U) 
                                                 | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__24__KET__.__PVT__Match) 
                                                     << 0x18U) 
                                                    | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__23__KET__.__PVT__Match) 
                                                        << 0x17U) 
                                                       | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__22__KET__.__PVT__Match) 
                                                           << 0x16U) 
                                                          | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__21__KET__.__PVT__Match) 
                                                              << 0x15U) 
                                                             | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__20__KET__.__PVT__Match) 
                                                                 << 0x14U) 
                                                                | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__19__KET__.__PVT__Match) 
                                                                    << 0x13U) 
                                                                   | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__18__KET__.__PVT__Match) 
                                                                       << 0x12U) 
                                                                      | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__17__KET__.__PVT__Match) 
                                                                          << 0x11U) 
                                                                         | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__16__KET__.__PVT__Match) 
                                                                             << 0x10U) 
                                                                            | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__15__KET__.__PVT__Match) 
                                                                                << 0xfU) 
                                                                               | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__14__KET__.__PVT__Match) 
                                                                                << 0xeU) 
                                                                                | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__13__KET__.__PVT__Match) 
                                                                                << 0xdU) 
                                                                                | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__12__KET__.__PVT__Match) 
                                                                                << 0xcU) 
                                                                                | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__11__KET__.__PVT__Match) 
                                                                                << 0xbU) 
                                                                                | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__10__KET__.__PVT__Match) 
                                                                                << 0xaU) 
                                                                                | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__9__KET__.__PVT__Match) 
                                                                                << 9U) 
                                                                                | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__8__KET__.__PVT__Match) 
                                                                                << 8U) 
                                                                                | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__7__KET__.__PVT__Match) 
                                                                                << 7U) 
                                                                                | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__6__KET__.__PVT__Match) 
                                                                                << 6U) 
                                                                                | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__5__KET__.__PVT__Match) 
                                                                                << 5U) 
                                                                                | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__4__KET__.__PVT__Match) 
                                                                                << 4U) 
                                                                                | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__3__KET__.__PVT__Match) 
                                                                                << 3U) 
                                                                                | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__2__KET__.__PVT__Match) 
                                                                                << 2U) 
                                                                                | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__1__KET__.__PVT__Match) 
                                                                                << 1U) 
                                                                                | (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__0__KET__.__PVT__Match))))))))))))))))))))))))))))))));
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeOr__DOT__genblk1__DOT__mid[0U] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__0__KET__.__PVT__PageTypeRead) 
           | (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__1__KET__.__PVT__PageTypeRead));
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0U] 
        = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__0__KET__.__PVT__PageTypeRead;
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0x1fU] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__31__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__31__KET__.__PVT__Match))));
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0x1eU] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__30__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__30__KET__.__PVT__Match))));
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0x1dU] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__29__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__29__KET__.__PVT__Match))));
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0x1cU] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__28__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__28__KET__.__PVT__Match))));
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0x1bU] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__27__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__27__KET__.__PVT__Match))));
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0x1aU] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__26__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__26__KET__.__PVT__Match))));
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0x19U] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__25__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__25__KET__.__PVT__Match))));
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0x18U] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__24__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__24__KET__.__PVT__Match))));
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0x17U] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__23__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__23__KET__.__PVT__Match))));
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0x16U] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__22__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__22__KET__.__PVT__Match))));
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0x15U] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__21__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__21__KET__.__PVT__Match))));
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0x14U] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__20__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__20__KET__.__PVT__Match))));
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0x13U] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__19__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__19__KET__.__PVT__Match))));
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0x12U] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__18__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__18__KET__.__PVT__Match))));
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0x11U] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__17__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__17__KET__.__PVT__Match))));
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0x10U] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__16__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__16__KET__.__PVT__Match))));
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0xfU] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__15__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__15__KET__.__PVT__Match))));
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0xeU] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__14__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__14__KET__.__PVT__Match))));
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0xdU] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__13__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__13__KET__.__PVT__Match))));
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0xcU] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__12__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__12__KET__.__PVT__Match))));
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0xbU] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__11__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__11__KET__.__PVT__Match))));
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0xaU] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__10__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__10__KET__.__PVT__Match))));
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[9U] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__9__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__9__KET__.__PVT__Match))));
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[8U] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__8__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__8__KET__.__PVT__Match))));
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[7U] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__7__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__7__KET__.__PVT__Match))));
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[6U] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__6__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__6__KET__.__PVT__Match))));
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[5U] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__5__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__5__KET__.__PVT__Match))));
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[4U] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__4__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__4__KET__.__PVT__Match))));
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[3U] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__3__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__3__KET__.__PVT__Match))));
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[2U] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__2__KET__.__PVT__PageType) 
           & (- (IData)((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__2__KET__.__PVT__Match))));
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[1U] 
        = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__1__KET__.__PVT__PageTypeRead;
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__Matches 
        = (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__31__KET__.__PVT__Match) 
            << 0x1fU) | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__30__KET__.__PVT__Match) 
                          << 0x1eU) | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__29__KET__.__PVT__Match) 
                                        << 0x1dU) | 
                                       (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__28__KET__.__PVT__Match) 
                                         << 0x1cU) 
                                        | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__27__KET__.__PVT__Match) 
                                            << 0x1bU) 
                                           | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__26__KET__.__PVT__Match) 
                                               << 0x1aU) 
                                              | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__25__KET__.__PVT__Match) 
                                                  << 0x19U) 
                                                 | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__24__KET__.__PVT__Match) 
                                                     << 0x18U) 
                                                    | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__23__KET__.__PVT__Match) 
                                                        << 0x17U) 
                                                       | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__22__KET__.__PVT__Match) 
                                                           << 0x16U) 
                                                          | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__21__KET__.__PVT__Match) 
                                                              << 0x15U) 
                                                             | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__20__KET__.__PVT__Match) 
                                                                 << 0x14U) 
                                                                | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__19__KET__.__PVT__Match) 
                                                                    << 0x13U) 
                                                                   | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__18__KET__.__PVT__Match) 
                                                                       << 0x12U) 
                                                                      | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__17__KET__.__PVT__Match) 
                                                                          << 0x11U) 
                                                                         | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__16__KET__.__PVT__Match) 
                                                                             << 0x10U) 
                                                                            | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__15__KET__.__PVT__Match) 
                                                                                << 0xfU) 
                                                                               | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__14__KET__.__PVT__Match) 
                                                                                << 0xeU) 
                                                                                | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__13__KET__.__PVT__Match) 
                                                                                << 0xdU) 
                                                                                | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__12__KET__.__PVT__Match) 
                                                                                << 0xcU) 
                                                                                | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__11__KET__.__PVT__Match) 
                                                                                << 0xbU) 
                                                                                | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__10__KET__.__PVT__Match) 
                                                                                << 0xaU) 
                                                                                | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__9__KET__.__PVT__Match) 
                                                                                << 9U) 
                                                                                | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__8__KET__.__PVT__Match) 
                                                                                << 8U) 
                                                                                | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__7__KET__.__PVT__Match) 
                                                                                << 7U) 
                                                                                | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__6__KET__.__PVT__Match) 
                                                                                << 6U) 
                                                                                | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__5__KET__.__PVT__Match) 
                                                                                << 5U) 
                                                                                | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__4__KET__.__PVT__Match) 
                                                                                << 4U) 
                                                                                | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__3__KET__.__PVT__Match) 
                                                                                << 3U) 
                                                                                | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__2__KET__.__PVT__Match) 
                                                                                << 2U) 
                                                                                | (((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__1__KET__.__PVT__Match) 
                                                                                << 1U) 
                                                                                | (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__0__KET__.__PVT__Match))))))))))))))))))))))))))))))));
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeOr__DOT__genblk1__DOT__mid[0U] 
        = ((IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__0__KET__.__PVT__PageTypeRead) 
           | (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__1__KET__.__PVT__PageTypeRead));
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeRead[0U] 
        = vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__camlines__BRA__0__KET__.__PVT__PageTypeRead;
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBitsAccessed 
        = (((IData)(vlSelf->__PVT__ITLBWriteF) ? vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__WriteLines
             : vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__Matches) 
           | vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits);
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__CAMHit 
        = ((~ (IData)(vlSelf->__PVT__TLBFlush)) & (0U 
                                                   != vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__Matches));
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBitsAccessed 
        = (((IData)(vlSelf->__PVT__DTLBWriteM) ? vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__WriteLines
             : vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__Matches) 
           | vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__lru__DOT__RUBits);
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__CAMHit 
        = ((~ (IData)(vlSelf->__PVT__sfencevmaM)) & 
           (0U != vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__Matches));
    vlSelf->__PVT__ITLBMissF_o = ((~ (IData)(vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__CAMHit)) 
                                  & (IData)(vlSelf->__PVT__immu__DOT__Translate));
    vlSelf->__PVT__DTLBMissM = ((~ (IData)(vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__CAMHit)) 
                                & ((IData)(vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcontrol__DOT__TLBAccess) 
                                   & (IData)(vlSelf->__PVT__dmmu__DOT__Translate)));
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__TLBHit 
        = ((IData)(vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__CAMHit) 
           & (IData)(vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcontrol__DOT__TLBAccess));
    vlSelf->__PVT__dcache_wstb = 0U;
    if ((((IData)(vlSelf->__PVT__hptw_muxed_rw) & (~ (IData)(vlSelf->__PVT__DTLBMissM))) 
         & (9U == (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6)))) {
        vlSelf->__PVT__dcache_wstb = (0xffU & (vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_q
                                               [vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_head_ptr][0U] 
                                               >> 4U));
    }
    if ((9U != (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6))) {
        vlSelf->__PVT__dcache_rd_gated = (1U & ((IData)(vlSelf->__PVT__hptw_muxed_rw) 
                                                >> 1U));
        vlSelf->__PVT__dcache_wr_gated = ((1U & (IData)(vlSelf->__PVT__hptw_muxed_rw))
                                           ? 0xffU : 0U);
    } else {
        vlSelf->__PVT__dcache_rd_gated = (1U & ((IData)(vlSelf->__PVT__core_mem_read) 
                                                & (~ (IData)(vlSelf->__PVT__DTLBMissM))));
        vlSelf->__PVT__dcache_wr_gated = ((IData)(vlSelf->__PVT__DTLBMissM)
                                           ? 0U : (IData)(vlSelf->__PVT__dcache_wstb));
    }
    vlSelf->dmmu__DOT__tlb__DOT__tlb__DOT__tlbcontrol__DOT____VdfgTmp_h7736d12f__0 
        = ((IData)(vlSelf->__PVT__dmmu__DOT__Translate) 
           & (IData)(vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__TLBHit));
}

VL_INLINE_OPT void Vtb_top_data_path__Pz1_D1000_I4000___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__10(Vtb_top_data_path__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+            Vtb_top_data_path__Pz1_D1000_I4000___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__10\n"); );
    // Body
    vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__do_issue 
        = ((0U != (IData)(vlSelf->__PVT__lsu_inst__DOT__store_unit_inst__DOT__comm_count)) 
           & ((IData)(vlSelf->__PVT__lsu_inst__DOT__lsu_controller_inst__DOT__store_in_progress) 
              && ((IData)(vlSelf->__Vcellinp__lsu_inst__mem_ack_mem_i) 
                  | (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__wb_intercon0__DOT__wb_mux_io__DOT__wbm_err))));
    vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__do_deq 
        = ((0U != (IData)(vlSelf->__PVT__lsu_inst__DOT__load_unit_inst__DOT__count)) 
           & (((1U & (~ (IData)(vlSelf->__PVT__lsu_inst__DOT__lsu_controller_inst__DOT__store_in_progress))) 
               && ((IData)(vlSelf->__PVT__lsu_inst__DOT__lsu_controller_inst__DOT__load_in_progress) 
                   && ((IData)(vlSelf->__Vcellinp__lsu_inst__mem_ack_mem_i) 
                       | (IData)(vlSymsp->TOP__tb_top__DUT.__PVT__wb_intercon0__DOT__wb_mux_io__DOT__wbm_err)))) 
              | (IData)(vlSelf->__PVT__lsu_inst__DOT__st_fwd_hit)));
}

VL_INLINE_OPT void Vtb_top_data_path__Pz1_D1000_I4000___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__11(Vtb_top_data_path__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+            Vtb_top_data_path__Pz1_D1000_I4000___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__11\n"); );
    // Body
    vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__Mixer__DOT__PPNMixed 
        = (0xfffffffffffULL & ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEOr__DOT__genblk1__DOT__mid
                                [0x1eU] >> 0xaU) | 
                               (0xfffffffffULL & ((vlSelf->__Vcellinp__if1_if2_reg__data_i 
                                                   >> 0xcU) 
                                                  & ((2U 
                                                      & vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeOr__DOT__genblk1__DOT__mid
                                                      [0x1eU])
                                                      ? 
                                                     ((1U 
                                                       & vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeOr__DOT__genblk1__DOT__mid
                                                       [0x1eU])
                                                       ? 0x7ffffffULL
                                                       : 0x3ffffULL)
                                                      : 
                                                     ((1U 
                                                       & vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeOr__DOT__genblk1__DOT__mid
                                                       [0x1eU])
                                                       ? 0x1ffULL
                                                       : 0ULL))))));
    vlSelf->__Vcellout__immu__PhysicalAddress = ((0xfffffffffff000ULL 
                                                  & (((IData)(vlSelf->__PVT__immu__DOT__Translate)
                                                       ? 
                                                      ((IData)(vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__CAMHit)
                                                        ? 
                                                       ((0xffffffffff0ULL 
                                                         & vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__Mixer__DOT__PPNMixed) 
                                                        | (QData)((IData)(
                                                                          (0xfU 
                                                                           & ((0x800U 
                                                                               & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__immu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits))
                                                                               ? (IData)(
                                                                                (vlSelf->__Vcellinp__if1_if2_reg__data_i 
                                                                                >> 0xcU))
                                                                               : (IData)(vlSelf->__PVT__immu__DOT__tlb__DOT__tlb__DOT__Mixer__DOT__PPNMixed))))))
                                                        : 0ULL)
                                                       : 
                                                      (vlSelf->__Vcellinp__if1_if2_reg__data_i 
                                                       >> 0xcU)) 
                                                     << 0xcU)) 
                                                 | (QData)((IData)(
                                                                   (0xfffU 
                                                                    & (IData)(vlSelf->__Vcellinp__if1_if2_reg__data_i)))));
}

VL_INLINE_OPT void Vtb_top_data_path__Pz1_D1000_I4000___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__12(Vtb_top_data_path__Pz1_D1000_I4000* vlSelf) {
    if (false && vlSelf) {}  // Prevent unused
    Vtb_top__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+            Vtb_top_data_path__Pz1_D1000_I4000___nba_comb__TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__12\n"); );
    // Body
    vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__Mixer__DOT__PPNMixed 
        = (0xfffffffffffULL & ((vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEOr__DOT__genblk1__DOT__mid
                                [0x1eU] >> 0xaU) | 
                               (0xfffffffffULL & ((
                                                   ((QData)((IData)(
                                                                    vlSelf->__PVT__hptw_muxed_addr[1U])) 
                                                    << 0x14U) 
                                                   | ((QData)((IData)(
                                                                      vlSelf->__PVT__hptw_muxed_addr[0U])) 
                                                      >> 0xcU)) 
                                                  & ((2U 
                                                      & vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeOr__DOT__genblk1__DOT__mid
                                                      [0x1eU])
                                                      ? 
                                                     ((1U 
                                                       & vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeOr__DOT__genblk1__DOT__mid
                                                       [0x1eU])
                                                       ? 0x7ffffffULL
                                                       : 0x3ffffULL)
                                                      : 
                                                     ((1U 
                                                       & vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__tlbcam__DOT__PageTypeOr__DOT__genblk1__DOT__mid
                                                       [0x1eU])
                                                       ? 0x1ffULL
                                                       : 0ULL))))));
    vlSelf->__Vcellout__dmmu__PhysicalAddress = ((0xfffffffffff000ULL 
                                                  & (((IData)(vlSelf->__PVT__dmmu__DOT__Translate)
                                                       ? 
                                                      ((IData)(vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__TLBHit)
                                                        ? 
                                                       ((0xffffffffff0ULL 
                                                         & vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__Mixer__DOT__PPNMixed) 
                                                        | (QData)((IData)(
                                                                          (0xfU 
                                                                           & ((0x800U 
                                                                               & (IData)(vlSymsp->TOP__tb_top__DUT__rv64imac_core_inst__data_path_inst__dmmu__DOT__tlb__DOT__tlb__DOT__tlbram.__PVT__PTEAccessBits))
                                                                               ? 
                                                                              ((vlSelf->__PVT__hptw_muxed_addr[0U] 
                                                                                << 0x14U) 
                                                                               | (vlSelf->__PVT__hptw_muxed_addr[0U] 
                                                                                >> 0xcU))
                                                                               : (IData)(vlSelf->__PVT__dmmu__DOT__tlb__DOT__tlb__DOT__Mixer__DOT__PPNMixed))))))
                                                        : 0ULL)
                                                       : 
                                                      (((QData)((IData)(
                                                                        vlSelf->__PVT__hptw_muxed_addr[1U])) 
                                                        << 0x34U) 
                                                       | (((QData)((IData)(
                                                                           vlSelf->__PVT__hptw_muxed_addr[1U])) 
                                                           << 0x14U) 
                                                          | ((QData)((IData)(
                                                                             vlSelf->__PVT__hptw_muxed_addr[0U])) 
                                                             >> 0xcU)))) 
                                                     << 0xcU)) 
                                                 | (QData)((IData)(
                                                                   (0xfffU 
                                                                    & vlSelf->__PVT__hptw_muxed_addr[0U]))));
    vlSelf->__PVT__dcache_addr_muxed = ((9U != (IData)(vlSelf->hptw__DOT____Vcellout__WalkerStateReg____pinNumber6))
                                         ? (((QData)((IData)(
                                                             vlSelf->__PVT__hptw_muxed_addr[1U])) 
                                             << 0x20U) 
                                            | (QData)((IData)(
                                                              vlSelf->__PVT__hptw_muxed_addr[0U])))
                                         : vlSelf->__Vcellout__dmmu__PhysicalAddress);
}
